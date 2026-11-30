#!/usr/bin/env python3
"""devirt_fold.py -- expression folding pass for devirt outputs.

Removes over-spreading: single-use copy temps, split arithmetic over
constants, and constant subexpressions, exactly the shapes the user banned
(`local a=6; local b=7; local c=a+b; print(c)` must become `print(a+b)`).

Scope: safe, conservative, line-oriented. Only folds when:
  * the temp is assigned once and used exactly once later, and
  * the value is a literal number or another single-assign name, and
  * no assignment/reassignment of any involved name occurs between the
    def and the use, and
  * the name is not read anywhere else.

Usage: devirt_fold.py <in.luau> <out.luau>
       devirt_fold.py --check <file>   (report foldable counts, no rewrite)
"""
import re
import sys

TOK = r"[A-Za-z_][A-Za-z0-9_]*"


def analyze(lines):
    """name -> {'def_line': n, 'def_val': str, 'uses': [line numbers]}"""
    info = {}
    for ln, line in enumerate(lines, 1):
        s = line.strip()
        m = re.match(rf"local\s+({TOK})\s*=\s*(.+?)\s*$", s)
        if m:
            name, val = m.group(1), m.group(2)
            info.setdefault(name, {"defs": []})
            info[name]["defs"].append((ln, val))
        m2 = re.match(rf"({TOK})\s*=\s*(.+?)\s*$", s)
        if m2 and not s.startswith("local "):
            info.setdefault(m2.group(1), {"defs": []})
            info[m2.group(1)]["defs"].append((ln, m2.group(2)))
        # count uses of every name on this line (excluding the def itself)
        for name in re.findall(TOK, s):
            if name in ("local", "function", "end", "then", "do", "if",
                        "else", "elseif", "return", "while", "for", "in",
                            "repeat", "until", "and", "or", "not", "true",
                            "false", "nil", "break", "continue"):
                continue
            ent = info.setdefault(name, {"defs": []})
            ent.setdefault("uses", []).append(ln)
    # def lines themselves count as one use; subtract them
    for name, ent in info.items():
        deflines = {ln for ln, _v in ent.get("defs", [])}
        ent["pure_uses"] = [ln for ln in ent.get("uses", []) if ln not in deflines]
        ent["n_defs"] = len(ent.get("defs", []))
    return info


def fold_lines(lines):
    """returns (new_lines, folded_count)"""
    info = analyze(lines)
    # candidates: per-DEF segments. A name may be redeclared in sibling
    # scopes (same literal init); each def owns the uses until the next def.
    safe_names = {}
    for name, ent in info.items():
        defs = ent.get("defs", [])
        uses = sorted(ent.get("uses", []))
        deflines = {ln for ln, _v in defs}
        pure = [ln for ln in uses if ln not in deflines]
        if len(defs) <= 1:
            if ent["n_defs"] != 1 or len(pure) != 1:
                continue
            segments = [(defs[0], pure)]
        else:
            segments = []
            for i, (dln, dval) in enumerate(defs):
                nxt = defs[i + 1][0] if i + 1 < len(defs) else 10 ** 9
                seg_uses = [ln for ln in pure if dln < ln < nxt]
                segments.append(((dln, dval), seg_uses))
            if not all(len(su) <= 1 for _d, su in segments):
                continue
        for (def_ln, val), seg_uses in segments:
            if len(seg_uses) != 1:
                continue
            use_ln = seg_uses[0]
            if use_ln <= def_ln:
                continue
            # value must be a literal, a plain name, or arithmetic over
            # names/literals whose parts are not reassigned in between
            is_literal = bool(re.fullmatch(r"-?\d+(\.\d+)?|\"[^\"]*\"|nil|true|false", val))
            is_token = bool(re.fullmatch(TOK, val))
            has_arith = bool(re.search(r"[-+*/%]", val))
            if not is_literal and not is_token:
                if not has_arith:
                    continue
                parts = [t for t in re.findall(TOK, val)]
                ok = True
                for tname in parts:
                    src = info.get(tname)
                    if not src or src["n_defs"] != 1:
                        ok = False
                        break
                    sdl = src["defs"][0][0]
                    if sdl >= def_ln:
                        ok = False
                        break
                    if any(sdl < d[0] < use_ln for d in src["defs"][1:]):
                        ok = False
                        break
                if not ok:
                    continue
            if is_token and val not in ("nil", "true", "false"):
                src = info.get(val)
                if not src:
                    continue
                if src["n_defs"] != 1:
                    continue
                sdl = src["defs"][0][0]
                if sdl >= def_ln:
                    continue
                if any(sdl < d[0] < use_ln for d in src["defs"][1:]):
                    continue
            safe_names.setdefault(name, []).append((def_ln, use_ln, val))
    # resolve values through other candidates (deepest first), then order
    # def lines so base temps fold before their consumers
    def resolve(val, seen):
        if val in seen:
            return None
        m = re.fullmatch(TOK, val)
        if m and val in flat:
            d2, u2, v2 = flat[val][0]
            r = resolve(v2, seen | {val})
            return r if r is not None else v2
        # arithmetic / mixed values: substitute foldable parts
        if re.search(r"[-+*/%]", val):
            def sub_part(mo):
                t = mo.group(0)
                if t in flat:
                    d2, u2, v2 = flat[t][0]
                    r = resolve(v2, seen | {t})
                    return r if r is not None else v2
                return t
            return re.sub(TOK, sub_part, val)
        return val
    flat = {}
    for name, entries in safe_names.items():
        flat[name] = entries
    for name, entries in flat.items():
        resolved = []
        for (dln, uln, val) in entries:
            rv = resolve(val, set())
            resolved.append((dln, uln, rv if rv else val))
        flat[name] = resolved
    safe_names = flat
    all_folds = []
    for name, entries in flat.items():
        for (def_ln, use_ln, val) in entries:
            all_folds.append((def_ln, use_ln, name, val))
    if not all_folds:
        return lines, 0
    out = []
    skip_lines = set()
    replaced = {}
    for (def_ln, use_ln, name, val) in all_folds:
        skip_lines.add(def_ln)
        replaced.setdefault(use_ln, {})[name] = val
    for ln, line in enumerate(lines, 1):
        if ln in skip_lines:
            continue
        if ln in replaced:
            for name, val in replaced[ln].items():
                line = re.sub(rf"\b{re.escape(name)}\b", val.replace("\\", "\\\\"),
                              line)
        out.append(line)
    return out, len(all_folds)


def const_fold(lines):
    """fold constant arithmetic and comparison sub-expressions"""
    out = []
    folded = 0
    for line in lines:
        prev = None
        while prev != line:
            prev = line
            # simple binary ops on integer literals
            line, n = re.subn(r"(?<![\w.])(-?\d+) \+ (-?\d+)(?![\w.])",
                              lambda m: str(int(m.group(1)) + int(m.group(2))), line)
            folded += n
            line, n = re.subn(r"(?<![\w.])(-?\d+) \* (-?\d+)(?![\w.])",
                              lambda m: str(int(m.group(1)) * int(m.group(2))), line)
            folded += n
            line, n = re.subn(r"(?<![\w.])(-?\d+) - (-?\d+)(?![\w.])",
                              lambda m: str(int(m.group(1)) - int(m.group(2))), line)
            folded += n
        out.append(line)
    return out, folded


def main():
    args = [a for a in sys.argv[1:] if not a.startswith("--")]
    if not args:
        print(__doc__)
        sys.exit(2)
    lines = open(args[0], encoding="latin1").read().split("\n")
    total_t = total_c = 0
    for _round in range(6):
        lines, n1 = fold_lines(lines)
        lines, n2 = const_fold(lines)
        total_t += n1
        total_c += n2
        if n1 == 0 and n2 == 0:
            break
    if "--check" in sys.argv:
        print(f"foldable: {total_t} temps, {total_c} const subexprs")
        sys.exit(0)
    open(args[1], "w", encoding="latin1").write("\n".join(lines))
    print(f"folded: {total_t} temps inlined, {total_c} const subexprs ({_round + 1} rounds) -> {args[1]}")


if __name__ == "__main__":
    main()
