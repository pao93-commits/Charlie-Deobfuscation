
local function prog1(ctx)
    local cell0=ctx[0][1][ctx[0][2]];
    return function()
        if cell0:IsInGame()then
            cell0:Loop();
        end;
    end;
end

return {prog1}
