-- DEVIRTUALIZED PROGRAM (extracted from the Luraph chain VM)
-- sample: f46662c77bbbb5cf
-- source: deob chunk 50944B = VM machinery (dropped) + 1 program closures (kept, below)
-- runtime cells (ctx[0..7]) are VM-built tables; identity evidence:
--   work/devirt/*/  ctxdump + structure files
-- VM dispatch keys: see work/devirt/f46662c77bbbb5cf/f46662c77bbbb5cf_structure.json

-- program function 1: program function
local function prog1(ctx)
    local cell0=ctx[0][1][ctx[0][2]];
    local cell1=ctx[1];
    local cell2=ctx[2][1][ctx[2][2]];
    return function()
        local ctx=getrawmetatable(game);
        getgenv().__Index=ctx.__index;
        getgenv().__Namecall=ctx.__namecall;
        setreadonly(ctx,false);
        ctx.__index=newcclosure(function(ctx,var1)
            if checkcaller()then
                return __Index(ctx,var1);
            end;
            if ctx==cell0 and var1=="Hit"and cell1[1][cell1[2]]~=nil and cell1[1][cell1[2]].Parent then
                if cell1[1][cell1[2]].ClassName=="Model"then
                    local cell0=cell1[1][cell1[2]].PrimaryPart;
                    local cell2=cell1[1][cell1[2]].WorldPivot;
                    return cell0 and cell0.CFrame+cell0.Velocity*0.1 or cell2 or __Index(ctx,var1);elseif cell1[1][cell1[2]].ClassName=="Part"then
                    return cell1[1][cell1[2]]~=nil and cell1[1][cell1[2]].CFrame+cell1[1][cell1[2]].Velocity*0.1 or __Index(ctx,var1);
                end;elseif ctx==noclip then
                return;elseif tostring(ctx)=='Spawn1'and tostring(var1)=="Position"and cell2.Character:FindFirstChild("HumanoidRootPart")then
                return cell2.Character.HumanoidRootPart.Position;
            end;
            return __Index(ctx,var1);
        end);
        setreadonly(ctx,true);
    end;
end

return {prog1}
