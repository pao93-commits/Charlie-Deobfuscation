#!/usr/bin/env python3
"""luaq_structure.py -- goto elimination: convert flat label/goto bodies
into structured Lua (if/else, while loops, break exits, dead-code removal).

Operates on flat statement lines (with `::L<n>::` labels and `goto L<n>`
jumps). Iterated to fixpoint:

 1. dead-region removal: a bare forward `goto Lx` skips everything up to
    `::Lx::` -> delete the unreachable region (and the goto; keep the
    label only if it is still targeted elsewhere)
 2. conditional lift: `if C then goto Lx end` + region + `::Lx::` ->
    `if not (C) then region end` (only when the region falls through)
 3. loop wrap: back-edge `goto Lh` (label above, same level) ->
    `while true do <head..edge> end` (the edge goto dropped)
 4. exit lift: `if C then goto Lx end` inside a loop where ::Lx:: is
    outside the loop -> `if C then break end`
 5. guard lift: `while true do if not G then goto Lx end ...` with
    ::Lx:: after the loop -> `while G do`
 6. untargeted labels / unreachable trailing blocks dropped
"""
import re

GOTO = re.compile(r'^goto L(\d+)$')
LABEL = re.compile(r'^::L(\d+)::$')


def parse(lines):
    """Flat statement lines -> tree (blocks are lists; strings are stmts)."""
    tree = []
    stack = [tree]
    for raw in lines:
        s = raw.strip()
        if not s:
            continue
        if s == 'end':
            if len(stack) > 1:
                stack.pop()
            continue
        if s.startswith(('elseif ', 'else')):
            # convert to a sibling branch of the enclosing if
            stack.pop()
            node = stack[-1][-1]
            node.append(s)
            stack.append(node)
            continue
        if s.startswith(('if ', 'while ', 'do', 'for ', 'function',
                         'repeat ')):
            node = [s]
            stack[-1].append(node)
            stack.append(node)
            continue
        stack[-1].append(s)
    return tree


def labels_of(tree, acc=None):
    if acc is None:
        acc = {}
    for node in tree:
        if isinstance(node, str):
            m = LABEL.match(node)
            if m:
                acc.setdefault(int(m.group(1)), True)
        else:
            labels_of(node, acc)
    return acc


def gotos_of(tree, acc=None):
    if acc is None:
        acc = []
    for node in tree:
        if isinstance(node, str):
            m = GOTO.match(node)
            if m:
                acc.append(int(m.group(1)))
        else:
            gotos_of(node, acc)
    return acc


def cond_of(header):
    """`if C then` -> C"""
    return header[3:-4].strip()


# ---------------------------------------------------------------- passes
def pass_dead(tree):
    """Bare forward goto -> remove the skipped region (or the goto itself
    when its label immediately follows)."""
    for i, node in enumerate(tree):
        if isinstance(node, str) and GOTO.match(node):
            tgt = int(GOTO.match(node).group(1))
            j = None
            for k in range(i + 1, len(tree)):
                if isinstance(tree[k], str) and LABEL.match(tree[k]) \
                        and int(LABEL.match(tree[k]).group(1)) == tgt:
                    j = k
                    break
            if j is None:
                # target label may be the head of the immediately following
                # while-block: entering it by fall-through is equivalent
                for k in range(i + 1, len(tree)):
                    if isinstance(tree[k], list) and tree[k][0].startswith('while'):
                        body = tree[k][1:]
                        if body and isinstance(body[0], str) \
                                and LABEL.match(body[0]) \
                                and int(LABEL.match(body[0]).group(1)) == tgt:
                            # delete the goto and the dead plain statements
                            # between it and the loop
                            new = tree[:i] + tree[k:]
                            return new, True
                        break
                    if isinstance(tree[k], str) and LABEL.match(tree[k]):
                        break
                continue
            others = gotos_of(tree[:i] + tree[i + 1:])
            new = tree[:i]
            if tgt in others:
                new.append(f'::L{tgt}::')
            if j > i + 1:
                # everything up to the label is unreachable
                new.extend(tree[j + 1:])
            else:
                new.extend(tree[i + 1:])
            return new, True
        if isinstance(node, list):
            sub, ch = pass_dead(node[1:])
            if ch:
                tree[i] = [node[0]] + sub
                return tree, True
    return tree, False


def pass_cond_lift(tree):
    """`if C then goto Lx end` + fall-through region + ::Lx:: -> if-not."""
    for i, node in enumerate(tree):
        if (isinstance(node, list) and node[0].startswith('if ')
                and len(node) == 2 and isinstance(node[1], str)
                and GOTO.match(node[1])):
            tgt = int(GOTO.match(node[1]).group(1))
            j = None
            for k in range(i + 1, len(tree)):
                if isinstance(tree[k], str) and LABEL.match(tree[k]) \
                        and int(LABEL.match(tree[k]).group(1)) == tgt:
                    j = k
                    break
            if j is not None and _falls_through(tree[i + 1:j]):
                region = tree[i + 1:j]
                others = gotos_of(tree[:i] + tree[i + 1:])
                new = tree[:i]
                new.append(['if not (' + cond_of(node[0]) + ') then']
                           + region)
                if tgt in others:
                    new.append(f'::L{tgt}::')
                new.extend(tree[j + 1:])
                return new, True
        if isinstance(node, list):
            sub, ch = pass_cond_lift(node[1:])
            if ch:
                tree[i] = [node[0]] + sub
                return tree, True
    return tree, False


def _falls_through(region):
    if not region:
        return True
    last = region[-1]
    if isinstance(last, str) and (GOTO.match(last) or last == 'break'
                                   or last.startswith('return')):
        return False
    return True


def pass_loops(tree):
    """Back-edge goto (label above at the same level) -> while wrap."""
    for i, node in enumerate(tree):
        if isinstance(node, str) and GOTO.match(node):
            tgt = int(GOTO.match(node).group(1))
            # label position at this level
            h = None
            for k in range(i):
                if isinstance(tree[k], str) and LABEL.match(tree[k]) \
                        and int(LABEL.match(tree[k]).group(1)) == tgt:
                    h = k
            if h is not None and h < i:
                region = tree[h + 1:i]
                others = gotos_of(tree[:i] + tree[i + 1:])
                new = tree[:h]
                if tgt in others:
                    new.append(f'::L{tgt}::')
                new.append(['while true do'] + region)
                new.extend(tree[i + 1:])
                return new, True
        if isinstance(node, list):
            sub, ch = pass_loops(node[1:])
            if ch:
                tree[i] = [node[0]] + sub
                return tree, True
    return tree, False


def pass_exit_lift(tree):
    """Inside a while node, `if C then goto Lx end` with the label OUTSIDE
    the loop -> break."""
    for i, node in enumerate(tree):
        if isinstance(node, list) and node[0].startswith('while'):
            inner_labels = set(labels_of(node[1:]).keys())
            inner_gotos = gotos_of(node[1:])
            sub = _lift(node[1:], inner_labels)
            if sub is not None:
                tree[i] = [node[0]] + sub
                return tree, True
        if isinstance(node, list):
            sub, ch = pass_exit_lift(node[1:])
            if ch:
                tree[i] = [node[0]] + sub
                return tree, True
    return tree, False


def _lift(body, inner_labels):
    """Replace exit gotos with breaks; None if unchanged."""
    changed = False
    out = []
    for c in body:
        if isinstance(c, list) and c[0].startswith('if ') and len(c) == 2 \
                and isinstance(c[1], str) and GOTO.match(c[1]):
            tgt = int(GOTO.match(c[1]).group(1))
            if tgt not in inner_labels:
                out.append(['if ' + cond_of(c[0]) + ' then', 'break'])
                changed = True
                continue
        if isinstance(c, list) and c[0].startswith('while'):
            sub = _lift(c[1:], set(labels_of(c[1:]).keys()))
            if sub is not None:
                out.append([c[0]] + sub)
                changed = True
                continue
            out.append(c)
            continue
        out.append(c)
    return out if changed else None


def pass_guard_lift(tree):
    """`while true do` whose first stmt is `if not G then goto Lx end`
    with Lx outside -> `while G do`."""
    for i, node in enumerate(tree):
        if isinstance(node, list) and node[0] == 'while true do':
            body = node[1:]
            if body and isinstance(body[0], list) \
                    and body[0][0].startswith('if ') and len(body[0]) == 2 \
                    and isinstance(body[0][1], str) \
                    and GOTO.match(body[0][1]):
                inner = set(labels_of(body).keys())
                tgt = int(GOTO.match(body[0][1]).group(1))
                if tgt not in inner:
                    g = cond_of(body[0][0])
                    if g.startswith('not (') and g.endswith(')'):
                        g = g[5:-1]
                    tree[i] = ['while ' + g + ' do'] + body[1:]
                    return tree, True
        if isinstance(node, list):
            sub, ch = pass_guard_lift(node[1:])
            if ch:
                tree[i] = [node[0]] + sub
                return tree, True
    return tree, False


def pass_clean(tree):
    """Drop labels that nothing targets."""
    targets = set(gotos_of(tree))
    changed = False
    out = []
    for node in tree:
        if isinstance(node, str) and LABEL.match(node):
            if int(LABEL.match(node).group(1)) not in targets:
                changed = True
                continue
        if isinstance(node, list):
            sub, ch = pass_clean(node[1:])
            if ch:
                node = [node[0]] + sub
                changed = True
        out.append(node)
    return (out if changed else tree), changed


def pass_postterm(tree):
    """Statements after return/break in the same block are dead."""
    changed = False
    out = []
    terminated = False
    for node in tree:
        if terminated:
            changed = True
            continue
        if isinstance(node, str) and (node.startswith('return')
                                      or node == 'break'):
            out.append(node)
            terminated = True
            continue
        if isinstance(node, list):
            sub, ch = pass_postterm(node[1:])
            if ch:
                node = [node[0]] + sub
                changed = True
        out.append(node)
    return (out if changed else tree), changed


def structure_function(lines):
    tree = parse(lines)
    for _ in range(400):
        changed = False
        for fn in (pass_dead, pass_cond_lift, pass_loops,
                    pass_exit_lift, pass_guard_lift, pass_postterm,
                    pass_clean):
            tree, ch = fn(tree)
            if ch:
                changed = True
                break
        if not changed:
            break
    return render(tree)


def render(tree, ind=0, out=None):
    if out is None:
        out = []
    pad = '    ' * ind
    for node in tree:
        if isinstance(node, str):
            if node:
                out.append(pad + node)
        else:
            head = node[0]
            out.append(pad + head)
            render(node[1:], ind + 1, out)
            out.append(pad + 'end')
    return out
