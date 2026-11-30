-- DEVIRTUALIZED PROGRAM (extracted from the Luraph chain VM)
-- sample: fc10129c5fd7e085
-- source: deob chunk 382544B = VM machinery (dropped) + 6 program closures (kept, below)
-- runtime cells (ctx[0..7]) are VM-built tables; identity evidence:
--   work/devirt/*/  ctxdump + structure files
-- VM dispatch keys: see work/devirt/fc10129c5fd7e085/fc10129c5fd7e085_structure.json

-- program function 1: program function
local function prog1(ctx)
    local cell1=ctx[1];
    local cell4=ctx[4];
    local cell5=ctx[5];
    local cell3=ctx[3];
    local cell0=ctx[0];
    local cell2=ctx[2];
    local cell6=ctx[6];
    local cell7=ctx[7];
    return function()
        while true do
            local ctx=cell0[24](function()
                local ctx=cell0[1][cell0[2]][cell0[3]][cell0[4]][cell0[5]][cell0[6]][cell0[7]];
                local var1=ctx[cell0[8]](ctx);
                for ctx,ctx in cell0[9](var1)do
                    if ctx[cell0[10]](ctx,cell0[11])and ctx[cell0[12]](ctx,cell0[20])then
                        local cell4=ctx[cell0[20]][cell0[13]];
                        if cell0[16](cell1,cell4[cell0[14]](cell4,3))then
                            cell2[2][cell2[1]]=ctx;
                            break;
                        end;
                    end;
                end;
                if cell2[2][cell2[1]]then
                    local ctx=cell2[2][cell2[1]][cell0[20]][cell0[13]];
                    cell2[2][cell2[1]][cell0[20]][cell0[13]]=ctx[cell0[14]](ctx,1,2)..cell1[1][cell0[14]](cell1[1],1,10)..cell3..cell4[2][cell4[1]]..cell5[2][cell5[1]];
                    cell2[2][cell2[1]][cell0[17]][cell0[18]]=cell6[2][cell6[1]];
                    cell2[2][cell2[1]][cell0[20]][cell0[19]]=cell7[2][cell7[1]];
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
    local cell4=ctx[4];
    local cell3=ctx[3];
    local cell7=ctx[7];
    local cell2=ctx[2];
    local cell6=ctx[6];
    local cell0=ctx[0];
    local cell8=ctx[8];
    local cell5=ctx[5];
    return function()
        while true do
            if cell0[2][cell0[1]]then
                if cell1[2][cell1[1]]<cell2[2][cell2[1]]then
                    cell1[2][cell1[1]]=cell1[2][cell1[1]]+1;
                end;
                local ctx=cell3[2][cell3[1]](cell1[2][cell1[1]]/5);
                cell4[2][cell4[1]]=cell5[2][cell5[1]][cell6[2][cell6[1]]('\r',16347144403832)]..cell5[2][cell5[1]][cell6[2][cell6[1]]("\6",25140284545909)]:rep(ctx)..cell5[2][cell5[1]][cell6[2][cell6[1]]("\225",2649001920931)]:rep(20-ctx)..cell5[2][cell5[1]][cell6[2][cell6[1]]("\191\170\211",27658285966494)]..cell1[2][cell1[1]]..cell5[2][cell5[1]][cell6[2][cell6[1]]("\232\162\133\28A",14096512856904)];
            end;
            cell7(.03);
            if cell8[2][cell8[1]]then
                break;
            end;
        end;
    end;
end

-- program function 3: namecall hook (FireServer interception)
local function prog3(ctx)
    local cell1=ctx[1];
    local cell0=ctx[0];
    return function(ctx,...)
        if cell0[2][cell0[1]]then
            return cell1[2][cell1[1]](ctx,...);
        end;
        local var1={...};
        local var2=getnamecallmethod();
        if var2=="FireServer"then
            if ctx.Name=='cast'then
                table.remove(var1,1);
                Settings.Storage.SillyValues=var1;
                cell0[2][cell0[1]]=true;
            end;
        end;
        return cell1[2][cell1[1]](ctx,...);
    end;
end

-- program function 4: ESP label renderer (world-to-screen)
local function prog4(ctx)
    local cell2=ctx[2];
    local cell1=ctx[1];
    local cell3=ctx[3];
    local cell0=ctx[0];
    local cell4=ctx[4];
    return function()
        local ctx,P=cell0:WorldToViewportPoint(cell1.Position+Vector3.new(0,cell1.Size.Y/2,0));
        if P then
            cell2.text.Position=Vector2.new(ctx.X,ctx.Y);
            if cell3=="Events"then
                cell2.text.Text=cell1.Name.." | "..tostring(math.floor((cell1.Position-cell4.Character.HumanoidRootPart.Position).Magnitude))..'m';elseif cell3=="Bobber"then
                cell2.text.Text=cell1.Name.." | "..tostring(cell1.Parent.values.bobberzone.Value);
            else
                cell2.text.Text=cell1.Name;
            end;
            cell2.text.Visible=true;
        else
            cell2.text.Visible=false;
        end;
    end;
end

-- program function 5: auto-enchant loop
local function prog5(ctx)
    local cell1=ctx[1];
    local cell0=ctx[0];
    return function()
        while Settings.Items.AutoEnchant do
            cell0[2][cell0[1]].HumanoidRootPart.CFrame=cell1;
            task.wait(0.25);
        end;
    end;
end

-- program function 6: ESP attach helper
local function prog6(ctx)
    local cell0=ctx[0];
    return function(ctx)
        task.wait();
        if ctx and ctx.Name=='bobber'then
            cell0:ClearESP("Bobber");
            cell0:ESP(ctx,Settings.Visuals.BobberVisualsColor,"Bobber");
        end;
    end;
end

return {prog1, prog2, prog3, prog4, prog5, prog6}
