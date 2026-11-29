

return setfenv(function(...)
    return VeKBSy(...)
end, setmetatable({ ["VeKBSy"] = ... }, { __index = getfenv((...)) })) 