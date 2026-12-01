local function scanChildren()
    local ctx=game.Players.LocalPlayer;
    local temp1=ctx.Character and ctx.Character:FindFirstChild("Humanoid");
    if not temp1 then
        return;
    end;
    for ctx,ctx in next,const0:GetChildren()do
        local const0=ctx:FindFirstChild('VehicleSeat',true);
        if const0 then
            if const0.Occupant==temp1 then
                return ctx;
            end;
        end;
    end;
end

local function programFunction2()
    local ctx=game.Players.LocalPlayer;
    for targetRef,targetRef in next,targetRef:GetDescendants()do
        if targetRef:IsA("StringValue")and targetRef.Value==tostring(ctx)or targetRef:IsA('ObjectValue')and targetRef.Value==ctx then
            return targetRef.Parent.Parent;
        end;
    end;
end

local function programFunction3()
    local ctx=game.Players.LocalPlayer;
    for targetRef,targetRef in next,targetRef:GetDescendants()do
        if targetRef:IsA('StringValue')and targetRef.Value==tostring(ctx)or targetRef:IsA("ObjectValue")and targetRef.Value==ctx then
            return targetRef.Parent.Parent;
        end;
    end;
end

local function programFunction4()
    local ctx=game.Players.LocalPlayer;
    for targetRef,targetRef in next,targetRef:GetDescendants()do
        if targetRef:IsA("StringValue")and targetRef.Value==ctx or targetRef:IsA("ObjectValue")and targetRef.Value==ctx then
            return targetRef.Parent;
        end;
    end;
end
