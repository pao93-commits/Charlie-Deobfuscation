

return setfenv(function(...)
    return YJWaL(...)
end, setmetatable({ ["YJWaL"] = ... }, { __index = getfenv((...)) })) 