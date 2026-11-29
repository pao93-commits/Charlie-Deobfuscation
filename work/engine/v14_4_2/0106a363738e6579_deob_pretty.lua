

return setfenv(function(...)
    return oATYGh(...)
end, setmetatable({ ["oATYGh"] = ... }, { __index = getfenv((...)) })) 