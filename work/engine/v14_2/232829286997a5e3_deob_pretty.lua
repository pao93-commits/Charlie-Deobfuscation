

return setfenv(function(...)
    return AQPakEVR(...)
end, setmetatable({ ["AQPakEVR"] = ... }, { __index = getfenv((...)) })) 