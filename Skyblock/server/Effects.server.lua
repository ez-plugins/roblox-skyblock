-- Effects.server.lua
-- Lighting, sky, and particle helpers for Skyblock

local Effects = {}

function Effects.applySkyAndLighting(config)
    local ok, _ = pcall(function()
        local sky = Instance.new("Sky")
        if config.SkyboxAssetId then
            sky.SkyboxBk = config.SkyboxAssetId
            sky.SkyboxDn = config.SkyboxAssetId
            sky.SkyboxFt = config.SkyboxAssetId
            sky.SkyboxLf = config.SkyboxAssetId
            sky.SkyboxRt = config.SkyboxAssetId
            sky.SkyboxUp = config.SkyboxAssetId
        end
        sky.Parent = game:GetService("Lighting")

        game:GetService("Lighting").TimeOfDay = config.TimeOfDay or "14:00:00"
        game:GetService("Lighting").Brightness = config.Brightness or 2
        game:GetService("Lighting").GlobalShadows = true
        game:GetService("Lighting").OutdoorAmbient = config.OutdoorAmbient or Color3.fromRGB(128,128,255)
    end)
    return ok
end

function Effects.attachSpawnParticles(part, colors)
    if not part or not part:IsA("BasePart") then return nil end
    local crystalParticles = Instance.new("ParticleEmitter")
    crystalParticles.Name = "SpawnGlow"
    crystalParticles.LightEmission = 0.8
    crystalParticles.Rate = 15
    crystalParticles.Lifetime = NumberRange.new(1.5, 3)
    crystalParticles.Speed = NumberRange.new(0.2, 0.6)
    crystalParticles.Rotation = NumberRange.new(0, 360)
    crystalParticles.RotSpeed = NumberRange.new(-30, 30)
    crystalParticles.Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.6), NumberSequenceKeypoint.new(1, 0)})
    if colors then
        crystalParticles.Color = ColorSequence.new(colors.Crystal or Color3.new(1,1,1), colors.Spawn or Color3.new(1,1,1))
    end
    crystalParticles.Transparency = NumberSequence.new(0.2)
    crystalParticles.EmissionDirection = Enum.NormalId.Top
    crystalParticles.Parent = part
    return crystalParticles
end

return Effects
