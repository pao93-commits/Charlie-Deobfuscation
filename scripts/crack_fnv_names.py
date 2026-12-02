#!/usr/bin/env python3
"""Crack the FNV-1a name tables hidden in the Luraph anti-tamper reconstruction
(luraph-deob-restored/samples/anti_tamper/ac.lua-1.txt).

fnv1a(text) in the recon: FNV_OFFSET 2166136261, FNV_PRIME 16777619, final XOR
1130359231, all mod 2^32, over string.byte(text, 1, -1).

Cracks:
  1. hashCheck required member-name sets for utf8(3) / math(3) / debug(5) / task(2)
  2. BLACKLISTED_GLOBAL_HASHES (32 entries, value = unknown tag bytes)
"""
import re, sys, json

SRC = '/home/z/my-project/luraph-deob-restored/samples/anti_tamper/ac.lua-1.txt'

OFF, PRIME, FIN = 2166136261, 16777619, 1130359231
M32 = 0xFFFFFFFF

def fnv1a(text: str) -> int:
    h = OFF
    for b in text.encode('utf-8'):
        h = ((h ^ b) * PRIME) & M32
    return h ^ FIN

src = open(SRC).read()

# ---- 1. hashCheck tables ----------------------------------------------------
sets = {}
for m in re.finditer(r'hashCheck\((\w+),\s*\{([^}]*)\}\)', src):
    lib = m.group(1)
    hashes = [int(x) for x in re.findall(r'\[(\d+)\]', m.group(2))]
    sets[lib] = hashes
print('hashCheck sets:', json.dumps(sets))

# candidates: every plausible library member name
CANDIDATES = []
# stdlib members
std = {
 'utf8': 'char codepoint len offset codes graphemes nfcnormalize nfdnormalize charpattern'.split(),
 'math': 'abs acos asin atan atan2 ceil clamp cos cosh deg exp floor fmod frexp huge ldexp log log10 max min modf pi pow rad random randomseed round sign sin sinh sqrt tan tanh exp'.split(),
 'debug': 'info traceback getlocal setlocal getupvalue setupvalue getregistry upvalueid upvaluejoin gethook sethook getmetatable setmetatable getproto getprotos getstack setstack'.split(),
 'task': 'wait spawn defer delay cancel synchronize desynchronize'.split(),
}
# also generic dictionary of API-ish names seen across roblox/luau/executor land
EXTRA = '''new destroy GetService FindFirstChild WaitForChild IsA GetChildren GetDescendants Clone
GetPropertyChangedSignal PropertyChangedSignal GetAttribute SetAttribute
readu8 writeu8 readi8 writei8 readi16 writei16 readu16 writeu16 readi32 writei32 readu32 writeu32
readf32 writef32 readf64 writef64 readstring writestring readbits writebits copy fill create len tostring fromstring
insert remove concat clear move find pack unpack create sort
format match gmatch gsub sub rep upper lower len byte char find pack unpack reverse
info traceback
wait spawn defer delay cancel synchronize desynchronize
NextInteger NextNumber NextUnitVector Shuffle Clone
Abs Ceil Floor Sign Dot Cross Angle FuzzyEq Lerp Max Min Magnitude Unit X Y Z
FromAxis FromNormalId lookAt lookAlong fromEulerAnglesXYZ fromEulerAnglesYXZ fromOrientation fromAxisAngle
fromRotationBetweenVectors fromMatrix fromEulerAngles Inverse Orthonormalize ToWorldSpace ToObjectSpace
ToEulerAnglesXYZ ToEulerAnglesYXZ PointToWorldSpace PointToObjectSpace VectorToWorldSpace VectorToObjectSpace
ToEulerAngles GetComponents ToOrientation ToAxisAngle AngleBetween Position LookVector RightVector UpVector
fromScale fromOffset Width Height Scale Offset
Lerp SetControlPoints GetControlPoints GetControlPoint GetLength GetBoundingRect GetMaxControlPoints
GetPositionOnCurve GetPositionOnCurveArcLength GetTangentOnCurve GetTangentOnCurveArcLength
UpdateControlPoint InsertControlPoint RemoveControlPoint
normalize nfcnormalize nfdnormalize graphemes
spawn defer delay cancel
loadstring require print warn error assert pcall xpcall select next pairs ipairs rawlen rawget rawset rawequal
getmetatable setmetatable tonumber tostring type typeof getfenv setfenv unpack
bor band bxor bnot lshift rshift lrotate rrotate countlz countrz arshift byteswap replace
identifyexecutor getexecutorname gethui setfpscap getfpscap setthreadidentity getthreadidentity
rconsoleprint rconsoleclear rconsoleinfo rconsolewarn rconsoleerr
writefile readfile isfile isfolder listfiles delfile delfolder makefolder appendfile
http_request request syn crypt setclipboard queue_on_teleport getgenv getrenv gethenv
hookfunction hookmetamethod newcclosure messagebox fireclickdetector firetouchinterest
getgc getconnections getloadedmodules getcallingscript getscripts getsenv checkcaller
islclosure iscclosure is_l_closure is_c_closure isexecutorclosure isclosure
getconstants getconst getprotos getproto getupvalues getupvalue setupvalue setconstant
getbytecodemap getfunctionbytecode dumpbytecode
callstack getcallstack setstack getstack
decompile disassemble
messagebox promptasync
game workspace script Enum Instance Vector3 Vector2 CFrame UDim UDim2 Color3 Rect Ray
Path2DControlPoint Random task debug utf8 math string table bit32 buffer coroutine os
tick time wait spawn delay elapsedTime DateTime
Table FindService CoreGui Players RunService HttpService TweenService
xpcall pcall error assert
getnamecallmethod namecall newcclosure setnamecallmethod
keysystem getcustomasset getidentity setidentity
cache_replace cache_invalidate is_cached file_hash
connect Disconnect Fire
骨质'''.split()
CANDIDATES = sorted(set([c for v in std.values() for c in v] + EXTRA))

for lib, hashes in sets.items():
    table = {fnv1a(c): c for c in CANDIDATES}
    print(f'--- {lib} requires {len(hashes)} names:')
    for h in hashes:
        print(f'  {h} -> {table.get(h, "???UNKNOWN???")}')

# ---- 2. blacklist ------------------------------------------------------------
bm = re.search(r'BLACKLISTED_GLOBAL_HASHES\s*=\s*\{(.*?)\}', src, re.S)
pairs = re.findall(r'\[(\d+)\]\s*=\s*(\d+)', bm.group(1))
black = {int(h): int(v) for h, v in pairs}
print(f'\nblacklist: {len(black)} entries; tag-byte values: {sorted(set(black.values()))}')

table = {}
# huge candidate name pool
POOL = set(CANDIDATES)
POOL |= set('''__PID __ENT __PLAST __SKIPP __PF __PA __PK __SPIN __P2SNAP __GETGENV __H __RUN __SHIELD
__CFG __P2D __CHUNKS __RAW __UNICODE __ROBLOX __MARK __SOURCE __LPH _G _VERSION
LPH_NO_VIRTUALIZE LPH_JIT LPH_JIT_MAX LPH_CRASH LPH_OBFUSCATED LPH_ENCSTR LPH_STRING LPH_VM
getfenv setfenv pcall xpcall typeof type
HEADERS saveinstance get_runnning_scripts getrunningscripts
hooksignal signal firedelay
setrenderproperty getrenderproperty
setfpscap getfpscap fpscap
rconsoleinput printconsole consoleinput
getcustomasset getassets
cookieb64 savecookies loadcookies
requestfunc httpget httpost gethttp
websocket websocket_connect websocket_send websocket_close
clonefunction getfunctionhash
getscriptclosure getscriptbytecode
is_ro_blox isroblox isluau
lclosure cclosure l_is_closure c_is_closure
netmessage net_send
runtimelib runtime
Timer executor
$$__flag $__flag
JSONEncode JSONDecode
allevents fireevent firesignal
getprops setprops
setimmune getimmune
unwrap wrap
setos settime
fire proxify
luraph _luraph Luraph
__lph_newuserdata __lph_setro'''.split())
for c in POOL:
    table[fnv1a(c)] = c
hits = {h: table.get(h) for h in black}
unknown = [h for h, n in hits.items() if n is None]
print('cracked blacklist names:')
for h, n in sorted(hits.items(), key=lambda kv: str(kv[1])):
    print(f'  {h} = {n}')
print('unknown:', len(unknown))
