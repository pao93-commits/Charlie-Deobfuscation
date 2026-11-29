

return setfenv(function(...)
    return IOPkt(...)
end, setmetatable({ ["IOPkt"] = ... }, { __index = getfenv((...)) })) 