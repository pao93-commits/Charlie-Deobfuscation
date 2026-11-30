-- DEVIRTUALIZED PROGRAM (extracted from the Luraph chain VM)
-- sample: c00241e71cb43c08
-- source: deob chunk 574825B = VM machinery (dropped) + 9 program closures (kept, below)
-- runtime cells (ctx[0..7]) are VM-built tables; identity evidence:
--   work/devirt/*/  ctxdump + structure files
-- VM dispatch keys: see work/devirt/c00241e71cb43c08/c00241e71cb43c08_structure.json

-- program function 1: world scan / ESP target finder
local function prog1(ctx)
    local cell1=ctx[1];
    local cell0=ctx[0];
    local cell4=ctx[4];
    local cell5=ctx[5];
    local cell6=ctx[6];
    local cell7=ctx[7];
    local cell8=ctx[8];
    local cell2=ctx[2];
    local cell3=ctx[3];
    return function()
        workspace:FindFirstChild('nigga stop deobfuscating my script you black monkey nigger - iray');
        do
        local ctx={};
        local cell6={updates={},instances={},shapes={}};
        if cell0[2][cell0[1]]-4611~=2752 then
            while true do
            end;
        end;
        local cell7='http://www.roblox.com/asset/?id=18975909718';
        if cell1[2][cell1[1]]+2360~=4942 then
            while true do
            end;
        end;
        local cell8='http://www.roblox.com/asset/?id=18975907988';
        local var1=Instance.new('ScreenGui');
        local var2=Color3.new(0,0,0);
        local _=Vector2;
        local var3=_.zero;
        var1.Name='Drawing API By iRay';
        var1.IgnoreGuiInset=true;
        var1.Parent=game:GetService('CoreGui');
        local var4={Visible=false,Transparency=1,Color=var2,ZIndex=1};
        local var5={Square={Position=var3,Size=var3,Thickness=1,Filled=false},Circle={Position=var3,NumSides=8,Radius=200,Thickness=1,Filled=false},Line={From=var3,To=var3,Thickness=1},Text={Text='',Size=14,Center=false,Outline=false,OutlineColor=var2,Position=var3,TextBounds=var3,Font=0},Triangle={Thickness=1,PointA=var3,PointB=var3,PointC=var3,Filled=false},Image={Position=var3,Size=var3,Data=""},Quad={Thickness=1,PointA=var3,PointB=var3,PointC=var3,PointD=var3,Filled=false}};
        ctx.Fonts={UI=0,System=1,Plex=2,Monospace=3};
        local var3={[0]=Enum.Font.Legacy,[1]=Enum.Font.Ubuntu,[2]=Enum.Font.Code,[3]=Enum.Font.Jura};
        local var6={__index=function(ctx,cell1)
            if cell1=="TextBounds"and ctx._data.shape==cell2[2][cell2[1]]then
                return ctx._data.drawings.label.TextBounds;
            end;
            return ctx._data[cell1];
        end,__newindex=function(ctx,cell1,cell0)
            if cell3[2][cell3[1]]and ctx._data[cell1]==nil then elseif ctx._data[cell1]~=cell0 then
                local cell5=ctx._data.index;
                if cell3[2][cell3[1]]and ctx._data.shape==cell2[2][cell2[1]]then
                    if cell1==cell2[2][cell2[1]]then
                        ctx._data.drawings.label.Text=cell0;
                        ctx._data[cell1]=cell0;
                        return;elseif cell1=='Font'then
                        ctx._data.drawings.label.Font=var3[cell0];
                        ctx._data[cell1]=cell0;
                        return;elseif cell1=='Size'then
                        ctx._data.drawings.label.TextSize=cell0*0.66;
                        ctx._data[cell1]=cell0;
                        return;
                    end;
                end;
                if not cell6.updates[cell5]then
                    cell6.updates[cell5]={};
                end;
                if cell1=="Thickness"or cell1=='NumSides'then
                    cell0=math.max(math.abs(cell0),1);
                end;
                if cell4[2][cell4[1]]and cell1=='NumSides'then
                    cell0=math.min(cell0,64);
                end;
                cell6.updates[cell5][cell1]=cell0;
                ctx._data[cell1]=cell0;
            end;
        end};
        local function var7(ctx)
            if ctx._data.shape=="Circle"or ctx._data.shape=="Quad"then
                for ctx,ctx in ctx._data.drawings.lines do
                    ctx:Destroy();
                end;
                for ctx,ctx in ctx._data.drawings.triangles do
                    ctx[1]:Destroy();
                    ctx[2]:Destroy();
                end;
            else
                for ctx,ctx in ctx._data.drawings do
                    ctx:Destroy();
                end;
            end;
        end;
        local function f(ctx)
            local cell1={};
            for ctx,cell0 in var4 do
                cell1[ctx]=cell0;
            end;
            for ctx,cell0 in var5[ctx]do
                cell1[ctx]=cell0;
            end;
            return cell1;
        end;
        local function var4()
            local ctx=Instance.new("Frame",var1);
            ctx.Visible=false;
            ctx.BorderSizePixel=0;
            ctx.BackgroundColor3=var2;
            return ctx;
        end;
        local function var5()
            local ctx=Instance.new('ImageLabel',var1);
            ctx.Image=cell8;
            ctx.Visible=false;
            ctx.BackgroundTransparency=1;
            ctx.AnchorPoint=_.new(0.5,0.5);
            ctx.ImageColor3=var2;
            local cell1=Instance.new("ImageLabel",var1);
            cell1.Image=cell7;
            cell1.Visible=false;
            cell1.BackgroundTransparency=1;
            cell1.AnchorPoint=_.new(0.5,0.5);
            cell1.ImageColor3=var2;
            return ctx,cell1;
        end;
        function ctx.new(ctx)
            if ctx==cell5[2][cell5[1]]then
                local cell1=f(ctx);
                local cell0={_data=cell1,Remove=var7,Destroy=var7};
                cell1.drawings={box=var4(),line1=var4(),line2=var4(),line3=var4(),line4=var4()};
                cell1._data=cell1;
                cell1.index=#cell6.shapes+1;
                cell1.shape=ctx;
                cell6.shapes[cell1.index]=cell0;
                table.insert(cell6.instances,cell1.drawings);
                return setmetatable(cell0,var6);elseif ctx=="Circle"then
                local cell1=f(ctx);
                local cell0={_data=cell1,Remove=var7,Destroy=var7};
                cell1.drawings={lines={},triangles={}};
                cell1._data=cell1;
                cell1.index=#cell6.shapes+1;
                cell1.shape=ctx;
                cell6.shapes[cell1.index]=cell0;
                for ctx=1,8 do
                    local ctx=var4();
                    ctx.AnchorPoint=_.new(0.5,0.5);
                    table.insert(cell1.drawings.lines,ctx);
                end;
                for ctx=1,8 do
                    table.insert(cell1.drawings.triangles,{var5()});
                end;
                table.insert(cell6.instances,cell1.drawings);
                return setmetatable(cell0,var6);elseif ctx=='Image'then
                local cell0=f(ctx);
                if cell1[2][cell1[1]]-1730~=852 then
                    while true do
                    end;
                end;
                local cell1={_data=cell0,Remove=var7,Destroy=var7};
                cell0.drawings={image=Instance.new('ImageLabel',var1)};
                cell0._data=cell0;
                cell0.index=#cell6.shapes+1;
                cell0.shape=ctx;
                cell0.drawings.image.Image='';
                cell0.drawings.image.Visible=false;
                cell0.drawings.image.BackgroundTransparency=1;
                cell0.drawings.image.Size=UDim2.new(0,0,0,0);
                cell6.shapes[cell0.index]=cell1;
                table.insert(cell6.instances,cell0.drawings);
                return setmetatable(cell1,var6);elseif ctx=='Line'then
                local cell1=f(ctx);
                local cell0={_data=cell1,Remove=var7,Destroy=var7};
                cell1.drawings={line=var4()};
                cell1.drawings.line.AnchorPoint=_.new(0.5,0.5);
                cell1._data=cell1;
                cell1.index=#cell6.shapes+1;
                cell1.shape=ctx;
                cell6.shapes[cell1.index]=cell0;
                table.insert(cell6.instances,cell1.drawings);
                return setmetatable(cell0,var6);elseif ctx==cell2[2][cell2[1]]then
                local cell0=f(ctx);
                local cell4={_data=cell0,Remove=var7,Destroy=var7};
                if cell1[2][cell1[1]]+466~=3048 then
                    while true do
                    end;
                end;
                local cell1=Instance.new('TextLabel',var1);
                cell1.Text="";
                cell1.TextColor3=var2;
                cell1.BackgroundTransparency=1;
                cell1.AutomaticSize=Enum.AutomaticSize.XY;
                cell1.Size=UDim2.new(0,0,0,0);
                cell1.Font=var3[0];
                cell1.Visible=false;
                cell0.drawings={label=cell1};
                cell0._data=cell0;
                cell0.index=#cell6.shapes+1;
                cell0.shape=ctx;
                cell6.shapes[cell0.index]=cell4;
                table.insert(cell6.instances,cell0.drawings);
                return setmetatable(cell4,var6);elseif ctx=="Triangle"then
                local cell0=f(ctx);
                if cell1[2][cell1[1]]-595~=1987 then
                    while true do
                    end;
                end;
                local cell1={_data=cell0,Remove=var7,Destroy=var7};
                local cell4,cell5=var5();
                cell0.drawings={left=cell4,right=cell5,a=var4(),var15=var4(),c=var4()};
                cell0.drawings.a.AnchorPoint=_.new(0.5,0.5);
                cell0.drawings.var15.AnchorPoint=_.new(0.5,0.5);
                cell0.drawings.c.AnchorPoint=_.new(0.5,0.5);
                cell0._data=cell0;
                cell0.index=#cell6.shapes+1;
                cell0.shape=ctx;
                cell6.shapes[cell0.index]=cell1;
                table.insert(cell6.instances,cell0.drawings);
                return setmetatable(cell1,var6);elseif ctx=='Quad'then
                local cell0=f(ctx);
                local cell4={_data=cell0,Remove=var7,Destroy=var7};
                if cell1[2][cell1[1]]-2409~=173 then
                    while true do
                    end;
                end;
                local cell1,cell1=var5();
                cell0.drawings={lines={},triangles={}};
                cell0._data=cell0;
                cell0.index=#cell6.shapes+1;
                cell0.shape=ctx;
                cell6.shapes[cell0.index]=cell4;
                for ctx=1,4 do
                    local ctx=var4();
                    ctx.AnchorPoint=_.new(0.5,0.5);
                    table.insert(cell0.drawings.lines,ctx);
                end;
                for ctx=1,2 do
                    table.insert(cell0.drawings.triangles,{var5()});
                end;
                table.insert(cell6.instances,cell0.drawings);
                return setmetatable(cell4,var6);
            else
            end;
        end;
        local function cell7(ctx)
            return math.floor(ctx+0.5);
        end;
        if cell1[2][cell1[1]]-2252~=330 then
            while true do
            end;
        end;
        local function cell8(ctx)
            return _.new(cell7(ctx.cell2),cell7(ctx.var6));
        end;
        if cell0[2][cell0[1]]-1818~=5545 then
            while true do
            end;
        end;
        local function cell0(ctx,cell1,cell0)
            local cell4,cell5,cell6;
            local cell7,cell8,cell2=(ctx-cell1).Magnitude,(cell0-cell1).Magnitude,(ctx-cell0).Magnitude;
            local cell3,var1,var2,_,var3;
            if cell7>cell8 and cell7>cell2 then
                cell3=ctx;
                var1=cell1;
                var2=cell0;
                _=cell2;
                var3=cell8;elseif cell8>cell2 and cell8>cell7 then
                cell3=cell0;
                var1=cell1;
                var2=ctx;
                _=cell2;
                var3=cell7;
            else
                cell3=cell0;
                var1=ctx;
                var2=cell1;
                _=cell8;
                var3=cell7;
            end;
            if _<var3 then
                cell4=cell3;
                cell5=var1;
                cell6=var2;
            else
                cell4=var1;
                cell5=cell3;
                cell6=var2;
            end;
            return cell4,cell5,cell6;
        end;
        local function cell7(ctx,cell0,cell4,cell5,cell6)
            if cell1[2][cell1[1]]-187~=2395 then
                while true do
                end;
            end;
            local cell1=cell5.ctx-cell4.ctx;
            local cell7=cell5.var13-cell4.var13;
            local cell8=(cell7==0 and 1 or cell7)/(cell1==0 and 1 or cell1);
            local cell1=cell4.var13-cell8*cell4.ctx;
            local cell7=-1.0/cell8;
            local cell2=cell6.var13-cell7*cell6.ctx;
            local cell3=(cell8-cell7);
            local cell8=(cell2-cell1)/(cell3==0 and 1 or cell3);
            local cell1=_.new(cell8,cell7*cell8+cell2);
            local cell7=cell6-cell1;
            local cell6=cell7.Magnitude;
            local cell8=cell5-cell1;
            local cell2=cell8.Magnitude;
            local cell3=cell4-cell1;
            local var1=cell3.Magnitude;
            local var2=cell1+cell7*0.5+cell8*0.5;
            local var3=cell1+cell7*0.5+cell3*0.5;
            local cell1=cell5-cell4;
            local cell4,cell5=ctx,cell0;
            local cell3=math.deg(math.atan2(cell1.var6,cell1.cell2));
            local var4=cell8:Dot(_.new(1,0));
            local cell8=cell7:Dot(_.new(0,-1.0));
            if var4>0 and cell8<0 or var4<0 and cell8>0 then
                if cell1.cell2~=0 then
                    cell4=cell0;
                    cell5=ctx;
                    cell3=cell3+math.deg(math.pi);
                end;elseif cell1.cell2==0 then
                cell4=cell0;
                cell5=ctx;
                cell3=cell3+math.deg(math.pi);
            end;
            cell4.Position=UDim2.new(0,var2.cell2,0,var2.var6);
            cell4.Size=UDim2.new(0,cell2,0,cell6);
            cell4.Rotation=cell3;
            cell5.Position=UDim2.new(0,var3.cell2,0,var3.var6);
            cell5.Size=UDim2.new(0,var1,0,cell6);
            cell5.Rotation=cell3;
        end;
        local function cell1()
            for ctx,cell1 in cell6.updates do
                local var1=cell6.shapes[ctx]._data;
                if var1.shape=="Line"then
                    local ctx=var1.drawings.line;
                    if cell1.From or cell1.To then
                        local cell1=var1.From;
                        local cell0=var1.To;
                        local cell4=cell0-cell1;
                        local cell0=cell1+cell4*0.5;
                        local cell1=cell4.Magnitude;
                        ctx.Position=UDim2.new(0,cell0.cell2,0,cell0.var6);
                        ctx.Rotation=math.deg(math.atan(cell4.var6/cell4.cell2));
                        ctx.Size=UDim2.new(0,math.floor(cell1+0.5),0,math.abs(var1.Thickness));
                    end;
                    if cell1.Thickness then
                        local cell0=(var1.From-var1.To).Magnitude;
                        ctx.Size=UDim2.new(0,math.floor(cell0+0.5),0,math.abs(cell1.Thickness));
                    end;
                    if cell3[2][cell3[1]]and cell1.Color then
                        ctx.BackgroundColor3=cell1.Color;
                    end;
                    if cell3[2][cell3[1]]and cell1.Visible~=nil then
                        ctx.Visible=cell1.Visible;
                    end;
                    if cell1.Transparency then
                        ctx.Transparency=1-cell1.Transparency;
                    end;
                    if cell1.ZIndex then
                        ctx.ZIndex=cell1.ZIndex;
                    end;elseif var1.shape==cell2[2][cell2[1]]then
                    local ctx=var1.drawings.label;
                    if cell1.Position then
                        ctx.Position=UDim2.new(0,cell1.Position.cell2,0,cell1.Position.var6+2);
                    end;
                    if cell1.Center~=nil then
                        ctx.AutomaticSize=cell1.Center and Enum.AutomaticSize.var6 or Enum.AutomaticSize.XY;
                    end;
                    if cell1.Outline~=nil then
                        ctx.TextStrokeTransparency=cell1.Outline and 0 or 1;
                    end;
                    if cell1.OutlineColor then
                        ctx.TextStrokeColor3=cell1.OutlineColor;
                    end;
                    if cell1.Color then
                        ctx.TextColor3=cell1.Color;
                    end;
                    if cell3[2][cell3[1]]and cell1.Visible~=nil then
                        ctx.Visible=cell1.Visible;
                    end;
                    if cell1.Transparency then
                        ctx.TextTransparency=1-cell1.Transparency;
                    end;
                    if cell1.ZIndex then
                        ctx.ZIndex=cell1.ZIndex;
                    end;elseif var1.shape==cell5[2][cell5[1]]then
                    local ctx=var1.drawings;
                    if cell1.Position or cell1.Thickness or cell1.Size then
                        local cell1=cell8(var1.Size);
                        local cell0=var1.Position;
                        if cell1.cell2<0 then
                            cell1=_.new(math.abs(cell1.cell2),cell1.var6);
                            cell0=_.new(cell0.cell2-cell1.cell2,cell0.var6);
                        end;
                        if cell1.var6<0 then
                            cell1=_.new(cell1.cell2,math.abs(cell1.var6));
                            cell0=_.new(cell0.cell2,cell0.var6-cell1.var6);
                        end;
                        local cell4=var1.Thickness;
                        local cell5=cell4-1;
                        local cell6=math.floor(cell5*0.5+0.5);
                        local cell7=cell8(_.new(cell0.cell2-cell6,cell0.var6-cell6));
                        ctx.box.Position=UDim2.new(0,cell7.cell2,0,cell7.var6);
                        ctx.box.Size=UDim2.new(0,cell1.cell2+cell5,0,cell1.var6+cell5);
                        ctx.line1.Position=ctx.box.Position;
                        ctx.line2.Position=UDim2.new(0,cell7.cell2+cell1.cell2-1,0,cell7.var6+cell4);
                        ctx.line3.Position=UDim2.new(0,cell7.cell2,0,cell7.var6+cell1.var6-1);
                        ctx.line4.Position=UDim2.new(0,cell7.cell2,0,cell7.var6+cell4);
                        ctx.line2.Size=UDim2.new(0,cell4,0,cell1.var6-cell4-1);
                        ctx.line1.Size=UDim2.new(0,cell1.cell2+cell5,0,cell4);
                        ctx.line4.Size=UDim2.new(0,cell4,0,cell1.var6-cell4-1);
                        ctx.line3.Size=UDim2.new(0,cell1.cell2+cell5,0,cell4);
                    end;
                    if cell1.Filled~=nil then
                        if var1.Visible then
                            ctx.box.Visible=cell1.Filled;
                            ctx.line1.Visible=not cell1.Filled;
                            ctx.line2.Visible=not cell1.Filled;
                            ctx.line3.Visible=not cell1.Filled;
                            ctx.line4.Visible=not cell1.Filled;
                        end;
                    end;
                    if cell4[2][cell4[1]]and cell1.Visible~=nil then
                        if cell3[2][cell3[1]]and var1.Filled then
                            ctx.box.Visible=cell1.Visible;
                        else
                            ctx.line1.Visible=cell1.Visible;
                            ctx.line2.Visible=cell1.Visible;
                            ctx.line3.Visible=cell1.Visible;
                            ctx.line4.Visible=cell1.Visible;
                        end;
                    end;
                    if cell1.Transparency then
                        ctx.box.Transparency=1-cell1.Transparency;
                        ctx.line1.Transparency=1-cell1.Transparency;
                        ctx.line2.Transparency=1-cell1.Transparency;
                        ctx.line3.Transparency=1-cell1.Transparency;
                        ctx.line4.Transparency=1-cell1.Transparency;
                    end;
                    if cell3[2][cell3[1]]and cell1.Color then
                        for ctx,ctx in ctx do
                            ctx.BackgroundColor3=cell1.Color;
                        end;
                    end;
                    if cell1.ZIndex then
                        for ctx,ctx in ctx do
                            ctx.ZIndex=cell1.ZIndex;
                        end;
                    end;elseif var1.shape=='Image'then
                    local ctx=var1.drawings.image;
                    if cell1.Position then
                        ctx.Position=UDim2.new(0,cell1.Position.cell2,0,cell1.Position.var6);
                    end;
                    if cell1.Size then
                        ctx.Size=UDim2.new(0,cell1.Size.cell2,0,cell1.Size.var6);
                    end;
                    if cell1.Data then
                        ctx.Image=cell1.Data;
                    end;
                    if cell1.Visible~=nil then
                        ctx.Visible=cell1.Visible;
                    end;
                    if cell1.Transparency then
                        ctx.ImageTransparency=1-cell1.Transparency;
                    end;
                    if cell1.ZIndex then
                        ctx.ZIndex=cell1.ZIndex;
                    end;elseif var1.shape=="Circle"then
                    local ctx=var1.drawings;
                    if cell1.NumSides then
                        for ctx,ctx in ctx.triangles do
                            for ctx,ctx in ctx do
                                ctx:Destroy();
                            end;
                        end;
                        for ctx,ctx in ctx.lines do
                            ctx:Destroy();
                        end;
                        ctx.lines={};
                        ctx.triangles={};
                        for cell1=1,cell1.NumSides do
                            local cell1=var4();
                            cell1.AnchorPoint=_.new(0.5,0.5);
                            table.insert(ctx.lines,cell1);
                            table.insert(ctx.triangles,{var5()});
                        end;
                        cell1.Filled=var1.Filled;
                        cell1.Visible=var1.Visible;
                        cell1.Transparency=var1.Transparency;
                        cell1.Color=var1.Color;
                        cell1.ZIndex=var1.ZIndex;
                    end;
                    if cell1.Position or cell1.Thickness or cell1.Radius or cell1.NumSides then
                        local cell1=var1.Position;
                        local cell0=var1.Radius;
                        local cell4=var1.NumSides;
                        local cell5=2*math.pi/cell4;
                        for cell4=1,cell4 do
                            local cell6=(cell4-1)*cell5;
                            local cell7=cell4*cell5;
                            local cell8=_.new(math.cos(cell6),math.sin(cell6));
                            local cell6=_.new(math.cos(cell7),math.sin(cell7));
                            local cell7=cell1+cell8*cell0;
                            local cell8=cell1+cell6*cell0;
                            local cell6=cell8-cell7;
                            local cell8=cell7+cell6*0.5;
                            local cell7=cell6.Magnitude;
                            local cell2=(cell8-cell1).Magnitude;
                            local cell3=ctx.lines[cell4];
                            local var2=ctx.triangles[cell4][1];
                            local var3=ctx.triangles[cell4][2];
                            cell3.Position=UDim2.new(0,cell8.cell2,0,cell8.var6);
                            cell3.Rotation=math.deg(math.atan(cell6.var6/cell6.cell2));
                            cell3.Size=UDim2.new(0,math.floor(cell7+0.5),0,math.abs(var1.Thickness));
                            local ctx=math.deg((cell4-0.5)*cell5-math.pi*0.5);
                            local cell6=(cell4-1)*cell5;
                            cell6=cell1+_.new(math.cos(cell6),math.sin(cell6))*cell0*0.5;
                            var2.Position=UDim2.new(0,cell6.cell2,0,cell6.var6);
                            var2.Size=UDim2.new(0,cell7*0.5,0,cell2);
                            var2.Rotation=ctx;
                            local cell6=(cell4-0)*cell5;
                            cell6=cell1+_.new(math.cos(cell6),math.sin(cell6))*cell0*0.5;
                            var3.Position=UDim2.new(0,cell6.cell2,0,cell6.var6);
                            var3.Size=UDim2.new(0,cell7*0.5,0,cell2);
                            var3.Rotation=ctx;
                        end;
                    end;
                    if cell1.Filled~=nil then
                        if var1.Visible then
                            for ctx,ctx in ctx.triangles do
                                for ctx,ctx in ctx do
                                    ctx.Visible=cell1.Filled;
                                end;
                            end;
                            for ctx,ctx in ctx.lines do
                                ctx.Visible=not cell1.Filled;
                            end;
                        end;
                    end;
                    if cell3[2][cell3[1]]and cell1.Visible~=nil then
                        if var1.Filled then
                            for ctx,ctx in ctx.triangles do
                                for ctx,ctx in ctx do
                                    ctx.Visible=cell1.Visible;
                                end;
                            end;
                        else
                            for ctx,ctx in ctx.lines do
                                ctx.Visible=cell1.Visible;
                            end;
                        end;
                    end;
                    if cell1.Transparency then
                        for ctx,ctx in ctx.lines do
                            ctx.Transparency=1-cell1.Transparency;
                        end;
                        for ctx,ctx in ctx.triangles do
                            for ctx,ctx in ctx do
                                ctx.ImageTransparency=1-cell1.Transparency;
                            end;
                        end;
                    end;
                    if cell1.Color then
                        for ctx,ctx in ctx.lines do
                            ctx.BackgroundColor3=cell1.Color;
                        end;
                        for ctx,ctx in ctx.triangles do
                            for ctx,ctx in ctx do
                                ctx.ImageColor3=cell1.Color;
                            end;
                        end;
                    end;
                    if cell1.ZIndex then
                        for ctx,ctx in ctx.lines do
                            ctx.ZIndex=cell1.ZIndex;
                        end;
                        for ctx,ctx in ctx.triangles do
                            for ctx,ctx in ctx do
                                ctx.ZIndex=cell1.ZIndex;
                            end;
                        end;
                    end;elseif var1.shape=="Triangle"then
                    local ctx=var1.drawings;
                    if cell1.PointA or cell1.PointB or cell1.PointC or cell1.Thickness then
                        local cell1,cell4,cell5=var1.PointA,var1.PointB,var1.PointC;
                        if cell1 and cell4 and cell5 and cell1~=cell4 and cell1~=cell5 and cell4~=cell5 then
                            local cell6,cell8,cell2=cell0(cell1,cell4,cell5);
                            local cell1,cell0,cell4=ctx.a,ctx.var15,ctx.c;
                            local cell5=cell8-cell6;
                            local cell3=cell6+cell5*0.5;
                            cell1.Position=UDim2.new(0,cell3.cell2,0,cell3.var6);
                            cell1.Rotation=math.deg(math.atan(cell5.var6/cell5.cell2));
                            cell1.Size=UDim2.new(0,math.floor(cell5.Magnitude+0.5),0,math.abs(var1.Thickness));
                            local cell1=cell2-cell8;
                            local cell5=cell8+cell1*0.5;
                            cell0.Position=UDim2.new(0,cell5.cell2,0,cell5.var6);
                            cell0.Rotation=math.deg(math.atan(cell1.var6/cell1.cell2));
                            cell0.Size=UDim2.new(0,math.floor(cell1.Magnitude+0.5),0,math.abs(var1.Thickness));
                            local cell1=cell6-cell2;
                            local cell0=cell2+cell1*0.5;
                            cell4.Position=UDim2.new(0,cell0.cell2,0,cell0.var6);
                            cell4.Rotation=math.deg(math.atan(cell1.var6/cell1.cell2));
                            cell4.Size=UDim2.new(0,math.floor(cell1.Magnitude+0.5),0,math.abs(var1.Thickness));
                            cell7(ctx.left,ctx.right,cell6,cell8,cell2);
                        end;
                    end;
                    if cell1.Filled~=nil then
                        if var1.Visible then
                            ctx.left.Visible=cell1.Filled;
                            ctx.right.Visible=cell1.Filled;
                            ctx.a.Visible=not cell1.Filled;
                            ctx.var15.Visible=not cell1.Filled;
                            ctx.c.Visible=not cell1.Filled;
                        end;
                    end;
                    if cell1.Visible~=nil then
                        if var1.Filled then
                            ctx.left.Visible=cell1.Visible;
                            ctx.right.Visible=cell1.Visible;
                        else
                            ctx.a.Visible=cell1.Visible;
                            ctx.var15.Visible=cell1.Visible;
                            ctx.c.Visible=cell1.Visible;
                        end;
                    end;
                    if cell1.Color then
                        ctx.left.ImageColor3=cell1.Color;
                        ctx.right.ImageColor3=cell1.Color;
                        ctx.a.BackgroundColor3=cell1.Color;
                        ctx.var15.BackgroundColor3=cell1.Color;
                        ctx.c.BackgroundColor3=cell1.Color;
                    end;
                    if cell1.Transparency then
                        ctx.left.ImageTransparency=1-cell1.Transparency;
                        ctx.right.ImageTransparency=1-cell1.Transparency;
                        ctx.a.Transparency=1-cell1.Transparency;
                        ctx.var15.Transparency=1-cell1.Transparency;
                        ctx.c.Transparency=1-cell1.Transparency;
                    end;
                    if cell1.ZIndex then
                        for ctx,ctx in ctx do
                            ctx.ZIndex=cell1.ZIndex;
                        end;
                    end;elseif var1.shape=="Quad"then
                    local ctx=var1.drawings;
                    if cell1.PointA or cell1.PointB or cell1.PointC or cell1.PointD or cell1.Thickness then
                        local cell1=var1.PointA;
                        local cell4=var1.PointB;
                        local cell5=var1.PointC;
                        local cell6=var1.PointD;
                        if cell1 and cell4 and cell5 and cell6 and cell1~=cell4 and cell1~=cell5 and cell1~=cell6 and cell4~=cell5 and cell4~=cell6 and cell5~=cell6 then
                            local cell8=false;
                            local cell2;
                            local cell3=(cell4.var6-cell1.var6)/(cell4.cell2-cell1.cell2);
                            local var2=(cell5.var6-cell4.var6)/(cell5.cell2-cell4.cell2);
                            local var3=(cell6.var6-cell5.var6)/(cell6.cell2-cell5.cell2);
                            local var4=(cell1.var6-cell6.var6)/(cell1.cell2-cell6.cell2);
                            local var5={{cell1,cell4,cell3,cell1.var6-cell3*cell1.cell2},{cell4,cell5,var2,cell4.var6-var2*cell4.cell2},{cell5,cell6,var3,cell5.var6-var3*cell5.cell2},{cell6,cell1,var4,cell6.var6-var4*cell6.cell2}};
                            for ctx=1,2 do
                                local cell1=var5[ctx];
                                local cell0,cell4,cell5,cell6=table.unpack(cell1);
                                if not cell8 then
                                    local cell1=ctx+2;
                                    local cell7,cell3,var1,var2=table.unpack(var5[cell1]);
                                    local cell1=(var2-cell6)/(cell5-var1);
                                    local cell5,cell6=cell0.cell2,cell4.cell2;
                                    if cell5>cell6 then
                                        local ctx=cell5;
                                        cell5=cell6;
                                        cell6=ctx;
                                    end;
                                    local cell0,cell4=cell7.cell2,cell3.cell2;
                                    if cell0>cell4 then
                                        local ctx=cell0;
                                        cell0=cell4;
                                        cell4=ctx;
                                    end;
                                    if cell1>cell5+1 and cell1<cell6-1 and cell1>cell0+1 and cell1<cell4-1 then
                                        cell8=ctx+1;
                                        cell2=_.new(cell1,var1*cell1+var2);
                                    end;
                                end;
                            end;
                            local cell1;
                            if not cell8 then
                                local ctx=0;
                                local cell0;
                                local cell4=0;
                                for cell1=1,4 do
                                    local cell5=var5[cell1==1 and 4 or cell1-1][1];
                                    local cell6,cell7=table.unpack(var5[cell1]);
                                    local cell8=(cell5-cell6).Unit:Dot((cell7-cell6).Unit);
                                    local cell5;
                                    if cell8<0 then
                                        cell5=2+cell8;
                                    else
                                        cell5=1-math.abs(cell8);
                                    end;
                                    cell4=cell4+cell5;
                                    if cell5>=ctx then
                                        cell0=cell1;
                                        ctx=cell5;
                                    end;
                                end;
                                cell1=cell0;
                            end;
                            for cell1=1,4 do
                                local cell0=ctx.lines[cell1];
                                local ctx,cell4,cell5,cell5=table.unpack(var5[cell1]);
                                local cell1=cell4-ctx;
                                local cell4=ctx+cell1*0.5;
                                cell0.Position=UDim2.new(0,cell4.cell2,0,cell4.var6);
                                cell0.Rotation=math.deg(math.atan(cell1.var6/cell1.cell2));
                                cell0.Size=UDim2.new(0,math.floor(cell1.Magnitude+0.5),0,math.abs(var1.Thickness));
                            end;
                            if cell8 then
                                local cell1=var5[cell8];
                                local cell4=var5[cell8==3 and 1 or 4];
                                local cell5,cell6=table.unpack(ctx.triangles[1]);
                                local cell8,cell3=table.unpack(ctx.triangles[2]);
                                local ctx,var1,var2=cell0(cell2,cell1[1],cell1[2]);
                                local cell1,_,var3=cell0(cell2,cell4[1],cell4[2]);
                                cell7(cell5,cell6,ctx,var1,var2);
                                cell7(cell8,cell3,cell1,_,var3);
                            else
                                local cell4=var5[cell1<3 and cell1+2 or cell1-2];
                                local cell5=var5[cell1];
                                local cell1,cell6=table.unpack(ctx.triangles[1]);
                                local cell8,cell2=table.unpack(ctx.triangles[2]);
                                local ctx,cell3,var1=cell0(cell5[1],cell5[2],cell4[1]);
                                local var2,_,var3=cell0(cell5[1],cell4[2],cell4[1]);
                                cell7(cell1,cell6,ctx,cell3,var1);
                                cell7(cell8,cell2,var2,_,var3);
                            end;
                        end;
                    end;
                    if cell1.Filled~=nil then
                        if var1.Visible then
                            for ctx,ctx in ctx.triangles do
                                for ctx,ctx in ctx do
                                    ctx.Visible=cell1.Filled;
                                end;
                            end;
                            for ctx,ctx in ctx.lines do
                                ctx.Visible=not cell1.Filled;
                            end;
                        end;
                    end;
                    if cell1.Visible~=nil then
                        if var1.Filled then
                            for ctx,ctx in ctx.triangles do
                                for ctx,ctx in ctx do
                                    ctx.Visible=cell1.Visible;
                                end;
                            end;
                        else
                            for ctx,ctx in ctx.lines do
                                ctx.Visible=cell1.Visible;
                            end;
                        end;
                    end;
                    if cell1.Transparency then
                        for ctx,ctx in ctx.lines do
                            ctx.Transparency=1-cell1.Transparency;
                        end;
                        for ctx,ctx in ctx.triangles do
                            for ctx,ctx in ctx do
                                ctx.ImageTransparency=1-cell1.Transparency;
                            end;
                        end;
                    end;
                    if cell1.Color then
                        for ctx,ctx in ctx.lines do
                            ctx.BackgroundColor3=cell1.Color;
                        end;
                        for ctx,ctx in ctx.triangles do
                            for ctx,ctx in ctx do
                                ctx.ImageColor3=cell1.Color;
                            end;
                        end;
                    end;
                    if cell1.ZIndex then
                        for ctx,ctx in ctx.lines do
                            ctx.ZIndex=cell1.ZIndex;
                        end;
                        for ctx,ctx in ctx.triangles do
                            for ctx,ctx in ctx do
                                ctx.ZIndex=cell1.ZIndex;
                            end;
                        end;
                    end;
                end;
            end;
            cell6.updates={};
        end;
        local function cell0()
            for ctx,ctx in cell6.instances do
                for ctx,ctx in ctx do
                    ctx:Destroy();
                end;
            end;
            return;
        end;
        local function cell0(ctx)
            return table.find(cell6.shapes,ctx)~=nil;
        end;
        local function cell0(ctx,cell1)
            return ctx[cell1];
        end;
        local function cell0(ctx,cell1,cell0)
            ctx[cell1]=cell0;
            return;
        end;
        local function cell0()
            return var1;
        end;
        getgenv().drawing=ctx;
        getgenv().getgui=cell0;
        game:GetService('RunService').RenderStepped:Connect(cell1);end;
        do
        local ctx=1;
        local ctx=2;
        local ctx=3;
        local ctx=4;
        local ctx=5;
        local ctx=6;
        local ctx=7;
        local ctx=8;
        local ctx=9;
        local ctx=10;
        local ctx=11;
        local ctx=12;
        local ctx=13;
        local ctx=14;
        cell6[2][cell6[1]]={toggleKeybind="RightShift",theme={accent=Color3.fromRGB(127,72,163),text=Color3.fromRGB(255,255,255),background=Color3.fromRGB(35,35,35),lightbackground=Color3.fromRGB(50,50,50),hidden=Color3.fromRGB(26,26,26),hiddenText=Color3.fromRGB(200,200,200),outline=Color3.fromRGB(0,0,0)},menus={},useCustomFont=false,open=true,GetValue=function()
        end};
        local ctx="rbxassetid://18403604225";
        local cell1='rbxassetid://18403602548';
        local cell0="rbxassetid://18403600629";
        if unloadUI then
            unloadUI();
        end;
        local cell4=game:GetService("RunService");
        local cell8=game:GetService("UserInputService");
        local cell3=workspace.CurrentCamera.ViewportSize*0.5;
        local var1=Vector2.new;
        local var2=table.insert;
        local _={Filled=true,Outline=true,Transparency=1,NumSides=64,Visible=false,Font=cell6[2][cell6[1]].useCustomFont and customFont or nil};
        local var3={accent={},text={},background={},hidden={},outline={}};
        local var4=Color3.new(0,0,0);
        local function var5(ctx,cell1)
            return ctx:Lerp(var4,cell1);
        end;
        local function var4(ctx,cell1)
            for cell1,cell0 in cell1 do
                ctx[cell1]=cell0;
            end;
            return ctx;
        end;
        local var6={};
        local function var7(ctx,cell1,cell0,cell4)
            local cell5=drawing.new(cell1);
            for ctx,cell1 in _ do
                if cell1~=nil then
                    pcall(function()
                        cell5[ctx]=cell1;
                    end);
                end;
            end;
            var4(cell5,cell0);
            if cell4 and var3[cell4]then
                var2(var3[cell4],cell5);
            end;
            var2(var6,cell5);
            if ctx.drawCache then
                var2(ctx.drawCache,cell5);
            end;
            return cell5;
        end;
        local function _(ctx,cell1,cell0)
            local cell4=Vector2.zero;
            local cell6=0;
            local cell7={};
            local cell8={};
            local cell2={};
            local cell2,cell3;
            if#cell1==2 then
                cell2,cell3=table.unpack(cell1);
            end;
            cell0=math.max(cell0,2);
            local _=1/(cell0-1);
            for cell0=1,cell0 do
                local cell4=drawing.new(cell5[2][cell5[1]]);
                cell4.Color=cell2 and cell2:Lerp(cell3,(cell0-1)*_)or cell1[cell0];
                cell4.Filled=true;
                cell8[cell0]=cell4.Color;
                cell7[cell0]=cell4;
                var2(var6,cell4);
                var2(ctx.drawCache,cell4);
            end;
            return setmetatable({Remove=function(ctx)
                for ctx=1,cell0 do
                    cell7[ctx]:Remove();
                end;
            end,SetColor=function(ctx,ctx)
                if type(ctx)=='table'then
                    local cell1,cell4;
                    if#ctx==2 then
                        cell1,cell4=table.unpack(ctx);
                    end;
                    for cell0=1,cell0 do
                        cell7[cell0].Color=cell1 and cell1:Lerp(cell4,(cell0-1)*_)or ctx[cell0];
                    end;
                else
                    for cell1=1,cell0 do
                        cell7[cell1].Color=ctx or cell8[cell1];
                    end;
                end;
            end},{__index=function(ctx,ctx)
                return cell7[1][ctx];
            end,__newindex=function(ctx,ctx,cell1)
                for cell5=1,cell0 do
                    if ctx=="Size"then
                        cell6=cell1.var6;
                        local cell8=cell6/cell0;
                        cell7[cell5][ctx]=var1(cell1.cell2,cell8);
                        cell7[cell5].Position=var1(cell4.cell2,cell4.var6+(cell5-1)*cell8);elseif ctx=="Position"then
                        cell4=cell1;
                        cell7[cell5].Position=var1(cell1.cell2,cell1.var6+(cell5-1)*(cell6/cell0));elseif ctx~="Color"then
                        cell7[cell5][ctx]=cell1;
                    end;
                end;
            end});
        end;
        local function var3(ctx)
        end;
        local function var6(ctx,cell1,cell0)
            cell1=ctx.sectionIndexes[cell1];
            cell0=cell1 and cell1.flags[cell0];
            return cell0 and cell0.value;
        end;
        local function f(ctx,cell1,cell0,cell4)
            cell1=ctx.sectionIndexes[cell1];
            cell0=cell1 and cell1.flags[cell0];
            return cell0 and cell0:SetValue(cell4);
        end;
        local function var8(ctx,cell1)
            ctx.value=cell1;
            ctx.valuetext.Text=cell1;
            if ctx.callback then
                ctx.callback(cell1);
            end;
        end;
        local function var9(ctx,cell1,cell0,cell4,cell7)
            local cell7={};
            local cell8=ctx.menu.open and ctx.tab.tabIndex==ctx.menu.tabIndex and ctx.index==1;
            local cell3=ctx.background.Position+ctx.bgOffset;
            ctx.flags[cell1]=cell7;
            cell7.type='textbox';
            cell7.value=cell0 or'jews';
            cell7.callback=cell4;
            cell7.SetValue=var8;
            cell7.height=34;
            cell7.buttonoutline=ctx.menu:draw((cell5[2][cell5[1]]),{Position=cell3+var1(0,15),Size=var1(213,18),Color=cell6[2][cell6[1]].theme.outline,Visible=cell8},'outline');
            cell7.button=var4(ctx.menu:gradient({cell6[2][cell6[1]].theme.lightbackground,cell6[2][cell6[1]].theme.background},6),{Position=cell7.buttonoutline.Position+var1(1,1),Size=var1(211,16),Color=cell6[2][cell6[1]].theme.background,Visible=cell8});
            cell7.text=ctx.menu:draw((cell2[2][cell2[1]]),{Position=cell7.buttonoutline.Position+var1(2,-16.0),Size=14,Color=cell6[2][cell6[1]].theme.text,Text=cell1,Visible=cell8},"text");
            cell7.valuetext=ctx.menu:draw((cell2[2][cell2[1]]),{Position=cell7.button.Position+var1(6,0),Size=14,Color=cell6[2][cell6[1]].theme.text,Text=cell7.value,Visible=cell8},'text');
            ctx.bgOffset=ctx.bgOffset+var1(0,cell7.height);
            var2(ctx.elements,cell7);
            return cell7;
        end;
        local function var8(ctx,cell1,cell0,cell4)
            local cell4={};
            local cell7=ctx.menu.open and ctx.tab.tabIndex==ctx.menu.tabIndex and ctx.index==1;
            local cell8=ctx.background.Position+ctx.bgOffset;
            cell4.type='button';
            cell4.callback=cell0;
            cell4.height=23;
            cell4.buttonoutline=ctx.menu:draw((cell5[2][cell5[1]]),{Position=cell8+var1(0,3),Size=var1(213,18),Color=cell6[2][cell6[1]].theme.outline,Visible=cell7},"outline");
            cell4.button=var4(ctx.menu:gradient({cell6[2][cell6[1]].theme.lightbackground,cell6[2][cell6[1]].theme.background},6),{Position=cell4.buttonoutline.Position+var1(1,1),Size=var1(211,16),Color=cell6[2][cell6[1]].theme.background,Visible=cell7});
            cell4.text=ctx.menu:draw((cell2[2][cell2[1]]),{Position=cell4.button.Position+var1(106,0),Center=true,Size=14,Color=cell6[2][cell6[1]].theme.text,Text=cell1,Visible=cell7},"text");
            ctx.bgOffset=ctx.bgOffset+var1(0,cell4.height);
            var2(ctx.elements,cell4);
            return cell4;
        end;
        local function var13(ctx,cell1)
            ctx.value=cell1;
            ctx.valuetext.Text=cell1;
            if ctx.callback then
                ctx.callback(cell1);
            end;
        end;
        local function var10(ctx,cell1,cell0,cell4,cell7,cell8)
            local cell8={};
            local cell3=ctx.menu.open and ctx.tab.tabIndex==ctx.menu.tabIndex and ctx.index==1;
            local _=ctx.background.Position+ctx.bgOffset;
            ctx.flags[cell1]=cell8;
            cell8.type="dropdown";
            cell8.value=cell0 or'jews';
            cell8.options=cell4 or{};
            cell8.callback=cell7;
            cell8.SetValue=var13;
            cell8.height=34;
            cell8.buttonoutline=ctx.menu:draw((cell5[2][cell5[1]]),{Position=_+var1(0,15),Size=var1(213,18),Color=cell6[2][cell6[1]].theme.outline,Visible=cell3},"outline");
            cell8.button=var4(ctx.menu:gradient({cell6[2][cell6[1]].theme.lightbackground,cell6[2][cell6[1]].theme.background},6),{Position=cell8.buttonoutline.Position+var1(1,1),Size=var1(211,16),Color=cell6[2][cell6[1]].theme.background,Visible=cell3});
            cell8.text=ctx.menu:draw((cell2[2][cell2[1]]),{Position=cell8.buttonoutline.Position+var1(2,-16.0),Size=14,Color=cell6[2][cell6[1]].theme.text,Text=cell1,Visible=cell3},'text');
            cell8.valuetext=ctx.menu:draw((cell2[2][cell2[1]]),{Position=cell8.button.Position+var1(6,0),Size=14,Color=cell6[2][cell6[1]].theme.text,Text=cell8.value,Visible=cell3},'text');
            cell8.droptext=ctx.menu:draw((cell2[2][cell2[1]]),{Position=cell8.button.Position+var1(200,2),Size=14,Color=cell6[2][cell6[1]].theme.text,Text="-",Visible=cell3},'text');
            ctx.bgOffset=ctx.bgOffset+var1(0,cell8.height);
            var2(ctx.elements,cell8);
            return cell8;
        end;
        local function var13(ctx,cell1)
            ctx.valuetext.Text=tostring(cell1)..ctx.suffix;
            local cell0=(cell1-ctx.min)/(ctx.max-ctx.min);
            ctx.highlight.Size=Vector2.new(math.clamp(cell0*211,0,211),9);
            ctx.highlight.Position=ctx.buttonoutline.Position+var1(1,1);
            if ctx.callback and cell1~=ctx.value then
                ctx.callback(cell1);
            end;
            ctx.value=cell1;
        end;
        local function T(ctx,cell1,cell0,cell4,cell7,cell8,cell3,_,var3)
            local var3={};
            local var6=ctx.menu.open and ctx.tab.tabIndex==ctx.menu.tabIndex and ctx.index==1;
            local var7=ctx.background.Position+ctx.bgOffset;
            ctx.flags[cell1]=var3;
            var3.default=cell0 or 50;
            var3.min=cell4 or 0;
            var3.max=cell7 or 100;
            var3.step=cell8 or 1;
            var3.suffix=cell3 or"";
            var3.type='slider';
            var3.height=27;
            var3.value=var3.default;
            local cell4=(var3.default-var3.min)/(var3.max-var3.min);
            var3.buttonoutline=ctx.menu:draw((cell5[2][cell5[1]]),{Position=var7+var1(0,16),Size=var1(213,11),Color=cell6[2][cell6[1]].theme.outline,Visible=var6},'outline');
            var3.button=var4(ctx.menu:gradient({cell6[2][cell6[1]].theme.lightbackground,cell6[2][cell6[1]].theme.background},3),{Position=var3.buttonoutline.Position+var1(1,1),Size=var1(211,9),Color=cell6[2][cell6[1]].theme.background,Visible=var6});
            var3.highlight=var4(ctx.menu:gradient({cell6[2][cell6[1]].theme.accent,var5(cell6[2][cell6[1]].theme.accent,0.25)},3),{Position=var3.button.Position,Size=var1(math.clamp(cell4*211,0,211),9),Color=cell6[2][cell6[1]].theme.accent,Visible=var6});
            var3.text=ctx.menu:draw((cell2[2][cell2[1]]),{Position=var3.buttonoutline.Position+var1(2,-15.0),Size=14,Color=cell6[2][cell6[1]].theme.text,Text=cell1,Visible=var6},"text");
            var3.valuetext=ctx.menu:draw((cell2[2][cell2[1]]),{Position=var3.button.Position+var1(106,-3.0),Size=14,Center=true,Color=cell6[2][cell6[1]].theme.text,Text=tostring(cell0)..var3.suffix,Visible=var6},'text');
            var3.callback=_;
            var3.SetValue=var13;
            ctx.bgOffset=ctx.bgOffset+var1(0,var3.height);
            var2(ctx.elements,var3);
            return var3;
        end;
        local function var13(ctx,cell1)
            ctx.value=cell1;
            ctx.button.Color=cell1;
            ctx.buttonbackground.Color=var5(cell1,0.4);
            if ctx.callback then
                ctx.callback(cell1);
            end;
        end;
        local function var11(ctx,cell1,cell0)
            ctx.toggle:AddKeyBind(cell1,cell0);
        end;
        local function var12(ctx,cell1,cell0,cell4)
            ctx=ctx.type~='toggle'and ctx.toggle or ctx;
            local cell7={};
            local cell8=ctx.menu.open and ctx.tab.tabIndex==ctx.menu.tabIndex and ctx.sectionIndex==1;
            if cell1 then
                ctx.section.flags[cell1]=cell7;
            end;
            cell0=cell0 or cell6[2][cell6[1]].theme.accent;
            cell7.name=cell1 or"Color";
            cell7.callback=cell4;
            cell7.toggle=ctx;
            cell7.value=cell0;
            cell7.AddColorPicker=var12;
            cell7.buttonoutline=ctx.menu:draw((cell5[2][cell5[1]]),{Position=ctx.buttonoutline.Position+var1(187-ctx.additions,1),Size=var1(26,12),Color=cell6[2][cell6[1]].theme.outline,Visible=cell8},'outline');
            cell7.buttonbackground=ctx.menu:draw((cell5[2][cell5[1]]),{Position=cell7.buttonoutline.Position+var1(1,1),Size=var1(24,10),Color=var5(cell0,0.4),Visible=cell8},'accent');
            cell7.button=ctx.menu:draw((cell5[2][cell5[1]]),{Position=cell7.buttonoutline.Position+var1(3,3),Size=var1(20,6),Color=cell0,Visible=cell8},"accent");
            cell7.SetValue=var13;
            cell7.AddKeyBind=var11;
            ctx.additions=ctx.additions+33;
            var2(ctx.colors,cell7);
            return cell7;
        end;
        local function var13(ctx,cell1)
            if cell1 and cell1~='None'then
                ctx.text.Size=14;
                ctx.text.Text=cell1;
                task.spawn(function()
                    while ctx.text.TextBounds.cell2>ctx.button.Size.cell2 do
                        ctx.text.Size=ctx.text.Size-1;
                        cell4.RenderStepped:Wait();
                    end;
                end);
                if ctx.keyIndex then
                    ctx.menu.keybinds[ctx.keyIndex][1]=cell1;
                else
                    ctx.keyIndex=#ctx.menu.keybinds+1;
                    var2(ctx.menu.keybinds,ctx.keyIndex,{cell1,ctx});
                end;
            else
                ctx.text.Size=14;
                ctx.text.Text='None';
                if ctx.keyIndex then
                    ctx.menu.keybinds[ctx.keyIndex]=nil;
                    ctx.keyIndex=nil;
                end;
            end;
            if ctx.menu.UpdateKeyList then
                ctx.menu.UpdateKeyList();
            end;
        end;
        local function var11(ctx,cell1,cell0)
            if not ctx.keybind then
                local cell4={};
                local cell7=ctx.menu.open and ctx.tab.tabIndex==ctx.menu.tabIndex and ctx.sectionIndex==1;
                if cell0 then
                    ctx.section.flags[cell0]=cell4;
                end;
                cell1=cell1~=""and cell1 or'None';
                cell4.toggle=ctx;
                cell4.value=cell1;
                cell4.menu=ctx.menu;
                cell4.AddColorPicker=var12;
                cell4.buttonoutline=ctx.menu:draw((cell5[2][cell5[1]]),{Position=ctx.buttonoutline.Position+var1(171-ctx.additions,0),Size=var1(42,14),Color=cell6[2][cell6[1]].theme.outline,Visible=cell7},"outline");
                cell4.button=ctx.menu:draw((cell5[2][cell5[1]]),{Position=cell4.buttonoutline.Position+var1(1,1),Size=var1(40,12),Color=cell6[2][cell6[1]].theme.hidden,Visible=cell7},"hidden");
                cell4.text=ctx.menu:draw((cell2[2][cell2[1]]),{Position=cell4.button.Position+var1(21,-2.0),Size=14,Color=cell6[2][cell6[1]].theme.text,Text=cell1,Center=true,Visible=cell7},"text");
                cell4.SetValue=var13;
                ctx.keybind=cell4;
                ctx.additions=ctx.additions+49;
                if cell1~="None"then
                    cell4.keyIndex=#ctx.menu.keybinds+1;
                    var2(ctx.menu.keybinds,cell4.keyIndex,{cell1,cell4});
                end;
                return cell4;
            end;
        end;
        local function var13(ctx,cell1)
            ctx.value=cell1;
            ctx.button:SetColor(cell1 and{cell6[2][cell6[1]].theme.accent,var5(cell6[2][cell6[1]].theme.accent,0.25)}or{cell6[2][cell6[1]].theme.lightbackground,cell6[2][cell6[1]].theme.background});
            if ctx.callback then
                ctx.callback(cell1);
            end;
            if ctx.menu.keys and ctx.menu.keys.updateList then
                ctx.menu.keys.updateList();
            end;
        end;
        local function j(ctx,cell1,cell0,cell4,cell7)
            local cell7={};
            local cell8=ctx.menu.open and ctx.tab.tabIndex==ctx.menu.tabIndex and ctx.index==1;
            local cell3=ctx.background.Position+ctx.bgOffset;
            ctx.flags[cell1]=cell7;
            cell7.type="toggle";
            cell7.name=cell1;
            cell7.colors={};
            cell7.tab=ctx.tab;
            cell7.menu=ctx.menu;
            cell7.sectionIndex=ctx.index;
            cell7.section=ctx;
            cell7.height=15;
            cell7.additions=0;
            cell7.value=cell0==true;
            cell7.buttonoutline=ctx.menu:draw((cell5[2][cell5[1]]),{Position=cell3+var1(0,3),Size=var1(11,11),Color=cell6[2][cell6[1]].theme.outline,Visible=cell8},"outline");
            cell7.button=var4(ctx.menu:gradient({cell6[2][cell6[1]].theme.accent,var5(cell6[2][cell6[1]].theme.accent,0.25)},3),{Position=cell7.buttonoutline.Position+var1(1,1),Size=var1(9,9),Color=cell0 and cell6[2][cell6[1]].theme.accent or cell6[2][cell6[1]].theme.background,Visible=cell8});
            cell7.text=ctx.menu:draw((cell2[2][cell2[1]]),{Position=cell7.buttonoutline.Position+var1(16,-2.0),Size=14,Color=cell6[2][cell6[1]].theme.text,Text=cell1,Visible=cell8},"text");
            cell7.AddKeyBind=var11;
            cell7.AddColorPicker=var12;
            cell7.callback=cell4;
            cell7.SetValue=var13;
            ctx.bgOffset=ctx.bgOffset+var1(0,cell7.height);
            var2(ctx.elements,cell7);
            cell7.button:SetColor(not cell0 and{cell6[2][cell6[1]].theme.lightbackground,cell6[2][cell6[1]].theme.background});
            return cell7;
        end;
        local function var13(ctx,cell1)
            local cell0={};
            local cell4=ctx.menu.open and ctx.tab.tabIndex==ctx.menu.tabIndex;
            local cell7=ctx.sections[#ctx.sections];
            local cell8=cell7.button;
            ctx.menu.sectionIndexes[cell1]=cell0;
            cell0.background=cell7.background;
            cell0.index=#ctx.sections+1;
            cell0.buttonoutline=ctx.menu:draw((cell5[2][cell5[1]]),{Position=cell8.Position+var1(cell8.Size.cell2+1,0),Color=cell6[2][cell6[1]].theme.outline,Visible=cell4},"outline");
            cell0.button=ctx.menu:draw((cell5[2][cell5[1]]),{Position=cell0.buttonoutline.Position+var1(0,0),Color=cell6[2][cell6[1]].theme.hidden,Visible=cell4},"hidden");
            cell0.text=ctx.menu:draw((cell2[2][cell2[1]]),{Size=14,Color=cell6[2][cell6[1]].theme.hiddenText,Center=true,Text=cell1,Visible=cell4},'text');
            cell0.button.Size=var1(10+cell0.text.TextBounds.cell2,20);
            cell0.buttonoutline.Size=var1(11+cell0.text.TextBounds.cell2,21);
            cell0.text.Position=cell0.button.Position+var1(5+cell0.text.TextBounds.cell2*0.5,4);
            cell0.text.ZIndex=3;
            cell0.tab=ctx.tab;
            cell0.menu=ctx.menu;
            cell0.name=cell1;
            cell0.elements={};
            cell0.flags={};
            cell0.AddToggle=j;
            cell0.AddSlider=T;
            cell0.AddDropdown=var10;
            cell0.AddButton=var8;
            cell0.AddTextBox=var9;
            cell0.bgOffset=var1(8,4);
            var2(ctx.sections,cell0);
            return cell0;
        end;
        local function var11(ctx,cell1,cell0,cell4)
            local cell7={};
            local cell8=ctx.menu.open and ctx.tabIndex==ctx.menu.tabIndex;
            local cell3=cell0 and'right'or"left";
            ctx.menu.sectionIndexes[cell1]=cell7;
            cell4=cell4=="half"and 257 or cell4=="whole"and 518 or cell4=='third'and 170 or cell4;
            cell7.outline=ctx.menu:draw((cell5[2][cell5[1]]),{Size=var1(231,cell4),Position=ctx.menu.sectionbg.Position+var1(7+(cell0 and 235 or 0),3+ctx[cell3]),Color=cell6[2][cell6[1]].theme.outline,Visible=cell8},'outline');
            cell7.highlightoutline=ctx.menu:draw((cell5[2][cell5[1]]),{Size=var1(229,4),Position=cell7.outline.Position+var1(1,1),Color=cell6[2][cell6[1]].theme.outline,Visible=cell8},'outline');
            cell7.highlight=var4(ctx.menu:gradient({cell6[2][cell6[1]].theme.accent:Lerp(Color3.new(1,1,1),0.1),cell6[2][cell6[1]].theme.accent,var5(cell6[2][cell6[1]].theme.accent,0.4)},3),{Size=var1(229,3),Position=cell7.highlightoutline.Position,Color=cell6[2][cell6[1]].theme.accent,Visible=cell8});
            cell7.buttons=ctx.menu:draw((cell5[2][cell5[1]]),{Size=var1(229,20),Position=cell7.highlightoutline.Position+var1(0,4),Color=cell6[2][cell6[1]].theme.hidden,Visible=cell8},"hidden");
            cell7.buttonoutline=ctx.menu:draw((cell5[2][cell5[1]]),{Position=cell7.highlightoutline.Position+var1(0,4),Color=cell6[2][cell6[1]].theme.outline,Visible=cell8},'outline');
            cell7.button=ctx.menu:draw((cell5[2][cell5[1]]),{Position=cell7.highlightoutline.Position+var1(0,4),Color=cell6[2][cell6[1]].theme.background,Visible=cell8},"background");
            cell7.buttonbackground=var4(ctx.menu:gradient({cell6[2][cell6[1]].theme.lightbackground,cell6[2][cell6[1]].theme.background},8),{Position=cell7.highlightoutline.Position+var1(0,4),Color=cell6[2][cell6[1]].theme.background,Visible=cell8});
            cell7.text=ctx.menu:draw((cell2[2][cell2[1]]),{Size=14,Color=cell6[2][cell6[1]].theme.text,Center=true,Text=cell1,Visible=cell8},'text');
            cell7.button.Size=var1(10+cell7.text.TextBounds.cell2,21);
            cell7.buttonbackground.Size=cell7.button.Size;
            cell7.buttonbackground.ZIndex=2;
            cell7.buttonoutline.Size=var1(11+cell7.text.TextBounds.cell2,21);
            cell7.text.Position=cell7.buttons.Position+var1(5+cell7.text.TextBounds.cell2*0.5,4);
            cell7.text.ZIndex=3;
            cell7.background=ctx.menu:draw((cell5[2][cell5[1]]),{Size=var1(229,cell4-27),Position=cell7.outline.Position+var1(1,26),Color=cell6[2][cell6[1]].theme.background,Visible=cell8},"background");
            cell7.menu=ctx.menu;
            cell7.tab=ctx;
            cell7.name=cell1;
            cell7.sections={cell7};
            cell7.sectionIndex=1;
            cell7.index=1;
            cell7.AddSection=var13;
            cell7.elements={};
            cell7.flags={};
            cell7.AddToggle=j;
            cell7.AddSlider=T;
            cell7.AddDropdown=var10;
            cell7.AddButton=var8;
            cell7.AddTextBox=var9;
            cell7.bgOffset=var1(8,4);
            ctx[cell3]=ctx[cell3]+cell4+4;
            var2(ctx.mainSections,cell7);
            return cell7;
        end;
        local var8=game:GetService("Players");
        local var9=var8.LocalPlayer;
        local function var13(ctx)
            local cell1=ctx.playerdata;
            local cell4=ctx.playerstatus;
            local cell5=ctx.playerdrawings;
            local function cell8()
                for ctx,ctx in cell5 do
                    ctx.name.Text="";
                    ctx.team.Text="";
                    ctx.status.Text='';
                end;
                local cell0=math.max(#cell1-9,0);
                local cell7=math.min(ctx.scrollcount,cell0);
                ctx.scrollcount=cell7;
                for ctx=1,9 do
                    local cell0=cell1[ctx-cell7];
                    if cell0 then
                        local cell1=cell0==var9;
                        local cell7=cell0.Team~=nil;
                        local cell8=cell5[ctx];
                        cell8.name.Text=cell0.Name;
                        cell8.team.Text=cell7 and cell0.Team.Name or'None';
                        cell8.team.Color=cell7 and cell0.TeamColor.Color or cell6[2][cell6[1]].theme.text;
                        cell8.status.Text=cell1 and"Local Player"or cell4[cell0]or"None";
                        cell8.status.Color=cell1 and Color3.new(0.407843,0,0.87451)or cell6[2][cell6[1]].theme.text;
                    end;
                end;
            end;
            local function cell5(ctx,cell0)
                for cell4=1,#cell1 do
                    if cell1[cell4].Team==cell0 then
                        var2(cell1,cell4,ctx);
                        break;
                    end;
                end;
            end;
            local function cell6(ctx)
                ctx:GetPropertyChangedSignal("Team",function(cell0)
                    table.remove(cell1,table.find(cell1,ctx));
                    cell5(ctx,cell0);
                end);
            end;
            local cell2={};
            for ctx,ctx in var8:GetPlayers()do
                local cell1=ctx.Team or"Nil";
                if not cell2[cell1]then
                    cell2[cell1]={};
                end;
                var2(cell2[cell1],ctx);
            end;
            for ctx,ctx in cell2 do
                for ctx,ctx in ctx do
                    var2(cell1,ctx);
                    cell6(ctx);
                end;
            end;
            cell8();
            table.insert(cell7,var8.PlayerAdded:Connect(function(ctx)
                if ctx.Team then
                    cell5(ctx,ctx.Team);
                end;
                cell6(ctx);
                cell8();
            end));
            table.insert(cell7,var8.PlayerRemoving:Connect(function(cell5)
                table.remove(cell1,table.find(cell1,cell5));
                if table.find(cell4,cell5)then
                    cell4[cell5]=nil;
                end;
                if ctx.selected==cell5 then
                    ctx.playerPFP.Data=cell0;
                    ctx.playertext.Text='No Player Selected';
                    ctx.selected=nil;
                end;
                cell8();
            end));
            return cell8;
        end;
        local var10={};
        local function T(ctx,cell1,cell4)
            local cell7={playerdata={},listdata={},playerstatus={},scrollcount=0};
            local cell8=ctx.menu.open and ctx.tabIndex==ctx.menu.tabIndex;
            local cell3=344;
            cell7.type="playerlist";
            cell7.statuslist=cell1;
            cell7.status=cell4.status;
            cell7.votekick=cell4.votekick;
            cell7.spectate=cell4.spectate;
            cell7.outline=ctx.menu:draw((cell5[2][cell5[1]]),{Size=var1(466.0,cell3),Position=ctx.menu.sectionbg.Position+var1(7,3),Color=cell6[2][cell6[1]].theme.outline,Visible=cell8},'outline');
            cell7.highlightoutline=ctx.menu:draw((cell5[2][cell5[1]]),{Size=var1(464.0,4),Position=cell7.outline.Position+var1(1,1),Color=cell6[2][cell6[1]].theme.outline,Visible=cell8},'outline');
            cell7.highlight=var4(ctx.menu:gradient({cell6[2][cell6[1]].theme.accent:Lerp(Color3.new(1,1,1),0.1),cell6[2][cell6[1]].theme.accent,var5(cell6[2][cell6[1]].theme.accent,0.4)},3),{Size=var1(464.0,3),Position=cell7.highlightoutline.Position,Color=cell6[2][cell6[1]].theme.accent,Visible=cell8});
            cell7.buttons=ctx.menu:draw((cell5[2][cell5[1]]),{Size=var1(464.0,20),Position=cell7.highlightoutline.Position+var1(0,4),Color=cell6[2][cell6[1]].theme.hidden,Visible=cell8},"hidden");
            cell7.buttonoutline=ctx.menu:draw((cell5[2][cell5[1]]),{Position=cell7.highlightoutline.Position+var1(0,4),Color=cell6[2][cell6[1]].theme.outline,Visible=cell8},"outline");
            cell7.button=ctx.menu:draw((cell5[2][cell5[1]]),{Position=cell7.highlightoutline.Position+var1(0,4),Color=cell6[2][cell6[1]].theme.background,Visible=cell8},"background");
            cell7.buttonbackground=var4(ctx.menu:gradient({cell6[2][cell6[1]].theme.lightbackground,cell6[2][cell6[1]].theme.background},8),{Position=cell7.highlightoutline.Position+var1(0,4),Color=cell6[2][cell6[1]].theme.background,Visible=cell8});
            cell7.text=ctx.menu:draw((cell2[2][cell2[1]]),{Size=14,Color=cell6[2][cell6[1]].theme.text,Center=true,Text='Player List',Visible=cell8},'text');
            cell7.button.Size=var1(10+cell7.text.TextBounds.cell2,21);
            cell7.buttonbackground.Size=cell7.button.Size;
            cell7.buttonbackground.ZIndex=2;
            cell7.buttonoutline.Size=var1(11+cell7.text.TextBounds.cell2,21);
            cell7.text.Position=cell7.buttons.Position+var1(5+cell7.text.TextBounds.cell2*0.5,4);
            cell7.text.ZIndex=3;
            cell7.background=ctx.menu:draw((cell5[2][cell5[1]]),{Size=var1(464.0,cell3-27),Position=cell7.outline.Position+var1(1,26),Color=cell6[2][cell6[1]].theme.background,Visible=cell8},"background");
            cell7.playerBoxOutline=ctx.menu:draw((cell5[2][cell5[1]]),{Size=var1(448.0,210),Position=cell7.outline.Position+var1(9,44.0),Color=cell6[2][cell6[1]].theme.outline,Visible=cell8},"outline");
            cell7.playerBoxBackground=ctx.menu:draw((cell5[2][cell5[1]]),{Size=var1(446.0,208),Position=cell7.outline.Position+var1(10,45.0),Color=cell6[2][cell6[1]].theme.background,Visible=cell8},'background');
            cell7.playerPFPOutline=ctx.menu:draw((cell5[2][cell5[1]]),{Size=var1(74,74),Position=cell7.outline.Position+var1(9,262.0),Color=cell6[2][cell6[1]].theme.outline,Visible=cell8},"outline");
            cell7.playerPFP=ctx.menu:draw("Image",{Size=var1(72,72),Position=cell7.outline.Position+var1(10,263.0),Data=cell0,Visible=cell8},"outline");
            cell7.statusbuttonoutline=ctx.menu:draw((cell5[2][cell5[1]]),{Size=var1(149,20),Position=cell7.outline.Position+var1(308,276.0),Color=cell6[2][cell6[1]].theme.outline,Visible=cell8},'outline');
            cell7.statusbutton=var4(ctx.menu:gradient({cell6[2][cell6[1]].theme.lightbackground,cell6[2][cell6[1]].theme.background},6),{Size=var1(147,18),Position=cell7.outline.Position+var1(309,277.0),Visible=cell8});
            cell7.votekickbuttonoutline=ctx.menu:draw((cell5[2][cell5[1]]),{Size=var1(69,20),Position=cell7.outline.Position+var1(308,307.0),Color=cell6[2][cell6[1]].theme.outline,Visible=cell8},"outline");
            cell7.votekickbutton=var4(ctx.menu:gradient({cell6[2][cell6[1]].theme.lightbackground,cell6[2][cell6[1]].theme.background},6),{Size=var1(67,18),Position=cell7.outline.Position+var1(309,308.0),Visible=cell8});
            cell7.spectatebuttonoutline=ctx.menu:draw((cell5[2][cell5[1]]),{Size=var1(69,20),Position=cell7.outline.Position+var1(388.0,307.0),Color=cell6[2][cell6[1]].theme.outline,Visible=cell8},"outline");
            cell7.spectatebutton=var4(ctx.menu:gradient({cell6[2][cell6[1]].theme.lightbackground,cell6[2][cell6[1]].theme.background},6),{Size=var1(67,18),Position=cell7.outline.Position+var1(389.0,308.0),Visible=cell8});
            cell7.nametext=ctx.menu:draw((cell2[2][cell2[1]]),{Position=cell7.playerBoxOutline.Position+var1(4,-17.0),Size=14,Color=cell6[2][cell6[1]].theme.text,Text="Name",Visible=cell8},'text');
            cell7.teamtext=ctx.menu:draw((cell2[2][cell2[1]]),{Position=cell7.playerBoxOutline.Position+var1(152.0,-17.0),Size=14,Color=cell6[2][cell6[1]].theme.text,Text='Team',Visible=cell8},"text");
            cell7.statuslabeltext=ctx.menu:draw((cell2[2][cell2[1]]),{Position=cell7.playerBoxOutline.Position+var1(302.0,-17.0),Size=14,Color=cell6[2][cell6[1]].theme.text,Text="Status",Visible=cell8},'text');
            cell7.playertext=ctx.menu:draw((cell2[2][cell2[1]]),{Position=cell7.playerPFP.Position+var1(78,-2.0),Size=14,Color=cell6[2][cell6[1]].theme.text,Text='No Player Selected',Visible=cell8},"text");
            cell7.playerstatustext=ctx.menu:draw((cell2[2][cell2[1]]),{Position=cell7.statusbuttonoutline.Position+var1(-1.0,-17.0),Size=14,Color=cell6[2][cell6[1]].theme.text,Text='Player Status',Visible=cell8},'text');
            cell7.statustext=ctx.menu:draw((cell2[2][cell2[1]]),{Position=cell7.playerstatustext.Position+var1(6,19),Size=14,Color=cell6[2][cell6[1]].theme.text,Text="None",Visible=cell8},'text');
            cell7.droptext=ctx.menu:draw((cell2[2][cell2[1]]),{Position=cell7.playerstatustext.Position+var1(137,20),Size=14,Color=cell6[2][cell6[1]].theme.text,Text='-',Visible=cell8},"text");
            cell7.votekicktext=ctx.menu:draw((cell2[2][cell2[1]]),{Position=cell7.votekickbutton.Position+var1(33,1),Size=14,Center=true,Color=cell6[2][cell6[1]].theme.text,Text="Votekick",Visible=cell8},'text');
            cell7.spectatetext=ctx.menu:draw((cell2[2][cell2[1]]),{Position=cell7.spectatebutton.Position+var1(33,1),Size=14,Center=true,Color=cell6[2][cell6[1]].theme.text,Text="Spectate",Visible=cell8},"text");
            cell7.carrot=ctx.menu:draw((cell2[2][cell2[1]]),{Position=cell7.playerBoxBackground.Position+var1(437,-1.0),Size=14,Outline=false,Color=cell6[2][cell6[1]].theme.accent,Text='^',Visible=cell8},"accent");
            cell7.tinyv=ctx.menu:draw((cell2[2][cell2[1]]),{Position=cell7.playerBoxBackground.Position+var1(437,195),Size=11,Outline=false,Color=cell6[2][cell6[1]].theme.accent,Text="v",Visible=cell8},"accent");
            cell7.playerdrawings={};
            for cell1=1,9 do
                local cell0={};
                if cell1~=9 then
                    cell0.sectionline=ctx.menu:draw((cell5[2][cell5[1]]),{Size=var1(438,1),Position=cell7.playerBoxBackground.Position+var1(4,23*cell1),Color=cell6[2][cell6[1]].theme.outline,Visible=cell8},'outline');
                end;
                cell0.teamline=ctx.menu:draw((cell5[2][cell5[1]]),{Size=var1(1,cell1~=9 and 16 or 17),Position=cell7.playerBoxBackground.Position+var1(148,23*(cell1-1)+4),Color=cell6[2][cell6[1]].theme.outline,Visible=cell8},'outline');
                cell0.statusline=ctx.menu:draw((cell5[2][cell5[1]]),{Size=var1(1,cell1~=9 and 16 or 17),Position=cell7.playerBoxBackground.Position+var1(298,23*(cell1-1)+4),Color=cell6[2][cell6[1]].theme.outline,Visible=cell8},"outline");
                cell0.name=ctx.menu:draw((cell2[2][cell2[1]]),{Position=cell7.playerBoxBackground.Position+var1(4,23*(cell1-1)+5),Size=14,Color=cell6[2][cell6[1]].theme.text,Text='',Visible=cell8},'text');
                cell0.team=ctx.menu:draw((cell2[2][cell2[1]]),{Position=cell7.playerBoxBackground.Position+var1(152,23*(cell1-1)+5),Size=14,Color=cell6[2][cell6[1]].theme.text,Text="",Visible=cell8},'text');
                cell0.status=ctx.menu:draw((cell2[2][cell2[1]]),{Position=cell7.playerBoxBackground.Position+var1(302,23*(cell1-1)+5),Size=14,Color=cell6[2][cell6[1]].theme.text,Text="",Visible=cell8},"text");
                cell7.playerdrawings[cell1]=cell0;
            end;
            ctx.left=ctx.left+cell3+4;
            ctx.right=ctx.right+cell3+4;
            cell7.updatelist=var13(cell7);
            var2(ctx.mainSections,cell7);
            var2(var10,cell7);
            return cell7;
        end;
        local function var13(ctx,cell1)
            local cell0={};
            cell0.tabIndex=#ctx.tabs+1;
            cell0.button=ctx["tab"..tostring(cell0.tabIndex)];
            cell0.title=ctx:draw((cell2[2][cell2[1]]),{Size=15,Position=cell0.button.Position+var1(48,11),Color=cell6[2][cell6[1]].theme[cell0.tabIndex==ctx.tabIndex and"text"or"hiddenText"],Text=cell1,Center=true,Visible=ctx.open},"text");
            cell0.CreateSection=var11;
            cell0.CreatePlayerList=T;
            cell0.menu=ctx;
            cell0.left=0;
            cell0.right=0;
            cell0.mainSections={};
            var2(ctx.tabs,cell0);
            return cell0;
        end;
        local function T(ctx)
            for ctx,ctx in ctx.keys.drawCache do
                pcall(function()
                    ctx:Remove();
                end);
            end;
            ctx.keys=nil;
            ctx.DestroyKeyList=nil;
            ctx.UpdateKeyList=nil;
        end;
        local var11=Color3.new(1,1,1);
        local var12=Color3.new(0.65,0.65,0.65);
        local function j(ctx,cell1)
            local cell0={};
            cell0.include=cell1;
            cell0.drawCache={};
            cell0.draw=var7;
            cell0.gradient=_;
            cell0.outline=cell0:draw((cell5[2][cell5[1]]),{Color=cell6[2][cell6[1]].theme.outline,Visible=true},"outline");
            cell0.background=cell0:draw((cell5[2][cell5[1]]),{Color=cell6[2][cell6[1]].theme.background,Visible=true},'background');
            cell0.titlebackground=var4(cell0:gradient({cell6[2][cell6[1]].theme.lightbackground,cell6[2][cell6[1]].theme.background},7),{Color=cell6[2][cell6[1]].theme.accent,Visible=true});
            cell0.highlightoutline=cell0:draw((cell5[2][cell5[1]]),{Color=cell6[2][cell6[1]].theme.outline,Visible=true},"outline");
            cell0.highlight=var4(cell0:gradient({cell6[2][cell6[1]].theme.accent:Lerp(Color3.new(1,1,1),0.1),cell6[2][cell6[1]].theme.accent,var5(cell6[2][cell6[1]].theme.accent,0.4)},3),{Color=cell6[2][cell6[1]].theme.accent,Visible=true});
            cell0.title=cell0:draw((cell2[2][cell2[1]]),{Size=16,Color=cell6[2][cell6[1]].theme.text,Text="Keybinds",Visible=true},'text');
            local function cell1()
                if cell0.keybinds then
                    for ctx,ctx in cell0.keybinds do
                        ctx[1]:Remove();
                    end;
                end;
                local cell1={};
                for ctx,ctx in ctx.keybinds do
                    local cell4,cell5=table.unpack(ctx);
                    local ctx=cell5.toggle.section.text.Text..": "..cell5.toggle.text.Text;
                    if cell0.include then
                        ctx=ctx..' [ '..cell4.." ]";
                    end;
                    var2(cell1,{cell0:draw((cell2[2][cell2[1]]),{Size=16,Color=cell6[2][cell6[1]].theme.text,Text=ctx,Visible=true},"text"),cell5});
                end;
                cell0.keybinds=cell1;
            end;
            local function cell5()
                local ctx=#cell0.keybinds;
                local cell1=23+16*ctx;
                local cell4=150;
                for ctx,ctx in cell0.keybinds do
                    local cell1,cell0=table.unpack(ctx);
                    local ctx=cell1.TextBounds.cell2+4;
                    if ctx>cell4 then
                        cell4=ctx;
                    end;
                end;
                local cell5=var1(cell4,cell1);
                cell0.outline.Position=var1(9,workspace.CurrentCamera.ViewportSize.var6*0.5-cell1*0.5-1);
                cell0.outline.Size=cell5+var1(2,2);
                cell0.background.Position=cell0.outline.Position+var1(1,1);
                cell0.background.Size=cell5;
                cell0.titlebackground.Position=cell0.background.Position+var1(0,5);
                cell0.titlebackground.Size=var1(cell4,14);
                cell0.highlightoutline.Position=cell0.outline.Position;
                cell0.highlightoutline.Size=var1(cell4+2,5);
                cell0.highlight.Position=cell0.background.Position;
                cell0.highlight.Size=var1(cell4,3);
                cell0.title.Position=cell0.background.Position+var1(2,3);
                for ctx=1,ctx do
                    local cell1,cell4=table.unpack(cell0.keybinds[ctx]);
                    cell1.Color=cell4.toggle.value and var11 or var12;
                    cell1.Position=cell0.title.Position+var1(0,ctx*16+1);
                end;
            end;
            local function cell6()
                cell1();
                cell4.RenderStepped:Wait();
                cell5();
            end;
            cell0.updateKeybinds=cell1;
            cell0.updateList=cell5;
            ctx.keys=cell0;
            ctx.DestroyKeyList=T;
            ctx.UpdateKeyList=cell6;
            cell6();
        end;
        cell6[2][cell6[1]].CreateMenu=function(ctx,cell1,cell0,cell4)
            if cell0==nil then
                cell0=true;
            end;
            local cell6={};
            cell6.drawCache={};
            cell6.draw=var7;
            cell6.gradient=_;
            local cell7=var1(500,600);
            cell6.open=cell0;
            ctx.open=cell0;
            cell6.tabIndex=cell4 and math.clamp(cell4,1,5)or 1;
            cell6.outline=cell6:draw((cell5[2][cell5[1]]),{Size=cell7+var1(2,2),Position=cell3-cell7*0.5-var1(1,1),Color=ctx.theme.outline,Visible=cell0},'outline');
            cell6.background=cell6:draw((cell5[2][cell5[1]]),{Size=cell7,Position=cell3-cell7*0.5,Color=ctx.theme.background,Visible=cell0},"background");
            cell6.outline2=cell6:draw((cell5[2][cell5[1]]),{Size=var1(502,4),Position=cell6.outline.Position,Color=ctx.theme.outline,Visible=cell0},'outline');
            cell6.highlightoutline=cell6:draw((cell5[2][cell5[1]]),{Size=var1(500,4),Position=cell6.background.Position,Color=ctx.theme.outline,Visible=cell0},'outline');
            cell6.highlight=var4(cell6:gradient({ctx.theme.accent:Lerp(Color3.new(1,1,1),0.1),ctx.theme.accent,var5(ctx.theme.accent,0.4)},3),{Size=var1(500,3),Position=cell6.background.Position,Color=ctx.theme.accent,Visible=cell0});
            cell6.titlebackground=var4(cell6:gradient({ctx.theme.lightbackground,ctx.theme.background},7),{Size=var1(500,21),Position=cell6.background.Position+var1(0,4),Color=ctx.theme.accent,Visible=cell0});
            cell6.title=cell6:draw((cell2[2][cell2[1]]),{Size=16,Position=cell6.background.Position+var1(5,5),Color=ctx.theme.text,Text=cell1,Visible=cell0},"text");
            cell6.inline=cell6:draw((cell5[2][cell5[1]]),{Size=cell7+var1(-18.0,-33.0),Position=cell6.outline.Position+var1(10,25),Color=ctx.theme.outline,Visible=cell0},"outline");
            cell6.tab1=cell6:draw((cell5[2][cell5[1]]),{Size=var1(95,35),Position=cell6.inline.Position+var1(1,3),Color=ctx.theme.hidden,Visible=cell0},'hidden');
            cell6.tab2=cell6:draw((cell5[2][cell5[1]]),{Size=var1(95,35),Position=cell6.tab1.Position+var1(96,0),Color=ctx.theme.hidden,Visible=cell0},"hidden");
            cell6.tab3=cell6:draw((cell5[2][cell5[1]]),{Size=var1(96,35),Position=cell6.tab2.Position+var1(96,0),Color=ctx.theme.hidden,Visible=cell0},'hidden');
            cell6.tab4=cell6:draw((cell5[2][cell5[1]]),{Size=var1(95,35),Position=cell6.tab3.Position+var1(97,0),Color=ctx.theme.hidden,Visible=cell0},'hidden');
            cell6.tab5=cell6:draw((cell5[2][cell5[1]]),{Size=var1(95,35),Position=cell6.tab4.Position+var1(96,0),Color=ctx.theme.hidden,Visible=cell0},'hidden');
            cell6.tabbackground=var4(cell6:gradient({ctx.theme.lightbackground,ctx.theme.background},14),{Visible=cell0});
            cell6.inlightoutline=cell6:draw((cell5[2][cell5[1]]),{Size=var1(480,4),Position=cell6.inline.Position+var1(1,1),Color=ctx.theme.outline,Visible=cell0},'outline');
            cell6.inlight=var4(cell6:gradient({ctx.theme.accent:Lerp(Color3.new(1,1,1),0.20),ctx.theme.accent,var5(ctx.theme.accent,0.4)},3),{Size=var1(480,3),Position=cell6.inlightoutline.Position,Color=ctx.theme.accent,Visible=cell0});
            cell6.sectionbg=cell6:draw((cell5[2][cell5[1]]),{Size=var1(480,527),Position=cell6.inlight.Position+var1(0,38),Color=ctx.theme.background,Visible=cell0},'background');
            cell6.sectionIndexes={};
            cell6.tabs={};
            cell6.keybinds={};
            cell6.UpdateTheme=var3;
            cell6.GetValue=var6;
            cell6.SetValue=f;
            cell6.CreateTab=var13;
            local cell1=cell6["tab"..tostring(cell6.tabIndex)];
            cell1.Color=ctx.theme.background;
            cell1.Size=cell1.Size+var1(0,1);
            cell6.tabbackground.Position=cell1.Position;
            cell6.tabbackground.Size=cell1.Size;
            cell6.CreateKeyList=j;
            var2(ctx.menus,cell6);
            return cell6;
        end;
        local function cell3(ctx,cell1)
            local cell0,cell4=ctx.cell2,ctx.var6;
            local ctx,cell5=cell1.cell2,cell1.var6;
            return cell0>=0 and cell0<=ctx and cell4>=0 and cell4<=cell5;
        end;
        local function var3(ctx,cell1)
            return cell3(ctx-cell1.Position,cell1.Size);
        end;
        local function var6(ctx)
            local cell1={};
            for ctx,ctx in ctx.elements do
                if ctx.type=="toggle"then
                    var2(cell1,ctx.buttonoutline);
                    var2(cell1,ctx.button);
                    var2(cell1,ctx.text);
                    if ctx.keybind then
                        var2(cell1,ctx.keybind.buttonoutline);
                        var2(cell1,ctx.keybind.button);
                        var2(cell1,ctx.keybind.text);
                    end;
                    for cell0=1,#ctx.colors do
                        local cell4=ctx.colors[cell0];
                        var2(cell1,cell4.buttonoutline);
                        var2(cell1,cell4.buttonbackground);
                        var2(cell1,cell4.button);
                    end;elseif ctx.type=='slider'then
                    var2(cell1,ctx.buttonoutline);
                    var2(cell1,ctx.button);
                    var2(cell1,ctx.highlight);
                    var2(cell1,ctx.text);
                    var2(cell1,ctx.valuetext);elseif ctx.type=="dropdown"then
                    var2(cell1,ctx.buttonoutline);
                    var2(cell1,ctx.button);
                    var2(cell1,ctx.text);
                    var2(cell1,ctx.valuetext);
                    var2(cell1,ctx.droptext);elseif ctx.type=='button'then
                    var2(cell1,ctx.buttonoutline);
                    var2(cell1,ctx.button);
                    var2(cell1,ctx.text);elseif ctx.type=='textbox'then
                    var2(cell1,ctx.buttonoutline);
                    var2(cell1,ctx.button);
                    var2(cell1,ctx.text);
                    var2(cell1,ctx.valuetext);
                end;
            end;
            return cell1;
        end;
        local function f(ctx)
            local cell1={};
            for ctx,ctx in ctx.mainSections do
                if ctx.type=='playerlist'then
                    var2(cell1,ctx.outline);
                    var2(cell1,ctx.highlightoutline);
                    var2(cell1,ctx.highlight);
                    var2(cell1,ctx.buttons);
                    var2(cell1,ctx.buttonoutline);
                    var2(cell1,ctx.button);
                    var2(cell1,ctx.buttonbackground);
                    var2(cell1,ctx.text);
                    var2(cell1,ctx.background);
                    var2(cell1,ctx.playerBoxOutline);
                    var2(cell1,ctx.playerBoxBackground);
                    var2(cell1,ctx.playerPFPOutline);
                    var2(cell1,ctx.playerPFP);
                    var2(cell1,ctx.statusbuttonoutline);
                    var2(cell1,ctx.statusbutton);
                    var2(cell1,ctx.votekickbuttonoutline);
                    var2(cell1,ctx.votekickbutton);
                    var2(cell1,ctx.spectatebuttonoutline);
                    var2(cell1,ctx.spectatebutton);
                    var2(cell1,ctx.nametext);
                    var2(cell1,ctx.teamtext);
                    var2(cell1,ctx.statuslabeltext);
                    var2(cell1,ctx.playertext);
                    var2(cell1,ctx.playerstatustext);
                    var2(cell1,ctx.statustext);
                    var2(cell1,ctx.droptext);
                    var2(cell1,ctx.votekicktext);
                    var2(cell1,ctx.spectatetext);
                    var2(cell1,ctx.carrot);
                    var2(cell1,ctx.tinyv);
                    for ctx,ctx in ctx.playerdrawings do
                        if ctx.sectionline then
                            var2(cell1,ctx.sectionline);
                        end;
                        var2(cell1,ctx.teamline);
                        var2(cell1,ctx.statusline);
                        var2(cell1,ctx.name);
                        var2(cell1,ctx.team);
                        var2(cell1,ctx.status);
                    end;
                else
                    var2(cell1,ctx.outline);
                    var2(cell1,ctx.highlightoutline);
                    var2(cell1,ctx.buttons);
                    var2(cell1,ctx.highlight);
                    var2(cell1,ctx.background);
                    for cell0,cell4 in ctx.sections do
                        var2(cell1,cell4.buttonoutline);
                        var2(cell1,cell4.buttonbackground);
                        var2(cell1,cell4.button);
                        var2(cell1,cell4.text);
                        if cell0==ctx.sectionIndex then
                            for ctx,ctx in var6(cell4)do
                                var2(cell1,ctx);
                            end;
                        end;
                    end;
                end;
            end;
            return cell1;
        end;
        local var13,T,var11,var12,j,c,l,w;
        local var14=0.125;
        local var15=15;
        local e=0;
        local var16="QWERTYUIOPASDFGHJKLZXCVBNM";
        local var17={Backquote='~',One='!',Two='@',Three="#",Four='$',Five="%",Six='^',Seven='&',Eight='*',Nine="(",Zero=')',Minus="_",Equals='+',LeftBracket='{',RightBracket=']',BackSlash='|',Semicolon=':',Quote="\"",Comma="<",Period='>',Slash="?"};
        local var18={Space=' ',QuotedDouble="\34",Hash='#',Dollar='$',Percent="%",Ampersand='&',Quote='\'',LeftParenthesis='(',RightParenthesis=")",Asterisk='*',Plus="+",Comma=',',Minus="-",Period='.',Slash='/',Zero="0",One='1',Two="2",Three='3',Four='4',Five="5",Six='6',Seven="7",Eight="8",Nine="9",Colon=':',Semicolon=";",LessThan="<",Equals='=',GreaterThan='>',Question='?',At="@",LeftBracket="[",BackSlash='\92',RightBracket=']',Caret="^",Underscore='_',Backquote="`",LeftCurly='{',Pipe="|",RightCurly="}",Tilde="~"};
        table.insert(cell7,cell8.InputBegan:Connect(function(ctx)
            if ctx.KeyCode~=Enum.KeyCode.Unknown then
                local cell1=ctx.KeyCode.Name;
                if c then
                    local ctx=c.valuetext.Text;
                    if cell1=='Backspace'or cell1=="Delete"then
                        ctx=string.sub(ctx,1,string.len(ctx)-1);elseif cell1=="Return"or cell1=='Escape'then
                        c:SetValue(ctx);
                        c=false;
                        return;
                    else
                        local cell0=not cell8:IsKeyDown(Enum.KeyCode.LeftShift)and not cell8:IsKeyDown(Enum.KeyCode.RightShift);
                        if string.find(var16,cell1)then
                            if cell0 then
                                cell1=string.lower(cell1);
                            end;
                            ctx=ctx..cell1;elseif not cell0 and var17[cell1]then
                            ctx=ctx..var17[cell1];elseif var18[cell1]then
                            ctx=ctx..var18[cell1];
                        end;
                    end;
                    c.valuetext.Text=ctx;
                    return;
                end;
                if l then
                    if cell1=="Escape"then
                        l:SetValue();
                        l=false;
                    else
                        l:SetValue(cell1);
                        l=false;
                    end;
                    return;
                end;
                for ctx,ctx in cell6[2][cell6[1]].menus do
                    for cell0,cell0 in ctx.keybinds do
                        if cell1==cell0[1]then
                            cell0[2].toggle:SetValue(not cell0[2].toggle.value);
                            if ctx.keys and ctx.keys.updateList then
                                ctx.keys.updateList();
                            end;
                        end;
                    end;
                end;
                local cell1=os.clock();
                if ctx.KeyCode==Enum.KeyCode[cell6[2][cell6[1]].toggleKeybind]and cell1-e>var14*2 and not T and not var11 and not var12 and not w then
                    cell6[2][cell6[1]].open=not cell6[2][cell6[1]].open;
                    e=cell1;
                    for ctx,ctx in cell6[2][cell6[1]].menus do
                        local cell1=(cell6[2][cell6[1]].open and 0 or 1);
                        local cell0=1/var15;
                        local cell4=cell0*(cell6[2][cell6[1]].open and 1 or-1.0);
                        local cell5=cell0*var14;
                        local cell0={ctx.outline,ctx.background,ctx.outline2,ctx.highlightoutline,ctx.highlight,ctx.title,ctx.inline,ctx.tab1,ctx.tab2,ctx.tab3,ctx.tab4,ctx.tab5,ctx.inlightoutline,ctx.inlight,ctx.sectionbg,ctx.titlebackground,ctx.tabbackground};
                        ctx.open=cell6[2][cell6[1]].open;
                        if ctx.updateCache then
                            ctx.updateCache();
                        end;
                        for ctx,ctx in f(ctx.tabs[ctx.tabIndex])do
                            var2(cell0,ctx);
                        end;
                        for ctx,ctx in ctx.tabs do
                            var2(cell0,ctx.title);
                        end;
                        task.spawn(function()
                            if cell6[2][cell6[1]].open then
                                for ctx,ctx in cell0 do
                                    ctx.Visible=true;
                                end;
                            end;
                            for ctx=1,var15 do
                                cell1=cell1+cell4;
                                for ctx,ctx in cell0 do
                                    ctx.Transparency=cell1;
                                end;
                                task.wait(cell5);
                            end;
                            if not cell6[2][cell6[1]].open then
                                for ctx,ctx in cell0 do
                                    ctx.Visible=false;
                                end;
                            end;
                        end);
                    end;
                end;
            end;
        end));
        table.insert(cell7,cell8.InputChanged:Connect(function(ctx)
            if ctx.UserInputType==Enum.UserInputType.MouseWheel then
                for cell1,cell1 in var10 do
                    if cell1.playerBoxBackground.Visible and var3(cell8:GetMouseLocation(),cell1.playerBoxBackground)then
                        cell1.scrollcount=math.max(math.min(cell1.scrollcount+(ctx.Position.Z>0 and 1 or-1.0),0),-#cell1.playerdata+9);
                        cell1.updatelist();
                    end;
                end;
            end;
        end));
        local var2=60;
        local var10=1/var2;
        local var2=false;
        table.insert(cell7,cell4.RenderStepped:Connect(function(cell4)
            local cell4=cell8:IsMouseButtonPressed(Enum.UserInputType.MouseButton1);
            local cell7=cell4 and not var2;
            var2=cell4;
            if cell6[2][cell6[1]].open then
                if var11 then
                    if cell4 then
                        local ctx=cell8:GetMouseLocation().cell2-var11.button.Position.cell2;
                        local cell1=math.clamp(ctx,0,211)/211;
                        local ctx=var11.max-var11.min;
                        local cell0=math.floor(ctx*cell1/var11.step+0.5);
                        var11:SetValue(var11.min+cell0*var11.step);
                        return;
                    else
                        var11=false;
                    end;
                end;
                if var12 then
                    if cell7 then
                        local ctx=cell8:GetMouseLocation();
                        local cell1=var12.value;
                        for cell0,cell0 in var12.optionDrawings do
                            if var3(ctx,cell0.button)then
                                cell1=cell0.valuetext.Text;
                            end;
                            for ctx,ctx in cell0 do
                                ctx:Remove();
                            end;
                        end;
                        var12:SetValue(cell1);
                        var12.optionDrawings=nil;
                        var12=false;
                    end;
                    return;
                end;
                if j then
                    if cell7 then
                        local ctx=cell8:GetMouseLocation();
                        local cell1;
                        for cell0,cell0 in j.buttons do
                            if var3(ctx,cell0.button)then
                                cell1=cell0.status;
                                break;
                            end;
                        end;
                        for ctx,ctx in j.drawCache do
                            ctx:Remove();
                        end;
                        if cell1 then
                            local ctx=j.list.selected;
                            j.list.playerstatus[ctx]=cell1;
                            j.list.status(ctx,cell1);
                            j.list.updatelist();
                        end;
                        j=nil;
                    end;
                    return;
                end;
                if c then
                    if cell7 then
                        c:SetValue(c.valuetext.Text);
                        c=false;
                    end;
                    return;
                end;
                if l then
                    if cell7 then
                        l:SetValue();
                        l=false;
                    end;
                    return;
                end;
                if w then
                    local ctx=cell8:GetMouseLocation();
                    local cell1=w.picker;
                    if cell7 then
                        if var3(ctx,cell1.outline)then
                            local cell0=os.clock();
                            if ctx.var6<cell1.outline.Position.var6+18 then
                                cell1.dragging={ctx,cell0};elseif var3(ctx,cell1.hsvOutline)then
                                cell1.clicked={"hsv",cell0,Vector2.zero};elseif var3(ctx,cell1.hue)then
                                cell1.clicked={'hue',cell0,Vector2.zero};elseif var3(ctx,cell1.valuebar)then
                                cell1.clicked={"val",cell0,Vector2.zero};elseif cell3(ctx-(cell1.background.Position+var1(193,135)),var1(80,80))then
                                for ctx,ctx in cell1.drawCache do
                                    ctx:Remove();
                                end;
                                w:SetValue(Color3.fromHSV(table.unpack(cell1.current)));
                                w.picker=nil;
                                w=nil;
                            end;
                        else
                            for ctx,ctx in cell1.drawCache do
                                ctx:Remove();
                            end;
                            w:SetValue(w.value);
                            w.picker=nil;
                            w=nil;
                        end;elseif cell4 then
                        local cell0=os.clock();
                        if cell1.dragging then
                            local cell4,cell5=table.unpack(cell1.dragging);
                            if cell0>cell5+var10 then
                                local cell5=ctx-cell4;
                                if cell5.Magnitude>0 then
                                    for ctx,ctx in cell1.drawCache do
                                        ctx.Position=ctx.Position+cell5;
                                    end;
                                    cell1.dragging={ctx,cell0};
                                end;
                            end;
                        end;
                        if cell1.clicked then
                            local cell4,cell5,cell6=table.unpack(cell1.clicked);
                            if cell0>cell5+var10 and(ctx-cell6).Magnitude>0 then
                                if cell4=='hsv'then
                                    local cell0=cell1.hsvOutline.Position+var1(1,1);
                                    local cell4=ctx-cell0;
                                    local ctx,cell5=math.clamp(cell4.cell2,0,166),math.clamp(cell4.var6,0,166);
                                    local cell4=ctx/166;
                                    local cell6=1-cell5/166;
                                    cell1.newColor.Color=Color3.fromHSV(cell1.current[1],cell4,cell6);
                                    cell1.current[2]=cell4;
                                    cell1.current[3]=cell6;
                                    cell1.hsvButtonOutline.Position=cell0+var1(ctx-3,cell5-3);
                                    cell1.hsvButton.Position=cell0+var1(ctx-2,cell5-2);
                                    cell1.valueButtonOutline.Position=var1(cell1.valuebar.Position.cell2+166-cell5-3,cell1.valueButtonOutline.Position.var6);
                                    cell1.valueButton.Position=cell1.valueButtonOutline.Position+var1(1,1);elseif cell4=='val'then
                                    local cell0=math.clamp(ctx.cell2-cell1.valuebar.Position.cell2,0,166);
                                    local ctx=cell0/166;
                                    cell1.newColor.Color=Color3.fromHSV(cell1.current[1],cell1.current[2],ctx);
                                    cell1.current[3]=ctx;
                                    cell1.valueButtonOutline.Position=var1(cell1.valuebar.Position.cell2+cell0-3,cell1.valueButtonOutline.Position.var6);
                                    cell1.valueButton.Position=cell1.valueButtonOutline.Position+var1(1,1);
                                    cell1.hsvButtonOutline.Position=var1(cell1.hsvButtonOutline.Position.cell2,cell1.hsvOutline.Position.var6+166-cell0-2);
                                    cell1.hsvButton.Position=cell1.hsvButtonOutline.Position+var1(1,1);elseif cell4=="hue"then
                                    local cell4=math.clamp(ctx.var6-cell1.hue.Position.var6,0,166);
                                    local ctx=(166-cell4)/166;
                                    cell1.newColor.Color=Color3.fromHSV(ctx,cell1.current[2],cell1.current[3]);
                                    cell1.current[1]=ctx;
                                    cell1.hueButtonOutline.Position=var1(cell1.hueButtonOutline.Position.cell2,cell1.hue.Position.var6+cell4-3);
                                    cell1.hueButton.Position=cell1.hueButtonOutline.Position+var1(1,1);
                                    cell1.clicked[2]=cell0;
                                    cell1.hueSquare.Color=Color3.fromHSV(ctx,1,1);
                                end;
                            end;
                        end;elseif cell1.dragging then
                        cell1.dragging=false;elseif cell1.clicked then
                        cell1.clicked=false;
                    end;
                    return;
                end;
                for var2,var2 in cell6[2][cell6[1]].menus do
                    if var2.open then
                        local var10=cell8:GetMouseLocation();
                        local cell8=var3(var10,var2.outline);
                        local var14=cell8 and var3(var10,var2.inline);
                        if cell7 and not T and cell8 and not var14 then
                            T=true;
                            var13=var10;
                        end;
                        if T and cell4 then
                            local ctx=var10-var13;
                            if ctx.Magnitude>0 then
                                for cell1,cell1 in var2.drawCache do
                                    cell1.Position=cell1.Position+ctx;
                                end;
                                var13=var10;
                            end;
                        else
                            T=false;
                        end;
                        if var14 then
                            local cell4=var2.sectionbg.Position;
                            if var10.var6<cell4.var6 then
                                if cell7 then
                                    local ctx=math.clamp(math.ceil((var10.cell2-cell4.cell2)/96),1,5);
                                    local cell1=var2.tabs[var2.tabIndex];
                                    local cell0=var2.tabs[ctx];
                                    cell1.title.Color=cell6[2][cell6[1]].theme.hiddenText;
                                    cell0.title.Color=cell6[2][cell6[1]].theme.text;
                                    local cell4=var2['tab'..tostring(var2.tabIndex)];
                                    local cell5=var2['tab'..tostring(ctx)];
                                    cell4.Size=cell4.Size-var1(0,1);
                                    cell5.Size=cell5.Size+var1(0,1);
                                    cell4.Color=cell6[2][cell6[1]].theme.hidden;
                                    cell5.Color=cell6[2][cell6[1]].theme.background;
                                    var2.tabbackground.Position=cell5.Position;
                                    var2.tabbackground.Size=cell5.Size;
                                    for ctx,ctx in f(cell1)do
                                        ctx.Visible=false;
                                    end;
                                    for ctx,ctx in f(cell0)do
                                        ctx.Visible=true;
                                    end;
                                    var2.tabIndex=ctx;
                                    if var2.updateCache then
                                        var2.updateCache();
                                    end;
                                end;
                            else
                                for cell4,cell4 in var2.tabs[var2.tabIndex].mainSections do
                                    if cell4.type=='playerlist'then
                                        if cell7 and var3(var10,cell4.outline)then
                                            if var3(var10,cell4.playerBoxBackground)then
                                                local ctx=math.min(math.ceil((var10.var6-cell4.playerBoxBackground.Position.var6)/23),9);
                                                local cell1=cell4.playerdata[ctx-cell4.scrollcount];
                                                if cell1 and cell1~=var9 then
                                                    cell4.selected=cell1;
                                                    cell4.playerPFP.Data=var8:GetUserThumbnailAsync(cell1.UserId,Enum.ThumbnailType.HeadShot,Enum.ThumbnailSize.Size420x420)or cell0;
                                                    cell4.playertext.Text=cell1.Name;
                                                end;
                                            end;
                                            if cell4.selected then
                                                if var3(var10,cell4.votekickbuttonoutline)then
                                                    cell4.votekick(cell4.selected);
                                                end;
                                                if var3(var10,cell4.spectatebuttonoutline)then
                                                    cell4.votekick(cell4.selected);
                                                end;
                                                local ctx=cell4.statusbuttonoutline;
                                                if var3(var10,ctx)then
                                                    j={list=cell4,buttons={},drawCache={},draw=var7};
                                                    for cell1=1,#cell4.statuslist+1 do
                                                        local cell0=cell1==1 and"None"or cell4.statuslist[cell1-1];
                                                        local cell4={};
                                                        cell4.status=cell0;
                                                        cell4.outline=j:draw((cell5[2][cell5[1]]),{Size=var1(149,20),Position=ctx.Position+var1(0,19*cell1),Color=cell6[2][cell6[1]].theme.outline,Visible=true,ZIndex=4},"outline");
                                                        cell4.button=j:draw((cell5[2][cell5[1]]),{Size=var1(147,18),Position=cell4.outline.Position+var1(1,1),Color=cell6[2][cell6[1]].theme.background,Visible=true,ZIndex=4},"outline");
                                                        cell4.text=j:draw((cell2[2][cell2[1]]),{Position=cell4.button.Position+var1(4,1),Size=14,Color=cell6[2][cell6[1]].theme.text,Text=cell0,Visible=true,ZIndex=4},"text");
                                                        j.buttons[cell1]=cell4;
                                                    end;
                                                end;
                                            end;
                                        end;elseif var3(var10,cell4.outline)then
                                        if var10.var6<cell4.background.Position.var6 then
                                            if cell7 then
                                                for ctx,cell1 in cell4.sections do
                                                    if var3(var10,cell1.button)then
                                                        local cell0=cell4.sections[cell4.sectionIndex];
                                                        cell0.text.Color=cell6[2][cell6[1]].theme.hiddenText;
                                                        cell1.text.Color=cell6[2][cell6[1]].theme.text;
                                                        cell0.button.Size=cell0.button.Size-var1(0,1);
                                                        cell1.button.Size=cell1.button.Size+var1(0,1);
                                                        cell0.button.Color=cell6[2][cell6[1]].theme.hidden;
                                                        cell1.button.Color=cell6[2][cell6[1]].theme.background;
                                                        cell4.buttonbackground.Position=cell1.button.Position;
                                                        cell4.buttonbackground.Size=cell1.button.Size;
                                                        for ctx,ctx in var6(cell0)do
                                                            ctx.Visible=false;
                                                        end;
                                                        for ctx,ctx in var6(cell1)do
                                                            ctx.Visible=true;
                                                        end;
                                                        cell4.sectionIndex=ctx;
                                                    end;
                                                end;
                                            end;
                                        else
                                            if cell7 then
                                                local cell0=cell4.sections[cell4.sectionIndex];
                                                local cell7=var10-(cell4.background.Position+var1(8,4));
                                                local cell4=0;
                                                for cell8=1,#cell0.elements do
                                                    local var6=cell0.elements[cell8];
                                                    if cell3(cell7-var1(0,cell4),var1(230,var6.height))then
                                                        if var6.type=='toggle'then
                                                            if var6.keybind and var3(var10,var6.keybind.buttonoutline)then
                                                                var6.keybind:SetValue();
                                                                var6.keybind.text.Text="...";
                                                                l=var6.keybind;
                                                                return;
                                                            end;
                                                            for cell0,cell0 in var6.colors do
                                                                if var3(var10,cell0.buttonoutline)then
                                                                    local cell4={drawCache={},draw=var7,gradient=_};
                                                                    cell4.outline=cell4:draw((cell5[2][cell5[1]]),{Position=cell0.toggle.buttonoutline.Position+var1(-57.0,-8.0),Size=var1(275,217),Color=cell6[2][cell6[1]].theme.outline,Visible=true,ZIndex=4});
                                                                    cell4.background=cell4:draw((cell5[2][cell5[1]]),{Position=cell4.outline.Position+var1(1,1),Size=var1(273,215),Color=cell6[2][cell6[1]].theme.background,Visible=true,ZIndex=4});
                                                                    cell4.highlightbackground=cell4:draw((cell5[2][cell5[1]]),{Position=cell4.outline.Position+var1(1,1),Size=var1(273,4),Color=cell6[2][cell6[1]].theme.outline,Visible=true,ZIndex=4});
                                                                    cell4.highlight=var4(cell4:gradient({cell6[2][cell6[1]].theme.accent:Lerp(Color3.new(1,1,1),0.1),cell6[2][cell6[1]].theme.accent,var5(cell6[2][cell6[1]].theme.accent,0.4)},3),{Position=cell4.highlightbackground.Position,Size=var1(273,3),Visible=true,ZIndex=4});
                                                                    cell4.titlebackground=var4(cell4:gradient({cell6[2][cell6[1]].theme.lightbackground,cell6[2][cell6[1]].theme.background},6),{Size=var1(273,17),Position=cell4.background.Position+var1(0,4),Visible=true,ZIndex=4});
                                                                    cell4.title=cell4:draw((cell2[2][cell2[1]]),{Position=cell4.background.Position+var1(3,3),Size=14,Color=cell6[2][cell6[1]].theme.text,Text=cell0.name,Visible=true,ZIndex=4});
                                                                    cell4.hsvOutline=cell4:draw((cell5[2][cell5[1]]),{Position=cell4.background.Position+var1(7,19),Size=var1(168.0,168),Color=cell6[2][cell6[1]].theme.outline,Visible=true,ZIndex=4});
                                                                    cell4.hueOutline=cell4:draw((cell5[2][cell5[1]]),{Position=cell4.hsvOutline.Position+var1(7+cell4.hsvOutline.Size.cell2,0),Size=var1(12,168),Color=cell6[2][cell6[1]].theme.outline,Visible=true,ZIndex=4});
                                                                    cell4.hue=cell4:draw("Image",{Position=cell4.hsvOutline.Position+var1(8+cell4.hsvOutline.Size.cell2,1),Size=var1(10,166),Data=ctx,Visible=true,ZIndex=4});
                                                                    cell4.valueOutline=cell4:draw((cell5[2][cell5[1]]),{Position=cell4.background.Position+var1(7,195),Size=var1(168.0,12),Color=cell6[2][cell6[1]].theme.outline,Visible=true,ZIndex=4});
                                                                    cell4.valuebar=cell4:draw('Image',{Position=cell4.background.Position+var1(8,196),Size=var1(166.0,10),Data=cell1,Visible=true,ZIndex=4});
                                                                    cell4.newtext=cell4:draw((cell2[2][cell2[1]]),{Position=cell4.hueOutline.Position+var1(19,-2.0),Size=14,Color=cell6[2][cell6[1]].theme.text,Text='New Color',Visible=true,ZIndex=4});
                                                                    cell4.newOutline=cell4:draw((cell5[2][cell5[1]]),{Position=cell4.newtext.Position+var1(0,17),Size=var1(65,35),Color=cell6[2][cell6[1]].theme.outline,Visible=true,ZIndex=4});
                                                                    cell4.newColor=cell4:draw((cell5[2][cell5[1]]),{Position=cell4.newtext.Position+var1(1,18),Size=var1(63,33),Color=cell0.value,Visible=true,ZIndex=4});
                                                                    cell4.oldtext=cell4:draw((cell2[2][cell2[1]]),{Position=cell4.hueOutline.Position+var1(19,52),Size=14,Color=cell6[2][cell6[1]].theme.text,Text="Old Color",Visible=true,ZIndex=4});
                                                                    cell4.oldOutline=cell4:draw((cell5[2][cell5[1]]),{Position=cell4.oldtext.Position+var1(0,17),Size=var1(65,35),Color=cell6[2][cell6[1]].theme.outline,Visible=true,ZIndex=4});
                                                                    cell4.oldColor=cell4:draw((cell5[2][cell5[1]]),{Position=cell4.oldtext.Position+var1(1,18),Size=var1(63,33),Color=cell0.value,Visible=true,ZIndex=4});
                                                                    cell4.applytext=cell4:draw((cell2[2][cell2[1]]),{Position=cell4.hueOutline.Position+var1(27,175),Size=14,Color=cell6[2][cell6[1]].theme.text,Text='[  Apply  ]',Visible=true,ZIndex=4});
                                                                    cell4.colordrawings={};
                                                                    local ctx,cell1,cell7=cell0.value:ToHSV();
                                                                    cell4.current={ctx,cell1,cell7};
                                                                    local cell8=cell4.hsvOutline.Position+var1(1,1);
                                                                    cell4.hueSquare=cell4:draw((cell5[2][cell5[1]]),{Position=cell4.hsvOutline.Position+var1(1,1),Size=var1(166,166),Color=Color3.fromHSV(ctx,1,1),Visible=true,ZIndex=4});
                                                                    cell4.satSquare=cell4:draw((cell5[2][cell5[1]]),{Position=cell4.hsvOutline.Position+var1(1,1),Size=var1(166,166),Color=Color3.fromHSV(0,0,1),Visible=true,ZIndex=4});
                                                                    cell4.valSquare=cell4:draw((cell5[2][cell5[1]]),{Position=cell4.hsvOutline.Position+var1(1,1),Size=var1(166,166),Color=Color3.fromHSV(0,1,0),Visible=true,ZIndex=4});
                                                                    for ctx=1,2 do
                                                                        local cell1=ctx==1 and"satSquare"or"valSquare";
                                                                        local cell1=Instance.new("UIGradient",cell4[ctx==1 and'satSquare'or"valSquare"]._data.drawings.box);
                                                                        cell1.Transparency=NumberSequence.new(0,1);
                                                                        if ctx==2 then
                                                                            cell1.Rotation=270;
                                                                        end;
                                                                    end;
                                                                    cell4.hsvButtonOutline=cell4:draw((cell5[2][cell5[1]]),{Position=cell8+var1(cell1*166-2,(1-cell7)*166-2),Size=var1(5,5),Filled=false,Thickness=1,Color=cell6[2][cell6[1]].theme.outline,Visible=true,ZIndex=4});
                                                                    cell4.hsvButton=cell4:draw((cell5[2][cell5[1]]),{Position=cell4.hsvButtonOutline.Position+var1(1,1),Size=var1(3,3),Filled=false,Thickness=1,Color=Color3.new(1,1,1),Visible=true,ZIndex=4});
                                                                    cell4.hueButtonOutline=cell4:draw((cell5[2][cell5[1]]),{Position=cell4.hue.Position+var1(-3.0,(1-ctx)*166-3),Size=var1(16,5),Filled=false,Thickness=1,Color=cell6[2][cell6[1]].theme.outline,Visible=true,ZIndex=4});
                                                                    cell4.hueButton=cell4:draw((cell5[2][cell5[1]]),{Position=cell4.hueButtonOutline.Position+var1(1,1),Size=var1(14,3),Filled=false,Thickness=1,Color=Color3.new(1,1,1),Visible=true,ZIndex=4});
                                                                    cell4.valueButtonOutline=cell4:draw((cell5[2][cell5[1]]),{Position=cell4.valuebar.Position+var1(cell7*166-3,-3.0),Size=var1(5,16),Filled=false,Thickness=1,Color=cell6[2][cell6[1]].theme.outline,Visible=true,ZIndex=4});
                                                                    cell4.valueButton=cell4:draw((cell5[2][cell5[1]]),{Position=cell4.valueButtonOutline.Position+var1(1,1),Size=var1(3,14),Filled=false,Thickness=1,Color=Color3.new(1,1,1),Visible=true,ZIndex=4});
                                                                    cell0.picker=cell4;
                                                                    w=cell0;
                                                                    return;
                                                                end;
                                                            end;
                                                            var6:SetValue(not var6.value);elseif var6.type=='slider'then
                                                            var11=var6;elseif var6.type=='dropdown'then
                                                            var12=var6;
                                                            var6.optionDrawings={};
                                                            for ctx=1,#var6.options do
                                                                local cell1={};
                                                                cell1.outline=var2:draw((cell5[2][cell5[1]]),{Position=var6.buttonoutline.Position+var1(0,ctx*17),Size=var1(213,18),Color=cell6[2][cell6[1]].theme.outline,Visible=true,ZIndex=4},"outline");
                                                                cell1.button=var2:draw((cell5[2][cell5[1]]),{Position=cell1.outline.Position+var1(1,1),Size=var1(211,16),Color=cell6[2][cell6[1]].theme.background,Visible=true,ZIndex=4},"background");
                                                                cell1.valuetext=var2:draw((cell2[2][cell2[1]]),{Position=cell1.button.Position+var1(6,0),Size=14,Color=cell6[2][cell6[1]].theme.text,Text=var6.options[ctx],Visible=true,ZIndex=4},"text");
                                                                var6.optionDrawings[ctx]=cell1;
                                                            end;elseif var6.type=="button"then
                                                            if var6.callback then
                                                                var6.callback();
                                                            end;elseif var6.type=="textbox"then
                                                            c=var6;
                                                            var6.valuetext.Text="";
                                                        end;
                                                    end;
                                                    cell4=cell4+var6.height;
                                                end;
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end;
                end;
            end;
        end));end;
        do
        local ctx={};
        function cell8.new(cell1,cell0,cell4,cell5,cell6)
            cell0=cell0 or{};
            local cell8={};
            local cell2={model=cell1,parts=cell8,properties=cell0,ignore=cell6,hide=(type(cell4)=="table"and cell4)};
            local cell4=cell1:GetDescendants();
            table.insert(cell4,cell1);
            table.insert(ctx,cell2);
            local function cell6()
                table.remove(ctx,table.find(ctx,cell2));
            end;
            local function ctx(ctx)
                if ctx:IsA("BasePart")then
                    table.insert(cell8,ctx);elseif cell5 and(ctx.ClassName=='Decal'or ctx.ClassName=="Texture")then
                    ctx:Destroy();
                end;
            end;
            for cell1,cell1 in cell4 do
                ctx(cell1);
            end;
            table.insert(cell7,cell1.DescendantAdded:Connect(ctx));
            return cell0,cell6;
        end;
        table.insert(cell7,game:GetService("RunService").RenderStepped:Connect(function()
            for ctx,ctx in ctx do
                if ctx.model:IsDescendantOf(workspace)then
                    for cell1,cell1 in ctx.parts do
                        if ctx.hide and table.find(ctx.hide,cell1)then
                            cell1.Transparency=1;elseif cell1.Transparency<1 or ctx.ignore then
                            for ctx,cell0 in ctx.properties do
                                if ctx=="Color"and cell1:IsA("SpecialMesh")then
                                    cell1.VertexColor=Vector3.new(cell0.cell0*1.2,cell0.G*1.2,cell0.cell7*1.2);
                                end;
                                cell1[ctx]=cell0;
                            end;
                        end;
                    end;
                end;
            end;
        end));end;
    end;
end

-- program function 2: world scan / ESP target finder
local function prog2(ctx)
    local cell6=ctx[6];
    local cell1=ctx[1];
    local cell3=ctx[3];
    local cell0=ctx[0];
    local cell5=ctx[5];
    local cell7=ctx[7];
    local cell9=ctx[9];
    local cell2=ctx[2];
    local cell4=ctx[4];
    local cell10=ctx[10];
    local cell8=ctx[8];
    return function()
        local ctx=game:GetService('HttpService');
        if not isfolder(cell0)then
            makefolder(cell0);
        end;
        if not isfolder(cell0.."/configs")then
            makefolder(cell0..'/configs');
        end;
        if not isfolder(cell0..'/cache')then
            makefolder(cell0.."/cache");
        end;
        if not isfile(cell0..'/cache/servers.json')then
            writefile(cell0.."/cache/servers.json",ctx:JSONEncode({}));
        end;
        if not isfolder(cell0..'/sounds')then
            makefolder(cell0..'/sounds');
            task.delay(1,function()
                for ctx,cell6 in{["roblox hit"]='https://www.myinstants.com/media/sounds/roblox-death-sound_ytkBL7X.mp3',['minecraft hit']="https://www.myinstants.com/media/sounds/steve-old-hurt-sound_XKZxUk4.mp3",["discord"]="https://www.myinstants.com/media/sounds/discord-notification.mp3",["taco bell"]='https://www.myinstants.com/media/sounds/taco-bell-bong-sfx.mp3',['bye bye']='https://www.myinstants.com/media/sounds/bye-bye-see-ya-later-audiotrimmer.mp3',['hit marker']='https://www.myinstants.com/media/sounds/hitmarker_2.mp3',['punch']='https://www.myinstants.com/media/sounds/punch-gaming-sound-effect-hd_RzlG1GE.mp3',['minecraft bow']='https://www.myinstants.com/media/sounds/bow_shoot.mp3',['fart']="https://www.myinstants.com/media/sounds/fart-moan3.mp3",['cum']='https://www.myinstants.com/media/sounds/splooge-sound.mp3',["moan"]="https://www.myinstants.com/media/sounds/anime-ahh.mp3",['goofy']="https://www.myinstants.com/media/sounds/goofy-ahh-sounds.mp3"}do
                    writefile(cell0.."/sounds/"..ctx..'.mp3',game:HttpGet(cell6,true));
                    task.wait(1);
                end;
            end);
        end;
        local _={};
        local var1={'None'};
        local var2=true;
        task.spawn(function()
            while var2 do
                for ctx=1,#var1 do
                    var1[ctx]=nil;
                end;
                table.insert(var1,'None');
                for ctx,ctx in listfiles(cell0.."/sounds")do
                    local cell6=string.split(ctx,"sounds");
                    ctx=string.sub(cell6[2],2,string.len(ctx));
                    table.insert(var1,ctx);
                    if not cell1[ctx]and pcall(getcustomasset,cell0.."/sounds/"..ctx)then
                        cell1[ctx]=getcustomasset(cell0..'/sounds/'..ctx);
                    end;
                end;
                for ctx=1,#_ do
                    _[ctx]=nil;
                end;
                for cell6,cell6 in listfiles(cell0..'/chat spam lists')do
                    cell6=string.gsub(string.gsub(cell6,cell0.."/chat spam lists/",""),cell0..'\\chat spam lists\92',"");
                    table.insert(_,cell6);
                    if not cell2[cell6]then
                        cell2[cell6]=ctx:JSONDecode(readfile(cell0..'/chat spam lists/'..cell6));
                    end;
                end;
                task.wait(3);
            end;
        end);
        if not isfolder(cell0..'/chat spam lists')then
            makefolder(cell0..'/chat spam lists');
        end;
        if not isfile(cell0.."/chat spam lists/default.txt")then
            writefile(cell0.."/chat spam lists/default.txt",ctx:JSONEncode({"but doctor prognosis: OWNED",'but doctor results: \240\159\148\165',"looks like you need to talk to your doctor",'speak to your doctor about this one',"but analysis: PWNED","but diagnosis: OWND"}));
        end;
        local cell1=isfile(cell0..'/cache/lastfile.json');
        if not cell1 then
            writefile(cell0..'/cache/lastfile.json',ctx:JSONEncode({}));
        end;
        local cell2;
        local var3=isfile(cell0..'/cache/settings.json');
        if not var3 then
            writefile(cell0.."/cache/settings.json",ctx:JSONEncode({}));
        else
            cell2=ctx:JSONDecode(readfile(cell0..'/cache/settings.json'));
        end;
        local var5;
        if isfile(cell0.."/theme.json")then
            local cell6=ctx:JSONDecode(readfile(cell0..'/theme.json'));
            var5=cell6.Title;
            cell3[2][cell3[1]].theme={accent=Color3.fromRGB(table.unpack(cell6['Accent Color'])),text=Color3.fromRGB(table.unpack(cell6["Text Color"])),background=Color3.fromRGB(table.unpack(cell6['Background Color'])),lightbackground=Color3.fromRGB(table.unpack(cell6['Light Background Color'])),hidden=Color3.fromRGB(table.unpack(cell6["Hidden Color"])),hiddenText=Color3.fromRGB(table.unpack(cell6["Hidden Text Color"])),outline=Color3.fromRGB(table.unpack(cell6["Outline Color"]))};
        else
            local cell6={['Title']=cell4,['Accent Color']={127,72,163},["Text Color"]={255,255,255},["Background Color"]={35,35,35},["Light Background Color"]={50,50,50},["Hidden Color"]={26,26,26},["Hidden Text Color"]={200,200,200},["Outline Color"]={0,0,0}};
            writefile(cell0.."/theme.json",ctx:JSONEncode(cell6));
        end;
        local var4=cell3[2][cell3[1]]:CreateMenu(var5 or cell4,not var3 or cell5 or cell2.open,var3 and cell2.index or 1);
        cell3[2][cell3[1]].GetValue=var4.GetValue;
        cell3[2][cell3[1]].sectionIndexes=var4.sectionIndexes;
        local function cell3()
            local ctx={};
            for cell6,cell6 in listfiles(cell0..'/configs')do
                table.insert(ctx,table.pack(string.gsub(string.gsub(string.gsub(cell6,".json",''),cell0..'/configs/',''),cell0.."\\configs\92",''))[1]);
            end;
            return ctx;
        end;
        local function cell5(ctx)
            for ctx,cell6 in ctx do
                local cell1,cell3=table.unpack(string.split(ctx,'%%'));
                if type(cell6)=='table'then
                    cell6=Color3.new(table.unpack(cell6));
                end;
                var4:SetValue(cell1,cell3,cell6);
            end;
        end;
        local function cell2(cell6,cell1)
            writefile(cell6,ctx:JSONEncode(cell1));
        end;
        local function cell4()
            local ctx={};
            for cell6,cell1 in var4.sectionIndexes do
                cell6=cell6.."%%";
                for cell1,cell3 in cell1.flags do
                    local cell0=cell3.value;
                    if typeof(cell0)=="Color3"then
                        cell0={cell0.cell1,cell0.G,cell0.cell7};
                    end;
                    ctx[cell6..cell1]=cell0;
                end;
            end;
            return ctx;
        end;
        local function var3(cell1)
            return function(cell3)
                if cell3~=nil then
                    local cell6=ctx:JSONDecode(readfile(cell0..'/cache/lastfile.json'));
                    local ctx={};
                    cell6[cell1]=cell3;
                    for cell6,cell6 in var4.keybinds do
                        local cell1,cell3=table.unpack(cell6);
                        table.insert(ctx,{cell3.toggle.section.name.."%%"..cell3.toggle.name,cell1});
                    end;
                    cell6["Keybinds"]=ctx;
                    cell2(cell0..'/cache/lastfile.json',cell6);
                end;
                local ctx=cell6[cell1];
                if ctx then
                    ctx(cell3);
                end;
            end;
        end;
        var4.updateCache=function()
            cell2(cell0.."/cache/settings.json",{open=var4.open,index=var4.tabIndex});
        end;
        local var5=var4:CreateTab("Legit");
        local var6=var4:CreateTab('Rage');
        local var7=var4:CreateTab('Visuals');
        local var8=var4:CreateTab("Misc");
        local var9=var4:CreateTab("Settings");
        local var10=var5:CreateSection("Aim Bot",false,"half");
        local var11=var10:AddSection('FOV Settings',false,"half");
        local var12=var5:CreateSection("Silent Aim",true,'half');
        local var13=var5:CreateSection("Backtracking",false,'half');
        local var14=var13:AddSection("Hit Boxes");
        local var15=var5:CreateSection('Gun Mods',true,'half');
        local var5=var6:CreateSection('Rage Bot',false,"half");
        local var16=var6:CreateSection('Knife Bot',false,"half");
        local var17=var6:CreateSection("Anti Aim",true,"whole");
        local var6=var7:CreateSection('Enemy ESP',false,"whole");
        local var18=var7:CreateSection("Chams",true,"half");
        local var19=var18:AddSection("More Chams");
        local e=var18:AddSection('World Visuals');
        local var20=var7:CreateSection('Third Person',true,'half');
        local var7=var20:AddSection("Crosshair");
        local var21=var8:CreateSection('Movement',false,"half");
        local var22=var8:CreateSection("Sounds",false,"half");
        local var23=var8:CreateSection('Tweaks',true,'third');
        local var24=var8:CreateSection("Chat Spam",true,'third');
        local var25=var8:CreateSection("Server Hopper",true,"third");
        var10:AddToggle((cell7[2][cell7[1]]),false,var3("Aim Bot%%Enabled")):AddKeyBind(nil,'Key Bind');
        var10:AddToggle('Visible Check',false,var3('Aim Bot%%Visible Check'));
        var10:AddSlider('Smoothness',0,0,0.99,0.01,'x',var3("Aim Bot%%Smoothness"));
        var10:AddDropdown('Target Part','Head',{'Head','Torso'},var3("Aim Bot%%Target Part"));
        var10:AddToggle("Use FOV",false,var3('Aim Bot%%Use FOV'));
        var10:AddSlider("FOV Radius",300,2,1000,1,'px',var3("Aim Bot%%FOV Radius"));
        var10:AddToggle('Show FOV Circle',false,var3('Aim Bot%%Show FOV Circle')):AddKeyBind(nil,"FOV Key Bind"):AddColorPicker("FOV Circle Color",Color3.new(1,1,1),var3('Aim Bot%%FOV Circle Color'));
        var10:AddToggle('Use Dead FOV',false,var3("Aim Bot%%Use Dead FOV"));
        var10:AddSlider("Dead FOV Radius",100,1,1000,1,"px",var3('Aim Bot%%Dead FOV Radius'));
        var10:AddToggle('Show Dead FOV Circle',false,var3("Aim Bot%%Show Dead FOV Circle")):AddKeyBind(nil,'Dead FOV Key Bind'):AddColorPicker("Dead FOV Circle Color",Color3.new(1,1,1),var3("Aim Bot%%Dead FOV Circle Color"));
        var11:AddToggle("FOV Follows Recoil",false,var3("FOV Settings%%FOV Follows Recoil"));
        var11:AddToggle('Dynamic FOV',false,var3('FOV Settings%%Dynamic FOV'));
        var11:AddSlider("Circle Opacity",100,1,100,1,"%",var3("FOV Settings%%Circle Opacity"));
        var11:AddToggle("Fill Circles",false,var3('FOV Settings%%Fill Circles'));
        var12:AddToggle((cell7[2][cell7[1]]),false,var3("Silent Aim%%Enabled")):AddKeyBind(nil,'Key Bind');
        var12:AddToggle("Visible Check",false,var3('Silent Aim%%Visible Check'));
        var12:AddSlider('Hit Chance',100,1,100,1,'%',var3("Silent Aim%%Hit Chance"));
        var12:AddSlider('Head Shot Chance',100,0,100,1,"%",var3('Silent Aim%%Head Shot Chance'));
        var12:AddToggle('Use FOV',false,var3('Silent Aim%%Use FOV'));
        var12:AddSlider("FOV Radius",300,2,1000,1,"px",var3("Silent Aim%%FOV Radius"));
        var12:AddToggle('Show FOV Circle',false,var3("Silent Aim%%Show FOV Circle")):AddKeyBind(nil,"FOV Key Bind"):AddColorPicker("FOV Circle Color",Color3.new(1,1,1),var3('Silent Aim%%FOV Circle Color'));
        var12:AddToggle("Use Dead FOV",false,var3("Silent Aim%%Use Dead FOV"));
        var12:AddSlider("Dead FOV Radius",100,1,1000,1,'px',var3('Silent Aim%%Dead FOV Radius'));
        var12:AddToggle("Show Dead FOV Circle",false,var3('Silent Aim%%Show Dead FOV Circle')):AddKeyBind(nil,"Dead FOV Key Bind"):AddColorPicker('Dead FOV Circle Color',Color3.new(1,1,1),var3('Silent Aim%%Dead FOV Circle Color'));
        var14:AddToggle((cell7[2][cell7[1]]),false,var3('Hit Boxes%%Enabled')):AddKeyBind(nil,'Key Bind'):AddColorPicker("Color",Color3.new(0.1,0.1,1),var3("Hit Boxes%%Color"));
        var14:AddDropdown("Hit Part","Head",{"Head","Torso"},var3('Hit Boxes%%Hit Part'));
        var14:AddSlider('Size',12,1,12,1," Studs",var3('Hit Boxes%%Size'));
        var14:AddSlider('Transparency',50,0,100,1,"%",var3("Hit Boxes%%Transparency"));
        var14:AddDropdown('Material',"SmoothPlastic",{"ForceField","SmoothPlastic",'Glass'},var3('Hit Boxes%%Material'));
        var13:AddToggle((cell7[2][cell7[1]]),false,var3("Backtracking%%Enabled")):AddKeyBind(nil,'Key Bind'):AddColorPicker("Character Color",Color3.new(0.1,0.1,1),var3('Backtracking%%Characters Color'));
        var13:AddSlider('Refresh Rate',2,1,10,1,' Characters/Second',var3('Backtracking%%Refresh Rate'));
        var13:AddSlider('Character Duration',1,0.1,1,0.1,' Seconds',var3("Backtracking%%Character Duration"));
        var13:AddSlider('Character Transparency',50,0,100,1,'%',var3("Backtracking%%Character Transparency"));
        var13:AddDropdown('Character Material','ForceField',{"ForceField",'SmoothPlastic',"Glass"},var3("Backtracking%%Character Material"));
        var13:AddToggle('Clone Character',true,var3("Backtracking%%Clone Character"));
        var15:AddToggle("No Recoil",false,var3("Gun Mods%%No Recoil"));
        var15:AddToggle('No Spread',false,var3('Gun Mods%%No Spread'));
        var15:AddToggle('Small Crosshair',false,var3('Gun Mods%%Small Crosshair'));
        var15:AddToggle('No Crosshair',false,var3("Gun Mods%%No Crosshair"));
        var15:AddToggle('No Sniper Scope',false,var3("Gun Mods%%No Sniper Scope"));
        var15:AddToggle('No Camera Sway',false,var3("Gun Mods%%No Camera Sway"));
        var15:AddToggle('No Walk Sway',false,var3("Gun Mods%%No Walk Sway"));
        var15:AddToggle('No Gun Sway',false,var3("Gun Mods%%No Gun Sway"));
        var5:AddToggle((cell7[2][cell7[1]]),false,var3("Rage Bot%%Enabled")):AddKeyBind(nil,"Key Bind");
        var5:AddToggle("Shoot Effects",false,var3("Rage Bot%%Shoot Effects"));
        var5:AddToggle("Fire Position Scanning",false,var3('Rage Bot%%Fire Position Scanning'));
        var5:AddSlider('Fire Position Offset',9,1,10,0.5,' Studs',var3("Rage Bot%%Fire Position Offset"));
        var5:AddToggle("Hit Position Scanning",false,var3('Rage Bot%%Hit Position Scanning'));
        var5:AddSlider("Hit Position Offset",6,1,10,0.5,' Studs',var3('Rage Bot%%Hit Position Offset'));
        var5:AddToggle("Firerate",false,var3("Rage Bot%%Firerate"));
        var5:AddToggle('Only Shoot Target Status',false,var3("Rage Bot%%Only Shoot Target Status")):AddKeyBind(nil,'Target Key Bind');
        var5:AddToggle('Whitelist Friendly Status',true,var3("Rage Bot%%Whitelist Friendly Status")):AddKeyBind(nil,'Friendly Key Bind');
        var16:AddToggle("Kill All Enabled",false,var3("Knife Bot%%Kill All Enabled")):AddKeyBind(nil,'Key Bind');
        var16:AddToggle("Only When Holding Knife",false,var3("Knife Bot%%Only When Holding Knife"));
        var16:AddToggle('Only Kill Target Status',false,var3("Knife Bot%%Only Kill Target Status")):AddKeyBind(nil,'Terget Key Bind');
        var16:AddToggle('Whitelist Friendly Status',true,var3('Knife Bot%%Whitelist Friendly Status')):AddKeyBind(nil,"Friendly Key Bind");
        var17:AddToggle((cell7[2][cell7[1]]),false,var3('Anti Aim%%Enabled'));
        var17:AddToggle('Yaw',false,var3("Anti Aim%%Yaw"));
        var17:AddSlider('Yaw Amount',180,0,360,1," Degrees",var3('Anti Aim%%Yaw Amount'));
        var17:AddDropdown('Yaw Mode','Relative',{"Relative","Absolute"},var3('Anti Aim%%Yaw Mode'));
        var17:AddToggle('Pitch',false,var3("Anti Aim%%Pitch"));
        var17:AddSlider("Pitch Amount",0,0,180,1," Degrees",var3("Anti Aim%%Pitch Amount"));
        var17:AddDropdown("Pitch Mode",'Relative',{"Relative",'Absolute'},var3("Anti Aim%%Pitch Mode"));
        var17:AddToggle('Spin Bot',false,var3("Anti Aim%%Spin Bot"));
        var17:AddSlider("Spin Speed",180,0,1800,1," Degrees/Second",var3('Anti Aim%%Spin Speed'));
        var17:AddDropdown("Spin Direction","Right",{"Left",'Right'},var3("Anti Aim%%Spin Direction"));
        var17:AddToggle('Jitter',false,var3("Anti Aim%%Jitter"));
        var17:AddSlider('Jitter Speed',6,0,12,1," Shakes/Second",var3('Anti Aim%%Jitter Speed'));
        var17:AddToggle('Force Stance',false,var3('Anti Aim%%Force Stance'));
        var17:AddDropdown('Set Stance',"Prone",{'Stand','Crouch','Prone'},var3("Anti Aim%%Set Stance"));
        var6:AddToggle((cell7[2][cell7[1]]),true,var3("Enemy ESP%%Enabled")):AddKeyBind(nil,"Key Bind");
        var6:AddToggle('Boxes',false,var3('Enemy ESP%%Boxes')):AddColorPicker('Box Color',Color3.fromRGB(0,255,255),var3("Enemy ESP%%Box Color"));
        var6:AddSlider('Box Opacity',100,1,100,1,'%',var3("Enemy ESP%%Box Opacity"));
        var6:AddToggle("Box Outlines",false,var3('Enemy ESP%%Box Outlines')):AddColorPicker("Box Outline Color",Color3.fromRGB(0,0,0),var3('Enemy ESP%%Box Outline Color'));
        var6:AddSlider('Box Outline Opacity',100,1,100,1,"%",var3("Enemy ESP%%Box Outline Opacity"));
        var6:AddToggle('Fill Boxes',false,var3("Enemy ESP%%Fill Boxes")):AddColorPicker("Box Inside Color",Color3.fromRGB(0,255,255),var3("Enemy ESP%%Box Inside Color"));
        var6:AddSlider("Box Inside Opacity",100,1,100,1,"%",var3('Enemy ESP%%Box Inside Opacity'));
        var6:AddToggle('Health Bar',false,var3("Enemy ESP%%Health Bar")):AddColorPicker('Damage Color',Color3.fromRGB(255,0,0),var3("Enemy ESP%%Damage Color")):AddColorPicker("Health Color",Color3.fromRGB(0,255,0),var3('Enemy ESP%%Health Color'));
        var6:AddToggle("Health Bar Outline",false,var3('Enemy ESP%%Health Bar Outline')):AddColorPicker("Health Outline Color",Color3.fromRGB(0,0,0),var3("Enemy ESP%%Health Outline Color"));
        var6:AddToggle('Tracers',false,var3('Enemy ESP%%Tracers')):AddColorPicker("Tracer Color",Color3.fromRGB(0,255,255),var3('Enemy ESP%%Tracer Color'));
        var6:AddSlider("Tracer Opacity",100,1,100,1,'%',var3("Enemy ESP%%Tracer Opacity"));
        var6:AddToggle("Tracer Outlines",false,var3("Enemy ESP%%Tracer Outlines")):AddColorPicker('Tracer Outline Color',Color3.fromRGB(0,0,0),var3("Enemy ESP%%Tracer Outline Color"));
        var6:AddSlider("Tracer Outlines Opacity",100,1,100,1,"%",var3("Enemy ESP%%Tracer Outlines Opacity"));
        var6:AddDropdown("Tracer Origin",'Bottom',{'Middle',"Top","Bottom"},var3("Enemy ESP%%Tracer Origin"));
        var6:AddToggle('Names',false,var3('Enemy ESP%%Names')):AddColorPicker('Names Color',Color3.fromRGB(255,255,255),var3('Enemy ESP%%Names Color'));
        var6:AddToggle("Weapons",false,var3("Enemy ESP%%Weapons")):AddColorPicker("Weapons Color",Color3.fromRGB(255,255,255),var3("Enemy ESP%%Weapons Color"));
        var6:AddToggle("Distances",false,var3("Enemy ESP%%Distances")):AddColorPicker('Distances Color',Color3.fromRGB(255,255,255),var3('Enemy ESP%%Distances Color'));
        var6:AddToggle('Health Percents',false,var3('Enemy ESP%%Health Percents')):AddColorPicker('Health Number Color',Color3.fromRGB(255,255,255),var3("Enemy ESP%%Health Number Color"));
        var6:AddToggle('Text Outlines',true,var3('Enemy ESP%%Text Outlines')):AddColorPicker('Text Outline Color',Color3.fromRGB(0,0,0),var3('Enemy ESP%%Text Outline Color'));
        var6:AddToggle("Highlight Chams",false,var3("Enemy ESP%%Highlight Chams")):AddColorPicker('Highlight Outline Color',Color3.fromRGB(0,0,0),var3('Enemy ESP%%Highlight Outline Color')):AddColorPicker('Highlight Fill Color',Color3.fromRGB(0,0,255),var3("Enemy ESP%%Highlight Fill Color"));
        var6:AddSlider("Highlight Fill Transparency",50,0,100,1,'%',var3("Enemy ESP%%Highlight Fill Opacity"));
        var6:AddSlider("Highlight Outline Transparency",0,0,100,1,"%",var3("Enemy ESP%%Highlight Outline Opacity"));
        var6:AddToggle("Highlight Visible Check",false,var3('Enemy ESP%%Highlight Visible Check'));
        var18:AddToggle('Arm Chams',false,var3('Chams%%Arm Chams')):AddColorPicker('Arm Color',Color3.new(0.1,0.1,1),var3('Chams%%Arm Color'));
        var18:AddSlider("Arm Transparency",50,0,100,1,"%",var3('Chams%%Arm Transparency'));
        var18:AddDropdown('Arm Material',"ForceField",{"ForceField","SmoothPlastic","Glass"},var3('Chams%%Arm Material'));
        var18:AddToggle("Gun Chams",false,var3("Chams%%Gun Chams")):AddColorPicker('Gun Color',Color3.new(0.1,0.1,1),var3('Chams%%Gun Color'));
        var18:AddSlider("Gun Transparency",50,0,100,1,'%',var3("Chams%%Gun Transparency"));
        var18:AddDropdown('Gun Material','ForceField',{'ForceField','SmoothPlastic','Glass'},var3('Chams%%Gun Material'));
        var19:AddToggle("Third Person Character Chams",false,var3("More Chams%%Third Person Character Chams")):AddColorPicker('Character Color',Color3.new(0.1,0.1,1),var3('More Chams%%Character Color'));
        var19:AddSlider("Character Transparency",50,0,100,1,"%",var3('More Chams%%Character Transparency'));
        var19:AddDropdown("Character Material",'ForceField',{'ForceField',"SmoothPlastic","Glass"},var3('More Chams%%Character Material'));
        e:AddToggle('Ambient',false,var3("World Visuals%%Ambient")):AddKeyBind(nil,"Ambient Key Bind"):AddColorPicker("Ambient Color",Color3.new(0.1,0.1,1),var3('World Visuals%%Ambient Color'));
        e:AddToggle("Bullet Tracers",false,var3("World Visuals%%Bullet Tracers")):AddKeyBind(nil,'Tracers Key Bind'):AddColorPicker('Color One',Color3.new(0.1,0.1,1),var3('World Visuals%%Color One')):AddColorPicker("Color Two",Color3.new(1,0.9,0.9),var3('World Visuals%%Color Two'));
        e:AddSlider("Tracers Size",0.1,0.05,3,0.05,' Studs',var3("World Visuals%%Tracers Size"));
        e:AddSlider('Tracers Transparency',50,0,100,1,'%',var3("World Visuals%%Tracers Transparency"));
        e:AddDropdown("Tracers Material",'ForceField',{'ForceField','SmoothPlastic','Glass'},var3("World Visuals%%Tracers Material"));
        e:AddToggle('Impact Points',false,var3('World Visuals%%Impact Points')):AddKeyBind(nil,'Points Key Bind'):AddColorPicker("Points Color",Color3.new(0.1,0.1,1),var3("World Visuals%%Points Color"));
        e:AddSlider('Points Transparency',50,0,100,1,"%",var3('World Visuals%%Points Transparency'));
        e:AddDropdown('Points Material',"ForceField",{'ForceField','SmoothPlastic',"Glass"},var3("World Visuals%%Points Material"));
        e:AddSlider('Duration',4,1,5,0.5," Seconds",var3('World Visuals%%Duration'));
        var20:AddToggle((cell7[2][cell7[1]]),false,var3("Third Person%%Enabled")):AddKeyBind(nil,'Key Bind');
        var20:AddToggle('Show Character',false,var3("Third Person%%Show Character"));
        var20:AddToggle('Show Character While Aiming',false,var3("Third Person%%Show Character While Aiming"));
        var20:AddSlider("Camera Offset X",0,-20.0,20,1," Studs",var3("Third Person%%Camera Offset X"));
        var20:AddSlider("Camera Offset Y",0,-20.0,20,1," Studs",var3('Third Person%%Camera Offset Y'));
        var20:AddSlider("Camera Offset Z",7,-20.0,20,1," Studs",var3('Third Person%%Camera Offset Z'));
        var20:AddToggle('Camera Offset Always Visible',true,var3('Third Person%%Camera Offset Always Visible'));
        var20:AddToggle("Apply Anti Aim To Character",true,var3("Third Person%%Apply Anti Aim To Character"));
        var7:AddToggle((cell7[2][cell7[1]]),false,var3('Crosshair%%Enabled')):AddKeyBind(nil,"Key Bind"):AddColorPicker("Crosshair Color",Color3.new(0.1,0.1,1),var3("Crosshair%%Crosshair Color"));
        var7:AddToggle("Show Dot",false,var3('Crosshair%%Show Dot'));
        var7:AddToggle("Follow Recoil",false,var3('Crosshair%%Follow Recoil'));
        var7:AddSlider('X Size',10,1,50,1," px",var3("Crosshair%%X Size"));
        var7:AddSlider('Y Size',10,1,50,1," px",var3('Crosshair%%Y Size'));
        var7:AddSlider("X Space",10,1,50,1," px",var3("Crosshair%%X Space"));
        var7:AddSlider("Y Space",10,1,50,1," px",var3("Crosshair%%Y Space"));
        var7:AddSlider("Spin Speed",0,0,3,0.05,' Spins/Second',var3("Crosshair%%Spin Speed"));
        var7:AddToggle('Rainbow Crosshair',false,var3('Crosshair%%Rainbow Crosshair'));
        var7:AddSlider('Rainbow Speed',0.5,0,3,0.05," Rainbows/Second",var3("Crosshair%%Rainbow Speed"));
        var21:AddToggle('Walk Speed',false,var3('Movement%%Walk Speed')):AddKeyBind(nil,"Walk Bind");
        var21:AddSlider('Set Speed',50,10,250,1,' Studs/Second',var3('Movement%%Set Speed'));
        var21:AddToggle('Jump Power',false,var3("Movement%%Jump Power")):AddKeyBind(nil,'Jump Bind');
        var21:AddSlider("Height Addition",10,1,15,1,' Studs',var3("Movement%%Height Addition"));
        var21:AddToggle("No Fall Damage",false,var3('Movement%%No Fall Damage'));
        var21:AddToggle("Bunny Hop",false,var3('Movement%%Bunny Hop')):AddKeyBind(nil,'BHop Bind');
        var21:AddToggle("Only While Jumping",true,var3("Movement%%Only While Jumping"));
        var21:AddToggle('Fly',false,var3('Movement%%Fly')):AddKeyBind(nil,"Fly Bind");
        var21:AddSlider('Fly Speed',50,10,250,1,' Studs/Second',var3("Movement%%Fly Speed"));
        var22:AddDropdown("Shoot Sound",'None',var1,var3("Sounds%%Shoot Sound"));
        var22:AddDropdown('Hit Sound',"None",var1,var3("Sounds%%Hit Sound"));
        var22:AddDropdown('Kill Sound',"None",var1,var3('Sounds%%Kill Sound'));
        var22:AddDropdown("Got Hit Sound","None",var1,var3("Sounds%%Got Hit Sound"));
        var22:AddDropdown('Glass Breaking Sound','None',var1,var3("Sounds%%Glass Breaking Sound"));
        var22:AddDropdown("Footstep Sound",'None',var1,var3('Sounds%%Footstep Sound'));
        var23:AddToggle('Custom Kill Notification',false,var3("Tweaks%%Custom Kill Notification"));
        var23:AddTextBox('Notification Text',"Furry Killed!",var3("Tweaks%%Notification Text"));
        var23:AddButton("Unlock All Attachments",var3('Tweaks%%Unlock All Attachments'));
        var23:AddButton("Unlock All Knives",var3('Tweaks%%Unlock All Knives'));
        var23:AddButton("Unlock All Camos",var3("Tweaks%%Unlock All Camos"));
        var23:AddButton('Unlock All',var3("Tweaks%%Unlock All"));
        var24:AddToggle((cell7[2][cell7[1]]),false,var3("Chat Spam%%Enabled")):AddKeyBind(nil,'Key Bind');
        var24:AddDropdown("Spam List","default.txt",_,var3("Chat Spam%%Spam List"));
        var24:AddSlider("Spam Delay",2.51,2.51,5,0.01," Seconds",var3("Chat Spam%%Spam Delay"));
        var24:AddToggle("Team Chat",false,var3('Chat Spam%%Team Chat'));
        var25:AddToggle("Server Hop On Votekick",false,var3("Server Hopper%%Server Hop On Votekick"));
        var25:AddButton('Server Hop',var3('Server Hopper%%Server Hop'));
        var25:AddButton('Rejoin',var3('Server Hopper%%Rejoin'));
        var25:AddButton('Copy Join Script',var3('Server Hopper%%Copy Join Script'));
        var25:AddButton("Clear Cached Servers",var3("Server Hopper%%Clear Cached Servers"));
        var9:CreatePlayerList({"Friendly","Target"},{status=function(ctx,cell6)
            cell8[ctx]=cell6;
        end,votekick=function(ctx)
        end,spectate=function(ctx)
        end});
        local cell7=var9:CreateSection("Cheat Settings",false,'third');
        local cell8=var9:CreateSection('Configuration',true,'third');
        cell7:AddToggle('Save Last Config',true,var3('Cheat Settings%%Save Last Config'));
        cell7:AddToggle("Show Keybind List",false,var3('Cheat Settings%%Show Keybind List'));
        cell7:AddToggle('Show Key Name',false,var3('Cheat Settings%%Show Key Name'));
        cell7:AddButton('Unload',function()
            cell9[2][cell9[1]]();
            var2=false;
            for ctx,ctx in game:GetService('CoreGui'):GetChildren()do
                if ctx.Name=='Drawing API By iRay'then
                    ctx:Destroy();
                end;
            end;
            for ctx,ctx in cell10 do
                pcall(function()
                    ctx:Disconnect();
                end);
            end;
        end);
        local cell7=cell8:AddDropdown('Config List',"Config",cell3(),var3('Configuration%%Config List'));
        cell8:AddButton('Load Config',var3('Configuration%%Load Config'));
        cell8:AddButton("Update Config List",var3('Configuration%%Update Config List'));
        cell8:AddTextBox('Config Name',"New Config",var3('Configuration%%Config Name'));
        cell8:AddButton('Save Config',var3("Configuration%%Save Config"));
        cell6["Cheat Settings%%Show Keybind List"]=function(ctx)
            if ctx then
                task.delay(0.05,function()
                    var4:CreateKeyList(var4:GetValue('Cheat Settings',"Show Key Name"));
                end);elseif var4.DestroyKeyList then
                var4:DestroyKeyList();
            end;
        end;
        cell6["Cheat Settings%%Show Key Name"]=function(ctx)
            if var4:GetValue("Cheat Settings",'Show Keybind List')then
                cell6["Cheat Settings%%Show Keybind List"](false);
                cell6['Cheat Settings%%Show Keybind List'](true);
            end;
        end;
        cell6['Configuration%%Load Config']=function()
            local cell6=var4:GetValue("Configuration",'Config List');
            if cell6 and isfile(cell0..'/configs/'..cell6..".json")then
                cell5(ctx:JSONDecode(readfile(cell0.."/configs/"..cell6..".json")));
                var4:SetValue("Configuration","Config Name",cell6);
            end;
        end;
        cell6["Configuration%%Update Config List"]=function()
            cell7.options=cell3();
        end;
        cell6["Configuration%%Save Config"]=function()
            cell2(cell0..'/configs/'..var4:GetValue("Configuration",'Config Name')..".json",cell4());
        end;
        if cell1 then
            local cell6=ctx:JSONDecode(readfile(cell0.."/cache/lastfile.json"));
            if cell6['Cheat Settings%%Save Last Config']~=false then
                cell5(cell6);
            end;
            local ctx=cell6['Keybinds'];
            if ctx then
                for ctx,ctx in ctx do
                    local cell6,cell1=table.unpack(ctx);
                    local ctx,cell3=table.unpack(string.split(cell6,"%%"));
                    var4.sectionIndexes[ctx].flags[cell3].keybind:SetValue(cell1);
                end;
            end;
        end;
    end;
end

-- program function 3: program function
local function prog3(ctx)
    local cell1=ctx[1];
    local cell2=ctx[2];
    local cell0=ctx[0];
    local cell5=ctx[5];
    local cell3=ctx[3];
    local cell4=ctx[4];
    return function(...)
        cell0(...);
        if cell1[2][cell1[1]]:GetValue('Third Person',cell2[2][cell2[1]])then
            local ctx=cell3.getActiveWeaponController();
            if ctx and(cell1[2][cell1[1]]:GetValue("Third Person","Show Character While Aiming")or not ctx:getActiveWeapon()._aiming)then
                local ctx=Vector3.new(cell1[2][cell1[1]]:GetValue('Third Person','Camera Offset X'),cell1[2][cell1[1]]:GetValue("Third Person","Camera Offset Y"),cell1[2][cell1[1]]:GetValue('Third Person','Camera Offset Z'));
                local cell2=false;
                if cell1[2][cell1[1]]:GetValue('Third Person','Camera Offset Always Visible')then
                    local cell1=cell4.CFrame.Position;
                    local cell0=cell4.CFrame*ctx;
                    local cell3=cell0-cell1;
                    local cell0,k=cell5(cell1,cell3);
                    if cell0 then
                        cell4.CFrame=cell4.CFrame*CFrame.new(ctx*((k-cell1).Magnitude/ctx.Magnitude)*0.99);
                        cell2=true;
                    end;
                end;
                if not cell2 then
                    cell4.CFrame=cell4.CFrame*CFrame.new(ctx);
                end;
            end;
        end;
    end;
end

-- program function 4: program function
local function prog4(ctx)
    local cell0=ctx[0];
    local cell1=ctx[1];
    local cell2=ctx[2];
    return function(ctx,var1)
        if cell0[2][cell0[1]]or cell1[2][cell1[1]]:GetValue("Gun Mods",'No Camera Sway')then
            cell2(ctx,0);
            ctx._lookDt=var1;
            return;
        end;
        return cell2(ctx,var1);
    end;
end

-- program function 5: program function
local function prog5(ctx)
    local cell0=ctx[0];
    return function(ctx)
        local var1=cell0.getEntry(ctx);
        local ctx=var1:isAlive()and var1:getThirdPersonObject();
        return ctx and ctx:getCharacterModel(),ctx and ctx:getRootPart();
    end;
end

-- program function 6: program function
local function prog6(ctx)
    local cell0=ctx[0];
    return function(ctx,var1)
        local var1=cell0.getEntry(ctx);
        return var1:getHealth(),100;
    end;
end

-- program function 7: program function
local function prog7(ctx)
    local cell0=ctx[0];
    return function(ctx)
        local var1=cell0.getEntry(ctx);
        local ctx=var1:getWeaponObject();
        if var1:isAlive()and ctx then
            return ctx.weaponName;
        end;
        return"Unknown";
    end;
end

-- program function 8: world scan / ESP target finder
local function prog8(ctx)
    local cell7=ctx[7];
    local cell30=ctx[30];
    local cell11=ctx[11];
    local cell0=ctx[0];
    local cell25=ctx[25];
    local cell40=ctx[40];
    local cell43=ctx[43];
    local cell33=ctx[33];
    local cell41=ctx[41];
    local cell31=ctx[31];
    local cell42=ctx[42];
    local _=ctx[34];
    local cell1=ctx[1];
    local cell22=ctx[22];
    local cell17=ctx[17];
    local cell44=ctx[44];
    local cell28=ctx[28];
    local cell10=ctx[10];
    local cell29=ctx[29];
    local cell24=ctx[24];
    local cell23=ctx[23];
    local cell6=ctx[6];
    local cell32=ctx[32];
    local cell2=ctx[2];
    local cell15=ctx[15];
    local cell36=ctx[36];
    local cell20=ctx[20];
    local cell16=ctx[16];
    local cell3=ctx[3];
    local cell35=ctx[35];
    local cell9=ctx[9];
    local cell4=ctx[4];
    local cell39=ctx[39];
    local cell21=ctx[21];
    local cell8=ctx[8];
    local cell37=ctx[37];
    local cell38=ctx[38];
    local cell14=ctx[14];
    local cell18=ctx[18];
    local cell26=ctx[26];
    local cell5=ctx[5];
    local cell19=ctx[19];
    local cell12=ctx[12];
    local cell13=ctx[13];
    local cell27=ctx[27];
    return function(ctx)
        local var1=cell0.getCharacterObject();
        local cell0=var1 and var1:getRealRootPart();
        local var2=os.clock();
        local var3=cell1.getActiveWeaponController();
        local cell1=var3 and var3:getActiveWeapon();
        local var4=cell1 and cell1._aiming;
        if var2>cell2[2][cell2[1]]+1 then
            cell3[2][cell3[1]]=math.random(1,100);
            cell4[2][cell4[1]]=math.random(1,100);
            cell2[2][cell2[1]]=var2;
        end;
        if var3 then
            local ctx={};
            local cell30=(hidden or cell1._blackScoped or cell5[2][cell5[1]]:GetValue("Third Person",cell6[2][cell6[1]])and cell5[2][cell5[1]]:GetValue("Third Person","Show Character")and(cell5[2][cell5[1]]:GetValue('Third Person',"Show Character While Aiming")or not var4))and 1 or 0;
            for cell7,cell7 in next,cell7[2][cell7[1]]do
                if cell7.Parent~=nil then
                    cell7.Transparency=cell30;
                    table.insert(ctx,cell7);
                end;
            end;
            cell7[2][cell7[1]]=ctx;
        end;
        cell8.operateOnAllEntries(function(ctx,cell7)
            if ctx.Team~=cell9.Team then
                local cell30=cell7._thirdPersonObject and cell7._thirdPersonObject._characterHash;
                cell10.position[ctx]=cell10.position[ctx]or{};
                if cell30 then
                    table.insert(cell10.position[ctx],1,cell30.Head.Position);
                    table.remove(cell10.position[ctx],16);
                end;
            end;
        end);
        table.insert(cell10.time,1,var2);
        table.remove(cell10.time,16);
        if cell5[2][cell5[1]]:GetValue("Third Person",cell6[2][cell6[1]])and cell5[2][cell5[1]]:GetValue("Third Person",'Show Character')then
            cell11[2][cell11[1]]=cell11[2][cell11[1]]+ctx;
            if cell0 then
                local ctx=cell0.Position;
                cell12[2][cell12[1]]=cell12[2][cell12[1]]or ctx;
                local cell7=(ctx-cell12[2][cell12[1]])/cell11[2][cell11[1]];
                cell11[2][cell11[1]]=0;
                if cell13[2][cell13[1]]or cell14[2][cell14[1]]then
                    if cell14[2][cell14[1]]then
                        local ctx=cell15.getPlayerData().settings.classdata;
                        cell16[2][cell16[1]]:spawn(nil,ctx[ctx.curclass]);
                        cell13[2][cell13[1]]=cell16[2][cell16[1]]._thirdPersonObject;
                        if cell5[2][cell5[1]]:GetValue("More Chams",'Third Person Character Chams')then
                            task.delay(0.15,function()
                                local ctx,ctx=cell17.new(cell13[2][cell13[1]]._character,{Transparency=cell5[2][cell5[1]]:GetValue('More Chams','Character Transparency')*0.01,Material=Enum.Material[cell5[2][cell5[1]]:GetValue('More Chams','Character Material')],Color=cell5[2][cell5[1]]:GetValue('More Chams',"Character Color")},false,true,false);
                                cell18[2][cell18[1]]=ctx;
                            end);
                        end;
                        if cell5[2][cell5[1]]:GetValue('Anti Aim',cell6[2][cell6[1]])and cell5[2][cell5[1]]:GetValue("Anti Aim",'Force Stance')and cell5[2][cell5[1]]:GetValue("Third Person","Apply Anti Aim To Character")and cell13[2][cell13[1]]then
                            cell13[2][cell13[1]]:setStance(string.lower(cell5[2][cell5[1]]:GetValue('Anti Aim','Set Stance')));
                        end;
                    end;
                    local cell30=cell19:getActiveCamera():getAngles();
                    if cell5[2][cell5[1]]:GetValue('Anti Aim',cell6[2][cell6[1]])and cell5[2][cell5[1]]:GetValue('Third Person',"Apply Anti Aim To Character")then
                        cell30=cell20(cell30);
                    end;
                    local cell11=tick();
                    cell16[2][cell16[1]]._smoothReplication:receive(var2,cell11,{var1=cell11,position=ctx,velocity=cell7,angles=cell30,breakcount=0},false);
                    cell16[2][cell16[1]]._updaterecieved=true;
                    cell16[2][cell16[1]]._receivedPosition=ctx;
                    cell16[2][cell16[1]]._receivedFrameTime=cell21.getTime();
                    cell16[2][cell16[1]]._lastPacketTime=var2;
                    cell16[2][cell16[1]]:step(3,true);
                    cell22[2][cell22[1]]=var2;
                    cell14[2][cell14[1]]=false;
                    if not cell5[2][cell5[1]]:GetValue("Third Person",'Show Character While Aiming')and var3 and var4 then
                        cell23(cell13[2][cell13[1]],false);
                    end;
                end;elseif not cell14[2][cell14[1]]and cell13[2][cell13[1]]then
                cell16[2][cell16[1]]:despawn();
                cell13[2][cell13[1]]:Destroy();
                cell13[2][cell13[1]]=nil;
                cell12[2][cell12[1]]=nil;
                if cell18[2][cell18[1]]then
                    cell18[2][cell18[1]]();
                    cell18[2][cell18[1]]=nil;
                end;
            end;
        end;
        if cell5[2][cell5[1]]:GetValue("Anti Aim",cell6[2][cell6[1]])and cell5[2][cell5[1]]:GetValue("Anti Aim","Jitter")and cell0 and var2-cell24[2][cell24[1]]>1/cell5[2][cell5[1]]:GetValue('Anti Aim',"Jitter Speed")/2 then
            cell25[2][cell25[1]]=not cell25[2][cell25[1]];
            cell26(cell21,'aim',cell25[2][cell25[1]]);
            cell24[2][cell24[1]]=var2;
            if cell5[2][cell5[1]]:GetValue('Third Person','Apply Anti Aim To Character')and cell13[2][cell13[1]]then
                cell13[2][cell13[1]]:setAim(cell25[2][cell25[1]]);
            end;
        end;
        if cell5[2][cell5[1]]:GetValue('Movement',"Bunny Hop")and cell0 and(not cell5[2][cell5[1]]:GetValue('Movement',"Only While Jumping")or cell27:IsKeyDown(Enum.KeyCode.Space))then
            var1._lastJumpTime=0;
            var1:jump(4+(cell5[2][cell5[1]]:GetValue('Movement','Jump Power')and cell5[2][cell5[1]]:GetValue('Movement',"Height Addition")or 0));
        end;
        if cell5[2][cell5[1]]:GetValue("Movement",'Noclip')and cell0 then
            local ctx=cell28:FindFirstChildOfClass("Model");
            if ctx then
                for ctx,ctx in ctx:GetDescendants()do
                    if ctx.ClassName:find("Part")then
                        ctx.CanCollide=false;
                    end;
                end;
            end;
        end;
        if cell5[2][cell5[1]]:GetValue('Movement',"Fly")and cell0 then
            local ctx=cell29.CFrame;
            local cell7=Vector3.zero;
            local cell30=ctx.LookVector;
            local cell11=ctx.RightVector;
            if cell27:IsKeyDown(Enum.KeyCode.cell28)then
                cell7=cell7+cell30;
            end;
            if cell27:IsKeyDown(Enum.KeyCode.cell22)then
                cell7=cell7-cell30;
            end;
            if cell27:IsKeyDown(Enum.KeyCode.cell24)then
                cell7=cell7+cell11;
            end;
            if cell27:IsKeyDown(Enum.KeyCode.cell26)then
                cell7=cell7-cell11;
            end;
            if cell27:IsKeyDown(Enum.KeyCode.Space)then
                cell7=cell7+Vector3.yAxis;
            end;
            if cell27:IsKeyDown(Enum.KeyCode.LeftControl)then
                cell7=cell7-Vector3.yAxis;
            end;
            if cell7==Vector3.zero then
                cell0.Anchored=true;
            else
                cell0.Anchored=false;
                cell0.Velocity=cell7.Unit*cell5[2][cell5[1]]:GetValue("Movement","Fly Speed");
            end;
        end;
        if cell5[2][cell5[1]]:GetValue('Hit Boxes',cell6[2][cell6[1]])then
            cell8.operateOnAllEntries(function(ctx,cell7)
                if ctx.Team~=cell9.Team then
                    local cell11=cell30:FindFirstChild(ctx.Name);
                    if cell7._receivedPosition then
                        if not cell11 then
                            local cell7=cell5[2][cell5[1]]:GetValue('Hit Boxes','Size');
                            cell11=Instance.new("Part");
                            cell11.Name=ctx.Name;
                            cell11.CanCollide=true;
                            cell11.Shape=Enum.PartType.Ball;
                            cell11.Size=Vector3.new(cell7,cell7,cell7);
                            cell11.Material=Enum.Material[cell5[2][cell5[1]]:GetValue('Hit Boxes',"Material")];
                            cell11.Transparency=cell5[2][cell5[1]]:GetValue('Hit Boxes',"Transparency")*0.01;
                            cell11.Color=cell5[2][cell5[1]]:GetValue("Hit Boxes",'Color');
                            cell11.Parent=cell30;
                        end;
                        cell11.Position=cell7._receivedPosition;elseif cell11 then
                        cell11:Destroy();
                    end;
                end;
            end);
        end;
        if cell5[2][cell5[1]]:GetValue("Backtracking",cell6[2][cell6[1]])then
            local ctx=1/cell5[2][cell5[1]]:GetValue('Backtracking','Refresh Rate');
            if var2>cell31[2][cell31[1]]+ctx then
                cell8.operateOnAllEntries(function(ctx,cell7)
                    local cell30=cell7._thirdPersonObject;
                    local cell7=cell30 and cell30._character;
                    if ctx.Team~=cell9.Team and cell7 then
                        local cell11;
                        if cell5[2][cell5[1]]:GetValue('Backtracking','Clone Character')then
                            cell11=cell7:Clone();
                        else
                            cell11=Instance.new('Model');
                            local ctx=Instance.new("Part");
                            ctx.CFrame=cell30._root.CFrame;
                            ctx.Size=Vector3.new(4,5,1);
                            ctx.CanCollide=false;
                            ctx.Anchored=true;
                            ctx.Parent=cell11;
                        end;
                        cell11.Name=ctx.Name;
                        local ctx={Material=Enum.Material[cell5[2][cell5[1]]:GetValue('Backtracking','Character Material')],Transparency=cell5[2][cell5[1]]:GetValue('Backtracking','Character Transparency')*0.01,Color=cell5[2][cell5[1]]:GetValue("Backtracking","Character Color"),CanCollide=true};
                        local cell7,cell7=cell17.new(cell11,ctx,false,true,false);
                        cell11.Parent=cell32;
                        task.delay(cell5[2][cell5[1]]:GetValue('Backtracking','Character Duration'),function()
                            local cell30=(1-ctx.Transparency)/5;
                            for cell7=1,5 do
                                ctx.Transparency=ctx.Transparency+cell30;
                                task.wait(0.05);
                            end;
                            cell11:Destroy();
                            cell7();
                        end);
                    end;
                end);
                cell31[2][cell31[1]]=var2;
            end;
        end;
        if cell5[2][cell5[1]]:GetValue("Rage Bot",cell6[2][cell6[1]])and var2>cell33[2][cell33[1]]and _[2][_[1]].hasPinged and not cell35.roundLock and not cell5[2][cell5[1]]:GetValue('Knife Bot','Kill All Enabled')then
            if cell1 and cell1._weaponData and _[2][_[1]].lastUpdate and not teleporting then
                local ctx=_[2][_[1]].lastUpdate;
                local cell7=cell36(ctx,false,cell5[2][cell5[1]]:GetValue("Rage Bot",'Only Shoot Target Status'),cell5[2][cell5[1]]:GetValue("Rage Bot","Whitelist Friendly Status"));
                local cell30=cell1._weaponData;
                local cell11=cell30.penetrationdepth;
                local cell0=cell30.bulletspeed;
                if cell7 and cell11 and cell0 and(cell1._magCount>0 or cell1._spareCount>0)then
                    for cell25=1,#cell7 do
                        local cell31=cell7[cell25];
                        local cell7,cell25,cell22,cell17=cell37(ctx,cell31._receivedPosition,cell38.bulletAcceleration,cell0,cell11);
                        if cell7 then
                            if cell1._magCount<1 then
                                if cell1._spareCount>=cell30.magsize then
                                    cell1._magCount=cell30.magsize;
                                    cell1._spareCount=cell1._spareCount-cell1._magCount;
                                else
                                    cell1._magCount=cell1._spareCount;
                                    cell1._spareCount=0;
                                end;
                                cell26(cell21,"reload");
                            end;
                            local cell11={};
                            local cell0={camerapos=ctx,firepos=cell7,bullets=cell11};
                            for ctx=1,(cell30.pelletcount or 1)do
                                local ctx=debug.getupvalue(cell39.fireRound,11)+1;
                                table.insert(cell11,{cell22.Unit,ctx});
                                debug.setupvalue(cell39.fireRound,11,ctx);
                            end;
                            cell26(cell21,"newbullets",cell1.uniqueId,cell0,cell21.getTime()+_[2][_[1]].latency+_[2][_[1]].currentAddition);
                            for ctx=1,#cell11 do
                                local cell7=cell11[ctx][2];
                                cell26(cell21,'bullethit',cell1.uniqueId,cell31._player,cell25,'Head',cell7,cell21.getTime()+_[2][_[1]].latency+_[2][_[1]].currentAddition);
                                cell40[cell7]=true;
                            end;
                            if cell5[2][cell5[1]]:GetValue('Rage Bot','Shoot Effects')and cell1._barrelPart then
                                local ctx=cell1._barrelPart;
                                cell41.muzzleflash(ctx,cell30.hideflash,0.9);
                                if cell30.type=="SNIPER"then
                                    cell42.play("metalshell",0.1);elseif cell30.type=='SHOTGUN'then
                                    cell42.play('shotWeaponshell',0.2);elseif cell30.type=="REVOLVER"and not cell30.caselessammo then
                                    cell42.play('metalshell',0.15,0.8);
                                end;
                                if not cell1._aiming then
                                    cell43.fireImpulse(cell30.crossexpansion);
                                end;
                                if cell30.sniperbass then
                                    cell42.play("1PsniperBass",0.75);
                                    cell42.play('1PsniperEcho',1);
                                end;
                                cell42.playSoundId(cell30.firesoundid,2,cell30.firevolume,cell30.firepitch,ctx,nil,0,0.05);
                            end;
                            local ctx=60/(cell30.variablefirerate and cell30.firerate[cell1._firemodeIndex]or cell30.firerate);
                            if cell5[2][cell5[1]]:GetValue('Rage Bot','Firerate')then
                                if _[2][_[1]].currentAddition+ctx<=cell44[2][cell44[1]]then
                                    _[2][_[1]].currentAddition=_[2][_[1]].currentAddition+ctx;
                                    _[2][_[1]].lastOffsetUpdate=cell21.getTime();
                                    ctx=0;
                                    _[2][_[1]].hasPinged=false;
                                end;
                            end;
                            cell33[2][cell33[1]]=var2+ctx;
                            cell1._magCount=cell1._magCount-1;
                            break;
                        end;
                    end;
                end;
            end;
        end;
    end;
end

-- program function 9: program function
local function prog9(ctx)
    local cell15=ctx[15];
    local cell10=ctx[10];
    local cell8=ctx[8];
    local cell24=ctx[24];
    local cell0=ctx[0];
    local cell6=ctx[6];
    local cell2=ctx[2];
    local cell18=ctx[18];
    local cell26=ctx[26];
    local cell14=ctx[14];
    local cell12=ctx[12];
    local _=ctx[13];
    local cell19=ctx[19];
    local cell16=ctx[16];
    local cell21=ctx[21];
    local cell3=ctx[3];
    local cell1=ctx[1];
    local cell20=ctx[20];
    local cell25=ctx[25];
    local cell4=ctx[4];
    local cell23=ctx[23];
    local cell22=ctx[22];
    local cell7=ctx[7];
    local cell9=ctx[9];
    local cell5=ctx[5];
    local cell17=ctx[17];
    local cell11=ctx[11];
    return function(ctx)
        local var1=cell0.getActiveWeaponController();
        local cell0=var1 and var1:getActiveWeapon();
        local var1=cell0 and cell0._aiming;
        local var2=os.clock();
        cell1[2][cell1[1]]=false;
        if cell2[2][cell2[1]]:GetValue("Aim Bot",cell3[2][cell3[1]])and var1 then
            local cell15,cell24,cell18=cell4(cell5.Position,cell2[2][cell2[1]]:GetValue("Aim Bot","Use FOV")and cell2[2][cell2[1]]:GetValue("Aim Bot",'FOV Radius'),cell2[2][cell2[1]]:GetValue("Aim Bot","Use Dead FOV")and cell2[2][cell2[1]]:GetValue("Aim Bot",'Dead FOV Radius'),cell2[2][cell2[1]]:GetValue("Aim Bot",'Visible Check'),cell2[2][cell2[1]]:GetValue("Aim Bot","Target Part"));
            if cell15 and cell6.position[cell24._player][15]then
                cell1[2][cell1[1]]=true;
                cell7[2][cell7[1]]=cell7[2][cell7[1]]or var2;
                local cell18=cell24._player;
                local cell24=cell8.getActiveCamera();
                local cell8=cell9(cell10.CFrame*Vector3.new(0,0,0.5),cell11.bulletAcceleration,cell15,cell0._weaponData.bulletspeed or 10000,(cell6.position[cell18][15]-cell6.position[cell18][1])/(cell6.time[15]-cell6.time[1]));
                local cell15,cell10=cell12(cell8);
                local cell8=cell24._angles.cell23;
                local cell0=cell15>cell24._maxAngle and cell24._maxAngle or cell15<cell24._minAngle and cell24._minAngle or cell15;
                local cell15=(cell10+_-cell8)%cell14-_+cell8;
                local cell10=Vector3.new(cell0,cell15,0);
                local cell15=cell2[2][cell2[1]]:GetValue('Aim Bot','Smoothness');
                if cell15~=0 then
                    cell10=cell24._angles:lerp(cell10,math.clamp(1-cell15+(var2-cell7[2][cell7[1]])^2,0,1));
                end;
                cell24._delta=(cell10-cell24._angles)/ctx;
                cell24._angles=cell10;
            end;
        end;
        cell7[2][cell7[1]]=cell1[2][cell1[1]]and cell7[2][cell7[1]];
        local ctx;
        if cell2[2][cell2[1]]:GetValue("FOV Settings","FOV Follows Recoil")then
            local cell10=cell15();
            if cell10 and cell10.Z>0 then
                ctx=Vector2.new(cell10.cell18,cell10.cell3);
            end;
        end;
        ctx=ctx or cell10.ViewportSize*0.5;
        cell5.Position=ctx;
        cell16.Position=ctx;
        cell17.Position=ctx;
        cell18.Position=ctx;
        if cell2[2][cell2[1]]:GetValue('FOV Settings',"Dynamic FOV")then
            local ctx=not cell19.isAlive()and 1 or cell8.getActiveCamera():getBaseFov()/cell10.FieldOfView;
            cell5.Radius=cell2[2][cell2[1]]:GetValue("Aim Bot","FOV Radius")*ctx;
            cell16.Radius=cell2[2][cell2[1]]:GetValue('Aim Bot','Dead FOV Radius')*ctx;
            cell17.Radius=cell2[2][cell2[1]]:GetValue("Silent Aim","FOV Radius")*ctx;
            cell18.Radius=cell2[2][cell2[1]]:GetValue('Silent Aim','Dead FOV Radius')*ctx;
        end;
        if cell2[2][cell2[1]]:GetValue("World Visuals",'Ambient')then
            local ctx=cell2[2][cell2[1]]:GetValue('World Visuals',"Ambient Color");
            cell20.Ambient=ctx;
            cell20.OutdoorAmbient=ctx;
        end;
        if cell2[2][cell2[1]]:GetValue("Crosshair",cell3[2][cell3[1]])then
            if cell2[2][cell2[1]]:GetValue("Crosshair","Spin Speed")>0 or cell2[2][cell2[1]]:GetValue("Crosshair",'Follow Recoil')then
                cell21();
            end;
            if cell2[2][cell2[1]]:GetValue("Crosshair",'Rainbow Crosshair')then
                local ctx=Color3.fromHSV(var2*cell2[2][cell2[1]]:GetValue('Crosshair',"Rainbow Speed")%1,1,1);
                cell22.Color=ctx;
                cell23.Color=ctx;
                cell24.Color=ctx;
                cell25.Color=ctx;
                cell26.Color=ctx;
            end;
        end;
    end;
end

return {prog1, prog2, prog3, prog4, prog5, prog6, prog7, prog8, prog9}
