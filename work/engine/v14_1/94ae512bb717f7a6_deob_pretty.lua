

return setfenv(function(...)
    return ShJODDeS(...)
end, setmetatable({ ["ShJODDeS"] = ... }, { __index = getfenv((...)) })) 