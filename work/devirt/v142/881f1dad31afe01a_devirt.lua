-- DEVIRTUALIZED PROGRAM (extracted from the Luraph chain VM)
-- sample: 881f1dad31afe01a
-- source: deob chunk 666365B = VM machinery (dropped) + 1 program closures (kept, below)
-- runtime cells (ctx[0..7]) are VM-built tables; identity evidence:
--   work/devirt/*/  ctxdump + structure files

-- program function 1: namecall hook (FireServer interception)
local function prog1(ctx)
    local cell0=ctx[0];
    return function(...)
        local ctx={...};
        local var1=getnamecallmethod();
        if var1=='InvokeServer'then
            if _G.Aimbot then
                local cell0=tostring(ctx[2]);
                local var1=cell0:sub(-1.0);
                if var1=='Z'or var1=="X"or var1=='C'or var1=="V"or var1=="F"or var1=='E'or var1=="B"then
                    for cell0,var1 in pairs(ctx[3])do
                        if _G.MobData~=nil and _G.MobData.CFrame~=nil then
                            if typeof(var1)=='CFrame'then
                                ctx[3][cell0]=_G.MobData.CFrame;
                            end;
                        end;
                    end;
                end;
            end;
            return cell0[1][cell0[2]](unpack(ctx));
        end;
        return cell0[1][cell0[2]](...);
    end;
end

return {prog1}
