-- DEVIRTUALIZED PROGRAM (extracted from the Luraph chain VM)
-- sample: 2c3b0567b41a96f8
-- source: deob chunk 65075B = VM machinery (dropped) + 5 program closures (kept, below)
-- runtime cells (ctx[0..7]) are VM-built tables; identity evidence:
--   work/devirt/*/  ctxdump + structure files

-- program function 1: program function
local function prog1()
    return function()
        spawn(function()
            while task.wait()do
                pcall(function()
                    if getgenv().AutoRipChan or getgenv().Tween_Fruit or getgenv().AtikiDoughKing or getgenv().TelepiToFut or getgenv().RiseEvo or getgenv().TweenFrozen or getgenv().KillLeviathan or getgenv().AutoCh or getgenv().AutoLeviathan or getgenv().FimiMarteriu or getgenv().RiseTrialPro or getgenv().AutoAdvanceDungeon or getgenv().RaceCua or getgenv().TweenToKitsune or getgenv().NormalFarm or getgenv().ChichKatane or getgenv().NearMob or getgenv().TestYourLuckyNow or getgenv().PrayFastNow or getgenv().LetV4 or getgenv().AutuTouchHaki or getgenv().AutoKata or getgenv().Auto_DungeonMobAura or getgenv().AutoFarmChest or getgenv().AutoFarmBossHallow or getgenv().AutoFarmSwanGlasses or getgenv().AutoLongSword or getgenv().AutoBlackSpikeycoat or getgenv().AutoElectricClaw or getgenv().AutoFarmGunMastery or getgenv().touchbad or getgenv().AutoLawRaid or getgenv().AutoFarmBoss or getgenv().AutoTwinHooks or getgenv().AutoOpenSwanDoor or getgenv().AutoDragon_Trident or getgenv().AutoSaber or getgenv().NOCLIP or getgenv().AutoFarmFruitMastery or getgenv().AutoFarmGunMastery or getgenv().TeleportIsland or getgenv().Auto_EvoRace or getgenv().AutoFarmAllMsBypassType or getgenv().AutoObservationv2 or getgenv().AutoMusketeerHat or getgenv().AutoEctoplasm or getgenv().AutoRengoku or getgenv().Auto_Rainbow_Haki or getgenv().AutoObservation or getgenv().KillFishCrew or getgenv().KillTerrorShark or getgenv().KillShark or getgenv().KillPiranha or getgenv().RipIndraKill or getgenv().Safe_Mode or getgenv().MasteryFruit or getgenv().AutoBudySword or getgenv().AutoOderSword or getgenv().AutoBounty or getgenv().AutoAllBoss or getgenv().Auto_Bounty or getgenv().AutoSharkman or getgenv().Auto_Mastery_Fruit or getgenv().Auto_Mastery_Gun or getgenv().Auto_Dungeon or getgenv().Auto_Cavender or getgenv().AutoSeaBest or getgenv().Auto_Pole or getgenv().Auto_Kill_Ply or getgenv().AutoFarm_Level or getgenv().Auto_Factory or getgenv().AutoSecondSea or getgenv().TeleportPly or getgenv().AutoBartilo or getgenv().UnknownBoss or getgenv().GrabChest or getgenv().AutoFarmBounty or getgenv().Holy_Torch or getgenv().NormalFarm or getgenv().Clip or getgenv().AutoElitehunter or getgenv().AutoThirdSea or getgenv().AutoBoneQuestion or getgenv().PirateShip or getgenv().Autoheart or getgenv().Autodoughking or getgenv().AutoFarmMaterial or getgenv().QuestSoulGuitar or getgenv().Auto_Dragon_Trident or getgenv().Autotushita or getgenv().d or getgenv().Autowaden or getgenv().Autogay or getgenv().Autopole or getgenv().Autosaw or getgenv().AutoObservationHakiV2 or getgenv().AutoFarmNearest or getgenv().AutoFarmChest or getgenv().AutoCarvender or getgenv().AutoTwinHook or getgenv().AutoFarmMob or getgenv().secretis or getgenv().AutoFarmDungeon or getgenv().SafeMeeee or getgenv().AutoRaidPirate or _G.StartSeaEvent or getgenv().AutoQuestRace or getgenv().HeyGearComeHere or getgenv().AutoFarm or getgenv().RaidPirate or getgenv().AutoPlayerHunter or getgenv().AutoFactory or getgenv().Grab_Chest or getgenv().Tween_Fruit or getgenv().FullyPullLever then
                        if not game:GetService('Players').LocalPlayer.Character.HumanoidRootPart:FindFirstChild('BodyClip')then
                            local var1=Instance.new('BodyVelocity');
                            var1.Name='BodyClip';
                            var1.Parent=game:GetService('Players').LocalPlayer.Character.HumanoidRootPart;
                            var1.MaxForce=Vector3.new(100000,100000,100000);
                            var1.Velocity=Vector3.new(0,0,0);
                        end;
                    else
                        game:GetService("Players").LocalPlayer.Character.HumanoidRootPart:FindFirstChild('BodyClip'):Destroy();
                    end;
                end);
            end;
        end);
    end;
end

-- program function 2: world scan / ESP target finder
local function prog2()
    return function()
        spawn(function()
            pcall(function()
                game:GetService("RunService").Stepped:Connect(function()
                    if getgenv().AutoRipChan or getgenv().AutoFarm_Level or getgenv().Tween_Fruit or getgenv().AtikiDoughKing or getgenv().TelepiToFut or getgenv().RiseEvo or getgenv().TweenFrozen or getgenv().KillLeviathan or getgenv().AutoLeviathan or getgenv().FimiMarteriu or getgenv().RiseTrialPro or getgenv().AutoCh or getgenv().AutoAdvanceDungeon or getgenv().RaceCua or getgenv().TweenToKitsune or getgenv().ChichKatane or getgenv().NormalFarm or getgenv().NearMob or getgenv().TestYourLuckyNow or getgenv().PrayFastNow or getgenv().LetV4 or getgenv().AutuTouchHaki or getgenv().AutoKata or getgenv().Auto_DungeonMobAura or getgenv().AutoFarmChest or getgenv().AutoFarmBossHallow or getgenv().AutoFarmSwanGlasses or getgenv().AutoLongSword or getgenv().AutoBlackSpikeycoat or getgenv().AutoElectricClaw or getgenv().AutoFarmGunMastery or getgenv().touchbad or getgenv().AutoLawRaid or getgenv().AutoFarmBoss or getgenv().AutoTwinHooks or getgenv().AutoOpenSwanDoor or getgenv().AutoDragon_Trident or getgenv().AutoSaber or getgenv().NOCLIP or getgenv().AutoFarmFruitMastery or getgenv().AutoFarmGunMastery or getgenv().TeleportIsland or getgenv().Auto_EvoRace or getgenv().AutoFarmAllMsBypassType or getgenv().AutoObservationv2 or getgenv().AutoMusketeerHat or getgenv().AutoEctoplasm or getgenv().KillFishCrew or getgenv().KillTerrorShark or getgenv().KillShark or getgenv().KillPiranha or _G.StartSeaEvent or getgenv().AutoRengoku or getgenv().Auto_Rainbow_Haki or getgenv().AutoObservation or getgenv().Auto_Dungeon or getgenv().Auto_Cavender or getgenv().AutoSeaBest or getgenv().Auto_Pole or getgenv().Auto_Kill_Ply or getgenv().Auto_Factory or getgenv().AutoSecondSea or getgenv().TeleportPly or getgenv().AutoBartilo or getgenv().UnknownBoss or getgenv().GrabChest or getgenv().AutoFarmBounty or getgenv().Holy_Torch or getgenv().NormalFarm or getgenv().Clip or getgenv().SafeMeeee or getgenv().AutoElitehunter or getgenv().AutoThirdSea or getgenv().AutoBoneQuestion or getgenv().Autoheart or getgenv().PirateShip or getgenv().Autodoughking or getgenv().AutoFarmMaterial or getgenv().QuestSoulGuitar or getgenv().Auto_Dragon_Trident or getgenv().Autotushita or getgenv().d or getgenv().Autowaden or getgenv().Autogay or getgenv().Autopole or getgenv().Autosaw or getgenv().AutoObservationHakiV2 or getgenv().AutoFarmNearest or getgenv().AutoFarmChest or getgenv().AutoCarvender or getgenv().AutoTwinHook or getgenv().AutoMobAura or getgenv().AutoFarmMob or getgenv().secretis or getgenv().AutoFarmDungeon or getgenv().AutoRaidPirate or getgenv().AutoQuestRace or getgenv().HeyGearComeHere or getgenv().AutoFarm or getgenv().RaidPirate or getgenv().AutoPlayerHunter or getgenv().AutoFactory or getgenv().Tween_Fruit or getgenv().FullyPullLever then
                        for var1,var1 in pairs(game:GetService('Players').LocalPlayer.Character:GetDescendants())do
                            if var1:IsA('BasePart')then
                                var1.CanCollide=false;
                            end;
                        end;
                    end;
                end);
            end);
        end);
    end;
end

-- program function 3: world scan / ESP target finder
local function prog3()
    return function(var5)
        local var1={};
        local var2=game.Players.LocalPlayer;
        local var3=game:GetService('Workspace').Enemies:GetChildren();
        for var3,var3 in pairs(var3)do
            local var4=var3:FindFirstChildOfClass('Humanoid');
            if var4 and var4.RootPart and var4.Health>0 and var2:DistanceFromCharacter(var4.RootPart.Position)<var5+5 then
                table.insert(var1,var4.RootPart);
            end;
        end;
        return var1;
    end;
end

-- program function 4: world scan / ESP target finder
local function prog4()
    return function(var5)
        local var1={};
        local var2=game.Players.LocalPlayer;
        local var3=game:GetService("Workspace").Characters:GetChildren();
        for var3,var3 in pairs(var3)do
            local var4=var3:FindFirstChildOfClass("Humanoid");
            if var3.Name~=game.Players.LocalPlayer.Name and var4 and var4.RootPart and var4.Health>0 and var2:DistanceFromCharacter(var4.RootPart.Position)<var5+5 then
                table.insert(var1,var4.RootPart);
            end;
        end;
        return var1;
    end;
end

-- program function 5: program function
local function prog5(ctx)
    local cell0=ctx[0];
    return function()
        task.spawn(function()
            while wait()do
                if setscriptable then
                    setscriptable(cell0,'SimulationRadius',true);
                end;
                if sethiddenproperty then
                    sethiddenproperty(cell0,'SimulationRadius',math.huge);
                end;
            end;
        end);
    end;
end

return {prog1, prog2, prog3, prog4, prog5}
