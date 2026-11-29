

return setfenv(function(...)
    return BDMsNo(...)
end, setmetatable({ ["BDMsNo"] = ... }, { __index = getfenv((...)) })) 