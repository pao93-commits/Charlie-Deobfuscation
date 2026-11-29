
local v = ...

for _, child in pairs(v:GetChildren()) do
	if child:IsA("TextButton") then
		local value = child:FindFirstChild("Value")

		if value then
			value:Destroy()
		end
	end
end
