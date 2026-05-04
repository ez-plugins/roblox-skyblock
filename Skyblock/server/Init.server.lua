-- Init.server.lua
-- Orchestrator: composes SkyblockConfig, SkyblockModule, Effects, Teleports, UI, Shop

local ConfigModule = require(script:FindFirstChild("SkyblockConfig") or error("SkyblockConfig not found"))
local SkyModule = require(script:FindFirstChild("SkyblockModule") or error("SkyblockModule not found"))
local Effects = require(script:FindFirstChild("Effects") or script:FindFirstChild("Effects.server") or error("Effects not found"))
local Teleports = require(script:FindFirstChild("Teleports") or script:FindFirstChild("Teleports.server") or error("Teleports not found"))
local UI = require(script:FindFirstChild("UI") or script:FindFirstChild("UI.server") or error("UI not found"))
local Shop = require(script:FindFirstChild("Shop") or script:FindFirstChild("Shop.server") or error("Shop not found"))

local Players = game:GetService("Players")

local cfg = ConfigModule.CONFIG
local mats = ConfigModule.MATERIALS
local cols = ConfigModule.COLORS

local function run()
    local ok, container = pcall(function()
        return SkyModule.createSpawn({
            IslandSize = cfg.IslandSize,
            IslandHeight = cfg.IslandHeight,
            SkyHeight = cfg.SkyHeight,
            CloudLayers = cfg.CloudLayers,

            SpawnArea = cfg.SpawnArea,
            ShopArea = cfg.ShopArea,
            InstructionsArea = cfg.InstructionsArea,
            TeleportPads = cfg.TeleportPads,

            WaterLevel = cfg.WaterLevel,
            TreeCount = cfg.TreeCount,
            TorchCount = cfg.TorchCount,
            ChestCount = cfg.ChestCount,

            Colors = cols,
            Materials = mats,
            SkyboxAssetId = cfg.SkyboxAssetId
        }, workspace)
    end)
    if not ok or not container then
        warn("Skyblock createSpawn failed:", container)
        return nil
    end

    -- Apply sky & lighting
    pcall(function() Effects.applySkyAndLighting({SkyboxAssetId = cfg.SkyboxAssetId}) end)

    -- Attach particles to spawn crystal if present
    local function findDesc(root, name)
        for _,v in ipairs(root:GetDescendants()) do
            if v.Name == name then return v end
        end
        return nil
    end
    local spawnCrystal = findDesc(container, "SpawnCrystal")
    if spawnCrystal then pcall(function() Effects.attachSpawnParticles(spawnCrystal, cols) end) end

    -- Create teleport pads
    pcall(function() Teleports.createTeleportPads(container, {TeleportPads = cfg.TeleportPads, SpawnArea = cfg.SpawnArea, ShopArea = cfg.ShopArea, InstructionsArea = cfg.InstructionsArea, SkyHeight = cfg.SkyHeight, Materials = mats}) end)

    -- Create UI
    pcall(function() UI.createInstructions(container, {InstructionsArea = cfg.InstructionsArea, SkyHeight = cfg.SkyHeight}) end)

    -- Init shop (no external economy hooks by default)
    pcall(function() Shop.initShop(container, cfg) end)

    if container and container:IsA("Instance") then
        container:SetAttribute("__SkyblockInstalledBy", "Init.server.lua")
    end

    -- Bind cleanup
    game:BindToClose(function()
        pcall(function() SkyModule.cleanup(container) end)
    end)

    return container
end

local container = run()

-- Optional: ensure players spawn at the spawn crystal (if SpawnLocation exists this may be redundant)
Players.PlayerAdded:Connect(function(player)
    player.CharacterAdded:Connect(function(character)
        task.wait(0.8)
        local hrp = character:FindFirstChild("HumanoidRootPart")
        if hrp and container then
            local spawnLoc = container:FindFirstChild("SkyblockSpawn") or container:FindFirstChild("SpawnLocation")
            if spawnLoc and spawnLoc:IsA("BasePart") then
                hrp.CFrame = CFrame.new(spawnLoc.Position + Vector3.new(0,2,0))
            end
        end
    end)
end)

return {
    Run = run,
    Container = container
}
