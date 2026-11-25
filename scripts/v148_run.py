#!/usr/bin/env python3
"""Run a Luraph v14.7 sample end-to-end: probe decompression, zstd offline
decompress, final runner, native run.

Usage: python3 scripts/v147_run.py <sample.lua> [--keep] [--timeout N]
Writes artifacts to work/v147/runs/<name>.* and prints the final run output.
"""
import json
import os
import subprocess
import sys

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
BIN = os.path.join(REPO, "bin", "luau")
RUNS = os.path.join(REPO, "work", "v148", "runs")
MAKE = os.path.join(REPO, "scripts", "v148_make_runner.py")
MARK = b"\x01@PROBE_DECOMPRESS_BUFFER@\x01"


def make_runner(sample, out, mode, parts_path=None):
    cmd = [sys.executable, MAKE, sample, out, mode]
    if parts_path:
        cmd.append(parts_path)
    r = subprocess.run(cmd, capture_output=True, text=True)
    if r.returncode != 0:
        print(r.stdout, r.stderr)
        raise SystemExit("make_runner failed")
    return out


def run_luau(path, timeout):
    try:
        r = subprocess.run([BIN, path], capture_output=True, timeout=timeout)
        return r.stdout, r.stderr, r.returncode
    except subprocess.TimeoutExpired as e:
        return e.stdout or b"", e.stderr or b"", -1


def parse_blobs(out):
    blobs = []
    i = 0
    while True:
        j = out.find(MARK, i)
        if j < 0:
            break
        p = j + len(MARK)
        a = out.index(b"@", p)
        idx = int(out[p:a])
        b2 = out.index(b"@", a + 1)
        ln = int(out[a + 1 : b2])
        assert out[b2 : b2 + 2] == b"@\x01", out[b2 : b2 + 4]
        blob = out[b2 + 2 : b2 + 2 + ln]
        blobs.append((idx, blob))
        i = b2 + 2 + ln
    return blobs


def zstd_decompress(blob):
    import zstandard

    dctx = zstandard.ZstdDecompressor()
    try:
        return dctx.decompress(blob, max_output_size=1 << 30)
    except zstandard.ZstdError:
        # streaming fallback for frames without content size
        buf = bytearray()
        with dctx.stream_reader(blob) as reader:
            while True:
                chunk = reader.read(1 << 20)
                if not chunk:
                    break
                buf.extend(chunk)
        return bytes(buf)


def main():
    args = [a for a in sys.argv[1:] if not a.startswith("--")]
    if not args:
        print(__doc__)
        return 2
    sample = os.path.abspath(args[0])
    timeout = 60
    for a in sys.argv[1:]:
        if a.startswith("--timeout="):
            timeout = int(a.split("=")[1])
    name = os.path.basename(sample).replace("sample_v148_", "").replace(".lua", "")
    os.makedirs(RUNS, exist_ok=True)
    probe = os.path.join(RUNS, f"probe_{name}.luau")
    final = os.path.join(RUNS, f"run_{name}.luau")
    parts_path = os.path.join(RUNS, f"parts_{name}.json")

    print(f"== probe run: {name}")
    make_runner(sample, probe, "probe")
    pout, perr, prc = run_luau(probe, timeout)
    blobs = parse_blobs(pout)
    print(f"   probe exit={prc} blobs={len(blobs)}")
    if perr.strip():
        print("   probe stderr:", perr.decode("utf8", "replace")[:300])

    parts = []
    for idx, blob in blobs:
        dec = zstd_decompress(blob)
        parts.append(dec)
        print(f"   blob{idx}: {len(blob)} -> {len(dec)} bytes (zstd ok)")
    if parts:
        with open(parts_path, "w") as f:
            json.dump([p.decode("latin1") for p in parts], f)
    else:
        with open(parts_path, "w") as f:
            f.write("[]")

    print(f"== final run: {name}")
    make_runner(sample, final, "final", parts_path)
    out, err, rc = run_luau(final, timeout)
    sys.stdout.write(out.decode("utf8", "replace"))
    if err.strip():
        sys.stdout.write("STDERR: " + err.decode("utf8", "replace")[:500] + "\n")
    print(f"   final exit={rc}")
    ok = rc == 0 and "[runner] payload finished ok=true" in out.decode("utf8", "replace")
    print(f"== RESULT {name}: {'OK' if ok else 'FAIL'} (rc={rc})")
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
