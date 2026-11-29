

return setfenv(function(...)
    return Wsihni(...)
end, setmetatable({ ["Wsihni"] = ... }, { __index = getfenv((...)) })) 