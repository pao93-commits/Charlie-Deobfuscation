#!/usr/bin/env python3
"""Extract all CFF state machines from renamed.luau and dump their CFGs.

A state machine looks like:
    local st = 1
    while true do
        if st == 1 then
            <stmts>
            st = 2
            if not cond then
                st = 5
            end
        elseif st == 2 then
            ...
        end
    end

Statement-level transitions recognized at the TOP LEVEL of a state block:
  st = N                                  unconditional edge to N
  if COND then st = N end                 conditional edge (COND -> N)
  return ...                              terminal
Anything else is body. Execution-order faithful: later assignments override
earlier ones; conditional overrides apply on top of the fallthrough value.
"""
import re
import sys
import json

SRC = 'work/luaq/renamed.luau'

KEYWORDS_OPEN = re.compile(r'^\s*(?:if\b.*\bthen|elseif\b.*\bthen|while\b.*\bdo|for\b.*\bdo|repeat\b|function\b|do\b|local function\b)')
RE_IF = re.compile(r'^\s*(?:if|elseif)\s+(.*?)\s+then\s*$')
RE_END = re.compile(r'^\s*end\s*$')
RE_ELSE = re.compile(r'^\s*else\s*$')
RE_ST_ASSIGN = re.compile(r'^\s*st = (\d+)\s*$')
RE_ST_CASE = re.compile(r'^\s*(?:if|elseif) st == (\d+) then\s*$')
RE_WHILE_TRUE = re.compile(r'^\s*while true do\s*$')
RE_LOCAL_ST = re.compile(r'^\s*local st = 1\s*$')
RE_RETURN = re.compile(r'^\s*return\b')
RE_BREAK = re.compile(r'^\s*break\s*$')


def stmt_kind(line):
    """Classify a line for nesting purposes. Returns +1, 0, -1 or 'else'."""
    s = line.strip()
    if RE_END.match(line):
        return -1
    if RE_ELSE.match(line):
        return 'else'
    # block openers: if/elseif...then, while...do, for...do, function, do, repeat
    if re.match(r'^(if\b.*\bthen|while\b.*\bdo|for\b.*\bdo|repeat\b|function\b|do\b|local function\b)', s):
        return +1
    return 0


def find_state_machines(lines):
    """Yield (start_idx, end_idx, header_idx) for each state machine.
    end_idx is the line index of the 'end' closing the while-true."""
    machines = []
    i = 0
    n = len(lines)
    while i < n:
        if RE_LOCAL_ST.match(lines[i]) and i + 1 < n and RE_WHILE_TRUE.match(lines[i + 1]):
            # parse the if/elseif chain
            j = i + 2
            if not (j < n and RE_ST_CASE.match(lines[j]) and lines[j].lstrip().startswith('if ')):
                i += 1
                continue
            depth = 0
            # walk to find the end of the while body
            k = j
            # chain: sequence of if/elseif st == N then ... (nested stmts) ...
            # The chain closes with 'end' (of the if), then 'end' (of the while)
            # We track depth relative to inside the while.
            depth = 1  # inside while
            k = j
            # we are inside the if-chain too (depth counts if-chain + nested)
            depth = 2  # inside while + inside if-chain's first if
            k = j + 1
            while k < n and depth > 0:
                kind = stmt_kind(lines[k])
                if kind == +1:
                    depth += 1
                elif kind == -1:
                    depth -= 1
                elif kind == 'else':
                    pass
                k += 1
            # now depth back to 0; lines[k-1] should close the while
            machines.append((i, k - 1, j))
            i = k
        else:
            i += 1
    return machines


def parse_state_machine(lines, start, end, first_case_idx):
    """Parse the if-elseif chain into blocks: state -> list of stmt lines."""
    blocks = {}
    order = []
    cur_state = None
    cur_body = []
    k = first_case_idx
    # chain ends when we've consumed the final 'end' of the if-chain
    # depth: 1 = inside the if chain; nested blocks push higher
    depth = 1
    m0 = RE_ST_CASE.match(lines[k])
    assert m0 and lines[k].lstrip().startswith('if '), f'first case expected at {k+1}'
    cur_state = int(m0.group(1))
    cur_body = []
    k += 1  # past the first 'if st == 1 then'
    while k <= end:
        line = lines[k]
        m = RE_ST_CASE.match(line)
        if depth == 1 and m and line.lstrip().startswith('elseif'):
            if cur_state is not None:
                blocks[cur_state] = cur_body
                order.append(cur_state)
            cur_state = int(m.group(1))
            cur_body = []
            k += 1
            continue
        if depth == 1 and RE_ELSE.match(line):
            # unexpected else in dispatcher
            raise ValueError(f'unexpected else in dispatcher at line {k+1}')
        kind = stmt_kind(line)
        if kind == +1:
            depth += 1
        elif kind == -1:
            depth -= 1
            if depth == 0:
                # closes the if-chain
                if cur_state is not None:
                    blocks[cur_state] = cur_body
                    order.append(cur_state)
                cur_state = None
                # next line should close the while
                assert RE_END.match(lines[k + 1]), f'while close expected at {k+2}'
                break
        if depth >= 1 and cur_state is not None:
            cur_body.append(line)
        k += 1
    return blocks, order


def extract_transitions(body):
    """Split a block body into (stmts, edges) where edges is a list of
    (condition_or_None_for_unconditional, target) evaluated in order;
    target is an int state or 'RET'."""
    # find top-level transition statements
    depth = 0
    top = []  # (idx, line)
    for idx, line in enumerate(body):
        kind = stmt_kind(line)
        if kind == +1:
            if depth == 0:
                top.append((idx, line, 'open'))
            depth += 1
        elif kind == -1:
            depth -= 1
            if depth == 0:
                # closing an if that was opened at top level
                top.append((idx, line, 'close'))
        elif kind == 'else':
            if depth == 0:
                top.append((idx, line, 'else'))
        else:
            if depth == 0:
                top.append((idx, line, 'flat'))
    # group top-level ifs: open ... close
    stmts = []
    i = 0
    while i < len(top):
        idx, line, kind = top[i]
        if kind == 'open':
            # find matching close
            j = i + 1
            while j < len(top) and top[j][2] != 'close':
                j += 1
            close_idx = top[j][0]
            inner = body[idx + 1:close_idx]
            stmts.append(('if', idx, line, inner, close_idx))
            i = j + 1
        else:
            stmts.append(('flat', idx, line, None, None))
            i += 1
    # classify trailing transitions
    edges = []
    body_end = len(body)  # index where body statements end
    for s in reversed(stmts):
        if s[0] == 'flat':
            line = s[2]
            m = RE_ST_ASSIGN.match(line)
            if m:
                edges.append(('uncond', int(m.group(1)), s[1]))
                body_end = s[1]
                continue
            if RE_RETURN.match(line):
                edges.append(('ret', None, s[1]))
                body_end = s[1]
                continue
            if RE_BREAK.match(line):
                edges.append(('break', None, s[1]))
                body_end = s[1]
                continue
            break  # non-transition statement: stop scanning
        elif s[0] == 'if':
            _, idx, line, inner, close_idx = s
            m = re.match(r'^\s*if (.*?) then\s*$', line)
            if len(inner) == 1 and RE_ST_ASSIGN.match(inner[0]):
                target = int(RE_ST_ASSIGN.match(inner[0]).group(1))
                edges.append(('cond', (m.group(1), target), idx))
                body_end = idx
                continue
            # if with non-transition body or return body -> genuine statement
            if all(RE_RETURN.match(x) for x in inner) and inner:
                edges.append(('condret', m.group(1), idx))
                body_end = idx
                continue
            break
        else:
            break
    edges.reverse()
    return body[:body_end], edges


def resolve_edges(edges):
    """Turn the ordered transition list into CFG edges (cond, target).
    Execution-order faithful: uncond sets st; each cond-if overrides when true.
    Later uncond after cond kills the cond (dead). We validate the common
    [uncond, cond*] pattern and compute the final edge set."""
    # find last uncond
    last_uncond = None
    for i, e in enumerate(edges):
        if e[0] == 'uncond':
            last_uncond = i
    conds_after = [e for e in edges[last_uncond + 1:]] if last_uncond is not None else edges
    result = []
    if last_uncond is not None:
        fall = edges[last_uncond][1]
        result.append((None, fall))
    elif any(e[0] == 'ret' for e in edges):
        return [(None, 'RET')]
    # conds AFTER the last uncond are the overrides (earlier ones are dead)
    # but conds BEFORE a ret? pattern [cond, ret]? assert not present
    for e in conds_after:
        if e[0] == 'cond':
            cond, target = e[1]
            result.append((cond, target))
        elif e[0] == 'condret':
            result.append((e[1], 'RET'))
        elif e[0] == 'break':
            result.append((None, 'BREAK'))
        elif e[0] == 'ret':
            # return after conds: e.g. if C then st=5 end; return
            # means: if C -> 5 else return. Represent as condition-negated RET
            result.append(('__IMPLICIT__', 'RET'))
        else:
            raise ValueError(f'unexpected edge order: {edges}')
    if not result:
        raise ValueError(f'no edges: {edges}')
    return result


def main():
    lines = open(SRC).read().split('\n')
    machines = find_state_machines(lines)
    print(f'found {len(machines)} state machines')
    all_cfgs = {}
    for (start, end, first_case) in machines:
        # find enclosing function name
        fname = None
        for back in range(start, max(0, start - 200), -1):
            m = re.match(r'^(?:local )?function ([\w.]+)\(', lines[back])
            if m:
                fname = m.group(1)
                break
        try:
            blocks, order = parse_state_machine(lines, start, end, first_case)
        except Exception as ex:
            print(f'  {fname} (line {start+1}): PARSE FAIL {ex}')
            continue
        cfg = {}
        info = {'states': len(blocks), 'unreachable': [], 'back_edges': [],
                'multi_exit_loops': 0, 'condret': 0, 'breaks': 0}
        for st_, body in blocks.items():
            try:
                stmts, edges = extract_transitions(body)
                cfg[st_] = {'stmts': len(stmts), 'edges': resolve_edges(edges),
                            'raw_edges': [(e[0], e[1] if e[0] != 'cond' else e[1][1]) for e in edges]}
            except Exception as ex:
                cfg[st_] = {'error': str(ex)}
        # reachability
        reach = set()
        work = [1]
        while work:
            s = work.pop()
            if s in reach or s not in cfg or 'error' in cfg[s]:
                if s not in reach:
                    reach.add(s)
                continue
            reach.add(s)
            for c, t in cfg[s]['edges']:
                if isinstance(t, int):
                    work.append(t)
        info['unreachable'] = sorted(set(blocks) - reach)
        # back edges: target <= source heuristics (need dominators; quick version: target <= source)
        for s in sorted(reach):
            if s not in cfg or 'error' in cfg[s]:
                continue
            for c, t in cfg[s]['edges']:
                if isinstance(t, int) and t <= s:
                    info['back_edges'].append((s, t, c is not None))
                if t == 'RET' and c is not None:
                    info['condret'] += 1
                if t == 'BREAK':
                    info['breaks'] += 1
        all_cfgs[fname or f'line{start+1}'] = {
            'line': start + 1, 'blocks': {str(k): {'n': len(v) if isinstance(v, list) else 0,
                                                    'edges': cfg.get(k, {}).get('edges'),
                                                    'err': cfg.get(k, {}).get('error')}
                                          for k, v in blocks.items()},
            'order': order, 'info': info}
        print(f'  {fname} (line {start+1}): {len(blocks)} states, '
              f'unreachable={info["unreachable"]}, back_edges={info["back_edges"]}, '
              f'condret={info["condret"]}, breaks={info["breaks"]}')
        errs = {k: v['err'] for k, v in all_cfgs[fname]['blocks'].items() if v['err']}
        if errs:
            print(f'    ERRORS: {errs}')
    json.dump(all_cfgs, open('work/luaq/deflat_cfgs.json', 'w'), indent=1)
    print('cfg dump -> work/luaq/deflat_cfgs.json')


if __name__ == '__main__':
    main()
