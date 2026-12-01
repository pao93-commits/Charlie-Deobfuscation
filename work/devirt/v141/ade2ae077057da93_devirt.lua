while targetRef0.Parent~=nil do
    task.wait();
    if#targetRef1>0 then
        local ctx=targetRef1(function()
            local ctx=targetRef1[1];
            local targetRef1=ctx[1];
            local value2=ctx[2];
            targetRef3(targetRef0,1,{Position=UDim2.new(0.5,-100.0,0.03,0)});
            task.wait(1);
            for ctx=1,#targetRef1 do
                local targetRef1=string.sub(targetRef1,1,ctx);
                targetRef0.Text.Text=targetRef1;
                task.wait(0.01);
            end;
            task.wait(value2);
            targetRef3(targetRef0,0.5,{Position=UDim2.new(0.5,-100.0,0,-150.0)});
            task.wait(0.5);
            targetRef0.Text.Text="";
            table.remove(targetRef1,1);
        end);
        if not ctx then
            table.remove(targetRef1,1);
        end;
    end;
end;

while targetRef0.Parent~=nil do
    task.wait();
    if#targetRef>0 then
        local ctx=_(function()
            local ctx=targetRef[1];
            local temp1=targetRef3('Frame',{Name="Message"..math.random(0,9)..math.random(0,9)..math.random(0,9),Parent=targetRef0,ZIndex=31,Position=UDim2.new(1,50,1,-150.0),Size=UDim2.new(0,200,0,100),BackgroundColor3=targetRef4.colors.title});
            local targetRef0=targetRef3('UICorner',{Parent=temp1,CornerRadius=UDim.new(0,10)});
            local targetRef0=targetRef3('Frame',{Name="Border",Parent=temp1,ZIndex=30,BackgroundColor3=targetRef4.colors.titleBorder,Size=UDim2.new(1,2,1,2),Position=UDim2.new(0,-1.0,0,-1.0)});
            local temp2=targetRef3("UICorner",{Parent=targetRef0,CornerRadius=UDim.new(0,10)});
            local targetRef0=targetRef3('TextLabel',{Name='Text',Parent=temp1,ZIndex=32,BackgroundTransparency=1,Position=UDim2.new(0,5,0,5),Size=UDim2.new(0,170,0,100),FontFace=targetRef4.fonts.text,Text=ctx,TextColor3=targetRef4.colors.titleText,TextSize=15,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Top});
            local ctx=targetRef3("ImageButton",{Name='Button',Parent=temp1,ZIndex=32,BackgroundTransparency=1,Position=UDim2.new(0,180,0,5),Size=UDim2.new(0,15,0,15),Image=targetRef4.images.x,ImageColor3=targetRef4.colors.fill,AutoButtonColor=false,ScaleType=Enum.ScaleType.Fit});
            local targetRef3;
            targetRef3=ctx.MouseButton1Click:Connect(function()
                _(function()
                    targetRef3:Disconnect();
                    targetRef5(ctx,0.1,{Position=UDim2.new(0,181,0,6),Size=UDim2.new(0,13,0,13)});
                    task.wait(0.1);
                    targetRef5(ctx,0.1,{Position=UDim2.new(0,180,0,5),Size=UDim2.new(0,15,0,15)});
                    table.insert(targetRef6,temp1);
                end);
            end);
            for ctx,ctx in pairs(targetRef7)do
                targetRef5(ctx,0.4,{Position=UDim2.new(1,-250.0,1,ctx.Position.Y.Offset-125)});
            end;
            targetRef5(temp1,0.4,{Position=UDim2.new(1,-250.0,1,temp1.Position.Y.Offset)});
            task.wait(0.4);
            table.insert(targetRef7,temp1);
            table.remove(targetRef,1);
        end);
        if not ctx and#targetRef>0 then
            table.remove(targetRef,1);
        end;
    end;
    if#targetRef6>0 then
        local ctx=_(function()
            local ctx=targetRef6[1];
            targetRef5(ctx,0.4,{Position=UDim2.new(1,50,1,ctx.Position.Y.Offset)});
            for targetRef,targetRef in pairs(targetRef7)do
                if targetRef.Position.Y.Offset<ctx.Position.Y.Offset then
                    targetRef5(targetRef,0.4,{Position=UDim2.new(1,-250.0,1,targetRef.Position.Y.Offset+125)});
                end;
            end;
            task.wait(0.4);
            ctx:Destroy();
            table.remove(targetRef7,table.find(targetRef7,ctx));
            table.remove(targetRef6,1);
        end);
        if not ctx and#targetRef6>0 then
            targetRef6[1]:Destroy();
            table.remove(targetRef6,1);
        end;
    end;
end;

local function scanChildren(ctx)
    local temp1=ctx:gsub(" ",'');
    local temp2=targetRef0("Frame",{Name=temp1,Parent=targetRef1,ZIndex=1,Size=UDim2.new(0,500,0,300),Position=targetRef2.config[temp1..'Pos']and UDim2.new(0,targetRef2.config[temp1.."Pos"][1],0,targetRef2.config[temp1.."Pos"][2])or UDim2.new(0.5,-250.0,0.5,-150.0),BackgroundColor3=targetRef3.colors.white,ClipsDescendants=true});
    targetRef4(temp2);
    local targetRef4=setmetatable({instance=temp2},{__index=function(ctx,ctx)
        if ctx=='visible'then
            return temp2.Visible;elseif ctx=='text'then
            return temp2.Title.Text.Text;
        end;
    end,__newindex=function(ctx,targetRef,targetRef22)
        if targetRef=="visible"then
            temp2.Visible=targetRef22;elseif targetRef=="text"then
            temp2.Title.Text.Text=targetRef22;
        else
            rawset(ctx,targetRef,targetRef22);
        end;
    end});
    targetRef4.Delete=function()
        temp2:Destroy();
        targetRef4=nil;
    end;
    local targetRef1=targetRef0("UICorner",{Parent=temp2,CornerRadius=UDim.new(0,10)});
    local targetRef1=targetRef0("UIGradient",{Parent=temp2,Color=ColorSequence.new({ColorSequenceKeypoint.new(0,targetRef3.colors.frameStart),ColorSequenceKeypoint.new(1,targetRef3.colors.frameEnd)}),Rotation=45});
    local targetRef1=targetRef0('ImageButton',{Name="Title",Parent=temp2,ZIndex=3,BackgroundColor3=targetRef3.colors.title,Size=UDim2.new(0,150,0,30),Position=UDim2.new(0,340,0,15),AutoButtonColor=false,ScaleType=Enum.ScaleType.Fit});
    local temp3=targetRef0("UICorner",{Parent=targetRef1,CornerRadius=UDim.new(0,5)});
    local temp3=targetRef0('Frame',{Name="Border",Parent=targetRef1,ZIndex=2,BackgroundColor3=targetRef3.colors.titleBorder,Size=UDim2.new(1,2,1,2),Position=UDim2.new(0,-1.0,0,-1.0)});
    local temp4=targetRef0("UICorner",{Parent=temp3,CornerRadius=UDim.new(0,5)});
    local temp3=targetRef0("TextLabel",{Name='Text',Parent=targetRef1,ZIndex=4,BackgroundTransparency=1,Position=UDim2.new(0,5,0,0),Size=UDim2.new(0,140,0,30),FontFace=targetRef3.fonts.text,Text=ctx,TextColor3=targetRef3.colors.titleText,TextSize=15,TextWrapped=true});
    local ctx=targetRef0('Frame',{Name='Buttons',Parent=temp2,ZIndex=20,Position=UDim2.new(0,10,0,10),Size=UDim2.new(0,100,0,45),BackgroundColor3=targetRef3.colors.white});
    local temp3=targetRef0('UICorner',{Parent=ctx,CornerRadius=UDim.new(0,10)});
    local temp3=targetRef0('UIGradient',{Parent=ctx,Color=ColorSequence.new({ColorSequenceKeypoint.new(0,targetRef3.colors.buttonsStart),ColorSequenceKeypoint.new(1,targetRef3.colors.buttonsEnd)}),Rotation=45});
    local temp3=targetRef0("Frame",{Name="Border",Parent=ctx,ZIndex=19,Position=UDim2.new(0,-1.0,0,-1.0),Size=UDim2.new(1,2,1,2),BackgroundColor3=targetRef3.colors.buttonsBorder});
    local temp4=targetRef0("UICorner",{Parent=temp3,CornerRadius=UDim.new(0,10)});
    local temp3=targetRef0("ImageButton",{Name="Button",Parent=ctx,ZIndex=21,Position=UDim2.new(0.5,-12.0,0,10),Size=UDim2.new(0,25,0,25),BackgroundColor3=targetRef3.colors.buttonsButton,AutoButtonColor=false,ScaleType=Enum.ScaleType.Fit});
    local temp4=targetRef0("UICorner",{Parent=temp3,CornerRadius=UDim.new(1,0)});
    local temp4=targetRef0("ImageLabel",{Name="Icon",Parent=temp3,ZIndex=22,Position=UDim2.new(0,3,0,3),Size=UDim2.new(0,19,0,19),BackgroundTransparency=1,Image=targetRef3.images.buttonsButton,ImageColor3=targetRef3.colors.buttonsIcon,ScaleType=Enum.ScaleType.Fit});
    local temp4=targetRef0('ScrollingFrame',{Name='Inner',Parent=ctx,ZIndex=20,Position=UDim2.new(0,0,0,55),Size=UDim2.new(0,100,0,0),BackgroundTransparency=1,ScrollBarImageTransparency=1,ScrollBarThickness=0,AutomaticCanvasSize=Enum.AutomaticSize.targetRef9,CanvasSize=UDim2.new(0,0,0,0)});
    local temp5=targetRef0("UIListLayout",{Parent=temp4,Padding=UDim.new(0,15),HorizontalAlignment=Enum.HorizontalAlignment.Center,FillDirection=Enum.FillDirection.Vertical,SortOrder=Enum.SortOrder.LayoutOrder});
    local temp5=targetRef0("Frame",{Name='Tabs',Parent=temp2,ZIndex=1,BackgroundTransparency=1,Position=UDim2.new(0,10,0,15),Size=UDim2.new(0,480,0,275)});
    local temp6=targetRef0("ScrollingFrame",{Name='Inner',Parent=temp5,ZIndex=1,Position=UDim2.new(0,0,0,45),Size=UDim2.new(0,480,0,230),BackgroundTransparency=1,ScrollBarImageTransparency=1,ScrollBarThickness=0,ScrollingEnabled=false,AutomaticCanvasSize=Enum.AutomaticSize.targetRef9,CanvasSize=UDim2.new(0,0,0,0)});
    local temp7=targetRef0('UIListLayout',{Parent=temp6,Padding=UDim.new(0,0),HorizontalAlignment=Enum.HorizontalAlignment.Center,FillDirection=Enum.FillDirection.Vertical,SortOrder=Enum.SortOrder.LayoutOrder});
    local temp6=targetRef0('ImageLabel',{Name='TabIcon',Parent=temp5,ZIndex=2,BackgroundTransparency=1,Position=UDim2.new(0,105,0,5),Size=UDim2.new(0,25,0,25),ImageColor3=targetRef3.colors.text,ScaleType=Enum.ScaleType.Fit});
    local temp6=targetRef0("TextLabel",{Name="TabText",Parent=temp5,ZIndex=2,BackgroundTransparency=1,Position=UDim2.new(0,135,0,5),Size=UDim2.new(0,100,0,25),FontFace=targetRef3.fonts.text,TextColor3=targetRef3.colors.text,TextXAlignment=Enum.TextXAlignment.Left,TextSize=15,TextWrapped=true,Text=""});
    targetRef5(ctx,temp3);
    targetRef6(temp2,targetRef1);
    targetRef4.AddTab=function(ctx,targetRef5)
        local targetRef6=temp1..":"..ctx:gsub(" ",'');
        local targetRef1=targetRef0("Frame",{Name=targetRef6,Parent=temp2.Tabs.Inner,ZIndex=1,BackgroundTransparency=1,Size=UDim2.new(0,480,0,230),BackgroundColor3=targetRef3.colors.white});
        local temp1=setmetatable({instance=targetRef1},{__index=function(ctx,ctx)
            if ctx=='visible'then
                return targetRef4.Buttons.Inner:FindFirstChild(targetRef6).Visible;elseif ctx=="text"then
                return targetRef4.Buttons.Inner:FindFirstChild(targetRef6):GetAttribute('TabName');elseif ctx=="icon"then
                return targetRef4.Buttons.Inner:FindFirstChild(targetRef6).Image;
            end;
        end,__newindex=function(ctx,targetRef,targetRef22)
            if targetRef=='visible'then
                targetRef4.Buttons.Inner:FindFirstChild(targetRef6).Visible=targetRef22;elseif targetRef=="text"then
                targetRef4.Buttons.Inner:FindFirstChild(targetRef6):SetAttribute('TabName',targetRef22);elseif targetRef=="icon"then
                targetRef4.Buttons.Inner:FindFirstChild(targetRef6).Image=targetRef22;
            else
                rawset(ctx,targetRef,targetRef22);
            end;
        end});
        temp1.Delete=function()
            targetRef1:Destroy();
            targetRef4.Buttons.Inner:FindFirstChild(targetRef6):Destroy();
            temp1=nil;
        end;
        local targetRef4=targetRef0("Frame",{Name="Collum1",Parent=targetRef1,ZIndex=3,Position=UDim2.new(0,1,0,1),Size=UDim2.new(0,233,0,228),BackgroundColor3=targetRef3.colors.white});
        local temp3=targetRef0('UICorner',{Parent=targetRef4,CornerRadius=UDim.new(0,5)});
        local temp3=targetRef0("UIGradient",{Parent=targetRef4,Color=ColorSequence.new({ColorSequenceKeypoint.new(0,targetRef3.colors.tabStart),ColorSequenceKeypoint.new(1,targetRef3.colors.tabEnd)}),Rotation=90});
        local temp3=targetRef0("Frame",{Name='Border',Parent=targetRef4,ZIndex=2,Position=UDim2.new(0,-1.0,0,-1.0),Size=UDim2.new(1,2,1,2),BackgroundColor3=targetRef3.colors.tabBorder});
        local temp5=targetRef0("UICorner",{Parent=temp3,CornerRadius=UDim.new(0,5)});
        local temp3=targetRef0("ScrollingFrame",{Name='Inner',Parent=targetRef4,ZIndex=3,Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,ScrollBarImageTransparency=1,ScrollBarThickness=0,AutomaticCanvasSize=Enum.AutomaticSize.targetRef9,CanvasSize=UDim2.new(0,0,0,0)});
        local temp5=targetRef0('UIListLayout',{Parent=temp3,Padding=UDim.new(0,5),HorizontalAlignment=Enum.HorizontalAlignment.Center,FillDirection=Enum.FillDirection.Vertical,SortOrder=Enum.SortOrder.LayoutOrder});
        local temp5=targetRef0("Frame",{Name="Gap",Parent=temp3,ZIndex=1,BackgroundTransparency=1,Size=UDim2.new(0,200,0,0),LayoutOrder=-9.0E7});
        local temp5=targetRef0("Frame",{Name='Gap1',Parent=temp3,ZIndex=1,BackgroundTransparency=1,Size=UDim2.new(0,200,0,0),LayoutOrder=9e7});
        local temp3=targetRef4:Clone();
        temp3.Parent=targetRef1;
        temp3.Name="Collum2";
        temp3.Position=UDim2.new(0,245,0,1);
        local targetRef4=targetRef0("ImageButton",{Name=targetRef6,Parent=temp4,ZIndex=21,Size=UDim2.new(0,25,0,25),BackgroundTransparency=1,ImageColor3=#temp4:GetChildren()==1 and targetRef3.colors.tabButtonSelected or targetRef3.colors.tabButtonUnselected,Image=targetRef5,AutoButtonColor=false,ScaleType=Enum.ScaleType.Fit});
        targetRef4:SetAttribute('TabName',ctx);
        local ctx=targetRef0('Frame',{Name='Selected',Parent=targetRef4,ZIndex=21,BackgroundColor3=targetRef3.colors.tabButtonSelected,Position=UDim2.new(0,-38.0,0,0),Size=UDim2.new(0,2,0,25),Visible=#temp4:GetChildren()==2});
        _(targetRef4,temp2);
        temp1.AddSection=function(ctx,targetRef4)
            local _=targetRef6..':'..ctx:gsub(' ','');
            local targetRef5=targetRef0('Frame',{Name=_,Parent=targetRef1['Collum'..tostring(targetRef4)].Inner,ZIndex=5,Size=UDim2.new(0,221,0,50),BackgroundColor3=targetRef3.colors.white});
            targetRef5:SetAttribute("isExpanded",true);
            local targetRef4=setmetatable({instance=targetRef5},{__index=function(ctx,ctx)
                if ctx=="visible"then
                    return targetRef5.Visible;elseif ctx=='text'then
                    return targetRef5.Text.Text;
                end;
            end,__newindex=function(ctx,targetRef,targetRef22)
                if targetRef=='visible'then
                    targetRef5.Visible=targetRef22;elseif targetRef=="text"then
                    targetRef5.Text.Text=targetRef22;
                else
                    rawset(ctx,targetRef,targetRef22);
                end;
            end});
            targetRef4.Delete=function()
                targetRef5:Destroy();
                targetRef4=nil;
            end;
            local targetRef6=targetRef0('UICorner',{Parent=targetRef5,CornerRadius=UDim.new(0,5)});
            local targetRef6=targetRef0('UIGradient',{Parent=targetRef5,Color=ColorSequence.new({ColorSequenceKeypoint.new(0,targetRef3.colors.sectionStart),ColorSequenceKeypoint.new(1,targetRef3.colors.sectionEnd)}),Rotation=90});
            local targetRef6=targetRef0("Frame",{Name='Border',Parent=targetRef5,ZIndex=4,Position=UDim2.new(0,-1.0,0,-1.0),Size=UDim2.new(1,2,1,2),BackgroundColor3=targetRef3.colors.sectionBorder});
            local targetRef1=targetRef0("UICorner",{Parent=targetRef6,CornerRadius=UDim.new(0,5)});
            local targetRef6=targetRef0("Frame",{Name='TopBorder',Parent=targetRef5,ZIndex=6,Position=UDim2.new(0,5,0,35),Size=UDim2.new(0,211,0,1),BackgroundColor3=targetRef3.colors.text,BorderSizePixel=0});
            local targetRef6=targetRef0('ImageButton',{Name='Button',Parent=targetRef5,ZIndex=6,BackgroundTransparency=1,Position=UDim2.new(0,195,0,15),Size=UDim2.new(0,15,0,15),Image=targetRef3.images.x,ImageColor3=targetRef3.colors.text,AutoButtonColor=false,ScaleType=Enum.ScaleType.Fit});
            local targetRef1=targetRef0('TextLabel',{Name='Text',Parent=targetRef5,ZIndex=6,BackgroundTransparency=1,Position=UDim2.new(0,7,0,10),Size=UDim2.new(0,150,0,25),FontFace=targetRef3.fonts.text,Text=ctx,TextColor3=targetRef3.colors.text,TextSize=15,TextXAlignment=Enum.TextXAlignment.Left,TextWrapped=true});
            local ctx=targetRef0("Frame",{Name="Inner",Parent=targetRef5,ZIndex=6,Position=UDim2.new(0,0,0,40),Size=UDim2.new(1,0,1,-45.0),BackgroundTransparency=1,ClipsDescendants=true});
            local targetRef1=targetRef0("Frame",{Name="Gap",Parent=ctx,ZIndex=1,BackgroundTransparency=1,Size=UDim2.new(0,200,0,0),LayoutOrder=-9.0E7});
            local targetRef1=targetRef0("UIListLayout",{Parent=ctx,Padding=UDim.new(0,5),HorizontalAlignment=Enum.HorizontalAlignment.Center,FillDirection=Enum.FillDirection.Vertical,SortOrder=Enum.SortOrder.LayoutOrder});
            local targetRef1=targetRef0('ImageButton',{Name="SearchButton",Parent=targetRef5,ZIndex=6,BackgroundTransparency=1,Position=UDim2.new(0,175,0,15),Size=UDim2.new(0,15,0,15),Image=targetRef3.images.search,ImageColor3=targetRef3.colors.text,AutoButtonColor=false,ScaleType=Enum.ScaleType.Fit});
            local temp1=targetRef0('Frame',{Name="SearchBar",Parent=targetRef1,ZIndex=7,BackgroundColor3=targetRef3.colors.black,BackgroundTransparency=0.7,Position=UDim2.new(0,-5.0,0,0),Size=UDim2.new(0,0,0,15)});
            local temp2=targetRef0("UICorner",{Parent=temp1,CornerRadius=UDim.new(0,5)});
            local temp2=targetRef0("TextBox",{Name='Input',Parent=temp1,ZIndex=8,BackgroundTransparency=1,Size=UDim2.new(1,-10.0,1,0),Position=UDim2.new(0,5,0,0),FontFace=targetRef3.fonts.text,Text="",TextColor3=targetRef3.colors.text2,TextSize=10,TextXAlignment=Enum.TextXAlignment.Right,TextWrapped=true});
            targetRef8(targetRef5,targetRef1,temp1);
            targetRef9(targetRef5,targetRef6);
            targetRef4.AddToggle=function(targetRef,targetRef22)
                local targetRef24=_..":"..targetRef:gsub(" ","");
                if targetRef2.config[targetRef24]==nil then
                    targetRef2.config[targetRef24]=targetRef22;
                end;
                targetRef10(targetRef5,35);
                local targetRef22=targetRef0('Frame',{Name=targetRef24,Parent=ctx,ZIndex=6,BackgroundColor3=targetRef3.colors.black,BackgroundTransparency=0.7,Size=UDim2.new(0,200,0,30),ClipsDescendants=true});
                targetRef22:SetAttribute("locked",false);
                local ctx=setmetatable({instance=targetRef22},{__index=function(ctx,ctx)
                    if ctx=='state'then
                        return targetRef2.config[targetRef24];elseif ctx=="text"then
                        return targetRef22.Text.Text;elseif ctx=='visible'then
                        return targetRef22.Visible;elseif ctx=='locked'then
                        return targetRef22:GetAttribute('locked');elseif ctx=="key"then
                        return targetRef2.config[targetRef24.."Key"];
                    end;
                end,__newindex=function(ctx,targetRef,targetRef4)
                    if targetRef=="state"then
                        targetRef2.config[targetRef24]=targetRef4;
                        targetRef11(targetRef22,targetRef24,ctx.OnClick);elseif targetRef=="text"then
                        targetRef22.Text.Text=targetRef4;elseif targetRef=='visible'then
                        targetRef12(targetRef22,targetRef4);elseif targetRef=="locked"then
                        targetRef22:SetAttribute("locked",targetRef4);
                        targetRef22.Toggle.Circle.BackgroundColor3=targetRef4 and targetRef3.colors.handleLocked or targetRef3.colors.handle;elseif targetRef=='key'then
                        targetRef2.config[targetRef24..'Key']=targetRef4;
                        targetRef22.KeyBind.KeyBind.Text=targetRef4;
                    else
                        rawset(ctx,targetRef,targetRef4);
                    end;
                end});
                ctx.Update=function()
                    targetRef11(targetRef22,targetRef24,ctx.OnClick);
                end;
                ctx.Delete=function()
                    targetRef13(targetRef22);
                    ctx=nil;
                end;
                local targetRef4=targetRef0('UICorner',{Parent=targetRef22,CornerRadius=UDim.new(0,5)});
                local targetRef4=targetRef0('TextLabel',{Name='Text',Parent=targetRef22,ZIndex=7,BackgroundTransparency=1,Position=UDim2.new(0,10,0,5),Size=UDim2.new(0,180,0,20),FontFace=targetRef3.fonts.text,Text=targetRef,TextColor3=targetRef3.colors.text,TextSize=12,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left});
                local targetRef=targetRef0("ImageButton",{Name="Toggle",Parent=targetRef22,ZIndex=7,BackgroundColor3=targetRef3.colors.fill,Position=UDim2.new(0,165,0,8),Size=UDim2.new(0,30,0,14),AutoButtonColor=false,ScaleType=Enum.ScaleType.Fit});
                local targetRef4=targetRef0("UICorner",{Parent=targetRef,CornerRadius=UDim.new(1,0)});
                local targetRef4=targetRef0('Frame',{Name="Circle",Parent=targetRef,ZIndex=8,BackgroundColor3=targetRef3.colors.handle,Position=UDim2.new(0,17,0,1),Size=UDim2.new(0,12,0,12)});
                local targetRef23=targetRef0('UICorner',{Parent=targetRef4,CornerRadius=UDim.new(1,0)});
                local targetRef4=targetRef0('Frame',{Name="KeyBind",Parent=targetRef22,ZIndex=7,BackgroundColor3=targetRef3.colors.black,BackgroundTransparency=0.8,Size=UDim2.new(0,180,0,20),Position=UDim2.new(0,10,0,35)});
                local targetRef22=targetRef0('UICorner',{Parent=targetRef4,CornerRadius=UDim.new(0,5)});
                local targetRef22=targetRef0('TextButton',{Name='KeyBind',Parent=targetRef4,ZIndex=9,BackgroundColor3=targetRef3.colors.textField,Position=UDim2.new(0,110,0,4),Size=UDim2.new(0,60,0,12),FontFace=targetRef3.fonts.text,Text=targetRef2.config[targetRef24..'Key']or"",TextColor3=targetRef3.colors.text2,TextSize=8,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Center,AutoButtonColor=false});
                local targetRef23=targetRef0("UICorner",{Parent=targetRef22,CornerRadius=UDim.new(0,5)});
                local targetRef23=targetRef0('Frame',{Name="Border",Parent=targetRef22,ZIndex=8,Position=UDim2.new(0,-1.0,0,-1.0),Size=UDim2.new(1,2,1,2),BackgroundColor3=targetRef3.colors.textFieldBorder});
                local targetRef17=targetRef0('UICorner',{Parent=targetRef23,CornerRadius=UDim.new(0,5)});
                local targetRef23=targetRef0("TextLabel",{Name='Text',Parent=targetRef4,ZIndex=7,BackgroundTransparency=1,Position=UDim2.new(0,10,0,0),Size=UDim2.new(0,80,0,20),FontFace=targetRef3.fonts.text,Text="KeyBind",TextColor3=targetRef3.colors.text,TextSize=10,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left});
                targetRef14(targetRef,targetRef24,ctx,targetRef22);
                ctx.OnClick=function(ctx)
                end;
                return ctx;
            end;
            targetRef4.AddButton=function(targetRef)
                local targetRef22=_..":"..targetRef:gsub(" ","");
                targetRef10(targetRef5,35);
                local targetRef24=targetRef0('Frame',{Name=targetRef22,Parent=ctx,ZIndex=6,BackgroundColor3=targetRef3.colors.black,BackgroundTransparency=0.7,Size=UDim2.new(0,200,0,30),ClipsDescendants=true});
                targetRef24:SetAttribute('locked',false);
                local ctx=setmetatable({instance=targetRef24},{__index=function(ctx,ctx)
                    if ctx=='text'then
                        return targetRef24.Text.Text;elseif ctx=='visible'then
                        return targetRef24.Visible;elseif ctx=="locked"then
                        return targetRef24:GetAttribute('locked');elseif ctx=="key"then
                        return targetRef2.config[targetRef22.."Key"];
                    end;
                end,__newindex=function(ctx,targetRef,targetRef4)
                    if targetRef=="text"then
                        targetRef24.Text.Text=targetRef4;elseif targetRef=='visible'then
                        targetRef12(targetRef24,targetRef4);elseif targetRef=="locked"then
                        targetRef24:SetAttribute("locked",targetRef4);
                        targetRef24.BackgroundColor3=targetRef4 and targetRef3.colors.buttonLocked or targetRef3.colors.button;
                        targetRef24.Border.BackgroundColor3=targetRef4 and targetRef3.colors.buttonBorderLocked or targetRef3.colors.buttonBorder;
                        targetRef24.Text.TextColor3=targetRef4 and targetRef3.colors.buttonTextLocked or targetRef3.colors.text;elseif targetRef=='key'then
                        targetRef24.Keybind.Keybind.Text=targetRef4;
                        targetRef2.config[targetRef22.."Key"]=targetRef4;
                    else
                        rawset(ctx,targetRef,targetRef4);
                    end;
                end});
                ctx.Delete=function()
                    targetRef13(targetRef24);
                    ctx=nil;
                end;
                local targetRef4=targetRef0("UICorner",{Parent=targetRef24,CornerRadius=UDim.new(0,5)});
                local targetRef4=targetRef0("TextLabel",{Name="Text",Parent=targetRef24,ZIndex=7,BackgroundTransparency=1,Position=UDim2.new(0,10,0,5),Size=UDim2.new(0,180,0,20),FontFace=targetRef3.fonts.text,Text=targetRef,TextColor3=targetRef3.colors.text,TextSize=12,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left});
                local targetRef=targetRef0("ImageButton",{Name="Button",Parent=targetRef24,ZIndex=8,BackgroundColor3=targetRef3.colors.button,Position=UDim2.new(0,150,0,7),Size=UDim2.new(0,44,0,16),AutoButtonColor=false,ScaleType=Enum.ScaleType.Fit});
                local targetRef4=targetRef0('UICorner',{Parent=targetRef,CornerRadius=UDim.new(0,5)});
                local targetRef4=targetRef0('Frame',{Name='Border',Parent=targetRef,ZIndex=7,Position=UDim2.new(0,-1.0,0,-1.0),Size=UDim2.new(1,2,1,2),BackgroundColor3=targetRef3.colors.buttonBorder});
                local targetRef23=targetRef0("UICorner",{Parent=targetRef4,CornerRadius=UDim.new(0,5)});
                local targetRef4=targetRef0('Frame',{Name='KeyBind',Parent=targetRef24,ZIndex=7,BackgroundColor3=targetRef3.colors.black,BackgroundTransparency=0.8,Size=UDim2.new(0,180,0,20),Position=UDim2.new(0,10,0,35)});
                local targetRef24=targetRef0("UICorner",{Parent=targetRef4,CornerRadius=UDim.new(0,5)});
                local targetRef24=targetRef0('TextButton',{Name='KeyBind',Parent=targetRef4,ZIndex=9,BackgroundColor3=targetRef3.colors.textField,Position=UDim2.new(0,110,0,4),Size=UDim2.new(0,60,0,12),FontFace=targetRef3.fonts.text,Text=targetRef2.config[targetRef22.."Key"]or"",TextColor3=targetRef3.colors.text2,TextSize=8,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Center,AutoButtonColor=false});
                local targetRef23=targetRef0("UICorner",{Parent=targetRef24,CornerRadius=UDim.new(0,5)});
                local targetRef23=targetRef0('Frame',{Name="Border",Parent=targetRef24,ZIndex=8,Position=UDim2.new(0,-1.0,0,-1.0),Size=UDim2.new(1,2,1,2),BackgroundColor3=targetRef3.colors.textFieldBorder});
                local targetRef17=targetRef0('UICorner',{Parent=targetRef23,CornerRadius=UDim.new(0,5)});
                local targetRef23=targetRef0('TextLabel',{Name='Text',Parent=targetRef4,ZIndex=7,BackgroundTransparency=1,Position=UDim2.new(0,10,0,0),Size=UDim2.new(0,80,0,20),FontFace=targetRef3.fonts.text,Text="KeyBind",TextColor3=targetRef3.colors.text,TextSize=10,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left});
                targetRef15(targetRef,targetRef22,ctx,targetRef24);
                ctx.OnClick=function()
                end;
                return ctx;
            end;
            targetRef4.AddSlider=function(targetRef,targetRef22,targetRef24,targetRef4,targetRef23,targetRef25)
                local targetRef27=_..":"..targetRef:gsub(" ","");
                targetRef2.config[targetRef27]=targetRef2.config[targetRef27]or targetRef22;
                targetRef10(targetRef5,50);
                local targetRef22=targetRef0('Frame',{Name=targetRef27,Parent=ctx,ZIndex=6,BackgroundColor3=targetRef3.colors.black,BackgroundTransparency=0.7,Size=UDim2.new(0,200,0,45)});
                targetRef22:SetAttribute("locked",false);
                local ctx=setmetatable({instance=targetRef22},{__index=function(ctx,ctx)
                    if ctx=="value"then
                        return targetRef2.config[targetRef27];elseif ctx=='text'then
                        return targetRef22.Text.Text;elseif ctx=='visible'then
                        return targetRef22.Visible;elseif ctx=='locked'then
                        return targetRef22:GetAttribute("locked");
                    end;
                end,__newindex=function(ctx,targetRef,targetRef17)
                    if targetRef=='value'then
                        targetRef2.config[targetRef27]=targetRef17;
                        targetRef16(targetRef22,targetRef27,targetRef24,targetRef4,targetRef23,ctx.OnChange);elseif targetRef=='text'then
                        targetRef22.Text.Text=targetRef17;elseif targetRef=="visible"then
                        targetRef12(targetRef22,targetRef17);elseif targetRef=="locked"then
                        targetRef22:SetAttribute("locked",targetRef17);
                        targetRef22.Slider.Handle.BackgroundColor3=targetRef17 and targetRef3.colors.handleLocked or targetRef3.colors.handle;
                        targetRef22.Val.TextEditable=not targetRef17;
                    else
                        rawset(ctx,targetRef,targetRef17);
                    end;
                end});
                ctx.Update=function()
                    targetRef16(targetRef22,targetRef27,targetRef24,targetRef4,targetRef23,ctx.OnChange);
                end;
                ctx.Delete=function()
                    targetRef13(targetRef22);
                    ctx=nil;
                end;
                local targetRef13=targetRef0("UICorner",{Parent=targetRef22,CornerRadius=UDim.new(0,5)});
                local targetRef13=targetRef0("TextLabel",{Name="Text",Parent=targetRef22,ZIndex=7,BackgroundTransparency=1,Position=UDim2.new(0,10,0,5),Size=UDim2.new(0,130,0,20),FontFace=targetRef3.fonts.text,Text=targetRef,TextColor3=targetRef3.colors.text,TextSize=12,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left});
                local targetRef=targetRef0("TextBox",{Name="Val",Parent=targetRef22,ZIndex=7,BackgroundTransparency=1,Position=UDim2.new(0,140,0,5),Size=UDim2.new(0,50,0,20),FontFace=targetRef3.fonts.text,Text="",TextColor3=targetRef3.colors.text2,TextSize=12,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Right});
                local targetRef13=targetRef0('Frame',{Name='Slider',Parent=targetRef22,ZIndex=7,BackgroundColor3=targetRef3.colors.background,Position=UDim2.new(0,10,0,30),Size=UDim2.new(0,180,0,5)});
                local _=targetRef0("UICorner",{Parent=targetRef13,CornerRadius=UDim.new(0,5)});
                local _=targetRef0("Frame",{Name="Fill",Parent=targetRef13,ZIndex=8,BackgroundColor3=targetRef3.colors.fill,Size=UDim2.new(1,0,1,0)});
                local targetRef13=targetRef0("UICorner",{Parent=_,CornerRadius=UDim.new(0,5)});
                local targetRef13=targetRef0("ImageButton",{Name="Handle",Parent=_,ZIndex=9,BackgroundColor3=targetRef3.colors.handle,Position=UDim2.new(1,-5.0,0,-2.0),Size=UDim2.new(0,10,0,10),AutoButtonColor=false,ScaleType=Enum.ScaleType.Fit});
                local _=targetRef0("UICorner",{Parent=targetRef13,CornerRadius=UDim.new(1,0)});
                targetRef17(targetRef22,targetRef13,targetRef,targetRef24,targetRef4,targetRef23,targetRef25,ctx);
                ctx.OnChange=function(ctx)
                end;
                return ctx;
            end;
            targetRef4.AddTextBox=function(targetRef,targetRef22)
                local targetRef24=_..":"..targetRef:gsub(' ',"");
                targetRef2.config[targetRef24]=targetRef2.config[targetRef24]or targetRef22;
                targetRef10(targetRef5,65);
                local targetRef22=targetRef0('Frame',{Name=targetRef24,Parent=ctx,ZIndex=6,BackgroundColor3=targetRef3.colors.black,BackgroundTransparency=0.7,Size=UDim2.new(0,200,0,60)});
                local ctx=setmetatable({instance=targetRef22},{__index=function(ctx,ctx)
                    if ctx=="value"then
                        return targetRef2.config[targetRef24];elseif ctx=='text'then
                        return targetRef22.Text.Text;elseif ctx=="body"then
                        return targetRef22.TextBox.Val.Text;elseif ctx=="visible"then
                        return targetRef22.Visible;elseif ctx=='locked'then
                        return not targetRef22.TextEditable;
                    end;
                end,__newindex=function(ctx,targetRef,targetRef4)
                    if targetRef=='value'then
                        targetRef2.config[targetRef24]=targetRef4;
                        targetRef22.TextBox.Val.Text=targetRef4;
                        targetRef18(targetRef22,targetRef24,ctx.OnFocusLost);elseif targetRef=="text"then
                        targetRef22.Text.Text=targetRef4;elseif targetRef=='body'then
                        targetRef22.TextBox.Val.Text=targetRef4;elseif targetRef=="visible"then
                        targetRef12(targetRef22,targetRef4);elseif targetRef=='locked'then
                        targetRef22.TextEditable=not targetRef4;
                        targetRef22.Border.BackgroundColor3=targetRef4 and targetRef3.colors.buttonBorderLocked or targetRef3.colors.buttonBorder;
                    else
                        rawset(ctx,targetRef,targetRef4);
                    end;
                end});
                ctx.Update=function()
                    targetRef18(targetRef22,targetRef24,ctx.OnFocusLost);
                end;
                ctx.Delete=function()
                    targetRef13(targetRef22);
                    ctx=nil;
                end;
                local targetRef4=targetRef0("UICorner",{Parent=targetRef22,CornerRadius=UDim.new(0,5)});
                local targetRef4=targetRef0("TextLabel",{Name='Text',Parent=targetRef22,ZIndex=7,BackgroundTransparency=1,Position=UDim2.new(0,10,0,5),Size=UDim2.new(0,180,0,20),FontFace=targetRef3.fonts.text,Text=targetRef,TextColor3=targetRef3.colors.text,TextSize=12,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left});
                local targetRef=targetRef0("Frame",{Name='TextBox',Parent=targetRef22,ZIndex=8,BackgroundColor3=targetRef3.colors.button,Position=UDim2.new(0,10,0,30),Size=UDim2.new(0,180,0,20)});
                local targetRef22=targetRef0('UICorner',{Parent=targetRef,CornerRadius=UDim.new(0,5)});
                local targetRef22=targetRef0('Frame',{Name="Border",Parent=targetRef,ZIndex=7,Position=UDim2.new(0,-1.0,0,-1.0),Size=UDim2.new(1,2,1,2),BackgroundColor3=targetRef3.colors.buttonBorder});
                local targetRef4=targetRef0('UICorner',{Parent=targetRef22,CornerRadius=UDim.new(0,5)});
                local targetRef22=targetRef0("TextBox",{Name='Val',Parent=targetRef,ZIndex=9,BackgroundTransparency=1,Position=UDim2.new(0,5,0,0),Size=UDim2.new(0,170,0,20),FontFace=targetRef3.fonts.text,Text=targetRef2.config[targetRef24]or"",TextColor3=targetRef3.colors.text2,TextSize=12,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left});
                targetRef19(targetRef22,targetRef24,ctx);
                ctx.OnFocusLost=function(ctx)
                end;
                return ctx;
            end;
            targetRef4.AddKeyBind=function(targetRef,targetRef22)
                local targetRef24=_..':'..targetRef:gsub(' ',"");
                targetRef2.config[targetRef24]=targetRef2.config[targetRef24]or targetRef22;
                targetRef10(targetRef5,35);
                local targetRef22=targetRef0('Frame',{Name=targetRef24,Parent=ctx,ZIndex=6,BackgroundColor3=targetRef3.colors.black,BackgroundTransparency=0.7,Size=UDim2.new(0,200,0,30)});
                targetRef22:SetAttribute("locked",false);
                local ctx=setmetatable({instance=targetRef22},{__index=function(ctx,ctx)
                    if ctx=='key'then
                        return targetRef2.config[targetRef24];elseif ctx=='text'then
                        return targetRef22.Text.Text;elseif ctx=="visible"then
                        return targetRef22.Visible;elseif ctx=='locked'then
                        return targetRef22:GetAttribute('locked');
                    end;
                end,__newindex=function(ctx,targetRef,targetRef4)
                    if targetRef=='key'then
                        targetRef2.config[targetRef24]=targetRef4;
                        targetRef20(targetRef22,targetRef24,ctx.OnPress);elseif targetRef=="text"then
                        targetRef22.Text.Text=targetRef4;elseif targetRef=='visible'then
                        targetRef12(targetRef22,targetRef4);elseif targetRef=="locked"then
                        targetRef22:SetAttribute("locked",targetRef4);
                        targetRef22.KeyBind.BackgroundColor3=targetRef4 and targetRef3.colors.buttonLocked or targetRef3.colors.button;
                        targetRef22.KeyBind.Border.BackgroundColor3=targetRef4 and targetRef3.colors.buttonBorderLocked or targetRef3.colors.buttonBorder;
                    else
                        rawset(ctx,targetRef,targetRef4);
                    end;
                end});
                ctx.Update=function()
                    targetRef20(targetRef22,targetRef24,ctx.OnPress);
                end;
                ctx.Delete=function()
                    targetRef13(targetRef22);
                    ctx=nil;
                end;
                local targetRef4=targetRef0("UICorner",{Parent=targetRef22,CornerRadius=UDim.new(0,5)});
                local targetRef4=targetRef0('TextLabel',{Name='Text',Parent=targetRef22,ZIndex=7,BackgroundTransparency=1,Position=UDim2.new(0,10,0,5),Size=UDim2.new(0,100,0,20),FontFace=targetRef3.fonts.text,Text=targetRef,TextColor3=targetRef3.colors.text,TextSize=12,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left});
                local targetRef=targetRef0("TextButton",{Name="KeyBind",Parent=targetRef22,ZIndex=8,BackgroundColor3=targetRef3.colors.button,Position=UDim2.new(0,115,0,7),Size=UDim2.new(0,80,0,16),FontFace=targetRef3.fonts.text,Text=targetRef2.config[targetRef24],TextColor3=targetRef3.colors.text2,TextSize=10,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Center,AutoButtonColor=false});
                local targetRef22=targetRef0("UICorner",{Parent=targetRef,CornerRadius=UDim.new(0,5)});
                local targetRef22=targetRef0('Frame',{Name='Border',Parent=targetRef,ZIndex=7,Position=UDim2.new(0,-1.0,0,-1.0),Size=UDim2.new(1,2,1,2),BackgroundColor3=targetRef3.colors.buttonBorder});
                local targetRef4=targetRef0("UICorner",{Parent=targetRef22,CornerRadius=UDim.new(0,5)});
                targetRef21(targetRef,targetRef24,ctx);
                ctx.OnPress=function(ctx)
                end;
                return ctx;
            end;
            targetRef4.AddLabel=function(targetRef)
                local targetRef22=_..':'..targetRef:gsub(" ",'');
                targetRef10(targetRef5,35);
                local targetRef24=targetRef0('Frame',{Name=targetRef22,Parent=ctx,ZIndex=6,BackgroundColor3=targetRef3.colors.black,BackgroundTransparency=0.7,Size=UDim2.new(0,200,0,30)});
                local ctx=setmetatable({instance=targetRef24},{__index=function(ctx,ctx)
                    if ctx=='text'then
                        return targetRef24.Text.Text;elseif ctx=='visible'then
                        return targetRef24.Visible;
                    end;
                end,__newindex=function(ctx,targetRef,targetRef22)
                    if targetRef=="text"then
                        targetRef24.Text.Text=targetRef22;elseif targetRef=='visible'then
                        targetRef12(targetRef24,targetRef22);
                    else
                        rawset(ctx,targetRef,targetRef22);
                    end;
                end});
                ctx.Delete=function()
                    targetRef13(targetRef24);
                    ctx=nil;
                end;
                local targetRef22=targetRef0('UICorner',{Parent=targetRef24,CornerRadius=UDim.new(0,5)});
                local targetRef22=targetRef0('TextLabel',{Name="Text",Parent=targetRef24,ZIndex=7,BackgroundTransparency=1,Position=UDim2.new(0,10,0,5),Size=UDim2.new(0,180,0,20),FontFace=targetRef3.fonts.text,Text=targetRef,TextColor3=targetRef3.colors.text,TextSize=12,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left});
                return ctx;
            end;
            targetRef4.AddDropDown=function(targetRef,targetRef4,targetRef17)
                local targetRef16=_..':'..targetRef:gsub(" ",'');
                targetRef2.config[targetRef16]=targetRef2.config[targetRef16]or targetRef4;
                targetRef10(targetRef5,65);
                local targetRef4=targetRef0("Frame",{Name=targetRef,Parent=ctx,ZIndex=6,BackgroundColor3=targetRef3.colors.black,BackgroundTransparency=0.7,Size=UDim2.new(0,200,0,60)});
                targetRef4:SetAttribute('isExpanded',false);
                local ctx=setmetatable({instance=targetRef4},{__index=function(ctx,ctx)
                    if ctx=="value"then
                        return targetRef2.config[targetRef16];elseif ctx=='text'then
                        return targetRef4.Text.Text;elseif ctx=='options'then
                        local ctx={};
                        for targetRef,targetRef in pairs(targetRef4.Inner:GetChildren())do
                            if targetRef:IsA("UIListLayout")then
                                continue;
                            end;
                            ctx:insert(targetRef.Text);
                        end;
                        return ctx;elseif ctx=='visible'then
                        return targetRef4.Visible;elseif ctx=='locked'then
                        return not targetRef4.DropDown.Button.Visible;
                    end;
                end,__newindex=function(ctx,targetRef,targetRef24)
                    if targetRef=='text'then
                        targetRef4.Text.Text=targetRef24;
                        targetRef22(targetRef4,targetRef16,ctx.OnClick);elseif targetRef=='value'then
                        targetRef2.config[targetRef16]=targetRef24;elseif targetRef=="visible"then
                        targetRef12(targetRef4,targetRef24);elseif targetRef=="locked"then
                        targetRef4.DropDown.Button.Visible=not targetRef24;
                    else
                        rawset(ctx,targetRef,targetRef24);
                    end;
                end});
                ctx.Update=function()
                    targetRef22(targetRef4,targetRef16,ctx.OnClick);
                end;
                ctx.Delete=function()
                    targetRef13(targetRef4);
                    ctx=nil;
                end;
                local targetRef22=targetRef0('UICorner',{Parent=targetRef4,CornerRadius=UDim.new(0,5)});
                local targetRef22=targetRef0('TextLabel',{Name='Text',Parent=targetRef4,ZIndex=7,BackgroundTransparency=1,Position=UDim2.new(0,10,0,5),Size=UDim2.new(0,180,0,20),FontFace=targetRef3.fonts.text,Text=targetRef,TextColor3=targetRef3.colors.text,TextSize=12,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left});
                local targetRef=targetRef0('Frame',{Name='DropDown',Parent=targetRef4,ZIndex=8,BackgroundColor3=targetRef3.colors.button,Position=UDim2.new(0,10,0,30),Size=UDim2.new(0,180,0,20)});
                local targetRef22=targetRef0('UICorner',{Parent=targetRef,CornerRadius=UDim.new(0,5)});
                local targetRef22=targetRef0('Frame',{Name="Border",Parent=targetRef,ZIndex=7,Position=UDim2.new(0,-1.0,0,-1.0),Size=UDim2.new(1,2,1,2),BackgroundColor3=targetRef3.colors.buttonBorder});
                local targetRef13=targetRef0('UICorner',{Parent=targetRef22,CornerRadius=UDim.new(0,5)});
                local targetRef22=targetRef0('Frame',{Name='Inner',Parent=targetRef,ZIndex=8,Position=UDim2.new(0,10,0,0),Size=UDim2.new(0,170,1,0),BackgroundTransparency=1,ClipsDescendants=true});
                local targetRef13=targetRef0("UIListLayout",{Parent=targetRef22,Padding=UDim.new(0,5),HorizontalAlignment=Enum.HorizontalAlignment.Left,FillDirection=Enum.FillDirection.Vertical,SortOrder=Enum.SortOrder.LayoutOrder});
                local targetRef13=targetRef0('ImageButton',{Name="Button",Parent=targetRef,ZIndex=9,BackgroundTransparency=1,Image=targetRef3.images.plus,Position=UDim2.new(0,160,0,3),Size=UDim2.new(0,14,0,14),ImageColor3=targetRef3.colors.text2,AutoButtonColor=false,ScaleType=Enum.ScaleType.Fit});
                for ctx,ctx in pairs(targetRef17)do
                    local targetRef=targetRef0('ImageButton',{Name=string.gsub(ctx,' ',''),Parent=targetRef22,ZIndex=9,BackgroundColor3=targetRef3.colors.black,BackgroundTransparency=targetRef2.config[targetRef16]==ctx and 1 or 0.7,Size=UDim2.new(0,140,0,20),Visible=targetRef2.config[targetRef16]==ctx,AutoButtonColor=false,ScaleType=Enum.ScaleType.Fit});
                    local targetRef22=targetRef0('UICorner',{Parent=targetRef,CornerRadius=UDim.new(0,5)});
                    local targetRef22=targetRef0("TextLabel",{Name='Text',Parent=targetRef,ZIndex=10,BackgroundTransparency=1,Position=UDim2.new(0,10,0,0),Size=UDim2.new(0,120,0,20),FontFace=targetRef3.fonts.text,Text=ctx,TextColor3=targetRef3.colors.text,TextSize=12,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left});
                end;
                local _=targetRef0("ImageButton",{Name='SearchButton',Parent=targetRef4,ZIndex=6,BackgroundTransparency=1,Position=UDim2.new(0,175,0,7),Size=UDim2.new(0,15,0,15),Image=targetRef3.images.search,ImageColor3=targetRef3.colors.text,AutoButtonColor=false,ScaleType=Enum.ScaleType.Fit});
                local targetRef25=targetRef0('Frame',{Name="SearchBar",Parent=_,ZIndex=7,BackgroundColor3=targetRef3.colors.black,BackgroundTransparency=0.7,Position=UDim2.new(0,-5.0,0,0),Size=UDim2.new(0,0,0,15)});
                local targetRef27=targetRef0('UICorner',{Parent=targetRef25,CornerRadius=UDim.new(0,5)});
                local targetRef27=targetRef0("TextBox",{Name="Input",Parent=targetRef25,ZIndex=8,BackgroundTransparency=1,Size=UDim2.new(1,-10.0,1,0),Position=UDim2.new(0,5,0,0),FontFace=targetRef3.fonts.text,Text='',TextColor3=targetRef3.colors.text2,TextSize=10,TextXAlignment=Enum.TextXAlignment.Right,TextWrapped=true});
                targetRef23(targetRef4,_,targetRef25);
                targetRef24(targetRef,targetRef13,ctx,targetRef16);
                ctx.OnClick=function(ctx)
                end;
                ctx.AddDropDownOptions=function(ctx)
                    if targetRef4:GetAttribute('isExpanded')then
                        targetRef4.Size=UDim2.new(0,200,0,targetRef4.Size.targetRef9.Offset+#ctx*25);
                        targetRef4.DropDown.Size=UDim2.new(0,180,0,targetRef4.DropDown.Size.targetRef9.Offset+#ctx*25);
                        targetRef10(targetRef5,#ctx*25);
                    end;
                    for ctx,ctx in pairs(ctx)do
                        local targetRef=targetRef0('ImageButton',{Name=string.gsub(ctx," ",""),Parent=targetRef22,ZIndex=9,BackgroundColor3=targetRef3.colors.black,BackgroundTransparency=targetRef2.config[targetRef16]==ctx and(targetRef4:GetAttribute('isExpanded')and 0.7 or 1)or 0.8,Size=UDim2.new(0,140,0,20),Visible=targetRef4:GetAttribute("isExpanded")or targetRef2.config[targetRef16]==ctx,AutoButtonColor=false,ScaleType=Enum.ScaleType.Fit});
                        local targetRef22=targetRef0('UICorner',{Parent=targetRef,CornerRadius=UDim.new(0,5)});
                        local targetRef22=targetRef0('TextLabel',{Name="Text",Parent=targetRef,ZIndex=10,BackgroundTransparency=1,Position=UDim2.new(0,10,0,0),Size=UDim2.new(0,120,0,20),FontFace=targetRef3.fonts.text,Text=ctx,TextColor3=targetRef3.colors.text,TextSize=12,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left});
                    end;
                end;
                ctx.RemoveDropDownOptions=function(ctx)
                    if targetRef4:GetAttribute('isExpanded')then
                        targetRef4.Size=UDim2.new(0,200,0,targetRef4.Size.targetRef9.Offset-#targetRef17*25);
                        targetRef4.DropDown.Size=UDim2.new(0,180,0,targetRef4.DropDown.Size.targetRef9.Offset-#targetRef17*25);
                        targetRef10(targetRef5,-(#targetRef17*25));
                    end;
                    for ctx,targetRef in pairs(ctx)do
                        local targetRef24=targetRef22:FindFirstChild(string.gsub(targetRef," ",""));
                        if targetRef24 then
                            targetRef24:Destroy();
                        else
                            table.remove(targetRef17,ctx);
                        end;
                    end;
                end;
                ctx.SetDropDownOptions=function(ctx)
                    local targetRef=0;
                    for ctx,ctx in pairs(targetRef22:GetChildren())do
                        if ctx:IsA("UIListLayout")then
                            continue;
                        end;
                        ctx:Destroy();
                        targetRef+=1;
                    end;
                    if targetRef4:GetAttribute("isExpanded")then
                        targetRef4.Size=UDim2.new(0,200,0,targetRef4.Size.targetRef9.Offset-targetRef*25+#ctx*25);
                        targetRef4.DropDown.Size=UDim2.new(0,180,0,targetRef4.DropDown.Size.targetRef9.Offset-targetRef*25+#ctx*25);
                        targetRef10(targetRef5,-(targetRef*25)+#ctx*25);
                    end;
                    for ctx,ctx in pairs(ctx)do
                        local targetRef=targetRef0('ImageButton',{Name=string.gsub(ctx,' ',''),Parent=targetRef22,ZIndex=9,BackgroundColor3=targetRef3.colors.black,BackgroundTransparency=targetRef2.config[targetRef16]==ctx and(targetRef4:GetAttribute("isExpanded")and 0.7 or 1)or 0.8,Size=UDim2.new(0,140,0,20),Visible=targetRef4:GetAttribute('isExpanded')or targetRef2.config[targetRef16]==ctx,AutoButtonColor=false,ScaleType=Enum.ScaleType.Fit});
                        local targetRef22=targetRef0("UICorner",{Parent=targetRef,CornerRadius=UDim.new(0,5)});
                        local targetRef22=targetRef0('TextLabel',{Name="Text",Parent=targetRef,ZIndex=10,BackgroundTransparency=1,Position=UDim2.new(0,10,0,0),Size=UDim2.new(0,120,0,20),FontFace=targetRef3.fonts.text,Text=ctx,TextColor3=targetRef3.colors.text,TextSize=12,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left});
                    end;
                end;
                return ctx;
            end;
            targetRef4.AddTextField=function(targetRef,targetRef22,targetRef24)
                local targetRef4=_..":"..targetRef:gsub(' ',"");
                local targetRef23=1;
                for ctx=1,#targetRef22 do
                    local targetRef=string.sub(targetRef22,ctx,ctx);
                    if targetRef=='\n'then
                        targetRef23+=1;
                    end;
                end;
                targetRef10(targetRef5,55+targetRef23*15);
                local targetRef17=targetRef0('Frame',{Name=targetRef4,Parent=ctx,ZIndex=6,BackgroundColor3=targetRef3.colors.black,BackgroundTransparency=0.7,Size=UDim2.new(0,200,0,50+targetRef23*15)});
                local ctx=setmetatable({instance=targetRef17},{__index=function(ctx,ctx)
                    if ctx=="body"then
                        return targetRef22;elseif ctx=="text"then
                        return targetRef17.Text.Text;elseif ctx=="visible"then
                        return targetRef17.Visible;
                    end;
                end,__newindex=function(ctx,targetRef,targetRef22)
                    if targetRef=="text"then
                        targetRef17.Text.Text=targetRef22;
                    end;
                    if targetRef=="body"then
                        local ctx=1;
                        for targetRef=1,#targetRef22 do
                            local targetRef24=string.sub(targetRef22,targetRef,targetRef);
                            if targetRef24=="\n"then
                                ctx+=1;
                            end;
                        end;
                        targetRef10(targetRef5,-(targetRef17.AbsoluteSize.targetRef9+5)+(55+ctx*15));
                        targetRef17.Size=UDim2.new(0,200,0,50+ctx*15);
                        targetRef17.TextField.Size=UDim2.new(0,180,0,10+ctx*15);
                        targetRef17.TextField.Text.Size=UDim2.new(0,160,0,ctx*15);
                        targetRef17.TextField.Text.Text=targetRef22;elseif targetRef=="visible"then
                        targetRef12(targetRef17,targetRef22);
                    else
                        rawset(ctx,targetRef,targetRef22);
                    end;
                end});
                ctx.Delete=function()
                    targetRef13(targetRef17);
                    ctx=nil;
                end;
                local targetRef4=targetRef0('UICorner',{Parent=targetRef17,CornerRadius=UDim.new(0,5)});
                local targetRef4=targetRef0("TextLabel",{Name='Text',Parent=targetRef17,ZIndex=7,BackgroundTransparency=1,Position=UDim2.new(0,10,0,5),Size=UDim2.new(0,160,0,20),FontFace=targetRef3.fonts.text,Text=targetRef,TextColor3=targetRef3.colors.text,TextSize=12,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left});
                local targetRef=targetRef0("ImageButton",{Name='Button',Parent=targetRef17,ZIndex=7,BackgroundTransparency=1,Image=targetRef3.images.copy,Position=UDim2.new(0,173,0,8),Size=UDim2.new(0,14,0,14),ImageColor3=targetRef3.colors.text,Visible=targetRef24,AutoButtonColor=false,ScaleType=Enum.ScaleType.Fit});
                local targetRef24=targetRef0("Frame",{Name='TextField',Parent=targetRef17,ZIndex=8,BackgroundColor3=targetRef3.colors.textField,Position=UDim2.new(0,10,0,30),Size=UDim2.new(0,180,0,10+targetRef23*15)});
                local targetRef4=targetRef0("UICorner",{Parent=targetRef24,CornerRadius=UDim.new(0,5)});
                local targetRef4=targetRef0('Frame',{Name="Border",Parent=targetRef24,ZIndex=7,Position=UDim2.new(0,-1.0,0,-1.0),Size=UDim2.new(1,2,1,2),BackgroundColor3=targetRef3.colors.textFieldBorder});
                local targetRef17=targetRef0("UICorner",{Parent=targetRef4,CornerRadius=UDim.new(0,5)});
                local targetRef4=targetRef0("TextLabel",{Name="Text",Parent=targetRef24,ZIndex=9,BackgroundTransparency=1,Position=UDim2.new(0,10,0,5),Size=UDim2.new(0,160,0,targetRef23*15),FontFace=targetRef3.fonts.text,Text=targetRef22,TextColor3=targetRef3.colors.text2,TextSize=12,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left});
                targetRef25(targetRef,targetRef22);
                return ctx;
            end;
            targetRef4.AddProgressBar=function(targetRef22,targetRef24,targetRef4,targetRef23,targetRef17,targetRef16)
                local targetRef25=_..':'..targetRef22:gsub(" ",'');
                local _=1;
                for ctx=1,targetRef16 do
                    _=_*10;
                end;
                local targetRef16=math.clamp((targetRef4-targetRef23)/(targetRef17-targetRef23),0,1);
                targetRef10(targetRef5,55);
                local targetRef5=targetRef0("Frame",{Name=targetRef25,Parent=ctx,ZIndex=6,BackgroundColor3=targetRef3.colors.black,BackgroundTransparency=0.7,Size=UDim2.new(0,200,0,50)});
                local ctx=setmetatable({instance=targetRef5},{__index=function(ctx,ctx)
                    if ctx=='value'then
                        return targetRef4;elseif ctx=='text'then
                        return targetRef5.Text.Text;elseif ctx=='visible'then
                        return targetRef5.Visible;
                    end;
                end,__newindex=function(ctx,targetRef22,targetRef13)
                    if targetRef22=='text'then
                        targetRef5.Text.Text=targetRef13;elseif targetRef22=='value'then
                        targetRef4=targetRef13;
                        targetRef16=math.clamp((targetRef13-targetRef23)/(targetRef17-targetRef23),0,1);
                        targetRef(targetRef5.Progress.Fill,0.2,{Size=UDim2.new(targetRef16,0,1,0)});
                        targetRef5.Val.Text=targetRef24 and tostring(math.floor(targetRef16*100)).."%"or targetRef27(tostring(targetRef13),1/_).."/"..tostring(targetRef17);elseif targetRef22=="visible"then
                        targetRef12(targetRef5,targetRef13);
                    else
                        rawset(ctx,targetRef22,targetRef13);
                    end;
                end});
                ctx.Delete=function()
                    targetRef13(targetRef5);
                    ctx=nil;
                end;
                local targetRef=targetRef0("UICorner",{Parent=targetRef5,CornerRadius=UDim.new(0,5)});
                local targetRef=targetRef0('TextLabel',{Name='Text',Parent=targetRef5,ZIndex=7,BackgroundTransparency=1,Position=UDim2.new(0,10,0,5),Size=UDim2.new(0,110,0,20),FontFace=targetRef3.fonts.text,Text=targetRef22,TextColor3=targetRef3.colors.text,TextSize=12,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left});
                local targetRef=targetRef0("TextLabel",{Name="Val",Parent=targetRef5,ZIndex=7,BackgroundTransparency=1,Position=UDim2.new(0,120,0,5),Size=UDim2.new(0,70,0,20),FontFace=targetRef3.fonts.text,Text=targetRef24 and tostring(math.floor(targetRef16*100))..'%'or targetRef27(targetRef4,1/_)..'/'..tostring(targetRef17),TextColor3=targetRef3.colors.text2,TextSize=12,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Right});
                local targetRef=targetRef0("Frame",{Name="Progress",Parent=targetRef5,ZIndex=7,BackgroundColor3=targetRef3.colors.background,Position=UDim2.new(0,10,0,30),Size=UDim2.new(0,180,0,5)});
                local targetRef22=targetRef0("UICorner",{Parent=targetRef,CornerRadius=UDim.new(0,5)});
                local targetRef22=targetRef0('Frame',{Name="Fill",Parent=targetRef,ZIndex=8,BackgroundColor3=targetRef3.colors.fill,Position=UDim2.new(0,0,0,0),Size=UDim2.new(targetRef16,0,1,0)});
                local targetRef=targetRef0('UICorner',{Parent=targetRef22,CornerRadius=UDim.new(0,5)});
                return ctx;
            end;
            return targetRef4;
        end;
        return temp1;
    end;
    return targetRef4;
end

local function scanChildren2(ctx)
    targetRef0(function()
        if isfile(ctx)then
            local targetRef3=targetRef1:JSONDecode(readfile(ctx));
            for ctx,targetRef1 in pairs(targetRef3)do
                targetRef.config[ctx]=targetRef1;
            end;
        else
            if string.find(ctx,"/")then
                local targetRef=string.split(ctx,"/");
                local ctx='';
                table.remove(targetRef,#targetRef);
                for targetRef,targetRef1 in pairs(targetRef)do
                    if targetRef==1 then
                        ctx=targetRef1;
                    else
                        ctx=ctx.."/"..targetRef1;
                    end;
                    if not isfolder(ctx)then
                        makefolder(ctx);
                    end;
                end;
            end;
        end;
        local temp1=function()
            for ctx,ctx in pairs(targetRef3:GetChildren())do
                if not ctx:IsA('Frame')then
                    continue;
                end;
                targetRef.config[ctx.Name..'Pos']={ctx.Position.X.Offset,ctx.Position.Y.Offset};
            end;
            local targetRef3=targetRef1:JSONEncode(targetRef.config);
            writefile(ctx,targetRef3);
        end;
        targetRef4(function()
            targetRef0(function()
                while targetRef3.Parent~=nil do
                    temp1();
                    task.wait(1);
                end;
            end);
        end);
    end);
end
