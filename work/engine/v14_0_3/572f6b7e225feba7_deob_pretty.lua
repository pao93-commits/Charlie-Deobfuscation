

return setfenv(function(...)
    return EBMkIT(...)
end, setmetatable({ ["EBMkIT"] = ... }, { __index = getfenv((...)) })) 