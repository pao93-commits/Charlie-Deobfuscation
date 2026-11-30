

return setfenv(function(...)
    return eJoHFa(...)
end, setmetatable({ ["eJoHFa"] = ... }, { __index = getfenv((...)) })) 