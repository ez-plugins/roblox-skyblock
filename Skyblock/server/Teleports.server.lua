-- Teleports.server.lua
-- Creates teleport pads and click handlers

local Teleports = {}
local Players = game:GetService("Players")

local function createPad(config, parent, padData)
    local padBase = Instance.new("Part")
    padBase.Name = padData.Name .. "_Base"
    padBase.Size = Vector3.new(5, 0.5, 5)
    padBase.Position = padData.Position + Vector3.new(0, config.SkyHeight, 0)
    padBase.Anchored = true
    padBase.CanCollide = false
    padBase.Material = config.Materials.Glowing and config.Materials.Glowing.Material or Enum.Material.Neon
    padBase.Color = padData.Color or Color3.new(1,1,1)
    padBase.Parent = parent

    local runeSymbol = Instance.new("Part")
    runeSymbol.Name = padData.Name .. "_Symbol"
    runeSymbol.Size = Vector3.new(3, 0.2, 3)
    runeSymbol.Position = padData.Position + Vector3.new(0, config.SkyHeight + 0.3, 0)
    runeSymbol.Anchored = true
    runeSymbol.CanCollide = false
    runeSymbol.Material = Enum.Material.Neon
    runeSymbol.Color = Color3.new(1,1,1)
    runeSymbol.Parent = parent

    local clickDetector = Instance.new("ClickDetector")
    clickDetector.MaxActivationDistance = 10
    clickDetector.Parent = padBase

    clickDetector.MouseClick:Connect(function(player)
        local character = player.Character
        if not character then return end
        local hrp = character:FindFirstChild("HumanoidRootPart")
        if not hrp then return end
        local target
        if padData.Name == "ToSpawn" then
            target = config.SpawnArea.Center + Vector3.new(0, config.SkyHeight + 2, 0)
        elseif padData.Name == "ToShop" then
            target = config.ShopArea.Position + Vector3.new(0, config.SkyHeight + 2, 0)
        else
            target = config.InstructionsArea.Position + Vector3.new(0, config.SkyHeight + 3, 0)
        end
        hrp.CFrame = CFrame.new(target)
    end)

    return padBase
end

function Teleports.createTeleportPads(container, config)
    local pads = {}
    for _,padData in ipairs(config.TeleportPads or {}) do
        local pad = createPad(config, container, padData)
        table.insert(pads, pad)
    end
    return pads
end

return Teleports
