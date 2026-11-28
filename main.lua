
-- PRACTICAL BASKETBALL SCRIPT HUB
-- Real Executor - GUI framework

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")

local Player = Players.LocalPlayer

local GUI = Instance.new("ScreenGui")
GUI.Name = "PBScriptHub"
GUI.ResetOnSpawn = false
GUI.Parent = game:GetService("CoreGui")

local Main = Instance.new("Frame")
Main.Size = UDim2.fromOffset(350, 400)
Main.Position = UDim2.new(0.5, -175, 0.5, -200)
Main.BackgroundColor3 = Color3.fromRGB(20, 20, 28)
Main.Parent = GUI

local Corner = Instance.new("UICorner")
Corner.CornerRadius = UDim.new(0, 12)
Corner.Parent = Main

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 45)
Title.Text = "PRACTICAL BASKETBALL"
Title.TextColor3 = Color3.new(1,1,1)
Title.BackgroundTransparency = 1
Title.TextSize = 18
Title.Parent = Main

local function CreateButton(name, y, callback)
    local Button = Instance.new("TextButton")
    Button.Size = UDim2.new(0.85, 0, 0, 38)
    Button.Position = UDim2.new(0.075, 0, 0, y)
    Button.BackgroundColor3 = Color3.fromRGB(45,45,60)
    Button.TextColor3 = Color3.new(1,1,1)
    Button.Text = name .. ": OFF"
    Button.Parent = Main

    local enabled = false

    Button.MouseButton1Click:Connect(function()
        enabled = not enabled
        Button.Text = name .. ": " .. (enabled and "ON" or "OFF")
        callback(enabled)
    end)

    return Button
end

-- Feature states
local Settings = {
    AutoGreen = false,
    AutoGuard = false,
    DribbleMacros = false,
    TrackingRange = 5,
    Accuracy = 10
}

CreateButton("Auto Green", 65, function(state)
    Settings.AutoGreen = state
end)

CreateButton("Auto Guard", 115, function(state)
    Settings.AutoGuard = state
end)

CreateButton("Dribble Macros", 165, function(state)
    Settings.DribbleMacros = state
end)

-- Dribble macro framework
local Macros = {
    HasoSpin = {},
    SpinMove = {},
    BackwardSpin = {},
    SpaceCreator = {}
}

local function RunMacro(name)
    if not Settings.DribbleMacros then return end

    local macro = Macros[name]
    if macro then
        print("Macro selected:", name)
        -- Add your own authorized test-game inputs here.
    end
end

-- Keyboard shortcuts
UIS.InputBegan:Connect(function(input, processed)
    if processed then return end

    if input.KeyCode == Enum.KeyCode.Z then
        RunMacro("HasoSpin")
    elseif input.KeyCode == Enum.KeyCode.X then
        RunMacro("SpinMove")
    elseif input.KeyCode == Enum.KeyCode.C then
        RunMacro("BackwardSpin")
    elseif input.KeyCode == Enum.KeyCode.V then
        RunMacro("SpaceCreator")
    end
end)

print("PB Script Hub loaded!")
