-- DEVIRTUALIZED PROGRAM (extracted from the Luraph chain VM)
-- sample: aef0e120046922d9
-- source: deob chunk 46510B = VM machinery (dropped) + 14 program closures (kept, below)
-- runtime cells (ctx[0..7]) are VM-built tables; identity evidence:
--   work/devirt/*/  ctxdump + structure files
-- VM dispatch keys: see work/devirt/aef0e120046922d9/aef0e120046922d9_structure.json

-- program function 1: program function
local function prog1(ctx)
    local cell5=ctx[5];
    local cell3=ctx[3];
    local cell0=ctx[0];
    local cell2=ctx[2];
    local cell4=ctx[4];
    local cell7=ctx[7];
    local cell1=ctx[1];
    local cell6=ctx[6];
    return function()
        while true do
            local ctx=cell0[24](function()
                local ctx=cell0[1][cell0[2]][cell0[3]][cell0[4]][cell0[5]][cell0[6]][cell0[7]];
                local var1=ctx[cell0[8]](ctx);
                for ctx,ctx in cell0[9](var1)do
                    if ctx[cell0[10]](ctx,cell0[11])and ctx[cell0[12]](ctx,cell0[20])then
                        local cell5=ctx[cell0[20]][cell0[13]];
                        if cell0[16](cell1,cell5[cell0[14]](cell5,3))then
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
    local cell2=ctx[2];
    local cell5=ctx[5];
    local cell7=ctx[7];
    local cell6=ctx[6];
    local cell8=ctx[8];
    local cell0=ctx[0];
    local cell3=ctx[3];
    local cell1=ctx[1];
    local cell4=ctx[4];
    return function()
        while true do
            if cell0[1][cell0[2]]then
                if cell1[1][cell1[2]]<cell2[1][cell2[2]]then
                    cell1[1][cell1[2]]=cell1[1][cell1[2]]+1;
                end;
                local ctx=cell3[1][cell3[2]](cell1[1][cell1[2]]/5);
                cell4[1][cell4[2]]=cell5[1][cell5[2]][cell6[1][cell6[2]]('\r',16347144403832)]..cell5[1][cell5[2]][cell6[1][cell6[2]]("\6",25140284545909)]:rep(ctx)..cell5[1][cell5[2]][cell6[1][cell6[2]]("\225",2649001920931)]:rep(20-ctx)..cell5[1][cell5[2]][cell6[1][cell6[2]]('\191\170\211',27658285966494)]..cell1[1][cell1[2]]..cell5[1][cell5[2]][cell6[1][cell6[2]]("\232\162\133\28A",14096512856904)];
            end;
            cell7(.03);
            if cell8[1][cell8[2]]then
                break;
            end;
        end;
    end;
end

-- program function 3: world scan / ESP target finder
local function prog3(ctx)
    local cell0=ctx[0];
    return function()
        local ctx;
        local var1;
        ctx=hookfunction(warn,function(...)
            if not checkcaller()then
                return;
            end;
            return ctx(...);
        end);
        var1=hookfunction(print,function(...)
            if not checkcaller()then
                return;
            end;
            return var1(...);
        end);
        local ctx=getgenv().require(game:GetService(cell0[1][cell0[2]]).Modules.ClientManager.KeyHandler);
        task.spawn(function()
            task.spawn(function()
                for ctx,ctx in pairs(game.Players.LocalPlayer:GetDescendants())do
                    if ctx.Name:match('ClientManager')then
                        ctx:Destroy();
                    end;
                end;
            end);
        end);
        local cell0=debug.getupvalue(getrawmetatable(debug.getupvalue(ctx,8)).__index,1)[1][1];
        local var1=cell0[85];
        local e=cell0[86];
        if not var1 or not e then
            repeat
                cell0=debug.getupvalue(getrawmetatable(debug.getupvalue(ctx,8)).__index,1)[1][1];
                var1=cell0[85];
                e=cell0[86];
                task.wait();
            until var1 and e;
        end;
        local ctx;
        ctx=hookfunction(Instance.new('RemoteEvent').FireServer,newcclosure(function(cell0,...)
            if not checkcaller()then
                if cell0.ClassName=='RemoteEvent'then
                    if cell0==var1 or cell0==e then
                        return coroutine.yield();
                    end;
                end;
            end;
            return ctx(cell0,...);
        end));
        local ctx;
        ctx=hookfunction(Instance.new('UnreliableRemoteEvent').FireServer,function(cell0,...)
            local var1={...};
            if#var1==3 then
                if typeof(var1[1])=="boolean"and typeof(var1[2])=='CFrame'and typeof(var1[3])=='table'then
                    getgenv().LeftClickRemote=cell0;
                end;
            end;
            return ctx(cell0,...);
        end);
        local ctx;
        ctx=hookfunction(coroutine.wrap,function(cell0,...)
            if not checkcaller()then
                if debug.getinfo(cell0).source:match("InputClient")then
                    return function(...)
                        local ctx={...};
                        if ctx[1]==game:GetService('ScriptContext').Error then
                            return;
                        end;
                        return...;
                    end;
                end;
            end;
            return ctx(cell0,...);
        end);
        getgenv().SAntiCheatBypass=true;
    end;
end

-- program function 4: auto-enchant loop
local function prog4(ctx)
    local cell2=ctx[2];
    local cell1=ctx[1];
    local cell0=ctx[0];
    return function()
        local ctx=game:GetService("MarketplaceService");
        local ctx=cachedServices[(cell0[1][cell0[2]])].LocalPlayer;
        local var1=ctx;
        local ctx=cachedServices[(cell1[1][cell1[2]])];
        local var2=cachedServices["UserInputService"];
        local var3=require("apdata");
        local var3=var1:GetMouse();
        local var4=game:GetService('Stats');
        local var4="rbxassetid://6415331110";
        local var5='rbxassetid://6415330705';
        local var6="rbxassetid://6415331617";
        local var7={['Heartless']=true,["LightingBlur"]=true,['FieldOfView']=true,['ClientSlide']=true,["NoRotate"]=true,["Notools"]=true,['Steering']=true,["Pinned"]=true,["RootedGesture"]=true,["Carried"]=true,["Gliding"]=true,['NoMove']=true,['ClientSwim']=true,['Blocking']=true,["NoJump"]=true,['NoJumpAlt']=true,["SlowTime"]=true,["LightningStun"]=true,["NoAttack"]=true,['EndLag']=true,["Stun"]=true,["Action"]=true,["Knocked"]=true,['CastingSpell']=true,['LightAttack']=true,['PreventRoll']=true,["MidAttack"]=true};
        local var8=getgenv().require(ctx.EffectReplicator);
        var8:WaitForContainer();
        function effectHandlerConnection()
            var8.EffectAdded:Connect(function(ctx)
                if Toggles.NoStun.Value then
                    if var7[ctx.Class]then
                        rawset(var8.Effects,ctx.ID,nil);
                    end;
                    if ctx.Class=='Speed'then
                        if ctx.Value<0 then
                            rawset(var8.Effects,ctx.ID,nil);
                        end;
                    end;
                end;
                if(ctx.Class=='Dodged'or ctx.Class=='NoRoll'or ctx.Class=="PreventRoll")and Toggles.InfRoll.Value or(ctx.Class=='LightAttack'or ctx.Class=="EndLag")and Toggles.FastSwing.Value then
                    rawset(var8.Effects,ctx.ID,nil);
                end;
                if Toggles.NoStatusEffects.Value then
                    rawset(ctx,"Disabled",true);
                end;
                if ctx.Class=="NoJump"and Toggles.NoJumpCooldown.Value then
                    rawset(ctx,"Disabled",true);
                end;
                if(ctx.Class=="Knocked"or ctx.Class=="Ragdoll")and Toggles.RagdollCancel.Value then
                    for ctx=1,3 do
                        mouse2click();
                        task.wait(.02);
                    end;
                end;
                if ctx.Class=='UsingSpell'and Toggles.AutoPerfectCast.Value then
                    mouse1press(0,0);
                    task.wait(.5);
                    mouse1release(0,0);
                end;
            end);
        end;
        Connect(var1.CharacterAdded,function()
            var8=getgenv().require(ctx.EffectReplicator);
            var8:WaitForContainer();
            effectHandlerConnection();
        end);
        effectHandlerConnection();
        local var7=cachedServices[(cell0[1][cell0[2]])];
        local function y()
            local ctx=var7.LocalPlayer.Character;
            local cell1=ctx and ctx:FindFirstChild(cell2[1][cell2[2]]);
            if not(ctx or cell1)then
                return;
            end;
            local ctx=65;
            local cell0;
            for var2,var2 in ipairs(workspace.Live:GetChildren())do
                if string.match(var2.Name,'.')and var2~=var1.Character and var2:FindFirstChild(cell2[1][cell2[2]])then
                    local cell2=var2.HumanoidRootPart;
                    local var1=(cell1.Position-cell2.Position).magnitude;
                    if var1<ctx then
                        ctx=var1;
                        cell0=var2;
                    end;
                end;
            end;
            return cell0;
        end;
        local var7={['A']=65,['S']=83,["D"]=68};
        getgenv().autofish=function(ctx)
            local cell2=ctx.Animation.AnimationId;
            local cell1='UNKNOWN';
            if cell2==var4 then
                cell1="A";elseif cell2==var6 then
                cell1='D';elseif cell2==var5 then
                cell1="S";elseif cell2=='rbxassetid://6415329642'then
                task.wait(7.5);
                if Toggles.AutoFish.Value and var1.Character:FindFirstChild("Fishing Rod")then
                    mouse1click();
                end;
            end;
            if cell1~="UNKNOWN"then
                VIM:SendKeyEvent(true,var7[cell1],false,game);
                while ctx.IsPlaying do
                    mouse1click();
                    task.wait();
                end;
                VIM:SendKeyEvent(false,var7[cell1],false,game);
            end;
        end;
        local var4=require('autoparry');
        Connect(workspace.Thrown.ChildAdded,var4.newProjectile);
        task.spawn(function()
            pcall(function()
                repeat
                    task.wait();
                until Toggles.AutoParry;
                Toggles.AutoParry:OnChanged(function()
                    getgenv().ParryableAnimPlayed=false;
                end);
            end);
        end);
        Connect(workspace.Live.ChildAdded,var4.newCharacter);
        for ctx,ctx in pairs(workspace.Live:GetChildren())do
            task.spawn(function()
                var4.newCharacter(ctx);
            end);
        end;
        local var4=function(ctx)
            ctx:Stop();
        end;
        local var5=false;
        local var5=false;
        setfflag('AbuseReportScreenshot',"false");
        setfflag("AbuseReportScreenshotPercentage",'0');
        setfflag("CrashUploadToBacktracePercentage",'0');
        setfflag("CrashPadUploadToBacktraceToBacktraceBaseUrl","false");
        setfflag("CrashUploadToBacktraceBlackholeToken","false");
        setfflag("CrashUploadToBacktraceWindowsPlayerToken",'0');
        local var5=clonefunction(isscriptable);
        local var6=clonefunction(setscriptable);
        local var6={};
        getgenv().isscriptable=newcclosure(function(ctx,cell2)
            local cell1=var6[ctx];
            if cell1 then
                local ctx=cell1[cell2];
                if ctx~=nil then
                    return ctx;
                end;
            end;
            return var5(ctx,cell2);
        end);
        getgenv().setscriptable=newcclosure(function(ctx,cell2,cell1)
            local cell0=var5(ctx,cell2);
            if var6[ctx]==nil then
                var6[ctx]={};
            end;
            var6[ctx][cell2]=cell1;
            return cell0;
        end);
        getgenv().setfpscap=newcclosure(function(ctx)
            local cell2=ctx or 0;
            if cell2==0 then
                cell2=0.1;
            end;
            setfflag('TaskSchedulerTargetFps',tostring(cell2));
        end);
        getgenv().getactors=newcclosure(function()
            local ctx={};
            for cell2,cell2 in game:GetDescendants()do
                if cell2:IsA("Actor")then
                    table.insert(ctx,cell2);
                end;
            end;
            return ctx;
        end);
        local var5=cloneref(game:GetService("TextService"));
        local var6={Fonts={UI=0,System=1,Plex=2,Monospace=3}};
        local var7=getrenv();
        local _=getgenv();
        local _=var7.math.pi;
        local var9=var7.math.huge;
        local var10=clonefunction(var7.assert);
        local var10=clonefunction(var7.Color3.new);
        local var11=clonefunction(var7.Instance.new);
        local var12=clonefunction(var7.math.atan2);
        local var13=clonefunction(var7.math.clamp);
        local var14=clonefunction(var7.math.max);
        local var15=clonefunction(var7.setmetatable);
        local var16=clonefunction(var7.string.format);
        local var16=clonefunction(var7.typeof);
        local var16=clonefunction(var7.task.spawn);
        local var16=clonefunction(var7.UDim.new);
        local var17=clonefunction(var7.UDim2.fromOffset);
        local var18=clonefunction(var7.UDim2.new);
        local var19=clonefunction(var7.Vector2.new);
        local var7=clonefunction(game.Destroy);
        local var20=clonefunction(var5.GetTextBoundsAsync);
        local var21=clonefunction(game.HttpGet);
        local var21=writecustomasset and clonefunction(writecustomasset);
        local var21=protectinstance and clonefunction(protectinstance);
        local function p(ctx,cell2,cell1)
            local cell0=var11(ctx);
            for ctx,cell2 in cell2 do
                if ctx~='Parent'then
                    cell0[ctx]=cell2;
                end;
            end;
            if cell1 then
                for ctx,ctx in cell1 do
                    ctx.Parent=cell0;
                end;
            end;
            if var21 then
                var21(cell0);
            end;
            cell0.Parent=cell2.Parent;
            return cell0;
        end;
        do
        local ctx={Font.new('rbxasset://fonts/families/Arial.json',Enum.FontWeight.Regular,Enum.FontStyle.Normal),Font.new("rbxasset://fonts/families/HighwayGothic.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal),Font.new("rbxasset://fonts/families/Roboto.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal),Font.new('rbxasset://fonts/families/Ubuntu.json',Enum.FontWeight.Regular,Enum.FontStyle.Normal)};
        for ctx,ctx in ctx do
            game:GetService("TextService"):GetTextBoundsAsync(p("GetTextBoundsParams",{Text="Hi",Size=12,Font=ctx,Width=var9}));
        end;end;
        do
        local ctx=p('ScreenGui',{DisplayOrder=15,IgnoreGuiInset=true,Name='drawingDirectory',Parent=gethui(),ZIndexBehavior=Enum.ZIndexBehavior.Sibling});
        local function cell2(ctx,cell2,cell1,cell0)
            local var1=(cell2+cell1)/2;
            local var2=cell1-cell2;
            ctx.Position=var17(var1.X,var1.Y);
            ctx.Rotation=var12(var2.Y,var2.X)*180/_;
            ctx.Size=var17(var2.Magnitude,cell0);
        end;
        local cell1=0;
        local cell0={};
        local var1={};
        do
        local var2={};
        function var2.new()
            cell1=cell1+1;
            local cell2=cell1;
            local cell1=var15({_id=cell2,__OBJECT_EXISTS=true,_properties={Color=var10(),From=var19(),Thickness=1,To=var19(),Transparency=1,Visible=false,ZIndex=0},_frame=p('Frame',{Name=cell2,AnchorPoint=var19(0.5,0.5),BackgroundColor3=var10(),BorderSizePixel=0,Parent=ctx,Position=var18(),Size=var18(),Visible=false,ZIndex=0})},var2);
            cell0[cell2]=cell1;
            return cell1;
        end;
        function var2:__index(ctx)
            local cell2=self._properties[ctx];
            if cell2~=nil then
                return cell2;
            end;
            return var2[ctx];
        end;
        function var2:__newindex(ctx,cell2)
            if self.__OBJECT_EXISTS==true then
                local cell1=self._properties;
                if cell1[ctx]==nil or cell1[ctx]==cell2 or typeof(cell1[ctx])~=typeof(cell2)then
                    return;
                end;
                cell1[ctx]=cell2;
                if ctx=="Color"then
                    self._frame.BackgroundColor3=cell2;elseif ctx=='From'then
                    self:_updatePosition();elseif ctx=='Thickness'then
                    self._frame.Size=var17(self._frame.AbsoluteSize.X,var14(cell2,1));elseif ctx=='To'then
                    self:_updatePosition();elseif ctx=="Transparency"then
                    self._frame.BackgroundTransparency=var13(1-cell2,0,1);elseif ctx=='Visible'then
                    self._frame.Visible=cell2;elseif ctx=="ZIndex"then
                    self._frame.ZIndex=cell2;
                end;
            end;
        end;
        function var2:__iter()
            return next,self._properties;
        end;
        function var2:__tostring()
            return'Drawing';
        end;
        function var2:Destroy()
            cell0[self._id]=nil;
            self.__OBJECT_EXISTS=false;
            var7(self._frame);
        end;
        function var2:_updatePosition()
            local ctx=self._properties;
            cell2(self._frame,ctx.From,ctx.To,ctx.Thickness);
        end;
        var2.Remove=var2.Destroy;
        var1.Line=var2;end;
        do
        local cell2={};
        function cell2.new()
            cell1=cell1+1;
            local var1=cell1;
            local cell1=var15({_id=var1,__OBJECT_EXISTS=true,_properties={Color=var10(),Filled=false,NumSides=0,Position=var19(),Radius=0,Thickness=1,Transparency=1,Visible=false,ZIndex=0},_frame=p("Frame",{Name=var1,AnchorPoint=var19(0.5,0.5),BackgroundColor3=var10(),BackgroundTransparency=1,BorderSizePixel=0,Parent=ctx,Position=var18(),Size=var18(),Visible=false,ZIndex=0},{p('UICorner',{Name='_corner',CornerRadius=var16(1,0)}),p("UIStroke",{Name="_stroke",Color=var10(),Thickness=1})})},cell2);
            cell0[var1]=cell1;
            return cell1;
        end;
        function cell2:__index(ctx)
            local cell1=self._properties[ctx];
            if cell1~=nil then
                return cell1;
            end;
            return cell2[ctx];
        end;
        function cell2:__newindex(ctx,cell2)
            if self.__OBJECT_EXISTS==true then
                local cell1=self._properties;
                if cell1[ctx]==nil or cell1[ctx]==cell2 or typeof(cell1[ctx])~=typeof(cell2)then
                    return;
                end;
                cell1[ctx]=cell2;
                if ctx=="Color"then
                    self._frame.BackgroundColor3=cell2;
                    self._frame._stroke.Color=cell2;elseif ctx=="Filled"then
                    self._frame.BackgroundTransparency=cell2 and 1-cell1.Transparency or 1;elseif ctx=="Position"then
                    self._frame.Position=var17(cell2.X,cell2.Y);elseif ctx=='Radius'then
                    self:_updateRadius();elseif ctx=="Thickness"then
                    self._frame._stroke.Thickness=var14(cell2,1);
                    self:_updateRadius();elseif ctx=="Transparency"then
                    self._frame._stroke.Transparency=1-cell2;
                    if cell1.Filled then
                        self._frame.BackgroundTransparency=1-cell2;
                    end;elseif ctx=="Visible"then
                    self._frame.Visible=cell2;elseif ctx=='ZIndex'then
                    self._frame.ZIndex=cell2;
                end;
            end;
        end;
        function cell2:__iter()
            return next,self._properties;
        end;
        function cell2:__tostring()
            return"Drawing";
        end;
        function cell2:Destroy()
            cell0[self._id]=nil;
            self.__OBJECT_EXISTS=false;
            var7(self._frame);
        end;
        function cell2:_updateRadius()
            local ctx=self._properties;
            local cell2=ctx.Radius*2-ctx.Thickness*2;
            self._frame.Size=var17(cell2,cell2);
        end;
        cell2.Remove=cell2.Destroy;
        var1.Circle=cell2;end;
        do
        local cell2={[var6.Fonts.UI]=Font.new('rbxasset://fonts/families/Arial.json',Enum.FontWeight.Regular,Enum.FontStyle.Normal),[var6.Fonts.System]=Font.new('rbxasset://fonts/families/HighwayGothic.json',Enum.FontWeight.Regular,Enum.FontStyle.Normal),[var6.Fonts.Plex]=Font.new('rbxasset://fonts/families/Roboto.json',Enum.FontWeight.Regular,Enum.FontStyle.Normal),[var6.Fonts.Monospace]=Font.new('rbxasset://fonts/families/Ubuntu.json',Enum.FontWeight.Regular,Enum.FontStyle.Normal)};
        local var2={};
        function var2.new()
            cell1=cell1+1;
            local var1=cell1;
            local cell1=var15({_id=var1,__OBJECT_EXISTS=true,_properties={Center=false,Color=var10(),Font=0,Outline=false,OutlineColor=var10(),Position=var19(),Size=12,Text='',TextBounds=var19(),Transparency=1,Visible=false,ZIndex=0},_frame=p("TextLabel",{Name=var1,BackgroundTransparency=1,FontFace=cell2[0],Parent=ctx,Position=var18(),Size=var18(),Text='',TextColor3=var10(),TextSize=12,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Top,Visible=false,ZIndex=0},{p("UIStroke",{Name="_stroke",Color=var10(),Enabled=false,Thickness=1})})},var2);
            cell0[var1]=cell1;
            return cell1;
        end;
        function var2:__index(ctx)
            local cell2=self._properties[ctx];
            if cell2~=nil then
                return cell2;
            end;
            return var2[ctx];
        end;
        function var2:__newindex(ctx,cell1)
            if self.__OBJECT_EXISTS==true then
                local cell0=self._properties;
                if ctx=="TextBounds"or cell0[ctx]==nil or cell0[ctx]==cell1 or typeof(cell0[ctx])~=typeof(cell1)then
                    return;
                end;
                cell0[ctx]=cell1;
                if ctx=="Center"then
                    self._frame.TextXAlignment=cell1 and Enum.TextXAlignment.Center or Enum.TextXAlignment.Left;elseif ctx=='Color'then
                    self._frame.TextColor3=cell1;elseif ctx=="Font"then
                    self._frame.FontFace=cell2[cell1];
                    self:_updateTextBounds();elseif ctx=="Outline"then
                    self._frame._stroke.Enabled=cell1;elseif ctx=='OutlineColor'then
                    self._frame._stroke.Color=cell1;elseif ctx=="Position"then
                    self._frame.Position=var17(cell1.X,cell1.Y);elseif ctx=="Size"then
                    self._frame.TextSize=cell1;
                    self:_updateTextBounds();elseif ctx=='Text'then
                    self._frame.Text=cell1;
                    self:_updateTextBounds();elseif ctx=='Transparency'then
                    self._frame.TextTransparency=1-cell1;
                    self._frame._stroke.Transparency=1-cell1;elseif ctx=='Visible'then
                    self._frame.Visible=cell1;elseif ctx=="ZIndex"then
                    self._frame.ZIndex=cell1;
                end;
            end;
        end;
        function var2:__iter()
            return next,self._properties;
        end;
        function var2:__tostring()
            return"Drawing";
        end;
        function var2:Destroy()
            cell0[self._id]=nil;
            self.__OBJECT_EXISTS=false;
            var7(self._frame);
        end;
        function var2:_updateTextBounds()
            local ctx=self._properties;
            ctx.TextBounds=var20(var5,p("GetTextBoundsParams",{Text=ctx.Text,Size=ctx.Size,Font=cell2[ctx.Font],Width=var9}));
        end;
        var2.Remove=var2.Destroy;
        var1.Text=var2;end;end;
        function apBreaker()
            if var1.Character:FindFirstChild('RightHand').HandWeapon.WeaponTrail then
                var1.Character:FindFirstChild("RightHand").HandWeapon.WeaponTrail.Enabled=true;
            end;
            if var1.Character:FindFirstChild("Weapon")then
                local cell2=var1.Character:FindFirstChild("Weapon");
                local cell1=ctx.Assets.Anims.Weapon:FindFirstChild(cell2.Weapon.Value)or ctx.Assets.Anims.Weapon:FindFirstChild(var1.Character.RightHand.HandWeapon.Type.Value);
                if cell1 then
                    local ctx=getHumanoid(var1);
                    local cell2=ctx:LoadAnimation(cell1:FindFirstChild("Slash"..math.random(1,4)));
                    cell2:Play();
                end;
            end;
        end;
        local ctx;
        function attachToBack()
            local cell2,cell1=pcall(function()
                if ctx and(not ctx:FindFirstChild("Torso")or not workspace.Live[ctx.Name])then
                    ctx=nil;
                end;
                if ctx==nil or ctx.Parent~=workspace.Live or ctx.Torso and(ctx.Torso.Position-getRoot(var1).Position).magnitude>65 then
                    ctx=y();
                    firesignal(game.ReplicatedStorage.Requests.SetCameraSubject.OnClientEvent,getHumanoid(var1));
                else
                    var1.Character.HumanoidRootPart.Velocity=Vector3.zero;
                    var1.Character.HumanoidRootPart.CFrame=ctx.Torso.CFrame*CFrame.new(0,Options["AtbHeight"].Value,Options["AtbOffset"].Value);
                    if workspace.CurrentCamera.CameraSubject~=ctx.Humanoid then
                        firesignal(game.ReplicatedStorage.Requests.SetCameraSubject.OnClientEvent,ctx.Humanoid);
                    end;
                end;
            end);
            if not cell2 then
                ctx=nil;
            end;
        end;
        function InAir()
            local ctx=getHumanoid(var1):GetState();
            if ctx~=Enum.HumanoidStateType.Freefall then
                if ctx==Enum.HumanoidStateType.Jumping then
                    return true;
                end;
            else
                return true;
            end;
            if var8:FindEffect("AirBorne")then
                return true;
            end;
            return false;
        end;
        function M1Hold()
            xpcall(function()
                if var2:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)and getgenv().LeftClickRemote and game:GetService(cell0[1][cell0[2]]).LocalPlayer.Character:FindFirstChild('Weapon')then
                    getgenv().LeftClickRemote:FireServer(InAir(),var3.Hit,{['A']=false,["S"]=false,["D"]=false,["W"]=false,["Right"]=false,['Left']=false});
                end;
            end,warn);
        end;
        local ctx={['Left Leg']=true,["Right Leg"]=true,["Right Arm"]=true,['Left Arm']=true,['Torso']=true,["Head"]=true};
        local cell0=game:GetService(cell1[1][cell1[2]]).Assets.Anims.Mobs.Monky.Throw;
        function charOffset()
            local var2=Options.CharOffsetMode.Value;
            for ctx,ctx in pairs(getHumanoid(var1):GetPlayingAnimationTracks())do
                if ctx.Animation.AnimationId~=game:GetService(cell1[1][cell1[2]]).Assets.Anims.Mobs.Mudskipper.Spawn.AnimationId and ctx.Animation.AnimationId~=cell0.AnimationId then
                    ctx:Stop();
                end;
            end;
            for cell1,cell1 in pairs(var1.Character:GetChildren())do
                if cell1.Name~=cell2[1][cell2[2]]and ctx[cell1.Name]then
                    cell1.CanCollide=false;
                end;
            end;
            var1.Character.HumanoidRootPart.Transparency=0;
            var1.Character.HumanoidRootPart.CanCollide=true;
            if var2~='Down'then
                local ctx=getHumanoid(var1):LoadAnimation(cell0);
                ctx:Play();
            else
                local ctx=getHumanoid(var1):LoadAnimation(game:GetService(cell1[1][cell1[2]]).Assets.Anims.Mobs.Mudskipper.Spawn);
                ctx:Play();
            end;
        end;
        return{noanimations=var4,charOffset=charOffset,apBreaker=apBreaker,tpMobToMouse=tpMobToMouse,atb=attachToBack,autoclicker=M1Hold,getShouldBlockInput=getShouldBlockInput};
    end;
end

-- program function 5: world scan / ESP target finder
local function prog5(ctx)
    local cell0=ctx[0];
    local cell1=ctx[1];
    return function()
        local ctx=cachedServices[(cell0[1][cell0[2]])].LocalPlayer;
        local cell0=ctx;
        local ctx=cachedServices['UserInputService'];
        local e=ctx;
        local var1=cell0:GetMouse();
        local var1=Instance.new("BodyVelocity");
        var1.Name="RollCancel2";
        var1.P=20000;
        var1.MaxForce=Vector3.new(10000000000,10000000000,1000000000);
        game:GetService("CollectionService"):AddTag(var1,'AllowedBM');
        local var2=Instance.new('Part',workspace);
        var2.Anchored=true;
        var2.CanCollide=false;
        var2.Transparency=1;
        function speedOff()
            var1.MaxForce=Vector3.new(10000000000,10000000000,1000000000);
            if not Toggles.Fly.Value then
                var1.Parent=nil;
            end;
        end;
        function speed()
            local ctx=getHumanoid(cell0);
            local cell1=getRoot(cell0);
            var1.MaxForce=Vector3.new(10000000000,10000000000,1000000000);
            if ctx and cell1 and not Toggles.Fly.Value then
                var1.MaxForce=Vector3.new(10000000000,0,1000000000);
                var1.Parent=cell1;
                var1.Velocity=var1.Velocity*Vector3.new(0,1,0);
                if ctx.MoveDirection.Magnitude>0 then
                    var1.Velocity=var1.Velocity+ctx.MoveDirection.Unit*Options['WalkSpeed'].Value;
                end;
                for ctx,ctx in pairs(cell0.Character:GetDescendants())do
                    if ctx:IsA('BodyVelocity')and ctx~=var1 then
                        ctx.MaxForce=Vector3.new(10000000000,0,1000000000);
                        ctx.Velocity=var1.Velocity;
                    end;
                end;
            end;
        end;
        local var2=0;
        local var3=0;
        function flight()
            local cell1=getHumanoid(cell0);
            local var2=getRoot(cell0);
            if cell1 and var2 then
                var1.MaxForce=Vector3.new(10000000000,10000000000,1000000000);
                var1.Parent=var2;
                local var2=Options["FlySpeed"].Value;
                if cell1.MoveDirection.Magnitude>0 then
                    local cell0=Vector3.zero;
                    local cell1=workspace.CurrentCamera.CFrame;
                    local e=(cell1.lookVector.Unit);
                    if ctx:IsKeyDown(Enum.KeyCode.W)then
                        cell0=cell0+e;
                    end;
                    if ctx:IsKeyDown(Enum.KeyCode.S)then
                        cell0=cell0-e;
                    end;
                    if ctx:IsKeyDown(Enum.KeyCode.D)then
                        cell0=cell0+cell1.RightVector.Unit;
                    end;
                    if ctx:IsKeyDown(Enum.KeyCode.A)then
                        cell0=cell0-cell1.RightVector.Unit;
                    end;
                    if Toggles.AutoFall.Value then
                        cell0=cell0*Vector3.new(1,0,1);
                    end;
                    var1.Velocity=cell0.Unit*Options["FlySpeed"].Value;
                else
                    var1.Velocity=Vector3.zero;
                end;
                if e:IsKeyDown(Enum.KeyCode.Space)then
                    var1.Velocity=var1.Velocity+Vector3.new(0,500,0);
                end;
                if e:IsKeyDown(Enum.KeyCode.LeftControl)or Toggles.AutoFall.Value and not e:IsKeyDown(Enum.KeyCode.Space)then
                    var1.Velocity=var1.Velocity+Vector3.new(0,-Options["FallSpeed"].Value,0);
                end;
                for ctx,ctx in pairs(cell0.Character:GetDescendants())do
                    if ctx:IsA('BodyVelocity')and ctx~=var1 then
                        ctx.MaxForce=Vector3.new(10000000000,10000000000,1000000000);
                        ctx.Velocity=var1.Velocity;
                    end;
                end;
            end;
        end;
        local ctx={};
        function doRegion(cell1)
            local e=Region3.new(cell1.Position-Vector3.new(4,0.5,4)-cell1.Size*Vector3.new(1,0,1),cell1.Position+Vector3.new(4,0.5,4)+cell1.Size*Vector3.new(1,0,1));
            local cell1=workspace:FindPartsInRegion3WithIgnoreList(e,{cell0.Character},10000);
            for cell0,cell0 in pairs(cell1)do
                if not ctx[cell0]then
                    ctx[cell0]={Instance=cell0,Transparency=cell0.Transparency,CanCollide=cell0.CanCollide};
                end;
                cell0.CanCollide=false;
                cell0.Transparency=0.75;
            end;
            return#cell1;
        end;
        local var3=tick();
        local var3={['Left Leg']=true,['Right Leg']=true,["Right Arm"]=true,['Left Arm']=true,["Torso"]=true,[(cell1[1][cell1[2]])]=true,["Head"]=true};
        local var4={};
        function Noclip()
            if Options["NoClipMode"].Value~='Part'then
                for ctx,ctx in pairs(cell0.Character:GetDescendants())do
                    if ctx:IsA('BasePart')and ctx.CanCollide==true then
                        var4[ctx]=true;
                        ctx.CanCollide=false;
                    end;
                end;
                for cell0,cell1 in pairs(ctx)do
                    cell1.Instance.Transparency=cell1.Transparency;
                    cell1.Instance.CanCollide=cell1.CanCollide;
                    ctx[cell0]=nil;
                end;
                return;
            end;
            if Toggles.DNOK.Value then
                if cell0.Character.Torso:FindFirstChild('RagdollAttach')and cell0.Character.Humanoid.Health<10 then
                    for cell0,cell1 in pairs(ctx)do
                        cell1.Instance.Transparency=cell1.Transparency;
                        cell1.Instance.CanCollide=cell1.CanCollide;
                        ctx[cell0]=nil;
                    end;
                    return;
                end;
            end;
            local e=false;
            local var1=RaycastParams.new();
            var1.FilterType=Enum.RaycastFilterType.Blacklist;
            var1.FilterDescendantsInstances={};
            var1.IgnoreWater=true;
            local var2=workspace:Raycast(cell0.Character.HumanoidRootPart.Position,cell0.Character.Torso.Position-cell0.Character.HumanoidRootPart.Position+cell0.Character.Torso.CFrame.LookVector+cell0.Character.Humanoid.MoveDirection.Unit*5,var1);
            if var2 and var2.Instance.CanCollide then
                if not ctx[var2.Instance]then
                    ctx[var2.Instance]={Instance=var2.Instance,Transparency=var2.Instance.Transparency,CanCollide=var2.Instance.CanCollide};
                end;
                var2.Instance.CanCollide=false;
                var2.Instance.Transparency=0.75;
                e=true;
            end;
            local var1=0;
            for ctx,ctx in pairs(cell0.Character:GetChildren())do
                if ctx:IsA('BasePart')and var3[ctx.Name]and(not string.match(ctx.Name:lower(),"leg")or Toggles.Fly.Value)then
                    if Toggles.CharacterOffset.Value then
                        if ctx.Name==cell1[1][cell1[2]]then
                            var1=var1+doRegion(ctx);
                        else
                            ctx.CanCollide=false;
                        end;
                    else
                        var1=var1+doRegion(ctx);
                    end;
                end;
            end;
            if var1<1 and e==false then
                for cell0,cell1 in pairs(ctx)do
                    cell1.Instance.Transparency=cell1.Transparency;
                    cell1.Instance.CanCollide=cell1.CanCollide;
                    ctx[cell0]=nil;
                end;
            end;
        end;
        function getallequipedtools()
            local ctx={};
            for cell0,cell0 in pairs(cell0.Character:GetChildren())do
                if cell0:IsA('Tool')then
                    table.insert(ctx,cell0);
                end;
            end;
            return ctx;
        end;
        local cell1;
        function tpToBloodJars()
            local ctx;
            ctx=get_active_blood_jar();
            if ctx then
                local e=ctx.Value.Parent:FindFirstChildOfClass("Part");
                if e then
                    if not cell1 then
                        cell1=game:GetService('TweenService'):Create(getRoot(cell0),TweenInfo.new(1),{CFrame=CFrame.new(e.Position)});
                        cell1:Play();
                        cell1.Completed:Connect(function()
                            cell1=nil;
                        end);
                    end;
                end;
            end;
        end;
        function get_active_blood_jar()
            local ctx=workspace.Live:FindFirstChild(".chaser");
            if ctx then
                local cell0=ctx.HumanoidRootPart:FindFirstChild('BloodJar');
                if cell0 then
                    return cell0;
                end;
            end;
            return nil;
        end;
        local cell1=false;
        cachedServices['UserInputService'].InputBegan:Connect(function(ctx,cell0)
            if Toggles.AutoSprint and Toggles.AutoSprint.Value and not cell0 and ctx.KeyCode==Enum.KeyCode.W and not cell1 then
                cell1=true;
                task.wait();
                if cachedServices["UserInputService"]:IsKeyDown(Enum.KeyCode.W)then
                    keyrelease(87);
                    task.wait();
                    keypress(87);
                    task.wait(0.07);
                end;
                cell1=false;
            end;
        end);
        local cell1=0;
        local var3=false;
        function kowner()
            if tick()-cell1>0.1 then
                if cell0.Character.Torso:FindFirstChild('RagdollAttach')then
                    getHumanoid(cell0):UnequipTools();
                    var3=true;
                    task.wait(0.05);
                    cell0.Backpack:FindFirstChild('Weapon Manual').Parent=cell0.Character;
                    cell1=tick();
                end;
                if not cell0.Character.Torso:FindFirstChild("RagdollAttach")and var3 then
                    var3=false;
                    getHumanoid(cell0):UnequipTools();
                    task.wait(0.25);
                    local ctx=cell0.Backpack:FindFirstChild('Weapon');
                    if ctx then
                        getHumanoid(cell0):UnequipTools();
                        task.wait(0.25);
                        ctx.Parent=cell0.Character;
                    end;
                end;
            end;
        end;
        function revertNoclip()
            pcall(function()
                for ctx,ctx in pairs(var4)do
                    ctx.CanCollide=true;
                end;
            end);
            for cell0,cell1 in pairs(ctx)do
                cell1.Instance.Transparency=cell1.Transparency;
                cell1.Instance.CanCollide=cell1.CanCollide;
                ctx[cell0]=nil;
            end;
        end;
        local ctx=tick();
        function infjump()
            if e:IsKeyDown(Enum.KeyCode.Space)then
                getRoot(cell0).Velocity=getRoot(cell0).Velocity*Vector3.new(1,0,1);
                getRoot(cell0).Velocity=getRoot(cell0).Velocity+Vector3.new(0,Options["JumpPower"].Value,0);
            end;
        end;
        function fixGravity()
            var2=0;
            var1.Parent=nil;
            if Toggles.AAGunBypass.Value then
                firesignal(game.ReplicatedStorage.Requests.SetCameraSubject.OnClientEvent,cell0.Character.Humanoid);
            end;
        end;
        local ctx={};
        function bvBoost()
            if Toggles.Fly.Value or Toggles.Speed.Value then
                return;
            end;
            for cell0,cell0 in pairs(cell0.Character:GetChildren())do
                for cell0,cell0 in pairs(cell0:GetChildren())do
                    if cell0~=var1 and cell0:IsA('BodyVelocity')and not ctx[cell0]then
                        ctx[cell0]=true;
                        cell0.P=cell0.P*Options['BVBoostAmount'].Value*3;
                        cell0.MaxForce=cell0.MaxForce*Vector3.new(Options['BVBoostAmount'].Value,Options["BVBoostAmount"].Value,Options['BVBoostAmount'].Value);
                        cell0.Velocity=cell0.Velocity*Vector3.new(Options['BVBoostAmount'].Value,Options["BVBoostAmount"].Value,Options["BVBoostAmount"].Value);
                    end;
                end;
            end;
        end;
        return{speed=speed,bvBoost=bvBoost,infjump=infjump,flight=flight,speedOff=speedOff,fixGravity=fixGravity,Noclip=Noclip,kowner=kowner,revertNoclip=revertNoclip};
    end;
end

-- program function 6: world scan / ESP target finder
local function prog6(ctx)
    local cell1=ctx[0];
    local cell1=ctx[1];
    return function()
        local ctx=cachedServices[(cell1[1][cell1[2]])].LocalPlayer;
        local e=ctx;
        local ctx=e.PlayerGui;
        function streamermode()
            if ctx:FindFirstChild("WorldInfo")then
                ctx.WorldInfo.InfoFrame.ServerInfo.Visible=false;
                ctx.WorldInfo.InfoFrame.CharacterInfo.Visible=false;
            end;
            if ctx:FindFirstChild("BackpackGui")then
                ctx.BackpackGui.JournalFrame.CharacterName.Visible=false;
            end;
            if ctx:FindFirstChild("LeaderboardGui")then
                ctx.LeaderboardGui.MainFrame.Visible=false;
            end;
        end;
        function unStreamerMode()
            if ctx:FindFirstChild("WorldInfo")then
                ctx.WorldInfo.InfoFrame.ServerInfo.Visible=true;
                ctx.WorldInfo.InfoFrame.CharacterInfo.Visible=true;
            end;
            if ctx:FindFirstChild('BackpackGui')then
                ctx.BackpackGui.JournalFrame.CharacterName.Visible=true;
            end;
            if ctx:FindFirstChild("LeaderboardGui")then
                ctx.LeaderboardGui.MainFrame.Visible=true;
            end;
        end;
        function getvoidwalker(ctx)
            local cell1=game.Players:FindFirstChild(ctx.Name);
            if cell1 then
                for ctx,ctx in pairs(cell1.Backpack:GetChildren())do
                    if ctx.Name:match('Talent:Voideye')then
                        return true;
                    end;
                end;
            end;
            return false;
        end;
        local var1={};
        local var2=0;
        function proximitycheck()
            if tick()-var2>0.65 then
                var2=tick();
                local ctx=e.Character;
                local cell1=ctx and ctx:FindFirstChild(cell1[1][cell1[2]]);
                if not cell1 then
                    return;
                end;
                for ctx,ctx in pairs(game.Players:GetPlayers())do
                    if ctx.Character and ctx.Character:FindFirstChild(cell1[1][cell1[2]])and ctx~=e then
                        local cell1=(ctx.Character.HumanoidRootPart.Position-cell1.Position).Magnitude;
                        if cell1<380 and not var1[ctx.Character]then
                            var1[ctx.Character]=cell1;
                            getgenv().rainlibrary:Notify(ctx:GetAttribute("CharacterName").." is nearby [Voidwalker: "..tostring(getvoidwalker(ctx.Character))..("] [%i]"):format(cell1),5);elseif cell1>450 and var1[ctx.Character]then
                            var1[ctx.Character]=nil;
                            getgenv().rainlibrary:Notify(ctx:GetAttribute("CharacterName").." is no longer nearby [Voidwalker: "..tostring(getvoidwalker(ctx.Character))..("] [%i]"):format(cell1),3);
                        end;
                    end;
                end;
            end;
        end;
        local cell1={["Mythic"]=Color3.fromRGB(71,204,175),['Common']=Color3.fromRGB(64,80,76),["Rare"]=Color3.fromRGB(136,83,83),['Uncommon']=Color3.fromRGB(163,142,101),['Enchant']=Color3.fromRGB(226,255,231),["Legendary"]=Color3.fromRGB(144,88,172)};
        local var1={['Mythic']=4,["Common"]=1,["Rare"]=3,["Uncommon"]=2,['Enchant']=6,['Legendary']=5};
        autoloot=function()
            if e.PlayerGui:FindFirstChild('ChoicePrompt')then
                local ctx={};
                for cell1,cell1 in pairs(e.PlayerGui:FindFirstChild("ChoicePrompt").ChoiceFrame.Options:GetChildren())do
                    if cell1:IsA("TextButton")then
                        table.insert(ctx,cell1);
                        local e=false;
                        for cell1,var2 in pairs(cell1)do
                            e=true;
                            local e=math.round(cell1.BackgroundColor3.R*1000)/1000;
                            local var3=math.round(cell1.BackgroundColor3.var2*1000)/1000;
                            local var4=math.round(cell1.BackgroundColor3.B*1000)/1000;
                            if e==math.round(var2.R*1000)/1000 and var3==math.round(var2.var2*1000)/1000 and var4==math.round(var2.B*1000)/1000 then
                                table.insert(ctx,{Priority=var1[cell1],Instance=cell1});
                            end;
                        end;
                        if not e then
                            table.insert(ctx,{Priority=0,Instance=cell1});
                        end;
                    end;
                end;
                table.sort(var1,function(ctx,cell1)
                    return ctx.Priority>cell1.Priority;
                end);
                for ctx,ctx in pairs(ctx)do
                    xpcall(function()
                        local cell1=ctx.Instance;
                        if cell1:IsA("TextButton")then
                            local ctx=false;
                            if Toggles.AutoLootFilter.Value then
                                for cell1,e in pairs(cell1)do
                                    local var1=math.round(cell1.BackgroundColor3.R*1000)/1000;
                                    local var2=math.round(cell1.BackgroundColor3.var2*1000)/1000;
                                    local var3=math.round(cell1.BackgroundColor3.B*1000)/1000;
                                    if var1==math.round(e.R*1000)/1000 and var2==math.round(e.var2*1000)/1000 and var3==math.round(e.B*1000)/1000 then
                                        if not Toggles['Loot'..cell1].Value then
                                            ctx=false;
                                        else
                                            ctx=true;
                                        end;
                                    end;
                                end;
                            else
                                ctx=true;
                            end;
                            if ctx then
                                for ctx,ctx in pairs(getconnections(cell1.MouseButton1Click))do
                                    ctx:Fire();
                                end;
                            end;
                        end;
                    end,warn);
                end;
            end;
        end;
        local cell1={['A']=65,["B"]=66,['C']=67,["D"]=68,['E']=69,["F"]=70,['G']=71,['H']=72,['I']=73,["J"]=74,["K"]=75,['L']=76,['M']=77,["N"]=78,["O"]=79,["P"]=80,["Q"]=81,['R']=82,["S"]=83,['T']=84,["U"]=85,["V"]=86,["W"]=87,["X"]=88,["Y"]=89,['Z']=90,[" "]=32,[","]=188,['.']=190,["?"]=191,["-"]=189};
        local var1={};
        local var2=tick();
        autowisp=function()
            pcall(function()
                for ctx,ctx in pairs(e.PlayerGui.SpellGui.SpellFrame.Symbols:GetChildren())do
                    if tick()-var2>0.35 and not var1[ctx]then
                        var2=tick();
                        var1[ctx]=true;
                        keypress(cell1[ctx.TextLabel.Text]);
                        task.wait(0.75);
                    end;
                end;
            end);
        end;
        game:GetService(cell1[1][cell1[2]]).LocalPlayer.PlayerGui.ChildAdded:Connect(function(ctx)
            if ctx.Name=="ChoicePrompt"and ctx:FindFirstChild('ChoiceFrame')and Toggles.IntelligenceAutoFarm.Value then
                local cell1=ctx:FindFirstChild("ChoiceFrame");
                local cell1=cell1:FindFirstChild('DescSheet'):FindFirstChild("Desc");
                local e=ctx:FindFirstChild('Choice');
                local ctx;
                if string.match(cell1.Text:lower(),"plus")then
                    ctx="plus";elseif string.match(cell1.Text:lower(),'divided')then
                    ctx="div";elseif string.match(cell1.Text:lower(),'minus')then
                    ctx="min";elseif string.match(cell1.Text:lower(),"times")then
                    ctx="mult";
                end;
                local var1=string.split(cell1.Text,' ');
                local cell1,var2=var1[3],string.gsub(var1[5],'?','');
                local var3;
                if ctx=="mult"then
                    var3=tonumber(cell1)*tonumber(var2);elseif ctx=="min"then
                    var3=tonumber(cell1)-tonumber(var2);elseif ctx=="plus"then
                    var3=tonumber(cell1)+tonumber(var2);elseif ctx=="div"then
                    cell1,var2=var1[3],string.gsub(var1[6],"?",'');
                    var3=tonumber(cell1)/tonumber(var2);
                end;
                local ctx={};
                local cell1={};
                for cell1,cell1 in pairs(cell1.Options:GetChildren())do
                    if cell1:IsA('TextButton')then
                        local e=math.abs(tonumber(cell1.Text)-var3);
                        table.insert(ctx,e);
                        cell1[e]=cell1.Name;
                    end;
                end;
                table.sort(ctx,function(ctx,cell1)
                    return ctx<cell1;
                end);
                local cell1=ctx[1];
                task.wait(.5);
                e:FireServer(cell1[cell1]);
            end;
        end);
        compactextendedlb=function()
            ctx.LeaderboardGui.MainFrame.ImageTransparency=1;
            ctx.LeaderboardGui.MainFrame.Size=UDim2.new(0.02,240,0,800);
            for ctx,ctx in pairs(ctx.LeaderboardGui.MainFrame.ScrollingFrame:GetChildren())do
                if ctx:FindFirstChild("Divider")then
                    ctx.Size=UDim2.new(1,0,0,15);
                    if ctx:FindFirstChild('Guild')then
                        ctx:FindFirstChild("Guild").Visible=false;
                    end;
                    if ctx:FindFirstChild("UIPadding")then
                        ctx:FindFirstChild('UIPadding'):Destroy();
                    end;
                    ctx:FindFirstChild('Divider').Size=UDim2.new(0,0,0,0);
                end;
            end;
        end;
        return{streamermode=streamermode,autoloot=autoloot,autowisp=autowisp,proximitycheck=proximitycheck,unStreamerMode=unStreamerMode,compactextendedlb=compactextendedlb};
    end;
end

-- program function 7: program function
local function prog7(ctx)
    local cell1=ctx[1];
    local cell2=ctx[2];
    local cell0=ctx[0];
    return function()
        pcall(function()
            if Toggles.FullBright.Value then
                cell0[1][cell0[2]]=Connect(cell1.RenderStepped,function()
                    pcall(function()
                        cell2.ClockVal.Value=14;
                        cell2.AreaBrightness.Value=2;
                        cell2.AreaOutdoorAmbient.Value=Color3.new(255,255,255);
                        cell2.AreaAmbient.Value=Color3.new(255,255,255);
                    end);
                end);
            else
                if cell0[1][cell0[2]]~=nil then
                    getgenv().Disconnect(cell0[1][cell0[2]]);
                end;
            end;
        end);
    end;
end

-- program function 8: program function
local function prog8(ctx)
    local cell1=ctx[1];
    local cell2=ctx[2];
    local cell0=ctx[0];
    return function()
        pcall(function()
            if Toggles.NoFog.Value then
                cell0[1][cell0[2]]=Connect(cell1.RenderStepped,function()
                    pcall(function()
                        game.Lighting.FogStart=10000000000;
                        game.Lighting.FogEnd=10000000000;
                        if not cachedServices['Lighting'].Atmosphere:IsA("Folder")then
                            cachedServices["Lighting"].Atmosphere:Destroy();
                            Instance.new("Folder",cachedServices["Lighting"].Atmosphere).Name="Atmosphere";
                        end;
                        if cachedServices["Lighting"].Atmosphere then
                            cachedServices['Lighting'].Atmosphere.Parent=cachedServices[(cell2[1][cell2[2]])];
                        end;
                    end);
                end);
            else
                if cell0[1][cell0[2]]~=nil then
                    getgenv().Disconnect(cell0[1][cell0[2]]);
                end;
            end;
        end);
    end;
end

-- program function 9: program function
local function prog9(ctx)
    local cell3=ctx[3];
    local cell0=ctx[0];
    local cell2=ctx[2];
    local cell1=ctx[1];
    return function()
        xpcall(function()
            if Toggles.ATB.Value then
                cell0[1][cell0[2]]=Connect(cell1.RenderStepped,cell2.atb);
            else
                if cell0[1][cell0[2]]~=nil then
                    getgenv().Disconnect(cell0[1][cell0[2]]);
                    firesignal(game.ReplicatedStorage.Requests.SetCameraSubject.OnClientEvent,getHumanoid(cell3));
                end;
            end;
        end,warn);
    end;
end

-- program function 10: program function
local function prog10(ctx)
    local cell1=ctx[1];
    local cell2=ctx[2];
    local cell0=ctx[0];
    return function()
        pcall(function()
            if Toggles.InfJump.Value then
                cell0[1][cell0[2]]=Connect(cell1.RenderStepped,cell2.infjump);
            else
                if cell0[1][cell0[2]]~=nil then
                    getgenv().Disconnect(cell0[1][cell0[2]]);
                end;
            end;
        end);
    end;
end

-- program function 11: world scan / ESP target finder
local function prog11(ctx)
    local cell1=ctx[1];
    local cell0=ctx[0];
    local cell3=ctx[3];
    local cell2=ctx[2];
    return function()
        if Toggles.SilentAim.Value then
            cell0[1][cell0[2]]=Connect(cell1.RenderStepped,function()
                local ctx=cell2.Character;
                local cell1=ctx and ctx:FindFirstChild(cell3[1][cell3[2]]);
                local ctx=Options["SilentAimRange"].Value;
                local cell0;
                getgenv().SilentAimTargetPart=nil;
                getgenv().SILENTAIM=true;
                if not cell1 then
                    return;
                end;
                for var1,var1 in pairs(workspace.Live:GetChildren())do
                    if var1 and var1:FindFirstChild(cell3[1][cell3[2]])and var1~=cell2.Character then
                        if Toggles.SilentAimOnlyMobs.Value and game.Players:FindFirstChild(var1.Name)then
                            continue;
                        end;
                        local cell3=(var1.HumanoidRootPart.Position-cell1.Position).Magnitude;
                        if cell3<Options['SilentAimRange'].Value and cell3<ctx then
                            cell0=var1;
                            ctx=cell3;
                        end;
                    end;
                end;
                if cell0 then
                    getgenv().SilentAimTargetPart=cell0.HumanoidRootPart;
                end;
            end);
        else
            getgenv().SILENTAIM=false;
            if cell0[1][cell0[2]]~=nil then
                getgenv().Disconnect(cell0[1][cell0[2]]);
            end;
        end;
    end;
end

-- program function 12: world scan / ESP target finder
local function prog12()
    return function()
        pcall(function()
            settings().Rendering.QualityLevel='Level01';
            local var1=0;
            local function var2()
                for var2,var2 in pairs(workspace:GetDescendants())do
                    if var2:IsA("Decal")then
                        var2.Transparency=1;elseif var2:IsA('BasePart')then
                        var2.Reflectance=0;
                        var2.Material="Plastic";
                    end;
                    var1=var1+1;
                    if var1==1000 then
                        var1=0;
                        task.wait();
                    end;
                end;
            end;
            var2();
            Connect(workspace.DescendantAdded,function(var1)
                pcall(function()
                    if var1:IsA('Decal')then
                        var1.Transparency=1;elseif var1:IsA('BasePart')then
                        var1.Reflectance=0;
                        var1.Material="Plastic";
                    end;
                end);
            end);
        end);
    end;
end

-- program function 13: program function
local function prog13(ctx)
    local cell1=ctx[1];
    local cell0=ctx[0];
    local cell2=ctx[2];
    return function()
        local ctx=game:GetService(cell0[1][cell0[2]]).Assets.Anims.Gestures;
        local cell0=ctx:FindFirstChild(cell1[1]);
        local var1=Player.Character and Player.Character:WaitForChild("Humanoid");
        local var2=getgenv().require(game.ReplicatedStorage.EffectReplicator);
        if not var1 or var2:FindEffect('Gesturing')then
            return;
        end;
        local var3=var2:CreateEffect('Action');
        local var4=var2:CreateEffect("Gesturing");
        local var5=var2:CreateEffect("MobileAction");
        for cell1,cell1 in pairs(var1:GetPlayingAnimationTracks())do
            if cell1.Animation.Parent==ctx then
                cell1:Stop();
            end;
        end;
        var1:LoadAnimation(cell0):Play();
        repeat
            task.wait();
        until var1.MoveDirection.Magnitude>0;
        task.wait(.5);
        var3:Remove();
        var4:Remove();
        var5:Remove();
        for cell0,cell0 in pairs(var1:GetPlayingAnimationTracks())do
            if cell0.Animation.Parent==ctx then
                cell0:Stop();
                if Self.Name=='Gesture'and Toggles.UnlockEmotes.Value and cell1[1]then
                    task.spawn(cell2,cell1);
                end;
            end;
        end;
    end;
end

-- program function 14: program function
local function prog14(ctx)
    local cell1=ctx[1];
    local cell0=ctx[0];
    local cell7=ctx[7];
    local cell2=ctx[2];
    local cell6=ctx[6];
    local cell5=ctx[5];
    local cell3=ctx[3];
    local cell4=ctx[4];
    return function()
        cell0.__index=cell0;
        self=setmetatable(cell0,{});
        local ctx={["rbxassetid://4648298786"]=true,['rbxassetid://9598537410']=true,["rbxassetid://5953542566"]=true,["rbxassetid://5808247302"]=true,['rbxassetid://4350692902']=true,["rbxassetid://5298493979"]=true,['rbxassetid://6383768294']=true,['rbxassetid://4350475114']=true,["rbxassetid://4340253186"]=true,["rbxassetid://5641574212"]=true,["rbxassetid://28166555"]=true,["rbxassetid://9598562590"]=true,['rbxassetid://4350691676']=true,['rbxassetid://4350477664']=true,["rbxassetid://379398649"]=true,["rbxassetid://5697563351"]=true,["rbxassetid://8009408489"]=true,["rbxassetid://6383781483"]=true,["rbxassetid://211059855"]=true,['rbxassetid://4350402741']=true,['rbxassetid://4350403698']=true,['rbxassetid://8230353450']=true,['rbxassetid://5647992785']=true,["rbxassetid://9598551746"]=true,['rbxassetid://4954186776']=true,["http://www.roblox.com/asset/?id=180435571"]=true};
        local var1={};
        local var2={};
        local var3=false;
        getgenv().ParryableAnimPlayed=false;
        cell0.rollOnFeint=function(ctx,cell1,cell7)
            if ctx.TimePosition==0 and tick()-cell7>0.1 and ctx.Speed>0.1 and string.match(cell1.Name,".")~='.'then
                if Toggles.RollOnFeint.Value then
                    rainlibrary:Notify('feinted. blocking');
                    cell0.pvpblock();
                end;
                rainlibrary:Notify("caught feint");
                getgenv().ParryableAnimPlayed=false;
                return true;
            end;
            return false;
        end;
        cell0.pvpblock=function()
            cell1:SendKeyEvent(true,'F',false,game);
            task.wait(0.3);
            cell1:SendKeyEvent(false,'F',false,game);
        end;
        cell0.forceNonFeintedRoll=function()
            cell1:SendKeyEvent(true,"Q",false,game);
            task.wait(0.1);
            cell1:SendKeyEvent(false,'Q',false,game);
        end;
        cell0.roll=function()
            cell1:SendKeyEvent(true,'Q',false,game);
            task.wait(0.1);
            cell1:SendKeyEvent(false,'Q',false,game);
        end;
        cell0.showState=function(ctx,...)
            if Toggles.ShowAPState.Value then
                getgenv().rainlibrary:Notify(string.format(...),ctx<1 and 1 or ctx);
            end;
        end;
        cell0.parry=function()
            cell1:SendKeyEvent(true,'F',false,game);
            task.wait(0.1);
            cell1:SendKeyEvent(false,'F',false,game);
        end;
        cell0.handleAnimation=function(cell1,var2)
            local var4,_=pcall(function()
                local var4=tostring(var2.Animation.AnimationId);
                if Toggles.OnlyParryMobs.Value and game:GetService(cell2[1][cell2[2]]):FindFirstChild(cell1.Name)then
                    return;
                end;
                if Toggles.OnlyParryPlayers.Value and not game:GetService(cell2[1][cell2[2]]):FindFirstChild(cell1.Name)then
                    return;
                end;
                if var1[var4]then
                    return;
                end;
                local cell2=0;
                var1[var4]=true;
                cell2=task.wait();
                var1[var4]=false;
                if cell3[1][cell3[2]][var4]or cell3[1][cell3[2]][var4:match("%d+")]then
                    if var2.Animation.AnimationId=='rbxassetid://8940731625'then
                        cell4[1][cell4[2]]=true;
                        getgenv().primaname=cell1.Name;
                    end;
                    if var2.Animation.AnimationId=="rbxassetid://9657469282"and not Toggles.ParryVents.Value then
                        return;
                    end;
                    local ctx=cell3[1][cell3[2]][var4]or cell3[1][cell3[2]][var4:match("%d+")];
                    if(cell1:GetPivot().Position-cell5.Character:GetPivot().Position).Magnitude>ctx['Range']then
                        return;
                    end;
                    if var3 then
                        return;
                    end;
                    if Toggles.DontParryGuildMates.Value and cell6:GetPlayerFromCharacter(cell1)then
                        local ctx=cell6:GetPlayerFromCharacter(cell1);
                        if ctx:GetAttribute('Guild')==cell5:GetAttribute("Guild")then
                            return;
                        end;
                    end;
                    getgenv().ParryableAnimPlayed=true;
                    local cell6=ctx["Wait"];
                    if cell4[1][cell4[2]]and var2.Animation.AnimationId=="rbxassetid://6432260013"then
                        getgenv().primaname=cell1.Name;
                        cell6=500;
                    end;
                    cell6=cell6-cell2*1000;
                    if Toggles.OnlyRoll.Value then
                        cell6=cell6-75;
                    end;
                    if Toggles.AutoPingAdjust.Value then
                        cell6=ctx['Wait']-calculatedPingOffset();
                        cell6=ctx['Wait']-Options["PingAdjust"].Value/1000;
                    else
                        cell6=ctx['Wait']-Options["PingAdjust"].Value/1000;
                    end;
                    if cell7[1][cell7[2]]:FindEffect("MidAttack")and Toggles.AutoFeint.Value then
                        mouse2click(0,0);
                    end;
                    if cell7[1][cell7[2]]:FindEffect('UsingSpell')then
                        getgenv().ParryableAnimPlayed=false;
                        return;
                    end;
                    local cell2=tick();
                    cell0.showState(math.round(ctx.Wait)/1000,'Auto Parry [Waiting] %s ms %s',tostring(math.round(ctx.Wait)),ctx.Name);
                    repeat
                        task.wait();
                        cell6=ctx['Wait'];
                        if Toggles.AutoPingAdjust.Value then
                            cell6=ctx['Wait']-calculatedPingOffset();
                            cell6=cell6-Options['PingAdjust'].Value/1000;
                        else
                            cell6=ctx["Wait"]-Options['PingAdjust'].Value/1000;
                        end;
                        if cell0.rollOnFeint(var2,cell1,cell2)==true then
                            getgenv().ParryableAnimPlayed=false;
                            return;
                        end;
                    until Toggles.ProperPingAdjustTest.Value and var2.TimePosition>=cell6/1000 or not Toggles.ProperPingAdjustTest.Value and tick()-cell2>=cell6/1000 or not var2.IsPlaying;
                    if not var2.IsPlaying then
                        getgenv().ParryableAnimPlayed=false;
                        var3=false;
                        return;
                    end;
                    if not cell2 then
                        getgenv().ParryableAnimPlayed=false;
                        return;
                    end;
                    if cell0.rollOnFeint(var2,cell1,cell2)==true then
                        getgenv().ParryableAnimPlayed=false;
                        return;
                    end;
                    if cell7[1][cell7[2]]:FindEffect('UsingSpell')then
                        getgenv().ParryableAnimPlayed=false;
                        return;
                    end;
                    cell0.showState(math.round(ctx.Wait)/1000,"Auto Parry [Handling] %s ms %s",tostring(math.round(ctx.Wait)),ctx.Name);
                    if cell7[1][cell7[2]]:FindEffect('ParryCool')then
                        getgenv().ParryableAnimPlayed=false;
                        cell0.showState(1.5,'Auto Parry [Backed up] ParryCD %s',ctx.Name);
                        cell0.roll();
                        return;
                    end;
                    if ctx["Roll"]then
                        getgenv().ParryableAnimPlayed=false;
                        cell0.showState(1.5,"Auto Parry [Handled] Rolled %s",ctx.Name);
                        cell0.roll();
                        return;
                    end;
                    var3=true;
                    for cell7=1,ctx["RepeatParryAmount"]+1 do
                        cell2=tick();
                        if not workspace:FindFirstChild("Live"):FindFirstChild(cell1.Name)then
                            getgenv().ParryableAnimPlayed=false;
                            var3=false;
                            break;
                        end;
                        if(cell1:GetPivot().Position-cell5.Character:GetPivot().Position).Magnitude<ctx['Range']then
                            if ctx['Roll']then
                                getgenv().ParryableAnimPlayed=false;
                                cell0.showState(ctx["RepeatParryDelay"]/1000,"Auto Parry [Handled] Rolled %s",ctx.Name);
                                cell0.roll();
                                return;
                            else
                                cell0.showState(ctx["RepeatParryDelay"]/1000,'Auto Parry [Handled] Parried %s',ctx.Name);
                                cell0.parry();
                            end;
                        end;
                        cell2=tick();
                        repeat
                            task.wait();
                            cell6=ctx['RepeatParryDelay'];
                            if cell4[1][cell4[2]]and var2.Animation.AnimationId=="rbxassetid://6432260013"then
                                cell6=0.25;
                            end;
                            if Toggles.AutoPingAdjust.Value then
                                local cell1=calculatedPingOffset();
                                cell6=ctx['RepeatParryDelay']-cell1;
                                cell6=cell6-Options["PingAdjust"].Value/1000;
                            else
                                cell6=ctx['RepeatParryDelay']-Options["PingAdjust"].Value/1000;
                            end;
                        until Toggles.ProperPingAdjustTest.Value and var2.TimePosition>=cell6/1000 or not Toggles.ProperPingAdjustTest.Value and tick()-cell2>=cell6/1000 or not var2.IsPlaying;
                        if not var2.IsPlaying then
                            getgenv().ParryableAnimPlayed=false;
                            var3=false;
                            return;
                        end;
                    end;
                    getgenv().ParryableAnimPlayed=false;
                    var3=false;
                else
                    if not Toggles.AnimLog.Value or(cell1:GetPivot().Position-cell5.Character:GetPivot().Position).Magnitude>Options["MaxLogDistance"].Value then
                        return;
                    end;
                    local cell1=5;
                    if Toggles.PERMAAnimNotifications.Value then
                        cell1=9e9;
                    end;
                    if ctx[var4]then
                        return;
                    end;
                    rainlibrary:Notify('Unrecognized anim: '..var4:match("%d+").." | "..getInfo(var4:match('%d+')).Name,cell1);
                end;
            end);
            if not var4 then
                getgenv().ParryableAnimPlayed=false;
                var3=false;
            end;
        end;
        cell0.newProjectile=function(ctx)
            if Toggles.AutoParry.Value then
                local cell1,cell7=pcall(function()
                    if not throwndata[ctx.Name]then
                        return;
                    end;
                    if ctx.Name=='PerilousAttack'and not workspace.Live:FindFirstChild('.chaser')then
                        return;
                    end;
                    local cell1=throwndata[ctx.Name];
                    if cell1 then
                        while task.wait()do
                            repeat
                                task.wait();
                            until not cell1.IgnoreRange and(ctx.CFrame.Position-getRoot(cell5).CFrame.Position).Magnitude<cell1.Range or cell1.IgnoreRange or ctx.Parent~=workspace.Thrown;
                            if(ctx.Parent~=workspace.Thrown or ctx.Parent==nil or ctx==nil)and ctx.Parent.Name~='.chaser'then
                                getgenv().ParryableAnimPlayed=false;
                                break;
                            end;
                            getgenv().ParryableAnimPlayed=true;
                            local cell7=calculatedPingOffset();
                            task.wait(cell1.Delay/1000-cell7/1000);
                            if cell1.Roll then
                                cell0.showState(1.5,"Auto Parry [Handled] Rolled %s",ctx.Name);
                                cell0.roll();
                                getgenv().ParryableAnimPlayed=false;
                                break;
                            else
                                cell0.showState(1.5,"Auto Parry [Handled] Parried %s",ctx.Name);
                                cell0.parry();
                                getgenv().ParryableAnimPlayed=false;
                                break;
                            end;
                            getgenv().ParryableAnimPlayed=false;
                        end;
                    end;
                end);
                if not cell1 then
                    getgenv().ParryableAnimPlayed=false;
                end;
            end;
        end;
        cell0.newCharacter=function(ctx)
            xpcall(function()
                if var2[ctx.Name]then
                    return;
                end;
                var2[ctx.Name]=true;
                repeat
                    task.wait();
                until ctx:FindFirstChild("Humanoid");
                local cell1=ctx:FindFirstChild('Humanoid');
                local cell7;
                if ctx.Name==".chaser"then
                    cell7=Connect(ctx.ChildAdded,function(cell1)
                        if Toggles.AutoParry.Value and ctx~=cell5.Character then
                            cell0.newProjectile(cell1);
                        end;
                    end);
                end;
                local cell2=Connect(cell1.AnimationPlayed,function(cell1)
                    if Toggles.AutoParry.Value and(ctx~=cell5.Character and not Toggles.LogSelf.Value or Toggles.LogSelf.Value)then
                        cell0.handleAnimation(ctx,cell1);
                    end;
                    if ctx==cell5.Character and Toggles.AutoFish.Value then
                        getgenv().autofish(cell1);
                    end;
                end);
                repeat
                    task.wait(5);
                until ctx.Parent~=workspace.Live;
                if cell7 then
                    Disconnect(cell7);
                end;
                Disconnect(cell2);
                var2[ctx.Name]=false;
                if getgenv().primaname~=nil and ctx.Name==getgenv().primaname then
                    cell4[1][cell4[2]]=false;
                end;
            end,warn);
        end;
    end;
end

return {prog1, prog2, prog3, prog4, prog5, prog6, prog7, prog8, prog9, prog10, prog11, prog12, prog13, prog14}
