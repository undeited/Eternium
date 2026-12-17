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
    Background.BackgroundColor3 = Color3.fromRGB(7, 10, 17)
    Background.BackgroundTransparency = 1
    Background.BorderSizePixel = 0
    Background.Parent = ScreenGui

    local BackgroundGradient = Instance.new("UIGradient")
    BackgroundGradient.Rotation = 28
    BackgroundGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(9, 15, 27)),
        ColorSequenceKeypoint.new(0.52, Color3.fromRGB(11, 14, 24)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(6, 9, 15)),
    })
    BackgroundGradient.Parent = Background

    local AmbientGlow = Instance.new("Frame")
    AmbientGlow.Name = "AmbientGlow"
    AmbientGlow.AnchorPoint = Vector2.new(0.5, 0.5)
    AmbientGlow.Position = UDim2.fromScale(0.5, 0.49)
    AmbientGlow.Size = UDim2.new(0.9, 0, 0.76, 0)
    AmbientGlow.BackgroundColor3 = Color3.fromRGB(52, 75, 130)
    AmbientGlow.BackgroundTransparency = 0.94
    AmbientGlow.BorderSizePixel = 0
    AmbientGlow.Parent = Background

    local AmbientCorner = Instance.new("UICorner")
    AmbientCorner.CornerRadius = UDim.new(1, 0)
    AmbientCorner.Parent = AmbientGlow

    local AmbientGradient = Instance.new("UIGradient")
    AmbientGradient.Rotation = 90
    AmbientGradient.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.2),
        NumberSequenceKeypoint.new(0.5, 0.72),
        NumberSequenceKeypoint.new(1, 1),
    })
    AmbientGradient.Parent = AmbientGlow

    local AmbientPulse = TweenService:Create(
        AmbientGlow,
        TweenInfo.new(3.2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true),
        { BackgroundTransparency = 0.91 }
    )
    AmbientPulse:Play()

    local Center = Instance.new("Frame")
    Center.Name = "LoadingCard"
    Center.AnchorPoint = Vector2.new(0.5, 0.5)
    Center.Position = UDim2.fromScale(0.5, 0.51)
    Center.Size = UDim2.new(0.9, 0, 0, 286)
    Center.BackgroundColor3 = Color3.fromRGB(13, 19, 31)
    Center.BackgroundTransparency = 1
    Center.BorderSizePixel = 0
    Center.Parent = Background

    local SizeConstraint = Instance.new("UISizeConstraint")
    SizeConstraint.MaxSize = Vector2.new(560, 286)
    SizeConstraint.MinSize = Vector2.new(280, 286)
    SizeConstraint.Parent = Center

    local CardCorner = Instance.new("UICorner")
    CardCorner.CornerRadius = UDim.new(0, 16)
    CardCorner.Parent = Center

    local CardStroke = Instance.new("UIStroke")
    CardStroke.Color = Color3.fromRGB(54, 68, 91)
    CardStroke.Transparency = 1
    CardStroke.Thickness = 1
    CardStroke.Parent = Center

    local CardGradient = Instance.new("UIGradient")
    CardGradient.Rotation = 90
    CardGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(17, 25, 40)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(11, 16, 27)),
    })
    CardGradient.Parent = Center

    local BrandMark = Instance.new("Frame")
    BrandMark.Name = "BrandMark"
    BrandMark.Position = UDim2.fromOffset(25, 22)
    BrandMark.Size = UDim2.fromOffset(38, 38)
    BrandMark.BackgroundColor3 = Color3.fromRGB(28, 43, 68)
    BrandMark.BackgroundTransparency = 1
    BrandMark.BorderSizePixel = 0
    BrandMark.Parent = Center

    local BrandMarkCorner = Instance.new("UICorner")
    BrandMarkCorner.CornerRadius = UDim.new(0, 10)
    BrandMarkCorner.Parent = BrandMark

    local BrandMarkStroke = Instance.new("UIStroke")
    BrandMarkStroke.Color = Color3.fromRGB(96, 126, 177)
    BrandMarkStroke.Transparency = 1
    BrandMarkStroke.Thickness = 1
    BrandMarkStroke.Parent = BrandMark

    local BrandMarkText = Instance.new("TextLabel")
    BrandMarkText.Name = "Initial"
    BrandMarkText.BackgroundTransparency = 1
    BrandMarkText.Size = UDim2.fromScale(1, 1)
    BrandMarkText.Font = Enum.Font.GothamBold
    BrandMarkText.Text = "E"
    BrandMarkText.TextColor3 = Color3.fromRGB(221, 232, 255)
    BrandMarkText.TextSize = 20
    BrandMarkText.Parent = BrandMark

    local Brand = Instance.new("TextLabel")
    Brand.Name = "Brand"
    Brand.BackgroundTransparency = 1
    Brand.Position = UDim2.fromOffset(76, 22)
    Brand.Size = UDim2.new(0, 220, 0, 23)
    Brand.Font = Enum.Font.GothamBold
    Brand.Text = "ETERNIUM"
    Brand.TextColor3 = Color3.fromRGB(241, 245, 252)
    Brand.TextSize = 16
    Brand.TextXAlignment = Enum.TextXAlignment.Left
    Brand.TextTransparency = 1
    Brand.Parent = Center

    local BrandSubtitle = Instance.new("TextLabel")
    BrandSubtitle.Name = "BrandSubtitle"
    BrandSubtitle.BackgroundTransparency = 1
    BrandSubtitle.Position = UDim2.fromOffset(77, 44)
    BrandSubtitle.Size = UDim2.new(0, 220, 0, 15)
    BrandSubtitle.Font = Enum.Font.GothamMedium
    BrandSubtitle.Text = "GAME CLIENT"
    BrandSubtitle.TextColor3 = Color3.fromRGB(124, 143, 171)
    BrandSubtitle.TextSize = 9
    BrandSubtitle.TextXAlignment = Enum.TextXAlignment.Left
    BrandSubtitle.TextTransparency = 1
    BrandSubtitle.Parent = Center

    local HeaderBadge = Instance.new("TextLabel")
    HeaderBadge.Name = "HeaderBadge"
    HeaderBadge.AnchorPoint = Vector2.new(1, 0)
    HeaderBadge.Position = UDim2.new(1, -25, 0, 29)
    HeaderBadge.Size = UDim2.fromOffset(94, 24)
    HeaderBadge.BackgroundColor3 = Color3.fromRGB(24, 34, 51)
    HeaderBadge.BackgroundTransparency = 1
    HeaderBadge.BorderSizePixel = 0
    HeaderBadge.Font = Enum.Font.GothamMedium
    HeaderBadge.Text = "INITIALIZER"
    HeaderBadge.TextColor3 = Color3.fromRGB(154, 174, 204)
    HeaderBadge.TextSize = 9
    HeaderBadge.TextTransparency = 1
    HeaderBadge.Parent = Center

    local BadgeCorner = Instance.new("UICorner")
    BadgeCorner.CornerRadius = UDim.new(1, 0)
    BadgeCorner.Parent = HeaderBadge

    local BadgeStroke = Instance.new("UIStroke")
    BadgeStroke.Color = Color3.fromRGB(70, 88, 117)
    BadgeStroke.Transparency = 1
    BadgeStroke.Thickness = 1
    BadgeStroke.Parent = HeaderBadge

    local Divider = Instance.new("Frame")
    Divider.Name = "HeaderDivider"
    Divider.Position = UDim2.new(0, 25, 0, 78)
    Divider.Size = UDim2.new(1, -50, 0, 1)
    Divider.BackgroundColor3 = Color3.fromRGB(54, 67, 88)
    Divider.BackgroundTransparency = 1
    Divider.BorderSizePixel = 0
    Divider.Parent = Center

    local Eyebrow = Instance.new("TextLabel")
    Eyebrow.Name = "Eyebrow"
    Eyebrow.BackgroundTransparency = 1
    Eyebrow.Position = UDim2.fromOffset(26, 101)
    Eyebrow.Size = UDim2.new(1, -52, 0, 14)
    Eyebrow.Font = Enum.Font.GothamMedium
    Eyebrow.Text = "NOW LOADING"
    Eyebrow.TextColor3 = Color3.fromRGB(119, 151, 196)
    Eyebrow.TextSize = 9
    Eyebrow.TextXAlignment = Enum.TextXAlignment.Left
    Eyebrow.TextTransparency = 1
    Eyebrow.Parent = Center

    local GameLabel = Instance.new("TextLabel")
    GameLabel.Name = "GameName"
    GameLabel.BackgroundTransparency = 1
    GameLabel.Position = UDim2.fromOffset(25, 119)
    GameLabel.Size = UDim2.new(1, -50, 0, 30)
    GameLabel.Font = Enum.Font.GothamSemibold
    GameLabel.Text = GameName or "Supported Game"
    GameLabel.TextColor3 = Color3.fromRGB(231, 237, 247)
    GameLabel.TextSize = 21
    GameLabel.TextXAlignment = Enum.TextXAlignment.Left
    GameLabel.TextTruncate = Enum.TextTruncate.AtEnd
    GameLabel.TextTransparency = 1
    GameLabel.Parent = Center

    local Description = Instance.new("TextLabel")
    Description.Name = "Description"
    Description.BackgroundTransparency = 1
    Description.Position = UDim2.fromOffset(26, 151)
    Description.Size = UDim2.new(1, -52, 0, 18)
    Description.Font = Enum.Font.Gotham
    Description.Text = "Preparing your selected experience."
    Description.TextColor3 = Color3.fromRGB(139, 153, 176)
    Description.TextSize = 11
    Description.TextXAlignment = Enum.TextXAlignment.Left
    Description.TextTransparency = 1
    Description.Parent = Center

    local StatusDot = Instance.new("Frame")
    StatusDot.Name = "StatusIndicator"
    StatusDot.Position = UDim2.fromOffset(27, 190)
    StatusDot.Size = UDim2.fromOffset(7, 7)
    StatusDot.BackgroundColor3 = Color3.fromRGB(111, 174, 220)
    StatusDot.BackgroundTransparency = 1
    StatusDot.BorderSizePixel = 0
    StatusDot.Parent = Center

    local StatusDotCorner = Instance.new("UICorner")
    StatusDotCorner.CornerRadius = UDim.new(1, 0)
    StatusDotCorner.Parent = StatusDot

    local StatusPulse = TweenService:Create(
        StatusDot,
        TweenInfo.new(1.1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true),
        { BackgroundTransparency = 0.58 }
    )
    StatusPulse:Play()

    local Status = Instance.new("TextLabel")
    Status.Name = "Status"
    Status.BackgroundTransparency = 1
    Status.Position = UDim2.fromOffset(42, 184)
    Status.Size = UDim2.new(1, -125, 0, 19)
    Status.Font = Enum.Font.GothamMedium
    Status.Text = "CONNECTING"
    Status.TextColor3 = Color3.fromRGB(173, 188, 210)
    Status.TextSize = 10
    Status.TextXAlignment = Enum.TextXAlignment.Left
    Status.TextTransparency = 1
    Status.Parent = Center

    local Percent = Instance.new("TextLabel")
    Percent.Name = "ProgressPercent"
    Percent.AnchorPoint = Vector2.new(1, 0)
    Percent.Position = UDim2.new(1, -26, 0, 184)
    Percent.Size = UDim2.fromOffset(55, 19)
    Percent.BackgroundTransparency = 1
    Percent.Font = Enum.Font.GothamMedium
    Percent.Text = "00%"
    Percent.TextColor3 = Color3.fromRGB(151, 174, 204)
    Percent.TextSize = 10
    Percent.TextXAlignment = Enum.TextXAlignment.Right
    Percent.TextTransparency = 1
    Percent.Parent = Center

    local Track = Instance.new("Frame")
    Track.Name = "ProgressTrack"
    Track.Position = UDim2.new(0, 26, 0, 213)
    Track.Size = UDim2.new(1, -52, 0, 5)
    Track.BackgroundColor3 = Color3.fromRGB(38, 49, 67)
    Track.BackgroundTransparency = 1
    Track.BorderSizePixel = 0
    Track.ClipsDescendants = true
    Track.Parent = Center

    local TrackCorner = Instance.new("UICorner")
    TrackCorner.CornerRadius = UDim.new(1, 0)
    TrackCorner.Parent = Track

    local Fill = Instance.new("Frame")
    Fill.Name = "ProgressFill"
    Fill.Size = UDim2.fromScale(0, 1)
    Fill.BackgroundColor3 = Color3.fromRGB(112, 157, 219)
    Fill.BorderSizePixel = 0
    Fill.Parent = Track

    local FillCorner = Instance.new("UICorner")
    FillCorner.CornerRadius = UDim.new(1, 0)
    FillCorner.Parent = Fill

    local FillGradient = Instance.new("UIGradient")
    FillGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(105, 139, 205)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(105, 190, 199)),
    })
    FillGradient.Parent = Fill

    local Footer = Instance.new("TextLabel")
    Footer.Name = "Footer"
    Footer.BackgroundTransparency = 1
    Footer.Position = UDim2.new(0, 26, 0, 238)
    Footer.Size = UDim2.new(1, -52, 0, 16)
    Footer.Font = Enum.Font.GothamMedium
    Footer.Text = "AUTOMATIC INITIALIZATION"
    Footer.TextColor3 = Color3.fromRGB(104, 119, 143)
    Footer.TextSize = 9
    Footer.TextXAlignment = Enum.TextXAlignment.Left
    Footer.TextTransparency = 1
    Footer.Parent = Center

    local VersionLabel = Instance.new("TextLabel")
    VersionLabel.Name = "Version"
    VersionLabel.AnchorPoint = Vector2.new(1, 0)
    VersionLabel.Position = UDim2.new(1, -26, 0, 238)
    VersionLabel.Size = UDim2.fromOffset(100, 16)
    VersionLabel.BackgroundTransparency = 1
    VersionLabel.Font = Enum.Font.Gotham
    VersionLabel.Text = "ETERNIUM"
    VersionLabel.TextColor3 = Color3.fromRGB(82, 99, 124)
    VersionLabel.TextSize = 9
    VersionLabel.TextXAlignment = Enum.TextXAlignment.Right
    VersionLabel.TextTransparency = 1
    VersionLabel.Parent = Center

    local OpenTween = TweenInfo.new(0.48, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
    local CardStartPosition = UDim2.fromScale(0.5, 0.525)
    Center.Position = CardStartPosition

    TweenService:Create(Background, OpenTween, { BackgroundTransparency = 0 }):Play()
    TweenService:Create(Center, OpenTween, {
        Position = UDim2.fromScale(0.5, 0.5),
        BackgroundTransparency = 0.04,
    }):Play()
    TweenService:Create(CardStroke, OpenTween, { Transparency = 0.58 }):Play()
    TweenService:Create(BrandMark, OpenTween, { BackgroundTransparency = 0 }):Play()
    TweenService:Create(BrandMarkStroke, OpenTween, { Transparency = 0.56 }):Play()
    TweenService:Create(HeaderBadge, OpenTween, { BackgroundTransparency = 0.15 }):Play()
    TweenService:Create(BadgeStroke, OpenTween, { Transparency = 0.72 }):Play()
    TweenService:Create(Divider, OpenTween, { BackgroundTransparency = 0.5 }):Play()
    TweenService:Create(StatusDot, OpenTween, { BackgroundTransparency = 0 }):Play()
    TweenService:Create(Track, OpenTween, { BackgroundTransparency = 0.15 }):Play()
    TweenService:Create(Brand, OpenTween, { TextTransparency = 0 }):Play()
    TweenService:Create(BrandSubtitle, OpenTween, { TextTransparency = 0 }):Play()
    TweenService:Create(HeaderBadge, OpenTween, { TextTransparency = 0 }):Play()
    TweenService:Create(Eyebrow, OpenTween, { TextTransparency = 0 }):Play()
    TweenService:Create(GameLabel, OpenTween, { TextTransparency = 0 }):Play()
    TweenService:Create(Description, OpenTween, { TextTransparency = 0 }):Play()
    TweenService:Create(Status, OpenTween, { TextTransparency = 0 }):Play()
    TweenService:Create(Percent, OpenTween, { TextTransparency = 0 }):Play()
    TweenService:Create(Footer, OpenTween, { TextTransparency = 0 }):Play()
    TweenService:Create(VersionLabel, OpenTween, { TextTransparency = 0 }):Play()

    return {
        Gui = ScreenGui,
        Status = Status,
        Percent = Percent,
        Fill = Fill,
        Background = Background,
        Card = Center,
        Closed = false,
    }
end

local function UpdateLoadingScreen(Screen, Progress, Message)
    if not Screen or Screen.Closed or not Screen.Gui or not Screen.Gui.Parent then
        return
    end

    local TweenService = game:GetService("TweenService")
    local Target = math.clamp(Progress or 0, 0, 1)

    if Screen.Status then
        Screen.Status.Text = string.upper(Message or "LOADING")
    end

    if Screen.Percent then
        Screen.Percent.Text = string.format("%02d%%", math.floor(Target * 100 + 0.5))
    end

    if Screen.Fill then
        TweenService:Create(Screen.Fill, TweenInfo.new(0.42, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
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
    local FadeInfo = TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    local Card = Screen.Card

    for _, Object in ipairs(Gui:GetDescendants()) do
        local Properties = {}

        if Object:IsA("GuiObject") then
            Properties.BackgroundTransparency = 1
        end

        if Object:IsA("TextLabel") or Object:IsA("TextButton") or Object:IsA("TextBox") then
            Properties.TextTransparency = 1
        elseif Object:IsA("ImageLabel") or Object:IsA("ImageButton") then
            Properties.ImageTransparency = 1
        elseif Object:IsA("UIStroke") then
            Properties.Transparency = 1
        end

        if next(Properties) then
            TweenService:Create(Object, FadeInfo, Properties):Play()
        end
    end

    if Card then
        TweenService:Create(Card, FadeInfo, {
            Position = UDim2.fromScale(0.5, 0.485),
        }):Play()
    end

    task.delay(0.34, function()
        if Gui and Gui.Parent then
            Gui:Destroy()
        end
    end)
end

local LoadingScreenSuccess, LoadingScreenResult = pcall(CreateLoadingScreen, SelectedGame.Name)
if LoadingScreenSuccess then
    State.LoadingScreen = LoadingScreenResult
end

function State.Cleanup()
    if State.Cleaning or State.Cleaned then
        return
    end

    State.Cleaning = true
    State.Active = false

    local Callbacks = State.CleanupCallbacks
    State.CleanupCallbacks = {}

    for Index = #Callbacks, 1, -1 do
        local Callback = Callbacks[Index]
        if type(Callback) == "function" then
            pcall(Callback)
        end
    end

    ShutdownUI(State.UI)
    DestroyLoadingScreen(State.LoadingScreen, false)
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
