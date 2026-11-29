

return setfenv(function(...)
    return rNZKQLInv(...)
end, setmetatable({ ["rNZKQLInv"] = ... }, { __index = getfenv((...)) })) 