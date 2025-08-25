-- ZeusHUD | NoClip + Anti-Hit + HUD visual | Steal a Brainrot

-- GUI visual
local gui = Instance.new("ScreenGui", game.CoreGui)
gui.Name = "ZeusHUD"

local frame = Instance.new("Frame", gui)
frame.Size = UDim2.new(0, 320, 0, 140)
frame.Position = UDim2.new(0.5, -160, 0.1, 0)
frame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
frame.BackgroundTransparency = 0.25
frame.BorderSizePixel = 0

frame:TweenPosition(UDim2.new(0.5, -160, 0.15, 0), "Out", "Bounce", 1)

local stroke = Instance.new("UIStroke", frame)
stroke.Thickness = 2
stroke.Color = Color3.fromRGB(0, 255, 255)

local title = Instance.new("TextLabel", frame)
title.Size = UDim2.new(1, 0, 0.3, 0)
title.Text = "⚡ ZeusHUD ⚡"
title.TextColor3 = Color3.fromRGB(0, 255, 255)
title.Font = Enum.Font.Arcade
title.TextSize = 24
title.BackgroundTransparency = 1

local button = Instance.new("TextButton", frame)
button.Size = UDim2.new(0.9, 0, 0.5, 0)
button.Position = UDim2.new(0.05, 0, 0.4, 0)
button.Text = "Activar Modo Fantasma"
button.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
button.TextColor3 = Color3.fromRGB(255, 255, 255)
button.Font = Enum.Font.GothamBold
button.TextSize = 18
button.BorderSizePixel = 0

-- Anti-Hit
local function antiHit()
    local char = game.Players.LocalPlayer.Character
    if char and char:FindFirstChild("Humanoid") then
        char.Humanoid.Health = math.huge
        char.Humanoid:GetPropertyChangedSignal("Health"):Connect(function()
            char.Humanoid.Health = math.huge
        end)
    end
end

-- NoClip activado
local noclip = false
game:GetService("RunService").Stepped:Connect(function()
    if noclip then
        local char = game.Players.LocalPlayer.Character
        if char then
            for _, part in pairs(char:GetDescendants()) do
                if part:IsA("BasePart") and part.CanCollide == true then
                    part.CanCollide = false
                end
            end
        end
    end
end)

-- Activador del HUD
button.MouseButton1Click:Connect(function()
    noclip = not noclip
    button.Text = noclip and "Modo Fantasma ACTIVADO" or "Activar Modo Fantasma"
    if noclip then
        antiHit()
    end
end)
