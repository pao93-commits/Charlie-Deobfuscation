

return setfenv(function(...)
    return pCAPL(...)
end, setmetatable({ ["pCAPL"] = ... }, { __index = getfenv((...)) })) 