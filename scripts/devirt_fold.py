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
    # candidate: name with exactly 1 def, exactly 1 pure use, def value =
    # a literal or another foldable name, and no def of the target name
    # between them
    safe_names = {}
    for name, ent in info.items():
        if ent["n_defs"] != 1 or len(ent["pure_uses"]) != 1:
            continue
        def_ln, val = ent["defs"][0]
        use_ln = ent["pure_uses"][0]
        if use_ln <= def_ln:
            continue
        # value must be a literal number / string / plain name
        if not re.fullmatch(rf"-?\d+(\.\d+)?|\"[^\"]*\"|{TOK}", val):
            continue
        # no intervening def of the value's source name
        if re.fullmatch(TOK, val):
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
        safe_names[name] = (def_ln, use_ln, val)
    if not safe_names:
        return lines, 0
    out = []
    skip_lines = set()
    replaced = {}
    for name, (def_ln, use_ln, val) in safe_names.items():
        skip_lines.add(def_ln)
        replaced[use_ln] = replaced.get(use_ln, {})
        # replace the whole-line use when it is exactly the name; otherwise
        # in-place token replace
        replaced[use_ln][name] = val
    for ln, line in enumerate(lines, 1):
        if ln in skip_lines:
            continue
        if ln in replaced:
            for name, val in replaced[ln].items():
                line = re.sub(rf"\b{re.escape(name)}\b", val.replace("\\", "\\\\"),
                              line)
        out.append(line)
    return out, len(safe_names)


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
