-- SkyblockConfig.server.lua
-- Exposes CONFIG, MATERIALS and COLORS tables for Skyblock

local MATERIALS = {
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

    Transparent = {
        Material = Enum.Material.Glass,
        Transparency = 0.7
    },
    Glowing = {
        Material = Enum.Material.Neon,
        Transparency = 0.3
    }
}

local COLORS = {
    Grass = Color3.fromRGB(86, 125, 70),
    Dirt = Color3.fromRGB(107, 80, 55),
    Stone = Color3.fromRGB(128, 128, 128),
    Wood = Color3.fromRGB(101, 67, 33),
    Water = Color3.fromRGB(85, 170, 255),
    Cloud = Color3.fromRGB(245, 245, 245),

    Spawn = Color3.fromRGB(65, 105, 225),
    Shop = Color3.fromRGB(50, 205, 50),
    Instructions = Color3.fromRGB(255, 165, 0),

    Gold = Color3.fromRGB(255, 215, 0),
    Silver = Color3.fromRGB(192, 192, 192),
    Crystal = Color3.fromRGB(200, 230, 255),
    Torch = Color3.fromRGB(255, 100, 50)
}

local CONFIG = {
    IslandSize = 100,
    IslandHeight = 5,
    SkyHeight = 500,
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

    WaterLevel = 1,
    TreeCount = 8,
    TorchCount = 12,
    ChestCount = 4,

    -- Asset IDs (configurable)
    SkyboxAssetId = "rbxassetid://450996958"
}

return {
    CONFIG = CONFIG,
    MATERIALS = MATERIALS,
    COLORS = COLORS
}
