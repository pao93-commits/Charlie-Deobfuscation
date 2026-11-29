

return setfenv(function(...)
    return qQHundya(...)
end, setmetatable({ ["qQHundya"] = ... }, { __index = getfenv((...)) })) 