

return setfenv(function(...)
    return foyEEc(...)
end, setmetatable({ ["foyEEc"] = ... }, { __index = getfenv((...)) })) 