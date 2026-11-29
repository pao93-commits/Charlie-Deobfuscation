-- DEVIRTUALIZED PROGRAM (extracted from the Luraph chain VM)
-- sample: 4c7383b88f2f6edc
-- source: deob chunk 393545B = VM machinery (dropped) + 1 program closures (kept, below)
-- runtime cells (ctx[0..7]) are VM-built tables; identity evidence:
--   work/devirt/*/  ctxdump + structure files
-- VM dispatch keys: see work/devirt/4c7383b88f2f6edc/4c7383b88f2f6edc_structure.json

-- program function 1: world scan / ESP target finder
local function prog1(ctx)
    local cell3=ctx[3];
    local cell11=ctx[11];
    local cell10=ctx[10];
    local cell0=ctx[0];
    local cell13=ctx[13];
    local cell8=ctx[8];
    local cell7=ctx[7];
    local cell6=ctx[6];
    local cell2=ctx[2];
    local cell5=ctx[5];
    local cell9=ctx[9];
    local cell1=ctx[1];
    local cell15=ctx[15];
    local cell4=ctx[4];
    local cell16=ctx[16];
    local cell12=ctx[12];
    local cell14=ctx[14];
    return function(ctx)
        if cell0[2][cell0[1]]then
            return;
        end;
        cell0[2][cell0[1]]=true;
        local ctx={LocalPlayer=cell1:GetHumanoid(cell2.Character)};
        if ctx.LocalPlayer and ctx.LocalPlayer.RootPart then
            if cell3.Toggle['Activate-Auto-Join']then
                if cell4 then
                    if cell3.Dropdown["Join-Slot"]then
                        if not cell5.Teleporting then
                            cell5.Teleporting=true;
                            task.spawn(function()
                                cell6:Notify({Name=('%s'):format(cell7),Title='Auto Join',Body=("Teleporting in 5 seconds"),Duration=5,Buttons={}});
                                task.wait(5);
                                if isfile(('%s/Pre-Join'):format(cell8))then
                                    warn("Teleporting: Phase 1");
                                    cell9:Invoke("Functions","Select",cell3.Dropdown['Join-Slot']);
                                    cell9:Invoke('Functions','Teleport',"Lobby",nil);
                                else
                                    cell5.Teleporting=false;
                                end;
                            end);
                        end;
                    end;elseif cell10 then
                    if cell3.Dropdown['Join-Difficulty']and cell3.Dropdown['Join-Type']and cell3.Dropdown["Join-Map"]and cell3.Dropdown['Join-Objective']then
                        if not cell5.Teleporting then
                            cell5.Teleporting=true;
                            task.spawn(function()
                                cell6:Notify({Name=('%s'):format(cell7),Title='Auto Join',Body=("Teleporting in 5 seconds"),Duration=5,Buttons={}});
                                task.wait(5);
                                if isfile(('%s/Pre-Join'):format(cell8))then
                                    warn("Teleporting: Phase 2");
                                    cell9:Invoke('S_Missions',"Create",{Difficulty=cell3.Dropdown["Join-Difficulty"],Type=cell3.Dropdown["Join-Type"],Name=cell3.Dropdown["Join-Map"],Objective=cell3.Dropdown["Join-Objective"]});
                                    if cell3.Toggle['Auto-Modifiers']then
                                        if cell3.Dropdown['Join-Type']~='Raids'then
                                            for ctx,ctx in pairs(cell3.Dropdown['Modifiers'])do
                                                local cell3=cell9:Invoke("Functions","Modify",ctx);
                                                if cell3==false then
                                                    cell9:Invoke("Functions","Modify",ctx);
                                                    warn("Applied",ctx,cell3);
                                                end;
                                            end;
                                        end;
                                    end;
                                    cell9:Invoke("S_Missions","Start");
                                else
                                    cell5.Teleporting=false;
                                end;
                            end);
                        end;
                    end;
                end;
            end;
            if cell10 then
                if cell3.Toggle['Auto-Claim-Quests']then
                    local ctx=cell11.Interface;
                    local cell3=ctx:FindFirstChild("Quests");
                    local ctx=cell3 and cell3:FindFirstChild("Main");
                    local cell3=ctx and ctx:FindFirstChild("Details");
                    local ctx=cell3 and cell3:FindFirstChild('Quests');
                    if ctx then
                        for ctx,ctx in pairs(ctx:GetChildren())do
                            if not cell12.ClaimedQuests[ctx]then
                                local cell3=ctx:FindFirstChild('Inner');
                                if cell3 then
                                    local cell11=cell3.Claim.Button:GetAttribute("Tag");
                                    local cell10=cell3.Claim.Button:GetAttribute('Category');
                                    if cell11 and cell10 then
                                        cell12.ClaimedQuests[ctx]=ctx;
                                        warn('Claiming Quest',cell11,cell10);
                                        cell9:Invoke("Functions","Quest",cell11,cell10);
                                    end;
                                end;
                            end;
                        end;
                    end;
                end;
                if cell3.Toggle["Auto-Modifiers"]then
                    local ctx=cell11.Interface;
                    local cell11=ctx:FindFirstChild('Missions');
                    local ctx=cell11 and cell11:FindFirstChild('Info');
                    if ctx.Visible then
                        if not cell5.ModifiedMission then
                            cell5.ModifiedMission=true;
                            for ctx,ctx in pairs(cell3.Dropdown["Modifiers"])do
                                local cell3=cell9:Invoke('S_Missions',"Modify",ctx);
                                warn("Applied",ctx,cell3);
                            end;
                        end;
                    else
                        cell5.ModifiedMission=false;
                    end;
                end;
            end;
            if cell13 then
                if cell3.Toggle["Auto-Claim-Chests"]then
                    local ctx=cell11.Interface;
                    local cell3=ctx:FindFirstChild('Chests');
                    if cell3 and cell3.Visible then
                        if not cell5.ClaimedChests then
                            cell5.ClaimedChests=true;
                            warn("Claiming Chests");
                            if cell3.Free.Visible then
                                cell9:Invoke('S_Rewards',"Chest",'Free');
                            end;
                            if cell3.Premium.Visible then
                                cell9:Invoke("S_Rewards","Chest","Premium");
                            end;
                            cell9:Invoke('S_Rewards',"Get");
                            warn('Claimed Chests');
                            cell9:Invoke("Functions","Retry",'Add');
                        end;
                    else
                        cell5.ClaimedChests=false;
                    end;
                end;
                if cell3.Toggle["Auto-Modifiers"]then
                    local ctx=cell11.Interface;
                    local cell11=ctx:FindFirstChild('Rewards');
                    if cell11 and cell11.Visible then
                        if not cell5.ModifiedMission then
                            cell5.ModifiedMission=true;
                            for ctx,ctx in pairs(cell3.Dropdown['Modifiers'])do
                                local cell3=cell9:Invoke("Functions","Modify",ctx);
                                if cell3==false then
                                    cell9:Invoke("Functions",'Modify',ctx);
                                    warn('Applied',ctx,cell3);
                                else
                                    warn('Already applied',ctx,cell3);
                                end;
                            end;
                        end;
                    else
                        cell5.ModifiedMission=false;
                    end;
                end;
                if cell3.Toggle["Auto-Replay"]then
                    local ctx=cell11.Interface;
                    local cell3=ctx:FindFirstChild('Rewards');
                    if cell3 and cell3.Visible then
                        if not cell5.Replay then
                            cell9:Invoke("Functions","Retry","Add");
                        end;
                    else
                        cell5.Replay=false;
                    end;
                end;
                if cell3.Toggle['Activate-Webhook']then
                    if cell3.Input['Webhook-Url']then
                        local ctx=cell11.Interface;
                        local cell11=ctx:FindFirstChild('Rewards');
                        if cell11 and cell11.Visible then
                            if not cell5.Log then
                                cell5.Log=true;
                                local ctx=cell11 and cell11:FindFirstChild("Main");
                                local cell11=ctx and ctx:FindFirstChild("Info");
                                local ctx=cell11 and cell11:FindFirstChild('State');
                                local cell10=cell11 and cell11:FindFirstChild('Main');
                                local cell11=cell10 and cell10:FindFirstChild('Stats');
                                local cell10=cell11 and cell11:FindFirstChild('Time_Taken');
                                task.spawn(function()
                                    local cell11={};
                                    local cell0=0;
                                    local cell13,cell13=cell9:Invoke("S_Rewards",'Get');
                                    if cell13 and cell13.Completed then
                                        if not isfile(('%s/Winstreak.txt'):format(cell14))then
                                            writefile(("%s/Winstreak.txt"):format(cell14),cell15:JSONEncode({1}));
                                            cell0=1;
                                        else
                                            cell0=cell15:JSONDecode(readfile(('%s/Winstreak.txt'):format(cell14)))[1];
                                            writefile(('%s/Winstreak.txt'):format(cell14),cell15:JSONEncode({cell0+1}));
                                        end;
                                    else
                                        if isfile(('%s/Winstreak.txt'):format(cell14))then
                                            delfile(("%s/Winstreak.txt"):format(cell14));
                                        end;
                                    end;
                                    local cell8=function(ctx)
                                        for cell3,cell11 in pairs(cell16)do
                                            for cell11,cell10 in pairs(cell11)do
                                                if cell11==ctx then
                                                    return"Perk",cell3;
                                                end;
                                            end;
                                        end;
                                    end;
                                    if cell13 then
                                        for ctx,cell3 in pairs(cell13)do
                                            local cell10={Key=nil,Value=nil};
                                            if type(cell3)=='table'then
                                                for ctx,cell3 in pairs(cell3)do
                                                    cell10.Key=type(ctx)=="string"and ctx..' ='or'';
                                                    cell10.Value=cell3;
                                                    local ctx,cell0=cell8(cell3);
                                                    if cell0 then
                                                        cell10.Key=cell10.Key..('[ITEM: %s]'):format(ctx);
                                                        cell10.Key=cell10.Key..("[RARITY: %s]"):format(cell0);
                                                    end;
                                                    cell10.Key=cell10.Key.." ";
                                                    table.insert(cell11,cell10);
                                                end;
                                            else
                                                cell10.Key=type(ctx)=="string"and ctx.." ="or'';
                                                cell10.Value=cell3;
                                                local ctx,cell0=cell8(cell3);
                                                if cell0 then
                                                    cell10.Key=cell10.Key..('[ITEM: %s]'):format(ctx);
                                                    cell10.Key=cell10.Key..('[RARITY: %s]'):format(cell0);
                                                end;
                                                cell10.Key=cell10.Key.." ";
                                                table.insert(cell11,cell10);
                                            end;
                                        end;
                                    end;
                                    local cell13={title=('(%s)'):format(ctx.Text)};
                                    local ctx={content='',embeds={cell13}};
                                    local cell8=('**User:** ||%s||\n**Duration:** %s\x0AGained:\n'):format(cell2.Name,tostring(cell10.Amount.Text));
                                    for ctx,ctx in pairs(cell11)do
                                        cell8=cell8..('> %s%s%s%s'):format(ctx.Key,type(ctx.Value)=='number'and(ctx.Value<0 and"- "or ctx.Value>0 and'+ ')or'',tostring(ctx.Value),type(ctx.Value)=="number"and"x"or'');
                                        cell8=cell8..'\x0A';
                                    end;
                                    cell8=cell8.."Stats:\n";
                                    local cell11={{Key="Winstreak",Value=cell0}};
                                    for ctx,cell3 in pairs(cell12.Stats)do
                                        if type(cell3)=="table"then
                                            for ctx,cell3 in pairs(cell3)do
                                                table.insert(cell11,{Key=ctx,Value=cell3});
                                            end;
                                        else
                                            table.insert(cell11,{Key=ctx,Value=cell3});
                                        end;
                                    end;
                                    for ctx,ctx in pairs(cell11)do
                                        cell8=cell8..('> %s%s%s%s'):format(type(ctx.Key)=="string"and ctx.Key..' = 'or'[ITEM] ',type(ctx.Value)=='number'and(ctx.Value<0 and"- "or ctx.Value>0 and'+ ')or"",tostring(ctx.Value),type(ctx.Value)=='number'and"x"or'');
                                        cell8=cell8..'\n';
                                    end;
                                    cell8=string.sub(cell8,1,#cell8-1);
                                    cell13.description=cell8;
                                    cell13.color=10813358;
                                    ctx=cell15:JSONEncode(ctx);
                                    if cell3.Input['Webhook-Url']and#cell3.Input["Webhook-Url"]>0 then
                                        request({Url=cell3.Input['Webhook-Url'],Body=ctx,Method="POST",Headers={['content-type']='application/json'}});
                                    end;
                                end);
                            end;
                        else
                            cell5.Log=false;
                        end;
                    end;
                end;
            end;
        end;
        cell0[2][cell0[1]]=false;
    end;
end

return {prog1}
