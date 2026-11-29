

return setfenv(function(...)
    return ZfHMGi(...)
end, setmetatable({ ["ZfHMGi"] = ... }, { __index = getfenv((...)) })) 