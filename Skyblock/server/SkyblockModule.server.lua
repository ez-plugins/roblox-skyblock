-- SkyblockModule.server.lua
-- Encapsulates creation and cleanup logic for the Skyblock spawn system.

local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

local module = {}

local function CreatePart(name, size, position, color, material, transparency, canCollide, parent)
    local part = Instance.new("Part")
    part.Name = name
    part.Size = size
    part.Position = position
    part.Anchored = true
    part.CanCollide = canCollide
    part.Material = material
    part.Color = color
    part.Transparency = transparency or 0
    part.Parent = parent
    return part
end

local function CreateWedge(name, size, position, color, material, parent)
    local wedge = Instance.new("WedgePart")
    wedge.Name = name
    wedge.Size = size
    wedge.Position = position
    wedge.Anchored = true
    wedge.CanCollide = true
    wedge.Material = material
    wedge.Color = color
    wedge.Parent = parent
    return wedge
end

-- Create parts in batches to avoid blocking
local function batchCreate(partsFn)
    local CHUNK = 32
    local i = 0
    for _ in partsFn do
        i = i + 1
        if i % CHUNK == 0 then
            task.wait()
        end
    end
end

function module.createSpawn(config, parent)
    parent = parent or Workspace

    local spawnContainer = Instance.new("Model")
    spawnContainer.Name = "SkyblockSpawnSystem"
    spawnContainer.Parent = parent

    local islandsFolder = Instance.new("Folder")
    islandsFolder.Name = "SkyblockIslands"
    islandsFolder.Parent = spawnContainer

    -- Main island and layers
    local mainIsland = CreatePart(
        "MainIsland",
        Vector3.new(config.IslandSize, config.IslandHeight, config.IslandSize),
        Vector3.new(0, config.SkyHeight, 0),
        config.Colors.Grass,
        config.Materials.Grass,
        0,
        true,
        islandsFolder
    )

    local dirtLayer = CreatePart(
        "DirtLayer",
        Vector3.new(config.IslandSize, 3, config.IslandSize),
        Vector3.new(0, config.SkyHeight - 4, 0),
        config.Colors.Dirt,
        config.Materials.Mud,
        0,
        true,
        islandsFolder
    )

    local stoneBase = CreatePart(
        "StoneBase",
        Vector3.new(config.IslandSize + 10, 10, config.IslandSize + 10),
        Vector3.new(0, config.SkyHeight - 14, 0),
        config.Colors.Stone,
        config.Materials.Rock,
        0,
        true,
        islandsFolder
    )

    -- Edge rocks (create in a coroutine to allow batching)
    task.spawn(function()
        for i = 1, 32 do
            local angle = math.rad(i * 11.25)
            local radius = config.IslandSize / 2 - 5
            local x = math.cos(angle) * radius
            local z = math.sin(angle) * radius

            CreatePart(
                "EdgeRock_" .. i,
                Vector3.new(math.random(5, 10), math.random(8, 15), math.random(5, 10)),
                Vector3.new(x, config.SkyHeight - 7, z),
                config.Colors.Stone,
                config.Materials.Basalt,
                0,
                true,
                islandsFolder
            )
            if i % 8 == 0 then task.wait() end
        end
    end)

    -- Water pool
    local water = CreatePart(
        "WaterPool",
        Vector3.new(30, config.WaterLevel, 30),
        Vector3.new(0, config.SkyHeight + 0.1, 0),
        config.Colors.Water,
        config.Materials.Glass,
        0.5,
        false,
        islandsFolder
    )
    water.Material = Enum.Material.Water
    water.Transparency = 0.3

    -- Trees
    task.spawn(function()
        for i = 1, config.TreeCount do
            local angle = math.rad(i * (360 / math.max(1, config.TreeCount)))
            local radius = config.IslandSize / 3
            local x = math.cos(angle) * radius
            local z = math.sin(angle) * radius

            local treeGroup = Instance.new("Model")
            treeGroup.Name = "SkyblockTree"

            local trunk = CreatePart(
                "Trunk",
                Vector3.new(3, 12, 3),
                Vector3.new(x, config.SkyHeight + 6, z),
                config.Colors.Wood,
                config.Materials.Wood,
                0,
                true,
                treeGroup
            )

            for j = 1, 5 do
                local leafLayer = CreatePart(
                    "Leaves_" .. j,
                    Vector3.new(10, 4, 10),
                    Vector3.new(x, config.SkyHeight + 6 + (j-1) * 3, z),
                    Color3.fromRGB(34, 139, 34),
                    config.Materials.LeafyGrass,
                    0.2,
                    true,
                    treeGroup
                )
            end

            treeGroup.Parent = islandsFolder
            if i % 6 == 0 then task.wait() end
        end
    end)

    -- Torches
    task.spawn(function()
        for i = 1, config.TorchCount do
            local angle = math.rad(i * (360 / math.max(1, config.TorchCount)))
            local radius = config.IslandSize / 2.5
            local x = math.cos(angle) * radius
            local z = math.sin(angle) * radius

            local torchGroup = Instance.new("Model")
            torchGroup.Name = "Torch"

            local stand = CreatePart(
                "Stand",
                Vector3.new(1, 4, 1),
                Vector3.new(x, config.SkyHeight + 2.5, z),
                config.Colors.Wood,
                config.Materials.WoodPlanks,
                0,
                true,
                torchGroup
            )

            local flame = CreatePart(
                "Flame",
                Vector3.new(2, 3, 2),
                Vector3.new(x, config.SkyHeight + 5.5, z),
                config.Colors.Torch,
                config.Materials.Neon,
                0.5,
                false,
                torchGroup
            )

            local light = Instance.new("PointLight")
            light.Color = config.Colors.Torch
            light.Brightness = 2
            light.Range = 15
            light.Shadows = true
            light.Parent = flame

            torchGroup.Parent = islandsFolder
            if i % 6 == 0 then task.wait() end
        end
    end)

    -- Spawn platform and pedestal
    local spawnPlatform = CreatePart(
        "SpawnPlatform",
        Vector3.new(config.SpawnArea.Radius * 2, 1, config.SpawnArea.Radius * 2),
        config.SpawnArea.Center + Vector3.new(0, config.SkyHeight, 0),
        config.Colors.Stone,
        config.Materials.Cobblestone,
        0,
        true,
        spawnContainer
    )

    local spawnPedestal = CreatePart(
        "SpawnPedestal",
        Vector3.new(5, 3, 5),
        config.SpawnArea.Center + Vector3.new(0, config.SkyHeight + 1.5, 0),
        config.Colors.Stone,
        config.Materials.Slate,
        0,
        true,
        spawnContainer
    )

    local spawnCrystal = CreatePart(
        "SpawnCrystal",
        Vector3.new(3, 4, 3),
        config.SpawnArea.Center + Vector3.new(0, config.SkyHeight + 4, 0),
        config.Colors.Crystal,
        config.Materials.Glacier,
        0.3,
        false,
        spawnContainer
    )
    spawnCrystal.Shape = Enum.PartType.Ball

    local crystalLight = Instance.new("PointLight")
    crystalLight.Color = config.Colors.Spawn
    crystalLight.Brightness = 3
    crystalLight.Range = 25
    crystalLight.Shadows = true
    crystalLight.Parent = spawnCrystal

    local spawnLocation = Instance.new("SpawnLocation")
    spawnLocation.Name = "SkyblockSpawn"
    spawnLocation.Size = Vector3.new(6, 1, 6)
    spawnLocation.Position = config.SpawnArea.Center + Vector3.new(0, config.SkyHeight + 2, 0)
    spawnLocation.Anchored = true
    spawnLocation.Color = config.Colors.Spawn
    spawnLocation.Material = config.Materials.Neon
    spawnLocation.Duration = 2
    spawnLocation.Enabled = true
    spawnLocation.Parent = spawnContainer

    -- Shop area (basic)
    local shopBase = CreatePart(
        "ShopBase",
        config.ShopArea.Size,
        config.ShopArea.Position + Vector3.new(0, config.SkyHeight, 0),
        config.Colors.Wood,
        config.Materials.WoodPlanks,
        0,
        true,
        spawnContainer
    )

    local shopRoof = CreatePart(
        "ShopRoof",
        Vector3.new(27, 2, 27),
        config.ShopArea.Position + Vector3.new(0, config.SkyHeight + 8, 0),
        Color3.fromRGB(139, 69, 19),
        config.Materials.Wood,
        0,
        true,
        spawnContainer
    )

    -- Teleport pads
    for _, padData in ipairs(config.TeleportPads or {}) do
        local padBase = CreatePart(
            padData.Name .. "_Base",
            Vector3.new(5, 0.5, 5),
            padData.Position + Vector3.new(0, config.SkyHeight, 0),
            padData.Color,
            config.Materials.Glowing.Material,
            config.Materials.Glowing.Transparency,
            false,
            spawnContainer
        )

        local clickDetector = Instance.new("ClickDetector")
        clickDetector.Parent = padBase
        clickDetector.MaxActivationDistance = 10
        clickDetector.MouseClick:Connect(function(player)
            local character = player.Character
            if character then
                local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
                if humanoidRootPart then
                    local targetPosition
                    if padData.Name == "ToSpawn" then
                        targetPosition = config.SpawnArea.Center + Vector3.new(0, config.SkyHeight + 2, 0)
                    elseif padData.Name == "ToShop" then
                        targetPosition = config.ShopArea.Position + Vector3.new(0, config.SkyHeight + 2, 0)
                    else
                        targetPosition = config.InstructionsArea.Position + Vector3.new(0, config.SkyHeight + 3, 0)
                    end
                    humanoidRootPart.CFrame = CFrame.new(targetPosition)
                end
            end
        end)
    end

    -- Lighting and sky (best-effort, non-destructive)
    local success, _ = pcall(function()
        local sky = Instance.new("Sky")
        sky.SkyboxBk = config.SkyboxAssetId
        sky.SkyboxDn = config.SkyboxAssetId
        sky.SkyboxFt = config.SkyboxAssetId
        sky.SkyboxLf = config.SkyboxAssetId
        sky.SkyboxRt = config.SkyboxAssetId
        sky.SkyboxUp = config.SkyboxAssetId
        sky.Parent = workspace

        game.Lighting.TimeOfDay = "14:00:00"
        game.Lighting.Brightness = 2
        game.Lighting.GlobalShadows = true
        game.Lighting.OutdoorAmbient = Color3.fromRGB(128, 128, 255)
    end)

    return spawnContainer
end

function module.cleanup(container)
    if container and container:IsA("Instance") then
        pcall(function() container:Destroy() end)
    end
end

return module
