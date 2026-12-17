local EterniumWindow = EterniumUI:CreateWindow({
    Name = "Eternium",
    SearchEnabled = false,
    SubTitle = "by Coolio",
    Size = UDim2.fromOffset(640, 560),
    MinimizeKey = Enum.KeyCode.RightShift,
    ConfigId = "Eternium",
    AutoLoad = true,
    NotifyPosition = "BottomRight",
    LoadingTitle = "Eternium",
    LoadingSubtitle = "Loading...",
    LoadingDuration = 1.2,
})

local MainTab = EterniumWindow:AddTab({ Title = "Main", Icon = "house" })
local CombatTab = EterniumWindow:AddTab({ Title = "Combat", Icon = "crosshair" })
local VisualsTab = EterniumWindow:AddTab({ Title = "Visuals", Icon = "palette" })
local ESPTab = EterniumWindow:AddTab({ Title = "ESP", Icon = "eye" })
local FarmTab = EterniumWindow:AddTab({ Title = "Farm", Icon = "trending-up" })
local MovementTab = EterniumWindow:AddTab({ Title = "Movement", Icon = "zap" })
local TeleportTab = EterniumWindow:AddTab({ Title = "Teleport", Icon = "navigation" })
local PlayersTab = EterniumWindow:AddTab({ Title = "Players", Icon = "users" })
EterniumWindow._EterniumTrollTab = EterniumWindow:AddTab({ Title = "Troll", Icon = "zap" })
EterniumWindow._EterniumMiscTab = EterniumWindow:AddTab({ Title = "Misc", Icon = "sliders" })
local ServerTab = EterniumWindow:AddTab({ Title = "Server", Icon = "globe" })
local EmotesTab = EterniumWindow:AddTab({ Title = "Emotes", Icon = "star" })

