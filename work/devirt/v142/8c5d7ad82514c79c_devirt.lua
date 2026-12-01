local function programFunction1()
    while true do
        local ctx=constRef0[24](function()
            local ctx=constRef0[1][constRef0[2]][constRef0[3]][constRef0[4]][constRef0[5]][constRef0[6]][constRef0[7]];
            local temp1=ctx[constRef0[8]](ctx);
            for ctx,ctx in constRef0[9](temp1_2)do
                if ctx[constRef0[10]](ctx,constRef0[11])and ctx[constRef0[12]](ctx,constRef0[20])then
                    local const3=ctx[constRef0[20]][constRef0[13]];
                    if constRef0[16](const1,const3[constRef0[14]](const3,3))then
                        constRef[1][constRef[2]]=ctx;
                        break;
                    end;
                end;
            end;
            if constRef[1][constRef[2]]then
                local ctx=constRef[1][constRef[2]][constRef0[20]][constRef0[13]];
                constRef[1][constRef[2]][constRef0[20]][constRef0[13]]=ctx[constRef0[14]](ctx,1,2)..const1[1][constRef0[14]](const1[1],1,10)..const3..constRef4[1][constRef4[2]]..constRef5[1][constRef5[2]];
                constRef[1][constRef[2]][constRef0[17]][constRef0[18]]=constRef6[1][constRef6[2]];
                constRef[1][constRef[2]][constRef0[20]][constRef0[19]]=constRef7[1][constRef7[2]];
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
            if constRef1[1][constRef1[2]]<constRef2[1][constRef2[2]]then
                constRef1[1][constRef1[2]]=constRef1[1][constRef1[2]]+1;
            end;
            local ctx=constRef3[1][constRef3[2]](constRef1[1][constRef1[2]]/5);
            constRef4[1][constRef4[2]]=constRef5[1][constRef5[2]][constRef[1][constRef[2]]("\222",28360534550316)]..constRef5[1][constRef5[2]][constRef[1][constRef[2]]('\228',30909675434098)]:rep(ctx)..constRef5[1][constRef5[2]][constRef[1][constRef[2]]('\149',3352324279346)]:rep(20-ctx)..constRef5[1][constRef5[2]][constRef[1][constRef[2]]('\1430?',16194668411626)]..constRef1[1][constRef1[2]]..constRef5[1][constRef5[2]][constRef[1][constRef[2]]("E\235\175\221\236",30452247457480)];
        end;
        const7(.03);
        if constRef8[1][constRef8[2]]then
            break;
        end;
    end;
end

local function walkSpeedHook(ctx,var1)
    if const0.ws and not checkcaller()and typeof(ctx)=='Instance'then
        if ctx:IsA("Humanoid")and ctx:IsDescendantOf(const1.char())then
            if type(temp1)=='string'then
                local ctx=string.split(temp1_2,"\0")[1];
                if ctx=="WalkSpeed"then
                    return 11.708;
                end;
            end;
        end;
    end;
    return constRef[1][constRef[2]](ctx,temp1_3);
end

local function walkSpeedHook2(ctx,var1,var2)
    if const0.ws and not checkcaller()and typeof(ctx)=='Instance'then
        if ctx:IsA("Humanoid")and ctx:IsDescendantOf(const1.char())then
            if type(temp1)=='string'then
                local ctx=string.split(temp1_2,'\0')[1];
                if ctx=="WalkSpeed"then
                    return const0.wsv;
                end;
            end;
        end;
    end;
    return constRef[1][constRef[2]](ctx,temp1_3,temp2);
end

local function worldScan()
    if const0.hb then
        for ctx,ctx in next,humanoidRef(constRef[1][constRef[2]]):GetChildren()do
            if not const3(ctx)or ctx==metaRef.plr then
                continue;
            end;
            local constRef=const3(ctx);
            local ctx=constRef:FindFirstChild("HumanoidRootPart");
            local humanoidRef=constRef:FindFirstChildWhichIsA("Humanoid");
            if not ctx then
                continue;
            end;
            if const5(constRef)then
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
            local ctx=const0:FindFirstChild('HumanoidRootPart');
            if not ctx or const5(const0)then
                continue;
            end;
            ctx.Size=Vector3.new(2,2,1);
            ctx.Transparency=1;
        end;
    end;
end

local function programFunction6()
    if const0.esp then
        for ctx,ctx in next,const1(constRef[1][constRef[2]]):GetChildren()do
            if not const3(ctx)or ctx==metaRef.plr then
                continue;
            end;
            local constRef=const3(ctx);
            local ctx=constRef:FindFirstChild('Esp');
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
                ctx.Name="Esp";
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
end

local function hookNamecall(...)
    local ctx={...};
    local temp1=getcallingscript();
    if checkcaller()then
        return constRef[1][constRef[2]](...);
    end;
    if temp1_2 and(temp1_3.Name=="GunHandler"or temp1_4.Name=='MeleeHandler')and const1.AimSection.silent_aim then
        local ctx={...};
        if getnamecallmethod()=='Raycast'then
            local const22=ctx[2];
            local const7=const22(const1.AimSection.fov_enabled and(const3(const4,Enum.UserInputType.MouseButton2)and const1.AimSection.fov_size*1.25 or const1.AimSection.fov_size)or 2560);
            if const7 then
                if const1.AimSection.Ensure_Hit then
                    ctx[2]=const7.Position+Vector3.new(0,5,0);
                    ctx[3]=const5(const7.Position+Vector3.new(0,5,0),const7.Position);
                else
                    ctx[3]=const5(const22,const7.Position);
                end;
                return constRef[1][constRef[2]](unpack(ctx));
            end;
        end;
    end;
    if getnamecallmethod()=='Raycast'and temp1_5 and temp1_6.Name=='GunHandler'and const1.ProjectileSection.visualize_projectiles then
        local ctx={...};
        local const22=playerRef.Character;
        if const22 and const7(const22,'Head')then
            local playerRef=const7(const22,'Head');
            local const22,const7,metaRef=Instance.new('Attachment',const8),Instance.new('Attachment',const8),Instance.new("Beam",const8);
            local const8,const8=ctx[2],ctx[3];
            local ctx=constRef[1][constRef[2]](...);
            local const8=ctx and ctx.Position;
            if const8 then
                metaRef.Enabled,metaRef.Color,metaRef.LightEmission,metaRef.Transparency,metaRef.Attachment0,metaRef.Attachment1,metaRef.Width0,metaRef.Width1=true,ColorSequence.new(const1.ProjectileSection.visualize_projectiles_color,const1.ProjectileSection.visualize_projectiles_color),const1.ProjectileSection.projectile_brightness,NumberSequence.new(const1.ProjectileSection.projectile_transparency,const1.ProjectileSection.projectile_transparency),const22,const7,const1.ProjectileSection.projectile_size,const1.ProjectileSection.projectile_size;
                const22.WorldCFrame,const7.WorldCFrame=CFrame.new(playerRef.Position.X,playerRef.Position.Y,playerRef.Position.Z),CFrame.new(const8.X,const8.Y,const8.Z);
                task.delay(const1.ProjectileSection.projectile_lifetime,function()
                    const22(const22);
                    const22(const7);
                    const22(metaRef);
                end);
            else
                const22(const22);
                const22(const7);
                const22(metaRef);
            end;
        end;
    end;
    if const1.PlayerSection.infinite_stamina then
        if getnamecallmethod()=='GetAttribute'and ctx[2]=="Stamina"then
            return 100;
        end;
    end;
    if const1.PlayerSection.no_jumpcd then
        if getnamecallmethod()=='SetStateEnabled'and ctx[2]==Enum.HumanoidStateType.Jumping then
            return constRef[1][constRef[2]](ctx[1],ctx[2],true);
        end;
    end;
    if const1.PlayerSection.no_ragdoll then
        if ctx[1].Name=='Ragdoll'then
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

local function worldScan2()
    if const0.AimSection.fov_enabled then
        local ctx=const0.AimSection.fov_enabled;
        ctx.Position=Vector2.new(const1.X+playerRef.X,const1.Y+playerRef.Y);
        ctx.Visible=const0.AimSection.fov_drawing;
        ctx.Radius=const0.AimSection.fov_size;
        ctx.Color=const0.AimSection.fov_color;
        ctx.Thickness=1.5;
        ctx.Filled=const0.AimSection.fov_filled;
        ctx.Transparency=const0.AimSection.fov_transparency;
        if const0.AimSection.fov_adjust then
            if const3:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)then
                ctx.Radius=const0.AimSection.fov_size*1.25;
            else
                ctx.Radius=const0.AimSection.fov_size;
            end;
        end;
    end;
    if const0.AimSection.center_watermark then
        local ctx=const0.AimSection.center_watermark;
        ctx.Position=Vector2.new(const1.X+playerRef.X,const1.Y+playerRef.Y);
        ctx.Visible=const0.AimSection.watermark_toggle;
        ctx.Color=Color3.fromRGB(0,0,0);
        ctx.Text="Max Hub";
        ctx.Center=true;
        ctx.Outline=true;
        ctx.OutlineColor=const0.AimSection.fov_color;
    end;
    if const0.AimSection.WhitelistFriends and tick()>constRef4[1][constRef4[2]]+1 then
        constRef4[1][constRef4[2]]=tick();
        for ctx,ctx in ipairs(const5:GetPlayers())do
            if not humanoidRef6:IsFriendsWith(ctx.UserId)or ctx==humanoidRef6 then
                continue;
            end;
            if not table.find(const0.AimSection.Whitelisted,ctx.Name)then
                const7(const0.AimSection.Whitelisted,ctx.Name);
            end;
        end;
        if constRef[1][constRef[2]]then
            constRef[1][constRef[2]]:Clear();
            constRef[1][constRef[2]]:Add(const9());
            constRef[1][constRef[2]]:Select(const0.AimSection.Whitelisted);
        end;
    end;
    if const0.WorldSection.ambient_changer then
        const10.Ambient=const0.WorldSection.ambient_changer_color;
        const11.Color=const0.WorldSection.atmosphere_color_changer_color;
        const11.Decay=const0.WorldSection.atmosphere_decay_changer_color;
        const11.Glare=const0.WorldSection.atmosphere_glare_size;
        const11.Haze=const0.WorldSection.atmosphere_haze_size;
        const11.Density=const0.WorldSection.atmosphere_density_size;
    end;
    if const0.VisualSection.stream_proof then
        const5.LocalPlayer.PlayerGui.MainGui.LevelFrame.Level.LevelBox.LevelText.Text=tostring(const0.VisualSection.levels);
        const5.LocalPlayer.PlayerGui.MainGui.LevelFrame.Level.XpBar.XpText.Text=tostring(const0.VisualSection.xplevel..'/'..const0.VisualSection.xplevel..' XP');
    end;
    if const3:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)and const0.AimSection.aim_locker then
        local ctx=const0.AimSection.fov_enabled and const0.AimSection.fov_size*1.25 or 2560;
        local playerRef=const12(ctx);
        if playerRef then
            local ctx=playerRef.Parent;
            if ctx and ctx:FindFirstChild("HumanoidRootPart")then
                local playerRef=ctx.HumanoidRootPart.CFrame+(ctx.HumanoidRootPart.Velocity*0+Vector3.new(0,0,0));
                local ctx=targetRef.CFrame.Position;
                local humanoidRef=TweenInfo.new(const0.AimSection.aim_lock_smoothing,Enum.EasingStyle.Sine,Enum.EasingDirection.Out);
                local const11={CFrame=CFrame.lookAt(ctx,playerRef.Position)};
                local ctx=const14:Create(targetRef,humanoidRef,const11);
                ctx:Play();
                const3.MouseBehavior=Enum.MouseBehavior.LockCenter;
            end;
        end;
    end;
    local ctx=const5.LocalPlayer.Character;
    for playerRef,humanoidRef in next,humanoidRef do
        local const11=playerRef.Character and playerRef.Character:FindFirstChild('Head');
        local humanoidRef6=playerRef.Character and playerRef.Character:FindFirstChild("Humanoid");
        local constRef=ctx and ctx:FindFirstChild('HumanoidRootPart');
        if const11 and humanoidRef6 and constRef then
            local ctx,const5=const16(targetRef,const11.Position);
            local const7=Vector2.new(ctx.X,ctx.Y);
            humanoidRef.Name.Visible=const5 and const0.VisualSection.show_names;
            humanoidRef.Health.Visible=const5 and const0.VisualSection.show_names and const0.VisualSection.show_health or false;
            humanoidRef.Distance.Visible=const5 and const0.VisualSection.show_names and const0.VisualSection.show_distance or false;
            humanoidRef.Name.Position=const7-Vector2.new(0,const0.VisualSection.player_esp_size*2);
            humanoidRef.Health.Position=const7-Vector2.new(0,const0.VisualSection.player_esp_size);
            humanoidRef.Distance.Position=const7;
            local ctx=(const11.Position-constRef.Position).Magnitude;
            humanoidRef.Name.Text=playerRef.Name;
            humanoidRef.Health.Text=("%d/%d"):format(humanoidRef6.Health,humanoidRef6.MaxHealth);
            humanoidRef.Distance.Text=("[%d m]"):format(math.floor(ctx));
            for ctx,ctx in next,humanoidRef do
                ctx.Color=const0.VisualSection.show_names_color;
                ctx.Size=const0.VisualSection.player_esp_size;
            end;
        else
            for ctx,ctx in next,humanoidRef do
                ctx.Visible=false;
            end;
        end;
    end;
end

local function worldScan3()
    if const0.PlayerSection.desync then
        local ctx=const1 and const1:FindFirstChild('HumanoidRootPart');
        if ctx and ctx.AssemblyMass<math.huge and not const1:FindFirstChildWhichIsA("ForceField")then
            local const0=ctx.CFrame;
            local const1=ctx.Velocity;
            ctx.Velocity=Vector3.new(math.random(-900000.0,900000),math.random(-300000.0,300000),math.random(-900000.0,900000));
            ctx.CFrame=ctx.CFrame*CFrame.Angles(0,0.0001,0);
            const2.RenderStepped:Wait();
            ctx.Velocity=const1;
            ctx.CFrame=const0;
        end;
    end;
end

local function fireServer()
    local ctx=game:GetService(constRef[1][constRef[2]]).LocalPlayer;
    local temp1=ctx.Character or ctx.CharacterAdded:Wait();
    local temp2=temp1_2:FindFirstChildWhichIsA("Tool")or ctx.Backpack:FindFirstChild('rod/client',true).Parent;
    if constRef1[1][constRef1[2]]%const2==0 then
        for ctx,ctx in pairs(game:GetService(constRef3[1][constRef3[2]]).zones.fishing:GetChildren())do
            if ctx:FindFirstChild("Abundance")and ctx.Abundance.Value==metaRef.Farming.PoolToFarm then
                constRef5[1][constRef5[2]]=ctx;
                break;
            end;
        end;
    end;
    constRef1[1][constRef1[2]]=constRef1[1][constRef1[2]]+1;
    if metaRef.Farming.SpamCages and game:GetService(constRef3[1][constRef3[2]]).Camera:FindFirstChild("Cage")then
        local ctx={[1]={["CFrame"]=game:GetService(constRef3[1][constRef3[2]]).Camera:FindFirstChild('Cage').hitbox.CFrame}};
        game:GetService(constRef[1][constRef[2]]).LocalPlayer.Character:FindFirstChild('Crab Cage').Deploy:FireServer(unpack(ctx));
    end;
    if metaRef.Farming.AutoClaimCages then
        local ctx=game:GetService(constRef3[1][constRef3[2]]):FindFirstChild('active');
        if ctx then
            for ctx,ctx in ipairs(ctx:GetDescendants())do
                if ctx:FindFirstChild("done")then
                    local constRef=ctx.Parent and ctx.Parent.Parent;
                    if constRef and constRef.Name==metaRef6.Name then
                        local ctx=constRef:FindFirstChild('Prompt');
                        if ctx then
                            fireproximityprompt(ctx);
                        end;
                    end;
                end;
            end;
        end;
    end;
    if metaRef.Player.InfLine and temp2_2 and temp2_3:FindFirstChild("bobber")then
        temp2_4.bobber.RopeConstraint.Length=200;
        temp2_5.bobber.RopeConstraint.WinchSpeed=15;
    end;
    if metaRef.Player.NoShakeFail and temp2_6 and temp2_7:FindFirstChild('values')then
        temp2_8.values.casted.Value=false;
    end;
    if metaRef.Farming.AutoFarm and constRef5[1][constRef5[2]]then
        local ctx=const7(constRef5[1][constRef5[2]]);
        local constRef=metaRef.Farming.Height;
        local constRef3=Vector3.new(constRef5[1][constRef5[2]].Position.X,ctx+constRef,constRef5[1][constRef5[2]].Position.Z);
        local ctx=CFrame.new(constRef3)*CFrame.new(0,0,metaRef.Farming.Center);
        const8(ctx);
    end;
    if metaRef.Farming.BigShakeButton then
        local ctx=game:GetService(constRef[1][constRef[2]]).LocalPlayer.PlayerGui:FindFirstChild("shakeui");
        if ctx and ctx:FindFirstChild('safezone')and ctx.safezone:FindFirstChild("button")then
            local constRef=ctx.safezone.button;
            constRef.Transparency=1;
            constRef.Size=UDim2.new(5,0,5,0);
        end;
    end;
    if metaRef.Farming.AutoShake and game:GetService(constRef[1][constRef[2]]).LocalPlayer.PlayerGui:FindFirstChild('shakeui')then
        local ctx=game:GetService(constRef[1][constRef[2]]).LocalPlayer.PlayerGui:FindFirstChild('shakeui');
        if ctx and ctx:FindFirstChild('safezone')and ctx.safezone:FindFirstChild('button')then
            local constRef=ctx.safezone.button;
            constRef.Transparency=1;
            constRef.Size=UDim2.new(5,0,5,0);
            game:GetService("VirtualUser"):ClickButton1(Vector2.new(9e9,9e9));
        end;
    end;
    if metaRef.Farming.AutoCast and temp2_9 and temp2_10.values.casted.Value==false then
        temp2_11.events.cast:FireServer(100,100);
    end;
end

local function programFunction11()
    local ctx=playerRef.Character.FindFirstChildOfClass(playerRef.Character,'Tool');
    if ctx and game:GetService(constRef[1][constRef[2]])[const2.LocalPlayer.Name]:FindFirstChild(ctx.Name)and game:GetService(constRef[1][constRef[2]])[const2.LocalPlayer.Name]:FindFirstChild(ctx.Name):FindFirstChild("values")then
        const3:Set("Time Until Caught: "..tostring(game:GetService(constRef[1][constRef[2]])[const2.LocalPlayer.Name]:FindFirstChild(ctx.Name).values.lure.Value));
    else
        const3:Set("Waiting For Player");
    end;
end

local function worldScan4()
    for ctx,ctx in pairs(game:GetService(constRef[1][constRef[2]]):GetDescendants())do
        if ctx:IsA('Part')and ctx.Name=='BackGround Decor'then
            local constRef=ctx.Parent.Parent;
            print(constRef.ClickDetector);
            if constRef and constRef:IsA("Model")and constRef:FindFirstChild("ClickDetector")then
                local temp1=game:GetService('TweenService'):Create(game.Players.LocalPlayer.Character.HumanoidRootPart,TweenInfo.new(0.3),{CFrame=ctx.CFrame});
                temp1_2:Play();
                temp1_3.Completed:Wait();
                wait(1);
                fireclickdetector(constRef.ClickDetector);
                print('still looking');
            end;
        end;
    end;
end

local function healthHook()
    spawn(function()
        repeat
            if InfStamina then
                setupvalue(constRef[1][constRef[2]],3,math.huge);
                task.wait();
            end;
        until game.Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid").Health<=0;
    end);
end

local function programFunction14()
    getgenv().enabled=const0;
    while getgenv().enabled do
        for ctx,ctx in pairs(game.Players:GetPlayers())do
            const1(ctx);
            wait(5);
        end;
        task.wait();
    end;
end
