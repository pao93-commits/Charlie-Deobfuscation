

return setfenv(function(...)
    return ZIOnA(...)
end, setmetatable({ ["ZIOnA"] = ... }, { __index = getfenv((...)) })) 