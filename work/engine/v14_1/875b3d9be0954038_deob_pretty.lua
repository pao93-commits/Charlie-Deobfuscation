

return setfenv(function(...)
    return ntdZm(...)
end, setmetatable({ ["ntdZm"] = ... }, { __index = getfenv((...)) })) 