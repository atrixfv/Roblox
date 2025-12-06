-- ATRIX RBLX FPS 🎮
-- Enhanced Roblox Performance Booster
-- Created for smoother gameplay experience

--// Configuration \\--
local Config = {
    Version = "1.0.0",
    Watermark = true,
    AutoOptimize = true,
    TargetFPS = 240,
    EmojiEnabled = true
}

--// Services \\--
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")

--// Variables \\--
local LocalPlayer = Players.LocalPlayer
local FPS = 0
local LastTick = tick()
local FrameCount = 0
local Optimized = false

--// Create GUI \\--
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "ATRIX_FPS"
ScreenGui.Parent = CoreGui

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 300, 0, 400)
MainFrame.Position = UDim2.new(0.02, 0, 0.3, 0)
MainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
MainFrame.BorderSizePixel = 0
MainFrame.ClipsDescendants = true
MainFrame.Parent = ScreenGui

--// Add Corner Radius \\--
local Corner = Instance.new("UICorner")
Corner.CornerRadius = UDim.new(0, 12)
Corner.Parent = MainFrame

--// Add Gradient \\--
local Gradient = Instance.new("UIGradient")
Gradient.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, Color3.fromRGB(45, 45, 45)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(15, 15, 15))
}
Gradient.Parent = MainFrame

--// Title Bar \\--
local TitleBar = Instance.new("Frame")
TitleBar.Size = UDim2.new(1, 0, 0, 40)
TitleBar.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
TitleBar.BorderSizePixel = 0
TitleBar.Parent = MainFrame

local TitleCorner = Instance.new("UICorner")
TitleCorner.CornerRadius = UDim.new(0, 12)
TitleCorner.Parent = TitleBar

local TitleLabel = Instance.new("TextLabel")
TitleLabel.Size = UDim2.new(1, -40, 1, 0)
TitleLabel.Position = UDim2.new(0, 40, 0, 0)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Text = "🎮 ATRIX RBLX FPS"
TitleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
TitleLabel.TextScaled = true
TitleLabel.Font = Enum.Font.GothamBold
TitleLabel.Parent = TitleBar

--// Close Button \\--
local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 30, 0, 30)
CloseBtn.Position = UDim2.new(1, -35, 0, 5)
CloseBtn.BackgroundColor3 = Color3.fromRGB(255, 75, 75)
CloseBtn.BorderSizePixel = 0
CloseBtn.Text = "✖"
CloseBtn.TextColor3 = Color3.white
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.Parent = TitleBar

local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius = UDim.new(0, 8)
CloseCorner.Parent = CloseBtn

--// Stats Section \\--
local StatsFrame = Instance.new("Frame")
StatsFrame.Size = UDim2.new(1, -20, 0, 150)
StatsFrame.Position = UDim2.new(0, 10, 0, 50)
StatsFrame.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
StatsFrame.BorderSizePixel = 0
StatsFrame.Parent = MainFrame

local StatsCorner = Instance.new("UICorner")
StatsCorner.CornerRadius = UDim.new(0, 8)
StatsCorner.Parent = StatsFrame

--// FPS Counter \\--
local FPSLabel = Instance.new("TextLabel")
FPSLabel.Size = UDim2.new(1, -10, 0, 30)
FPSLabel.Position = UDim2.new(0, 5, 0, 5)
FPSLabel.BackgroundTransparency = 1
FPSLabel.Text = "⚡ FPS: Calculating..."
FPSLabel.TextColor3 = Color3.fromRGB(100, 255, 100)
FPSLabel.TextScaled = true
FPSLabel.Font = Enum.Font.Gotham
FPSLabel.Parent = StatsFrame

--// Memory Usage \\--
local MemoryLabel = Instance.new("TextLabel")
MemoryLabel.Size = UDim2.new(1, -10, 0, 30)
MemoryLabel.Position = UDim2.new(0, 5, 0, 40)
MemoryLabel.BackgroundTransparency = 1
MemoryLabel.Text = "💾 Memory: Loading..."
MemoryLabel.TextColor3 = Color3.fromRGB(100, 200, 255)
MemoryLabel.TextScaled = true
MemoryLabel.Font = Enum.Font.Gotham
MemoryLabel.Parent = StatsFrame

--// Ping Display \\--
local PingLabel = Instance.new("TextLabel")
PingLabel.Size = UDim2.new(1, -10, 0, 30)
PingLabel.Position = UDim2.new(0, 5, 0, 75)
PingLabel.BackgroundTransparency = 1
PingLabel.Text = "📡 Ping: Checking..."
PingLabel.TextColor3 = Color3.fromRGB(255, 200, 100)
PingLabel.TextScaled = true
PingLabel.Font = Enum.Font.Gotham
PingLabel.Parent = StatsFrame

--// Status Display \\--
local StatusLabel = Instance.new("TextLabel")
StatusLabel.Size = UDim2.new(1, -10, 0, 30)
StatusLabel.Position = UDim2.new(0, 5, 0, 110)
StatusLabel.BackgroundTransparency = 1
StatusLabel.Text = "🎯 Status: Ready"
StatusLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
StatusLabel.TextScaled = true
StatusLabel.Font = Enum.Font.Gotham
StatusLabel.Parent = StatsFrame

--// Control Buttons \\--
local ControlsFrame = Instance.new("Frame")
ControlsFrame.Size = UDim2.new(1, -20, 0, 180)
ControlsFrame.Position = UDim2.new(0, 10, 0, 210)
ControlsFrame.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
ControlsFrame.BorderSizePixel = 0
ControlsFrame.Parent = MainFrame

local ControlsCorner = Instance.new("UICorner")
ControlsCorner.CornerRadius = UDim.new(0, 8)
ControlsCorner.Parent = ControlsFrame

--// Optimize Button \\--
local OptimizeBtn = Instance.new("TextButton")
OptimizeBtn.Size = UDim2.new(1, -10, 0, 35)
OptimizeBtn.Position = UDim2.new(0, 5, 0, 5)
OptimizeBtn.BackgroundColor3 = Color3.fromRGB(75, 175, 75)
OptimizeBtn.BorderSizePixel = 0
OptimizeBtn.Text = "🚀 Optimize Performance"
OptimizeBtn.TextColor3 = Color3.white
OptimizeBtn.TextScaled = true
OptimizeBtn.Font = Enum.Font.GothamBold
OptimizeBtn.Parent = ControlsFrame

local OptimizeCorner = Instance.new("UICorner")
OptimizeCorner.CornerRadius = UDim.new(0, 6)
OptimizeCorner.Parent = OptimizeBtn

--// FPS Unlock Button \\--
local UnlockBtn = Instance.new("TextButton")
UnlockBtn.Size = UDim2.new(1, -10, 0, 35)
UnlockBtn.Position = UDim2.new(0, 5, 0, 45)
UnlockBtn.BackgroundColor3 = Color3.fromRGB(75, 125, 255)
UnlockBtn.BorderSizePixel = 0
UnlockBtn.Text = "🔓 Unlock FPS"
UnlockBtn.TextColor3 = Color3.white
UnlockBtn.TextScaled = true
UnlockBtn.Font = Enum.Font.GothamBold
UnlockBtn.Parent = ControlsFrame

local UnlockCorner = Instance.new("UICorner")
UnlockCorner.CornerRadius = UDim.new(0, 6)
UnlockCorner.Parent = UnlockBtn

--// Graphics Button \\--
local GraphicsBtn = Instance.new("TextButton")
GraphicsBtn.Size = UDim2.new(1, -10, 0, 35)
GraphicsBtn.Position = UDim2.new(0, 5, 0, 85)
GraphicsBtn.BackgroundColor3 = Color3.fromRGB(175, 75, 175)
GraphicsBtn.BorderSizePixel = 0
GraphicsBtn.Text = "🎨 Graphics Mode"
GraphicsBtn.TextColor3 = Color3.white
GraphicsBtn.TextScaled = true
GraphicsBtn.Font = Enum.Font.GothamBold
GraphicsBtn.Parent = ControlsFrame

local GraphicsCorner = Instance.new("UICorner")
GraphicsCorner.CornerRadius = UDim.new(0, 6)
GraphicsCorner.Parent = GraphicsBtn

--// Reset Button \\--
local ResetBtn = Instance.new("TextButton")
ResetBtn.Size = UDim2.new(1, -10, 0, 35)
ResetBtn.Position = UDim2.new(0, 5, 0, 125)
ResetBtn.BackgroundColor3 = Color3.fromRGB(255, 125, 75)
ResetBtn.BorderSizePixel = 0
ResetBtn.Text = "🔄 Reset Settings"
ResetBtn.TextColor3 = Color3.white
ResetBtn.TextScaled = true
ResetBtn.Font = Enum.Font.GothamBold
ResetBtn.Parent = ControlsFrame

local ResetCorner = Instance.new("UICorner")
ResetCorner.CornerRadius = UDim.new(0, 6)
ResetCorner.Parent = ResetBtn

--// Watermark \\--
if Config.Watermark then
    local Watermark = Instance.new("TextLabel")
    Watermark.Size = UDim2.new(0, 200, 0, 20)
    Watermark.Position = UDim2.new(1, -210, 1, -25)
    Watermark.BackgroundTransparency = 1
    Watermark.Text = "🎮 ATRIX RBLX FPS v"..Config.Version
    Watermark.TextColor3 = Color3.fromRGB(255, 255, 255)
    Watermark.TextTransparency = 0.3
    Watermark.TextScaled = true
    Watermark.Font = Enum.Font.Gotham
    Watermark.Parent = ScreenGui
end

--// Functions \\--
local function UpdateFPS()
    FrameCount = FrameCount + 1
    local CurrentTick = tick()
    if CurrentTick - LastTick >= 1 then
        FPS = FrameCount
        FrameCount = 0
        LastTick = CurrentTick
        FPSLabel.Text = "⚡ FPS: "..FPS
    end
end

local function UpdateMemory()
    local Memory = game:GetService("Stats"):GetTotalMemoryUsageMb()
    MemoryLabel.Text = "💾 Memory: "..math.floor(Memory).." MB"
end

local function UpdatePing()
    local Ping = game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValue()
    PingLabel.Text = "📡 Ping: "..math.floor(Ping).." ms"
end

local function OptimizePerformance()
    StatusLabel.Text = "🎯 Status: Optimizing..."
    
    --// Graphics Settings \\--
    settings().Rendering.QualityLevel = 1
    settings().Rendering.EagerBulkExecution = true
    settings().Rendering.MeshCacheSize = 0
    settings().Rendering.TextureCacheSize = 0
    
    --// Physics Settings \\--
    settings().Physics.PhysicsEnvironmentalThrottle = Enum.EnviromentalPhysicsThrottle.Disabled
    settings().Physics.ThrottleAdjustTime = 1/0
    
    --// Network Settings \\--
    settings().Network.PhysicsSend = 1
    settings().Network.ReceiveRate = 1
    settings().Network.SendRate = 1
    
    Optimized = true
    StatusLabel.Text = "✅ Status: Optimized!"
end

local function UnlockFPS()
    StatusLabel.Text = "🎯 Status: Unlocking FPS..."
    
    --// Unlock FPS Cap \\--
    setfpscap(Config.TargetFPS)
    
    StatusLabel.Text = "🔓 Status: FPS Unlocked!"
end

local function ToggleGraphics()
    if Optimized then
        StatusLabel.Text = "🎨 Status: Restoring Graphics..."
        settings().Rendering.QualityLevel = 10
        Optimized = false
    else
        StatusLabel.Text = "🎨 Status: Lowering Graphics..."
        settings().Rendering.QualityLevel = 1
        Optimized = true
    end
end

local function ResetSettings()
    StatusLabel.Text = "🔄 Status: Resetting..."
    
    --// Reset to Default \\--
    settings().Rendering.QualityLevel = 5
    settings().Rendering.EagerBulkExecution = false
    settings().Rendering.MeshCacheSize = 256
    settings().Rendering.TextureCacheSize = 1024
    settings().Physics.PhysicsEnvironmentalThrottle = Enum.EnviromentalPhysicsThrottle.Default
    settings().Physics.ThrottleAdjustTime = 5
    settings().Network.PhysicsSend = 30
    settings().Network.ReceiveRate = 60
    settings().Network.SendRate = 30
    
    setfpscap(60)
    Optimized = false
    
    StatusLabel.Text = "✅ Status: Reset Complete!"
end

--// Event Handlers \\--
CloseBtn.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

OptimizeBtn.MouseButton1Click:Connect(OptimizePerformance)
UnlockBtn.MouseButton1Click:Connect(UnlockFPS)
GraphicsBtn.MouseButton1Click:Connect(ToggleGraphics)
ResetBtn.MouseButton1Click:Connect(ResetSettings)

--// Update Loop \\--
game:GetService("RunService").RenderStepped:Connect(function()
    UpdateFPS()
    UpdateMemory()
    UpdatePing()
end)

--// Auto-Optimize \\--
if Config.AutoOptimize then
    wait(2)
    OptimizePerformance()
    wait(1)
    UnlockFPS()
end

--// Notification \\--
game:GetService("StarterGui"):SetCore("SendNotification", {
    Title = "🎮 ATRIX RBLX FPS",
    Text = "Script loaded successfully!",
    Duration = 3
})

print("🎮 ATRIX RBLX FPS v"..Config.Version.." loaded successfully!")
