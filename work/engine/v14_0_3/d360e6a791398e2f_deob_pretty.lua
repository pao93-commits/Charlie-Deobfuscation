

return setfenv(function(...)
    return RASUYWvc(...)
end, setmetatable({ ["RASUYWvc"] = ... }, { __index = getfenv((...)) })) 