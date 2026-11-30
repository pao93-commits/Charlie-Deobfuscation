

return setfenv(function(...)
    return DrSvD(...)
end, setmetatable({ ["DrSvD"] = ... }, { __index = getfenv((...)) })) 