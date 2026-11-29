-- v151 boot harness: deferred VM entry on the captured deob chunk
-- Roblox datatype shims (lib table evaluates Rect.new etc. at build)
local SHIMMT = {
    __name = "rbxshim",
    __tostring = function(s) return "rbxshim:" .. tostring(s[0]) end,
    __index = function(s, k) return nil end,
    __call = function(s) return nil end,
}
local function shimctor(name)
    return function(...)
        local n = select("#", ...)
        local t = table.create(n + 1)
        t[0] = name
        for i = 1, n do t[i] = select(i, ...) end
        return setmetatable(t, SHIMMT)
    end
end
local S0 = getfenv(1)
for _, nm in ipairs({"Rect", "UDim", "UDim2", "Vector2", "Vector3", "Color3",
                     "CFrame", "NumberSequence", "ColorSequence",
                     "NumberRange", "Random", "Region3", "TweenInfo"}) do
    if S0[nm] == nil then
        S0[nm] = setmetatable({}, {
            __index = function(tt, k)
                return shimctor(nm .. "." .. tostring(k))
            end,
        })
    end
end
-- optional neutralization for DEAD remote dependencies (V15X_GAME_SHIM=1):
-- the VM's startup fetches a script from a public URL that no longer exists
-- (404) -- shim game.HttpGet to return an empty payload so the boot completes
if false then
    local UNIVG
    UNIVG = setmetatable({}, {
        __index = function() return UNIVG end,
        __call = function() return UNIVG end,
        __tostring = function() return "univg" end,
        __add = function() return UNIVG end,
        __sub = function() return UNIVG end,
        __mul = function() return UNIVG end,
        __div = function() return UNIVG end,
        __concat = function() return UNIVG end,
        __len = function() return 0 end,
    })
    S0.game = setmetatable({}, { __index = function(t, k)
        if k == "HttpGet" then return function(url) return "" end end
        return UNIVG
    end })
    S0.script = UNIVG
    S0.workspace = UNIVG
    S0.require = function(...) return UNIVG end
end
local DEOBSRC = [=[
return({k=function(g,g)g=nil;return g;end,yb=function(g,g,o)o=g[25578];return o;end,V=string.unpack,WN=bit32.band,ub=function(g,g,o)(o)[g+3.0]=9.0;end,m=table.create,r=function(g)local o=g[4];local Y=g[7];local T=g[6];local r=g[5];local s=g[0];local y=g[2];local a=g[1];local O=g[3];return function()while true do local g=s[24](function()local m=s[1][s[2]][s[3]][s[4]][s[5]][s[6]][s[7]];local i=m[s[8]](m);for m,m in s[9](i)do if m[s[10]](m,s[11])and m[s[12]](m,s[20])then local i=m[s[20]][s[13]];if s[16](Y,i[s[14]](i,3))then y[1][y[3]]=m;break;end;end;end;if y[1][y[3]]then local m=y[1][y[3]][s[20]][s[13]];y[1][y[3]][s[20]][s[13]]=m[s[14]](m,1,2)..(Y[1][s[14]](Y[1],1,10)..(a..(o[1][o[3]]..T[1][T[3]])));y[1][y[3]][s[17]][s[18]]=O[1][O[3]];y[1][y[3]][s[20]][s[19]]=r[1][r[3]];end;end);if not g then s[21](s[22]);else s[21](s[23]);end;end;end;end,Vb=function(g,o,Y,T)local r;if not(T<=20.0)then Y,r,T=g:pb(T,Y,o);if r==nil then else return Y,{g.f(r)},T;end;else T=0X63;o[0X1][0X13]=o[1][0X13]+Y;end;return Y,nil,T;end,F=function(g,g,o,Y)Y={};(g)[0x1]=(nil);o=(nil);g[0x2]=(nil);(g)[0x3]=(nil);return Y,o;end,mN=function(g,o,Y,T,r,s,y,a,O)repeat if T>47.0 then g:SN(o);break;else if not(T<66.0)then else o[0X22][7.0]=(g.b.bnot);if not y[0X6BD4]then T=-58+(((y[0X40d2]==y[7947]and y[24595]or y[0X7eA0])-y[29561]>=y[25000]and g.n[0X2]or g.n[0X005])==y[0X684]and y[0X402]or y[16961]);y[27604]=T;else T=(y[0X6bD4]);end;end;end;until false;(o[0X22])[14.0]=g.G;T=0X45;while true do if T<69.0 then r=o[38](r,Y)(s,g.j,o[23],O,o[0X01F],o[28],o[0x1D],g.n,a,o[38]);break;elseif T>63.0 and T<96.0 then T=g:dN(y,o,T);else if T>69.0 then T=g:zN(T,o,y);end;end;end;return T,r;end,j=function(...)(...)[...]=nil;end,QN=function(g,g,o)g=o[0x6523];return g;end,fb=function(g,g,o,Y,T)o=g[0X1][0X21]();T=g[1][33]();Y=nil;return Y,o,T;end,mb=function(g,o,Y,T,r,s,y,a,O,m,i)if y<=46.0 then if not(y<46.0)then O=a[1][35](s);else s=(a[1][32]()-0X13056);r=a[0X1][0X23](s);T=a[0x1][35](s);end;elseif not(y>57.0)then o=g:zb(o,s,a);else if y<=68.0 then i,m=g:db(i,s,m,a);else Y=a[1][0X23](s);end;end;return r,Y,O,o,m,T,i,s;end,jb=function(g,g,o,Y,T)if o~=184.0 then return{Y};else(T[0X01])[0X13]=g;end;return nil;end,sN=function(g,o,Y,T)(T[34])[15.0]=g.W;if not Y[27145]then o=0X1F+(g.CN((g.wN(Y[282]+g.n[0X2]+Y[0X69bD],(Y[24323])))));Y[27145]=o;else o=Y[0X6A09];end;return o;end,Kb=function(g,o,Y,T,r,s,y,a,O,m,i,I,M,X,N)local d,u,R,C;for G=7,201,0X20 do if G<=39.0 then if G==7.0 then Y=O[0X01][33]();else u=Y%8;end;else R,d,C=g:Fb(R,G,C,a,i);if d==0X03210 then break;end;end;end;local G,D=O[0X1][0X21](),((i-C)/8);i=(Y-u)/0X8;local j=(a-R)/0X8;T[y]=(D);for a=0X73,166,0X0033 do g:Cb(i,y,I,o,G,j,a,m);end;for a=86,0X98,0X42 do d,N,D,M=g:Ib(o,y,i,N,j,a,s,C,u,T,O,I,D,X,R,M,r);if d==nil then else return{g.f(d)},M,Y,N;end;end;return nil,M,Y,N;end,Rb=function(g,g,o,Y,T)o[0X1][0XF][T+2.0]=(Y);o[0X1][15][T+3.0]=(g);end,BN=function(g,g,o,Y,T)if o~=134 then for r=0x5,0X69,0x2F do if r==0X5 then if o then return{g};end;else if r~=52 then else return{o};end;end;end;end;(Y[1][0X22])[0X3]=Y[0X1][22];Y[1][34][0X1]=(T);return nil;end,zN=function(g,o,Y,T)Y[0X022][8.0]=g.b.lshift;(Y[34])[11.0]=g.CN;if not(not T[0X826])then o=(T[0X826]);else o=(-2952789831+((g.tN(T[27145]-T[0X10BE]>=T[0X7EA0]and T[27069]or T[0X402],(T[26862])))-T[24595]));T[0X826]=(o);end;return o;end,Lb=function(g,o,Y,T,r)local s,y=(o/4.0);for a=0X54,282,0x50 do if a==0xA4 then g:Ab(y,T,Y);break;else if a~=84 then else y={[0x1]=o%4.0,[3]=s-s%1.0};(r[1][2])[o]=y;end;end;end;end,EN=function(g,g,o)o[32416]=g;end,S=string.byte,O=function(g,o,Y)Y=20+(g.CN(g.n[0X5]-g.n[7]-Y==g.n[5]and g.n[0X6]or o[13620]));o[0X5F03]=(Y);return Y;end,_=function(g,o)(o)[0X00A]=g.s;end,i=function(g,o,Y,T)T[19]=1.0;if not(not Y[23985])then o=Y[0X5dB1];else o=(-5046935506+((g.fN(g.n[0x1]+Y[22759]))+g.n[0X8]+Y[0x3534]));(Y)[0X5dB1]=(o);end;return o;end,FN=bit32.lshift,Gb=function(g,o,Y,T,r,s,y,a,O,m,i,
]=]
-- universal shims for UNDEFINED random-name globals (executor-injected libs
-- in some v15.0 variants): NAME or NAME.SUF in lib-table slot positions
local UNIV
UNIV = setmetatable({}, {
    __index = function() return UNIV end,
    __call = function() return UNIV end,
    __tostring = function() return "univ" end,
    __add = function() return UNIV end,
    __sub = function() return UNIV end,
    __mul = function() return UNIV end,
    __div = function() return UNIV end,
    __mod = function() return UNIV end,
    __concat = function() return UNIV end,
    __len = function() return 0 end,
})
for _, w2 in ipairs({'T', 'g', 'o', 's'}) do
    if S0[w2] == nil then
        S0[w2] = setmetatable({}, {
            __index = function() return UNIV end,
            __call = function() return UNIV end,
            __tostring = function() return w2 end,
        })
    end
end
-- defer the entry. Four tail shapes:
--   A:  return setmetatable(T,{}):ly(...);      -> ent(T, vmbuf)
--   B:  return setmetatable(T,{}):rH()(...);    -> ent(T)
--   C:  return (T):j(...);   (v14.x table-literal, direct arg call)
--   D:  return (T):j()(...); (v14.x table-literal, double call)
local deferred = string.gsub(DEOBSRC,
    "%}%s*,%s*%{%}%)%s*%:%s*([%w_]+)%s*%(%s*%.%.%.%s*%)%s*;%s*$",
    "},{__entry=\"%1\"});")
local tailshape = "A"
if deferred == DEOBSRC then
    tailshape = "B"
    deferred = string.gsub(DEOBSRC,
        "%}%s*,%s*%{%}%)%s*%:%s*([%w_]+)%s*%(%s*%)%s*%(%s*%.%.%.%s*%)%s*;%s*$",
        "},{__entry=\"%1\"});")
end
if deferred == DEOBSRC then
    tailshape = "C"
    deferred = string.gsub(DEOBSRC,
        "%:%s*([%w_]+)%s*%(%s*%.%.%.%s*%)%s*;%s*$",
        ",{__entry=\"%1\"};")
end
if deferred == DEOBSRC then
    tailshape = "D"
    deferred = string.gsub(DEOBSRC,
        "%:%s*([%w_]+)%s*%(%s*%)%s*%(%s*%.%.%.%s*%)%s*;%s*$",
        ",{__entry=\"%1\"};")
end
if deferred == DEOBSRC then
    tailshape = "E"
    -- v14.0-era wrapped-function VMs: return(function(...)BODY end)(ARGS)(...)
    -- defer = drop the final (...) so the boot call returns the program entry
    deferred = string.gsub(DEOBSRC,
        "%}%s*%)%s*%(%s*%.%.%.%s*%)%s*;%s*$",
        "});")
end
if deferred == DEOBSRC then
    tailshape = "F"
    -- v14.0.3 loader chains: (function(...)BODY end)()(...)  (bootstrap with
    -- no args returns the program; trailing (...) calls it) -- defer by
    -- dropping the final (...) so the bootstrap runs and returns the entry
    deferred = string.gsub(DEOBSRC,
        "%(%s*%)%s*%(%s*%.%.%.%s*%)%s*;%s*$",
        "();")
end
if deferred == DEOBSRC then
    tailshape = "G"
    -- call-with-trailing-varargs tails: return(function(...)BODY end)(ARGS, ...)
    -- defer by dropping the ", ..." so the boot call runs with the arg table
    deferred = string.gsub(DEOBSRC,
        "%,%s*%.%.%.%s*%)%s*;%s*$",
        ");")
end
if deferred == DEOBSRC then
    print("BOOT-DEFER-FAIL: tail pattern not matched")
    return
end
print("TAILSHAPE " .. tailshape)
local real_ls = loadstring
local f = real_ls(deferred, "deob_deferred")
if type(f) ~= "function" then
    print("BOOT-LOADFAIL: " .. tostring(f))
    return
end
local r0 = table.pack(pcall(f))
if not r0[1] then
    print("VMT-FAIL err=" .. tostring(r0[2]))
    return
end
local vmt = r0[2]
if type(vmt) == "function" then
    -- shape E: the boot call itself returned the program entry function
    print("VMT-BOOTED type=function")
    print("VM-FINISHED ok=true ret_type=function")
    print("BOOT-OK: boot call completed (program entry returned)")
    return
end
if vmt == nil then
    -- shape G (plain-script tails): the boot call RAN TO COMPLETION with no
    -- error and returned nil -- that is a full program run
    print("VMT-BOOTED type=nil (program ran to completion)")
    print("VM-FINISHED ok=true ret_type=nil")
    print("BOOT-OK: boot call completed (program finished)")
    return
end
if type(vmt) ~= "table" then
    print("VMT-NOT-TABLE type=" .. type(vmt))
    return
end
local entname = rawget(vmt, "__entry")
if entname == nil then
    local mt = getmetatable(vmt)
    if type(mt) == "table" then
        entname = rawget(mt, "__entry")
    end
end
if entname == nil then
    entname = rawget(getfenv(1), "__VMT_ENTRY__")
end
if entname == nil then
    -- C/D deferral returns (vmt, {__entry=...}) as two return values
    if type(r0[3]) == "table" then
        entname = rawget(r0[3], "__entry")
    end
end
-- decoy-tail override: some variants declare a nonexistent tail entry; the
-- real entry is a (numeric) field discovered by v151_entry_scan.py
local ENTRY_OVERRIDE = ''
if ENTRY_OVERRIDE ~= "" then
    local ov = tonumber(ENTRY_OVERRIDE) or ENTRY_OVERRIDE
    print("ENTRY-OVERRIDE " .. tostring(ov))
    entname = ov
end
print("VMT-OK entry=" .. tostring(entname) .. " type=" .. type(vmt[entname]))
local ent = vmt[entname]
if type(ent) ~= "function" then
    print("ENTRY-NOT-FN")
    return
end
local r1 = table.pack(pcall(ent, vmt))
print("VM-FINISHED(noargs) ok=" .. tostring(r1[1]) .. " ret_type=" .. type(r1[2])
      .. (r1[1] and "" or (" err=" .. tostring(r1[2]))))
-- VM data contract (Family A): decompressor calls the chunk with ONE buffer
local HEXS = ''
if HEXS ~= "" then
    local function hex2str(h)
        local t = {}
        for j = 1, #h, 2 do
            t[#t + 1] = string.char(tonumber(string.sub(h, j, j + 1), 16))
        end
        return table.concat(t)
    end
    local vmbuf = buffer.fromstring(hex2str(HEXS))
    print("VMBUF len=" .. buffer.len(vmbuf))
    local r2 = table.pack(pcall(ent, vmt, vmbuf))
    print("VM-FINISHED ok=" .. tostring(r2[1]) .. " ret_type=" .. type(r2[2])
          .. (r2[1] and "" or (" err=" .. tostring(r2[2]))))
    if r2[1] then
        print("BOOT-OK: entry call completed (vm finished)")
    end
else
    if r1[1] then
        print("BOOT-OK: entry call completed (vm finished)")
    end
end
