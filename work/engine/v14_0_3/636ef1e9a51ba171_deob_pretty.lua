

return setfenv(function(...)
    return UeQdf(...)
end, setmetatable({ ["UeQdf"] = ... }, { __index = getfenv((...)) })) 