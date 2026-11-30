

return setfenv(function(...)
    return lwolouw(...)
end, setmetatable({ ["lwolouw"] = ... }, { __index = getfenv((...)) })) 