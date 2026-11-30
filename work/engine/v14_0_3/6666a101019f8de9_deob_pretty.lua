

return setfenv(function(...)
    return KJaGwL(...)
end, setmetatable({ ["KJaGwL"] = ... }, { __index = getfenv((...)) })) 