
local function prog1(ctx)
    local cell0=ctx[0];
    return function(ctx,var1)
        if ctx:IsA("Mouse")and not checkcaller()and var1=="Hit"then
            return cell0[1][cell0[2]](ctx,var1);
        end;
        return cell0[1][cell0[2]](ctx,var1);
    end;
end

return {prog1}
