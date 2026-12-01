local function hookNamecall()
    local ctx=getupvalues(require(game:GetService("Players").LocalPlayer.PlayerScripts.CombatFramework));
    local value2=ctx[2];
    local ctx=require(game.ReplicatedStorage.CombatFramework.RigLib);
    require(game:GetService("Players").LocalPlayer.PlayerScripts.CombatFramework.Particle).play=function()
    end;
    require(game:GetService("ReplicatedStorage").Util.CameraShaker):Stop();
    function GetMobLevel(ctx)
        a=string.gsub(ctx,'%D','');
        return tonumber(a)or 0;
    end;
    function GetCurrentWeapon()
        local ctx=value2.activeController;
        local playerRef=ctx.blades[1];
        if not playerRef then
            return playerRef;
        end;
        while playerRef.Parent~=game.Players.LocalPlayer.Character do
            playerRef=playerRef.Parent;
        end;
        return playerRef;
    end;
    ctx.wrapAttackAnimationAsync=function(playerRef,playerRef,temp2,temp3,temp4)
        local temp1=value2.activeController;
        local value2=tick();
        if temp1 and temp1.equipped then
            local temp1=ctx.getBladeHits(playerRef,temp2,temp3);
            if#temp1>0 then
                do
                temp4(temp1);
                if Options["Select Speed Attack"].Value==0 then
                    game.ReplicatedStorage.RigControllerEvent:FireServer('weaponChange',GetCurrentWeapon().Name);
                else
                    local ctx=Options["Select Speed Attack"].Value;
                    if Options['Select Speed Attack'].Value=='Safe Attack'then
                        ctx=00120;
                    end;
                    if tick()-value2>=ctx then
                        game.ReplicatedStorage.RigControllerEvent:FireServer("weaponChange",GetCurrentWeapon().Name);
                    end;
                end;end;
            end;
        end;
    end;
    local ctx;
    ctx=hookmetamethod(game,'__namecall',function(...)
        local playerRef=...;
        if getnamecallmethod()=='Play'then
            local value2=ctx(...);
            if tostring(playerRef)==getgenv().AnimationId then
                playerRef:AdjustSpeed(0);
                return value2;
            end;
        end;
        return ctx(...);
    end);
    spawn(function()
        equiptool(NameWeapon("Melee"));
        task.wait(.5);
        local ctx=value2.activeController;
        if not ctx or not ctx.equipped then
            repeat
                task.wait();
            until ctx and ctx.equipped;
        end;
        for ctx,ctx in pairs(ctx.data)do
            if typeof(ctx)=="function"then
                hookfunction(ctx,function()
                end);
            end;
        end;
    end);
    hookfunction(require(game:GetService('ReplicatedStorage').Effect.Container.Death),function()
    end);
    function AttackFunction()
        local ctx=value2.activeController;
        if ctx and ctx.equipped then
            if playerRef.Character.Stun.Value==0 then
                ctx.hitboxMagnitude=70;
                ctx.active=false;
                ctx.blocking=false;
                ctx.focusStart=0;
                ctx.hitSound=nil;
                ctx.increment=0;
                ctx.timeToNextAttack=0;
                ctx.timeToNextBlock=0;
                pcall(function()
                    getgenv().AnimationId=tostring(ctx.animator.anims.basic[1]._Object);
                end);
                pcall(function()
                    ctx:attack();
                end);
            end;
        end;
    end;
    getgenv().TimerAttack=0;
    getgenv().ClickM1=function(ctx)
        if playerRef.Character:FindFirstChild('HumanoidRootPart')and(playerRef.Character.HumanoidRootPart.Position-ctx.HumanoidRootPart.Position).Magnitude<70 and ctx.Humanoid.Health>0 then
            if Options['Select Speed Attack'].Value=='Safe Attack'then
                local ctx=0.1;
                if LastAttack and tick()-LastAttack>=5 then
                    ctx=0.3;
                end;
                if not LastAttack then
                    getgenv().LastAttack=tick();
                end;
                AttackFunction();
                task.wait(ctx);
            else
                local ctx=tonumber(Options["Select Speed Attack"].Value);
                AttackFunction();
                task.wait(ctx-0.005);
            end;
        end;
    end;
    spawn(function()
        while wait()do
            if LastAttack and tick()-LastAttack>=5 then
                if not AttackDurationExit then
                    getgenv().AttackDurationExit=true;
                    delay(10,function()
                        getgenv().AttackDurationExit=false;
                        getgenv().LastAttack=nil;
                    end);
                end;
            end;
        end;
    end);
end
