

return setfenv(function(...)
    return TWBEe(...)
end, setmetatable({ ["TWBEe"] = ... }, { __index = getfenv((...)) })) 