

return setfenv(function(...)
    return ZByZPCYP(...)
end, setmetatable({ ["ZByZPCYP"] = ... }, { __index = getfenv((...)) })) 