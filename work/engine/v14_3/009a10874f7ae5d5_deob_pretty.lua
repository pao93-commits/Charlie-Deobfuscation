

return setfenv(function(...)
    return qXBomK(...)
end, setmetatable({ ["qXBomK"] = ... }, { __index = getfenv((...)) })) 