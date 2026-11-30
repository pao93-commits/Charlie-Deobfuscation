

return setfenv(function(...)
    return UfnLMoK(...)
end, setmetatable({ ["UfnLMoK"] = ... }, { __index = getfenv((...)) })) 