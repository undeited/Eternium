local GameScripts = {
    [142823291] = {
        Name = "Murder Mystery 2",
        Url = "https://raw.githubusercontent.com/undeited/Eternium/refs/heads/main/games/mm2.lua",
    },
}

local SelectedGame = GameScripts[game.PlaceId]
if not SelectedGame then
    return
end

local function GetExecutionEnvironment()
    if type(getgenv) == "function" then
        local Success, Environment = pcall(getgenv)
        if Success and type(Environment) == "table" then
            return Environment
        end
    end

    if type(shared) == "table" then
        return shared
    end

    return _G
end

local ExecutionEnvironment = GetExecutionEnvironment()
local StateKey = "__EterniumLoaderState"
local ExistingState = ExecutionEnvironment[StateKey]

local function ClearState(State)
    State.Active = false
    State.Cleaned = true

    if ExecutionEnvironment[StateKey] == State then
        ExecutionEnvironment[StateKey] = nil
    end
end

local function ShutdownUI(UI)
    if type(UI) ~= "table" then
        return
    end

    if type(UI._EterniumShutdown) == "function" then
        pcall(UI._EterniumShutdown)
    end

    if type(UI.Destroy) == "function" then
        pcall(UI.Destroy, UI)
    end
end

if type(ExistingState) == "table" and ExistingState.Active then
    ExistingState.StopRequested = true

    if type(ExistingState.Cleanup) == "function" then
        pcall(ExistingState.Cleanup)
    end

    return
end

local State = {
    Active = true,
    ExecuteFinished = false,
    StopRequested = false,
    Cleaning = false,
    Cleaned = false,
    UI = nil,
    LoadingScreen = nil,
    CleanupCallbacks = {},
}

ExecutionEnvironment[StateKey] = State

function State:RegisterCleanup(Callback)
    if type(Callback) ~= "function" or self.Cleaned then
        return false
    end

    table.insert(self.CleanupCallbacks, Callback)
    return true
end

local function CreateLoadingScreen(GameName)
    local Players = game:GetService("Players")
    local CoreGui = game:GetService("CoreGui")
    local TweenService = game:GetService("TweenService")
    local LocalPlayer = Players.LocalPlayer
    local ParentCandidates = {}

    if type(gethui) == "function" then
        local Success, Result = pcall(gethui)
        if Success and Result then
            table.insert(ParentCandidates, Result)
        end
    end

    table.insert(ParentCandidates, CoreGui)

    if LocalPlayer then
        local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")
        if PlayerGui then
            table.insert(ParentCandidates, PlayerGui)
        end
    end

    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "EterniumLoadingScreen"
    ScreenGui.IgnoreGuiInset = true
    ScreenGui.ResetOnSpawn = false
    ScreenGui.DisplayOrder = 1000000
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

    local ParentSuccess = false
    for _, Candidate in ipairs(ParentCandidates) do
        local Success = pcall(function()
            ScreenGui.Parent = Candidate
        end)
        if Success and ScreenGui.Parent == Candidate then
            ParentSuccess = true
            break
        end
    end

    if not ParentSuccess then
        ScreenGui:Destroy()
        return nil
    end

    local Background = Instance.new("Frame")
    Background.Name = "Background"
    Background.Size = UDim2.fromScale(1, 1)
    Background.BackgroundColor3 = Color3.fromRGB(7, 9, 16)
    Background.BorderSizePixel = 0
    Background.Parent = ScreenGui

    local BackgroundGradient = Instance.new("UIGradient")
    BackgroundGradient.Rotation = 25
    BackgroundGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(8, 11, 22)),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(14, 12, 28)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(5, 9, 17)),
    })
    BackgroundGradient.Parent = Background

    local Glow = Instance.new("Frame")
    Glow.Name = "AccentGlow"
    Glow.AnchorPoint = Vector2.new(0.5, 0.5)
    Glow.Position = UDim2.fromScale(0.5, 0.43)
    Glow.Size = UDim2.fromOffset(440, 240)
    Glow.BackgroundColor3 = Color3.fromRGB(80, 75, 210)
    Glow.BackgroundTransparency = 0.88
    Glow.BorderSizePixel = 0
    Glow.Parent = Background

    local GlowCorner = Instance.new("UICorner")
    GlowCorner.CornerRadius = UDim.new(1, 0)
    GlowCorner.Parent = Glow

    local GlowGradient = Instance.new("UIGradient")
    GlowGradient.Rotation = 90
    GlowGradient.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.2),
        NumberSequenceKeypoint.new(1, 1),
    })
    GlowGradient.Parent = Glow

    local GlowPulse = TweenService:Create(
        Glow,
        TweenInfo.new(1.8, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true),
        { BackgroundTransparency = 0.82 }
    )
    GlowPulse:Play()

    local Center = Instance.new("Frame")
    Center.Name = "Content"
    Center.AnchorPoint = Vector2.new(0.5, 0.5)
    Center.Position = UDim2.fromScale(0.5, 0.47)
    Center.Size = UDim2.new(0.9, 0, 0, 230)
    Center.BackgroundTransparency = 1
    Center.Parent = Background

    local SizeConstraint = Instance.new("UISizeConstraint")
    SizeConstraint.MaxSize = Vector2.new(520, 230)
    SizeConstraint.MinSize = Vector2.new(280, 230)
    SizeConstraint.Parent = Center

    local Brand = Instance.new("TextLabel")
    Brand.Name = "Brand"
    Brand.BackgroundTransparency = 1
    Brand.Position = UDim2.new(0, 0, 0, 12)
    Brand.Size = UDim2.new(1, 0, 0, 58)
    Brand.Font = Enum.Font.GothamBlack
    Brand.Text = "ETERN IUM"
    Brand.TextColor3 = Color3.fromRGB(245, 246, 255)
    Brand.TextSize = 38
    Brand.TextTransparency = 1
    Brand.Parent = Center

    local BrandGradient = Instance.new("UIGradient")
    BrandGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(176, 184, 255)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(133, 220, 255)),
    })
    BrandGradient.Parent = Brand

    local AccentLine = Instance.new("Frame")
    AccentLine.Name = "AccentLine"
    AccentLine.AnchorPoint = Vector2.new(0.5, 0)
    AccentLine.Position = UDim2.new(0.5, 0, 0, 78)
    AccentLine.Size = UDim2.new(0, 0, 0, 3)
    AccentLine.BackgroundColor3 = Color3.fromRGB(143, 139, 255)
    AccentLine.BorderSizePixel = 0
    AccentLine.Parent = Center

    local AccentCorner = Instance.new("UICorner")
    AccentCorner.CornerRadius = UDim.new(1, 0)
    AccentCorner.Parent = AccentLine

    local GameLabel = Instance.new("TextLabel")
    GameLabel.Name = "GameName"
    GameLabel.BackgroundTransparency = 1
    GameLabel.Position = UDim2.new(0, 0, 0, 101)
    GameLabel.Size = UDim2.new(1, 0, 0, 25)
    GameLabel.Font = Enum.Font.GothamMedium
    GameLabel.Text = string.upper(GameName or "SUPPORTED GAME")
    GameLabel.TextColor3 = Color3.fromRGB(196, 200, 220)
    GameLabel.TextSize = 13
    GameLabel.TextTransparency = 1
    GameLabel.Parent = Center

    local Status = Instance.new("TextLabel")
    Status.Name = "Status"
    Status.BackgroundTransparency = 1
    Status.Position = UDim2.new(0, 0, 0, 139)
    Status.Size = UDim2.new(1, 0, 0, 20)
    Status.Font = Enum.Font.Gotham
    Status.Text = "INITIALIZING"
    Status.TextColor3 = Color3.fromRGB(140, 147, 174)
    Status.TextSize = 11
    Status.TextTransparency = 1
    Status.Parent = Center

    local Track = Instance.new("Frame")
    Track.Name = "ProgressTrack"
    Track.AnchorPoint = Vector2.new(0.5, 0)
    Track.Position = UDim2.new(0.5, 0, 0, 171)
    Track.Size = UDim2.new(0.78, 0, 0, 4)
    Track.BackgroundColor3 = Color3.fromRGB(43, 46, 66)
    Track.BackgroundTransparency = 1
    Track.BorderSizePixel = 0
    Track.ClipsDescendants = true
    Track.Parent = Center

    local TrackCorner = Instance.new("UICorner")
    TrackCorner.CornerRadius = UDim.new(1, 0)
    TrackCorner.Parent = Track

    local Fill = Instance.new("Frame")
    Fill.Name = "ProgressFill"
    Fill.Size = UDim2.fromScale(0.025, 1)
    Fill.BackgroundColor3 = Color3.fromRGB(148, 139, 255)
    Fill.BorderSizePixel = 0
    Fill.Parent = Track

    local FillCorner = Instance.new("UICorner")
    FillCorner.CornerRadius = UDim.new(1, 0)
    FillCorner.Parent = Fill

    local FillGradient = Instance.new("UIGradient")
    FillGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(113, 111, 255)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(113, 220, 255)),
    })
    FillGradient.Parent = Fill

    local Footer = Instance.new("TextLabel")
    Footer.Name = "Footer"
    Footer.BackgroundTransparency = 1
    Footer.Position = UDim2.new(0, 0, 0, 190)
    Footer.Size = UDim2.new(1, 0, 0, 18)
    Footer.Font = Enum.Font.Gotham
    Footer.Text = "ETERN IUM  /  LOADER"
    Footer.TextColor3 = Color3.fromRGB(83, 90, 117)
    Footer.TextSize = 10
    Footer.TextTransparency = 1
    Footer.Parent = Center

    local OpenTween = TweenInfo.new(0.35, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
    TweenService:Create(Background, OpenTween, { BackgroundTransparency = 0 }):Play()
    TweenService:Create(Brand, OpenTween, { TextTransparency = 0 }):Play()
    TweenService:Create(GameLabel, OpenTween, { TextTransparency = 0 }):Play()
    TweenService:Create(Status, OpenTween, { TextTransparency = 0 }):Play()
    TweenService:Create(Footer, OpenTween, { TextTransparency = 0 }):Play()
    TweenService:Create(Track, OpenTween, { BackgroundTransparency = 0 }):Play()
    TweenService:Create(AccentLine, TweenInfo.new(0.45, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
        Size = UDim2.new(0, 78, 0, 3),
    }):Play()

    return {
        Gui = ScreenGui,
        Status = Status,
        Fill = Fill,
        Background = Background,
        Closed = false,
    }
end

local function UpdateLoadingScreen(Screen, Progress, Message)
    if not Screen or Screen.Closed or not Screen.Gui or not Screen.Gui.Parent then
        return
    end

    local TweenService = game:GetService("TweenService")
    if Screen.Status then
        Screen.Status.Text = string.upper(Message or "LOADING")
    end

    if Screen.Fill then
        local Target = math.clamp(Progress or 0, 0, 1)
        TweenService:Create(Screen.Fill, TweenInfo.new(0.35, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
            Size = UDim2.fromScale(Target, 1),
        }):Play()
    end
end

local function DestroyLoadingScreen(Screen, Animate)
    if not Screen or Screen.Closed then
        return
    end

    Screen.Closed = true
    local Gui = Screen.Gui
    if not Gui or not Gui.Parent then
        return
    end

    if not Animate then
        pcall(function() Gui:Destroy() end)
        return
    end

    local TweenService = game:GetService("TweenService")
    local Background = Screen.Background
    if Background then
        local Fade = TweenService:Create(Background, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            BackgroundTransparency = 1,
        })
        Fade:Play()
        local Connection
        Connection = Fade.Completed:Connect(function()
            if Connection then
                Connection:Disconnect()
            end
            if Gui and Gui.Parent then
                Gui:Destroy()
            end
        end)
    else
        Gui:Destroy()
    end
end

State.LoadingScreen = CreateLoadingScreen(SelectedGame.Name)
State:RegisterCleanup(function()
    DestroyLoadingScreen(State.LoadingScreen, false)
end)

State.Cleanup = function()
    if State.Cleaned or State.Cleaning then
        return
    end

    State.StopRequested = true

    if not State.ExecuteFinished then
        return
    end

    State.Cleaning = true

    for Index = #State.CleanupCallbacks, 1, -1 do
        pcall(State.CleanupCallbacks[Index])
        State.CleanupCallbacks[Index] = nil
    end

    ShutdownUI(State.UI)
    State.Cleaning = false
    ClearState(State)
end

local function AbortLoad()
    State.ExecuteFinished = true
    State.UI = nil
    UpdateLoadingScreen(State.LoadingScreen, 1, "UNABLE TO LOAD")
    task.wait(0.2)
    State.Cleanup()
end

local ScriptUrl = SelectedGame.Url
if type(ScriptUrl) ~= "string" or ScriptUrl == "" or ScriptUrl:find("PASTE_", 1, true) then
    AbortLoad()
    return
end

UpdateLoadingScreen(State.LoadingScreen, 0.2, "CONNECTING")

local FetchSuccess, ScriptSource = pcall(function()
    return game:HttpGet(ScriptUrl)
end)

if not FetchSuccess or type(ScriptSource) ~= "string" or ScriptSource == "" then
    AbortLoad()
    return
end

UpdateLoadingScreen(State.LoadingScreen, 0.62, "PREPARING")

local CompileSuccess, ExecuteScript = pcall(loadstring, ScriptSource)
if not CompileSuccess or type(ExecuteScript) ~= "function" then
    AbortLoad()
    return
end

UpdateLoadingScreen(State.LoadingScreen, 0.82, "STARTING")

local ExecuteSuccess, ExecutionResult = pcall(ExecuteScript)
State.ExecuteFinished = true
State.UI = ExecutionEnvironment.EterniumUI or ExecutionEnvironment.EazyUI

if type(ExecutionResult) == "function" then
    State:RegisterCleanup(ExecutionResult)
elseif type(ExecutionResult) == "table" then
    local ResultCleanup = ExecutionResult.Cleanup or ExecutionResult.Shutdown
    if type(ResultCleanup) == "function" then
        State:RegisterCleanup(function()
            ResultCleanup(ExecutionResult)
        end)
    end
end

if State.UI and type(State.UI._EterniumShutdown) == "function" then
    local OriginalShutdown = State.UI._EterniumShutdown

    State.UI._EterniumShutdown = function(...)
        local ShutdownSuccess, ShutdownResult = pcall(OriginalShutdown, ...)
        ClearState(State)

        if not ShutdownSuccess then
            error(ShutdownResult, 0)
        end

        return ShutdownResult
    end
end

if not ExecuteSuccess or State.StopRequested then
    UpdateLoadingScreen(State.LoadingScreen, 1, "CLOSING")
    State.Cleanup()
else
    UpdateLoadingScreen(State.LoadingScreen, 1, "READY")
    task.wait(0.35)
    DestroyLoadingScreen(State.LoadingScreen, true)
end
