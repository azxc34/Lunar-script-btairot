-- Script para criar um celular bonito com tela de loading
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")

-- Função para criar o corpo do celular
local function createPhoneBody()
    local phone = Instance.new("Model")
    phone.Name = "SmartPhone"
    phone.Parent = workspace
    
    -- Corpo principal do celular
    local body = Instance.new("Part")
    body.Name = "PhoneBody"
    body.Size = Vector3.new(1.2, 2.4, 0.2)
    body.Position = Vector3.new(0, 5, 0)
    body.Material = Enum.Material.SmoothPlastic
    body.BrickColor = BrickColor.new("Really black")
    body.CanCollide = false
    body.Parent = phone
    
    -- Bordas arredondadas
    local corner = Instance.new("SpecialMesh")
    corner.MeshType = Enum.MeshType.Brick
    corner.Parent = body
    
    -- Tela do celular
    local screen = Instance.new("Part")
    screen.Name = "Screen"
    screen.Size = Vector3.new(1.0, 2.0, 0.05)
    screen.Position = Vector3.new(0, 5, 0.13)
    screen.Material = Enum.Material.Neon
    screen.BrickColor = BrickColor.new("Institutional white")
    screen.CanCollide = false
    screen.Parent = phone
    
    -- Botão home
    local homeButton = Instance.new("Part")
    homeButton.Name = "HomeButton"
    homeButton.Size = Vector3.new(0.15, 0.15, 0.05)
    homeButton.Position = Vector3.new(0, 3.7, 0.13)
    homeButton.Shape = Enum.PartType.Cylinder
    homeButton.Material = Enum.Material.SmoothPlastic
    homeButton.BrickColor = BrickColor.new("Dark stone grey")
    homeButton.CanCollide = false
    homeButton.Parent = phone
    
    -- Câmera frontal
    local camera = Instance.new("Part")
    camera.Name = "Camera"
    camera.Size = Vector3.new(0.1, 0.1, 0.05)
    camera.Position = Vector3.new(0, 6.0, 0.13)
    camera.Shape = Enum.PartType.Cylinder
    camera.Material = Enum.Material.Glass
    camera.BrickColor = BrickColor.new("Really black")
    camera.CanCollide = false
    camera.Parent = phone
    
    return phone, screen
end

-- Função para criar a interface de loading
local function createLoadingScreen(screen)
    -- SurfaceGui para a tela
    local surfaceGui = Instance.new("SurfaceGui")
    surfaceGui.Face = Enum.NormalId.Front
    surfaceGui.Parent = screen
    
    -- Fundo da tela
    local background = Instance.new("Frame")
    background.Size = UDim2.new(1, 0, 1, 0)
    background.Position = UDim2.new(0, 0, 0, 0)
    background.BackgroundColor3 = Color3.fromRGB(15, 15, 25)
    background.BorderSizePixel = 0
    background.Parent = surfaceGui
    
    -- Gradiente de fundo
    local gradient = Instance.new("UIGradient")
    gradient.Color = ColorSequence.new{
        ColorSequenceKeypoint.new(0, Color3.fromRGB(25, 25, 45)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(15, 15, 25))
    }
    gradient.Rotation = 45
    gradient.Parent = background
    
    -- Logo/Título
    local titleLabel = Instance.new("TextLabel")
    titleLabel.Size = UDim2.new(0.8, 0, 0.2, 0)
    titleLabel.Position = UDim2.new(0.1, 0, 0.2, 0)
    titleLabel.BackgroundTransparency = 1
    titleLabel.Text = "NEXUS OS"
    titleLabel.TextColor3 = Color3.fromRGB(0, 200, 255)
    titleLabel.TextScaled = true
    titleLabel.Font = Enum.Font.GothamBold
    titleLabel.Parent = background
    
    -- Efeito de brilho no título
    local titleGlow = Instance.new("TextLabel")
    titleGlow.Size = titleLabel.Size
    titleGlow.Position = titleLabel.Position
    titleGlow.BackgroundTransparency = 1
    titleGlow.Text = titleLabel.Text
    titleGlow.TextColor3 = Color3.fromRGB(100, 220, 255)
    titleGlow.TextScaled = true
    titleGlow.Font = Enum.Font.GothamBold
    titleGlow.TextTransparency = 0.7
    titleGlow.Parent = background
    
    -- Container do loading
    local loadingContainer = Instance.new("Frame")
    loadingContainer.Size = UDim2.new(0.6, 0, 0.3, 0)
    loadingContainer.Position = UDim2.new(0.2, 0, 0.5, 0)
    loadingContainer.BackgroundTransparency = 1
    loadingContainer.Parent = background
    
    -- Círculo de loading principal
    local loadingCircle = Instance.new("Frame")
    loadingCircle.Size = UDim2.new(0.4, 0, 0.4, 0)
    loadingCircle.Position = UDim2.new(0.3, 0, 0.1, 0)
    loadingCircle.BackgroundTransparency = 1
    loadingCircle.Parent = loadingContainer
    
    -- Criar pontos de loading em círculo
    local dots = {}
    for i = 1, 8 do
        local dot = Instance.new("Frame")
        dot.Size = UDim2.new(0.15, 0, 0.15, 0)
        dot.BackgroundColor3 = Color3.fromRGB(0, 150 + i * 10, 255)
        dot.BorderSizePixel = 0
        dot.Parent = loadingCircle
        
        -- Fazer os pontos redondos
        local corner = Instance.new("UICorner")
        corner.CornerRadius = UDim.new(1, 0)
        corner.Parent = dot
        
        -- Posicionar em círculo
        local angle = (i - 1) * (360 / 8)
        local radians = math.rad(angle)
        local x = 0.425 + 0.3 * math.cos(radians)
        local y = 0.425 + 0.3 * math.sin(radians)
        dot.Position = UDim2.new(x, 0, y, 0)
        
        table.insert(dots, dot)
    end
    
    -- Barra de progresso
    local progressContainer = Instance.new("Frame")
    progressContainer.Size = UDim2.new(0.8, 0, 0.08, 0)
    progressContainer.Position = UDim2.new(0.1, 0, 0.7, 0)
    progressContainer.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
    progressContainer.BorderSizePixel = 0
    progressContainer.Parent = loadingContainer
    
    local progressCorner = Instance.new("UICorner")
    progressCorner.CornerRadius = UDim.new(0, 10)
    progressCorner.Parent = progressContainer
    
    local progressBar = Instance.new("Frame")
    progressBar.Size = UDim2.new(0, 0, 1, 0)
    progressBar.Position = UDim2.new(0, 0, 0, 0)
    progressBar.BackgroundColor3 = Color3.fromRGB(0, 200, 255)
    progressBar.BorderSizePixel = 0
    progressBar.Parent = progressContainer
    
    local barCorner = Instance.new("UICorner")
    barCorner.CornerRadius = UDim.new(0, 10)
    barCorner.Parent = progressBar
    
    -- Texto de loading
    local loadingText = Instance.new("TextLabel")
    loadingText.Size = UDim2.new(1, 0, 0.15, 0)
    loadingText.Position = UDim2.new(0, 0, 0.85, 0)
    loadingText.BackgroundTransparency = 1
    loadingText.Text = "Inicializando sistema..."
    loadingText.TextColor3 = Color3.fromRGB(150, 150, 200)
    loadingText.TextScaled = true
    loadingText.Font = Enum.Font.Gotham
    loadingText.Parent = loadingContainer
    
    -- Partículas de fundo
    local particlesFrame = Instance.new("Frame")
    particlesFrame.Size = UDim2.new(1, 0, 1, 0)
    particlesFrame.Position = UDim2.new(0, 0, 0, 0)
    particlesFrame.BackgroundTransparency = 1
    particlesFrame.Parent = background
    
    -- Criar partículas flutuantes
    for i = 1, 15 do
        local particle = Instance.new("Frame")
        particle.Size = UDim2.new(0, math.random(2, 6), 0, math.random(2, 6))
        particle.Position = UDim2.new(math.random(), 0, math.random(), 0)
        particle.BackgroundColor3 = Color3.fromRGB(0, 150 + math.random(0, 105), 255)
        particle.BackgroundTransparency = 0.7
        particle.BorderSizePixel = 0
        particle.Parent = particlesFrame
        
        local particleCorner = Instance.new("UICorner")
        particleCorner.CornerRadius = UDim.new(1, 0)
        particleCorner.Parent = particle
    end
    
    return {
        dots = dots,
        progressBar = progressBar,
        loadingText = loadingText,
        titleGlow = titleGlow,
        particles = particlesFrame:GetChildren()
    }
end

-- Função para animar o loading
local function animateLoading(loadingElements)
    local dots = loadingElements.dots
    local progressBar = loadingElements.progressBar
    local loadingText = loadingElements.loadingText
    local titleGlow = loadingElements.titleGlow
    
    -- Animação dos pontos rotativos
    spawn(function()
        local rotation = 0
        while true do
            for i, dot in ipairs(dots) do
                local delay = (i - 1) * 0.1
                local alpha = math.sin(tick() * 5 + delay) * 0.5 + 0.5
                dot.BackgroundTransparency = 1 - alpha
                
                -- Efeito de escala
                local scale = 0.8 + alpha * 0.4
                dot.Size = UDim2.new(0.15 * scale, 0, 0.15 * scale, 0)
            end
            RunService.Heartbeat:Wait()
        end
    end)
    
    -- Animação da barra de progresso
    spawn(function()
        local progress = 0
        local loadingSteps = {
            "Inicializando sistema...",
            "Carregando interface...",
            "Conectando serviços...",
            "Configurando aplicativos...",
            "Finalizando..."
        }
        
        while progress < 1 do
            progress = math.min(progress + 0.005, 1)
            
            -- Atualizar barra
            local tweenInfo = TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
            local tween = TweenService:Create(progressBar, tweenInfo, {Size = UDim2.new(progress, 0, 1, 0)})
            tween:Play()
            
            -- Atualizar texto baseado no progresso
            local stepIndex = math.ceil(progress * #loadingSteps)
            if stepIndex > 0 and stepIndex <= #loadingSteps then
                loadingText.Text = loadingSteps[stepIndex]
            end
            
            RunService.Heartbeat:Wait()
        end
        
        -- Finalizar loading
        wait(1)
        loadingText.Text = "Sistema pronto!"
        loadingText.TextColor3 = Color3.fromRGB(0, 255, 150)
    end)
    
    -- Animação do brilho do título
    spawn(function()
        while true do
            local alpha = math.sin(tick() * 2) * 0.3 + 0.5
            titleGlow.TextTransparency = 0.4 + alpha * 0.3
            RunService.Heartbeat:Wait()
        end
    end)
    
    -- Animação das partículas
    spawn(function()
        while true do
            for _, particle in ipairs(loadingElements.particles) do
                if particle:IsA("Frame") then
                    local currentPos = particle.Position
                    local newY = currentPos.Y.Scale - 0.002
                    if newY < -0.1 then
                        newY = 1.1
                        particle.Position = UDim2.new(math.random(), 0, newY, 0)
                    else
                        particle.Position = UDim2.new(currentPos.X.Scale, 0, newY, 0)
                    end
                    
                    -- Efeito de fade
                    local alpha = math.sin(tick() * 3 + particle.Position.X.Scale * 10) * 0.3 + 0.5
                    particle.BackgroundTransparency = 0.5 + alpha * 0.3
                end
            end
            RunService.Heartbeat:Wait()
        end
    end)
end

-- Função principal
local function createSmartPhone()
    print("🔥 Criando celular bonito com loading...")
    
    local phone, screen = createPhoneBody()
    local loadingElements = createLoadingScreen(screen)
    
    -- Adicionar efeito de rotação suave ao celular
    spawn(function()
        while phone.Parent do
            local rotation = phone.PhoneBody.CFrame
            phone.PhoneBody.CFrame = rotation * CFrame.Angles(0, math.rad(0.5), 0)
            wait(0.1)
        end
    end)
    
    animateLoading(loadingElements)
    
    print("📱 Celular criado com sucesso!")
    print("✨ Loading animado ativo!")
    
    return phone
end

-- Executar
createSmartPhone()