-- SkyblockSpawn.server.lua
-- Small launcher that requires the module and creates the spawn on server start

local Init = require(script:FindFirstChild("Init") or script:FindFirstChild("Init.server") or error("Init not found"))

local ok, container = pcall(function()
    if type(Init.Run) == "function" then
        return Init.Run()
    elseif type(Init) == "table" and Init.Container then
        return Init.Container
    end
    return nil
end)

if not ok or not container then
    warn("SkyblockSpawn failed to initialize via Init:", container)
else
    if container and container:IsA("Instance") then
        container:SetAttribute("__SkyblockInstalledBy", "SkyblockSpawn")
    end
end
