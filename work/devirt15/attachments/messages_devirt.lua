-- DEVIRTUALIZED PROGRAM (extracted from the Luraph v15.x VM chunk)
-- sample: messages
-- source: chunk 1497568B = VM machinery/dropped 9 fun entries
--         + 1 program closures (kept below)
-- VM slot tables (ctx[N]) resolve to the obfuscator runtime cells;
-- identities documented in the sibling _manifest.json

-- program function 1: slot [12409] (:Connect, :GetChildren)
local function prog1(p1_m, p2_m, p3_m, p4_m, m)
    return function(args,args,res)
        return function(res,state)
            if not(res)then
                return;
            end;
            local function w(o)
                if state then
                    local ctx=state(o);
                    return args[1](o,ctx,true);
                end;
                local state=o.Name;
                return args[1](o,state);
            end;
            local args=res:GetChildren();
            for state=1,#args,1 do
                w(args[state]);
            end;
            res.ChildAdded:Connect(w);
        end;
    end;
end

return {prog1}
