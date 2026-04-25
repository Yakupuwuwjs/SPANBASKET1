local player = game.Players.LocalPlayer
local mouse = player:GetMouse()
local runService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")

-- Eski GUI temizliği
if player.PlayerGui:FindFirstChild("SPANBASKETHUB") then
    player.PlayerGui.SPANBASKETHUB:Destroy()
end

-- Ana GUI
local sg = Instance.new("ScreenGui", player:WaitForChild("PlayerGui"))
sg.Name = "SPANBASKETHUB"
sg.ResetOnSpawn = false

-- Ana Panel
local mainFrame = Instance.new("Frame", sg)
mainFrame.Size = UDim2.new(0, 350, 0, 220) -- NoClip gittiği için boyutu biraz küçülttüm
mainFrame.Position = UDim2.new(0.5, -175, 0.4, -110)
mainFrame.BackgroundColor3 = Color3.fromRGB(178, 178, 178)
mainFrame.BorderSizePixel = 0
mainFrame.Active = true
mainFrame.Draggable = true
Instance.new("UICorner", mainFrame).CornerRadius = UDim.new(0, 30)

-- Üst Başlık
local header = Instance.new("Frame", mainFrame)
header.Size = UDim2.new(1, 0, 0, 75)
header.BackgroundColor3 = Color3.fromRGB(120, 120, 120)
header.ZIndex = 2
Instance.new("UICorner", header).CornerRadius = UDim.new(0, 30)

local title = Instance.new("TextLabel", header)
title.Text = "SPANBASKET HUB\nBy Ege"
title.Size = UDim2.new(1, -20, 1, 0)
title.Position = UDim2.new(0, 20, 0, 5)
title.BackgroundTransparency = 1
title.TextColor3 = Color3.new(0, 0, 0)
title.Font = Enum.Font.SourceSansBold
title.TextSize = 24
title.TextXAlignment = Enum.TextXAlignment.Left
title.ZIndex = 3

-- FLY BUTONU
local flyBtn = Instance.new("TextButton", mainFrame)
flyBtn.Text = "Fly"
flyBtn.Size = UDim2.new(1, 0, 0, 50)
flyBtn.Position = UDim2.new(0, 0, 0, 80)
flyBtn.BackgroundTransparency = 1
flyBtn.TextSize = 45
flyBtn.Font = Enum.Font.SourceSansBold
flyBtn.ZIndex = 2

-- SLIDER (Hız)
local sliderBack = Instance.new("Frame", mainFrame)
sliderBack.Size = UDim2.new(0, 300, 0, 12)
sliderBack.Position = UDim2.new(0.5, -150, 0, 145)
sliderBack.BackgroundColor3 = Color3.fromRGB(90, 90, 90)
sliderBack.ZIndex = 2

local sliderBtn = Instance.new("TextButton", sliderBack)
sliderBtn.Size = UDim2.new(0, 28, 0, 28)
sliderBtn.Position = UDim2.new(0.18, -14, 0.5, -14)
sliderBtn.BackgroundColor3 = Color3.fromRGB(225, 225, 225)
sliderBtn.Text = ""
sliderBtn.ZIndex = 3
Instance.new("UICorner", sliderBtn).CornerRadius = UDim.new(1, 0)

local speedLabel = Instance.new("TextLabel", mainFrame)
speedLabel.Text = "Speed:18"
speedLabel.Position = UDim2.new(0.5, -50, 0, 165)
speedLabel.Size = UDim2.new(0, 100, 0, 20)
speedLabel.BackgroundTransparency = 1
speedLabel.Font = Enum.Font.SourceSansBold
speedLabel.TextSize = 20
speedLabel.ZIndex = 2

-- --- MANTIK --- --
local flying = false
local flySpeed = 18

-- Fly Fonksiyonu (Admin Style)
flyBtn.MouseButton1Click:Connect(function()
    flying = not flying
    flyBtn.TextColor3 = flying and Color3.fromRGB(0, 200, 0) or Color3.new(0, 0, 0)
    local char = player.Character
    if not char or not char:FindFirstChild("HumanoidRootPart") then return end
    
    if flying then
        local root = char.HumanoidRootPart
        local bv = Instance.new("BodyVelocity", root)
        bv.Name = "SpanFlyVel"
        bv.MaxForce = Vector3.new(9e9, 9e9, 9e9)
        local bg = Instance.new("BodyGyro", root)
        bg.Name = "SpanFlyGyro"
        bg.MaxTorque = Vector3.new(9e9, 9e9, 9e9)
        char.Humanoid.PlatformStand = true

        task.spawn(function()
            while flying do
                runService.RenderStepped:Wait()
                local cam = workspace.CurrentCamera
                local dir = Vector3.new(0,0,0)
                if UIS:IsKeyDown(Enum.KeyCode.W) then dir = dir + cam.CFrame.LookVector end
                if UIS:IsKeyDown(Enum.KeyCode.S) then dir = dir - cam.CFrame.LookVector end
                if UIS:IsKeyDown(Enum.KeyCode.A) then dir = dir - cam.CFrame.RightVector end
                if UIS:IsKeyDown(Enum.KeyCode.D) then dir = dir + cam.CFrame.RightVector end
                bv.Velocity = dir * flySpeed
                bg.CFrame = cam.CFrame
            end
            if root:FindFirstChild("SpanFlyVel") then root.SpanFlyVel:Destroy() end
            if root:FindFirstChild("SpanFlyGyro") then root.SpanFlyGyro:Destroy() end
            char.Humanoid.PlatformStand = false
        end)
    end
end)

-- Slider (Hız Ayarı)
sliderBtn.MouseButton1Down:Connect(function()
    local conn
    conn = runService.RenderStepped:Connect(function()
        local x = math.clamp((mouse.X - sliderBack.AbsolutePosition.X) / sliderBack.AbsoluteSize.X, 0, 1)
        sliderBtn.Position = UDim2.new(x, -14, 0.5, -14)
        flySpeed = math.floor(x * 300)
        speedLabel.Text = "Speed:" .. flySpeed
        
        -- Yürürken de hızın etkili olması için
        if player.Character and player.Character:FindFirstChild("Humanoid") then
            player.Character.Humanoid.WalkSpeed = flySpeed
        end
    end)
    UIS.InputEnded:Connect(function(i) 
        if i.UserInputType == Enum.UserInputType.MouseButton1 and conn then 
            conn:Disconnect() 
        end 
    end)
end)

print("SPANBASKET HUB: NoClip Kaldırıldı, Fly Hazır!")
