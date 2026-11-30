

return setfenv(function(...)
    return nlilchDkB(...)
end, setmetatable({ ["nlilchDkB"] = ... }, { __index = getfenv((...)) })) 