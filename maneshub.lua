local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")

local DISCORD_LINK = "https://discord.gg/T6YvxfarVw"
local WARNING_TEXT = "this loadstring doesn't exist anymore, goto discord and get the new one and got scripts channel" .. DISCORD_LINK

local parentGui = (gethui and gethui()) or CoreGui
if not parentGui then
    local player = Players.LocalPlayer or Players.PlayerAdded:Wait()
    parentGui = player:WaitForChild("PlayerGui")
end

local existing = parentGui:FindFirstChild("DeprecatedLoadstringWarning")
if existing then
    existing:Destroy()
end

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "DeprecatedLoadstringWarning"
screenGui.IgnoreGuiInset = true
screenGui.ResetOnSpawn = false
screenGui.DisplayOrder = 999999
screenGui.Parent = parentGui

local background = Instance.new("Frame")
background.Name = "BlackOverlay"
background.Size = UDim2.new(1, 0, 1, 0)
background.Position = UDim2.new(0, 0, 0, 0)
background.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
background.BorderSizePixel = 0
background.Parent = screenGui

local container = Instance.new("Frame")
container.Size = UDim2.new(0.85, 0, 0.4, 0)
container.Position = UDim2.new(0.5, 0, 0.5, 0)
container.AnchorPoint = Vector2.new(0.5, 0.5)
container.BackgroundTransparency = 1
container.Parent = background

local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 24)
layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
layout.VerticalAlignment = Enum.VerticalAlignment.Center
layout.Parent = container

local messageLabel = Instance.new("TextLabel")
messageLabel.Size = UDim2.new(1, 0, 0, 120)
messageLabel.BackgroundTransparency = 1
messageLabel.Text = WARNING_TEXT
messageLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
messageLabel.TextWrapped = true
messageLabel.Font = Enum.Font.GothamBold
messageLabel.TextSize = 24
messageLabel.Parent = container

local copyButton = Instance.new("TextButton")
copyButton.Size = UDim2.new(0, 220, 0, 48)
copyButton.BackgroundColor3 = Color3.fromRGB(88, 101, 242)
copyButton.Text = "Copy Discord Link"
copyButton.TextColor3 = Color3.fromRGB(255, 255, 255)
copyButton.Font = Enum.Font.GothamBold
copyButton.TextSize = 18
copyButton.AutoButtonColor = true
copyButton.Parent = container

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 8)
corner.Parent = copyButton

copyButton.MouseButton1Click:Connect(function()
    local copyFunc = setclipboard or toclipboard or (Clipboard and Clipboard.set)
    if copyFunc then
        copyFunc(DISCORD_LINK)
        copyButton.Text = "Copied!"
        copyButton.BackgroundColor3 = Color3.fromRGB(67, 181, 129)
        task.wait(2)
        copyButton.Text = "Copy Discord Link"
        copyButton.BackgroundColor3 = Color3.fromRGB(88, 101, 242)
    else
        copyButton.Text = "Clipboard Unsupported"
    end
end)
