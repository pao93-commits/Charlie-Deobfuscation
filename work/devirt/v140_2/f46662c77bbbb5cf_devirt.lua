local function installIndexHook()
    local ctx=getrawmetatable(game);
    getgenv().__Index=ctx.__index;
    getgenv().__Namecall=ctx.__namecall;
    setreadonly(ctx,false);
    ctx.__index=newcclosure(function(ctx,temp1)
        if checkcaller()then
            return __Index(ctx,temp1);
        end;
        if ctx==targetRef and temp1=="Hit"and constRef[1][constRef[2]]~=nil and constRef[1][constRef[2]].Parent then
            if constRef[1][constRef[2]].ClassName=="Model"then
                local targetRef=constRef[1][constRef[2]].PrimaryPart;
                local playerRef=constRef[1][constRef[2]].WorldPivot;
                return targetRef and targetRef.CFrame+targetRef.Velocity*0.1 or playerRef or __Index(ctx,temp1);elseif constRef[1][constRef[2]].ClassName=="Part"then
                return constRef[1][constRef[2]]~=nil and constRef[1][constRef[2]].CFrame+constRef[1][constRef[2]].Velocity*0.1 or __Index(ctx,temp1);
            end;elseif ctx==noclip then
            return;elseif tostring(ctx)=='Spawn1'and tostring(temp1)=="Position"and playerRef.Character:FindFirstChild("HumanoidRootPart")then
            return playerRef.Character.HumanoidRootPart.Position;
        end;
        return __Index(ctx,temp1);
    end);
    setreadonly(ctx,true);
end
