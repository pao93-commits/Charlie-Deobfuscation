

return setfenv(function(...)
    return WVSTRm(...)
end, setmetatable({ ["WVSTRm"] = ... }, { __index = getfenv((...)) })) 