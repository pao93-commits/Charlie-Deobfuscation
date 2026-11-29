-- DEVIRTUALIZED PROGRAM (extracted from the Luraph chain VM)
-- sample: 198ac21beca516ac
-- source: deob chunk 149266B = VM machinery (dropped) + 1 program closures (kept, below)
-- runtime cells (ctx[0..7]) are VM-built tables; identity evidence:
--   work/devirt/*/  ctxdump + structure files
-- VM dispatch keys: see work/devirt/198ac21beca516ac/198ac21beca516ac_structure.json

-- program function 1: program function
local function prog1(ctx)
    local cell0=ctx[0][1][ctx[0][2]];
    return function()
        if cell0:IsInGame()then
            cell0:Loop();
        end;
    end;
end

return {prog1}
