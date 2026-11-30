#!/usr/bin/env python3
"""v152_probe2.py -- Track B decisive instrumentation for the v15.2 VM.

Answers, with runtime ground truth:
  1. WHICH tables do the decryptor handlers (ops 57/76/78) mutate, and are
     they the same tables the dispatch loop reads?  (stable weak-key tids)
  2. What are the decryptor seeds (N), start K, counts, and the X/TI key
     registers at each execution?
  3. What is the byte-exact pre/post window of every decryptor execution
     (cipher -> plain ground truth for the Python replay)?
  4. Full maker-arg dumps with refs EXPANDED (captures the cipher arrays
     that the old dump only emitted as ref->id).

Output: work/trackb/v152/<stem>_probe2.{jsonl,txt,win.txt}
"""
import json
import os
import re
import subprocess
import sys

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(REPO, 'scripts'))
import longbracket as LB  # noqa: E402
import v151_boot_check as BOOT  # noqa: E402
import v152_capture as VC  # noqa: E402

OUT = os.environ.get('V15XOUT', VC.OUT)
WORK = os.environ.get('V15XWORK', VC.WORK)

DUMPER2 = r"""
-- stable table identity (weak keys: no GC interference)
__TID_N = 0
__TIDS = setmetatable({}, {__mode = "k"})
function __TID(v)
    if type(v) ~= "table" then return -1 end
    local id = __TIDS[v]
    if id == nil then
        __TID_N = __TID_N + 1
        id = __TID_N
        __TIDS[v] = id
    end
    return id
end
function __P(tag, ...)
    local acc = {}
    local nx = select('#', ...)
    for i = 1, nx do
        acc[#acc+1] = tostring((select(i, ...)))
    end
    print("__P " .. tag .. " " .. table.concat(acc, " "))
end
function __WIN(tag, h, m, D, Q, K, cnt)
    local lo, hi = K - 2, K + cnt + 2
    if hi - lo > 9100 then hi = lo + 9100 end
    local parts = {}
    local function dumparr(name, A)
        local acc = {}
        for i = lo, hi do
            acc[#acc+1] = tostring(A[i])
        end
        parts[#parts+1] = '"' .. name .. '":[' .. table.concat(acc, ",") .. ']'
    end
    dumparr("h", h); dumparr("m", m); dumparr("D", D); dumparr("Q", Q)
    print("__WIN " .. tag .. " K=" .. K .. " cnt=" .. cnt
          .. " tid_h=" .. __TID(h) .. " tid_m=" .. __TID(m)
          .. " tid_D=" .. __TID(D) .. " tid_Q=" .. __TID(Q)
          .. " {" .. table.concat(parts, ",") .. "}")
end
"""

# --- serializer with stable tids + bounded ref expansion -----------------
SER2 = r"""
__DUMP_N = 0
__DUMP_SEEN = {}
local function __escstr(s)
    local out = {}
    for i = 1, #s do
        local b = string.byte(s, i)
        if b == 34 then
            out[#out+1] = '\\"'
        elseif b == 92 then
            out[#out+1] = '\\\\'
        elseif b >= 32 and b <= 126 then
            out[#out+1] = string.sub(s, i, i)
        else
            out[#out+1] = string.format("\\u%04x", b)
        end
    end
    return table.concat(out)
end
local __ser
local function __serbuf(b)
    local n = buffer.len(b)
    local acc = {}
    for i = 0, n - 1 do
        acc[#acc+1] = string.format("%02x", buffer.readu8(b, i))
    end
    return '{"t":"buf","len":' .. tostring(n) .. ',"hex":"' .. table.concat(acc) .. '"}'
end
local function __ser(v, depth)
    local tv = type(v)
    if tv == "number" then
        if v ~= v or v == math.huge or v == -math.huge then
            return '"' .. tostring(v) .. '"'
        end
        return string.format("%.17g", v)
    elseif tv == "string" then
        return '"' .. __escstr(v) .. '"'
    elseif tv == "boolean" then
        return tostring(v)
    elseif tv == "buffer" then
        return __serbuf(v)
    elseif tv == "table" then
        if __DUMP_SEEN[v] and depth > 3 then
            return '{"t":"ref","tid":' .. __TID(v) .. '}'
        end
        __DUMP_SEEN[v] = true
        local arr, kv = {}, {}
        local n = 0
        for k, vv in pairs(v) do
            if type(k) == "number" and k % 1 == 0 and k >= 1 then
                if k > n then n = k end
            end
        end
        for i = 1, n do
            arr[#arr+1] = __ser(v[i], depth + 1)
        end
        local kc = 0
        for k, vv in pairs(v) do
            local kt = type(k)
            if kt == "number" then
                if k % 1 ~= 0 or k < 1 or k > n then
                    kc = kc + 1
                    kv[#kv+1] = '"[' .. string.format("%.17g", k) .. ']":' .. __ser(vv, depth + 1)
                end
            else
                kc = kc + 1
                kv[#kv+1] = '"' .. __escstr(tostring(k)) .. '":' .. __ser(vv, depth + 1)
            end
        end
        local mt = getmetatable(v)
        local mts = '"mt":null'
        if depth < 2 and mt then
            mts = '"mt":' .. __ser(mt, depth + 1)
        end
        local tid = '"tid":' .. __TID(v)
        if #arr == 0 then
            return string.format('{"t":"tbl",%s,%s,"kv":{%s}}', tid, mts, table.concat(kv, ","))
        end
        return string.format('{"t":"tbl",%s,%s,"arr":[%s],"kv":{%s}}',
            tid, mts, table.concat(arr, ","), table.concat(kv, ","))
    elseif tv == "function" then
        return '{"t":"fn"}'
    elseif tv == "nil" then
        return "null"
    else
        return '{"t":"' .. tv .. '"}'
    end
end
function __DUMP(tag, ...)
    __DUMP_N = 0
    __DUMP_SEEN = {}
    local acc = {}
    local nx = select('#', ...)
    for i = 1, math.min(nx, 30) do
        acc[#acc+1] = __ser((select(i, ...)), 0)
    end
    print("__DUMP " .. tag .. " [" .. table.concat(acc, ",") .. "]")
end
"""

# decryptor seed prefixes (byte-exact from interp3_exact.txt)
DEC_PREF = [
    ('78', 'N,K=(l(D[w],(I(l(X,(I(p(X,29),7))),536870911)))),m[w]+1;'),
    ('76', 'N,K=(l(D[w],(I(l(TI,(I(p(TI,29),7))),536870911)))),m[w]+1;'),
    ('57', 'N,K=m[w],D[w]+1;'),
]
DEC_TAIL = ';K=K+1;end;h[w]=20;'


def decryptor_edits(src):
    """Locate decryptor bodies in the ORIGINAL source; return edits list."""
    edits = []
    for op, pref in DEC_PREF:
        pos = 0
        cnt = 0
        while True:
            i = src.find(pref, pos)
            if i < 0:
                break
            cnt += 1
            start_at = i + len(pref)
            tail_i = src.find(DEC_TAIL, start_at)
            if tail_i < 0:
                pos = i + 1
                continue
            start_probe = ('__P("D%sS",w,D[w],m[w],Q[w],N,K,__TID(h),__TID(m),'
                           '__TID(D),__TID(Q),X,TI);__WIN("D%sW",h,m,D,Q,K,Q[w]);'
                           % (op, op))
            end_probe = ('__P("D%sE",w,N,K,h[w],m[w],D[w],Q[w],__TID(h));' % op)
            edits.append((start_at, start_probe))
            edits.append((tail_i + len(';K=K+1;end;'), end_probe))
            pos = tail_i + len(DEC_TAIL)
        print("decryptor op %s: %d bodies" % (op, cnt))
    return edits


def main():
    stem = sys.argv[1]
    secs = int(sys.argv[2]) if len(sys.argv) > 2 else 110
    chunk = os.path.join(WORK, 'deob_out', stem + '_deob_chunk.lua')
    hexfile = os.path.join(WORK, 'runs', stem + '_vmbuf_1_1.hex')
    os.makedirs(OUT, exist_ok=True)
    src = open(chunk, 'rb').read().decode('latin-1')
    root = VC.load_ast(chunk)
    hooks = VC.find_hook_fns(root)
    print("hook fns:", len(hooks))
    loops = VC.find_interp_loops(root, src)
    print("dispatch loops:", len(loops))

    edits = []
    # maker hooks (same policy as v152_capture: innermost + up to 3 ancestors)
    for i, ((s, e), args) in enumerate(sorted(hooks, reverse=True)):
        hdr = re.compile(r'function\s*\(([^)]*)\)', re.S)
        m = hdr.match(src, s)
        if not m:
            continue
        argnames = [a for a in args if a != '...']
        call = '__DUMP("M%d"%s);' % (i, ''.join(',' + a for a in argnames))
        # the W constant pool + u state = chunk-scope upvalues visible here
        call += 'pcall(function() __DUMP("WPD%d", W, u, J, E, S); end);' % i
        edits.append((m.end(), call))
    # per-step probes
    for k, (ws, we, bs, head) in enumerate(loops):
        mm = re.match(r'local DI=(\w)\[(\w+)\];', head)
        if not mm:
            continue
        arrname, pcname = mm.group(1), mm.group(2)
        headlen = mm.end()
        probe = ('__P("S",%s,%s[%s],m[%s],Q[%s],D[%s],__TID(%s),__TID(m),'
                 '__TID(D),__TID(Q),X,TI);'
                 % (pcname, arrname, pcname, pcname, pcname, pcname, arrname))
        edits.append((bs + headlen, probe))
    # FULL dump after each main loop (same as v152_capture)
    for k, (ws, we, bs, head) in enumerate(loops):
        if not re.match(r'local DI=h\[w\];', head):
            continue
        edits.append((we, '__DUMP("FULL%d",h,m,D,Q,J,E,W,u,X,f,TI);' % k))
    # decryptor probes (same original-source coordinate space)
    edits += decryptor_edits(src)
    # W constant-pool probe: the middle maker `function(W,O,z)` receives
    # each proto's constant pool as arg1 -- dump it on every proto creation.
    mpat = 'function(W,O,z)'
    mi = src.find(mpat)
    if mi >= 0:
        body_at = mi + len(mpat)
        edits.append((body_at, '__DUMP("MM",W,O,z);'))
        print('middle-maker W dump injected')
    # op-70 handler probe (backup path)
    wpat = 'K=W[w]];U[D[w]]=K[4][K[6]][U[Q[w]]];'
    wi = src.find(wpat)
    if wi >= 0:
        edits.append((wi, '__DUMP("WP",W,u);'))
        print('W-pool probe injected at op-70 handler')
    print("total edits:", len(edits))
    for at, txt in sorted(edits, reverse=True):
        src = src[:at] + txt + src[at:]

    ppath = os.path.join(OUT, stem + '_probe2.lua')
    with open(ppath, 'wb') as f:
        f.write(src.encode('latin-1'))
    r = subprocess.run([VC.ASTBIN, ppath], capture_output=True)
    if r.returncode != 0:
        sys.exit('patched chunk does not parse: ' + r.stderr.decode()[:300])
    print("patched chunk parses OK")

    hexs = ''
    if os.path.exists(hexfile):
        hexs = open(hexfile).read().strip()
    harness = BOOT.HARNESS
    harness = harness.replace('%GAMESHIM%', 'false')
    harness = harness.replace('%UNKGLOBALS%', '{}')
    harness = harness.replace('%DEOB%', LB.embed(src.encode('latin-1')).decode('latin-1'))
    harness = harness.replace('%HEX%', repr(hexs))
    harness = harness.replace('%STRHEXS%', "''")
    harness = harness.replace('%ENTRYOVERRIDE%', "''")
    if '%STRHEXS_EARLY%' in harness:
        harness = harness.replace('%STRHEXS_EARLY%', "''")
    harness = harness.replace('local DEOBSRC = ', SER2 + DUMPER2 + '\nlocal DEOBSRC = ', 1)
    prog_run = ('''    if r2[1] then
        print("BOOT-OK: entry call completed (vm finished)")
        if type(r2[2]) == "function" then
            local r3 = table.pack(pcall(r2[2]))
            print("PROG-RUN ok=" .. tostring(r3[1])
                  .. (r3[1] and (" n=" .. tostring(r3.n)) or (" err=" .. tostring(r3[2]))))
        end
    end
elseif STRHEXS ~= "" then''')
    harness = harness.replace('''    if r2[1] then
        print("BOOT-OK: entry call completed (vm finished)")
    end
elseif STRHEXS ~= "" then''', prog_run, 1)
    rpath = os.path.join(OUT, stem + '_probe2_runner.luau')
    with open(rpath, 'w') as f:
        f.write(harness)
    print("runner:", rpath, "hex:", len(hexs) // 2, "bytes")
    try:
        run = subprocess.run([VC.LUAU, rpath], capture_output=True, timeout=secs)
        out = run.stdout.decode('latin-1', 'replace')
        err = run.stderr.decode('latin-1', 'replace')
        print("rc:", run.returncode)
    except subprocess.TimeoutExpired as e:
        out = (e.stdout or b'').decode('latin-1', 'replace')
        err = (e.stderr or b'').decode('latin-1', 'replace')
        print("TIMEOUT after %ds" % secs)
    if err:
        print("STDERR:", err[:300])

    dumps, probes, wins = [], [], []
    for line in out.splitlines():
        if line.startswith('__DUMP '):
            rest = line[7:]
            tag, _, js = rest.partition(' ')
            try:
                json.loads(js)
                dumps.append((tag, js))
            except Exception:
                pass
        elif line.startswith('__P '):
            probes.append(line)
        elif line.startswith('__WIN '):
            wins.append(line)
    with open(os.path.join(OUT, stem + '_probe2.jsonl'), 'w') as f:
        for tag, js in dumps:
            f.write(tag + '\t' + js + '\n')
    with open(os.path.join(OUT, stem + '_probe2.txt'), 'w') as f:
        f.write('\n'.join(probes) + '\n')
    with open(os.path.join(OUT, stem + '_probe2.win.txt'), 'w') as f:
        f.write('\n'.join(wins) + '\n')
    print("dumps:", len(dumps), "probes:", len(probes), "windows:", len(wins))


if __name__ == '__main__':
    main()
