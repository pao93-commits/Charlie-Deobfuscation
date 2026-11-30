

return setfenv(function(...)
    return RUknsCt(...)
end, setmetatable({ ["RUknsCt"] = ... }, { __index = getfenv((...)) })) 