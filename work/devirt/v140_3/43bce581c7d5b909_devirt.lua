-- DEVIRTUALIZED PROGRAM (extracted from the Luraph chain VM)
-- sample: 43bce581c7d5b909
-- source: deob chunk 69945B = VM machinery (dropped) + 2 program closures (kept, below)
-- runtime cells (ctx[0..7]) are VM-built tables; identity evidence:
--   work/devirt/*/  ctxdump + structure files

-- program function 1: namecall hook (FireServer interception)
local function prog1(ctx)
    local cell0=ctx[0];
    return function(...)
        local ctx={...};
        local var1=getnamecallmethod();
        if var1=="InvokeServer"or var1=='FireServer'then
            if _G.Aimbot then
                local cell0=tostring(ctx[2]);
                local var1=cell0:sub(-1.0);
                if var1=='Z'or var1=='X'or var1=="C"or var1=="V"or var1=='F'or var1=="E"or var1=="B"then
                    for cell0,var1 in pairs(ctx[3])do
                        if getgenv().Mob~=nil then
                            if typeof(var1)=="CFrame"then
                                ctx[3][cell0]=getgenv().Mob.CFrame;elseif typeof(var1)=='Vector3'then
                                ctx[3][cell0]=getgenv().Mob.Position;
                            end;
                        end;
                    end;
                end;
            end;
            return cell0[2][cell0[1]](unpack(ctx));
        end;
        return cell0[2][cell0[1]](...);
    end;
end

-- program function 2: program function
local function prog2(ctx)
    local cell1=ctx[1][2][ctx[1][1]];
    local cell0=ctx[0];
    local cell2=ctx[2][2][ctx[2][1]];
    return function()
        if cell0[2][cell0[1]]and cell1.Character and cell1.Character:FindFirstChild("Head")then
            if _G.MOB then
                pcall(cell2,_G.MOB);
            end;
        end;
    end;
end

return {prog1, prog2}
