-- DEVIRTUALIZED PROGRAM (extracted from the Luraph chain VM)
-- sample: 06a31cf5894deaea
-- source: deob chunk 567195B = VM machinery (dropped) + 1 program closures (kept, below)
-- runtime cells (ctx[0..7]) are VM-built tables; identity evidence:
--   work/devirt/*/  ctxdump + structure files

-- program function 1: namecall hook (FireServer interception)
local function prog1(ctx)
    local cell0=ctx[0][1][ctx[0][2]];
    return function()
        local ctx=getupvalues(require(game:GetService("Players").LocalPlayer.PlayerScripts.CombatFramework));
        local cell2=ctx[2];
        local ctx=require(game.ReplicatedStorage.CombatFramework.RigLib);
        require(game:GetService("Players").LocalPlayer.PlayerScripts.CombatFramework.Particle).play=function()
        end;
        require(game:GetService("ReplicatedStorage").Util.CameraShaker):Stop();
        function GetMobLevel(ctx)
            a=string.gsub(ctx,'%D','');
            return tonumber(a)or 0;
        end;
        function GetCurrentWeapon()
            local ctx=cell2.activeController;
            local cell0=ctx.blades[1];
            if not cell0 then
                return cell0;
            end;
            while cell0.Parent~=game.Players.LocalPlayer.Character do
                cell0=cell0.Parent;
            end;
            return cell0;
        end;
        ctx.wrapAttackAnimationAsync=function(cell0,cell0,var2,var3,var4)
            local var1=cell2.activeController;
            local cell2=tick();
            if var1 and var1.equipped then
                local var1=ctx.getBladeHits(cell0,var2,var3);
                if#var1>0 then
                    do
                    var4(var1);
                    if Options["Select Speed Attack"].Value==0 then
                        game.ReplicatedStorage.RigControllerEvent:FireServer('weaponChange',GetCurrentWeapon().Name);
                    else
                        local ctx=Options["Select Speed Attack"].Value;
                        if Options['Select Speed Attack'].Value=='Safe Attack'then
                            ctx=00120;
                        end;
                        if tick()-cell2>=ctx then
                            game.ReplicatedStorage.RigControllerEvent:FireServer("weaponChange",GetCurrentWeapon().Name);
                        end;
                    end;end;
                end;
            end;
        end;
        local ctx;
        ctx=hookmetamethod(game,'__namecall',function(...)
            local cell0=...;
            if getnamecallmethod()=='Play'then
                local cell2=ctx(...);
                if tostring(cell0)==getgenv().AnimationId then
                    cell0:AdjustSpeed(0);
                    return cell2;
                end;
            end;
            return ctx(...);
        end);
        spawn(function()
            equiptool(NameWeapon("Melee"));
            task.wait(.5);
            local ctx=cell2.activeController;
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
            local ctx=cell2.activeController;
            if ctx and ctx.equipped then
                if cell0.Character.Stun.Value==0 then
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
            if cell0.Character:FindFirstChild('HumanoidRootPart')and(cell0.Character.HumanoidRootPart.Position-ctx.HumanoidRootPart.Position).Magnitude<70 and ctx.Humanoid.Health>0 then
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
    end;
end

return {prog1}
