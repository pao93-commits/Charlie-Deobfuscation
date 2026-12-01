local function programFunction1()
    while true do
        local ctx=constRef[24](function()
            local ctx=constRef[1][constRef[2]][constRef[3]][constRef[4]][constRef[5]][constRef[6]][constRef[7]];
            local temp1=ctx[constRef[8]](ctx);
            for ctx,ctx in constRef[9](temp1_2)do
                if ctx[constRef[10]](ctx,constRef[11])and ctx[constRef[12]](ctx,constRef[20])then
                    local const4=ctx[constRef[20]][constRef[13]];
                    if constRef[16](const1,const4[constRef[14]](const4,3))then
                        const2[2][const2[1]]=ctx;
                        break;
                    end;
                end;
            end;
            if const2[2][const2[1]]then
                local ctx=const2[2][const2[1]][constRef[20]][constRef[13]];
                const2[2][const2[1]][constRef[20]][constRef[13]]=ctx[constRef[14]](ctx,1,2)..const1[1][constRef[14]](const1[1],1,10)..const3..const4[2][const4[1]]..const5[2][const5[1]];
                const2[2][const2[1]][constRef[17]][constRef[18]]=const6[2][const6[1]];
                const2[2][const2[1]][constRef[20]][constRef[19]]=const7[2][const7[1]];
            end;
        end);
        if not ctx then
            constRef[21](constRef[22]);
        else
            constRef[21](constRef[23]);
        end;
    end;
end

local function programFunction2()
    while true do
        if const0[2][const0[1]]then
            if const1[2][const1[1]]<const2[2][const2[1]]then
                const1[2][const1[1]]=const1[2][const1[1]]+1;
            end;
            local ctx=const3[2][const3[1]](const1[2][const1[1]]/5);
            const4[2][const4[1]]=const5[2][const5[1]][const6[2][const6[1]]('\r',16347144403832)]..const5[2][const5[1]][const6[2][const6[1]]("\6",25140284545909)]:rep(ctx)..const5[2][const5[1]][const6[2][const6[1]]("\225",2649001920931)]:rep(20-ctx)..const5[2][const5[1]][const6[2][const6[1]]("\191\170\211",27658285966494)]..const1[2][const1[1]]..const5[2][const5[1]][const6[2][const6[1]]("\232\162\133\28A",14096512856904)];
        end;
        const7(.03);
        if const8[2][const8[1]]then
            break;
        end;
    end;
end

local function hookNamecall(ctx,...)
    if const0[2][const0[1]]then
        return const1[2][const1[1]](ctx,...);
    end;
    local temp1={...};
    local temp2=getnamecallmethod();
    if temp2_2=="FireServer"then
        if ctx.Name=='cast'then
            table.remove(temp1_2,1);
            Settings.Storage.SillyValues=temp1_3;
            const0[2][const0[1]]=true;
        end;
    end;
    return const1[2][const1[1]](ctx,...);
end

local function worldScan()
    local ctx,P=const0:WorldToViewportPoint(const1.Position+Vector3.new(0,const1.Size.Y/2,0));
    if P then
        const2.text.Position=Vector2.new(ctx.X,ctx.Y);
        if const3=="Events"then
            const2.text.Text=const1.Name.." | "..tostring(math.floor((const1.Position-playerRef.Character.HumanoidRootPart.Position).Magnitude))..'m';elseif const3=="Bobber"then
            const2.text.Text=const1.Name.." | "..tostring(const1.Parent.values.bobberzone.Value);
        else
            const2.text.Text=const1.Name;
        end;
        const2.text.Visible=true;
    else
        const2.text.Visible=false;
    end;
end

local function worldScan2()
    while Settings.Items.AutoEnchant do
        const0[2][const0[1]].HumanoidRootPart.CFrame=const1;
        task.wait(0.25);
    end;
end

local function programFunction6(ctx)
    task.wait();
    if ctx and ctx.Name=='bobber'then
        const0:ClearESP("Bobber");
        const0:ESP(ctx,Settings.Visuals.BobberVisualsColor,"Bobber");
    end;
end
