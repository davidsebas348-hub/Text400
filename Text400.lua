--------------------------------------------------
-- TOGGLE
--------------------------------------------------
getgenv().NO_RELOAD = not getgenv().NO_RELOAD

-- tabla para guardar valores originales
getgenv().RELOAD_BACKUP = getgenv().RELOAD_BACKUP or {}

if not getgenv().NO_RELOAD then

	-- 🔄 RESTAURAR
	for tool, value in pairs(getgenv().RELOAD_BACKUP) do
		if tool and tool.Parent then
			local stats = tool:FindFirstChild("ToolStats")
			if stats then
				local reload = stats:FindFirstChild("ReloadTime")
				if reload then
					reload.Value = value
				end
			end
		end
	end

	getgenv().RELOAD_BACKUP = {}

	return
end

--------------------------------------------------

repeat task.wait() until game:IsLoaded()

local Players = game:GetService("Players")
local player = Players.LocalPlayer

--------------------------------------------------
-- LOOP CONTROLADO
--------------------------------------------------

task.spawn(function()

	while getgenv().NO_RELOAD do

		local char = player.Character
		if char then

			for _,tool in pairs(char:GetChildren()) do
				if tool:IsA("Tool") then

					local stats = tool:FindFirstChild("ToolStats")
					if stats then

						local reload = stats:FindFirstChild("ReloadTime")

						if reload and reload:IsA("NumberValue") then

							-- 💾 guardar valor original UNA VEZ
							if getgenv().RELOAD_BACKUP[tool] == nil then
								getgenv().RELOAD_BACKUP[tool] = reload.Value
							end

							-- ⚡ aplicar hack
							if reload.Value ~= 0 then
								reload.Value = 0
							end

						end
					end
				end
			end

		end

		task.wait(0.1)

	end

end)
