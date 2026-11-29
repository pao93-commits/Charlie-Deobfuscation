

return setfenv(function(...)
    return lIOckGMsy(...)
end, setmetatable({ ["lIOckGMsy"] = ... }, { __index = getfenv((...)) })) 