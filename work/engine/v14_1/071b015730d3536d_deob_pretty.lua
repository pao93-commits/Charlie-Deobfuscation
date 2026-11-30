

return setfenv(function(...)
    return MbPwyG(...)
end, setmetatable({ ["MbPwyG"] = ... }, { __index = getfenv((...)) })) 