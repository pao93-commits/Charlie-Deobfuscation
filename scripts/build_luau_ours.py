#!/usr/bin/env python3
"""build_luau_ours.py -- build bin/luau from Luau source with OUR patches:

1. vector metatable left writable (lveclib.cpp) -- same as Tweety0ff's
   build_luau.py; envlog installs Roblox's Vector3 members on it.
2. Repl.cpp registers a global `__lph_setro(table, readonly)` hook so
   envlog.luau can unlock the REAL stdlib tables, replace specific members
   in place (caps, deterministic random, clock scaling) and re-lock them.
   In-place value replacement preserves pairs() iteration order -- a fresh
   copy of a library iterates in a DIFFERENT order, and Luraph's anti-tamper
   hash-checks walk pairs(lib) order to build stage keys.
"""
import os
import shutil
import subprocess
import sys

SRC = sys.argv[1] if len(sys.argv) > 1 else "/tmp/lsrc"
BIN = "/home/z/my-project/Charlie-Deobfuscation/luraph-deob/bin"

FREEZE = '    lua_setreadonly(L, -1, true);\n    lua_pop(L, 1); // pop the metatable\n'
PATCHED = '    // deobf: left writable, envlog.luau adds Roblox\'s Vector3 members\n    lua_pop(L, 1); // pop the metatable\n'

REPL_ANCHOR = '''    static const luaL_Reg funcs[] = {
        {"loadstring", lua_loadstring},
        {"collectgarbage", lua_collectgarbage},
'''
REPL_PATCHED = '''    static const luaL_Reg funcs[] = {
        {"__lph_setro", lphsetro},
        {"loadstring", lua_loadstring},
        {"collectgarbage", lua_collectgarbage},
'''
GUV_ANCHOR = '''void setupState(lua_State* L)
{'''
GUV_FUNC = '''// deobf hook (session20): expose upvalues of a Luau closure so the static
// simulator can replicate lazy-table __index state without running ly().
static int lphgetupvalue(lua_State* L)
{
    luaL_checktype(L, 1, LUA_TFUNCTION);
    int n = (int)luaL_checkinteger(L, 2);
    const char* name = lua_getupvalue(L, 1, n);
    if (name == NULL)
    {
        lua_pushnil(L); // name
        lua_pushnil(L); // value
        return 2;
    }
    // lua_getupvalue pushed the value; insert the name beneath it
    lua_pushstring(L, name);
    lua_insert(L, -2);
    return 2; // name, value
}

static int lphsetupvalue(lua_State* L)
{
    luaL_checktype(L, 1, LUA_TFUNCTION);
    int n = (int)luaL_checkinteger(L, 2);
    luaL_checkany(L, 3);
    lua_pushvalue(L, 3);
    const char* name = lua_setupvalue(L, 1, n);
    if (name == NULL)
        lua_pop(L, 1);
    lua_pushstring(L, name ? name : "");
    return 1;
}

void setupState(lua_State* L)
{'''
GUV_REG_ANCHOR = '        {"__lph_setro", lphsetro},'
GUV_REG = '''        {"__lph_getupvalue", lphgetupvalue},
        {"__lph_setupvalue", lphsetupvalue},
        {"__lph_setro", lphsetro},'''

REPL_SCOPE_ANCHOR = 'void setupState(lua_State* L)\n{'
REPL_SCOPE_PATCHED = '''// deobf hook: unlock/lock a table (envlog mutates REAL stdlib tables in
// place -- value replacement preserves pairs() iteration order, a fresh
// copy does not; Luraph hash-checks pairs(lib) order for stage keys)
static int lphsetro(lua_State* L)
{
    luaL_checktype(L, 1, LUA_TTABLE);
    lua_setreadonly(L, 1, lua_toboolean(L, 2) != 0);
    return 0;
}

void setupState(lua_State* L)
{'''


NUD_ANCHOR = 'static const luaL_Reg base_funcs[] = {'
NUD_FUNC = '''// deobf hook (session13): REAL userdata with a Luau-controlled metatable.
// Table-backed stubs can never answer type(x)=="userdata" / typeof(x)==
// "Instance" / tostring(x)==x.Name -- exactly why v15.2 died at the
// Folder/ScreenGui/Frame/Path2D probe. The env supplies the metatable
// (locked, with __type/__tostring/__index behavior); we just wrap a real
// userdata in it.
static int lphnewuserdata(lua_State* L)
{
    luaL_checktype(L, 1, LUA_TTABLE);
    lua_newuserdata(L, 1);
    lua_pushvalue(L, 1);
    lua_setmetatable(L, -2);
    return 1;
}

static const luaL_Reg base_funcs[] = {
        {"__lph_newuserdata", lphnewuserdata},'''


def patch_lbaselib(src):
    path = os.path.join(src, "VM", "src", "lbaselib.cpp")
    text = open(path, encoding="utf-8").read()
    if "__lph_newuserdata" in text:
        print("[*] lbaselib patch already applied")
        return
    if text.count(NUD_ANCHOR) != 1:
        sys.exit("[!] lbaselib.cpp funcs anchor changed upstream")
    text = text.replace(NUD_ANCHOR, NUD_FUNC, 1)
    open(path, "w", encoding="utf-8", newline="\n").write(text)
    print("[+] lbaselib __lph_newuserdata patch applied")


def patch_maxcalls(src):
    path = os.path.join(src, "VM", "include", "luaconf.h")
    text = open(path, encoding="utf-8").read()
    old = "#define LUAI_MAXCALLS 20000"
    new = "#define LUAI_MAXCALLS 20100"
    if new in text:
        print("[*] LUAI_MAXCALLS already 20100")
        return
    if old not in text:
        print("[!] luaconf.h LUAI_MAXCALLS anchor not found (skipping)")
        return
    open(path, "w", encoding="utf-8", newline="\n").write(text.replace(old, new, 1))
    print("[+] LUAI_MAXCALLS 20000 -> 20100")


def patch_vector(src):
    path = os.path.join(src, "VM", "src", "lveclib.cpp")
    text = open(path, encoding="utf-8").read()
    if PATCHED in text:
        print("[*] vector patch already applied")
        return
    if text.count(FREEZE) != 1:
        sys.exit("[!] lveclib.cpp changed upstream")
    open(path, "w", encoding="utf-8", newline="\n").write(text.replace(FREEZE, PATCHED))
    print("[+] vector patch applied")


def patch_repl(src):
    path = os.path.join(src, "CLI", "src", "Repl.cpp")
    text = open(path, encoding="utf-8").read()
    if "__lph_setro" in text:
        print("[*] repl patch already applied")
        return
    if text.count(REPL_ANCHOR) != 1 or text.count(REPL_SCOPE_ANCHOR) != 1:
        sys.exit("[!] Repl.cpp changed upstream")
    text = text.replace(REPL_SCOPE_ANCHOR, REPL_SCOPE_PATCHED)
    text = text.replace(REPL_ANCHOR, REPL_PATCHED)
    if text.count(GUV_ANCHOR) == 1:
        text = text.replace(GUV_ANCHOR, GUV_FUNC, 1)
    if text.count(GUV_REG_ANCHOR) == 1:
        text = text.replace(GUV_REG_ANCHOR, GUV_REG, 1)
    if "__lph_getupvalue" in text and "lphgetupvalue(lua_State" in text:
        print("[+] __lph_getupvalue hook present")
    else:
        sys.exit("[!] getupvalue patch failed to apply")
    open(path, "w", encoding="utf-8", newline="\n").write(text)
    print("[+] repl patch applied")


def main():
    patch_vector(SRC)
    patch_repl(SRC)
    patch_lbaselib(SRC)
    patch_maxcalls(SRC)
    build = os.path.join(SRC, "build-ours")
    if not os.path.isdir(os.path.join(build, "CMakeFiles")):
        subprocess.run(["cmake", "-S", SRC, "-B", build, "-DCMAKE_BUILD_TYPE=Release",
                        "-DLUAU_BUILD_TESTS=OFF",
                        "-DCMAKE_C_FLAGS_RELEASE=-O2 -DNDEBUG",
                        "-DCMAKE_CXX_FLAGS_RELEASE=-O2 -DNDEBUG"], check=True)
    subprocess.run(["cmake", "--build", build, "--target", "Luau.Repl.CLI", "Luau.Ast.CLI",
                    "--parallel", str(os.cpu_count() or 2)], check=True)
    for f in ("luau", "luau-ast"):
        srcf = os.path.join(build, f)
        dst = os.path.join(BIN, f + ".new")
        shutil.copy2(srcf, dst)
        os.chmod(dst, 0o755)
    print("[+] built; binaries at bin/luau.new bin/luau.new-ast")


if __name__ == "__main__":
    main()
