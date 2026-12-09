-- ==========================================
-- REX HUB v2 | FLUENT UI + FUNÇÕES DO REDZ-NOOB
-- ==========================================

local Fluent = loadstring(game:HttpGet("https://github.com/ActualMasterOogway/Fluent-Renewed/releases/latest/download/Fluent.luau", true))()
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

-- ==========================================
-- 1. TRANSIÇÃO (FADE TO BLACK)
-- ==========================================
local ScreenGuiLoad = Instance.new("ScreenGui")
ScreenGuiLoad.Name = "RexHubLoad"
ScreenGuiLoad.IgnoreGuiInset = true
ScreenGuiLoad.DisplayOrder = 999
ScreenGuiLoad.Parent = PlayerGui

local BlackScreen = Instance.new("Frame")
BlackScreen.Size = UDim2.new(1, 0, 1, 0)
BlackScreen.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
BlackScreen.BackgroundTransparency = 0
BlackScreen.Parent = ScreenGuiLoad

local TitleLoad = Instance.new("TextLabel")
TitleLoad.Size = UDim2.new(1, 0, 0, 60)
TitleLoad.Position = UDim2.new(0, 0, 0.5, -30)
TitleLoad.BackgroundTransparency = 1
TitleLoad.Text = "REX HUB"
TitleLoad.TextColor3 = Color3.fromRGB(255, 50, 50)
TitleLoad.Font = Enum.Font.GothamBlack
TitleLoad.TextSize = 60
TitleLoad.TextTransparency = 1
TitleLoad.Parent = BlackScreen

local UIStrokeLoad = Instance.new("UIStroke")
UIStrokeLoad.Color = Color3.fromRGB(255, 255, 255)
UIStrokeLoad.Thickness = 2
UIStrokeLoad.Transparency = 1
UIStrokeLoad.Parent = TitleLoad

task.spawn(function()
    task.wait(0.5)
    TweenService:Create(TitleLoad, TweenInfo.new(1, Enum.EasingStyle.Back), {TextTransparency = 0}):Play()
    TweenService:Create(UIStrokeLoad, TweenInfo.new(1), {Transparency = 0}):Play()
    task.wait(2)
    TweenService:Create(BlackScreen, TweenInfo.new(1), {BackgroundTransparency = 1}):Play()
    TweenService:Create(TitleLoad, TweenInfo.new(0.5), {TextTransparency = 1}):Play()
    TweenService:Create(UIStrokeLoad, TweenInfo.new(0.5), {Transparency = 1}):Play()
    task.wait(1)
    ScreenGuiLoad:Destroy()
end)

-- ==========================================
-- 2. MENU FLUENT
-- ==========================================
local Window = Fluent:CreateWindow({
    Title = " REX HUB | MM2 ",
    SubTitle = "by Você",
    TabWidth = 160,
    Size = UDim2.fromOffset(550, 420),
    Acrylic = true,
    Theme = "Dark",
    MinimizeKey = Enum.KeyCode.LeftControl
})

local Tabs = {
    Main = Window:AddTab({ Title = "Principal", Icon = "home" }),
    Visual = Window:AddTab({ Title = "Visual", Icon = "eye" }),
    Combat = Window:AddTab({ Title = "Combate", Icon = "sword" }),
    Config = Window:AddTab({ Title = "Config", Icon = "settings" })
}

-- ==========================================
-- 3. IDENTIFICAR PAPÉIS (REDZ-NOOB)
-- ==========================================
local function temFerramenta(p, nomes)
    if not p then return false end
    local char = p.Character
    local backpack = p:FindFirstChild("Backpack")
    if char then
        for _, nome in ipairs(nomes) do
            if char:FindFirstChild(nome) then return true end
        end
        for _, obj in ipairs(char:GetChildren()) do
            if obj:IsA("Tool") then
                for _, nome in ipairs(nomes) do
                    if obj.Name:lower():find(nome:lower()) then return true end
                end
            end
        end
    end
    if backpack then
        for _, nome in ipairs(nomes) do
            if backpack:FindFirstChild(nome) then return true end
        end
        for _, obj in ipairs(backpack:GetChildren()) do
            if obj:IsA("Tool") then
                for _, nome in ipairs(nomes) do
                    if obj.Name:lower():find(nome:lower()) then return true end
                end
            end
        end
    end
    return false
end

local function getRole(p)
    if not p or not p.Character then return nil end
    if temFerramenta(p, {"Knife", "Faca"}) then return "Murderer" end
    if temFerramenta(p, {"Gun", "Revolver", "Pistol"}) then return "Sheriff" end
    return "Innocent"
end

local function getMurderer()
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character and getRole(p) == "Murderer" then return p end
    end
end

local function getSheriff()
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character and getRole(p) == "Sheriff" then return p end
    end
end

-- ==========================================
-- 4. ESP SEPARADO (REDZ-NOOB)
-- ==========================================
local espMurderer = false
local espSheriff = false
local espInnocent = false
local espGun = false
local espCoins = false

local CORES = {
    Murderer = Color3.fromRGB(255, 0, 0),
    Sheriff = Color3.fromRGB(0, 150, 255),
    Innocent = Color3.fromRGB(0, 255, 0),
    Gun = Color3.fromRGB(255, 220, 0),
    Coin = Color3.fromRGB(255, 180, 0),
}

task.spawn(function()
    while task.wait(0.4) do
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and p.Character then
                local char = p.Character
                local role = getRole(p)
                local deveTer = false
                local cor = nil
                local nomeH = nil
                
                if espMurderer and role == "Murderer" then
                    deveTer, cor, nomeH = true, CORES.Murderer, "RexESP_Murderer"
                elseif espSheriff and role == "Sheriff" then
                    deveTer, cor, nomeH = true, CORES.Sheriff, "RexESP_Sheriff"
                elseif espInnocent and role == "Innocent" then
                    deveTer, cor, nomeH = true, CORES.Innocent, "RexESP_Innocent"
                end
                
                for _, h in ipairs(char:GetChildren()) do
                    if h.Name:match("^RexESP_") and h.Name ~= nomeH then
                        h:Destroy()
                    end
                end
                
                if deveTer then
                    if not char:FindFirstChild(nomeH) then
                        local h = Instance.new("Highlight")
                        h.Name = nomeH
                        h.Adornee = char
                        h.FillColor = cor
                        h.OutlineColor = cor
                        h.FillTransparency = 0.5
                        h.OutlineTransparency = 0
                        h.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                        h.Parent = char
                    end
                end
            end
        end
    end
end)

-- ESP Arma Caída
task.spawn(function()
    while task.wait(0.5) do
        if espGun then
            for _, obj in ipairs(workspace:GetDescendants()) do
                if obj:IsA("BasePart") and (obj.Name == "GunDrop" or obj.Name == "DroppedGun") then
                    if not obj:FindFirstChild("RexESP_Gun") then
                        local h = Instance.new("Highlight")
                        h.Name = "RexESP_Gun"
                        h.Adornee = obj
                        h.FillColor = CORES.Gun
                        h.OutlineColor = CORES.Gun
                        h.FillTransparency = 0.3
                        h.OutlineTransparency = 0
                        h.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                        h.Parent = obj
                    end
                end
            end
        else
            for _, obj in ipairs(workspace:GetDescendants()) do
                local h = obj:FindFirstChild("RexESP_Gun")
                if h then h:Destroy() end
            end
        end
    end
end)

-- ESP Moedas
task.spawn(function()
    while task.wait(0.5) do
        if espCoins then
            for _, obj in ipairs(workspace:GetDescendants()) do
                if obj:IsA("BasePart") and (obj.Name == "Coin" or obj.Name == "Coin_Server") then
                    if not obj:FindFirstChild("RexESP_Coin") then
                        local h = Instance.new("Highlight")
                        h.Name = "RexESP_Coin"
                        h.Adornee = obj
                        h.FillColor = CORES.Coin
                        h.OutlineColor = CORES.Coin
                        h.FillTransparency = 0.4
                        h.OutlineTransparency = 0
                        h.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                        h.Parent = obj
                    end
                end
            end
        else
            for _, obj in ipairs(workspace:GetDescendants()) do
                local h = obj:FindFirstChild("RexESP_Coin")
                if h then h:Destroy() end
            end
        end
    end
end)

-- Botões de ESP na Aba Visual
Tabs.Visual:AddToggle("ESPMurd", {
    Title = "ESP Assassino (Vermelho)",
    Default = false,
    Callback = function(state) espMurderer = state end
})
Tabs.Visual:AddToggle("ESPSher", {
    Title = "ESP Xerife (Azul)",
    Default = false,
    Callback = function(state) espSheriff = state end
})
Tabs.Visual:AddToggle("ESPInno", {
    Title = "ESP Inocente (Verde)",
    Default = false,
    Callback = function(state) espInnocent = state end
})
Tabs.Visual:AddToggle("ESPGun", {
    Title = "ESP Arma Caída",
    Default = false,
    Callback = function(state) espGun = state end
})
Tabs.Visual:AddToggle("ESPCoins", {
    Title = "ESP Moedas",
    Default = false,
    Callback = function(state) espCoins = state end
})

-- ==========================================
-- 5. AUTO SHOOT (SHERIFF) - REDZ-NOOB
-- ==========================================
local autoShootEnabled = false

local function souXerife()
    return getRole(LocalPlayer) == "Sheriff"
end

local function atirarNoAssassino()
    if not souXerife() then return end
    local murder = getMurderer()
    if not murder or not murder.Character then return end
    local char = LocalPlayer.Character
    if not char then return end
    local gun = char:FindFirstChild("Gun")
    if not gun then
        local bp = LocalPlayer:FindFirstChild("Backpack")
        if bp then
            local gunBp = bp:FindFirstChild("Gun")
            if gunBp then
                local hum = char:FindFirstChildOfClass("Humanoid")
                if hum then hum:EquipTool(gunBp) end
                task.wait(0.1)
                gun = char:FindFirstChild("Gun")
            end
        end
    end
    if not gun then return end
    local mHRP = murder.Character:FindFirstChild("HumanoidRootPart")
    local myHRP = char:FindFirstChild("HumanoidRootPart")
    if not mHRP or not myHRP then return end
    local vel = mHRP.AssemblyLinearVelocity
    local dist = (mHRP.Position - myHRP.Position).Magnitude
    local pred = mHRP.Position + (vel * (dist / 100))
    local shoot = gun:FindFirstChild("Shoot")
    if shoot and shoot:IsA("RemoteEvent") then
        pcall(function() shoot:FireServer(CFrame.new(myHRP.Position), CFrame.new(pred)) end)
        return
    end
    local knifeLocal = gun:FindFirstChild("KnifeLocal")
    if knifeLocal then
        local cb = knifeLocal:FindFirstChild("CreateBeam")
        if cb then
            local rf = cb:FindFirstChild("RemoteFunction")
            if rf then
                pcall(function() rf:InvokeServer(1, pred, "AH2") end)
            end
        end
    end
end

Tabs.Combat:AddToggle("AutoShoot", {
    Title = "Auto Atirar (Xerife)",
    Default = false,
    Callback = function(state)
        autoShootEnabled = state
        if state then
            task.spawn(function()
                while autoShootEnabled do
                    task.wait(0.1)
                    pcall(atirarNoAssassino)
                end
            end)
        end
    end
})

Tabs.Combat:AddButton({
    Title = "Atirar no Assassino (1x)",
    Callback = function()
        if not souXerife() then
            Fluent:Notify({ Title = "Erro", Content = "Você não é Xerife!", Duration = 3 })
            return
        end
        atirarNoAssassino()
        Fluent:Notify({ Title = "Sucesso", Content = "Atirou!", Duration = 3 })
    end
})

-- ==========================================
-- 6. AUTO KNIFE (ASSASSINO) - REDZ-NOOB
-- ==========================================
local autoKnifeEnabled = false

local function souAssassino()
    return getRole(LocalPlayer) == "Murderer"
end

local function jogarFaca()
    if not souAssassino() then
        Fluent:Notify({ Title = "Erro", Content = "Você não é Assassino!", Duration = 3 })
        return
    end
    local char = LocalPlayer.Character
    if not char then return end
    local knife = char:FindFirstChild("Knife")
    if not knife then
        local bp = LocalPlayer:FindFirstChild("Backpack")
        if bp then
            local kb = bp:FindFirstChild("Knife")
            if kb then
                local hum = char:FindFirstChildOfClass("Humanoid")
                if hum then hum:EquipTool(kb) end
                task.wait(0.15)
                knife = char:FindFirstChild("Knife")
            end
        end
    end
    if not knife then
        Fluent:Notify({ Title = "Erro", Content = "Sem faca!", Duration = 3 })
        return
    end
    local maisProximo, distMenor = nil, math.huge
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character then
            local pRoot = p.Character:FindFirstChild("HumanoidRootPart")
            local myRoot = char:FindFirstChild("HumanoidRootPart")
            if pRoot and myRoot then
                local d = (pRoot.Position - myRoot.Position).Magnitude
                if d < distMenor then
                    maisProximo, distMenor = p, d
                end
            end
        end
    end
    if not maisProximo then
        Fluent:Notify({ Title = "Erro", Content = "Ninguém por perto!", Duration = 3 })
        return
    end
    local tHRP = maisProximo.Character:FindFirstChild("HumanoidRootPart")
    local myHRP = char:FindFirstChild("HumanoidRootPart")
    if not tHRP or not myHRP then return end
    local pred = tHRP.Position + (tHRP.AssemblyLinearVelocity * 0.3)
    local events = knife:FindFirstChild("Events")
    if events then
        local kt = events:FindFirstChild("KnifeThrown")
        if kt and kt:IsA("RemoteEvent") then
            pcall(function() kt:FireServer(CFrame.new(myHRP.Position), CFrame.new(pred)) end)
            Fluent:Notify({ Title = "Sucesso", Content = "Faca jogada em " .. maisProximo.Name, Duration = 3 })
            return
        end
    end
    local throw = knife:FindFirstChild("Throw")
    if throw and throw:IsA("RemoteEvent") then
        pcall(function() throw:FireServer(CFrame.new(myHRP.Position), CFrame.new(pred)) end)
        Fluent:Notify({ Title = "Sucesso", Content = "Faca jogada em " .. maisProximo.Name, Duration = 3 })
    end
end

Tabs.Combat:AddToggle("AutoKnife", {
    Title = "Auto Jogar Faca (Assassino)",
    Default = false,
    Callback = function(state)
        autoKnifeEnabled = state
        if state then
            task.spawn(function()
                while autoKnifeEnabled do
                    task.wait(2)
                    pcall(jogarFaca)
                end
            end)
        end
    end
})

Tabs.Combat:AddButton({
    Title = "Jogar Faca (1x)",
    Callback = function()
        jogarFaca()
    end
})

-- ==========================================
-- 7. AIMBOT DE CÂMERA (REDZ-NOOB)
-- ==========================================
local aimbotEnabled = false

RunService.RenderStepped:Connect(function()
    if not aimbotEnabled then return end
    local murder = getMurderer()
    if not murder or not murder.Character then return end
    local mHRP = murder.Character:FindFirstChild("HumanoidRootPart") or murder.Character:FindFirstChild("Head")
    if not mHRP then return end
    local cam = workspace.CurrentCamera
    cam.CFrame = CFrame.new(cam.CFrame.Position, mHRP.Position)
end)

Tabs.Combat:AddToggle("AimbotCam", {
    Title = "Aimbot (Câmera Trava)",
    Default = false,
    Callback = function(state) aimbotEnabled = state end
})

-- ==========================================
-- 8. COMBOS (REDZ-NOOB)
-- ==========================================
Tabs.Combat:AddButton({
    Title = "⚡ Atirar + Colar (Xerife)",
    Callback = function()
        if not souXerife() then
            Fluent:Notify({ Title = "Erro", Content = "Você não é Xerife!", Duration = 3 })
            return
        end
        local murder = getMurderer()
        if not murder then
            Fluent:Notify({ Title = "Erro", Content = "Sem assassino!", Duration = 3 })
            return
        end
        local myChar = LocalPlayer.Character
        if not myChar then return end
        local myHRP = myChar:FindFirstChild("HumanoidRootPart")
        local mHRP = murder.Character and murder.Character:FindFirstChild("HumanoidRootPart")
        if myHRP and mHRP then
            myHRP.CFrame = mHRP.CFrame + Vector3.new(0, 2, 2)
            task.wait(0.1)
            for i = 1, 5 do
                atirarNoAssassino()
                task.wait(0.15)
            end
            Fluent:Notify({ Title = "Combo", Content = "Executado!", Duration = 3 })
        end
    end
})

Tabs.Combat:AddButton({
    Title = "🗡️ Faca + Colar (Assassino)",
    Callback = function()
        if not souAssassino() then
            Fluent:Notify({ Title = "Erro", Content = "Você não é Assassino!", Duration = 3 })
            return
        end
        local char = LocalPlayer.Character
        if not char then return end
        local myHRP = char:FindFirstChild("HumanoidRootPart")
        if not myHRP then return end
        local closest, dist = nil, math.huge
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and p.Character then
                local pRoot = p.Character:FindFirstChild("HumanoidRootPart")
                if pRoot then
                    local d = (pRoot.Position - myHRP.Position).Magnitude
                    if d < dist then
                        closest, dist = p, d
                    end
                end
            end
        end
        if closest then
            myHRP.CFrame = closest.Character.HumanoidRootPart.CFrame + Vector3.new(0, 2, 2)
            task.wait(0.1)
            jogarFaca()
        end
    end
})

-- ==========================================

-- 9. BOTÃO FLUTUANTE (REABRIR MENU)
-- ==========================================
local ScreenGuiBtn = Instance.new("ScreenGui")
ScreenGuiBtn.Name = "RexHubBtn"
ScreenGuiBtn.ResetOnSpawn = false
ScreenGuiBtn.Parent = PlayerGui

local ToggleBtn = Instance.new("TextButton")
ToggleBtn.Size = UDim2.fromOffset(50, 50)
ToggleBtn.Position = UDim2.fromOffset(20, 20)
ToggleBtn.BackgroundColor3 = Color3.fromRGB(255, 140, 0)
ToggleBtn.Text = "🎃"
ToggleBtn.TextScaled = true
ToggleBtn.Font = Enum.Font.GothamBold
ToggleBtn.Parent = ScreenGuiBtn
Instance.new("UICorner", ToggleBtn).CornerRadius = UDim.new(1, 0)
local UIStrokeBtn = Instance.new("UIStroke")
UIStrokeBtn.Color = Color3.fromRGB(0, 0, 0)
UIStrokeBtn.Thickness = 2
UIStrokeBtn.Parent = ToggleBtn

local dragging, dragInput, dragStart, startPos
local dragMoved = false
local DRAG_THRESHOLD = 6

ToggleBtn.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragMoved = false
        dragStart = input.Position
        startPos = ToggleBtn.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then dragging = false end
        end)
    end
end)
ToggleBtn.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then dragInput = input end
end)
UserInputService.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        local delta = input.Position - dragStart
        if math.abs(delta.X) > DRAG_THRESHOLD or math.abs(delta.Y) > DRAG_THRESHOLD then dragMoved = true end
        if dragMoved then
            ToggleBtn.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end
end)
ToggleBtn.MouseButton1Click:Connect(function()
    if dragMoved then dragMoved = false return end
    if Window.Toggle then Window:Toggle() end
end)

-- ==========================================

-- ==========================================
-- PARTE 2: MOVIMENTO, UTILIDADES E FARM
-- ==========================================

local noclipEnabled = false
local speedEnabled = false
local speedValue = 16
local infJumpEnabled = false
local flyEnabled = false
local flySpeed = 50
local autoFarmCoins = false

-- ==========================================
-- 1. NOCLIP (Atravessar Paredes)
-- ==========================================
Tabs.Main:AddToggle("NoclipToggle", {
    Title = "Noclip",
    Default = false,
    Callback = function(state)
        noclipEnabled = state
        if state then
            task.spawn(function()
                while noclipEnabled do
                    task.wait()
                    if LocalPlayer.Character then
                        for _, part in ipairs(LocalPlayer.Character:GetDescendants()) do
                            if part:IsA("BasePart") then
                                part.CanCollide = false
                            end
                        end
                    end
                end
            end)
        end
    end
})

-- ==========================================
-- 2. VELOCIDADE (WalkSpeed)
-- ==========================================
Tabs.Main:AddToggle("SpeedToggle", {
    Title = "Loop de Velocidade",
    Default = false,
    Callback = function(state) speedEnabled = state end
})

Tabs.Main:AddSlider("SpeedSlider", {
    Title = "Velocidade",
    Default = 16,
    Min = 16,
    Max = 150,
    Rounding = 0,
    Callback = function(value) speedValue = value end
})

RunService.RenderStepped:Connect(function()
    if speedEnabled and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
        LocalPlayer.Character.Humanoid.WalkSpeed = speedValue
    end
end)

-- ==========================================
-- 3. PULO INFINITO
-- ==========================================
Tabs.Main:AddToggle("InfJumpToggle", {
    Title = "Pulo Infinito",
    Default = false,
    Callback = function(state) infJumpEnabled = state end
})

UserInputService.JumpRequest:Connect(function()
    if infJumpEnabled and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
        LocalPlayer.Character.Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
    end
end)

-- ==========================================
-- 4. FLY (Voar)
-- ==========================================
local flyBodyVelocity, flyBodyGyro

local function toggleFly(state)
    flyEnabled = state
    local char = LocalPlayer.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    local hum = char:FindFirstChild("Humanoid")
    if not hrp or not hum then return end

    if state then
        hum.PlatformStand = true
        flyBodyVelocity = Instance.new("BodyVelocity", hrp)
        flyBodyVelocity.MaxForce = Vector3.new(1e5, 1e5, 1e5)
        flyBodyVelocity.Velocity = Vector3.zero

        flyBodyGyro = Instance.new("BodyGyro", hrp)
        flyBodyGyro.MaxTorque = Vector3.new(1e5, 1e5, 1e5)
        flyBodyGyro.P = 1e4
    else
        hum.PlatformStand = false
        if flyBodyVelocity then flyBodyVelocity:Destroy() end
        if flyBodyGyro then flyBodyGyro:Destroy() end
    end
end

Tabs.Main:AddToggle("FlyToggle", {
    Title = "Ativar Fly",
    Default = false,
    Callback = function(state) toggleFly(state) end
})

Tabs.Main:AddSlider("FlySpeedSlider", {
    Title = "Velocidade do Fly",
    Default = 50,
    Min = 10,
    Max = 200,
    Rounding = 0,
    Callback = function(value) flySpeed = value end
})

RunService.RenderStepped:Connect(function()
    if flyEnabled and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
        local hrp = LocalPlayer.Character.HumanoidRootPart
        local camera = workspace.CurrentCamera
        local moveDir = LocalPlayer.Character.Humanoid.MoveDirection
        
        if flyBodyVelocity then
            flyBodyVelocity.Velocity = moveDir * flySpeed
        end
        if flyBodyGyro then
            flyBodyGyro.CFrame = camera.CFrame
        end
    end
end)

-- ==========================================
-- 5. ANTI-VOID (Não cair no vazio)
-- ==========================================
local antiVoidEnabled = false
local antiVoidPos = nil

Tabs.Main:AddToggle("AntiVoid", {
    Title = "Anti-Void",
    Default = false,
    Callback = function(state) antiVoidEnabled = state end
})

RunService.Heartbeat:Connect(function()
    if antiVoidEnabled and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
        local hrp = LocalPlayer.Character.HumanoidRootPart
        if hrp.Position.Y < -50 then
            if antiVoidPos then
                hrp.CFrame = CFrame.new(antiVoidPos)
            else
                hrp.CFrame = CFrame.new(0, 50, 0)
            end
        else
            antiVoidPos = hrp.Position
        end
    end
end)

-- ==========================================
-- 6. AUTO FARM DE MOEDAS (Tween)
-- ==========================================
local function getMap()
    for _, o in ipairs(workspace:GetChildren()) do
        if o:FindFirstChild("CoinContainer") and o:FindFirstChild("Spawns") then return o end
    end
end

Tabs.Main:AddToggle("Farm", {
    Title = "Auto Coletar Moedas",
    Default = false,
    Callback = function(state)
        autoFarmCoins = state
        if state then
            task.spawn(function()
                while autoFarmCoins do
                    task.wait(0.1)
                    local map = getMap()
                    if map and map:FindFirstChild("CoinContainer") and LocalPlayer.Character then
                        local coins = map.CoinContainer:GetChildren()
                        if #coins > 1 then
                            local hrp = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                            if hrp then
                                local distance = (hrp.Position - coins[1].Position).Magnitude
                                local tween = TweenService:Create(hrp, TweenInfo.new(distance * 0.05), {CFrame = coins[1].CFrame})
                                tween:Play()
                                tween.Completed:Wait()
                                coins[1]:Destroy()
                            end
                        end
                    end
                end
            end)
        end
    end
})

-- ==========================================
-- 7. ANTI-AFK
-- ==========================================
Tabs.Config:AddButton({
    Title = "Ativar Anti-AFK",
    Description = "Impede kick por inatividade",
    Callback = function()
        local VirtualUser = game:GetService("VirtualUser")
        LocalPlayer.Idled:Connect(function()
            VirtualUser:CaptureController()
            VirtualUser:ClickButton2(Vector2.new())
            Fluent:Notify({ Title = "Anti-AFK", Content = "Você foi movido para não ser kickado!", Duration = 3 })
        end)
        Fluent:Notify({ Title = "Anti-AFK", Content = "Ativado com sucesso.", Duration = 3 })
    end
})

-- ==========================================
-- PARTE 3: COMBATE AVANÇADO E FINALIZAÇÃO
-- ==========================================

-- ==========================================
-- 1. FLING (Arremessar Jogador)
-- ==========================================
Tabs.Combat:AddInput("FlingTarget", {
    Title = "Nome do Jogador",
    Placeholder = "Digite o nome para arremessar...",
    Callback = function(text)
        local target = Players:FindFirstChild(text)
        if target and target.Character and target.Character:FindFirstChild("HumanoidRootPart") then
            local targetHrp = target.Character.HumanoidRootPart
            local myHrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
            
            if myHrp then
                -- Vai para cima do jogador
                myHrp.CFrame = targetHrp.CFrame
                task.wait(0.1)
                
                -- Aplica a velocidade absurda para flingar
                for _, part in ipairs(target.Character:GetDescendants()) do
                    if part:IsA("BasePart") then
                        part.AssemblyAngularVelocity = Vector3.new(9e8, 9e8, 9e8)
                    end
                end
                Fluent:Notify({ Title = "Fling", Content = text .. " foi arremessado!", Duration = 3 })
            end
        else
            Fluent:Notify({ Title = "Erro", Content = "Jogador não encontrado.", Duration = 3 })
        end
    end
})

-- ==========================================
-- 2. GOD MODE (Invencibilidade para Xerife/Inocente)
-- ==========================================
local godModeEnabled = false
local godModeConn = nil

Tabs.Combat:AddToggle("GodMode", {
    Title = "God Mode (Invencibilidade)",
    Default = false,
    Callback = function(state)
        godModeEnabled = state
        if state then
            if godModeConn then godModeConn:Disconnect() end
            godModeConn = RunService.Heartbeat:Connect(function()
                if godModeEnabled and LocalPlayer.Character then
                    local hum = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
                    if hum then
                        hum.Health = hum.MaxHealth
                    end
                end
            end)
            Fluent:Notify({ Title = "God Mode", Content = "Ativado (Apenas para testes)", Duration = 3 })
        else
            if godModeConn then
                godModeConn:Disconnect()
                godModeConn = nil
            end
        end
    end
})

-- ==========================================
-- 3. KILL ALL (Matar Todos - Apenas Assassino)
-- ==========================================
local killAllEnabled = false

Tabs.Combat:AddToggle("KillAll", {
    Title = "Matar Todos (Assassino)",
    Default = false,
    Callback = function(state)
        killAllEnabled = state
        if state then
            task.spawn(function()
                while killAllEnabled do
                    task.wait(0.5)
                    if getRole(LocalPlayer) == "Murderer" and LocalPlayer.Character then
                        local char = LocalPlayer.Character
                        local knife = char:FindFirstChild("Knife")
                        
                        if not knife and LocalPlayer.Backpack:FindFirstChild("Knife") then
                            char.Humanoid:EquipTool(LocalPlayer.Backpack.Knife)
                            task.wait(0.1)
                            knife = char:FindFirstChild("Knife")
                        end
                        
                        if knife then
                            local myHRP = char:FindFirstChild("HumanoidRootPart")
                            if not myHRP then return end
                            for _, p in ipairs(Players:GetPlayers()) do
                                if p ~= LocalPlayer and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
                                    local targetHRP = p.Character.HumanoidRootPart
                                    -- Teleporta para frente de cada jogador e ataca
                                    myHRP.CFrame = targetHRP.CFrame + (targetHRP.CFrame.LookVector * 2)
                                    task.wait(0.05)
                                    local args = { [1] = "Slash" }
                                    pcall(function()
                                        knife.Stab:FireServer(unpack(args))
                                    end)
                                end
                            end
                        end
                    end
                end
            end)
        end
    end
})

-- ==========================================
-- 4. TELEPORTE PARA O LOBBY / MAPA
-- ==========================================
Tabs.Main:AddButton({
    Title = "Teleporte para o Lobby",
    Callback = function()
        local lobby = workspace:FindFirstChild("Lobby")
        if lobby and LocalPlayer.Character then
            local spawns = lobby:FindFirstChild("Spawns")
            local spawnList = spawns and spawns:GetChildren() or {}
            if #spawnList > 0 and LocalPlayer.Character then
                LocalPlayer.Character:MoveTo(spawnList[1].Position)
                Fluent:Notify({ Title = "Teleporte", Content = "Teleportado para o Lobby", Duration = 3 })
            end
        end
    end
})

Tabs.Main:AddButton({
    Title = "Teleporte para o Mapa",
    Callback = function()
        local map = getMap()
        if map and LocalPlayer.Character then
            local spawns = map:FindFirstChild("Spawns")
            local spawnList = spawns and spawns:GetChildren() or {}
            if #spawnList > 0 and LocalPlayer.Character then
                local randomSpawn = spawnList[math.random(1, #spawnList)]
                LocalPlayer.Character:MoveTo(randomSpawn.Position)
                Fluent:Notify({ Title = "Teleporte", Content = "Teleportado para o Mapa", Duration = 3 })
            end
        end
    end
})

-- ==========================================
-- 5. FULLBRIGHT (Clarear o Mapa)
-- ==========================================
local Lighting = game:GetService("Lighting")
local originalBrightness = Lighting.Brightness

Tabs.Visual:AddToggle("Fullbright", {
    Title = "Fullbright (Clarear Mapa)",
    Default = false,
    Callback = function(state)
        if state then
            Lighting.Brightness = 2
            Lighting.Ambient = Color3.fromRGB(255, 255, 255)
            Lighting.OutdoorAmbient = Color3.fromRGB(255, 255, 255)
            Lighting.FogEnd = 100000
        else
            Lighting.Brightness = originalBrightness
            Lighting.Ambient = Color3.fromRGB(70, 70, 70)
            Lighting.OutdoorAmbient = Color3.fromRGB(70, 70, 70)
        end
    end
})

-- ==========================================
-- 6. FINALIZAÇÃO E FECHAR SCRIPT
-- ==========================================
Tabs.Config:AddButton({
    Title = "Destruir Rex Hub",
    Description = "Fecha o menu e remove o botão",
    Callback = function()
        -- Desliga funções em loop para não bugar o jogo
        noclipEnabled = false
        speedEnabled = false
        flyEnabled = false
        autoFarmCoins = false
        killAllEnabled = false
        godModeEnabled = false
        if godModeConn then
            godModeConn:Disconnect()
            godModeConn = nil
        end
        
        if Window and Window.Destroy then
            Window:Destroy()
        end
        if ScreenGuiLoad then ScreenGuiLoad:Destroy() end
        if ScreenGuiBtn then ScreenGuiBtn:Destroy() end
    end
})

-- Notificação de Inicialização
task.delay(3.5, function()
    Fluent:Notify({ Title = "Rex Hub", Content = "Carregado com sucesso! Boa sorte no MM2.", Duration = 5 })
end)
