

return setfenv(function(...)
    return LsLehY(...)
end, setmetatable({ ["LsLehY"] = ... }, { __index = getfenv((...)) })) 