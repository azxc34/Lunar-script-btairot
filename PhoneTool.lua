-- Script para criar uma ferramenta de celular equipável
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer

-- Função para criar a ferramenta de celular
local function createPhoneTool()
    local tool = Instance.new("Tool")
    tool.Name = "Celular Moderno"
    tool.RequiresHandle = true
    tool.ToolTip = "Clique para usar seu celular! 📱"
    
    -- Handle (parte que o jogador segura)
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
    
    -- Weld para manter a tela anexada ao handle
    local weld = Instance.new("WeldConstraint")
    weld.Part0 = handle
    weld.Part1 = screen
    weld.Parent = handle
    
    -- Posicionar a tela na frente do handle
    screen.CFrame = handle.CFrame * CFrame.new(0, 0, 0.06)
    
    -- Botão home pequeno
    local homeButton = Instance.new("Part")
    homeButton.Name = "HomeButton"
    homeButton.Size = Vector3.new(0.08, 0.08, 0.02)
    homeButton.Shape = Enum.PartType.Cylinder
    homeButton.Material = Enum.Material.SmoothPlastic
    homeButton.BrickColor = BrickColor.new("Dark stone grey")
    homeButton.CanCollide = false
    homeButton.Parent = tool
    
    local homeWeld = Instance.new("WeldConstraint")
    homeWeld.Part0 = handle
    homeWeld.Part1 = homeButton
    homeWeld.Parent = handle
    
    return tool, screen
end

-- Função para criar interface quando equipado
local function createPhoneGUI(screen)
    local surfaceGui = Instance.new("SurfaceGui")
    surfaceGui.Face = Enum.NormalId.Front
    surfaceGui.Parent = screen
    
    -- Fundo principal
    local mainFrame = Instance.new("Frame")
    mainFrame.Size = UDim2.new(1, 0, 1, 0)
    mainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
    mainFrame.BorderSizePixel = 0
    mainFrame.Parent = surfaceGui
    
    -- Gradiente de fundo
    local gradient = Instance.new("UIGradient")
    gradient.Color = ColorSequence.new{
        ColorSequenceKeypoint.new(0, Color3.fromRGB(30, 30, 50)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(15, 15, 25))
    }
    gradient.Rotation = 45
    gradient.Parent = mainFrame
    
    -- Barra de status no topo
    local statusBar = Instance.new("Frame")
    statusBar.Size = UDim2.new(1, 0, 0.08, 0)
    statusBar.Position = UDim2.new(0, 0, 0, 0)
    statusBar.BackgroundColor3 = Color3.fromRGB(10, 10, 15)
    statusBar.BorderSizePixel = 0
    statusBar.Parent = mainFrame
    
    -- Hora no status bar
    local timeLabel = Instance.new("TextLabel")
    timeLabel.Size = UDim2.new(0.3, 0, 1, 0)
    timeLabel.Position = UDim2.new(0.05, 0, 0, 0)
    timeLabel.BackgroundTransparency = 1
    timeLabel.Text = os.date("%H:%M")
    timeLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    timeLabel.TextScaled = true
    timeLabel.Font = Enum.Font.GothamBold
    timeLabel.Parent = statusBar
    
    -- Bateria no status bar
    local batteryLabel = Instance.new("TextLabel")
    batteryLabel.Size = UDim2.new(0.2, 0, 1, 0)
    batteryLabel.Position = UDim2.new(0.75, 0, 0, 0)
    batteryLabel.BackgroundTransparency = 1
    batteryLabel.Text = "🔋 85%"
    batteryLabel.TextColor3 = Color3.fromRGB(0, 255, 100)
    batteryLabel.TextScaled = true
    batteryLabel.Font = Enum.Font.Gotham
    batteryLabel.Parent = statusBar
    
    -- Container de apps
    local appsContainer = Instance.new("Frame")
    appsContainer.Size = UDim2.new(0.9, 0, 0.8, 0)
    appsContainer.Position = UDim2.new(0.05, 0, 0.15, 0)
    appsContainer.BackgroundTransparency = 1
    appsContainer.Parent = mainFrame
    
    -- Grid layout para os apps
    local gridLayout = Instance.new("UIGridLayout")
    gridLayout.CellSize = UDim2.new(0.22, 0, 0.18, 0)
    gridLayout.CellPadding = UDim2.new(0.02, 0, 0.02, 0)
    gridLayout.Parent = appsContainer
    
    -- Apps do celular
    local apps = {
        {name = "📧 Email", color = Color3.fromRGB(255, 100, 100)},
        {name = "📷 Câmera", color = Color3.fromRGB(100, 255, 100)},
        {name = "🎵 Música", color = Color3.fromRGB(255, 150, 255)},
        {name = "🌐 Internet", color = Color3.fromRGB(100, 150, 255)},
        {name = "⚙️ Config", color = Color3.fromRGB(150, 150, 150)},
        {name = "🎮 Jogos", color = Color3.fromRGB(255, 200, 100)},
        {name = "📱 Contatos", color = Color3.fromRGB(100, 255, 255)},
        {name = "📰 Notícias", color = Color3.fromRGB(255, 255, 100)}
    }
    
    -- Criar ícones dos apps
    for i, app in ipairs(apps) do
        local appButton = Instance.new("TextButton")
        appButton.Size = UDim2.new(1, 0, 1, 0)
        appButton.BackgroundColor3 = app.color
        appButton.BorderSizePixel = 0
        appButton.Text = app.name
        appButton.TextColor3 = Color3.fromRGB(255, 255, 255)
        appButton.TextScaled = true
        appButton.Font = Enum.Font.GothamBold
        appButton.Parent = appsContainer
        
        -- Bordas arredondadas
        local corner = Instance.new("UICorner")
        corner.CornerRadius = UDim.new(0, 8)
        corner.Parent = appButton
        
        -- Efeito de clique
        appButton.MouseButton1Click:Connect(function()
            -- Animação de clique
            local originalSize = appButton.Size
            local clickTween = TweenService:Create(appButton, TweenInfo.new(0.1), {Size = UDim2.new(0.9, 0, 0.9, 0)})
            local returnTween = TweenService:Create(appButton, TweenInfo.new(0.1), {Size = originalSize})
            
            clickTween:Play()
            clickTween.Completed:Connect(function()
                returnTween:Play()
            end)
            
            -- Mostrar mensagem no chat
            local chatMessage = "📱 Abrindo " .. app.name .. "..."
            game:GetService("StarterGui"):SetCore("ChatMakeSystemMessage", {
                Text = chatMessage,
                Color = app.color,
                Font = Enum.Font.GothamBold,
                FontSize = Enum.FontSize.Size18
            })
        end)
        
        -- Efeito hover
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
            local hoverTween = TweenService:Create(appButton, TweenInfo.new(0.2), {BackgroundColor3 = app.color})
            hoverTween:Play()
        end)
    end
    
    -- Dock inferior
    local dock = Instance.new("Frame")
    dock.Size = UDim2.new(0.8, 0, 0.12, 0)
    dock.Position = UDim2.new(0.1, 0, 0.85, 0)
    dock.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
    dock.BorderSizePixel = 0
    dock.Parent = mainFrame
    
    local dockCorner = Instance.new("UICorner")
    dockCorner.CornerRadius = UDim.new(0, 15)
    dockCorner.Parent = dock
    
    -- Apps favoritos no dock
    local dockLayout = Instance.new("UIListLayout")
    dockLayout.FillDirection = Enum.FillDirection.Horizontal
    dockLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
    dockLayout.VerticalAlignment = Enum.VerticalAlignment.Center
    dockLayout.Padding = UDim.new(0, 10)
    dockLayout.Parent = dock
    
    local dockApps = {"📞", "💬", "📧", "🌐"}
    for _, emoji in ipairs(dockApps) do
        local dockButton = Instance.new("TextButton")
        dockButton.Size = UDim2.new(0, 40, 0, 40)
        dockButton.BackgroundColor3 = Color3.fromRGB(80, 80, 120)
        dockButton.BorderSizePixel = 0
        dockButton.Text = emoji
        dockButton.TextScaled = true
        dockButton.Font = Enum.Font.GothamBold
        dockButton.Parent = dock
        
        local dockCorner = Instance.new("UICorner")
        dockCorner.CornerRadius = UDim.new(0, 10)
        dockCorner.Parent = dockButton
    end
    
    return surfaceGui
end

-- Função para adicionar efeitos quando equipado
local function addPhoneEffects(tool, screen)
    local gui = createPhoneGUI(screen)
    
    -- Efeito de vibração sutil quando usando
    spawn(function()
        while tool.Parent == player.Character do
            local randomOffset = Vector3.new(
                math.random(-1, 1) * 0.01,
                math.random(-1, 1) * 0.01,
                0
            )
            
            if tool.Handle then
                local currentCFrame = tool.Handle.CFrame
                tool.Handle.CFrame = currentCFrame + randomOffset
            end
            
            wait(0.1)
        end
    end)
    
    -- Atualizar hora a cada minuto
    spawn(function()
        while tool.Parent == player.Character do
            if gui and gui:FindFirstChild("Frame") then
                local statusBar = gui.Frame:FindFirstChild("Frame")
                if statusBar then
                    local timeLabel = statusBar:FindFirstChild("TextLabel")
                    if timeLabel then
                        timeLabel.Text = os.date("%H:%M")
                    end
                end
            end
            wait(60)
        end
    end)
    
    return gui
end

-- Função principal para criar e configurar a ferramenta
local function setupPhoneTool()
    local tool, screen = createPhoneTool()
    
    -- Eventos da ferramenta
    tool.Equipped:Connect(function()
        print("📱 Celular equipado!")
        addPhoneEffects(tool, screen)
        
        -- Mensagem de boas-vindas
        game:GetService("StarterGui"):SetCore("ChatMakeSystemMessage", {
            Text = "📱 Celular ativado! Toque nos apps para interagir.",
            Color = Color3.fromRGB(0, 200, 255),
            Font = Enum.Font.GothamBold,
            FontSize = Enum.FontSize.Size18
        })
    end)
    
    tool.Unequipped:Connect(function()
        print("📱 Celular guardado!")
    end)
    
    tool.Activated:Connect(function()
        -- Efeito de "ligar tela" quando ativado
        local originalMaterial = screen.Material
        screen.Material = Enum.Material.ForceField
        
        wait(0.2)
        screen.Material = originalMaterial
        
        print("📱 Tela do celular ativada!")
    end)
    
    -- Adicionar à mochila do jogador
    tool.Parent = player.Backpack
    
    print("🔥 Ferramenta de celular criada e adicionada à mochila!")
    
    return tool
end

-- Executar
setupPhoneTool()