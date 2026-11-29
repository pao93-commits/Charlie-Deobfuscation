

return setfenv(function(...)
    return vbSyznWW(...)
end, setmetatable({ ["vbSyznWW"] = ... }, { __index = getfenv((...)) })) 