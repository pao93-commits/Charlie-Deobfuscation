local function spawnTask()
    workspace:FindFirstChild('nigga stop deobfuscating my script you black monkey nigger - iray');
    do
    local ctx={};
    local targetRef6={updates={},instances={},shapes={}};
    if metaRef[2][metaRef[1]]-4611~=2752 then
        while true do
        end;
    end;
    local targetRef7='http://www.roblox.com/asset/?id=18975909718';
    if targetRef[2][targetRef[1]]+2360~=4942 then
        while true do
        end;
    end;
    local targetRef8='http://www.roblox.com/asset/?id=18975907988';
    local temp1=Instance.new('ScreenGui');
    local temp2=Color3.new(0,0,0);
    local _=Vector2;
    local temp3=_.zero;
    temp1.Name='Drawing API By iRay';
    temp1.IgnoreGuiInset=true;
    temp1.Parent=game:GetService('CoreGui');
    local temp4={Visible=false,Transparency=1,Color=temp2,ZIndex=1};
    local temp5={Square={Position=temp3,Size=temp3,Thickness=1,Filled=false},Circle={Position=temp3,NumSides=8,Radius=200,Thickness=1,Filled=false},Line={From=temp3,To=temp3,Thickness=1},Text={Text='',Size=14,Center=false,Outline=false,OutlineColor=temp2,Position=temp3,TextBounds=temp3,Font=0},Triangle={Thickness=1,PointA=temp3,PointB=temp3,PointC=temp3,Filled=false},Image={Position=temp3,Size=temp3,Data=""},Quad={Thickness=1,PointA=temp3,PointB=temp3,PointC=temp3,PointD=temp3,Filled=false}};
    ctx.Fonts={UI=0,System=1,Plex=2,Monospace=3};
    local temp3={[0]=Enum.Font.Legacy,[1]=Enum.Font.Ubuntu,[2]=Enum.Font.Code,[3]=Enum.Font.Jura};
    local temp6={__index=function(ctx,targetRef)
        if targetRef=="TextBounds"and ctx._data.shape==metaRef2[2][metaRef2[1]]then
            return ctx._data.drawings.label.TextBounds;
        end;
        return ctx._data[targetRef];
    end,__newindex=function(ctx,targetRef,metaRef)
        if targetRef3[2][targetRef3[1]]and ctx._data[targetRef]==nil then elseif ctx._data[targetRef]~=metaRef then
            local metaRef5=ctx._data.index;
            if targetRef3[2][targetRef3[1]]and ctx._data.shape==metaRef2[2][metaRef2[1]]then
                if targetRef==metaRef2[2][metaRef2[1]]then
                    ctx._data.drawings.label.Text=metaRef;
                    ctx._data[targetRef]=metaRef;
                    return;elseif targetRef=='Font'then
                    ctx._data.drawings.label.Font=temp3[metaRef];
                    ctx._data[targetRef]=metaRef;
                    return;elseif targetRef=='Size'then
                    ctx._data.drawings.label.TextSize=metaRef*0.66;
                    ctx._data[targetRef]=metaRef;
                    return;
                end;
            end;
            if not targetRef6.updates[metaRef5]then
                targetRef6.updates[metaRef5]={};
            end;
            if targetRef=="Thickness"or targetRef=='NumSides'then
                metaRef=math.max(math.abs(metaRef),1);
            end;
            if targetRef4[2][targetRef4[1]]and targetRef=='NumSides'then
                metaRef=math.min(metaRef,64);
            end;
            targetRef6.updates[metaRef5][targetRef]=metaRef;
            ctx._data[targetRef]=metaRef;
        end;
    end};
    local function temp7(ctx)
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
        local targetRef={};
        for ctx,metaRef in temp4 do
            targetRef[ctx]=metaRef;
        end;
        for ctx,metaRef in temp5[ctx]do
            targetRef[ctx]=metaRef;
        end;
        return targetRef;
    end;
    local function temp4()
        local ctx=Instance.new("Frame",temp1);
        ctx.Visible=false;
        ctx.BorderSizePixel=0;
        ctx.BackgroundColor3=temp2;
        return ctx;
    end;
    local function temp5()
        local ctx=Instance.new('ImageLabel',temp1);
        ctx.Image=targetRef8;
        ctx.Visible=false;
        ctx.BackgroundTransparency=1;
        ctx.AnchorPoint=_.new(0.5,0.5);
        ctx.ImageColor3=temp2;
        local targetRef=Instance.new("ImageLabel",temp1);
        targetRef.Image=targetRef7;
        targetRef.Visible=false;
        targetRef.BackgroundTransparency=1;
        targetRef.AnchorPoint=_.new(0.5,0.5);
        targetRef.ImageColor3=temp2;
        return ctx,targetRef;
    end;
    function ctx.new(ctx)
        if ctx==metaRef5[2][metaRef5[1]]then
            local targetRef=f(ctx);
            local metaRef={_data=targetRef,Remove=temp7,Destroy=temp7};
            targetRef.drawings={box=temp4(),line1=temp4(),line2=temp4(),line3=temp4(),line4=temp4()};
            targetRef._data=targetRef;
            targetRef.index=#targetRef6.shapes+1;
            targetRef.shape=ctx;
            targetRef6.shapes[targetRef.index]=metaRef;
            table.insert(targetRef6.instances,targetRef.drawings);
            return setmetatable(metaRef,temp6);elseif ctx=="Circle"then
            local targetRef=f(ctx);
            local metaRef={_data=targetRef,Remove=temp7,Destroy=temp7};
            targetRef.drawings={lines={},triangles={}};
            targetRef._data=targetRef;
            targetRef.index=#targetRef6.shapes+1;
            targetRef.shape=ctx;
            targetRef6.shapes[targetRef.index]=metaRef;
            for ctx=1,8 do
                local ctx=temp4();
                ctx.AnchorPoint=_.new(0.5,0.5);
                table.insert(targetRef.drawings.lines,ctx);
            end;
            for ctx=1,8 do
                table.insert(targetRef.drawings.triangles,{temp5()});
            end;
            table.insert(targetRef6.instances,targetRef.drawings);
            return setmetatable(metaRef,temp6);elseif ctx=='Image'then
            local metaRef=f(ctx);
            if targetRef[2][targetRef[1]]-1730~=852 then
                while true do
                end;
            end;
            local targetRef={_data=metaRef,Remove=temp7,Destroy=temp7};
            metaRef.drawings={image=Instance.new('ImageLabel',temp1)};
            metaRef._data=metaRef;
            metaRef.index=#targetRef6.shapes+1;
            metaRef.shape=ctx;
            metaRef.drawings.image.Image='';
            metaRef.drawings.image.Visible=false;
            metaRef.drawings.image.BackgroundTransparency=1;
            metaRef.drawings.image.Size=UDim2.new(0,0,0,0);
            targetRef6.shapes[metaRef.index]=targetRef;
            table.insert(targetRef6.instances,metaRef.drawings);
            return setmetatable(targetRef,temp6);elseif ctx=='Line'then
            local targetRef=f(ctx);
            local metaRef={_data=targetRef,Remove=temp7,Destroy=temp7};
            targetRef.drawings={line=temp4()};
            targetRef.drawings.line.AnchorPoint=_.new(0.5,0.5);
            targetRef._data=targetRef;
            targetRef.index=#targetRef6.shapes+1;
            targetRef.shape=ctx;
            targetRef6.shapes[targetRef.index]=metaRef;
            table.insert(targetRef6.instances,targetRef.drawings);
            return setmetatable(metaRef,temp6);elseif ctx==metaRef2[2][metaRef2[1]]then
            local metaRef=f(ctx);
            local targetRef4={_data=metaRef,Remove=temp7,Destroy=temp7};
            if targetRef[2][targetRef[1]]+466~=3048 then
                while true do
                end;
            end;
            local targetRef=Instance.new('TextLabel',temp1);
            targetRef.Text="";
            targetRef.TextColor3=temp2;
            targetRef.BackgroundTransparency=1;
            targetRef.AutomaticSize=Enum.AutomaticSize.XY;
            targetRef.Size=UDim2.new(0,0,0,0);
            targetRef.Font=temp3[0];
            targetRef.Visible=false;
            metaRef.drawings={label=targetRef};
            metaRef._data=metaRef;
            metaRef.index=#targetRef6.shapes+1;
            metaRef.shape=ctx;
            targetRef6.shapes[metaRef.index]=targetRef4;
            table.insert(targetRef6.instances,metaRef.drawings);
            return setmetatable(targetRef4,temp6);elseif ctx=="Triangle"then
            local metaRef=f(ctx);
            if targetRef[2][targetRef[1]]-595~=1987 then
                while true do
                end;
            end;
            local targetRef={_data=metaRef,Remove=temp7,Destroy=temp7};
            local targetRef4,metaRef5=temp5();
            metaRef.drawings={left=targetRef4,right=metaRef5,a=temp4(),temp15=temp4(),c=temp4()};
            metaRef.drawings.a.AnchorPoint=_.new(0.5,0.5);
            metaRef.drawings.temp15.AnchorPoint=_.new(0.5,0.5);
            metaRef.drawings.c.AnchorPoint=_.new(0.5,0.5);
            metaRef._data=metaRef;
            metaRef.index=#targetRef6.shapes+1;
            metaRef.shape=ctx;
            targetRef6.shapes[metaRef.index]=targetRef;
            table.insert(targetRef6.instances,metaRef.drawings);
            return setmetatable(targetRef,temp6);elseif ctx=='Quad'then
            local metaRef=f(ctx);
            local targetRef4={_data=metaRef,Remove=temp7,Destroy=temp7};
            if targetRef[2][targetRef[1]]-2409~=173 then
                while true do
                end;
            end;
            local targetRef,targetRef=temp5();
            metaRef.drawings={lines={},triangles={}};
            metaRef._data=metaRef;
            metaRef.index=#targetRef6.shapes+1;
            metaRef.shape=ctx;
            targetRef6.shapes[metaRef.index]=targetRef4;
            for ctx=1,4 do
                local ctx=temp4();
                ctx.AnchorPoint=_.new(0.5,0.5);
                table.insert(metaRef.drawings.lines,ctx);
            end;
            for ctx=1,2 do
                table.insert(metaRef.drawings.triangles,{temp5()});
            end;
            table.insert(targetRef6.instances,metaRef.drawings);
            return setmetatable(targetRef4,temp6);
        else
        end;
    end;
    local function targetRef7(ctx)
        return math.floor(ctx+0.5);
    end;
    if targetRef[2][targetRef[1]]-2252~=330 then
        while true do
        end;
    end;
    local function targetRef8(ctx)
        return _.new(targetRef7(ctx.metaRef2),targetRef7(ctx.temp6));
    end;
    if metaRef[2][metaRef[1]]-1818~=5545 then
        while true do
        end;
    end;
    local function metaRef(ctx,targetRef,metaRef)
        local targetRef4,metaRef5,targetRef6;
        local targetRef7,targetRef8,metaRef2=(ctx-targetRef).Magnitude,(metaRef-targetRef).Magnitude,(ctx-metaRef).Magnitude;
        local targetRef3,temp1,temp2,_,temp3;
        if targetRef7>targetRef8 and targetRef7>metaRef2 then
            targetRef3=ctx;
            temp1=targetRef;
            temp2=metaRef;
            _=metaRef2;
            temp3=targetRef8;elseif targetRef8>metaRef2 and targetRef8>targetRef7 then
            targetRef3=metaRef;
            temp1=targetRef;
            temp2=ctx;
            _=metaRef2;
            temp3=targetRef7;
        else
            targetRef3=metaRef;
            temp1=ctx;
            temp2=targetRef;
            _=targetRef8;
            temp3=targetRef7;
        end;
        if _<temp3 then
            targetRef4=targetRef3;
            metaRef5=temp1;
            targetRef6=temp2;
        else
            targetRef4=temp1;
            metaRef5=targetRef3;
            targetRef6=temp2;
        end;
        return targetRef4,metaRef5,targetRef6;
    end;
    local function targetRef7(ctx,metaRef,targetRef4,metaRef5,targetRef6)
        if targetRef[2][targetRef[1]]-187~=2395 then
            while true do
            end;
        end;
        local targetRef=metaRef5.ctx-targetRef4.ctx;
        local targetRef7=metaRef5.temp13-targetRef4.temp13;
        local targetRef8=(targetRef7==0 and 1 or targetRef7)/(targetRef==0 and 1 or targetRef);
        local targetRef=targetRef4.temp13-targetRef8*targetRef4.ctx;
        local targetRef7=-1.0/targetRef8;
        local metaRef2=targetRef6.temp13-targetRef7*targetRef6.ctx;
        local targetRef3=(targetRef8-targetRef7);
        local targetRef8=(metaRef2-targetRef)/(targetRef3==0 and 1 or targetRef3);
        local targetRef=_.new(targetRef8,targetRef7*targetRef8+metaRef2);
        local targetRef7=targetRef6-targetRef;
        local targetRef6=targetRef7.Magnitude;
        local targetRef8=metaRef5-targetRef;
        local metaRef2=targetRef8.Magnitude;
        local targetRef3=targetRef4-targetRef;
        local temp1=targetRef3.Magnitude;
        local temp2=targetRef+targetRef7*0.5+targetRef8*0.5;
        local temp3=targetRef+targetRef7*0.5+targetRef3*0.5;
        local targetRef=metaRef5-targetRef4;
        local targetRef4,metaRef5=ctx,metaRef;
        local targetRef3=math.deg(math.atan2(targetRef.temp6,targetRef.metaRef2));
        local temp4=targetRef8:Dot(_.new(1,0));
        local targetRef8=targetRef7:Dot(_.new(0,-1.0));
        if temp4>0 and targetRef8<0 or temp4<0 and targetRef8>0 then
            if targetRef.metaRef2~=0 then
                targetRef4=metaRef;
                metaRef5=ctx;
                targetRef3=targetRef3+math.deg(math.pi);
            end;elseif targetRef.metaRef2==0 then
            targetRef4=metaRef;
            metaRef5=ctx;
            targetRef3=targetRef3+math.deg(math.pi);
        end;
        targetRef4.Position=UDim2.new(0,temp2.metaRef2,0,temp2.temp6);
        targetRef4.Size=UDim2.new(0,metaRef2,0,targetRef6);
        targetRef4.Rotation=targetRef3;
        metaRef5.Position=UDim2.new(0,temp3.metaRef2,0,temp3.temp6);
        metaRef5.Size=UDim2.new(0,temp1,0,targetRef6);
        metaRef5.Rotation=targetRef3;
    end;
    local function targetRef()
        for ctx,targetRef in targetRef6.updates do
            local temp1=targetRef6.shapes[ctx]._data;
            if temp1.shape=="Line"then
                local ctx=temp1.drawings.line;
                if targetRef.From or targetRef.To then
                    local targetRef=temp1.From;
                    local metaRef=temp1.To;
                    local targetRef4=metaRef-targetRef;
                    local metaRef=targetRef+targetRef4*0.5;
                    local targetRef=targetRef4.Magnitude;
                    ctx.Position=UDim2.new(0,metaRef.metaRef2,0,metaRef.temp6);
                    ctx.Rotation=math.deg(math.atan(targetRef4.temp6/targetRef4.metaRef2));
                    ctx.Size=UDim2.new(0,math.floor(targetRef+0.5),0,math.abs(temp1.Thickness));
                end;
                if targetRef.Thickness then
                    local metaRef=(temp1.From-temp1.To).Magnitude;
                    ctx.Size=UDim2.new(0,math.floor(metaRef+0.5),0,math.abs(targetRef.Thickness));
                end;
                if targetRef3[2][targetRef3[1]]and targetRef.Color then
                    ctx.BackgroundColor3=targetRef.Color;
                end;
                if targetRef3[2][targetRef3[1]]and targetRef.Visible~=nil then
                    ctx.Visible=targetRef.Visible;
                end;
                if targetRef.Transparency then
                    ctx.Transparency=1-targetRef.Transparency;
                end;
                if targetRef.ZIndex then
                    ctx.ZIndex=targetRef.ZIndex;
                end;elseif temp1.shape==metaRef2[2][metaRef2[1]]then
                local ctx=temp1.drawings.label;
                if targetRef.Position then
                    ctx.Position=UDim2.new(0,targetRef.Position.metaRef2,0,targetRef.Position.temp6+2);
                end;
                if targetRef.Center~=nil then
                    ctx.AutomaticSize=targetRef.Center and Enum.AutomaticSize.temp6 or Enum.AutomaticSize.XY;
                end;
                if targetRef.Outline~=nil then
                    ctx.TextStrokeTransparency=targetRef.Outline and 0 or 1;
                end;
                if targetRef.OutlineColor then
                    ctx.TextStrokeColor3=targetRef.OutlineColor;
                end;
                if targetRef.Color then
                    ctx.TextColor3=targetRef.Color;
                end;
                if targetRef3[2][targetRef3[1]]and targetRef.Visible~=nil then
                    ctx.Visible=targetRef.Visible;
                end;
                if targetRef.Transparency then
                    ctx.TextTransparency=1-targetRef.Transparency;
                end;
                if targetRef.ZIndex then
                    ctx.ZIndex=targetRef.ZIndex;
                end;elseif temp1.shape==metaRef5[2][metaRef5[1]]then
                local ctx=temp1.drawings;
                if targetRef.Position or targetRef.Thickness or targetRef.Size then
                    local targetRef=targetRef8(temp1.Size);
                    local metaRef=temp1.Position;
                    if targetRef.metaRef2<0 then
                        targetRef=_.new(math.abs(targetRef.metaRef2),targetRef.temp6);
                        metaRef=_.new(metaRef.metaRef2-targetRef.metaRef2,metaRef.temp6);
                    end;
                    if targetRef.temp6<0 then
                        targetRef=_.new(targetRef.metaRef2,math.abs(targetRef.temp6));
                        metaRef=_.new(metaRef.metaRef2,metaRef.temp6-targetRef.temp6);
                    end;
                    local targetRef4=temp1.Thickness;
                    local metaRef5=targetRef4-1;
                    local targetRef6=math.floor(metaRef5*0.5+0.5);
                    local targetRef7=targetRef8(_.new(metaRef.metaRef2-targetRef6,metaRef.temp6-targetRef6));
                    ctx.box.Position=UDim2.new(0,targetRef7.metaRef2,0,targetRef7.temp6);
                    ctx.box.Size=UDim2.new(0,targetRef.metaRef2+metaRef5,0,targetRef.temp6+metaRef5);
                    ctx.line1.Position=ctx.box.Position;
                    ctx.line2.Position=UDim2.new(0,targetRef7.metaRef2+targetRef.metaRef2-1,0,targetRef7.temp6+targetRef4);
                    ctx.line3.Position=UDim2.new(0,targetRef7.metaRef2,0,targetRef7.temp6+targetRef.temp6-1);
                    ctx.line4.Position=UDim2.new(0,targetRef7.metaRef2,0,targetRef7.temp6+targetRef4);
                    ctx.line2.Size=UDim2.new(0,targetRef4,0,targetRef.temp6-targetRef4-1);
                    ctx.line1.Size=UDim2.new(0,targetRef.metaRef2+metaRef5,0,targetRef4);
                    ctx.line4.Size=UDim2.new(0,targetRef4,0,targetRef.temp6-targetRef4-1);
                    ctx.line3.Size=UDim2.new(0,targetRef.metaRef2+metaRef5,0,targetRef4);
                end;
                if targetRef.Filled~=nil then
                    if temp1.Visible then
                        ctx.box.Visible=targetRef.Filled;
                        ctx.line1.Visible=not targetRef.Filled;
                        ctx.line2.Visible=not targetRef.Filled;
                        ctx.line3.Visible=not targetRef.Filled;
                        ctx.line4.Visible=not targetRef.Filled;
                    end;
                end;
                if targetRef4[2][targetRef4[1]]and targetRef.Visible~=nil then
                    if targetRef3[2][targetRef3[1]]and temp1.Filled then
                        ctx.box.Visible=targetRef.Visible;
                    else
                        ctx.line1.Visible=targetRef.Visible;
                        ctx.line2.Visible=targetRef.Visible;
                        ctx.line3.Visible=targetRef.Visible;
                        ctx.line4.Visible=targetRef.Visible;
                    end;
                end;
                if targetRef.Transparency then
                    ctx.box.Transparency=1-targetRef.Transparency;
                    ctx.line1.Transparency=1-targetRef.Transparency;
                    ctx.line2.Transparency=1-targetRef.Transparency;
                    ctx.line3.Transparency=1-targetRef.Transparency;
                    ctx.line4.Transparency=1-targetRef.Transparency;
                end;
                if targetRef3[2][targetRef3[1]]and targetRef.Color then
                    for ctx,ctx in ctx do
                        ctx.BackgroundColor3=targetRef.Color;
                    end;
                end;
                if targetRef.ZIndex then
                    for ctx,ctx in ctx do
                        ctx.ZIndex=targetRef.ZIndex;
                    end;
                end;elseif temp1.shape=='Image'then
                local ctx=temp1.drawings.image;
                if targetRef.Position then
                    ctx.Position=UDim2.new(0,targetRef.Position.metaRef2,0,targetRef.Position.temp6);
                end;
                if targetRef.Size then
                    ctx.Size=UDim2.new(0,targetRef.Size.metaRef2,0,targetRef.Size.temp6);
                end;
                if targetRef.Data then
                    ctx.Image=targetRef.Data;
                end;
                if targetRef.Visible~=nil then
                    ctx.Visible=targetRef.Visible;
                end;
                if targetRef.Transparency then
                    ctx.ImageTransparency=1-targetRef.Transparency;
                end;
                if targetRef.ZIndex then
                    ctx.ZIndex=targetRef.ZIndex;
                end;elseif temp1.shape=="Circle"then
                local ctx=temp1.drawings;
                if targetRef.NumSides then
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
                    for targetRef=1,targetRef.NumSides do
                        local targetRef=temp4();
                        targetRef.AnchorPoint=_.new(0.5,0.5);
                        table.insert(ctx.lines,targetRef);
                        table.insert(ctx.triangles,{temp5()});
                    end;
                    targetRef.Filled=temp1.Filled;
                    targetRef.Visible=temp1.Visible;
                    targetRef.Transparency=temp1.Transparency;
                    targetRef.Color=temp1.Color;
                    targetRef.ZIndex=temp1.ZIndex;
                end;
                if targetRef.Position or targetRef.Thickness or targetRef.Radius or targetRef.NumSides then
                    local targetRef=temp1.Position;
                    local metaRef=temp1.Radius;
                    local targetRef4=temp1.NumSides;
                    local metaRef5=2*math.pi/targetRef4;
                    for targetRef4=1,targetRef4 do
                        local targetRef6=(targetRef4-1)*metaRef5;
                        local targetRef7=targetRef4*metaRef5;
                        local targetRef8=_.new(math.cos(targetRef6),math.sin(targetRef6));
                        local targetRef6=_.new(math.cos(targetRef7),math.sin(targetRef7));
                        local targetRef7=targetRef+targetRef8*metaRef;
                        local targetRef8=targetRef+targetRef6*metaRef;
                        local targetRef6=targetRef8-targetRef7;
                        local targetRef8=targetRef7+targetRef6*0.5;
                        local targetRef7=targetRef6.Magnitude;
                        local metaRef2=(targetRef8-targetRef).Magnitude;
                        local targetRef3=ctx.lines[targetRef4];
                        local temp2=ctx.triangles[targetRef4][1];
                        local temp3=ctx.triangles[targetRef4][2];
                        targetRef3.Position=UDim2.new(0,targetRef8.metaRef2,0,targetRef8.temp6);
                        targetRef3.Rotation=math.deg(math.atan(targetRef6.temp6/targetRef6.metaRef2));
                        targetRef3.Size=UDim2.new(0,math.floor(targetRef7+0.5),0,math.abs(temp1.Thickness));
                        local ctx=math.deg((targetRef4-0.5)*metaRef5-math.pi*0.5);
                        local targetRef6=(targetRef4-1)*metaRef5;
                        targetRef6=targetRef+_.new(math.cos(targetRef6),math.sin(targetRef6))*metaRef*0.5;
                        temp2.Position=UDim2.new(0,targetRef6.metaRef2,0,targetRef6.temp6);
                        temp2.Size=UDim2.new(0,targetRef7*0.5,0,metaRef2);
                        temp2.Rotation=ctx;
                        local targetRef6=(targetRef4-0)*metaRef5;
                        targetRef6=targetRef+_.new(math.cos(targetRef6),math.sin(targetRef6))*metaRef*0.5;
                        temp3.Position=UDim2.new(0,targetRef6.metaRef2,0,targetRef6.temp6);
                        temp3.Size=UDim2.new(0,targetRef7*0.5,0,metaRef2);
                        temp3.Rotation=ctx;
                    end;
                end;
                if targetRef.Filled~=nil then
                    if temp1.Visible then
                        for ctx,ctx in ctx.triangles do
                            for ctx,ctx in ctx do
                                ctx.Visible=targetRef.Filled;
                            end;
                        end;
                        for ctx,ctx in ctx.lines do
                            ctx.Visible=not targetRef.Filled;
                        end;
                    end;
                end;
                if targetRef3[2][targetRef3[1]]and targetRef.Visible~=nil then
                    if temp1.Filled then
                        for ctx,ctx in ctx.triangles do
                            for ctx,ctx in ctx do
                                ctx.Visible=targetRef.Visible;
                            end;
                        end;
                    else
                        for ctx,ctx in ctx.lines do
                            ctx.Visible=targetRef.Visible;
                        end;
                    end;
                end;
                if targetRef.Transparency then
                    for ctx,ctx in ctx.lines do
                        ctx.Transparency=1-targetRef.Transparency;
                    end;
                    for ctx,ctx in ctx.triangles do
                        for ctx,ctx in ctx do
                            ctx.ImageTransparency=1-targetRef.Transparency;
                        end;
                    end;
                end;
                if targetRef.Color then
                    for ctx,ctx in ctx.lines do
                        ctx.BackgroundColor3=targetRef.Color;
                    end;
                    for ctx,ctx in ctx.triangles do
                        for ctx,ctx in ctx do
                            ctx.ImageColor3=targetRef.Color;
                        end;
                    end;
                end;
                if targetRef.ZIndex then
                    for ctx,ctx in ctx.lines do
                        ctx.ZIndex=targetRef.ZIndex;
                    end;
                    for ctx,ctx in ctx.triangles do
                        for ctx,ctx in ctx do
                            ctx.ZIndex=targetRef.ZIndex;
                        end;
                    end;
                end;elseif temp1.shape=="Triangle"then
                local ctx=temp1.drawings;
                if targetRef.PointA or targetRef.PointB or targetRef.PointC or targetRef.Thickness then
                    local targetRef,targetRef4,metaRef5=temp1.PointA,temp1.PointB,temp1.PointC;
                    if targetRef and targetRef4 and metaRef5 and targetRef~=targetRef4 and targetRef~=metaRef5 and targetRef4~=metaRef5 then
                        local targetRef6,targetRef8,metaRef2=metaRef(targetRef,targetRef4,metaRef5);
                        local targetRef,metaRef,targetRef4=ctx.a,ctx.temp15,ctx.c;
                        local metaRef5=targetRef8-targetRef6;
                        local targetRef3=targetRef6+metaRef5*0.5;
                        targetRef.Position=UDim2.new(0,targetRef3.metaRef2,0,targetRef3.temp6);
                        targetRef.Rotation=math.deg(math.atan(metaRef5.temp6/metaRef5.metaRef2));
                        targetRef.Size=UDim2.new(0,math.floor(metaRef5.Magnitude+0.5),0,math.abs(temp1.Thickness));
                        local targetRef=metaRef2-targetRef8;
                        local metaRef5=targetRef8+targetRef*0.5;
                        metaRef.Position=UDim2.new(0,metaRef5.metaRef2,0,metaRef5.temp6);
                        metaRef.Rotation=math.deg(math.atan(targetRef.temp6/targetRef.metaRef2));
                        metaRef.Size=UDim2.new(0,math.floor(targetRef.Magnitude+0.5),0,math.abs(temp1.Thickness));
                        local targetRef=targetRef6-metaRef2;
                        local metaRef=metaRef2+targetRef*0.5;
                        targetRef4.Position=UDim2.new(0,metaRef.metaRef2,0,metaRef.temp6);
                        targetRef4.Rotation=math.deg(math.atan(targetRef.temp6/targetRef.metaRef2));
                        targetRef4.Size=UDim2.new(0,math.floor(targetRef.Magnitude+0.5),0,math.abs(temp1.Thickness));
                        targetRef7(ctx.left,ctx.right,targetRef6,targetRef8,metaRef2);
                    end;
                end;
                if targetRef.Filled~=nil then
                    if temp1.Visible then
                        ctx.left.Visible=targetRef.Filled;
                        ctx.right.Visible=targetRef.Filled;
                        ctx.a.Visible=not targetRef.Filled;
                        ctx.temp15.Visible=not targetRef.Filled;
                        ctx.c.Visible=not targetRef.Filled;
                    end;
                end;
                if targetRef.Visible~=nil then
                    if temp1.Filled then
                        ctx.left.Visible=targetRef.Visible;
                        ctx.right.Visible=targetRef.Visible;
                    else
                        ctx.a.Visible=targetRef.Visible;
                        ctx.temp15.Visible=targetRef.Visible;
                        ctx.c.Visible=targetRef.Visible;
                    end;
                end;
                if targetRef.Color then
                    ctx.left.ImageColor3=targetRef.Color;
                    ctx.right.ImageColor3=targetRef.Color;
                    ctx.a.BackgroundColor3=targetRef.Color;
                    ctx.temp15.BackgroundColor3=targetRef.Color;
                    ctx.c.BackgroundColor3=targetRef.Color;
                end;
                if targetRef.Transparency then
                    ctx.left.ImageTransparency=1-targetRef.Transparency;
                    ctx.right.ImageTransparency=1-targetRef.Transparency;
                    ctx.a.Transparency=1-targetRef.Transparency;
                    ctx.temp15.Transparency=1-targetRef.Transparency;
                    ctx.c.Transparency=1-targetRef.Transparency;
                end;
                if targetRef.ZIndex then
                    for ctx,ctx in ctx do
                        ctx.ZIndex=targetRef.ZIndex;
                    end;
                end;elseif temp1.shape=="Quad"then
                local ctx=temp1.drawings;
                if targetRef.PointA or targetRef.PointB or targetRef.PointC or targetRef.PointD or targetRef.Thickness then
                    local targetRef=temp1.PointA;
                    local targetRef4=temp1.PointB;
                    local metaRef5=temp1.PointC;
                    local targetRef6=temp1.PointD;
                    if targetRef and targetRef4 and metaRef5 and targetRef6 and targetRef~=targetRef4 and targetRef~=metaRef5 and targetRef~=targetRef6 and targetRef4~=metaRef5 and targetRef4~=targetRef6 and metaRef5~=targetRef6 then
                        local targetRef8=false;
                        local metaRef2;
                        local targetRef3=(targetRef4.temp6-targetRef.temp6)/(targetRef4.metaRef2-targetRef.metaRef2);
                        local temp2=(metaRef5.temp6-targetRef4.temp6)/(metaRef5.metaRef2-targetRef4.metaRef2);
                        local temp3=(targetRef6.temp6-metaRef5.temp6)/(targetRef6.metaRef2-metaRef5.metaRef2);
                        local temp4=(targetRef.temp6-targetRef6.temp6)/(targetRef.metaRef2-targetRef6.metaRef2);
                        local temp5={{targetRef,targetRef4,targetRef3,targetRef.temp6-targetRef3*targetRef.metaRef2},{targetRef4,metaRef5,temp2,targetRef4.temp6-temp2*targetRef4.metaRef2},{metaRef5,targetRef6,temp3,metaRef5.temp6-temp3*metaRef5.metaRef2},{targetRef6,targetRef,temp4,targetRef6.temp6-temp4*targetRef6.metaRef2}};
                        for ctx=1,2 do
                            local targetRef=temp5[ctx];
                            local metaRef,targetRef4,metaRef5,targetRef6=table.unpack(targetRef);
                            if not targetRef8 then
                                local targetRef=ctx+2;
                                local targetRef7,targetRef3,temp1,temp2=table.unpack(temp5[targetRef]);
                                local targetRef=(temp2-targetRef6)/(metaRef5-temp1);
                                local metaRef5,targetRef6=metaRef.metaRef2,targetRef4.metaRef2;
                                if metaRef5>targetRef6 then
                                    local ctx=metaRef5;
                                    metaRef5=targetRef6;
                                    targetRef6=ctx;
                                end;
                                local metaRef,targetRef4=targetRef7.metaRef2,targetRef3.metaRef2;
                                if metaRef>targetRef4 then
                                    local ctx=metaRef;
                                    metaRef=targetRef4;
                                    targetRef4=ctx;
                                end;
                                if targetRef>metaRef5+1 and targetRef<targetRef6-1 and targetRef>metaRef+1 and targetRef<targetRef4-1 then
                                    targetRef8=ctx+1;
                                    metaRef2=_.new(targetRef,temp1*targetRef+temp2);
                                end;
                            end;
                        end;
                        local targetRef;
                        if not targetRef8 then
                            local ctx=0;
                            local metaRef;
                            local targetRef4=0;
                            for targetRef=1,4 do
                                local metaRef5=temp5[targetRef==1 and 4 or targetRef-1][1];
                                local targetRef6,targetRef7=table.unpack(temp5[targetRef]);
                                local targetRef8=(metaRef5-targetRef6).Unit:Dot((targetRef7-targetRef6).Unit);
                                local metaRef5;
                                if targetRef8<0 then
                                    metaRef5=2+targetRef8;
                                else
                                    metaRef5=1-math.abs(targetRef8);
                                end;
                                targetRef4=targetRef4+metaRef5;
                                if metaRef5>=ctx then
                                    metaRef=targetRef;
                                    ctx=metaRef5;
                                end;
                            end;
                            targetRef=metaRef;
                        end;
                        for targetRef=1,4 do
                            local metaRef=ctx.lines[targetRef];
                            local ctx,targetRef4,metaRef5,metaRef5=table.unpack(temp5[targetRef]);
                            local targetRef=targetRef4-ctx;
                            local targetRef4=ctx+targetRef*0.5;
                            metaRef.Position=UDim2.new(0,targetRef4.metaRef2,0,targetRef4.temp6);
                            metaRef.Rotation=math.deg(math.atan(targetRef.temp6/targetRef.metaRef2));
                            metaRef.Size=UDim2.new(0,math.floor(targetRef.Magnitude+0.5),0,math.abs(temp1.Thickness));
                        end;
                        if targetRef8 then
                            local targetRef=temp5[targetRef8];
                            local targetRef4=temp5[targetRef8==3 and 1 or 4];
                            local metaRef5,targetRef6=table.unpack(ctx.triangles[1]);
                            local targetRef8,targetRef3=table.unpack(ctx.triangles[2]);
                            local ctx,temp1,temp2=metaRef(metaRef2,targetRef[1],targetRef[2]);
                            local targetRef,_,temp3=metaRef(metaRef2,targetRef4[1],targetRef4[2]);
                            targetRef7(metaRef5,targetRef6,ctx,temp1,temp2);
                            targetRef7(targetRef8,targetRef3,targetRef,_,temp3);
                        else
                            local targetRef4=temp5[targetRef<3 and targetRef+2 or targetRef-2];
                            local metaRef5=temp5[targetRef];
                            local targetRef,targetRef6=table.unpack(ctx.triangles[1]);
                            local targetRef8,metaRef2=table.unpack(ctx.triangles[2]);
                            local ctx,targetRef3,temp1=metaRef(metaRef5[1],metaRef5[2],targetRef4[1]);
                            local temp2,_,temp3=metaRef(metaRef5[1],targetRef4[2],targetRef4[1]);
                            targetRef7(targetRef,targetRef6,ctx,targetRef3,temp1);
                            targetRef7(targetRef8,metaRef2,temp2,_,temp3);
                        end;
                    end;
                end;
                if targetRef.Filled~=nil then
                    if temp1.Visible then
                        for ctx,ctx in ctx.triangles do
                            for ctx,ctx in ctx do
                                ctx.Visible=targetRef.Filled;
                            end;
                        end;
                        for ctx,ctx in ctx.lines do
                            ctx.Visible=not targetRef.Filled;
                        end;
                    end;
                end;
                if targetRef.Visible~=nil then
                    if temp1.Filled then
                        for ctx,ctx in ctx.triangles do
                            for ctx,ctx in ctx do
                                ctx.Visible=targetRef.Visible;
                            end;
                        end;
                    else
                        for ctx,ctx in ctx.lines do
                            ctx.Visible=targetRef.Visible;
                        end;
                    end;
                end;
                if targetRef.Transparency then
                    for ctx,ctx in ctx.lines do
                        ctx.Transparency=1-targetRef.Transparency;
                    end;
                    for ctx,ctx in ctx.triangles do
                        for ctx,ctx in ctx do
                            ctx.ImageTransparency=1-targetRef.Transparency;
                        end;
                    end;
                end;
                if targetRef.Color then
                    for ctx,ctx in ctx.lines do
                        ctx.BackgroundColor3=targetRef.Color;
                    end;
                    for ctx,ctx in ctx.triangles do
                        for ctx,ctx in ctx do
                            ctx.ImageColor3=targetRef.Color;
                        end;
                    end;
                end;
                if targetRef.ZIndex then
                    for ctx,ctx in ctx.lines do
                        ctx.ZIndex=targetRef.ZIndex;
                    end;
                    for ctx,ctx in ctx.triangles do
                        for ctx,ctx in ctx do
                            ctx.ZIndex=targetRef.ZIndex;
                        end;
                    end;
                end;
            end;
        end;
        targetRef6.updates={};
    end;
    local function metaRef()
        for ctx,ctx in targetRef6.instances do
            for ctx,ctx in ctx do
                ctx:Destroy();
            end;
        end;
        return;
    end;
    local function metaRef(ctx)
        return table.find(targetRef6.shapes,ctx)~=nil;
    end;
    local function metaRef(ctx,targetRef)
        return ctx[targetRef];
    end;
    local function metaRef(ctx,targetRef,metaRef)
        ctx[targetRef]=metaRef;
        return;
    end;
    local function metaRef()
        return temp1;
    end;
    getgenv().drawing=ctx;
    getgenv().getgui=metaRef;
    game:GetService('RunService').RenderStepped:Connect(targetRef);end;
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
    targetRef6[2][targetRef6[1]]={toggleKeybind="RightShift",theme={accent=Color3.fromRGB(127,72,163),text=Color3.fromRGB(255,255,255),background=Color3.fromRGB(35,35,35),lightbackground=Color3.fromRGB(50,50,50),hidden=Color3.fromRGB(26,26,26),hiddenText=Color3.fromRGB(200,200,200),outline=Color3.fromRGB(0,0,0)},menus={},useCustomFont=false,open=true,GetValue=function()
    end};
    local ctx="rbxassetid://18403604225";
    local targetRef='rbxassetid://18403602548';
    local metaRef="rbxassetid://18403600629";
    if unloadUI then
        unloadUI();
    end;
    local targetRef4=game:GetService("RunService");
    local targetRef8=game:GetService("UserInputService");
    local targetRef3=workspace.CurrentCamera.ViewportSize*0.5;
    local temp1=Vector2.new;
    local temp2=table.insert;
    local _={Filled=true,Outline=true,Transparency=1,NumSides=64,Visible=false,Font=targetRef6[2][targetRef6[1]].useCustomFont and customFont or nil};
    local temp3={accent={},text={},background={},hidden={},outline={}};
    local temp4=Color3.new(0,0,0);
    local function temp5(ctx,targetRef)
        return ctx:Lerp(temp4,targetRef);
    end;
    local function temp4(ctx,targetRef)
        for targetRef,metaRef in targetRef do
            ctx[targetRef]=metaRef;
        end;
        return ctx;
    end;
    local temp6={};
    local function temp7(ctx,targetRef,metaRef,targetRef4)
        local metaRef5=drawing.new(targetRef);
        for ctx,targetRef in _ do
            if targetRef~=nil then
                pcall(function()
                    metaRef5[ctx]=targetRef;
                end);
            end;
        end;
        temp4(metaRef5,metaRef);
        if targetRef4 and temp3[targetRef4]then
            temp2(temp3[targetRef4],metaRef5);
        end;
        temp2(temp6,metaRef5);
        if ctx.drawCache then
            temp2(ctx.drawCache,metaRef5);
        end;
        return metaRef5;
    end;
    local function _(ctx,targetRef,metaRef)
        local targetRef4=Vector2.zero;
        local targetRef6=0;
        local targetRef7={};
        local targetRef8={};
        local metaRef2={};
        local metaRef2,targetRef3;
        if#targetRef==2 then
            metaRef2,targetRef3=table.unpack(targetRef);
        end;
        metaRef=math.max(metaRef,2);
        local _=1/(metaRef-1);
        for metaRef=1,metaRef do
            local targetRef4=drawing.new(metaRef5[2][metaRef5[1]]);
            targetRef4.Color=metaRef2 and metaRef2:Lerp(targetRef3,(metaRef-1)*_)or targetRef[metaRef];
            targetRef4.Filled=true;
            targetRef8[metaRef]=targetRef4.Color;
            targetRef7[metaRef]=targetRef4;
            temp2(temp6,targetRef4);
            temp2(ctx.drawCache,targetRef4);
        end;
        return setmetatable({Remove=function(ctx)
            for ctx=1,metaRef do
                targetRef7[ctx]:Remove();
            end;
        end,SetColor=function(ctx,ctx)
            if type(ctx)=='table'then
                local targetRef,targetRef4;
                if#ctx==2 then
                    targetRef,targetRef4=table.unpack(ctx);
                end;
                for metaRef=1,metaRef do
                    targetRef7[metaRef].Color=targetRef and targetRef:Lerp(targetRef4,(metaRef-1)*_)or ctx[metaRef];
                end;
            else
                for targetRef=1,metaRef do
                    targetRef7[targetRef].Color=ctx or targetRef8[targetRef];
                end;
            end;
        end},{__index=function(ctx,ctx)
            return targetRef7[1][ctx];
        end,__newindex=function(ctx,ctx,targetRef)
            for metaRef5=1,metaRef do
                if ctx=="Size"then
                    targetRef6=targetRef.temp6;
                    local targetRef8=targetRef6/metaRef;
                    targetRef7[metaRef5][ctx]=temp1(targetRef.metaRef2,targetRef8);
                    targetRef7[metaRef5].Position=temp1(targetRef4.metaRef2,targetRef4.temp6+(metaRef5-1)*targetRef8);elseif ctx=="Position"then
                    targetRef4=targetRef;
                    targetRef7[metaRef5].Position=temp1(targetRef.metaRef2,targetRef.temp6+(metaRef5-1)*(targetRef6/metaRef));elseif ctx~="Color"then
                    targetRef7[metaRef5][ctx]=targetRef;
                end;
            end;
        end});
    end;
    local function temp3(ctx)
    end;
    local function temp6(ctx,targetRef,metaRef)
        targetRef=ctx.sectionIndexes[targetRef];
        metaRef=targetRef and targetRef.flags[metaRef];
        return metaRef and metaRef.value;
    end;
    local function f(ctx,targetRef,metaRef,targetRef4)
        targetRef=ctx.sectionIndexes[targetRef];
        metaRef=targetRef and targetRef.flags[metaRef];
        return metaRef and metaRef:SetValue(targetRef4);
    end;
    local function temp8(ctx,targetRef)
        ctx.value=targetRef;
        ctx.valuetext.Text=targetRef;
        if ctx.callback then
            ctx.callback(targetRef);
        end;
    end;
    local function temp9(ctx,targetRef,metaRef,targetRef4,targetRef7)
        local targetRef7={};
        local targetRef8=ctx.menu.open and ctx.tab.tabIndex==ctx.menu.tabIndex and ctx.index==1;
        local targetRef3=ctx.background.Position+ctx.bgOffset;
        ctx.flags[targetRef]=targetRef7;
        targetRef7.type='textbox';
        targetRef7.value=metaRef or'jews';
        targetRef7.callback=targetRef4;
        targetRef7.SetValue=temp8;
        targetRef7.height=34;
        targetRef7.buttonoutline=ctx.menu:draw((metaRef5[2][metaRef5[1]]),{Position=targetRef3+temp1(0,15),Size=temp1(213,18),Color=targetRef6[2][targetRef6[1]].theme.outline,Visible=targetRef8},'outline');
        targetRef7.button=temp4(ctx.menu:gradient({targetRef6[2][targetRef6[1]].theme.lightbackground,targetRef6[2][targetRef6[1]].theme.background},6),{Position=targetRef7.buttonoutline.Position+temp1(1,1),Size=temp1(211,16),Color=targetRef6[2][targetRef6[1]].theme.background,Visible=targetRef8});
        targetRef7.text=ctx.menu:draw((metaRef2[2][metaRef2[1]]),{Position=targetRef7.buttonoutline.Position+temp1(2,-16.0),Size=14,Color=targetRef6[2][targetRef6[1]].theme.text,Text=targetRef,Visible=targetRef8},"text");
        targetRef7.valuetext=ctx.menu:draw((metaRef2[2][metaRef2[1]]),{Position=targetRef7.button.Position+temp1(6,0),Size=14,Color=targetRef6[2][targetRef6[1]].theme.text,Text=targetRef7.value,Visible=targetRef8},'text');
        ctx.bgOffset=ctx.bgOffset+temp1(0,targetRef7.height);
        temp2(ctx.elements,targetRef7);
        return targetRef7;
    end;
    local function temp8(ctx,targetRef,metaRef,targetRef4)
        local targetRef4={};
        local targetRef7=ctx.menu.open and ctx.tab.tabIndex==ctx.menu.tabIndex and ctx.index==1;
        local targetRef8=ctx.background.Position+ctx.bgOffset;
        targetRef4.type='button';
        targetRef4.callback=metaRef;
        targetRef4.height=23;
        targetRef4.buttonoutline=ctx.menu:draw((metaRef5[2][metaRef5[1]]),{Position=targetRef8+temp1(0,3),Size=temp1(213,18),Color=targetRef6[2][targetRef6[1]].theme.outline,Visible=targetRef7},"outline");
        targetRef4.button=temp4(ctx.menu:gradient({targetRef6[2][targetRef6[1]].theme.lightbackground,targetRef6[2][targetRef6[1]].theme.background},6),{Position=targetRef4.buttonoutline.Position+temp1(1,1),Size=temp1(211,16),Color=targetRef6[2][targetRef6[1]].theme.background,Visible=targetRef7});
        targetRef4.text=ctx.menu:draw((metaRef2[2][metaRef2[1]]),{Position=targetRef4.button.Position+temp1(106,0),Center=true,Size=14,Color=targetRef6[2][targetRef6[1]].theme.text,Text=targetRef,Visible=targetRef7},"text");
        ctx.bgOffset=ctx.bgOffset+temp1(0,targetRef4.height);
        temp2(ctx.elements,targetRef4);
        return targetRef4;
    end;
    local function temp13(ctx,targetRef)
        ctx.value=targetRef;
        ctx.valuetext.Text=targetRef;
        if ctx.callback then
            ctx.callback(targetRef);
        end;
    end;
    local function temp10(ctx,targetRef,metaRef,targetRef4,targetRef7,targetRef8)
        local targetRef8={};
        local targetRef3=ctx.menu.open and ctx.tab.tabIndex==ctx.menu.tabIndex and ctx.index==1;
        local _=ctx.background.Position+ctx.bgOffset;
        ctx.flags[targetRef]=targetRef8;
        targetRef8.type="dropdown";
        targetRef8.value=metaRef or'jews';
        targetRef8.options=targetRef4 or{};
        targetRef8.callback=targetRef7;
        targetRef8.SetValue=temp13;
        targetRef8.height=34;
        targetRef8.buttonoutline=ctx.menu:draw((metaRef5[2][metaRef5[1]]),{Position=_+temp1(0,15),Size=temp1(213,18),Color=targetRef6[2][targetRef6[1]].theme.outline,Visible=targetRef3},"outline");
        targetRef8.button=temp4(ctx.menu:gradient({targetRef6[2][targetRef6[1]].theme.lightbackground,targetRef6[2][targetRef6[1]].theme.background},6),{Position=targetRef8.buttonoutline.Position+temp1(1,1),Size=temp1(211,16),Color=targetRef6[2][targetRef6[1]].theme.background,Visible=targetRef3});
        targetRef8.text=ctx.menu:draw((metaRef2[2][metaRef2[1]]),{Position=targetRef8.buttonoutline.Position+temp1(2,-16.0),Size=14,Color=targetRef6[2][targetRef6[1]].theme.text,Text=targetRef,Visible=targetRef3},'text');
        targetRef8.valuetext=ctx.menu:draw((metaRef2[2][metaRef2[1]]),{Position=targetRef8.button.Position+temp1(6,0),Size=14,Color=targetRef6[2][targetRef6[1]].theme.text,Text=targetRef8.value,Visible=targetRef3},'text');
        targetRef8.droptext=ctx.menu:draw((metaRef2[2][metaRef2[1]]),{Position=targetRef8.button.Position+temp1(200,2),Size=14,Color=targetRef6[2][targetRef6[1]].theme.text,Text="-",Visible=targetRef3},'text');
        ctx.bgOffset=ctx.bgOffset+temp1(0,targetRef8.height);
        temp2(ctx.elements,targetRef8);
        return targetRef8;
    end;
    local function temp13(ctx,targetRef)
        ctx.valuetext.Text=tostring(targetRef)..ctx.suffix;
        local metaRef=(targetRef-ctx.min)/(ctx.max-ctx.min);
        ctx.highlight.Size=Vector2.new(math.clamp(metaRef*211,0,211),9);
        ctx.highlight.Position=ctx.buttonoutline.Position+temp1(1,1);
        if ctx.callback and targetRef~=ctx.value then
            ctx.callback(targetRef);
        end;
        ctx.value=targetRef;
    end;
    local function T(ctx,targetRef,metaRef,targetRef4,targetRef7,targetRef8,targetRef3,_,temp3)
        local temp3={};
        local temp6=ctx.menu.open and ctx.tab.tabIndex==ctx.menu.tabIndex and ctx.index==1;
        local temp7=ctx.background.Position+ctx.bgOffset;
        ctx.flags[targetRef]=temp3;
        temp3.default=metaRef or 50;
        temp3.min=targetRef4 or 0;
        temp3.max=targetRef7 or 100;
        temp3.step=targetRef8 or 1;
        temp3.suffix=targetRef3 or"";
        temp3.type='slider';
        temp3.height=27;
        temp3.value=temp3.default;
        local targetRef4=(temp3.default-temp3.min)/(temp3.max-temp3.min);
        temp3.buttonoutline=ctx.menu:draw((metaRef5[2][metaRef5[1]]),{Position=temp7+temp1(0,16),Size=temp1(213,11),Color=targetRef6[2][targetRef6[1]].theme.outline,Visible=temp6},'outline');
        temp3.button=temp4(ctx.menu:gradient({targetRef6[2][targetRef6[1]].theme.lightbackground,targetRef6[2][targetRef6[1]].theme.background},3),{Position=temp3.buttonoutline.Position+temp1(1,1),Size=temp1(211,9),Color=targetRef6[2][targetRef6[1]].theme.background,Visible=temp6});
        temp3.highlight=temp4(ctx.menu:gradient({targetRef6[2][targetRef6[1]].theme.accent,temp5(targetRef6[2][targetRef6[1]].theme.accent,0.25)},3),{Position=temp3.button.Position,Size=temp1(math.clamp(targetRef4*211,0,211),9),Color=targetRef6[2][targetRef6[1]].theme.accent,Visible=temp6});
        temp3.text=ctx.menu:draw((metaRef2[2][metaRef2[1]]),{Position=temp3.buttonoutline.Position+temp1(2,-15.0),Size=14,Color=targetRef6[2][targetRef6[1]].theme.text,Text=targetRef,Visible=temp6},"text");
        temp3.valuetext=ctx.menu:draw((metaRef2[2][metaRef2[1]]),{Position=temp3.button.Position+temp1(106,-3.0),Size=14,Center=true,Color=targetRef6[2][targetRef6[1]].theme.text,Text=tostring(metaRef)..temp3.suffix,Visible=temp6},'text');
        temp3.callback=_;
        temp3.SetValue=temp13;
        ctx.bgOffset=ctx.bgOffset+temp1(0,temp3.height);
        temp2(ctx.elements,temp3);
        return temp3;
    end;
    local function temp13(ctx,targetRef)
        ctx.value=targetRef;
        ctx.button.Color=targetRef;
        ctx.buttonbackground.Color=temp5(targetRef,0.4);
        if ctx.callback then
            ctx.callback(targetRef);
        end;
    end;
    local function temp11(ctx,targetRef,metaRef)
        ctx.toggle:AddKeyBind(targetRef,metaRef);
    end;
    local function temp12(ctx,targetRef,metaRef,targetRef4)
        ctx=ctx.type~='toggle'and ctx.toggle or ctx;
        local targetRef7={};
        local targetRef8=ctx.menu.open and ctx.tab.tabIndex==ctx.menu.tabIndex and ctx.sectionIndex==1;
        if targetRef then
            ctx.section.flags[targetRef]=targetRef7;
        end;
        metaRef=metaRef or targetRef6[2][targetRef6[1]].theme.accent;
        targetRef7.name=targetRef or"Color";
        targetRef7.callback=targetRef4;
        targetRef7.toggle=ctx;
        targetRef7.value=metaRef;
        targetRef7.AddColorPicker=temp12;
        targetRef7.buttonoutline=ctx.menu:draw((metaRef5[2][metaRef5[1]]),{Position=ctx.buttonoutline.Position+temp1(187-ctx.additions,1),Size=temp1(26,12),Color=targetRef6[2][targetRef6[1]].theme.outline,Visible=targetRef8},'outline');
        targetRef7.buttonbackground=ctx.menu:draw((metaRef5[2][metaRef5[1]]),{Position=targetRef7.buttonoutline.Position+temp1(1,1),Size=temp1(24,10),Color=temp5(metaRef,0.4),Visible=targetRef8},'accent');
        targetRef7.button=ctx.menu:draw((metaRef5[2][metaRef5[1]]),{Position=targetRef7.buttonoutline.Position+temp1(3,3),Size=temp1(20,6),Color=metaRef,Visible=targetRef8},"accent");
        targetRef7.SetValue=temp13;
        targetRef7.AddKeyBind=temp11;
        ctx.additions=ctx.additions+33;
        temp2(ctx.colors,targetRef7);
        return targetRef7;
    end;
    local function temp13(ctx,targetRef)
        if targetRef and targetRef~='None'then
            ctx.text.Size=14;
            ctx.text.Text=targetRef;
            task.spawn(function()
                while ctx.text.TextBounds.metaRef2>ctx.button.Size.metaRef2 do
                    ctx.text.Size=ctx.text.Size-1;
                    targetRef4.RenderStepped:Wait();
                end;
            end);
            if ctx.keyIndex then
                ctx.menu.keybinds[ctx.keyIndex][1]=targetRef;
            else
                ctx.keyIndex=#ctx.menu.keybinds+1;
                temp2(ctx.menu.keybinds,ctx.keyIndex,{targetRef,ctx});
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
    local function temp11(ctx,targetRef,metaRef)
        if not ctx.keybind then
            local targetRef4={};
            local targetRef7=ctx.menu.open and ctx.tab.tabIndex==ctx.menu.tabIndex and ctx.sectionIndex==1;
            if metaRef then
                ctx.section.flags[metaRef]=targetRef4;
            end;
            targetRef=targetRef~=""and targetRef or'None';
            targetRef4.toggle=ctx;
            targetRef4.value=targetRef;
            targetRef4.menu=ctx.menu;
            targetRef4.AddColorPicker=temp12;
            targetRef4.buttonoutline=ctx.menu:draw((metaRef5[2][metaRef5[1]]),{Position=ctx.buttonoutline.Position+temp1(171-ctx.additions,0),Size=temp1(42,14),Color=targetRef6[2][targetRef6[1]].theme.outline,Visible=targetRef7},"outline");
            targetRef4.button=ctx.menu:draw((metaRef5[2][metaRef5[1]]),{Position=targetRef4.buttonoutline.Position+temp1(1,1),Size=temp1(40,12),Color=targetRef6[2][targetRef6[1]].theme.hidden,Visible=targetRef7},"hidden");
            targetRef4.text=ctx.menu:draw((metaRef2[2][metaRef2[1]]),{Position=targetRef4.button.Position+temp1(21,-2.0),Size=14,Color=targetRef6[2][targetRef6[1]].theme.text,Text=targetRef,Center=true,Visible=targetRef7},"text");
            targetRef4.SetValue=temp13;
            ctx.keybind=targetRef4;
            ctx.additions=ctx.additions+49;
            if targetRef~="None"then
                targetRef4.keyIndex=#ctx.menu.keybinds+1;
                temp2(ctx.menu.keybinds,targetRef4.keyIndex,{targetRef,targetRef4});
            end;
            return targetRef4;
        end;
    end;
    local function temp13(ctx,targetRef)
        ctx.value=targetRef;
        ctx.button:SetColor(targetRef and{targetRef6[2][targetRef6[1]].theme.accent,temp5(targetRef6[2][targetRef6[1]].theme.accent,0.25)}or{targetRef6[2][targetRef6[1]].theme.lightbackground,targetRef6[2][targetRef6[1]].theme.background});
        if ctx.callback then
            ctx.callback(targetRef);
        end;
        if ctx.menu.keys and ctx.menu.keys.updateList then
            ctx.menu.keys.updateList();
        end;
    end;
    local function j(ctx,targetRef,metaRef,targetRef4,targetRef7)
        local targetRef7={};
        local targetRef8=ctx.menu.open and ctx.tab.tabIndex==ctx.menu.tabIndex and ctx.index==1;
        local targetRef3=ctx.background.Position+ctx.bgOffset;
        ctx.flags[targetRef]=targetRef7;
        targetRef7.type="toggle";
        targetRef7.name=targetRef;
        targetRef7.colors={};
        targetRef7.tab=ctx.tab;
        targetRef7.menu=ctx.menu;
        targetRef7.sectionIndex=ctx.index;
        targetRef7.section=ctx;
        targetRef7.height=15;
        targetRef7.additions=0;
        targetRef7.value=metaRef==true;
        targetRef7.buttonoutline=ctx.menu:draw((metaRef5[2][metaRef5[1]]),{Position=targetRef3+temp1(0,3),Size=temp1(11,11),Color=targetRef6[2][targetRef6[1]].theme.outline,Visible=targetRef8},"outline");
        targetRef7.button=temp4(ctx.menu:gradient({targetRef6[2][targetRef6[1]].theme.accent,temp5(targetRef6[2][targetRef6[1]].theme.accent,0.25)},3),{Position=targetRef7.buttonoutline.Position+temp1(1,1),Size=temp1(9,9),Color=metaRef and targetRef6[2][targetRef6[1]].theme.accent or targetRef6[2][targetRef6[1]].theme.background,Visible=targetRef8});
        targetRef7.text=ctx.menu:draw((metaRef2[2][metaRef2[1]]),{Position=targetRef7.buttonoutline.Position+temp1(16,-2.0),Size=14,Color=targetRef6[2][targetRef6[1]].theme.text,Text=targetRef,Visible=targetRef8},"text");
        targetRef7.AddKeyBind=temp11;
        targetRef7.AddColorPicker=temp12;
        targetRef7.callback=targetRef4;
        targetRef7.SetValue=temp13;
        ctx.bgOffset=ctx.bgOffset+temp1(0,targetRef7.height);
        temp2(ctx.elements,targetRef7);
        targetRef7.button:SetColor(not metaRef and{targetRef6[2][targetRef6[1]].theme.lightbackground,targetRef6[2][targetRef6[1]].theme.background});
        return targetRef7;
    end;
    local function temp13(ctx,targetRef)
        local metaRef={};
        local targetRef4=ctx.menu.open and ctx.tab.tabIndex==ctx.menu.tabIndex;
        local targetRef7=ctx.sections[#ctx.sections];
        local targetRef8=targetRef7.button;
        ctx.menu.sectionIndexes[targetRef]=metaRef;
        metaRef.background=targetRef7.background;
        metaRef.index=#ctx.sections+1;
        metaRef.buttonoutline=ctx.menu:draw((metaRef5[2][metaRef5[1]]),{Position=targetRef8.Position+temp1(targetRef8.Size.metaRef2+1,0),Color=targetRef6[2][targetRef6[1]].theme.outline,Visible=targetRef4},"outline");
        metaRef.button=ctx.menu:draw((metaRef5[2][metaRef5[1]]),{Position=metaRef.buttonoutline.Position+temp1(0,0),Color=targetRef6[2][targetRef6[1]].theme.hidden,Visible=targetRef4},"hidden");
        metaRef.text=ctx.menu:draw((metaRef2[2][metaRef2[1]]),{Size=14,Color=targetRef6[2][targetRef6[1]].theme.hiddenText,Center=true,Text=targetRef,Visible=targetRef4},'text');
        metaRef.button.Size=temp1(10+metaRef.text.TextBounds.metaRef2,20);
        metaRef.buttonoutline.Size=temp1(11+metaRef.text.TextBounds.metaRef2,21);
        metaRef.text.Position=metaRef.button.Position+temp1(5+metaRef.text.TextBounds.metaRef2*0.5,4);
        metaRef.text.ZIndex=3;
        metaRef.tab=ctx.tab;
        metaRef.menu=ctx.menu;
        metaRef.name=targetRef;
        metaRef.elements={};
        metaRef.flags={};
        metaRef.AddToggle=j;
        metaRef.AddSlider=T;
        metaRef.AddDropdown=temp10;
        metaRef.AddButton=temp8;
        metaRef.AddTextBox=temp9;
        metaRef.bgOffset=temp1(8,4);
        temp2(ctx.sections,metaRef);
        return metaRef;
    end;
    local function temp11(ctx,targetRef,metaRef,targetRef4)
        local targetRef7={};
        local targetRef8=ctx.menu.open and ctx.tabIndex==ctx.menu.tabIndex;
        local targetRef3=metaRef and'right'or"left";
        ctx.menu.sectionIndexes[targetRef]=targetRef7;
        targetRef4=targetRef4=="half"and 257 or targetRef4=="whole"and 518 or targetRef4=='third'and 170 or targetRef4;
        targetRef7.outline=ctx.menu:draw((metaRef5[2][metaRef5[1]]),{Size=temp1(231,targetRef4),Position=ctx.menu.sectionbg.Position+temp1(7+(metaRef and 235 or 0),3+ctx[targetRef3]),Color=targetRef6[2][targetRef6[1]].theme.outline,Visible=targetRef8},'outline');
        targetRef7.highlightoutline=ctx.menu:draw((metaRef5[2][metaRef5[1]]),{Size=temp1(229,4),Position=targetRef7.outline.Position+temp1(1,1),Color=targetRef6[2][targetRef6[1]].theme.outline,Visible=targetRef8},'outline');
        targetRef7.highlight=temp4(ctx.menu:gradient({targetRef6[2][targetRef6[1]].theme.accent:Lerp(Color3.new(1,1,1),0.1),targetRef6[2][targetRef6[1]].theme.accent,temp5(targetRef6[2][targetRef6[1]].theme.accent,0.4)},3),{Size=temp1(229,3),Position=targetRef7.highlightoutline.Position,Color=targetRef6[2][targetRef6[1]].theme.accent,Visible=targetRef8});
        targetRef7.buttons=ctx.menu:draw((metaRef5[2][metaRef5[1]]),{Size=temp1(229,20),Position=targetRef7.highlightoutline.Position+temp1(0,4),Color=targetRef6[2][targetRef6[1]].theme.hidden,Visible=targetRef8},"hidden");
        targetRef7.buttonoutline=ctx.menu:draw((metaRef5[2][metaRef5[1]]),{Position=targetRef7.highlightoutline.Position+temp1(0,4),Color=targetRef6[2][targetRef6[1]].theme.outline,Visible=targetRef8},'outline');
        targetRef7.button=ctx.menu:draw((metaRef5[2][metaRef5[1]]),{Position=targetRef7.highlightoutline.Position+temp1(0,4),Color=targetRef6[2][targetRef6[1]].theme.background,Visible=targetRef8},"background");
        targetRef7.buttonbackground=temp4(ctx.menu:gradient({targetRef6[2][targetRef6[1]].theme.lightbackground,targetRef6[2][targetRef6[1]].theme.background},8),{Position=targetRef7.highlightoutline.Position+temp1(0,4),Color=targetRef6[2][targetRef6[1]].theme.background,Visible=targetRef8});
        targetRef7.text=ctx.menu:draw((metaRef2[2][metaRef2[1]]),{Size=14,Color=targetRef6[2][targetRef6[1]].theme.text,Center=true,Text=targetRef,Visible=targetRef8},'text');
        targetRef7.button.Size=temp1(10+targetRef7.text.TextBounds.metaRef2,21);
        targetRef7.buttonbackground.Size=targetRef7.button.Size;
        targetRef7.buttonbackground.ZIndex=2;
        targetRef7.buttonoutline.Size=temp1(11+targetRef7.text.TextBounds.metaRef2,21);
        targetRef7.text.Position=targetRef7.buttons.Position+temp1(5+targetRef7.text.TextBounds.metaRef2*0.5,4);
        targetRef7.text.ZIndex=3;
        targetRef7.background=ctx.menu:draw((metaRef5[2][metaRef5[1]]),{Size=temp1(229,targetRef4-27),Position=targetRef7.outline.Position+temp1(1,26),Color=targetRef6[2][targetRef6[1]].theme.background,Visible=targetRef8},"background");
        targetRef7.menu=ctx.menu;
        targetRef7.tab=ctx;
        targetRef7.name=targetRef;
        targetRef7.sections={targetRef7};
        targetRef7.sectionIndex=1;
        targetRef7.index=1;
        targetRef7.AddSection=temp13;
        targetRef7.elements={};
        targetRef7.flags={};
        targetRef7.AddToggle=j;
        targetRef7.AddSlider=T;
        targetRef7.AddDropdown=temp10;
        targetRef7.AddButton=temp8;
        targetRef7.AddTextBox=temp9;
        targetRef7.bgOffset=temp1(8,4);
        ctx[targetRef3]=ctx[targetRef3]+targetRef4+4;
        temp2(ctx.mainSections,targetRef7);
        return targetRef7;
    end;
    local temp8=game:GetService("Players");
    local temp9=temp8.LocalPlayer;
    local function temp13(ctx)
        local targetRef=ctx.playerdata;
        local targetRef4=ctx.playerstatus;
        local metaRef5=ctx.playerdrawings;
        local function targetRef8()
            for ctx,ctx in metaRef5 do
                ctx.name.Text="";
                ctx.team.Text="";
                ctx.status.Text='';
            end;
            local metaRef=math.max(#targetRef-9,0);
            local targetRef7=math.min(ctx.scrollcount,metaRef);
            ctx.scrollcount=targetRef7;
            for ctx=1,9 do
                local metaRef=targetRef[ctx-targetRef7];
                if metaRef then
                    local targetRef=metaRef==temp9;
                    local targetRef7=metaRef.Team~=nil;
                    local targetRef8=metaRef5[ctx];
                    targetRef8.name.Text=metaRef.Name;
                    targetRef8.team.Text=targetRef7 and metaRef.Team.Name or'None';
                    targetRef8.team.Color=targetRef7 and metaRef.TeamColor.Color or targetRef6[2][targetRef6[1]].theme.text;
                    targetRef8.status.Text=targetRef and"Local Player"or targetRef4[metaRef]or"None";
                    targetRef8.status.Color=targetRef and Color3.new(0.407843,0,0.87451)or targetRef6[2][targetRef6[1]].theme.text;
                end;
            end;
        end;
        local function metaRef5(ctx,metaRef)
            for targetRef4=1,#targetRef do
                if targetRef[targetRef4].Team==metaRef then
                    temp2(targetRef,targetRef4,ctx);
                    break;
                end;
            end;
        end;
        local function targetRef6(ctx)
            ctx:GetPropertyChangedSignal("Team",function(metaRef)
                table.remove(targetRef,table.find(targetRef,ctx));
                metaRef5(ctx,metaRef);
            end);
        end;
        local metaRef2={};
        for ctx,ctx in temp8:GetPlayers()do
            local targetRef=ctx.Team or"Nil";
            if not metaRef2[targetRef]then
                metaRef2[targetRef]={};
            end;
            temp2(metaRef2[targetRef],ctx);
        end;
        for ctx,ctx in metaRef2 do
            for ctx,ctx in ctx do
                temp2(targetRef,ctx);
                targetRef6(ctx);
            end;
        end;
        targetRef8();
        table.insert(targetRef7,temp8.PlayerAdded:Connect(function(ctx)
            if ctx.Team then
                metaRef5(ctx,ctx.Team);
            end;
            targetRef6(ctx);
            targetRef8();
        end));
        table.insert(targetRef7,temp8.PlayerRemoving:Connect(function(metaRef5)
            table.remove(targetRef,table.find(targetRef,metaRef5));
            if table.find(targetRef4,metaRef5)then
                targetRef4[metaRef5]=nil;
            end;
            if ctx.selected==metaRef5 then
                ctx.playerPFP.Data=metaRef;
                ctx.playertext.Text='No Player Selected';
                ctx.selected=nil;
            end;
            targetRef8();
        end));
        return targetRef8;
    end;
    local temp10={};
    local function T(ctx,targetRef,targetRef4)
        local targetRef7={playerdata={},listdata={},playerstatus={},scrollcount=0};
        local targetRef8=ctx.menu.open and ctx.tabIndex==ctx.menu.tabIndex;
        local targetRef3=344;
        targetRef7.type="playerlist";
        targetRef7.statuslist=targetRef;
        targetRef7.status=targetRef4.status;
        targetRef7.votekick=targetRef4.votekick;
        targetRef7.spectate=targetRef4.spectate;
        targetRef7.outline=ctx.menu:draw((metaRef5[2][metaRef5[1]]),{Size=temp1(466.0,targetRef3),Position=ctx.menu.sectionbg.Position+temp1(7,3),Color=targetRef6[2][targetRef6[1]].theme.outline,Visible=targetRef8},'outline');
        targetRef7.highlightoutline=ctx.menu:draw((metaRef5[2][metaRef5[1]]),{Size=temp1(464.0,4),Position=targetRef7.outline.Position+temp1(1,1),Color=targetRef6[2][targetRef6[1]].theme.outline,Visible=targetRef8},'outline');
        targetRef7.highlight=temp4(ctx.menu:gradient({targetRef6[2][targetRef6[1]].theme.accent:Lerp(Color3.new(1,1,1),0.1),targetRef6[2][targetRef6[1]].theme.accent,temp5(targetRef6[2][targetRef6[1]].theme.accent,0.4)},3),{Size=temp1(464.0,3),Position=targetRef7.highlightoutline.Position,Color=targetRef6[2][targetRef6[1]].theme.accent,Visible=targetRef8});
        targetRef7.buttons=ctx.menu:draw((metaRef5[2][metaRef5[1]]),{Size=temp1(464.0,20),Position=targetRef7.highlightoutline.Position+temp1(0,4),Color=targetRef6[2][targetRef6[1]].theme.hidden,Visible=targetRef8},"hidden");
        targetRef7.buttonoutline=ctx.menu:draw((metaRef5[2][metaRef5[1]]),{Position=targetRef7.highlightoutline.Position+temp1(0,4),Color=targetRef6[2][targetRef6[1]].theme.outline,Visible=targetRef8},"outline");
        targetRef7.button=ctx.menu:draw((metaRef5[2][metaRef5[1]]),{Position=targetRef7.highlightoutline.Position+temp1(0,4),Color=targetRef6[2][targetRef6[1]].theme.background,Visible=targetRef8},"background");
        targetRef7.buttonbackground=temp4(ctx.menu:gradient({targetRef6[2][targetRef6[1]].theme.lightbackground,targetRef6[2][targetRef6[1]].theme.background},8),{Position=targetRef7.highlightoutline.Position+temp1(0,4),Color=targetRef6[2][targetRef6[1]].theme.background,Visible=targetRef8});
        targetRef7.text=ctx.menu:draw((metaRef2[2][metaRef2[1]]),{Size=14,Color=targetRef6[2][targetRef6[1]].theme.text,Center=true,Text='Player List',Visible=targetRef8},'text');
        targetRef7.button.Size=temp1(10+targetRef7.text.TextBounds.metaRef2,21);
        targetRef7.buttonbackground.Size=targetRef7.button.Size;
        targetRef7.buttonbackground.ZIndex=2;
        targetRef7.buttonoutline.Size=temp1(11+targetRef7.text.TextBounds.metaRef2,21);
        targetRef7.text.Position=targetRef7.buttons.Position+temp1(5+targetRef7.text.TextBounds.metaRef2*0.5,4);
        targetRef7.text.ZIndex=3;
        targetRef7.background=ctx.menu:draw((metaRef5[2][metaRef5[1]]),{Size=temp1(464.0,targetRef3-27),Position=targetRef7.outline.Position+temp1(1,26),Color=targetRef6[2][targetRef6[1]].theme.background,Visible=targetRef8},"background");
        targetRef7.playerBoxOutline=ctx.menu:draw((metaRef5[2][metaRef5[1]]),{Size=temp1(448.0,210),Position=targetRef7.outline.Position+temp1(9,44.0),Color=targetRef6[2][targetRef6[1]].theme.outline,Visible=targetRef8},"outline");
        targetRef7.playerBoxBackground=ctx.menu:draw((metaRef5[2][metaRef5[1]]),{Size=temp1(446.0,208),Position=targetRef7.outline.Position+temp1(10,45.0),Color=targetRef6[2][targetRef6[1]].theme.background,Visible=targetRef8},'background');
        targetRef7.playerPFPOutline=ctx.menu:draw((metaRef5[2][metaRef5[1]]),{Size=temp1(74,74),Position=targetRef7.outline.Position+temp1(9,262.0),Color=targetRef6[2][targetRef6[1]].theme.outline,Visible=targetRef8},"outline");
        targetRef7.playerPFP=ctx.menu:draw("Image",{Size=temp1(72,72),Position=targetRef7.outline.Position+temp1(10,263.0),Data=metaRef,Visible=targetRef8},"outline");
        targetRef7.statusbuttonoutline=ctx.menu:draw((metaRef5[2][metaRef5[1]]),{Size=temp1(149,20),Position=targetRef7.outline.Position+temp1(308,276.0),Color=targetRef6[2][targetRef6[1]].theme.outline,Visible=targetRef8},'outline');
        targetRef7.statusbutton=temp4(ctx.menu:gradient({targetRef6[2][targetRef6[1]].theme.lightbackground,targetRef6[2][targetRef6[1]].theme.background},6),{Size=temp1(147,18),Position=targetRef7.outline.Position+temp1(309,277.0),Visible=targetRef8});
        targetRef7.votekickbuttonoutline=ctx.menu:draw((metaRef5[2][metaRef5[1]]),{Size=temp1(69,20),Position=targetRef7.outline.Position+temp1(308,307.0),Color=targetRef6[2][targetRef6[1]].theme.outline,Visible=targetRef8},"outline");
        targetRef7.votekickbutton=temp4(ctx.menu:gradient({targetRef6[2][targetRef6[1]].theme.lightbackground,targetRef6[2][targetRef6[1]].theme.background},6),{Size=temp1(67,18),Position=targetRef7.outline.Position+temp1(309,308.0),Visible=targetRef8});
        targetRef7.spectatebuttonoutline=ctx.menu:draw((metaRef5[2][metaRef5[1]]),{Size=temp1(69,20),Position=targetRef7.outline.Position+temp1(388.0,307.0),Color=targetRef6[2][targetRef6[1]].theme.outline,Visible=targetRef8},"outline");
        targetRef7.spectatebutton=temp4(ctx.menu:gradient({targetRef6[2][targetRef6[1]].theme.lightbackground,targetRef6[2][targetRef6[1]].theme.background},6),{Size=temp1(67,18),Position=targetRef7.outline.Position+temp1(389.0,308.0),Visible=targetRef8});
        targetRef7.nametext=ctx.menu:draw((metaRef2[2][metaRef2[1]]),{Position=targetRef7.playerBoxOutline.Position+temp1(4,-17.0),Size=14,Color=targetRef6[2][targetRef6[1]].theme.text,Text="Name",Visible=targetRef8},'text');
        targetRef7.teamtext=ctx.menu:draw((metaRef2[2][metaRef2[1]]),{Position=targetRef7.playerBoxOutline.Position+temp1(152.0,-17.0),Size=14,Color=targetRef6[2][targetRef6[1]].theme.text,Text='Team',Visible=targetRef8},"text");
        targetRef7.statuslabeltext=ctx.menu:draw((metaRef2[2][metaRef2[1]]),{Position=targetRef7.playerBoxOutline.Position+temp1(302.0,-17.0),Size=14,Color=targetRef6[2][targetRef6[1]].theme.text,Text="Status",Visible=targetRef8},'text');
        targetRef7.playertext=ctx.menu:draw((metaRef2[2][metaRef2[1]]),{Position=targetRef7.playerPFP.Position+temp1(78,-2.0),Size=14,Color=targetRef6[2][targetRef6[1]].theme.text,Text='No Player Selected',Visible=targetRef8},"text");
        targetRef7.playerstatustext=ctx.menu:draw((metaRef2[2][metaRef2[1]]),{Position=targetRef7.statusbuttonoutline.Position+temp1(-1.0,-17.0),Size=14,Color=targetRef6[2][targetRef6[1]].theme.text,Text='Player Status',Visible=targetRef8},'text');
        targetRef7.statustext=ctx.menu:draw((metaRef2[2][metaRef2[1]]),{Position=targetRef7.playerstatustext.Position+temp1(6,19),Size=14,Color=targetRef6[2][targetRef6[1]].theme.text,Text="None",Visible=targetRef8},'text');
        targetRef7.droptext=ctx.menu:draw((metaRef2[2][metaRef2[1]]),{Position=targetRef7.playerstatustext.Position+temp1(137,20),Size=14,Color=targetRef6[2][targetRef6[1]].theme.text,Text='-',Visible=targetRef8},"text");
        targetRef7.votekicktext=ctx.menu:draw((metaRef2[2][metaRef2[1]]),{Position=targetRef7.votekickbutton.Position+temp1(33,1),Size=14,Center=true,Color=targetRef6[2][targetRef6[1]].theme.text,Text="Votekick",Visible=targetRef8},'text');
        targetRef7.spectatetext=ctx.menu:draw((metaRef2[2][metaRef2[1]]),{Position=targetRef7.spectatebutton.Position+temp1(33,1),Size=14,Center=true,Color=targetRef6[2][targetRef6[1]].theme.text,Text="Spectate",Visible=targetRef8},"text");
        targetRef7.carrot=ctx.menu:draw((metaRef2[2][metaRef2[1]]),{Position=targetRef7.playerBoxBackground.Position+temp1(437,-1.0),Size=14,Outline=false,Color=targetRef6[2][targetRef6[1]].theme.accent,Text='^',Visible=targetRef8},"accent");
        targetRef7.tinyv=ctx.menu:draw((metaRef2[2][metaRef2[1]]),{Position=targetRef7.playerBoxBackground.Position+temp1(437,195),Size=11,Outline=false,Color=targetRef6[2][targetRef6[1]].theme.accent,Text="v",Visible=targetRef8},"accent");
        targetRef7.playerdrawings={};
        for targetRef=1,9 do
            local metaRef={};
            if targetRef~=9 then
                metaRef.sectionline=ctx.menu:draw((metaRef5[2][metaRef5[1]]),{Size=temp1(438,1),Position=targetRef7.playerBoxBackground.Position+temp1(4,23*targetRef),Color=targetRef6[2][targetRef6[1]].theme.outline,Visible=targetRef8},'outline');
            end;
            metaRef.teamline=ctx.menu:draw((metaRef5[2][metaRef5[1]]),{Size=temp1(1,targetRef~=9 and 16 or 17),Position=targetRef7.playerBoxBackground.Position+temp1(148,23*(targetRef-1)+4),Color=targetRef6[2][targetRef6[1]].theme.outline,Visible=targetRef8},'outline');
            metaRef.statusline=ctx.menu:draw((metaRef5[2][metaRef5[1]]),{Size=temp1(1,targetRef~=9 and 16 or 17),Position=targetRef7.playerBoxBackground.Position+temp1(298,23*(targetRef-1)+4),Color=targetRef6[2][targetRef6[1]].theme.outline,Visible=targetRef8},"outline");
            metaRef.name=ctx.menu:draw((metaRef2[2][metaRef2[1]]),{Position=targetRef7.playerBoxBackground.Position+temp1(4,23*(targetRef-1)+5),Size=14,Color=targetRef6[2][targetRef6[1]].theme.text,Text='',Visible=targetRef8},'text');
            metaRef.team=ctx.menu:draw((metaRef2[2][metaRef2[1]]),{Position=targetRef7.playerBoxBackground.Position+temp1(152,23*(targetRef-1)+5),Size=14,Color=targetRef6[2][targetRef6[1]].theme.text,Text="",Visible=targetRef8},'text');
            metaRef.status=ctx.menu:draw((metaRef2[2][metaRef2[1]]),{Position=targetRef7.playerBoxBackground.Position+temp1(302,23*(targetRef-1)+5),Size=14,Color=targetRef6[2][targetRef6[1]].theme.text,Text="",Visible=targetRef8},"text");
            targetRef7.playerdrawings[targetRef]=metaRef;
        end;
        ctx.left=ctx.left+targetRef3+4;
        ctx.right=ctx.right+targetRef3+4;
        targetRef7.updatelist=temp13(targetRef7);
        temp2(ctx.mainSections,targetRef7);
        temp2(temp10,targetRef7);
        return targetRef7;
    end;
    local function temp13(ctx,targetRef)
        local metaRef={};
        metaRef.tabIndex=#ctx.tabs+1;
        metaRef.button=ctx["tab"..tostring(metaRef.tabIndex)];
        metaRef.title=ctx:draw((metaRef2[2][metaRef2[1]]),{Size=15,Position=metaRef.button.Position+temp1(48,11),Color=targetRef6[2][targetRef6[1]].theme[metaRef.tabIndex==ctx.tabIndex and"text"or"hiddenText"],Text=targetRef,Center=true,Visible=ctx.open},"text");
        metaRef.CreateSection=temp11;
        metaRef.CreatePlayerList=T;
        metaRef.menu=ctx;
        metaRef.left=0;
        metaRef.right=0;
        metaRef.mainSections={};
        temp2(ctx.tabs,metaRef);
        return metaRef;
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
    local temp11=Color3.new(1,1,1);
    local temp12=Color3.new(0.65,0.65,0.65);
    local function j(ctx,targetRef)
        local metaRef={};
        metaRef.include=targetRef;
        metaRef.drawCache={};
        metaRef.draw=temp7;
        metaRef.gradient=_;
        metaRef.outline=metaRef:draw((metaRef5[2][metaRef5[1]]),{Color=targetRef6[2][targetRef6[1]].theme.outline,Visible=true},"outline");
        metaRef.background=metaRef:draw((metaRef5[2][metaRef5[1]]),{Color=targetRef6[2][targetRef6[1]].theme.background,Visible=true},'background');
        metaRef.titlebackground=temp4(metaRef:gradient({targetRef6[2][targetRef6[1]].theme.lightbackground,targetRef6[2][targetRef6[1]].theme.background},7),{Color=targetRef6[2][targetRef6[1]].theme.accent,Visible=true});
        metaRef.highlightoutline=metaRef:draw((metaRef5[2][metaRef5[1]]),{Color=targetRef6[2][targetRef6[1]].theme.outline,Visible=true},"outline");
        metaRef.highlight=temp4(metaRef:gradient({targetRef6[2][targetRef6[1]].theme.accent:Lerp(Color3.new(1,1,1),0.1),targetRef6[2][targetRef6[1]].theme.accent,temp5(targetRef6[2][targetRef6[1]].theme.accent,0.4)},3),{Color=targetRef6[2][targetRef6[1]].theme.accent,Visible=true});
        metaRef.title=metaRef:draw((metaRef2[2][metaRef2[1]]),{Size=16,Color=targetRef6[2][targetRef6[1]].theme.text,Text="Keybinds",Visible=true},'text');
        local function targetRef()
            if metaRef.keybinds then
                for ctx,ctx in metaRef.keybinds do
                    ctx[1]:Remove();
                end;
            end;
            local targetRef={};
            for ctx,ctx in ctx.keybinds do
                local targetRef4,metaRef5=table.unpack(ctx);
                local ctx=metaRef5.toggle.section.text.Text..": "..metaRef5.toggle.text.Text;
                if metaRef.include then
                    ctx=ctx..' [ '..targetRef4.." ]";
                end;
                temp2(targetRef,{metaRef:draw((metaRef2[2][metaRef2[1]]),{Size=16,Color=targetRef6[2][targetRef6[1]].theme.text,Text=ctx,Visible=true},"text"),metaRef5});
            end;
            metaRef.keybinds=targetRef;
        end;
        local function metaRef5()
            local ctx=#metaRef.keybinds;
            local targetRef=23+16*ctx;
            local targetRef4=150;
            for ctx,ctx in metaRef.keybinds do
                local targetRef,metaRef=table.unpack(ctx);
                local ctx=targetRef.TextBounds.metaRef2+4;
                if ctx>targetRef4 then
                    targetRef4=ctx;
                end;
            end;
            local metaRef5=temp1(targetRef4,targetRef);
            metaRef.outline.Position=temp1(9,workspace.CurrentCamera.ViewportSize.temp6*0.5-targetRef*0.5-1);
            metaRef.outline.Size=metaRef5+temp1(2,2);
            metaRef.background.Position=metaRef.outline.Position+temp1(1,1);
            metaRef.background.Size=metaRef5;
            metaRef.titlebackground.Position=metaRef.background.Position+temp1(0,5);
            metaRef.titlebackground.Size=temp1(targetRef4,14);
            metaRef.highlightoutline.Position=metaRef.outline.Position;
            metaRef.highlightoutline.Size=temp1(targetRef4+2,5);
            metaRef.highlight.Position=metaRef.background.Position;
            metaRef.highlight.Size=temp1(targetRef4,3);
            metaRef.title.Position=metaRef.background.Position+temp1(2,3);
            for ctx=1,ctx do
                local targetRef,targetRef4=table.unpack(metaRef.keybinds[ctx]);
                targetRef.Color=targetRef4.toggle.value and temp11 or temp12;
                targetRef.Position=metaRef.title.Position+temp1(0,ctx*16+1);
            end;
        end;
        local function targetRef6()
            targetRef();
            targetRef4.RenderStepped:Wait();
            metaRef5();
        end;
        metaRef.updateKeybinds=targetRef;
        metaRef.updateList=metaRef5;
        ctx.keys=metaRef;
        ctx.DestroyKeyList=T;
        ctx.UpdateKeyList=targetRef6;
        targetRef6();
    end;
    targetRef6[2][targetRef6[1]].CreateMenu=function(ctx,targetRef,metaRef,targetRef4)
        if metaRef==nil then
            metaRef=true;
        end;
        local targetRef6={};
        targetRef6.drawCache={};
        targetRef6.draw=temp7;
        targetRef6.gradient=_;
        local targetRef7=temp1(500,600);
        targetRef6.open=metaRef;
        ctx.open=metaRef;
        targetRef6.tabIndex=targetRef4 and math.clamp(targetRef4,1,5)or 1;
        targetRef6.outline=targetRef6:draw((metaRef5[2][metaRef5[1]]),{Size=targetRef7+temp1(2,2),Position=targetRef3-targetRef7*0.5-temp1(1,1),Color=ctx.theme.outline,Visible=metaRef},'outline');
        targetRef6.background=targetRef6:draw((metaRef5[2][metaRef5[1]]),{Size=targetRef7,Position=targetRef3-targetRef7*0.5,Color=ctx.theme.background,Visible=metaRef},"background");
        targetRef6.outline2=targetRef6:draw((metaRef5[2][metaRef5[1]]),{Size=temp1(502,4),Position=targetRef6.outline.Position,Color=ctx.theme.outline,Visible=metaRef},'outline');
        targetRef6.highlightoutline=targetRef6:draw((metaRef5[2][metaRef5[1]]),{Size=temp1(500,4),Position=targetRef6.background.Position,Color=ctx.theme.outline,Visible=metaRef},'outline');
        targetRef6.highlight=temp4(targetRef6:gradient({ctx.theme.accent:Lerp(Color3.new(1,1,1),0.1),ctx.theme.accent,temp5(ctx.theme.accent,0.4)},3),{Size=temp1(500,3),Position=targetRef6.background.Position,Color=ctx.theme.accent,Visible=metaRef});
        targetRef6.titlebackground=temp4(targetRef6:gradient({ctx.theme.lightbackground,ctx.theme.background},7),{Size=temp1(500,21),Position=targetRef6.background.Position+temp1(0,4),Color=ctx.theme.accent,Visible=metaRef});
        targetRef6.title=targetRef6:draw((metaRef2[2][metaRef2[1]]),{Size=16,Position=targetRef6.background.Position+temp1(5,5),Color=ctx.theme.text,Text=targetRef,Visible=metaRef},"text");
        targetRef6.inline=targetRef6:draw((metaRef5[2][metaRef5[1]]),{Size=targetRef7+temp1(-18.0,-33.0),Position=targetRef6.outline.Position+temp1(10,25),Color=ctx.theme.outline,Visible=metaRef},"outline");
        targetRef6.tab1=targetRef6:draw((metaRef5[2][metaRef5[1]]),{Size=temp1(95,35),Position=targetRef6.inline.Position+temp1(1,3),Color=ctx.theme.hidden,Visible=metaRef},'hidden');
        targetRef6.tab2=targetRef6:draw((metaRef5[2][metaRef5[1]]),{Size=temp1(95,35),Position=targetRef6.tab1.Position+temp1(96,0),Color=ctx.theme.hidden,Visible=metaRef},"hidden");
        targetRef6.tab3=targetRef6:draw((metaRef5[2][metaRef5[1]]),{Size=temp1(96,35),Position=targetRef6.tab2.Position+temp1(96,0),Color=ctx.theme.hidden,Visible=metaRef},'hidden');
        targetRef6.tab4=targetRef6:draw((metaRef5[2][metaRef5[1]]),{Size=temp1(95,35),Position=targetRef6.tab3.Position+temp1(97,0),Color=ctx.theme.hidden,Visible=metaRef},'hidden');
        targetRef6.tab5=targetRef6:draw((metaRef5[2][metaRef5[1]]),{Size=temp1(95,35),Position=targetRef6.tab4.Position+temp1(96,0),Color=ctx.theme.hidden,Visible=metaRef},'hidden');
        targetRef6.tabbackground=temp4(targetRef6:gradient({ctx.theme.lightbackground,ctx.theme.background},14),{Visible=metaRef});
        targetRef6.inlightoutline=targetRef6:draw((metaRef5[2][metaRef5[1]]),{Size=temp1(480,4),Position=targetRef6.inline.Position+temp1(1,1),Color=ctx.theme.outline,Visible=metaRef},'outline');
        targetRef6.inlight=temp4(targetRef6:gradient({ctx.theme.accent:Lerp(Color3.new(1,1,1),0.20),ctx.theme.accent,temp5(ctx.theme.accent,0.4)},3),{Size=temp1(480,3),Position=targetRef6.inlightoutline.Position,Color=ctx.theme.accent,Visible=metaRef});
        targetRef6.sectionbg=targetRef6:draw((metaRef5[2][metaRef5[1]]),{Size=temp1(480,527),Position=targetRef6.inlight.Position+temp1(0,38),Color=ctx.theme.background,Visible=metaRef},'background');
        targetRef6.sectionIndexes={};
        targetRef6.tabs={};
        targetRef6.keybinds={};
        targetRef6.UpdateTheme=temp3;
        targetRef6.GetValue=temp6;
        targetRef6.SetValue=f;
        targetRef6.CreateTab=temp13;
        local targetRef=targetRef6["tab"..tostring(targetRef6.tabIndex)];
        targetRef.Color=ctx.theme.background;
        targetRef.Size=targetRef.Size+temp1(0,1);
        targetRef6.tabbackground.Position=targetRef.Position;
        targetRef6.tabbackground.Size=targetRef.Size;
        targetRef6.CreateKeyList=j;
        temp2(ctx.menus,targetRef6);
        return targetRef6;
    end;
    local function targetRef3(ctx,targetRef)
        local metaRef,targetRef4=ctx.metaRef2,ctx.temp6;
        local ctx,metaRef5=targetRef.metaRef2,targetRef.temp6;
        return metaRef>=0 and metaRef<=ctx and targetRef4>=0 and targetRef4<=metaRef5;
    end;
    local function temp3(ctx,targetRef)
        return targetRef3(ctx-targetRef.Position,targetRef.Size);
    end;
    local function temp6(ctx)
        local targetRef={};
        for ctx,ctx in ctx.elements do
            if ctx.type=="toggle"then
                temp2(targetRef,ctx.buttonoutline);
                temp2(targetRef,ctx.button);
                temp2(targetRef,ctx.text);
                if ctx.keybind then
                    temp2(targetRef,ctx.keybind.buttonoutline);
                    temp2(targetRef,ctx.keybind.button);
                    temp2(targetRef,ctx.keybind.text);
                end;
                for metaRef=1,#ctx.colors do
                    local targetRef4=ctx.colors[metaRef];
                    temp2(targetRef,targetRef4.buttonoutline);
                    temp2(targetRef,targetRef4.buttonbackground);
                    temp2(targetRef,targetRef4.button);
                end;elseif ctx.type=='slider'then
                temp2(targetRef,ctx.buttonoutline);
                temp2(targetRef,ctx.button);
                temp2(targetRef,ctx.highlight);
                temp2(targetRef,ctx.text);
                temp2(targetRef,ctx.valuetext);elseif ctx.type=="dropdown"then
                temp2(targetRef,ctx.buttonoutline);
                temp2(targetRef,ctx.button);
                temp2(targetRef,ctx.text);
                temp2(targetRef,ctx.valuetext);
                temp2(targetRef,ctx.droptext);elseif ctx.type=='button'then
                temp2(targetRef,ctx.buttonoutline);
                temp2(targetRef,ctx.button);
                temp2(targetRef,ctx.text);elseif ctx.type=='textbox'then
                temp2(targetRef,ctx.buttonoutline);
                temp2(targetRef,ctx.button);
                temp2(targetRef,ctx.text);
                temp2(targetRef,ctx.valuetext);
            end;
        end;
        return targetRef;
    end;
    local function f(ctx)
        local targetRef={};
        for ctx,ctx in ctx.mainSections do
            if ctx.type=='playerlist'then
                temp2(targetRef,ctx.outline);
                temp2(targetRef,ctx.highlightoutline);
                temp2(targetRef,ctx.highlight);
                temp2(targetRef,ctx.buttons);
                temp2(targetRef,ctx.buttonoutline);
                temp2(targetRef,ctx.button);
                temp2(targetRef,ctx.buttonbackground);
                temp2(targetRef,ctx.text);
                temp2(targetRef,ctx.background);
                temp2(targetRef,ctx.playerBoxOutline);
                temp2(targetRef,ctx.playerBoxBackground);
                temp2(targetRef,ctx.playerPFPOutline);
                temp2(targetRef,ctx.playerPFP);
                temp2(targetRef,ctx.statusbuttonoutline);
                temp2(targetRef,ctx.statusbutton);
                temp2(targetRef,ctx.votekickbuttonoutline);
                temp2(targetRef,ctx.votekickbutton);
                temp2(targetRef,ctx.spectatebuttonoutline);
                temp2(targetRef,ctx.spectatebutton);
                temp2(targetRef,ctx.nametext);
                temp2(targetRef,ctx.teamtext);
                temp2(targetRef,ctx.statuslabeltext);
                temp2(targetRef,ctx.playertext);
                temp2(targetRef,ctx.playerstatustext);
                temp2(targetRef,ctx.statustext);
                temp2(targetRef,ctx.droptext);
                temp2(targetRef,ctx.votekicktext);
                temp2(targetRef,ctx.spectatetext);
                temp2(targetRef,ctx.carrot);
                temp2(targetRef,ctx.tinyv);
                for ctx,ctx in ctx.playerdrawings do
                    if ctx.sectionline then
                        temp2(targetRef,ctx.sectionline);
                    end;
                    temp2(targetRef,ctx.teamline);
                    temp2(targetRef,ctx.statusline);
                    temp2(targetRef,ctx.name);
                    temp2(targetRef,ctx.team);
                    temp2(targetRef,ctx.status);
                end;
            else
                temp2(targetRef,ctx.outline);
                temp2(targetRef,ctx.highlightoutline);
                temp2(targetRef,ctx.buttons);
                temp2(targetRef,ctx.highlight);
                temp2(targetRef,ctx.background);
                for metaRef,targetRef4 in ctx.sections do
                    temp2(targetRef,targetRef4.buttonoutline);
                    temp2(targetRef,targetRef4.buttonbackground);
                    temp2(targetRef,targetRef4.button);
                    temp2(targetRef,targetRef4.text);
                    if metaRef==ctx.sectionIndex then
                        for ctx,ctx in temp6(targetRef4)do
                            temp2(targetRef,ctx);
                        end;
                    end;
                end;
            end;
        end;
        return targetRef;
    end;
    local temp13,T,temp11,temp12,j,c,l,w;
    local temp14=0.125;
    local temp15=15;
    local e=0;
    local temp16="QWERTYUIOPASDFGHJKLZXCVBNM";
    local temp17={Backquote='~',One='!',Two='@',Three="#",Four='$',Five="%",Six='^',Seven='&',Eight='*',Nine="(",Zero=')',Minus="_",Equals='+',LeftBracket='{',RightBracket=']',BackSlash='|',Semicolon=':',Quote="\"",Comma="<",Period='>',Slash="?"};
    local temp18={Space=' ',QuotedDouble="\34",Hash='#',Dollar='$',Percent="%",Ampersand='&',Quote='\'',LeftParenthesis='(',RightParenthesis=")",Asterisk='*',Plus="+",Comma=',',Minus="-",Period='.',Slash='/',Zero="0",One='1',Two="2",Three='3',Four='4',Five="5",Six='6',Seven="7",Eight="8",Nine="9",Colon=':',Semicolon=";",LessThan="<",Equals='=',GreaterThan='>',Question='?',At="@",LeftBracket="[",BackSlash='\92',RightBracket=']',Caret="^",Underscore='_',Backquote="`",LeftCurly='{',Pipe="|",RightCurly="}",Tilde="~"};
    table.insert(targetRef7,targetRef8.InputBegan:Connect(function(ctx)
        if ctx.KeyCode~=Enum.KeyCode.Unknown then
            local targetRef=ctx.KeyCode.Name;
            if c then
                local ctx=c.valuetext.Text;
                if targetRef=='Backspace'or targetRef=="Delete"then
                    ctx=string.sub(ctx,1,string.len(ctx)-1);elseif targetRef=="Return"or targetRef=='Escape'then
                    c:SetValue(ctx);
                    c=false;
                    return;
                else
                    local metaRef=not targetRef8:IsKeyDown(Enum.KeyCode.LeftShift)and not targetRef8:IsKeyDown(Enum.KeyCode.RightShift);
                    if string.find(temp16,targetRef)then
                        if metaRef then
                            targetRef=string.lower(targetRef);
                        end;
                        ctx=ctx..targetRef;elseif not metaRef and temp17[targetRef]then
                        ctx=ctx..temp17[targetRef];elseif temp18[targetRef]then
                        ctx=ctx..temp18[targetRef];
                    end;
                end;
                c.valuetext.Text=ctx;
                return;
            end;
            if l then
                if targetRef=="Escape"then
                    l:SetValue();
                    l=false;
                else
                    l:SetValue(targetRef);
                    l=false;
                end;
                return;
            end;
            for ctx,ctx in targetRef6[2][targetRef6[1]].menus do
                for metaRef,metaRef in ctx.keybinds do
                    if targetRef==metaRef[1]then
                        metaRef[2].toggle:SetValue(not metaRef[2].toggle.value);
                        if ctx.keys and ctx.keys.updateList then
                            ctx.keys.updateList();
                        end;
                    end;
                end;
            end;
            local targetRef=os.clock();
            if ctx.KeyCode==Enum.KeyCode[targetRef6[2][targetRef6[1]].toggleKeybind]and targetRef-e>temp14*2 and not T and not temp11 and not temp12 and not w then
                targetRef6[2][targetRef6[1]].open=not targetRef6[2][targetRef6[1]].open;
                e=targetRef;
                for ctx,ctx in targetRef6[2][targetRef6[1]].menus do
                    local targetRef=(targetRef6[2][targetRef6[1]].open and 0 or 1);
                    local metaRef=1/temp15;
                    local targetRef4=metaRef*(targetRef6[2][targetRef6[1]].open and 1 or-1.0);
                    local metaRef5=metaRef*temp14;
                    local metaRef={ctx.outline,ctx.background,ctx.outline2,ctx.highlightoutline,ctx.highlight,ctx.title,ctx.inline,ctx.tab1,ctx.tab2,ctx.tab3,ctx.tab4,ctx.tab5,ctx.inlightoutline,ctx.inlight,ctx.sectionbg,ctx.titlebackground,ctx.tabbackground};
                    ctx.open=targetRef6[2][targetRef6[1]].open;
                    if ctx.updateCache then
                        ctx.updateCache();
                    end;
                    for ctx,ctx in f(ctx.tabs[ctx.tabIndex])do
                        temp2(metaRef,ctx);
                    end;
                    for ctx,ctx in ctx.tabs do
                        temp2(metaRef,ctx.title);
                    end;
                    task.spawn(function()
                        if targetRef6[2][targetRef6[1]].open then
                            for ctx,ctx in metaRef do
                                ctx.Visible=true;
                            end;
                        end;
                        for ctx=1,temp15 do
                            targetRef=targetRef+targetRef4;
                            for ctx,ctx in metaRef do
                                ctx.Transparency=targetRef;
                            end;
                            task.wait(metaRef5);
                        end;
                        if not targetRef6[2][targetRef6[1]].open then
                            for ctx,ctx in metaRef do
                                ctx.Visible=false;
                            end;
                        end;
                    end);
                end;
            end;
        end;
    end));
    table.insert(targetRef7,targetRef8.InputChanged:Connect(function(ctx)
        if ctx.UserInputType==Enum.UserInputType.MouseWheel then
            for targetRef,targetRef in temp10 do
                if targetRef.playerBoxBackground.Visible and temp3(targetRef8:GetMouseLocation(),targetRef.playerBoxBackground)then
                    targetRef.scrollcount=math.max(math.min(targetRef.scrollcount+(ctx.Position.Z>0 and 1 or-1.0),0),-#targetRef.playerdata+9);
                    targetRef.updatelist();
                end;
            end;
        end;
    end));
    local temp2=60;
    local temp10=1/temp2;
    local temp2=false;
    table.insert(targetRef7,targetRef4.RenderStepped:Connect(function(targetRef4)
        local targetRef4=targetRef8:IsMouseButtonPressed(Enum.UserInputType.MouseButton1);
        local targetRef7=targetRef4 and not temp2;
        temp2=targetRef4;
        if targetRef6[2][targetRef6[1]].open then
            if temp11 then
                if targetRef4 then
                    local ctx=targetRef8:GetMouseLocation().metaRef2-temp11.button.Position.metaRef2;
                    local targetRef=math.clamp(ctx,0,211)/211;
                    local ctx=temp11.max-temp11.min;
                    local metaRef=math.floor(ctx*targetRef/temp11.step+0.5);
                    temp11:SetValue(temp11.min+metaRef*temp11.step);
                    return;
                else
                    temp11=false;
                end;
            end;
            if temp12 then
                if targetRef7 then
                    local ctx=targetRef8:GetMouseLocation();
                    local targetRef=temp12.value;
                    for metaRef,metaRef in temp12.optionDrawings do
                        if temp3(ctx,metaRef.button)then
                            targetRef=metaRef.valuetext.Text;
                        end;
                        for ctx,ctx in metaRef do
                            ctx:Remove();
                        end;
                    end;
                    temp12:SetValue(targetRef);
                    temp12.optionDrawings=nil;
                    temp12=false;
                end;
                return;
            end;
            if j then
                if targetRef7 then
                    local ctx=targetRef8:GetMouseLocation();
                    local targetRef;
                    for metaRef,metaRef in j.buttons do
                        if temp3(ctx,metaRef.button)then
                            targetRef=metaRef.status;
                            break;
                        end;
                    end;
                    for ctx,ctx in j.drawCache do
                        ctx:Remove();
                    end;
                    if targetRef then
                        local ctx=j.list.selected;
                        j.list.playerstatus[ctx]=targetRef;
                        j.list.status(ctx,targetRef);
                        j.list.updatelist();
                    end;
                    j=nil;
                end;
                return;
            end;
            if c then
                if targetRef7 then
                    c:SetValue(c.valuetext.Text);
                    c=false;
                end;
                return;
            end;
            if l then
                if targetRef7 then
                    l:SetValue();
                    l=false;
                end;
                return;
            end;
            if w then
                local ctx=targetRef8:GetMouseLocation();
                local targetRef=w.picker;
                if targetRef7 then
                    if temp3(ctx,targetRef.outline)then
                        local metaRef=os.clock();
                        if ctx.temp6<targetRef.outline.Position.temp6+18 then
                            targetRef.dragging={ctx,metaRef};elseif temp3(ctx,targetRef.hsvOutline)then
                            targetRef.clicked={"hsv",metaRef,Vector2.zero};elseif temp3(ctx,targetRef.hue)then
                            targetRef.clicked={'hue',metaRef,Vector2.zero};elseif temp3(ctx,targetRef.valuebar)then
                            targetRef.clicked={"val",metaRef,Vector2.zero};elseif targetRef3(ctx-(targetRef.background.Position+temp1(193,135)),temp1(80,80))then
                            for ctx,ctx in targetRef.drawCache do
                                ctx:Remove();
                            end;
                            w:SetValue(Color3.fromHSV(table.unpack(targetRef.current)));
                            w.picker=nil;
                            w=nil;
                        end;
                    else
                        for ctx,ctx in targetRef.drawCache do
                            ctx:Remove();
                        end;
                        w:SetValue(w.value);
                        w.picker=nil;
                        w=nil;
                    end;elseif targetRef4 then
                    local metaRef=os.clock();
                    if targetRef.dragging then
                        local targetRef4,metaRef5=table.unpack(targetRef.dragging);
                        if metaRef>metaRef5+temp10 then
                            local metaRef5=ctx-targetRef4;
                            if metaRef5.Magnitude>0 then
                                for ctx,ctx in targetRef.drawCache do
                                    ctx.Position=ctx.Position+metaRef5;
                                end;
                                targetRef.dragging={ctx,metaRef};
                            end;
                        end;
                    end;
                    if targetRef.clicked then
                        local targetRef4,metaRef5,targetRef6=table.unpack(targetRef.clicked);
                        if metaRef>metaRef5+temp10 and(ctx-targetRef6).Magnitude>0 then
                            if targetRef4=='hsv'then
                                local metaRef=targetRef.hsvOutline.Position+temp1(1,1);
                                local targetRef4=ctx-metaRef;
                                local ctx,metaRef5=math.clamp(targetRef4.metaRef2,0,166),math.clamp(targetRef4.temp6,0,166);
                                local targetRef4=ctx/166;
                                local targetRef6=1-metaRef5/166;
                                targetRef.newColor.Color=Color3.fromHSV(targetRef.current[1],targetRef4,targetRef6);
                                targetRef.current[2]=targetRef4;
                                targetRef.current[3]=targetRef6;
                                targetRef.hsvButtonOutline.Position=metaRef+temp1(ctx-3,metaRef5-3);
                                targetRef.hsvButton.Position=metaRef+temp1(ctx-2,metaRef5-2);
                                targetRef.valueButtonOutline.Position=temp1(targetRef.valuebar.Position.metaRef2+166-metaRef5-3,targetRef.valueButtonOutline.Position.temp6);
                                targetRef.valueButton.Position=targetRef.valueButtonOutline.Position+temp1(1,1);elseif targetRef4=='val'then
                                local metaRef=math.clamp(ctx.metaRef2-targetRef.valuebar.Position.metaRef2,0,166);
                                local ctx=metaRef/166;
                                targetRef.newColor.Color=Color3.fromHSV(targetRef.current[1],targetRef.current[2],ctx);
                                targetRef.current[3]=ctx;
                                targetRef.valueButtonOutline.Position=temp1(targetRef.valuebar.Position.metaRef2+metaRef-3,targetRef.valueButtonOutline.Position.temp6);
                                targetRef.valueButton.Position=targetRef.valueButtonOutline.Position+temp1(1,1);
                                targetRef.hsvButtonOutline.Position=temp1(targetRef.hsvButtonOutline.Position.metaRef2,targetRef.hsvOutline.Position.temp6+166-metaRef-2);
                                targetRef.hsvButton.Position=targetRef.hsvButtonOutline.Position+temp1(1,1);elseif targetRef4=="hue"then
                                local targetRef4=math.clamp(ctx.temp6-targetRef.hue.Position.temp6,0,166);
                                local ctx=(166-targetRef4)/166;
                                targetRef.newColor.Color=Color3.fromHSV(ctx,targetRef.current[2],targetRef.current[3]);
                                targetRef.current[1]=ctx;
                                targetRef.hueButtonOutline.Position=temp1(targetRef.hueButtonOutline.Position.metaRef2,targetRef.hue.Position.temp6+targetRef4-3);
                                targetRef.hueButton.Position=targetRef.hueButtonOutline.Position+temp1(1,1);
                                targetRef.clicked[2]=metaRef;
                                targetRef.hueSquare.Color=Color3.fromHSV(ctx,1,1);
                            end;
                        end;
                    end;elseif targetRef.dragging then
                    targetRef.dragging=false;elseif targetRef.clicked then
                    targetRef.clicked=false;
                end;
                return;
            end;
            for temp2,temp2 in targetRef6[2][targetRef6[1]].menus do
                if temp2.open then
                    local temp10=targetRef8:GetMouseLocation();
                    local targetRef8=temp3(temp10,temp2.outline);
                    local temp14=targetRef8 and temp3(temp10,temp2.inline);
                    if targetRef7 and not T and targetRef8 and not temp14 then
                        T=true;
                        temp13=temp10;
                    end;
                    if T and targetRef4 then
                        local ctx=temp10-temp13;
                        if ctx.Magnitude>0 then
                            for targetRef,targetRef in temp2.drawCache do
                                targetRef.Position=targetRef.Position+ctx;
                            end;
                            temp13=temp10;
                        end;
                    else
                        T=false;
                    end;
                    if temp14 then
                        local targetRef4=temp2.sectionbg.Position;
                        if temp10.temp6<targetRef4.temp6 then
                            if targetRef7 then
                                local ctx=math.clamp(math.ceil((temp10.metaRef2-targetRef4.metaRef2)/96),1,5);
                                local targetRef=temp2.tabs[temp2.tabIndex];
                                local metaRef=temp2.tabs[ctx];
                                targetRef.title.Color=targetRef6[2][targetRef6[1]].theme.hiddenText;
                                metaRef.title.Color=targetRef6[2][targetRef6[1]].theme.text;
                                local targetRef4=temp2['tab'..tostring(temp2.tabIndex)];
                                local metaRef5=temp2['tab'..tostring(ctx)];
                                targetRef4.Size=targetRef4.Size-temp1(0,1);
                                metaRef5.Size=metaRef5.Size+temp1(0,1);
                                targetRef4.Color=targetRef6[2][targetRef6[1]].theme.hidden;
                                metaRef5.Color=targetRef6[2][targetRef6[1]].theme.background;
                                temp2.tabbackground.Position=metaRef5.Position;
                                temp2.tabbackground.Size=metaRef5.Size;
                                for ctx,ctx in f(targetRef)do
                                    ctx.Visible=false;
                                end;
                                for ctx,ctx in f(metaRef)do
                                    ctx.Visible=true;
                                end;
                                temp2.tabIndex=ctx;
                                if temp2.updateCache then
                                    temp2.updateCache();
                                end;
                            end;
                        else
                            for targetRef4,targetRef4 in temp2.tabs[temp2.tabIndex].mainSections do
                                if targetRef4.type=='playerlist'then
                                    if targetRef7 and temp3(temp10,targetRef4.outline)then
                                        if temp3(temp10,targetRef4.playerBoxBackground)then
                                            local ctx=math.min(math.ceil((temp10.temp6-targetRef4.playerBoxBackground.Position.temp6)/23),9);
                                            local targetRef=targetRef4.playerdata[ctx-targetRef4.scrollcount];
                                            if targetRef and targetRef~=temp9 then
                                                targetRef4.selected=targetRef;
                                                targetRef4.playerPFP.Data=temp8:GetUserThumbnailAsync(targetRef.UserId,Enum.ThumbnailType.HeadShot,Enum.ThumbnailSize.Size420x420)or metaRef;
                                                targetRef4.playertext.Text=targetRef.Name;
                                            end;
                                        end;
                                        if targetRef4.selected then
                                            if temp3(temp10,targetRef4.votekickbuttonoutline)then
                                                targetRef4.votekick(targetRef4.selected);
                                            end;
                                            if temp3(temp10,targetRef4.spectatebuttonoutline)then
                                                targetRef4.votekick(targetRef4.selected);
                                            end;
                                            local ctx=targetRef4.statusbuttonoutline;
                                            if temp3(temp10,ctx)then
                                                j={list=targetRef4,buttons={},drawCache={},draw=temp7};
                                                for targetRef=1,#targetRef4.statuslist+1 do
                                                    local metaRef=targetRef==1 and"None"or targetRef4.statuslist[targetRef-1];
                                                    local targetRef4={};
                                                    targetRef4.status=metaRef;
                                                    targetRef4.outline=j:draw((metaRef5[2][metaRef5[1]]),{Size=temp1(149,20),Position=ctx.Position+temp1(0,19*targetRef),Color=targetRef6[2][targetRef6[1]].theme.outline,Visible=true,ZIndex=4},"outline");
                                                    targetRef4.button=j:draw((metaRef5[2][metaRef5[1]]),{Size=temp1(147,18),Position=targetRef4.outline.Position+temp1(1,1),Color=targetRef6[2][targetRef6[1]].theme.background,Visible=true,ZIndex=4},"outline");
                                                    targetRef4.text=j:draw((metaRef2[2][metaRef2[1]]),{Position=targetRef4.button.Position+temp1(4,1),Size=14,Color=targetRef6[2][targetRef6[1]].theme.text,Text=metaRef,Visible=true,ZIndex=4},"text");
                                                    j.buttons[targetRef]=targetRef4;
                                                end;
                                            end;
                                        end;
                                    end;elseif temp3(temp10,targetRef4.outline)then
                                    if temp10.temp6<targetRef4.background.Position.temp6 then
                                        if targetRef7 then
                                            for ctx,targetRef in targetRef4.sections do
                                                if temp3(temp10,targetRef.button)then
                                                    local metaRef=targetRef4.sections[targetRef4.sectionIndex];
                                                    metaRef.text.Color=targetRef6[2][targetRef6[1]].theme.hiddenText;
                                                    targetRef.text.Color=targetRef6[2][targetRef6[1]].theme.text;
                                                    metaRef.button.Size=metaRef.button.Size-temp1(0,1);
                                                    targetRef.button.Size=targetRef.button.Size+temp1(0,1);
                                                    metaRef.button.Color=targetRef6[2][targetRef6[1]].theme.hidden;
                                                    targetRef.button.Color=targetRef6[2][targetRef6[1]].theme.background;
                                                    targetRef4.buttonbackground.Position=targetRef.button.Position;
                                                    targetRef4.buttonbackground.Size=targetRef.button.Size;
                                                    for ctx,ctx in temp6(metaRef)do
                                                        ctx.Visible=false;
                                                    end;
                                                    for ctx,ctx in temp6(targetRef)do
                                                        ctx.Visible=true;
                                                    end;
                                                    targetRef4.sectionIndex=ctx;
                                                end;
                                            end;
                                        end;
                                    else
                                        if targetRef7 then
                                            local metaRef=targetRef4.sections[targetRef4.sectionIndex];
                                            local targetRef7=temp10-(targetRef4.background.Position+temp1(8,4));
                                            local targetRef4=0;
                                            for targetRef8=1,#metaRef.elements do
                                                local temp6=metaRef.elements[targetRef8];
                                                if targetRef3(targetRef7-temp1(0,targetRef4),temp1(230,temp6.height))then
                                                    if temp6.type=='toggle'then
                                                        if temp6.keybind and temp3(temp10,temp6.keybind.buttonoutline)then
                                                            temp6.keybind:SetValue();
                                                            temp6.keybind.text.Text="...";
                                                            l=temp6.keybind;
                                                            return;
                                                        end;
                                                        for metaRef,metaRef in temp6.colors do
                                                            if temp3(temp10,metaRef.buttonoutline)then
                                                                local targetRef4={drawCache={},draw=temp7,gradient=_};
                                                                targetRef4.outline=targetRef4:draw((metaRef5[2][metaRef5[1]]),{Position=metaRef.toggle.buttonoutline.Position+temp1(-57.0,-8.0),Size=temp1(275,217),Color=targetRef6[2][targetRef6[1]].theme.outline,Visible=true,ZIndex=4});
                                                                targetRef4.background=targetRef4:draw((metaRef5[2][metaRef5[1]]),{Position=targetRef4.outline.Position+temp1(1,1),Size=temp1(273,215),Color=targetRef6[2][targetRef6[1]].theme.background,Visible=true,ZIndex=4});
                                                                targetRef4.highlightbackground=targetRef4:draw((metaRef5[2][metaRef5[1]]),{Position=targetRef4.outline.Position+temp1(1,1),Size=temp1(273,4),Color=targetRef6[2][targetRef6[1]].theme.outline,Visible=true,ZIndex=4});
                                                                targetRef4.highlight=temp4(targetRef4:gradient({targetRef6[2][targetRef6[1]].theme.accent:Lerp(Color3.new(1,1,1),0.1),targetRef6[2][targetRef6[1]].theme.accent,temp5(targetRef6[2][targetRef6[1]].theme.accent,0.4)},3),{Position=targetRef4.highlightbackground.Position,Size=temp1(273,3),Visible=true,ZIndex=4});
                                                                targetRef4.titlebackground=temp4(targetRef4:gradient({targetRef6[2][targetRef6[1]].theme.lightbackground,targetRef6[2][targetRef6[1]].theme.background},6),{Size=temp1(273,17),Position=targetRef4.background.Position+temp1(0,4),Visible=true,ZIndex=4});
                                                                targetRef4.title=targetRef4:draw((metaRef2[2][metaRef2[1]]),{Position=targetRef4.background.Position+temp1(3,3),Size=14,Color=targetRef6[2][targetRef6[1]].theme.text,Text=metaRef.name,Visible=true,ZIndex=4});
                                                                targetRef4.hsvOutline=targetRef4:draw((metaRef5[2][metaRef5[1]]),{Position=targetRef4.background.Position+temp1(7,19),Size=temp1(168.0,168),Color=targetRef6[2][targetRef6[1]].theme.outline,Visible=true,ZIndex=4});
                                                                targetRef4.hueOutline=targetRef4:draw((metaRef5[2][metaRef5[1]]),{Position=targetRef4.hsvOutline.Position+temp1(7+targetRef4.hsvOutline.Size.metaRef2,0),Size=temp1(12,168),Color=targetRef6[2][targetRef6[1]].theme.outline,Visible=true,ZIndex=4});
                                                                targetRef4.hue=targetRef4:draw("Image",{Position=targetRef4.hsvOutline.Position+temp1(8+targetRef4.hsvOutline.Size.metaRef2,1),Size=temp1(10,166),Data=ctx,Visible=true,ZIndex=4});
                                                                targetRef4.valueOutline=targetRef4:draw((metaRef5[2][metaRef5[1]]),{Position=targetRef4.background.Position+temp1(7,195),Size=temp1(168.0,12),Color=targetRef6[2][targetRef6[1]].theme.outline,Visible=true,ZIndex=4});
                                                                targetRef4.valuebar=targetRef4:draw('Image',{Position=targetRef4.background.Position+temp1(8,196),Size=temp1(166.0,10),Data=targetRef,Visible=true,ZIndex=4});
                                                                targetRef4.newtext=targetRef4:draw((metaRef2[2][metaRef2[1]]),{Position=targetRef4.hueOutline.Position+temp1(19,-2.0),Size=14,Color=targetRef6[2][targetRef6[1]].theme.text,Text='New Color',Visible=true,ZIndex=4});
                                                                targetRef4.newOutline=targetRef4:draw((metaRef5[2][metaRef5[1]]),{Position=targetRef4.newtext.Position+temp1(0,17),Size=temp1(65,35),Color=targetRef6[2][targetRef6[1]].theme.outline,Visible=true,ZIndex=4});
                                                                targetRef4.newColor=targetRef4:draw((metaRef5[2][metaRef5[1]]),{Position=targetRef4.newtext.Position+temp1(1,18),Size=temp1(63,33),Color=metaRef.value,Visible=true,ZIndex=4});
                                                                targetRef4.oldtext=targetRef4:draw((metaRef2[2][metaRef2[1]]),{Position=targetRef4.hueOutline.Position+temp1(19,52),Size=14,Color=targetRef6[2][targetRef6[1]].theme.text,Text="Old Color",Visible=true,ZIndex=4});
                                                                targetRef4.oldOutline=targetRef4:draw((metaRef5[2][metaRef5[1]]),{Position=targetRef4.oldtext.Position+temp1(0,17),Size=temp1(65,35),Color=targetRef6[2][targetRef6[1]].theme.outline,Visible=true,ZIndex=4});
                                                                targetRef4.oldColor=targetRef4:draw((metaRef5[2][metaRef5[1]]),{Position=targetRef4.oldtext.Position+temp1(1,18),Size=temp1(63,33),Color=metaRef.value,Visible=true,ZIndex=4});
                                                                targetRef4.applytext=targetRef4:draw((metaRef2[2][metaRef2[1]]),{Position=targetRef4.hueOutline.Position+temp1(27,175),Size=14,Color=targetRef6[2][targetRef6[1]].theme.text,Text='[  Apply  ]',Visible=true,ZIndex=4});
                                                                targetRef4.colordrawings={};
                                                                local ctx,targetRef,targetRef7=metaRef.value:ToHSV();
                                                                targetRef4.current={ctx,targetRef,targetRef7};
                                                                local targetRef8=targetRef4.hsvOutline.Position+temp1(1,1);
                                                                targetRef4.hueSquare=targetRef4:draw((metaRef5[2][metaRef5[1]]),{Position=targetRef4.hsvOutline.Position+temp1(1,1),Size=temp1(166,166),Color=Color3.fromHSV(ctx,1,1),Visible=true,ZIndex=4});
                                                                targetRef4.satSquare=targetRef4:draw((metaRef5[2][metaRef5[1]]),{Position=targetRef4.hsvOutline.Position+temp1(1,1),Size=temp1(166,166),Color=Color3.fromHSV(0,0,1),Visible=true,ZIndex=4});
                                                                targetRef4.valSquare=targetRef4:draw((metaRef5[2][metaRef5[1]]),{Position=targetRef4.hsvOutline.Position+temp1(1,1),Size=temp1(166,166),Color=Color3.fromHSV(0,1,0),Visible=true,ZIndex=4});
                                                                for ctx=1,2 do
                                                                    local targetRef=ctx==1 and"satSquare"or"valSquare";
                                                                    local targetRef=Instance.new("UIGradient",targetRef4[ctx==1 and'satSquare'or"valSquare"]._data.drawings.box);
                                                                    targetRef.Transparency=NumberSequence.new(0,1);
                                                                    if ctx==2 then
                                                                        targetRef.Rotation=270;
                                                                    end;
                                                                end;
                                                                targetRef4.hsvButtonOutline=targetRef4:draw((metaRef5[2][metaRef5[1]]),{Position=targetRef8+temp1(targetRef*166-2,(1-targetRef7)*166-2),Size=temp1(5,5),Filled=false,Thickness=1,Color=targetRef6[2][targetRef6[1]].theme.outline,Visible=true,ZIndex=4});
                                                                targetRef4.hsvButton=targetRef4:draw((metaRef5[2][metaRef5[1]]),{Position=targetRef4.hsvButtonOutline.Position+temp1(1,1),Size=temp1(3,3),Filled=false,Thickness=1,Color=Color3.new(1,1,1),Visible=true,ZIndex=4});
                                                                targetRef4.hueButtonOutline=targetRef4:draw((metaRef5[2][metaRef5[1]]),{Position=targetRef4.hue.Position+temp1(-3.0,(1-ctx)*166-3),Size=temp1(16,5),Filled=false,Thickness=1,Color=targetRef6[2][targetRef6[1]].theme.outline,Visible=true,ZIndex=4});
                                                                targetRef4.hueButton=targetRef4:draw((metaRef5[2][metaRef5[1]]),{Position=targetRef4.hueButtonOutline.Position+temp1(1,1),Size=temp1(14,3),Filled=false,Thickness=1,Color=Color3.new(1,1,1),Visible=true,ZIndex=4});
                                                                targetRef4.valueButtonOutline=targetRef4:draw((metaRef5[2][metaRef5[1]]),{Position=targetRef4.valuebar.Position+temp1(targetRef7*166-3,-3.0),Size=temp1(5,16),Filled=false,Thickness=1,Color=targetRef6[2][targetRef6[1]].theme.outline,Visible=true,ZIndex=4});
                                                                targetRef4.valueButton=targetRef4:draw((metaRef5[2][metaRef5[1]]),{Position=targetRef4.valueButtonOutline.Position+temp1(1,1),Size=temp1(3,14),Filled=false,Thickness=1,Color=Color3.new(1,1,1),Visible=true,ZIndex=4});
                                                                metaRef.picker=targetRef4;
                                                                w=metaRef;
                                                                return;
                                                            end;
                                                        end;
                                                        temp6:SetValue(not temp6.value);elseif temp6.type=='slider'then
                                                        temp11=temp6;elseif temp6.type=='dropdown'then
                                                        temp12=temp6;
                                                        temp6.optionDrawings={};
                                                        for ctx=1,#temp6.options do
                                                            local targetRef={};
                                                            targetRef.outline=temp2:draw((metaRef5[2][metaRef5[1]]),{Position=temp6.buttonoutline.Position+temp1(0,ctx*17),Size=temp1(213,18),Color=targetRef6[2][targetRef6[1]].theme.outline,Visible=true,ZIndex=4},"outline");
                                                            targetRef.button=temp2:draw((metaRef5[2][metaRef5[1]]),{Position=targetRef.outline.Position+temp1(1,1),Size=temp1(211,16),Color=targetRef6[2][targetRef6[1]].theme.background,Visible=true,ZIndex=4},"background");
                                                            targetRef.valuetext=temp2:draw((metaRef2[2][metaRef2[1]]),{Position=targetRef.button.Position+temp1(6,0),Size=14,Color=targetRef6[2][targetRef6[1]].theme.text,Text=temp6.options[ctx],Visible=true,ZIndex=4},"text");
                                                            temp6.optionDrawings[ctx]=targetRef;
                                                        end;elseif temp6.type=="button"then
                                                        if temp6.callback then
                                                            temp6.callback();
                                                        end;elseif temp6.type=="textbox"then
                                                        c=temp6;
                                                        temp6.valuetext.Text="";
                                                    end;
                                                end;
                                                targetRef4=targetRef4+temp6.height;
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
    function targetRef8.new(targetRef,metaRef,targetRef4,metaRef5,targetRef6)
        metaRef=metaRef or{};
        local targetRef8={};
        local metaRef2={model=targetRef,parts=targetRef8,properties=metaRef,ignore=targetRef6,hide=(type(targetRef4)=="table"and targetRef4)};
        local targetRef4=targetRef:GetDescendants();
        table.insert(targetRef4,targetRef);
        table.insert(ctx,metaRef2);
        local function targetRef6()
            table.remove(ctx,table.find(ctx,metaRef2));
        end;
        local function ctx(ctx)
            if ctx:IsA("BasePart")then
                table.insert(targetRef8,ctx);elseif metaRef5 and(ctx.ClassName=='Decal'or ctx.ClassName=="Texture")then
                ctx:Destroy();
            end;
        end;
        for targetRef,targetRef in targetRef4 do
            ctx(targetRef);
        end;
        table.insert(targetRef7,targetRef.DescendantAdded:Connect(ctx));
        return metaRef,targetRef6;
    end;
    table.insert(targetRef7,game:GetService("RunService").RenderStepped:Connect(function()
        for ctx,ctx in ctx do
            if ctx.model:IsDescendantOf(workspace)then
                for targetRef,targetRef in ctx.parts do
                    if ctx.hide and table.find(ctx.hide,targetRef)then
                        targetRef.Transparency=1;elseif targetRef.Transparency<1 or ctx.ignore then
                        for ctx,metaRef in ctx.properties do
                            if ctx=="Color"and targetRef:IsA("SpecialMesh")then
                                targetRef.VertexColor=Vector3.new(metaRef.metaRef*1.2,metaRef.G*1.2,metaRef.targetRef7*1.2);
                            end;
                            targetRef[ctx]=metaRef;
                        end;
                    end;
                end;
            end;
        end;
    end));end;
end

local function healthHook()
    local ctx=game:GetService('HttpService');
    if not isfolder(const0)then
        makefolder(const0);
    end;
    if not isfolder(const0.."/configs")then
        makefolder(const0..'/configs');
    end;
    if not isfolder(const0..'/cache')then
        makefolder(const0.."/cache");
    end;
    if not isfile(const0..'/cache/servers.json')then
        writefile(const0.."/cache/servers.json",ctx:JSONEncode({}));
    end;
    if not isfolder(const0..'/sounds')then
        makefolder(const0..'/sounds');
        task.delay(1,function()
            for ctx,const6 in{["roblox hit"]='https://www.myinstants.com/media/sounds/roblox-death-sound_ytkBL7X.mp3',['minecraft hit']="https://www.myinstants.com/media/sounds/steve-old-hurt-sound_XKZxUk4.mp3",["discord"]="https://www.myinstants.com/media/sounds/discord-notification.mp3",["taco bell"]='https://www.myinstants.com/media/sounds/taco-bell-bong-sfx.mp3',['bye bye']='https://www.myinstants.com/media/sounds/bye-bye-see-ya-later-audiotrimmer.mp3',['hit marker']='https://www.myinstants.com/media/sounds/hitmarker_2.mp3',['punch']='https://www.myinstants.com/media/sounds/punch-gaming-sound-effect-hd_RzlG1GE.mp3',['minecraft bow']='https://www.myinstants.com/media/sounds/bow_shoot.mp3',['fart']="https://www.myinstants.com/media/sounds/fart-moan3.mp3",['cum']='https://www.myinstants.com/media/sounds/splooge-sound.mp3',["moan"]="https://www.myinstants.com/media/sounds/anime-ahh.mp3",['goofy']="https://www.myinstants.com/media/sounds/goofy-ahh-sounds.mp3"}do
                writefile(const0.."/sounds/"..ctx..'.mp3',game:HttpGet(const6,true));
                task.wait(1);
            end;
        end);
    end;
    local _={};
    local temp1={'None'};
    local temp2=true;
    task.spawn(function()
        while temp2 do
            for ctx=1,#temp1 do
                temp1[ctx]=nil;
            end;
            table.insert(temp1,'None');
            for ctx,ctx in listfiles(const0.."/sounds")do
                local const6=string.split(ctx,"sounds");
                ctx=string.sub(const6[2],2,string.len(ctx));
                table.insert(temp1,ctx);
                if not const1[ctx]and pcall(getcustomasset,const0.."/sounds/"..ctx)then
                    const1[ctx]=getcustomasset(const0..'/sounds/'..ctx);
                end;
            end;
            for ctx=1,#_ do
                _[ctx]=nil;
            end;
            for const6,const6 in listfiles(const0..'/chat spam lists')do
                const6=string.gsub(string.gsub(const6,const0.."/chat spam lists/",""),const0..'\\chat spam lists\92',"");
                table.insert(_,const6);
                if not const2[const6]then
                    const2[const6]=ctx:JSONDecode(readfile(const0..'/chat spam lists/'..const6));
                end;
            end;
            task.wait(3);
        end;
    end);
    if not isfolder(const0..'/chat spam lists')then
        makefolder(const0..'/chat spam lists');
    end;
    if not isfile(const0.."/chat spam lists/default.txt")then
        writefile(const0.."/chat spam lists/default.txt",ctx:JSONEncode({"but doctor prognosis: OWNED",'but doctor results: \240\159\148\165',"looks like you need to talk to your doctor",'speak to your doctor about this one',"but analysis: PWNED","but diagnosis: OWND"}));
    end;
    local const1=isfile(const0..'/cache/lastfile.json');
    if not const1 then
        writefile(const0..'/cache/lastfile.json',ctx:JSONEncode({}));
    end;
    local const2;
    local temp3=isfile(const0..'/cache/settings.json');
    if not temp3 then
        writefile(const0.."/cache/settings.json",ctx:JSONEncode({}));
    else
        const2=ctx:JSONDecode(readfile(const0..'/cache/settings.json'));
    end;
    local temp5;
    if isfile(const0.."/theme.json")then
        local const6=ctx:JSONDecode(readfile(const0..'/theme.json'));
        temp5=const6.Title;
        const3[2][const3[1]].theme={accent=Color3.fromRGB(table.unpack(const6['Accent Color'])),text=Color3.fromRGB(table.unpack(const6["Text Color"])),background=Color3.fromRGB(table.unpack(const6['Background Color'])),lightbackground=Color3.fromRGB(table.unpack(const6['Light Background Color'])),hidden=Color3.fromRGB(table.unpack(const6["Hidden Color"])),hiddenText=Color3.fromRGB(table.unpack(const6["Hidden Text Color"])),outline=Color3.fromRGB(table.unpack(const6["Outline Color"]))};
    else
        local const6={['Title']=const4,['Accent Color']={127,72,163},["Text Color"]={255,255,255},["Background Color"]={35,35,35},["Light Background Color"]={50,50,50},["Hidden Color"]={26,26,26},["Hidden Text Color"]={200,200,200},["Outline Color"]={0,0,0}};
        writefile(const0.."/theme.json",ctx:JSONEncode(const6));
    end;
    local temp4=const3[2][const3[1]]:CreateMenu(temp5 or const4,not temp3 or const5 or const2.open,temp3 and const2.index or 1);
    const3[2][const3[1]].GetValue=temp4.GetValue;
    const3[2][const3[1]].sectionIndexes=temp4.sectionIndexes;
    local function const3()
        local ctx={};
        for const6,const6 in listfiles(const0..'/configs')do
            table.insert(ctx,table.pack(string.gsub(string.gsub(string.gsub(const6,".json",''),const0..'/configs/',''),const0.."\\configs\92",''))[1]);
        end;
        return ctx;
    end;
    local function const5(ctx)
        for ctx,const6 in ctx do
            local const1,const3=table.unpack(string.split(ctx,'%%'));
            if type(const6)=='table'then
                const6=Color3.new(table.unpack(const6));
            end;
            temp4:SetValue(const1,const3,const6);
        end;
    end;
    local function const2(const6,const1)
        writefile(const6,ctx:JSONEncode(const1));
    end;
    local function const4()
        local ctx={};
        for const6,const1 in temp4.sectionIndexes do
            const6=const6.."%%";
            for const1,const3 in const1.flags do
                local const0=const3.value;
                if typeof(const0)=="Color3"then
                    const0={const0.const1,const0.G,const0.const7};
                end;
                ctx[const6..const1]=const0;
            end;
        end;
        return ctx;
    end;
    local function temp3(const1)
        return function(const3)
            if const3~=nil then
                local const6=ctx:JSONDecode(readfile(const0..'/cache/lastfile.json'));
                local ctx={};
                const6[const1]=const3;
                for const6,const6 in temp4.keybinds do
                    local const1,const3=table.unpack(const6);
                    table.insert(ctx,{const3.toggle.section.name.."%%"..const3.toggle.name,const1});
                end;
                const6["Keybinds"]=ctx;
                const2(const0..'/cache/lastfile.json',const6);
            end;
            local ctx=const6[const1];
            if ctx then
                ctx(const3);
            end;
        end;
    end;
    temp4.updateCache=function()
        const2(const0.."/cache/settings.json",{open=temp4.open,index=temp4.tabIndex});
    end;
    local temp5=temp4:CreateTab("Legit");
    local temp6=temp4:CreateTab('Rage');
    local temp7=temp4:CreateTab('Visuals');
    local temp8=temp4:CreateTab("Misc");
    local temp9=temp4:CreateTab("Settings");
    local temp10=temp5:CreateSection("Aim Bot",false,"half");
    local temp11=temp10:AddSection('FOV Settings',false,"half");
    local temp12=temp5:CreateSection("Silent Aim",true,'half');
    local temp13=temp5:CreateSection("Backtracking",false,'half');
    local temp14=temp13:AddSection("Hit Boxes");
    local temp15=temp5:CreateSection('Gun Mods',true,'half');
    local temp5=temp6:CreateSection('Rage Bot',false,"half");
    local temp16=temp6:CreateSection('Knife Bot',false,"half");
    local temp17=temp6:CreateSection("Anti Aim",true,"whole");
    local temp6=temp7:CreateSection('Enemy ESP',false,"whole");
    local temp18=temp7:CreateSection("Chams",true,"half");
    local temp19=temp18:AddSection("More Chams");
    local e=temp18:AddSection('World Visuals');
    local temp20=temp7:CreateSection('Third Person',true,'half');
    local temp7=temp20:AddSection("Crosshair");
    local temp21=temp8:CreateSection('Movement',false,"half");
    local temp22=temp8:CreateSection("Sounds",false,"half");
    local temp23=temp8:CreateSection('Tweaks',true,'third');
    local temp24=temp8:CreateSection("Chat Spam",true,'third');
    local temp25=temp8:CreateSection("Server Hopper",true,"third");
    temp10:AddToggle((const7[2][const7[1]]),false,temp3("Aim Bot%%Enabled")):AddKeyBind(nil,'Key Bind');
    temp10:AddToggle('Visible Check',false,temp3('Aim Bot%%Visible Check'));
    temp10:AddSlider('Smoothness',0,0,0.99,0.01,'x',temp3("Aim Bot%%Smoothness"));
    temp10:AddDropdown('Target Part','Head',{'Head','Torso'},temp3("Aim Bot%%Target Part"));
    temp10:AddToggle("Use FOV",false,temp3('Aim Bot%%Use FOV'));
    temp10:AddSlider("FOV Radius",300,2,1000,1,'px',temp3("Aim Bot%%FOV Radius"));
    temp10:AddToggle('Show FOV Circle',false,temp3('Aim Bot%%Show FOV Circle')):AddKeyBind(nil,"FOV Key Bind"):AddColorPicker("FOV Circle Color",Color3.new(1,1,1),temp3('Aim Bot%%FOV Circle Color'));
    temp10:AddToggle('Use Dead FOV',false,temp3("Aim Bot%%Use Dead FOV"));
    temp10:AddSlider("Dead FOV Radius",100,1,1000,1,"px",temp3('Aim Bot%%Dead FOV Radius'));
    temp10:AddToggle('Show Dead FOV Circle',false,temp3("Aim Bot%%Show Dead FOV Circle")):AddKeyBind(nil,'Dead FOV Key Bind'):AddColorPicker("Dead FOV Circle Color",Color3.new(1,1,1),temp3("Aim Bot%%Dead FOV Circle Color"));
    temp11:AddToggle("FOV Follows Recoil",false,temp3("FOV Settings%%FOV Follows Recoil"));
    temp11:AddToggle('Dynamic FOV',false,temp3('FOV Settings%%Dynamic FOV'));
    temp11:AddSlider("Circle Opacity",100,1,100,1,"%",temp3("FOV Settings%%Circle Opacity"));
    temp11:AddToggle("Fill Circles",false,temp3('FOV Settings%%Fill Circles'));
    temp12:AddToggle((const7[2][const7[1]]),false,temp3("Silent Aim%%Enabled")):AddKeyBind(nil,'Key Bind');
    temp12:AddToggle("Visible Check",false,temp3('Silent Aim%%Visible Check'));
    temp12:AddSlider('Hit Chance',100,1,100,1,'%',temp3("Silent Aim%%Hit Chance"));
    temp12:AddSlider('Head Shot Chance',100,0,100,1,"%",temp3('Silent Aim%%Head Shot Chance'));
    temp12:AddToggle('Use FOV',false,temp3('Silent Aim%%Use FOV'));
    temp12:AddSlider("FOV Radius",300,2,1000,1,"px",temp3("Silent Aim%%FOV Radius"));
    temp12:AddToggle('Show FOV Circle',false,temp3("Silent Aim%%Show FOV Circle")):AddKeyBind(nil,"FOV Key Bind"):AddColorPicker("FOV Circle Color",Color3.new(1,1,1),temp3('Silent Aim%%FOV Circle Color'));
    temp12:AddToggle("Use Dead FOV",false,temp3("Silent Aim%%Use Dead FOV"));
    temp12:AddSlider("Dead FOV Radius",100,1,1000,1,'px',temp3('Silent Aim%%Dead FOV Radius'));
    temp12:AddToggle("Show Dead FOV Circle",false,temp3('Silent Aim%%Show Dead FOV Circle')):AddKeyBind(nil,"Dead FOV Key Bind"):AddColorPicker('Dead FOV Circle Color',Color3.new(1,1,1),temp3('Silent Aim%%Dead FOV Circle Color'));
    temp14:AddToggle((const7[2][const7[1]]),false,temp3('Hit Boxes%%Enabled')):AddKeyBind(nil,'Key Bind'):AddColorPicker("Color",Color3.new(0.1,0.1,1),temp3("Hit Boxes%%Color"));
    temp14:AddDropdown("Hit Part","Head",{"Head","Torso"},temp3('Hit Boxes%%Hit Part'));
    temp14:AddSlider('Size',12,1,12,1," Studs",temp3('Hit Boxes%%Size'));
    temp14:AddSlider('Transparency',50,0,100,1,"%",temp3("Hit Boxes%%Transparency"));
    temp14:AddDropdown('Material',"SmoothPlastic",{"ForceField","SmoothPlastic",'Glass'},temp3('Hit Boxes%%Material'));
    temp13:AddToggle((const7[2][const7[1]]),false,temp3("Backtracking%%Enabled")):AddKeyBind(nil,'Key Bind'):AddColorPicker("Character Color",Color3.new(0.1,0.1,1),temp3('Backtracking%%Characters Color'));
    temp13:AddSlider('Refresh Rate',2,1,10,1,' Characters/Second',temp3('Backtracking%%Refresh Rate'));
    temp13:AddSlider('Character Duration',1,0.1,1,0.1,' Seconds',temp3("Backtracking%%Character Duration"));
    temp13:AddSlider('Character Transparency',50,0,100,1,'%',temp3("Backtracking%%Character Transparency"));
    temp13:AddDropdown('Character Material','ForceField',{"ForceField",'SmoothPlastic',"Glass"},temp3("Backtracking%%Character Material"));
    temp13:AddToggle('Clone Character',true,temp3("Backtracking%%Clone Character"));
    temp15:AddToggle("No Recoil",false,temp3("Gun Mods%%No Recoil"));
    temp15:AddToggle('No Spread',false,temp3('Gun Mods%%No Spread'));
    temp15:AddToggle('Small Crosshair',false,temp3('Gun Mods%%Small Crosshair'));
    temp15:AddToggle('No Crosshair',false,temp3("Gun Mods%%No Crosshair"));
    temp15:AddToggle('No Sniper Scope',false,temp3("Gun Mods%%No Sniper Scope"));
    temp15:AddToggle('No Camera Sway',false,temp3("Gun Mods%%No Camera Sway"));
    temp15:AddToggle('No Walk Sway',false,temp3("Gun Mods%%No Walk Sway"));
    temp15:AddToggle('No Gun Sway',false,temp3("Gun Mods%%No Gun Sway"));
    temp5:AddToggle((const7[2][const7[1]]),false,temp3("Rage Bot%%Enabled")):AddKeyBind(nil,"Key Bind");
    temp5:AddToggle("Shoot Effects",false,temp3("Rage Bot%%Shoot Effects"));
    temp5:AddToggle("Fire Position Scanning",false,temp3('Rage Bot%%Fire Position Scanning'));
    temp5:AddSlider('Fire Position Offset',9,1,10,0.5,' Studs',temp3("Rage Bot%%Fire Position Offset"));
    temp5:AddToggle("Hit Position Scanning",false,temp3('Rage Bot%%Hit Position Scanning'));
    temp5:AddSlider("Hit Position Offset",6,1,10,0.5,' Studs',temp3('Rage Bot%%Hit Position Offset'));
    temp5:AddToggle("Firerate",false,temp3("Rage Bot%%Firerate"));
    temp5:AddToggle('Only Shoot Target Status',false,temp3("Rage Bot%%Only Shoot Target Status")):AddKeyBind(nil,'Target Key Bind');
    temp5:AddToggle('Whitelist Friendly Status',true,temp3("Rage Bot%%Whitelist Friendly Status")):AddKeyBind(nil,'Friendly Key Bind');
    temp16:AddToggle("Kill All Enabled",false,temp3("Knife Bot%%Kill All Enabled")):AddKeyBind(nil,'Key Bind');
    temp16:AddToggle("Only When Holding Knife",false,temp3("Knife Bot%%Only When Holding Knife"));
    temp16:AddToggle('Only Kill Target Status',false,temp3("Knife Bot%%Only Kill Target Status")):AddKeyBind(nil,'Terget Key Bind');
    temp16:AddToggle('Whitelist Friendly Status',true,temp3('Knife Bot%%Whitelist Friendly Status')):AddKeyBind(nil,"Friendly Key Bind");
    temp17:AddToggle((const7[2][const7[1]]),false,temp3('Anti Aim%%Enabled'));
    temp17:AddToggle('Yaw',false,temp3("Anti Aim%%Yaw"));
    temp17:AddSlider('Yaw Amount',180,0,360,1," Degrees",temp3('Anti Aim%%Yaw Amount'));
    temp17:AddDropdown('Yaw Mode','Relative',{"Relative","Absolute"},temp3('Anti Aim%%Yaw Mode'));
    temp17:AddToggle('Pitch',false,temp3("Anti Aim%%Pitch"));
    temp17:AddSlider("Pitch Amount",0,0,180,1," Degrees",temp3("Anti Aim%%Pitch Amount"));
    temp17:AddDropdown("Pitch Mode",'Relative',{"Relative",'Absolute'},temp3("Anti Aim%%Pitch Mode"));
    temp17:AddToggle('Spin Bot',false,temp3("Anti Aim%%Spin Bot"));
    temp17:AddSlider("Spin Speed",180,0,1800,1," Degrees/Second",temp3('Anti Aim%%Spin Speed'));
    temp17:AddDropdown("Spin Direction","Right",{"Left",'Right'},temp3("Anti Aim%%Spin Direction"));
    temp17:AddToggle('Jitter',false,temp3("Anti Aim%%Jitter"));
    temp17:AddSlider('Jitter Speed',6,0,12,1," Shakes/Second",temp3('Anti Aim%%Jitter Speed'));
    temp17:AddToggle('Force Stance',false,temp3('Anti Aim%%Force Stance'));
    temp17:AddDropdown('Set Stance',"Prone",{'Stand','Crouch','Prone'},temp3("Anti Aim%%Set Stance"));
    temp6:AddToggle((const7[2][const7[1]]),true,temp3("Enemy ESP%%Enabled")):AddKeyBind(nil,"Key Bind");
    temp6:AddToggle('Boxes',false,temp3('Enemy ESP%%Boxes')):AddColorPicker('Box Color',Color3.fromRGB(0,255,255),temp3("Enemy ESP%%Box Color"));
    temp6:AddSlider('Box Opacity',100,1,100,1,'%',temp3("Enemy ESP%%Box Opacity"));
    temp6:AddToggle("Box Outlines",false,temp3('Enemy ESP%%Box Outlines')):AddColorPicker("Box Outline Color",Color3.fromRGB(0,0,0),temp3('Enemy ESP%%Box Outline Color'));
    temp6:AddSlider('Box Outline Opacity',100,1,100,1,"%",temp3("Enemy ESP%%Box Outline Opacity"));
    temp6:AddToggle('Fill Boxes',false,temp3("Enemy ESP%%Fill Boxes")):AddColorPicker("Box Inside Color",Color3.fromRGB(0,255,255),temp3("Enemy ESP%%Box Inside Color"));
    temp6:AddSlider("Box Inside Opacity",100,1,100,1,"%",temp3('Enemy ESP%%Box Inside Opacity'));
    temp6:AddToggle('Health Bar',false,temp3("Enemy ESP%%Health Bar")):AddColorPicker('Damage Color',Color3.fromRGB(255,0,0),temp3("Enemy ESP%%Damage Color")):AddColorPicker("Health Color",Color3.fromRGB(0,255,0),temp3('Enemy ESP%%Health Color'));
    temp6:AddToggle("Health Bar Outline",false,temp3('Enemy ESP%%Health Bar Outline')):AddColorPicker("Health Outline Color",Color3.fromRGB(0,0,0),temp3("Enemy ESP%%Health Outline Color"));
    temp6:AddToggle('Tracers',false,temp3('Enemy ESP%%Tracers')):AddColorPicker("Tracer Color",Color3.fromRGB(0,255,255),temp3('Enemy ESP%%Tracer Color'));
    temp6:AddSlider("Tracer Opacity",100,1,100,1,'%',temp3("Enemy ESP%%Tracer Opacity"));
    temp6:AddToggle("Tracer Outlines",false,temp3("Enemy ESP%%Tracer Outlines")):AddColorPicker('Tracer Outline Color',Color3.fromRGB(0,0,0),temp3("Enemy ESP%%Tracer Outline Color"));
    temp6:AddSlider("Tracer Outlines Opacity",100,1,100,1,"%",temp3("Enemy ESP%%Tracer Outlines Opacity"));
    temp6:AddDropdown("Tracer Origin",'Bottom',{'Middle',"Top","Bottom"},temp3("Enemy ESP%%Tracer Origin"));
    temp6:AddToggle('Names',false,temp3('Enemy ESP%%Names')):AddColorPicker('Names Color',Color3.fromRGB(255,255,255),temp3('Enemy ESP%%Names Color'));
    temp6:AddToggle("Weapons",false,temp3("Enemy ESP%%Weapons")):AddColorPicker("Weapons Color",Color3.fromRGB(255,255,255),temp3("Enemy ESP%%Weapons Color"));
    temp6:AddToggle("Distances",false,temp3("Enemy ESP%%Distances")):AddColorPicker('Distances Color',Color3.fromRGB(255,255,255),temp3('Enemy ESP%%Distances Color'));
    temp6:AddToggle('Health Percents',false,temp3('Enemy ESP%%Health Percents')):AddColorPicker('Health Number Color',Color3.fromRGB(255,255,255),temp3("Enemy ESP%%Health Number Color"));
    temp6:AddToggle('Text Outlines',true,temp3('Enemy ESP%%Text Outlines')):AddColorPicker('Text Outline Color',Color3.fromRGB(0,0,0),temp3('Enemy ESP%%Text Outline Color'));
    temp6:AddToggle("Highlight Chams",false,temp3("Enemy ESP%%Highlight Chams")):AddColorPicker('Highlight Outline Color',Color3.fromRGB(0,0,0),temp3('Enemy ESP%%Highlight Outline Color')):AddColorPicker('Highlight Fill Color',Color3.fromRGB(0,0,255),temp3("Enemy ESP%%Highlight Fill Color"));
    temp6:AddSlider("Highlight Fill Transparency",50,0,100,1,'%',temp3("Enemy ESP%%Highlight Fill Opacity"));
    temp6:AddSlider("Highlight Outline Transparency",0,0,100,1,"%",temp3("Enemy ESP%%Highlight Outline Opacity"));
    temp6:AddToggle("Highlight Visible Check",false,temp3('Enemy ESP%%Highlight Visible Check'));
    temp18:AddToggle('Arm Chams',false,temp3('Chams%%Arm Chams')):AddColorPicker('Arm Color',Color3.new(0.1,0.1,1),temp3('Chams%%Arm Color'));
    temp18:AddSlider("Arm Transparency",50,0,100,1,"%",temp3('Chams%%Arm Transparency'));
    temp18:AddDropdown('Arm Material',"ForceField",{"ForceField","SmoothPlastic","Glass"},temp3('Chams%%Arm Material'));
    temp18:AddToggle("Gun Chams",false,temp3("Chams%%Gun Chams")):AddColorPicker('Gun Color',Color3.new(0.1,0.1,1),temp3('Chams%%Gun Color'));
    temp18:AddSlider("Gun Transparency",50,0,100,1,'%',temp3("Chams%%Gun Transparency"));
    temp18:AddDropdown('Gun Material','ForceField',{'ForceField','SmoothPlastic','Glass'},temp3('Chams%%Gun Material'));
    temp19:AddToggle("Third Person Character Chams",false,temp3("More Chams%%Third Person Character Chams")):AddColorPicker('Character Color',Color3.new(0.1,0.1,1),temp3('More Chams%%Character Color'));
    temp19:AddSlider("Character Transparency",50,0,100,1,"%",temp3('More Chams%%Character Transparency'));
    temp19:AddDropdown("Character Material",'ForceField',{'ForceField',"SmoothPlastic","Glass"},temp3('More Chams%%Character Material'));
    e:AddToggle('Ambient',false,temp3("World Visuals%%Ambient")):AddKeyBind(nil,"Ambient Key Bind"):AddColorPicker("Ambient Color",Color3.new(0.1,0.1,1),temp3('World Visuals%%Ambient Color'));
    e:AddToggle("Bullet Tracers",false,temp3("World Visuals%%Bullet Tracers")):AddKeyBind(nil,'Tracers Key Bind'):AddColorPicker('Color One',Color3.new(0.1,0.1,1),temp3('World Visuals%%Color One')):AddColorPicker("Color Two",Color3.new(1,0.9,0.9),temp3('World Visuals%%Color Two'));
    e:AddSlider("Tracers Size",0.1,0.05,3,0.05,' Studs',temp3("World Visuals%%Tracers Size"));
    e:AddSlider('Tracers Transparency',50,0,100,1,'%',temp3("World Visuals%%Tracers Transparency"));
    e:AddDropdown("Tracers Material",'ForceField',{'ForceField','SmoothPlastic','Glass'},temp3("World Visuals%%Tracers Material"));
    e:AddToggle('Impact Points',false,temp3('World Visuals%%Impact Points')):AddKeyBind(nil,'Points Key Bind'):AddColorPicker("Points Color",Color3.new(0.1,0.1,1),temp3("World Visuals%%Points Color"));
    e:AddSlider('Points Transparency',50,0,100,1,"%",temp3('World Visuals%%Points Transparency'));
    e:AddDropdown('Points Material',"ForceField",{'ForceField','SmoothPlastic',"Glass"},temp3("World Visuals%%Points Material"));
    e:AddSlider('Duration',4,1,5,0.5," Seconds",temp3('World Visuals%%Duration'));
    temp20:AddToggle((const7[2][const7[1]]),false,temp3("Third Person%%Enabled")):AddKeyBind(nil,'Key Bind');
    temp20:AddToggle('Show Character',false,temp3("Third Person%%Show Character"));
    temp20:AddToggle('Show Character While Aiming',false,temp3("Third Person%%Show Character While Aiming"));
    temp20:AddSlider("Camera Offset X",0,-20.0,20,1," Studs",temp3("Third Person%%Camera Offset X"));
    temp20:AddSlider("Camera Offset Y",0,-20.0,20,1," Studs",temp3('Third Person%%Camera Offset Y'));
    temp20:AddSlider("Camera Offset Z",7,-20.0,20,1," Studs",temp3('Third Person%%Camera Offset Z'));
    temp20:AddToggle('Camera Offset Always Visible',true,temp3('Third Person%%Camera Offset Always Visible'));
    temp20:AddToggle("Apply Anti Aim To Character",true,temp3("Third Person%%Apply Anti Aim To Character"));
    temp7:AddToggle((const7[2][const7[1]]),false,temp3('Crosshair%%Enabled')):AddKeyBind(nil,"Key Bind"):AddColorPicker("Crosshair Color",Color3.new(0.1,0.1,1),temp3("Crosshair%%Crosshair Color"));
    temp7:AddToggle("Show Dot",false,temp3('Crosshair%%Show Dot'));
    temp7:AddToggle("Follow Recoil",false,temp3('Crosshair%%Follow Recoil'));
    temp7:AddSlider('X Size',10,1,50,1," px",temp3("Crosshair%%X Size"));
    temp7:AddSlider('Y Size',10,1,50,1," px",temp3('Crosshair%%Y Size'));
    temp7:AddSlider("X Space",10,1,50,1," px",temp3("Crosshair%%X Space"));
    temp7:AddSlider("Y Space",10,1,50,1," px",temp3("Crosshair%%Y Space"));
    temp7:AddSlider("Spin Speed",0,0,3,0.05,' Spins/Second',temp3("Crosshair%%Spin Speed"));
    temp7:AddToggle('Rainbow Crosshair',false,temp3('Crosshair%%Rainbow Crosshair'));
    temp7:AddSlider('Rainbow Speed',0.5,0,3,0.05," Rainbows/Second",temp3("Crosshair%%Rainbow Speed"));
    temp21:AddToggle('Walk Speed',false,temp3('Movement%%Walk Speed')):AddKeyBind(nil,"Walk Bind");
    temp21:AddSlider('Set Speed',50,10,250,1,' Studs/Second',temp3('Movement%%Set Speed'));
    temp21:AddToggle('Jump Power',false,temp3("Movement%%Jump Power")):AddKeyBind(nil,'Jump Bind');
    temp21:AddSlider("Height Addition",10,1,15,1,' Studs',temp3("Movement%%Height Addition"));
    temp21:AddToggle("No Fall Damage",false,temp3('Movement%%No Fall Damage'));
    temp21:AddToggle("Bunny Hop",false,temp3('Movement%%Bunny Hop')):AddKeyBind(nil,'BHop Bind');
    temp21:AddToggle("Only While Jumping",true,temp3("Movement%%Only While Jumping"));
    temp21:AddToggle('Fly',false,temp3('Movement%%Fly')):AddKeyBind(nil,"Fly Bind");
    temp21:AddSlider('Fly Speed',50,10,250,1,' Studs/Second',temp3("Movement%%Fly Speed"));
    temp22:AddDropdown("Shoot Sound",'None',temp1,temp3("Sounds%%Shoot Sound"));
    temp22:AddDropdown('Hit Sound',"None",temp1,temp3("Sounds%%Hit Sound"));
    temp22:AddDropdown('Kill Sound',"None",temp1,temp3('Sounds%%Kill Sound'));
    temp22:AddDropdown("Got Hit Sound","None",temp1,temp3("Sounds%%Got Hit Sound"));
    temp22:AddDropdown('Glass Breaking Sound','None',temp1,temp3("Sounds%%Glass Breaking Sound"));
    temp22:AddDropdown("Footstep Sound",'None',temp1,temp3('Sounds%%Footstep Sound'));
    temp23:AddToggle('Custom Kill Notification',false,temp3("Tweaks%%Custom Kill Notification"));
    temp23:AddTextBox('Notification Text',"Furry Killed!",temp3("Tweaks%%Notification Text"));
    temp23:AddButton("Unlock All Attachments",temp3('Tweaks%%Unlock All Attachments'));
    temp23:AddButton("Unlock All Knives",temp3('Tweaks%%Unlock All Knives'));
    temp23:AddButton("Unlock All Camos",temp3("Tweaks%%Unlock All Camos"));
    temp23:AddButton('Unlock All',temp3("Tweaks%%Unlock All"));
    temp24:AddToggle((const7[2][const7[1]]),false,temp3("Chat Spam%%Enabled")):AddKeyBind(nil,'Key Bind');
    temp24:AddDropdown("Spam List","default.txt",_,temp3("Chat Spam%%Spam List"));
    temp24:AddSlider("Spam Delay",2.51,2.51,5,0.01," Seconds",temp3("Chat Spam%%Spam Delay"));
    temp24:AddToggle("Team Chat",false,temp3('Chat Spam%%Team Chat'));
    temp25:AddToggle("Server Hop On Votekick",false,temp3("Server Hopper%%Server Hop On Votekick"));
    temp25:AddButton('Server Hop',temp3('Server Hopper%%Server Hop'));
    temp25:AddButton('Rejoin',temp3('Server Hopper%%Rejoin'));
    temp25:AddButton('Copy Join Script',temp3('Server Hopper%%Copy Join Script'));
    temp25:AddButton("Clear Cached Servers",temp3("Server Hopper%%Clear Cached Servers"));
    temp9:CreatePlayerList({"Friendly","Target"},{status=function(ctx,const6)
        const8[ctx]=const6;
    end,votekick=function(ctx)
    end,spectate=function(ctx)
    end});
    local const7=temp9:CreateSection("Cheat Settings",false,'third');
    local const8=temp9:CreateSection('Configuration',true,'third');
    const7:AddToggle('Save Last Config',true,temp3('Cheat Settings%%Save Last Config'));
    const7:AddToggle("Show Keybind List",false,temp3('Cheat Settings%%Show Keybind List'));
    const7:AddToggle('Show Key Name',false,temp3('Cheat Settings%%Show Key Name'));
    const7:AddButton('Unload',function()
        const9[2][const9[1]]();
        temp2=false;
        for ctx,ctx in game:GetService('CoreGui'):GetChildren()do
            if ctx.Name=='Drawing API By iRay'then
                ctx:Destroy();
            end;
        end;
        for ctx,ctx in const10 do
            pcall(function()
                ctx:Disconnect();
            end);
        end;
    end);
    local const7=const8:AddDropdown('Config List',"Config",const3(),temp3('Configuration%%Config List'));
    const8:AddButton('Load Config',temp3('Configuration%%Load Config'));
    const8:AddButton("Update Config List",temp3('Configuration%%Update Config List'));
    const8:AddTextBox('Config Name',"New Config",temp3('Configuration%%Config Name'));
    const8:AddButton('Save Config',temp3("Configuration%%Save Config"));
    const6["Cheat Settings%%Show Keybind List"]=function(ctx)
        if ctx then
            task.delay(0.05,function()
                temp4:CreateKeyList(temp4:GetValue('Cheat Settings',"Show Key Name"));
            end);elseif temp4.DestroyKeyList then
            temp4:DestroyKeyList();
        end;
    end;
    const6["Cheat Settings%%Show Key Name"]=function(ctx)
        if temp4:GetValue("Cheat Settings",'Show Keybind List')then
            const6["Cheat Settings%%Show Keybind List"](false);
            const6['Cheat Settings%%Show Keybind List'](true);
        end;
    end;
    const6['Configuration%%Load Config']=function()
        local const6=temp4:GetValue("Configuration",'Config List');
        if const6 and isfile(const0..'/configs/'..const6..".json")then
            const5(ctx:JSONDecode(readfile(const0.."/configs/"..const6..".json")));
            temp4:SetValue("Configuration","Config Name",const6);
        end;
    end;
    const6["Configuration%%Update Config List"]=function()
        const7.options=const3();
    end;
    const6["Configuration%%Save Config"]=function()
        const2(const0..'/configs/'..temp4:GetValue("Configuration",'Config Name')..".json",const4());
    end;
    if const1 then
        local const6=ctx:JSONDecode(readfile(const0.."/cache/lastfile.json"));
        if const6['Cheat Settings%%Save Last Config']~=false then
            const5(const6);
        end;
        local ctx=const6['Keybinds'];
        if ctx then
            for ctx,ctx in ctx do
                local const6,const1=table.unpack(ctx);
                local ctx,const3=table.unpack(string.split(const6,"%%"));
                temp4.sectionIndexes[ctx].flags[const3].keybind:SetValue(const1);
            end;
        end;
    end;
end

local function programFunction3(...)
    targetRef0(...);
    if targetRef[2][targetRef[1]]:GetValue('Third Person',targetRef2[2][targetRef2[1]])then
        local ctx=targetRef3.getActiveWeaponController();
        if ctx and(targetRef[2][targetRef[1]]:GetValue("Third Person","Show Character While Aiming")or not ctx:getActiveWeapon()._aiming)then
            local ctx=Vector3.new(targetRef[2][targetRef[1]]:GetValue('Third Person','Camera Offset X'),targetRef[2][targetRef[1]]:GetValue("Third Person","Camera Offset Y"),targetRef[2][targetRef[1]]:GetValue('Third Person','Camera Offset Z'));
            local targetRef2=false;
            if targetRef[2][targetRef[1]]:GetValue('Third Person','Camera Offset Always Visible')then
                local targetRef=targetRef4.CFrame.Position;
                local targetRef0=targetRef4.CFrame*ctx;
                local targetRef3=targetRef0-targetRef;
                local targetRef0,k=targetRef5(targetRef,targetRef3);
                if targetRef0 then
                    targetRef4.CFrame=targetRef4.CFrame*CFrame.new(ctx*((k-targetRef).Magnitude/ctx.Magnitude)*0.99);
                    targetRef2=true;
                end;
            end;
            if not targetRef2 then
                targetRef4.CFrame=targetRef4.CFrame*CFrame.new(ctx);
            end;
        end;
    end;
end

local function programFunction4(ctx,var1)
    if const0[2][const0[1]]or const1[2][const1[1]]:GetValue("Gun Mods",'No Camera Sway')then
        const2(ctx,0);
        ctx._lookDt=temp1;
        return;
    end;
    return const2(ctx,temp1);
end

local function programFunction5(ctx)
    local temp1=const0.getEntry(ctx);
    local ctx=temp1:isAlive()and temp1:getThirdPersonObject();
    return ctx and ctx:getCharacterModel(),ctx and ctx:getRootPart();
end

local function programFunction6(ctx,var1)
    local temp1=const0.getEntry(ctx);
    return temp1:getHealth(),100;
end

local function programFunction7(ctx)
    local temp1=const0.getEntry(ctx);
    local ctx=temp1:getWeaponObject();
    if temp1:isAlive()and ctx then
        return ctx.weaponName;
    end;
    return"Unknown";
end

local function findFirstChild(ctx)
    local temp1=targetRef0.getCharacterObject();
    local targetRef0=temp1 and temp1:getRealRootPart();
    local temp2=os.clock();
    local temp3=targetRef1.getActiveWeaponController();
    local targetRef1=temp3 and temp3:getActiveWeapon();
    local temp4=targetRef1 and targetRef1._aiming;
    if temp2>targetRef2[2][targetRef2[1]]+1 then
        targetRef3[2][targetRef3[1]]=math.random(1,100);
        targetRef4[2][targetRef4[1]]=math.random(1,100);
        targetRef2[2][targetRef2[1]]=temp2;
    end;
    if temp3 then
        local ctx={};
        local targetRef30=(hidden or targetRef1._blackScoped or targetRef5[2][targetRef5[1]]:GetValue("Third Person",targetRef6[2][targetRef6[1]])and targetRef5[2][targetRef5[1]]:GetValue("Third Person","Show Character")and(targetRef5[2][targetRef5[1]]:GetValue('Third Person',"Show Character While Aiming")or not temp4))and 1 or 0;
        for targetRef,targetRef in next,targetRef[2][targetRef[1]]do
            if targetRef.Parent~=nil then
                targetRef.Transparency=targetRef30;
                table.insert(ctx,targetRef);
            end;
        end;
        targetRef[2][targetRef[1]]=ctx;
    end;
    targetRef8.operateOnAllEntries(function(ctx,targetRef)
        if ctx.Team~=targetRef9.Team then
            local targetRef30=targetRef._thirdPersonObject and targetRef._thirdPersonObject._characterHash;
            targetRef10.position[ctx]=targetRef10.position[ctx]or{};
            if targetRef30 then
                table.insert(targetRef10.position[ctx],1,targetRef30.Head.Position);
                table.remove(targetRef10.position[ctx],16);
            end;
        end;
    end);
    table.insert(targetRef10.time,1,temp2);
    table.remove(targetRef10.time,16);
    if targetRef5[2][targetRef5[1]]:GetValue("Third Person",targetRef6[2][targetRef6[1]])and targetRef5[2][targetRef5[1]]:GetValue("Third Person",'Show Character')then
        targetRef11[2][targetRef11[1]]=targetRef11[2][targetRef11[1]]+ctx;
        if targetRef0 then
            local ctx=targetRef0.Position;
            targetRef12[2][targetRef12[1]]=targetRef12[2][targetRef12[1]]or ctx;
            local targetRef=(ctx-targetRef12[2][targetRef12[1]])/targetRef11[2][targetRef11[1]];
            targetRef11[2][targetRef11[1]]=0;
            if targetRef13[2][targetRef13[1]]or targetRef14[2][targetRef14[1]]then
                if targetRef14[2][targetRef14[1]]then
                    local ctx=targetRef15.getPlayerData().settings.classdata;
                    targetRef16[2][targetRef16[1]]:spawn(nil,ctx[ctx.curclass]);
                    targetRef13[2][targetRef13[1]]=targetRef16[2][targetRef16[1]]._thirdPersonObject;
                    if targetRef5[2][targetRef5[1]]:GetValue("More Chams",'Third Person Character Chams')then
                        task.delay(0.15,function()
                            local ctx,ctx=targetRef17.new(targetRef13[2][targetRef13[1]]._character,{Transparency=targetRef5[2][targetRef5[1]]:GetValue('More Chams','Character Transparency')*0.01,Material=Enum.Material[targetRef5[2][targetRef5[1]]:GetValue('More Chams','Character Material')],Color=targetRef5[2][targetRef5[1]]:GetValue('More Chams',"Character Color")},false,true,false);
                            targetRef18[2][targetRef18[1]]=ctx;
                        end);
                    end;
                    if targetRef5[2][targetRef5[1]]:GetValue('Anti Aim',targetRef6[2][targetRef6[1]])and targetRef5[2][targetRef5[1]]:GetValue("Anti Aim",'Force Stance')and targetRef5[2][targetRef5[1]]:GetValue("Third Person","Apply Anti Aim To Character")and targetRef13[2][targetRef13[1]]then
                        targetRef13[2][targetRef13[1]]:setStance(string.lower(targetRef5[2][targetRef5[1]]:GetValue('Anti Aim','Set Stance')));
                    end;
                end;
                local targetRef30=targetRef19:getActiveCamera():getAngles();
                if targetRef5[2][targetRef5[1]]:GetValue('Anti Aim',targetRef6[2][targetRef6[1]])and targetRef5[2][targetRef5[1]]:GetValue('Third Person',"Apply Anti Aim To Character")then
                    targetRef30=targetRef20(targetRef30);
                end;
                local targetRef11=tick();
                targetRef16[2][targetRef16[1]]._smoothReplication:receive(temp2,targetRef11,{temp1=targetRef11,position=ctx,velocity=targetRef,angles=targetRef30,breakcount=0},false);
                targetRef16[2][targetRef16[1]]._updaterecieved=true;
                targetRef16[2][targetRef16[1]]._receivedPosition=ctx;
                targetRef16[2][targetRef16[1]]._receivedFrameTime=targetRef21.getTime();
                targetRef16[2][targetRef16[1]]._lastPacketTime=temp2;
                targetRef16[2][targetRef16[1]]:step(3,true);
                targetRef22[2][targetRef22[1]]=temp2;
                targetRef14[2][targetRef14[1]]=false;
                if not targetRef5[2][targetRef5[1]]:GetValue("Third Person",'Show Character While Aiming')and temp3 and temp4 then
                    targetRef23(targetRef13[2][targetRef13[1]],false);
                end;
            end;elseif not targetRef14[2][targetRef14[1]]and targetRef13[2][targetRef13[1]]then
            targetRef16[2][targetRef16[1]]:despawn();
            targetRef13[2][targetRef13[1]]:Destroy();
            targetRef13[2][targetRef13[1]]=nil;
            targetRef12[2][targetRef12[1]]=nil;
            if targetRef18[2][targetRef18[1]]then
                targetRef18[2][targetRef18[1]]();
                targetRef18[2][targetRef18[1]]=nil;
            end;
        end;
    end;
    if targetRef5[2][targetRef5[1]]:GetValue("Anti Aim",targetRef6[2][targetRef6[1]])and targetRef5[2][targetRef5[1]]:GetValue("Anti Aim","Jitter")and targetRef0 and temp2-targetRef24[2][targetRef24[1]]>1/targetRef5[2][targetRef5[1]]:GetValue('Anti Aim',"Jitter Speed")/2 then
        targetRef25[2][targetRef25[1]]=not targetRef25[2][targetRef25[1]];
        targetRef26(targetRef21,'aim',targetRef25[2][targetRef25[1]]);
        targetRef24[2][targetRef24[1]]=temp2;
        if targetRef5[2][targetRef5[1]]:GetValue('Third Person','Apply Anti Aim To Character')and targetRef13[2][targetRef13[1]]then
            targetRef13[2][targetRef13[1]]:setAim(targetRef25[2][targetRef25[1]]);
        end;
    end;
    if targetRef5[2][targetRef5[1]]:GetValue('Movement',"Bunny Hop")and targetRef0 and(not targetRef5[2][targetRef5[1]]:GetValue('Movement',"Only While Jumping")or targetRef27:IsKeyDown(Enum.KeyCode.Space))then
        temp1._lastJumpTime=0;
        temp1:jump(4+(targetRef5[2][targetRef5[1]]:GetValue('Movement','Jump Power')and targetRef5[2][targetRef5[1]]:GetValue('Movement',"Height Addition")or 0));
    end;
    if targetRef5[2][targetRef5[1]]:GetValue("Movement",'Noclip')and targetRef0 then
        local ctx=targetRef28:FindFirstChildOfClass("Model");
        if ctx then
            for ctx,ctx in ctx:GetDescendants()do
                if ctx.ClassName:find("Part")then
                    ctx.CanCollide=false;
                end;
            end;
        end;
    end;
    if targetRef5[2][targetRef5[1]]:GetValue('Movement',"Fly")and targetRef0 then
        local ctx=targetRef29.CFrame;
        local targetRef=Vector3.zero;
        local targetRef30=ctx.LookVector;
        local targetRef11=ctx.RightVector;
        if targetRef27:IsKeyDown(Enum.KeyCode.targetRef28)then
            targetRef=targetRef+targetRef30;
        end;
        if targetRef27:IsKeyDown(Enum.KeyCode.targetRef22)then
            targetRef=targetRef-targetRef30;
        end;
        if targetRef27:IsKeyDown(Enum.KeyCode.targetRef24)then
            targetRef=targetRef+targetRef11;
        end;
        if targetRef27:IsKeyDown(Enum.KeyCode.targetRef26)then
            targetRef=targetRef-targetRef11;
        end;
        if targetRef27:IsKeyDown(Enum.KeyCode.Space)then
            targetRef=targetRef+Vector3.yAxis;
        end;
        if targetRef27:IsKeyDown(Enum.KeyCode.LeftControl)then
            targetRef=targetRef-Vector3.yAxis;
        end;
        if targetRef==Vector3.zero then
            targetRef0.Anchored=true;
        else
            targetRef0.Anchored=false;
            targetRef0.Velocity=targetRef.Unit*targetRef5[2][targetRef5[1]]:GetValue("Movement","Fly Speed");
        end;
    end;
    if targetRef5[2][targetRef5[1]]:GetValue('Hit Boxes',targetRef6[2][targetRef6[1]])then
        targetRef8.operateOnAllEntries(function(ctx,targetRef)
            if ctx.Team~=targetRef9.Team then
                local targetRef11=targetRef30:FindFirstChild(ctx.Name);
                if targetRef._receivedPosition then
                    if not targetRef11 then
                        local targetRef=targetRef5[2][targetRef5[1]]:GetValue('Hit Boxes','Size');
                        targetRef11=Instance.new("Part");
                        targetRef11.Name=ctx.Name;
                        targetRef11.CanCollide=true;
                        targetRef11.Shape=Enum.PartType.Ball;
                        targetRef11.Size=Vector3.new(targetRef,targetRef,targetRef);
                        targetRef11.Material=Enum.Material[targetRef5[2][targetRef5[1]]:GetValue('Hit Boxes',"Material")];
                        targetRef11.Transparency=targetRef5[2][targetRef5[1]]:GetValue('Hit Boxes',"Transparency")*0.01;
                        targetRef11.Color=targetRef5[2][targetRef5[1]]:GetValue("Hit Boxes",'Color');
                        targetRef11.Parent=targetRef30;
                    end;
                    targetRef11.Position=targetRef._receivedPosition;elseif targetRef11 then
                    targetRef11:Destroy();
                end;
            end;
        end);
    end;
    if targetRef5[2][targetRef5[1]]:GetValue("Backtracking",targetRef6[2][targetRef6[1]])then
        local ctx=1/targetRef5[2][targetRef5[1]]:GetValue('Backtracking','Refresh Rate');
        if temp2>targetRef31[2][targetRef31[1]]+ctx then
            targetRef8.operateOnAllEntries(function(ctx,targetRef)
                local targetRef30=targetRef._thirdPersonObject;
                local targetRef=targetRef30 and targetRef30._character;
                if ctx.Team~=targetRef9.Team and targetRef then
                    local targetRef11;
                    if targetRef5[2][targetRef5[1]]:GetValue('Backtracking','Clone Character')then
                        targetRef11=targetRef:Clone();
                    else
                        targetRef11=Instance.new('Model');
                        local ctx=Instance.new("Part");
                        ctx.CFrame=targetRef30._root.CFrame;
                        ctx.Size=Vector3.new(4,5,1);
                        ctx.CanCollide=false;
                        ctx.Anchored=true;
                        ctx.Parent=targetRef11;
                    end;
                    targetRef11.Name=ctx.Name;
                    local ctx={Material=Enum.Material[targetRef5[2][targetRef5[1]]:GetValue('Backtracking','Character Material')],Transparency=targetRef5[2][targetRef5[1]]:GetValue('Backtracking','Character Transparency')*0.01,Color=targetRef5[2][targetRef5[1]]:GetValue("Backtracking","Character Color"),CanCollide=true};
                    local targetRef,targetRef=targetRef17.new(targetRef11,ctx,false,true,false);
                    targetRef11.Parent=targetRef32;
                    task.delay(targetRef5[2][targetRef5[1]]:GetValue('Backtracking','Character Duration'),function()
                        local targetRef30=(1-ctx.Transparency)/5;
                        for targetRef=1,5 do
                            ctx.Transparency=ctx.Transparency+targetRef30;
                            task.wait(0.05);
                        end;
                        targetRef11:Destroy();
                        targetRef();
                    end);
                end;
            end);
            targetRef31[2][targetRef31[1]]=temp2;
        end;
    end;
    if targetRef5[2][targetRef5[1]]:GetValue("Rage Bot",targetRef6[2][targetRef6[1]])and temp2>targetRef33[2][targetRef33[1]]and _[2][_[1]].hasPinged and not targetRef35.roundLock and not targetRef5[2][targetRef5[1]]:GetValue('Knife Bot','Kill All Enabled')then
        if targetRef1 and targetRef1._weaponData and _[2][_[1]].lastUpdate and not teleporting then
            local ctx=_[2][_[1]].lastUpdate;
            local targetRef=targetRef36(ctx,false,targetRef5[2][targetRef5[1]]:GetValue("Rage Bot",'Only Shoot Target Status'),targetRef5[2][targetRef5[1]]:GetValue("Rage Bot","Whitelist Friendly Status"));
            local targetRef30=targetRef1._weaponData;
            local targetRef11=targetRef30.penetrationdepth;
            local targetRef0=targetRef30.bulletspeed;
            if targetRef and targetRef11 and targetRef0 and(targetRef1._magCount>0 or targetRef1._spareCount>0)then
                for targetRef25=1,#targetRef do
                    local targetRef31=targetRef[targetRef25];
                    local targetRef,targetRef25,targetRef22,targetRef17=targetRef37(ctx,targetRef31._receivedPosition,targetRef38.bulletAcceleration,targetRef0,targetRef11);
                    if targetRef then
                        if targetRef1._magCount<1 then
                            if targetRef1._spareCount>=targetRef30.magsize then
                                targetRef1._magCount=targetRef30.magsize;
                                targetRef1._spareCount=targetRef1._spareCount-targetRef1._magCount;
                            else
                                targetRef1._magCount=targetRef1._spareCount;
                                targetRef1._spareCount=0;
                            end;
                            targetRef26(targetRef21,"reload");
                        end;
                        local targetRef11={};
                        local targetRef0={camerapos=ctx,firepos=targetRef,bullets=targetRef11};
                        for ctx=1,(targetRef30.pelletcount or 1)do
                            local ctx=debug.getupvalue(targetRef39.fireRound,11)+1;
                            table.insert(targetRef11,{targetRef22.Unit,ctx});
                            debug.setupvalue(targetRef39.fireRound,11,ctx);
                        end;
                        targetRef26(targetRef21,"newbullets",targetRef1.uniqueId,targetRef0,targetRef21.getTime()+_[2][_[1]].latency+_[2][_[1]].currentAddition);
                        for ctx=1,#targetRef11 do
                            local targetRef=targetRef11[ctx][2];
                            targetRef26(targetRef21,'bullethit',targetRef1.uniqueId,targetRef31._player,targetRef25,'Head',targetRef,targetRef21.getTime()+_[2][_[1]].latency+_[2][_[1]].currentAddition);
                            targetRef40[targetRef]=true;
                        end;
                        if targetRef5[2][targetRef5[1]]:GetValue('Rage Bot','Shoot Effects')and targetRef1._barrelPart then
                            local ctx=targetRef1._barrelPart;
                            targetRef41.muzzleflash(ctx,targetRef30.hideflash,0.9);
                            if targetRef30.type=="SNIPER"then
                                targetRef42.play("metalshell",0.1);elseif targetRef30.type=='SHOTGUN'then
                                targetRef42.play('shotWeaponshell',0.2);elseif targetRef30.type=="REVOLVER"and not targetRef30.caselessammo then
                                targetRef42.play('metalshell',0.15,0.8);
                            end;
                            if not targetRef1._aiming then
                                targetRef43.fireImpulse(targetRef30.crossexpansion);
                            end;
                            if targetRef30.sniperbass then
                                targetRef42.play("1PsniperBass",0.75);
                                targetRef42.play('1PsniperEcho',1);
                            end;
                            targetRef42.playSoundId(targetRef30.firesoundid,2,targetRef30.firevolume,targetRef30.firepitch,ctx,nil,0,0.05);
                        end;
                        local ctx=60/(targetRef30.variablefirerate and targetRef30.firerate[targetRef1._firemodeIndex]or targetRef30.firerate);
                        if targetRef5[2][targetRef5[1]]:GetValue('Rage Bot','Firerate')then
                            if _[2][_[1]].currentAddition+ctx<=targetRef44[2][targetRef44[1]]then
                                _[2][_[1]].currentAddition=_[2][_[1]].currentAddition+ctx;
                                _[2][_[1]].lastOffsetUpdate=targetRef21.getTime();
                                ctx=0;
                                _[2][_[1]].hasPinged=false;
                            end;
                        end;
                        targetRef33[2][targetRef33[1]]=temp2+ctx;
                        targetRef1._magCount=targetRef1._magCount-1;
                        break;
                    end;
                end;
            end;
        end;
    end;
end

local function programFunction9(ctx)
    local temp1=targetRef0.getActiveWeaponController();
    local targetRef0=temp1 and temp1:getActiveWeapon();
    local temp1=targetRef0 and targetRef0._aiming;
    local temp2=os.clock();
    targetRef1[2][targetRef1[1]]=false;
    if targetRef2[2][targetRef2[1]]:GetValue("Aim Bot",targetRef3[2][targetRef3[1]])and temp1 then
        local targetRef,targetRef24,targetRef18=targetRef4(targetRef5.Position,targetRef2[2][targetRef2[1]]:GetValue("Aim Bot","Use FOV")and targetRef2[2][targetRef2[1]]:GetValue("Aim Bot",'FOV Radius'),targetRef2[2][targetRef2[1]]:GetValue("Aim Bot","Use Dead FOV")and targetRef2[2][targetRef2[1]]:GetValue("Aim Bot",'Dead FOV Radius'),targetRef2[2][targetRef2[1]]:GetValue("Aim Bot",'Visible Check'),targetRef2[2][targetRef2[1]]:GetValue("Aim Bot","Target Part"));
        if targetRef and targetRef6.position[targetRef24._player][15]then
            targetRef1[2][targetRef1[1]]=true;
            targetRef7[2][targetRef7[1]]=targetRef7[2][targetRef7[1]]or temp2;
            local targetRef18=targetRef24._player;
            local targetRef24=targetRef8.getActiveCamera();
            local targetRef8=targetRef9(targetRef10.CFrame*Vector3.new(0,0,0.5),targetRef11.bulletAcceleration,targetRef,targetRef0._weaponData.bulletspeed or 10000,(targetRef6.position[targetRef18][15]-targetRef6.position[targetRef18][1])/(targetRef6.time[15]-targetRef6.time[1]));
            local targetRef,targetRef10=targetRef12(targetRef8);
            local targetRef8=targetRef24._angles.targetRef23;
            local targetRef0=targetRef>targetRef24._maxAngle and targetRef24._maxAngle or targetRef<targetRef24._minAngle and targetRef24._minAngle or targetRef;
            local targetRef=(targetRef10+_-targetRef8)%targetRef14-_+targetRef8;
            local targetRef10=Vector3.new(targetRef0,targetRef,0);
            local targetRef=targetRef2[2][targetRef2[1]]:GetValue('Aim Bot','Smoothness');
            if targetRef~=0 then
                targetRef10=targetRef24._angles:lerp(targetRef10,math.clamp(1-targetRef+(temp2-targetRef7[2][targetRef7[1]])^2,0,1));
            end;
            targetRef24._delta=(targetRef10-targetRef24._angles)/ctx;
            targetRef24._angles=targetRef10;
        end;
    end;
    targetRef7[2][targetRef7[1]]=targetRef1[2][targetRef1[1]]and targetRef7[2][targetRef7[1]];
    local ctx;
    if targetRef2[2][targetRef2[1]]:GetValue("FOV Settings","FOV Follows Recoil")then
        local targetRef10=targetRef();
        if targetRef10 and targetRef10.Z>0 then
            ctx=Vector2.new(targetRef10.targetRef18,targetRef10.targetRef3);
        end;
    end;
    ctx=ctx or targetRef10.ViewportSize*0.5;
    targetRef5.Position=ctx;
    targetRef16.Position=ctx;
    targetRef17.Position=ctx;
    targetRef18.Position=ctx;
    if targetRef2[2][targetRef2[1]]:GetValue('FOV Settings',"Dynamic FOV")then
        local ctx=not targetRef19.isAlive()and 1 or targetRef8.getActiveCamera():getBaseFov()/targetRef10.FieldOfView;
        targetRef5.Radius=targetRef2[2][targetRef2[1]]:GetValue("Aim Bot","FOV Radius")*ctx;
        targetRef16.Radius=targetRef2[2][targetRef2[1]]:GetValue('Aim Bot','Dead FOV Radius')*ctx;
        targetRef17.Radius=targetRef2[2][targetRef2[1]]:GetValue("Silent Aim","FOV Radius")*ctx;
        targetRef18.Radius=targetRef2[2][targetRef2[1]]:GetValue('Silent Aim','Dead FOV Radius')*ctx;
    end;
    if targetRef2[2][targetRef2[1]]:GetValue("World Visuals",'Ambient')then
        local ctx=targetRef2[2][targetRef2[1]]:GetValue('World Visuals',"Ambient Color");
        targetRef20.Ambient=ctx;
        targetRef20.OutdoorAmbient=ctx;
    end;
    if targetRef2[2][targetRef2[1]]:GetValue("Crosshair",targetRef3[2][targetRef3[1]])then
        if targetRef2[2][targetRef2[1]]:GetValue("Crosshair","Spin Speed")>0 or targetRef2[2][targetRef2[1]]:GetValue("Crosshair",'Follow Recoil')then
            targetRef21();
        end;
        if targetRef2[2][targetRef2[1]]:GetValue("Crosshair",'Rainbow Crosshair')then
            local ctx=Color3.fromHSV(temp2*targetRef2[2][targetRef2[1]]:GetValue('Crosshair',"Rainbow Speed")%1,1,1);
            targetRef22.Color=ctx;
            targetRef23.Color=ctx;
            targetRef24.Color=ctx;
            targetRef25.Color=ctx;
            targetRef26.Color=ctx;
        end;
    end;
end
