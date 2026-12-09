-- ==========================================
-- REX HUB | MM2 | FLUENT + TRANSIÇÃO
-- ==========================================

local Fluent = loadstring(game:HttpGet("https://github.com/ActualMasterOogway/Fluent-Renewed/releases/latest/download/Fluent.luau", true))()
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

-- ==========================================
-- 1. TELA DE CARREGAMENTO (FADE TO BLACK)
-- ==========================================
local ScreenGuiLoad = Instance.new("ScreenGui")
ScreenGuiLoad.Name = "RexHubLoad"
ScreenGuiLoad.IgnoreGuiInset = true
ScreenGuiLoad.DisplayOrder = 999
ScreenGuiLoad.Parent = PlayerGui

local BlackScreen = Instance.new("Frame")
BlackScreen.Size = UDim2.new(1, 0, 1, 0)
BlackScreen.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
BlackScreen.BackgroundTransparency = 0 -- Começa preto
BlackScreen.Parent = ScreenGuiLoad

local TitleLoad = Instance.new("TextLabel")
TitleLoad.Size = UDim2.new(1, 0, 0, 60)
TitleLoad.Position = UDim2.new(0, 0, 0.5, -30)
TitleLoad.BackgroundTransparency = 1
TitleLoad.Text = "REX HUB"
TitleLoad.TextColor3 = Color3.fromRGB(255, 50, 50) -- Vermelho Rex
TitleLoad.Font = Enum.Font.GothamBlack
TitleLoad.TextSize = 60
TitleLoad.TextTransparency = 1
TitleLoad.Parent = BlackScreen

local UIStrokeLoad = Instance.new("UIStroke")
UIStrokeLoad.Color = Color3.fromRGB(255, 255, 255)
UIStrokeLoad.Thickness = 2
UIStrokeLoad.Transparency = 1
UIStrokeLoad.Parent = TitleLoad

-- Animação de entrada
task.spawn(function()
    task.wait(0.5)
    TweenService:Create(TitleLoad, TweenInfo.new(1, Enum.EasingStyle.Back), {TextTransparency = 0}):Play()
    TweenService:Create(UIStrokeLoad, TweenInfo.new(1), {Transparency = 0}):Play()
    task.wait(2) -- Tempo que o nome fica na tela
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
-- 3. FUNÇÕES DO MM2
-- ==========================================

local playerESP = false
local autoFarmCoins = false
local autoShoot = false
local autoKnife = false

-- Identificar Papéis (cache compartilhado para ESP e funções de combate)
local roleCache = {
    murderer = nil,
    sheriff = nil,
    updatedAt = 0,
}
local ROLE_CACHE_INTERVAL = 0.25

local function refreshRoleCache(force)
    local now = os.clock()
    if not force and (now - roleCache.updatedAt) < ROLE_CACHE_INTERVAL then
        return
    end

    roleCache.murderer = nil
    roleCache.sheriff = nil
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer then
            local backpack = p:FindFirstChild("Backpack")
            local character = p.Character
            if (backpack and backpack:FindFirstChild("Knife")) or (character and character:FindFirstChild("Knife")) then
                roleCache.murderer = p
            end
            if (backpack and backpack:FindFirstChild("Gun")) or (character and character:FindFirstChild("Gun")) then
                roleCache.sheriff = p
            end
        end
    end
    roleCache.updatedAt = now
end

local function getMurderer()
    refreshRoleCache(false)
    return roleCache.murderer
end

local function getSheriff()
    refreshRoleCache(false)
    return roleCache.sheriff
end

-- ESP (Ver Jogadores): cria cada Highlight uma vez e só atualiza a cor.
local function reloadESP()
    if not playerESP then return end
    refreshRoleCache(false)
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character then
            local esp = p.Character:FindFirstChild("RexESP")
            if not esp then
                esp = Instance.new("Highlight")
                esp.Name = "RexESP"
                esp.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                esp.Parent = p.Character
            end
            if p == roleCache.murderer then
                esp.FillColor = Color3.fromRGB(255, 0, 0) -- Vermelho
            elseif p == roleCache.sheriff then
                esp.FillColor = Color3.fromRGB(0, 150, 255) -- Azul
            else
                esp.FillColor = Color3.fromRGB(0, 255, 0) -- Verde
            end
        end
    end
end

Tabs.Visual:AddToggle("ESP", {
    Title = "ESP de Jogadores",
    Default = false,
    Callback = function(state)
        playerESP = state
        if state then reloadESP() else
            for _, p in ipairs(Players:GetPlayers()) do
                if p.Character and p.Character:FindFirstChild("RexESP") then p.Character.RexESP:Destroy() end
            end
        end
    end
})

local espUpdateElapsed = 0
RunService.Heartbeat:Connect(function(deltaTime)
    if not playerESP then return end
    espUpdateElapsed = espUpdateElapsed + deltaTime
    if espUpdateElapsed >= 0.25 then
        espUpdateElapsed = 0
        reloadESP()
    end
end)

-- Auto Farm de Moedas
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

-- Aimbot (Atirar no assassino)
local function shootMurderer()
    local murderer = getMurderer()
    if not murderer or not murderer.Character then return end
    if not LocalPlayer.Character:FindFirstChild("Gun") then return end

    local target = murderer.Character:FindFirstChild("HumanoidRootPart")
    if target then
        local predictedPos = target.Position + (target.AssemblyLinearVelocity * 0.15)
        local args = {
            CFrame.new(LocalPlayer.Character.RightHand.Position),
            CFrame.new(predictedPos)
        }
        pcall(function()
            LocalPlayer.Character.Gun.Shoot:FireServer(unpack(args))
        end)
    end
end

Tabs.Combat:AddButton({
    Title = "Atirar no Assassino",
    Description = "Requer ser Xerife",
    Callback = function() shootMurderer() end
})

Tabs.Combat:AddToggle("AutoShoot", {
    Title = "Auto Atirar",
    Default = false,
    Callback = function(state)
        autoShoot = state
        if state then
            task.spawn(function()
                while autoShoot do
                    task.wait(0.5)
                    shootMurderer()
                end
            end)
        end
    end
})

-- Auto Knife (Jogar faca)
local function throwKnife()
    if getMurderer() ~= LocalPlayer then return end
    if not LocalPlayer.Character:FindFirstChild("Knife") then return end

    local closest, shortestDist = nil, math.huge
    local myHRP = LocalPlayer.Character.HumanoidRootPart

    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
            local dist = (p.Character.HumanoidRootPart.Position - myHRP.Position).Magnitude
            if dist < shortestDist then
                shortestDist = dist
                closest = p
            end
        end
    end

    if closest then
        local target = closest.Character.HumanoidRootPart
        local args = {
            CFrame.new(LocalPlayer.Character.RightHand.Position),
            CFrame.new(target.Position + (target.AssemblyLinearVelocity * 0.2))
        }
        pcall(function()
            LocalPlayer.Character.Knife.Events.KnifeThrown:FireServer(unpack(args))
        end)
    end
end

Tabs.Combat:AddToggle("AutoKnife", {
    Title = "Auto Jogar Faca",
    Default = false,
    Callback = function(state)
        autoKnife = state
        if state then
            task.spawn(function()
                while autoKnife do
                    task.wait(1.5)
                    throwKnife()
                end
            end)
        end
    end
})

Fluent:SelectTab(Tabs.Main)

-- ==========================================
-- PARTE 2: MAIS FUNÇÕES MM2 (REX HUB)
-- ==========================================

local speedEnabled = false
local speedValue = 16
local noclipEnabled = false
local autoKillAll = false

-- ==========================================
-- 1. VELOCIDADE (WalkSpeed)
-- ==========================================
Tabs.Main:AddToggle("SpeedToggle", {
    Title = "Loop de Velocidade",
    Default = false,
    Callback = function(state)
        speedEnabled = state
    end
})

Tabs.Main:AddSlider("SpeedSlider", {
    Title = "Velocidade",
    Default = 16,
    Min = 16,
    Max = 150,
    Rounding = 0,
    Callback = function(value)
        speedValue = value
    end
})

RunService.RenderStepped:Connect(function()
    if speedEnabled and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
        LocalPlayer.Character.Humanoid.WalkSpeed = speedValue
    end
end)

-- ==========================================
-- 2. NOCLIP (Atravessar Paredes)
-- ==========================================
Tabs.Main:AddToggle("NoclipToggle", {
    Title = "Noclip",
    Default = false,
    Callback = function(state)
        noclipEnabled = state
        if noclipEnabled then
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
-- 3. GOD MODE (Infinite Jump)
-- ==========================================
local infJumpEnabled = false
local UserInputService = game:GetService("UserInputService")

Tabs.Main:AddToggle("InfJumpToggle", {
    Title = "Pulo Infinito",
    Default = false,
    Callback = function(state)
        infJumpEnabled = state
    end
})

UserInputService.JumpRequest:Connect(function()
    if infJumpEnabled and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
        LocalPlayer.Character.Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
    end
end)

-- ==========================================
-- 4. KILL AURA / MATAR TODOS (Apenas Assassino)
-- ==========================================
Tabs.Combat:AddToggle("AutoKillAll", {
    Title = "Matar Todos (Assassino)",
    Default = false,
    Callback = function(state)
        autoKillAll = state
        if state then
            task.spawn(function()
                while autoKillAll do
                    task.wait(0.1)
                    if getMurderer() == LocalPlayer and LocalPlayer.Character then
                        if not LocalPlayer.Character:FindFirstChild("Knife") then
                            if LocalPlayer.Backpack:FindFirstChild("Knife") then
                                LocalPlayer.Character.Humanoid:EquipTool(LocalPlayer.Backpack:FindFirstChild("Knife"))
                            end
                        end
                        
                        for _, player in ipairs(Players:GetPlayers()) do
                            if player ~= LocalPlayer and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                                local hrp = player.Character.HumanoidRootPart
                                if hrp and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
                                    -- Teleporta a vítima para a frente do assassino
                                    local wasAnchored = hrp.Anchored
                                    hrp.Anchored = true
                                    hrp.CFrame = LocalPlayer.Character.HumanoidRootPart.CFrame + LocalPlayer.Character.HumanoidRootPart.CFrame.LookVector * 1
                                    task.wait(0.1)
                                    
                                    -- Desfere o golpe e restaura o estado físico original.
                                    if LocalPlayer.Character:FindFirstChild("Knife") then
                                        local args = { [1] = "Slash" }
                                        pcall(function()
                                            LocalPlayer.Character.Knife.Stab:FireServer(unpack(args))
                                        end)
                                    end
                                    if hrp and hrp.Parent then
                                        hrp.Anchored = wasAnchored
                                    end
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
-- 5. FLING (Arremessar Jogador)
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
-- 6. TOGGLE PRA FECHAR O MENU
-- ==========================================
Tabs.Main:AddButton({
    Title = "Fechar Rex Hub",
    Description = "Desliga o menu totalmente",
    Callback = function()
        if Window and Window.Destroy then
            Window:Destroy()
        end
        local btn = PlayerGui:FindFirstChild("RexHubBtn")
        if btn then btn:Destroy() end
        
        local load = PlayerGui:FindFirstChild("RexHubLoad")
        if load then load:Destroy() end
    end
})

-- ==========================================
-- PARTE 3: FINALIZAÇÃO, EXTRAS E BOTÃO FLUTUANTE
-- ==========================================

local droppedGunESP = false
local knifeAimbot = false

-- ==========================================
-- 1. ESP DE ARMA CAÍDA (Dropped Gun)
-- ==========================================
-- No MM2, quando o Xerife morre, a arma cai no chão. Isso ajuda a achar.
workspace.DescendantAdded:Connect(function(obj)
    if droppedGunESP and obj.Name == "GunDrop" then
        local highlight = Instance.new("Highlight")
        highlight.Name = "RexGunESP"
        highlight.Parent = obj
        highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
        highlight.FillColor = Color3.fromRGB(255, 255, 0) -- Amarelo
        highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
        
        Fluent:Notify({ Title = "Aviso", Content = "A arma do xerife caiu no chão!", Duration = 3 })
    end
end)

Tabs.Visual:AddToggle("DroppedGun", {
    Title = "ESP da Arma Caída",
    Default = false,
    Callback = function(state)
        droppedGunESP = state
        if not state then
            for _, obj in ipairs(workspace:GetDescendants()) do
                if obj.Name == "GunDrop" and obj:FindFirstChild("RexGunESP") then
                    obj.RexGunESP:Destroy()
                end
            end
        end
    end
})

-- ==========================================
-- 2. KNIFE AIMBOT (Mira Automática na Faca)
-- ==========================================
-- Se você for o assassino, a câmera trava no alvo mais próximo.
local camera = workspace.CurrentCamera

RunService.RenderStepped:Connect(function()
    if knifeAimbot and getMurderer() == LocalPlayer and LocalPlayer.Character then
        local closest = nil
        local shortestDist = math.huge
        local myHRP = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        
        if myHRP then
            for _, p in ipairs(Players:GetPlayers()) do
                if p ~= LocalPlayer and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
                    local dist = (p.Character.HumanoidRootPart.Position - myHRP.Position).Magnitude
                    if dist < shortestDist then
                        shortestDist = dist
                        closest = p
                    end
                end
            end
            
            if closest then
                camera.CFrame = CFrame.new(camera.CFrame.Position, closest.Character.HumanoidRootPart.Position)
            end
        end
    end
end)

Tabs.Combat:AddToggle("KnifeAimbot", {
    Title = "Aimbot de Faca (Assassino)",
    Default = false,
    Callback = function(state)
        knifeAimbot = state
    end
})

-- ==========================================
-- 3. BOTÃO FLUTUANTE (Para reabrir o menu)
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

-- Arrastar o botão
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
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

ToggleBtn.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        local delta = input.Position - dragStart
        if math.abs(delta.X) > DRAG_THRESHOLD or math.abs(delta.Y) > DRAG_THRESHOLD then
            dragMoved = true
        end
        if dragMoved then
            ToggleBtn.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end
end)

-- Abrir/Fechar o Fluent; um gesto que moveu o botão não vira clique.
ToggleBtn.MouseButton1Click:Connect(function()
    if dragMoved then
        dragMoved = false
        return
    end
    if Window.Toggle then Window:Toggle() end
end)

-- ==========================================
-- 4. SALVAR CONFIGURAÇÕES E FECHAR
-- ==========================================
Tabs.Config:AddButton({
    Title = "Destruir Rex Hub",
    Description = "Fecha o menu e remove o botão",
    Callback = function()
        Window:Destroy()
        if ScreenGuiLoad then ScreenGuiLoad:Destroy() end
        if ScreenGuiBtn then ScreenGuiBtn:Destroy() end
    end
})

-- Notificação de Inicialização
task.delay(3.5, function()
    Fluent:Notify({ Title = "Rex Hub", Content = "Carregado com sucesso! Boa sorte no MM2.", Duration = 5 })
end)
