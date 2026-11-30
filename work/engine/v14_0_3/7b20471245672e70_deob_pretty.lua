

return setfenv(function(...)
    return rugJtiAu(...)
end, setmetatable({ ["rugJtiAu"] = ... }, { __index = getfenv((...)) })) 