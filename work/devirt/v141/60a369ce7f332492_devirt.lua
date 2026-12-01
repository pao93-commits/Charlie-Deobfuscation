local function programFunction1()
    local ctx=game.Players.LocalPlayer;
    local temp1=ctx.Character and ctx.Character:FindFirstChild("Humanoid");
    if not temp1_2 then
        return;
    end;
    for ctx,ctx in next,const0:GetChildren()do
        local const0=ctx:FindFirstChild('VehicleSeat',true);
        if const0 then
            if const0.Occupant==temp1_3 then
                return ctx;
            end;
        end;
    end;
end

local function programFunction2()
    local ctx=game.Players.LocalPlayer;
    for const0,const0 in next,const0:GetDescendants()do
        if const0:IsA("StringValue")and const0.Value==tostring(ctx)or const0:IsA('ObjectValue')and const0.Value==ctx then
            return const0.Parent.Parent;
        end;
    end;
end

local function programFunction3()
    local ctx=game.Players.LocalPlayer;
    for const0,const0 in next,const0:GetDescendants()do
        if const0:IsA('StringValue')and const0.Value==tostring(ctx)or const0:IsA("ObjectValue")and const0.Value==ctx then
            return const0.Parent.Parent;
        end;
    end;
end

local function programFunction4()
    local ctx=game.Players.LocalPlayer;
    for const0,const0 in next,const0:GetDescendants()do
        if const0:IsA("StringValue")and const0.Value==ctx or const0:IsA("ObjectValue")and const0.Value==ctx then
            return const0.Parent;
        end;
    end;
end
