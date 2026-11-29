

return setfenv(function(...)
    return DiRwe(...)
end, setmetatable({ ["DiRwe"] = ... }, { __index = getfenv((...)) })) 