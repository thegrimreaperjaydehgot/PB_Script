
-- PRACTICAL BASKETBALL HUB
-- UI framework

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")

local Player = Players.LocalPlayer

local GUI = Instance.new("ScreenGui")
GUI.Name = "PBScriptHub"
GUI.ResetOnSpawn = false

local success, hui = pcall(function()
    return gethui()
end)

GUI.Parent = success and hui or game:GetService("CoreGui")

local Purple = Color3.fromRGB(145, 75, 190)
local Background = Color3.fromRGB(18, 18, 21)
local Panel = Color3.fromRGB(29, 29, 34)
local TextColor = Color3.fromRGB(235, 235, 240)
local Muted = Color3.fromRGB(145, 145, 155)

local Settings = {
    MenuKey = Enum.KeyCode.RightShift,
    Visible = true,
    Unloaded = false,
    Macros = {
        {Move = "Spin", Key = Enum.KeyCode.Three},
        {Move = "Double Crossover", Key = Enum.KeyCode.Four},
        {Move = "Haso Spin", Key = Enum.KeyCode.Five},
        {Move = "Backward Spin", Key = Enum.KeyCode.Six}
    }
}

local function Create(class, props, parent)
    local obj = Instance.new(class)
    for k, v in pairs(props) do
        obj[k] = v
    end
    obj.Parent = parent
    return obj
end

local Main = Create("Frame", {
    Size = UDim2.fromOffset(720, 490),
    Position = UDim2.new(0.5, -360, 0.5, -245),
    BackgroundColor3 = Background,
    BorderSizePixel = 0
}, GUI)

Create("UICorner", {CornerRadius = UDim.new(0, 8)}, Main)

-- Title bar / dragging

local Top = Create("Frame", {
    Size = UDim2.new(1, 0, 0, 38),
    BackgroundColor3 = Panel,
    BorderSizePixel = 0
}, Main)

local Title = Create("TextLabel", {
    Size = UDim2.new(1, -20, 1, 0),
    Position = UDim2.fromOffset(12, 0),
    Text = "⚡  PRACTICAL BASKETBALL",
    TextColor3 = TextColor,
    BackgroundTransparency = 1,
    TextXAlignment = Enum.TextXAlignment.Left,
    Font = Enum.Font.Code,
    TextSize = 15
}, Top)

local dragging, dragStart, startPos

Top.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = Main.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = input.Position - dragStart
        Main.Position = UDim2.new(
            startPos.X.Scale,
            startPos.X.Offset + delta.X,
            startPos.Y.Scale,
            startPos.Y.Offset + delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

-- Sidebar

local Sidebar = Create("Frame", {
    Position = UDim2.fromOffset(0, 38),
    Size = UDim2.new(0, 210, 1, -38),
    BackgroundColor3 = Color3.fromRGB(23, 23, 27),
    BorderSizePixel = 0
}, Main)

local Content = Create("ScrollingFrame", {
    Position = UDim2.fromOffset(220, 48),
    Size = UDim2.new(1, -230, 1, -58),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ScrollBarThickness = 3,
    CanvasSize = UDim2.fromOffset(0, 900)
}, Main)

local Layout = Create("UIListLayout", {
    Padding = UDim.new(0, 9),
    SortOrder = Enum.SortOrder.LayoutOrder
}, Content)

local function ClearContent()
    for _, child in ipairs(Content:GetChildren()) do
        if child:IsA("GuiObject") and child ~= Layout then
            child:Destroy()
        end
    end
end

local function Section(name)
    local frame = Create("Frame", {
        Size = UDim2.new(1, -10, 0, 32),
        BackgroundColor3 = Panel,
        BorderSizePixel = 0
    }, Content)

    Create("UICorner", {CornerRadius = UDim.new(0, 5)}, frame)

    Create("TextLabel", {
        Size = UDim2.new(1, -12, 1, 0),
        Position = UDim2.fromOffset(10, 0),
        Text = "◉  " .. name,
        TextColor3 = Purple,
        BackgroundTransparency = 1,
        TextXAlignment = Enum.TextXAlignment.Left,
        Font = Enum.Font.Code,
        TextSize = 14
    }, frame)

    return frame
end

local function Toggle(name, default)
    local row = Create("Frame", {
        Size = UDim2.new(1, -10, 0, 34),
        BackgroundColor3 = Panel,
        BorderSizePixel = 0
    }, Content)

    local label = Create("TextLabel", {
        Size = UDim2.new(1, -65, 1, 0),
        Position = UDim2.fromOffset(10, 0),
        Text = name,
        TextColor3 = TextColor,
        BackgroundTransparency = 1,
        TextXAlignment = Enum.TextXAlignment.Left,
        Font = Enum.Font.Code,
        TextSize = 12
    }, row)

    local button = Create("TextButton", {
        Size = UDim2.fromOffset(34, 20),
        Position = UDim2.new(1, -45, 0.5, -10),
        BackgroundColor3 = default and Purple or Color3.fromRGB(65,65,70),
        Text = "",
        AutoButtonColor = false
    }, row)

    Create("UICorner", {CornerRadius = UDim.new(1, 0)}, button)

    local enabled = default or false

    button.MouseButton1Click:Connect(function()
        enabled = not enabled
        button.BackgroundColor3 = enabled and Purple
            or Color3.fromRGB(65,65,70)
    end)

    return button
end

local function Dropdown(name, options, initial, callback)
    local row = Create("Frame", {
        Size = UDim2.new(1, -10, 0, 57),
        BackgroundColor3 = Panel,
        BorderSizePixel = 0,
        ClipsDescendants = false,
        ZIndex = 2
    }, Content)

    Create("TextLabel", {
        Size = UDim2.new(1, -10, 0, 22),
        Position = UDim2.fromOffset(8, 0),
        Text = name,
        TextColor3 = TextColor,
        BackgroundTransparency = 1,
        TextXAlignment = Enum.TextXAlignment.Left,
        Font = Enum.Font.Code,
        TextSize = 12,
        ZIndex = 2
    }, row)

    local selected = initial

    local button = Create("TextButton", {
        Position = UDim2.fromOffset(8, 25),
        Size = UDim2.new(1, -16, 0, 27),
        BackgroundColor3 = Color3.fromRGB(39,39,44),
        Text = selected .. "  ⌄",
        TextColor3 = TextColor,
        Font = Enum.Font.Code,
        TextSize = 12,
        ZIndex = 3
    }, row)

    local menu = Create("Frame", {
        Position = UDim2.new(0, 8, 1, 2),
        Size = UDim2.new(1, -16, 0, #options * 27),
        BackgroundColor3 = Color3.fromRGB(38,38,44),
        Visible = false,
        ZIndex = 10
    }, row)

    local list = Create("UIListLayout", {
        SortOrder = Enum.SortOrder.LayoutOrder
    }, menu)

    for _, option in ipairs(options) do
        local item = Create("TextButton", {
            Size = UDim2.new(1, 0, 0, 27),
            BackgroundColor3 = Color3.fromRGB(38,38,44),
            Text = option,
            TextColor3 = TextColor,
            Font = Enum.Font.Code,
            TextSize = 12,
            ZIndex = 11
        }, menu)

        item.MouseButton1Click:Connect(function()
            selected = option
            button.Text = selected .. "  ⌄"
            menu.Visible = false
            if callback then callback(selected) end
        end)
    end

    button.MouseButton1Click:Connect(function()
        menu.Visible = not menu.Visible
    end)

    return button
end

local waitingForKey
local keyButtons = {}

local function Keybind(name, current, callback)
    local row = Create("Frame", {
        Size = UDim2.new(1, -10, 0, 36),
        BackgroundColor3 = Panel,
        BorderSizePixel = 0
    }, Content)

    Create("TextLabel", {
        Size = UDim2.new(1, -105, 1, 0),
        Position = UDim2.fromOffset(10, 0),
        Text = name,
        TextColor3 = TextColor,
        BackgroundTransparency = 1,
        TextXAlignment = Enum.TextXAlignment.Left,
        Font = Enum.Font.Code,
        TextSize = 12
    }, row)

    local button = Create("TextButton", {
        Size = UDim2.fromOffset(90, 26),
        Position = UDim2.new(1, -98, 0.5, -13),
        BackgroundColor3 = Color3.fromRGB(43,43,49),
        Text = current.Name,
        TextColor3 = TextColor,
        Font = Enum.Font.Code,
        TextSize = 11
    }, row)

    button.MouseButton1Click:Connect(function()
        waitingForKey = {
            Button = button,
            Callback = callback
        }
        button.Text = "Press key..."
    end)

    return button
end

-- Tabs

local Tabs = {
    "⚡  Offense Features",
    "◈  Defense Features",
    "☷  Miscellaneous",
    "⚙  UI Settings"
}

local function AddTab(name, y, callback)
    local button = Create("TextButton", {
        Size = UDim2.new(1, -10, 0, 42),
        Position = UDim2.fromOffset(5, y),
        BackgroundTransparency = 1,
        Text = name,
        TextColor3 = Muted,
        TextXAlignment = Enum.TextXAlignment.Left,
        Font = Enum.Font.Code,
        TextSize = 13
    }, Sidebar)

    button.MouseButton1Click:Connect(callback)
end

local function ShowOffense()
    ClearContent()

    Section("Shooting")
    Toggle("Auto Time", false)
    Toggle("Shot Glide", false)
    Toggle("Layup Glide", false)
    Toggle("Anti Contest", false)
    Toggle("Invisible Anti Contest", false)
    Toggle("Auto Shoot", false)
    Toggle("Show Range", false)

    Section("Dribbling")
    Toggle("No Dribble Delay", false)
    Toggle("Dribble Glide", false)
    Toggle("Anti Steal", false)

    local moves = {
        "None", "Spin", "Haso Spin", "Backward Spin",
        "Double Crossover", "Crossover", "Behind The Back",
        "Stepback", "Space Creator", "Between The Legs"
    }

    for i = 1, 4 do
        Section("Dribble Macro " .. i)

        Dropdown("Select Move", moves,
            Settings.Macros[i].Move, function(value)
                Settings.Macros[i].Move = value
            end)

        Keybind("Macro " .. i .. " Keybind",
            Settings.Macros[i].Key, function(key)
                Settings.Macros[i].Key = key
            end)
    end

    Section("Physics")
    Toggle("Speed", false)
    Toggle("Acceleration", false)
end

local function ShowDefense()
    ClearContent()

    Section("Auto Guard")
    Toggle("Auto Guard", false)
    Dropdown("Auto Guard Type",
        {"Normal", "Smooth", "Predictive"}, "Normal")

    Section("Auto Steal")
    Toggle("Auto Steal", false)
    Toggle("Auto Steal Range", false)

    Section("Blocking")
    Toggle("Auto Block", false)

    Section("Anti Features")
    Toggle("Anti Reach Slowdown", false)
    Toggle("Anti Block Freeze", false)
    Toggle("Anti Pickup Freeze", false)
    Toggle("Anti Pass Freeze", false)
    Toggle("Anti Catch Freeze", false)
    Toggle("Anti Collision", false)
end

local function ShowMisc()
    ClearContent()

    Section("Menu Controls")

    Keybind("Toggle Menu Key",
        Settings.MenuKey, function(key)
            Settings.MenuKey = key
        end)

    Section("Script")

    local unload = Create("TextButton", {
        Size = UDim2.new(1, -10, 0, 38),
        BackgroundColor3 = Color3.fromRGB(130, 45, 45),
        Text = "UNLOAD SCRIPT",
        TextColor3 = TextColor,
        Font = Enum.Font.Code,
        TextSize = 13
    }, Content)

    unload.MouseButton1Click:Connect(function()
        Settings.Unloaded = true
        GUI:Destroy()
    end)
end

local function ShowUISettings()
    ClearContent()

    Section("UI Settings")
    Toggle("Show UI", true)
    Toggle("Compact Mode", false)

    Keybind("Menu Toggle Key",
        Settings.MenuKey, function(key)
            Settings.MenuKey = key
        end)
end

AddTab(Tabs[1], 8, ShowOffense)
AddTab(Tabs[2], 53, ShowDefense)
AddTab(Tabs[3], 98, ShowMisc)
AddTab(Tabs[4], 143, ShowUISettings)

ShowOffense()

-- Keybind handling

UIS.InputBegan:Connect(function(input, processed)
    if Settings.Unloaded then return end

    if waitingForKey and input.UserInputType == Enum.UserInputType.Keyboard then
        local capture = waitingForKey
        waitingForKey = nil

        capture.Button.Text = input.KeyCode.Name
        capture.Callback(input.KeyCode)
        return
    end

    if input.UserInputType == Enum.UserInputType.Keyboard then
        if input.KeyCode == Settings.MenuKey then
            Settings.Visible = not Settings.Visible
            Main.Visible = Settings.Visible
        end

        for i, macro in ipairs(Settings.Macros) do
            if input.KeyCode == macro.Key then
                print("Macro slot " .. i .. ": " .. macro.Move)
            end
        end
    end
end)

print("PB Script Hub loaded!")
