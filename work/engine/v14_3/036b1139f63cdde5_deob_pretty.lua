

return setfenv(function(...)
    return wWulO(...)
end, setmetatable({ ["wWulO"] = ... }, { __index = getfenv((...)) })) 