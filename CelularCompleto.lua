--[[
████████████████████████████████████████████████████████████████
██                                                            ██
██          📱 CELULAR COMPLETO - SISTEMA INTEGRADO           ██
██                                                            ██
██    ✨ Tela de Loading Animada                              ██
██    📱 Ferramenta Equipável                                 ██
██    🎮 Apps Interativos                                     ██
██    🌟 Efeitos Visuais Premium                              ██
██                                                            ██
████████████████████████████████████████████████████████████████
]]

local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local SoundService = game:GetService("SoundService")

local player = Players.LocalPlayer or Players:GetChildren()[1]

-- ════════════════════════════════════════════════════════════════
-- 🎨 CONFIGURAÇÕES DO SISTEMA
-- ════════════════════════════════════════════════════════════════

local CONFIG = {
    PHONE_NAME = "iPhone Pro Max",
    OS_NAME = "NEXUS OS",
    LOADING_SPEED = 0.008,
    COLORS = {
        PRIMARY = Color3.fromRGB(0, 200, 255),
        SECONDARY = Color3.fromRGB(100, 220, 255),
        BACKGROUND = Color3.fromRGB(15, 15, 25),
        ACCENT = Color3.fromRGB(255, 100, 150)
    },
    SOUNDS = {
        NOTIFICATION = "rbxasset://sounds/electronicpingshort.wav",
        CLICK = "rbxasset://sounds/button-09.wav"
    }
}

-- ════════════════════════════════════════════════════════════════
-- 🔧 UTILITÁRIOS
-- ════════════════════════════════════════════════════════════════

local Utils = {}

function Utils.createSound(id, parent)
    local sound = Instance.new("Sound")
    sound.SoundId = id
    sound.Volume = 0.5
    sound.Parent = parent or workspace
    return sound
end

function Utils.createCorner(parent, radius)
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, radius or 10)
    corner.Parent = parent
    return corner
end

function Utils.createGradient(parent, colors, rotation)
    local gradient = Instance.new("UIGradient")
    gradient.Color = ColorSequence.new(colors)
    gradient.Rotation = rotation or 45
    gradient.Parent = parent
    return gradient
end

function Utils.playClickEffect(button)
    local originalSize = button.Size
    local shrinkTween = TweenService:Create(button, TweenInfo.new(0.1), {Size = originalSize * 0.95})
    local growTween = TweenService:Create(button, TweenInfo.new(0.1), {Size = originalSize})
    
    shrinkTween:Play()
    shrinkTween.Completed:Connect(function()
        growTween:Play()
    end)
end

-- ════════════════════════════════════════════════════════════════
-- 📱 CRIAÇÃO DO CELULAR FÍSICO
-- ════════════════════════════════════════════════════════════════

local PhoneBuilder = {}

function PhoneBuilder.createPhoneModel()
    local phone = Instance.new("Model")
    phone.Name = CONFIG.PHONE_NAME
    phone.Parent = workspace
    
    -- Corpo principal
    local body = Instance.new("Part")
    body.Name = "PhoneBody"
    body.Size = Vector3.new(1.2, 2.4, 0.2)
    body.Position = Vector3.new(0, 5, 0)
    body.Material = Enum.Material.SmoothPlastic
    body.BrickColor = BrickColor.new("Really black")
    body.CanCollide = false
    body.Parent = phone
    
    -- Mesh para bordas arredondadas
    local bodyMesh = Instance.new("SpecialMesh")
    bodyMesh.MeshType = Enum.MeshType.Brick
    bodyMesh.Parent = body
    
    -- Tela principal
    local screen = Instance.new("Part")
    screen.Name = "Screen"
    screen.Size = Vector3.new(1.0, 2.0, 0.05)
    screen.Position = Vector3.new(0, 5, 0.13)
    screen.Material = Enum.Material.Neon
    screen.BrickColor = BrickColor.new("Institutional white")
    screen.CanCollide = false
    screen.Parent = phone
    
    -- Botão home com estilo
    local homeButton = Instance.new("Part")
    homeButton.Name = "HomeButton"
    homeButton.Size = Vector3.new(0.2, 0.2, 0.05)
    homeButton.Position = Vector3.new(0, 3.6, 0.13)
    homeButton.Shape = Enum.PartType.Cylinder
    homeButton.Material = Enum.Material.Metal
    homeButton.BrickColor = BrickColor.new("Dark stone grey")
    homeButton.CanCollide = false
    homeButton.Parent = phone
    
    -- Câmera frontal
    local frontCamera = Instance.new("Part")
    frontCamera.Name = "FrontCamera"
    frontCamera.Size = Vector3.new(0.12, 0.12, 0.05)
    frontCamera.Position = Vector3.new(0, 6.2, 0.13)
    frontCamera.Shape = Enum.PartType.Cylinder
    frontCamera.Material = Enum.Material.Glass
    frontCamera.BrickColor = BrickColor.new("Really black")
    frontCamera.CanCollide = false
    frontCamera.Parent = phone
    
    -- Alto-falante
    local speaker = Instance.new("Part")
    speaker.Name = "Speaker"
    speaker.Size = Vector3.new(0.3, 0.05, 0.03)
    speaker.Position = Vector3.new(0, 6.0, 0.13)
    speaker.Material = Enum.Material.Metal
    speaker.BrickColor = BrickColor.new("Dark stone grey")
    speaker.CanCollide = false
    speaker.Parent = phone
    
    -- Câmeras traseiras (design moderno)
    for i = 1, 3 do
        local backCamera = Instance.new("Part")
        backCamera.Name = "BackCamera" .. i
        backCamera.Size = Vector3.new(0.15, 0.15, 0.03)
        backCamera.Position = Vector3.new((i-2) * 0.2, 5.8, -0.12)
        backCamera.Shape = Enum.PartType.Cylinder
        backCamera.Material = Enum.Material.Glass
        backCamera.BrickColor = BrickColor.new("Really black")
        backCamera.CanCollide = false
        backCamera.Parent = phone
    end
    
    return phone, screen
end

function PhoneBuilder.createTool()
    local tool = Instance.new("Tool")
    tool.Name = CONFIG.PHONE_NAME
    tool.RequiresHandle = true
    tool.ToolTip = "📱 Seu celular pessoal - Clique para usar!"
    
    -- Handle compacto
    local handle = Instance.new("Part")
    handle.Name = "Handle"
    handle.Size = Vector3.new(0.6, 1.2, 0.1)
    handle.Material = Enum.Material.SmoothPlastic
    handle.BrickColor = BrickColor.new("Really black")
    handle.CanCollide = false
    handle.Parent = tool
    
    -- Tela da ferramenta
    local screen = Instance.new("Part")
    screen.Name = "Screen"
    screen.Size = Vector3.new(0.5, 1.0, 0.02)
    screen.Material = Enum.Material.Neon
    screen.BrickColor = BrickColor.new("Institutional white")
    screen.CanCollide = false
    screen.Parent = tool
    
    -- Conectar partes
    local weld = Instance.new("WeldConstraint")
    weld.Part0 = handle
    weld.Part1 = screen
    weld.Parent = handle
    
    screen.CFrame = handle.CFrame * CFrame.new(0, 0, 0.06)
    
    return tool, screen
end

-- ════════════════════════════════════════════════════════════════
-- 🔄 SISTEMA DE LOADING
-- ════════════════════════════════════════════════════════════════

local LoadingSystem = {}

function LoadingSystem.createLoadingScreen(screen)
    local surfaceGui = Instance.new("SurfaceGui")
    surfaceGui.Face = Enum.NormalId.Front
    surfaceGui.Parent = screen
    
    -- Fundo principal com gradiente
    local background = Instance.new("Frame")
    background.Size = UDim2.new(1, 0, 1, 0)
    background.BackgroundColor3 = CONFIG.COLORS.BACKGROUND
    background.BorderSizePixel = 0
    background.Parent = surfaceGui
    
    Utils.createGradient(background, {
        ColorSequenceKeypoint.new(0, Color3.fromRGB(25, 25, 45)),
        ColorSequenceKeypoint.new(0.5, CONFIG.COLORS.BACKGROUND),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(10, 10, 20))
    })
    
    -- Logo animado
    local logoContainer = Instance.new("Frame")
    logoContainer.Size = UDim2.new(0.8, 0, 0.25, 0)
    logoContainer.Position = UDim2.new(0.1, 0, 0.15, 0)
    logoContainer.BackgroundTransparency = 1
    logoContainer.Parent = background
    
    local logoText = Instance.new("TextLabel")
    logoText.Size = UDim2.new(1, 0, 0.6, 0)
    logoText.Position = UDim2.new(0, 0, 0.2, 0)
    logoText.BackgroundTransparency = 1
    logoText.Text = CONFIG.OS_NAME
    logoText.TextColor3 = CONFIG.COLORS.PRIMARY
    logoText.TextScaled = true
    logoText.Font = Enum.Font.GothamBold
    logoText.Parent = logoContainer
    
    local logoGlow = logoText:Clone()
    logoGlow.TextColor3 = CONFIG.COLORS.SECONDARY
    logoGlow.TextTransparency = 0.7
    logoGlow.Parent = logoContainer
    
    local versionText = Instance.new("TextLabel")
    versionText.Size = UDim2.new(1, 0, 0.3, 0)
    versionText.Position = UDim2.new(0, 0, 0.7, 0)
    versionText.BackgroundTransparency = 1
    versionText.Text = "Versão 2.0.1 Pro"
    versionText.TextColor3 = Color3.fromRGB(150, 150, 200)
    versionText.TextScaled = true
    versionText.Font = Enum.Font.Gotham
    versionText.Parent = logoContainer
    
    -- Sistema de loading avançado
    local loadingContainer = Instance.new("Frame")
    loadingContainer.Size = UDim2.new(0.7, 0, 0.4, 0)
    loadingContainer.Position = UDim2.new(0.15, 0, 0.45, 0)
    loadingContainer.BackgroundTransparency = 1
    loadingContainer.Parent = background
    
    -- Círculo de loading com pontos
    local loadingCircle = Instance.new("Frame")
    loadingCircle.Size = UDim2.new(0.5, 0, 0.5, 0)
    loadingCircle.Position = UDim2.new(0.25, 0, 0.1, 0)
    loadingCircle.BackgroundTransparency = 1
    loadingCircle.Parent = loadingContainer
    
    local dots = {}
    for i = 1, 12 do
        local dot = Instance.new("Frame")
        dot.Size = UDim2.new(0.08, 0, 0.08, 0)
        dot.BackgroundColor3 = Color3.fromHSV((i-1) / 12, 0.8, 1)
        dot.BorderSizePixel = 0
        dot.Parent = loadingCircle
        
        Utils.createCorner(dot, 50)
        
        local angle = (i - 1) * (360 / 12)
        local radians = math.rad(angle)
        local x = 0.46 + 0.35 * math.cos(radians)
        local y = 0.46 + 0.35 * math.sin(radians)
        dot.Position = UDim2.new(x, 0, y, 0)
        
        table.insert(dots, dot)
    end
    
    -- Barra de progresso moderna
    local progressContainer = Instance.new("Frame")
    progressContainer.Size = UDim2.new(0.9, 0, 0.08, 0)
    progressContainer.Position = UDim2.new(0.05, 0, 0.7, 0)
    progressContainer.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
    progressContainer.BorderSizePixel = 0
    progressContainer.Parent = loadingContainer
    
    Utils.createCorner(progressContainer, 15)
    
    local progressBar = Instance.new("Frame")
    progressBar.Size = UDim2.new(0, 0, 1, 0)
    progressBar.BackgroundColor3 = CONFIG.COLORS.PRIMARY
    progressBar.BorderSizePixel = 0
    progressBar.Parent = progressContainer
    
    Utils.createCorner(progressBar, 15)
    Utils.createGradient(progressBar, {
        ColorSequenceKeypoint.new(0, CONFIG.COLORS.PRIMARY),
        ColorSequenceKeypoint.new(1, CONFIG.COLORS.SECONDARY)
    }, 0)
    
    -- Porcentagem
    local percentageText = Instance.new("TextLabel")
    percentageText.Size = UDim2.new(1, 0, 1, 0)
    percentageText.BackgroundTransparency = 1
    percentageText.Text = "0%"
    percentageText.TextColor3 = Color3.fromRGB(255, 255, 255)
    percentageText.TextScaled = true
    percentageText.Font = Enum.Font.GothamBold
    percentageText.Parent = progressContainer
    
    -- Status do loading
    local statusText = Instance.new("TextLabel")
    statusText.Size = UDim2.new(1, 0, 0.15, 0)
    statusText.Position = UDim2.new(0, 0, 0.85, 0)
    statusText.BackgroundTransparency = 1
    statusText.Text = "Inicializando..."
    statusText.TextColor3 = Color3.fromRGB(180, 180, 220)
    statusText.TextScaled = true
    statusText.Font = Enum.Font.Gotham
    statusText.Parent = loadingContainer
    
    return {
        gui = surfaceGui,
        dots = dots,
        progressBar = progressBar,
        percentageText = percentageText,
        statusText = statusText,
        logoGlow = logoGlow
    }
end

function LoadingSystem.animateLoading(elements, onComplete)
    local dots = elements.dots
    local progressBar = elements.progressBar
    local percentageText = elements.percentageText
    local statusText = elements.statusText
    local logoGlow = elements.logoGlow
    
    local loadingSteps = {
        "Inicializando sistema...",
        "Carregando kernel...",
        "Configurando drivers...",
        "Iniciando serviços...",
        "Carregando interface...",
        "Conectando redes...",
        "Configurando apps...",
        "Otimizando performance...",
        "Finalizando inicialização...",
        "Sistema pronto!"
    }
    
    -- Animação dos pontos
    spawn(function()
        while elements.gui.Parent do
            for i, dot in ipairs(dots) do
                local delay = (i - 1) * 0.08
                local alpha = (math.sin(tick() * 6 + delay) + 1) / 2
                dot.BackgroundTransparency = 1 - alpha * 0.8
                
                local scale = 0.6 + alpha * 0.4
                dot.Size = UDim2.new(0.08 * scale, 0, 0.08 * scale, 0)
            end
            RunService.Heartbeat:Wait()
        end
    end)
    
    -- Animação do brilho do logo
    spawn(function()
        while elements.gui.Parent do
            local alpha = (math.sin(tick() * 3) + 1) / 2
            logoGlow.TextTransparency = 0.3 + alpha * 0.4
            RunService.Heartbeat:Wait()
        end
    end)
    
    -- Progresso principal
    spawn(function()
        local progress = 0
        local stepIndex = 1
        
        while progress < 1 and elements.gui.Parent do
            progress = math.min(progress + CONFIG.LOADING_SPEED, 1)
            
            -- Atualizar barra
            local tweenInfo = TweenInfo.new(0.2, Enum.EasingStyle.Quad)
            TweenService:Create(progressBar, tweenInfo, {
                Size = UDim2.new(progress, 0, 1, 0)
            }):Play()
            
            -- Atualizar porcentagem
            percentageText.Text = math.floor(progress * 100) .. "%"
            
            -- Atualizar status
            local newStepIndex = math.ceil(progress * #loadingSteps)
            if newStepIndex ~= stepIndex and newStepIndex <= #loadingSteps then
                stepIndex = newStepIndex
                statusText.Text = loadingSteps[stepIndex]
                
                -- Efeito de digitação
                local originalText = loadingSteps[stepIndex]
                statusText.Text = ""
                for i = 1, #originalText do
                    statusText.Text = string.sub(originalText, 1, i)
                    wait(0.02)
                end
            end
            
            RunService.Heartbeat:Wait()
        end
        
        wait(1)
        if onComplete then onComplete() end
    end)
end

-- ════════════════════════════════════════════════════════════════
-- 📱 INTERFACE PRINCIPAL DO CELULAR
-- ════════════════════════════════════════════════════════════════

local PhoneInterface = {}

function PhoneInterface.createMainInterface(screen)
    local surfaceGui = Instance.new("SurfaceGui")
    surfaceGui.Face = Enum.NormalId.Front
    surfaceGui.Parent = screen
    
    -- Fundo principal
    local mainFrame = Instance.new("Frame")
    mainFrame.Size = UDim2.new(1, 0, 1, 0)
    mainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
    mainFrame.BorderSizePixel = 0
    mainFrame.Parent = surfaceGui
    
    Utils.createGradient(mainFrame, {
        ColorSequenceKeypoint.new(0, Color3.fromRGB(30, 30, 50)),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(20, 20, 30)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(15, 15, 25))
    })
    
    -- Barra de status
    local statusBar = Instance.new("Frame")
    statusBar.Size = UDim2.new(1, 0, 0.08, 0)
    statusBar.BackgroundColor3 = Color3.fromRGB(10, 10, 15)
    statusBar.BorderSizePixel = 0
    statusBar.Parent = mainFrame
    
    -- Informações do status
    local timeLabel = Instance.new("TextLabel")
    timeLabel.Size = UDim2.new(0.25, 0, 1, 0)
    timeLabel.Position = UDim2.new(0.05, 0, 0, 0)
    timeLabel.BackgroundTransparency = 1
    timeLabel.Text = os.date("%H:%M")
    timeLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    timeLabel.TextScaled = true
    timeLabel.Font = Enum.Font.GothamBold
    timeLabel.Parent = statusBar
    
    local signalLabel = Instance.new("TextLabel")
    signalLabel.Size = UDim2.new(0.2, 0, 1, 0)
    signalLabel.Position = UDim2.new(0.35, 0, 0, 0)
    signalLabel.BackgroundTransparency = 1
    signalLabel.Text = "📶 5G"
    signalLabel.TextColor3 = CONFIG.COLORS.PRIMARY
    signalLabel.TextScaled = true
    signalLabel.Font = Enum.Font.Gotham
    signalLabel.Parent = statusBar
    
    local batteryLabel = Instance.new("TextLabel")
    batteryLabel.Size = UDim2.new(0.25, 0, 1, 0)
    batteryLabel.Position = UDim2.new(0.7, 0, 0, 0)
    batteryLabel.BackgroundTransparency = 1
    batteryLabel.Text = "🔋 87%"
    batteryLabel.TextColor3 = Color3.fromRGB(0, 255, 100)
    batteryLabel.TextScaled = true
    batteryLabel.Font = Enum.Font.Gotham
    batteryLabel.Parent = statusBar
    
    return surfaceGui, mainFrame
end

function PhoneInterface.createAppsGrid(parent)
    local appsContainer = Instance.new("ScrollingFrame")
    appsContainer.Size = UDim2.new(0.9, 0, 0.75, 0)
    appsContainer.Position = UDim2.new(0.05, 0, 0.12, 0)
    appsContainer.BackgroundTransparency = 1
    appsContainer.BorderSizePixel = 0
    appsContainer.ScrollBarThickness = 0
    appsContainer.CanvasSize = UDim2.new(0, 0, 2, 0)
    appsContainer.Parent = parent
    
    local gridLayout = Instance.new("UIGridLayout")
    gridLayout.CellSize = UDim2.new(0.22, 0, 0.15, 0)
    gridLayout.CellPadding = UDim2.new(0.02, 0, 0.02, 0)
    gridLayout.Parent = appsContainer
    
    local apps = {
        {name = "📞", title = "Telefone", color = Color3.fromRGB(0, 200, 100), func = "phone"},
        {name = "💬", title = "Mensagens", color = Color3.fromRGB(0, 150, 255), func = "messages"},
        {name = "📧", title = "Email", color = Color3.fromRGB(255, 100, 100), func = "email"},
        {name = "📷", title = "Câmera", color = Color3.fromRGB(100, 255, 100), func = "camera"},
        {name = "🎵", title = "Música", color = Color3.fromRGB(255, 100, 255), func = "music"},
        {name = "🌐", title = "Safari", color = Color3.fromRGB(100, 150, 255), func = "browser"},
        {name = "⚙️", title = "Ajustes", color = Color3.fromRGB(150, 150, 150), func = "settings"},
        {name = "🎮", title = "Jogos", color = Color3.fromRGB(255, 200, 100), func = "games"},
        {name = "📱", title = "Contatos", color = Color3.fromRGB(100, 255, 255), func = "contacts"},
        {name = "📰", title = "Notícias", color = Color3.fromRGB(255, 255, 100), func = "news"},
        {name = "🗓️", title = "Calendário", color = Color3.fromRGB(255, 150, 100), func = "calendar"},
        {name = "📊", title = "Bolsa", color = Color3.fromRGB(100, 200, 150), func = "stocks"},
        {name = "🎧", title = "Podcast", color = Color3.fromRGB(200, 100, 200), func = "podcast"},
        {name = "🏪", title = "App Store", color = Color3.fromRGB(0, 150, 255), func = "appstore"},
        {name = "☁️", title = "iCloud", color = Color3.fromRGB(150, 200, 255), func = "cloud"},
        {name = "💳", title = "Carteira", color = Color3.fromRGB(50, 50, 50), func = "wallet"}
    }
    
    for i, app in ipairs(apps) do
        local appButton = Instance.new("TextButton")
        appButton.Size = UDim2.new(1, 0, 1, 0)
        appButton.BackgroundColor3 = app.color
        appButton.BorderSizePixel = 0
        appButton.Text = ""
        appButton.Parent = appsContainer
        
        Utils.createCorner(appButton, 15)
        
        local iconLabel = Instance.new("TextLabel")
        iconLabel.Size = UDim2.new(1, 0, 0.6, 0)
        iconLabel.Position = UDim2.new(0, 0, 0.1, 0)
        iconLabel.BackgroundTransparency = 1
        iconLabel.Text = app.name
        iconLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
        iconLabel.TextScaled = true
        iconLabel.Font = Enum.Font.GothamBold
        iconLabel.Parent = appButton
        
        local titleLabel = Instance.new("TextLabel")
        titleLabel.Size = UDim2.new(1, 0, 0.25, 0)
        titleLabel.Position = UDim2.new(0, 0, 0.72, 0)
        titleLabel.BackgroundTransparency = 1
        titleLabel.Text = app.title
        titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
        titleLabel.TextScaled = true
        titleLabel.Font = Enum.Font.Gotham
        titleLabel.Parent = appButton
        
        -- Eventos do app
        appButton.MouseButton1Click:Connect(function()
            Utils.playClickEffect(appButton)
            PhoneInterface.openApp(app)
        end)
        
        appButton.MouseEnter:Connect(function()
            local hoverTween = TweenService:Create(appButton, TweenInfo.new(0.2), {
                BackgroundColor3 = Color3.new(
                    math.min(app.color.R + 0.1, 1),
                    math.min(app.color.G + 0.1, 1),
                    math.min(app.color.B + 0.1, 1)
                )
            })
            hoverTween:Play()
        end)
        
        appButton.MouseLeave:Connect(function()
            local resetTween = TweenService:Create(appButton, TweenInfo.new(0.2), {
                BackgroundColor3 = app.color
            })
            resetTween:Play()
        end)
    end
    
    return appsContainer
end

function PhoneInterface.createDock(parent)
    local dock = Instance.new("Frame")
    dock.Size = UDim2.new(0.8, 0, 0.1, 0)
    dock.Position = UDim2.new(0.1, 0, 0.88, 0)
    dock.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
    dock.BorderSizePixel = 0
    dock.Parent = parent
    
    Utils.createCorner(dock, 20)
    
    local dockLayout = Instance.new("UIListLayout")
    dockLayout.FillDirection = Enum.FillDirection.Horizontal
    dockLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
    dockLayout.VerticalAlignment = Enum.VerticalAlignment.Center
    dockLayout.Padding = UDim.new(0, 15)
    dockLayout.Parent = dock
    
    local dockApps = {"📞", "💬", "📧", "🌐"}
    for _, emoji in ipairs(dockApps) do
        local dockButton = Instance.new("TextButton")
        dockButton.Size = UDim2.new(0, 50, 0, 50)
        dockButton.BackgroundColor3 = Color3.fromRGB(80, 80, 120)
        dockButton.BorderSizePixel = 0
        dockButton.Text = emoji
        dockButton.TextScaled = true
        dockButton.Font = Enum.Font.GothamBold
        dockButton.Parent = dock
        
        Utils.createCorner(dockButton, 12)
        
        dockButton.MouseButton1Click:Connect(function()
            Utils.playClickEffect(dockButton)
        end)
    end
    
    return dock
end

function PhoneInterface.openApp(app)
    -- Sistema de notificações
    if game:GetService("StarterGui") then
        game:GetService("StarterGui"):SetCore("ChatMakeSystemMessage", {
            Text = "📱 Abrindo " .. app.title .. "...",
            Color = app.color,
            Font = Enum.Font.GothamBold,
            FontSize = Enum.FontSize.Size18
        })
    end
    
    print("📱 App aberto:", app.title, "|", app.name)
end

-- ════════════════════════════════════════════════════════════════
-- 🎮 SISTEMA PRINCIPAL
-- ════════════════════════════════════════════════════════════════

local PhoneSystem = {}

function PhoneSystem.createCompletePhone()
    print("🔥 Iniciando criação do celular completo...")
    
    -- Criar modelo físico
    local phoneModel, modelScreen = PhoneBuilder.createPhoneModel()
    
    -- Criar ferramenta
    local phoneTool, toolScreen = PhoneBuilder.createTool()
    
    -- Adicionar loading ao modelo
    local loadingElements = LoadingSystem.createLoadingScreen(modelScreen)
    
    LoadingSystem.animateLoading(loadingElements, function()
        print("✅ Loading concluído no modelo!")
        wait(2)
        
        -- Transição para interface principal
        local interfaceGui, mainFrame = PhoneInterface.createMainInterface(modelScreen)
        loadingElements.gui:Destroy()
        
        PhoneInterface.createAppsGrid(mainFrame)
        PhoneInterface.createDock(mainFrame)
    end)
    
    -- Configurar ferramenta
    phoneTool.Equipped:Connect(function()
        print("📱 Celular equipado!")
        
        -- Criar interface na ferramenta
        local toolGui, toolMainFrame = PhoneInterface.createMainInterface(toolScreen)
        PhoneInterface.createAppsGrid(toolMainFrame)
        PhoneInterface.createDock(toolMainFrame)
        
        -- Efeito de vibração
        spawn(function()
            while phoneTool.Parent == player.Character do
                local randomOffset = Vector3.new(
                    math.random(-1, 1) * 0.005,
                    math.random(-1, 1) * 0.005,
                    0
                )
                
                if phoneTool.Handle then
                    phoneTool.Handle.CFrame = phoneTool.Handle.CFrame + randomOffset
                end
                
                wait(0.2)
            end
        end)
        
        -- Notificação
        if game:GetService("StarterGui") then
            game:GetService("StarterGui"):SetCore("ChatMakeSystemMessage", {
                Text = "📱 " .. CONFIG.PHONE_NAME .. " ativado! Toque nos apps para interagir.",
                Color = CONFIG.COLORS.PRIMARY,
                Font = Enum.Font.GothamBold,
                FontSize = Enum.FontSize.Size18
            })
        end
    end)
    
    phoneTool.Unequipped:Connect(function()
        print("📱 Celular guardado!")
    end)
    
    phoneTool.Activated:Connect(function()
        -- Efeito de ativação
        local originalMaterial = toolScreen.Material
        toolScreen.Material = Enum.Material.ForceField
        
        wait(0.3)
        toolScreen.Material = originalMaterial
        
        print("📱 Tela ativada!")
    end)
    
    -- Adicionar à mochila
    if player and player:FindFirstChild("Backpack") then
        phoneTool.Parent = player.Backpack
    end
    
    -- Animação contínua do modelo
    spawn(function()
        while phoneModel.Parent do
            local rotation = phoneModel.PhoneBody.CFrame
            phoneModel.PhoneBody.CFrame = rotation * CFrame.Angles(0, math.rad(0.3), 0)
            wait(0.05)
        end
    end)
    
    print("🎉 Sistema completo criado!")
    print("📱 Modelo no workspace:", phoneModel.Name)
    print("🎮 Ferramenta na mochila:", phoneTool.Name)
    
    return {
        model = phoneModel,
        tool = phoneTool,
        screens = {modelScreen, toolScreen}
    }
end

-- ════════════════════════════════════════════════════════════════
-- 🚀 EXECUÇÃO
-- ════════════════════════════════════════════════════════════════

-- Aguardar jogador (se necessário)
if not player then
    Players.PlayerAdded:Wait()
    player = Players:GetChildren()[1]
end

-- Aguardar character (se for LocalScript)
if player and not player.Character then
    player.CharacterAdded:Wait()
end

-- Executar sistema
local phoneSystem = PhoneSystem.createCompletePhone()

print("━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━")
print("✅ CELULAR COMPLETO CRIADO COM SUCESSO!")
print("📱 Modelo físico no workspace com loading animado")
print("🎮 Ferramenta na mochila com interface completa")
print("🌟 Todos os efeitos visuais ativos")
print("━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━")