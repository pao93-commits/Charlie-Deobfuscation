

return setfenv(function(...)
    return kFffn(...)
end, setmetatable({ ["kFffn"] = ... }, { __index = getfenv((...)) })) 