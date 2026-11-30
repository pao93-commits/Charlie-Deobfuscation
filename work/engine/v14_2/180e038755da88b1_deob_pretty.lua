

return setfenv(function(...)
    return wrlfshVB(...)
end, setmetatable({ ["wrlfshVB"] = ... }, { __index = getfenv((...)) })) 