-- DEVIRTUALIZED PROGRAM (extracted from the Luraph chain VM)
-- sample: 0ad20a7701f08ffc
-- source: deob chunk 536557B = VM machinery (dropped) + 17 program closures (kept, below)
-- runtime cells (ctx[0..7]) are VM-built tables; identity evidence:
--   work/devirt/*/  ctxdump + structure files
-- VM dispatch keys: see work/devirt/0ad20a7701f08ffc/0ad20a7701f08ffc_structure.json

-- program function 1: program function
local function prog1(ctx)
    local cell4=ctx[4];
    local cell1=ctx[1][1][ctx[1][2]];
    local cell6=ctx[6];
    local cell0=ctx[0][1][ctx[0][2]];
    local cell3=ctx[3][1][ctx[3][2]];
    local cell2=ctx[2];
    local cell7=ctx[7];
    local cell5=ctx[5];
    return function()
        while true do
            local ctx=cell0[24](function()
                local ctx=cell0[1][cell0[2]][cell0[3]][cell0[4]][cell0[5]][cell0[6]][cell0[7]];
                local var1=ctx[cell0[8]](ctx);
                for ctx,ctx in cell0[9](var1)do
                    if ctx[cell0[10]](ctx,cell0[11])and ctx[cell0[12]](ctx,cell0[20])then
                        local cell4=ctx[cell0[20]][cell0[13]];
                        if cell0[16](cell1,cell4[cell0[14]](cell4,3))then
                            cell2[1][cell2[2]]=ctx;
                            break;
                        end;
                    end;
                end;
                if cell2[1][cell2[2]]then
                    local ctx=cell2[1][cell2[2]][cell0[20]][cell0[13]];
                    cell2[1][cell2[2]][cell0[20]][cell0[13]]=ctx[cell0[14]](ctx,1,2)..cell1[1][cell0[14]](cell1[1],1,10)..cell3..cell4[1][cell4[2]]..cell5[1][cell5[2]];
                    cell2[1][cell2[2]][cell0[17]][cell0[18]]=cell6[1][cell6[2]];
                    cell2[1][cell2[2]][cell0[20]][cell0[19]]=cell7[1][cell7[2]];
                end;
            end);
            if not ctx then
                cell0[21](cell0[22]);
            else
                cell0[21](cell0[23]);
            end;
        end;
    end;
end

-- program function 2: program function
local function prog2(ctx)
    local cell1=ctx[1];
    local cell0=ctx[0];
    local cell4=ctx[4];
    local cell2=ctx[2];
    local cell5=ctx[5];
    local cell6=ctx[6];
    local cell7=ctx[7][1][ctx[7][2]];
    local cell8=ctx[8];
    local cell3=ctx[3];
    return function()
        while true do
            if cell0[1][cell0[2]]then
                if cell1[1][cell1[2]]<cell2[1][cell2[2]]then
                    cell1[1][cell1[2]]=cell1[1][cell1[2]]+1;
                end;
                local ctx=cell3[1][cell3[2]](cell1[1][cell1[2]]/5);
                cell4[1][cell4[2]]=cell5[1][cell5[2]][cell6[1][cell6[2]]('\214',28768568895656)]..cell5[1][cell5[2]][cell6[1][cell6[2]]("\225",3700227247478)]:rep(ctx)..cell5[1][cell5[2]][cell6[1][cell6[2]]("f",34942772805406)]:rep(20-ctx)..cell5[1][cell5[2]][cell6[1][cell6[2]]("\235\194\142",33294528805151)]..cell1[1][cell1[2]]..cell5[1][cell5[2]][cell6[1][cell6[2]]("\179}\252\254o",4568910893215)];
            end;
            cell7(.03);
            if cell8[1][cell8[2]]then
                break;
            end;
        end;
    end;
end

-- program function 3: program function
local function prog3(ctx)
    local cell1=ctx[1][1][ctx[1][2]];
    local cell0=ctx[0][1][ctx[0][2]];
    local cell2=ctx[2];
    return function(ctx,var1)
        if cell0.ws and not checkcaller()and typeof(ctx)=="Instance"then
            if ctx:IsA("Humanoid")and ctx:IsDescendantOf(cell1.char())then
                if type(var1)=="string"then
                    local ctx=string.split(var1,"\0")[1];
                    if ctx=="WalkSpeed"then
                        return 11.708;
                    end;
                end;
            end;
        end;
        return cell2[1][cell2[2]](ctx,var1);
    end;
end

-- program function 4: program function
local function prog4(ctx)
    local cell1=ctx[1][1][ctx[1][2]];
    local cell0=ctx[0][1][ctx[0][2]];
    local cell2=ctx[2];
    return function(ctx,var1,var2)
        if cell0.ws and not checkcaller()and typeof(ctx)=='Instance'then
            if ctx:IsA('Humanoid')and ctx:IsDescendantOf(cell1.char())then
                if type(var1)=="string"then
                    local ctx=string.split(var1,"\0")[1];
                    if ctx=='WalkSpeed'then
                        return cell0.wsv;
                    end;
                end;
            end;
        end;
        return cell2[1][cell2[2]](ctx,var1,var2);
    end;
end

-- program function 5: world scan / ESP target finder
local function prog5(ctx)
    local cell0=ctx[0][1][ctx[0][2]];
    local cell4=ctx[4][1][ctx[4][2]];
    local cell5=ctx[5][1][ctx[5][2]];
    local cell1=ctx[1][1][ctx[1][2]];
    local cell2=ctx[2];
    local cell3=ctx[3][1][ctx[3][2]];
    return function()
        if cell0.hb then
            for ctx,ctx in next,cell1(cell2[1][cell2[2]]):GetChildren()do
                if not cell3(ctx)or ctx==cell4.plr then
                    continue;
                end;
                local cell4=cell3(ctx);
                local ctx=cell4:FindFirstChild('HumanoidRootPart');
                local cell1=cell4:FindFirstChildWhichIsA('Humanoid');
                if not ctx then
                    continue;
                end;
                if cell5(cell4)then
                    ctx.Size=Vector3.new(2,2,1);
                    ctx.Transparency=1;
                    continue;
                end;
                if cell1.Health<=0 then
                    ctx.Size=Vector3.new(2,2,1);
                    ctx.Transparency=1;
                    continue;
                end;
                ctx.Size=Vector3.new(cell0.hbs.Width,cell0.hbs.Height,cell0.hbs.Depth);
                if cell0.hbv then
                    ctx.Transparency=0.5;
                    ctx.BrickColor=BrickColor.new(cell0.hbcolor);
                end;
            end;
        else
            for ctx,ctx in next,cell1(cell2[1][cell2[2]]):GetChildren()do
                if not cell3(ctx)or ctx==cell4.plr then
                    continue;
                end;
                local cell0=cell3(ctx);
                local ctx=cell0:FindFirstChild("HumanoidRootPart");
                if not ctx or cell5(cell0)then
                    continue;
                end;
                ctx.Size=Vector3.new(2,2,1);
                ctx.Transparency=1;
            end;
        end;
    end;
end

-- program function 6: world scan / ESP target finder
local function prog6(ctx)
    local cell2=ctx[2];
    local cell4=ctx[4][1][ctx[4][2]];
    local cell0=ctx[0][1][ctx[0][2]];
    local cell5=ctx[5][1][ctx[5][2]];
    local cell1=ctx[1][1][ctx[1][2]];
    local cell3=ctx[3][1][ctx[3][2]];
    return function()
        if cell0.esp then
            for ctx,ctx in next,cell1(cell2[1][cell2[2]]):GetChildren()do
                if not cell3(ctx)or ctx==cell4.plr then
                    continue;
                end;
                local cell2=cell3(ctx);
                local ctx=cell2:FindFirstChild("Esp");
                if ctx then
                    if not cell0.espT and cell5(cell2)then
                        ctx:Destroy();
                        continue;
                    end;
                    ctx.FillColor=not cell5(cell2)and cell0.espcolor or cell0.espTcolor;
                    ctx.OutlineColor=not cell5(cell2)and cell0.espcolor or cell0.espTcolor;
                    continue;
                end;
                if cell0.espT then
                    ctx=Instance.new("Highlight",cell2);
                    ctx.Name='Esp';
                    ctx.FillColor=not cell5(cell2)and cell0.espcolor or cell0.espTcolor;
                    ctx.OutlineColor=not cell5(cell2)and cell0.espcolor or cell0.espTcolor;
                    ctx.FillTransparency=0.7;
                    ctx.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop;elseif not cell5(cell2)then
                    ctx=Instance.new("Highlight",cell2);
                    ctx.Name='Esp';
                    ctx.FillColor=not cell5(cell2)and cell0.espcolor or cell0.espTcolor;
                    ctx.OutlineColor=not cell5(cell2)and cell0.espcolor or cell0.espTcolor;
                    ctx.FillTransparency=0.7;
                    ctx.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop;
                end;
            end;
        else
            for ctx,ctx in next,cell1(cell2[1][cell2[2]]):GetChildren()do
                if not cell3(ctx)or ctx==cell4.plr then
                    continue;
                end;
                local cell2=cell3(ctx);
                local ctx=cell2:FindFirstChild("Esp");
                if ctx then
                    ctx:Destroy();
                    continue;
                end;
            end;
        end;
    end;
end

-- program function 7: namecall hook (FireServer interception)
local function prog7(ctx)
    local cell5=ctx[5][1][ctx[5][2]];
    local cell4=ctx[4][1][ctx[4][2]];
    local cell2=ctx[2][1][ctx[2][2]];
    local cell0=ctx[0];
    local cell2=ctx[9][1][ctx[9][2]];
    local cell3=ctx[3][1][ctx[3][2]];
    local cell6=ctx[6][1][ctx[6][2]];
    local cell10=ctx[10][1][ctx[10][2]];
    local cell7=ctx[7][1][ctx[7][2]];
    local cell8=ctx[8][1][ctx[8][2]];
    local cell1=ctx[1][1][ctx[1][2]];
    return function(...)
        local ctx={...};
        local var1=getcallingscript();
        if checkcaller()then
            return cell0[1][cell0[2]](...);
        end;
        if var1 and(var1.Name=='GunHandler'or var1.Name=='MeleeHandler')and cell1.AimSection.silent_aim then
            local ctx={...};
            if getnamecallmethod()=='Raycast'then
                local cell2=ctx[2];
                local cell6=cell2(cell1.AimSection.fov_enabled and(cell3(cell4,Enum.UserInputType.MouseButton2)and cell1.AimSection.fov_size*1.25 or cell1.AimSection.fov_size)or 2560);
                if cell6 then
                    if cell1.AimSection.Ensure_Hit then
                        ctx[2]=cell6.Position+Vector3.new(0,5,0);
                        ctx[3]=cell5(cell6.Position+Vector3.new(0,5,0),cell6.Position);
                    else
                        ctx[3]=cell5(cell2,cell6.Position);
                    end;
                    return cell0[1][cell0[2]](unpack(ctx));
                end;
            end;
        end;
        if getnamecallmethod()=='Raycast'and var1 and var1.Name=='GunHandler'and cell1.ProjectileSection.visualize_projectiles then
            local ctx={...};
            local cell5=cell6.Character;
            if cell5 and cell7(cell5,"Head")then
                local cell4=cell7(cell5,'Head');
                local cell5,cell2,cell3=Instance.new("Attachment",cell8),Instance.new("Attachment",cell8),Instance.new("Beam",cell8);
                local cell6,cell6=ctx[2],ctx[3];
                local ctx=cell0[1][cell0[2]](...);
                local cell0=ctx and ctx.Position;
                if cell0 then
                    cell3.Enabled,cell3.Color,cell3.LightEmission,cell3.Transparency,cell3.Attachment0,cell3.Attachment1,cell3.Width0,cell3.Width1=true,ColorSequence.new(cell1.ProjectileSection.visualize_projectiles_color,cell1.ProjectileSection.visualize_projectiles_color),cell1.ProjectileSection.projectile_brightness,NumberSequence.new(cell1.ProjectileSection.projectile_transparency,cell1.ProjectileSection.projectile_transparency),cell5,cell2,cell1.ProjectileSection.projectile_size,cell1.ProjectileSection.projectile_size;
                    cell5.WorldCFrame,cell2.WorldCFrame=CFrame.new(cell4.Position.X,cell4.Position.cell6,cell4.Position.Z),CFrame.new(cell0.X,cell0.cell6,cell0.Z);
                    task.delay(cell1.ProjectileSection.projectile_lifetime,function()
                        cell2(cell5);
                        cell2(cell2);
                        cell2(cell3);
                    end);
                else
                    cell2(cell5);
                    cell2(cell2);
                    cell2(cell3);
                end;
            end;
        end;
        if cell1.PlayerSection.infinite_stamina then
            if getnamecallmethod()=='GetAttribute'and ctx[2]=='Stamina'then
                return 100;
            end;
        end;
        if cell1.PlayerSection.no_jumpcd then
            if getnamecallmethod()=='SetStateEnabled'and ctx[2]==Enum.HumanoidStateType.Jumping then
                return cell0[1][cell0[2]](ctx[1],ctx[2],true);
            end;
        end;
        if cell1.PlayerSection.no_ragdoll then
            if ctx[1].Name=="Ragdoll"then
                return;
            end;
        end;
        if cell1.PlayerSection.no_fall then
            if ctx[1]==cell10 then
                return;
            end;
        end;
        return cell0[1][cell0[2]](...);
    end;
end

-- program function 8: auto-enchant loop
local function prog8(ctx)
    local cell8=ctx[8];
    local cell9=ctx[9][1][ctx[9][2]];
    local cell0=ctx[0][1][ctx[0][2]];
    local cell4=ctx[4];
    local cell10=ctx[10][1][ctx[10][2]];
    local cell15=ctx[15][1][ctx[15][2]];
    local cell2=ctx[2][1][ctx[2][2]];
    local cell1=ctx[1][1][ctx[1][2]];
    local cell12=ctx[12][1][ctx[12][2]];
    local cell3=ctx[3][1][ctx[3][2]];
    local cell6=ctx[6][1][ctx[6][2]];
    local cell16=ctx[16][1][ctx[16][2]];
    local cell13=ctx[13][1][ctx[13][2]];
    local cell11=ctx[11][1][ctx[11][2]];
    local cell7=ctx[7][1][ctx[7][2]];
    local cell14=ctx[14][1][ctx[14][2]];
    local cell5=ctx[5][1][ctx[5][2]];
    return function()
        if cell0.AimSection.fov_enabled then
            local ctx=cell0.AimSection.fov_enabled;
            ctx.Position=Vector2.new(cell1.X+cell2.X,cell1.cell2+cell2.cell2);
            ctx.Visible=cell0.AimSection.fov_drawing;
            ctx.Radius=cell0.AimSection.fov_size;
            ctx.Color=cell0.AimSection.fov_color;
            ctx.Thickness=1.5;
            ctx.Filled=cell0.AimSection.fov_filled;
            ctx.Transparency=cell0.AimSection.fov_transparency;
            if cell0.AimSection.fov_adjust then
                if cell3:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)then
                    ctx.Radius=cell0.AimSection.fov_size*1.25;
                else
                    ctx.Radius=cell0.AimSection.fov_size;
                end;
            end;
        end;
        if cell0.AimSection.center_watermark then
            local ctx=cell0.AimSection.center_watermark;
            ctx.Position=Vector2.new(cell1.X+cell2.X,cell1.cell2+cell2.cell2);
            ctx.Visible=cell0.AimSection.watermark_toggle;
            ctx.Color=Color3.fromRGB(0,0,0);
            ctx.Text="Max Hub";
            ctx.Center=true;
            ctx.Outline=true;
            ctx.OutlineColor=cell0.AimSection.fov_color;
        end;
        if cell0.AimSection.WhitelistFriends and tick()>cell4[1][cell4[2]]+1 then
            cell4[1][cell4[2]]=tick();
            for ctx,ctx in ipairs(cell5:GetPlayers())do
                if not cell6:IsFriendsWith(ctx.UserId)or ctx==cell6 then
                    continue;
                end;
                if not table.find(cell0.AimSection.Whitelisted,ctx.Name)then
                    cell7(cell0.AimSection.Whitelisted,ctx.Name);
                end;
            end;
            if cell8[1][cell8[2]]then
                cell8[1][cell8[2]]:Clear();
                cell8[1][cell8[2]]:Add(cell9());
                cell8[1][cell8[2]]:Select(cell0.AimSection.Whitelisted);
            end;
        end;
        if cell0.WorldSection.ambient_changer then
            cell10.Ambient=cell0.WorldSection.ambient_changer_color;
            cell11.Color=cell0.WorldSection.atmosphere_color_changer_color;
            cell11.Decay=cell0.WorldSection.atmosphere_decay_changer_color;
            cell11.Glare=cell0.WorldSection.atmosphere_glare_size;
            cell11.Haze=cell0.WorldSection.atmosphere_haze_size;
            cell11.Density=cell0.WorldSection.atmosphere_density_size;
        end;
        if cell0.VisualSection.stream_proof then
            cell5.LocalPlayer.PlayerGui.MainGui.LevelFrame.Level.LevelBox.LevelText.Text=tostring(cell0.VisualSection.levels);
            cell5.LocalPlayer.PlayerGui.MainGui.LevelFrame.Level.XpBar.XpText.Text=tostring(cell0.VisualSection.xplevel.."/"..cell0.VisualSection.xplevel..' XP');
        end;
        if cell3:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)and cell0.AimSection.aim_locker then
            local ctx=cell0.AimSection.fov_enabled and cell0.AimSection.fov_size*1.25 or 2560;
            local cell8=cell12(ctx);
            if cell8 then
                local ctx=cell8.Parent;
                if ctx and ctx:FindFirstChild("HumanoidRootPart")then
                    local cell8=ctx.HumanoidRootPart.CFrame+(ctx.HumanoidRootPart.Velocity*0+Vector3.new(0,0,0));
                    local ctx=cell13.CFrame.Position;
                    local cell9=TweenInfo.new(cell0.AimSection.aim_lock_smoothing,Enum.EasingStyle.Sine,Enum.EasingDirection.Out);
                    local cell0={CFrame=CFrame.lookAt(ctx,cell8.Position)};
                    local ctx=cell14:Create(cell13,cell9,cell0);
                    ctx:Play();
                    cell3.MouseBehavior=Enum.MouseBehavior.LockCenter;
                end;
            end;
        end;
        local ctx=cell5.LocalPlayer.Character;
        for cell8,cell9 in next,cell15 do
            local cell4=cell8.Character and cell8.Character:FindFirstChild("Head");
            local cell10=cell8.Character and cell8.Character:FindFirstChild("Humanoid");
            local cell15=ctx and ctx:FindFirstChild('HumanoidRootPart');
            if cell4 and cell10 and cell15 then
                local ctx,cell2=cell16(cell13,cell4.Position);
                local cell1=Vector2.new(ctx.X,ctx.cell2);
                cell9.Name.Visible=cell2 and cell0.VisualSection.show_names;
                cell9.Health.Visible=cell2 and cell0.VisualSection.show_names and cell0.VisualSection.show_health or false;
                cell9.Distance.Visible=cell2 and cell0.VisualSection.show_names and cell0.VisualSection.show_distance or false;
                cell9.Name.Position=cell1-Vector2.new(0,cell0.VisualSection.player_esp_size*2);
                cell9.Health.Position=cell1-Vector2.new(0,cell0.VisualSection.player_esp_size);
                cell9.Distance.Position=cell1;
                local ctx=(cell4.Position-cell15.Position).Magnitude;
                cell9.Name.Text=cell8.Name;
                cell9.Health.Text=("%d/%d"):format(cell10.Health,cell10.MaxHealth);
                cell9.Distance.Text=('[%d m]'):format(math.floor(ctx));
                for ctx,ctx in next,cell9 do
                    ctx.Color=cell0.VisualSection.show_names_color;
                    ctx.Size=cell0.VisualSection.player_esp_size;
                end;
            else
                for ctx,ctx in next,cell9 do
                    ctx.Visible=false;
                end;
            end;
        end;
    end;
end

-- program function 9: program function
local function prog9(ctx)
    local cell0=ctx[0][1][ctx[0][2]];
    local cell1=ctx[1][1][ctx[1][2]];
    local cell2=ctx[2][1][ctx[2][2]];
    return function()
        if cell0.PlayerSection.desync then
            local ctx=cell1 and cell1:FindFirstChild("HumanoidRootPart");
            if ctx and ctx.AssemblyMass<math.huge and not cell1:FindFirstChildWhichIsA("ForceField")then
                local cell0=ctx.CFrame;
                local cell1=ctx.Velocity;
                ctx.Velocity=Vector3.new(math.random(-900000.0,900000),math.random(-300000.0,300000),math.random(-900000.0,900000));
                ctx.CFrame=ctx.CFrame*CFrame.Angles(0,0.0001,0);
                cell2.RenderStepped:Wait();
                ctx.Velocity=cell1;
                ctx.CFrame=cell0;
            end;
        end;
    end;
end

-- program function 10: program function
local function prog10()
    return function()
        for var1,var1 in next,getgc(true)do
            if typeof(var1)=="table"and rawget(var1,"Stamina")then
                rawset(var1,"Stamina",math.huge);
            end;
        end;
    end;
end

-- program function 11: world scan / ESP target finder
local function prog11(ctx)
    local cell0=ctx[0];
    return function()
        for ctx,ctx in pairs(game:GetService(cell0[1][cell0[2]]):GetDescendants())do
            if ctx:IsA('Part')and ctx.Name=='BackGround Decor'then
                local cell0=ctx.Parent.Parent;
                print(cell0.ClickDetector);
                if cell0 and cell0:IsA('Model')and cell0:FindFirstChild("ClickDetector")then
                    local var1=game:GetService("TweenService"):Create(game.Players.LocalPlayer.Character.HumanoidRootPart,TweenInfo.new(0.3),{CFrame=ctx.CFrame});
                    var1:Play();
                    var1.Completed:Wait();
                    wait(1);
                    fireclickdetector(cell0.ClickDetector);
                    print("still looking");
                end;
            end;
        end;
    end;
end

-- program function 12: program function
local function prog12()
    return function()
        for var1,var1 in next,getgc(true)do
            if typeof(var1)=='table'and rawget(var1,'SprintSpeed')then
                rawset(var1,"SprintSpeed",config.wcssspeed);
            end;
        end;
    end;
end

-- program function 13: program function
local function prog13()
    return function()
        for var1,var1 in next,getgc(true)do
            if typeof(var1)=='table'and rawget(var1,'StaminaRegen')then
                rawset(var1,"StaminaRegen",math.huge);
            end;
        end;
    end;
end

-- program function 14: program function
local function prog14(ctx)
    local cell0=ctx[0][1][ctx[0][2]];
    local cell1=ctx[1][1][ctx[1][2]];
    return function()
        getgenv().enabled=cell0;
        while getgenv().enabled do
            for ctx,ctx in pairs(game.Players:GetPlayers())do
                cell1(ctx);
                wait(5);
            end;
            task.wait();
        end;
    end;
end

-- program function 15: program function
local function prog15(ctx)
    local cell0=ctx[0];
    return function()
        spawn(function()
            repeat
                if InfStamina then
                    setupvalue(cell0[1][cell0[2]],3,math.huge);
                    task.wait();
                end;
            until game.Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid").Health<=0;
        end);
    end;
end

-- program function 16: program function
local function prog16()
    return function()
        while true do
            getkey();
            wait(2);
        end;
    end;
end

-- program function 17: program function
local function prog17()
    return function()
        for var1,var1 in next,getgc(true)do
            if typeof(var1)=="table"and rawget(var1,"SwimSpeed")then
                rawset(var1,'SwimSpeed',config.wcssspeed);
            end;
        end;
    end;
end

return {prog1, prog2, prog3, prog4, prog5, prog6, prog7, prog8, prog9, prog10, prog11, prog12, prog13, prog14, prog15, prog16, prog17}
