

return setfenv(function(...)
    return RmPep(...)
end, setmetatable({ ["RmPep"] = ... }, { __index = getfenv((...)) })) 