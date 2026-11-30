

return setfenv(function(...)
    return GmNKEVY(...)
end, setmetatable({ ["GmNKEVY"] = ... }, { __index = getfenv((...)) })) 