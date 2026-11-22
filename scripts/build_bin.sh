#!/bin/sh
# Build bin/luau, bin/luau-ast, bin/luau-compile (Luau 0.739 + our patches).
# Survives sandbox recycle: source+build cache live under /home/z/my-project/luau-src.
set -x
SRC=/home/z/my-project/luau-src
BIN=/home/z/my-project/Charlie-Deobfuscation/luraph-deob/bin

if [ ! -d "$SRC/.git" ]; then
  git clone -q --depth 1 --branch 0.739 https://github.com/luau-lang/luau.git "$SRC" || exit 1
fi

mkdir -p "$BIN"
python3 /home/z/my-project/luraph-deob/scripts/build_luau_ours.py "$SRC" || exit 1
cmake --build "$SRC/build-ours" --target Luau.Compile.CLI --parallel "$(nproc)" || exit 1

cp "$BIN/luau.new" "$BIN/luau"
cp "$BIN/luau.new-ast" "$BIN/luau-ast"
cp "$SRC/build-ours/luau-compile" "$BIN/luau-compile"
chmod 755 "$BIN"/luau "$BIN"/luau-ast "$BIN"/luau-compile

echo 'print("BUILD-SMOKE-OK")' > /tmp/smoke.luau
"$BIN/luau" /tmp/smoke.luau
"$BIN/luau-compile" /tmp/smoke.luau > /dev/null && echo COMPILE-SMOKE-OK
echo ALL-DONE
