-- Skyblock Plugin (Studio)
-- Provides toolbar controls to insert or run the Skyblock spawn/server script

local plugin = plugin
local Players = game:GetService("Players")
local ServerScriptService = game:GetService("ServerScriptService")
local Workspace = game:GetService("Workspace")

local toolbar = plugin:CreateToolbar("Skyblock")
local btn = toolbar:CreateButton("Skyblock", "Skyblock Tools", "")

local widgetInfo = DockWidgetPluginGuiInfo.new(Enum.InitialDockState.Float, true, true, 360, 220, 300, 180)
local widget = plugin:CreateDockWidgetPluginGui("SkyblockPluginDock", widgetInfo)
widget.Title = "Skyblock"
widget.Enabled = false

local root = Instance.new("Frame")
root.Size = UDim2.new(1,0,1,0)
root.BackgroundTransparency = 1
root.Parent = widget

local function makeButton(parent, text, y)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0, 160, 0, 32)
    b.Position = UDim2.new(0, 12, 0, y)
    b.Text = text
    b.Font = Enum.Font.SourceSans
    b.TextSize = 14
    b.Parent = parent
    return b
end

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -24, 0, 28)
title.Position = UDim2.new(0, 12, 0, 8)
title.BackgroundTransparency = 1
title.Text = "Skyblock Creator"
title.Font = Enum.Font.SourceSansBold
title.TextSize = 18
title.Parent = root

local insertBtn = makeButton(root, "Insert Server Script", 48)
local runNowBtn = makeButton(root, "Create Now (in Studio)", 96)
local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, -24, 0, 20)
status.Position = UDim2.new(0, 12, 1, -36)
status.BackgroundTransparency = 1
status.Text = ""
status.TextXAlignment = Enum.TextXAlignment.Left
status.Font = Enum.Font.SourceSans
status.TextSize = 14
status.Parent = root

local serverCode = [[
-- Guard: do not create duplicate runtime if already present
if workspace:FindFirstChild("SkyblockSpawnSystem") then return end

-- Professional Skyblock Spawn System
-- Created by: [Your Name]
-- Date: [Current Date]
-- Theme: Skyblock - Floating Islands, Medieval/Fantasy Style

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local ServerStorage = game:GetService("ServerStorage")
local MarketplaceService = game:GetService("MarketplaceService")

-- MATERIALS LIBRARY (Easy to change)
local MATERIALS = {
    -- Skyblock Theme Materials
    Grass = Enum.Material.Grass,
    Cobblestone = Enum.Material.Cobblestone,
    WoodPlanks = Enum.Material.WoodPlanks,
    Wood = Enum.Material.Wood,
    Slate = Enum.Material.Slate,
    Rock = Enum.Material.Rock,
    Sand = Enum.Material.Sand,
    Glass = Enum.Material.Glass,
    Neon = Enum.Material.Neon,
    Ice = Enum.Material.Ice,
    Brick = Enum.Material.Brick,
    Basalt = Enum.Material.Basalt,
    Mud = Enum.Material.Mud,
    LeafyGrass = Enum.Material.LeafyGrass,
    Glacier = Enum.Material.Glacier,
    
    -- Customizable properties
    Transparent = {
        Material = Enum.Material.Glass,
        Transparency = 0.7
    },
    Glowing = {
        Material = Enum.Material.Neon,
        Transparency = 0.3
    }
}

-- SKYBLOCK COLOR PALETTE
local COLORS = {
    -- Terrain Colors
    Grass = Color3.fromRGB(86, 125, 70),
    Dirt = Color3.fromRGB(107, 80, 55),
    Stone = Color3.fromRGB(128, 128, 128),
    Wood = Color3.fromRGB(101, 67, 33),
    Water = Color3.fromRGB(85, 170, 255),
    Cloud = Color3.fromRGB(245, 245, 245),
    
    -- Area Colors
    Spawn = Color3.fromRGB(65, 105, 225),      -- Royal Blue
    Shop = Color3.fromRGB(50, 205, 50),        -- Lime Green
    Instructions = Color3.fromRGB(255, 165, 0), -- Orange
    
    -- Decorative Colors
    Gold = Color3.fromRGB(255, 215, 0),
    Silver = Color3.fromRGB(192, 192, 192),
    Crystal = Color3.fromRGB(200, 230, 255),
    Torch = Color3.fromRGB(255, 100, 50)
}

-- SPAWN CONFIGURATION (Easy to customize)
local CONFIG = {
    IslandSize = 100,
    IslandHeight = 5,
    SkyHeight = 500,  -- Height above ground
    CloudLayers = 3,
    
    SpawnArea = {
        Radius = 15,
        Height = 2,
        Center = Vector3.new(0, 0, 0)
    },
    
    ShopArea = {
        Position = Vector3.new(40, 0, 0),
        Size = Vector3.new(25, 1, 25)
    },
    
    InstructionsArea = {
        Position = Vector3.new(-40, 0, 0),
        Size = Vector3.new(20, 15, 1)
    },
    
    TeleportPads = {
        {Name = "ToSpawn", Position = Vector3.new(20, 1.5, 20), Color = COLORS.Spawn},
        {Name = "ToShop", Position = Vector3.new(20, 1.5, -20), Color = COLORS.Shop},
        {Name = "ToInstructions", Position = Vector3.new(-20, 1.5, -20), Color = COLORS.Instructions}
    },
    
    -- Skyblock Features
    WaterLevel = 1,  -- Height of water layer
    TreeCount = 8,
    TorchCount = 12,
    ChestCount = 4
}

-- Create main containers
local SpawnContainer = Instance.new("Model")
SpawnContainer.Name = "SkyblockSpawnSystem"
SpawnContainer.Parent = workspace

local SkyblockIslands = Instance.new("Folder")
SkyblockIslands.Name = "SkyblockIslands"
SkyblockIslands.Parent = SpawnContainer

-- PART CREATION FUNCTION
local function CreatePart(name, size, position, color, material, transparency, canCollide, parent)
    local part = Instance.new("Part")
    part.Name = name
    part.Size = size
    part.Position = position
    part.Anchored = true
    part.CanCollide = canCollide
    part.Material = material
    part.Color = color
    part.Transparency = transparency
    part.Parent = parent or SpawnContainer
    return part
end

-- WEDGE PART FUNCTION
local function CreateWedge(name, size, position, color, material)
    local wedge = Instance.new("WedgePart")
    wedge.Name = name
    wedge.Size = size
    wedge.Position = position
    wedge.Anchored = true
    wedge.CanCollide = true
    wedge.Material = material
    wedge.Color = color
    wedge.Parent = SpawnContainer
    return wedge
end

-- CREATE FLOATING ISLAND BASE
print("🌴 Creating Skyblock Spawn Islands...")

-- Main Island
local mainIsland = CreatePart(
    "MainIsland",
    Vector3.new(CONFIG.IslandSize, CONFIG.IslandHeight, CONFIG.IslandSize),
    Vector3.new(0, CONFIG.SkyHeight, 0),
    COLORS.Grass,
    MATERIALS.Grass,
    0,
    true,
    SkyblockIslands
)

-- Add dirt layer underneath
local dirtLayer = CreatePart(
    "DirtLayer",
    Vector3.new(CONFIG.IslandSize, 3, CONFIG.IslandSize),
    Vector3.new(0, CONFIG.SkyHeight - 4, 0),
    COLORS.Dirt,
    MATERIALS.Mud,
    0,
    true,
    SkyblockIslands
)

-- Add stone base
local stoneBase = CreatePart(
    "StoneBase",
    Vector3.new(CONFIG.IslandSize + 10, 10, CONFIG.IslandSize + 10),
    Vector3.new(0, CONFIG.SkyHeight - 14, 0),
    COLORS.Stone,
    MATERIALS.Rock,
    0,
    true,
    SkyblockIslands
)

-- Create island edges (rocky appearance)
for i = 1, 32 do
    local angle = math.rad(i * 11.25)
    local radius = CONFIG.IslandSize / 2 - 5
    local x = math.cos(angle) * radius
    local z = math.sin(angle) * radius
    
    local edgeRock = CreatePart(
        "EdgeRock_" .. i,
        Vector3.new(math.random(5, 10), math.random(8, 15), math.random(5, 10)),
        Vector3.new(x, CONFIG.SkyHeight - 7, z),
        COLORS.Stone,
        MATERIALS.Basalt,
        0,
        true,
        SkyblockIslands
    )
end

-- Create water pool in center
local water = CreatePart(
    "WaterPool",
    Vector3.new(30, CONFIG.WaterLevel, 30),
    Vector3.new(0, CONFIG.SkyHeight + 0.1, 0),
    COLORS.Water,
    MATERIALS.Glass,
    0.5,
    false,
    SkyblockIslands
)

-- Make water look like water
water.Material = Enum.Material.Water
water.Transparency = 0.3

-- CREATE SKYBLOCK TREES
local function CreateTree(position, scale)
    local treeGroup = Instance.new("Model")
    treeGroup.Name = "SkyblockTree"
    
    -- Trunk
    local trunk = CreatePart(
        "Trunk",
        Vector3.new(3 * scale, 12 * scale, 3 * scale),
        position,
        COLORS.Wood,
        MATERIALS.Wood,
        0,
        true,
        treeGroup
    )
    
    -- Leaves (spherical)
    for i = 1, 5 do
        local leafLayer = CreatePart(
            "Leaves_" .. i,
            Vector3.new(10 * scale, 4 * scale, 10 * scale),
            position + Vector3.new(0, 6 + (i-1) * 3, 0),
            Color3.fromRGB(34, 139, 34),
            MATERIALS.LeafyGrass,
            0.2,
            true,
            treeGroup
        )
    end
    
    treeGroup.Parent = SkyblockIslands
    return treeGroup
end

-- Place trees around island
for i = 1, CONFIG.TreeCount do
    local angle = math.rad(i * (360 / CONFIG.TreeCount))
    local radius = CONFIG.IslandSize / 3
    local x = math.cos(angle) * radius
    local z = math.sin(angle) * radius
    
    CreateTree(
        Vector3.new(x, CONFIG.SkyHeight + 6, z),
        math.random(8, 12) / 10
    )
end

-- CREATE TORCHES
local function CreateTorch(position)
    local torchGroup = Instance.new("Model")
    torchGroup.Name = "Torch"
    
    -- Torch stand
    local stand = CreatePart(
        "Stand",
        Vector3.new(1, 4, 1),
        position,
        COLORS.Wood,
        MATERIALS.WoodPlanks,
        0,
        true,
        torchGroup
    )
    
    -- Torch flame
    local flame = CreatePart(
        "Flame",
        Vector3.new(2, 3, 2),
        position + Vector3.new(0, 3, 0),
        COLORS.Torch,
        MATERIALS.Neon,
        0.5,
        false,
        torchGroup
    )
    
    -- Add light
    local light = Instance.new("PointLight")
    light.Color = COLORS.Torch
    light.Brightness = 2
    light.Range = 15
    light.Shadows = true
    light.Parent = flame
    
    torchGroup.Parent = SkyblockIslands
    return torchGroup
end

-- Place torches around perimeter
for i = 1, CONFIG.TorchCount do
    local angle = math.rad(i * (360 / CONFIG.TorchCount))
    local radius = CONFIG.IslandSize / 2.5
    local x = math.cos(angle) * radius
    local z = math.sin(angle) * radius
    
    CreateTorch(
        Vector3.new(x, CONFIG.SkyHeight + 2.5, z)
    )
end

-- CREATE SPAWN AREA (Medieval Style)
local spawnPlatform = CreatePart(
    "SpawnPlatform",
    Vector3.new(CONFIG.SpawnArea.Radius * 2, 1, CONFIG.SpawnArea.Radius * 2),
    CONFIG.SpawnArea.Center + Vector3.new(0, CONFIG.SkyHeight, 0),
    COLORS.Stone,
    MATERIALS.Cobblestone,
    0,
    true
)

-- Spawn point (medieval style)
local spawnPedestal = CreatePart(
    "SpawnPedestal",
    Vector3.new(5, 3, 5),
    CONFIG.SpawnArea.Center + Vector3.new(0, CONFIG.SkyHeight + 1.5, 0),
    COLORS.Stone,
    MATERIALS.Slate,
    0,
    true
)

-- Spawn crystal
local spawnCrystal = CreatePart(
    "SpawnCrystal",
    Vector3.new(3, 4, 3),
    CONFIG.SpawnArea.Center + Vector3.new(0, CONFIG.SkyHeight + 4, 0),
    COLORS.Crystal,
    MATERIALS.Glacier,
    0.3,
    false
)
spawnCrystal.Shape = Enum.PartType.Ball

-- Spawn crystal light
local crystalLight = Instance.new("PointLight")
crystalLight.Color = COLORS.Spawn
crystalLight.Brightness = 3
crystalLight.Range = 25
crystalLight.Shadows = true
crystalLight.Parent = spawnCrystal

-- Spawn location
local spawnLocation = Instance.new("SpawnLocation")
spawnLocation.Name = "SkyblockSpawn"
spawnLocation.Size = Vector3.new(6, 1, 6)
spawnLocation.Position = CONFIG.SpawnArea.Center + Vector3.new(0, CONFIG.SkyHeight + 2, 0)
spawnLocation.Anchored = true
spawnLocation.Color = COLORS.Spawn
spawnLocation.Material = MATERIALS.Neon
spawnLocation.Duration = 2
spawnLocation.Enabled = true
spawnLocation.Parent = SpawnContainer

-- Spawn area decorations (medieval pillars)
for i = 1, 4 do
    local angle = math.rad(i * 90)
    local radius = 8
    local x = math.cos(angle) * radius
    local z = math.sin(angle) * radius
    
    local pillar = CreatePart(
        "SpawnPillar_" .. i,
        Vector3.new(2, 6, 2),
        Vector3.new(x, CONFIG.SkyHeight + 3, z),
        COLORS.Stone,
        MATERIALS.Brick,
        0,
        true
    )
end

-- CREATE SHOP AREA (Medieval Market)
local shopBase = CreatePart(
    "ShopBase",
    CONFIG.ShopArea.Size,
    CONFIG.ShopArea.Position + Vector3.new(0, CONFIG.SkyHeight, 0),
    COLORS.Wood,
    MATERIALS.WoodPlanks,
    0,
    true
)

-- Shop roof (medieval tent style)
local shopRoof = CreatePart(
    "ShopRoof",
    Vector3.new(27, 2, 27),
    CONFIG.ShopArea.Position + Vector3.new(0, CONFIG.SkyHeight + 8, 0),
    Color3.fromRGB(139, 69, 19), -- Brown
    MATERIALS.Wood,
    0,
    true
)

-- Shop counter
local shopCounter = CreatePart(
    "ShopCounter",
    Vector3.new(8, 3, 2),
    CONFIG.ShopArea.Position + Vector3.new(0, CONFIG.SkyHeight + 1.5, 12),
    COLORS.Wood,
    MATERIALS.Wood,
    0,
    true
)

-- Shop sign
local shopSign = CreatePart(
    "ShopSign",
    Vector3.new(6, 1, 0.2),
    CONFIG.ShopArea.Position + Vector3.new(0, CONFIG.SkyHeight + 9, 13),
    Color3.fromRGB(218, 165, 32), -- Goldenrod
    MATERIALS.WoodPlanks,
    0,
    true
)

-- Shop sign text
local shopSignGui = Instance.new("SurfaceGui")
shopSignGui.Parent = shopSign
shopSignGui.Face = Enum.NormalId.Front

local shopSignText = Instance.new("TextLabel")
shopSignText.Size = UDim2.new(1, 0, 1, 0)
shopSignText.BackgroundTransparency = 1
shopSignText.Text = "🏪 MARKET\nSkyblock Shop"
shopSignText.TextColor3 = Color3.new(0, 0, 0)
shopSignText.TextScaled = true
shopSignText.Font = Enum.Font.Fantasy
shopSignText.Parent = shopSignGui

-- Shop chests
for i = 1, CONFIG.ChestCount do
    local chest = CreatePart(
        "ShopChest_" .. i,
        Vector3.new(3, 2, 2),
        CONFIG.ShopArea.Position + Vector3.new((i-2.5)*4, CONFIG.SkyHeight + 1, 8),
        Color3.fromRGB(139, 69, 19), -- Brown
        MATERIALS.Wood,
        0,
        true
    )
    
    -- Add click detector for shop items
    local clickDetector = Instance.new("ClickDetector")
    clickDetector.MaxActivationDistance = 10
    clickDetector.Parent = chest
    
    clickDetector.MouseClick:Connect(function(player)
        -- Shop interaction
        local leaderstats = player:FindFirstChild("leaderstats")
        if not leaderstats then
            leaderstats = Instance.new("Folder")
            leaderstats.Name = "leaderstats"
            leaderstats.Parent = player
            
            local coins = Instance.new("IntValue")
            coins.Name = "Coins"
            coins.Value = 1000
            coins.Parent = leaderstats
        end
        
        -- Example: Purchase a block
        local coins = leaderstats:FindFirstChild("Coins")
        if coins and coins.Value >= 100 then
            coins.Value = coins.Value - 100
            -- Give item to player (in a real game, add to inventory)
            print(player.Name .. " purchased a Skyblock item!")
        else
            print("Not enough coins!")
        end
    end)
end

-- CREATE INSTRUCTIONS AREA (Scroll/Book Theme)
local instructionsPedestal = CreatePart(
    "InstructionsPedestal",
    Vector3.new(6, 4, 6),
    CONFIG.InstructionsArea.Position + Vector3.new(0, CONFIG.SkyHeight, 0),
    COLORS.Stone,
    MATERIALS.Slate,
    0,
    true
)

local instructionsBook = CreatePart(
    "InstructionsBook",
    Vector3.new(8, 1, 6),
    CONFIG.InstructionsArea.Position + Vector3.new(0, CONFIG.SkyHeight + 2.5, 0),
    Color3.fromRGB(218, 165, 32), -- Parchment color
    MATERIALS.WoodPlanks,
    0,
    true
)

-- Instructions Billboard
local instructionsBillboard = Instance.new("BillboardGui")
instructionsBillboard.Size = UDim2.new(12, 0, 8, 0)
instructionsBillboard.AlwaysOnTop = true
instructionsBillboard.Parent = instructionsBook

local instructionsFrame = Instance.new("Frame")
instructionsFrame.Size = UDim2.new(1, 0, 1, 0)
instructionsFrame.BackgroundColor3 = Color3.fromRGB(255, 248, 220) -- Parchment
instructionsFrame.BackgroundTransparency = 0.1
instructionsFrame.BorderSizePixel = 2
instructionsFrame.BorderColor3 = Color3.fromRGB(139, 69, 19)
instructionsFrame.Parent = instructionsBillboard

local instructionsText = Instance.new("TextLabel")
instructionsText.Size = UDim2.new(0.95, 0, 0.95, 0)
instructionsText.Position = UDim2.new(0.025, 0, 0.025, 0)
instructionsText.BackgroundTransparency = 1
instructionsText.Text = [[📜 SKYBLOCK GUIDE 📜

🌴 WELCOME TO SKYBLOCK!
Start with a small island
and expand your empire!

🛠️ HOW TO PLAY:
1. Break blocks with your tools
2. Collect resources
3. Craft new items
4. Expand your island
5. Complete challenges

🏪 MARKET:
• Buy/Sell resources
• Purchase upgrades
• Trade with players

✨ TIPS:
• Don't fall off!
• Expand wisely
• Farm resources
• Complete daily quests

⚔️ CHALLENGES:
• Island size goals
• Resource collection
• Building contests
• Boss fights

🌊 REMEMBER:
Your island floats in the sky!
Be careful near edges!]]
instructionsText.TextColor3 = Color3.new(0, 0, 0)
instructionsText.TextScaled = true
instructionsText.Font = Enum.Font.Fantasy
instructionsText.TextXAlignment = Enum.TextXAlignment.Left
instructionsText.TextYAlignment = Enum.TextYAlignment.Top
instructionsText.TextWrapped = true
instructionsText.Parent = instructionsFrame

-- CREATE CLOUDS (Skyblock Theme)
for layer = 1, CONFIG.CloudLayers do
    for i = 1, 8 do
        local angle = math.rad(i * 45)
        local radius = 80 + layer * 20
        local x = math.cos(angle) * radius
        local z = math.sin(angle) * radius
        local y = CONFIG.SkyHeight - 20 - layer * 15
        
        local cloud = CreatePart(
            "Cloud_" .. layer .. "_" .. i,
            Vector3.new(math.random(15, 25), math.random(3, 6), math.random(15, 25)),
            Vector3.new(x, y, z),
            COLORS.Cloud,
            MATERIALS.Neon,
            0.5,
            false,
            SkyblockIslands
        )
        cloud.Shape = Enum.PartType.Ball
    end
end

-- CREATE TELEPORT PADS (Magic Runes)
for _, padData in ipairs(CONFIG.TeleportPads) do
    local padBase = CreatePart(
        padData.Name .. "_Base",
        Vector3.new(5, 0.5, 5),
        padData.Position + Vector3.new(0, CONFIG.SkyHeight, 0),
        padData.Color,
        MATERIALS.Glowing.Material,
        MATERIALS.Glowing.Transparency,
        false
    )
    
    -- Rune symbols
    local runeSymbol = CreatePart(
        padData.Name .. "_Symbol",
        Vector3.new(3, 0.2, 3),
        padData.Position + Vector3.new(0, CONFIG.SkyHeight + 0.3, 0),
        Color3.new(1, 1, 1),
        MATERIALS.Neon,
        0.2,
        false
    )
    
    -- Click detector for teleport
    local clickDetector = Instance.new("ClickDetector")
    clickDetector.Parent = padBase
    
    clickDetector.MouseClick:Connect(function(player)
        local character = player.Character
        if character then
            local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
            if humanoidRootPart then
                -- Teleport to target area
                local targetPosition
                if padData.Name == "ToSpawn" then
                    targetPosition = CONFIG.SpawnArea.Center + Vector3.new(0, CONFIG.SkyHeight + 2, 0)
                elseif padData.Name == "ToShop" then
                    targetPosition = CONFIG.ShopArea.Position + Vector3.new(0, CONFIG.SkyHeight + 2, 0)
                else
                    targetPosition = CONFIG.InstructionsArea.Position + Vector3.new(0, CONFIG.SkyHeight + 3, 0)
                end
                
                humanoidRootPart.CFrame = CFrame.new(targetPosition)
            end
        end
    end)
    
    -- Teleport pad label
    local padGui = Instance.new("BillboardGui")
    padGui.Size = UDim2.new(5, 0, 1, 0)
    padGui.AlwaysOnTop = true
    padGui.Parent = padBase
    
    local padLabel = Instance.new("TextLabel")
    padLabel.Size = UDim2.new(1, 0, 1, 0)
    padLabel.BackgroundTransparency = 1
    padLabel.Text = "Teleport to\n" .. padData.Name:sub(3)
    padLabel.TextColor3 = Color3.new(1, 1, 1)
    padLabel.TextScaled = true
    padLabel.Font = Enum.Font.Fantasy
    padLabel.Parent = padGui
end

-- CREATE RESOURCE NODES (Skyblock Theme)
local resourceNodes = {
    {Name = "TreeFarm", Position = Vector3.new(25, CONFIG.SkyHeight + 0.5, 25), Color = Color3.fromRGB(34, 139, 34)},
    {Name = "StoneQuarry", Position = Vector3.new(-25, CONFIG.SkyHeight + 0.5, 25), Color = COLORS.Stone},
    {Name = "WheatField", Position = Vector3.new(25, CONFIG.SkyHeight + 0.5, -25), Color = Color3.fromRGB(245, 222, 179)},
    {Name = "CrystalMine", Position = Vector3.new(-25, CONFIG.SkyHeight + 0.5, -25), Color = COLORS.Crystal}
}

for _, node in ipairs(resourceNodes) do
    local nodeBase = CreatePart(
        node.Name .. "_Node",
        Vector3.new(8, 1, 8),
        node.Position,
        node.Color,
        MATERIALS.Grass,
        0,
        true
    )
    
    -- Resource node label
    local nodeGui = Instance.new("SurfaceGui")
    nodeGui.Parent = nodeBase
    nodeGui.Face = Enum.NormalId.Top
    
    local nodeLabel = Instance.new("TextLabel")
    nodeLabel.Size = UDim2.new(1, 0, 1, 0)
    nodeLabel.BackgroundTransparency = 1
    nodeLabel.Text = "⛏️ " .. node.Name .. "\n(Coming Soon)"
    nodeLabel.TextColor3 = Color3.new(1, 1, 1)
    nodeLabel.TextScaled = true
    nodeLabel.Font = Enum.Font.Fantasy
    nodeLabel.Parent = nodeGui
end

-- PLAYER SPAWN HANDLER
Players.PlayerAdded:Connect(function(player)
    player.CharacterAdded:Connect(function(character)
        wait(1)
        local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
        if humanoidRootPart then
            -- Spawn at spawn crystal
            humanoidRootPart.CFrame = CFrame.new(CONFIG.SpawnArea.Center + Vector3.new(0, CONFIG.SkyHeight + 5, 0))
            
            -- Give starter items (in a real game)
            local backpack = player:FindFirstChild("Backpack")
            if backpack then
                -- Add starter tools here
                print(player.Name .. " joined Skyblock!")
            end
        end
    end)
end)

-- CREATE SKY EFFECTS
local sky = Instance.new("Sky")
sky.SkyboxBk = "rbxassetid://450996958"  -- Skybox textures
sky.SkyboxDn = "rbxassetid://450996958"
sky.SkyboxFt = "rbxassetid://450996958"
sky.SkyboxLf = "rbxassetid://450996958"
sky.SkyboxRt = "rbxassetid://450996958"
sky.SkyboxUp = "rbxassetid://450996958"
sky.Parent = game.Lighting

-- Lighting settings for Skyblock theme
game.Lighting.TimeOfDay = "14:00:00"
game.Lighting.Brightness = 2
game.Lighting.GlobalShadows = true
game.Lighting.OutdoorAmbient = Color3.fromRGB(128, 128, 255)

-- CREATE BOUNDARY WALLS (Prevent falling)
local boundaryHeight = 10
local boundaryThickness = 2

local boundaries = {
    {Position = Vector3.new(0, CONFIG.SkyHeight + 5, CONFIG.IslandSize/2 + 1), Size = Vector3.new(CONFIG.IslandSize + 20, boundaryHeight, boundaryThickness)},
    {Position = Vector3.new(0, CONFIG.SkyHeight + 5, -CONFIG.IslandSize/2 - 1), Size = Vector3.new(CONFIG.IslandSize + 20, boundaryHeight, boundaryThickness)},
    {Position = Vector3.new(CONFIG.IslandSize/2 + 1, CONFIG.SkyHeight + 5, 0), Size = Vector3.new(boundaryThickness, boundaryHeight, CONFIG.IslandSize + 20)},
    {Position = Vector3.new(-CONFIG.IslandSize/2 - 1, CONFIG.SkyHeight + 5, 0), Size = Vector3.new(boundaryThickness, boundaryHeight, CONFIG.IslandSize + 20)}
}

for _, boundary in ipairs(boundaries) do
    local wall = CreatePart(
        "BoundaryWall",
        boundary.Size,
        boundary.Position,
        Color3.fromRGB(200, 200, 200),
        MATERIALS.Glass,
        0.8,
        true
    )
end

-- CLEANUP FUNCTION
game:BindToClose(function()
    if SpawnContainer then
        SpawnContainer:Destroy()
    end
end)

-- INITIALIZATION MESSAGE
print("=======================================")
print("🏝️  SKYBLOCK SPAWN SYSTEM LOADED")
print("=======================================")
print("🌴 Theme: Medieval/Fantasy Skyblock")
print("📍 Spawn Area: Medieval crystal shrine")
print("🏪 Shop Area: Fantasy market stalls")
print("📜 Instructions: Ancient scroll book")
print("✨ Features: Floating islands, trees, torches")
print("🔧 Customize via MATERIALS and CONFIG tables")
print("=======================================")

return {
    Materials = MATERIALS,
    Colors = COLORS,
    Config = CONFIG,
    Container = SpawnContainer,
    Islands = SkyblockIslands
}

]]

local function showConfirm(message, onConfirm)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1,0,1,0)
    frame.BackgroundTransparency = 0.5
    frame.BackgroundColor3 = Color3.new(0,0,0)
    frame.Parent = widget
    local modal = Instance.new("Frame")
    modal.Size = UDim2.new(0, 360, 0, 120)
    modal.Position = UDim2.new(0.5, -180, 0.5, -60)
    modal.BackgroundColor3 = Color3.fromRGB(35,35,38)
    modal.Parent = frame
    local txt = Instance.new("TextLabel")
    txt.Size = UDim2.new(1, -16, 0, 60)
    txt.Position = UDim2.new(0,8,0,8)
    txt.BackgroundTransparency = 1
    txt.Text = message
    txt.TextColor3 = Color3.new(1,1,1)
    txt.Font = Enum.Font.SourceSans
    txt.Parent = modal
    local yes = Instance.new("TextButton")
    yes.Size = UDim2.new(0,120,0,28)
    yes.Position = UDim2.new(0.5, -130, 1, -36)
    yes.Text = "Confirm"
    yes.Parent = modal
    local no = Instance.new("TextButton")
    no.Size = UDim2.new(0,120,0,28)
    no.Position = UDim2.new(0.5, 10, 1, -36)
    no.Text = "Cancel"
    no.Parent = modal
    yes.MouseButton1Click:Connect(function()
        frame:Destroy()
        pcall(onConfirm)
    end)
    no.MouseButton1Click:Connect(function() frame:Destroy() end)
end

insertBtn.MouseButton1Click:Connect(function()
    showConfirm("Insert server script into ServerScriptService? This will create a Script named 'SkyblockSpawn'.", function()
        local ok, err = pcall(function()
            if ServerScriptService:FindFirstChild("SkyblockSpawn") then
                status.Text = "SkyblockSpawn already exists in ServerScriptService"
                return
            end
            local s = Instance.new("Script")
            s.Name = "SkyblockSpawn"
            s.Source = serverCode
            s.Parent = ServerScriptService
            status.Text = "Inserted SkyblockSpawn into ServerScriptService"
        end)
        if not ok then status.Text = "Insert failed: "..tostring(err) end
    end)
end)

runNowBtn.MouseButton1Click:Connect(function()
    showConfirm("Create skyblock spawn now in the current place? (Useful for testing in Studio)", function()
        local ok, err = pcall(function()
            -- execute the server code in-place for testing (runs in Studio environment)
            local fn = loadstring(serverCode)
            if fn then
                local result = fn()
                status.Text = "Skyblock spawned in Workspace (Studio)"
            else
                error("loadstring not available")
            end
        end)
        if not ok then status.Text = "Run failed: "..tostring(err) end
    end)
end)

btn.Click:Connect(function() widget.Enabled = not widget.Enabled end)

print("Skyblock plugin loaded")
