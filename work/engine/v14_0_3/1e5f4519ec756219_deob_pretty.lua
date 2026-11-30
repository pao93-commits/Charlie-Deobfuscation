

return setfenv(function(...)
    return ZroiBxq(...)
end, setmetatable({ ["ZroiBxq"] = ... }, { __index = getfenv((...)) })) 