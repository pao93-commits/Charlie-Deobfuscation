

return setfenv(function(...)
    return BeYyDmT(...)
end, setmetatable({ ["BeYyDmT"] = ... }, { __index = getfenv((...)) })) 