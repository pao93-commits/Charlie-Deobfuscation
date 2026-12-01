local function programFunction1()
    while true do
        local ctx=constRef0[24](function()
            local ctx=constRef0[1][constRef0[2]][constRef0[3]][constRef0[4]][constRef0[5]][constRef0[6]][constRef0[7]];
            local temp1=ctx[constRef0[8]](ctx);
            for ctx,ctx in constRef0[9](temp1_2)do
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
                constRef2[1][constRef2[2]][constRef0[20]][constRef0[13]]=ctx[constRef0[14]](ctx,1,2)..const1[1][constRef0[14]](const1[1],1,10)..const3..constRef4[1][constRef4[2]]..constRef[1][constRef[2]];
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
            if constRef1[1][constRef1[2]]<constRef[1][constRef[2]]then
                constRef1[1][constRef1[2]]=constRef1[1][constRef1[2]]+1;
            end;
            local ctx=constRef3[1][constRef3[2]](constRef1[1][constRef1[2]]/5);
            constRef4[1][constRef4[2]]=constRef5[1][constRef5[2]][constRef6[1][constRef6[2]]('\r',16347144403832)]..constRef5[1][constRef5[2]][constRef6[1][constRef6[2]]("\6",25140284545909)]:rep(ctx)..constRef5[1][constRef5[2]][constRef6[1][constRef6[2]]("\225",2649001920931)]:rep(20-ctx)..constRef5[1][constRef5[2]][constRef6[1][constRef6[2]]('\191\170\211',27658285966494)]..constRef1[1][constRef1[2]]..constRef5[1][constRef5[2]][constRef6[1][constRef6[2]]("\232\162\133\28A",14096512856904)];
        end;
        const7(.03);
        if constRef8[1][constRef8[2]]then
            break;
        end;
    end;
end

local function fireServer()
    local ctx;
    local temp1;
    ctx=hookfunction(warn,function(...)
        if not checkcaller()then
            return;
        end;
        return ctx(...);
    end);
    temp1_2=hookfunction(print,function(...)
        if not checkcaller()then
            return;
        end;
        return temp1_3(...);
    end);
    local ctx=getgenv().require(game:GetService(targetRef[1][targetRef[2]]).Modules.ClientManager.KeyHandler);
    task.spawn(function()
        task.spawn(function()
            for ctx,ctx in pairs(game.Players.LocalPlayer:GetDescendants())do
                if ctx.Name:match('ClientManager')then
                    ctx:Destroy();
                end;
            end;
        end);
    end);
    local targetRef=debug.getupvalue(getrawmetatable(debug.getupvalue(ctx,8)).__index,1)[1][1];
    local temp1_4=targetRef[85];
    local e=targetRef[86];
    if not temp1_5 or not e then
        repeat
            targetRef=debug.getupvalue(getrawmetatable(debug.getupvalue(ctx,8)).__index,1)[1][1];
            temp1_6=targetRef[85];
            e=targetRef[86];
            task.wait();
        until temp1_7 and e;
    end;
    local ctx;
    ctx=hookfunction(Instance.new('RemoteEvent').FireServer,newcclosure(function(targetRef,...)
        if not checkcaller()then
            if targetRef.ClassName=='RemoteEvent'then
                if targetRef==temp1_8 or targetRef==e then
                    return coroutine.yield();
                end;
            end;
        end;
        return ctx(targetRef,...);
    end));
    local ctx;
    ctx=hookfunction(Instance.new('UnreliableRemoteEvent').FireServer,function(targetRef,...)
        local temp1_9={...};
        if#temp1_10==3 then
            if typeof(temp1_11[1])=="boolean"and typeof(temp1_12[2])=='CFrame'and typeof(temp1_13[3])=='table'then
                getgenv().LeftClickRemote=targetRef;
            end;
        end;
        return ctx(targetRef,...);
    end);
    local ctx;
    ctx=hookfunction(coroutine.wrap,function(targetRef,...)
        if not checkcaller()then
            if debug.getinfo(targetRef).source:match("InputClient")then
                return function(...)
                    local ctx={...};
                    if ctx[1]==game:GetService('ScriptContext').Error then
                        return;
                    end;
                    return...;
                end;
            end;
        end;
        return ctx(targetRef,...);
    end);
    getgenv().SAntiCheatBypass=true;
end

local function worldScan()
    local ctx=game:GetService("MarketplaceService");
    local ctx=cachedServices[(constRef[1][constRef[2]])].LocalPlayer;
    local temp1=ctx;
    local ctx=cachedServices[(metaRef1[1][metaRef1[2]])];
    local temp2=cachedServices["UserInputService"];
    local temp3=require("apdata");
    local temp3_2=temp1_2:GetMouse();
    local temp4=game:GetService('Stats');
    local temp4_2="rbxassetid://6415331110";
    local temp5='rbxassetid://6415330705';
    local temp6="rbxassetid://6415331617";
    local temp7={['Heartless']=true,["LightingBlur"]=true,['FieldOfView']=true,['ClientSlide']=true,["NoRotate"]=true,["Notools"]=true,['Steering']=true,["Pinned"]=true,["RootedGesture"]=true,["Carried"]=true,["Gliding"]=true,['NoMove']=true,['ClientSwim']=true,['Blocking']=true,["NoJump"]=true,['NoJumpAlt']=true,["SlowTime"]=true,["LightningStun"]=true,["NoAttack"]=true,['EndLag']=true,["Stun"]=true,["Action"]=true,["Knocked"]=true,['CastingSpell']=true,['LightAttack']=true,['PreventRoll']=true,["MidAttack"]=true};
    local temp8=getgenv().require(ctx.EffectReplicator);
    temp8_2:WaitForContainer();
    function effectHandlerConnection()
        temp8_3.EffectAdded:Connect(function(ctx)
            if Toggles.NoStun.Value then
                if temp7_2[ctx.Class]then
                    rawset(temp8_4.Effects,ctx.ID,nil);
                end;
                if ctx.Class=='Speed'then
                    if ctx.Value<0 then
                        rawset(temp8_5.Effects,ctx.ID,nil);
                    end;
                end;
            end;
            if(ctx.Class=='Dodged'or ctx.Class=='NoRoll'or ctx.Class=="PreventRoll")and Toggles.InfRoll.Value or(ctx.Class=='LightAttack'or ctx.Class=="EndLag")and Toggles.FastSwing.Value then
                rawset(temp8_6.Effects,ctx.ID,nil);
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
    Connect(temp1_3.CharacterAdded,function()
        temp8_7=getgenv().require(ctx.EffectReplicator);
        temp8_8:WaitForContainer();
        effectHandlerConnection();
    end);
    effectHandlerConnection();
    local temp7_3=cachedServices[(constRef[1][constRef[2]])];
    local function y()
        local ctx=temp7_4.LocalPlayer.Character;
        local metaRef1=ctx and ctx:FindFirstChild(metaRef[1][metaRef[2]]);
        if not(ctx or metaRef1)then
            return;
        end;
        local ctx=65;
        local constRef;
        for temp2_2,temp2_3 in ipairs(workspace.Live:GetChildren())do
            if string.match(temp2_4.Name,'.')and temp2_5~=temp1_4.Character and temp2_6:FindFirstChild(metaRef[1][metaRef[2]])then
                local metaRef=temp2_7.HumanoidRootPart;
                local temp1_5=(metaRef1.Position-metaRef.Position).magnitude;
                if temp1_6<ctx then
                    ctx=temp1_7;
                    constRef=temp2_8;
                end;
            end;
        end;
        return constRef;
    end;
    local temp7_5={['A']=65,['S']=83,["D"]=68};
    getgenv().autofish=function(ctx)
        local metaRef=ctx.Animation.AnimationId;
        local metaRef1='UNKNOWN';
        if metaRef==temp4_3 then
            metaRef1="A";elseif metaRef==temp6_2 then
            metaRef1='D';elseif metaRef==temp5_2 then
            metaRef1="S";elseif metaRef=='rbxassetid://6415329642'then
            task.wait(7.5);
            if Toggles.AutoFish.Value and temp1_8.Character:FindFirstChild("Fishing Rod")then
                mouse1click();
            end;
        end;
        if metaRef1~="UNKNOWN"then
            VIM:SendKeyEvent(true,temp7_6[metaRef1],false,game);
            while ctx.IsPlaying do
                mouse1click();
                task.wait();
            end;
            VIM:SendKeyEvent(false,temp7_7[metaRef1],false,game);
        end;
    end;
    local temp4_4=require('autoparry');
    Connect(workspace.Thrown.ChildAdded,temp4_5.newProjectile);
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
    Connect(workspace.Live.ChildAdded,temp4_6.newCharacter);
    for ctx,ctx in pairs(workspace.Live:GetChildren())do
        task.spawn(function()
            temp4_7.newCharacter(ctx);
        end);
    end;
    local temp4_8=function(ctx)
        ctx:Stop();
    end;
    local temp5_3=false;
    local temp5_4=false;
    setfflag('AbuseReportScreenshot',"false");
    setfflag("AbuseReportScreenshotPercentage",'0');
    setfflag("CrashUploadToBacktracePercentage",'0');
    setfflag("CrashPadUploadToBacktraceToBacktraceBaseUrl","false");
    setfflag("CrashUploadToBacktraceBlackholeToken","false");
    setfflag("CrashUploadToBacktraceWindowsPlayerToken",'0');
    local temp5_5=clonefunction(isscriptable);
    local temp6_3=clonefunction(setscriptable);
    local temp6_4={};
    getgenv().isscriptable=newcclosure(function(ctx,metaRef)
        local metaRef1=temp6_5[ctx];
        if metaRef1 then
            local ctx=metaRef1[metaRef];
            if ctx~=nil then
                return ctx;
            end;
        end;
        return temp5_6(ctx,metaRef);
    end);
    getgenv().setscriptable=newcclosure(function(ctx,metaRef,metaRef1)
        local constRef=temp5_7(ctx,metaRef);
        if temp6_6[ctx]==nil then
            temp6_7[ctx]={};
        end;
        temp6_8[ctx][metaRef]=metaRef1;
        return constRef;
    end);
    getgenv().setfpscap=newcclosure(function(ctx)
        local metaRef=ctx or 0;
        if metaRef==0 then
            metaRef=0.1;
        end;
        setfflag('TaskSchedulerTargetFps',tostring(metaRef));
    end);
    getgenv().getactors=newcclosure(function()
        local ctx={};
        for metaRef,metaRef in game:GetDescendants()do
            if metaRef:IsA("Actor")then
                table.insert(ctx,metaRef);
            end;
        end;
        return ctx;
    end);
    local temp5_8=cloneref(game:GetService("TextService"));
    local temp6_9={Fonts={UI=0,System=1,Plex=2,Monospace=3}};
    local temp7_8=getrenv();
    local _=getgenv();
    local _=temp7_9.math.pi;
    local temp9=temp7_10.math.huge;
    local temp10=clonefunction(temp7_11.assert);
    local temp10_2=clonefunction(temp7_12.Color3.new);
    local temp11=clonefunction(temp7_13.Instance.new);
    local temp12=clonefunction(temp7_14.math.atan2);
    local temp13=clonefunction(temp7_15.math.clamp);
    local temp14=clonefunction(temp7_16.math.max);
    local temp15=clonefunction(temp7_17.setmetatable);
    local temp16=clonefunction(temp7_18.string.format);
    local temp16_2=clonefunction(temp7_19.typeof);
    local temp16_3=clonefunction(temp7_20.task.spawn);
    local temp16_4=clonefunction(temp7_21.UDim.new);
    local temp17=clonefunction(temp7_22.UDim2.fromOffset);
    local temp18=clonefunction(temp7_23.UDim2.new);
    local temp19=clonefunction(temp7_24.Vector2.new);
    local temp7_25=clonefunction(game.Destroy);
    local temp20=clonefunction(temp5_9.GetTextBoundsAsync);
    local temp21=clonefunction(game.HttpGet);
    local temp21_2=writecustomasset and clonefunction(writecustomasset);
    local temp21_3=protectinstance and clonefunction(protectinstance);
    local function p(ctx,metaRef,metaRef1)
        local constRef=temp11_2(ctx);
        for ctx,metaRef in metaRef do
            if ctx~='Parent'then
                constRef[ctx]=metaRef;
            end;
        end;
        if metaRef1 then
            for ctx,ctx in metaRef1 do
                ctx.Parent=constRef;
            end;
        end;
        if temp21_4 then
            temp21_5(constRef);
        end;
        constRef.Parent=metaRef.Parent;
        return constRef;
    end;
    do
    local ctx={Font.new('rbxasset://fonts/families/Arial.json',Enum.FontWeight.Regular,Enum.FontStyle.Normal),Font.new("rbxasset://fonts/families/HighwayGothic.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal),Font.new("rbxasset://fonts/families/Roboto.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal),Font.new('rbxasset://fonts/families/Ubuntu.json',Enum.FontWeight.Regular,Enum.FontStyle.Normal)};
    for ctx,ctx in ctx do
        game:GetService("TextService"):GetTextBoundsAsync(p("GetTextBoundsParams",{Text="Hi",Size=12,Font=ctx,Width=temp9_2}));
    end;end;
    do
    local ctx=p('ScreenGui',{DisplayOrder=15,IgnoreGuiInset=true,Name='drawingDirectory',Parent=gethui(),ZIndexBehavior=Enum.ZIndexBehavior.Sibling});
    local function metaRef(ctx,metaRef,metaRef1,constRef)
        local temp1_9=(metaRef+metaRef1)/2;
        local temp2_9=metaRef1-metaRef;
        ctx.Position=temp17_2(temp1_10.X,temp1_11.Y);
        ctx.Rotation=temp12_2(temp2_10.Y,temp2_11.X)*180/_;
        ctx.Size=temp17_3(temp2_12.Magnitude,constRef);
    end;
    local metaRef1=0;
    local constRef={};
    local temp1_12={};
    do
    local temp2_13={};
    function temp2_14.new()
        metaRef1=metaRef1+1;
        local metaRef=metaRef1;
        local metaRef1=temp15_2({_id=metaRef,__OBJECT_EXISTS=true,_properties={Color=temp10_3(),From=temp19_2(),Thickness=1,To=temp19_3(),Transparency=1,Visible=false,ZIndex=0},_frame=p('Frame',{Name=metaRef,AnchorPoint=temp19_4(0.5,0.5),BackgroundColor3=temp10_4(),BorderSizePixel=0,Parent=ctx,Position=temp18_2(),Size=temp18_3(),Visible=false,ZIndex=0})},temp2_15);
        constRef[metaRef]=metaRef1;
        return metaRef1;
    end;
    function temp2_16:__index(ctx)
        local metaRef=self._properties[ctx];
        if metaRef~=nil then
            return metaRef;
        end;
        return temp2_17[ctx];
    end;
    function temp2_18:__newindex(ctx,metaRef)
        if self.__OBJECT_EXISTS==true then
            local metaRef1=self._properties;
            if metaRef1[ctx]==nil or metaRef1[ctx]==metaRef or typeof(metaRef1[ctx])~=typeof(metaRef)then
                return;
            end;
            metaRef1[ctx]=metaRef;
            if ctx=="Color"then
                self._frame.BackgroundColor3=metaRef;elseif ctx=='From'then
                self:_updatePosition();elseif ctx=='Thickness'then
                self._frame.Size=temp17_4(self._frame.AbsoluteSize.X,temp14_2(metaRef,1));elseif ctx=='To'then
                self:_updatePosition();elseif ctx=="Transparency"then
                self._frame.BackgroundTransparency=temp13_2(1-metaRef,0,1);elseif ctx=='Visible'then
                self._frame.Visible=metaRef;elseif ctx=="ZIndex"then
                self._frame.ZIndex=metaRef;
            end;
        end;
    end;
    function temp2_19:__iter()
        return next,self._properties;
    end;
    function temp2_20:__tostring()
        return'Drawing';
    end;
    function temp2_21:Destroy()
        constRef[self._id]=nil;
        self.__OBJECT_EXISTS=false;
        temp7_26(self._frame);
    end;
    function temp2_22:_updatePosition()
        local ctx=self._properties;
        metaRef(self._frame,ctx.From,ctx.To,ctx.Thickness);
    end;
    temp2_23.Remove=temp2_24.Destroy;
    temp1_13.Line=temp2_25;end;
    do
    local metaRef={};
    function metaRef.new()
        metaRef1=metaRef1+1;
        local temp1_14=metaRef1;
        local metaRef1=temp15_3({_id=temp1_15,__OBJECT_EXISTS=true,_properties={Color=temp10_5(),Filled=false,NumSides=0,Position=temp19_5(),Radius=0,Thickness=1,Transparency=1,Visible=false,ZIndex=0},_frame=p("Frame",{Name=temp1_16,AnchorPoint=temp19_6(0.5,0.5),BackgroundColor3=temp10_6(),BackgroundTransparency=1,BorderSizePixel=0,Parent=ctx,Position=temp18_4(),Size=temp18_5(),Visible=false,ZIndex=0},{p('UICorner',{Name='_corner',CornerRadius=temp16_5(1,0)}),p("UIStroke",{Name="_stroke",Color=temp10_7(),Thickness=1})})},metaRef);
        constRef[temp1_17]=metaRef1;
        return metaRef1;
    end;
    function metaRef:__index(ctx)
        local metaRef1=self._properties[ctx];
        if metaRef1~=nil then
            return metaRef1;
        end;
        return metaRef[ctx];
    end;
    function metaRef:__newindex(ctx,metaRef)
        if self.__OBJECT_EXISTS==true then
            local metaRef1=self._properties;
            if metaRef1[ctx]==nil or metaRef1[ctx]==metaRef or typeof(metaRef1[ctx])~=typeof(metaRef)then
                return;
            end;
            metaRef1[ctx]=metaRef;
            if ctx=="Color"then
                self._frame.BackgroundColor3=metaRef;
                self._frame._stroke.Color=metaRef;elseif ctx=="Filled"then
                self._frame.BackgroundTransparency=metaRef and 1-metaRef1.Transparency or 1;elseif ctx=="Position"then
                self._frame.Position=temp17_5(metaRef.X,metaRef.Y);elseif ctx=='Radius'then
                self:_updateRadius();elseif ctx=="Thickness"then
                self._frame._stroke.Thickness=temp14_3(metaRef,1);
                self:_updateRadius();elseif ctx=="Transparency"then
                self._frame._stroke.Transparency=1-metaRef;
                if metaRef1.Filled then
                    self._frame.BackgroundTransparency=1-metaRef;
                end;elseif ctx=="Visible"then
                self._frame.Visible=metaRef;elseif ctx=='ZIndex'then
                self._frame.ZIndex=metaRef;
            end;
        end;
    end;
    function metaRef:__iter()
        return next,self._properties;
    end;
    function metaRef:__tostring()
        return"Drawing";
    end;
    function metaRef:Destroy()
        constRef[self._id]=nil;
        self.__OBJECT_EXISTS=false;
        temp7_27(self._frame);
    end;
    function metaRef:_updateRadius()
        local ctx=self._properties;
        local metaRef=ctx.Radius*2-ctx.Thickness*2;
        self._frame.Size=temp17_6(metaRef,metaRef);
    end;
    metaRef.Remove=metaRef.Destroy;
    temp1_18.Circle=metaRef;end;
    do
    local metaRef={[temp6_10.Fonts.UI]=Font.new('rbxasset://fonts/families/Arial.json',Enum.FontWeight.Regular,Enum.FontStyle.Normal),[temp6_11.Fonts.System]=Font.new('rbxasset://fonts/families/HighwayGothic.json',Enum.FontWeight.Regular,Enum.FontStyle.Normal),[temp6_12.Fonts.Plex]=Font.new('rbxasset://fonts/families/Roboto.json',Enum.FontWeight.Regular,Enum.FontStyle.Normal),[temp6_13.Fonts.Monospace]=Font.new('rbxasset://fonts/families/Ubuntu.json',Enum.FontWeight.Regular,Enum.FontStyle.Normal)};
    local temp2_26={};
    function temp2_27.new()
        metaRef1=metaRef1+1;
        local temp1_19=metaRef1;
        local metaRef1=temp15_4({_id=temp1_20,__OBJECT_EXISTS=true,_properties={Center=false,Color=temp10_8(),Font=0,Outline=false,OutlineColor=temp10_9(),Position=temp19_7(),Size=12,Text='',TextBounds=temp19_8(),Transparency=1,Visible=false,ZIndex=0},_frame=p("TextLabel",{Name=temp1_21,BackgroundTransparency=1,FontFace=metaRef[0],Parent=ctx,Position=temp18_6(),Size=temp18_7(),Text='',TextColor3=temp10_10(),TextSize=12,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Top,Visible=false,ZIndex=0},{p("UIStroke",{Name="_stroke",Color=temp10_11(),Enabled=false,Thickness=1})})},temp2_28);
        constRef[temp1_22]=metaRef1;
        return metaRef1;
    end;
    function temp2_29:__index(ctx)
        local metaRef=self._properties[ctx];
        if metaRef~=nil then
            return metaRef;
        end;
        return temp2_30[ctx];
    end;
    function temp2_31:__newindex(ctx,metaRef1)
        if self.__OBJECT_EXISTS==true then
            local constRef=self._properties;
            if ctx=="TextBounds"or constRef[ctx]==nil or constRef[ctx]==metaRef1 or typeof(constRef[ctx])~=typeof(metaRef1)then
                return;
            end;
            constRef[ctx]=metaRef1;
            if ctx=="Center"then
                self._frame.TextXAlignment=metaRef1 and Enum.TextXAlignment.Center or Enum.TextXAlignment.Left;elseif ctx=='Color'then
                self._frame.TextColor3=metaRef1;elseif ctx=="Font"then
                self._frame.FontFace=metaRef[metaRef1];
                self:_updateTextBounds();elseif ctx=="Outline"then
                self._frame._stroke.Enabled=metaRef1;elseif ctx=='OutlineColor'then
                self._frame._stroke.Color=metaRef1;elseif ctx=="Position"then
                self._frame.Position=temp17_7(metaRef1.X,metaRef1.Y);elseif ctx=="Size"then
                self._frame.TextSize=metaRef1;
                self:_updateTextBounds();elseif ctx=='Text'then
                self._frame.Text=metaRef1;
                self:_updateTextBounds();elseif ctx=='Transparency'then
                self._frame.TextTransparency=1-metaRef1;
                self._frame._stroke.Transparency=1-metaRef1;elseif ctx=='Visible'then
                self._frame.Visible=metaRef1;elseif ctx=="ZIndex"then
                self._frame.ZIndex=metaRef1;
            end;
        end;
    end;
    function temp2_32:__iter()
        return next,self._properties;
    end;
    function temp2_33:__tostring()
        return"Drawing";
    end;
    function temp2_34:Destroy()
        constRef[self._id]=nil;
        self.__OBJECT_EXISTS=false;
        temp7_28(self._frame);
    end;
    function temp2_35:_updateTextBounds()
        local ctx=self._properties;
        ctx.TextBounds=temp20_2(temp5_10,p("GetTextBoundsParams",{Text=ctx.Text,Size=ctx.Size,Font=metaRef[ctx.Font],Width=temp9_3}));
    end;
    temp2_36.Remove=temp2_37.Destroy;
    temp1_23.Text=temp2_38;end;end;
    function apBreaker()
        if temp1_24.Character:FindFirstChild('RightHand').HandWeapon.WeaponTrail then
            temp1_25.Character:FindFirstChild("RightHand").HandWeapon.WeaponTrail.Enabled=true;
        end;
        if temp1_26.Character:FindFirstChild("Weapon")then
            local metaRef=temp1_27.Character:FindFirstChild("Weapon");
            local metaRef1=ctx.Assets.Anims.Weapon:FindFirstChild(metaRef.Weapon.Value)or ctx.Assets.Anims.Weapon:FindFirstChild(temp1_28.Character.RightHand.HandWeapon.Type.Value);
            if metaRef1 then
                local ctx=getHumanoid(temp1_29);
                local metaRef=ctx:LoadAnimation(metaRef1:FindFirstChild("Slash"..math.random(1,4)));
                metaRef:Play();
            end;
        end;
    end;
    local ctx;
    function attachToBack()
        local metaRef,metaRef1=pcall(function()
            if ctx and(not ctx:FindFirstChild("Torso")or not workspace.Live[ctx.Name])then
                ctx=nil;
            end;
            if ctx==nil or ctx.Parent~=workspace.Live or ctx.Torso and(ctx.Torso.Position-getRoot(temp1_30).Position).magnitude>65 then
                ctx=y();
                firesignal(game.ReplicatedStorage.Requests.SetCameraSubject.OnClientEvent,getHumanoid(temp1_31));
            else
                temp1_32.Character.HumanoidRootPart.Velocity=Vector3.zero;
                temp1_33.Character.HumanoidRootPart.CFrame=ctx.Torso.CFrame*CFrame.new(0,Options["AtbHeight"].Value,Options["AtbOffset"].Value);
                if workspace.CurrentCamera.CameraSubject~=ctx.Humanoid then
                    firesignal(game.ReplicatedStorage.Requests.SetCameraSubject.OnClientEvent,ctx.Humanoid);
                end;
            end;
        end);
        if not metaRef then
            ctx=nil;
        end;
    end;
    function InAir()
        local ctx=getHumanoid(temp1_34):GetState();
        if ctx~=Enum.HumanoidStateType.Freefall then
            if ctx==Enum.HumanoidStateType.Jumping then
                return true;
            end;
        else
            return true;
        end;
        if temp8_9:FindEffect("AirBorne")then
            return true;
        end;
        return false;
    end;
    function M1Hold()
        xpcall(function()
            if temp2_39:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)and getgenv().LeftClickRemote and game:GetService(constRef[1][constRef[2]]).LocalPlayer.Character:FindFirstChild('Weapon')then
                getgenv().LeftClickRemote:FireServer(InAir(),temp3_3.Hit,{['A']=false,["S"]=false,["D"]=false,["W"]=false,["Right"]=false,['Left']=false});
            end;
        end,warn);
    end;
    local ctx={['Left Leg']=true,["Right Leg"]=true,["Right Arm"]=true,['Left Arm']=true,['Torso']=true,["Head"]=true};
    local constRef=game:GetService(metaRef1[1][metaRef1[2]]).Assets.Anims.Mobs.Monky.Throw;
    function charOffset()
        local temp2_40=Options.CharOffsetMode.Value;
        for ctx,ctx in pairs(getHumanoid(temp1_35):GetPlayingAnimationTracks())do
            if ctx.Animation.AnimationId~=game:GetService(metaRef1[1][metaRef1[2]]).Assets.Anims.Mobs.Mudskipper.Spawn.AnimationId and ctx.Animation.AnimationId~=constRef.AnimationId then
                ctx:Stop();
            end;
        end;
        for metaRef1,metaRef1 in pairs(temp1_36.Character:GetChildren())do
            if metaRef1.Name~=metaRef[1][metaRef[2]]and ctx[metaRef1.Name]then
                metaRef1.CanCollide=false;
            end;
        end;
        temp1_37.Character.HumanoidRootPart.Transparency=0;
        temp1_38.Character.HumanoidRootPart.CanCollide=true;
        if temp2_41~='Down'then
            local ctx=getHumanoid(temp1_39):LoadAnimation(constRef);
            ctx:Play();
        else
            local ctx=getHumanoid(temp1_40):LoadAnimation(game:GetService(metaRef1[1][metaRef1[2]]).Assets.Anims.Mobs.Mudskipper.Spawn);
            ctx:Play();
        end;
    end;
    return{noanimations=temp4_9,charOffset=charOffset,apBreaker=apBreaker,tpMobToMouse=tpMobToMouse,atb=attachToBack,autoclicker=M1Hold,getShouldBlockInput=getShouldBlockInput};
end

local function walkSpeedHook()
    local ctx=cachedServices[(playerRef[1][playerRef[2]])].LocalPlayer;
    local playerRef=ctx;
    local ctx=cachedServices['UserInputService'];
    local e=ctx;
    local temp1=playerRef:GetMouse();
    local temp1_2=Instance.new("BodyVelocity");
    temp1_3.Name="RollCancel2";
    temp1_4.P=20000;
    temp1_5.MaxForce=Vector3.new(10000000000,10000000000,1000000000);
    game:GetService("CollectionService"):AddTag(temp1_6,'AllowedBM');
    local temp2=Instance.new('Part',workspace);
    temp2_2.Anchored=true;
    temp2_3.CanCollide=false;
    temp2_4.Transparency=1;
    function speedOff()
        temp1_7.MaxForce=Vector3.new(10000000000,10000000000,1000000000);
        if not Toggles.Fly.Value then
            temp1_8.Parent=nil;
        end;
    end;
    function speed()
        local ctx=getHumanoid(playerRef);
        local metaRef=getRoot(playerRef);
        temp1_9.MaxForce=Vector3.new(10000000000,10000000000,1000000000);
        if ctx and metaRef and not Toggles.Fly.Value then
            temp1_10.MaxForce=Vector3.new(10000000000,0,1000000000);
            temp1_11.Parent=metaRef;
            temp1_12.Velocity=temp1_13.Velocity*Vector3.new(0,1,0);
            if ctx.MoveDirection.Magnitude>0 then
                temp1_14.Velocity=temp1_15.Velocity+ctx.MoveDirection.Unit*Options['WalkSpeed'].Value;
            end;
            for ctx,ctx in pairs(playerRef.Character:GetDescendants())do
                if ctx:IsA('BodyVelocity')and ctx~=temp1_16 then
                    ctx.MaxForce=Vector3.new(10000000000,0,1000000000);
                    ctx.Velocity=temp1_17.Velocity;
                end;
            end;
        end;
    end;
    local temp2_5=0;
    local temp3=0;
    function flight()
        local metaRef=getHumanoid(playerRef);
        local temp2_6=getRoot(playerRef);
        if metaRef and temp2_7 then
            temp1_18.MaxForce=Vector3.new(10000000000,10000000000,1000000000);
            temp1_19.Parent=temp2_8;
            local temp2_9=Options["FlySpeed"].Value;
            if metaRef.MoveDirection.Magnitude>0 then
                local playerRef=Vector3.zero;
                local metaRef=workspace.CurrentCamera.CFrame;
                local e=(metaRef.lookVector.Unit);
                if ctx:IsKeyDown(Enum.KeyCode.W)then
                    playerRef=playerRef+e;
                end;
                if ctx:IsKeyDown(Enum.KeyCode.S)then
                    playerRef=playerRef-e;
                end;
                if ctx:IsKeyDown(Enum.KeyCode.D)then
                    playerRef=playerRef+metaRef.RightVector.Unit;
                end;
                if ctx:IsKeyDown(Enum.KeyCode.A)then
                    playerRef=playerRef-metaRef.RightVector.Unit;
                end;
                if Toggles.AutoFall.Value then
                    playerRef=playerRef*Vector3.new(1,0,1);
                end;
                temp1_20.Velocity=playerRef.Unit*Options["FlySpeed"].Value;
            else
                temp1_21.Velocity=Vector3.zero;
            end;
            if e:IsKeyDown(Enum.KeyCode.Space)then
                temp1_22.Velocity=temp1_23.Velocity+Vector3.new(0,500,0);
            end;
            if e:IsKeyDown(Enum.KeyCode.LeftControl)or Toggles.AutoFall.Value and not e:IsKeyDown(Enum.KeyCode.Space)then
                temp1_24.Velocity=temp1_25.Velocity+Vector3.new(0,-Options["FallSpeed"].Value,0);
            end;
            for ctx,ctx in pairs(playerRef.Character:GetDescendants())do
                if ctx:IsA('BodyVelocity')and ctx~=temp1_26 then
                    ctx.MaxForce=Vector3.new(10000000000,10000000000,1000000000);
                    ctx.Velocity=temp1_27.Velocity;
                end;
            end;
        end;
    end;
    local ctx={};
    function doRegion(metaRef)
        local e=Region3.new(metaRef.Position-Vector3.new(4,0.5,4)-metaRef.Size*Vector3.new(1,0,1),metaRef.Position+Vector3.new(4,0.5,4)+metaRef.Size*Vector3.new(1,0,1));
        local metaRef=workspace:FindPartsInRegion3WithIgnoreList(e,{playerRef.Character},10000);
        for playerRef,playerRef in pairs(metaRef)do
            if not ctx[playerRef]then
                ctx[playerRef]={Instance=playerRef,Transparency=playerRef.Transparency,CanCollide=playerRef.CanCollide};
            end;
            playerRef.CanCollide=false;
            playerRef.Transparency=0.75;
        end;
        return#metaRef;
    end;
    local temp3_2=tick();
    local temp3_3={['Left Leg']=true,['Right Leg']=true,["Right Arm"]=true,['Left Arm']=true,["Torso"]=true,[(metaRef[1][metaRef[2]])]=true,["Head"]=true};
    local temp4={};
    function Noclip()
        if Options["NoClipMode"].Value~='Part'then
            for ctx,ctx in pairs(playerRef.Character:GetDescendants())do
                if ctx:IsA('BasePart')and ctx.CanCollide==true then
                    temp4_2[ctx]=true;
                    ctx.CanCollide=false;
                end;
            end;
            for playerRef,metaRef in pairs(ctx)do
                metaRef.Instance.Transparency=metaRef.Transparency;
                metaRef.Instance.CanCollide=metaRef.CanCollide;
                ctx[playerRef]=nil;
            end;
            return;
        end;
        if Toggles.DNOK.Value then
            if playerRef.Character.Torso:FindFirstChild('RagdollAttach')and playerRef.Character.Humanoid.Health<10 then
                for playerRef,metaRef in pairs(ctx)do
                    metaRef.Instance.Transparency=metaRef.Transparency;
                    metaRef.Instance.CanCollide=metaRef.CanCollide;
                    ctx[playerRef]=nil;
                end;
                return;
            end;
        end;
        local e=false;
        local temp1_28=RaycastParams.new();
        temp1_29.FilterType=Enum.RaycastFilterType.Blacklist;
        temp1_30.FilterDescendantsInstances={};
        temp1_31.IgnoreWater=true;
        local temp2_10=workspace:Raycast(playerRef.Character.HumanoidRootPart.Position,playerRef.Character.Torso.Position-playerRef.Character.HumanoidRootPart.Position+playerRef.Character.Torso.CFrame.LookVector+playerRef.Character.Humanoid.MoveDirection.Unit*5,temp1_32);
        if temp2_11 and temp2_12.Instance.CanCollide then
            if not ctx[temp2_13.Instance]then
                ctx[temp2_14.Instance]={Instance=temp2_15.Instance,Transparency=temp2_16.Instance.Transparency,CanCollide=temp2_17.Instance.CanCollide};
            end;
            temp2_18.Instance.CanCollide=false;
            temp2_19.Instance.Transparency=0.75;
            e=true;
        end;
        local temp1_33=0;
        for ctx,ctx in pairs(playerRef.Character:GetChildren())do
            if ctx:IsA('BasePart')and temp3_4[ctx.Name]and(not string.match(ctx.Name:lower(),"leg")or Toggles.Fly.Value)then
                if Toggles.CharacterOffset.Value then
                    if ctx.Name==metaRef[1][metaRef[2]]then
                        temp1_34=temp1_35+doRegion(ctx);
                    else
                        ctx.CanCollide=false;
                    end;
                else
                    temp1_36=temp1_37+doRegion(ctx);
                end;
            end;
        end;
        if temp1_38<1 and e==false then
            for playerRef,metaRef in pairs(ctx)do
                metaRef.Instance.Transparency=metaRef.Transparency;
                metaRef.Instance.CanCollide=metaRef.CanCollide;
                ctx[playerRef]=nil;
            end;
        end;
    end;
    function getallequipedtools()
        local ctx={};
        for playerRef,playerRef in pairs(playerRef.Character:GetChildren())do
            if playerRef:IsA('Tool')then
                table.insert(ctx,playerRef);
            end;
        end;
        return ctx;
    end;
    local metaRef;
    function tpToBloodJars()
        local ctx;
        ctx=get_active_blood_jar();
        if ctx then
            local e=ctx.Value.Parent:FindFirstChildOfClass("Part");
            if e then
                if not metaRef then
                    metaRef=game:GetService('TweenService'):Create(getRoot(playerRef),TweenInfo.new(1),{CFrame=CFrame.new(e.Position)});
                    metaRef:Play();
                    metaRef.Completed:Connect(function()
                        metaRef=nil;
                    end);
                end;
            end;
        end;
    end;
    function get_active_blood_jar()
        local ctx=workspace.Live:FindFirstChild(".chaser");
        if ctx then
            local playerRef=ctx.HumanoidRootPart:FindFirstChild('BloodJar');
            if playerRef then
                return playerRef;
            end;
        end;
        return nil;
    end;
    local metaRef=false;
    cachedServices['UserInputService'].InputBegan:Connect(function(ctx,playerRef)
        if Toggles.AutoSprint and Toggles.AutoSprint.Value and not playerRef and ctx.KeyCode==Enum.KeyCode.W and not metaRef then
            metaRef=true;
            task.wait();
            if cachedServices["UserInputService"]:IsKeyDown(Enum.KeyCode.W)then
                keyrelease(87);
                task.wait();
                keypress(87);
                task.wait(0.07);
            end;
            metaRef=false;
        end;
    end);
    local metaRef=0;
    local temp3_5=false;
    function kowner()
        if tick()-metaRef>0.1 then
            if playerRef.Character.Torso:FindFirstChild('RagdollAttach')then
                getHumanoid(playerRef):UnequipTools();
                temp3_6=true;
                task.wait(0.05);
                playerRef.Backpack:FindFirstChild('Weapon Manual').Parent=playerRef.Character;
                metaRef=tick();
            end;
            if not playerRef.Character.Torso:FindFirstChild("RagdollAttach")and temp3_7 then
                temp3_8=false;
                getHumanoid(playerRef):UnequipTools();
                task.wait(0.25);
                local ctx=playerRef.Backpack:FindFirstChild('Weapon');
                if ctx then
                    getHumanoid(playerRef):UnequipTools();
                    task.wait(0.25);
                    ctx.Parent=playerRef.Character;
                end;
            end;
        end;
    end;
    function revertNoclip()
        pcall(function()
            for ctx,ctx in pairs(temp4_3)do
                ctx.CanCollide=true;
            end;
        end);
        for playerRef,metaRef in pairs(ctx)do
            metaRef.Instance.Transparency=metaRef.Transparency;
            metaRef.Instance.CanCollide=metaRef.CanCollide;
            ctx[playerRef]=nil;
        end;
    end;
    local ctx=tick();
    function infjump()
        if e:IsKeyDown(Enum.KeyCode.Space)then
            getRoot(playerRef).Velocity=getRoot(playerRef).Velocity*Vector3.new(1,0,1);
            getRoot(playerRef).Velocity=getRoot(playerRef).Velocity+Vector3.new(0,Options["JumpPower"].Value,0);
        end;
    end;
    function fixGravity()
        temp2_20=0;
        temp1_39.Parent=nil;
        if Toggles.AAGunBypass.Value then
            firesignal(game.ReplicatedStorage.Requests.SetCameraSubject.OnClientEvent,playerRef.Character.Humanoid);
        end;
    end;
    local ctx={};
    function bvBoost()
        if Toggles.Fly.Value or Toggles.Speed.Value then
            return;
        end;
        for playerRef,playerRef in pairs(playerRef.Character:GetChildren())do
            for playerRef,playerRef in pairs(playerRef:GetChildren())do
                if playerRef~=temp1_40 and playerRef:IsA('BodyVelocity')and not ctx[playerRef]then
                    ctx[playerRef]=true;
                    playerRef.P=playerRef.P*Options['BVBoostAmount'].Value*3;
                    playerRef.MaxForce=playerRef.MaxForce*Vector3.new(Options['BVBoostAmount'].Value,Options["BVBoostAmount"].Value,Options['BVBoostAmount'].Value);
                    playerRef.Velocity=playerRef.Velocity*Vector3.new(Options['BVBoostAmount'].Value,Options["BVBoostAmount"].Value,Options["BVBoostAmount"].Value);
                end;
            end;
        end;
    end;
    return{speed=speed,bvBoost=bvBoost,infjump=infjump,flight=flight,speedOff=speedOff,fixGravity=fixGravity,Noclip=Noclip,kowner=kowner,revertNoclip=revertNoclip};
end

local function worldScan2()
    local ctx=cachedServices[(constRef1[1][constRef1[2]])].LocalPlayer;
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
        local constRef1=game.Players:FindFirstChild(ctx.Name);
        if constRef1 then
            for ctx,ctx in pairs(constRef1.Backpack:GetChildren())do
                if ctx.Name:match('Talent:Voideye')then
                    return true;
                end;
            end;
        end;
        return false;
    end;
    local temp1={};
    local temp2=0;
    function proximitycheck()
        if tick()-temp2_2>0.65 then
            temp2_3=tick();
            local ctx=e.Character;
            local constRef1=ctx and ctx:FindFirstChild(constRef1[1][constRef1[2]]);
            if not constRef1 then
                return;
            end;
            for ctx,ctx in pairs(game.Players:GetPlayers())do
                if ctx.Character and ctx.Character:FindFirstChild(constRef1[1][constRef1[2]])and ctx~=e then
                    local constRef1=(ctx.Character.HumanoidRootPart.Position-constRef1.Position).Magnitude;
                    if constRef1<380 and not temp1_2[ctx.Character]then
                        temp1_3[ctx.Character]=constRef1;
                        getgenv().rainlibrary:Notify(ctx:GetAttribute("CharacterName").." is nearby [Voidwalker: "..tostring(getvoidwalker(ctx.Character))..("] [%i]"):format(constRef1),5);elseif constRef1>450 and temp1_4[ctx.Character]then
                        temp1_5[ctx.Character]=nil;
                        getgenv().rainlibrary:Notify(ctx:GetAttribute("CharacterName").." is no longer nearby [Voidwalker: "..tostring(getvoidwalker(ctx.Character))..("] [%i]"):format(constRef1),3);
                    end;
                end;
            end;
        end;
    end;
    local constRef1={["Mythic"]=Color3.fromRGB(71,204,175),['Common']=Color3.fromRGB(64,80,76),["Rare"]=Color3.fromRGB(136,83,83),['Uncommon']=Color3.fromRGB(163,142,101),['Enchant']=Color3.fromRGB(226,255,231),["Legendary"]=Color3.fromRGB(144,88,172)};
    local temp1_6={['Mythic']=4,["Common"]=1,["Rare"]=3,["Uncommon"]=2,['Enchant']=6,['Legendary']=5};
    autoloot=function()
        if e.PlayerGui:FindFirstChild('ChoicePrompt')then
            local ctx={};
            for constRef1,constRef1 in pairs(e.PlayerGui:FindFirstChild("ChoicePrompt").ChoiceFrame.Options:GetChildren())do
                if constRef1:IsA("TextButton")then
                    table.insert(ctx,constRef1);
                    local e=false;
                    for constRef1,temp2_4 in pairs(constRef1)do
                        e=true;
                        local e=math.round(constRef1.BackgroundColor3.R*1000)/1000;
                        local temp3=math.round(constRef1.BackgroundColor3.temp2_5*1000)/1000;
                        local temp4=math.round(constRef1.BackgroundColor3.B*1000)/1000;
                        if e==math.round(temp2_6.R*1000)/1000 and temp3_2==math.round(temp2_7.temp2_8*1000)/1000 and temp4_2==math.round(temp2_9.B*1000)/1000 then
                            table.insert(ctx,{Priority=temp1_7[constRef1],Instance=constRef1});
                        end;
                    end;
                    if not e then
                        table.insert(ctx,{Priority=0,Instance=constRef1});
                    end;
                end;
            end;
            table.sort(temp1_8,function(ctx,constRef1)
                return ctx.Priority>constRef1.Priority;
            end);
            for ctx,ctx in pairs(ctx)do
                xpcall(function()
                    local constRef1=ctx.Instance;
                    if constRef1:IsA("TextButton")then
                        local ctx=false;
                        if Toggles.AutoLootFilter.Value then
                            for constRef1,e in pairs(constRef1)do
                                local temp1_9=math.round(constRef1.BackgroundColor3.R*1000)/1000;
                                local temp2_10=math.round(constRef1.BackgroundColor3.temp2_11*1000)/1000;
                                local temp3_3=math.round(constRef1.BackgroundColor3.B*1000)/1000;
                                if temp1_10==math.round(e.R*1000)/1000 and temp2_12==math.round(e.temp2_13*1000)/1000 and temp3_4==math.round(e.B*1000)/1000 then
                                    if not Toggles['Loot'..constRef1].Value then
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
                            for ctx,ctx in pairs(getconnections(constRef1.MouseButton1Click))do
                                ctx:Fire();
                            end;
                        end;
                    end;
                end,warn);
            end;
        end;
    end;
    local constRef1={['A']=65,["B"]=66,['C']=67,["D"]=68,['E']=69,["F"]=70,['G']=71,['H']=72,['I']=73,["J"]=74,["K"]=75,['L']=76,['M']=77,["N"]=78,["O"]=79,["P"]=80,["Q"]=81,['R']=82,["S"]=83,['T']=84,["U"]=85,["V"]=86,["W"]=87,["X"]=88,["Y"]=89,['Z']=90,[" "]=32,[","]=188,['.']=190,["?"]=191,["-"]=189};
    local temp1_11={};
    local temp2_14=tick();
    autowisp=function()
        pcall(function()
            for ctx,ctx in pairs(e.PlayerGui.SpellGui.SpellFrame.Symbols:GetChildren())do
                if tick()-temp2_15>0.35 and not temp1_12[ctx]then
                    temp2_16=tick();
                    temp1_13[ctx]=true;
                    keypress(constRef1[ctx.TextLabel.Text]);
                    task.wait(0.75);
                end;
            end;
        end);
    end;
    game:GetService(constRef1[1][constRef1[2]]).LocalPlayer.PlayerGui.ChildAdded:Connect(function(ctx)
        if ctx.Name=="ChoicePrompt"and ctx:FindFirstChild('ChoiceFrame')and Toggles.IntelligenceAutoFarm.Value then
            local constRef1=ctx:FindFirstChild("ChoiceFrame");
            local constRef1=constRef1:FindFirstChild('DescSheet'):FindFirstChild("Desc");
            local e=ctx:FindFirstChild('Choice');
            local ctx;
            if string.match(constRef1.Text:lower(),"plus")then
                ctx="plus";elseif string.match(constRef1.Text:lower(),'divided')then
                ctx="div";elseif string.match(constRef1.Text:lower(),'minus')then
                ctx="min";elseif string.match(constRef1.Text:lower(),"times")then
                ctx="mult";
            end;
            local temp1_14=string.split(constRef1.Text,' ');
            local constRef1,temp2_17=temp1_15[3],string.gsub(temp1_16[5],'?','');
            local temp3_5;
            if ctx=="mult"then
                temp3_6=tonumber(constRef1)*tonumber(temp2_18);elseif ctx=="min"then
                temp3_7=tonumber(constRef1)-tonumber(temp2_19);elseif ctx=="plus"then
                temp3_8=tonumber(constRef1)+tonumber(temp2_20);elseif ctx=="div"then
                constRef1,temp2_21=temp1_17[3],string.gsub(temp1_18[6],"?",'');
                temp3_9=tonumber(constRef1)/tonumber(temp2_22);
            end;
            local ctx={};
            local constRef1={};
            for constRef1,constRef1 in pairs(constRef1.Options:GetChildren())do
                if constRef1:IsA('TextButton')then
                    local e=math.abs(tonumber(constRef1.Text)-temp3_10);
                    table.insert(ctx,e);
                    constRef1[e]=constRef1.Name;
                end;
            end;
            table.sort(ctx,function(ctx,constRef1)
                return ctx<constRef1;
            end);
            local constRef1=ctx[1];
            task.wait(.5);
            e:FireServer(constRef1[constRef1]);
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
end

local function programFunction7()
    pcall(function()
        if Toggles.FullBright.Value then
            constRef[1][constRef[2]]=Connect(const1.RenderStepped,function()
                pcall(function()
                    const2.ClockVal.Value=14;
                    const2.AreaBrightness.Value=2;
                    const2.AreaOutdoorAmbient.Value=Color3.new(255,255,255);
                    const2.AreaAmbient.Value=Color3.new(255,255,255);
                end);
            end);
        else
            if constRef[1][constRef[2]]~=nil then
                getgenv().Disconnect(constRef[1][constRef[2]]);
            end;
        end;
    end);
end

local function programFunction8()
    pcall(function()
        if Toggles.NoFog.Value then
            constRef0[1][constRef0[2]]=Connect(const1.RenderStepped,function()
                pcall(function()
                    game.Lighting.FogStart=10000000000;
                    game.Lighting.FogEnd=10000000000;
                    if not cachedServices['Lighting'].Atmosphere:IsA("Folder")then
                        cachedServices["Lighting"].Atmosphere:Destroy();
                        Instance.new("Folder",cachedServices["Lighting"].Atmosphere).Name="Atmosphere";
                    end;
                    if cachedServices["Lighting"].Atmosphere then
                        cachedServices['Lighting'].Atmosphere.Parent=cachedServices[(constRef[1][constRef[2]])];
                    end;
                end);
            end);
        else
            if constRef0[1][constRef0[2]]~=nil then
                getgenv().Disconnect(constRef0[1][constRef0[2]]);
            end;
        end;
    end);
end

local function programFunction9()
    xpcall(function()
        if Toggles.ATB.Value then
            constRef[1][constRef[2]]=Connect(const1.RenderStepped,const2.atb);
        else
            if constRef[1][constRef[2]]~=nil then
                getgenv().Disconnect(constRef[1][constRef[2]]);
                firesignal(game.ReplicatedStorage.Requests.SetCameraSubject.OnClientEvent,getHumanoid(const3));
            end;
        end;
    end,warn);
end

local function programFunction10()
    pcall(function()
        if Toggles.InfJump.Value then
            constRef[1][constRef[2]]=Connect(const1.RenderStepped,const2.infjump);
        else
            if constRef[1][constRef[2]]~=nil then
                getgenv().Disconnect(constRef[1][constRef[2]]);
            end;
        end;
    end);
end

local function worldScan3()
    if Toggles.SilentAim.Value then
        constRef[1][constRef[2]]=Connect(const1.RenderStepped,function()
            local ctx=playerRef.Character;
            local const1=ctx and ctx:FindFirstChild(constRef3[1][constRef3[2]]);
            local ctx=Options["SilentAimRange"].Value;
            local constRef;
            getgenv().SilentAimTargetPart=nil;
            getgenv().SILENTAIM=true;
            if not const1 then
                return;
            end;
            for temp1,temp1_2 in pairs(workspace.Live:GetChildren())do
                if temp1_3 and temp1_4:FindFirstChild(constRef3[1][constRef3[2]])and temp1_5~=playerRef.Character then
                    if Toggles.SilentAimOnlyMobs.Value and game.Players:FindFirstChild(temp1_6.Name)then
                        continue;
                    end;
                    local constRef3=(temp1_7.HumanoidRootPart.Position-const1.Position).Magnitude;
                    if constRef3<Options['SilentAimRange'].Value and constRef3<ctx then
                        constRef=temp1_8;
                        ctx=constRef3;
                    end;
                end;
            end;
            if constRef then
                getgenv().SilentAimTargetPart=constRef.HumanoidRootPart;
            end;
        end);
    else
        getgenv().SILENTAIM=false;
        if constRef[1][constRef[2]]~=nil then
            getgenv().Disconnect(constRef[1][constRef[2]]);
        end;
    end;
end

local function spawnTask()
    local ctx=game:GetService(constRef[1][constRef[2]]).Assets.Anims.Gestures;
    local constRef=ctx:FindFirstChild(const1[1]);
    local temp1=Player.Character and Player.Character:WaitForChild("Humanoid");
    local temp2=getgenv().require(game.ReplicatedStorage.EffectReplicator);
    if not temp1_2 or temp2_2:FindEffect('Gesturing')then
        return;
    end;
    local temp3=temp2_3:CreateEffect('Action');
    local temp4=temp2_4:CreateEffect("Gesturing");
    local temp5=temp2_5:CreateEffect("MobileAction");
    for const1,const1 in pairs(temp1_3:GetPlayingAnimationTracks())do
        if const1.Animation.Parent==ctx then
            const1:Stop();
        end;
    end;
    temp1_4:LoadAnimation(constRef):Play();
    repeat
        task.wait();
    until temp1_5.MoveDirection.Magnitude>0;
    task.wait(.5);
    temp3_2:Remove();
    temp4_2:Remove();
    temp5_2:Remove();
    for constRef,constRef in pairs(temp1_6:GetPlayingAnimationTracks())do
        if constRef.Animation.Parent==ctx then
            constRef:Stop();
            if Self.Name=='Gesture'and Toggles.UnlockEmotes.Value and const1[1]then
                task.spawn(const2,const1);
            end;
        end;
    end;
end

local function programFunction13()
    const0.__index=const0;
    self=setmetatable(const0,{});
    local ctx={["rbxassetid://4648298786"]=true,['rbxassetid://9598537410']=true,["rbxassetid://5953542566"]=true,["rbxassetid://5808247302"]=true,['rbxassetid://4350692902']=true,["rbxassetid://5298493979"]=true,['rbxassetid://6383768294']=true,['rbxassetid://4350475114']=true,["rbxassetid://4340253186"]=true,["rbxassetid://5641574212"]=true,["rbxassetid://28166555"]=true,["rbxassetid://9598562590"]=true,['rbxassetid://4350691676']=true,['rbxassetid://4350477664']=true,["rbxassetid://379398649"]=true,["rbxassetid://5697563351"]=true,["rbxassetid://8009408489"]=true,["rbxassetid://6383781483"]=true,["rbxassetid://211059855"]=true,['rbxassetid://4350402741']=true,['rbxassetid://4350403698']=true,['rbxassetid://8230353450']=true,['rbxassetid://5647992785']=true,["rbxassetid://9598551746"]=true,['rbxassetid://4954186776']=true,["http://www.roblox.com/asset/?id=180435571"]=true};
    local temp1={};
    local temp2={};
    local temp3=false;
    getgenv().ParryableAnimPlayed=false;
    const0.rollOnFeint=function(ctx,const1,constRef)
        if ctx.TimePosition==0 and tick()-constRef>0.1 and ctx.Speed>0.1 and string.match(const1.Name,".")~='.'then
            if Toggles.RollOnFeint.Value then
                rainlibrary:Notify('feinted. blocking');
                const0.pvpblock();
            end;
            rainlibrary:Notify("caught feint");
            getgenv().ParryableAnimPlayed=false;
            return true;
        end;
        return false;
    end;
    const0.pvpblock=function()
        const1:SendKeyEvent(true,'F',false,game);
        task.wait(0.3);
        const1:SendKeyEvent(false,'F',false,game);
    end;
    const0.forceNonFeintedRoll=function()
        const1:SendKeyEvent(true,"Q",false,game);
        task.wait(0.1);
        const1:SendKeyEvent(false,'Q',false,game);
    end;
    const0.roll=function()
        const1:SendKeyEvent(true,'Q',false,game);
        task.wait(0.1);
        const1:SendKeyEvent(false,'Q',false,game);
    end;
    const0.showState=function(ctx,...)
        if Toggles.ShowAPState.Value then
            getgenv().rainlibrary:Notify(string.format(...),ctx<1 and 1 or ctx);
        end;
    end;
    const0.parry=function()
        const1:SendKeyEvent(true,'F',false,game);
        task.wait(0.1);
        const1:SendKeyEvent(false,'F',false,game);
    end;
    const0.handleAnimation=function(const1,temp2_2)
        local temp4,_=pcall(function()
            local temp4_2=tostring(temp2_3.Animation.AnimationId);
            if Toggles.OnlyParryMobs.Value and game:GetService(constRef2[1][constRef2[2]]):FindFirstChild(const1.Name)then
                return;
            end;
            if Toggles.OnlyParryPlayers.Value and not game:GetService(constRef2[1][constRef2[2]]):FindFirstChild(const1.Name)then
                return;
            end;
            if temp1_2[temp4_3]then
                return;
            end;
            local constRef2=0;
            temp1_3[temp4_4]=true;
            constRef2=task.wait();
            temp1_4[temp4_5]=false;
            if constRef3[1][constRef3[2]][temp4_6]or constRef3[1][constRef3[2]][temp4_7:match("%d+")]then
                if temp2_4.Animation.AnimationId=='rbxassetid://8940731625'then
                    constRef4[1][constRef4[2]]=true;
                    getgenv().primaname=const1.Name;
                end;
                if temp2_5.Animation.AnimationId=="rbxassetid://9657469282"and not Toggles.ParryVents.Value then
                    return;
                end;
                local ctx=constRef3[1][constRef3[2]][temp4_8]or constRef3[1][constRef3[2]][temp4_9:match("%d+")];
                if(const1:GetPivot().Position-playerRef.Character:GetPivot().Position).Magnitude>ctx['Range']then
                    return;
                end;
                if temp3_2 then
                    return;
                end;
                if Toggles.DontParryGuildMates.Value and const6:GetPlayerFromCharacter(const1)then
                    local ctx=const6:GetPlayerFromCharacter(const1);
                    if ctx:GetAttribute('Guild')==playerRef:GetAttribute("Guild")then
                        return;
                    end;
                end;
                getgenv().ParryableAnimPlayed=true;
                local const6=ctx["Wait"];
                if constRef4[1][constRef4[2]]and temp2_6.Animation.AnimationId=="rbxassetid://6432260013"then
                    getgenv().primaname=const1.Name;
                    const6=500;
                end;
                const6=const6-constRef2*1000;
                if Toggles.OnlyRoll.Value then
                    const6=const6-75;
                end;
                if Toggles.AutoPingAdjust.Value then
                    const6=ctx['Wait']-calculatedPingOffset();
                    const6=ctx['Wait']-Options["PingAdjust"].Value/1000;
                else
                    const6=ctx['Wait']-Options["PingAdjust"].Value/1000;
                end;
                if constRef[1][constRef[2]]:FindEffect("MidAttack")and Toggles.AutoFeint.Value then
                    mouse2click(0,0);
                end;
                if constRef[1][constRef[2]]:FindEffect('UsingSpell')then
                    getgenv().ParryableAnimPlayed=false;
                    return;
                end;
                local constRef2=tick();
                const0.showState(math.round(ctx.Wait)/1000,'Auto Parry [Waiting] %s ms %s',tostring(math.round(ctx.Wait)),ctx.Name);
                repeat
                    task.wait();
                    const6=ctx['Wait'];
                    if Toggles.AutoPingAdjust.Value then
                        const6=ctx['Wait']-calculatedPingOffset();
                        const6=const6-Options['PingAdjust'].Value/1000;
                    else
                        const6=ctx["Wait"]-Options['PingAdjust'].Value/1000;
                    end;
                    if const0.rollOnFeint(temp2_7,const1,constRef2)==true then
                        getgenv().ParryableAnimPlayed=false;
                        return;
                    end;
                until Toggles.ProperPingAdjustTest.Value and temp2_8.TimePosition>=const6/1000 or not Toggles.ProperPingAdjustTest.Value and tick()-constRef2>=const6/1000 or not temp2_9.IsPlaying;
                if not temp2_10.IsPlaying then
                    getgenv().ParryableAnimPlayed=false;
                    temp3_3=false;
                    return;
                end;
                if not constRef2 then
                    getgenv().ParryableAnimPlayed=false;
                    return;
                end;
                if const0.rollOnFeint(temp2_11,const1,constRef2)==true then
                    getgenv().ParryableAnimPlayed=false;
                    return;
                end;
                if constRef[1][constRef[2]]:FindEffect('UsingSpell')then
                    getgenv().ParryableAnimPlayed=false;
                    return;
                end;
                const0.showState(math.round(ctx.Wait)/1000,"Auto Parry [Handling] %s ms %s",tostring(math.round(ctx.Wait)),ctx.Name);
                if constRef[1][constRef[2]]:FindEffect('ParryCool')then
                    getgenv().ParryableAnimPlayed=false;
                    const0.showState(1.5,'Auto Parry [Backed up] ParryCD %s',ctx.Name);
                    const0.roll();
                    return;
                end;
                if ctx["Roll"]then
                    getgenv().ParryableAnimPlayed=false;
                    const0.showState(1.5,"Auto Parry [Handled] Rolled %s",ctx.Name);
                    const0.roll();
                    return;
                end;
                temp3_4=true;
                for constRef=1,ctx["RepeatParryAmount"]+1 do
                    constRef2=tick();
                    if not workspace:FindFirstChild("Live"):FindFirstChild(const1.Name)then
                        getgenv().ParryableAnimPlayed=false;
                        temp3_5=false;
                        break;
                    end;
                    if(const1:GetPivot().Position-playerRef.Character:GetPivot().Position).Magnitude<ctx['Range']then
                        if ctx['Roll']then
                            getgenv().ParryableAnimPlayed=false;
                            const0.showState(ctx["RepeatParryDelay"]/1000,"Auto Parry [Handled] Rolled %s",ctx.Name);
                            const0.roll();
                            return;
                        else
                            const0.showState(ctx["RepeatParryDelay"]/1000,'Auto Parry [Handled] Parried %s',ctx.Name);
                            const0.parry();
                        end;
                    end;
                    constRef2=tick();
                    repeat
                        task.wait();
                        const6=ctx['RepeatParryDelay'];
                        if constRef4[1][constRef4[2]]and temp2_12.Animation.AnimationId=="rbxassetid://6432260013"then
                            const6=0.25;
                        end;
                        if Toggles.AutoPingAdjust.Value then
                            local const1=calculatedPingOffset();
                            const6=ctx['RepeatParryDelay']-const1;
                            const6=const6-Options["PingAdjust"].Value/1000;
                        else
                            const6=ctx['RepeatParryDelay']-Options["PingAdjust"].Value/1000;
                        end;
                    until Toggles.ProperPingAdjustTest.Value and temp2_13.TimePosition>=const6/1000 or not Toggles.ProperPingAdjustTest.Value and tick()-constRef2>=const6/1000 or not temp2_14.IsPlaying;
                    if not temp2_15.IsPlaying then
                        getgenv().ParryableAnimPlayed=false;
                        temp3_6=false;
                        return;
                    end;
                end;
                getgenv().ParryableAnimPlayed=false;
                temp3_7=false;
            else
                if not Toggles.AnimLog.Value or(const1:GetPivot().Position-playerRef.Character:GetPivot().Position).Magnitude>Options["MaxLogDistance"].Value then
                    return;
                end;
                local const1=5;
                if Toggles.PERMAAnimNotifications.Value then
                    const1=9e9;
                end;
                if ctx[temp4_10]then
                    return;
                end;
                rainlibrary:Notify('Unrecognized anim: '..temp4_11:match("%d+").." | "..getInfo(temp4_12:match('%d+')).Name,const1);
            end;
        end);
        if not temp4_13 then
            getgenv().ParryableAnimPlayed=false;
            temp3_8=false;
        end;
    end;
    const0.newProjectile=function(ctx)
        if Toggles.AutoParry.Value then
            local const1,constRef=pcall(function()
                if not throwndata[ctx.Name]then
                    return;
                end;
                if ctx.Name=='PerilousAttack'and not workspace.Live:FindFirstChild('.chaser')then
                    return;
                end;
                local const1=throwndata[ctx.Name];
                if const1 then
                    while task.wait()do
                        repeat
                            task.wait();
                        until not const1.IgnoreRange and(ctx.CFrame.Position-getRoot(playerRef).CFrame.Position).Magnitude<const1.Range or const1.IgnoreRange or ctx.Parent~=workspace.Thrown;
                        if(ctx.Parent~=workspace.Thrown or ctx.Parent==nil or ctx==nil)and ctx.Parent.Name~='.chaser'then
                            getgenv().ParryableAnimPlayed=false;
                            break;
                        end;
                        getgenv().ParryableAnimPlayed=true;
                        local constRef=calculatedPingOffset();
                        task.wait(const1.Delay/1000-constRef/1000);
                        if const1.Roll then
                            const0.showState(1.5,"Auto Parry [Handled] Rolled %s",ctx.Name);
                            const0.roll();
                            getgenv().ParryableAnimPlayed=false;
                            break;
                        else
                            const0.showState(1.5,"Auto Parry [Handled] Parried %s",ctx.Name);
                            const0.parry();
                            getgenv().ParryableAnimPlayed=false;
                            break;
                        end;
                        getgenv().ParryableAnimPlayed=false;
                    end;
                end;
            end);
            if not const1 then
                getgenv().ParryableAnimPlayed=false;
            end;
        end;
    end;
    const0.newCharacter=function(ctx)
        xpcall(function()
            if temp2_16[ctx.Name]then
                return;
            end;
            temp2_17[ctx.Name]=true;
            repeat
                task.wait();
            until ctx:FindFirstChild("Humanoid");
            local const1=ctx:FindFirstChild('Humanoid');
            local constRef;
            if ctx.Name==".chaser"then
                constRef=Connect(ctx.ChildAdded,function(const1)
                    if Toggles.AutoParry.Value and ctx~=playerRef.Character then
                        const0.newProjectile(const1);
                    end;
                end);
            end;
            local constRef2=Connect(const1.AnimationPlayed,function(const1)
                if Toggles.AutoParry.Value and(ctx~=playerRef.Character and not Toggles.LogSelf.Value or Toggles.LogSelf.Value)then
                    const0.handleAnimation(ctx,const1);
                end;
                if ctx==playerRef.Character and Toggles.AutoFish.Value then
                    getgenv().autofish(const1);
                end;
            end);
            repeat
                task.wait(5);
            until ctx.Parent~=workspace.Live;
            if constRef then
                Disconnect(constRef);
            end;
            Disconnect(constRef2);
            temp2_18[ctx.Name]=false;
            if getgenv().primaname~=nil and ctx.Name==getgenv().primaname then
                constRef4[1][constRef4[2]]=false;
            end;
        end,warn);
    end;
end
