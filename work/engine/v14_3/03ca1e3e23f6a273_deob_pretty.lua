

return setfenv(function(...)
    return tlrRRUH(...)
end, setmetatable({ ["tlrRRUH"] = ... }, { __index = getfenv((...)) })) 