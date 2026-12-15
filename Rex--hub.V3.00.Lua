-- ==========================================
-- REX HUB | MM2 | KEY SYSTEM + FUNÇÕES YARHM
-- Key: adorable_peacock_24517
-- ==========================================

local Fluent = loadstring(game:HttpGet("https://github.com/ActualMasterOogway/Fluent-Renewed/releases/latest/download/Fluent.luau", true))()
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

-- ==========================================
-- 1. KEY SYSTEM
-- ==========================================
local KEY_CORRETA = "adorable_peacock_24517"

local ScreenGuiKey = Instance.new("ScreenGui")
ScreenGuiKey.Name = "RexKey"
ScreenGuiKey.IgnoreGuiInset = true
ScreenGuiKey.ResetOnSpawn = false
ScreenGuiKey.Parent = PlayerGui

local KeyBg = Instance.new("Frame")
KeyBg.Size = UDim2.fromScale(1, 1)
KeyBg.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
KeyBg.BackgroundTransparency = 0.3
KeyBg.BorderSizePixel = 0
KeyBg.Parent = ScreenGuiKey

local KeyFrame = Instance.new("Frame")
KeyFrame.Size = UDim2.fromOffset(340, 220)
KeyFrame.Position = UDim2.new(0.5, -170, 0.5, -110)
KeyFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
KeyFrame.BorderSizePixel = 0
KeyFrame.Parent = ScreenGuiKey
Instance.new("UICorner", KeyFrame).CornerRadius = UDim.new(0, 14)

local KeyStroke = Instance.new("UIStroke", KeyFrame)
KeyStroke.Color = Color3.fromRGB(200, 0, 0)
KeyStroke.Thickness = 2

local KeyTitle = Instance.new("TextLabel")
KeyTitle.Size = UDim2.new(1, 0, 0, 40)
KeyTitle.Position = UDim2.new(0, 0, 0, 20)
KeyTitle.BackgroundTransparency = 1
KeyTitle.Text = "🔒 REX HUB"
KeyTitle.TextColor3 = Color3.fromRGB(255, 50, 50)
KeyTitle.Font = Enum.Font.GothamBlack
KeyTitle.TextSize = 22
KeyTitle.Parent = KeyFrame

local KeyBox = Instance.new("TextBox")
KeyBox.Size = UDim2.new(1, -40, 0, 45)
KeyBox.Position = UDim2.new(0, 20, 0, 80)
KeyBox.BackgroundColor3 = Color3.fromRGB(10, 10, 12)
KeyBox.BorderSizePixel = 0
KeyBox.PlaceholderText = "Digite a key..."
KeyBox.PlaceholderColor3 = Color3.fromRGB(100, 100, 100)
KeyBox.Font = Enum.Font.Gotham
KeyBox.TextSize = 15
KeyBox.TextColor3 = Color3.fromRGB(255, 255, 255)
KeyBox.ClearTextOnFocus = false
KeyBox.Parent = KeyFrame
Instance.new("UICorner", KeyBox).CornerRadius = UDim.new(0, 8)

local KeyBtn = Instance.new("TextButton")
KeyBtn.Size = UDim2.new(1, -40, 0, 40)
KeyBtn.Position = UDim2.new(0, 20, 0, 140)
KeyBtn.BackgroundColor3 = Color3.fromRGB(200, 20, 20)
KeyBtn.Text = "CONFIRMAR"
KeyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
KeyBtn.Font = Enum.Font.GothamBold
KeyBtn.TextSize = 14
KeyBtn.Parent = KeyFrame
Instance.new("UICorner", KeyBtn).CornerRadius = UDim.new(0, 8)

local KeyStatus = Instance.new("TextLabel")
KeyStatus.Size = UDim2.new(1, 0, 0, 20)
KeyStatus.Position = UDim2.new(0, 0, 0, 190)
KeyStatus.BackgroundTransparency = 1
KeyStatus.Text = ""
KeyStatus.Font = Enum.Font.Gotham
KeyStatus.TextSize = 12
KeyStatus.Parent = KeyFrame

local keyValidada = false

local function validarKey()
    if KeyBox.Text == KEY_CORRETA then
        keyValidada = true
        KeyStatus.Text = "✅ Key correta!"
        KeyStatus.TextColor3 = Color3.fromRGB(0, 255, 100)
        task.wait(0.6)
        ScreenGuiKey:Destroy()
    else
        KeyStatus.Text = "❌ Key incorreta."
        KeyStatus.TextColor3 = Color3.fromRGB(255, 100, 100)
    end
end

KeyBtn.MouseButton1Click:Connect(validarKey)
KeyBox.FocusLost:Connect(function(enter) if enter then validarKey() end end)

repeat task.wait(0.1) until keyValidada

-- ==========================================
-- 2. TRANSIÇÃO (FADE TO BLACK)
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
    task.wait(0.3)
    TweenService:Create(TitleLoad, TweenInfo.new(0.8, Enum.EasingStyle.Back), {TextTransparency = 0}):Play()
    TweenService:Create(UIStrokeLoad, TweenInfo.new(0.8), {Transparency = 0}):Play()
    task.wait(1.5)
    TweenService:Create(BlackScreen, TweenInfo.new(0.8), {BackgroundTransparency = 1}):Play()
    TweenService:Create(TitleLoad, TweenInfo.new(0.4), {TextTransparency = 1}):Play()
    TweenService:Create(UIStrokeLoad, TweenInfo.new(0.4), {Transparency = 1}):Play()
    task.wait(0.8)
    ScreenGuiLoad:Destroy()
end)

-- ==========================================
-- 3. MENU FLUENT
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
-- 4. IDENTIFICAR PAPÉIS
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

local function souXerife() return getRole(LocalPlayer) == "Sheriff" end
local function souAssassino() return getRole(LocalPlayer) == "Murderer" end

-- ==========================================
-- 5. ESP SEPARADO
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
                local deveTer, cor, nomeH = false, nil, nil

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

                if deveTer and not char:FindFirstChild(nomeH) then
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

Tabs.Visual:AddToggle("ESPMurd", { Title = "ESP Assassino (Vermelho)", Default = false, Callback = function(s) espMurderer = s end })
Tabs.Visual:AddToggle("ESPSher", { Title = "ESP Xerife (Azul)", Default = false, Callback = function(s) espSheriff = s end })
Tabs.Visual:AddToggle("ESPInno", { Title = "ESP Inocente (Verde)", Default = false, Callback = function(s) espInnocent = s end })
Tabs.Visual:AddToggle("ESPGun", { Title = "ESP Arma Caída", Default = false, Callback = function(s) espGun = s end })
Tabs.Visual:AddToggle("ESPCoins", { Title = "ESP Moedas", Default = false, Callback = function(s) espCoins = s end })

-- ==========================================
-- 6. AUTO SHOOT (XERIFE)
-- ==========================================
local autoShootEnabled = false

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
        if not souXerife() then Fluent:Notify({ Title = "Erro", Content = "Você não é Xerife!", Duration = 3 }) return end
        atirarNoAssassino()
        Fluent:Notify({ Title = "Sucesso", Content = "Atirou!", Duration = 3 })
    end
})

-- ==========================================
-- 7. AUTO KNIFE (ASSASSINO)
-- ==========================================
local autoKnifeEnabled = false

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
    if not knife then Fluent:Notify({ Title = "Erro", Content = "Sem faca!", Duration = 3 }) return end
    local maisProximo, distMenor = nil, math.huge
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character then
            local pRoot = p.Character:FindFirstChild("HumanoidRootPart")
            local myRoot = char:FindFirstChild("HumanoidRootPart")
            if pRoot and myRoot then
                local d = (pRoot.Position - myRoot.Position).Magnitude
                if d < distMenor then maisProximo, distMenor = p, d end
            end
        end
    end
    if not maisProximo then Fluent:Notify({ Title = "Erro", Content = "Ninguém por perto!", Duration = 3 }) return end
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

Tabs.Combat:AddButton({ Title = "Jogar Faca (1x)", Callback = function() jogarFaca() end })

-- ==========================================
-- 8. AIMBOT DE CÂMERA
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
Tabs.Combat:AddToggle("AimbotCam", { Title = "Aimbot (Câmera Trava)", Default = false, Callback = function(s) aimbotEnabled = s end })

-- ==========================================
-- 9. ANTI-FLING
-- ==========================================
local antiFlingEnabled = false
local flingCheckCon = nil

Tabs.Combat:AddToggle("AntiFling", {
    Title = "Anti-Fling",
    Default = false,
    Callback = function(state)
        antiFlingEnabled = state
        if state then
            if flingCheckCon then flingCheckCon:Disconnect() end
            flingCheckCon = RunService.Heartbeat:Connect(function()
                local char = LocalPlayer.Character
                if char and char.PrimaryPart then
                    if char.PrimaryPart.AssemblyLinearVelocity.Magnitude > 150 or char.PrimaryPart.AssemblyAngularVelocity.Magnitude > 150 then
                        char.PrimaryPart.AssemblyLinearVelocity = Vector3.zero
                        char.PrimaryPart.AssemblyAngularVelocity = Vector3.zero
                    end
                end
            end)
            Fluent:Notify({ Title = "Anti-Fling", Content = "Ativado!", Duration = 3 })
        else
            if flingCheckCon then flingCheckCon:Disconnect(); flingCheckCon = nil end
        end
    end
})

-- ==========================================
-- 10. FLING
-- ==========================================
Tabs.Combat:AddInput("FlingTarget", {
    Title = "Nome do Jogador",
    Placeholder = "Digite o nome...",
    Callback = function(text)
        local target = Players:FindFirstChild(text)
        if target and target.Character and target.Character:FindFirstChild("HumanoidRootPart") then
            local targetHrp = target.Character.HumanoidRootPart
            local myHrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
            if myHrp then
                myHrp.CFrame = targetHrp.CFrame
                task.wait(0.1)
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
-- 11. MOVIMENTO (NOCLIP, SPEED, JUMP, FLY)
-- ==========================================
local noclipEnabled = false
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
                            if part:IsA("BasePart") then part.CanCollide = false end
                        end
                    end
                end
            end)
        end
    end
})

local speedEnabled, speedValue = false, 16
Tabs.Main:AddToggle("SpeedToggle", { Title = "Loop de Velocidade", Default = false, Callback = function(s) speedEnabled = s end })
Tabs.Main:AddSlider("SpeedSlider", { Title = "Velocidade", Default = 16, Min = 16, Max = 150, Rounding = 0, Callback = function(v) speedValue = v end })
RunService.RenderStepped:Connect(function()
    if speedEnabled and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
        LocalPlayer.Character.Humanoid.WalkSpeed = speedValue
    end
end)

local infJumpEnabled = false
Tabs.Main:AddToggle("InfJumpToggle", { Title = "Pulo Infinito", Default = false, Callback = function(s) infJumpEnabled = s end })
UserInputService.JumpRequest:Connect(function()
    if infJumpEnabled and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
        LocalPlayer.Character.Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
    end
end)

local flyEnabled, flySpeed = false, 50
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
Tabs.Main:AddToggle("FlyToggle", { Title = "Ativar Fly", Default = false, Callback = function(s) toggleFly(s) end })
Tabs.Main:AddSlider("FlySpeedSlider", { Title = "Velocidade do Fly", Default = 50, Min = 10, Max = 200, Rounding = 0, Callback = function(v) flySpeed = v end })
RunService.RenderStepped:Connect(function()
    if flyEnabled and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
        local hrp = LocalPlayer.Character.HumanoidRootPart
        local camera = workspace.CurrentCamera
        local moveDir = LocalPlayer.Character.Humanoid.MoveDirection
        if flyBodyVelocity then flyBodyVelocity.Velocity = moveDir * flySpeed end
        if flyBodyGyro then flyBodyGyro.CFrame = camera.CFrame end
    end
end)

-- ==========================================
-- 12. ANTI-VOID E AUTO FARM
-- ==========================================
local antiVoidEnabled, antiVoidPos = false, nil
Tabs.Main:AddToggle("AntiVoid", { Title = "Anti-Void", Default = false, Callback = function(s) antiVoidEnabled = s end })
RunService.Heartbeat:Connect(function()
    if antiVoidEnabled and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
        local hrp = LocalPlayer.Character.HumanoidRootPart
        if hrp.Position.Y < -50 then
            hrp.CFrame = CFrame.new(antiVoidPos or Vector3.new(0, 50, 0))
        else
            antiVoidPos = hrp.Position
        end
    end
end)

local function getMap()
    for _, o in ipairs(workspace:GetChildren()) do
        if o:FindFirstChild("CoinContainer") and o:FindFirstChild("Spawns") then return o end
    end
end

local autoFarmCoins = false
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
-- 13. GOD MODE E KILL ALL
-- ==========================================
local godModeEnabled, godModeConn = false, nil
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
                    if hum then hum.Health = hum.MaxHealth end
                end
            end)
        else
            if godModeConn then godModeConn:Disconnect(); godModeConn = nil end
        end
    end
})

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
                    if souAssassino() and LocalPlayer.Character then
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
                                    myHRP.CFrame = targetHRP.CFrame + (targetHRP.CFrame.LookVector * 2)
                                    task.wait(0.05)
                                    pcall(function() knife.Stab:FireServer("Slash") end)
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
-- 14. TELEPORTES E FULLBRIGHT
-- ==========================================
Tabs.Main:AddButton({
    Title = "Teleporte para o Lobby",
    Callback = function()
        local lobby = workspace:FindFirstChild("Lobby")
        if lobby and LocalPlayer.Character then
            local spawns = lobby:FindFirstChild("Spawns")
            local list = spawns and spawns:GetChildren() or {}
            if #list > 0 then
                LocalPlayer.Character:MoveTo(list[1].Position)
                Fluent:Notify({ Title = "Teleporte", Content = "Lobby", Duration = 2 })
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
            local list = spawns and spawns:GetChildren() or {}
            if #list > 0 then
                local spawn = list[math.random(1, #list)]
                LocalPlayer.Character:MoveTo(spawn.Position)
                Fluent:Notify({ Title = "Teleporte", Content = "Mapa", Duration = 2 })
            end
        end
    end
})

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
-- 15. ANTI-AFK
-- ==========================================
Tabs.Config:AddButton({
    Title = "Ativar Anti-AFK",
    Description = "Impede kick por inatividade",
    Callback = function()
        local VirtualUser = game:GetService("VirtualUser")
        LocalPlayer.Idled:Connect(function()
            VirtualUser:CaptureController()
            VirtualUser:ClickButton2(Vector2.new())
            Fluent:Notify({ Title = "Anti-AFK", Content = "Ativado!", Duration = 3 })
        end)
        Fluent:Notify({ Title = "Anti-AFK", Content = "Sucesso.", Duration = 3 })
    end
})

-- ==========================================
-- 16. BOTÃO FLUTUANTE (REABRIR MENU)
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
-- 17. BOTÕES FLUTUANTES DE AÇÃO (ATIRAR E FACA)
-- ==========================================
local ScreenGuiAction = Instance.new("ScreenGui")
ScreenGuiAction.Name = "RexHubActions"
ScreenGuiAction.ResetOnSpawn = false
ScreenGuiAction.Parent = PlayerGui

-- Botão de Atirar (Xerife)
local ShootBtn = Instance.new("TextButton")
ShootBtn.Size = UDim2.fromOffset(60, 60)
ShootBtn.Position = UDim2.new(1, -80, 0.7, 0)
ShootBtn.BackgroundColor3 = Color3.fromRGB(0, 150, 255)
ShootBtn.Text = "🔫"
ShootBtn.TextScaled = true
ShootBtn.Font = Enum.Font.GothamBold
ShootBtn.Parent = ScreenGuiAction
Instance.new("UICorner", ShootBtn).CornerRadius = UDim.new(1, 0)
local ShootStroke = Instance.new("UIStroke", ShootBtn)
ShootStroke.Color = Color3.fromRGB(255, 255, 255)
ShootStroke.Thickness = 2

-- Botão de Faca (Assassino)
local KnifeBtn = Instance.new("TextButton")
KnifeBtn.Size = UDim2.fromOffset(60, 60)
KnifeBtn.Position = UDim2.new(0, 20, 0.7, 0)
KnifeBtn.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
KnifeBtn.Text = "🗡️"
KnifeBtn.TextScaled = true
KnifeBtn.Font = Enum.Font.GothamBold
KnifeBtn.Parent = ScreenGuiAction
Instance.new("UICorner", KnifeBtn).CornerRadius = UDim.new(1, 0)
local KnifeStroke = Instance.new("UIStroke", KnifeBtn)
KnifeStroke.Color = Color3.fromRGB(255, 255, 255)
KnifeStroke.Thickness = 2

-- Arrastar os botões de ação
local function makeActionDraggable(btn)
    local drag, dragIn, dragStart, startPos
    btn.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            drag = true
            dragStart = input.Position
            startPos = btn.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then drag = false end
            end)
        end
    end)
    btn.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            dragIn = input
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if input == dragIn and drag then
            local delta = input.Position - dragStart
            btn.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)
end

makeActionDraggable(ShootBtn)
makeActionDraggable(KnifeBtn)

-- Ações dos botões de ação
ShootBtn.MouseButton1Click:Connect(function()
    if souXerife() then
        atirarNoAssassino()
        ShootBtn.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
        task.wait(0.1)
        ShootBtn.BackgroundColor3 = Color3.fromRGB(0, 150, 255)
    else
        Fluent:Notify({ Title = "Aviso", Content = "Você não é o Xerife!", Duration = 2 })
    end
end)

KnifeBtn.MouseButton1Click:Connect(function()
    if souAssassino() then
        jogarFaca()
        KnifeBtn.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
        task.wait(0.1)
        KnifeBtn.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
    else
        Fluent:Notify({ Title = "Aviso", Content = "Você não é o Assassino!", Duration = 2 })
    end
end)

-- Botão para esconder os botões de ação
Tabs.Config:AddButton({
    Title = "Esconder Botões de Ação",
    Description = "Remove os botões de atirar e faca da tela",
    Callback = function()
        if ScreenGuiAction then ScreenGuiAction:Destroy() end
    end
})

-- ==========================================
-- 18. FINALIZAÇÃO E DESTRUIR
-- ==========================================
Tabs.Config:AddButton({
    Title = "Destruir Rex Hub",
    Description = "Fecha o menu, os botões e desliga tudo",
    Callback = function()
        noclipEnabled = false
        speedEnabled = false
        flyEnabled = false
        autoFarmCoins = false
        killAllEnabled = false
        godModeEnabled = false
        antiFlingEnabled = false
        autoShootEnabled = false
        autoKnifeEnabled = false
        if godModeConn then godModeConn:Disconnect(); godModeConn = nil end
        if flingCheckCon then flingCheckCon:Disconnect(); flingCheckCon = nil end

        if Window and Window.Destroy then Window:Destroy() end
        if ScreenGuiLoad then ScreenGuiLoad:Destroy() end
        if ScreenGuiBtn then ScreenGuiBtn:Destroy() end
        if ScreenGuiAction then ScreenGuiAction:Destroy() end
    end
})

-- ==========================================
-- 19. NOTIFICAÇÃO DE INICIALIZAÇÃO
-- ==========================================
task.delay(3.5, function()
    Fluent:Notify({
        Title = "Rex Hub",
        Content = "Carregado com sucesso! Key validada. Boa sorte no MM2.",
        Duration = 5
    })
end)

-- Seleciona a aba principal
Fluent:SelectTab(Tabs.Main)
