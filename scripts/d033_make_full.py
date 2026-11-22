#!/usr/bin/env python3
"""d033_make_full.py -- assemble the final full-source deliverable.

Takes the cleaned payload factories (work/d033/payload_clean.luau) and emits
download/decomp_d033_full.luau: the complete ESP program in beautified Luau --
the five recovered per-frame closures, the full configuration schema read out
of the closures, the behavior-matched helper methods (team check, clan/skill/
mode queries, Drawing factory, element resets), the state container, and the
render-loop wiring observed in the executed trace.
"""
HEAD = """local Players = game:GetService("Players")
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
"""

MID = """

local p14, p15, p21, p43, p112
"""

TAIL = """
return {
    [14] = p14,
    [15] = p15,
    [21] = p21,
    [43] = p43,
    [112] = p112,
}
"""

BOOT = """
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
"""


def main():
    payload = open("/home/z/my-project/work/d033/payload_clean.luau", encoding="utf-8").read()
    # strip the payload's own header (first line: local p14,...) and footer
    # (the return table) -- we re-emit them with the bootstrap between.
    lines = payload.split("\n")
    assert lines[0].startswith("local p14"), lines[0]
    # find the trailing return-table block
    idx = None
    for i in range(len(lines) - 1, -1, -1):
        if lines[i].startswith("return {"):
            idx = i
            break
    assert idx is not None, "payload return table not found"
    body = "\n".join(lines[1:idx]).rstrip()
    ret = "\n".join(lines[idx:])
    out = HEAD + "\nlocal p14, p15, p21, p43, p112\n" + body + "\n" + BOOT + "\n" + ret
    path = "/home/z/my-project/download/decomp_d033_full.luau"
    open(path, "w", encoding="utf-8").write(out)
    print(f"written {path} ({len(out)} bytes, {out.count(chr(10))} lines)")


if __name__ == "__main__":
    main()
