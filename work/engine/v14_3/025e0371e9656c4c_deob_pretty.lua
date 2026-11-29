

return setfenv(function(...)
    return ocBGE(...)
end, setmetatable({ ["ocBGE"] = ... }, { __index = getfenv((...)) })) 