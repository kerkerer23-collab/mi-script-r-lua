local player = game.Players.LocalPlayer
local teleportPart = workspace:WaitForChild("Spawn") -- Part destino

-- Crear ScreenGui
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "TeleportGui"
screenGui.Parent = player:WaitForChild("PlayerGui")

-- Crear Botón
local button = Instance.new("TextButton")
button.Name = "TeleportButton"
button.Size = UDim2.new(0, 200, 0, 50) -- ancho x alto
button.Position = UDim2.new(0.5, -100, 0.8, 0) -- centrado abajo
button.Text = "Teletransportarme"
button.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
button.TextColor3 = Color3.fromRGB(255, 255, 255)
button.Font = Enum.Font.SourceSansBold
button.TextSize = 24
button.Parent = screenGui

-- Acción del botón
button.MouseButton1Click:Connect(function()
	if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
		player.Character.HumanoidRootPart.CFrame = teleportPart.CFrame + Vector3.new(0, 3, 0)
	end
end)
