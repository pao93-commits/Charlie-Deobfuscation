local function spawnTask(ctx)
    if const0[2][const0[1]]then
        return;
    end;
    const0[2][const0[1]]=true;
    local ctx={LocalPlayer=const1:GetHumanoid(playerRef.Character)};
    if ctx.LocalPlayer and ctx.LocalPlayer.RootPart then
        if const3.Toggle['Activate-Auto-Join']then
            if const4 then
                if const3.Dropdown["Join-Slot"]then
                    if not const5.Teleporting then
                        const5.Teleporting=true;
                        task.spawn(function()
                            const6:Notify({Name=('%s'):format(const7),Title='Auto Join',Body=("Teleporting in 5 seconds"),Duration=5,Buttons={}});
                            task.wait(5);
                            if isfile(('%s/Pre-Join'):format(const8))then
                                warn("Teleporting: Phase 1");
                                const9:Invoke("Functions","Select",const3.Dropdown['Join-Slot']);
                                const9:Invoke('Functions','Teleport',"Lobby",nil);
                            else
                                const5.Teleporting=false;
                            end;
                        end);
                    end;
                end;elseif const10 then
                if const3.Dropdown['Join-Difficulty']and const3.Dropdown['Join-Type']and const3.Dropdown["Join-Map"]and const3.Dropdown['Join-Objective']then
                    if not const5.Teleporting then
                        const5.Teleporting=true;
                        task.spawn(function()
                            const6:Notify({Name=('%s'):format(const7),Title='Auto Join',Body=("Teleporting in 5 seconds"),Duration=5,Buttons={}});
                            task.wait(5);
                            if isfile(('%s/Pre-Join'):format(const8))then
                                warn("Teleporting: Phase 2");
                                const9:Invoke('S_Missions',"Create",{Difficulty=const3.Dropdown["Join-Difficulty"],Type=const3.Dropdown["Join-Type"],Name=const3.Dropdown["Join-Map"],Objective=const3.Dropdown["Join-Objective"]});
                                if const3.Toggle['Auto-Modifiers']then
                                    if const3.Dropdown['Join-Type']~='Raids'then
                                        for ctx,ctx in pairs(const3.Dropdown['Modifiers'])do
                                            local const3=const9:Invoke("Functions","Modify",ctx);
                                            if const3==false then
                                                const9:Invoke("Functions","Modify",ctx);
                                                warn("Applied",ctx,const3);
                                            end;
                                        end;
                                    end;
                                end;
                                const9:Invoke("S_Missions","Start");
                            else
                                const5.Teleporting=false;
                            end;
                        end);
                    end;
                end;
            end;
        end;
        if const10 then
            if const3.Toggle['Auto-Claim-Quests']then
                local ctx=const11.Interface;
                local const3=ctx:FindFirstChild("Quests");
                local ctx=const3 and const3:FindFirstChild("Main");
                local const3=ctx and ctx:FindFirstChild("Details");
                local ctx=const3 and const3:FindFirstChild('Quests');
                if ctx then
                    for ctx,ctx in pairs(ctx:GetChildren())do
                        if not const12.ClaimedQuests[ctx]then
                            local const3=ctx:FindFirstChild('Inner');
                            if const3 then
                                local const11=const3.Claim.Button:GetAttribute("Tag");
                                local const10=const3.Claim.Button:GetAttribute('Category');
                                if const11 and const10 then
                                    const12.ClaimedQuests[ctx]=ctx;
                                    warn('Claiming Quest',const11,const10);
                                    const9:Invoke("Functions","Quest",const11,const10);
                                end;
                            end;
                        end;
                    end;
                end;
            end;
            if const3.Toggle["Auto-Modifiers"]then
                local ctx=const11.Interface;
                local const11=ctx:FindFirstChild('Missions');
                local ctx=const11 and const11:FindFirstChild('Info');
                if ctx.Visible then
                    if not const5.ModifiedMission then
                        const5.ModifiedMission=true;
                        for ctx,ctx in pairs(const3.Dropdown["Modifiers"])do
                            local const3=const9:Invoke('S_Missions',"Modify",ctx);
                            warn("Applied",ctx,const3);
                        end;
                    end;
                else
                    const5.ModifiedMission=false;
                end;
            end;
        end;
        if const13 then
            if const3.Toggle["Auto-Claim-Chests"]then
                local ctx=const11.Interface;
                local const3=ctx:FindFirstChild('Chests');
                if const3 and const3.Visible then
                    if not const5.ClaimedChests then
                        const5.ClaimedChests=true;
                        warn("Claiming Chests");
                        if const3.Free.Visible then
                            const9:Invoke('S_Rewards',"Chest",'Free');
                        end;
                        if const3.Premium.Visible then
                            const9:Invoke("S_Rewards","Chest","Premium");
                        end;
                        const9:Invoke('S_Rewards',"Get");
                        warn('Claimed Chests');
                        const9:Invoke("Functions","Retry",'Add');
                    end;
                else
                    const5.ClaimedChests=false;
                end;
            end;
            if const3.Toggle["Auto-Modifiers"]then
                local ctx=const11.Interface;
                local const11=ctx:FindFirstChild('Rewards');
                if const11 and const11.Visible then
                    if not const5.ModifiedMission then
                        const5.ModifiedMission=true;
                        for ctx,ctx in pairs(const3.Dropdown['Modifiers'])do
                            local const3=const9:Invoke("Functions","Modify",ctx);
                            if const3==false then
                                const9:Invoke("Functions",'Modify',ctx);
                                warn('Applied',ctx,const3);
                            else
                                warn('Already applied',ctx,const3);
                            end;
                        end;
                    end;
                else
                    const5.ModifiedMission=false;
                end;
            end;
            if const3.Toggle["Auto-Replay"]then
                local ctx=const11.Interface;
                local const3=ctx:FindFirstChild('Rewards');
                if const3 and const3.Visible then
                    if not const5.Replay then
                        const9:Invoke("Functions","Retry","Add");
                    end;
                else
                    const5.Replay=false;
                end;
            end;
            if const3.Toggle['Activate-Webhook']then
                if const3.Input['Webhook-Url']then
                    local ctx=const11.Interface;
                    local const11=ctx:FindFirstChild('Rewards');
                    if const11 and const11.Visible then
                        if not const5.Log then
                            const5.Log=true;
                            local ctx=const11 and const11:FindFirstChild("Main");
                            local const11=ctx and ctx:FindFirstChild("Info");
                            local ctx=const11 and const11:FindFirstChild('State');
                            local const10=const11 and const11:FindFirstChild('Main');
                            local const11=const10 and const10:FindFirstChild('Stats');
                            local const10=const11 and const11:FindFirstChild('Time_Taken');
                            task.spawn(function()
                                local const11={};
                                local const0=0;
                                local const13,const13=const9:Invoke("S_Rewards",'Get');
                                if const13 and const13.Completed then
                                    if not isfile(('%s/Winstreak.txt'):format(const14))then
                                        writefile(("%s/Winstreak.txt"):format(const14),const15:JSONEncode({1}));
                                        const0=1;
                                    else
                                        const0=const15:JSONDecode(readfile(('%s/Winstreak.txt'):format(const14)))[1];
                                        writefile(('%s/Winstreak.txt'):format(const14),const15:JSONEncode({const0+1}));
                                    end;
                                else
                                    if isfile(('%s/Winstreak.txt'):format(const14))then
                                        delfile(("%s/Winstreak.txt"):format(const14));
                                    end;
                                end;
                                local const8=function(ctx)
                                    for const3,const11 in pairs(const16)do
                                        for const11,const10 in pairs(const11)do
                                            if const11==ctx then
                                                return"Perk",const3;
                                            end;
                                        end;
                                    end;
                                end;
                                if const13 then
                                    for ctx,const3 in pairs(const13)do
                                        local const10={Key=nil,Value=nil};
                                        if type(const3)=='table'then
                                            for ctx,const3 in pairs(const3)do
                                                const10.Key=type(ctx)=="string"and ctx..' ='or'';
                                                const10.Value=const3;
                                                local ctx,const0=const8(const3);
                                                if const0 then
                                                    const10.Key=const10.Key..('[ITEM: %s]'):format(ctx);
                                                    const10.Key=const10.Key..("[RARITY: %s]"):format(const0);
                                                end;
                                                const10.Key=const10.Key.." ";
                                                table.insert(const11,const10);
                                            end;
                                        else
                                            const10.Key=type(ctx)=="string"and ctx.." ="or'';
                                            const10.Value=const3;
                                            local ctx,const0=const8(const3);
                                            if const0 then
                                                const10.Key=const10.Key..('[ITEM: %s]'):format(ctx);
                                                const10.Key=const10.Key..('[RARITY: %s]'):format(const0);
                                            end;
                                            const10.Key=const10.Key.." ";
                                            table.insert(const11,const10);
                                        end;
                                    end;
                                end;
                                local const13={title=('(%s)'):format(ctx.Text)};
                                local ctx={content='',embeds={const13}};
                                local const8=('**User:** ||%s||\n**Duration:** %s\x0AGained:\n'):format(playerRef.Name,tostring(const10.Amount.Text));
                                for ctx,ctx in pairs(const11)do
                                    const8=const8..('> %s%s%s%s'):format(ctx.Key,type(ctx.Value)=='number'and(ctx.Value<0 and"- "or ctx.Value>0 and'+ ')or'',tostring(ctx.Value),type(ctx.Value)=="number"and"x"or'');
                                    const8=const8..'\x0A';
                                end;
                                const8=const8.."Stats:\n";
                                local const11={{Key="Winstreak",Value=const0}};
                                for ctx,const3 in pairs(const12.Stats)do
                                    if type(const3)=="table"then
                                        for ctx,const3 in pairs(const3)do
                                            table.insert(const11,{Key=ctx,Value=const3});
                                        end;
                                    else
                                        table.insert(const11,{Key=ctx,Value=const3});
                                    end;
                                end;
                                for ctx,ctx in pairs(const11)do
                                    const8=const8..('> %s%s%s%s'):format(type(ctx.Key)=="string"and ctx.Key..' = 'or'[ITEM] ',type(ctx.Value)=='number'and(ctx.Value<0 and"- "or ctx.Value>0 and'+ ')or"",tostring(ctx.Value),type(ctx.Value)=='number'and"x"or'');
                                    const8=const8..'\n';
                                end;
                                const8=string.sub(const8,1,#const8-1);
                                const13.description=const8;
                                const13.color=10813358;
                                ctx=const15:JSONEncode(ctx);
                                if const3.Input['Webhook-Url']and#const3.Input["Webhook-Url"]>0 then
                                    request({Url=const3.Input['Webhook-Url'],Body=ctx,Method="POST",Headers={['content-type']='application/json'}});
                                end;
                            end);
                        end;
                    else
                        const5.Log=false;
                    end;
                end;
            end;
        end;
    end;
    const0[2][const0[1]]=false;
end
