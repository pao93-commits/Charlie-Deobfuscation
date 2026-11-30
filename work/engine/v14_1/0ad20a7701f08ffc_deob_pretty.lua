

return setfenv(function(...)
    return xNNXc(...)
end, setmetatable({ ["xNNXc"] = ... }, { __index = getfenv((...)) })) 