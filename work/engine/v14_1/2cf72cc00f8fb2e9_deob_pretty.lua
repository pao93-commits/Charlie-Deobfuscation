

return setfenv(function(...)
    return dcZuyDAE(...)
end, setmetatable({ ["dcZuyDAE"] = ... }, { __index = getfenv((...)) })) 