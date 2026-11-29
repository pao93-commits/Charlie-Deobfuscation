-- DEVIRTUALIZED PROGRAM (extracted from the Luraph chain VM)
-- sample: 60a369ce7f332492
-- source: deob chunk 515025B = VM machinery (dropped) + 9 program closures (kept, below)
-- runtime cells (ctx[0..7]) are VM-built tables; identity evidence:
--   work/devirt/*/  ctxdump + structure files

-- program function 1: world scan / ESP target finder
local function prog1()
    return function()
        local var1=game.Players.LocalPlayer;
        for var2,var2 in pairs(game:GetService('Workspace').PlayerCars:GetChildren())do
            if var2:IsA("Model")then
                local var3=var2:FindFirstChild("DriveSeat");
                if var3 and var3.Occupant==var1.Character:FindFirstChildOfClass("Humanoid")then
                    return var2;
                end;
            end;
        end;
    end;
end

-- program function 2: program function
local function prog2()
    return function()
        local var1=game.Workspace.Vehicles:FindFirstChild(game.Players.LocalPlayer.Name.."sCar");
        return var1;
    end;
end

-- program function 3: program function
local function prog3()
    return function()
        local var1=game.Players.LocalPlayer;
        if game:GetService("Workspace").CarCollection[game:GetService("Players").LocalPlayer.Name]then
            return game:GetService('Workspace').CarCollection[game:GetService('Players').LocalPlayer.Name];
        end;
        return nil;
    end;
end

-- program function 4: world scan / ESP target finder
local function prog4(ctx)
    local cell0=ctx[0][1][ctx[0][2]];
    return function()
        local ctx=game.Players.LocalPlayer;
        local var1=ctx.Character and ctx.Character:FindFirstChild("Humanoid");
        if not var1 then
            return;
        end;
        for ctx,ctx in next,cell0:GetChildren()do
            local cell0=ctx:FindFirstChild('VehicleSeat',true);
            if cell0 then
                if cell0.Occupant==var1 then
                    return ctx;
                end;
            end;
        end;
    end;
end

-- program function 5: world scan / ESP target finder
local function prog5()
    return function()
        local k;
        for var1,var1 in pairs(game:GetService('Workspace').Vehicles:GetChildren())do
            if var1:FindFirstChild("Server")and var1.Server:FindFirstChild('Player')and var1.Server:FindFirstChild("Player").Value==game:GetService("Players").LocalPlayer then
                k=var1;
            end;
        end;
        return k;
    end;
end

-- program function 6: world scan / ESP target finder
local function prog6(ctx)
    local cell0=ctx[0][1][ctx[0][2]];
    return function()
        local ctx=game.Players.LocalPlayer;
        for cell0,cell0 in next,cell0:GetDescendants()do
            if cell0:IsA("StringValue")and cell0.Value==tostring(ctx)or cell0:IsA('ObjectValue')and cell0.Value==ctx then
                return cell0.Parent.Parent;
            end;
        end;
    end;
end

-- program function 7: program function
local function prog7()
    return function()
        local var1=game.Workspace:FindFirstChild(game.Players.LocalPlayer.Name.."sCar");
        return var1;
    end;
end

-- program function 8: world scan / ESP target finder
local function prog8(ctx)
    local cell0=ctx[0][1][ctx[0][2]];
    return function()
        local ctx=game.Players.LocalPlayer;
        for cell0,cell0 in next,cell0:GetDescendants()do
            if cell0:IsA('StringValue')and cell0.Value==tostring(ctx)or cell0:IsA("ObjectValue")and cell0.Value==ctx then
                return cell0.Parent.Parent;
            end;
        end;
    end;
end

-- program function 9: world scan / ESP target finder
local function prog9(ctx)
    local cell0=ctx[0][1][ctx[0][2]];
    return function()
        local ctx=game.Players.LocalPlayer;
        for cell0,cell0 in next,cell0:GetDescendants()do
            if cell0:IsA("StringValue")and cell0.Value==ctx or cell0:IsA("ObjectValue")and cell0.Value==ctx then
                return cell0.Parent;
            end;
        end;
    end;
end

return {prog1, prog2, prog3, prog4, prog5, prog6, prog7, prog8, prog9}
