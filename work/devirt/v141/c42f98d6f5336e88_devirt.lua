local function programFunction1()
    while const0.Parent~=nil do
        task.wait();
        if#const11>0 then
            local ctx=const11(function()
                local ctx=const11[1];
                local const11=ctx[1];
                local value2=ctx[2];
                const3(const0,1,{Position=UDim2.new(0.5,-100.0,0.03,0)});
                task.wait(1);
                for ctx=1,#const11 do
                    local const11=string.sub(const11,1,ctx);
                    const0.Text.Text=const11;
                    task.wait(0.01);
                end;
                task.wait(value2_2);
                const3(const0,0.5,{Position=UDim2.new(0.5,-100.0,0,-150.0)});
                task.wait(0.5);
                const0.Text.Text="";
                table.remove(const11,1);
            end);
            if not ctx then
                table.remove(const11,1);
            end;
        end;
    end;
end

local function programFunction2()
    while const0.Parent~=nil do
        task.wait();
        if#const1>0 then
            local ctx=_(function()
                local ctx=const1[1];
                local temp1=const3('Frame',{Name="Message"..math.random(0,9)..math.random(0,9)..math.random(0,9),Parent=const0,ZIndex=31,Position=UDim2.new(1,50,1,-150.0),Size=UDim2.new(0,200,0,100),BackgroundColor3=const4.colors.title});
                local const0=const3('UICorner',{Parent=temp1_2,CornerRadius=UDim.new(0,10)});
                local const0=const3('Frame',{Name="Border",Parent=temp1_3,ZIndex=30,BackgroundColor3=const4.colors.titleBorder,Size=UDim2.new(1,2,1,2),Position=UDim2.new(0,-1.0,0,-1.0)});
                local temp2=const3("UICorner",{Parent=const0,CornerRadius=UDim.new(0,10)});
                local const0=const3('TextLabel',{Name='Text',Parent=temp1_4,ZIndex=32,BackgroundTransparency=1,Position=UDim2.new(0,5,0,5),Size=UDim2.new(0,170,0,100),FontFace=const4.fonts.text,Text=ctx,TextColor3=const4.colors.titleText,TextSize=15,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Top});
                local ctx=const3("ImageButton",{Name='Button',Parent=temp1_5,ZIndex=32,BackgroundTransparency=1,Position=UDim2.new(0,180,0,5),Size=UDim2.new(0,15,0,15),Image=const4.images.x,ImageColor3=const4.colors.fill,AutoButtonColor=false,ScaleType=Enum.ScaleType.Fit});
                local const3;
                const3=ctx.MouseButton1Click:Connect(function()
                    _(function()
                        const3:Disconnect();
                        const5(ctx,0.1,{Position=UDim2.new(0,181,0,6),Size=UDim2.new(0,13,0,13)});
                        task.wait(0.1);
                        const5(ctx,0.1,{Position=UDim2.new(0,180,0,5),Size=UDim2.new(0,15,0,15)});
                        table.insert(const6,temp1_6);
                    end);
                end);
                for ctx,ctx in pairs(const7)do
                    const5(ctx,0.4,{Position=UDim2.new(1,-250.0,1,ctx.Position.Y.Offset-125)});
                end;
                const5(temp1_7,0.4,{Position=UDim2.new(1,-250.0,1,temp1_8.Position.Y.Offset)});
                task.wait(0.4);
                table.insert(const7,temp1_9);
                table.remove(const1,1);
            end);
            if not ctx and#const1>0 then
                table.remove(const1,1);
            end;
        end;
        if#const6>0 then
            local ctx=_(function()
                local ctx=const6[1];
                const5(ctx,0.4,{Position=UDim2.new(1,50,1,ctx.Position.Y.Offset)});
                for const1,const1 in pairs(const7)do
                    if const1.Position.Y.Offset<ctx.Position.Y.Offset then
                        const5(const1,0.4,{Position=UDim2.new(1,-250.0,1,const1.Position.Y.Offset+125)});
                    end;
                end;
                task.wait(0.4);
                ctx:Destroy();
                table.remove(const7,table.find(const7,ctx));
                table.remove(const6,1);
            end);
            if not ctx and#const6>0 then
                const6[1]:Destroy();
                table.remove(const6,1);
            end;
        end;
    end;
end

local function programFunction3(ctx)
    local temp1=ctx:gsub(" ",'');
    local temp2=const0("Frame",{Name=temp1_2,Parent=const1,ZIndex=1,Size=UDim2.new(0,500,0,300),Position=const2.config[temp1_3..'Pos']and UDim2.new(0,const2.config[temp1_4.."Pos"][1],0,const2.config[temp1_5.."Pos"][2])or UDim2.new(0.5,-250.0,0.5,-150.0),BackgroundColor3=const3.colors.white,ClipsDescendants=true});
    const4(temp2_2);
    local const4=setmetatable({instance=temp2_3},{__index=function(ctx,ctx)
        if ctx=='visible'then
            return temp2_4.Visible;elseif ctx=='text'then
            return temp2_5.Title.Text.Text;
        end;
    end,__newindex=function(ctx,const26,const22)
        if const26=="visible"then
            temp2_6.Visible=const22;elseif const26=="text"then
            temp2_7.Title.Text.Text=const22;
        else
            rawset(ctx,const26,const22);
        end;
    end});
    const4.Delete=function()
        temp2_8:Destroy();
        const4=nil;
    end;
    local const1=const0("UICorner",{Parent=temp2_9,CornerRadius=UDim.new(0,10)});
    local const1=const0("UIGradient",{Parent=temp2_10,Color=ColorSequence.new({ColorSequenceKeypoint.new(0,const3.colors.frameStart),ColorSequenceKeypoint.new(1,const3.colors.frameEnd)}),Rotation=45});
    local const1=const0('ImageButton',{Name="Title",Parent=temp2_11,ZIndex=3,BackgroundColor3=const3.colors.title,Size=UDim2.new(0,150,0,30),Position=UDim2.new(0,340,0,15),AutoButtonColor=false,ScaleType=Enum.ScaleType.Fit});
    local temp3=const0("UICorner",{Parent=const1,CornerRadius=UDim.new(0,5)});
    local temp3_2=const0('Frame',{Name="Border",Parent=const1,ZIndex=2,BackgroundColor3=const3.colors.titleBorder,Size=UDim2.new(1,2,1,2),Position=UDim2.new(0,-1.0,0,-1.0)});
    local temp4=const0("UICorner",{Parent=temp3_3,CornerRadius=UDim.new(0,5)});
    local temp3_4=const0("TextLabel",{Name='Text',Parent=const1,ZIndex=4,BackgroundTransparency=1,Position=UDim2.new(0,5,0,0),Size=UDim2.new(0,140,0,30),FontFace=const3.fonts.text,Text=ctx,TextColor3=const3.colors.titleText,TextSize=15,TextWrapped=true});
    local ctx=const0('Frame',{Name='Buttons',Parent=temp2_12,ZIndex=20,Position=UDim2.new(0,10,0,10),Size=UDim2.new(0,100,0,45),BackgroundColor3=const3.colors.white});
    local temp3_5=const0('UICorner',{Parent=ctx,CornerRadius=UDim.new(0,10)});
    local temp3_6=const0('UIGradient',{Parent=ctx,Color=ColorSequence.new({ColorSequenceKeypoint.new(0,const3.colors.buttonsStart),ColorSequenceKeypoint.new(1,const3.colors.buttonsEnd)}),Rotation=45});
    local temp3_7=const0("Frame",{Name="Border",Parent=ctx,ZIndex=19,Position=UDim2.new(0,-1.0,0,-1.0),Size=UDim2.new(1,2,1,2),BackgroundColor3=const3.colors.buttonsBorder});
    local temp4_2=const0("UICorner",{Parent=temp3_8,CornerRadius=UDim.new(0,10)});
    local temp3_9=const0("ImageButton",{Name="Button",Parent=ctx,ZIndex=21,Position=UDim2.new(0.5,-12.0,0,10),Size=UDim2.new(0,25,0,25),BackgroundColor3=const3.colors.buttonsButton,AutoButtonColor=false,ScaleType=Enum.ScaleType.Fit});
    local temp4_3=const0("UICorner",{Parent=temp3_10,CornerRadius=UDim.new(1,0)});
    local temp4_4=const0("ImageLabel",{Name="Icon",Parent=temp3_11,ZIndex=22,Position=UDim2.new(0,3,0,3),Size=UDim2.new(0,19,0,19),BackgroundTransparency=1,Image=const3.images.buttonsButton,ImageColor3=const3.colors.buttonsIcon,ScaleType=Enum.ScaleType.Fit});
    local temp4_5=const0('ScrollingFrame',{Name='Inner',Parent=ctx,ZIndex=20,Position=UDim2.new(0,0,0,55),Size=UDim2.new(0,100,0,0),BackgroundTransparency=1,ScrollBarImageTransparency=1,ScrollBarThickness=0,AutomaticCanvasSize=Enum.AutomaticSize.const9,CanvasSize=UDim2.new(0,0,0,0)});
    local temp5=const0("UIListLayout",{Parent=temp4_6,Padding=UDim.new(0,15),HorizontalAlignment=Enum.HorizontalAlignment.Center,FillDirection=Enum.FillDirection.Vertical,SortOrder=Enum.SortOrder.LayoutOrder});
    local temp5_2=const0("Frame",{Name='Tabs',Parent=temp2_13,ZIndex=1,BackgroundTransparency=1,Position=UDim2.new(0,10,0,15),Size=UDim2.new(0,480,0,275)});
    local temp6=const0("ScrollingFrame",{Name='Inner',Parent=temp5_3,ZIndex=1,Position=UDim2.new(0,0,0,45),Size=UDim2.new(0,480,0,230),BackgroundTransparency=1,ScrollBarImageTransparency=1,ScrollBarThickness=0,ScrollingEnabled=false,AutomaticCanvasSize=Enum.AutomaticSize.const9,CanvasSize=UDim2.new(0,0,0,0)});
    local temp7=const0('UIListLayout',{Parent=temp6_2,Padding=UDim.new(0,0),HorizontalAlignment=Enum.HorizontalAlignment.Center,FillDirection=Enum.FillDirection.Vertical,SortOrder=Enum.SortOrder.LayoutOrder});
    local temp6_3=const0('ImageLabel',{Name='TabIcon',Parent=temp5_4,ZIndex=2,BackgroundTransparency=1,Position=UDim2.new(0,105,0,5),Size=UDim2.new(0,25,0,25),ImageColor3=const3.colors.text,ScaleType=Enum.ScaleType.Fit});
    local temp6_4=const0("TextLabel",{Name="TabText",Parent=temp5_5,ZIndex=2,BackgroundTransparency=1,Position=UDim2.new(0,135,0,5),Size=UDim2.new(0,100,0,25),FontFace=const3.fonts.text,TextColor3=const3.colors.text,TextXAlignment=Enum.TextXAlignment.Left,TextSize=15,TextWrapped=true,Text=""});
    const5(ctx,temp3_12);
    const6(temp2_14,const1);
    const4.AddTab=function(ctx,const5)
        local const6=temp1_6..":"..ctx:gsub(" ",'');
        local const1=const0("Frame",{Name=const6,Parent=temp2_15.Tabs.Inner,ZIndex=1,BackgroundTransparency=1,Size=UDim2.new(0,480,0,230),BackgroundColor3=const3.colors.white});
        local temp1_7=setmetatable({instance=const1},{__index=function(ctx,ctx)
            if ctx=='visible'then
                return const4.Buttons.Inner:FindFirstChild(const6).Visible;elseif ctx=="text"then
                return const4.Buttons.Inner:FindFirstChild(const6):GetAttribute('TabName');elseif ctx=="icon"then
                return const4.Buttons.Inner:FindFirstChild(const6).Image;
            end;
        end,__newindex=function(ctx,const26,const22)
            if const26=='visible'then
                const4.Buttons.Inner:FindFirstChild(const6).Visible=const22;elseif const26=="text"then
                const4.Buttons.Inner:FindFirstChild(const6):SetAttribute('TabName',const22);elseif const26=="icon"then
                const4.Buttons.Inner:FindFirstChild(const6).Image=const22;
            else
                rawset(ctx,const26,const22);
            end;
        end});
        temp1_8.Delete=function()
            const1:Destroy();
            const4.Buttons.Inner:FindFirstChild(const6):Destroy();
            temp1_9=nil;
        end;
        local const4=const0("Frame",{Name="Collum1",Parent=const1,ZIndex=3,Position=UDim2.new(0,1,0,1),Size=UDim2.new(0,233,0,228),BackgroundColor3=const3.colors.white});
        local temp3_13=const0('UICorner',{Parent=const4,CornerRadius=UDim.new(0,5)});
        local temp3_14=const0("UIGradient",{Parent=const4,Color=ColorSequence.new({ColorSequenceKeypoint.new(0,const3.colors.tabStart),ColorSequenceKeypoint.new(1,const3.colors.tabEnd)}),Rotation=90});
        local temp3_15=const0("Frame",{Name='Border',Parent=const4,ZIndex=2,Position=UDim2.new(0,-1.0,0,-1.0),Size=UDim2.new(1,2,1,2),BackgroundColor3=const3.colors.tabBorder});
        local temp5_6=const0("UICorner",{Parent=temp3_16,CornerRadius=UDim.new(0,5)});
        local temp3_17=const0("ScrollingFrame",{Name='Inner',Parent=const4,ZIndex=3,Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,ScrollBarImageTransparency=1,ScrollBarThickness=0,AutomaticCanvasSize=Enum.AutomaticSize.const9,CanvasSize=UDim2.new(0,0,0,0)});
        local temp5_7=const0('UIListLayout',{Parent=temp3_18,Padding=UDim.new(0,5),HorizontalAlignment=Enum.HorizontalAlignment.Center,FillDirection=Enum.FillDirection.Vertical,SortOrder=Enum.SortOrder.LayoutOrder});
        local temp5_8=const0("Frame",{Name="Gap",Parent=temp3_19,ZIndex=1,BackgroundTransparency=1,Size=UDim2.new(0,200,0,0),LayoutOrder=-9.0E7});
        local temp5_9=const0("Frame",{Name='Gap1',Parent=temp3_20,ZIndex=1,BackgroundTransparency=1,Size=UDim2.new(0,200,0,0),LayoutOrder=9e7});
        local temp3_21=const4:Clone();
        temp3_22.Parent=const1;
        temp3_23.Name="Collum2";
        temp3_24.Position=UDim2.new(0,245,0,1);
        local const4=const0("ImageButton",{Name=const6,Parent=temp4_7,ZIndex=21,Size=UDim2.new(0,25,0,25),BackgroundTransparency=1,ImageColor3=#temp4_8:GetChildren()==1 and const3.colors.tabButtonSelected or const3.colors.tabButtonUnselected,Image=const5,AutoButtonColor=false,ScaleType=Enum.ScaleType.Fit});
        const4:SetAttribute('TabName',ctx);
        local ctx=const0('Frame',{Name='Selected',Parent=const4,ZIndex=21,BackgroundColor3=const3.colors.tabButtonSelected,Position=UDim2.new(0,-38.0,0,0),Size=UDim2.new(0,2,0,25),Visible=#temp4_9:GetChildren()==2});
        _(const4,temp2_16);
        temp1_10.AddSection=function(ctx,const4)
            local _=const6..':'..ctx:gsub(' ','');
            local const5=const0('Frame',{Name=_,Parent=const1['Collum'..tostring(const4)].Inner,ZIndex=5,Size=UDim2.new(0,221,0,50),BackgroundColor3=const3.colors.white});
            const5:SetAttribute("isExpanded",true);
            local const4=setmetatable({instance=const5},{__index=function(ctx,ctx)
                if ctx=="visible"then
                    return const5.Visible;elseif ctx=='text'then
                    return const5.Text.Text;
                end;
            end,__newindex=function(ctx,const26,const22)
                if const26=='visible'then
                    const5.Visible=const22;elseif const26=="text"then
                    const5.Text.Text=const22;
                else
                    rawset(ctx,const26,const22);
                end;
            end});
            const4.Delete=function()
                const5:Destroy();
                const4=nil;
            end;
            local const6=const0('UICorner',{Parent=const5,CornerRadius=UDim.new(0,5)});
            local const6=const0('UIGradient',{Parent=const5,Color=ColorSequence.new({ColorSequenceKeypoint.new(0,const3.colors.sectionStart),ColorSequenceKeypoint.new(1,const3.colors.sectionEnd)}),Rotation=90});
            local const6=const0("Frame",{Name='Border',Parent=const5,ZIndex=4,Position=UDim2.new(0,-1.0,0,-1.0),Size=UDim2.new(1,2,1,2),BackgroundColor3=const3.colors.sectionBorder});
            local const1=const0("UICorner",{Parent=const6,CornerRadius=UDim.new(0,5)});
            local const6=const0("Frame",{Name='TopBorder',Parent=const5,ZIndex=6,Position=UDim2.new(0,5,0,35),Size=UDim2.new(0,211,0,1),BackgroundColor3=const3.colors.text,BorderSizePixel=0});
            local const6=const0('ImageButton',{Name='Button',Parent=const5,ZIndex=6,BackgroundTransparency=1,Position=UDim2.new(0,195,0,15),Size=UDim2.new(0,15,0,15),Image=const3.images.x,ImageColor3=const3.colors.text,AutoButtonColor=false,ScaleType=Enum.ScaleType.Fit});
            local const1=const0('TextLabel',{Name='Text',Parent=const5,ZIndex=6,BackgroundTransparency=1,Position=UDim2.new(0,7,0,10),Size=UDim2.new(0,150,0,25),FontFace=const3.fonts.text,Text=ctx,TextColor3=const3.colors.text,TextSize=15,TextXAlignment=Enum.TextXAlignment.Left,TextWrapped=true});
            local ctx=const0("Frame",{Name="Inner",Parent=const5,ZIndex=6,Position=UDim2.new(0,0,0,40),Size=UDim2.new(1,0,1,-45.0),BackgroundTransparency=1,ClipsDescendants=true});
            local const1=const0("Frame",{Name="Gap",Parent=ctx,ZIndex=1,BackgroundTransparency=1,Size=UDim2.new(0,200,0,0),LayoutOrder=-9.0E7});
            local const1=const0("UIListLayout",{Parent=ctx,Padding=UDim.new(0,5),HorizontalAlignment=Enum.HorizontalAlignment.Center,FillDirection=Enum.FillDirection.Vertical,SortOrder=Enum.SortOrder.LayoutOrder});
            local const1=const0('ImageButton',{Name="SearchButton",Parent=const5,ZIndex=6,BackgroundTransparency=1,Position=UDim2.new(0,175,0,15),Size=UDim2.new(0,15,0,15),Image=const3.images.search,ImageColor3=const3.colors.text,AutoButtonColor=false,ScaleType=Enum.ScaleType.Fit});
            local temp1_11=const0('Frame',{Name="SearchBar",Parent=const1,ZIndex=7,BackgroundColor3=const3.colors.black,BackgroundTransparency=0.7,Position=UDim2.new(0,-5.0,0,0),Size=UDim2.new(0,0,0,15)});
            local temp2_17=const0("UICorner",{Parent=temp1_12,CornerRadius=UDim.new(0,5)});
            local temp2_18=const0("TextBox",{Name='Input',Parent=temp1_13,ZIndex=8,BackgroundTransparency=1,Size=UDim2.new(1,-10.0,1,0),Position=UDim2.new(0,5,0,0),FontFace=const3.fonts.text,Text="",TextColor3=const3.colors.text2,TextSize=10,TextXAlignment=Enum.TextXAlignment.Right,TextWrapped=true});
            const8(const5,const1,temp1_14);
            const9(const5,const6);
            const4.AddToggle=function(const26,const22)
                local const24=_..":"..const26:gsub(" ","");
                if const2.config[const24]==nil then
                    const2.config[const24]=const22;
                end;
                const10(const5,35);
                local const22=const0('Frame',{Name=const24,Parent=ctx,ZIndex=6,BackgroundColor3=const3.colors.black,BackgroundTransparency=0.7,Size=UDim2.new(0,200,0,30),ClipsDescendants=true});
                const22:SetAttribute("locked",false);
                local ctx=setmetatable({instance=const22},{__index=function(ctx,ctx)
                    if ctx=='state'then
                        return const2.config[const24];elseif ctx=="text"then
                        return const22.Text.Text;elseif ctx=='visible'then
                        return const22.Visible;elseif ctx=='locked'then
                        return const22:GetAttribute('locked');elseif ctx=="key"then
                        return const2.config[const24.."Key"];
                    end;
                end,__newindex=function(ctx,const26,const4)
                    if const26=="state"then
                        const2.config[const24]=const4;
                        const11(const22,const24,ctx.OnClick);elseif const26=="text"then
                        const22.Text.Text=const4;elseif const26=='visible'then
                        const12(const22,const4);elseif const26=="locked"then
                        const22:SetAttribute("locked",const4);
                        const22.Toggle.Circle.BackgroundColor3=const4 and const3.colors.handleLocked or const3.colors.handle;elseif const26=='key'then
                        const2.config[const24..'Key']=const4;
                        const22.KeyBind.KeyBind.Text=const4;
                    else
                        rawset(ctx,const26,const4);
                    end;
                end});
                ctx.Update=function()
                    const11(const22,const24,ctx.OnClick);
                end;
                ctx.Delete=function()
                    const13(const22);
                    ctx=nil;
                end;
                local const4=const0('UICorner',{Parent=const22,CornerRadius=UDim.new(0,5)});
                local const4=const0('TextLabel',{Name='Text',Parent=const22,ZIndex=7,BackgroundTransparency=1,Position=UDim2.new(0,10,0,5),Size=UDim2.new(0,180,0,20),FontFace=const3.fonts.text,Text=const26,TextColor3=const3.colors.text,TextSize=12,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left});
                local const26=const0("ImageButton",{Name="Toggle",Parent=const22,ZIndex=7,BackgroundColor3=const3.colors.fill,Position=UDim2.new(0,165,0,8),Size=UDim2.new(0,30,0,14),AutoButtonColor=false,ScaleType=Enum.ScaleType.Fit});
                local const4=const0("UICorner",{Parent=const26,CornerRadius=UDim.new(1,0)});
                local const4=const0('Frame',{Name="Circle",Parent=const26,ZIndex=8,BackgroundColor3=const3.colors.handle,Position=UDim2.new(0,17,0,1),Size=UDim2.new(0,12,0,12)});
                local const23=const0('UICorner',{Parent=const4,CornerRadius=UDim.new(1,0)});
                local const4=const0('Frame',{Name="KeyBind",Parent=const22,ZIndex=7,BackgroundColor3=const3.colors.black,BackgroundTransparency=0.8,Size=UDim2.new(0,180,0,20),Position=UDim2.new(0,10,0,35)});
                local const22=const0('UICorner',{Parent=const4,CornerRadius=UDim.new(0,5)});
                local const22=const0('TextButton',{Name='KeyBind',Parent=const4,ZIndex=9,BackgroundColor3=const3.colors.textField,Position=UDim2.new(0,110,0,4),Size=UDim2.new(0,60,0,12),FontFace=const3.fonts.text,Text=const2.config[const24..'Key']or"",TextColor3=const3.colors.text2,TextSize=8,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Center,AutoButtonColor=false});
                local const23=const0("UICorner",{Parent=const22,CornerRadius=UDim.new(0,5)});
                local const23=const0('Frame',{Name="Border",Parent=const22,ZIndex=8,Position=UDim2.new(0,-1.0,0,-1.0),Size=UDim2.new(1,2,1,2),BackgroundColor3=const3.colors.textFieldBorder});
                local const17=const0('UICorner',{Parent=const23,CornerRadius=UDim.new(0,5)});
                local const23=const0("TextLabel",{Name='Text',Parent=const4,ZIndex=7,BackgroundTransparency=1,Position=UDim2.new(0,10,0,0),Size=UDim2.new(0,80,0,20),FontFace=const3.fonts.text,Text="KeyBind",TextColor3=const3.colors.text,TextSize=10,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left});
                const14(const26,const24,ctx,const22);
                ctx.OnClick=function(ctx)
                end;
                return ctx;
            end;
            const4.AddButton=function(const26)
                local const22=_..":"..const26:gsub(" ","");
                const10(const5,35);
                local const24=const0('Frame',{Name=const22,Parent=ctx,ZIndex=6,BackgroundColor3=const3.colors.black,BackgroundTransparency=0.7,Size=UDim2.new(0,200,0,30),ClipsDescendants=true});
                const24:SetAttribute('locked',false);
                local ctx=setmetatable({instance=const24},{__index=function(ctx,ctx)
                    if ctx=='text'then
                        return const24.Text.Text;elseif ctx=='visible'then
                        return const24.Visible;elseif ctx=="locked"then
                        return const24:GetAttribute('locked');elseif ctx=="key"then
                        return const2.config[const22.."Key"];
                    end;
                end,__newindex=function(ctx,const26,const4)
                    if const26=="text"then
                        const24.Text.Text=const4;elseif const26=='visible'then
                        const12(const24,const4);elseif const26=="locked"then
                        const24:SetAttribute("locked",const4);
                        const24.BackgroundColor3=const4 and const3.colors.buttonLocked or const3.colors.button;
                        const24.Border.BackgroundColor3=const4 and const3.colors.buttonBorderLocked or const3.colors.buttonBorder;
                        const24.Text.TextColor3=const4 and const3.colors.buttonTextLocked or const3.colors.text;elseif const26=='key'then
                        const24.Keybind.Keybind.Text=const4;
                        const2.config[const22.."Key"]=const4;
                    else
                        rawset(ctx,const26,const4);
                    end;
                end});
                ctx.Delete=function()
                    const13(const24);
                    ctx=nil;
                end;
                local const4=const0("UICorner",{Parent=const24,CornerRadius=UDim.new(0,5)});
                local const4=const0("TextLabel",{Name="Text",Parent=const24,ZIndex=7,BackgroundTransparency=1,Position=UDim2.new(0,10,0,5),Size=UDim2.new(0,180,0,20),FontFace=const3.fonts.text,Text=const26,TextColor3=const3.colors.text,TextSize=12,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left});
                local const26=const0("ImageButton",{Name="Button",Parent=const24,ZIndex=8,BackgroundColor3=const3.colors.button,Position=UDim2.new(0,150,0,7),Size=UDim2.new(0,44,0,16),AutoButtonColor=false,ScaleType=Enum.ScaleType.Fit});
                local const4=const0('UICorner',{Parent=const26,CornerRadius=UDim.new(0,5)});
                local const4=const0('Frame',{Name='Border',Parent=const26,ZIndex=7,Position=UDim2.new(0,-1.0,0,-1.0),Size=UDim2.new(1,2,1,2),BackgroundColor3=const3.colors.buttonBorder});
                local const23=const0("UICorner",{Parent=const4,CornerRadius=UDim.new(0,5)});
                local const4=const0('Frame',{Name='KeyBind',Parent=const24,ZIndex=7,BackgroundColor3=const3.colors.black,BackgroundTransparency=0.8,Size=UDim2.new(0,180,0,20),Position=UDim2.new(0,10,0,35)});
                local const24=const0("UICorner",{Parent=const4,CornerRadius=UDim.new(0,5)});
                local const24=const0('TextButton',{Name='KeyBind',Parent=const4,ZIndex=9,BackgroundColor3=const3.colors.textField,Position=UDim2.new(0,110,0,4),Size=UDim2.new(0,60,0,12),FontFace=const3.fonts.text,Text=const2.config[const22.."Key"]or"",TextColor3=const3.colors.text2,TextSize=8,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Center,AutoButtonColor=false});
                local const23=const0("UICorner",{Parent=const24,CornerRadius=UDim.new(0,5)});
                local const23=const0('Frame',{Name="Border",Parent=const24,ZIndex=8,Position=UDim2.new(0,-1.0,0,-1.0),Size=UDim2.new(1,2,1,2),BackgroundColor3=const3.colors.textFieldBorder});
                local const17=const0('UICorner',{Parent=const23,CornerRadius=UDim.new(0,5)});
                local const23=const0('TextLabel',{Name='Text',Parent=const4,ZIndex=7,BackgroundTransparency=1,Position=UDim2.new(0,10,0,0),Size=UDim2.new(0,80,0,20),FontFace=const3.fonts.text,Text="KeyBind",TextColor3=const3.colors.text,TextSize=10,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left});
                const15(const26,const22,ctx,const24);
                ctx.OnClick=function()
                end;
                return ctx;
            end;
            const4.AddSlider=function(const26,const22,const24,const4,const23,const25)
                local const27=_..":"..const26:gsub(" ","");
                const2.config[const27]=const2.config[const27]or const22;
                const10(const5,50);
                local const22=const0('Frame',{Name=const27,Parent=ctx,ZIndex=6,BackgroundColor3=const3.colors.black,BackgroundTransparency=0.7,Size=UDim2.new(0,200,0,45)});
                const22:SetAttribute("locked",false);
                local ctx=setmetatable({instance=const22},{__index=function(ctx,ctx)
                    if ctx=="value"then
                        return const2.config[const27];elseif ctx=='text'then
                        return const22.Text.Text;elseif ctx=='visible'then
                        return const22.Visible;elseif ctx=='locked'then
                        return const22:GetAttribute("locked");
                    end;
                end,__newindex=function(ctx,const26,const17)
                    if const26=='value'then
                        const2.config[const27]=const17;
                        const16(const22,const27,const24,const4,const23,ctx.OnChange);elseif const26=='text'then
                        const22.Text.Text=const17;elseif const26=="visible"then
                        const12(const22,const17);elseif const26=="locked"then
                        const22:SetAttribute("locked",const17);
                        const22.Slider.Handle.BackgroundColor3=const17 and const3.colors.handleLocked or const3.colors.handle;
                        const22.Val.TextEditable=not const17;
                    else
                        rawset(ctx,const26,const17);
                    end;
                end});
                ctx.Update=function()
                    const16(const22,const27,const24,const4,const23,ctx.OnChange);
                end;
                ctx.Delete=function()
                    const13(const22);
                    ctx=nil;
                end;
                local const13=const0("UICorner",{Parent=const22,CornerRadius=UDim.new(0,5)});
                local const13=const0("TextLabel",{Name="Text",Parent=const22,ZIndex=7,BackgroundTransparency=1,Position=UDim2.new(0,10,0,5),Size=UDim2.new(0,130,0,20),FontFace=const3.fonts.text,Text=const26,TextColor3=const3.colors.text,TextSize=12,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left});
                local const26=const0("TextBox",{Name="Val",Parent=const22,ZIndex=7,BackgroundTransparency=1,Position=UDim2.new(0,140,0,5),Size=UDim2.new(0,50,0,20),FontFace=const3.fonts.text,Text="",TextColor3=const3.colors.text2,TextSize=12,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Right});
                local const13=const0('Frame',{Name='Slider',Parent=const22,ZIndex=7,BackgroundColor3=const3.colors.background,Position=UDim2.new(0,10,0,30),Size=UDim2.new(0,180,0,5)});
                local _=const0("UICorner",{Parent=const13,CornerRadius=UDim.new(0,5)});
                local _=const0("Frame",{Name="Fill",Parent=const13,ZIndex=8,BackgroundColor3=const3.colors.fill,Size=UDim2.new(1,0,1,0)});
                local const13=const0("UICorner",{Parent=_,CornerRadius=UDim.new(0,5)});
                local const13=const0("ImageButton",{Name="Handle",Parent=_,ZIndex=9,BackgroundColor3=const3.colors.handle,Position=UDim2.new(1,-5.0,0,-2.0),Size=UDim2.new(0,10,0,10),AutoButtonColor=false,ScaleType=Enum.ScaleType.Fit});
                local _=const0("UICorner",{Parent=const13,CornerRadius=UDim.new(1,0)});
                const17(const22,const13,const26,const24,const4,const23,const25,ctx);
                ctx.OnChange=function(ctx)
                end;
                return ctx;
            end;
            const4.AddTextBox=function(const26,const22)
                local const24=_..":"..const26:gsub(' ',"");
                const2.config[const24]=const2.config[const24]or const22;
                const10(const5,65);
                local const22=const0('Frame',{Name=const24,Parent=ctx,ZIndex=6,BackgroundColor3=const3.colors.black,BackgroundTransparency=0.7,Size=UDim2.new(0,200,0,60)});
                local ctx=setmetatable({instance=const22},{__index=function(ctx,ctx)
                    if ctx=="value"then
                        return const2.config[const24];elseif ctx=='text'then
                        return const22.Text.Text;elseif ctx=="body"then
                        return const22.TextBox.Val.Text;elseif ctx=="visible"then
                        return const22.Visible;elseif ctx=='locked'then
                        return not const22.TextEditable;
                    end;
                end,__newindex=function(ctx,const26,const4)
                    if const26=='value'then
                        const2.config[const24]=const4;
                        const22.TextBox.Val.Text=const4;
                        const18(const22,const24,ctx.OnFocusLost);elseif const26=="text"then
                        const22.Text.Text=const4;elseif const26=='body'then
                        const22.TextBox.Val.Text=const4;elseif const26=="visible"then
                        const12(const22,const4);elseif const26=='locked'then
                        const22.TextEditable=not const4;
                        const22.Border.BackgroundColor3=const4 and const3.colors.buttonBorderLocked or const3.colors.buttonBorder;
                    else
                        rawset(ctx,const26,const4);
                    end;
                end});
                ctx.Update=function()
                    const18(const22,const24,ctx.OnFocusLost);
                end;
                ctx.Delete=function()
                    const13(const22);
                    ctx=nil;
                end;
                local const4=const0("UICorner",{Parent=const22,CornerRadius=UDim.new(0,5)});
                local const4=const0("TextLabel",{Name='Text',Parent=const22,ZIndex=7,BackgroundTransparency=1,Position=UDim2.new(0,10,0,5),Size=UDim2.new(0,180,0,20),FontFace=const3.fonts.text,Text=const26,TextColor3=const3.colors.text,TextSize=12,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left});
                local const26=const0("Frame",{Name='TextBox',Parent=const22,ZIndex=8,BackgroundColor3=const3.colors.button,Position=UDim2.new(0,10,0,30),Size=UDim2.new(0,180,0,20)});
                local const22=const0('UICorner',{Parent=const26,CornerRadius=UDim.new(0,5)});
                local const22=const0('Frame',{Name="Border",Parent=const26,ZIndex=7,Position=UDim2.new(0,-1.0,0,-1.0),Size=UDim2.new(1,2,1,2),BackgroundColor3=const3.colors.buttonBorder});
                local const4=const0('UICorner',{Parent=const22,CornerRadius=UDim.new(0,5)});
                local const22=const0("TextBox",{Name='Val',Parent=const26,ZIndex=9,BackgroundTransparency=1,Position=UDim2.new(0,5,0,0),Size=UDim2.new(0,170,0,20),FontFace=const3.fonts.text,Text=const2.config[const24]or"",TextColor3=const3.colors.text2,TextSize=12,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left});
                const19(const22,const24,ctx);
                ctx.OnFocusLost=function(ctx)
                end;
                return ctx;
            end;
            const4.AddKeyBind=function(const26,const22)
                local const24=_..':'..const26:gsub(' ',"");
                const2.config[const24]=const2.config[const24]or const22;
                const10(const5,35);
                local const22=const0('Frame',{Name=const24,Parent=ctx,ZIndex=6,BackgroundColor3=const3.colors.black,BackgroundTransparency=0.7,Size=UDim2.new(0,200,0,30)});
                const22:SetAttribute("locked",false);
                local ctx=setmetatable({instance=const22},{__index=function(ctx,ctx)
                    if ctx=='key'then
                        return const2.config[const24];elseif ctx=='text'then
                        return const22.Text.Text;elseif ctx=="visible"then
                        return const22.Visible;elseif ctx=='locked'then
                        return const22:GetAttribute('locked');
                    end;
                end,__newindex=function(ctx,const26,const4)
                    if const26=='key'then
                        const2.config[const24]=const4;
                        const20(const22,const24,ctx.OnPress);elseif const26=="text"then
                        const22.Text.Text=const4;elseif const26=='visible'then
                        const12(const22,const4);elseif const26=="locked"then
                        const22:SetAttribute("locked",const4);
                        const22.KeyBind.BackgroundColor3=const4 and const3.colors.buttonLocked or const3.colors.button;
                        const22.KeyBind.Border.BackgroundColor3=const4 and const3.colors.buttonBorderLocked or const3.colors.buttonBorder;
                    else
                        rawset(ctx,const26,const4);
                    end;
                end});
                ctx.Update=function()
                    const20(const22,const24,ctx.OnPress);
                end;
                ctx.Delete=function()
                    const13(const22);
                    ctx=nil;
                end;
                local const4=const0("UICorner",{Parent=const22,CornerRadius=UDim.new(0,5)});
                local const4=const0('TextLabel',{Name='Text',Parent=const22,ZIndex=7,BackgroundTransparency=1,Position=UDim2.new(0,10,0,5),Size=UDim2.new(0,100,0,20),FontFace=const3.fonts.text,Text=const26,TextColor3=const3.colors.text,TextSize=12,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left});
                local const26=const0("TextButton",{Name="KeyBind",Parent=const22,ZIndex=8,BackgroundColor3=const3.colors.button,Position=UDim2.new(0,115,0,7),Size=UDim2.new(0,80,0,16),FontFace=const3.fonts.text,Text=const2.config[const24],TextColor3=const3.colors.text2,TextSize=10,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Center,AutoButtonColor=false});
                local const22=const0("UICorner",{Parent=const26,CornerRadius=UDim.new(0,5)});
                local const22=const0('Frame',{Name='Border',Parent=const26,ZIndex=7,Position=UDim2.new(0,-1.0,0,-1.0),Size=UDim2.new(1,2,1,2),BackgroundColor3=const3.colors.buttonBorder});
                local const4=const0("UICorner",{Parent=const22,CornerRadius=UDim.new(0,5)});
                const21(const26,const24,ctx);
                ctx.OnPress=function(ctx)
                end;
                return ctx;
            end;
            const4.AddLabel=function(const26)
                local const22=_..':'..const26:gsub(" ",'');
                const10(const5,35);
                local const24=const0('Frame',{Name=const22,Parent=ctx,ZIndex=6,BackgroundColor3=const3.colors.black,BackgroundTransparency=0.7,Size=UDim2.new(0,200,0,30)});
                local ctx=setmetatable({instance=const24},{__index=function(ctx,ctx)
                    if ctx=='text'then
                        return const24.Text.Text;elseif ctx=='visible'then
                        return const24.Visible;
                    end;
                end,__newindex=function(ctx,const26,const22)
                    if const26=="text"then
                        const24.Text.Text=const22;elseif const26=='visible'then
                        const12(const24,const22);
                    else
                        rawset(ctx,const26,const22);
                    end;
                end});
                ctx.Delete=function()
                    const13(const24);
                    ctx=nil;
                end;
                local const22=const0('UICorner',{Parent=const24,CornerRadius=UDim.new(0,5)});
                local const22=const0('TextLabel',{Name="Text",Parent=const24,ZIndex=7,BackgroundTransparency=1,Position=UDim2.new(0,10,0,5),Size=UDim2.new(0,180,0,20),FontFace=const3.fonts.text,Text=const26,TextColor3=const3.colors.text,TextSize=12,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left});
                return ctx;
            end;
            const4.AddDropDown=function(const26,const4,const17)
                local const16=_..':'..const26:gsub(" ",'');
                const2.config[const16]=const2.config[const16]or const4;
                const10(const5,65);
                local const4=const0("Frame",{Name=const26,Parent=ctx,ZIndex=6,BackgroundColor3=const3.colors.black,BackgroundTransparency=0.7,Size=UDim2.new(0,200,0,60)});
                const4:SetAttribute('isExpanded',false);
                local ctx=setmetatable({instance=const4},{__index=function(ctx,ctx)
                    if ctx=="value"then
                        return const2.config[const16];elseif ctx=='text'then
                        return const4.Text.Text;elseif ctx=='options'then
                        local ctx={};
                        for const26,const26 in pairs(const4.Inner:GetChildren())do
                            if const26:IsA("UIListLayout")then
                                continue;
                            end;
                            ctx:insert(const26.Text);
                        end;
                        return ctx;elseif ctx=='visible'then
                        return const4.Visible;elseif ctx=='locked'then
                        return not const4.DropDown.Button.Visible;
                    end;
                end,__newindex=function(ctx,const26,const24)
                    if const26=='text'then
                        const4.Text.Text=const24;
                        const22(const4,const16,ctx.OnClick);elseif const26=='value'then
                        const2.config[const16]=const24;elseif const26=="visible"then
                        const12(const4,const24);elseif const26=="locked"then
                        const4.DropDown.Button.Visible=not const24;
                    else
                        rawset(ctx,const26,const24);
                    end;
                end});
                ctx.Update=function()
                    const22(const4,const16,ctx.OnClick);
                end;
                ctx.Delete=function()
                    const13(const4);
                    ctx=nil;
                end;
                local const22=const0('UICorner',{Parent=const4,CornerRadius=UDim.new(0,5)});
                local const22=const0('TextLabel',{Name='Text',Parent=const4,ZIndex=7,BackgroundTransparency=1,Position=UDim2.new(0,10,0,5),Size=UDim2.new(0,180,0,20),FontFace=const3.fonts.text,Text=const26,TextColor3=const3.colors.text,TextSize=12,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left});
                local const26=const0('Frame',{Name='DropDown',Parent=const4,ZIndex=8,BackgroundColor3=const3.colors.button,Position=UDim2.new(0,10,0,30),Size=UDim2.new(0,180,0,20)});
                local const22=const0('UICorner',{Parent=const26,CornerRadius=UDim.new(0,5)});
                local const22=const0('Frame',{Name="Border",Parent=const26,ZIndex=7,Position=UDim2.new(0,-1.0,0,-1.0),Size=UDim2.new(1,2,1,2),BackgroundColor3=const3.colors.buttonBorder});
                local const13=const0('UICorner',{Parent=const22,CornerRadius=UDim.new(0,5)});
                local const22=const0('Frame',{Name='Inner',Parent=const26,ZIndex=8,Position=UDim2.new(0,10,0,0),Size=UDim2.new(0,170,1,0),BackgroundTransparency=1,ClipsDescendants=true});
                local const13=const0("UIListLayout",{Parent=const22,Padding=UDim.new(0,5),HorizontalAlignment=Enum.HorizontalAlignment.Left,FillDirection=Enum.FillDirection.Vertical,SortOrder=Enum.SortOrder.LayoutOrder});
                local const13=const0('ImageButton',{Name="Button",Parent=const26,ZIndex=9,BackgroundTransparency=1,Image=const3.images.plus,Position=UDim2.new(0,160,0,3),Size=UDim2.new(0,14,0,14),ImageColor3=const3.colors.text2,AutoButtonColor=false,ScaleType=Enum.ScaleType.Fit});
                for ctx,ctx in pairs(const17)do
                    local const26=const0('ImageButton',{Name=string.gsub(ctx,' ',''),Parent=const22,ZIndex=9,BackgroundColor3=const3.colors.black,BackgroundTransparency=const2.config[const16]==ctx and 1 or 0.7,Size=UDim2.new(0,140,0,20),Visible=const2.config[const16]==ctx,AutoButtonColor=false,ScaleType=Enum.ScaleType.Fit});
                    local const22=const0('UICorner',{Parent=const26,CornerRadius=UDim.new(0,5)});
                    local const22=const0("TextLabel",{Name='Text',Parent=const26,ZIndex=10,BackgroundTransparency=1,Position=UDim2.new(0,10,0,0),Size=UDim2.new(0,120,0,20),FontFace=const3.fonts.text,Text=ctx,TextColor3=const3.colors.text,TextSize=12,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left});
                end;
                local _=const0("ImageButton",{Name='SearchButton',Parent=const4,ZIndex=6,BackgroundTransparency=1,Position=UDim2.new(0,175,0,7),Size=UDim2.new(0,15,0,15),Image=const3.images.search,ImageColor3=const3.colors.text,AutoButtonColor=false,ScaleType=Enum.ScaleType.Fit});
                local const25=const0('Frame',{Name="SearchBar",Parent=_,ZIndex=7,BackgroundColor3=const3.colors.black,BackgroundTransparency=0.7,Position=UDim2.new(0,-5.0,0,0),Size=UDim2.new(0,0,0,15)});
                local const27=const0('UICorner',{Parent=const25,CornerRadius=UDim.new(0,5)});
                local const27=const0("TextBox",{Name="Input",Parent=const25,ZIndex=8,BackgroundTransparency=1,Size=UDim2.new(1,-10.0,1,0),Position=UDim2.new(0,5,0,0),FontFace=const3.fonts.text,Text='',TextColor3=const3.colors.text2,TextSize=10,TextXAlignment=Enum.TextXAlignment.Right,TextWrapped=true});
                const23(const4,_,const25);
                const24(const26,const13,ctx,const16);
                ctx.OnClick=function(ctx)
                end;
                ctx.AddDropDownOptions=function(ctx)
                    if const4:GetAttribute('isExpanded')then
                        const4.Size=UDim2.new(0,200,0,const4.Size.const9.Offset+#ctx*25);
                        const4.DropDown.Size=UDim2.new(0,180,0,const4.DropDown.Size.const9.Offset+#ctx*25);
                        const10(const5,#ctx*25);
                    end;
                    for ctx,ctx in pairs(ctx)do
                        local const26=const0('ImageButton',{Name=string.gsub(ctx," ",""),Parent=const22,ZIndex=9,BackgroundColor3=const3.colors.black,BackgroundTransparency=const2.config[const16]==ctx and(const4:GetAttribute('isExpanded')and 0.7 or 1)or 0.8,Size=UDim2.new(0,140,0,20),Visible=const4:GetAttribute("isExpanded")or const2.config[const16]==ctx,AutoButtonColor=false,ScaleType=Enum.ScaleType.Fit});
                        local const22=const0('UICorner',{Parent=const26,CornerRadius=UDim.new(0,5)});
                        local const22=const0('TextLabel',{Name="Text",Parent=const26,ZIndex=10,BackgroundTransparency=1,Position=UDim2.new(0,10,0,0),Size=UDim2.new(0,120,0,20),FontFace=const3.fonts.text,Text=ctx,TextColor3=const3.colors.text,TextSize=12,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left});
                    end;
                end;
                ctx.RemoveDropDownOptions=function(ctx)
                    if const4:GetAttribute('isExpanded')then
                        const4.Size=UDim2.new(0,200,0,const4.Size.const9.Offset-#const17*25);
                        const4.DropDown.Size=UDim2.new(0,180,0,const4.DropDown.Size.const9.Offset-#const17*25);
                        const10(const5,-(#const17*25));
                    end;
                    for ctx,const26 in pairs(ctx)do
                        local const24=const22:FindFirstChild(string.gsub(const26," ",""));
                        if const24 then
                            const24:Destroy();
                        else
                            table.remove(const17,ctx);
                        end;
                    end;
                end;
                ctx.SetDropDownOptions=function(ctx)
                    local const26=0;
                    for ctx,ctx in pairs(const22:GetChildren())do
                        if ctx:IsA("UIListLayout")then
                            continue;
                        end;
                        ctx:Destroy();
                        const26+=1;
                    end;
                    if const4:GetAttribute("isExpanded")then
                        const4.Size=UDim2.new(0,200,0,const4.Size.const9.Offset-const26*25+#ctx*25);
                        const4.DropDown.Size=UDim2.new(0,180,0,const4.DropDown.Size.const9.Offset-const26*25+#ctx*25);
                        const10(const5,-(const26*25)+#ctx*25);
                    end;
                    for ctx,ctx in pairs(ctx)do
                        local const26=const0('ImageButton',{Name=string.gsub(ctx,' ',''),Parent=const22,ZIndex=9,BackgroundColor3=const3.colors.black,BackgroundTransparency=const2.config[const16]==ctx and(const4:GetAttribute("isExpanded")and 0.7 or 1)or 0.8,Size=UDim2.new(0,140,0,20),Visible=const4:GetAttribute('isExpanded')or const2.config[const16]==ctx,AutoButtonColor=false,ScaleType=Enum.ScaleType.Fit});
                        local const22=const0("UICorner",{Parent=const26,CornerRadius=UDim.new(0,5)});
                        local const22=const0('TextLabel',{Name="Text",Parent=const26,ZIndex=10,BackgroundTransparency=1,Position=UDim2.new(0,10,0,0),Size=UDim2.new(0,120,0,20),FontFace=const3.fonts.text,Text=ctx,TextColor3=const3.colors.text,TextSize=12,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left});
                    end;
                end;
                return ctx;
            end;
            const4.AddTextField=function(const26,const22,const24)
                local const4=_..":"..const26:gsub(' ',"");
                local const23=1;
                for ctx=1,#const22 do
                    local const26=string.sub(const22,ctx,ctx);
                    if const26=='\n'then
                        const23+=1;
                    end;
                end;
                const10(const5,55+const23*15);
                local const17=const0('Frame',{Name=const4,Parent=ctx,ZIndex=6,BackgroundColor3=const3.colors.black,BackgroundTransparency=0.7,Size=UDim2.new(0,200,0,50+const23*15)});
                local ctx=setmetatable({instance=const17},{__index=function(ctx,ctx)
                    if ctx=="body"then
                        return const22;elseif ctx=="text"then
                        return const17.Text.Text;elseif ctx=="visible"then
                        return const17.Visible;
                    end;
                end,__newindex=function(ctx,const26,const22)
                    if const26=="text"then
                        const17.Text.Text=const22;
                    end;
                    if const26=="body"then
                        local ctx=1;
                        for const26=1,#const22 do
                            local const24=string.sub(const22,const26,const26);
                            if const24=="\n"then
                                ctx+=1;
                            end;
                        end;
                        const10(const5,-(const17.AbsoluteSize.const9+5)+(55+ctx*15));
                        const17.Size=UDim2.new(0,200,0,50+ctx*15);
                        const17.TextField.Size=UDim2.new(0,180,0,10+ctx*15);
                        const17.TextField.Text.Size=UDim2.new(0,160,0,ctx*15);
                        const17.TextField.Text.Text=const22;elseif const26=="visible"then
                        const12(const17,const22);
                    else
                        rawset(ctx,const26,const22);
                    end;
                end});
                ctx.Delete=function()
                    const13(const17);
                    ctx=nil;
                end;
                local const4=const0('UICorner',{Parent=const17,CornerRadius=UDim.new(0,5)});
                local const4=const0("TextLabel",{Name='Text',Parent=const17,ZIndex=7,BackgroundTransparency=1,Position=UDim2.new(0,10,0,5),Size=UDim2.new(0,160,0,20),FontFace=const3.fonts.text,Text=const26,TextColor3=const3.colors.text,TextSize=12,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left});
                local const26=const0("ImageButton",{Name='Button',Parent=const17,ZIndex=7,BackgroundTransparency=1,Image=const3.images.copy,Position=UDim2.new(0,173,0,8),Size=UDim2.new(0,14,0,14),ImageColor3=const3.colors.text,Visible=const24,AutoButtonColor=false,ScaleType=Enum.ScaleType.Fit});
                local const24=const0("Frame",{Name='TextField',Parent=const17,ZIndex=8,BackgroundColor3=const3.colors.textField,Position=UDim2.new(0,10,0,30),Size=UDim2.new(0,180,0,10+const23*15)});
                local const4=const0("UICorner",{Parent=const24,CornerRadius=UDim.new(0,5)});
                local const4=const0('Frame',{Name="Border",Parent=const24,ZIndex=7,Position=UDim2.new(0,-1.0,0,-1.0),Size=UDim2.new(1,2,1,2),BackgroundColor3=const3.colors.textFieldBorder});
                local const17=const0("UICorner",{Parent=const4,CornerRadius=UDim.new(0,5)});
                local const4=const0("TextLabel",{Name="Text",Parent=const24,ZIndex=9,BackgroundTransparency=1,Position=UDim2.new(0,10,0,5),Size=UDim2.new(0,160,0,const23*15),FontFace=const3.fonts.text,Text=const22,TextColor3=const3.colors.text2,TextSize=12,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left});
                const25(const26,const22);
                return ctx;
            end;
            const4.AddProgressBar=function(const22,const24,const4,const23,const17,const16)
                local const25=_..':'..const22:gsub(" ",'');
                local _=1;
                for ctx=1,const16 do
                    _=_*10;
                end;
                local const16=math.clamp((const4-const23)/(const17-const23),0,1);
                const10(const5,55);
                local const5=const0("Frame",{Name=const25,Parent=ctx,ZIndex=6,BackgroundColor3=const3.colors.black,BackgroundTransparency=0.7,Size=UDim2.new(0,200,0,50)});
                local ctx=setmetatable({instance=const5},{__index=function(ctx,ctx)
                    if ctx=='value'then
                        return const4;elseif ctx=='text'then
                        return const5.Text.Text;elseif ctx=='visible'then
                        return const5.Visible;
                    end;
                end,__newindex=function(ctx,const22,const13)
                    if const22=='text'then
                        const5.Text.Text=const13;elseif const22=='value'then
                        const4=const13;
                        const16=math.clamp((const13-const23)/(const17-const23),0,1);
                        const26(const5.Progress.Fill,0.2,{Size=UDim2.new(const16,0,1,0)});
                        const5.Val.Text=const24 and tostring(math.floor(const16*100)).."%"or const27(tostring(const13),1/_).."/"..tostring(const17);elseif const22=="visible"then
                        const12(const5,const13);
                    else
                        rawset(ctx,const22,const13);
                    end;
                end});
                ctx.Delete=function()
                    const13(const5);
                    ctx=nil;
                end;
                local const26=const0("UICorner",{Parent=const5,CornerRadius=UDim.new(0,5)});
                local const26=const0('TextLabel',{Name='Text',Parent=const5,ZIndex=7,BackgroundTransparency=1,Position=UDim2.new(0,10,0,5),Size=UDim2.new(0,110,0,20),FontFace=const3.fonts.text,Text=const22,TextColor3=const3.colors.text,TextSize=12,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left});
                local const26=const0("TextLabel",{Name="Val",Parent=const5,ZIndex=7,BackgroundTransparency=1,Position=UDim2.new(0,120,0,5),Size=UDim2.new(0,70,0,20),FontFace=const3.fonts.text,Text=const24 and tostring(math.floor(const16*100))..'%'or const27(const4,1/_)..'/'..tostring(const17),TextColor3=const3.colors.text2,TextSize=12,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Right});
                local const26=const0("Frame",{Name="Progress",Parent=const5,ZIndex=7,BackgroundColor3=const3.colors.background,Position=UDim2.new(0,10,0,30),Size=UDim2.new(0,180,0,5)});
                local const22=const0("UICorner",{Parent=const26,CornerRadius=UDim.new(0,5)});
                local const22=const0('Frame',{Name="Fill",Parent=const26,ZIndex=8,BackgroundColor3=const3.colors.fill,Position=UDim2.new(0,0,0,0),Size=UDim2.new(const16,0,1,0)});
                local const26=const0('UICorner',{Parent=const22,CornerRadius=UDim.new(0,5)});
                return ctx;
            end;
            return const4;
        end;
        return temp1_15;
    end;
    return const4;
end

local function programFunction4(ctx)
    const0(function()
        if isfile(ctx)then
            local const3=const1:JSONDecode(readfile(ctx));
            for ctx,const1 in pairs(const3)do
                const2.config[ctx]=const1;
            end;
        else
            if string.find(ctx,"/")then
                local const2=string.split(ctx,"/");
                local ctx='';
                table.remove(const2,#const2);
                for const2,const1 in pairs(const2)do
                    if const2==1 then
                        ctx=const1;
                    else
                        ctx=ctx.."/"..const1;
                    end;
                    if not isfolder(ctx)then
                        makefolder(ctx);
                    end;
                end;
            end;
        end;
        local temp1=function()
            for ctx,ctx in pairs(const3:GetChildren())do
                if not ctx:IsA('Frame')then
                    continue;
                end;
                const2.config[ctx.Name..'Pos']={ctx.Position.X.Offset,ctx.Position.Y.Offset};
            end;
            local const3=const1:JSONEncode(const2.config);
            writefile(ctx,const3);
        end;
        const4(function()
            const0(function()
                while const3.Parent~=nil do
                    temp1_2();
                    task.wait(1);
                end;
            end);
        end);
    end);
end
