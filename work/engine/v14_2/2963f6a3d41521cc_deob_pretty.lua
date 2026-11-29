

return setfenv(function(...)
    return gCWVQ(...)
end, setmetatable({ ["gCWVQ"] = ... }, { __index = getfenv((...)) })) 