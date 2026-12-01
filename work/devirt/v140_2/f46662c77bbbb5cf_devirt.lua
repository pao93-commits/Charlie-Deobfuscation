local function installIndexHook()
    local ctx=getrawmetatable(game);
    getgenv().__Index=ctx.__index;
    getgenv().__Namecall=ctx.__namecall;
    setreadonly(ctx,false);
    ctx.__index=newcclosure(function(ctx,temp1)
        if checkcaller()then
            return __Index(ctx,temp1);
        end;
        if ctx==metaRef and temp1=="Hit"and targetRef[1][targetRef[2]]~=nil and targetRef[1][targetRef[2]].Parent then
            if targetRef[1][targetRef[2]].ClassName=="Model"then
                local metaRef=targetRef[1][targetRef[2]].PrimaryPart;
                local playerRef=targetRef[1][targetRef[2]].WorldPivot;
                return metaRef and metaRef.CFrame+metaRef.Velocity*0.1 or playerRef or __Index(ctx,temp1);elseif targetRef[1][targetRef[2]].ClassName=="Part"then
                return targetRef[1][targetRef[2]]~=nil and targetRef[1][targetRef[2]].CFrame+targetRef[1][targetRef[2]].Velocity*0.1 or __Index(ctx,temp1);
            end;elseif ctx==noclip then
            return;elseif tostring(ctx)=='Spawn1'and tostring(temp1)=="Position"and playerRef.Character:FindFirstChild("HumanoidRootPart")then
            return playerRef.Character.HumanoidRootPart.Position;
        end;
        return __Index(ctx,temp1);
    end);
    setreadonly(ctx,true);
end
