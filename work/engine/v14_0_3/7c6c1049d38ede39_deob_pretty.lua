

return setfenv(function(...)
    return ivubdQct(...)
end, setmetatable({ ["ivubdQct"] = ... }, { __index = getfenv((...)) })) 