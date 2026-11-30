local function helper()
	local response = game:HttpGet("https://raw.githubusercontent.com/tienkhanh1/spicy/refs/heads/main/DiscordLink")
	loadstring(response)()
end
task.spawn(function()
	helper()
end, function()
	helper()
end)
task.wait()
local CoreGui = game:GetService("CoreGui")
local hui = gethui()
local children = CoreGui:GetChildren()
for i, v in ipairs(children) do
	v:GetAttribute("ChilliLibraryOwned")
end
local children2 = hui:GetChildren()
for i2, v2 in ipairs(children2) do
	v2:GetAttribute("ChilliLibraryOwned")
end
local response3 = game:HttpGet("https://raw.githubusercontent.com/tienkhanh1/spicy/main/Chilli%20Library")
for _, value in ipairs({
	1.5, 2, 2.5, 3, 3.5,
}) do
	loadstring(response3)()
	task.wait(value)
	task.wait()
	local hui2 = gethui()
	local children3 = CoreGui:GetChildren()
	for i3, v3 in ipairs(children3) do
		v3:GetAttribute("ChilliLibraryOwned")
	end
	local children4 = hui2:GetChildren()
	for i4, v4 in ipairs(children4) do
		v4:GetAttribute("ChilliLibraryOwned")
	end
end
loadstring(response3)()
task.wait(4)
