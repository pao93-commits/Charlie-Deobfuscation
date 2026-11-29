

return setfenv(function(...)
    return sICOL(...)
end, setmetatable({ ["sICOL"] = ... }, { __index = getfenv((...)) })) 