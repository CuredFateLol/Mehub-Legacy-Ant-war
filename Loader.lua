local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local LP = Players.LocalPlayer
local parentGui = (gethui and gethui()) or CoreGui

local existing = parentGui:FindFirstChild("MeHubLanguageSelector")
if existing then
    existing:Destroy()
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "MeHubLanguageSelector"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

local ok = pcall(function()
    ScreenGui.Parent = parentGui
end)
if not ok then
    ScreenGui.Parent = LP:WaitForChild("PlayerGui")
end

local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 320, 0, 175)
MainFrame.Position = UDim2.new(0.5, -160, 0.5, -87)
MainFrame.BackgroundColor3 = Color3.fromRGB(22, 22, 28)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 12)
MainCorner.Parent = MainFrame

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = Color3.fromRGB(65, 65, 85)
MainStroke.Thickness = 1.5
MainStroke.Parent = MainFrame

local TitleLabel = Instance.new("TextLabel")
TitleLabel.Size = UDim2.new(1, -50, 0, 42)
TitleLabel.Position = UDim2.new(0, 16, 0, 4)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Text = "MeHub Legacy - Language"
TitleLabel.TextColor3 = Color3.fromRGB(245, 245, 250)
TitleLabel.TextSize = 16
TitleLabel.Font = Enum.Font.GothamBold
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
TitleLabel.Parent = MainFrame

local CloseButton = Instance.new("TextButton")
CloseButton.Name = "CloseButton"
CloseButton.Size = UDim2.new(0, 28, 0, 28)
CloseButton.Position = UDim2.new(1, -38, 0, 10)
CloseButton.BackgroundColor3 = Color3.fromRGB(45, 45, 58)
CloseButton.Text = "X"
CloseButton.TextColor3 = Color3.fromRGB(235, 95, 95)
CloseButton.TextSize = 14
CloseButton.Font = Enum.Font.GothamBold
CloseButton.AutoButtonColor = false
CloseButton.Parent = MainFrame

local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius = UDim.new(0, 8)
CloseCorner.Parent = CloseButton

local SubLabel = Instance.new("TextLabel")
SubLabel.Size = UDim2.new(1, -32, 0, 22)
SubLabel.Position = UDim2.new(0, 16, 0, 44)
SubLabel.BackgroundTransparency = 1
SubLabel.Text = "Choose your preferred language / Chọn ngôn ngữ:"
SubLabel.TextColor3 = Color3.fromRGB(170, 175, 190)
SubLabel.TextSize = 12
SubLabel.Font = Enum.Font.Gotham
SubLabel.TextXAlignment = Enum.TextXAlignment.Left
SubLabel.Parent = MainFrame

local isLoading = false

local function createLangButton(text, posY, bgColor, url)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -32, 0, 40)
    btn.Position = UDim2.new(0, 16, 0, posY)
    btn.BackgroundColor3 = bgColor
    btn.Text = text
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.TextSize = 15
    btn.Font = Enum.Font.GothamSemibold
    btn.AutoButtonColor = false
    btn.Parent = MainFrame

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 8)
    corner.Parent = btn

    btn.MouseEnter:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.15), {
            BackgroundColor3 = bgColor:Lerp(Color3.fromRGB(255, 255, 255), 0.12)
        }):Play()
    end)

    btn.MouseLeave:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.15), {
            BackgroundColor3 = bgColor
        }):Play()
    end)

    btn.MouseButton1Click:Connect(function()
        if isLoading then return end
        isLoading = true
        btn.Text = "Loading..."
        ScreenGui:Destroy()
        local success, err = pcall(function()
            loadstring(game:HttpGet(url))()
        end)
        if not success then
            warn("[MeHub Legacy Loader] Failed to load script:", err)
        end
    end)
end

createLangButton(
    "English",
    76,
    Color3.fromRGB(58, 110, 220),
    "https://raw.githubusercontent.com/CuredFateLol/Mehub-Legacy-Ant-war/refs/heads/main/Ant%20war.lua"
)

createLangButton(
    "Tiếng Việt",
    124,
    Color3.fromRGB(46, 155, 105),
    "https://raw.githubusercontent.com/CuredFateLol/Mehub-Legacy-Ant-war/refs/heads/main/Ant%20war%20(VN).lua"
)

CloseButton.MouseButton1Click:Connect(function()
    if isLoading then return end
    ScreenGui:Destroy()
end)
