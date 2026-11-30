

return setfenv(function(...)
    return gsbKeLs(...)
end, setmetatable({ ["gsbKeLs"] = ... }, { __index = getfenv((...)) })) 