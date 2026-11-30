

return setfenv(function(...)
    return gzHSs(...)
end, setmetatable({ ["gzHSs"] = ... }, { __index = getfenv((...)) })) 