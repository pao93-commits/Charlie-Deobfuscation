local function spawnTask()
    workspace:FindFirstChild('nigga stop deobfuscating my script you black monkey nigger - iray');
    do
    local ctx={};
    local const6={updates={},instances={},shapes={}};
    if metaRef[2][metaRef[1]]-4611~=2752 then
        while true do
        end;
    end;
    local const7='http://www.roblox.com/asset/?id=18975909718';
    if const1[2][const1[1]]+2360~=4942 then
        while true do
        end;
    end;
    local const8='http://www.roblox.com/asset/?id=18975907988';
    local temp1=Instance.new('ScreenGui');
    local temp2=Color3.new(0,0,0);
    local _=Vector2;
    local temp3=_.zero;
    temp1_2.Name='Drawing API By iRay';
    temp1_3.IgnoreGuiInset=true;
    temp1_4.Parent=game:GetService('CoreGui');
    local temp4={Visible=false,Transparency=1,Color=temp2_2,ZIndex=1};
    local temp5={Square={Position=temp3_2,Size=temp3_3,Thickness=1,Filled=false},Circle={Position=temp3_4,NumSides=8,Radius=200,Thickness=1,Filled=false},Line={From=temp3_5,To=temp3_6,Thickness=1},Text={Text='',Size=14,Center=false,Outline=false,OutlineColor=temp2_3,Position=temp3_7,TextBounds=temp3_8,Font=0},Triangle={Thickness=1,PointA=temp3_9,PointB=temp3_10,PointC=temp3_11,Filled=false},Image={Position=temp3_12,Size=temp3_13,Data=""},Quad={Thickness=1,PointA=temp3_14,PointB=temp3_15,PointC=temp3_16,PointD=temp3_17,Filled=false}};
    ctx.Fonts={UI=0,System=1,Plex=2,Monospace=3};
    local temp3_18={[0]=Enum.Font.Legacy,[1]=Enum.Font.Ubuntu,[2]=Enum.Font.Code,[3]=Enum.Font.Jura};
    local temp6={__index=function(ctx,const1)
        if const1=="TextBounds"and ctx._data.shape==metaRef2[2][metaRef2[1]]then
            return ctx._data.drawings.label.TextBounds;
        end;
        return ctx._data[const1];
    end,__newindex=function(ctx,const1,metaRef)
        if const3[2][const3[1]]and ctx._data[const1]==nil then elseif ctx._data[const1]~=metaRef then
            local metaRef5=ctx._data.index;
            if const3[2][const3[1]]and ctx._data.shape==metaRef2[2][metaRef2[1]]then
                if const1==metaRef2[2][metaRef2[1]]then
                    ctx._data.drawings.label.Text=metaRef;
                    ctx._data[const1]=metaRef;
                    return;elseif const1=='Font'then
                    ctx._data.drawings.label.Font=temp3_19[metaRef];
                    ctx._data[const1]=metaRef;
                    return;elseif const1=='Size'then
                    ctx._data.drawings.label.TextSize=metaRef*0.66;
                    ctx._data[const1]=metaRef;
                    return;
                end;
            end;
            if not const6.updates[metaRef5]then
                const6.updates[metaRef5]={};
            end;
            if const1=="Thickness"or const1=='NumSides'then
                metaRef=math.max(math.abs(metaRef),1);
            end;
            if const4[2][const4[1]]and const1=='NumSides'then
                metaRef=math.min(metaRef,64);
            end;
            const6.updates[metaRef5][const1]=metaRef;
            ctx._data[const1]=metaRef;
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
        local const1={};
        for ctx,metaRef in temp4_2 do
            const1[ctx]=metaRef;
        end;
        for ctx,metaRef in temp5_2[ctx]do
            const1[ctx]=metaRef;
        end;
        return const1;
    end;
    local function temp4_3()
        local ctx=Instance.new("Frame",temp1_5);
        ctx.Visible=false;
        ctx.BorderSizePixel=0;
        ctx.BackgroundColor3=temp2_4;
        return ctx;
    end;
    local function temp5_3()
        local ctx=Instance.new('ImageLabel',temp1_6);
        ctx.Image=const8;
        ctx.Visible=false;
        ctx.BackgroundTransparency=1;
        ctx.AnchorPoint=_.new(0.5,0.5);
        ctx.ImageColor3=temp2_5;
        local const1=Instance.new("ImageLabel",temp1_7);
        const1.Image=const7;
        const1.Visible=false;
        const1.BackgroundTransparency=1;
        const1.AnchorPoint=_.new(0.5,0.5);
        const1.ImageColor3=temp2_6;
        return ctx,const1;
    end;
    function ctx.new(ctx)
        if ctx==metaRef5[2][metaRef5[1]]then
            local const1=f(ctx);
            local metaRef={_data=const1,Remove=temp7_2,Destroy=temp7_3};
            const1.drawings={box=temp4_4(),line1=temp4_5(),line2=temp4_6(),line3=temp4_7(),line4=temp4_8()};
            const1._data=const1;
            const1.index=#const6.shapes+1;
            const1.shape=ctx;
            const6.shapes[const1.index]=metaRef;
            table.insert(const6.instances,const1.drawings);
            return setmetatable(metaRef,temp6_2);elseif ctx=="Circle"then
            local const1=f(ctx);
            local metaRef={_data=const1,Remove=temp7_4,Destroy=temp7_5};
            const1.drawings={lines={},triangles={}};
            const1._data=const1;
            const1.index=#const6.shapes+1;
            const1.shape=ctx;
            const6.shapes[const1.index]=metaRef;
            for ctx=1,8 do
                local ctx=temp4_9();
                ctx.AnchorPoint=_.new(0.5,0.5);
                table.insert(const1.drawings.lines,ctx);
            end;
            for ctx=1,8 do
                table.insert(const1.drawings.triangles,{temp5_4()});
            end;
            table.insert(const6.instances,const1.drawings);
            return setmetatable(metaRef,temp6_3);elseif ctx=='Image'then
            local metaRef=f(ctx);
            if const1[2][const1[1]]-1730~=852 then
                while true do
                end;
            end;
            local const1={_data=metaRef,Remove=temp7_6,Destroy=temp7_7};
            metaRef.drawings={image=Instance.new('ImageLabel',temp1_8)};
            metaRef._data=metaRef;
            metaRef.index=#const6.shapes+1;
            metaRef.shape=ctx;
            metaRef.drawings.image.Image='';
            metaRef.drawings.image.Visible=false;
            metaRef.drawings.image.BackgroundTransparency=1;
            metaRef.drawings.image.Size=UDim2.new(0,0,0,0);
            const6.shapes[metaRef.index]=const1;
            table.insert(const6.instances,metaRef.drawings);
            return setmetatable(const1,temp6_4);elseif ctx=='Line'then
            local const1=f(ctx);
            local metaRef={_data=const1,Remove=temp7_8,Destroy=temp7_9};
            const1.drawings={line=temp4_10()};
            const1.drawings.line.AnchorPoint=_.new(0.5,0.5);
            const1._data=const1;
            const1.index=#const6.shapes+1;
            const1.shape=ctx;
            const6.shapes[const1.index]=metaRef;
            table.insert(const6.instances,const1.drawings);
            return setmetatable(metaRef,temp6_5);elseif ctx==metaRef2[2][metaRef2[1]]then
            local metaRef=f(ctx);
            local const4={_data=metaRef,Remove=temp7_10,Destroy=temp7_11};
            if const1[2][const1[1]]+466~=3048 then
                while true do
                end;
            end;
            local const1=Instance.new('TextLabel',temp1_9);
            const1.Text="";
            const1.TextColor3=temp2_7;
            const1.BackgroundTransparency=1;
            const1.AutomaticSize=Enum.AutomaticSize.XY;
            const1.Size=UDim2.new(0,0,0,0);
            const1.Font=temp3_20[0];
            const1.Visible=false;
            metaRef.drawings={label=const1};
            metaRef._data=metaRef;
            metaRef.index=#const6.shapes+1;
            metaRef.shape=ctx;
            const6.shapes[metaRef.index]=const4;
            table.insert(const6.instances,metaRef.drawings);
            return setmetatable(const4,temp6_6);elseif ctx=="Triangle"then
            local metaRef=f(ctx);
            if const1[2][const1[1]]-595~=1987 then
                while true do
                end;
            end;
            local const1={_data=metaRef,Remove=temp7_12,Destroy=temp7_13};
            local const4,metaRef5=temp5_5();
            metaRef.drawings={left=const4,right=metaRef5,a=temp4_11(),temp15=temp4_12(),c=temp4_13()};
            metaRef.drawings.a.AnchorPoint=_.new(0.5,0.5);
            metaRef.drawings.temp15_2.AnchorPoint=_.new(0.5,0.5);
            metaRef.drawings.c.AnchorPoint=_.new(0.5,0.5);
            metaRef._data=metaRef;
            metaRef.index=#const6.shapes+1;
            metaRef.shape=ctx;
            const6.shapes[metaRef.index]=const1;
            table.insert(const6.instances,metaRef.drawings);
            return setmetatable(const1,temp6_7);elseif ctx=='Quad'then
            local metaRef=f(ctx);
            local const4={_data=metaRef,Remove=temp7_14,Destroy=temp7_15};
            if const1[2][const1[1]]-2409~=173 then
                while true do
                end;
            end;
            local const1,const1=temp5_6();
            metaRef.drawings={lines={},triangles={}};
            metaRef._data=metaRef;
            metaRef.index=#const6.shapes+1;
            metaRef.shape=ctx;
            const6.shapes[metaRef.index]=const4;
            for ctx=1,4 do
                local ctx=temp4_14();
                ctx.AnchorPoint=_.new(0.5,0.5);
                table.insert(metaRef.drawings.lines,ctx);
            end;
            for ctx=1,2 do
                table.insert(metaRef.drawings.triangles,{temp5_7()});
            end;
            table.insert(const6.instances,metaRef.drawings);
            return setmetatable(const4,temp6_8);
        else
        end;
    end;
    local function const7(ctx)
        return math.floor(ctx+0.5);
    end;
    if const1[2][const1[1]]-2252~=330 then
        while true do
        end;
    end;
    local function const8(ctx)
        return _.new(const7(ctx.metaRef2),const7(ctx.temp6_9));
    end;
    if metaRef[2][metaRef[1]]-1818~=5545 then
        while true do
        end;
    end;
    local function metaRef(ctx,const1,metaRef)
        local const4,metaRef5,const6;
        local const7,const8,metaRef2=(ctx-const1).Magnitude,(metaRef-const1).Magnitude,(ctx-metaRef).Magnitude;
        local const3,temp1_10,temp2_8,_,temp3_21;
        if const7>const8 and const7>metaRef2 then
            const3=ctx;
            temp1_11=const1;
            temp2_9=metaRef;
            _=metaRef2;
            temp3_22=const8;elseif const8>metaRef2 and const8>const7 then
            const3=metaRef;
            temp1_12=const1;
            temp2_10=ctx;
            _=metaRef2;
            temp3_23=const7;
        else
            const3=metaRef;
            temp1_13=ctx;
            temp2_11=const1;
            _=const8;
            temp3_24=const7;
        end;
        if _<temp3_25 then
            const4=const3;
            metaRef5=temp1_14;
            const6=temp2_12;
        else
            const4=temp1_15;
            metaRef5=const3;
            const6=temp2_13;
        end;
        return const4,metaRef5,const6;
    end;
    local function const7(ctx,metaRef,const4,metaRef5,const6)
        if const1[2][const1[1]]-187~=2395 then
            while true do
            end;
        end;
        local const1=metaRef5.ctx-const4.ctx;
        local const7=metaRef5.temp13-const4.temp13_2;
        local const8=(const7==0 and 1 or const7)/(const1==0 and 1 or const1);
        local const1=const4.temp13_3-const8*const4.ctx;
        local const7=-1.0/const8;
        local metaRef2=const6.temp13_4-const7*const6.ctx;
        local const3=(const8-const7);
        local const8=(metaRef2-const1)/(const3==0 and 1 or const3);
        local const1=_.new(const8,const7*const8+metaRef2);
        local const7=const6-const1;
        local const6=const7.Magnitude;
        local const8=metaRef5-const1;
        local metaRef2=const8.Magnitude;
        local const3=const4-const1;
        local temp1_16=const3.Magnitude;
        local temp2_14=const1+const7*0.5+const8*0.5;
        local temp3_26=const1+const7*0.5+const3*0.5;
        local const1=metaRef5-const4;
        local const4,metaRef5=ctx,metaRef;
        local const3=math.deg(math.atan2(const1.temp6_10,const1.metaRef2));
        local temp4_15=const8:Dot(_.new(1,0));
        local const8=const7:Dot(_.new(0,-1.0));
        if temp4_16>0 and const8<0 or temp4_17<0 and const8>0 then
            if const1.metaRef2~=0 then
                const4=metaRef;
                metaRef5=ctx;
                const3=const3+math.deg(math.pi);
            end;elseif const1.metaRef2==0 then
            const4=metaRef;
            metaRef5=ctx;
            const3=const3+math.deg(math.pi);
        end;
        const4.Position=UDim2.new(0,temp2_15.metaRef2,0,temp2_16.temp6_11);
        const4.Size=UDim2.new(0,metaRef2,0,const6);
        const4.Rotation=const3;
        metaRef5.Position=UDim2.new(0,temp3_27.metaRef2,0,temp3_28.temp6_12);
        metaRef5.Size=UDim2.new(0,temp1_17,0,const6);
        metaRef5.Rotation=const3;
    end;
    local function const1()
        for ctx,const1 in const6.updates do
            local temp1_18=const6.shapes[ctx]._data;
            if temp1_19.shape=="Line"then
                local ctx=temp1_20.drawings.line;
                if const1.From or const1.To then
                    local const1=temp1_21.From;
                    local metaRef=temp1_22.To;
                    local const4=metaRef-const1;
                    local metaRef=const1+const4*0.5;
                    local const1=const4.Magnitude;
                    ctx.Position=UDim2.new(0,metaRef.metaRef2,0,metaRef.temp6_13);
                    ctx.Rotation=math.deg(math.atan(const4.temp6_14/const4.metaRef2));
                    ctx.Size=UDim2.new(0,math.floor(const1+0.5),0,math.abs(temp1_23.Thickness));
                end;
                if const1.Thickness then
                    local metaRef=(temp1_24.From-temp1_25.To).Magnitude;
                    ctx.Size=UDim2.new(0,math.floor(metaRef+0.5),0,math.abs(const1.Thickness));
                end;
                if const3[2][const3[1]]and const1.Color then
                    ctx.BackgroundColor3=const1.Color;
                end;
                if const3[2][const3[1]]and const1.Visible~=nil then
                    ctx.Visible=const1.Visible;
                end;
                if const1.Transparency then
                    ctx.Transparency=1-const1.Transparency;
                end;
                if const1.ZIndex then
                    ctx.ZIndex=const1.ZIndex;
                end;elseif temp1_26.shape==metaRef2[2][metaRef2[1]]then
                local ctx=temp1_27.drawings.label;
                if const1.Position then
                    ctx.Position=UDim2.new(0,const1.Position.metaRef2,0,const1.Position.temp6_15+2);
                end;
                if const1.Center~=nil then
                    ctx.AutomaticSize=const1.Center and Enum.AutomaticSize.temp6_16 or Enum.AutomaticSize.XY;
                end;
                if const1.Outline~=nil then
                    ctx.TextStrokeTransparency=const1.Outline and 0 or 1;
                end;
                if const1.OutlineColor then
                    ctx.TextStrokeColor3=const1.OutlineColor;
                end;
                if const1.Color then
                    ctx.TextColor3=const1.Color;
                end;
                if const3[2][const3[1]]and const1.Visible~=nil then
                    ctx.Visible=const1.Visible;
                end;
                if const1.Transparency then
                    ctx.TextTransparency=1-const1.Transparency;
                end;
                if const1.ZIndex then
                    ctx.ZIndex=const1.ZIndex;
                end;elseif temp1_28.shape==metaRef5[2][metaRef5[1]]then
                local ctx=temp1_29.drawings;
                if const1.Position or const1.Thickness or const1.Size then
                    local const1=const8(temp1_30.Size);
                    local metaRef=temp1_31.Position;
                    if const1.metaRef2<0 then
                        const1=_.new(math.abs(const1.metaRef2),const1.temp6_17);
                        metaRef=_.new(metaRef.metaRef2-const1.metaRef2,metaRef.temp6_18);
                    end;
                    if const1.temp6_19<0 then
                        const1=_.new(const1.metaRef2,math.abs(const1.temp6_20));
                        metaRef=_.new(metaRef.metaRef2,metaRef.temp6_21-const1.temp6_22);
                    end;
                    local const4=temp1_32.Thickness;
                    local metaRef5=const4-1;
                    local const6=math.floor(metaRef5*0.5+0.5);
                    local const7=const8(_.new(metaRef.metaRef2-const6,metaRef.temp6_23-const6));
                    ctx.box.Position=UDim2.new(0,const7.metaRef2,0,const7.temp6_24);
                    ctx.box.Size=UDim2.new(0,const1.metaRef2+metaRef5,0,const1.temp6_25+metaRef5);
                    ctx.line1.Position=ctx.box.Position;
                    ctx.line2.Position=UDim2.new(0,const7.metaRef2+const1.metaRef2-1,0,const7.temp6_26+const4);
                    ctx.line3.Position=UDim2.new(0,const7.metaRef2,0,const7.temp6_27+const1.temp6_28-1);
                    ctx.line4.Position=UDim2.new(0,const7.metaRef2,0,const7.temp6_29+const4);
                    ctx.line2.Size=UDim2.new(0,const4,0,const1.temp6_30-const4-1);
                    ctx.line1.Size=UDim2.new(0,const1.metaRef2+metaRef5,0,const4);
                    ctx.line4.Size=UDim2.new(0,const4,0,const1.temp6_31-const4-1);
                    ctx.line3.Size=UDim2.new(0,const1.metaRef2+metaRef5,0,const4);
                end;
                if const1.Filled~=nil then
                    if temp1_33.Visible then
                        ctx.box.Visible=const1.Filled;
                        ctx.line1.Visible=not const1.Filled;
                        ctx.line2.Visible=not const1.Filled;
                        ctx.line3.Visible=not const1.Filled;
                        ctx.line4.Visible=not const1.Filled;
                    end;
                end;
                if const4[2][const4[1]]and const1.Visible~=nil then
                    if const3[2][const3[1]]and temp1_34.Filled then
                        ctx.box.Visible=const1.Visible;
                    else
                        ctx.line1.Visible=const1.Visible;
                        ctx.line2.Visible=const1.Visible;
                        ctx.line3.Visible=const1.Visible;
                        ctx.line4.Visible=const1.Visible;
                    end;
                end;
                if const1.Transparency then
                    ctx.box.Transparency=1-const1.Transparency;
                    ctx.line1.Transparency=1-const1.Transparency;
                    ctx.line2.Transparency=1-const1.Transparency;
                    ctx.line3.Transparency=1-const1.Transparency;
                    ctx.line4.Transparency=1-const1.Transparency;
                end;
                if const3[2][const3[1]]and const1.Color then
                    for ctx,ctx in ctx do
                        ctx.BackgroundColor3=const1.Color;
                    end;
                end;
                if const1.ZIndex then
                    for ctx,ctx in ctx do
                        ctx.ZIndex=const1.ZIndex;
                    end;
                end;elseif temp1_35.shape=='Image'then
                local ctx=temp1_36.drawings.image;
                if const1.Position then
                    ctx.Position=UDim2.new(0,const1.Position.metaRef2,0,const1.Position.temp6_32);
                end;
                if const1.Size then
                    ctx.Size=UDim2.new(0,const1.Size.metaRef2,0,const1.Size.temp6_33);
                end;
                if const1.Data then
                    ctx.Image=const1.Data;
                end;
                if const1.Visible~=nil then
                    ctx.Visible=const1.Visible;
                end;
                if const1.Transparency then
                    ctx.ImageTransparency=1-const1.Transparency;
                end;
                if const1.ZIndex then
                    ctx.ZIndex=const1.ZIndex;
                end;elseif temp1_37.shape=="Circle"then
                local ctx=temp1_38.drawings;
                if const1.NumSides then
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
                    for const1=1,const1.NumSides do
                        local const1=temp4_18();
                        const1.AnchorPoint=_.new(0.5,0.5);
                        table.insert(ctx.lines,const1);
                        table.insert(ctx.triangles,{temp5_8()});
                    end;
                    const1.Filled=temp1_39.Filled;
                    const1.Visible=temp1_40.Visible;
                    const1.Transparency=temp1_41.Transparency;
                    const1.Color=temp1_42.Color;
                    const1.ZIndex=temp1_43.ZIndex;
                end;
                if const1.Position or const1.Thickness or const1.Radius or const1.NumSides then
                    local const1=temp1_44.Position;
                    local metaRef=temp1_45.Radius;
                    local const4=temp1_46.NumSides;
                    local metaRef5=2*math.pi/const4;
                    for const4=1,const4 do
                        local const6=(const4-1)*metaRef5;
                        local const7=const4*metaRef5;
                        local const8=_.new(math.cos(const6),math.sin(const6));
                        local const6=_.new(math.cos(const7),math.sin(const7));
                        local const7=const1+const8*metaRef;
                        local const8=const1+const6*metaRef;
                        local const6=const8-const7;
                        local const8=const7+const6*0.5;
                        local const7=const6.Magnitude;
                        local metaRef2=(const8-const1).Magnitude;
                        local const3=ctx.lines[const4];
                        local temp2_17=ctx.triangles[const4][1];
                        local temp3_29=ctx.triangles[const4][2];
                        const3.Position=UDim2.new(0,const8.metaRef2,0,const8.temp6_34);
                        const3.Rotation=math.deg(math.atan(const6.temp6_35/const6.metaRef2));
                        const3.Size=UDim2.new(0,math.floor(const7+0.5),0,math.abs(temp1_47.Thickness));
                        local ctx=math.deg((const4-0.5)*metaRef5-math.pi*0.5);
                        local const6=(const4-1)*metaRef5;
                        const6=const1+_.new(math.cos(const6),math.sin(const6))*metaRef*0.5;
                        temp2_18.Position=UDim2.new(0,const6.metaRef2,0,const6.temp6_36);
                        temp2_19.Size=UDim2.new(0,const7*0.5,0,metaRef2);
                        temp2_20.Rotation=ctx;
                        local const6=(const4-0)*metaRef5;
                        const6=const1+_.new(math.cos(const6),math.sin(const6))*metaRef*0.5;
                        temp3_30.Position=UDim2.new(0,const6.metaRef2,0,const6.temp6_37);
                        temp3_31.Size=UDim2.new(0,const7*0.5,0,metaRef2);
                        temp3_32.Rotation=ctx;
                    end;
                end;
                if const1.Filled~=nil then
                    if temp1_48.Visible then
                        for ctx,ctx in ctx.triangles do
                            for ctx,ctx in ctx do
                                ctx.Visible=const1.Filled;
                            end;
                        end;
                        for ctx,ctx in ctx.lines do
                            ctx.Visible=not const1.Filled;
                        end;
                    end;
                end;
                if const3[2][const3[1]]and const1.Visible~=nil then
                    if temp1_49.Filled then
                        for ctx,ctx in ctx.triangles do
                            for ctx,ctx in ctx do
                                ctx.Visible=const1.Visible;
                            end;
                        end;
                    else
                        for ctx,ctx in ctx.lines do
                            ctx.Visible=const1.Visible;
                        end;
                    end;
                end;
                if const1.Transparency then
                    for ctx,ctx in ctx.lines do
                        ctx.Transparency=1-const1.Transparency;
                    end;
                    for ctx,ctx in ctx.triangles do
                        for ctx,ctx in ctx do
                            ctx.ImageTransparency=1-const1.Transparency;
                        end;
                    end;
                end;
                if const1.Color then
                    for ctx,ctx in ctx.lines do
                        ctx.BackgroundColor3=const1.Color;
                    end;
                    for ctx,ctx in ctx.triangles do
                        for ctx,ctx in ctx do
                            ctx.ImageColor3=const1.Color;
                        end;
                    end;
                end;
                if const1.ZIndex then
                    for ctx,ctx in ctx.lines do
                        ctx.ZIndex=const1.ZIndex;
                    end;
                    for ctx,ctx in ctx.triangles do
                        for ctx,ctx in ctx do
                            ctx.ZIndex=const1.ZIndex;
                        end;
                    end;
                end;elseif temp1_50.shape=="Triangle"then
                local ctx=temp1_51.drawings;
                if const1.PointA or const1.PointB or const1.PointC or const1.Thickness then
                    local const1,const4,metaRef5=temp1_52.PointA,temp1_53.PointB,temp1_54.PointC;
                    if const1 and const4 and metaRef5 and const1~=const4 and const1~=metaRef5 and const4~=metaRef5 then
                        local const6,const8,metaRef2=metaRef(const1,const4,metaRef5);
                        local const1,metaRef,const4=ctx.a,ctx.temp15_3,ctx.c;
                        local metaRef5=const8-const6;
                        local const3=const6+metaRef5*0.5;
                        const1.Position=UDim2.new(0,const3.metaRef2,0,const3.temp6_38);
                        const1.Rotation=math.deg(math.atan(metaRef5.temp6_39/metaRef5.metaRef2));
                        const1.Size=UDim2.new(0,math.floor(metaRef5.Magnitude+0.5),0,math.abs(temp1_55.Thickness));
                        local const1=metaRef2-const8;
                        local metaRef5=const8+const1*0.5;
                        metaRef.Position=UDim2.new(0,metaRef5.metaRef2,0,metaRef5.temp6_40);
                        metaRef.Rotation=math.deg(math.atan(const1.temp6_41/const1.metaRef2));
                        metaRef.Size=UDim2.new(0,math.floor(const1.Magnitude+0.5),0,math.abs(temp1_56.Thickness));
                        local const1=const6-metaRef2;
                        local metaRef=metaRef2+const1*0.5;
                        const4.Position=UDim2.new(0,metaRef.metaRef2,0,metaRef.temp6_42);
                        const4.Rotation=math.deg(math.atan(const1.temp6_43/const1.metaRef2));
                        const4.Size=UDim2.new(0,math.floor(const1.Magnitude+0.5),0,math.abs(temp1_57.Thickness));
                        const7(ctx.left,ctx.right,const6,const8,metaRef2);
                    end;
                end;
                if const1.Filled~=nil then
                    if temp1_58.Visible then
                        ctx.left.Visible=const1.Filled;
                        ctx.right.Visible=const1.Filled;
                        ctx.a.Visible=not const1.Filled;
                        ctx.temp15_4.Visible=not const1.Filled;
                        ctx.c.Visible=not const1.Filled;
                    end;
                end;
                if const1.Visible~=nil then
                    if temp1_59.Filled then
                        ctx.left.Visible=const1.Visible;
                        ctx.right.Visible=const1.Visible;
                    else
                        ctx.a.Visible=const1.Visible;
                        ctx.temp15_5.Visible=const1.Visible;
                        ctx.c.Visible=const1.Visible;
                    end;
                end;
                if const1.Color then
                    ctx.left.ImageColor3=const1.Color;
                    ctx.right.ImageColor3=const1.Color;
                    ctx.a.BackgroundColor3=const1.Color;
                    ctx.temp15_6.BackgroundColor3=const1.Color;
                    ctx.c.BackgroundColor3=const1.Color;
                end;
                if const1.Transparency then
                    ctx.left.ImageTransparency=1-const1.Transparency;
                    ctx.right.ImageTransparency=1-const1.Transparency;
                    ctx.a.Transparency=1-const1.Transparency;
                    ctx.temp15_7.Transparency=1-const1.Transparency;
                    ctx.c.Transparency=1-const1.Transparency;
                end;
                if const1.ZIndex then
                    for ctx,ctx in ctx do
                        ctx.ZIndex=const1.ZIndex;
                    end;
                end;elseif temp1_60.shape=="Quad"then
                local ctx=temp1_61.drawings;
                if const1.PointA or const1.PointB or const1.PointC or const1.PointD or const1.Thickness then
                    local const1=temp1_62.PointA;
                    local const4=temp1_63.PointB;
                    local metaRef5=temp1_64.PointC;
                    local const6=temp1_65.PointD;
                    if const1 and const4 and metaRef5 and const6 and const1~=const4 and const1~=metaRef5 and const1~=const6 and const4~=metaRef5 and const4~=const6 and metaRef5~=const6 then
                        local const8=false;
                        local metaRef2;
                        local const3=(const4.temp6_44-const1.temp6_45)/(const4.metaRef2-const1.metaRef2);
                        local temp2_21=(metaRef5.temp6_46-const4.temp6_47)/(metaRef5.metaRef2-const4.metaRef2);
                        local temp3_33=(const6.temp6_48-metaRef5.temp6_49)/(const6.metaRef2-metaRef5.metaRef2);
                        local temp4_19=(const1.temp6_50-const6.temp6_51)/(const1.metaRef2-const6.metaRef2);
                        local temp5_9={{const1,const4,const3,const1.temp6_52-const3*const1.metaRef2},{const4,metaRef5,temp2_22,const4.temp6_53-temp2_23*const4.metaRef2},{metaRef5,const6,temp3_34,metaRef5.temp6_54-temp3_35*metaRef5.metaRef2},{const6,const1,temp4_20,const6.temp6_55-temp4_21*const6.metaRef2}};
                        for ctx=1,2 do
                            local const1=temp5_10[ctx];
                            local metaRef,const4,metaRef5,const6=table.unpack(const1);
                            if not const8 then
                                local const1=ctx+2;
                                local const7,const3,temp1_66,temp2_24=table.unpack(temp5_11[const1]);
                                local const1=(temp2_25-const6)/(metaRef5-temp1_67);
                                local metaRef5,const6=metaRef.metaRef2,const4.metaRef2;
                                if metaRef5>const6 then
                                    local ctx=metaRef5;
                                    metaRef5=const6;
                                    const6=ctx;
                                end;
                                local metaRef,const4=const7.metaRef2,const3.metaRef2;
                                if metaRef>const4 then
                                    local ctx=metaRef;
                                    metaRef=const4;
                                    const4=ctx;
                                end;
                                if const1>metaRef5+1 and const1<const6-1 and const1>metaRef+1 and const1<const4-1 then
                                    const8=ctx+1;
                                    metaRef2=_.new(const1,temp1_68*const1+temp2_26);
                                end;
                            end;
                        end;
                        local const1;
                        if not const8 then
                            local ctx=0;
                            local metaRef;
                            local const4=0;
                            for const1=1,4 do
                                local metaRef5=temp5_12[const1==1 and 4 or const1-1][1];
                                local const6,const7=table.unpack(temp5_13[const1]);
                                local const8=(metaRef5-const6).Unit:Dot((const7-const6).Unit);
                                local metaRef5;
                                if const8<0 then
                                    metaRef5=2+const8;
                                else
                                    metaRef5=1-math.abs(const8);
                                end;
                                const4=const4+metaRef5;
                                if metaRef5>=ctx then
                                    metaRef=const1;
                                    ctx=metaRef5;
                                end;
                            end;
                            const1=metaRef;
                        end;
                        for const1=1,4 do
                            local metaRef=ctx.lines[const1];
                            local ctx,const4,metaRef5,metaRef5=table.unpack(temp5_14[const1]);
                            local const1=const4-ctx;
                            local const4=ctx+const1*0.5;
                            metaRef.Position=UDim2.new(0,const4.metaRef2,0,const4.temp6_56);
                            metaRef.Rotation=math.deg(math.atan(const1.temp6_57/const1.metaRef2));
                            metaRef.Size=UDim2.new(0,math.floor(const1.Magnitude+0.5),0,math.abs(temp1_69.Thickness));
                        end;
                        if const8 then
                            local const1=temp5_15[const8];
                            local const4=temp5_16[const8==3 and 1 or 4];
                            local metaRef5,const6=table.unpack(ctx.triangles[1]);
                            local const8,const3=table.unpack(ctx.triangles[2]);
                            local ctx,temp1_70,temp2_27=metaRef(metaRef2,const1[1],const1[2]);
                            local const1,_,temp3_36=metaRef(metaRef2,const4[1],const4[2]);
                            const7(metaRef5,const6,ctx,temp1_71,temp2_28);
                            const7(const8,const3,const1,_,temp3_37);
                        else
                            local const4=temp5_17[const1<3 and const1+2 or const1-2];
                            local metaRef5=temp5_18[const1];
                            local const1,const6=table.unpack(ctx.triangles[1]);
                            local const8,metaRef2=table.unpack(ctx.triangles[2]);
                            local ctx,const3,temp1_72=metaRef(metaRef5[1],metaRef5[2],const4[1]);
                            local temp2_29,_,temp3_38=metaRef(metaRef5[1],const4[2],const4[1]);
                            const7(const1,const6,ctx,const3,temp1_73);
                            const7(const8,metaRef2,temp2_30,_,temp3_39);
                        end;
                    end;
                end;
                if const1.Filled~=nil then
                    if temp1_74.Visible then
                        for ctx,ctx in ctx.triangles do
                            for ctx,ctx in ctx do
                                ctx.Visible=const1.Filled;
                            end;
                        end;
                        for ctx,ctx in ctx.lines do
                            ctx.Visible=not const1.Filled;
                        end;
                    end;
                end;
                if const1.Visible~=nil then
                    if temp1_75.Filled then
                        for ctx,ctx in ctx.triangles do
                            for ctx,ctx in ctx do
                                ctx.Visible=const1.Visible;
                            end;
                        end;
                    else
                        for ctx,ctx in ctx.lines do
                            ctx.Visible=const1.Visible;
                        end;
                    end;
                end;
                if const1.Transparency then
                    for ctx,ctx in ctx.lines do
                        ctx.Transparency=1-const1.Transparency;
                    end;
                    for ctx,ctx in ctx.triangles do
                        for ctx,ctx in ctx do
                            ctx.ImageTransparency=1-const1.Transparency;
                        end;
                    end;
                end;
                if const1.Color then
                    for ctx,ctx in ctx.lines do
                        ctx.BackgroundColor3=const1.Color;
                    end;
                    for ctx,ctx in ctx.triangles do
                        for ctx,ctx in ctx do
                            ctx.ImageColor3=const1.Color;
                        end;
                    end;
                end;
                if const1.ZIndex then
                    for ctx,ctx in ctx.lines do
                        ctx.ZIndex=const1.ZIndex;
                    end;
                    for ctx,ctx in ctx.triangles do
                        for ctx,ctx in ctx do
                            ctx.ZIndex=const1.ZIndex;
                        end;
                    end;
                end;
            end;
        end;
        const6.updates={};
    end;
    local function metaRef()
        for ctx,ctx in const6.instances do
            for ctx,ctx in ctx do
                ctx:Destroy();
            end;
        end;
        return;
    end;
    local function metaRef(ctx)
        return table.find(const6.shapes,ctx)~=nil;
    end;
    local function metaRef(ctx,const1)
        return ctx[const1];
    end;
    local function metaRef(ctx,const1,metaRef)
        ctx[const1]=metaRef;
        return;
    end;
    local function metaRef()
        return temp1_76;
    end;
    getgenv().drawing=ctx;
    getgenv().getgui=metaRef;
    game:GetService('RunService').RenderStepped:Connect(const1);end;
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
    const6[2][const6[1]]={toggleKeybind="RightShift",theme={accent=Color3.fromRGB(127,72,163),text=Color3.fromRGB(255,255,255),background=Color3.fromRGB(35,35,35),lightbackground=Color3.fromRGB(50,50,50),hidden=Color3.fromRGB(26,26,26),hiddenText=Color3.fromRGB(200,200,200),outline=Color3.fromRGB(0,0,0)},menus={},useCustomFont=false,open=true,GetValue=function()
    end};
    local ctx="rbxassetid://18403604225";
    local const1='rbxassetid://18403602548';
    local metaRef="rbxassetid://18403600629";
    if unloadUI then
        unloadUI();
    end;
    local const4=game:GetService("RunService");
    local const8=game:GetService("UserInputService");
    local const3=workspace.CurrentCamera.ViewportSize*0.5;
    local temp1_77=Vector2.new;
    local temp2_31=table.insert;
    local _={Filled=true,Outline=true,Transparency=1,NumSides=64,Visible=false,Font=const6[2][const6[1]].useCustomFont and customFont or nil};
    local temp3_40={accent={},text={},background={},hidden={},outline={}};
    local temp4_22=Color3.new(0,0,0);
    local function temp5_19(ctx,const1)
        return ctx:Lerp(temp4_23,const1);
    end;
    local function temp4_24(ctx,const1)
        for const1,metaRef in const1 do
            ctx[const1]=metaRef;
        end;
        return ctx;
    end;
    local temp6_58={};
    local function temp7_16(ctx,const1,metaRef,const4)
        local metaRef5=drawing.new(const1);
        for ctx,const1 in _ do
            if const1~=nil then
                pcall(function()
                    metaRef5[ctx]=const1;
                end);
            end;
        end;
        temp4_25(metaRef5,metaRef);
        if const4 and temp3_41[const4]then
            temp2_32(temp3_42[const4],metaRef5);
        end;
        temp2_33(temp6_59,metaRef5);
        if ctx.drawCache then
            temp2_34(ctx.drawCache,metaRef5);
        end;
        return metaRef5;
    end;
    local function _(ctx,const1,metaRef)
        local const4=Vector2.zero;
        local const6=0;
        local const7={};
        local const8={};
        local metaRef2={};
        local metaRef2,const3;
        if#const1==2 then
            metaRef2,const3=table.unpack(const1);
        end;
        metaRef=math.max(metaRef,2);
        local _=1/(metaRef-1);
        for metaRef=1,metaRef do
            local const4=drawing.new(metaRef5[2][metaRef5[1]]);
            const4.Color=metaRef2 and metaRef2:Lerp(const3,(metaRef-1)*_)or const1[metaRef];
            const4.Filled=true;
            const8[metaRef]=const4.Color;
            const7[metaRef]=const4;
            temp2_35(temp6_60,const4);
            temp2_36(ctx.drawCache,const4);
        end;
        return setmetatable({Remove=function(ctx)
            for ctx=1,metaRef do
                const7[ctx]:Remove();
            end;
        end,SetColor=function(ctx,ctx)
            if type(ctx)=='table'then
                local const1,const4;
                if#ctx==2 then
                    const1,const4=table.unpack(ctx);
                end;
                for metaRef=1,metaRef do
                    const7[metaRef].Color=const1 and const1:Lerp(const4,(metaRef-1)*_)or ctx[metaRef];
                end;
            else
                for const1=1,metaRef do
                    const7[const1].Color=ctx or const8[const1];
                end;
            end;
        end},{__index=function(ctx,ctx)
            return const7[1][ctx];
        end,__newindex=function(ctx,ctx,const1)
            for metaRef5=1,metaRef do
                if ctx=="Size"then
                    const6=const1.temp6_61;
                    local const8=const6/metaRef;
                    const7[metaRef5][ctx]=temp1_78(const1.metaRef2,const8);
                    const7[metaRef5].Position=temp1_79(const4.metaRef2,const4.temp6_62+(metaRef5-1)*const8);elseif ctx=="Position"then
                    const4=const1;
                    const7[metaRef5].Position=temp1_80(const1.metaRef2,const1.temp6_63+(metaRef5-1)*(const6/metaRef));elseif ctx~="Color"then
                    const7[metaRef5][ctx]=const1;
                end;
            end;
        end});
    end;
    local function temp3_43(ctx)
    end;
    local function temp6_64(ctx,const1,metaRef)
        const1=ctx.sectionIndexes[const1];
        metaRef=const1 and const1.flags[metaRef];
        return metaRef and metaRef.value;
    end;
    local function f(ctx,const1,metaRef,const4)
        const1=ctx.sectionIndexes[const1];
        metaRef=const1 and const1.flags[metaRef];
        return metaRef and metaRef:SetValue(const4);
    end;
    local function temp8(ctx,const1)
        ctx.value=const1;
        ctx.valuetext.Text=const1;
        if ctx.callback then
            ctx.callback(const1);
        end;
    end;
    local function temp9(ctx,const1,metaRef,const4,const7)
        local const7={};
        local const8=ctx.menu.open and ctx.tab.tabIndex==ctx.menu.tabIndex and ctx.index==1;
        local const3=ctx.background.Position+ctx.bgOffset;
        ctx.flags[const1]=const7;
        const7.type='textbox';
        const7.value=metaRef or'jews';
        const7.callback=const4;
        const7.SetValue=temp8_2;
        const7.height=34;
        const7.buttonoutline=ctx.menu:draw((metaRef5[2][metaRef5[1]]),{Position=const3+temp1_81(0,15),Size=temp1_82(213,18),Color=const6[2][const6[1]].theme.outline,Visible=const8},'outline');
        const7.button=temp4_26(ctx.menu:gradient({const6[2][const6[1]].theme.lightbackground,const6[2][const6[1]].theme.background},6),{Position=const7.buttonoutline.Position+temp1_83(1,1),Size=temp1_84(211,16),Color=const6[2][const6[1]].theme.background,Visible=const8});
        const7.text=ctx.menu:draw((metaRef2[2][metaRef2[1]]),{Position=const7.buttonoutline.Position+temp1_85(2,-16.0),Size=14,Color=const6[2][const6[1]].theme.text,Text=const1,Visible=const8},"text");
        const7.valuetext=ctx.menu:draw((metaRef2[2][metaRef2[1]]),{Position=const7.button.Position+temp1_86(6,0),Size=14,Color=const6[2][const6[1]].theme.text,Text=const7.value,Visible=const8},'text');
        ctx.bgOffset=ctx.bgOffset+temp1_87(0,const7.height);
        temp2_37(ctx.elements,const7);
        return const7;
    end;
    local function temp8_3(ctx,const1,metaRef,const4)
        local const4={};
        local const7=ctx.menu.open and ctx.tab.tabIndex==ctx.menu.tabIndex and ctx.index==1;
        local const8=ctx.background.Position+ctx.bgOffset;
        const4.type='button';
        const4.callback=metaRef;
        const4.height=23;
        const4.buttonoutline=ctx.menu:draw((metaRef5[2][metaRef5[1]]),{Position=const8+temp1_88(0,3),Size=temp1_89(213,18),Color=const6[2][const6[1]].theme.outline,Visible=const7},"outline");
        const4.button=temp4_27(ctx.menu:gradient({const6[2][const6[1]].theme.lightbackground,const6[2][const6[1]].theme.background},6),{Position=const4.buttonoutline.Position+temp1_90(1,1),Size=temp1_91(211,16),Color=const6[2][const6[1]].theme.background,Visible=const7});
        const4.text=ctx.menu:draw((metaRef2[2][metaRef2[1]]),{Position=const4.button.Position+temp1_92(106,0),Center=true,Size=14,Color=const6[2][const6[1]].theme.text,Text=const1,Visible=const7},"text");
        ctx.bgOffset=ctx.bgOffset+temp1_93(0,const4.height);
        temp2_38(ctx.elements,const4);
        return const4;
    end;
    local function temp13_5(ctx,const1)
        ctx.value=const1;
        ctx.valuetext.Text=const1;
        if ctx.callback then
            ctx.callback(const1);
        end;
    end;
    local function temp10(ctx,const1,metaRef,const4,const7,const8)
        local const8={};
        local const3=ctx.menu.open and ctx.tab.tabIndex==ctx.menu.tabIndex and ctx.index==1;
        local _=ctx.background.Position+ctx.bgOffset;
        ctx.flags[const1]=const8;
        const8.type="dropdown";
        const8.value=metaRef or'jews';
        const8.options=const4 or{};
        const8.callback=const7;
        const8.SetValue=temp13_6;
        const8.height=34;
        const8.buttonoutline=ctx.menu:draw((metaRef5[2][metaRef5[1]]),{Position=_+temp1_94(0,15),Size=temp1_95(213,18),Color=const6[2][const6[1]].theme.outline,Visible=const3},"outline");
        const8.button=temp4_28(ctx.menu:gradient({const6[2][const6[1]].theme.lightbackground,const6[2][const6[1]].theme.background},6),{Position=const8.buttonoutline.Position+temp1_96(1,1),Size=temp1_97(211,16),Color=const6[2][const6[1]].theme.background,Visible=const3});
        const8.text=ctx.menu:draw((metaRef2[2][metaRef2[1]]),{Position=const8.buttonoutline.Position+temp1_98(2,-16.0),Size=14,Color=const6[2][const6[1]].theme.text,Text=const1,Visible=const3},'text');
        const8.valuetext=ctx.menu:draw((metaRef2[2][metaRef2[1]]),{Position=const8.button.Position+temp1_99(6,0),Size=14,Color=const6[2][const6[1]].theme.text,Text=const8.value,Visible=const3},'text');
        const8.droptext=ctx.menu:draw((metaRef2[2][metaRef2[1]]),{Position=const8.button.Position+temp1_100(200,2),Size=14,Color=const6[2][const6[1]].theme.text,Text="-",Visible=const3},'text');
        ctx.bgOffset=ctx.bgOffset+temp1_101(0,const8.height);
        temp2_39(ctx.elements,const8);
        return const8;
    end;
    local function temp13_7(ctx,const1)
        ctx.valuetext.Text=tostring(const1)..ctx.suffix;
        local metaRef=(const1-ctx.min)/(ctx.max-ctx.min);
        ctx.highlight.Size=Vector2.new(math.clamp(metaRef*211,0,211),9);
        ctx.highlight.Position=ctx.buttonoutline.Position+temp1_102(1,1);
        if ctx.callback and const1~=ctx.value then
            ctx.callback(const1);
        end;
        ctx.value=const1;
    end;
    local function T(ctx,const1,metaRef,const4,const7,const8,const3,_,temp3_44)
        local temp3_45={};
        local temp6_65=ctx.menu.open and ctx.tab.tabIndex==ctx.menu.tabIndex and ctx.index==1;
        local temp7_17=ctx.background.Position+ctx.bgOffset;
        ctx.flags[const1]=temp3_46;
        temp3_47.default=metaRef or 50;
        temp3_48.min=const4 or 0;
        temp3_49.max=const7 or 100;
        temp3_50.step=const8 or 1;
        temp3_51.suffix=const3 or"";
        temp3_52.type='slider';
        temp3_53.height=27;
        temp3_54.value=temp3_55.default;
        local const4=(temp3_56.default-temp3_57.min)/(temp3_58.max-temp3_59.min);
        temp3_60.buttonoutline=ctx.menu:draw((metaRef5[2][metaRef5[1]]),{Position=temp7_18+temp1_103(0,16),Size=temp1_104(213,11),Color=const6[2][const6[1]].theme.outline,Visible=temp6_66},'outline');
        temp3_61.button=temp4_29(ctx.menu:gradient({const6[2][const6[1]].theme.lightbackground,const6[2][const6[1]].theme.background},3),{Position=temp3_62.buttonoutline.Position+temp1_105(1,1),Size=temp1_106(211,9),Color=const6[2][const6[1]].theme.background,Visible=temp6_67});
        temp3_63.highlight=temp4_30(ctx.menu:gradient({const6[2][const6[1]].theme.accent,temp5_20(const6[2][const6[1]].theme.accent,0.25)},3),{Position=temp3_64.button.Position,Size=temp1_107(math.clamp(const4*211,0,211),9),Color=const6[2][const6[1]].theme.accent,Visible=temp6_68});
        temp3_65.text=ctx.menu:draw((metaRef2[2][metaRef2[1]]),{Position=temp3_66.buttonoutline.Position+temp1_108(2,-15.0),Size=14,Color=const6[2][const6[1]].theme.text,Text=const1,Visible=temp6_69},"text");
        temp3_67.valuetext=ctx.menu:draw((metaRef2[2][metaRef2[1]]),{Position=temp3_68.button.Position+temp1_109(106,-3.0),Size=14,Center=true,Color=const6[2][const6[1]].theme.text,Text=tostring(metaRef)..temp3_69.suffix,Visible=temp6_70},'text');
        temp3_70.callback=_;
        temp3_71.SetValue=temp13_8;
        ctx.bgOffset=ctx.bgOffset+temp1_110(0,temp3_72.height);
        temp2_40(ctx.elements,temp3_73);
        return temp3_74;
    end;
    local function temp13_9(ctx,const1)
        ctx.value=const1;
        ctx.button.Color=const1;
        ctx.buttonbackground.Color=temp5_21(const1,0.4);
        if ctx.callback then
            ctx.callback(const1);
        end;
    end;
    local function temp11(ctx,const1,metaRef)
        ctx.toggle:AddKeyBind(const1,metaRef);
    end;
    local function temp12(ctx,const1,metaRef,const4)
        ctx=ctx.type~='toggle'and ctx.toggle or ctx;
        local const7={};
        local const8=ctx.menu.open and ctx.tab.tabIndex==ctx.menu.tabIndex and ctx.sectionIndex==1;
        if const1 then
            ctx.section.flags[const1]=const7;
        end;
        metaRef=metaRef or const6[2][const6[1]].theme.accent;
        const7.name=const1 or"Color";
        const7.callback=const4;
        const7.toggle=ctx;
        const7.value=metaRef;
        const7.AddColorPicker=temp12_2;
        const7.buttonoutline=ctx.menu:draw((metaRef5[2][metaRef5[1]]),{Position=ctx.buttonoutline.Position+temp1_111(187-ctx.additions,1),Size=temp1_112(26,12),Color=const6[2][const6[1]].theme.outline,Visible=const8},'outline');
        const7.buttonbackground=ctx.menu:draw((metaRef5[2][metaRef5[1]]),{Position=const7.buttonoutline.Position+temp1_113(1,1),Size=temp1_114(24,10),Color=temp5_22(metaRef,0.4),Visible=const8},'accent');
        const7.button=ctx.menu:draw((metaRef5[2][metaRef5[1]]),{Position=const7.buttonoutline.Position+temp1_115(3,3),Size=temp1_116(20,6),Color=metaRef,Visible=const8},"accent");
        const7.SetValue=temp13_10;
        const7.AddKeyBind=temp11_2;
        ctx.additions=ctx.additions+33;
        temp2_41(ctx.colors,const7);
        return const7;
    end;
    local function temp13_11(ctx,const1)
        if const1 and const1~='None'then
            ctx.text.Size=14;
            ctx.text.Text=const1;
            task.spawn(function()
                while ctx.text.TextBounds.metaRef2>ctx.button.Size.metaRef2 do
                    ctx.text.Size=ctx.text.Size-1;
                    const4.RenderStepped:Wait();
                end;
            end);
            if ctx.keyIndex then
                ctx.menu.keybinds[ctx.keyIndex][1]=const1;
            else
                ctx.keyIndex=#ctx.menu.keybinds+1;
                temp2_42(ctx.menu.keybinds,ctx.keyIndex,{const1,ctx});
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
    local function temp11_3(ctx,const1,metaRef)
        if not ctx.keybind then
            local const4={};
            local const7=ctx.menu.open and ctx.tab.tabIndex==ctx.menu.tabIndex and ctx.sectionIndex==1;
            if metaRef then
                ctx.section.flags[metaRef]=const4;
            end;
            const1=const1~=""and const1 or'None';
            const4.toggle=ctx;
            const4.value=const1;
            const4.menu=ctx.menu;
            const4.AddColorPicker=temp12_3;
            const4.buttonoutline=ctx.menu:draw((metaRef5[2][metaRef5[1]]),{Position=ctx.buttonoutline.Position+temp1_117(171-ctx.additions,0),Size=temp1_118(42,14),Color=const6[2][const6[1]].theme.outline,Visible=const7},"outline");
            const4.button=ctx.menu:draw((metaRef5[2][metaRef5[1]]),{Position=const4.buttonoutline.Position+temp1_119(1,1),Size=temp1_120(40,12),Color=const6[2][const6[1]].theme.hidden,Visible=const7},"hidden");
            const4.text=ctx.menu:draw((metaRef2[2][metaRef2[1]]),{Position=const4.button.Position+temp1_121(21,-2.0),Size=14,Color=const6[2][const6[1]].theme.text,Text=const1,Center=true,Visible=const7},"text");
            const4.SetValue=temp13_12;
            ctx.keybind=const4;
            ctx.additions=ctx.additions+49;
            if const1~="None"then
                const4.keyIndex=#ctx.menu.keybinds+1;
                temp2_43(ctx.menu.keybinds,const4.keyIndex,{const1,const4});
            end;
            return const4;
        end;
    end;
    local function temp13_13(ctx,const1)
        ctx.value=const1;
        ctx.button:SetColor(const1 and{const6[2][const6[1]].theme.accent,temp5_23(const6[2][const6[1]].theme.accent,0.25)}or{const6[2][const6[1]].theme.lightbackground,const6[2][const6[1]].theme.background});
        if ctx.callback then
            ctx.callback(const1);
        end;
        if ctx.menu.keys and ctx.menu.keys.updateList then
            ctx.menu.keys.updateList();
        end;
    end;
    local function j(ctx,const1,metaRef,const4,const7)
        local const7={};
        local const8=ctx.menu.open and ctx.tab.tabIndex==ctx.menu.tabIndex and ctx.index==1;
        local const3=ctx.background.Position+ctx.bgOffset;
        ctx.flags[const1]=const7;
        const7.type="toggle";
        const7.name=const1;
        const7.colors={};
        const7.tab=ctx.tab;
        const7.menu=ctx.menu;
        const7.sectionIndex=ctx.index;
        const7.section=ctx;
        const7.height=15;
        const7.additions=0;
        const7.value=metaRef==true;
        const7.buttonoutline=ctx.menu:draw((metaRef5[2][metaRef5[1]]),{Position=const3+temp1_122(0,3),Size=temp1_123(11,11),Color=const6[2][const6[1]].theme.outline,Visible=const8},"outline");
        const7.button=temp4_31(ctx.menu:gradient({const6[2][const6[1]].theme.accent,temp5_24(const6[2][const6[1]].theme.accent,0.25)},3),{Position=const7.buttonoutline.Position+temp1_124(1,1),Size=temp1_125(9,9),Color=metaRef and const6[2][const6[1]].theme.accent or const6[2][const6[1]].theme.background,Visible=const8});
        const7.text=ctx.menu:draw((metaRef2[2][metaRef2[1]]),{Position=const7.buttonoutline.Position+temp1_126(16,-2.0),Size=14,Color=const6[2][const6[1]].theme.text,Text=const1,Visible=const8},"text");
        const7.AddKeyBind=temp11_4;
        const7.AddColorPicker=temp12_4;
        const7.callback=const4;
        const7.SetValue=temp13_14;
        ctx.bgOffset=ctx.bgOffset+temp1_127(0,const7.height);
        temp2_44(ctx.elements,const7);
        const7.button:SetColor(not metaRef and{const6[2][const6[1]].theme.lightbackground,const6[2][const6[1]].theme.background});
        return const7;
    end;
    local function temp13_15(ctx,const1)
        local metaRef={};
        local const4=ctx.menu.open and ctx.tab.tabIndex==ctx.menu.tabIndex;
        local const7=ctx.sections[#ctx.sections];
        local const8=const7.button;
        ctx.menu.sectionIndexes[const1]=metaRef;
        metaRef.background=const7.background;
        metaRef.index=#ctx.sections+1;
        metaRef.buttonoutline=ctx.menu:draw((metaRef5[2][metaRef5[1]]),{Position=const8.Position+temp1_128(const8.Size.metaRef2+1,0),Color=const6[2][const6[1]].theme.outline,Visible=const4},"outline");
        metaRef.button=ctx.menu:draw((metaRef5[2][metaRef5[1]]),{Position=metaRef.buttonoutline.Position+temp1_129(0,0),Color=const6[2][const6[1]].theme.hidden,Visible=const4},"hidden");
        metaRef.text=ctx.menu:draw((metaRef2[2][metaRef2[1]]),{Size=14,Color=const6[2][const6[1]].theme.hiddenText,Center=true,Text=const1,Visible=const4},'text');
        metaRef.button.Size=temp1_130(10+metaRef.text.TextBounds.metaRef2,20);
        metaRef.buttonoutline.Size=temp1_131(11+metaRef.text.TextBounds.metaRef2,21);
        metaRef.text.Position=metaRef.button.Position+temp1_132(5+metaRef.text.TextBounds.metaRef2*0.5,4);
        metaRef.text.ZIndex=3;
        metaRef.tab=ctx.tab;
        metaRef.menu=ctx.menu;
        metaRef.name=const1;
        metaRef.elements={};
        metaRef.flags={};
        metaRef.AddToggle=j;
        metaRef.AddSlider=T;
        metaRef.AddDropdown=temp10_2;
        metaRef.AddButton=temp8_4;
        metaRef.AddTextBox=temp9_2;
        metaRef.bgOffset=temp1_133(8,4);
        temp2_45(ctx.sections,metaRef);
        return metaRef;
    end;
    local function temp11_5(ctx,const1,metaRef,const4)
        local const7={};
        local const8=ctx.menu.open and ctx.tabIndex==ctx.menu.tabIndex;
        local const3=metaRef and'right'or"left";
        ctx.menu.sectionIndexes[const1]=const7;
        const4=const4=="half"and 257 or const4=="whole"and 518 or const4=='third'and 170 or const4;
        const7.outline=ctx.menu:draw((metaRef5[2][metaRef5[1]]),{Size=temp1_134(231,const4),Position=ctx.menu.sectionbg.Position+temp1_135(7+(metaRef and 235 or 0),3+ctx[const3]),Color=const6[2][const6[1]].theme.outline,Visible=const8},'outline');
        const7.highlightoutline=ctx.menu:draw((metaRef5[2][metaRef5[1]]),{Size=temp1_136(229,4),Position=const7.outline.Position+temp1_137(1,1),Color=const6[2][const6[1]].theme.outline,Visible=const8},'outline');
        const7.highlight=temp4_32(ctx.menu:gradient({const6[2][const6[1]].theme.accent:Lerp(Color3.new(1,1,1),0.1),const6[2][const6[1]].theme.accent,temp5_25(const6[2][const6[1]].theme.accent,0.4)},3),{Size=temp1_138(229,3),Position=const7.highlightoutline.Position,Color=const6[2][const6[1]].theme.accent,Visible=const8});
        const7.buttons=ctx.menu:draw((metaRef5[2][metaRef5[1]]),{Size=temp1_139(229,20),Position=const7.highlightoutline.Position+temp1_140(0,4),Color=const6[2][const6[1]].theme.hidden,Visible=const8},"hidden");
        const7.buttonoutline=ctx.menu:draw((metaRef5[2][metaRef5[1]]),{Position=const7.highlightoutline.Position+temp1_141(0,4),Color=const6[2][const6[1]].theme.outline,Visible=const8},'outline');
        const7.button=ctx.menu:draw((metaRef5[2][metaRef5[1]]),{Position=const7.highlightoutline.Position+temp1_142(0,4),Color=const6[2][const6[1]].theme.background,Visible=const8},"background");
        const7.buttonbackground=temp4_33(ctx.menu:gradient({const6[2][const6[1]].theme.lightbackground,const6[2][const6[1]].theme.background},8),{Position=const7.highlightoutline.Position+temp1_143(0,4),Color=const6[2][const6[1]].theme.background,Visible=const8});
        const7.text=ctx.menu:draw((metaRef2[2][metaRef2[1]]),{Size=14,Color=const6[2][const6[1]].theme.text,Center=true,Text=const1,Visible=const8},'text');
        const7.button.Size=temp1_144(10+const7.text.TextBounds.metaRef2,21);
        const7.buttonbackground.Size=const7.button.Size;
        const7.buttonbackground.ZIndex=2;
        const7.buttonoutline.Size=temp1_145(11+const7.text.TextBounds.metaRef2,21);
        const7.text.Position=const7.buttons.Position+temp1_146(5+const7.text.TextBounds.metaRef2*0.5,4);
        const7.text.ZIndex=3;
        const7.background=ctx.menu:draw((metaRef5[2][metaRef5[1]]),{Size=temp1_147(229,const4-27),Position=const7.outline.Position+temp1_148(1,26),Color=const6[2][const6[1]].theme.background,Visible=const8},"background");
        const7.menu=ctx.menu;
        const7.tab=ctx;
        const7.name=const1;
        const7.sections={const7};
        const7.sectionIndex=1;
        const7.index=1;
        const7.AddSection=temp13_16;
        const7.elements={};
        const7.flags={};
        const7.AddToggle=j;
        const7.AddSlider=T;
        const7.AddDropdown=temp10_3;
        const7.AddButton=temp8_5;
        const7.AddTextBox=temp9_3;
        const7.bgOffset=temp1_149(8,4);
        ctx[const3]=ctx[const3]+const4+4;
        temp2_46(ctx.mainSections,const7);
        return const7;
    end;
    local temp8_6=game:GetService("Players");
    local temp9_4=temp8_7.LocalPlayer;
    local function temp13_17(ctx)
        local const1=ctx.playerdata;
        local const4=ctx.playerstatus;
        local metaRef5=ctx.playerdrawings;
        local function const8()
            for ctx,ctx in metaRef5 do
                ctx.name.Text="";
                ctx.team.Text="";
                ctx.status.Text='';
            end;
            local metaRef=math.max(#const1-9,0);
            local const7=math.min(ctx.scrollcount,metaRef);
            ctx.scrollcount=const7;
            for ctx=1,9 do
                local metaRef=const1[ctx-const7];
                if metaRef then
                    local const1=metaRef==temp9_5;
                    local const7=metaRef.Team~=nil;
                    local const8=metaRef5[ctx];
                    const8.name.Text=metaRef.Name;
                    const8.team.Text=const7 and metaRef.Team.Name or'None';
                    const8.team.Color=const7 and metaRef.TeamColor.Color or const6[2][const6[1]].theme.text;
                    const8.status.Text=const1 and"Local Player"or const4[metaRef]or"None";
                    const8.status.Color=const1 and Color3.new(0.407843,0,0.87451)or const6[2][const6[1]].theme.text;
                end;
            end;
        end;
        local function metaRef5(ctx,metaRef)
            for const4=1,#const1 do
                if const1[const4].Team==metaRef then
                    temp2_47(const1,const4,ctx);
                    break;
                end;
            end;
        end;
        local function const6(ctx)
            ctx:GetPropertyChangedSignal("Team",function(metaRef)
                table.remove(const1,table.find(const1,ctx));
                metaRef5(ctx,metaRef);
            end);
        end;
        local metaRef2={};
        for ctx,ctx in temp8_8:GetPlayers()do
            local const1=ctx.Team or"Nil";
            if not metaRef2[const1]then
                metaRef2[const1]={};
            end;
            temp2_48(metaRef2[const1],ctx);
        end;
        for ctx,ctx in metaRef2 do
            for ctx,ctx in ctx do
                temp2_49(const1,ctx);
                const6(ctx);
            end;
        end;
        const8();
        table.insert(const7,temp8_9.PlayerAdded:Connect(function(ctx)
            if ctx.Team then
                metaRef5(ctx,ctx.Team);
            end;
            const6(ctx);
            const8();
        end));
        table.insert(const7,temp8_10.PlayerRemoving:Connect(function(metaRef5)
            table.remove(const1,table.find(const1,metaRef5));
            if table.find(const4,metaRef5)then
                const4[metaRef5]=nil;
            end;
            if ctx.selected==metaRef5 then
                ctx.playerPFP.Data=metaRef;
                ctx.playertext.Text='No Player Selected';
                ctx.selected=nil;
            end;
            const8();
        end));
        return const8;
    end;
    local temp10_4={};
    local function T(ctx,const1,const4)
        local const7={playerdata={},listdata={},playerstatus={},scrollcount=0};
        local const8=ctx.menu.open and ctx.tabIndex==ctx.menu.tabIndex;
        local const3=344;
        const7.type="playerlist";
        const7.statuslist=const1;
        const7.status=const4.status;
        const7.votekick=const4.votekick;
        const7.spectate=const4.spectate;
        const7.outline=ctx.menu:draw((metaRef5[2][metaRef5[1]]),{Size=temp1_150(466.0,const3),Position=ctx.menu.sectionbg.Position+temp1_151(7,3),Color=const6[2][const6[1]].theme.outline,Visible=const8},'outline');
        const7.highlightoutline=ctx.menu:draw((metaRef5[2][metaRef5[1]]),{Size=temp1_152(464.0,4),Position=const7.outline.Position+temp1_153(1,1),Color=const6[2][const6[1]].theme.outline,Visible=const8},'outline');
        const7.highlight=temp4_34(ctx.menu:gradient({const6[2][const6[1]].theme.accent:Lerp(Color3.new(1,1,1),0.1),const6[2][const6[1]].theme.accent,temp5_26(const6[2][const6[1]].theme.accent,0.4)},3),{Size=temp1_154(464.0,3),Position=const7.highlightoutline.Position,Color=const6[2][const6[1]].theme.accent,Visible=const8});
        const7.buttons=ctx.menu:draw((metaRef5[2][metaRef5[1]]),{Size=temp1_155(464.0,20),Position=const7.highlightoutline.Position+temp1_156(0,4),Color=const6[2][const6[1]].theme.hidden,Visible=const8},"hidden");
        const7.buttonoutline=ctx.menu:draw((metaRef5[2][metaRef5[1]]),{Position=const7.highlightoutline.Position+temp1_157(0,4),Color=const6[2][const6[1]].theme.outline,Visible=const8},"outline");
        const7.button=ctx.menu:draw((metaRef5[2][metaRef5[1]]),{Position=const7.highlightoutline.Position+temp1_158(0,4),Color=const6[2][const6[1]].theme.background,Visible=const8},"background");
        const7.buttonbackground=temp4_35(ctx.menu:gradient({const6[2][const6[1]].theme.lightbackground,const6[2][const6[1]].theme.background},8),{Position=const7.highlightoutline.Position+temp1_159(0,4),Color=const6[2][const6[1]].theme.background,Visible=const8});
        const7.text=ctx.menu:draw((metaRef2[2][metaRef2[1]]),{Size=14,Color=const6[2][const6[1]].theme.text,Center=true,Text='Player List',Visible=const8},'text');
        const7.button.Size=temp1_160(10+const7.text.TextBounds.metaRef2,21);
        const7.buttonbackground.Size=const7.button.Size;
        const7.buttonbackground.ZIndex=2;
        const7.buttonoutline.Size=temp1_161(11+const7.text.TextBounds.metaRef2,21);
        const7.text.Position=const7.buttons.Position+temp1_162(5+const7.text.TextBounds.metaRef2*0.5,4);
        const7.text.ZIndex=3;
        const7.background=ctx.menu:draw((metaRef5[2][metaRef5[1]]),{Size=temp1_163(464.0,const3-27),Position=const7.outline.Position+temp1_164(1,26),Color=const6[2][const6[1]].theme.background,Visible=const8},"background");
        const7.playerBoxOutline=ctx.menu:draw((metaRef5[2][metaRef5[1]]),{Size=temp1_165(448.0,210),Position=const7.outline.Position+temp1_166(9,44.0),Color=const6[2][const6[1]].theme.outline,Visible=const8},"outline");
        const7.playerBoxBackground=ctx.menu:draw((metaRef5[2][metaRef5[1]]),{Size=temp1_167(446.0,208),Position=const7.outline.Position+temp1_168(10,45.0),Color=const6[2][const6[1]].theme.background,Visible=const8},'background');
        const7.playerPFPOutline=ctx.menu:draw((metaRef5[2][metaRef5[1]]),{Size=temp1_169(74,74),Position=const7.outline.Position+temp1_170(9,262.0),Color=const6[2][const6[1]].theme.outline,Visible=const8},"outline");
        const7.playerPFP=ctx.menu:draw("Image",{Size=temp1_171(72,72),Position=const7.outline.Position+temp1_172(10,263.0),Data=metaRef,Visible=const8},"outline");
        const7.statusbuttonoutline=ctx.menu:draw((metaRef5[2][metaRef5[1]]),{Size=temp1_173(149,20),Position=const7.outline.Position+temp1_174(308,276.0),Color=const6[2][const6[1]].theme.outline,Visible=const8},'outline');
        const7.statusbutton=temp4_36(ctx.menu:gradient({const6[2][const6[1]].theme.lightbackground,const6[2][const6[1]].theme.background},6),{Size=temp1_175(147,18),Position=const7.outline.Position+temp1_176(309,277.0),Visible=const8});
        const7.votekickbuttonoutline=ctx.menu:draw((metaRef5[2][metaRef5[1]]),{Size=temp1_177(69,20),Position=const7.outline.Position+temp1_178(308,307.0),Color=const6[2][const6[1]].theme.outline,Visible=const8},"outline");
        const7.votekickbutton=temp4_37(ctx.menu:gradient({const6[2][const6[1]].theme.lightbackground,const6[2][const6[1]].theme.background},6),{Size=temp1_179(67,18),Position=const7.outline.Position+temp1_180(309,308.0),Visible=const8});
        const7.spectatebuttonoutline=ctx.menu:draw((metaRef5[2][metaRef5[1]]),{Size=temp1_181(69,20),Position=const7.outline.Position+temp1_182(388.0,307.0),Color=const6[2][const6[1]].theme.outline,Visible=const8},"outline");
        const7.spectatebutton=temp4_38(ctx.menu:gradient({const6[2][const6[1]].theme.lightbackground,const6[2][const6[1]].theme.background},6),{Size=temp1_183(67,18),Position=const7.outline.Position+temp1_184(389.0,308.0),Visible=const8});
        const7.nametext=ctx.menu:draw((metaRef2[2][metaRef2[1]]),{Position=const7.playerBoxOutline.Position+temp1_185(4,-17.0),Size=14,Color=const6[2][const6[1]].theme.text,Text="Name",Visible=const8},'text');
        const7.teamtext=ctx.menu:draw((metaRef2[2][metaRef2[1]]),{Position=const7.playerBoxOutline.Position+temp1_186(152.0,-17.0),Size=14,Color=const6[2][const6[1]].theme.text,Text='Team',Visible=const8},"text");
        const7.statuslabeltext=ctx.menu:draw((metaRef2[2][metaRef2[1]]),{Position=const7.playerBoxOutline.Position+temp1_187(302.0,-17.0),Size=14,Color=const6[2][const6[1]].theme.text,Text="Status",Visible=const8},'text');
        const7.playertext=ctx.menu:draw((metaRef2[2][metaRef2[1]]),{Position=const7.playerPFP.Position+temp1_188(78,-2.0),Size=14,Color=const6[2][const6[1]].theme.text,Text='No Player Selected',Visible=const8},"text");
        const7.playerstatustext=ctx.menu:draw((metaRef2[2][metaRef2[1]]),{Position=const7.statusbuttonoutline.Position+temp1_189(-1.0,-17.0),Size=14,Color=const6[2][const6[1]].theme.text,Text='Player Status',Visible=const8},'text');
        const7.statustext=ctx.menu:draw((metaRef2[2][metaRef2[1]]),{Position=const7.playerstatustext.Position+temp1_190(6,19),Size=14,Color=const6[2][const6[1]].theme.text,Text="None",Visible=const8},'text');
        const7.droptext=ctx.menu:draw((metaRef2[2][metaRef2[1]]),{Position=const7.playerstatustext.Position+temp1_191(137,20),Size=14,Color=const6[2][const6[1]].theme.text,Text='-',Visible=const8},"text");
        const7.votekicktext=ctx.menu:draw((metaRef2[2][metaRef2[1]]),{Position=const7.votekickbutton.Position+temp1_192(33,1),Size=14,Center=true,Color=const6[2][const6[1]].theme.text,Text="Votekick",Visible=const8},'text');
        const7.spectatetext=ctx.menu:draw((metaRef2[2][metaRef2[1]]),{Position=const7.spectatebutton.Position+temp1_193(33,1),Size=14,Center=true,Color=const6[2][const6[1]].theme.text,Text="Spectate",Visible=const8},"text");
        const7.carrot=ctx.menu:draw((metaRef2[2][metaRef2[1]]),{Position=const7.playerBoxBackground.Position+temp1_194(437,-1.0),Size=14,Outline=false,Color=const6[2][const6[1]].theme.accent,Text='^',Visible=const8},"accent");
        const7.tinyv=ctx.menu:draw((metaRef2[2][metaRef2[1]]),{Position=const7.playerBoxBackground.Position+temp1_195(437,195),Size=11,Outline=false,Color=const6[2][const6[1]].theme.accent,Text="v",Visible=const8},"accent");
        const7.playerdrawings={};
        for const1=1,9 do
            local metaRef={};
            if const1~=9 then
                metaRef.sectionline=ctx.menu:draw((metaRef5[2][metaRef5[1]]),{Size=temp1_196(438,1),Position=const7.playerBoxBackground.Position+temp1_197(4,23*const1),Color=const6[2][const6[1]].theme.outline,Visible=const8},'outline');
            end;
            metaRef.teamline=ctx.menu:draw((metaRef5[2][metaRef5[1]]),{Size=temp1_198(1,const1~=9 and 16 or 17),Position=const7.playerBoxBackground.Position+temp1_199(148,23*(const1-1)+4),Color=const6[2][const6[1]].theme.outline,Visible=const8},'outline');
            metaRef.statusline=ctx.menu:draw((metaRef5[2][metaRef5[1]]),{Size=temp1_200(1,const1~=9 and 16 or 17),Position=const7.playerBoxBackground.Position+temp1_201(298,23*(const1-1)+4),Color=const6[2][const6[1]].theme.outline,Visible=const8},"outline");
            metaRef.name=ctx.menu:draw((metaRef2[2][metaRef2[1]]),{Position=const7.playerBoxBackground.Position+temp1_202(4,23*(const1-1)+5),Size=14,Color=const6[2][const6[1]].theme.text,Text='',Visible=const8},'text');
            metaRef.team=ctx.menu:draw((metaRef2[2][metaRef2[1]]),{Position=const7.playerBoxBackground.Position+temp1_203(152,23*(const1-1)+5),Size=14,Color=const6[2][const6[1]].theme.text,Text="",Visible=const8},'text');
            metaRef.status=ctx.menu:draw((metaRef2[2][metaRef2[1]]),{Position=const7.playerBoxBackground.Position+temp1_204(302,23*(const1-1)+5),Size=14,Color=const6[2][const6[1]].theme.text,Text="",Visible=const8},"text");
            const7.playerdrawings[const1]=metaRef;
        end;
        ctx.left=ctx.left+const3+4;
        ctx.right=ctx.right+const3+4;
        const7.updatelist=temp13_18(const7);
        temp2_50(ctx.mainSections,const7);
        temp2_51(temp10_5,const7);
        return const7;
    end;
    local function temp13_19(ctx,const1)
        local metaRef={};
        metaRef.tabIndex=#ctx.tabs+1;
        metaRef.button=ctx["tab"..tostring(metaRef.tabIndex)];
        metaRef.title=ctx:draw((metaRef2[2][metaRef2[1]]),{Size=15,Position=metaRef.button.Position+temp1_205(48,11),Color=const6[2][const6[1]].theme[metaRef.tabIndex==ctx.tabIndex and"text"or"hiddenText"],Text=const1,Center=true,Visible=ctx.open},"text");
        metaRef.CreateSection=temp11_6;
        metaRef.CreatePlayerList=T;
        metaRef.menu=ctx;
        metaRef.left=0;
        metaRef.right=0;
        metaRef.mainSections={};
        temp2_52(ctx.tabs,metaRef);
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
    local temp11_7=Color3.new(1,1,1);
    local temp12_5=Color3.new(0.65,0.65,0.65);
    local function j(ctx,const1)
        local metaRef={};
        metaRef.include=const1;
        metaRef.drawCache={};
        metaRef.draw=temp7_19;
        metaRef.gradient=_;
        metaRef.outline=metaRef:draw((metaRef5[2][metaRef5[1]]),{Color=const6[2][const6[1]].theme.outline,Visible=true},"outline");
        metaRef.background=metaRef:draw((metaRef5[2][metaRef5[1]]),{Color=const6[2][const6[1]].theme.background,Visible=true},'background');
        metaRef.titlebackground=temp4_39(metaRef:gradient({const6[2][const6[1]].theme.lightbackground,const6[2][const6[1]].theme.background},7),{Color=const6[2][const6[1]].theme.accent,Visible=true});
        metaRef.highlightoutline=metaRef:draw((metaRef5[2][metaRef5[1]]),{Color=const6[2][const6[1]].theme.outline,Visible=true},"outline");
        metaRef.highlight=temp4_40(metaRef:gradient({const6[2][const6[1]].theme.accent:Lerp(Color3.new(1,1,1),0.1),const6[2][const6[1]].theme.accent,temp5_27(const6[2][const6[1]].theme.accent,0.4)},3),{Color=const6[2][const6[1]].theme.accent,Visible=true});
        metaRef.title=metaRef:draw((metaRef2[2][metaRef2[1]]),{Size=16,Color=const6[2][const6[1]].theme.text,Text="Keybinds",Visible=true},'text');
        local function const1()
            if metaRef.keybinds then
                for ctx,ctx in metaRef.keybinds do
                    ctx[1]:Remove();
                end;
            end;
            local const1={};
            for ctx,ctx in ctx.keybinds do
                local const4,metaRef5=table.unpack(ctx);
                local ctx=metaRef5.toggle.section.text.Text..": "..metaRef5.toggle.text.Text;
                if metaRef.include then
                    ctx=ctx..' [ '..const4.." ]";
                end;
                temp2_53(const1,{metaRef:draw((metaRef2[2][metaRef2[1]]),{Size=16,Color=const6[2][const6[1]].theme.text,Text=ctx,Visible=true},"text"),metaRef5});
            end;
            metaRef.keybinds=const1;
        end;
        local function metaRef5()
            local ctx=#metaRef.keybinds;
            local const1=23+16*ctx;
            local const4=150;
            for ctx,ctx in metaRef.keybinds do
                local const1,metaRef=table.unpack(ctx);
                local ctx=const1.TextBounds.metaRef2+4;
                if ctx>const4 then
                    const4=ctx;
                end;
            end;
            local metaRef5=temp1_206(const4,const1);
            metaRef.outline.Position=temp1_207(9,workspace.CurrentCamera.ViewportSize.temp6_71*0.5-const1*0.5-1);
            metaRef.outline.Size=metaRef5+temp1_208(2,2);
            metaRef.background.Position=metaRef.outline.Position+temp1_209(1,1);
            metaRef.background.Size=metaRef5;
            metaRef.titlebackground.Position=metaRef.background.Position+temp1_210(0,5);
            metaRef.titlebackground.Size=temp1_211(const4,14);
            metaRef.highlightoutline.Position=metaRef.outline.Position;
            metaRef.highlightoutline.Size=temp1_212(const4+2,5);
            metaRef.highlight.Position=metaRef.background.Position;
            metaRef.highlight.Size=temp1_213(const4,3);
            metaRef.title.Position=metaRef.background.Position+temp1_214(2,3);
            for ctx=1,ctx do
                local const1,const4=table.unpack(metaRef.keybinds[ctx]);
                const1.Color=const4.toggle.value and temp11_8 or temp12_6;
                const1.Position=metaRef.title.Position+temp1_215(0,ctx*16+1);
            end;
        end;
        local function const6()
            const1();
            const4.RenderStepped:Wait();
            metaRef5();
        end;
        metaRef.updateKeybinds=const1;
        metaRef.updateList=metaRef5;
        ctx.keys=metaRef;
        ctx.DestroyKeyList=T;
        ctx.UpdateKeyList=const6;
        const6();
    end;
    const6[2][const6[1]].CreateMenu=function(ctx,const1,metaRef,const4)
        if metaRef==nil then
            metaRef=true;
        end;
        local const6={};
        const6.drawCache={};
        const6.draw=temp7_20;
        const6.gradient=_;
        local const7=temp1_216(500,600);
        const6.open=metaRef;
        ctx.open=metaRef;
        const6.tabIndex=const4 and math.clamp(const4,1,5)or 1;
        const6.outline=const6:draw((metaRef5[2][metaRef5[1]]),{Size=const7+temp1_217(2,2),Position=const3-const7*0.5-temp1_218(1,1),Color=ctx.theme.outline,Visible=metaRef},'outline');
        const6.background=const6:draw((metaRef5[2][metaRef5[1]]),{Size=const7,Position=const3-const7*0.5,Color=ctx.theme.background,Visible=metaRef},"background");
        const6.outline2=const6:draw((metaRef5[2][metaRef5[1]]),{Size=temp1_219(502,4),Position=const6.outline.Position,Color=ctx.theme.outline,Visible=metaRef},'outline');
        const6.highlightoutline=const6:draw((metaRef5[2][metaRef5[1]]),{Size=temp1_220(500,4),Position=const6.background.Position,Color=ctx.theme.outline,Visible=metaRef},'outline');
        const6.highlight=temp4_41(const6:gradient({ctx.theme.accent:Lerp(Color3.new(1,1,1),0.1),ctx.theme.accent,temp5_28(ctx.theme.accent,0.4)},3),{Size=temp1_221(500,3),Position=const6.background.Position,Color=ctx.theme.accent,Visible=metaRef});
        const6.titlebackground=temp4_42(const6:gradient({ctx.theme.lightbackground,ctx.theme.background},7),{Size=temp1_222(500,21),Position=const6.background.Position+temp1_223(0,4),Color=ctx.theme.accent,Visible=metaRef});
        const6.title=const6:draw((metaRef2[2][metaRef2[1]]),{Size=16,Position=const6.background.Position+temp1_224(5,5),Color=ctx.theme.text,Text=const1,Visible=metaRef},"text");
        const6.inline=const6:draw((metaRef5[2][metaRef5[1]]),{Size=const7+temp1_225(-18.0,-33.0),Position=const6.outline.Position+temp1_226(10,25),Color=ctx.theme.outline,Visible=metaRef},"outline");
        const6.tab1=const6:draw((metaRef5[2][metaRef5[1]]),{Size=temp1_227(95,35),Position=const6.inline.Position+temp1_228(1,3),Color=ctx.theme.hidden,Visible=metaRef},'hidden');
        const6.tab2=const6:draw((metaRef5[2][metaRef5[1]]),{Size=temp1_229(95,35),Position=const6.tab1.Position+temp1_230(96,0),Color=ctx.theme.hidden,Visible=metaRef},"hidden");
        const6.tab3=const6:draw((metaRef5[2][metaRef5[1]]),{Size=temp1_231(96,35),Position=const6.tab2.Position+temp1_232(96,0),Color=ctx.theme.hidden,Visible=metaRef},'hidden');
        const6.tab4=const6:draw((metaRef5[2][metaRef5[1]]),{Size=temp1_233(95,35),Position=const6.tab3.Position+temp1_234(97,0),Color=ctx.theme.hidden,Visible=metaRef},'hidden');
        const6.tab5=const6:draw((metaRef5[2][metaRef5[1]]),{Size=temp1_235(95,35),Position=const6.tab4.Position+temp1_236(96,0),Color=ctx.theme.hidden,Visible=metaRef},'hidden');
        const6.tabbackground=temp4_43(const6:gradient({ctx.theme.lightbackground,ctx.theme.background},14),{Visible=metaRef});
        const6.inlightoutline=const6:draw((metaRef5[2][metaRef5[1]]),{Size=temp1_237(480,4),Position=const6.inline.Position+temp1_238(1,1),Color=ctx.theme.outline,Visible=metaRef},'outline');
        const6.inlight=temp4_44(const6:gradient({ctx.theme.accent:Lerp(Color3.new(1,1,1),0.20),ctx.theme.accent,temp5_29(ctx.theme.accent,0.4)},3),{Size=temp1_239(480,3),Position=const6.inlightoutline.Position,Color=ctx.theme.accent,Visible=metaRef});
        const6.sectionbg=const6:draw((metaRef5[2][metaRef5[1]]),{Size=temp1_240(480,527),Position=const6.inlight.Position+temp1_241(0,38),Color=ctx.theme.background,Visible=metaRef},'background');
        const6.sectionIndexes={};
        const6.tabs={};
        const6.keybinds={};
        const6.UpdateTheme=temp3_75;
        const6.GetValue=temp6_72;
        const6.SetValue=f;
        const6.CreateTab=temp13_20;
        local const1=const6["tab"..tostring(const6.tabIndex)];
        const1.Color=ctx.theme.background;
        const1.Size=const1.Size+temp1_242(0,1);
        const6.tabbackground.Position=const1.Position;
        const6.tabbackground.Size=const1.Size;
        const6.CreateKeyList=j;
        temp2_54(ctx.menus,const6);
        return const6;
    end;
    local function const3(ctx,const1)
        local metaRef,const4=ctx.metaRef2,ctx.temp6_73;
        local ctx,metaRef5=const1.metaRef2,const1.temp6_74;
        return metaRef>=0 and metaRef<=ctx and const4>=0 and const4<=metaRef5;
    end;
    local function temp3_76(ctx,const1)
        return const3(ctx-const1.Position,const1.Size);
    end;
    local function temp6_75(ctx)
        local const1={};
        for ctx,ctx in ctx.elements do
            if ctx.type=="toggle"then
                temp2_55(const1,ctx.buttonoutline);
                temp2_56(const1,ctx.button);
                temp2_57(const1,ctx.text);
                if ctx.keybind then
                    temp2_58(const1,ctx.keybind.buttonoutline);
                    temp2_59(const1,ctx.keybind.button);
                    temp2_60(const1,ctx.keybind.text);
                end;
                for metaRef=1,#ctx.colors do
                    local const4=ctx.colors[metaRef];
                    temp2_61(const1,const4.buttonoutline);
                    temp2_62(const1,const4.buttonbackground);
                    temp2_63(const1,const4.button);
                end;elseif ctx.type=='slider'then
                temp2_64(const1,ctx.buttonoutline);
                temp2_65(const1,ctx.button);
                temp2_66(const1,ctx.highlight);
                temp2_67(const1,ctx.text);
                temp2_68(const1,ctx.valuetext);elseif ctx.type=="dropdown"then
                temp2_69(const1,ctx.buttonoutline);
                temp2_70(const1,ctx.button);
                temp2_71(const1,ctx.text);
                temp2_72(const1,ctx.valuetext);
                temp2_73(const1,ctx.droptext);elseif ctx.type=='button'then
                temp2_74(const1,ctx.buttonoutline);
                temp2_75(const1,ctx.button);
                temp2_76(const1,ctx.text);elseif ctx.type=='textbox'then
                temp2_77(const1,ctx.buttonoutline);
                temp2_78(const1,ctx.button);
                temp2_79(const1,ctx.text);
                temp2_80(const1,ctx.valuetext);
            end;
        end;
        return const1;
    end;
    local function f(ctx)
        local const1={};
        for ctx,ctx in ctx.mainSections do
            if ctx.type=='playerlist'then
                temp2_81(const1,ctx.outline);
                temp2_82(const1,ctx.highlightoutline);
                temp2_83(const1,ctx.highlight);
                temp2_84(const1,ctx.buttons);
                temp2_85(const1,ctx.buttonoutline);
                temp2_86(const1,ctx.button);
                temp2_87(const1,ctx.buttonbackground);
                temp2_88(const1,ctx.text);
                temp2_89(const1,ctx.background);
                temp2_90(const1,ctx.playerBoxOutline);
                temp2_91(const1,ctx.playerBoxBackground);
                temp2_92(const1,ctx.playerPFPOutline);
                temp2_93(const1,ctx.playerPFP);
                temp2_94(const1,ctx.statusbuttonoutline);
                temp2_95(const1,ctx.statusbutton);
                temp2_96(const1,ctx.votekickbuttonoutline);
                temp2_97(const1,ctx.votekickbutton);
                temp2_98(const1,ctx.spectatebuttonoutline);
                temp2_99(const1,ctx.spectatebutton);
                temp2_100(const1,ctx.nametext);
                temp2_101(const1,ctx.teamtext);
                temp2_102(const1,ctx.statuslabeltext);
                temp2_103(const1,ctx.playertext);
                temp2_104(const1,ctx.playerstatustext);
                temp2_105(const1,ctx.statustext);
                temp2_106(const1,ctx.droptext);
                temp2_107(const1,ctx.votekicktext);
                temp2_108(const1,ctx.spectatetext);
                temp2_109(const1,ctx.carrot);
                temp2_110(const1,ctx.tinyv);
                for ctx,ctx in ctx.playerdrawings do
                    if ctx.sectionline then
                        temp2_111(const1,ctx.sectionline);
                    end;
                    temp2_112(const1,ctx.teamline);
                    temp2_113(const1,ctx.statusline);
                    temp2_114(const1,ctx.name);
                    temp2_115(const1,ctx.team);
                    temp2_116(const1,ctx.status);
                end;
            else
                temp2_117(const1,ctx.outline);
                temp2_118(const1,ctx.highlightoutline);
                temp2_119(const1,ctx.buttons);
                temp2_120(const1,ctx.highlight);
                temp2_121(const1,ctx.background);
                for metaRef,const4 in ctx.sections do
                    temp2_122(const1,const4.buttonoutline);
                    temp2_123(const1,const4.buttonbackground);
                    temp2_124(const1,const4.button);
                    temp2_125(const1,const4.text);
                    if metaRef==ctx.sectionIndex then
                        for ctx,ctx in temp6_76(const4)do
                            temp2_126(const1,ctx);
                        end;
                    end;
                end;
            end;
        end;
        return const1;
    end;
    local temp13_21,T,temp11_9,temp12_7,j,c,l,w;
    local temp14=0.125;
    local temp15_8=15;
    local e=0;
    local temp16="QWERTYUIOPASDFGHJKLZXCVBNM";
    local temp17={Backquote='~',One='!',Two='@',Three="#",Four='$',Five="%",Six='^',Seven='&',Eight='*',Nine="(",Zero=')',Minus="_",Equals='+',LeftBracket='{',RightBracket=']',BackSlash='|',Semicolon=':',Quote="\"",Comma="<",Period='>',Slash="?"};
    local temp18={Space=' ',QuotedDouble="\34",Hash='#',Dollar='$',Percent="%",Ampersand='&',Quote='\'',LeftParenthesis='(',RightParenthesis=")",Asterisk='*',Plus="+",Comma=',',Minus="-",Period='.',Slash='/',Zero="0",One='1',Two="2",Three='3',Four='4',Five="5",Six='6',Seven="7",Eight="8",Nine="9",Colon=':',Semicolon=";",LessThan="<",Equals='=',GreaterThan='>',Question='?',At="@",LeftBracket="[",BackSlash='\92',RightBracket=']',Caret="^",Underscore='_',Backquote="`",LeftCurly='{',Pipe="|",RightCurly="}",Tilde="~"};
    table.insert(const7,const8.InputBegan:Connect(function(ctx)
        if ctx.KeyCode~=Enum.KeyCode.Unknown then
            local const1=ctx.KeyCode.Name;
            if c then
                local ctx=c.valuetext.Text;
                if const1=='Backspace'or const1=="Delete"then
                    ctx=string.sub(ctx,1,string.len(ctx)-1);elseif const1=="Return"or const1=='Escape'then
                    c:SetValue(ctx);
                    c=false;
                    return;
                else
                    local metaRef=not const8:IsKeyDown(Enum.KeyCode.LeftShift)and not const8:IsKeyDown(Enum.KeyCode.RightShift);
                    if string.find(temp16_2,const1)then
                        if metaRef then
                            const1=string.lower(const1);
                        end;
                        ctx=ctx..const1;elseif not metaRef and temp17_2[const1]then
                        ctx=ctx..temp17_3[const1];elseif temp18_2[const1]then
                        ctx=ctx..temp18_3[const1];
                    end;
                end;
                c.valuetext.Text=ctx;
                return;
            end;
            if l then
                if const1=="Escape"then
                    l:SetValue();
                    l=false;
                else
                    l:SetValue(const1);
                    l=false;
                end;
                return;
            end;
            for ctx,ctx in const6[2][const6[1]].menus do
                for metaRef,metaRef in ctx.keybinds do
                    if const1==metaRef[1]then
                        metaRef[2].toggle:SetValue(not metaRef[2].toggle.value);
                        if ctx.keys and ctx.keys.updateList then
                            ctx.keys.updateList();
                        end;
                    end;
                end;
            end;
            local const1=os.clock();
            if ctx.KeyCode==Enum.KeyCode[const6[2][const6[1]].toggleKeybind]and const1-e>temp14_2*2 and not T and not temp11_10 and not temp12_8 and not w then
                const6[2][const6[1]].open=not const6[2][const6[1]].open;
                e=const1;
                for ctx,ctx in const6[2][const6[1]].menus do
                    local const1=(const6[2][const6[1]].open and 0 or 1);
                    local metaRef=1/temp15_9;
                    local const4=metaRef*(const6[2][const6[1]].open and 1 or-1.0);
                    local metaRef5=metaRef*temp14_3;
                    local metaRef={ctx.outline,ctx.background,ctx.outline2,ctx.highlightoutline,ctx.highlight,ctx.title,ctx.inline,ctx.tab1,ctx.tab2,ctx.tab3,ctx.tab4,ctx.tab5,ctx.inlightoutline,ctx.inlight,ctx.sectionbg,ctx.titlebackground,ctx.tabbackground};
                    ctx.open=const6[2][const6[1]].open;
                    if ctx.updateCache then
                        ctx.updateCache();
                    end;
                    for ctx,ctx in f(ctx.tabs[ctx.tabIndex])do
                        temp2_127(metaRef,ctx);
                    end;
                    for ctx,ctx in ctx.tabs do
                        temp2_128(metaRef,ctx.title);
                    end;
                    task.spawn(function()
                        if const6[2][const6[1]].open then
                            for ctx,ctx in metaRef do
                                ctx.Visible=true;
                            end;
                        end;
                        for ctx=1,temp15_10 do
                            const1=const1+const4;
                            for ctx,ctx in metaRef do
                                ctx.Transparency=const1;
                            end;
                            task.wait(metaRef5);
                        end;
                        if not const6[2][const6[1]].open then
                            for ctx,ctx in metaRef do
                                ctx.Visible=false;
                            end;
                        end;
                    end);
                end;
            end;
        end;
    end));
    table.insert(const7,const8.InputChanged:Connect(function(ctx)
        if ctx.UserInputType==Enum.UserInputType.MouseWheel then
            for const1,const1 in temp10_6 do
                if const1.playerBoxBackground.Visible and temp3_77(const8:GetMouseLocation(),const1.playerBoxBackground)then
                    const1.scrollcount=math.max(math.min(const1.scrollcount+(ctx.Position.Z>0 and 1 or-1.0),0),-#const1.playerdata+9);
                    const1.updatelist();
                end;
            end;
        end;
    end));
    local temp2_129=60;
    local temp10_7=1/temp2_130;
    local temp2_131=false;
    table.insert(const7,const4.RenderStepped:Connect(function(const4)
        local const4=const8:IsMouseButtonPressed(Enum.UserInputType.MouseButton1);
        local const7=const4 and not temp2_132;
        temp2_133=const4;
        if const6[2][const6[1]].open then
            if temp11_11 then
                if const4 then
                    local ctx=const8:GetMouseLocation().metaRef2-temp11_12.button.Position.metaRef2;
                    local const1=math.clamp(ctx,0,211)/211;
                    local ctx=temp11_13.max-temp11_14.min;
                    local metaRef=math.floor(ctx*const1/temp11_15.step+0.5);
                    temp11_16:SetValue(temp11_17.min+metaRef*temp11_18.step);
                    return;
                else
                    temp11_19=false;
                end;
            end;
            if temp12_9 then
                if const7 then
                    local ctx=const8:GetMouseLocation();
                    local const1=temp12_10.value;
                    for metaRef,metaRef in temp12_11.optionDrawings do
                        if temp3_78(ctx,metaRef.button)then
                            const1=metaRef.valuetext.Text;
                        end;
                        for ctx,ctx in metaRef do
                            ctx:Remove();
                        end;
                    end;
                    temp12_12:SetValue(const1);
                    temp12_13.optionDrawings=nil;
                    temp12_14=false;
                end;
                return;
            end;
            if j then
                if const7 then
                    local ctx=const8:GetMouseLocation();
                    local const1;
                    for metaRef,metaRef in j.buttons do
                        if temp3_79(ctx,metaRef.button)then
                            const1=metaRef.status;
                            break;
                        end;
                    end;
                    for ctx,ctx in j.drawCache do
                        ctx:Remove();
                    end;
                    if const1 then
                        local ctx=j.list.selected;
                        j.list.playerstatus[ctx]=const1;
                        j.list.status(ctx,const1);
                        j.list.updatelist();
                    end;
                    j=nil;
                end;
                return;
            end;
            if c then
                if const7 then
                    c:SetValue(c.valuetext.Text);
                    c=false;
                end;
                return;
            end;
            if l then
                if const7 then
                    l:SetValue();
                    l=false;
                end;
                return;
            end;
            if w then
                local ctx=const8:GetMouseLocation();
                local const1=w.picker;
                if const7 then
                    if temp3_80(ctx,const1.outline)then
                        local metaRef=os.clock();
                        if ctx.temp6_77<const1.outline.Position.temp6_78+18 then
                            const1.dragging={ctx,metaRef};elseif temp3_81(ctx,const1.hsvOutline)then
                            const1.clicked={"hsv",metaRef,Vector2.zero};elseif temp3_82(ctx,const1.hue)then
                            const1.clicked={'hue',metaRef,Vector2.zero};elseif temp3_83(ctx,const1.valuebar)then
                            const1.clicked={"val",metaRef,Vector2.zero};elseif const3(ctx-(const1.background.Position+temp1_243(193,135)),temp1_244(80,80))then
                            for ctx,ctx in const1.drawCache do
                                ctx:Remove();
                            end;
                            w:SetValue(Color3.fromHSV(table.unpack(const1.current)));
                            w.picker=nil;
                            w=nil;
                        end;
                    else
                        for ctx,ctx in const1.drawCache do
                            ctx:Remove();
                        end;
                        w:SetValue(w.value);
                        w.picker=nil;
                        w=nil;
                    end;elseif const4 then
                    local metaRef=os.clock();
                    if const1.dragging then
                        local const4,metaRef5=table.unpack(const1.dragging);
                        if metaRef>metaRef5+temp10_8 then
                            local metaRef5=ctx-const4;
                            if metaRef5.Magnitude>0 then
                                for ctx,ctx in const1.drawCache do
                                    ctx.Position=ctx.Position+metaRef5;
                                end;
                                const1.dragging={ctx,metaRef};
                            end;
                        end;
                    end;
                    if const1.clicked then
                        local const4,metaRef5,const6=table.unpack(const1.clicked);
                        if metaRef>metaRef5+temp10_9 and(ctx-const6).Magnitude>0 then
                            if const4=='hsv'then
                                local metaRef=const1.hsvOutline.Position+temp1_245(1,1);
                                local const4=ctx-metaRef;
                                local ctx,metaRef5=math.clamp(const4.metaRef2,0,166),math.clamp(const4.temp6_79,0,166);
                                local const4=ctx/166;
                                local const6=1-metaRef5/166;
                                const1.newColor.Color=Color3.fromHSV(const1.current[1],const4,const6);
                                const1.current[2]=const4;
                                const1.current[3]=const6;
                                const1.hsvButtonOutline.Position=metaRef+temp1_246(ctx-3,metaRef5-3);
                                const1.hsvButton.Position=metaRef+temp1_247(ctx-2,metaRef5-2);
                                const1.valueButtonOutline.Position=temp1_248(const1.valuebar.Position.metaRef2+166-metaRef5-3,const1.valueButtonOutline.Position.temp6_80);
                                const1.valueButton.Position=const1.valueButtonOutline.Position+temp1_249(1,1);elseif const4=='val'then
                                local metaRef=math.clamp(ctx.metaRef2-const1.valuebar.Position.metaRef2,0,166);
                                local ctx=metaRef/166;
                                const1.newColor.Color=Color3.fromHSV(const1.current[1],const1.current[2],ctx);
                                const1.current[3]=ctx;
                                const1.valueButtonOutline.Position=temp1_250(const1.valuebar.Position.metaRef2+metaRef-3,const1.valueButtonOutline.Position.temp6_81);
                                const1.valueButton.Position=const1.valueButtonOutline.Position+temp1_251(1,1);
                                const1.hsvButtonOutline.Position=temp1_252(const1.hsvButtonOutline.Position.metaRef2,const1.hsvOutline.Position.temp6_82+166-metaRef-2);
                                const1.hsvButton.Position=const1.hsvButtonOutline.Position+temp1_253(1,1);elseif const4=="hue"then
                                local const4=math.clamp(ctx.temp6_83-const1.hue.Position.temp6_84,0,166);
                                local ctx=(166-const4)/166;
                                const1.newColor.Color=Color3.fromHSV(ctx,const1.current[2],const1.current[3]);
                                const1.current[1]=ctx;
                                const1.hueButtonOutline.Position=temp1_254(const1.hueButtonOutline.Position.metaRef2,const1.hue.Position.temp6_85+const4-3);
                                const1.hueButton.Position=const1.hueButtonOutline.Position+temp1_255(1,1);
                                const1.clicked[2]=metaRef;
                                const1.hueSquare.Color=Color3.fromHSV(ctx,1,1);
                            end;
                        end;
                    end;elseif const1.dragging then
                    const1.dragging=false;elseif const1.clicked then
                    const1.clicked=false;
                end;
                return;
            end;
            for temp2_134,temp2_135 in const6[2][const6[1]].menus do
                if temp2_136.open then
                    local temp10_10=const8:GetMouseLocation();
                    local const8=temp3_84(temp10_11,temp2_137.outline);
                    local temp14_4=const8 and temp3_85(temp10_12,temp2_138.inline);
                    if const7 and not T and const8 and not temp14_5 then
                        T=true;
                        temp13_22=temp10_13;
                    end;
                    if T and const4 then
                        local ctx=temp10_14-temp13_23;
                        if ctx.Magnitude>0 then
                            for const1,const1 in temp2_139.drawCache do
                                const1.Position=const1.Position+ctx;
                            end;
                            temp13_24=temp10_15;
                        end;
                    else
                        T=false;
                    end;
                    if temp14_6 then
                        local const4=temp2_140.sectionbg.Position;
                        if temp10_16.temp6_86<const4.temp6_87 then
                            if const7 then
                                local ctx=math.clamp(math.ceil((temp10_17.metaRef2-const4.metaRef2)/96),1,5);
                                local const1=temp2_141.tabs[temp2_142.tabIndex];
                                local metaRef=temp2_143.tabs[ctx];
                                const1.title.Color=const6[2][const6[1]].theme.hiddenText;
                                metaRef.title.Color=const6[2][const6[1]].theme.text;
                                local const4=temp2_144['tab'..tostring(temp2_145.tabIndex)];
                                local metaRef5=temp2_146['tab'..tostring(ctx)];
                                const4.Size=const4.Size-temp1_256(0,1);
                                metaRef5.Size=metaRef5.Size+temp1_257(0,1);
                                const4.Color=const6[2][const6[1]].theme.hidden;
                                metaRef5.Color=const6[2][const6[1]].theme.background;
                                temp2_147.tabbackground.Position=metaRef5.Position;
                                temp2_148.tabbackground.Size=metaRef5.Size;
                                for ctx,ctx in f(const1)do
                                    ctx.Visible=false;
                                end;
                                for ctx,ctx in f(metaRef)do
                                    ctx.Visible=true;
                                end;
                                temp2_149.tabIndex=ctx;
                                if temp2_150.updateCache then
                                    temp2_151.updateCache();
                                end;
                            end;
                        else
                            for const4,const4 in temp2_152.tabs[temp2_153.tabIndex].mainSections do
                                if const4.type=='playerlist'then
                                    if const7 and temp3_86(temp10_18,const4.outline)then
                                        if temp3_87(temp10_19,const4.playerBoxBackground)then
                                            local ctx=math.min(math.ceil((temp10_20.temp6_88-const4.playerBoxBackground.Position.temp6_89)/23),9);
                                            local const1=const4.playerdata[ctx-const4.scrollcount];
                                            if const1 and const1~=temp9_6 then
                                                const4.selected=const1;
                                                const4.playerPFP.Data=temp8_11:GetUserThumbnailAsync(const1.UserId,Enum.ThumbnailType.HeadShot,Enum.ThumbnailSize.Size420x420)or metaRef;
                                                const4.playertext.Text=const1.Name;
                                            end;
                                        end;
                                        if const4.selected then
                                            if temp3_88(temp10_21,const4.votekickbuttonoutline)then
                                                const4.votekick(const4.selected);
                                            end;
                                            if temp3_89(temp10_22,const4.spectatebuttonoutline)then
                                                const4.votekick(const4.selected);
                                            end;
                                            local ctx=const4.statusbuttonoutline;
                                            if temp3_90(temp10_23,ctx)then
                                                j={list=const4,buttons={},drawCache={},draw=temp7_21};
                                                for const1=1,#const4.statuslist+1 do
                                                    local metaRef=const1==1 and"None"or const4.statuslist[const1-1];
                                                    local const4={};
                                                    const4.status=metaRef;
                                                    const4.outline=j:draw((metaRef5[2][metaRef5[1]]),{Size=temp1_258(149,20),Position=ctx.Position+temp1_259(0,19*const1),Color=const6[2][const6[1]].theme.outline,Visible=true,ZIndex=4},"outline");
                                                    const4.button=j:draw((metaRef5[2][metaRef5[1]]),{Size=temp1_260(147,18),Position=const4.outline.Position+temp1_261(1,1),Color=const6[2][const6[1]].theme.background,Visible=true,ZIndex=4},"outline");
                                                    const4.text=j:draw((metaRef2[2][metaRef2[1]]),{Position=const4.button.Position+temp1_262(4,1),Size=14,Color=const6[2][const6[1]].theme.text,Text=metaRef,Visible=true,ZIndex=4},"text");
                                                    j.buttons[const1]=const4;
                                                end;
                                            end;
                                        end;
                                    end;elseif temp3_91(temp10_24,const4.outline)then
                                    if temp10_25.temp6_90<const4.background.Position.temp6_91 then
                                        if const7 then
                                            for ctx,const1 in const4.sections do
                                                if temp3_92(temp10_26,const1.button)then
                                                    local metaRef=const4.sections[const4.sectionIndex];
                                                    metaRef.text.Color=const6[2][const6[1]].theme.hiddenText;
                                                    const1.text.Color=const6[2][const6[1]].theme.text;
                                                    metaRef.button.Size=metaRef.button.Size-temp1_263(0,1);
                                                    const1.button.Size=const1.button.Size+temp1_264(0,1);
                                                    metaRef.button.Color=const6[2][const6[1]].theme.hidden;
                                                    const1.button.Color=const6[2][const6[1]].theme.background;
                                                    const4.buttonbackground.Position=const1.button.Position;
                                                    const4.buttonbackground.Size=const1.button.Size;
                                                    for ctx,ctx in temp6_92(metaRef)do
                                                        ctx.Visible=false;
                                                    end;
                                                    for ctx,ctx in temp6_93(const1)do
                                                        ctx.Visible=true;
                                                    end;
                                                    const4.sectionIndex=ctx;
                                                end;
                                            end;
                                        end;
                                    else
                                        if const7 then
                                            local metaRef=const4.sections[const4.sectionIndex];
                                            local const7=temp10_27-(const4.background.Position+temp1_265(8,4));
                                            local const4=0;
                                            for const8=1,#metaRef.elements do
                                                local temp6_94=metaRef.elements[const8];
                                                if const3(const7-temp1_266(0,const4),temp1_267(230,temp6_95.height))then
                                                    if temp6_96.type=='toggle'then
                                                        if temp6_97.keybind and temp3_93(temp10_28,temp6_98.keybind.buttonoutline)then
                                                            temp6_99.keybind:SetValue();
                                                            temp6_100.keybind.text.Text="...";
                                                            l=temp6_101.keybind;
                                                            return;
                                                        end;
                                                        for metaRef,metaRef in temp6_102.colors do
                                                            if temp3_94(temp10_29,metaRef.buttonoutline)then
                                                                local const4={drawCache={},draw=temp7_22,gradient=_};
                                                                const4.outline=const4:draw((metaRef5[2][metaRef5[1]]),{Position=metaRef.toggle.buttonoutline.Position+temp1_268(-57.0,-8.0),Size=temp1_269(275,217),Color=const6[2][const6[1]].theme.outline,Visible=true,ZIndex=4});
                                                                const4.background=const4:draw((metaRef5[2][metaRef5[1]]),{Position=const4.outline.Position+temp1_270(1,1),Size=temp1_271(273,215),Color=const6[2][const6[1]].theme.background,Visible=true,ZIndex=4});
                                                                const4.highlightbackground=const4:draw((metaRef5[2][metaRef5[1]]),{Position=const4.outline.Position+temp1_272(1,1),Size=temp1_273(273,4),Color=const6[2][const6[1]].theme.outline,Visible=true,ZIndex=4});
                                                                const4.highlight=temp4_45(const4:gradient({const6[2][const6[1]].theme.accent:Lerp(Color3.new(1,1,1),0.1),const6[2][const6[1]].theme.accent,temp5_30(const6[2][const6[1]].theme.accent,0.4)},3),{Position=const4.highlightbackground.Position,Size=temp1_274(273,3),Visible=true,ZIndex=4});
                                                                const4.titlebackground=temp4_46(const4:gradient({const6[2][const6[1]].theme.lightbackground,const6[2][const6[1]].theme.background},6),{Size=temp1_275(273,17),Position=const4.background.Position+temp1_276(0,4),Visible=true,ZIndex=4});
                                                                const4.title=const4:draw((metaRef2[2][metaRef2[1]]),{Position=const4.background.Position+temp1_277(3,3),Size=14,Color=const6[2][const6[1]].theme.text,Text=metaRef.name,Visible=true,ZIndex=4});
                                                                const4.hsvOutline=const4:draw((metaRef5[2][metaRef5[1]]),{Position=const4.background.Position+temp1_278(7,19),Size=temp1_279(168.0,168),Color=const6[2][const6[1]].theme.outline,Visible=true,ZIndex=4});
                                                                const4.hueOutline=const4:draw((metaRef5[2][metaRef5[1]]),{Position=const4.hsvOutline.Position+temp1_280(7+const4.hsvOutline.Size.metaRef2,0),Size=temp1_281(12,168),Color=const6[2][const6[1]].theme.outline,Visible=true,ZIndex=4});
                                                                const4.hue=const4:draw("Image",{Position=const4.hsvOutline.Position+temp1_282(8+const4.hsvOutline.Size.metaRef2,1),Size=temp1_283(10,166),Data=ctx,Visible=true,ZIndex=4});
                                                                const4.valueOutline=const4:draw((metaRef5[2][metaRef5[1]]),{Position=const4.background.Position+temp1_284(7,195),Size=temp1_285(168.0,12),Color=const6[2][const6[1]].theme.outline,Visible=true,ZIndex=4});
                                                                const4.valuebar=const4:draw('Image',{Position=const4.background.Position+temp1_286(8,196),Size=temp1_287(166.0,10),Data=const1,Visible=true,ZIndex=4});
                                                                const4.newtext=const4:draw((metaRef2[2][metaRef2[1]]),{Position=const4.hueOutline.Position+temp1_288(19,-2.0),Size=14,Color=const6[2][const6[1]].theme.text,Text='New Color',Visible=true,ZIndex=4});
                                                                const4.newOutline=const4:draw((metaRef5[2][metaRef5[1]]),{Position=const4.newtext.Position+temp1_289(0,17),Size=temp1_290(65,35),Color=const6[2][const6[1]].theme.outline,Visible=true,ZIndex=4});
                                                                const4.newColor=const4:draw((metaRef5[2][metaRef5[1]]),{Position=const4.newtext.Position+temp1_291(1,18),Size=temp1_292(63,33),Color=metaRef.value,Visible=true,ZIndex=4});
                                                                const4.oldtext=const4:draw((metaRef2[2][metaRef2[1]]),{Position=const4.hueOutline.Position+temp1_293(19,52),Size=14,Color=const6[2][const6[1]].theme.text,Text="Old Color",Visible=true,ZIndex=4});
                                                                const4.oldOutline=const4:draw((metaRef5[2][metaRef5[1]]),{Position=const4.oldtext.Position+temp1_294(0,17),Size=temp1_295(65,35),Color=const6[2][const6[1]].theme.outline,Visible=true,ZIndex=4});
                                                                const4.oldColor=const4:draw((metaRef5[2][metaRef5[1]]),{Position=const4.oldtext.Position+temp1_296(1,18),Size=temp1_297(63,33),Color=metaRef.value,Visible=true,ZIndex=4});
                                                                const4.applytext=const4:draw((metaRef2[2][metaRef2[1]]),{Position=const4.hueOutline.Position+temp1_298(27,175),Size=14,Color=const6[2][const6[1]].theme.text,Text='[  Apply  ]',Visible=true,ZIndex=4});
                                                                const4.colordrawings={};
                                                                local ctx,const1,const7=metaRef.value:ToHSV();
                                                                const4.current={ctx,const1,const7};
                                                                local const8=const4.hsvOutline.Position+temp1_299(1,1);
                                                                const4.hueSquare=const4:draw((metaRef5[2][metaRef5[1]]),{Position=const4.hsvOutline.Position+temp1_300(1,1),Size=temp1_301(166,166),Color=Color3.fromHSV(ctx,1,1),Visible=true,ZIndex=4});
                                                                const4.satSquare=const4:draw((metaRef5[2][metaRef5[1]]),{Position=const4.hsvOutline.Position+temp1_302(1,1),Size=temp1_303(166,166),Color=Color3.fromHSV(0,0,1),Visible=true,ZIndex=4});
                                                                const4.valSquare=const4:draw((metaRef5[2][metaRef5[1]]),{Position=const4.hsvOutline.Position+temp1_304(1,1),Size=temp1_305(166,166),Color=Color3.fromHSV(0,1,0),Visible=true,ZIndex=4});
                                                                for ctx=1,2 do
                                                                    local const1=ctx==1 and"satSquare"or"valSquare";
                                                                    local const1=Instance.new("UIGradient",const4[ctx==1 and'satSquare'or"valSquare"]._data.drawings.box);
                                                                    const1.Transparency=NumberSequence.new(0,1);
                                                                    if ctx==2 then
                                                                        const1.Rotation=270;
                                                                    end;
                                                                end;
                                                                const4.hsvButtonOutline=const4:draw((metaRef5[2][metaRef5[1]]),{Position=const8+temp1_306(const1*166-2,(1-const7)*166-2),Size=temp1_307(5,5),Filled=false,Thickness=1,Color=const6[2][const6[1]].theme.outline,Visible=true,ZIndex=4});
                                                                const4.hsvButton=const4:draw((metaRef5[2][metaRef5[1]]),{Position=const4.hsvButtonOutline.Position+temp1_308(1,1),Size=temp1_309(3,3),Filled=false,Thickness=1,Color=Color3.new(1,1,1),Visible=true,ZIndex=4});
                                                                const4.hueButtonOutline=const4:draw((metaRef5[2][metaRef5[1]]),{Position=const4.hue.Position+temp1_310(-3.0,(1-ctx)*166-3),Size=temp1_311(16,5),Filled=false,Thickness=1,Color=const6[2][const6[1]].theme.outline,Visible=true,ZIndex=4});
                                                                const4.hueButton=const4:draw((metaRef5[2][metaRef5[1]]),{Position=const4.hueButtonOutline.Position+temp1_312(1,1),Size=temp1_313(14,3),Filled=false,Thickness=1,Color=Color3.new(1,1,1),Visible=true,ZIndex=4});
                                                                const4.valueButtonOutline=const4:draw((metaRef5[2][metaRef5[1]]),{Position=const4.valuebar.Position+temp1_314(const7*166-3,-3.0),Size=temp1_315(5,16),Filled=false,Thickness=1,Color=const6[2][const6[1]].theme.outline,Visible=true,ZIndex=4});
                                                                const4.valueButton=const4:draw((metaRef5[2][metaRef5[1]]),{Position=const4.valueButtonOutline.Position+temp1_316(1,1),Size=temp1_317(3,14),Filled=false,Thickness=1,Color=Color3.new(1,1,1),Visible=true,ZIndex=4});
                                                                metaRef.picker=const4;
                                                                w=metaRef;
                                                                return;
                                                            end;
                                                        end;
                                                        temp6_103:SetValue(not temp6_104.value);elseif temp6_105.type=='slider'then
                                                        temp11_20=temp6_106;elseif temp6_107.type=='dropdown'then
                                                        temp12_15=temp6_108;
                                                        temp6_109.optionDrawings={};
                                                        for ctx=1,#temp6_110.options do
                                                            local const1={};
                                                            const1.outline=temp2_154:draw((metaRef5[2][metaRef5[1]]),{Position=temp6_111.buttonoutline.Position+temp1_318(0,ctx*17),Size=temp1_319(213,18),Color=const6[2][const6[1]].theme.outline,Visible=true,ZIndex=4},"outline");
                                                            const1.button=temp2_155:draw((metaRef5[2][metaRef5[1]]),{Position=const1.outline.Position+temp1_320(1,1),Size=temp1_321(211,16),Color=const6[2][const6[1]].theme.background,Visible=true,ZIndex=4},"background");
                                                            const1.valuetext=temp2_156:draw((metaRef2[2][metaRef2[1]]),{Position=const1.button.Position+temp1_322(6,0),Size=14,Color=const6[2][const6[1]].theme.text,Text=temp6_112.options[ctx],Visible=true,ZIndex=4},"text");
                                                            temp6_113.optionDrawings[ctx]=const1;
                                                        end;elseif temp6_114.type=="button"then
                                                        if temp6_115.callback then
                                                            temp6_116.callback();
                                                        end;elseif temp6_117.type=="textbox"then
                                                        c=temp6_118;
                                                        temp6_119.valuetext.Text="";
                                                    end;
                                                end;
                                                const4=const4+temp6_120.height;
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
    function const8.new(const1,metaRef,const4,metaRef5,const6)
        metaRef=metaRef or{};
        local const8={};
        local metaRef2={model=const1,parts=const8,properties=metaRef,ignore=const6,hide=(type(const4)=="table"and const4)};
        local const4=const1:GetDescendants();
        table.insert(const4,const1);
        table.insert(ctx,metaRef2);
        local function const6()
            table.remove(ctx,table.find(ctx,metaRef2));
        end;
        local function ctx(ctx)
            if ctx:IsA("BasePart")then
                table.insert(const8,ctx);elseif metaRef5 and(ctx.ClassName=='Decal'or ctx.ClassName=="Texture")then
                ctx:Destroy();
            end;
        end;
        for const1,const1 in const4 do
            ctx(const1);
        end;
        table.insert(const7,const1.DescendantAdded:Connect(ctx));
        return metaRef,const6;
    end;
    table.insert(const7,game:GetService("RunService").RenderStepped:Connect(function()
        for ctx,ctx in ctx do
            if ctx.model:IsDescendantOf(workspace)then
                for const1,const1 in ctx.parts do
                    if ctx.hide and table.find(ctx.hide,const1)then
                        const1.Transparency=1;elseif const1.Transparency<1 or ctx.ignore then
                        for ctx,metaRef in ctx.properties do
                            if ctx=="Color"and const1:IsA("SpecialMesh")then
                                const1.VertexColor=Vector3.new(metaRef.metaRef*1.2,metaRef.G*1.2,metaRef.const7*1.2);
                            end;
                            const1[ctx]=metaRef;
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
        while temp2_2 do
            for ctx=1,#temp1_2 do
                temp1_3[ctx]=nil;
            end;
            table.insert(temp1_4,'None');
            for ctx,ctx in listfiles(const0.."/sounds")do
                local const6=string.split(ctx,"sounds");
                ctx=string.sub(const6[2],2,string.len(ctx));
                table.insert(temp1_5,ctx);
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
    if not temp3_2 then
        writefile(const0.."/cache/settings.json",ctx:JSONEncode({}));
    else
        const2=ctx:JSONDecode(readfile(const0..'/cache/settings.json'));
    end;
    local temp5;
    if isfile(const0.."/theme.json")then
        local const6=ctx:JSONDecode(readfile(const0..'/theme.json'));
        temp5_2=const6.Title;
        const3[2][const3[1]].theme={accent=Color3.fromRGB(table.unpack(const6['Accent Color'])),text=Color3.fromRGB(table.unpack(const6["Text Color"])),background=Color3.fromRGB(table.unpack(const6['Background Color'])),lightbackground=Color3.fromRGB(table.unpack(const6['Light Background Color'])),hidden=Color3.fromRGB(table.unpack(const6["Hidden Color"])),hiddenText=Color3.fromRGB(table.unpack(const6["Hidden Text Color"])),outline=Color3.fromRGB(table.unpack(const6["Outline Color"]))};
    else
        local const6={['Title']=const4,['Accent Color']={127,72,163},["Text Color"]={255,255,255},["Background Color"]={35,35,35},["Light Background Color"]={50,50,50},["Hidden Color"]={26,26,26},["Hidden Text Color"]={200,200,200},["Outline Color"]={0,0,0}};
        writefile(const0.."/theme.json",ctx:JSONEncode(const6));
    end;
    local temp4=const3[2][const3[1]]:CreateMenu(temp5_3 or const4,not temp3_3 or const5 or const2.open,temp3_4 and const2.index or 1);
    const3[2][const3[1]].GetValue=temp4_2.GetValue;
    const3[2][const3[1]].sectionIndexes=temp4_3.sectionIndexes;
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
            temp4_4:SetValue(const1,const3,const6);
        end;
    end;
    local function const2(const6,const1)
        writefile(const6,ctx:JSONEncode(const1));
    end;
    local function const4()
        local ctx={};
        for const6,const1 in temp4_5.sectionIndexes do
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
    local function temp3_5(const1)
        return function(const3)
            if const3~=nil then
                local const6=ctx:JSONDecode(readfile(const0..'/cache/lastfile.json'));
                local ctx={};
                const6[const1]=const3;
                for const6,const6 in temp4_6.keybinds do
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
    temp4_7.updateCache=function()
        const2(const0.."/cache/settings.json",{open=temp4_8.open,index=temp4_9.tabIndex});
    end;
    local temp5_4=temp4_10:CreateTab("Legit");
    local temp6=temp4_11:CreateTab('Rage');
    local temp7=temp4_12:CreateTab('Visuals');
    local temp8=temp4_13:CreateTab("Misc");
    local temp9=temp4_14:CreateTab("Settings");
    local temp10=temp5_5:CreateSection("Aim Bot",false,"half");
    local temp11=temp10_2:AddSection('FOV Settings',false,"half");
    local temp12=temp5_6:CreateSection("Silent Aim",true,'half');
    local temp13=temp5_7:CreateSection("Backtracking",false,'half');
    local temp14=temp13_2:AddSection("Hit Boxes");
    local temp15=temp5_8:CreateSection('Gun Mods',true,'half');
    local temp5_9=temp6_2:CreateSection('Rage Bot',false,"half");
    local temp16=temp6_3:CreateSection('Knife Bot',false,"half");
    local temp17=temp6_4:CreateSection("Anti Aim",true,"whole");
    local temp6_5=temp7_2:CreateSection('Enemy ESP',false,"whole");
    local temp18=temp7_3:CreateSection("Chams",true,"half");
    local temp19=temp18_2:AddSection("More Chams");
    local e=temp18_3:AddSection('World Visuals');
    local temp20=temp7_4:CreateSection('Third Person',true,'half');
    local temp7_5=temp20_2:AddSection("Crosshair");
    local temp21=temp8_2:CreateSection('Movement',false,"half");
    local temp22=temp8_3:CreateSection("Sounds",false,"half");
    local temp23=temp8_4:CreateSection('Tweaks',true,'third');
    local temp24=temp8_5:CreateSection("Chat Spam",true,'third');
    local temp25=temp8_6:CreateSection("Server Hopper",true,"third");
    temp10_3:AddToggle((const7[2][const7[1]]),false,temp3_6("Aim Bot%%Enabled")):AddKeyBind(nil,'Key Bind');
    temp10_4:AddToggle('Visible Check',false,temp3_7('Aim Bot%%Visible Check'));
    temp10_5:AddSlider('Smoothness',0,0,0.99,0.01,'x',temp3_8("Aim Bot%%Smoothness"));
    temp10_6:AddDropdown('Target Part','Head',{'Head','Torso'},temp3_9("Aim Bot%%Target Part"));
    temp10_7:AddToggle("Use FOV",false,temp3_10('Aim Bot%%Use FOV'));
    temp10_8:AddSlider("FOV Radius",300,2,1000,1,'px',temp3_11("Aim Bot%%FOV Radius"));
    temp10_9:AddToggle('Show FOV Circle',false,temp3_12('Aim Bot%%Show FOV Circle')):AddKeyBind(nil,"FOV Key Bind"):AddColorPicker("FOV Circle Color",Color3.new(1,1,1),temp3_13('Aim Bot%%FOV Circle Color'));
    temp10_10:AddToggle('Use Dead FOV',false,temp3_14("Aim Bot%%Use Dead FOV"));
    temp10_11:AddSlider("Dead FOV Radius",100,1,1000,1,"px",temp3_15('Aim Bot%%Dead FOV Radius'));
    temp10_12:AddToggle('Show Dead FOV Circle',false,temp3_16("Aim Bot%%Show Dead FOV Circle")):AddKeyBind(nil,'Dead FOV Key Bind'):AddColorPicker("Dead FOV Circle Color",Color3.new(1,1,1),temp3_17("Aim Bot%%Dead FOV Circle Color"));
    temp11_2:AddToggle("FOV Follows Recoil",false,temp3_18("FOV Settings%%FOV Follows Recoil"));
    temp11_3:AddToggle('Dynamic FOV',false,temp3_19('FOV Settings%%Dynamic FOV'));
    temp11_4:AddSlider("Circle Opacity",100,1,100,1,"%",temp3_20("FOV Settings%%Circle Opacity"));
    temp11_5:AddToggle("Fill Circles",false,temp3_21('FOV Settings%%Fill Circles'));
    temp12_2:AddToggle((const7[2][const7[1]]),false,temp3_22("Silent Aim%%Enabled")):AddKeyBind(nil,'Key Bind');
    temp12_3:AddToggle("Visible Check",false,temp3_23('Silent Aim%%Visible Check'));
    temp12_4:AddSlider('Hit Chance',100,1,100,1,'%',temp3_24("Silent Aim%%Hit Chance"));
    temp12_5:AddSlider('Head Shot Chance',100,0,100,1,"%",temp3_25('Silent Aim%%Head Shot Chance'));
    temp12_6:AddToggle('Use FOV',false,temp3_26('Silent Aim%%Use FOV'));
    temp12_7:AddSlider("FOV Radius",300,2,1000,1,"px",temp3_27("Silent Aim%%FOV Radius"));
    temp12_8:AddToggle('Show FOV Circle',false,temp3_28("Silent Aim%%Show FOV Circle")):AddKeyBind(nil,"FOV Key Bind"):AddColorPicker("FOV Circle Color",Color3.new(1,1,1),temp3_29('Silent Aim%%FOV Circle Color'));
    temp12_9:AddToggle("Use Dead FOV",false,temp3_30("Silent Aim%%Use Dead FOV"));
    temp12_10:AddSlider("Dead FOV Radius",100,1,1000,1,'px',temp3_31('Silent Aim%%Dead FOV Radius'));
    temp12_11:AddToggle("Show Dead FOV Circle",false,temp3_32('Silent Aim%%Show Dead FOV Circle')):AddKeyBind(nil,"Dead FOV Key Bind"):AddColorPicker('Dead FOV Circle Color',Color3.new(1,1,1),temp3_33('Silent Aim%%Dead FOV Circle Color'));
    temp14_2:AddToggle((const7[2][const7[1]]),false,temp3_34('Hit Boxes%%Enabled')):AddKeyBind(nil,'Key Bind'):AddColorPicker("Color",Color3.new(0.1,0.1,1),temp3_35("Hit Boxes%%Color"));
    temp14_3:AddDropdown("Hit Part","Head",{"Head","Torso"},temp3_36('Hit Boxes%%Hit Part'));
    temp14_4:AddSlider('Size',12,1,12,1," Studs",temp3_37('Hit Boxes%%Size'));
    temp14_5:AddSlider('Transparency',50,0,100,1,"%",temp3_38("Hit Boxes%%Transparency"));
    temp14_6:AddDropdown('Material',"SmoothPlastic",{"ForceField","SmoothPlastic",'Glass'},temp3_39('Hit Boxes%%Material'));
    temp13_3:AddToggle((const7[2][const7[1]]),false,temp3_40("Backtracking%%Enabled")):AddKeyBind(nil,'Key Bind'):AddColorPicker("Character Color",Color3.new(0.1,0.1,1),temp3_41('Backtracking%%Characters Color'));
    temp13_4:AddSlider('Refresh Rate',2,1,10,1,' Characters/Second',temp3_42('Backtracking%%Refresh Rate'));
    temp13_5:AddSlider('Character Duration',1,0.1,1,0.1,' Seconds',temp3_43("Backtracking%%Character Duration"));
    temp13_6:AddSlider('Character Transparency',50,0,100,1,'%',temp3_44("Backtracking%%Character Transparency"));
    temp13_7:AddDropdown('Character Material','ForceField',{"ForceField",'SmoothPlastic',"Glass"},temp3_45("Backtracking%%Character Material"));
    temp13_8:AddToggle('Clone Character',true,temp3_46("Backtracking%%Clone Character"));
    temp15_2:AddToggle("No Recoil",false,temp3_47("Gun Mods%%No Recoil"));
    temp15_3:AddToggle('No Spread',false,temp3_48('Gun Mods%%No Spread'));
    temp15_4:AddToggle('Small Crosshair',false,temp3_49('Gun Mods%%Small Crosshair'));
    temp15_5:AddToggle('No Crosshair',false,temp3_50("Gun Mods%%No Crosshair"));
    temp15_6:AddToggle('No Sniper Scope',false,temp3_51("Gun Mods%%No Sniper Scope"));
    temp15_7:AddToggle('No Camera Sway',false,temp3_52("Gun Mods%%No Camera Sway"));
    temp15_8:AddToggle('No Walk Sway',false,temp3_53("Gun Mods%%No Walk Sway"));
    temp15_9:AddToggle('No Gun Sway',false,temp3_54("Gun Mods%%No Gun Sway"));
    temp5_10:AddToggle((const7[2][const7[1]]),false,temp3_55("Rage Bot%%Enabled")):AddKeyBind(nil,"Key Bind");
    temp5_11:AddToggle("Shoot Effects",false,temp3_56("Rage Bot%%Shoot Effects"));
    temp5_12:AddToggle("Fire Position Scanning",false,temp3_57('Rage Bot%%Fire Position Scanning'));
    temp5_13:AddSlider('Fire Position Offset',9,1,10,0.5,' Studs',temp3_58("Rage Bot%%Fire Position Offset"));
    temp5_14:AddToggle("Hit Position Scanning",false,temp3_59('Rage Bot%%Hit Position Scanning'));
    temp5_15:AddSlider("Hit Position Offset",6,1,10,0.5,' Studs',temp3_60('Rage Bot%%Hit Position Offset'));
    temp5_16:AddToggle("Firerate",false,temp3_61("Rage Bot%%Firerate"));
    temp5_17:AddToggle('Only Shoot Target Status',false,temp3_62("Rage Bot%%Only Shoot Target Status")):AddKeyBind(nil,'Target Key Bind');
    temp5_18:AddToggle('Whitelist Friendly Status',true,temp3_63("Rage Bot%%Whitelist Friendly Status")):AddKeyBind(nil,'Friendly Key Bind');
    temp16_2:AddToggle("Kill All Enabled",false,temp3_64("Knife Bot%%Kill All Enabled")):AddKeyBind(nil,'Key Bind');
    temp16_3:AddToggle("Only When Holding Knife",false,temp3_65("Knife Bot%%Only When Holding Knife"));
    temp16_4:AddToggle('Only Kill Target Status',false,temp3_66("Knife Bot%%Only Kill Target Status")):AddKeyBind(nil,'Terget Key Bind');
    temp16_5:AddToggle('Whitelist Friendly Status',true,temp3_67('Knife Bot%%Whitelist Friendly Status')):AddKeyBind(nil,"Friendly Key Bind");
    temp17_2:AddToggle((const7[2][const7[1]]),false,temp3_68('Anti Aim%%Enabled'));
    temp17_3:AddToggle('Yaw',false,temp3_69("Anti Aim%%Yaw"));
    temp17_4:AddSlider('Yaw Amount',180,0,360,1," Degrees",temp3_70('Anti Aim%%Yaw Amount'));
    temp17_5:AddDropdown('Yaw Mode','Relative',{"Relative","Absolute"},temp3_71('Anti Aim%%Yaw Mode'));
    temp17_6:AddToggle('Pitch',false,temp3_72("Anti Aim%%Pitch"));
    temp17_7:AddSlider("Pitch Amount",0,0,180,1," Degrees",temp3_73("Anti Aim%%Pitch Amount"));
    temp17_8:AddDropdown("Pitch Mode",'Relative',{"Relative",'Absolute'},temp3_74("Anti Aim%%Pitch Mode"));
    temp17_9:AddToggle('Spin Bot',false,temp3_75("Anti Aim%%Spin Bot"));
    temp17_10:AddSlider("Spin Speed",180,0,1800,1," Degrees/Second",temp3_76('Anti Aim%%Spin Speed'));
    temp17_11:AddDropdown("Spin Direction","Right",{"Left",'Right'},temp3_77("Anti Aim%%Spin Direction"));
    temp17_12:AddToggle('Jitter',false,temp3_78("Anti Aim%%Jitter"));
    temp17_13:AddSlider('Jitter Speed',6,0,12,1," Shakes/Second",temp3_79('Anti Aim%%Jitter Speed'));
    temp17_14:AddToggle('Force Stance',false,temp3_80('Anti Aim%%Force Stance'));
    temp17_15:AddDropdown('Set Stance',"Prone",{'Stand','Crouch','Prone'},temp3_81("Anti Aim%%Set Stance"));
    temp6_6:AddToggle((const7[2][const7[1]]),true,temp3_82("Enemy ESP%%Enabled")):AddKeyBind(nil,"Key Bind");
    temp6_7:AddToggle('Boxes',false,temp3_83('Enemy ESP%%Boxes')):AddColorPicker('Box Color',Color3.fromRGB(0,255,255),temp3_84("Enemy ESP%%Box Color"));
    temp6_8:AddSlider('Box Opacity',100,1,100,1,'%',temp3_85("Enemy ESP%%Box Opacity"));
    temp6_9:AddToggle("Box Outlines",false,temp3_86('Enemy ESP%%Box Outlines')):AddColorPicker("Box Outline Color",Color3.fromRGB(0,0,0),temp3_87('Enemy ESP%%Box Outline Color'));
    temp6_10:AddSlider('Box Outline Opacity',100,1,100,1,"%",temp3_88("Enemy ESP%%Box Outline Opacity"));
    temp6_11:AddToggle('Fill Boxes',false,temp3_89("Enemy ESP%%Fill Boxes")):AddColorPicker("Box Inside Color",Color3.fromRGB(0,255,255),temp3_90("Enemy ESP%%Box Inside Color"));
    temp6_12:AddSlider("Box Inside Opacity",100,1,100,1,"%",temp3_91('Enemy ESP%%Box Inside Opacity'));
    temp6_13:AddToggle('Health Bar',false,temp3_92("Enemy ESP%%Health Bar")):AddColorPicker('Damage Color',Color3.fromRGB(255,0,0),temp3_93("Enemy ESP%%Damage Color")):AddColorPicker("Health Color",Color3.fromRGB(0,255,0),temp3_94('Enemy ESP%%Health Color'));
    temp6_14:AddToggle("Health Bar Outline",false,temp3_95('Enemy ESP%%Health Bar Outline')):AddColorPicker("Health Outline Color",Color3.fromRGB(0,0,0),temp3_96("Enemy ESP%%Health Outline Color"));
    temp6_15:AddToggle('Tracers',false,temp3_97('Enemy ESP%%Tracers')):AddColorPicker("Tracer Color",Color3.fromRGB(0,255,255),temp3_98('Enemy ESP%%Tracer Color'));
    temp6_16:AddSlider("Tracer Opacity",100,1,100,1,'%',temp3_99("Enemy ESP%%Tracer Opacity"));
    temp6_17:AddToggle("Tracer Outlines",false,temp3_100("Enemy ESP%%Tracer Outlines")):AddColorPicker('Tracer Outline Color',Color3.fromRGB(0,0,0),temp3_101("Enemy ESP%%Tracer Outline Color"));
    temp6_18:AddSlider("Tracer Outlines Opacity",100,1,100,1,"%",temp3_102("Enemy ESP%%Tracer Outlines Opacity"));
    temp6_19:AddDropdown("Tracer Origin",'Bottom',{'Middle',"Top","Bottom"},temp3_103("Enemy ESP%%Tracer Origin"));
    temp6_20:AddToggle('Names',false,temp3_104('Enemy ESP%%Names')):AddColorPicker('Names Color',Color3.fromRGB(255,255,255),temp3_105('Enemy ESP%%Names Color'));
    temp6_21:AddToggle("Weapons",false,temp3_106("Enemy ESP%%Weapons")):AddColorPicker("Weapons Color",Color3.fromRGB(255,255,255),temp3_107("Enemy ESP%%Weapons Color"));
    temp6_22:AddToggle("Distances",false,temp3_108("Enemy ESP%%Distances")):AddColorPicker('Distances Color',Color3.fromRGB(255,255,255),temp3_109('Enemy ESP%%Distances Color'));
    temp6_23:AddToggle('Health Percents',false,temp3_110('Enemy ESP%%Health Percents')):AddColorPicker('Health Number Color',Color3.fromRGB(255,255,255),temp3_111("Enemy ESP%%Health Number Color"));
    temp6_24:AddToggle('Text Outlines',true,temp3_112('Enemy ESP%%Text Outlines')):AddColorPicker('Text Outline Color',Color3.fromRGB(0,0,0),temp3_113('Enemy ESP%%Text Outline Color'));
    temp6_25:AddToggle("Highlight Chams",false,temp3_114("Enemy ESP%%Highlight Chams")):AddColorPicker('Highlight Outline Color',Color3.fromRGB(0,0,0),temp3_115('Enemy ESP%%Highlight Outline Color')):AddColorPicker('Highlight Fill Color',Color3.fromRGB(0,0,255),temp3_116("Enemy ESP%%Highlight Fill Color"));
    temp6_26:AddSlider("Highlight Fill Transparency",50,0,100,1,'%',temp3_117("Enemy ESP%%Highlight Fill Opacity"));
    temp6_27:AddSlider("Highlight Outline Transparency",0,0,100,1,"%",temp3_118("Enemy ESP%%Highlight Outline Opacity"));
    temp6_28:AddToggle("Highlight Visible Check",false,temp3_119('Enemy ESP%%Highlight Visible Check'));
    temp18_4:AddToggle('Arm Chams',false,temp3_120('Chams%%Arm Chams')):AddColorPicker('Arm Color',Color3.new(0.1,0.1,1),temp3_121('Chams%%Arm Color'));
    temp18_5:AddSlider("Arm Transparency",50,0,100,1,"%",temp3_122('Chams%%Arm Transparency'));
    temp18_6:AddDropdown('Arm Material',"ForceField",{"ForceField","SmoothPlastic","Glass"},temp3_123('Chams%%Arm Material'));
    temp18_7:AddToggle("Gun Chams",false,temp3_124("Chams%%Gun Chams")):AddColorPicker('Gun Color',Color3.new(0.1,0.1,1),temp3_125('Chams%%Gun Color'));
    temp18_8:AddSlider("Gun Transparency",50,0,100,1,'%',temp3_126("Chams%%Gun Transparency"));
    temp18_9:AddDropdown('Gun Material','ForceField',{'ForceField','SmoothPlastic','Glass'},temp3_127('Chams%%Gun Material'));
    temp19_2:AddToggle("Third Person Character Chams",false,temp3_128("More Chams%%Third Person Character Chams")):AddColorPicker('Character Color',Color3.new(0.1,0.1,1),temp3_129('More Chams%%Character Color'));
    temp19_3:AddSlider("Character Transparency",50,0,100,1,"%",temp3_130('More Chams%%Character Transparency'));
    temp19_4:AddDropdown("Character Material",'ForceField',{'ForceField',"SmoothPlastic","Glass"},temp3_131('More Chams%%Character Material'));
    e:AddToggle('Ambient',false,temp3_132("World Visuals%%Ambient")):AddKeyBind(nil,"Ambient Key Bind"):AddColorPicker("Ambient Color",Color3.new(0.1,0.1,1),temp3_133('World Visuals%%Ambient Color'));
    e:AddToggle("Bullet Tracers",false,temp3_134("World Visuals%%Bullet Tracers")):AddKeyBind(nil,'Tracers Key Bind'):AddColorPicker('Color One',Color3.new(0.1,0.1,1),temp3_135('World Visuals%%Color One')):AddColorPicker("Color Two",Color3.new(1,0.9,0.9),temp3_136('World Visuals%%Color Two'));
    e:AddSlider("Tracers Size",0.1,0.05,3,0.05,' Studs',temp3_137("World Visuals%%Tracers Size"));
    e:AddSlider('Tracers Transparency',50,0,100,1,'%',temp3_138("World Visuals%%Tracers Transparency"));
    e:AddDropdown("Tracers Material",'ForceField',{'ForceField','SmoothPlastic','Glass'},temp3_139("World Visuals%%Tracers Material"));
    e:AddToggle('Impact Points',false,temp3_140('World Visuals%%Impact Points')):AddKeyBind(nil,'Points Key Bind'):AddColorPicker("Points Color",Color3.new(0.1,0.1,1),temp3_141("World Visuals%%Points Color"));
    e:AddSlider('Points Transparency',50,0,100,1,"%",temp3_142('World Visuals%%Points Transparency'));
    e:AddDropdown('Points Material',"ForceField",{'ForceField','SmoothPlastic',"Glass"},temp3_143("World Visuals%%Points Material"));
    e:AddSlider('Duration',4,1,5,0.5," Seconds",temp3_144('World Visuals%%Duration'));
    temp20_3:AddToggle((const7[2][const7[1]]),false,temp3_145("Third Person%%Enabled")):AddKeyBind(nil,'Key Bind');
    temp20_4:AddToggle('Show Character',false,temp3_146("Third Person%%Show Character"));
    temp20_5:AddToggle('Show Character While Aiming',false,temp3_147("Third Person%%Show Character While Aiming"));
    temp20_6:AddSlider("Camera Offset X",0,-20.0,20,1," Studs",temp3_148("Third Person%%Camera Offset X"));
    temp20_7:AddSlider("Camera Offset Y",0,-20.0,20,1," Studs",temp3_149('Third Person%%Camera Offset Y'));
    temp20_8:AddSlider("Camera Offset Z",7,-20.0,20,1," Studs",temp3_150('Third Person%%Camera Offset Z'));
    temp20_9:AddToggle('Camera Offset Always Visible',true,temp3_151('Third Person%%Camera Offset Always Visible'));
    temp20_10:AddToggle("Apply Anti Aim To Character",true,temp3_152("Third Person%%Apply Anti Aim To Character"));
    temp7_6:AddToggle((const7[2][const7[1]]),false,temp3_153('Crosshair%%Enabled')):AddKeyBind(nil,"Key Bind"):AddColorPicker("Crosshair Color",Color3.new(0.1,0.1,1),temp3_154("Crosshair%%Crosshair Color"));
    temp7_7:AddToggle("Show Dot",false,temp3_155('Crosshair%%Show Dot'));
    temp7_8:AddToggle("Follow Recoil",false,temp3_156('Crosshair%%Follow Recoil'));
    temp7_9:AddSlider('X Size',10,1,50,1," px",temp3_157("Crosshair%%X Size"));
    temp7_10:AddSlider('Y Size',10,1,50,1," px",temp3_158('Crosshair%%Y Size'));
    temp7_11:AddSlider("X Space",10,1,50,1," px",temp3_159("Crosshair%%X Space"));
    temp7_12:AddSlider("Y Space",10,1,50,1," px",temp3_160("Crosshair%%Y Space"));
    temp7_13:AddSlider("Spin Speed",0,0,3,0.05,' Spins/Second',temp3_161("Crosshair%%Spin Speed"));
    temp7_14:AddToggle('Rainbow Crosshair',false,temp3_162('Crosshair%%Rainbow Crosshair'));
    temp7_15:AddSlider('Rainbow Speed',0.5,0,3,0.05," Rainbows/Second",temp3_163("Crosshair%%Rainbow Speed"));
    temp21_2:AddToggle('Walk Speed',false,temp3_164('Movement%%Walk Speed')):AddKeyBind(nil,"Walk Bind");
    temp21_3:AddSlider('Set Speed',50,10,250,1,' Studs/Second',temp3_165('Movement%%Set Speed'));
    temp21_4:AddToggle('Jump Power',false,temp3_166("Movement%%Jump Power")):AddKeyBind(nil,'Jump Bind');
    temp21_5:AddSlider("Height Addition",10,1,15,1,' Studs',temp3_167("Movement%%Height Addition"));
    temp21_6:AddToggle("No Fall Damage",false,temp3_168('Movement%%No Fall Damage'));
    temp21_7:AddToggle("Bunny Hop",false,temp3_169('Movement%%Bunny Hop')):AddKeyBind(nil,'BHop Bind');
    temp21_8:AddToggle("Only While Jumping",true,temp3_170("Movement%%Only While Jumping"));
    temp21_9:AddToggle('Fly',false,temp3_171('Movement%%Fly')):AddKeyBind(nil,"Fly Bind");
    temp21_10:AddSlider('Fly Speed',50,10,250,1,' Studs/Second',temp3_172("Movement%%Fly Speed"));
    temp22_2:AddDropdown("Shoot Sound",'None',temp1_6,temp3_173("Sounds%%Shoot Sound"));
    temp22_3:AddDropdown('Hit Sound',"None",temp1_7,temp3_174("Sounds%%Hit Sound"));
    temp22_4:AddDropdown('Kill Sound',"None",temp1_8,temp3_175('Sounds%%Kill Sound'));
    temp22_5:AddDropdown("Got Hit Sound","None",temp1_9,temp3_176("Sounds%%Got Hit Sound"));
    temp22_6:AddDropdown('Glass Breaking Sound','None',temp1_10,temp3_177("Sounds%%Glass Breaking Sound"));
    temp22_7:AddDropdown("Footstep Sound",'None',temp1_11,temp3_178('Sounds%%Footstep Sound'));
    temp23_2:AddToggle('Custom Kill Notification',false,temp3_179("Tweaks%%Custom Kill Notification"));
    temp23_3:AddTextBox('Notification Text',"Furry Killed!",temp3_180("Tweaks%%Notification Text"));
    temp23_4:AddButton("Unlock All Attachments",temp3_181('Tweaks%%Unlock All Attachments'));
    temp23_5:AddButton("Unlock All Knives",temp3_182('Tweaks%%Unlock All Knives'));
    temp23_6:AddButton("Unlock All Camos",temp3_183("Tweaks%%Unlock All Camos"));
    temp23_7:AddButton('Unlock All',temp3_184("Tweaks%%Unlock All"));
    temp24_2:AddToggle((const7[2][const7[1]]),false,temp3_185("Chat Spam%%Enabled")):AddKeyBind(nil,'Key Bind');
    temp24_3:AddDropdown("Spam List","default.txt",_,temp3_186("Chat Spam%%Spam List"));
    temp24_4:AddSlider("Spam Delay",2.51,2.51,5,0.01," Seconds",temp3_187("Chat Spam%%Spam Delay"));
    temp24_5:AddToggle("Team Chat",false,temp3_188('Chat Spam%%Team Chat'));
    temp25_2:AddToggle("Server Hop On Votekick",false,temp3_189("Server Hopper%%Server Hop On Votekick"));
    temp25_3:AddButton('Server Hop',temp3_190('Server Hopper%%Server Hop'));
    temp25_4:AddButton('Rejoin',temp3_191('Server Hopper%%Rejoin'));
    temp25_5:AddButton('Copy Join Script',temp3_192('Server Hopper%%Copy Join Script'));
    temp25_6:AddButton("Clear Cached Servers",temp3_193("Server Hopper%%Clear Cached Servers"));
    temp9_2:CreatePlayerList({"Friendly","Target"},{status=function(ctx,const6)
        const8[ctx]=const6;
    end,votekick=function(ctx)
    end,spectate=function(ctx)
    end});
    local const7=temp9_3:CreateSection("Cheat Settings",false,'third');
    local const8=temp9_4:CreateSection('Configuration',true,'third');
    const7:AddToggle('Save Last Config',true,temp3_194('Cheat Settings%%Save Last Config'));
    const7:AddToggle("Show Keybind List",false,temp3_195('Cheat Settings%%Show Keybind List'));
    const7:AddToggle('Show Key Name',false,temp3_196('Cheat Settings%%Show Key Name'));
    const7:AddButton('Unload',function()
        const9[2][const9[1]]();
        temp2_3=false;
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
    local const7=const8:AddDropdown('Config List',"Config",const3(),temp3_197('Configuration%%Config List'));
    const8:AddButton('Load Config',temp3_198('Configuration%%Load Config'));
    const8:AddButton("Update Config List",temp3_199('Configuration%%Update Config List'));
    const8:AddTextBox('Config Name',"New Config",temp3_200('Configuration%%Config Name'));
    const8:AddButton('Save Config',temp3_201("Configuration%%Save Config"));
    const6["Cheat Settings%%Show Keybind List"]=function(ctx)
        if ctx then
            task.delay(0.05,function()
                temp4_15:CreateKeyList(temp4_16:GetValue('Cheat Settings',"Show Key Name"));
            end);elseif temp4_17.DestroyKeyList then
            temp4_18:DestroyKeyList();
        end;
    end;
    const6["Cheat Settings%%Show Key Name"]=function(ctx)
        if temp4_19:GetValue("Cheat Settings",'Show Keybind List')then
            const6["Cheat Settings%%Show Keybind List"](false);
            const6['Cheat Settings%%Show Keybind List'](true);
        end;
    end;
    const6['Configuration%%Load Config']=function()
        local const6=temp4_20:GetValue("Configuration",'Config List');
        if const6 and isfile(const0..'/configs/'..const6..".json")then
            const5(ctx:JSONDecode(readfile(const0.."/configs/"..const6..".json")));
            temp4_21:SetValue("Configuration","Config Name",const6);
        end;
    end;
    const6["Configuration%%Update Config List"]=function()
        const7.options=const3();
    end;
    const6["Configuration%%Save Config"]=function()
        const2(const0..'/configs/'..temp4_22:GetValue("Configuration",'Config Name')..".json",const4());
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
                temp4_23.sectionIndexes[ctx].flags[const3].keybind:SetValue(const1);
            end;
        end;
    end;
end

local function programFunction3(...)
    const0(...);
    if const1[2][const1[1]]:GetValue('Third Person',const2[2][const2[1]])then
        local ctx=const3.getActiveWeaponController();
        if ctx and(const1[2][const1[1]]:GetValue("Third Person","Show Character While Aiming")or not ctx:getActiveWeapon()._aiming)then
            local ctx=Vector3.new(const1[2][const1[1]]:GetValue('Third Person','Camera Offset X'),const1[2][const1[1]]:GetValue("Third Person","Camera Offset Y"),const1[2][const1[1]]:GetValue('Third Person','Camera Offset Z'));
            local const2=false;
            if const1[2][const1[1]]:GetValue('Third Person','Camera Offset Always Visible')then
                local const1=targetRef.CFrame.Position;
                local const0=targetRef.CFrame*ctx;
                local const3=const0-const1;
                local const0,k=const5(const1,const3);
                if const0 then
                    targetRef.CFrame=targetRef.CFrame*CFrame.new(ctx*((k-const1).Magnitude/ctx.Magnitude)*0.99);
                    const2=true;
                end;
            end;
            if not const2 then
                targetRef.CFrame=targetRef.CFrame*CFrame.new(ctx);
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
    return const2(ctx,temp1_2);
end

local function programFunction5(ctx)
    local temp1=const0.getEntry(ctx);
    local ctx=temp1_2:isAlive()and temp1_3:getThirdPersonObject();
    return ctx and ctx:getCharacterModel(),ctx and ctx:getRootPart();
end

local function programFunction6(ctx,var1)
    local temp1=const0.getEntry(ctx);
    return temp1_2:getHealth(),100;
end

local function programFunction7(ctx)
    local temp1=const0.getEntry(ctx);
    local ctx=temp1_2:getWeaponObject();
    if temp1_3:isAlive()and ctx then
        return ctx.weaponName;
    end;
    return"Unknown";
end

local function programFunction8(ctx)
    local temp1=const0.getCharacterObject();
    local const0=temp1_2 and temp1_3:getRealRootPart();
    local temp2=os.clock();
    local temp3=const1.getActiveWeaponController();
    local const1=temp3_2 and temp3_3:getActiveWeapon();
    local temp4=const1 and const1._aiming;
    if temp2_2>const2[2][const2[1]]+1 then
        const3[2][const3[1]]=math.random(1,100);
        const4[2][const4[1]]=math.random(1,100);
        const2[2][const2[1]]=temp2_3;
    end;
    if temp3_4 then
        local ctx={};
        local const30=(hidden or const1._blackScoped or const5[2][const5[1]]:GetValue("Third Person",const6[2][const6[1]])and const5[2][const5[1]]:GetValue("Third Person","Show Character")and(const5[2][const5[1]]:GetValue('Third Person',"Show Character While Aiming")or not temp4_2))and 1 or 0;
        for const7,const7 in next,const7[2][const7[1]]do
            if const7.Parent~=nil then
                const7.Transparency=const30;
                table.insert(ctx,const7);
            end;
        end;
        const7[2][const7[1]]=ctx;
    end;
    const8.operateOnAllEntries(function(ctx,const7)
        if ctx.Team~=const9.Team then
            local const30=const7._thirdPersonObject and const7._thirdPersonObject._characterHash;
            const10.position[ctx]=const10.position[ctx]or{};
            if const30 then
                table.insert(const10.position[ctx],1,const30.Head.Position);
                table.remove(const10.position[ctx],16);
            end;
        end;
    end);
    table.insert(const10.time,1,temp2_4);
    table.remove(const10.time,16);
    if const5[2][const5[1]]:GetValue("Third Person",const6[2][const6[1]])and const5[2][const5[1]]:GetValue("Third Person",'Show Character')then
        const11[2][const11[1]]=const11[2][const11[1]]+ctx;
        if const0 then
            local ctx=const0.Position;
            const12[2][const12[1]]=const12[2][const12[1]]or ctx;
            local const7=(ctx-const12[2][const12[1]])/const11[2][const11[1]];
            const11[2][const11[1]]=0;
            if const13[2][const13[1]]or const14[2][const14[1]]then
                if const14[2][const14[1]]then
                    local ctx=const15.getPlayerData().settings.classdata;
                    const16[2][const16[1]]:spawn(nil,ctx[ctx.curclass]);
                    const13[2][const13[1]]=const16[2][const16[1]]._thirdPersonObject;
                    if const5[2][const5[1]]:GetValue("More Chams",'Third Person Character Chams')then
                        task.delay(0.15,function()
                            local ctx,ctx=const17.new(const13[2][const13[1]]._character,{Transparency=const5[2][const5[1]]:GetValue('More Chams','Character Transparency')*0.01,Material=Enum.Material[const5[2][const5[1]]:GetValue('More Chams','Character Material')],Color=const5[2][const5[1]]:GetValue('More Chams',"Character Color")},false,true,false);
                            const18[2][const18[1]]=ctx;
                        end);
                    end;
                    if const5[2][const5[1]]:GetValue('Anti Aim',const6[2][const6[1]])and const5[2][const5[1]]:GetValue("Anti Aim",'Force Stance')and const5[2][const5[1]]:GetValue("Third Person","Apply Anti Aim To Character")and const13[2][const13[1]]then
                        const13[2][const13[1]]:setStance(string.lower(const5[2][const5[1]]:GetValue('Anti Aim','Set Stance')));
                    end;
                end;
                local const30=const19:getActiveCamera():getAngles();
                if const5[2][const5[1]]:GetValue('Anti Aim',const6[2][const6[1]])and const5[2][const5[1]]:GetValue('Third Person',"Apply Anti Aim To Character")then
                    const30=const20(const30);
                end;
                local const11=tick();
                const16[2][const16[1]]._smoothReplication:receive(temp2_5,const11,{temp1_4=const11,position=ctx,velocity=const7,angles=const30,breakcount=0},false);
                const16[2][const16[1]]._updaterecieved=true;
                const16[2][const16[1]]._receivedPosition=ctx;
                const16[2][const16[1]]._receivedFrameTime=const21.getTime();
                const16[2][const16[1]]._lastPacketTime=temp2_6;
                const16[2][const16[1]]:step(3,true);
                const22[2][const22[1]]=temp2_7;
                const14[2][const14[1]]=false;
                if not const5[2][const5[1]]:GetValue("Third Person",'Show Character While Aiming')and temp3_5 and temp4_3 then
                    const23(const13[2][const13[1]],false);
                end;
            end;elseif not const14[2][const14[1]]and const13[2][const13[1]]then
            const16[2][const16[1]]:despawn();
            const13[2][const13[1]]:Destroy();
            const13[2][const13[1]]=nil;
            const12[2][const12[1]]=nil;
            if const18[2][const18[1]]then
                const18[2][const18[1]]();
                const18[2][const18[1]]=nil;
            end;
        end;
    end;
    if const5[2][const5[1]]:GetValue("Anti Aim",const6[2][const6[1]])and const5[2][const5[1]]:GetValue("Anti Aim","Jitter")and const0 and temp2_8-const24[2][const24[1]]>1/const5[2][const5[1]]:GetValue('Anti Aim',"Jitter Speed")/2 then
        const25[2][const25[1]]=not const25[2][const25[1]];
        const26(const21,'aim',const25[2][const25[1]]);
        const24[2][const24[1]]=temp2_9;
        if const5[2][const5[1]]:GetValue('Third Person','Apply Anti Aim To Character')and const13[2][const13[1]]then
            const13[2][const13[1]]:setAim(const25[2][const25[1]]);
        end;
    end;
    if const5[2][const5[1]]:GetValue('Movement',"Bunny Hop")and const0 and(not const5[2][const5[1]]:GetValue('Movement',"Only While Jumping")or const27:IsKeyDown(Enum.KeyCode.Space))then
        temp1_5._lastJumpTime=0;
        temp1_6:jump(4+(const5[2][const5[1]]:GetValue('Movement','Jump Power')and const5[2][const5[1]]:GetValue('Movement',"Height Addition")or 0));
    end;
    if const5[2][const5[1]]:GetValue("Movement",'Noclip')and const0 then
        local ctx=const28:FindFirstChildOfClass("Model");
        if ctx then
            for ctx,ctx in ctx:GetDescendants()do
                if ctx.ClassName:find("Part")then
                    ctx.CanCollide=false;
                end;
            end;
        end;
    end;
    if const5[2][const5[1]]:GetValue('Movement',"Fly")and const0 then
        local ctx=targetRef.CFrame;
        local const7=Vector3.zero;
        local const30=ctx.LookVector;
        local const11=ctx.RightVector;
        if const27:IsKeyDown(Enum.KeyCode.const28)then
            const7=const7+const30;
        end;
        if const27:IsKeyDown(Enum.KeyCode.const22)then
            const7=const7-const30;
        end;
        if const27:IsKeyDown(Enum.KeyCode.const24)then
            const7=const7+const11;
        end;
        if const27:IsKeyDown(Enum.KeyCode.const26)then
            const7=const7-const11;
        end;
        if const27:IsKeyDown(Enum.KeyCode.Space)then
            const7=const7+Vector3.yAxis;
        end;
        if const27:IsKeyDown(Enum.KeyCode.LeftControl)then
            const7=const7-Vector3.yAxis;
        end;
        if const7==Vector3.zero then
            const0.Anchored=true;
        else
            const0.Anchored=false;
            const0.Velocity=const7.Unit*const5[2][const5[1]]:GetValue("Movement","Fly Speed");
        end;
    end;
    if const5[2][const5[1]]:GetValue('Hit Boxes',const6[2][const6[1]])then
        const8.operateOnAllEntries(function(ctx,const7)
            if ctx.Team~=const9.Team then
                local const11=const30:FindFirstChild(ctx.Name);
                if const7._receivedPosition then
                    if not const11 then
                        local const7=const5[2][const5[1]]:GetValue('Hit Boxes','Size');
                        const11=Instance.new("Part");
                        const11.Name=ctx.Name;
                        const11.CanCollide=true;
                        const11.Shape=Enum.PartType.Ball;
                        const11.Size=Vector3.new(const7,const7,const7);
                        const11.Material=Enum.Material[const5[2][const5[1]]:GetValue('Hit Boxes',"Material")];
                        const11.Transparency=const5[2][const5[1]]:GetValue('Hit Boxes',"Transparency")*0.01;
                        const11.Color=const5[2][const5[1]]:GetValue("Hit Boxes",'Color');
                        const11.Parent=const30;
                    end;
                    const11.Position=const7._receivedPosition;elseif const11 then
                    const11:Destroy();
                end;
            end;
        end);
    end;
    if const5[2][const5[1]]:GetValue("Backtracking",const6[2][const6[1]])then
        local ctx=1/const5[2][const5[1]]:GetValue('Backtracking','Refresh Rate');
        if temp2_10>const31[2][const31[1]]+ctx then
            const8.operateOnAllEntries(function(ctx,const7)
                local const30=const7._thirdPersonObject;
                local const7=const30 and const30._character;
                if ctx.Team~=const9.Team and const7 then
                    local const11;
                    if const5[2][const5[1]]:GetValue('Backtracking','Clone Character')then
                        const11=const7:Clone();
                    else
                        const11=Instance.new('Model');
                        local ctx=Instance.new("Part");
                        ctx.CFrame=const30._root.CFrame;
                        ctx.Size=Vector3.new(4,5,1);
                        ctx.CanCollide=false;
                        ctx.Anchored=true;
                        ctx.Parent=const11;
                    end;
                    const11.Name=ctx.Name;
                    local ctx={Material=Enum.Material[const5[2][const5[1]]:GetValue('Backtracking','Character Material')],Transparency=const5[2][const5[1]]:GetValue('Backtracking','Character Transparency')*0.01,Color=const5[2][const5[1]]:GetValue("Backtracking","Character Color"),CanCollide=true};
                    local const7,const7=const17.new(const11,ctx,false,true,false);
                    const11.Parent=const32;
                    task.delay(const5[2][const5[1]]:GetValue('Backtracking','Character Duration'),function()
                        local const30=(1-ctx.Transparency)/5;
                        for const7=1,5 do
                            ctx.Transparency=ctx.Transparency+const30;
                            task.wait(0.05);
                        end;
                        const11:Destroy();
                        const7();
                    end);
                end;
            end);
            const31[2][const31[1]]=temp2_11;
        end;
    end;
    if const5[2][const5[1]]:GetValue("Rage Bot",const6[2][const6[1]])and temp2_12>const33[2][const33[1]]and _[2][_[1]].hasPinged and not const35.roundLock and not const5[2][const5[1]]:GetValue('Knife Bot','Kill All Enabled')then
        if const1 and const1._weaponData and _[2][_[1]].lastUpdate and not teleporting then
            local ctx=_[2][_[1]].lastUpdate;
            local const7=const36(ctx,false,const5[2][const5[1]]:GetValue("Rage Bot",'Only Shoot Target Status'),const5[2][const5[1]]:GetValue("Rage Bot","Whitelist Friendly Status"));
            local const30=const1._weaponData;
            local const11=const30.penetrationdepth;
            local const0=const30.bulletspeed;
            if const7 and const11 and const0 and(const1._magCount>0 or const1._spareCount>0)then
                for const25=1,#const7 do
                    local const31=const7[const25];
                    local const7,const25,const22,const17=const37(ctx,const31._receivedPosition,const38.bulletAcceleration,const0,const11);
                    if const7 then
                        if const1._magCount<1 then
                            if const1._spareCount>=const30.magsize then
                                const1._magCount=const30.magsize;
                                const1._spareCount=const1._spareCount-const1._magCount;
                            else
                                const1._magCount=const1._spareCount;
                                const1._spareCount=0;
                            end;
                            const26(const21,"reload");
                        end;
                        local const11={};
                        local const0={camerapos=ctx,firepos=const7,bullets=const11};
                        for ctx=1,(const30.pelletcount or 1)do
                            local ctx=debug.getupvalue(const39.fireRound,11)+1;
                            table.insert(const11,{const22.Unit,ctx});
                            debug.setupvalue(const39.fireRound,11,ctx);
                        end;
                        const26(const21,"newbullets",const1.uniqueId,const0,const21.getTime()+_[2][_[1]].latency+_[2][_[1]].currentAddition);
                        for ctx=1,#const11 do
                            local const7=const11[ctx][2];
                            const26(const21,'bullethit',const1.uniqueId,const31._player,const25,'Head',const7,const21.getTime()+_[2][_[1]].latency+_[2][_[1]].currentAddition);
                            const40[const7]=true;
                        end;
                        if const5[2][const5[1]]:GetValue('Rage Bot','Shoot Effects')and const1._barrelPart then
                            local ctx=const1._barrelPart;
                            const41.muzzleflash(ctx,const30.hideflash,0.9);
                            if const30.type=="SNIPER"then
                                const42.play("metalshell",0.1);elseif const30.type=='SHOTGUN'then
                                const42.play('shotWeaponshell',0.2);elseif const30.type=="REVOLVER"and not const30.caselessammo then
                                const42.play('metalshell',0.15,0.8);
                            end;
                            if not const1._aiming then
                                const43.fireImpulse(const30.crossexpansion);
                            end;
                            if const30.sniperbass then
                                const42.play("1PsniperBass",0.75);
                                const42.play('1PsniperEcho',1);
                            end;
                            const42.playSoundId(const30.firesoundid,2,const30.firevolume,const30.firepitch,ctx,nil,0,0.05);
                        end;
                        local ctx=60/(const30.variablefirerate and const30.firerate[const1._firemodeIndex]or const30.firerate);
                        if const5[2][const5[1]]:GetValue('Rage Bot','Firerate')then
                            if _[2][_[1]].currentAddition+ctx<=const44[2][const44[1]]then
                                _[2][_[1]].currentAddition=_[2][_[1]].currentAddition+ctx;
                                _[2][_[1]].lastOffsetUpdate=const21.getTime();
                                ctx=0;
                                _[2][_[1]].hasPinged=false;
                            end;
                        end;
                        const33[2][const33[1]]=temp2_13+ctx;
                        const1._magCount=const1._magCount-1;
                        break;
                    end;
                end;
            end;
        end;
    end;
end

local function programFunction9(ctx)
    local temp1=const0.getActiveWeaponController();
    local const0=temp1_2 and temp1_3:getActiveWeapon();
    local temp1_4=const0 and const0._aiming;
    local temp2=os.clock();
    const1[2][const1[1]]=false;
    if const2[2][const2[1]]:GetValue("Aim Bot",const3[2][const3[1]])and temp1_5 then
        local const15,const24,const18=const4(const5.Position,const2[2][const2[1]]:GetValue("Aim Bot","Use FOV")and const2[2][const2[1]]:GetValue("Aim Bot",'FOV Radius'),const2[2][const2[1]]:GetValue("Aim Bot","Use Dead FOV")and const2[2][const2[1]]:GetValue("Aim Bot",'Dead FOV Radius'),const2[2][const2[1]]:GetValue("Aim Bot",'Visible Check'),const2[2][const2[1]]:GetValue("Aim Bot","Target Part"));
        if const15 and const6.position[const24._player][15]then
            const1[2][const1[1]]=true;
            const7[2][const7[1]]=const7[2][const7[1]]or temp2_2;
            local const18=const24._player;
            local const24=const8.getActiveCamera();
            local const8=const9(targetRef.CFrame*Vector3.new(0,0,0.5),const11.bulletAcceleration,const15,const0._weaponData.bulletspeed or 10000,(const6.position[const18][15]-const6.position[const18][1])/(const6.time[15]-const6.time[1]));
            local const15,targetRef=const12(const8);
            local const8=const24._angles.const23;
            local const0=const15>const24._maxAngle and const24._maxAngle or const15<const24._minAngle and const24._minAngle or const15;
            local const15=(targetRef+_-const8)%const14-_+const8;
            local targetRef=Vector3.new(const0,const15,0);
            local const15=const2[2][const2[1]]:GetValue('Aim Bot','Smoothness');
            if const15~=0 then
                targetRef=const24._angles:lerp(targetRef,math.clamp(1-const15+(temp2_3-const7[2][const7[1]])^2,0,1));
            end;
            const24._delta=(targetRef-const24._angles)/ctx;
            const24._angles=targetRef;
        end;
    end;
    const7[2][const7[1]]=const1[2][const1[1]]and const7[2][const7[1]];
    local ctx;
    if const2[2][const2[1]]:GetValue("FOV Settings","FOV Follows Recoil")then
        local targetRef=const15();
        if targetRef and targetRef.Z>0 then
            ctx=Vector2.new(targetRef.const18,targetRef.const3);
        end;
    end;
    ctx=ctx or targetRef.ViewportSize*0.5;
    const5.Position=ctx;
    const16.Position=ctx;
    const17.Position=ctx;
    const18.Position=ctx;
    if const2[2][const2[1]]:GetValue('FOV Settings',"Dynamic FOV")then
        local ctx=not const19.isAlive()and 1 or const8.getActiveCamera():getBaseFov()/targetRef.FieldOfView;
        const5.Radius=const2[2][const2[1]]:GetValue("Aim Bot","FOV Radius")*ctx;
        const16.Radius=const2[2][const2[1]]:GetValue('Aim Bot','Dead FOV Radius')*ctx;
        const17.Radius=const2[2][const2[1]]:GetValue("Silent Aim","FOV Radius")*ctx;
        const18.Radius=const2[2][const2[1]]:GetValue('Silent Aim','Dead FOV Radius')*ctx;
    end;
    if const2[2][const2[1]]:GetValue("World Visuals",'Ambient')then
        local ctx=const2[2][const2[1]]:GetValue('World Visuals',"Ambient Color");
        const20.Ambient=ctx;
        const20.OutdoorAmbient=ctx;
    end;
    if const2[2][const2[1]]:GetValue("Crosshair",const3[2][const3[1]])then
        if const2[2][const2[1]]:GetValue("Crosshair","Spin Speed")>0 or const2[2][const2[1]]:GetValue("Crosshair",'Follow Recoil')then
            const21();
        end;
        if const2[2][const2[1]]:GetValue("Crosshair",'Rainbow Crosshair')then
            local ctx=Color3.fromHSV(temp2_4*const2[2][const2[1]]:GetValue('Crosshair',"Rainbow Speed")%1,1,1);
            const22.Color=ctx;
            const23.Color=ctx;
            const24.Color=ctx;
            const25.Color=ctx;
            const26.Color=ctx;
        end;
    end;
end
