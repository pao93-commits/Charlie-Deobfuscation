

return setfenv(function(...)
    return IDTyF(...)
end, setmetatable({ ["IDTyF"] = ... }, { __index = getfenv((...)) })) 