-- Shop.server.lua
-- Basic shop creation and chest click handling; integrates with external economy via callback

local Shop = {}

function Shop.initShop(container, config, opts)
    opts = opts or {}
    local shopBase = container:FindFirstChild("ShopBase")
    if not shopBase then
        shopBase = Instance.new("Part")
        shopBase.Name = "ShopBase"
        shopBase.Size = config.ShopArea.Size or Vector3.new(25,1,25)
        shopBase.Position = config.ShopArea.Position + Vector3.new(0, config.SkyHeight, 0)
        shopBase.Anchored = true
        shopBase.Parent = container
    end

    -- create chests
    for i = 1, (config.ChestCount or 4) do
        local chestName = "ShopChest_" .. i
        local chest = container:FindFirstChild(chestName)
        if not chest then
            chest = Instance.new("Part")
            chest.Name = chestName
            chest.Size = Vector3.new(3,2,2)
            chest.Position = config.ShopArea.Position + Vector3.new((i-2.5)*4, config.SkyHeight + 1, 8)
            chest.Anchored = true
            chest.Parent = container
        end
        if not chest:FindFirstChildOfClass("ClickDetector") then
            local clickDetector = Instance.new("ClickDetector")
            clickDetector.MaxActivationDistance = 10
            clickDetector.Parent = chest
            clickDetector.MouseClick:Connect(function(player)
                if opts.onPurchase and type(opts.onPurchase) == "function" then
                    pcall(function() opts.onPurchase(player, {id = chestName}) end)
                else
                    -- default demo behavior: give coins in leaderstats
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
                    local coins = leaderstats:FindFirstChild("Coins")
                    if coins and coins.Value >= 100 then
                        coins.Value = coins.Value - 100
                        print(player.Name .. " purchased " .. chestName)
                    else
                        print(player.Name .. " tried to purchase but lacked coins")
                    end
                end
            end)
        end
    end
end

return Shop
