-- Создание основного ScreenGui
local ScreenGui = Instance.new("ScreenGui")
local MainFrame = Instance.new("Frame")
local FPSFrame = Instance.new("Frame")
local FPSLabel = Instance.new("TextLabel")
local TitleFrame = Instance.new("Frame")
local TitleLabel = Instance.new("TextLabel")
local GameFrame = Instance.new("Frame")
local GameLabel = Instance.new("TextLabel")

local connections = {}

ScreenGui.Parent = game:GetService("CoreGui")
ScreenGui.Name = "CandyZoneExecutor"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

MainFrame.Name = "MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundTransparency = 1
MainFrame.Position = UDim2.new(0.5, 0, 0, 10)
MainFrame.Size = UDim2.new(0, 280, 0, 40)
MainFrame.AnchorPoint = Vector2.new(0.5, 0)

FPSFrame.Name = "FPSFrame"
FPSFrame.Parent = MainFrame
FPSFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
FPSFrame.BorderSizePixel = 0
FPSFrame.Position = UDim2.new(0, 0, 0, 0)
FPSFrame.Size = UDim2.new(0, 60, 0, 40)
FPSFrame.ZIndex = 2

local FPSCorner = Instance.new("UICorner")
FPSCorner.CornerRadius = UDim.new(0, 6)
FPSCorner.Parent = FPSFrame

local FPSStroke = Instance.new("UIStroke")
FPSStroke.Parent = FPSFrame
FPSStroke.Color = Color3.fromRGB(60, 100, 200)
FPSStroke.Thickness = 1.5
FPSStroke.Transparency = 0.6
FPSStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

FPSLabel.Name = "FPSLabel"
FPSLabel.Parent = FPSFrame
FPSLabel.BackgroundTransparency = 1
FPSLabel.Size = UDim2.new(1, 0, 1, 0)
FPSLabel.Font = Enum.Font.Code
FPSLabel.Text = "FPS\n0"
FPSLabel.TextColor3 = Color3.fromRGB(80, 140, 255)
FPSLabel.TextSize = 11
FPSLabel.ZIndex = 3

TitleFrame.Name = "TitleFrame"
TitleFrame.Parent = MainFrame
TitleFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
TitleFrame.BorderSizePixel = 0
TitleFrame.Position = UDim2.new(0, 68, 0, 0)
TitleFrame.Size = UDim2.new(0, 144, 0, 40)
TitleFrame.ZIndex = 2

local TitleCorner = Instance.new("UICorner")
TitleCorner.CornerRadius = UDim.new(0, 6)
TitleCorner.Parent = TitleFrame

local TitleStroke = Instance.new("UIStroke")
TitleStroke.Parent = TitleFrame
TitleStroke.Color = Color3.fromRGB(60, 100, 200)
TitleStroke.Thickness = 1.5
TitleStroke.Transparency = 0.6
TitleStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

TitleLabel.Name = "TitleLabel"
TitleLabel.Parent = TitleFrame
TitleLabel.BackgroundTransparency = 1
TitleLabel.Size = UDim2.new(1, 0, 1, 0)
TitleLabel.Font = Enum.Font.Code
TitleLabel.Text = "CANDY ZONE"
TitleLabel.TextColor3 = Color3.fromRGB(80, 140, 255)
TitleLabel.TextSize = 13
TitleLabel.ZIndex = 3

GameFrame.Name = "GameFrame"
GameFrame.Parent = MainFrame
GameFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
GameFrame.BorderSizePixel = 0
GameFrame.Position = UDim2.new(0, 220, 0, 0)
GameFrame.Size = UDim2.new(0, 60, 0, 40)
GameFrame.ZIndex = 2

local GameCorner = Instance.new("UICorner")
GameCorner.CornerRadius = UDim.new(0, 6)
GameCorner.Parent = GameFrame

local GameStroke = Instance.new("UIStroke")
GameStroke.Parent = GameFrame
GameStroke.Color = Color3.fromRGB(60, 100, 200)
GameStroke.Thickness = 1.5
GameStroke.Transparency = 0.6
GameStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

GameLabel.Name = "GameLabel"
GameLabel.Parent = GameFrame
GameLabel.BackgroundTransparency = 1
GameLabel.Size = UDim2.new(1, 0, 1, 0)
GameLabel.Font = Enum.Font.Code
GameLabel.Text = "..."
GameLabel.TextColor3 = Color3.fromRGB(80, 140, 255)
GameLabel.TextSize = 11
GameLabel.ZIndex = 3

local MenuFrame = Instance.new("Frame")
MenuFrame.Name = "MenuFrame"
MenuFrame.Parent = ScreenGui
MenuFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
MenuFrame.BorderSizePixel = 0
MenuFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
MenuFrame.Size = UDim2.new(0.9, 0, 0.9, 0)
MenuFrame.AnchorPoint = Vector2.new(0.5, 0.5)
MenuFrame.Visible = false
MenuFrame.ZIndex = 100

local MenuCorner = Instance.new("UICorner")
MenuCorner.CornerRadius = UDim.new(0, 12)
MenuCorner.Parent = MenuFrame

local MenuStroke = Instance.new("UIStroke")
MenuStroke.Parent = MenuFrame
MenuStroke.Color = Color3.fromRGB(60, 100, 200)
MenuStroke.Thickness = 2
MenuStroke.Transparency = 0.4

local CloseButton = Instance.new("TextButton")
CloseButton.Name = "CloseButton"
CloseButton.Parent = MenuFrame
CloseButton.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
CloseButton.Position = UDim2.new(1, -45, 0, 10)
CloseButton.Size = UDim2.new(0, 35, 0, 35)
CloseButton.Font = Enum.Font.GothamBold
CloseButton.Text = "X"
CloseButton.TextColor3 = Color3.fromRGB(255, 80, 80)
CloseButton.TextSize = 18
CloseButton.ZIndex = 105

local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius = UDim.new(0, 6)
CloseCorner.Parent = CloseButton

local CloseStroke = Instance.new("UIStroke")
CloseStroke.Parent = CloseButton
CloseStroke.Color = Color3.fromRGB(255, 80, 80)
CloseStroke.Thickness = 1.5
CloseStroke.Transparency = 0.6

local CategoriesFrame = Instance.new("Frame")
CategoriesFrame.Name = "CategoriesFrame"
CategoriesFrame.Parent = MenuFrame
CategoriesFrame.BackgroundTransparency = 1
CategoriesFrame.Position = UDim2.new(0, 10, 0, 10)
CategoriesFrame.Size = UDim2.new(1, -60, 0, 40)
CategoriesFrame.ZIndex = 101

local categories = {"Home", "Visuals", "Combat", "Rage", "Misc"}
local categoryButtons = {}
local currentCategory = "Home"

for i, catName in ipairs(categories) do
    local catButton = Instance.new("TextButton")
    catButton.Name = catName
    catButton.Parent = CategoriesFrame
    catButton.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
    catButton.BorderSizePixel = 0
    catButton.Position = UDim2.new((i-1) * 0.2, 5, 0, 0)
    catButton.Size = UDim2.new(0.19, -5, 1, 0)
    catButton.Font = Enum.Font.Code
    catButton.Text = catName
    catButton.TextColor3 = Color3.fromRGB(100, 100, 120)
    catButton.TextSize = 13
    catButton.ZIndex = 102
    
    local catCorner = Instance.new("UICorner")
    catCorner.CornerRadius = UDim.new(0, 6)
    catCorner.Parent = catButton
    
    local catStroke = Instance.new("UIStroke")
    catStroke.Parent = catButton
    catStroke.Color = Color3.fromRGB(60, 100, 200)
    catStroke.Thickness = 1
    catStroke.Transparency = 0.8
    
    categoryButtons[catName] = {button = catButton, stroke = catStroke}
end

local ContentFrame = Instance.new("ScrollingFrame")
ContentFrame.Name = "ContentFrame"
ContentFrame.Parent = MenuFrame
ContentFrame.BackgroundTransparency = 1
ContentFrame.Position = UDim2.new(0, 10, 0, 60)
ContentFrame.Size = UDim2.new(1, -20, 1, -70)
ContentFrame.ScrollBarThickness = 6
ContentFrame.ScrollBarImageColor3 = Color3.fromRGB(60, 100, 200)
ContentFrame.BorderSizePixel = 0
ContentFrame.ZIndex = 101
ContentFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
ContentFrame.ScrollingEnabled = true

local HomeFrame = Instance.new("Frame")
HomeFrame.Name = "HomeFrame"
HomeFrame.Parent = ContentFrame
HomeFrame.BackgroundTransparency = 1
HomeFrame.Size = UDim2.new(1, 0, 1, 0)
HomeFrame.ZIndex = 102

local PlayerImage = Instance.new("ImageLabel")
PlayerImage.Parent = HomeFrame
PlayerImage.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
PlayerImage.Position = UDim2.new(0.5, 0, 0, 20)
PlayerImage.Size = UDim2.new(0, 100, 0, 100)
PlayerImage.AnchorPoint = Vector2.new(0.5, 0)
PlayerImage.Image = "rbxthumb://type=AvatarHeadShot&id="..game.Players.LocalPlayer.UserId.."&w=420&h=420"
PlayerImage.ZIndex = 103

local PlayerImageCorner = Instance.new("UICorner")
PlayerImageCorner.CornerRadius = UDim.new(1, 0)
PlayerImageCorner.Parent = PlayerImage

local PlayerImageStroke = Instance.new("UIStroke")
PlayerImageStroke.Parent = PlayerImage
PlayerImageStroke.Color = Color3.fromRGB(60, 100, 200)
PlayerImageStroke.Thickness = 2

local HelloLabel = Instance.new("TextLabel")
HelloLabel.Parent = HomeFrame
HelloLabel.BackgroundTransparency = 1
HelloLabel.Position = UDim2.new(0.5, 0, 0, 135)
HelloLabel.Size = UDim2.new(1, -40, 0, 30)
HelloLabel.AnchorPoint = Vector2.new(0.5, 0)
HelloLabel.Font = Enum.Font.GothamBold
HelloLabel.Text = "Hello, " .. game.Players.LocalPlayer.Name .. "!"
HelloLabel.TextColor3 = Color3.fromRGB(200, 200, 220)
HelloLabel.TextSize = 20
HelloLabel.ZIndex = 103

local function GetGameName()
    return game.PlaceId == 142823291 and "MM2" or "MMV"
end

local GameInfoLabel = Instance.new("TextLabel")
GameInfoLabel.Parent = HomeFrame
GameInfoLabel.BackgroundTransparency = 1
GameInfoLabel.Position = UDim2.new(0.5, 0, 0, 170)
GameInfoLabel.Size = UDim2.new(1, -40, 0, 25)
GameInfoLabel.AnchorPoint = Vector2.new(0.5, 0)
GameInfoLabel.Font = Enum.Font.Code
GameInfoLabel.Text = "You are in the game: " .. GetGameName()
GameInfoLabel.TextColor3 = Color3.fromRGB(150, 150, 170)
GameInfoLabel.TextSize = 14
GameInfoLabel.ZIndex = 103

local SubLabel = Instance.new("TextLabel")
SubLabel.Parent = HomeFrame
SubLabel.BackgroundTransparency = 1
SubLabel.Position = UDim2.new(0.5, 0, 0, 200)
SubLabel.Size = UDim2.new(1, -40, 0, 25)
SubLabel.AnchorPoint = Vector2.new(0.5, 0)
SubLabel.Font = Enum.Font.Code
SubLabel.Text = "Your sub: Free"
SubLabel.TextColor3 = Color3.fromRGB(100, 100, 120)
SubLabel.TextSize = 14
SubLabel.ZIndex = 103

local DiscordButton = Instance.new("TextButton")
DiscordButton.Parent = HomeFrame
DiscordButton.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
DiscordButton.Position = UDim2.new(0.25, 0, 0, 250)
DiscordButton.Size = UDim2.new(0.4, -10, 0, 40)
DiscordButton.AnchorPoint = Vector2.new(0.5, 0)
DiscordButton.Font = Enum.Font.Code
DiscordButton.Text = "Copy Discord Link"
DiscordButton.TextColor3 = Color3.fromRGB(80, 140, 255)
DiscordButton.TextSize = 13
DiscordButton.ZIndex = 103

local DiscordCorner = Instance.new("UICorner")
DiscordCorner.CornerRadius = UDim.new(0, 6)
DiscordCorner.Parent = DiscordButton

local DiscordStroke = Instance.new("UIStroke")
DiscordStroke.Parent = DiscordButton
DiscordStroke.Color = Color3.fromRGB(60, 100, 200)
DiscordStroke.Thickness = 1.5
DiscordStroke.Transparency = 0.6

local TelegramButton = Instance.new("TextButton")
TelegramButton.Parent = HomeFrame
TelegramButton.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
TelegramButton.Position = UDim2.new(0.75, 0, 0, 250)
TelegramButton.Size = UDim2.new(0.4, -10, 0, 40)
TelegramButton.AnchorPoint = Vector2.new(0.5, 0)
TelegramButton.Font = Enum.Font.Code
TelegramButton.Text = "Copy Telegram Link"
TelegramButton.TextColor3 = Color3.fromRGB(80, 140, 255)
TelegramButton.TextSize = 13
TelegramButton.ZIndex = 103

local TelegramCorner = Instance.new("UICorner")
TelegramCorner.CornerRadius = UDim.new(0, 6)
TelegramCorner.Parent = TelegramButton

local TelegramStroke = Instance.new("UIStroke")
TelegramStroke.Parent = TelegramButton
TelegramStroke.Color = Color3.fromRGB(60, 100, 200)
TelegramStroke.Thickness = 1.5
TelegramStroke.Transparency = 0.6

local VisualsFrame = Instance.new("Frame")
VisualsFrame.Name = "VisualsFrame"
VisualsFrame.Parent = ContentFrame
VisualsFrame.BackgroundTransparency = 1
VisualsFrame.Size = UDim2.new(1, 0, 1, 0)
VisualsFrame.Visible = false
VisualsFrame.ZIndex = 102

local CombatFrame = Instance.new("Frame")
CombatFrame.Name = "CombatFrame"
CombatFrame.Parent = ContentFrame
CombatFrame.BackgroundTransparency = 1
CombatFrame.Size = UDim2.new(1, 0, 1, 0)
CombatFrame.Visible = false
CombatFrame.ZIndex = 102

local RageFrame = Instance.new("Frame")
RageFrame.Name = "RageFrame"
RageFrame.Parent = ContentFrame
RageFrame.BackgroundTransparency = 1
RageFrame.Size = UDim2.new(1, 0, 1, 0)
RageFrame.Visible = false
RageFrame.ZIndex = 102

local MiscFrame = Instance.new("Frame")
MiscFrame.Name = "MiscFrame"
MiscFrame.Parent = ContentFrame
MiscFrame.BackgroundTransparency = 1
MiscFrame.Size = UDim2.new(1, 0, 1, 0)
MiscFrame.Visible = false
MiscFrame.ZIndex = 102

local TweenService = game:GetService("TweenService")

-- ============================================================
-- ВСПОМОГАТЕЛЬНЫЕ ФУНКЦИИ ДЛЯ UI
-- ============================================================

local function CreateToggle(parent, text, yPosition)
    local toggleFrame = Instance.new("Frame")
    toggleFrame.Parent = parent
    toggleFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
    toggleFrame.Position = UDim2.new(0, 0, 0, yPosition)
    toggleFrame.Size = UDim2.new(1, 0, 0, 40)
    toggleFrame.ZIndex = 103
    
    local toggleCorner = Instance.new("UICorner")
    toggleCorner.CornerRadius = UDim.new(0, 8)
    toggleCorner.Parent = toggleFrame
    
    local toggleLabel = Instance.new("TextLabel")
    toggleLabel.Parent = toggleFrame
    toggleLabel.BackgroundTransparency = 1
    toggleLabel.Position = UDim2.new(0, 15, 0, 0)
    toggleLabel.Size = UDim2.new(0.7, 0, 1, 0)
    toggleLabel.Font = Enum.Font.Code
    toggleLabel.Text = text
    toggleLabel.TextColor3 = Color3.fromRGB(150, 150, 170)
    toggleLabel.TextSize = 14
    toggleLabel.TextXAlignment = Enum.TextXAlignment.Left
    toggleLabel.ZIndex = 104
    
    local switchBg = Instance.new("Frame")
    switchBg.Parent = toggleFrame
    switchBg.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
    switchBg.Position = UDim2.new(1, -65, 0.5, 0)
    switchBg.Size = UDim2.new(0, 50, 0, 24)
    switchBg.AnchorPoint = Vector2.new(0, 0.5)
    switchBg.ZIndex = 104
    
    local switchBgCorner = Instance.new("UICorner")
    switchBgCorner.CornerRadius = UDim.new(1, 0)
    switchBgCorner.Parent = switchBg
    
    local switchCircle = Instance.new("Frame")
    switchCircle.Parent = switchBg
    switchCircle.BackgroundColor3 = Color3.fromRGB(200, 200, 210)
    switchCircle.Position = UDim2.new(0, 3, 0.5, 0)
    switchCircle.Size = UDim2.new(0, 18, 0, 18)
    switchCircle.AnchorPoint = Vector2.new(0, 0.5)
    switchCircle.ZIndex = 105
    
    local switchCircleCorner = Instance.new("UICorner")
    switchCircleCorner.CornerRadius = UDim.new(1, 0)
    switchCircleCorner.Parent = switchCircle
    
    local switchButton = Instance.new("TextButton")
    switchButton.Parent = switchBg
    switchButton.BackgroundTransparency = 1
    switchButton.Size = UDim2.new(1, 0, 1, 0)
    switchButton.Text = ""
    switchButton.ZIndex = 106
    
    local isOn = false
    local toggleAnimation = nil
    
    switchButton.MouseButton1Click:Connect(function()
        isOn = not isOn
        
        if toggleAnimation then
            toggleAnimation:Cancel()
        end
        
        if isOn then
            toggleAnimation = TweenService:Create(switchCircle, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Position = UDim2.new(1, -21, 0.5, 0),
                BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            })
            toggleAnimation:Play()
            
            TweenService:Create(switchBg, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                BackgroundColor3 = Color3.fromRGB(60, 100, 200)
            }):Play()
        else
            toggleAnimation = TweenService:Create(switchCircle, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Position = UDim2.new(0, 3, 0.5, 0),
                BackgroundColor3 = Color3.fromRGB(200, 200, 210)
            })
            toggleAnimation:Play()
            
            TweenService:Create(switchBg, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                BackgroundColor3 = Color3.fromRGB(40, 40, 50)
            }):Play()
        end
    end)
    
    return 50
end

local function CreateSlider(parent, text, yPosition, min, max, default)
    min = min or 0
    max = max or 100
    default = default or 50
    
    local sliderFrame = Instance.new("Frame")
    sliderFrame.Parent = parent
    sliderFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
    sliderFrame.Position = UDim2.new(0, 0, 0, yPosition)
    sliderFrame.Size = UDim2.new(1, 0, 0, 55)
    sliderFrame.ZIndex = 103
    
    local sliderCorner = Instance.new("UICorner")
    sliderCorner.CornerRadius = UDim.new(0, 8)
    sliderCorner.Parent = sliderFrame
    
    local sliderLabel = Instance.new("TextLabel")
    sliderLabel.Parent = sliderFrame
    sliderLabel.BackgroundTransparency = 1
    sliderLabel.Position = UDim2.new(0, 15, 0, 5)
    sliderLabel.Size = UDim2.new(0.7, 0, 0, 20)
    sliderLabel.Font = Enum.Font.Code
    sliderLabel.Text = text
    sliderLabel.TextColor3 = Color3.fromRGB(150, 150, 170)
    sliderLabel.TextSize = 14
    sliderLabel.TextXAlignment = Enum.TextXAlignment.Left
    sliderLabel.ZIndex = 104
    
    local valueLabel = Instance.new("TextLabel")
    valueLabel.Parent = sliderFrame
    valueLabel.BackgroundTransparency = 1
    valueLabel.Position = UDim2.new(1, -70, 0, 5)
    valueLabel.Size = UDim2.new(0, 55, 0, 20)
    valueLabel.Font = Enum.Font.Code
    valueLabel.Text = tostring(default)
    valueLabel.TextColor3 = Color3.fromRGB(80, 140, 255)
    valueLabel.TextSize = 14
    valueLabel.TextXAlignment = Enum.TextXAlignment.Right
    valueLabel.ZIndex = 104
    
    local sliderBg = Instance.new("Frame")
    sliderBg.Parent = sliderFrame
    sliderBg.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
    sliderBg.Position = UDim2.new(0, 15, 0, 33)
    sliderBg.Size = UDim2.new(1, -30, 0, 6)
    sliderBg.ZIndex = 104
    
    local sliderBgCorner = Instance.new("UICorner")
    sliderBgCorner.CornerRadius = UDim.new(1, 0)
    sliderBgCorner.Parent = sliderBg
    
    local sliderFill = Instance.new("Frame")
    sliderFill.Parent = sliderBg
    sliderFill.BackgroundColor3 = Color3.fromRGB(60, 100, 200)
    sliderFill.Size = UDim2.new((default - min) / (max - min), 0, 1, 0)
    sliderFill.ZIndex = 105
    
    local sliderFillCorner = Instance.new("UICorner")
    sliderFillCorner.CornerRadius = UDim.new(1, 0)
    sliderFillCorner.Parent = sliderFill
    
    local sliderDot = Instance.new("Frame")
    sliderDot.Parent = sliderBg
    sliderDot.BackgroundColor3 = Color3.fromRGB(200, 200, 220)
    sliderDot.Position = UDim2.new((default - min) / (max - min), 0, 0.5, 0)
    sliderDot.Size = UDim2.new(0, 16, 0, 16)
    sliderDot.AnchorPoint = Vector2.new(0.5, 0.5)
    sliderDot.ZIndex = 106
    
    local sliderDotCorner = Instance.new("UICorner")
    sliderDotCorner.CornerRadius = UDim.new(1, 0)
    sliderDotCorner.Parent = sliderDot
    
    local sliderDotStroke = Instance.new("UIStroke")
    sliderDotStroke.Parent = sliderDot
    sliderDotStroke.Color = Color3.fromRGB(60, 100, 200)
    sliderDotStroke.Thickness = 2
    
    local sliderButton = Instance.new("TextButton")
    sliderButton.Parent = sliderBg
    sliderButton.BackgroundTransparency = 1
    sliderButton.Size = UDim2.new(1, 0, 1, 0)
    sliderButton.Text = ""
    sliderButton.ZIndex = 107
    
    local bgButton = Instance.new("TextButton")
    bgButton.Parent = sliderBg
    bgButton.BackgroundTransparency = 1
    bgButton.Size = UDim2.new(1, 0, 1, 0)
    bgButton.Text = ""
    bgButton.ZIndex = 100
    
    local dragging = false
    local currentAnimation = nil
    local UserInputService = game:GetService("UserInputService")
    
    local function updateSlider(mousePos)
        local absPos = sliderBg.AbsolutePosition
        local absSize = sliderBg.AbsoluteSize
        
        if absSize.X <= 0 then return end
        
        local pos = math.clamp((mousePos.X - absPos.X) / absSize.X, 0, 1)
        local value = math.floor(min + (max - min) * pos + 0.5)
        value = math.clamp(value, min, max)
        
        valueLabel.Text = tostring(value)
        
        if currentAnimation then
            currentAnimation:Cancel()
        end
        
        currentAnimation = TweenService:Create(sliderFill, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Size = UDim2.new(pos, 0, 1, 0)
        })
        currentAnimation:Play()
        
        TweenService:Create(sliderDot, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Position = UDim2.new(pos, 0, 0.5, 0)
        }):Play()
        
        return value
    end
    
    sliderButton.MouseButton1Down:Connect(function()
        dragging = true
        TweenService:Create(sliderDot, TweenInfo.new(0.1), {Size = UDim2.new(0, 20, 0, 20)}):Play()
        updateSlider(UserInputService:GetMouseLocation())
    end)
    
    sliderButton.MouseButton1Up:Connect(function()
        dragging = false
        TweenService:Create(sliderDot, TweenInfo.new(0.1), {Size = UDim2.new(0, 16, 0, 16)}):Play()
    end)
    
    sliderButton.MouseLeave:Connect(function()
        if dragging then
            dragging = false
            TweenService:Create(sliderDot, TweenInfo.new(0.1), {Size = UDim2.new(0, 16, 0, 16)}):Play()
        end
    end)
    
    local mouseConn = UserInputService.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement and dragging then
            updateSlider(input.Position)
        end
    end)
    table.insert(connections, mouseConn)
    
    bgButton.MouseButton1Click:Connect(function()
        updateSlider(UserInputService:GetMouseLocation())
    end)
    
    return 65
end

local function CreateColorPicker(parent, text, yPosition, color)
    color = color or Color3.fromRGB(255, 100, 100)
    
    local colorFrame = Instance.new("Frame")
    colorFrame.Parent = parent
    colorFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
    colorFrame.Position = UDim2.new(0, 0, 0, yPosition)
    colorFrame.Size = UDim2.new(1, 0, 0, 40)
    colorFrame.ZIndex = 103
    
    local colorCorner = Instance.new("UICorner")
    colorCorner.CornerRadius = UDim.new(0, 8)
    colorCorner.Parent = colorFrame
    
    local colorLabel = Instance.new("TextLabel")
    colorLabel.Parent = colorFrame
    colorLabel.BackgroundTransparency = 1
    colorLabel.Position = UDim2.new(0, 15, 0, 0)
    colorLabel.Size = UDim2.new(0.7, 0, 1, 0)
    colorLabel.Font = Enum.Font.Code
    colorLabel.Text = text
    colorLabel.TextColor3 = Color3.fromRGB(150, 150, 170)
    colorLabel.TextSize = 14
    colorLabel.TextXAlignment = Enum.TextXAlignment.Left
    colorLabel.ZIndex = 104
    
    local colorButton = Instance.new("TextButton")
    colorButton.Parent = colorFrame
    colorButton.BackgroundColor3 = color
    colorButton.Position = UDim2.new(1, -40, 0.5, 0)
    colorButton.Size = UDim2.new(0, 28, 0, 28)
    colorButton.AnchorPoint = Vector2.new(0, 0.5)
    colorButton.Text = ""
    colorButton.ZIndex = 104
    
    local colorBtnCorner = Instance.new("UICorner")
    colorBtnCorner.CornerRadius = UDim.new(1, 0)
    colorBtnCorner.Parent = colorButton
    
    local colorStroke = Instance.new("UIStroke")
    colorStroke.Parent = colorButton
    colorStroke.Color = Color3.fromRGB(255, 255, 255)
    colorStroke.Thickness = 2
    
    local hexLabel = Instance.new("TextLabel")
    hexLabel.Parent = colorFrame
    hexLabel.BackgroundTransparency = 1
    hexLabel.Position = UDim2.new(1, -100, 0, 0)
    hexLabel.Size = UDim2.new(0, 55, 0, 40)
    hexLabel.Font = Enum.Font.Code
    hexLabel.TextColor3 = Color3.fromRGB(150, 150, 170)
    hexLabel.TextSize = 11
    hexLabel.TextXAlignment = Enum.TextXAlignment.Right
    hexLabel.ZIndex = 104
    
    local function updateHex()
        local r = math.floor(colorButton.BackgroundColor3.R * 255)
        local g = math.floor(colorButton.BackgroundColor3.G * 255)
        local b = math.floor(colorButton.BackgroundColor3.B * 255)
        hexLabel.Text = string.format("#%02X%02X%02X", r, g, b)
    end
    updateHex()
    
    colorButton.MouseEnter:Connect(function()
        TweenService:Create(colorButton, TweenInfo.new(0.2), {Size = UDim2.new(0, 32, 0, 32)}):Play()
    end)
    
    colorButton.MouseLeave:Connect(function()
        TweenService:Create(colorButton, TweenInfo.new(0.2), {Size = UDim2.new(0, 28, 0, 28)}):Play()
    end)
    
    local function setColor(newColor)
        colorButton.BackgroundColor3 = newColor
        updateHex()
    end
    
    return 50, colorButton, setColor
end

local function CreateColorPickerFull(parent, text, yPosition, color)
    local frame = Instance.new("Frame")
    frame.Parent = parent
    frame.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
    frame.Position = UDim2.new(0, 0, 0, yPosition)
    frame.Size = UDim2.new(1, 0, 0, 100)
    frame.ZIndex = 103
    
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 8)
    corner.Parent = frame
    
    local label = Instance.new("TextLabel")
    label.Parent = frame
    label.BackgroundTransparency = 1
    label.Position = UDim2.new(0, 15, 0, 5)
    label.Size = UDim2.new(0.7, 0, 0, 20)
    label.Font = Enum.Font.Code
    label.Text = text
    label.TextColor3 = Color3.fromRGB(150, 150, 170)
    label.TextSize = 14
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.ZIndex = 104
    
    local previewFrame = Instance.new("Frame")
    previewFrame.Parent = frame
    previewFrame.BackgroundColor3 = color or Color3.fromRGB(255, 0, 0)
    previewFrame.Position = UDim2.new(1, -45, 0, 5)
    previewFrame.Size = UDim2.new(0, 28, 0, 28)
    previewFrame.ZIndex = 104
    
    local previewCorner = Instance.new("UICorner")
    previewCorner.CornerRadius = UDim.new(1, 0)
    previewCorner.Parent = previewFrame
    
    local previewStroke = Instance.new("UIStroke")
    previewStroke.Parent = previewFrame
    previewStroke.Color = Color3.fromRGB(255, 255, 255)
    previewStroke.Thickness = 2
    
    local hexLabel = Instance.new("TextLabel")
    hexLabel.Parent = frame
    hexLabel.BackgroundTransparency = 1
    hexLabel.Position = UDim2.new(1, -100, 0, 5)
    hexLabel.Size = UDim2.new(0, 50, 0, 20)
    hexLabel.Font = Enum.Font.Code
    hexLabel.TextColor3 = Color3.fromRGB(150, 150, 170)
    hexLabel.TextSize = 10
    hexLabel.TextXAlignment = Enum.TextXAlignment.Right
    hexLabel.ZIndex = 104
    
    local rSlider, getR = CreateSlider(frame, "R", 30, 0, 255, color and color.R*255 or 255)
    local gSlider, getG = CreateSlider(frame, "G", 95, 0, 255, color and color.G*255 or 0)
    local bSlider, getB = CreateSlider(frame, "B", 160, 0, 255, color and color.B*255 or 0)
    
    local function updatePreview()
        local r = getR()
        local g = getG()
        local b = getB()
        local newColor = Color3.fromRGB(r, g, b)
        previewFrame.BackgroundColor3 = newColor
        hexLabel.Text = string.format("#%02X%02X%02X", r, g, b)
        return newColor
    end
    
    local function updateFromColor(newColor)
        local r = math.floor(newColor.R * 255)
        local g = math.floor(newColor.G * 255)
        local b = math.floor(newColor.B * 255)
        
        local rPos = (r - 0) / (255 - 0)
        local gPos = (g - 0) / (255 - 0)
        local bPos = (b - 0) / (255 - 0)
        
        local rFill = rSlider:FindFirstChild("SliderFill")
        local rDot = rSlider:FindFirstChild("SliderDot")
        if rFill and rDot then
            rFill.Size = UDim2.new(rPos, 0, 1, 0)
            rDot.Position = UDim2.new(rPos, 0, 0.5, 0)
        end
        
        local gFill = gSlider:FindFirstChild("SliderFill")
        local gDot = gSlider:FindFirstChild("SliderDot")
        if gFill and gDot then
            gFill.Size = UDim2.new(gPos, 0, 1, 0)
            gDot.Position = UDim2.new(gPos, 0, 0.5, 0)
        end
        
        local bFill = bSlider:FindFirstChild("SliderFill")
        local bDot = bSlider:FindFirstChild("SliderDot")
        if bFill and bDot then
            bFill.Size = UDim2.new(bPos, 0, 1, 0)
            bDot.Position = UDim2.new(bPos, 0, 0.5, 0)
        end
        
        local rLabel = rSlider:FindFirstChild("ValueLabel")
        local gLabel = gSlider:FindFirstChild("ValueLabel")
        local bLabel = bSlider:FindFirstChild("ValueLabel")
        if rLabel then rLabel.Text = tostring(r) end
        if gLabel then gLabel.Text = tostring(g) end
        if bLabel then bLabel.Text = tostring(b) end
        
        previewFrame.BackgroundColor3 = newColor
        hexLabel.Text = string.format("#%02X%02X%02X", r, g, b)
    end
    
    game:GetService("RunService").Heartbeat:Connect(function()
        if frame.Visible then
            updatePreview()
        end
    end)
    
    return 230, previewFrame, updateFromColor
end

local function CreateInput(parent, text, yPosition)
    local inputFrame = Instance.new("Frame")
    inputFrame.Parent = parent
    inputFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
    inputFrame.Position = UDim2.new(0, 0, 0, yPosition)
    inputFrame.Size = UDim2.new(1, 0, 0, 55)
    inputFrame.ZIndex = 103
    
    local inputCorner = Instance.new("UICorner")
    inputCorner.CornerRadius = UDim.new(0, 8)
    inputCorner.Parent = inputFrame
    
    local inputLabel = Instance.new("TextLabel")
    inputLabel.Parent = inputFrame
    inputLabel.BackgroundTransparency = 1
    inputLabel.Position = UDim2.new(0, 15, 0, 5)
    inputLabel.Size = UDim2.new(1, -30, 0, 18)
    inputLabel.Font = Enum.Font.Code
    inputLabel.Text = text
    inputLabel.TextColor3 = Color3.fromRGB(150, 150, 170)
    inputLabel.TextSize = 14
    inputLabel.TextXAlignment = Enum.TextXAlignment.Left
    inputLabel.ZIndex = 104
    
    local inputBox = Instance.new("TextBox")
    inputBox.Parent = inputFrame
    inputBox.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
    inputBox.Position = UDim2.new(0, 15, 0, 28)
    inputBox.Size = UDim2.new(1, -30, 0, 22)
    inputBox.Font = Enum.Font.Code
    inputBox.PlaceholderText = "Enter value..."
    inputBox.PlaceholderColor3 = Color3.fromRGB(80, 80, 100)
    inputBox.Text = ""
    inputBox.TextColor3 = Color3.fromRGB(150, 150, 170)
    inputBox.TextSize = 13
    inputBox.TextXAlignment = Enum.TextXAlignment.Left
    inputBox.ZIndex = 104
    
    local inputBoxCorner = Instance.new("UICorner")
    inputBoxCorner.CornerRadius = UDim.new(0, 5)
    inputBoxCorner.Parent = inputBox
    
    local inputStroke = Instance.new("UIStroke")
    inputStroke.Parent = inputBox
    inputStroke.Color = Color3.fromRGB(60, 100, 200)
    inputStroke.Thickness = 0
    inputStroke.Transparency = 0.5
    
    inputBox.Focused:Connect(function()
        TweenService:Create(inputStroke, TweenInfo.new(0.2), {Thickness = 1.5}):Play()
    end)
    
    inputBox.FocusLost:Connect(function()
        TweenService:Create(inputStroke, TweenInfo.new(0.2), {Thickness = 0}):Play()
    end)
    
    return 65
end

-- ============================================================
-- ESP И GRAB GUN ФУНКЦИИ
-- ============================================================

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = Players.LocalPlayer
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")

local roles = {}
local Murder = nil
local Sheriff = nil
local Hero = nil
local grabbingGun = false

-- Функция создания подсветки
local function applyHighlight(player, color)
    local character = player.Character
    if not character then return end
    
    local highlight = character:FindFirstChild("CandyZone_ESP") or character:FindFirstChild("Highlight")
    if not highlight then
        highlight = Instance.new("Highlight")
        highlight.Name = "CandyZone_ESP"
        highlight.FillColor = color
        highlight.OutlineColor = color
        highlight.FillTransparency = 0.5
        highlight.OutlineTransparency = 0
        highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
        highlight.Parent = character
    else
        highlight.FillColor = color
        highlight.OutlineColor = color
        highlight.FillTransparency = 0.5
        highlight.OutlineTransparency = 0
        highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    end
end

local function removeHighlight(player)
    local character = player.Character
    if character then
        local highlight = character:FindFirstChild("CandyZone_ESP") or character:FindFirstChild("Highlight")
        if highlight then highlight:Destroy() end
    end
end

local function IsAlive(player)
    local data = roles and roles[player.Name]
    if data then
        return not data.Killed and not data.Dead
    end
    local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
    return hum and hum.Health > 0
end

local function getServerRoles()
    local success, serverRoles = pcall(function()
        local remote = ReplicatedStorage:FindFirstChild("GetPlayerData", true)
        if remote then
            return remote:InvokeServer()
        end
        return nil
    end)
    return success and serverRoles
end

local function findRolesFromInventory()
    local tempMurder, tempSheriff, tempHero = nil, nil, nil
    
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer then
            local character = player.Character
            if character then
                local bp = player:FindFirstChild("Backpack")
                local hasKnife = (character:FindFirstChild("Knife")) or (bp and bp:FindFirstChild("Knife"))
                local hasGun = (character:FindFirstChild("Gun") or character:FindFirstChild("Revolver")) or (bp and (bp:FindFirstChild("Gun") or bp:FindFirstChild("Revolver")))
                
                if hasKnife and not tempMurder then
                    tempMurder = player.Name
                elseif hasGun and not tempSheriff and player.Name ~= tempMurder then
                    tempSheriff = player.Name
                elseif not hasKnife and not hasGun and IsAlive(player) and player.Name ~= tempMurder and player.Name ~= tempSheriff then
                    if not tempHero then
                        tempHero = player.Name
                    end
                end
            end
        end
    end
    
    return tempMurder, tempSheriff, tempHero
end

local function isToggleOn(parent, labelText)
    for _, child in ipairs(parent:GetChildren()) do
        if child:IsA("Frame") then
            local label = child:FindFirstChildOfClass("TextLabel")
            if label and label.Text == labelText then
                local switchBg = child:FindFirstChildOfClass("Frame")
                if switchBg then
                    local circle = switchBg:FindFirstChild("Frame")
                    if circle then
                        return circle.Position.X.Offset > 10
                    end
                end
            end
        end
    end
    return false
end

local function updateESP()
    -- Получаем роли с сервера
    local serverRoles = getServerRoles()
    
    local tempMurder, tempSheriff, tempHero = nil, nil, nil
    
    if serverRoles then
        roles = serverRoles
        for name, data in pairs(roles) do
            if data.Role == "Murderer" then
                tempMurder = name
            elseif data.Role == "Sheriff" then
                tempSheriff = name
            elseif data.Role == "Hero" then
                tempHero = name
            end
        end
    else
        tempMurder, tempSheriff, tempHero = findRolesFromInventory()
    end

    Murder = tempMurder
    Sheriff = tempSheriff
    Hero = tempHero
    
    -- Получаем состояние тогглов
    local espMurderer = isToggleOn(VisualsFrame, "ESP Murderer")
    local espSheriff = isToggleOn(VisualsFrame, "ESP Sheriff")
    local espHero = isToggleOn(VisualsFrame, "ESP Hero")
    local espInnocent = isToggleOn(VisualsFrame, "ESP Innocent")
    
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer then
            local character = player.Character
            if character then
                local isM, isS, isH = false, false, false
                local alive = IsAlive(player)
                
                local bp = player:FindFirstChild("Backpack")
                local hasKnife = (character:FindFirstChild("Knife")) or (bp and bp:FindFirstChild("Knife"))
                local hasGun = (character:FindFirstChild("Gun") or character:FindFirstChild("Revolver")) or (bp and (bp:FindFirstChild("Gun") or bp:FindFirstChild("Revolver")))

                if player.Name == Murder or hasKnife then
                    isM = true
                elseif player.Name == Sheriff or (hasGun and not isM) then
                    isS = true
                elseif player.Name == Hero then
                    isH = true
                end
                
                local inLobby = false
                local hrp = character:FindFirstChild("HumanoidRootPart")
                if hrp then
                    local distToLobby = (hrp.Position - Vector3.new(6.0, 505.2, -35.0)).Magnitude
                    if distToLobby < 150 then
                        inLobby = true
                    end
                end
                
                local espEnabled = false
                local renderColor = Color3.fromRGB(0, 255, 0)
                
                if not alive or inLobby then
                    espEnabled = espMurderer or espSheriff or espInnocent or espHero
                    renderColor = Color3.fromRGB(150, 150, 150)
                else
                    if isM then
                        espEnabled = espMurderer
                        renderColor = Color3.fromRGB(255, 0, 0)
                    elseif isS then
                        espEnabled = espSheriff
                        renderColor = Color3.fromRGB(0, 0, 255)
                    elseif isH then
                        espEnabled = espHero
                        renderColor = Color3.fromRGB(255, 250, 0)
                    else
                        espEnabled = espInnocent
                        renderColor = Color3.fromRGB(0, 255, 0)
                    end
                end
                
                if espEnabled then
                    applyHighlight(player, renderColor)
                else
                    removeHighlight(player)
                end
            end
        end
    end
end

local function grabGun()
    if grabbingGun then return end
    if not IsAlive(LocalPlayer) then return end
    
    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not char or not hrp then return end
    
    local bp = LocalPlayer:FindFirstChild("Backpack")
    local isMurderer = (char:FindFirstChild("Knife")) or (bp and bp:FindFirstChild("Knife")) or (Murder and LocalPlayer.Name == Murder)
    if isMurderer then return end
    
    local function hasGun()
        local currentBp = LocalPlayer:FindFirstChild("Backpack")
        return (char:FindFirstChild("Gun") or char:FindFirstChild("Revolver")) or (currentBp and (currentBp:FindFirstChild("Gun") or currentBp:FindFirstChild("Revolver")))
    end
    if hasGun() then return end
    
    local gunDrop = workspace:FindFirstChild("GunDrop", true) or workspace:FindFirstChild("DroppedGun", true)
    local handle = gunDrop and (gunDrop:FindFirstChild("Handle", true) or gunDrop:FindFirstChildOfClass("Part", true) or gunDrop)
    if not handle then return end
    
    grabbingGun = true
    
    local originalCFrame = hrp.CFrame
    local targetCFrame = handle:IsA("Model") and handle:GetPivot() or handle.CFrame
    hrp.CFrame = targetCFrame * CFrame.new(0, -1, 0)
    
    if firetouchinterest then
        pcall(function()
            firetouchinterest(hrp, handle, 0)
            task.wait(0.02)
            firetouchinterest(hrp, handle, 1)
        end)
    end
    
    task.wait(0.15)
    
    if IsAlive(LocalPlayer) then
        hrp.CFrame = originalCFrame
    end
    
    grabbingGun = false
end

-- ============================================================
-- ПОСТРОЕНИЕ UI - VISUALS
-- ============================================================

local visualsYPos = 10

-- ESP Toggles
visualsYPos = visualsYPos + CreateToggle(VisualsFrame, "ESP Murderer", visualsYPos)
visualsYPos = visualsYPos + CreateToggle(VisualsFrame, "ESP Sheriff", visualsYPos)
visualsYPos = visualsYPos + CreateToggle(VisualsFrame, "ESP Hero", visualsYPos)
visualsYPos = visualsYPos + CreateToggle(VisualsFrame, "ESP Innocent", visualsYPos)

-- Разделитель
local sep1 = Instance.new("Frame")
sep1.Parent = VisualsFrame
sep1.BackgroundColor3 = Color3.fromRGB(60, 100, 200)
sep1.BackgroundTransparency = 0.5
sep1.Position = UDim2.new(0.05, 0, 0, visualsYPos)
sep1.Size = UDim2.new(0.9, 0, 0, 1.5)
sep1.ZIndex = 103
visualsYPos = visualsYPos + 15

-- Color Pickers
visualsYPos, _, _ = CreateColorPicker(VisualsFrame, "Murderer Color", visualsYPos, Color3.fromRGB(255, 0, 0))
visualsYPos, _, _ = CreateColorPicker(VisualsFrame, "Sheriff Color", visualsYPos, Color3.fromRGB(0, 0, 255))
visualsYPos, _, _ = CreateColorPicker(VisualsFrame, "Hero Color", visualsYPos, Color3.fromRGB(255, 250, 0))
visualsYPos, _, _ = CreateColorPicker(VisualsFrame, "Innocent Color", visualsYPos, Color3.fromRGB(0, 255, 0))

-- Разделитель
local sep2 = Instance.new("Frame")
sep2.Parent = VisualsFrame
sep2.BackgroundColor3 = Color3.fromRGB(60, 100, 200)
sep2.BackgroundTransparency = 0.5
sep2.Position = UDim2.new(0.05, 0, 0, visualsYPos)
sep2.Size = UDim2.new(0.9, 0, 0, 1.5)
sep2.ZIndex = 103
visualsYPos = visualsYPos + 15

visualsYPos = visualsYPos + CreateToggle(VisualsFrame, "ESP Items", visualsYPos)
visualsYPos = visualsYPos + CreateToggle(VisualsFrame, "ESP Boxes", visualsYPos)

VisualsFrame.CanvasSize = UDim2.new(0, 0, 0, visualsYPos + 20)

-- ============================================================
-- ПОСТРОЕНИЕ UI - COMBAT (с Grab Gun)
-- ============================================================

local combatYPos = 10

-- Кнопка Grab Gun
local grabGunFrame = Instance.new("Frame")
grabGunFrame.Parent = CombatFrame
grabGunFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
grabGunFrame.Position = UDim2.new(0, 0, 0, combatYPos)
grabGunFrame.Size = UDim2.new(1, 0, 0, 50)
grabGunFrame.ZIndex = 103

local grabGunCorner = Instance.new("UICorner")
grabGunCorner.CornerRadius = UDim.new(0, 8)
grabGunCorner.Parent = grabGunFrame

local grabGunLabel = Instance.new("TextLabel")
grabGunLabel.Parent = grabGunFrame
grabGunLabel.BackgroundTransparency = 1
grabGunLabel.Position = UDim2.new(0, 15, 0, 0)
grabGunLabel.Size = UDim2.new(1, -30, 0, 50)
grabGunLabel.Font = Enum.Font.Code
grabGunLabel.Text = "🔫 Grab Gun"
grabGunLabel.TextColor3 = Color3.fromRGB(80, 140, 255)
grabGunLabel.TextSize = 16
grabGunLabel.TextXAlignment = Enum.TextXAlignment.Center
grabGunLabel.ZIndex = 104

local grabGunButton = Instance.new("TextButton")
grabGunButton.Parent = grabGunFrame
grabGunButton.Size = UDim2.new(1, 0, 1, 0)
grabGunButton.BackgroundTransparency = 1
grabGunButton.Text = ""
grabGunButton.ZIndex = 105

local grabGunStroke = Instance.new("UIStroke")
grabGunStroke.Parent = grabGunFrame
grabGunStroke.Color = Color3.fromRGB(60, 100, 200)
grabGunStroke.Thickness = 1.5
grabGunStroke.Transparency = 0.6

grabGunButton.MouseEnter:Connect(function()
    TweenService:Create(grabGunStroke, TweenInfo.new(0.15), {
        Thickness = 2.5,
        Transparency = 0.2,
        Color = Color3.fromRGB(100, 150, 255)
    }):Play()
    TweenService:Create(grabGunFrame, TweenInfo.new(0.15), {
        BackgroundColor3 = Color3.fromRGB(30, 30, 38)
    }):Play()
end)

grabGunButton.MouseLeave:Connect(function()
    TweenService:Create(grabGunStroke, TweenInfo.new(0.15), {
        Thickness = 1.5,
        Transparency = 0.6,
        Color = Color3.fromRGB(60, 100, 200)
    }):Play()
    TweenService:Create(grabGunFrame, TweenInfo.new(0.15), {
        BackgroundColor3 = Color3.fromRGB(25, 25, 30)
    }):Play()
end)

grabGunButton.MouseButton1Click:Connect(function()
    TweenService:Create(grabGunFrame, TweenInfo.new(0.1), {
        Size = UDim2.new(1, 0, 0, 45)
    }):Play()
    task.wait(0.1)
    TweenService:Create(grabGunFrame, TweenInfo.new(0.1), {
        Size = UDim2.new(1, 0, 0, 50)
    }):Play()
    
    task.spawn(function()
        grabGun()
    end)
end)

combatYPos = combatYPos + 55

-- Разделитель
local combatSep = Instance.new("Frame")
combatSep.Parent = CombatFrame
combatSep.BackgroundColor3 = Color3.fromRGB(60, 100, 200)
combatSep.BackgroundTransparency = 0.5
combatSep.Position = UDim2.new(0.05, 0, 0, combatYPos)
combatSep.Size = UDim2.new(0.9, 0, 0, 1.5)
combatSep.ZIndex = 103
combatYPos = combatYPos + 15

-- Остальные Combat настройки
combatYPos = combatYPos + CreateToggle(CombatFrame, "Silent Aim", combatYPos)
combatYPos = combatYPos + CreateToggle(CombatFrame, "Aimbot", combatYPos)
combatYPos = combatYPos + CreateSlider(CombatFrame, "Aimbot FOV", combatYPos, 10, 180, 60)
combatYPos = combatYPos + CreateSlider(CombatFrame, "Smoothness", combatYPos, 1, 20, 5)
combatYPos = combatYPos + CreateInput(CombatFrame, "Hit Chance (%)", combatYPos)
combatYPos = combatYPos + CreateToggle(CombatFrame, "Auto Shoot", combatYPos)
combatYPos, _, _ = CreateColorPicker(CombatFrame, "Aimbot Color", combatYPos, Color3.fromRGB(255, 0, 0))
combatYPos = combatYPos + CreateToggle(CombatFrame, "Lock On", combatYPos)
combatYPos, _, _ = CreateColorPicker(CombatFrame, "Lock On Color", combatYPos, Color3.fromRGB(255, 255, 0))
combatYPos = combatYPos + CreateToggle(CombatFrame, "Crosshair", combatYPos)
combatYPos, _, _ = CreateColorPicker(CombatFrame, "Crosshair Color", combatYPos, Color3.fromRGB(0, 255, 0))

CombatFrame.CanvasSize = UDim2.new(0, 0, 0, combatYPos + 20)

-- ============================================================
-- ПОСТРОЕНИЕ UI - RAGE
-- ============================================================

local rageYPos = 10
rageYPos = rageYPos + CreateToggle(RageFrame, "Rage Mode", rageYPos)
rageYPos = rageYPos + CreateToggle(RageFrame, "Auto Parry", rageYPos)
rageYPos = rageYPos + CreateSlider(RageFrame, "Parry Distance", rageYPos, 5, 50, 15)
rageYPos, _, _ = CreateColorPicker(RageFrame, "Parry Color", rageYPos, Color3.fromRGB(0, 200, 255))
rageYPos = rageYPos + CreateToggle(RageFrame, "Kill Aura", rageYPos)
rageYPos = rageYPos + CreateSlider(RageFrame, "Kill Aura Range", rageYPos, 5, 30, 10)
rageYPos, _, _ = CreateColorPicker(RageFrame, "Kill Aura Color", rageYPos, Color3.fromRGB(255, 0, 0))
rageYPos = rageYPos + CreateToggle(RageFrame, "Auto Block", rageYPos)
rageYPos, _, _ = CreateColorPicker(RageFrame, "Block Color", rageYPos, Color3.fromRGB(0, 150, 255))
rageYPos = rageYPos + CreateToggle(RageFrame, "Auto Dodge", rageYPos)
rageYPos, _, _ = CreateColorPicker(RageFrame, "Dodge Color", rageYPos, Color3.fromRGB(255, 200, 0))
rageYPos = rageYPos + CreateInput(RageFrame, "Target Player", rageYPos)

RageFrame.CanvasSize = UDim2.new(0, 0, 0, rageYPos + 20)

-- ============================================================
-- ПОСТРОЕНИЕ UI - MISC
-- ============================================================

local miscYPos = 10
miscYPos = miscYPos + CreateToggle(MiscFrame, "Infinite Jump", miscYPos)
miscYPos = miscYPos + CreateToggle(MiscFrame, "No Clip", miscYPos)
miscYPos = miscYPos + CreateSlider(MiscFrame, "WalkSpeed", miscYPos, 16, 100, 16)
miscYPos = miscYPos + CreateSlider(MiscFrame, "JumpPower", miscYPos, 50, 200, 50)
miscYPos = miscYPos + CreateToggle(MiscFrame, "Fly", miscYPos)
miscYPos = miscYPos + CreateInput(MiscFrame, "Fly Speed", miscYPos)
miscYPos, _, _ = CreateColorPicker(MiscFrame, "Fly Color", miscYPos, Color3.fromRGB(100, 200, 255))
miscYPos = miscYPos + CreateToggle(MiscFrame, "Teleport", miscYPos)
miscYPos, _, _ = CreateColorPicker(MiscFrame, "Teleport Color", miscYPos, Color3.fromRGB(200, 0, 255))

MiscFrame.CanvasSize = UDim2.new(0, 0, 0, miscYPos + 20)

-- ============================================================
-- ЗАПУСК ESP ЦИКЛА
-- ============================================================

task.spawn(function()
    while true do
        pcall(updateESP)
        task.wait(0.15)
    end
end)

-- ============================================================
-- ОСТАЛЬНОЙ КОД (FPS, MENU, НАВИГАЦИЯ И Т.Д.)
-- ============================================================

local RunService = game:GetService("RunService")
local lastTime = tick()
local frameCount = 0
local fps = 0

RunService.RenderStepped:Connect(function()
    frameCount = frameCount + 1
    local currentTime = tick()
    
    if currentTime - lastTime >= 1 then
        fps = frameCount
        FPSLabel.Text = "FPS\n" .. tostring(fps)
        frameCount = 0
        lastTime = currentTime
    end
end)

GameLabel.Text = GetGameName()

local menuOpen = false
local openAnimation = nil
local closeAnimation = nil

local TitleButton = Instance.new("TextButton")
TitleButton.Parent = TitleFrame
TitleButton.Size = UDim2.new(1, 0, 1, 0)
TitleButton.BackgroundTransparency = 1
TitleButton.Text = ""
TitleButton.ZIndex = 10

local function OpenMenu()
    if menuOpen then return end
    menuOpen = true
    MenuFrame.Visible = true
    MenuFrame.Size = UDim2.new(0, 0, 0, 0)
    
    if closeAnimation then
        closeAnimation:Cancel()
    end
    
    openAnimation = TweenService:Create(MenuFrame, TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Size = UDim2.new(0.9, 0, 0.9, 0)
    })
    openAnimation:Play()
    
    for i, catName in ipairs(categories) do
        local btn = categoryButtons[catName].button
        btn.Position = btn.Position - UDim2.new(0, 0, 0, 30)
        btn.BackgroundTransparency = 1
        
        task.wait(0.05)
        
        TweenService:Create(btn, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            Position = btn.Position + UDim2.new(0, 0, 0, 30),
            BackgroundTransparency = 0
        }):Play()
    end
end

local function CloseMenu()
    if not menuOpen then return end
    menuOpen = false
    
    if openAnimation then
        openAnimation:Cancel()
    end
    
    closeAnimation = TweenService:Create(MenuFrame, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.In), {
        Size = UDim2.new(0, 0, 0, 0)
    })
    closeAnimation:Play()
    
    task.wait(0.3)
    MenuFrame.Visible = false
end

TitleButton.MouseButton1Click:Connect(function()
    if not menuOpen then
        OpenMenu()
    else
        CloseMenu()
    end
end)

CloseButton.MouseButton1Click:Connect(function()
    CloseMenu()
end)

CloseButton.MouseEnter:Connect(function()
    TweenService:Create(CloseStroke, TweenInfo.new(0.2), {
        Transparency = 0.2,
        Thickness = 2.5
    }):Play()
    TweenService:Create(CloseButton, TweenInfo.new(0.2), {
        BackgroundColor3 = Color3.fromRGB(255, 60, 60)
    }):Play()
end)

CloseButton.MouseLeave:Connect(function()
    TweenService:Create(CloseStroke, TweenInfo.new(0.2), {
        Transparency = 0.6,
        Thickness = 1.5
    }):Play()
    TweenService:Create(CloseButton, TweenInfo.new(0.2), {
        BackgroundColor3 = Color3.fromRGB(25, 25, 30)
    }):Play()
end)

local function SwitchCategory(categoryName)
    if currentCategory == categoryName then return end
    
    local oldFrame
    if currentCategory == "Home" then oldFrame = HomeFrame
    elseif currentCategory == "Visuals" then oldFrame = VisualsFrame
    elseif currentCategory == "Combat" then oldFrame = CombatFrame
    elseif currentCategory == "Rage" then oldFrame = RageFrame
    elseif currentCategory == "Misc" then oldFrame = MiscFrame
    end
    
    local newFrame
    if categoryName == "Home" then newFrame = HomeFrame
    elseif categoryName == "Visuals" then newFrame = VisualsFrame
    elseif categoryName == "Combat" then newFrame = CombatFrame
    elseif categoryName == "Rage" then newFrame = RageFrame
    elseif categoryName == "Misc" then newFrame = MiscFrame
    end
    
    if oldFrame then
        TweenService:Create(oldFrame, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Position = UDim2.new(-0.1, 0, 0, 0)
        }):Play()
        
        task.wait(0.2)
        oldFrame.Visible = false
        oldFrame.Position = UDim2.new(0, 0, 0, 0)
    end
    
    if newFrame then
        newFrame.Position = UDim2.new(0.1, 0, 0, 0)
        newFrame.Visible = true
        
        TweenService:Create(newFrame, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Position = UDim2.new(0, 0, 0, 0)
        }):Play()
    end
    
    currentCategory = categoryName
    
    for name, data in pairs(categoryButtons) do
        if name == categoryName then
            TweenService:Create(data.button, TweenInfo.new(0.2), {
                TextColor3 = Color3.fromRGB(80, 140, 255),
                BackgroundColor3 = Color3.fromRGB(30, 30, 38)
            }):Play()
            TweenService:Create(data.stroke, TweenInfo.new(0.2), {
                Transparency = 0.3
            }):Play()
        else
            TweenService:Create(data.button, TweenInfo.new(0.2), {
                TextColor3 = Color3.fromRGB(100, 100, 120),
                BackgroundColor3 = Color3.fromRGB(25, 25, 30)
            }):Play()
            TweenService:Create(data.stroke, TweenInfo.new(0.2), {
                Transparency = 0.8
            }):Play()
        end
    end
end

for name, data in pairs(categoryButtons) do
    data.button.MouseButton1Click:Connect(function()
        SwitchCategory(name)
    end)
    
    data.button.MouseEnter:Connect(function()
        if currentCategory ~= name then
            TweenService:Create(data.stroke, TweenInfo.new(0.15), {
                Transparency = 0.5,
                Thickness = 1.5
            }):Play()
        end
    end)
    
    data.button.MouseLeave:Connect(function()
        if currentCategory ~= name then
            TweenService:Create(data.stroke, TweenInfo.new(0.15), {
                Transparency = 0.8,
                Thickness = 1
            }):Play()
        end
    end)
end

SwitchCategory("Home")

local function AddHoverEffect(frame, stroke)
    local button = Instance.new("TextButton")
    button.Parent = frame
    button.Size = UDim2.new(1, 0, 1, 0)
    button.BackgroundTransparency = 1
    button.Text = ""
    button.ZIndex = 10
    
    button.MouseEnter:Connect(function()
        TweenService:Create(stroke, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Thickness = 2.5,
            Transparency = 0.2,
            Color = Color3.fromRGB(100, 150, 255)
        }):Play()
        
        TweenService:Create(frame, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            BackgroundColor3 = Color3.fromRGB(25, 25, 32)
        }):Play()
    end)
    
    button.MouseLeave:Connect(function()
        TweenService:Create(stroke, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Thickness = 1.5,
            Transparency = 0.6,
            Color = Color3.fromRGB(60, 100, 200)
        }):Play()
        
        TweenService:Create(frame, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            BackgroundColor3 = Color3.fromRGB(20, 20, 25)
        }):Play()
    end)
end

AddHoverEffect(FPSFrame, FPSStroke)
AddHoverEffect(GameFrame, GameStroke)

local function AddButtonHover(button, stroke)
    button.MouseEnter:Connect(function()
        TweenService:Create(stroke, TweenInfo.new(0.15), {
            Thickness = 2.5,
            Transparency = 0.2,
            Color = Color3.fromRGB(100, 150, 255)
        }):Play()
        TweenService:Create(button, TweenInfo.new(0.15), {
            BackgroundColor3 = Color3.fromRGB(30, 30, 38)
        }):Play()
    end)
    
    button.MouseLeave:Connect(function()
        TweenService:Create(stroke, TweenInfo.new(0.15), {
            Thickness = 1.5,
            Transparency = 0.6,
            Color = Color3.fromRGB(60, 100, 200)
        }):Play()
        TweenService:Create(button, TweenInfo.new(0.15), {
            BackgroundColor3 = Color3.fromRGB(25, 25, 30)
        }):Play()
    end)
    
    button.MouseButton1Click:Connect(function()
        TweenService:Create(button, TweenInfo.new(0.1), {
            Size = UDim2.new(0.4, -14, 0, 40)
        }):Play()
        task.wait(0.1)
        TweenService:Create(button, TweenInfo.new(0.1), {
            Size = UDim2.new(0.4, -10, 0, 40)
        }):Play()
        print("Button clicked:", button.Text)
    end)
end

AddButtonHover(DiscordButton, DiscordStroke)
AddButtonHover(TelegramButton, TelegramStroke)

task.wait(0.3)
PlayerImage.Size = UDim2.new(0, 0, 0, 0)
TweenService:Create(PlayerImage, TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
    Size = UDim2.new(0, 100, 0, 100)
}):Play()

ScreenGui.Destroying:Connect(function()
    for _, conn in ipairs(connections) do
        pcall(conn.Disconnect, conn)
    end
    print("[CANDY ZONE] >> Cleaned up")
end)

print("[CANDY ZONE] >> GUI loaded successfully")
print("[CANDY ZONE] >> Game: " .. GetGameName())
print("[CANDY ZONE] >> User: " .. game.Players.LocalPlayer.Name)
print("[CANDY ZONE] >> ESP and Grab Gun integrated!")
