-- DEVIRTUALIZED PROGRAM (extracted from the Luraph chain VM)
-- sample: bdbd8cdacaa0469d
-- source: deob chunk 602295B = VM machinery (dropped) + 1 program closures (kept, below)
-- runtime cells (ctx[0..7]) are VM-built tables; identity evidence:
--   work/devirt/*/  ctxdump + structure files
-- VM dispatch keys: see work/devirt/bdbd8cdacaa0469d/bdbd8cdacaa0469d_structure.json

-- program function 1: program function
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
