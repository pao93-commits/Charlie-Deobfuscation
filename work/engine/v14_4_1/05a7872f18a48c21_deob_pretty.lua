

return setfenv(function(...)
    return OvNfMdV(...)
end, setmetatable({ ["OvNfMdV"] = ... }, { __index = getfenv((...)) })) 