local function programFunction1()
    while true do
        local ctx=constRef0[24](function()
            local ctx=constRef0[1][constRef0[2]][constRef0[3]][constRef0[4]][constRef0[5]][constRef0[6]][constRef0[7]];
            local temp1=ctx[constRef0[8]](ctx);
            for ctx,ctx in constRef0[9](temp1)do
                if ctx[constRef0[10]](ctx,constRef0[11])and ctx[constRef0[12]](ctx,constRef0[20])then
                    local constRef=ctx[constRef0[20]][constRef0[13]];
                    if constRef0[16](const1,constRef[constRef0[14]](constRef,3))then
                        constRef2[1][constRef2[2]]=ctx;
                        break;
                    end;
                end;
            end;
            if constRef2[1][constRef2[2]]then
                local ctx=constRef2[1][constRef2[2]][constRef0[20]][constRef0[13]];
                constRef2[1][constRef2[2]][constRef0[20]][constRef0[13]]=ctx[constRef0[14]](ctx,1,2)..const1[1][constRef0[14]](const1[1],1,10)..const3..constRef[1][constRef[2]]..constRef5[1][constRef5[2]];
                constRef2[1][constRef2[2]][constRef0[17]][constRef0[18]]=constRef6[1][constRef6[2]];
                constRef2[1][constRef2[2]][constRef0[20]][constRef0[19]]=constRef7[1][constRef7[2]];
            end;
        end);
        if not ctx then
            constRef0[21](constRef0[22]);
        else
            constRef0[21](constRef0[23]);
        end;
    end;
end

local function programFunction2()
    while true do
        if constRef0[1][constRef0[2]]then
            if constRef[1][constRef[2]]<constRef2[1][constRef2[2]]then
                constRef[1][constRef[2]]=constRef[1][constRef[2]]+1;
            end;
            local ctx=constRef3[1][constRef3[2]](constRef[1][constRef[2]]/5);
            constRef4[1][constRef4[2]]=constRef5[1][constRef5[2]][constRef6[1][constRef6[2]]('\214',28768568895656)]..constRef5[1][constRef5[2]][constRef6[1][constRef6[2]]("\225",3700227247478)]:rep(ctx)..constRef5[1][constRef5[2]][constRef6[1][constRef6[2]]("f",34942772805406)]:rep(20-ctx)..constRef5[1][constRef5[2]][constRef6[1][constRef6[2]]("\235\194\142",33294528805151)]..constRef[1][constRef[2]]..constRef5[1][constRef5[2]][constRef6[1][constRef6[2]]("\179}\252\254o",4568910893215)];
        end;
        const7(.03);
        if constRef8[1][constRef8[2]]then
            break;
        end;
    end;
end

local function walkSpeedHook(ctx,var1)
    if const0.ws and not checkcaller()and typeof(ctx)=="Instance"then
        if ctx:IsA("Humanoid")and ctx:IsDescendantOf(const1.char())then
            if type(temp1)=="string"then
                local ctx=string.split(temp1,"\0")[1];
                if ctx=="WalkSpeed"then
                    return 11.708;
                end;
            end;
        end;
    end;
    return constRef[1][constRef[2]](ctx,temp1);
end

local function walkSpeedHook2(ctx,var1,var2)
    if const0.ws and not checkcaller()and typeof(ctx)=='Instance'then
        if ctx:IsA('Humanoid')and ctx:IsDescendantOf(const1.char())then
            if type(temp1)=="string"then
                local ctx=string.split(temp1,"\0")[1];
                if ctx=='WalkSpeed'then
                    return const0.wsv;
                end;
            end;
        end;
    end;
    return constRef[1][constRef[2]](ctx,temp1,temp2);
end

if const0.hb then
    for ctx,ctx in next,humanoidRef(constRef[1][constRef[2]]):GetChildren()do
        if not const3(ctx)or ctx==metaRef.plr then
            continue;
        end;
        local metaRef=const3(ctx);
        local ctx=metaRef:FindFirstChild('HumanoidRootPart');
        local humanoidRef=metaRef:FindFirstChildWhichIsA('Humanoid');
        if not ctx then
            continue;
        end;
        if const5(metaRef)then
            ctx.Size=Vector3.new(2,2,1);
            ctx.Transparency=1;
            continue;
        end;
        if humanoidRef.Health<=0 then
            ctx.Size=Vector3.new(2,2,1);
            ctx.Transparency=1;
            continue;
        end;
        ctx.Size=Vector3.new(const0.hbs.Width,const0.hbs.Height,const0.hbs.Depth);
        if const0.hbv then
            ctx.Transparency=0.5;
            ctx.BrickColor=BrickColor.new(const0.hbcolor);
        end;
    end;
else
    for ctx,ctx in next,humanoidRef(constRef[1][constRef[2]]):GetChildren()do
        if not const3(ctx)or ctx==metaRef.plr then
            continue;
        end;
        local const0=const3(ctx);
        local ctx=const0:FindFirstChild("HumanoidRootPart");
        if not ctx or const5(const0)then
            continue;
        end;
        ctx.Size=Vector3.new(2,2,1);
        ctx.Transparency=1;
    end;
end;

if const0.esp then
    for ctx,ctx in next,const1(constRef[1][constRef[2]]):GetChildren()do
        if not const3(ctx)or ctx==metaRef.plr then
            continue;
        end;
        local constRef=const3(ctx);
        local ctx=constRef:FindFirstChild("Esp");
        if ctx then
            if not const0.espT and const5(constRef)then
                ctx:Destroy();
                continue;
            end;
            ctx.FillColor=not const5(constRef)and const0.espcolor or const0.espTcolor;
            ctx.OutlineColor=not const5(constRef)and const0.espcolor or const0.espTcolor;
            continue;
        end;
        if const0.espT then
            ctx=Instance.new("Highlight",constRef);
            ctx.Name='Esp';
            ctx.FillColor=not const5(constRef)and const0.espcolor or const0.espTcolor;
            ctx.OutlineColor=not const5(constRef)and const0.espcolor or const0.espTcolor;
            ctx.FillTransparency=0.7;
            ctx.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop;elseif not const5(constRef)then
            ctx=Instance.new("Highlight",constRef);
            ctx.Name='Esp';
            ctx.FillColor=not const5(constRef)and const0.espcolor or const0.espTcolor;
            ctx.OutlineColor=not const5(constRef)and const0.espcolor or const0.espTcolor;
            ctx.FillTransparency=0.7;
            ctx.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop;
        end;
    end;
else
    for ctx,ctx in next,const1(constRef[1][constRef[2]]):GetChildren()do
        if not const3(ctx)or ctx==metaRef.plr then
            continue;
        end;
        local constRef=const3(ctx);
        local ctx=constRef:FindFirstChild("Esp");
        if ctx then
            ctx:Destroy();
            continue;
        end;
    end;
end;

local function hookNamecall(...)
    local ctx={...};
    local temp1=getcallingscript();
    if checkcaller()then
        return constRef[1][constRef[2]](...);
    end;
    if temp1 and(temp1.Name=='GunHandler'or temp1.Name=='MeleeHandler')and const1.AimSection.silent_aim then
        local ctx={...};
        if getnamecallmethod()=='Raycast'then
            local const22=ctx[2];
            local playerRef=const22(const1.AimSection.fov_enabled and(const3(const4,Enum.UserInputType.MouseButton2)and const1.AimSection.fov_size*1.25 or const1.AimSection.fov_size)or 2560);
            if playerRef then
                if const1.AimSection.Ensure_Hit then
                    ctx[2]=playerRef.Position+Vector3.new(0,5,0);
                    ctx[3]=const5(playerRef.Position+Vector3.new(0,5,0),playerRef.Position);
                else
                    ctx[3]=const5(const22,playerRef.Position);
                end;
                return constRef[1][constRef[2]](unpack(ctx));
            end;
        end;
    end;
    if getnamecallmethod()=='Raycast'and temp1 and temp1.Name=='GunHandler'and const1.ProjectileSection.visualize_projectiles then
        local ctx={...};
        local const5=playerRef.Character;
        if const5 and const7(const5,"Head")then
            local const4=const7(const5,'Head');
            local const5,const22,const3=Instance.new("Attachment",const8),Instance.new("Attachment",const8),Instance.new("Beam",const8);
            local playerRef,playerRef=ctx[2],ctx[3];
            local ctx=constRef[1][constRef[2]](...);
            local constRef=ctx and ctx.Position;
            if constRef then
                const3.Enabled,const3.Color,const3.LightEmission,const3.Transparency,const3.Attachment0,const3.Attachment1,const3.Width0,const3.Width1=true,ColorSequence.new(const1.ProjectileSection.visualize_projectiles_color,const1.ProjectileSection.visualize_projectiles_color),const1.ProjectileSection.projectile_brightness,NumberSequence.new(const1.ProjectileSection.projectile_transparency,const1.ProjectileSection.projectile_transparency),const5,const22,const1.ProjectileSection.projectile_size,const1.ProjectileSection.projectile_size;
                const5.WorldCFrame,const22.WorldCFrame=CFrame.new(const4.Position.X,const4.Position.playerRef,const4.Position.Z),CFrame.new(constRef.X,constRef.playerRef,constRef.Z);
                task.delay(const1.ProjectileSection.projectile_lifetime,function()
                    const22(const5);
                    const22(const22);
                    const22(const3);
                end);
            else
                const22(const5);
                const22(const22);
                const22(const3);
            end;
        end;
    end;
    if const1.PlayerSection.infinite_stamina then
        if getnamecallmethod()=='GetAttribute'and ctx[2]=='Stamina'then
            return 100;
        end;
    end;
    if const1.PlayerSection.no_jumpcd then
        if getnamecallmethod()=='SetStateEnabled'and ctx[2]==Enum.HumanoidStateType.Jumping then
            return constRef[1][constRef[2]](ctx[1],ctx[2],true);
        end;
    end;
    if const1.PlayerSection.no_ragdoll then
        if ctx[1].Name=="Ragdoll"then
            return;
        end;
    end;
    if const1.PlayerSection.no_fall then
        if ctx[1]==metaRef then
            return;
        end;
    end;
    return constRef[1][constRef[2]](...);
end

if targetRef0.AimSection.fov_enabled then
    local ctx=targetRef0.AimSection.fov_enabled;
    ctx.Position=Vector2.new(targetRef1.X+targetRef2.X,targetRef1.targetRef2+targetRef2.targetRef2);
    ctx.Visible=targetRef0.AimSection.fov_drawing;
    ctx.Radius=targetRef0.AimSection.fov_size;
    ctx.Color=targetRef0.AimSection.fov_color;
    ctx.Thickness=1.5;
    ctx.Filled=targetRef0.AimSection.fov_filled;
    ctx.Transparency=targetRef0.AimSection.fov_transparency;
    if targetRef0.AimSection.fov_adjust then
        if targetRef3:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)then
            ctx.Radius=targetRef0.AimSection.fov_size*1.25;
        else
            ctx.Radius=targetRef0.AimSection.fov_size;
        end;
    end;
end;
if targetRef0.AimSection.center_watermark then
    local ctx=targetRef0.AimSection.center_watermark;
    ctx.Position=Vector2.new(targetRef1.X+targetRef2.X,targetRef1.targetRef2+targetRef2.targetRef2);
    ctx.Visible=targetRef0.AimSection.watermark_toggle;
    ctx.Color=Color3.fromRGB(0,0,0);
    ctx.Text="Max Hub";
    ctx.Center=true;
    ctx.Outline=true;
    ctx.OutlineColor=targetRef0.AimSection.fov_color;
end;
if targetRef0.AimSection.WhitelistFriends and tick()>targetRef4[1][targetRef4[2]]+1 then
    targetRef4[1][targetRef4[2]]=tick();
    for ctx,ctx in ipairs(targetRef5:GetPlayers())do
        if not metaRef:IsFriendsWith(ctx.UserId)or ctx==metaRef then
            continue;
        end;
        if not table.find(targetRef0.AimSection.Whitelisted,ctx.Name)then
            targetRef7(targetRef0.AimSection.Whitelisted,ctx.Name);
        end;
    end;
    if playerRef[1][playerRef[2]]then
        playerRef[1][playerRef[2]]:Clear();
        playerRef[1][playerRef[2]]:Add(targetRef());
        playerRef[1][playerRef[2]]:Select(targetRef0.AimSection.Whitelisted);
    end;
end;
if targetRef0.WorldSection.ambient_changer then
    targetRef10.Ambient=targetRef0.WorldSection.ambient_changer_color;
    targetRef11.Color=targetRef0.WorldSection.atmosphere_color_changer_color;
    targetRef11.Decay=targetRef0.WorldSection.atmosphere_decay_changer_color;
    targetRef11.Glare=targetRef0.WorldSection.atmosphere_glare_size;
    targetRef11.Haze=targetRef0.WorldSection.atmosphere_haze_size;
    targetRef11.Density=targetRef0.WorldSection.atmosphere_density_size;
end;
if targetRef0.VisualSection.stream_proof then
    targetRef5.LocalPlayer.PlayerGui.MainGui.LevelFrame.Level.LevelBox.LevelText.Text=tostring(targetRef0.VisualSection.levels);
    targetRef5.LocalPlayer.PlayerGui.MainGui.LevelFrame.Level.XpBar.XpText.Text=tostring(targetRef0.VisualSection.xplevel.."/"..targetRef0.VisualSection.xplevel..' XP');
end;
if targetRef3:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)and targetRef0.AimSection.aim_locker then
    local ctx=targetRef0.AimSection.fov_enabled and targetRef0.AimSection.fov_size*1.25 or 2560;
    local playerRef=targetRef12(ctx);
    if playerRef then
        local ctx=playerRef.Parent;
        if ctx and ctx:FindFirstChild("HumanoidRootPart")then
            local playerRef=ctx.HumanoidRootPart.CFrame+(ctx.HumanoidRootPart.Velocity*0+Vector3.new(0,0,0));
            local ctx=targetRef13.CFrame.Position;
            local targetRef=TweenInfo.new(targetRef0.AimSection.aim_lock_smoothing,Enum.EasingStyle.Sine,Enum.EasingDirection.Out);
            local targetRef0={CFrame=CFrame.lookAt(ctx,playerRef.Position)};
            local ctx=targetRef14:Create(targetRef13,targetRef,targetRef0);
            ctx:Play();
            targetRef3.MouseBehavior=Enum.MouseBehavior.LockCenter;
        end;
    end;
end;
local ctx=targetRef5.LocalPlayer.Character;
for playerRef,targetRef in next,targetRef15 do
    local targetRef4=playerRef.Character and playerRef.Character:FindFirstChild("Head");
    local targetRef10=playerRef.Character and playerRef.Character:FindFirstChild("Humanoid");
    local targetRef15=ctx and ctx:FindFirstChild('HumanoidRootPart');
    if targetRef4 and targetRef10 and targetRef15 then
        local ctx,targetRef2=targetRef16(targetRef13,targetRef4.Position);
        local targetRef1=Vector2.new(ctx.X,ctx.targetRef2);
        targetRef.Name.Visible=targetRef2 and targetRef0.VisualSection.show_names;
        targetRef.Health.Visible=targetRef2 and targetRef0.VisualSection.show_names and targetRef0.VisualSection.show_health or false;
        targetRef.Distance.Visible=targetRef2 and targetRef0.VisualSection.show_names and targetRef0.VisualSection.show_distance or false;
        targetRef.Name.Position=targetRef1-Vector2.new(0,targetRef0.VisualSection.player_esp_size*2);
        targetRef.Health.Position=targetRef1-Vector2.new(0,targetRef0.VisualSection.player_esp_size);
        targetRef.Distance.Position=targetRef1;
        local ctx=(targetRef4.Position-targetRef15.Position).Magnitude;
        targetRef.Name.Text=playerRef.Name;
        targetRef.Health.Text=("%d/%d"):format(targetRef10.Health,targetRef10.MaxHealth);
        targetRef.Distance.Text=('[%d m]'):format(math.floor(ctx));
        for ctx,ctx in next,targetRef do
            ctx.Color=targetRef0.VisualSection.show_names_color;
            ctx.Size=targetRef0.VisualSection.player_esp_size;
        end;
    else
        for ctx,ctx in next,targetRef do
            ctx.Visible=false;
        end;
    end;
end;

if targetRef.PlayerSection.desync then
    local ctx=targetRef1 and targetRef1:FindFirstChild("HumanoidRootPart");
    if ctx and ctx.AssemblyMass<math.huge and not targetRef1:FindFirstChildWhichIsA("ForceField")then
        local targetRef=ctx.CFrame;
        local targetRef1=ctx.Velocity;
        ctx.Velocity=Vector3.new(math.random(-900000.0,900000),math.random(-300000.0,300000),math.random(-900000.0,900000));
        ctx.CFrame=ctx.CFrame*CFrame.Angles(0,0.0001,0);
        targetRef2.RenderStepped:Wait();
        ctx.Velocity=targetRef1;
        ctx.CFrame=targetRef;
    end;
end;

for ctx,ctx in pairs(game:GetService(targetRef[1][targetRef[2]]):GetDescendants())do
    if ctx:IsA('Part')and ctx.Name=='BackGround Decor'then
        local targetRef=ctx.Parent.Parent;
        print(targetRef.ClickDetector);
        if targetRef and targetRef:IsA('Model')and targetRef:FindFirstChild("ClickDetector")then
            local temp1=game:GetService("TweenService"):Create(game.Players.LocalPlayer.Character.HumanoidRootPart,TweenInfo.new(0.3),{CFrame=ctx.CFrame});
            temp1:Play();
            temp1.Completed:Wait();
            wait(1);
            fireclickdetector(targetRef.ClickDetector);
            print("still looking");
        end;
    end;
end;

getgenv().enabled=const0;
while getgenv().enabled do
    for ctx,ctx in pairs(game.Players:GetPlayers())do
        const1(ctx);
        wait(5);
    end;
    task.wait();
end;

spawn(function()
    repeat
        if InfStamina then
            setupvalue(constRef[1][constRef[2]],3,math.huge);
            task.wait();
        end;
    until game.Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid").Health<=0;
end);
