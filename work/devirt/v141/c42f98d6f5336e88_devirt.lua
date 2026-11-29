-- DEVIRTUALIZED PROGRAM (extracted from the Luraph chain VM)
-- sample: c42f98d6f5336e88
-- source: deob chunk 427366B = VM machinery (dropped) + 4 program closures (kept, below)
-- runtime cells (ctx[0..7]) are VM-built tables; identity evidence:
--   work/devirt/*/  ctxdump + structure files

-- program function 1: program function
local function prog1(ctx)
    local cell1=ctx[2][1][ctx[2][2]];
    local cell0=ctx[0][1][ctx[0][2]];
    local cell1=ctx[1][1][ctx[1][2]];
    local cell3=ctx[3][1][ctx[3][2]];
    return function()
        while cell0.Parent~=nil do
            task.wait();
            if#cell1>0 then
                local ctx=cell1(function()
                    local ctx=cell1[1];
                    local cell1=ctx[1];
                    local cell2=ctx[2];
                    cell3(cell0,1,{Position=UDim2.new(0.5,-100.0,0.03,0)});
                    task.wait(1);
                    for ctx=1,#cell1 do
                        local cell1=string.sub(cell1,1,ctx);
                        cell0.Text.Text=cell1;
                        task.wait(0.01);
                    end;
                    task.wait(cell2);
                    cell3(cell0,0.5,{Position=UDim2.new(0.5,-100.0,0,-150.0)});
                    task.wait(0.5);
                    cell0.Text.Text="";
                    table.remove(cell1,1);
                end);
                if not ctx then
                    table.remove(cell1,1);
                end;
            end;
        end;
    end;
end

-- program function 2: program function
local function prog2(ctx)
    local cell1=ctx[1][1][ctx[1][2]];
    local cell5=ctx[5][1][ctx[5][2]];
    local cell3=ctx[3][1][ctx[3][2]];
    local cell7=ctx[7][1][ctx[7][2]];
    local cell0=ctx[0][1][ctx[0][2]];
    local cell4=ctx[4][1][ctx[4][2]];
    local cell6=ctx[6][1][ctx[6][2]];
    local _=ctx[2][1][ctx[2][2]];
    return function()
        while cell0.Parent~=nil do
            task.wait();
            if#cell1>0 then
                local ctx=_(function()
                    local ctx=cell1[1];
                    local var1=cell3('Frame',{Name="Message"..math.random(0,9)..math.random(0,9)..math.random(0,9),Parent=cell0,ZIndex=31,Position=UDim2.new(1,50,1,-150.0),Size=UDim2.new(0,200,0,100),BackgroundColor3=cell4.colors.title});
                    local cell0=cell3('UICorner',{Parent=var1,CornerRadius=UDim.new(0,10)});
                    local cell0=cell3('Frame',{Name="Border",Parent=var1,ZIndex=30,BackgroundColor3=cell4.colors.titleBorder,Size=UDim2.new(1,2,1,2),Position=UDim2.new(0,-1.0,0,-1.0)});
                    local var2=cell3("UICorner",{Parent=cell0,CornerRadius=UDim.new(0,10)});
                    local cell0=cell3('TextLabel',{Name='Text',Parent=var1,ZIndex=32,BackgroundTransparency=1,Position=UDim2.new(0,5,0,5),Size=UDim2.new(0,170,0,100),FontFace=cell4.fonts.text,Text=ctx,TextColor3=cell4.colors.titleText,TextSize=15,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Top});
                    local ctx=cell3("ImageButton",{Name='Button',Parent=var1,ZIndex=32,BackgroundTransparency=1,Position=UDim2.new(0,180,0,5),Size=UDim2.new(0,15,0,15),Image=cell4.images.x,ImageColor3=cell4.colors.fill,AutoButtonColor=false,ScaleType=Enum.ScaleType.Fit});
                    local cell3;
                    cell3=ctx.MouseButton1Click:Connect(function()
                        _(function()
                            cell3:Disconnect();
                            cell5(ctx,0.1,{Position=UDim2.new(0,181,0,6),Size=UDim2.new(0,13,0,13)});
                            task.wait(0.1);
                            cell5(ctx,0.1,{Position=UDim2.new(0,180,0,5),Size=UDim2.new(0,15,0,15)});
                            table.insert(cell6,var1);
                        end);
                    end);
                    for ctx,ctx in pairs(cell7)do
                        cell5(ctx,0.4,{Position=UDim2.new(1,-250.0,1,ctx.Position.Y.Offset-125)});
                    end;
                    cell5(var1,0.4,{Position=UDim2.new(1,-250.0,1,var1.Position.Y.Offset)});
                    task.wait(0.4);
                    table.insert(cell7,var1);
                    table.remove(cell1,1);
                end);
                if not ctx and#cell1>0 then
                    table.remove(cell1,1);
                end;
            end;
            if#cell6>0 then
                local ctx=_(function()
                    local ctx=cell6[1];
                    cell5(ctx,0.4,{Position=UDim2.new(1,50,1,ctx.Position.Y.Offset)});
                    for cell1,cell1 in pairs(cell7)do
                        if cell1.Position.Y.Offset<ctx.Position.Y.Offset then
                            cell5(cell1,0.4,{Position=UDim2.new(1,-250.0,1,cell1.Position.Y.Offset+125)});
                        end;
                    end;
                    task.wait(0.4);
                    ctx:Destroy();
                    table.remove(cell7,table.find(cell7,ctx));
                    table.remove(cell6,1);
                end);
                if not ctx and#cell6>0 then
                    cell6[1]:Destroy();
                    table.remove(cell6,1);
                end;
            end;
        end;
    end;
end

-- program function 3: world scan / ESP target finder
local function prog3(ctx)
    local cell26=ctx[26][1][ctx[26][2]];
    local cell22=ctx[22][1][ctx[22][2]];
    local cell24=ctx[24][1][ctx[24][2]];
    local cell4=ctx[4][1][ctx[4][2]];
    local cell23=ctx[23][1][ctx[23][2]];
    local cell17=ctx[17][1][ctx[17][2]];
    local cell13=ctx[13][1][ctx[13][2]];
    local _=ctx[7][1][ctx[7][2]];
    local cell16=ctx[16][1][ctx[16][2]];
    local cell25=ctx[25][1][ctx[25][2]];
    local cell5=ctx[5][1][ctx[5][2]];
    local cell27=ctx[27][1][ctx[27][2]];
    local cell11=ctx[11][1][ctx[11][2]];
    local cell8=ctx[8][1][ctx[8][2]];
    local cell21=ctx[21][1][ctx[21][2]];
    local cell18=ctx[18][1][ctx[18][2]];
    local cell15=ctx[15][1][ctx[15][2]];
    local cell2=ctx[2][1][ctx[2][2]];
    local cell12=ctx[12][1][ctx[12][2]];
    local cell3=ctx[3][1][ctx[3][2]];
    local cell10=ctx[10][1][ctx[10][2]];
    local cell0=ctx[0][1][ctx[0][2]];
    local cell20=ctx[20][1][ctx[20][2]];
    local cell14=ctx[14][1][ctx[14][2]];
    local cell6=ctx[6][1][ctx[6][2]];
    local cell9=ctx[9][1][ctx[9][2]];
    local cell1=ctx[1][1][ctx[1][2]];
    local cell19=ctx[19][1][ctx[19][2]];
    return function(ctx)
        local var1=ctx:gsub(" ",'');
        local var2=cell0("Frame",{Name=var1,Parent=cell1,ZIndex=1,Size=UDim2.new(0,500,0,300),Position=cell2.config[var1..'Pos']and UDim2.new(0,cell2.config[var1.."Pos"][1],0,cell2.config[var1.."Pos"][2])or UDim2.new(0.5,-250.0,0.5,-150.0),BackgroundColor3=cell3.colors.white,ClipsDescendants=true});
        cell4(var2);
        local cell4=setmetatable({instance=var2},{__index=function(ctx,ctx)
            if ctx=='visible'then
                return var2.Visible;elseif ctx=='text'then
                return var2.Title.Text.Text;
            end;
        end,__newindex=function(ctx,cell26,cell22)
            if cell26=="visible"then
                var2.Visible=cell22;elseif cell26=="text"then
                var2.Title.Text.Text=cell22;
            else
                rawset(ctx,cell26,cell22);
            end;
        end});
        cell4.Delete=function()
            var2:Destroy();
            cell4=nil;
        end;
        local cell1=cell0("UICorner",{Parent=var2,CornerRadius=UDim.new(0,10)});
        local cell1=cell0("UIGradient",{Parent=var2,Color=ColorSequence.new({ColorSequenceKeypoint.new(0,cell3.colors.frameStart),ColorSequenceKeypoint.new(1,cell3.colors.frameEnd)}),Rotation=45});
        local cell1=cell0('ImageButton',{Name="Title",Parent=var2,ZIndex=3,BackgroundColor3=cell3.colors.title,Size=UDim2.new(0,150,0,30),Position=UDim2.new(0,340,0,15),AutoButtonColor=false,ScaleType=Enum.ScaleType.Fit});
        local var3=cell0("UICorner",{Parent=cell1,CornerRadius=UDim.new(0,5)});
        local var3=cell0('Frame',{Name="Border",Parent=cell1,ZIndex=2,BackgroundColor3=cell3.colors.titleBorder,Size=UDim2.new(1,2,1,2),Position=UDim2.new(0,-1.0,0,-1.0)});
        local var4=cell0("UICorner",{Parent=var3,CornerRadius=UDim.new(0,5)});
        local var3=cell0("TextLabel",{Name='Text',Parent=cell1,ZIndex=4,BackgroundTransparency=1,Position=UDim2.new(0,5,0,0),Size=UDim2.new(0,140,0,30),FontFace=cell3.fonts.text,Text=ctx,TextColor3=cell3.colors.titleText,TextSize=15,TextWrapped=true});
        local ctx=cell0('Frame',{Name='Buttons',Parent=var2,ZIndex=20,Position=UDim2.new(0,10,0,10),Size=UDim2.new(0,100,0,45),BackgroundColor3=cell3.colors.white});
        local var3=cell0('UICorner',{Parent=ctx,CornerRadius=UDim.new(0,10)});
        local var3=cell0('UIGradient',{Parent=ctx,Color=ColorSequence.new({ColorSequenceKeypoint.new(0,cell3.colors.buttonsStart),ColorSequenceKeypoint.new(1,cell3.colors.buttonsEnd)}),Rotation=45});
        local var3=cell0("Frame",{Name="Border",Parent=ctx,ZIndex=19,Position=UDim2.new(0,-1.0,0,-1.0),Size=UDim2.new(1,2,1,2),BackgroundColor3=cell3.colors.buttonsBorder});
        local var4=cell0("UICorner",{Parent=var3,CornerRadius=UDim.new(0,10)});
        local var3=cell0("ImageButton",{Name="Button",Parent=ctx,ZIndex=21,Position=UDim2.new(0.5,-12.0,0,10),Size=UDim2.new(0,25,0,25),BackgroundColor3=cell3.colors.buttonsButton,AutoButtonColor=false,ScaleType=Enum.ScaleType.Fit});
        local var4=cell0("UICorner",{Parent=var3,CornerRadius=UDim.new(1,0)});
        local var4=cell0("ImageLabel",{Name="Icon",Parent=var3,ZIndex=22,Position=UDim2.new(0,3,0,3),Size=UDim2.new(0,19,0,19),BackgroundTransparency=1,Image=cell3.images.buttonsButton,ImageColor3=cell3.colors.buttonsIcon,ScaleType=Enum.ScaleType.Fit});
        local var4=cell0('ScrollingFrame',{Name='Inner',Parent=ctx,ZIndex=20,Position=UDim2.new(0,0,0,55),Size=UDim2.new(0,100,0,0),BackgroundTransparency=1,ScrollBarImageTransparency=1,ScrollBarThickness=0,AutomaticCanvasSize=Enum.AutomaticSize.cell9,CanvasSize=UDim2.new(0,0,0,0)});
        local var5=cell0("UIListLayout",{Parent=var4,Padding=UDim.new(0,15),HorizontalAlignment=Enum.HorizontalAlignment.Center,FillDirection=Enum.FillDirection.Vertical,SortOrder=Enum.SortOrder.LayoutOrder});
        local var5=cell0("Frame",{Name='Tabs',Parent=var2,ZIndex=1,BackgroundTransparency=1,Position=UDim2.new(0,10,0,15),Size=UDim2.new(0,480,0,275)});
        local var6=cell0("ScrollingFrame",{Name='Inner',Parent=var5,ZIndex=1,Position=UDim2.new(0,0,0,45),Size=UDim2.new(0,480,0,230),BackgroundTransparency=1,ScrollBarImageTransparency=1,ScrollBarThickness=0,ScrollingEnabled=false,AutomaticCanvasSize=Enum.AutomaticSize.cell9,CanvasSize=UDim2.new(0,0,0,0)});
        local var7=cell0('UIListLayout',{Parent=var6,Padding=UDim.new(0,0),HorizontalAlignment=Enum.HorizontalAlignment.Center,FillDirection=Enum.FillDirection.Vertical,SortOrder=Enum.SortOrder.LayoutOrder});
        local var6=cell0('ImageLabel',{Name='TabIcon',Parent=var5,ZIndex=2,BackgroundTransparency=1,Position=UDim2.new(0,105,0,5),Size=UDim2.new(0,25,0,25),ImageColor3=cell3.colors.text,ScaleType=Enum.ScaleType.Fit});
        local var6=cell0("TextLabel",{Name="TabText",Parent=var5,ZIndex=2,BackgroundTransparency=1,Position=UDim2.new(0,135,0,5),Size=UDim2.new(0,100,0,25),FontFace=cell3.fonts.text,TextColor3=cell3.colors.text,TextXAlignment=Enum.TextXAlignment.Left,TextSize=15,TextWrapped=true,Text=""});
        cell5(ctx,var3);
        cell6(var2,cell1);
        cell4.AddTab=function(ctx,cell5)
            local cell6=var1..":"..ctx:gsub(" ",'');
            local cell1=cell0("Frame",{Name=cell6,Parent=var2.Tabs.Inner,ZIndex=1,BackgroundTransparency=1,Size=UDim2.new(0,480,0,230),BackgroundColor3=cell3.colors.white});
            local var1=setmetatable({instance=cell1},{__index=function(ctx,ctx)
                if ctx=='visible'then
                    return cell4.Buttons.Inner:FindFirstChild(cell6).Visible;elseif ctx=="text"then
                    return cell4.Buttons.Inner:FindFirstChild(cell6):GetAttribute('TabName');elseif ctx=="icon"then
                    return cell4.Buttons.Inner:FindFirstChild(cell6).Image;
                end;
            end,__newindex=function(ctx,cell26,cell22)
                if cell26=='visible'then
                    cell4.Buttons.Inner:FindFirstChild(cell6).Visible=cell22;elseif cell26=="text"then
                    cell4.Buttons.Inner:FindFirstChild(cell6):SetAttribute('TabName',cell22);elseif cell26=="icon"then
                    cell4.Buttons.Inner:FindFirstChild(cell6).Image=cell22;
                else
                    rawset(ctx,cell26,cell22);
                end;
            end});
            var1.Delete=function()
                cell1:Destroy();
                cell4.Buttons.Inner:FindFirstChild(cell6):Destroy();
                var1=nil;
            end;
            local cell4=cell0("Frame",{Name="Collum1",Parent=cell1,ZIndex=3,Position=UDim2.new(0,1,0,1),Size=UDim2.new(0,233,0,228),BackgroundColor3=cell3.colors.white});
            local var3=cell0('UICorner',{Parent=cell4,CornerRadius=UDim.new(0,5)});
            local var3=cell0("UIGradient",{Parent=cell4,Color=ColorSequence.new({ColorSequenceKeypoint.new(0,cell3.colors.tabStart),ColorSequenceKeypoint.new(1,cell3.colors.tabEnd)}),Rotation=90});
            local var3=cell0("Frame",{Name='Border',Parent=cell4,ZIndex=2,Position=UDim2.new(0,-1.0,0,-1.0),Size=UDim2.new(1,2,1,2),BackgroundColor3=cell3.colors.tabBorder});
            local var5=cell0("UICorner",{Parent=var3,CornerRadius=UDim.new(0,5)});
            local var3=cell0("ScrollingFrame",{Name='Inner',Parent=cell4,ZIndex=3,Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,ScrollBarImageTransparency=1,ScrollBarThickness=0,AutomaticCanvasSize=Enum.AutomaticSize.cell9,CanvasSize=UDim2.new(0,0,0,0)});
            local var5=cell0('UIListLayout',{Parent=var3,Padding=UDim.new(0,5),HorizontalAlignment=Enum.HorizontalAlignment.Center,FillDirection=Enum.FillDirection.Vertical,SortOrder=Enum.SortOrder.LayoutOrder});
            local var5=cell0("Frame",{Name="Gap",Parent=var3,ZIndex=1,BackgroundTransparency=1,Size=UDim2.new(0,200,0,0),LayoutOrder=-9.0E7});
            local var5=cell0("Frame",{Name='Gap1',Parent=var3,ZIndex=1,BackgroundTransparency=1,Size=UDim2.new(0,200,0,0),LayoutOrder=9e7});
            local var3=cell4:Clone();
            var3.Parent=cell1;
            var3.Name="Collum2";
            var3.Position=UDim2.new(0,245,0,1);
            local cell4=cell0("ImageButton",{Name=cell6,Parent=var4,ZIndex=21,Size=UDim2.new(0,25,0,25),BackgroundTransparency=1,ImageColor3=#var4:GetChildren()==1 and cell3.colors.tabButtonSelected or cell3.colors.tabButtonUnselected,Image=cell5,AutoButtonColor=false,ScaleType=Enum.ScaleType.Fit});
            cell4:SetAttribute('TabName',ctx);
            local ctx=cell0('Frame',{Name='Selected',Parent=cell4,ZIndex=21,BackgroundColor3=cell3.colors.tabButtonSelected,Position=UDim2.new(0,-38.0,0,0),Size=UDim2.new(0,2,0,25),Visible=#var4:GetChildren()==2});
            _(cell4,var2);
            var1.AddSection=function(ctx,cell4)
                local _=cell6..':'..ctx:gsub(' ','');
                local cell5=cell0('Frame',{Name=_,Parent=cell1['Collum'..tostring(cell4)].Inner,ZIndex=5,Size=UDim2.new(0,221,0,50),BackgroundColor3=cell3.colors.white});
                cell5:SetAttribute("isExpanded",true);
                local cell4=setmetatable({instance=cell5},{__index=function(ctx,ctx)
                    if ctx=="visible"then
                        return cell5.Visible;elseif ctx=='text'then
                        return cell5.Text.Text;
                    end;
                end,__newindex=function(ctx,cell26,cell22)
                    if cell26=='visible'then
                        cell5.Visible=cell22;elseif cell26=="text"then
                        cell5.Text.Text=cell22;
                    else
                        rawset(ctx,cell26,cell22);
                    end;
                end});
                cell4.Delete=function()
                    cell5:Destroy();
                    cell4=nil;
                end;
                local cell6=cell0('UICorner',{Parent=cell5,CornerRadius=UDim.new(0,5)});
                local cell6=cell0('UIGradient',{Parent=cell5,Color=ColorSequence.new({ColorSequenceKeypoint.new(0,cell3.colors.sectionStart),ColorSequenceKeypoint.new(1,cell3.colors.sectionEnd)}),Rotation=90});
                local cell6=cell0("Frame",{Name='Border',Parent=cell5,ZIndex=4,Position=UDim2.new(0,-1.0,0,-1.0),Size=UDim2.new(1,2,1,2),BackgroundColor3=cell3.colors.sectionBorder});
                local cell1=cell0("UICorner",{Parent=cell6,CornerRadius=UDim.new(0,5)});
                local cell6=cell0("Frame",{Name='TopBorder',Parent=cell5,ZIndex=6,Position=UDim2.new(0,5,0,35),Size=UDim2.new(0,211,0,1),BackgroundColor3=cell3.colors.text,BorderSizePixel=0});
                local cell6=cell0('ImageButton',{Name='Button',Parent=cell5,ZIndex=6,BackgroundTransparency=1,Position=UDim2.new(0,195,0,15),Size=UDim2.new(0,15,0,15),Image=cell3.images.x,ImageColor3=cell3.colors.text,AutoButtonColor=false,ScaleType=Enum.ScaleType.Fit});
                local cell1=cell0('TextLabel',{Name='Text',Parent=cell5,ZIndex=6,BackgroundTransparency=1,Position=UDim2.new(0,7,0,10),Size=UDim2.new(0,150,0,25),FontFace=cell3.fonts.text,Text=ctx,TextColor3=cell3.colors.text,TextSize=15,TextXAlignment=Enum.TextXAlignment.Left,TextWrapped=true});
                local ctx=cell0("Frame",{Name="Inner",Parent=cell5,ZIndex=6,Position=UDim2.new(0,0,0,40),Size=UDim2.new(1,0,1,-45.0),BackgroundTransparency=1,ClipsDescendants=true});
                local cell1=cell0("Frame",{Name="Gap",Parent=ctx,ZIndex=1,BackgroundTransparency=1,Size=UDim2.new(0,200,0,0),LayoutOrder=-9.0E7});
                local cell1=cell0("UIListLayout",{Parent=ctx,Padding=UDim.new(0,5),HorizontalAlignment=Enum.HorizontalAlignment.Center,FillDirection=Enum.FillDirection.Vertical,SortOrder=Enum.SortOrder.LayoutOrder});
                local cell1=cell0('ImageButton',{Name="SearchButton",Parent=cell5,ZIndex=6,BackgroundTransparency=1,Position=UDim2.new(0,175,0,15),Size=UDim2.new(0,15,0,15),Image=cell3.images.search,ImageColor3=cell3.colors.text,AutoButtonColor=false,ScaleType=Enum.ScaleType.Fit});
                local var1=cell0('Frame',{Name="SearchBar",Parent=cell1,ZIndex=7,BackgroundColor3=cell3.colors.black,BackgroundTransparency=0.7,Position=UDim2.new(0,-5.0,0,0),Size=UDim2.new(0,0,0,15)});
                local var2=cell0("UICorner",{Parent=var1,CornerRadius=UDim.new(0,5)});
                local var2=cell0("TextBox",{Name='Input',Parent=var1,ZIndex=8,BackgroundTransparency=1,Size=UDim2.new(1,-10.0,1,0),Position=UDim2.new(0,5,0,0),FontFace=cell3.fonts.text,Text="",TextColor3=cell3.colors.text2,TextSize=10,TextXAlignment=Enum.TextXAlignment.Right,TextWrapped=true});
                cell8(cell5,cell1,var1);
                cell9(cell5,cell6);
                cell4.AddToggle=function(cell26,cell22)
                    local cell24=_..":"..cell26:gsub(" ","");
                    if cell2.config[cell24]==nil then
                        cell2.config[cell24]=cell22;
                    end;
                    cell10(cell5,35);
                    local cell22=cell0('Frame',{Name=cell24,Parent=ctx,ZIndex=6,BackgroundColor3=cell3.colors.black,BackgroundTransparency=0.7,Size=UDim2.new(0,200,0,30),ClipsDescendants=true});
                    cell22:SetAttribute("locked",false);
                    local ctx=setmetatable({instance=cell22},{__index=function(ctx,ctx)
                        if ctx=='state'then
                            return cell2.config[cell24];elseif ctx=="text"then
                            return cell22.Text.Text;elseif ctx=='visible'then
                            return cell22.Visible;elseif ctx=='locked'then
                            return cell22:GetAttribute('locked');elseif ctx=="key"then
                            return cell2.config[cell24.."Key"];
                        end;
                    end,__newindex=function(ctx,cell26,cell4)
                        if cell26=="state"then
                            cell2.config[cell24]=cell4;
                            cell11(cell22,cell24,ctx.OnClick);elseif cell26=="text"then
                            cell22.Text.Text=cell4;elseif cell26=='visible'then
                            cell12(cell22,cell4);elseif cell26=="locked"then
                            cell22:SetAttribute("locked",cell4);
                            cell22.Toggle.Circle.BackgroundColor3=cell4 and cell3.colors.handleLocked or cell3.colors.handle;elseif cell26=='key'then
                            cell2.config[cell24..'Key']=cell4;
                            cell22.KeyBind.KeyBind.Text=cell4;
                        else
                            rawset(ctx,cell26,cell4);
                        end;
                    end});
                    ctx.Update=function()
                        cell11(cell22,cell24,ctx.OnClick);
                    end;
                    ctx.Delete=function()
                        cell13(cell22);
                        ctx=nil;
                    end;
                    local cell4=cell0('UICorner',{Parent=cell22,CornerRadius=UDim.new(0,5)});
                    local cell4=cell0('TextLabel',{Name='Text',Parent=cell22,ZIndex=7,BackgroundTransparency=1,Position=UDim2.new(0,10,0,5),Size=UDim2.new(0,180,0,20),FontFace=cell3.fonts.text,Text=cell26,TextColor3=cell3.colors.text,TextSize=12,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left});
                    local cell26=cell0("ImageButton",{Name="Toggle",Parent=cell22,ZIndex=7,BackgroundColor3=cell3.colors.fill,Position=UDim2.new(0,165,0,8),Size=UDim2.new(0,30,0,14),AutoButtonColor=false,ScaleType=Enum.ScaleType.Fit});
                    local cell4=cell0("UICorner",{Parent=cell26,CornerRadius=UDim.new(1,0)});
                    local cell4=cell0('Frame',{Name="Circle",Parent=cell26,ZIndex=8,BackgroundColor3=cell3.colors.handle,Position=UDim2.new(0,17,0,1),Size=UDim2.new(0,12,0,12)});
                    local cell23=cell0('UICorner',{Parent=cell4,CornerRadius=UDim.new(1,0)});
                    local cell4=cell0('Frame',{Name="KeyBind",Parent=cell22,ZIndex=7,BackgroundColor3=cell3.colors.black,BackgroundTransparency=0.8,Size=UDim2.new(0,180,0,20),Position=UDim2.new(0,10,0,35)});
                    local cell22=cell0('UICorner',{Parent=cell4,CornerRadius=UDim.new(0,5)});
                    local cell22=cell0('TextButton',{Name='KeyBind',Parent=cell4,ZIndex=9,BackgroundColor3=cell3.colors.textField,Position=UDim2.new(0,110,0,4),Size=UDim2.new(0,60,0,12),FontFace=cell3.fonts.text,Text=cell2.config[cell24..'Key']or"",TextColor3=cell3.colors.text2,TextSize=8,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Center,AutoButtonColor=false});
                    local cell23=cell0("UICorner",{Parent=cell22,CornerRadius=UDim.new(0,5)});
                    local cell23=cell0('Frame',{Name="Border",Parent=cell22,ZIndex=8,Position=UDim2.new(0,-1.0,0,-1.0),Size=UDim2.new(1,2,1,2),BackgroundColor3=cell3.colors.textFieldBorder});
                    local cell17=cell0('UICorner',{Parent=cell23,CornerRadius=UDim.new(0,5)});
                    local cell23=cell0("TextLabel",{Name='Text',Parent=cell4,ZIndex=7,BackgroundTransparency=1,Position=UDim2.new(0,10,0,0),Size=UDim2.new(0,80,0,20),FontFace=cell3.fonts.text,Text="KeyBind",TextColor3=cell3.colors.text,TextSize=10,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left});
                    cell14(cell26,cell24,ctx,cell22);
                    ctx.OnClick=function(ctx)
                    end;
                    return ctx;
                end;
                cell4.AddButton=function(cell26)
                    local cell22=_..":"..cell26:gsub(" ","");
                    cell10(cell5,35);
                    local cell24=cell0('Frame',{Name=cell22,Parent=ctx,ZIndex=6,BackgroundColor3=cell3.colors.black,BackgroundTransparency=0.7,Size=UDim2.new(0,200,0,30),ClipsDescendants=true});
                    cell24:SetAttribute('locked',false);
                    local ctx=setmetatable({instance=cell24},{__index=function(ctx,ctx)
                        if ctx=='text'then
                            return cell24.Text.Text;elseif ctx=='visible'then
                            return cell24.Visible;elseif ctx=="locked"then
                            return cell24:GetAttribute('locked');elseif ctx=="key"then
                            return cell2.config[cell22.."Key"];
                        end;
                    end,__newindex=function(ctx,cell26,cell4)
                        if cell26=="text"then
                            cell24.Text.Text=cell4;elseif cell26=='visible'then
                            cell12(cell24,cell4);elseif cell26=="locked"then
                            cell24:SetAttribute("locked",cell4);
                            cell24.BackgroundColor3=cell4 and cell3.colors.buttonLocked or cell3.colors.button;
                            cell24.Border.BackgroundColor3=cell4 and cell3.colors.buttonBorderLocked or cell3.colors.buttonBorder;
                            cell24.Text.TextColor3=cell4 and cell3.colors.buttonTextLocked or cell3.colors.text;elseif cell26=='key'then
                            cell24.Keybind.Keybind.Text=cell4;
                            cell2.config[cell22.."Key"]=cell4;
                        else
                            rawset(ctx,cell26,cell4);
                        end;
                    end});
                    ctx.Delete=function()
                        cell13(cell24);
                        ctx=nil;
                    end;
                    local cell4=cell0("UICorner",{Parent=cell24,CornerRadius=UDim.new(0,5)});
                    local cell4=cell0("TextLabel",{Name="Text",Parent=cell24,ZIndex=7,BackgroundTransparency=1,Position=UDim2.new(0,10,0,5),Size=UDim2.new(0,180,0,20),FontFace=cell3.fonts.text,Text=cell26,TextColor3=cell3.colors.text,TextSize=12,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left});
                    local cell26=cell0("ImageButton",{Name="Button",Parent=cell24,ZIndex=8,BackgroundColor3=cell3.colors.button,Position=UDim2.new(0,150,0,7),Size=UDim2.new(0,44,0,16),AutoButtonColor=false,ScaleType=Enum.ScaleType.Fit});
                    local cell4=cell0('UICorner',{Parent=cell26,CornerRadius=UDim.new(0,5)});
                    local cell4=cell0('Frame',{Name='Border',Parent=cell26,ZIndex=7,Position=UDim2.new(0,-1.0,0,-1.0),Size=UDim2.new(1,2,1,2),BackgroundColor3=cell3.colors.buttonBorder});
                    local cell23=cell0("UICorner",{Parent=cell4,CornerRadius=UDim.new(0,5)});
                    local cell4=cell0('Frame',{Name='KeyBind',Parent=cell24,ZIndex=7,BackgroundColor3=cell3.colors.black,BackgroundTransparency=0.8,Size=UDim2.new(0,180,0,20),Position=UDim2.new(0,10,0,35)});
                    local cell24=cell0("UICorner",{Parent=cell4,CornerRadius=UDim.new(0,5)});
                    local cell24=cell0('TextButton',{Name='KeyBind',Parent=cell4,ZIndex=9,BackgroundColor3=cell3.colors.textField,Position=UDim2.new(0,110,0,4),Size=UDim2.new(0,60,0,12),FontFace=cell3.fonts.text,Text=cell2.config[cell22.."Key"]or"",TextColor3=cell3.colors.text2,TextSize=8,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Center,AutoButtonColor=false});
                    local cell23=cell0("UICorner",{Parent=cell24,CornerRadius=UDim.new(0,5)});
                    local cell23=cell0('Frame',{Name="Border",Parent=cell24,ZIndex=8,Position=UDim2.new(0,-1.0,0,-1.0),Size=UDim2.new(1,2,1,2),BackgroundColor3=cell3.colors.textFieldBorder});
                    local cell17=cell0('UICorner',{Parent=cell23,CornerRadius=UDim.new(0,5)});
                    local cell23=cell0('TextLabel',{Name='Text',Parent=cell4,ZIndex=7,BackgroundTransparency=1,Position=UDim2.new(0,10,0,0),Size=UDim2.new(0,80,0,20),FontFace=cell3.fonts.text,Text="KeyBind",TextColor3=cell3.colors.text,TextSize=10,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left});
                    cell15(cell26,cell22,ctx,cell24);
                    ctx.OnClick=function()
                    end;
                    return ctx;
                end;
                cell4.AddSlider=function(cell26,cell22,cell24,cell4,cell23,cell25)
                    local cell27=_..":"..cell26:gsub(" ","");
                    cell2.config[cell27]=cell2.config[cell27]or cell22;
                    cell10(cell5,50);
                    local cell22=cell0('Frame',{Name=cell27,Parent=ctx,ZIndex=6,BackgroundColor3=cell3.colors.black,BackgroundTransparency=0.7,Size=UDim2.new(0,200,0,45)});
                    cell22:SetAttribute("locked",false);
                    local ctx=setmetatable({instance=cell22},{__index=function(ctx,ctx)
                        if ctx=="value"then
                            return cell2.config[cell27];elseif ctx=='text'then
                            return cell22.Text.Text;elseif ctx=='visible'then
                            return cell22.Visible;elseif ctx=='locked'then
                            return cell22:GetAttribute("locked");
                        end;
                    end,__newindex=function(ctx,cell26,cell17)
                        if cell26=='value'then
                            cell2.config[cell27]=cell17;
                            cell16(cell22,cell27,cell24,cell4,cell23,ctx.OnChange);elseif cell26=='text'then
                            cell22.Text.Text=cell17;elseif cell26=="visible"then
                            cell12(cell22,cell17);elseif cell26=="locked"then
                            cell22:SetAttribute("locked",cell17);
                            cell22.Slider.Handle.BackgroundColor3=cell17 and cell3.colors.handleLocked or cell3.colors.handle;
                            cell22.Val.TextEditable=not cell17;
                        else
                            rawset(ctx,cell26,cell17);
                        end;
                    end});
                    ctx.Update=function()
                        cell16(cell22,cell27,cell24,cell4,cell23,ctx.OnChange);
                    end;
                    ctx.Delete=function()
                        cell13(cell22);
                        ctx=nil;
                    end;
                    local cell13=cell0("UICorner",{Parent=cell22,CornerRadius=UDim.new(0,5)});
                    local cell13=cell0("TextLabel",{Name="Text",Parent=cell22,ZIndex=7,BackgroundTransparency=1,Position=UDim2.new(0,10,0,5),Size=UDim2.new(0,130,0,20),FontFace=cell3.fonts.text,Text=cell26,TextColor3=cell3.colors.text,TextSize=12,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left});
                    local cell26=cell0("TextBox",{Name="Val",Parent=cell22,ZIndex=7,BackgroundTransparency=1,Position=UDim2.new(0,140,0,5),Size=UDim2.new(0,50,0,20),FontFace=cell3.fonts.text,Text="",TextColor3=cell3.colors.text2,TextSize=12,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Right});
                    local cell13=cell0('Frame',{Name='Slider',Parent=cell22,ZIndex=7,BackgroundColor3=cell3.colors.background,Position=UDim2.new(0,10,0,30),Size=UDim2.new(0,180,0,5)});
                    local _=cell0("UICorner",{Parent=cell13,CornerRadius=UDim.new(0,5)});
                    local _=cell0("Frame",{Name="Fill",Parent=cell13,ZIndex=8,BackgroundColor3=cell3.colors.fill,Size=UDim2.new(1,0,1,0)});
                    local cell13=cell0("UICorner",{Parent=_,CornerRadius=UDim.new(0,5)});
                    local cell13=cell0("ImageButton",{Name="Handle",Parent=_,ZIndex=9,BackgroundColor3=cell3.colors.handle,Position=UDim2.new(1,-5.0,0,-2.0),Size=UDim2.new(0,10,0,10),AutoButtonColor=false,ScaleType=Enum.ScaleType.Fit});
                    local _=cell0("UICorner",{Parent=cell13,CornerRadius=UDim.new(1,0)});
                    cell17(cell22,cell13,cell26,cell24,cell4,cell23,cell25,ctx);
                    ctx.OnChange=function(ctx)
                    end;
                    return ctx;
                end;
                cell4.AddTextBox=function(cell26,cell22)
                    local cell24=_..":"..cell26:gsub(' ',"");
                    cell2.config[cell24]=cell2.config[cell24]or cell22;
                    cell10(cell5,65);
                    local cell22=cell0('Frame',{Name=cell24,Parent=ctx,ZIndex=6,BackgroundColor3=cell3.colors.black,BackgroundTransparency=0.7,Size=UDim2.new(0,200,0,60)});
                    local ctx=setmetatable({instance=cell22},{__index=function(ctx,ctx)
                        if ctx=="value"then
                            return cell2.config[cell24];elseif ctx=='text'then
                            return cell22.Text.Text;elseif ctx=="body"then
                            return cell22.TextBox.Val.Text;elseif ctx=="visible"then
                            return cell22.Visible;elseif ctx=='locked'then
                            return not cell22.TextEditable;
                        end;
                    end,__newindex=function(ctx,cell26,cell4)
                        if cell26=='value'then
                            cell2.config[cell24]=cell4;
                            cell22.TextBox.Val.Text=cell4;
                            cell18(cell22,cell24,ctx.OnFocusLost);elseif cell26=="text"then
                            cell22.Text.Text=cell4;elseif cell26=='body'then
                            cell22.TextBox.Val.Text=cell4;elseif cell26=="visible"then
                            cell12(cell22,cell4);elseif cell26=='locked'then
                            cell22.TextEditable=not cell4;
                            cell22.Border.BackgroundColor3=cell4 and cell3.colors.buttonBorderLocked or cell3.colors.buttonBorder;
                        else
                            rawset(ctx,cell26,cell4);
                        end;
                    end});
                    ctx.Update=function()
                        cell18(cell22,cell24,ctx.OnFocusLost);
                    end;
                    ctx.Delete=function()
                        cell13(cell22);
                        ctx=nil;
                    end;
                    local cell4=cell0("UICorner",{Parent=cell22,CornerRadius=UDim.new(0,5)});
                    local cell4=cell0("TextLabel",{Name='Text',Parent=cell22,ZIndex=7,BackgroundTransparency=1,Position=UDim2.new(0,10,0,5),Size=UDim2.new(0,180,0,20),FontFace=cell3.fonts.text,Text=cell26,TextColor3=cell3.colors.text,TextSize=12,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left});
                    local cell26=cell0("Frame",{Name='TextBox',Parent=cell22,ZIndex=8,BackgroundColor3=cell3.colors.button,Position=UDim2.new(0,10,0,30),Size=UDim2.new(0,180,0,20)});
                    local cell22=cell0('UICorner',{Parent=cell26,CornerRadius=UDim.new(0,5)});
                    local cell22=cell0('Frame',{Name="Border",Parent=cell26,ZIndex=7,Position=UDim2.new(0,-1.0,0,-1.0),Size=UDim2.new(1,2,1,2),BackgroundColor3=cell3.colors.buttonBorder});
                    local cell4=cell0('UICorner',{Parent=cell22,CornerRadius=UDim.new(0,5)});
                    local cell22=cell0("TextBox",{Name='Val',Parent=cell26,ZIndex=9,BackgroundTransparency=1,Position=UDim2.new(0,5,0,0),Size=UDim2.new(0,170,0,20),FontFace=cell3.fonts.text,Text=cell2.config[cell24]or"",TextColor3=cell3.colors.text2,TextSize=12,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left});
                    cell19(cell22,cell24,ctx);
                    ctx.OnFocusLost=function(ctx)
                    end;
                    return ctx;
                end;
                cell4.AddKeyBind=function(cell26,cell22)
                    local cell24=_..':'..cell26:gsub(' ',"");
                    cell2.config[cell24]=cell2.config[cell24]or cell22;
                    cell10(cell5,35);
                    local cell22=cell0('Frame',{Name=cell24,Parent=ctx,ZIndex=6,BackgroundColor3=cell3.colors.black,BackgroundTransparency=0.7,Size=UDim2.new(0,200,0,30)});
                    cell22:SetAttribute("locked",false);
                    local ctx=setmetatable({instance=cell22},{__index=function(ctx,ctx)
                        if ctx=='key'then
                            return cell2.config[cell24];elseif ctx=='text'then
                            return cell22.Text.Text;elseif ctx=="visible"then
                            return cell22.Visible;elseif ctx=='locked'then
                            return cell22:GetAttribute('locked');
                        end;
                    end,__newindex=function(ctx,cell26,cell4)
                        if cell26=='key'then
                            cell2.config[cell24]=cell4;
                            cell20(cell22,cell24,ctx.OnPress);elseif cell26=="text"then
                            cell22.Text.Text=cell4;elseif cell26=='visible'then
                            cell12(cell22,cell4);elseif cell26=="locked"then
                            cell22:SetAttribute("locked",cell4);
                            cell22.KeyBind.BackgroundColor3=cell4 and cell3.colors.buttonLocked or cell3.colors.button;
                            cell22.KeyBind.Border.BackgroundColor3=cell4 and cell3.colors.buttonBorderLocked or cell3.colors.buttonBorder;
                        else
                            rawset(ctx,cell26,cell4);
                        end;
                    end});
                    ctx.Update=function()
                        cell20(cell22,cell24,ctx.OnPress);
                    end;
                    ctx.Delete=function()
                        cell13(cell22);
                        ctx=nil;
                    end;
                    local cell4=cell0("UICorner",{Parent=cell22,CornerRadius=UDim.new(0,5)});
                    local cell4=cell0('TextLabel',{Name='Text',Parent=cell22,ZIndex=7,BackgroundTransparency=1,Position=UDim2.new(0,10,0,5),Size=UDim2.new(0,100,0,20),FontFace=cell3.fonts.text,Text=cell26,TextColor3=cell3.colors.text,TextSize=12,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left});
                    local cell26=cell0("TextButton",{Name="KeyBind",Parent=cell22,ZIndex=8,BackgroundColor3=cell3.colors.button,Position=UDim2.new(0,115,0,7),Size=UDim2.new(0,80,0,16),FontFace=cell3.fonts.text,Text=cell2.config[cell24],TextColor3=cell3.colors.text2,TextSize=10,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Center,AutoButtonColor=false});
                    local cell22=cell0("UICorner",{Parent=cell26,CornerRadius=UDim.new(0,5)});
                    local cell22=cell0('Frame',{Name='Border',Parent=cell26,ZIndex=7,Position=UDim2.new(0,-1.0,0,-1.0),Size=UDim2.new(1,2,1,2),BackgroundColor3=cell3.colors.buttonBorder});
                    local cell4=cell0("UICorner",{Parent=cell22,CornerRadius=UDim.new(0,5)});
                    cell21(cell26,cell24,ctx);
                    ctx.OnPress=function(ctx)
                    end;
                    return ctx;
                end;
                cell4.AddLabel=function(cell26)
                    local cell22=_..':'..cell26:gsub(" ",'');
                    cell10(cell5,35);
                    local cell24=cell0('Frame',{Name=cell22,Parent=ctx,ZIndex=6,BackgroundColor3=cell3.colors.black,BackgroundTransparency=0.7,Size=UDim2.new(0,200,0,30)});
                    local ctx=setmetatable({instance=cell24},{__index=function(ctx,ctx)
                        if ctx=='text'then
                            return cell24.Text.Text;elseif ctx=='visible'then
                            return cell24.Visible;
                        end;
                    end,__newindex=function(ctx,cell26,cell22)
                        if cell26=="text"then
                            cell24.Text.Text=cell22;elseif cell26=='visible'then
                            cell12(cell24,cell22);
                        else
                            rawset(ctx,cell26,cell22);
                        end;
                    end});
                    ctx.Delete=function()
                        cell13(cell24);
                        ctx=nil;
                    end;
                    local cell22=cell0('UICorner',{Parent=cell24,CornerRadius=UDim.new(0,5)});
                    local cell22=cell0('TextLabel',{Name="Text",Parent=cell24,ZIndex=7,BackgroundTransparency=1,Position=UDim2.new(0,10,0,5),Size=UDim2.new(0,180,0,20),FontFace=cell3.fonts.text,Text=cell26,TextColor3=cell3.colors.text,TextSize=12,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left});
                    return ctx;
                end;
                cell4.AddDropDown=function(cell26,cell4,cell17)
                    local cell16=_..':'..cell26:gsub(" ",'');
                    cell2.config[cell16]=cell2.config[cell16]or cell4;
                    cell10(cell5,65);
                    local cell4=cell0("Frame",{Name=cell26,Parent=ctx,ZIndex=6,BackgroundColor3=cell3.colors.black,BackgroundTransparency=0.7,Size=UDim2.new(0,200,0,60)});
                    cell4:SetAttribute('isExpanded',false);
                    local ctx=setmetatable({instance=cell4},{__index=function(ctx,ctx)
                        if ctx=="value"then
                            return cell2.config[cell16];elseif ctx=='text'then
                            return cell4.Text.Text;elseif ctx=='options'then
                            local ctx={};
                            for cell26,cell26 in pairs(cell4.Inner:GetChildren())do
                                if cell26:IsA("UIListLayout")then
                                    continue;
                                end;
                                ctx:insert(cell26.Text);
                            end;
                            return ctx;elseif ctx=='visible'then
                            return cell4.Visible;elseif ctx=='locked'then
                            return not cell4.DropDown.Button.Visible;
                        end;
                    end,__newindex=function(ctx,cell26,cell24)
                        if cell26=='text'then
                            cell4.Text.Text=cell24;
                            cell22(cell4,cell16,ctx.OnClick);elseif cell26=='value'then
                            cell2.config[cell16]=cell24;elseif cell26=="visible"then
                            cell12(cell4,cell24);elseif cell26=="locked"then
                            cell4.DropDown.Button.Visible=not cell24;
                        else
                            rawset(ctx,cell26,cell24);
                        end;
                    end});
                    ctx.Update=function()
                        cell22(cell4,cell16,ctx.OnClick);
                    end;
                    ctx.Delete=function()
                        cell13(cell4);
                        ctx=nil;
                    end;
                    local cell22=cell0('UICorner',{Parent=cell4,CornerRadius=UDim.new(0,5)});
                    local cell22=cell0('TextLabel',{Name='Text',Parent=cell4,ZIndex=7,BackgroundTransparency=1,Position=UDim2.new(0,10,0,5),Size=UDim2.new(0,180,0,20),FontFace=cell3.fonts.text,Text=cell26,TextColor3=cell3.colors.text,TextSize=12,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left});
                    local cell26=cell0('Frame',{Name='DropDown',Parent=cell4,ZIndex=8,BackgroundColor3=cell3.colors.button,Position=UDim2.new(0,10,0,30),Size=UDim2.new(0,180,0,20)});
                    local cell22=cell0('UICorner',{Parent=cell26,CornerRadius=UDim.new(0,5)});
                    local cell22=cell0('Frame',{Name="Border",Parent=cell26,ZIndex=7,Position=UDim2.new(0,-1.0,0,-1.0),Size=UDim2.new(1,2,1,2),BackgroundColor3=cell3.colors.buttonBorder});
                    local cell13=cell0('UICorner',{Parent=cell22,CornerRadius=UDim.new(0,5)});
                    local cell22=cell0('Frame',{Name='Inner',Parent=cell26,ZIndex=8,Position=UDim2.new(0,10,0,0),Size=UDim2.new(0,170,1,0),BackgroundTransparency=1,ClipsDescendants=true});
                    local cell13=cell0("UIListLayout",{Parent=cell22,Padding=UDim.new(0,5),HorizontalAlignment=Enum.HorizontalAlignment.Left,FillDirection=Enum.FillDirection.Vertical,SortOrder=Enum.SortOrder.LayoutOrder});
                    local cell13=cell0('ImageButton',{Name="Button",Parent=cell26,ZIndex=9,BackgroundTransparency=1,Image=cell3.images.plus,Position=UDim2.new(0,160,0,3),Size=UDim2.new(0,14,0,14),ImageColor3=cell3.colors.text2,AutoButtonColor=false,ScaleType=Enum.ScaleType.Fit});
                    for ctx,ctx in pairs(cell17)do
                        local cell26=cell0('ImageButton',{Name=string.gsub(ctx,' ',''),Parent=cell22,ZIndex=9,BackgroundColor3=cell3.colors.black,BackgroundTransparency=cell2.config[cell16]==ctx and 1 or 0.7,Size=UDim2.new(0,140,0,20),Visible=cell2.config[cell16]==ctx,AutoButtonColor=false,ScaleType=Enum.ScaleType.Fit});
                        local cell22=cell0('UICorner',{Parent=cell26,CornerRadius=UDim.new(0,5)});
                        local cell22=cell0("TextLabel",{Name='Text',Parent=cell26,ZIndex=10,BackgroundTransparency=1,Position=UDim2.new(0,10,0,0),Size=UDim2.new(0,120,0,20),FontFace=cell3.fonts.text,Text=ctx,TextColor3=cell3.colors.text,TextSize=12,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left});
                    end;
                    local _=cell0("ImageButton",{Name='SearchButton',Parent=cell4,ZIndex=6,BackgroundTransparency=1,Position=UDim2.new(0,175,0,7),Size=UDim2.new(0,15,0,15),Image=cell3.images.search,ImageColor3=cell3.colors.text,AutoButtonColor=false,ScaleType=Enum.ScaleType.Fit});
                    local cell25=cell0('Frame',{Name="SearchBar",Parent=_,ZIndex=7,BackgroundColor3=cell3.colors.black,BackgroundTransparency=0.7,Position=UDim2.new(0,-5.0,0,0),Size=UDim2.new(0,0,0,15)});
                    local cell27=cell0('UICorner',{Parent=cell25,CornerRadius=UDim.new(0,5)});
                    local cell27=cell0("TextBox",{Name="Input",Parent=cell25,ZIndex=8,BackgroundTransparency=1,Size=UDim2.new(1,-10.0,1,0),Position=UDim2.new(0,5,0,0),FontFace=cell3.fonts.text,Text='',TextColor3=cell3.colors.text2,TextSize=10,TextXAlignment=Enum.TextXAlignment.Right,TextWrapped=true});
                    cell23(cell4,_,cell25);
                    cell24(cell26,cell13,ctx,cell16);
                    ctx.OnClick=function(ctx)
                    end;
                    ctx.AddDropDownOptions=function(ctx)
                        if cell4:GetAttribute('isExpanded')then
                            cell4.Size=UDim2.new(0,200,0,cell4.Size.cell9.Offset+#ctx*25);
                            cell4.DropDown.Size=UDim2.new(0,180,0,cell4.DropDown.Size.cell9.Offset+#ctx*25);
                            cell10(cell5,#ctx*25);
                        end;
                        for ctx,ctx in pairs(ctx)do
                            local cell26=cell0('ImageButton',{Name=string.gsub(ctx," ",""),Parent=cell22,ZIndex=9,BackgroundColor3=cell3.colors.black,BackgroundTransparency=cell2.config[cell16]==ctx and(cell4:GetAttribute('isExpanded')and 0.7 or 1)or 0.8,Size=UDim2.new(0,140,0,20),Visible=cell4:GetAttribute("isExpanded")or cell2.config[cell16]==ctx,AutoButtonColor=false,ScaleType=Enum.ScaleType.Fit});
                            local cell22=cell0('UICorner',{Parent=cell26,CornerRadius=UDim.new(0,5)});
                            local cell22=cell0('TextLabel',{Name="Text",Parent=cell26,ZIndex=10,BackgroundTransparency=1,Position=UDim2.new(0,10,0,0),Size=UDim2.new(0,120,0,20),FontFace=cell3.fonts.text,Text=ctx,TextColor3=cell3.colors.text,TextSize=12,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left});
                        end;
                    end;
                    ctx.RemoveDropDownOptions=function(ctx)
                        if cell4:GetAttribute('isExpanded')then
                            cell4.Size=UDim2.new(0,200,0,cell4.Size.cell9.Offset-#cell17*25);
                            cell4.DropDown.Size=UDim2.new(0,180,0,cell4.DropDown.Size.cell9.Offset-#cell17*25);
                            cell10(cell5,-(#cell17*25));
                        end;
                        for ctx,cell26 in pairs(ctx)do
                            local cell24=cell22:FindFirstChild(string.gsub(cell26," ",""));
                            if cell24 then
                                cell24:Destroy();
                            else
                                table.remove(cell17,ctx);
                            end;
                        end;
                    end;
                    ctx.SetDropDownOptions=function(ctx)
                        local cell26=0;
                        for ctx,ctx in pairs(cell22:GetChildren())do
                            if ctx:IsA("UIListLayout")then
                                continue;
                            end;
                            ctx:Destroy();
                            cell26+=1;
                        end;
                        if cell4:GetAttribute("isExpanded")then
                            cell4.Size=UDim2.new(0,200,0,cell4.Size.cell9.Offset-cell26*25+#ctx*25);
                            cell4.DropDown.Size=UDim2.new(0,180,0,cell4.DropDown.Size.cell9.Offset-cell26*25+#ctx*25);
                            cell10(cell5,-(cell26*25)+#ctx*25);
                        end;
                        for ctx,ctx in pairs(ctx)do
                            local cell26=cell0('ImageButton',{Name=string.gsub(ctx,' ',''),Parent=cell22,ZIndex=9,BackgroundColor3=cell3.colors.black,BackgroundTransparency=cell2.config[cell16]==ctx and(cell4:GetAttribute("isExpanded")and 0.7 or 1)or 0.8,Size=UDim2.new(0,140,0,20),Visible=cell4:GetAttribute('isExpanded')or cell2.config[cell16]==ctx,AutoButtonColor=false,ScaleType=Enum.ScaleType.Fit});
                            local cell22=cell0("UICorner",{Parent=cell26,CornerRadius=UDim.new(0,5)});
                            local cell22=cell0('TextLabel',{Name="Text",Parent=cell26,ZIndex=10,BackgroundTransparency=1,Position=UDim2.new(0,10,0,0),Size=UDim2.new(0,120,0,20),FontFace=cell3.fonts.text,Text=ctx,TextColor3=cell3.colors.text,TextSize=12,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left});
                        end;
                    end;
                    return ctx;
                end;
                cell4.AddTextField=function(cell26,cell22,cell24)
                    local cell4=_..":"..cell26:gsub(' ',"");
                    local cell23=1;
                    for ctx=1,#cell22 do
                        local cell26=string.sub(cell22,ctx,ctx);
                        if cell26=='\n'then
                            cell23+=1;
                        end;
                    end;
                    cell10(cell5,55+cell23*15);
                    local cell17=cell0('Frame',{Name=cell4,Parent=ctx,ZIndex=6,BackgroundColor3=cell3.colors.black,BackgroundTransparency=0.7,Size=UDim2.new(0,200,0,50+cell23*15)});
                    local ctx=setmetatable({instance=cell17},{__index=function(ctx,ctx)
                        if ctx=="body"then
                            return cell22;elseif ctx=="text"then
                            return cell17.Text.Text;elseif ctx=="visible"then
                            return cell17.Visible;
                        end;
                    end,__newindex=function(ctx,cell26,cell22)
                        if cell26=="text"then
                            cell17.Text.Text=cell22;
                        end;
                        if cell26=="body"then
                            local ctx=1;
                            for cell26=1,#cell22 do
                                local cell24=string.sub(cell22,cell26,cell26);
                                if cell24=="\n"then
                                    ctx+=1;
                                end;
                            end;
                            cell10(cell5,-(cell17.AbsoluteSize.cell9+5)+(55+ctx*15));
                            cell17.Size=UDim2.new(0,200,0,50+ctx*15);
                            cell17.TextField.Size=UDim2.new(0,180,0,10+ctx*15);
                            cell17.TextField.Text.Size=UDim2.new(0,160,0,ctx*15);
                            cell17.TextField.Text.Text=cell22;elseif cell26=="visible"then
                            cell12(cell17,cell22);
                        else
                            rawset(ctx,cell26,cell22);
                        end;
                    end});
                    ctx.Delete=function()
                        cell13(cell17);
                        ctx=nil;
                    end;
                    local cell4=cell0('UICorner',{Parent=cell17,CornerRadius=UDim.new(0,5)});
                    local cell4=cell0("TextLabel",{Name='Text',Parent=cell17,ZIndex=7,BackgroundTransparency=1,Position=UDim2.new(0,10,0,5),Size=UDim2.new(0,160,0,20),FontFace=cell3.fonts.text,Text=cell26,TextColor3=cell3.colors.text,TextSize=12,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left});
                    local cell26=cell0("ImageButton",{Name='Button',Parent=cell17,ZIndex=7,BackgroundTransparency=1,Image=cell3.images.copy,Position=UDim2.new(0,173,0,8),Size=UDim2.new(0,14,0,14),ImageColor3=cell3.colors.text,Visible=cell24,AutoButtonColor=false,ScaleType=Enum.ScaleType.Fit});
                    local cell24=cell0("Frame",{Name='TextField',Parent=cell17,ZIndex=8,BackgroundColor3=cell3.colors.textField,Position=UDim2.new(0,10,0,30),Size=UDim2.new(0,180,0,10+cell23*15)});
                    local cell4=cell0("UICorner",{Parent=cell24,CornerRadius=UDim.new(0,5)});
                    local cell4=cell0('Frame',{Name="Border",Parent=cell24,ZIndex=7,Position=UDim2.new(0,-1.0,0,-1.0),Size=UDim2.new(1,2,1,2),BackgroundColor3=cell3.colors.textFieldBorder});
                    local cell17=cell0("UICorner",{Parent=cell4,CornerRadius=UDim.new(0,5)});
                    local cell4=cell0("TextLabel",{Name="Text",Parent=cell24,ZIndex=9,BackgroundTransparency=1,Position=UDim2.new(0,10,0,5),Size=UDim2.new(0,160,0,cell23*15),FontFace=cell3.fonts.text,Text=cell22,TextColor3=cell3.colors.text2,TextSize=12,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left});
                    cell25(cell26,cell22);
                    return ctx;
                end;
                cell4.AddProgressBar=function(cell22,cell24,cell4,cell23,cell17,cell16)
                    local cell25=_..':'..cell22:gsub(" ",'');
                    local _=1;
                    for ctx=1,cell16 do
                        _=_*10;
                    end;
                    local cell16=math.clamp((cell4-cell23)/(cell17-cell23),0,1);
                    cell10(cell5,55);
                    local cell5=cell0("Frame",{Name=cell25,Parent=ctx,ZIndex=6,BackgroundColor3=cell3.colors.black,BackgroundTransparency=0.7,Size=UDim2.new(0,200,0,50)});
                    local ctx=setmetatable({instance=cell5},{__index=function(ctx,ctx)
                        if ctx=='value'then
                            return cell4;elseif ctx=='text'then
                            return cell5.Text.Text;elseif ctx=='visible'then
                            return cell5.Visible;
                        end;
                    end,__newindex=function(ctx,cell22,cell13)
                        if cell22=='text'then
                            cell5.Text.Text=cell13;elseif cell22=='value'then
                            cell4=cell13;
                            cell16=math.clamp((cell13-cell23)/(cell17-cell23),0,1);
                            cell26(cell5.Progress.Fill,0.2,{Size=UDim2.new(cell16,0,1,0)});
                            cell5.Val.Text=cell24 and tostring(math.floor(cell16*100)).."%"or cell27(tostring(cell13),1/_).."/"..tostring(cell17);elseif cell22=="visible"then
                            cell12(cell5,cell13);
                        else
                            rawset(ctx,cell22,cell13);
                        end;
                    end});
                    ctx.Delete=function()
                        cell13(cell5);
                        ctx=nil;
                    end;
                    local cell26=cell0("UICorner",{Parent=cell5,CornerRadius=UDim.new(0,5)});
                    local cell26=cell0('TextLabel',{Name='Text',Parent=cell5,ZIndex=7,BackgroundTransparency=1,Position=UDim2.new(0,10,0,5),Size=UDim2.new(0,110,0,20),FontFace=cell3.fonts.text,Text=cell22,TextColor3=cell3.colors.text,TextSize=12,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left});
                    local cell26=cell0("TextLabel",{Name="Val",Parent=cell5,ZIndex=7,BackgroundTransparency=1,Position=UDim2.new(0,120,0,5),Size=UDim2.new(0,70,0,20),FontFace=cell3.fonts.text,Text=cell24 and tostring(math.floor(cell16*100))..'%'or cell27(cell4,1/_)..'/'..tostring(cell17),TextColor3=cell3.colors.text2,TextSize=12,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Right});
                    local cell26=cell0("Frame",{Name="Progress",Parent=cell5,ZIndex=7,BackgroundColor3=cell3.colors.background,Position=UDim2.new(0,10,0,30),Size=UDim2.new(0,180,0,5)});
                    local cell22=cell0("UICorner",{Parent=cell26,CornerRadius=UDim.new(0,5)});
                    local cell22=cell0('Frame',{Name="Fill",Parent=cell26,ZIndex=8,BackgroundColor3=cell3.colors.fill,Position=UDim2.new(0,0,0,0),Size=UDim2.new(cell16,0,1,0)});
                    local cell26=cell0('UICorner',{Parent=cell22,CornerRadius=UDim.new(0,5)});
                    return ctx;
                end;
                return cell4;
            end;
            return var1;
        end;
        return cell4;
    end;
end

-- program function 4: world scan / ESP target finder
local function prog4(ctx)
    local cell2=ctx[2][1][ctx[2][2]];
    local cell1=ctx[1][1][ctx[1][2]];
    local cell3=ctx[3][1][ctx[3][2]];
    local cell0=ctx[0][1][ctx[0][2]];
    local cell4=ctx[4][1][ctx[4][2]];
    return function(ctx)
        cell0(function()
            if isfile(ctx)then
                local cell3=cell1:JSONDecode(readfile(ctx));
                for ctx,cell1 in pairs(cell3)do
                    cell2.config[ctx]=cell1;
                end;
            else
                if string.find(ctx,"/")then
                    local cell2=string.split(ctx,"/");
                    local ctx='';
                    table.remove(cell2,#cell2);
                    for cell2,cell1 in pairs(cell2)do
                        if cell2==1 then
                            ctx=cell1;
                        else
                            ctx=ctx.."/"..cell1;
                        end;
                        if not isfolder(ctx)then
                            makefolder(ctx);
                        end;
                    end;
                end;
            end;
            local var1=function()
                for ctx,ctx in pairs(cell3:GetChildren())do
                    if not ctx:IsA('Frame')then
                        continue;
                    end;
                    cell2.config[ctx.Name..'Pos']={ctx.Position.X.Offset,ctx.Position.Y.Offset};
                end;
                local cell3=cell1:JSONEncode(cell2.config);
                writefile(ctx,cell3);
            end;
            cell4(function()
                cell0(function()
                    while cell3.Parent~=nil do
                        var1();
                        task.wait(1);
                    end;
                end);
            end);
        end);
    end;
end

return {prog1, prog2, prog3, prog4}
