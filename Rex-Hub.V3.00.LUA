local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")

local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

local KEY = "rexhub_2026"

local KeyGui = Instance.new("ScreenGui")
KeyGui.Name = "RexKey"
KeyGui.IgnoreGuiInset = true
KeyGui.ResetOnSpawn = false
KeyGui.Parent = PlayerGui

local KeyFrame = Instance.new("Frame")
KeyFrame.Size = UDim2.fromOffset(320, 190)
KeyFrame.Position = UDim2.new(0.5, -160, 0.5, -95)
KeyFrame.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
KeyFrame.BorderSizePixel = 0
KeyFrame.Parent = KeyGui
Instance.new("UICorner", KeyFrame).CornerRadius = UDim.new(0, 12)

local KeyStroke = Instance.new("UIStroke", KeyFrame)
KeyStroke.Color = Color3.fromRGB(200, 20, 20)
KeyStroke.Thickness = 2

local KeyTitle = Instance.new("TextLabel")
KeyTitle.Size = UDim2.new(1, 0, 0, 36)
KeyTitle.Position = UDim2.new(0, 0, 0, 12)
KeyTitle.BackgroundTransparency = 1
KeyTitle.Text = "REX HUB"
KeyTitle.TextColor3 = Color3.fromRGB(255, 40, 40)
KeyTitle.Font = Enum.Font.GothamBlack
KeyTitle.TextSize = 22
KeyTitle.Parent = KeyFrame

local KeyBox = Instance.new("TextBox")
KeyBox.Size = UDim2.new(1, -32, 0, 40)
KeyBox.Position = UDim2.new(0, 16, 0, 64)
KeyBox.BackgroundColor3 = Color3.fromRGB(10, 10, 12)
KeyBox.BorderSizePixel = 0
KeyBox.PlaceholderText = "Enter key..."
KeyBox.Font = Enum.Font.Gotham
KeyBox.TextSize = 14
KeyBox.TextColor3 = Color3.fromRGB(255, 255, 255)
KeyBox.Parent = KeyFrame
Instance.new("UICorner", KeyBox).CornerRadius = UDim.new(0, 8)

local KeyBtn = Instance.new("TextButton")
KeyBtn.Size = UDim2.new(1, -32, 0, 38)
KeyBtn.Position = UDim2.new(0, 16, 0, 114)
KeyBtn.BackgroundColor3 = Color3.fromRGB(200, 20, 20)
KeyBtn.Text = "CONFIRM"
KeyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
KeyBtn.Font = Enum.Font.GothamBold
KeyBtn.TextSize = 13
KeyBtn.Parent = KeyFrame
Instance.new("UICorner", KeyBtn).CornerRadius = UDim.new(0, 8)

local KeyStatus = Instance.new("TextLabel")
KeyStatus.Size = UDim2.new(1, 0, 0, 18)
KeyStatus.Position = UDim2.new(0, 0, 0, 160)
KeyStatus.BackgroundTransparency = 1
KeyStatus.Text = ""
KeyStatus.Font = Enum.Font.Gotham
KeyStatus.TextSize = 12
KeyStatus.Parent = KeyFrame

local ok = false
local function validar()
    if KeyBox.Text == KEY then
        ok = true
        KeyStatus.Text = "Key correct"
        KeyStatus.TextColor3 = Color3.fromRGB(0, 255, 100)
        task.wait(0.4)
        KeyGui:Destroy()
    else
        KeyStatus.Text = "Wrong key"
        KeyStatus.TextColor3 = Color3.fromRGB(255, 100, 100)
    end
end
KeyBtn.MouseButton1Click:Connect(validar)
KeyBox.FocusLost:Connect(function(e) if e then validar() end end)

repeat task.wait(0.1) until ok

local SplashGui = Instance.new("ScreenGui")
SplashGui.Name = "RexSplash"
SplashGui.IgnoreGuiInset = true
SplashGui.DisplayOrder = 999
SplashGui.ResetOnSpawn = false
SplashGui.Parent = PlayerGui

local SplashBg = Instance.new("Frame")
SplashBg.Size = UDim2.fromScale(1, 1)
SplashBg.BackgroundColor3 = Color3.fromRGB(10, 10, 12)
SplashBg.BorderSizePixel = 0
SplashBg.Parent = SplashGui

local SplashTitle = Instance.new("TextLabel")
SplashTitle.Size = UDim2.new(1, 0, 0, 60)
SplashTitle.Position = UDim2.new(0, 0, 0.5, -50)
SplashTitle.BackgroundTransparency = 1
SplashTitle.Text = "REX HUB"
SplashTitle.TextColor3 = Color3.fromRGB(255, 40, 40)
SplashTitle.Font = Enum.Font.GothamBlack
SplashTitle.TextSize = 48
SplashTitle.TextTransparency = 1
SplashTitle.Parent = SplashBg

local SplashStroke = Instance.new("UIStroke", SplashTitle)
SplashStroke.Color = Color3.fromRGB(255, 255, 255)
SplashStroke.Thickness = 2
SplashStroke.Transparency = 1

local SplashSub = Instance.new("TextLabel")
SplashSub.Size = UDim2.new(1, 0, 0, 20)
SplashSub.Position = UDim2.new(0, 0, 0.5, 15)
SplashSub.BackgroundTransparency = 1
SplashSub.Text = "MM2 | Client-Side"
SplashSub.TextColor3 = Color3.fromRGB(150, 150, 150)
SplashSub.Font = Enum.Font.Gotham
SplashSub.TextSize = 14
SplashSub.TextTransparency = 1
SplashSub.Parent = SplashBg

local BarBg = Instance.new("Frame")
BarBg.Size = UDim2.fromOffset(220, 6)
BarBg.Position = UDim2.new(0.5, -110, 0.5, 60)
BarBg.BackgroundColor3 = Color3.fromRGB(30, 30, 36)
BarBg.BorderSizePixel = 0
BarBg.Parent = SplashBg
Instance.new("UICorner", BarBg).CornerRadius = UDim.new(1, 0)

local BarFill = Instance.new("Frame")
BarFill.Size = UDim2.fromScale(0, 1)
BarFill.BackgroundColor3 = Color3.fromRGB(200, 20, 20)
BarFill.BorderSizePixel = 0
BarFill.Parent = BarBg
Instance.new("UICorner", BarFill).CornerRadius = UDim.new(1, 0)

task.spawn(function()
    TweenService:Create(SplashTitle, TweenInfo.new(0.6, Enum.EasingStyle.Back), {TextTransparency = 0}):Play()
    TweenService:Create(SplashStroke, TweenInfo.new(0.6), {Transparency = 0}):Play()
    task.wait(0.4)
    TweenService:Create(SplashSub, TweenInfo.new(0.4), {TextTransparency = 0}):Play()
    TweenService:Create(BarFill, TweenInfo.new(1.2, Enum.EasingStyle.Quad), {Size = UDim2.fromScale(1, 1)}):Play()
    task.wait(1.4)
    TweenService:Create(SplashBg, TweenInfo.new(0.5), {BackgroundTransparency = 1}):Play()
    TweenService:Create(SplashTitle, TweenInfo.new(0.5), {TextTransparency = 1}):Play()
    TweenService:Create(SplashStroke, TweenInfo.new(0.5), {Transparency = 1}):Play()
    TweenService:Create(SplashSub, TweenInfo.new(0.5), {TextTransparency = 1}):Play()
    TweenService:Create(BarBg, TweenInfo.new(0.5), {BackgroundTransparency = 1}):Play()
    TweenService:Create(BarFill, TweenInfo.new(0.5), {BackgroundTransparency = 1}):Play()
    task.wait(0.6)
    SplashGui:Destroy()
end)

local function hasTool(p, names)
    if not p then return false end
    local containers = {p.Character, p:FindFirstChild("Backpack")}
    for _, c in ipairs(containers) do
        if c then
            for _, obj in ipairs(c:GetChildren()) do
                if obj:IsA("Tool") then
                    for _, n in ipairs(names) do
                        if obj.Name:lower():find(n:lower()) then return true end
                    end
                end
            end
        end
    end
    return false
end

local function getRole(p)
    if not p or not p.Character then return nil end
    if hasTool(p, {"knife", "faca"}) then return "Murderer" end
    if hasTool(p, {"gun", "revolver", "pistol"}) then return "Sheriff" end
    return "Innocent"
end

local function getMurderer()
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character and getRole(p) == "Murderer" then
            return p
        end
    end
end

local function souXerife() return getRole(LocalPlayer) == "Sheriff" end
local function souAssassino() return getRole(LocalPlayer) == "Murderer" end

local MainGui = Instance.new("ScreenGui")
MainGui.Name = "RexHub"
MainGui.ResetOnSpawn = false
MainGui.Parent = PlayerGui

local Main = Instance.new("Frame")
Main.Size = UDim2.fromOffset(300, 440)
Main.Position = UDim2.new(0.5, -150, 0.5, -220)
Main.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
Main.BorderSizePixel = 0
Main.Parent = MainGui
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 14)

local MainStroke = Instance.new("UIStroke", Main)
MainStroke.Color = Color3.fromRGB(200, 20, 20)
MainStroke.Thickness = 2

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 36)
Title.Position = UDim2.new(0, 0, 0, 4)
Title.BackgroundTransparency = 1
Title.Text = "REX HUB"
Title.TextColor3 = Color3.fromRGB(255, 40, 40)
Title.Font = Enum.Font.GothamBlack
Title.TextSize = 20
Title.Parent = Main

local Sub = Instance.new("TextLabel")
Sub.Size = UDim2.new(1, 0, 0, 14)
Sub.Position = UDim2.new(0, 0, 0, 38)
Sub.BackgroundTransparency = 1
Sub.Text = "MM2 | Client-Side"
Sub.TextColor3 = Color3.fromRGB(150, 150, 150)
Sub.Font = Enum.Font.Gotham
Sub.TextSize = 10
Sub.Parent = Main

local TabBar = Instance.new("Frame")
TabBar.Size = UDim2.new(1, -16, 0, 28)
TabBar.Position = UDim2.new(0, 8, 0, 56)
TabBar.BackgroundTransparency = 1
TabBar.Parent = Main

local TabLayout = Instance.new("UIListLayout")
TabLayout.FillDirection = Enum.FillDirection.Horizontal
TabLayout.Padding = UDim.new(0, 4)
TabLayout.Parent = TabBar

local Pages = {}
local TabButtons = {}
local currentTab = "Visual"

local function createPage(name)
    local Page = Instance.new("ScrollingFrame")
    Page.Size = UDim2.new(1, -16, 1, -96)
    Page.Position = UDim2.new(0, 8, 0, 88)
    Page.BackgroundTransparency = 1
    Page.BorderSizePixel = 0
    Page.ScrollBarThickness = 4
    Page.CanvasSize = UDim2.new(0, 0, 0, 0)
    Page.AutomaticCanvasSize = Enum.AutomaticSize.Y
    Page.Visible = (name == currentTab)
    Page.Parent = Main

    local L = Instance.new("UIListLayout")
    L.Padding = UDim.new(0, 6)
    L.SortOrder = Enum.SortOrder.LayoutOrder
    L.Parent = Page

    Pages[name] = Page
end

local function createTabButton(name)
    local Btn = Instance.new("TextButton")
    Btn.Size = UDim2.fromOffset(64, 26)
    Btn.BackgroundColor3 = (name == currentTab) and Color3.fromRGB(200, 20, 20) or Color3.fromRGB(28, 28, 34)
    Btn.Text = name
    Btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    Btn.Font = Enum.Font.GothamBold
    Btn.TextSize = 11
    Btn.Parent = TabBar
    Instance.new("UICorner", Btn).CornerRadius = UDim.new(0, 6)

    Btn.MouseButton1Click:Connect(function()
        for n, page in pairs(Pages) do page.Visible = (n == name) end
        for n, b in pairs(TabButtons) do
            b.BackgroundColor3 = (n == name) and Color3.fromRGB(200, 20, 20) or Color3.fromRGB(28, 28, 34)
        end
        currentTab = name
    end)
    TabButtons[name] = Btn
end

for _, tabName in ipairs({"Visual", "Combat", "Movement", "Config"}) do
    createPage(tabName)
    createTabButton(tabName)
end

local function addToggle(page, text, callback)
    local Btn = Instance.new("TextButton")
    Btn.Size = UDim2.new(1, 0, 0, 34)
    Btn.BackgroundColor3 = Color3.fromRGB(28, 28, 34)
    Btn.Text = "  " .. text
    Btn.TextColor3 = Color3.fromRGB(220, 220, 220)
    Btn.Font = Enum.Font.Gotham
    Btn.TextSize = 13
    Btn.TextXAlignment = Enum.TextXAlignment.Left
    Btn.Parent = Pages[page]
    Instance.new("UICorner", Btn).CornerRadius = UDim.new(0, 8)

    local state = false
    Btn.MouseButton1Click:Connect(function()
        state = not state
        Btn.BackgroundColor3 = state and Color3.fromRGB(200, 20, 20) or Color3.fromRGB(28, 28, 34)
        Btn.TextColor3 = state and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(220, 220, 220)
        callback(state)
    end)
end

local function addButton(page, text, callback)
    local Btn = Instance.new("TextButton")
    Btn.Size = UDim2.new(1, 0, 0, 34)
    Btn.BackgroundColor3 = Color3.fromRGB(40, 40, 48)
    Btn.Text = text
    Btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    Btn.Font = Enum.Font.GothamBold
    Btn.TextSize = 12
    Btn.Parent = Pages[page]
    Instance.new("UICorner", Btn).CornerRadius = UDim.new(0, 8)
    Btn.MouseButton1Click:Connect(callback)
end

local dragging, dragStart, startPos
Title.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = Main.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then dragging = false end
        end)
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        Main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

local espMurderer, espSheriff, espInnocent = false, false, false

local function limparESP(char)
    for _, c in ipairs(char:GetChildren()) do
        if c.Name:match("^RexESP_") then c:Destroy() end
    end
end

RunService.Heartbeat:Connect(function()
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character then
            local char = p.Character
            local role = getRole(p)
            local deveTer, cor = false, nil
            if espMurderer and role == "Murderer" then deveTer, cor = true, Color3.fromRGB(255, 0, 0)
            elseif espSheriff and role == "Sheriff" then deveTer, cor = true, Color3.fromRGB(0, 150, 255)
            elseif espInnocent and role == "Innocent" then deveTer, cor = true, Color3.fromRGB(0, 255, 0)
            end

            if deveTer then
                local h = char:FindFirstChild("RexESP_Highlight")
                if not h then
                    h = Instance.new("Highlight")
                    h.Name = "RexESP_Highlight"
                    h.Adornee = char
                    h.FillTransparency = 0.5
                    h.OutlineTransparency = 0
                    h.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                    h.Parent = char
                end
                h.FillColor = cor
                h.OutlineColor = cor
            else
                limparESP(char)
            end
        end
    end
end)

addToggle("Visual", "ESP Murderer (Red)", function(s) espMurderer = s end)
addToggle("Visual", "ESP Sheriff (Blue)", function(s) espSheriff = s end)
addToggle("Visual", "ESP Innocent (Green)", function(s) espInnocent = s end)

local espGun = false
RunService.Heartbeat:Connect(function()
    for _, obj in ipairs(workspace:GetDescendants()) do
        if obj:IsA("BasePart") and (obj.Name == "GunDrop" or obj.Name == "DroppedGun") then
            local h = obj:FindFirstChild("RexESP_Gun")
            if espGun then
                if not h then
                    h = Instance.new("Highlight")
                    h.Name = "RexESP_Gun"
                    h.Adornee = obj
                    h.FillColor = Color3.fromRGB(255, 220, 0)
                    h.OutlineColor = Color3.fromRGB(255, 220, 0)
                    h.FillTransparency = 0.3
                    h.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                    h.Parent = obj
                end
            else
                if h then h:Destroy() end
            end
        end
    end
end)
addToggle("Visual", "ESP Dropped Gun", function(s) espGun = s end)

local espCoins = false
RunService.Heartbeat:Connect(function()
    for _, obj in ipairs(workspace:GetDescendants()) do
        if obj:IsA("BasePart") and (obj.Name == "Coin" or obj.Name == "Coin_Server") then
            local h = obj:FindFirstChild("RexESP_Coin")
            if espCoins then
                if not h then
                    h = Instance.new("Highlight")
                    h.Name = "RexESP_Coin"
                    h.Adornee = obj
                    h.FillColor = Color3.fromRGB(255, 180, 0)
                    h.OutlineColor = Color3.fromRGB(255, 180, 0)
                    h.FillTransparency = 0.4
                    h.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                    h.Parent = obj
                end
            else
                if h then h:Destroy() end
            end
        end
    end
end)
addToggle("Visual", "ESP Coins", function(s) espCoins = s end)

local origBrightness = Lighting.Brightness
addToggle("Visual", "Fullbright", function(s)
    if s then
        Lighting.Brightness = 2
        Lighting.Ambient = Color3.fromRGB(255, 255, 255)
        Lighting.OutdoorAmbient = Color3.fromRGB(255, 255, 255)
        Lighting.FogEnd = 100000
    else
        Lighting.Brightness = origBrightness
        Lighting.Ambient = Color3.fromRGB(70, 70, 70)
        Lighting.OutdoorAmbient = Color3.fromRGB(70, 70, 70)
    end
end)

local function shootMurderer()
    if getRole(LocalPlayer) ~= "Sheriff" then return false, "You are not Sheriff" end
    local murder = getMurderer()
    if not murder or not murder.Character then return false, "No Murderer found" end
    local char = LocalPlayer.Character
    if not char then return false, "No character" end
    local gun = char:FindFirstChild("Gun")
    if not gun then
        local bp = LocalPlayer:FindFirstChild("Backpack")
        local gb = bp and bp:FindFirstChild("Gun")
        if gb then
            local hum = char:FindFirstChildOfClass("Humanoid")
            if hum then hum:EquipTool(gb) end
            task.wait(0.1)
            gun = char:FindFirstChild("Gun")
        end
    end
    if not gun then return false, "No Gun" end
    local mHRP = murder.Character:FindFirstChild("HumanoidRootPart")
    local myHRP = char:FindFirstChild("HumanoidRootPart")
    if not mHRP or not myHRP then return false, "No HRP" end
    local vel = mHRP.AssemblyLinearVelocity
    local dist = (mHRP.Position - myHRP.Position).Magnitude
    local pred = mHRP.Position + (vel * (dist / 150))
    local shoot = gun:FindFirstChild("Shoot")
    if shoot and shoot:IsA("RemoteEvent") then
        pcall(function() shoot:FireServer(CFrame.new(myHRP.Position), CFrame.new(pred)) end)
        return true, "Shot fired"
    end
    return false, "No Shoot remote"
end

addButton("Combat", "Shoot Murderer (1x)", function()
    local ok, msg = shootMurderer()
    print("Rex Hub:", msg)
end)

local autoShootOn = false
addToggle("Combat", "Auto Shoot Murderer", function(s) autoShootOn = s end)
task.spawn(function()
    while task.wait(0.15) do
        if autoShootOn then pcall(shootMurderer) end
    end
end)

local aimOn = false
local aimAlpha = 0.15
RunService.RenderStepped:Connect(function()
    if not aimOn then return end
    local murder = getMurderer()
    if not murder or not murder.Character then return end
    local alvo = murder.Character:FindFirstChild("HumanoidRootPart")
    if not alvo then return end
    local cam = workspace.CurrentCamera
    cam.CFrame = cam.CFrame:Lerp(CFrame.new(cam.CFrame.Position, alvo.Position), aimAlpha)
end)
addToggle("Combat", "Aimbot (Smooth)", function(s) aimOn = s end)

local antiKnifeOn = false
RunService.Heartbeat:Connect(function()
    if not antiKnifeOn then return end
    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character then
            local k = p.Character:FindFirstChild("Knife")
            local kHRP = p.Character:FindFirstChild("HumanoidRootPart")
            if k and kHRP and (kHRP.Position - hrp.Position).Magnitude < 8 then
                hrp.CFrame = hrp.CFrame + (hrp.CFrame.LookVector * -1) * 5
            end
        end
    end
end)
addToggle("Combat", "Anti-Knife", function(s) antiKnifeOn = s end)

local function knifeThrowClosest()
    if getRole(LocalPlayer) ~= "Murderer" then return false, "You are not Murderer" end
    local char = LocalPlayer.Character
    if not char then return false, "No character" end

    local knife = char:FindFirstChild("Knife")
    if not knife then
        local bp = LocalPlayer:FindFirstChild("Backpack")
        local kb = bp and bp:FindFirstChild("Knife")
        if kb then
            local hum = char:FindFirstChildOfClass("Humanoid")
            if hum then hum:EquipTool(kb) end
            task.wait(0.1)
            knife = char:FindFirstChild("Knife")
        end
    end
    if not knife then return false, "No Knife" end

    local myHRP = char:FindFirstChild("HumanoidRootPart")
    if not myHRP then return false, "No HRP" end

    local closest, distMin = nil, math.huge
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character then
            local pRoot = p.Character:FindFirstChild("HumanoidRootPart")
            if pRoot then
                local d = (pRoot.Position - myHRP.Position).Magnitude
                if d < distMin then
                    closest, distMin = p, d
                end
            end
        end
    end
    if not closest then return false, "No player nearby" end

    local tHRP = closest.Character:FindFirstChild("HumanoidRootPart")
    if not tHRP then return false, "No target HRP" end
    local pred = tHRP.Position + (tHRP.AssemblyLinearVelocity * 0.3)

    local hum = char:FindFirstChildOfClass("Humanoid")
    local animator = hum and hum:FindFirstChildOfClass("Animator")
    if animator then
        for _, obj in ipairs(knife:GetDescendants()) do
            if obj:IsA("Animation") and obj.Name:lower():find("throw") then
                local track = animator:LoadAnimation(obj)
                track:Play()
                break
            end
        end
    end
    task.wait(0.1)

    local events = knife:FindFirstChild("Events")
    local kt = events and events:FindFirstChild("KnifeThrown")
    if kt and kt:IsA("RemoteEvent") then
        pcall(function() kt:FireServer(CFrame.new(myHRP.Position), CFrame.new(pred)) end)
        return true, "Knife thrown at " .. closest.Name
    end
    return false, "No KnifeThrown remote"
end

addButton("Combat", "Knife Throw Closest (1x)", function()
    local ok, msg = knifeThrowClosest()
    print("Rex Hub:", msg)
end)

local autoKnifeOn = false
addToggle("Combat", "Auto Knife Throw Closest", function(s) autoKnifeOn = s end)
task.spawn(function()
    while task.wait(2) do
        if autoKnifeOn then pcall(knifeThrowClosest) end
    end
end)

local noclipOn = false
addToggle("Movement", "Noclip", function(s)
    noclipOn = s
    if s then
        task.spawn(function()
            while noclipOn do
                task.wait()
                if LocalPlayer.Character then
                    for _, part in ipairs(LocalPlayer.Character:GetDescendants()) do
                        if part:IsA("BasePart") then part.CanCollide = false end
                    end
                end
            end
        end)
    end
end)

local speedOn, speedVal = false, 16
addToggle("Movement", "Speed", function(s) speedOn = s end)
addButton("Movement", "Speed +10", function()
    speedVal = math.min(150, speedVal + 10)
    print("Rex Hub: Speed =", speedVal)
end)
addButton("Movement", "Speed -10", function()
    speedVal = math.max(16, speedVal - 10)
    print("Rex Hub: Speed =", speedVal)
end)
RunService.RenderStepped:Connect(function()
    if speedOn and LocalPlayer.Character then
        local hum = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum.WalkSpeed = speedVal end
    end
end)

local jumpOn, jumpVal = false, 50
addToggle("Movement", "Jump Power", function(s) jumpOn = s end)
addButton("Movement", "Jump +50", function()
    jumpVal = math.min(300, jumpVal + 50)
    print("Rex Hub: Jump =", jumpVal)
end)
RunService.RenderStepped:Connect(function()
    if jumpOn and LocalPlayer.Character then
        local hum = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum.JumpPower = jumpVal end
    end
end)

local flyOn, flySpeed = false, 50
local flyBV, flyBG
addToggle("Movement", "Fly", function(s)
    flyOn = s
    local char = LocalPlayer.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not hrp or not hum then return end
    if s then
        hum.PlatformStand = true
        flyBV = Instance.new("BodyVelocity", hrp)
        flyBV.MaxForce = Vector3.new(1e5, 1e5, 1e5)
        flyBV.Velocity = Vector3.zero
        flyBG = Instance.new("BodyGyro", hrp)
        flyBG.MaxTorque = Vector3.new(1e5, 1e5, 1e5)
        flyBG.P = 1e4
    else
        hum.PlatformStand = false
        if flyBV then flyBV:Destroy() end
        if flyBG then flyBG:Destroy() end
    end
end)
RunService.RenderStepped:Connect(function()
    if flyOn and LocalPlayer.Character then
        local hrp = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        local hum = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hrp and hum then
            local moveDir = hum.MoveDirection
            if flyBV then flyBV.Velocity = moveDir * flySpeed end
            if flyBG then flyBG.CFrame = workspace.CurrentCamera.CFrame end
        end
    end
end)

local antiVoidOn = false
local lastPos = Vector3.new(0, 50, 0)
addToggle("Movement", "Anti-Void", function(s) antiVoidOn = s end)
RunService.Heartbeat:Connect(function()
    if not antiVoidOn then return end
    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    if hrp.Position.Y < -50 then
        hrp.CFrame = CFrame.new(lastPos)
    else
        lastPos = hrp.Position
    end
end)

addButton("Movement", "Teleport Lobby", function()
    local lobby = workspace:FindFirstChild("Lobby")
    if lobby and LocalPlayer.Character then
        local spawns = lobby:FindFirstChild("Spawns")
        local list = spawns and spawns:GetChildren() or {}
        if #list > 0 then LocalPlayer.Character:MoveTo(list[1].Position) end
    end
end)

addButton("Movement", "Teleport Map", function()
    for _, o in ipairs(workspace:GetChildren()) do
        if o:FindFirstChild("CoinContainer") and o:FindFirstChild("Spawns") then
            local spawns = o.Spawns
            local list = spawns:GetChildren()
            if #list > 0 then
                LocalPlayer.Character:MoveTo(list[math.random(1, #list)].Position)
            end
            break
        end
    end
end)

local antiAfkOn = false
LocalPlayer.Idled:Connect(function()
    if antiAfkOn then
        local VirtualUser = game:GetService("VirtualUser")
        VirtualUser:CaptureController()
        VirtualUser:ClickButton2(Vector2.new())
    end
end)
addToggle("Config", "Anti-AFK", function(s) antiAfkOn = s end)

local showRoleOn = false
addToggle("Config", "Show Role", function(s) showRoleOn = s end)

local RoleGui = Instance.new("ScreenGui")
RoleGui.Name = "RexRole"
RoleGui.ResetOnSpawn = false
RoleGui.Parent = PlayerGui
local RoleLbl = Instance.new("TextLabel")
RoleLbl.Size = UDim2.fromOffset(200, 30)
RoleLbl.Position = UDim2.new(0.5, -100, 0, 10)
RoleLbl.BackgroundTransparency = 1
RoleLbl.Text = ""
RoleLbl.TextColor3 = Color3.fromRGB(255, 255, 255)
RoleLbl.Font = Enum.Font.GothamBlack
RoleLbl.TextSize = 18
RoleLbl.Parent = RoleGui

task.spawn(function()
    while task.wait(0.5) do
        if showRoleOn then
            local r = getRole(LocalPlayer)
            RoleLbl.Text = "Role: " .. (r or "?")
            RoleLbl.TextColor3 = r == "Murderer" and Color3.fromRGB(255, 0, 0)
                or r == "Sheriff" and Color3.fromRGB(0, 150, 255)
                or Color3.fromRGB(0, 255, 0)
        else
            RoleLbl.Text = ""
        end
    end
end)

local FloatGui = Instance.new("ScreenGui")
FloatGui.Name = "RexFloat"
FloatGui.ResetOnSpawn = false
FloatGui.Parent = PlayerGui

local FloatBtn = Instance.new("TextButton")
FloatBtn.Size = UDim2.fromOffset(46, 46)
FloatBtn.Position = UDim2.fromOffset(16, 16)
FloatBtn.BackgroundColor3 = Color3.fromRGB(200, 20, 20)
FloatBtn.Text = "R"
FloatBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
FloatBtn.Font = Enum.Font.GothamBlack
FloatBtn.TextSize = 20
FloatBtn.Parent = FloatGui
Instance.new("UICorner", FloatBtn).CornerRadius = UDim.new(1, 0)

FloatBtn.MouseButton1Click:Connect(function()
    Main.Visible = not Main.Visible
end)

local ActionGui = Instance.new("ScreenGui")
ActionGui.Name = "RexAction"
ActionGui.ResetOnSpawn = false
ActionGui.Parent = PlayerGui

local ActionBtn = Instance.new("TextButton")
ActionBtn.Size = UDim2.fromOffset(64, 64)
ActionBtn.Position = UDim2.new(1, -90, 0.6, 0)
ActionBtn.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
ActionBtn.Text = ""
ActionBtn.AutoButtonColor = false
ActionBtn.Parent = ActionGui
Instance.new("UICorner", ActionBtn).CornerRadius = UDim.new(1, 0)

local ActionStroke = Instance.new("UIStroke", ActionBtn)
ActionStroke.Thickness = 2
ActionStroke.Color = Color3.fromRGB(200, 20, 20)

local StrokeGrad = Instance.new("UIGradient", ActionStroke)
StrokeGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 40, 40)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(120, 0, 0))
})
StrokeGrad.Rotation = 45

local InnerBg = Instance.new("Frame")
InnerBg.Size = UDim2.fromScale(1, 1)
InnerBg.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
InnerBg.BackgroundTransparency = 0.85
InnerBg.BorderSizePixel = 0
InnerBg.Parent = ActionBtn
Instance.new("UICorner", InnerBg).CornerRadius = UDim.new(1, 0)

local InnerGrad = Instance.new("UIGradient", InnerBg)
InnerGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(40, 40, 48)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(18, 18, 22))
})
InnerGrad.Rotation = 90

local Crosshair = Instance.new("Frame")
Crosshair.Size = UDim2.fromScale(0.5, 0.5)
Crosshair.Position = UDim2.fromScale(0.5, 0.5)
Crosshair.AnchorPoint = Vector2.new(0.5, 0.5)
Crosshair.BackgroundTransparency = 1
Crosshair.Parent = ActionBtn

local OuterCircle = Instance.new("Frame")
OuterCircle.Size = UDim2.fromScale(1, 1)
OuterCircle.Position = UDim2.fromScale(0.5, 0.5)
OuterCircle.AnchorPoint = Vector2.new(0.5, 0.5)
OuterCircle.BackgroundTransparency = 1
OuterCircle.Parent = Crosshair
Instance.new("UICorner", OuterCircle).CornerRadius = UDim.new(1, 0)

local OuterStroke = Instance.new("UIStroke", OuterCircle)
OuterStroke.Color = Color3.fromRGB(255, 60, 60)
OuterStroke.Thickness = 2

local CenterDot = Instance.new("Frame")
CenterDot.Size = UDim2.fromOffset(4, 4)
CenterDot.Position = UDim2.fromScale(0.5, 0.5)
CenterDot.AnchorPoint = Vector2.new(0.5, 0.5)
CenterDot.BackgroundColor3 = Color3.fromRGB(255, 60, 60)
CenterDot.BorderSizePixel = 0
CenterDot.Parent = Crosshair
Instance.new("UICorner", CenterDot).CornerRadius = UDim.new(1, 0)

local function makeLine(size, pos, anchor)
    local line = Instance.new("Frame")
    line.Size = size
    line.Position = pos
    line.AnchorPoint = anchor
    line.BackgroundColor3 = Color3.fromRGB(255, 60, 60)
    line.BorderSizePixel = 0
    line.Parent = Crosshair
    return line
end

makeLine(UDim2.fromOffset(2, 7), UDim2.fromScale(0.5, 0), Vector2.new(0.5, 0))
makeLine(UDim2.fromOffset(2, 7), UDim2.fromScale(0.5, 1), Vector2.new(0.5, 1))
makeLine(UDim2.fromOffset(7, 2), UDim2.fromScale(0, 0.5), Vector2.new(0, 0.5))
makeLine(UDim2.fromOffset(7, 2), UDim2.fromScale(1, 0.5), Vector2.new(1, 0.5))

local Ripple = Instance.new("Frame")
Ripple.Size = UDim2.fromOffset(64, 64)
Ripple.Position = UDim2.fromScale(0.5, 0.5)
Ripple.AnchorPoint = Vector2.new(0.5, 0.5)
Ripple.BackgroundColor3 = Color3.fromRGB(255, 60, 60)
Ripple.BackgroundTransparency = 1
Ripple.BorderSizePixel = 0
Ripple.Parent = ActionBtn
Instance.new("UICorner", Ripple).CornerRadius = UDim.new(1, 0)

local function playRipple()
    Ripple.Size = UDim2.fromOffset(8, 8)
    Ripple.BackgroundTransparency = 0.5
    TweenService:Create(Ripple, TweenInfo.new(0.35, Enum.EasingStyle.Quad), {
        Size = UDim2.fromOffset(90, 90),
        BackgroundTransparency = 1
    }):Play()
end

local actDragging, actDragStart, actStartPos, actMoved
ActionBtn.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        actDragging = true
        actMoved = false
        actDragStart = input.Position
        actStartPos = ActionBtn.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                actDragging = false
            end
        end)
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if actDragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - actDragStart
        if math.abs(delta.X) > 6 or math.abs(delta.Y) > 6 then
            actMoved = true
        end
        if actMoved then
            ActionBtn.Position = UDim2.new(
                actStartPos.X.Scale, actStartPos.X.Offset + delta.X,
                actStartPos.Y.Scale, actStartPos.Y.Offset + delta.Y
            )
        end
    end
end)

ActionBtn.MouseButton1Click:Connect(function()
    if actMoved then
        actMoved = false
        return
    end
    playRipple()
    if souXerife() then
        shootMurderer()
    elseif souAssassino() then
        knifeThrowClosest()
    else
        print("Rex Hub: You are Innocent")
    end
end)

addButton("Config", "Destroy Script", function()
    MainGui:Destroy()
    RoleGui:Destroy()
    FloatGui:Destroy()
    ActionGui:Destroy()
    noclipOn = false
    speedOn = false
    flyOn = false
    autoShootOn = false
    autoKnifeOn = false
    antiKnifeOn = false
    antiVoidOn = false
    antiAfkOn = false
end)
