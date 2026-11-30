

return setfenv(function(...)
    return qqEfTo(...)
end, setmetatable({ ["qqEfTo"] = ... }, { __index = getfenv((...)) })) 