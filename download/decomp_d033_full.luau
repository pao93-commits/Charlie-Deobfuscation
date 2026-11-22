local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local LocalPlayer = Players.LocalPlayer
local Camera = Workspace.CurrentCamera

local ESP = {}
ESP._0x71bb = Players
ESP._0x396d = LocalPlayer
ESP._0x2f65 = Camera
ESP._0x0fac = 0
ESP._0x7676 = {
    enabled = true,
    maxDistance = 2000,
    showHighlight = true,
    highlightColor = Color3.fromRGB(138, 43, 226),
    highlightOutlineColor = Color3.fromRGB(255, 255, 255),
    highlightTransparency = 0.35,
    teamColor = Color3.fromRGB(0, 255, 127),
    showTeam = true,
    showOofArrows = true,
    oofArrowsColor = Color3.fromRGB(255, 60, 60),
    oofArrowsSize = 18,
    oofArrowsOffset = 30,
    oofArrowsRainbow = false,
    showName = true,
    nameColor = Color3.fromRGB(255, 255, 255),
    showClan = true,
    clanColor = Color3.fromRGB(190, 190, 255),
    textSize = 16,
    useCustomSpacing = false,
    espSpacing = 2,
    showDistance = true,
    distanceColor = Color3.fromRGB(200, 200, 200),
    showHealth = true,
    showHealthBar = true,
    healthBarWidth = 100,
    healthBarHighColor = Color3.fromRGB(0, 255, 0),
    showBoxes = true,
    boxColor = Color3.fromRGB(255, 255, 255),
    boxThickness = 1,
    showTracers = true,
    tracerColor = Color3.fromRGB(255, 255, 255),
    tracerThickness = 1,
    tracerOrigin = "Bottom",
    showChakraBar = true,
    chakraBarColor = Color3.fromRGB(60, 130, 255),
    chakraBarWidth = 100,
    showBloodBar = true,
    bloodBarHighColor = Color3.fromRGB(170, 0, 0),
    bloodBarWidth = 100,
    showCooldowns = true,
    cooldownColor = Color3.fromRGB(255, 220, 90),
    showSubCooldown = true,
    subCooldownColor = Color3.fromRGB(200, 200, 120),
    showCurrentSkill = true,
    currentSkillColor = Color3.fromRGB(255, 160, 60),
    showCombatTimer = true,
    combatTimerColor = Color3.fromRGB(255, 90, 90),
    showActivatedMode = true,
    showFreshie = true,
    freshieColor = Color3.fromRGB(255, 255, 120),
    awakenedColor = Color3.fromRGB(120, 90, 255),
    barRenderDistance = 500,
    method = "New",
    _whitelistCache = {},
}
ESP._0x22ce = {
    enabled = true,
    maxDistance = 2000,
    showName = true,
    showHealth = true,
    showHealthBar = true,
    showDistance = true,
    showHighlight = true,
    showTracers = true,
    showBoxes = true,
    showLovePoints = true,
    textSize = 14,
    boxThickness = 1,
    tracerThickness = 1,
    tracerOrigin = "Bottom",
    tracerColor = Color3.fromRGB(255, 255, 255),
}
ESP._0x7522 = {
    enabled = true,
    maxDistance = 2000,
}
ESP._0x01f1 = {}
ESP._0x6c71 = {}
ESP._0xf5b2 = {}
ESP._0x8fc8 = {}

function ESP._0xb962(pl)
    if pl == nil or pl.Team == nil or LocalPlayer.Team == nil then
        return false
    end
    return pl.Team == LocalPlayer.Team
end

function ESP._0x76e7(pl)
    local stats = pl:FindFirstChild("leaderstats")
    if stats == nil then
        return ""
    end
    local clan = stats:FindFirstChild("Clan")
    if clan == nil then
        return ""
    end
    return tostring(clan.Value)
end

function ESP._0x9a9c(pl)
    local stats = pl:FindFirstChild("leaderstats")
    if stats == nil then
        return ""
    end
    local skill = stats:FindFirstChild("CurrentSkill")
    if skill == nil then
        return ""
    end
    return tostring(skill.Value)
end

function ESP._0xa8e6(pl)
    local stats = pl:FindFirstChild("leaderstats")
    if stats == nil then
        return ""
    end
    local mode = stats:FindFirstChild("ActivatedMode")
    if mode == nil then
        return ""
    end
    return tostring(mode.Value)
end

function ESP._0x37f6(pl)
    local stats = pl:FindFirstChild("leaderstats")
    if stats == nil then
        return ""
    end
    local clan = stats:FindFirstChild("Clan")
    if clan == nil then
        return ""
    end
    return "[" .. tostring(clan.Value) .. "]"
end

function ESP._0xfede(kind, props)
    local d = Drawing.new(kind)
    for k, v in pairs(props) do
        d[k] = v
    end
    d.Visible = false
    return d
end

local arrowPool = {}

function ESP._0x41b2(pl)
    local rec = ESP._0x01f1[pl]
    if rec ~= nil then
        rec.Visible = false
    end
end

function ESP._0x8703(pl)
    local rec = ESP._0x01f1[pl]
    if rec ~= nil then
        rec.Visible = false
    end
end

function ESP._0x266d(pl)
    ESP._0x8703(pl)
end

function ESP._0x6c71(pl)
    ESP._0x8703(pl)
end

function ESP._0xOofHideFrom(slot)
    ESP._0x0fac = 0
end

function ESP._0xOofArrow(idx)
    if arrowPool[idx] == nil then
        arrowPool[idx] = Drawing.new("Triangle")
    end
    return arrowPool[idx]
end

function ESP._0x955d()
    for idx, d in pairs(arrowPool) do
        if type(d) == "table" and d.Remove ~= nil then
            d.Remove(d)
        end
        arrowPool[idx] = nil
    end
end

ESP._0x4862 = {}

function ESP._0x4f97(pl)
    local rec = ESP._0x4862[pl]
    if rec == nil then
        rec = { Visible = false }
        ESP._0x4862[pl] = rec
    end
    return rec
end

function ESP._0xESPV2Create(pl)
    return ESP._0x4f97(pl)
end

function ESP._0xGetSettings()
    return ESP._0x7676
end

function ESP._0xHealthColor(frac)
    frac = frac or 1
    if frac > 0.5 then
        return ESP._0x7676.healthBarHighColor
    end
    return ESP._0x7676.bloodBarHighColor
end

function ESP._0xRamp(t)
    return Color3.fromHSV((t or 0) % 1, 1, 1)
end

function ESP._0xGetCombatTimer(pl)
    return 0
end

function ESP._0xESPCDText(pl, slot)
    return ""
end

function ESP._0xTracerOrigin()
    return ESP._0x7676.tracerOrigin
end

function ESP._0xMobSize(pl)
    return 1
end

function ESP._0xGetCurrentSkill(pl)
    return ESP._0x9a9c(pl)
end

local p14, p15, p21, p43, p112
p14 = function(n,Q,Q,Q,Q)
    return function(Q,Q,G)
        local G=Q[1];
        return function()
            local Q=G._0x7676.enabled;
            if if Q then not G._0x7676.showOofArrows else not Q then
                G._0xOofHideFrom(1);
                return;
            end;
            Q=G._0x396d.Character;
            if if Q then not Q:FindFirstChild("HumanoidRootPart")else not Q then
                G._0xOofHideFrom(1);
                return;
            end;
            local x,K,Z,_=Q.HumanoidRootPart.Position,Vector2.new(G._0x2f65.ViewportSize.X/2,G._0x2f65.ViewportSize.Y/2),G._0x7676.oofArrowsOffset,G._0x7676.oofArrowsSize;
            G._0x0fac=(G._0x0fac+0.01)%1;
            local S,I=ipairs,0;
            for O,k in S(G._0x71bb:GetPlayers())do
                if k==G._0x396d then
                    continue;
                end;
                Q=k.Character;
                if not Q then
                    continue;
                end;
                local n,S=Q:FindFirstChild("HumanoidRootPart"),Q:FindFirstChild("Humanoid");
                if n then
                    if S then
                        if S.Health<=0 then
                            continue;
                        end;
                    else
                        continue;
                    end;
                else
                    continue;
                end;
                S=(n.Position-x).Magnitude;
                if S>G._0x7676.maxDistance then
                    continue;
                end;
                S=nil;
                if G._0x7676.oofArrowsRainbow then
                    O=(G._0x0fac+I*0.15)%1;
                    S=Color3.fromHSV(O,1,1);
                else
                    S=if G._0x7676.showTeam then if G._0xb962(k)then G._0x7676.teamColor else G._0x7676.oofArrowsColor else G._0x7676.oofArrowsColor;
                end;
                I+=1;
                O=G._0x2f65:WorldToViewportPoint(n.Position);
                k=Vector2.new(O.X,O.Y)-K;
                n=(if O.Z<0 then-k else k).Unit;
                local Q,x,L=K+n*Z,math.atan2(n.Y,n.X),G._0xOofArrow(I);
                L.Visible=true;
                L.Color=S;
                k,O=Vector2.new(math.cos(x),math.sin(x))*_,Vector2.new(-math.sin(x),math.cos(x))*(_*0.5);
                L.PointA=Q+k;
                L.PointB=Q-k*0.5+O;
                L.PointC=Q-k*0.5-O;
            end;
            G._0xOofHideFrom(I+1);
        end;
    end;
end
p15 = function(n,n,n,n,n,n)
    return function(n,n,Q,Q)
        local Q=n[1];
        return function()
            if not(Q._0x7522.enabled)then
                return;
            end;
            local n=Q._0x396d.Character;
            if not(n)then
                return;
            end;
            local G=n:FindFirstChild("HumanoidRootPart");
            if not(G)then
                return;
            end;
            Q._0x955d();
            local x,K=pairs,Q._0x4862;
            for Z,_ in x(K)do
                if Z then
                    if not(Z.Parent)then
                        Q._0x8703(Z);
                        continue;
                    end;
                else
                    Q._0x8703(Z);
                    continue;
                end;
                if not(_)then
                    continue;
                end;
                n=Z.Position;
                local x=(n-G.Position).Magnitude;
                if x>Q._0x7522.maxDistance then
                    for G,G in pairs(_)do
                        if G and type(G)=="userdata"then
                            pcall(function()
                                G.Visible=false;
                            end);
                        end;
                    end;
                    continue;
                end;
                local G,K=Q._0x2f65:WorldToViewportPoint(n+Vector3.new(0,2,0));
                if not(K)then
                    for S,S in pairs(_)do
                        if S and type(S)=="userdata"then
                            pcall(function()
                                S.Visible=false;
                            end);
                        end;
                    end;
                    continue;
                end;
                local S,L,I,O=0,Z.Name,Q._0x4f97(n);
                K=if Q._0x7522.showName then L else"";
                K=if Q._0x7522.showDistance then if K~=""then K.." | "..string.format("%.0f studs",x)else string.format("%.0f studs",x)else K;
                if K~=""and _.NameTag then
                    _.NameTag.Visible=true;
                    _.NameTag.Position=Vector2.new(G.X,G.Y+S);
                    _.NameTag.Text=K;
                    _.NameTag.Color=Q._0x7522.itemColor;
                    _.NameTag.Size=Q._0x7522.textSize;
                    S=16;
                else
                    if _.NameTag then
                        _.NameTag.Visible=false;
                    end;
                end;
                L=if Q._0x7522.showNearestPlayer then if I then I.Name else""else"";
                L=if Q._0x7522.showNearestPlayerDistance then if I then if L~=""then L.." | "..string.format("%.0f studs",O)else string.format("%.0f studs",O)else L else L;
                if L~=""then
                    if _.NearestPlayerTag then
                        _.NearestPlayerTag.Visible=true;
                        _.NearestPlayerTag.Position=Vector2.new(G.X,G.Y+S);
                        _.NearestPlayerTag.Text=L;
                        _.NearestPlayerTag.Color=Q._0x7522.playerColor;
                        _.NearestPlayerTag.Size=Q._0x7522.textSize-2;elseif _.NearestPlayerTag then
                        _.NearestPlayerTag.Visible=false;
                    end;elseif _.NearestPlayerTag then
                    _.NearestPlayerTag.Visible=false;
                end;
            end;
        end;
    end;
end
p21 = function(n,Q,Q,Q,Q,Q)
    return function(Q,Q)
        local G=Q[1];
        return function()
            if G._0x7676.enabled then
                if G._0x7676.method~="V2"then
                    return;
                end;
            else
                return;
            end;
            local Q=G._0x7676.textSize or 16;local x=ipairs;
            for Z,_ in x(G._0x71bb:GetPlayers())do
                if _==G._0x396d then
                    continue;
                end;
                local n=_.Character;
                if not n then
                    if G._0xESPV2[_]then
                        pcall(function()
                            G._0xESPV2[_]:Destroy();
                        end);
                        G._0xESPV2[_]=nil;
                    end;
                    G._0xV2Highlights=G._0xV2Highlights or{};
                    if G._0xV2Highlights[_]then
                        pcall(function()
                            G._0xV2Highlights[_]:Destroy();
                        end);
                        G._0xV2Highlights[_]=nil;
                    end;
                    G._0xV2Boxes=G._0xV2Boxes or{};
                    if G._0xV2Boxes[_]then
                        if G._0xV2Boxes[_].Box then
                            pcall(function()
                                G._0xV2Boxes[_].Box:Remove();
                            end);
                        end;
                        G._0xV2Boxes[_]=nil;
                    end;
                    continue;
                end;
                local x,K,S=n:FindFirstChild("UpperTorso")or n:FindFirstChild("Torso")or n:FindFirstChild("HumanoidRootPart"),n:FindFirstChild("Humanoid"),n:FindFirstChild("HumanoidRootPart");
                if(if x then not K else not x)or K.Health<=0 or not S then
                    if G._0xESPV2[_]then
                        pcall(function()
                            G._0xESPV2[_]:Destroy();
                        end);
                        G._0xESPV2[_]=nil;
                    end;
                    G._0xV2Highlights=G._0xV2Highlights or{};
                    if G._0xV2Highlights[_]then
                        pcall(function()
                            G._0xV2Highlights[_]:Destroy();
                        end);
                        G._0xV2Highlights[_]=nil;
                    end;
                    G._0xV2Boxes=G._0xV2Boxes or{};
                    if G._0xV2Boxes[_]then
                        if G._0xV2Boxes[_].Box then
                            pcall(function()
                                G._0xV2Boxes[_].Box:Remove();
                            end);
                        end;
                        G._0xV2Boxes[_]=nil;
                    end;
                    continue;
                end;
                Z=G._0x396d.Character;
                local L=if Z then if Z:FindFirstChild("HumanoidRootPart")then(S.Position-Z.HumanoidRootPart.Position).Magnitude else 0 else 0;
                if L>G._0x7676.maxDistance then
                    if G._0xESPV2[_]then
                        pcall(function()
                            G._0xESPV2[_]:Destroy();
                        end);
                        G._0xESPV2[_]=nil;
                    end;
                    G._0xV2Highlights=G._0xV2Highlights or{};
                    if G._0xV2Highlights[_]then
                        pcall(function()
                            G._0xV2Highlights[_]:Destroy();
                        end);
                        G._0xV2Highlights[_]=nil;
                    end;
                    G._0xV2Boxes=G._0xV2Boxes or{};
                    if G._0xV2Boxes[_]then
                        if G._0xV2Boxes[_].Box then
                            pcall(function()
                                G._0xV2Boxes[_].Box:Remove();
                            end);
                        end;
                        G._0xV2Boxes[_]=nil;
                    end;
                    continue;
                end;
                if not(G._0xESPV2[_])then
                    G._0xESPV2Create(_);
                    pcall(function()
                        local I=n:FindFirstChildOfClass("Humanoid");
                        if I then
                            if not(G._0xOriginalDisplayNames[_.Name])then
                                G._0xOriginalDisplayNames[_.Name]=I.DisplayName;
                                I.DisplayName=".";
                            end;
                        end;
                    end);
                end;
                Z=G._0xESPV2[_];
                if Z then
                    if not(Z.Parent)then
                        G._0xESPV2[_]=nil;
                        continue;
                    end;
                else
                    G._0xESPV2[_]=nil;
                    continue;
                end;
                Z.Adornee=x;
                Z.MaxDistance=G._0x7676.maxDistance;
                x=Z:FindFirstChild("Main");
                if not x then
                    continue;
                end;
                Z=G._0x7676._whitelistCache[string.lower(_.Name)]or false;
                Z=G._0xb962(_)or Z;
                G._0xV2Highlights=G._0xV2Highlights or{};
                if G._0x7676.showHighlight then
                    if not(G._0xV2Highlights[_])then
                        local I=Instance.new("Highlight");
                        I.Name="ESPV2Highlight";
                        I.Adornee=n;
                        I.FillTransparency=0.5;
                        I.OutlineTransparency=0;
                        I.Parent=game:GetService("CoreGui");
                        G._0xV2Highlights[_]=I;
                    end;
                    local I=G._0xV2Highlights[_];
                    if I then
                        I.Adornee=n;
                        I.FillTransparency=G._0x7676.highlightTransparency;
                        I.FillColor=Z and G._0x7676.teamColor or G._0x7676.highlightColor;
                        I.OutlineColor=G._0x7676.highlightOutlineColor;
                    end;elseif G._0xV2Highlights[_]then
                    pcall(function()
                        G._0xV2Highlights[_]:Destroy();
                    end);
                    G._0xV2Highlights[_]=nil;
                end;
                G._0xV2Boxes=G._0xV2Boxes or{};
                if G._0x7676.showBoxes then
                    local I,O=G._0x2f65:WorldToViewportPoint(S.Position);
                    if O then
                        local O,k=G._0x2f65:WorldToViewportPoint((S.CFrame*CFrame.new(0,3,0)).Position),G._0x2f65:WorldToViewportPoint((S.CFrame*CFrame.new(0,-3,0)).Position);
                        local b=math.abs(O.Y-k.Y);
                        k=b/2;
                        local z,r=Vector2.new(I.X-k/2,O.Y),Vector2.new(k,b);
                        if not(G._0xV2Boxes[_])then
                            b,O=G._0xV2Boxes,{};
                            O.Box,b[_]=G._0xfede("Square",{Thickness=1,Filled=false,Color=Color3.new(1,1,1),Visible=false}),O;
                        end;
                        k,O=G._0xV2Boxes[_],G._0x7676.boxColor;
                        k.Box.Visible=true;
                        k.Box.Position=z;
                        k.Box.Size=r;
                        k.Box.Thickness=G._0x7676.boxThickness;
                        k.Box.Color=O;elseif G._0xV2Boxes[_]then
                        G._0xV2Boxes[_].Box.Visible=false;
                    end;elseif G._0xV2Boxes[_]then
                    G._0xV2Boxes[_].Box.Visible=false;
                end;
                local I,O,k,b,z=0,Q+2,Q-2,x:FindFirstChild("FreshieLabel"),false;
                if G._0x7676.showFreshie then
                    S=n:FindFirstChild("Traits");
                    z=if S then if#S:GetChildren()<3 then true else z else z;
                else
                end;
                if b then
                    if z then
                        b.Visible=true;
                        b.Text="\240\159\140\177";
                        b.Position=UDim2.new(0,0,0,I);
                        I=18;
                    else
                        b.Visible=false;
                    end;
                else
                end;
                b=x:FindFirstChild("NameLabel");
                if b then
                    if G._0x7676.showName then
                        b.Visible=true;
                        b.Position=UDim2.new(0,0,0,I);
                        b.TextColor3=Z and G._0x7676.teamColor or G._0x7676.nameColor;
                        b.TextSize=Q;
                        S=_.Name;
                        if G._0x7676.showClan then
                            local n=G._0x37f6(_);
                            S=if n then S.." | "..n else S;
                        else
                        end;
                        b.Text=S;
                        I+=O;
                    else
                        b.Visible=false;
                    end;
                else
                end;
                S=x:FindFirstChild("BarsFrame");
                if S then
                    b,O=L<=G._0x7676.barRenderDistance,S:FindFirstChild("HealthBg");
                    if O then
                        Z=G._0x7676.showHealthBar and b;
                        O.Visible=Z;
                        if Z then
                            local n=O:FindFirstChild("HealthBar");
                            if n then
                                local z=K.Health/K.MaxHealth;
                                n.Size=UDim2.new(math.clamp(z,0,1),0,1,0);
                                n.BackgroundColor3=G._0xRamp(G._0x7676.healthBarHighColor,z);
                            end;
                            n=O:FindFirstChild("HealthText");
                            if n then
                                n.Text=string.format("%d/%d",math.floor(K.Health),math.floor(K.MaxHealth));
                            end;
                        end;
                    end;
                    local n=S:FindFirstChild("ChakraBg");
                    if n then
                        local z=G._0x7676.showChakraBar and b;
                        n.Visible=z;
                        if z then
                            local z=n:FindFirstChild("ChakraBar");
                            if z then
                                local r=G._0x76e7(_);
                                z.Size=UDim2.new(math.clamp(r,0,1),0,1,0);
                                z.BackgroundColor3=G._0x7676.chakraBarColor;
                            end;
                            z=n:FindFirstChild("ChakraText");
                            if z then
                                local r,r,E=G._0x76e7(_);
                                z.Text=string.format("%d/%d",r or 0,E or 100);
                            end;
                        end;
                    end;
                    local z=S:FindFirstChild("BloodBg");
                    if z then
                        local r=G._0x7676.showBloodBar and b;
                        z.Visible=r;
                        if r then
                            local r=z:FindFirstChild("BloodBar");
                            if r then
                                local E=G._0x9a9c(_);
                                r.Size=UDim2.new(math.clamp(E,0,1),0,1,0);
                                r.BackgroundColor3=G._0xRamp(G._0x7676.bloodBarHighColor,E);
                            end;
                        end;
                    end;
                    S.Position=UDim2.new(0.5,-65,0,I);
                    I=if O and O.Visible or n and n.Visible then I+24 else if z then if z.Visible then I+24 else I else I;
                else
                end;
                Z=x:FindFirstChild("InfoLabel");
                if Z then
                    O={};
                    if G._0x7676.showDistance then
                        table.insert(O,string.format("%d studs",math.floor(L)));
                    end;
                    if G._0x7676.showHealth then
                        table.insert(O,string.format("%d/%d HP",math.floor(K.Health),math.floor(K.MaxHealth)));
                    end;
                    if G._0x7676.showCurrentSkill then
                        b=G._0xGetCurrentSkill and G._0xGetCurrentSkill(_);
                        if b then
                            if b~=""then
                                table.insert(O,b);
                            end;
                        end;
                    end;
                    if#O>0 then
                        Z.Visible=true;
                        Z.Text=table.concat(O," | ");
                        Z.TextSize=Q-2;
                        Z.TextColor3=G._0x7676.distanceColor;
                        Z.Position=UDim2.new(0,0,0,I);
                        I+=k;
                    else
                        Z.Visible=false;
                    end;
                else
                end;
                b=x:FindFirstChild("StatusLabel");
                if b then
                    O={};
                    if G._0x7676.showActivatedMode then
                        S=G._0xa8e6(_);
                        if S then
                            table.insert(O,S);
                        end;
                    end;
                    if#O>0 then
                        b.Visible=true;
                        b.Text=table.concat(O," | ");
                        b.TextSize=Q-4;
                        b.TextColor3=G._0x7676.awakenedColor;
                        b.Position=UDim2.new(0,0,0,I);
                        I+=k;
                    else
                        b.Visible=false;
                    end;
                else
                end;
                O=x:FindFirstChild("ExtraLabel");
                if O then
                    S={};
                    if G._0x7676.showCombatTimer then
                        K=G._0xGetCombatTimer(_);
                        if K then
                            if K>0 then
                                table.insert(S,string.format("Combat: %ds",math.floor(K)));
                            end;
                        end;
                    end;
                    if G._0x7676.showSubCooldown then
                        if not(G._0xSubConnections[_.Name])then
                            pcall(function()
                                local n=G._0xGetSettings();
                                if n then
                                    local K=n:FindFirstChild(_.Name);
                                    if K then
                                        local n=K:FindFirstChild("SubCooldown");
                                        if n then
                                            G._0xSubConnections[_.Name]=n.Changed:Connect(function()
                                                G._0xSubTimers[_.Name]=tick()+8;
                                            end);
                                        end;
                                    end;
                                end;
                            end);
                        end;
                        b=G._0xSubTimers and G._0xSubTimers[_.Name];
                        if b then
                            Z=b-tick();
                            if Z>0 then
                                table.insert(S,string.format("Sub: %ds",math.ceil(Z)));
                            else
                                G._0xSubTimers[_.Name]=nil;
                            end;
                        end;
                    end;
                    if#S>0 then
                        O.Visible=true;
                        O.Text=table.concat(S," | ");
                        O.TextSize=Q-4;
                        O.TextColor3=G._0x7676.combatTimerColor;
                        O.Position=UDim2.new(0,0,0,I);
                        I+=k;
                    else
                        O.Visible=false;
                    end;
                else
                end;
                S=x:FindFirstChild("CooldownLabel");
                if S then
                    Z=G._0x7676.showCooldowns and G._0xESPCDText(_.Name)or nil;
                    if Z then
                        S.Visible=true;
                        S.Text=Z;
                        S.TextSize=Q-4;
                        S.TextColor3=G._0x7676.cooldownColor;
                        S.Position=UDim2.new(0,0,0,I);
                        I+=k;
                    else
                        S.Visible=false;
                    end;
                end;
            end;
        end;
    end;
end
p43 = function(n,Q,Q,Q,Q)
    return function(Q,Q,G,G,G)
        local G=Q[1];
        local x=Q[2];
        return function()
            if not(G._0x7676.enabled)then
                return;
            end;
            x[5][x[4]]=nil;
            local Q=G._0x396d.Character;
            local x=Q and(Q:FindFirstChild("HumanoidRootPart"));local K=ipairs;
            for _,S in K(G._0x71bb:GetPlayers())do
                if S==G._0x396d then
                    continue;
                end;
                _=S.Character;
                if not _ then
                    if G._0x01f1[S]then
                        G._0x41b2(S);
                    end;
                    continue;
                end;
                local n,K,Z=_:FindFirstChild("HumanoidRootPart"),_:FindFirstChild("Head"),_:FindFirstChild("Humanoid");
                if(if n then not K else not n)or not Z or Z.Health<=0 then
                    if G._0x01f1[S]then
                        G._0x41b2(S);
                    end;
                    continue;
                end;
                if not(G._0x01f1[S])then
                    G._0x266d(S);
                end;
                Q=G._0x01f1[S];
                if not Q then
                    continue;
                end;
                local L,I=G._0x2f65:WorldToViewportPoint(K.Position);
                K=G._0x2f65:WorldToViewportPoint(n.Position);
                if(if I then L.Z<0 else not I)or K.Z<0 then
                    for O,k in pairs(Q)do
                        if O=="Highlight"then
                            if k then
                                k.Enabled=false;
                            end;elseif k then
                            if type(k)=="userdata"then
                                if k.Visible~=nil then
                                    k.Visible=false;
                                end;
                            end;
                        end;
                    end;
                    continue;
                end;
                I=if x then(n.Position-x.Position).Magnitude else 0;
                if I>G._0x7676.maxDistance then
                    for x,O in pairs(Q)do
                        if x=="Highlight"then
                            if O then
                                O.Enabled=false;
                            end;elseif O then
                            if type(O)=="userdata"then
                                if O.Visible~=nil then
                                    O.Visible=false;
                                end;
                            end;
                        end;
                    end;
                    continue;
                end;
                local x=G._0x7676._whitelistCache[string.lower(S.Name)]or false;
                x=G._0xb962(S)or x;
                local O,k=x and G._0x7676.teamColor or G._0x7676.nameColor,_:FindFirstChild("Traits");
                local x,b=if k then if#k:GetChildren()<3 then true else false else false,if G._0x7676.showActivatedMode then G._0xa8e6(S)else nil;
                if Q.ReputationTag then
                    Q.ReputationTag.Visible=false;
                end;
                local z,r,E,y=G._0x7676.espSpacing,G._0x7676.textSize or 18,if G._0x7676.showClan then G._0x37f6(S)else nil;
                if G._0x7676.showCombatTimer then
                    y=G._0xGetCombatTimer(S);
                    y=y and(if y<=0 then nil else y);
                else
                end;
                local B;
                if G._0x7676.showCurrentSkill then
                    pcall(function()
                        local D=S.Character:FindFirstChild("FakeHead");
                        if D then
                            local d=D:FindFirstChild("skillGUI");
                            if d then
                                local D=d:FindFirstChild("skillName");
                                if D then
                                    if D.Text then
                                        if D.Text~=""then
                                            B=D.Text;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end);
                end;
                if G._0x7676.showSubCooldown then
                    if not(G._0xSubConnections[S.Name])then
                        pcall(function()
                            local D=G._0xGetSettings();
                            if D then
                                local d=D:FindFirstChild(S.Name);
                                if d then
                                    local D=d:FindFirstChild("SubCooldown");
                                    if D then
                                        G._0xSubConnections[S.Name]=D.Changed:Connect(function()
                                            G._0xSubTimers[S.Name]=tick()+8;
                                        end);
                                    end;
                                end;
                            end;
                        end);
                    end;
                end;
                k=nil;
                if G._0x7676.showSubCooldown then
                    if G._0xSubTimers[S.Name]then
                        local D=G._0xSubTimers[S.Name]-tick();
                        if D>0 then
                            k=string.format("Sub: %.1f",D);
                        else
                            G._0xSubTimers[S.Name]=nil;
                        end;
                    else
                    end;
                else
                end;
                local D,d={},if G._0x7676.showCooldowns then G._0xESPCDText(S.Name)else nil;
                if G._0x7676.showCooldowns and Q.CooldownTag then
                    if d then
                        table.insert(D,{key="CooldownTag",tag=Q.CooldownTag,text=d,color=G._0x7676.cooldownColor,size=r-4});elseif Q.CooldownTag then
                        Q.CooldownTag.Visible=false;
                    end;elseif Q.CooldownTag then
                    Q.CooldownTag.Visible=false;
                end;
                if G._0x7676.showSubCooldown and Q.SubCooldownTag then
                    if k then
                        table.insert(D,{key="SubCooldownTag",tag=Q.SubCooldownTag,text=k,color=G._0x7676.subCooldownColor,size=r-4});elseif Q.SubCooldownTag then
                        Q.SubCooldownTag.Visible=false;
                    end;elseif Q.SubCooldownTag then
                    Q.SubCooldownTag.Visible=false;
                end;
                if G._0x7676.showCurrentSkill and Q.CurrentSkillTag then
                    if B then
                        table.insert(D,{key="CurrentSkillTag",tag=Q.CurrentSkillTag,text=B,color=G._0x7676.currentSkillColor,size=r-4});elseif Q.CurrentSkillTag then
                        Q.CurrentSkillTag.Visible=false;
                    end;elseif Q.CurrentSkillTag then
                    Q.CurrentSkillTag.Visible=false;
                end;
                if G._0x7676.showCombatTimer and Q.CombatTimerTag and y then
                    table.insert(D,{key="CombatTimerTag",tag=Q.CombatTimerTag,text=string.format("Combat %ds",math.floor(y)),color=G._0x7676.combatTimerColor,size=r-2});elseif Q.CombatTimerTag then
                    Q.CombatTimerTag.Visible=false;
                end;
                if G._0x7676.showActivatedMode and Q.ActivatedModeTag and b then
                    table.insert(D,{key="ActivatedModeTag",tag=Q.ActivatedModeTag,text=tostring(b),color=G._0x7676.awakenedColor,size=r-4});elseif Q.ActivatedModeTag then
                    Q.ActivatedModeTag.Visible=false;
                end;
                x=G._0x7676.showFreshie and Q.FreshieTag and x;
                if x then
                    table.insert(D,{key="FreshieTag",tag=Q.FreshieTag,text="Freshie",color=G._0x7676.freshieColor,size=r-4});elseif Q.FreshieTag then
                    Q.FreshieTag.Visible=false;
                end;
                if G._0x7676.showClan and Q.ClanTag and E and not G._0x7676.showName then
                    table.insert(D,{key="ClanTag",tag=Q.ClanTag,text="["..E.."]",color=G._0x7676.clanColor,size=r-2});elseif Q.ClanTag then
                    Q.ClanTag.Visible=false;
                end;
                if G._0x7676.showName and Q.NameTag then
                    k=S.Name;
                    k=if E then if G._0x7676.showClan then k.." ["..E.."]"else k else k;
                    table.insert(D,{key="NameTag",tag=Q.NameTag,text=k,color=O,size=r});elseif Q.NameTag then
                    Q.NameTag.Visible=false;
                end;
                if G._0x7676.showDistance and Q.DistanceTag then
                    table.insert(D,{key="DistanceTag",tag=Q.DistanceTag,text=string.format("%d studs",math.floor(I)),color=G._0x7676.distanceColor,size=r-1});elseif Q.DistanceTag then
                    Q.DistanceTag.Visible=false;
                end;
                if G._0x7676.showHealth and Q.HealthTag then
                    O=Z.Health/Z.MaxHealth;
                    table.insert(D,{key="HealthTag",tag=Q.HealthTag,text=string.format("%d/%d HP",math.floor(Z.Health),math.floor(Z.MaxHealth)),color=G._0xHealthColor(O),size=r-1});elseif Q.HealthTag then
                    Q.HealthTag.Visible=false;
                end;
                if G._0x7676.useCustomSpacing then
                    for x=1,#D,1 do
                        O=D[x];
                        k=z[O.key];
                        x,r=k and k.x or 0,k and k.y or 0;
                        O.tag.Visible=true;
                        O.tag.Position=Vector2.new(L.X+x,L.Y+r);
                        O.tag.Text=O.text;
                        O.tag.Color=O.color;
                        O.tag.Size=O.size;
                    end;
                else
                    local x,b=_0xEspBounds(n);
                    local E,y=math.abs(x.Y-b.Y),x.Y;
                    b=y+E+2;
                    for E=1,#D,1 do
                        x=D[E];
                        E=z[x.key]and z[x.key].x or 0;
                        x.tag.Visible=true;
                        x.tag.Text=x.text;
                        x.tag.Color=x.color;
                        x.tag.Size=x.size;
                        if x.key=="NameTag"then
                            x.tag.Position=Vector2.new(K.X+E,y-2-x.size);
                        else
                            x.tag.Position=Vector2.new(K.X+E,b);
                            b+=x.size;
                        end;
                    end;
                end;
                k=I<=G._0x7676.barRenderDistance;
                D,I,r=k and G._0x7676.showHealthBar and Q.HealthBarOutline and Q.HealthBarFill,k and G._0x7676.showChakraBar and Q.ChakraBar and Q.ChakraBarOutline,k and G._0x7676.showBloodBar and Q.BloodBar and Q.BloodBarOutline;
                if D or I or r then
                    O,L=_0xEspBounds(n);
                    z=math.abs(O.Y-L.Y);
                    local x=z;
                    local L=O.Y;
                    k=z*0.55;
                    local b=K.X-k/2-4;
                    local function E(y,B,d,f,g)
                        local p=b-d;
                        y.Visible=true;
                        y.Size=Vector2.new(d+2,x+2);
                        y.Position=Vector2.new(p-1,L-1);
                        y.Color=Color3.fromRGB(0,0,0);
                        y=math.max(1,x*math.clamp(f,0,1));
                        B.Visible=true;
                        B.Size=Vector2.new(d,y);
                        B.Position=Vector2.new(p,L+(x-y));
                        B.Color=g;
                        b=p-3;
                    end;
                    if D then
                        local x=Z.Health/Z.MaxHealth;
                        E(Q.HealthBarOutline,Q.HealthBarFill,G._0x7676.healthBarWidth,x,G._0xHealthColor(x));
                    else
                        if Q.HealthBarOutline then
                            Q.HealthBarOutline.Visible=false;
                        end;
                        if Q.HealthBarFill then
                            Q.HealthBarFill.Visible=false;
                        end;
                    end;
                    if I then
                        local x=G._0x76e7(S);
                        E(Q.ChakraBarOutline,Q.ChakraBar,G._0x7676.chakraBarWidth,x,G._0x7676.chakraBarColor);
                    else
                        if Q.ChakraBar then
                            Q.ChakraBar.Visible=false;
                        end;
                        if Q.ChakraBarOutline then
                            Q.ChakraBarOutline.Visible=false;
                        end;
                    end;
                    if r then
                        local x=G._0x9a9c(S);
                        E(Q.BloodBarOutline,Q.BloodBar,G._0x7676.bloodBarWidth,x,G._0x7676.bloodBarHighColor);
                    else
                        if Q.BloodBar then
                            Q.BloodBar.Visible=false;
                        end;
                        if Q.BloodBarOutline then
                            Q.BloodBarOutline.Visible=false;
                        end;
                    end;
                else
                    if Q.HealthBarOutline then
                        Q.HealthBarOutline.Visible=false;
                    end;
                    if Q.HealthBarFill then
                        Q.HealthBarFill.Visible=false;
                    end;
                    if Q.ChakraBar then
                        Q.ChakraBar.Visible=false;
                    end;
                    if Q.ChakraBarOutline then
                        Q.ChakraBarOutline.Visible=false;
                    end;
                    if Q.BloodBar then
                        Q.BloodBar.Visible=false;
                    end;
                    if Q.BloodBarOutline then
                        Q.BloodBarOutline.Visible=false;
                    end;
                end;
                if G._0x7676.showBoxes and Q.Box and Q.BoxOutline then
                    O,D=_0xEspBounds(n);
                    I=math.abs(O.Y-D.Y);
                    z=I*0.55;
                    r,k=Vector2.new(K.X-z/2,O.Y),Vector2.new(z,I);
                    Q.BoxOutline.Visible=true;
                    Q.BoxOutline.Position=r;
                    Q.BoxOutline.Size=k;
                    Q.BoxOutline.Color=Color3.new(0,0,0);
                    Q.BoxOutline.Thickness=G._0x7676.boxThickness+2;
                    Q.Box.Visible=true;
                    Q.Box.Position=r;
                    Q.Box.Size=k;
                    Q.Box.Thickness=G._0x7676.boxThickness;
                    Q.Box.Color=G._0x7676.boxColor;elseif Q.Box then
                    if Q.BoxOutline then
                        Q.Box.Visible=false;
                        Q.BoxOutline.Visible=false;
                    end;
                end;
                if G._0x7676.showTracers and Q.Tracer then
                    Q.Tracer.Visible=true;
                    Q.Tracer.From=G._0xTracerOrigin(G._0x7676.tracerOrigin);
                    Q.Tracer.To=Vector2.new(K.X,K.Y);
                    Q.Tracer.Thickness=G._0x7676.tracerThickness;
                    Q.Tracer.Color=G._0x7676.tracerColor;elseif Q.Tracer then
                    Q.Tracer.Visible=false;
                end;
                if G._0x7676.showHighlight then
                    if not(Q.Highlight)then
                        Q.Highlight=Instance.new("Highlight");
                        Q.Highlight.Parent=_;
                        Q.Highlight.OutlineTransparency=0;
                    end;
                    Q.Highlight.Enabled=true;
                    Q.Highlight.FillTransparency=G._0x7676.highlightTransparency;
                    Q.Highlight.OutlineColor=G._0x7676.highlightOutlineColor;
                    Q.Highlight.FillColor=G._0xb962(S)and G._0x7676.teamColor or G._0x7676.highlightColor;elseif Q.Highlight then
                    Q.Highlight:Destroy();
                    Q.Highlight=nil;
                end;
            end;
        end;
    end;
end
p112 = function(n,n,n,n,n,n)
    return function(n,n,Q)
        local Q=n[1];
        return function()
            if not(Q._0x22ce.enabled)then
                return;
            end;
            local n=Q._0x396d.Character;
            if not(n)then
                return;
            end;
            local G=n:FindFirstChild("HumanoidRootPart");
            if not(G)then
                return;
            end;
            local x,K=pairs,Q._0x8fc8;
            for Z,_ in x(K)do
                local S,L=Z:FindFirstChild("HumanoidRootPart")or Z:FindFirstChild("Torso"),Z:FindFirstChildOfClass("Humanoid");
                if(if S then not L else not S)or L.Health<=0 then
                    for I,I in pairs(_)do
                        if I and type(I)=="userdata"then
                            pcall(function()
                                I.Visible=false;
                            end);
                        end;
                    end;
                    continue;
                end;
                n=(S.Position-G.Position).Magnitude;
                if n>Q._0x22ce.maxDistance then
                    for I,I in pairs(_)do
                        if I and type(I)=="userdata"then
                            pcall(function()
                                I.Visible=false;
                            end);
                        end;
                    end;
                    continue;
                end;
                local I,O=Q._0x2f65:WorldToViewportPoint(S.Position);
                if not(O)then
                    for k,k in pairs(_)do
                        if k and type(k)=="userdata"then
                            pcall(function()
                                k.Visible=false;
                            end);
                        end;
                    end;
                    continue;
                end;
                O=Q._0xMobSize(Z);
                local k,b=O.Y/2,math.max(O.X,O.Z)/2;
                local z,r,E=Q._0x2f65:WorldToViewportPoint(S.Position+Vector3.new(0,k,0)),Q._0x2f65:WorldToViewportPoint(S.Position-Vector3.new(0,k,0)),Q._0x2f65:WorldToViewportPoint(S.Position+Vector3.new(b,0,0));
                S=math.abs(z.Y-r.Y);
                k=math.max(S*0.55,math.abs(E.X-I.X)*2);
                O,E,b=Vector2.new(I.X-k/2,z.Y),Vector2.new(k,S),L.Health/math.max(L.MaxHealth,1);
                if Q._0x22ce.showName then
                    if _.NameTag then
                        _.NameTag.Visible=true;
                        _.NameTag.Position=Vector2.new(I.X,O.Y-2-Q._0x22ce.textSize);
                        _.NameTag.Text=Z.Name;
                        _.NameTag.Size=Q._0x22ce.textSize;
                        _.NameTag.Color=Q._0x22ce.nameColor;elseif _.NameTag then
                        _.NameTag.Visible=false;
                    end;elseif _.NameTag then
                    _.NameTag.Visible=false;
                end;
                r=O.Y+E.Y+2;
                if Q._0x22ce.showDistance and _.DistanceTag then
                    _.DistanceTag.Visible=true;
                    _.DistanceTag.Position=Vector2.new(I.X,r);
                    _.DistanceTag.Text=string.format("%d studs",math.floor(n));
                    _.DistanceTag.Size=Q._0x22ce.textSize-1;
                    _.DistanceTag.Color=Q._0x22ce.distanceColor;
                    r+=Q._0x22ce.textSize;
                else
                    if _.DistanceTag then
                        _.DistanceTag.Visible=false;
                    end;
                end;
                if Q._0x22ce.showHealth then
                    if _.HealthTag then
                        _.HealthTag.Visible=true;
                        _.HealthTag.Position=Vector2.new(I.X,r);
                        _.HealthTag.Text=string.format("%d/%d HP",math.floor(L.Health),math.floor(L.MaxHealth));
                        _.HealthTag.Color=Q._0xHealthColor(b);
                        _.HealthTag.Size=Q._0x22ce.textSize-1;elseif _.HealthTag then
                        _.HealthTag.Visible=false;
                    end;elseif _.HealthTag then
                    _.HealthTag.Visible=false;
                end;
                if Q._0x22ce.showHealthBar and _.HealthBarOutline and _.HealthBarFill and n<=Q._0x22ce.barRenderDistance then
                    r=Q._0x22ce.healthBarWidth;
                    L,k=O.X-r-4,O.Y;
                    _.HealthBarOutline.Visible=true;
                    _.HealthBarOutline.Size=Vector2.new(r+2,S+2);
                    _.HealthBarOutline.Position=Vector2.new(L-1,k-1);
                    _.HealthBarFill.Visible=true;
                    z=math.max(1,S*math.clamp(b,0,1));
                    _.HealthBarFill.Size=Vector2.new(r,z);
                    _.HealthBarFill.Position=Vector2.new(L,k+(S-z));
                    _.HealthBarFill.Color=Q._0xHealthColor(b);
                else
                    if _.HealthBarOutline then
                        _.HealthBarOutline.Visible=false;
                    end;
                    if _.HealthBarFill then
                        _.HealthBarFill.Visible=false;
                    end;
                end;
                if Q._0x22ce.showBoxes and _.Box and _.BoxOutline then
                    _.BoxOutline.Visible=true;
                    _.BoxOutline.Position=O;
                    _.BoxOutline.Size=E;
                    _.BoxOutline.Thickness=Q._0x22ce.boxThickness+2;
                    _.Box.Visible=true;
                    _.Box.Position=O;
                    _.Box.Size=E;
                    _.Box.Thickness=Q._0x22ce.boxThickness;
                    _.Box.Color=Q._0x22ce.boxColor;
                else
                    if _.Box then
                        _.Box.Visible=false;
                    end;
                    if _.BoxOutline then
                        _.BoxOutline.Visible=false;
                    end;
                end;
                if Q._0x22ce.showHighlight then
                    if not(_.Highlight)then
                        pcall(function()
                            local n=Instance.new("Highlight");
                            n.Name=Q._0x5f86:GenerateGUID(false);
                            n.Adornee=Z;
                            n.OutlineTransparency=0;
                            local S;
                            if gethui then
                                local L,O=pcall(gethui);
                                S=if L then O else S;
                            else
                            end;
                            n.Parent=S or game:GetService("CoreGui");
                            _.Highlight=n;
                        end);
                    end;
                    if _.Highlight then
                        _.Highlight.Enabled=true;
                        _.Highlight.Adornee=Z;
                        _.Highlight.FillColor=Q._0x22ce.highlightFill;
                        _.Highlight.OutlineColor=Q._0x22ce.highlightOutline;
                        _.Highlight.FillTransparency=Q._0x22ce.highlightTransparency;
                    end;elseif _.Highlight then
                    _.Highlight.Enabled=false;
                end;
                if Q._0x22ce.showTracers then
                    if _.Tracer then
                        _.Tracer.Visible=true;
                        _.Tracer.From=Q._0xTracerOrigin(Q._0x22ce.tracerOrigin);
                        _.Tracer.To=Vector2.new(I.X,I.Y);
                        _.Tracer.Thickness=Q._0x22ce.tracerThickness;
                        _.Tracer.Color=Q._0x22ce.tracerColor;elseif _.Tracer then
                        _.Tracer.Visible=false;
                    end;elseif _.Tracer then
                    _.Tracer.Visible=false;
                end;
            end;
            if Q._0x22ce.showLovePoints then
                K,x=pairs,Q._0xf5b2;
                for n,Z in K(x)do
                    if n then
                        if not(n.Parent)then
                            Q._0x6c71(n);
                            continue;
                        end;
                    else
                        Q._0x6c71(n);
                        continue;
                    end;
                    local x=n:IsA("BasePart")and n or n:IsA("Model")and(n.PrimaryPart or n:FindFirstChildWhichIsA("BasePart"));
                    if not(x)then
                        for K,K in pairs(Z)do
                            if K and type(K)=="userdata"then
                                pcall(function()
                                    K.Visible=false;
                                end);
                            end;
                        end;
                        continue;
                    end;
                    local K=(x.Position-G.Position).Magnitude;
                    if K>Q._0x22ce.pointMaxDistance then
                        for G,G in pairs(Z)do
                            if G and type(G)=="userdata"then
                                pcall(function()
                                    G.Visible=false;
                                end);
                            end;
                        end;
                        continue;
                    end;
                    local G,_=Q._0x2f65:WorldToViewportPoint(x.Position+Vector3.new(0,2.5,0));
                    Q._0x2f65:WorldToViewportPoint(x.Position);
                    if not(_)then
                        for S,S in pairs(Z)do
                            if S and type(S)=="userdata"then
                                pcall(function()
                                    S.Visible=false;
                                end);
                            end;
                        end;
                        continue;
                    end;
                    x=0;
                    if Q._0x22ce.showName and Z.NameTag then
                        Z.NameTag.Visible=true;
                        Z.NameTag.Position=Vector2.new(G.X,G.Y+x);
                        Z.NameTag.Text=n.Name:gsub("(%l)(%u)","%1 %2");
                        Z.NameTag.Size=Q._0x22ce.textSize;
                        Z.NameTag.Color=Q._0x22ce.pointNameColor;
                        x=18;
                    else
                        if Z.NameTag then
                            Z.NameTag.Visible=false;
                        end;
                    end;
                    if Q._0x22ce.showDistance and Z.DistanceTag then
                        Z.DistanceTag.Visible=true;
                        Z.DistanceTag.Position=Vector2.new(G.X,G.Y+x);
                        Z.DistanceTag.Text=string.format("%.0f studs",K);
                        Z.DistanceTag.Size=Q._0x22ce.textSize-2;
                        Z.DistanceTag.Color=Q._0x22ce.pointDistanceColor;
                        x+=16;
                    else
                        if Z.DistanceTag then
                            Z.DistanceTag.Visible=false;
                        end;
                    end;
                    if Q._0x22ce.showHealth and Z.HealthTag then
                        _=n:FindFirstChild("Health");
                        K=_ and(_:IsA("IntValue")or _:IsA("NumberValue"));
                        if K then
                            local n=100-_.Value;
                            Z.HealthTag.Visible=true;
                            Z.HealthTag.Position=Vector2.new(G.X,G.Y+x);
                            Z.HealthTag.Text=string.format("HP: %d/100",math.floor(n));
                            Z.HealthTag.Color=Q._0x22ce.pointHealthColor;
                            Z.HealthTag.Size=Q._0x22ce.textSize-2;
                        else
                            Z.HealthTag.Visible=false;
                        end;elseif Z.HealthTag then
                        Z.HealthTag.Visible=false;
                    end;
                end;
            else
                local n,G=pairs,Q._0xf5b2;
                for x,K in n(G)do
                    Q._0x6c71(x);
                end;
            end;
        end;
    end;
end

local state = { ESP, { [4] = 1, [5] = {} } }
ESP.updateOofArrows = p14(nil, nil, nil, nil)(nil, state)
ESP.updateNameTags = p15(nil, nil, nil, nil, nil, nil)(nil, state)
ESP.updateHighlights = p21(nil, nil, nil, nil, nil)(nil, state)
ESP.updateBoxes = p43(nil, nil, nil, nil)(nil, state)
ESP.updateBars = p112(nil, nil, nil, nil, nil, nil)(nil, state)
RunService.RenderStepped:Connect(function()
    ESP.updateOofArrows()
    ESP.updateNameTags()
    ESP.updateHighlights()
    ESP.updateBoxes()
    ESP.updateBars()
end)

return {
	[14] = p14,
	[15] = p15,
	[21] = p21,
	[43] = p43,
	[112] = p112,
}
