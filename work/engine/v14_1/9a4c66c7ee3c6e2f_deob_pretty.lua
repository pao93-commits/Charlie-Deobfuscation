

return setfenv(function(...)
    return HoCJgnps(...)
end, setmetatable({ ["HoCJgnps"] = ... }, { __index = getfenv((...)) })) 