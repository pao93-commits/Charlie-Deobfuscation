

return setfenv(function(...)
    return UXBSxmdt(...)
end, setmetatable({ ["UXBSxmdt"] = ... }, { __index = getfenv((...)) })) 