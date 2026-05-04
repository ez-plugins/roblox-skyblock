-- UI.server.lua
-- In-world UI helpers: instructions and pad labels

local UI = {}

function UI.createInstructions(container, config)
    local book = container:FindFirstChild("InstructionsBook")
    if not book then
        book = Instance.new("Part")
        book.Name = "InstructionsBook"
        book.Size = Vector3.new(8,1,6)
        book.Position = config.InstructionsArea.Position + Vector3.new(0, config.SkyHeight + 2.5, 0)
        book.Anchored = true
        book.Parent = container
    end

    local existing = book:FindFirstChildOfClass("SurfaceGui")
    if existing then return existing end

    local gui = Instance.new("SurfaceGui")
    gui.Parent = book
    gui.Face = Enum.NormalId.Top
    gui.Adornee = book
    gui.AlwaysOnTop = true

    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1,0,1,0)
    frame.BackgroundColor3 = Color3.fromRGB(255,248,220)
    frame.BackgroundTransparency = 0.05
    frame.BorderSizePixel = 2
    frame.BorderColor3 = Color3.fromRGB(139,69,19)
    frame.Parent = gui

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(0.96,0,0.96,0)
    label.Position = UDim2.new(0.02,0,0.02,0)
    label.BackgroundTransparency = 1
    label.Text = "📜 SKYBLOCK GUIDE 📜\n\nWelcome to Skyblock! Follow the tips in this area."
    label.TextColor3 = Color3.fromRGB(40,30,20)
    label.Font = Enum.Font.SourceSansSemibold
    label.TextSize = 18
    label.TextWrapped = true
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.TextYAlignment = Enum.TextYAlignment.Top
    label.Parent = frame

    return gui
end

function UI.createPadLabel(padBase, text)
    local padGui = Instance.new("BillboardGui")
    padGui.Size = UDim2.new(5,0,1,0)
    padGui.AlwaysOnTop = true
    padGui.Parent = padBase

    local padLabel = Instance.new("TextLabel")
    padLabel.Size = UDim2.new(1,0,1,0)
    padLabel.BackgroundTransparency = 1
    padLabel.Text = text
    padLabel.TextColor3 = Color3.new(1,1,1)
    padLabel.TextScaled = true
    padLabel.Font = Enum.Font.Fantasy
    padLabel.Parent = padGui

    return padGui
end

return UI
