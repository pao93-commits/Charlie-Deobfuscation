

return setfenv(function(...)
    return zGrfrs(...)
end, setmetatable({ ["zGrfrs"] = ... }, { __index = getfenv((...)) })) 