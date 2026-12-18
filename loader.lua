local GameScripts = {
    [142823291] = {
        Name = "Murder Mystery 2",
        Url = "https://raw.githubusercontent.com/undeited/eternium/refs/heads/main/games/mm2.lua?v=1.2.2",
    },
    [6961824067] = {
        Name = "Fling Things and People",
        Url = "https://raw.githubusercontent.com/undeited/eternium/refs/heads/main/games/ftap.lua?v=1.2.2",
    },
    [12645083079] = {
        Name = "Giant Simulator: REBORN",
        Url = "https://raw.githubusercontent.com/undeited/eternium/refs/heads/main/games/runtime.lua?v=1.2.2",
    },
    [3623096087] = {
        Name = "Muscle Legends",
        Url = "https://raw.githubusercontent.com/undeited/eternium/refs/heads/main/games/runtime.lua?v=1.2.2",
    },
    [107778070777162] = {
        Name = "Steal an Egg",
        Url = "https://raw.githubusercontent.com/undeited/eternium/refs/heads/main/games/runtime.lua?v=1.2.2",
    },
}

local function Report(Message)
    local Text = "[Eternium] " .. tostring(Message)
    pcall(function()
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = "Eternium",
            Text = Text:sub(1, 450),
            Duration = 8,
        })
    end)
end

local function IsNotFoundResponse(Source)
    if type(Source) ~= "string" then
        return false
    end
    local FirstLine = (Source:match("^[^\r\n]*") or Source):lower():gsub("^%s+", "")
    return FirstLine:find("404: not found", 1, true) ~= nil
        or FirstLine == "not found"
        or FirstLine:match('^%{"message"%s*:%s*"not found"') ~= nil
end

local VERSION_URL = "https://raw.githubusercontent.com/undeited/eternium/refs/heads/main/version.txt?v=1.2.2"
local FALLBACK_VERSION = "1.2.2"

local function NormalizeVersion(Source)
    if type(Source) ~= "string" then
        return nil
    end
    local Version = Source:gsub("^\239\187\191", ""):match("^%s*(.-)%s*$")
    Version = Version:gsub("^[vV]", "")
    if Version == "" or not Version:match("^%d+%.%d+%.%d+[%w%.%+%-]*$") then
        return nil
    end
    return Version
end

local CurrentPlaceId = game.PlaceId
local SelectedGame = GameScripts[CurrentPlaceId]
if not SelectedGame then
    Report("Unsupported PlaceId: " .. tostring(CurrentPlaceId) .. ". Join a supported Eternium game before executing.")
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
local VersionFetchSuccess, VersionSource = pcall(function()
    return game:HttpGet(VERSION_URL)
end)
local CurrentVersion = VersionFetchSuccess and NormalizeVersion(VersionSource) or nil
if not CurrentVersion or IsNotFoundResponse(VersionSource) then
    CurrentVersion = FALLBACK_VERSION
    Report("Could not read version.txt. Using fallback version " .. CurrentVersion .. ".")
end
ExecutionEnvironment.__ETERNIUM_VERSION = CurrentVersion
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
    elseif type(UI.Unload) == "function" then
        pcall(UI.Unload, UI)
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
    Report("The active session was stopped.")
    return
end

local State = {
    Active = true,
    ExecuteFinished = false,
    StopRequested = false,
    Cleaning = false,
    Cleaned = false,
    UI = nil,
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
    State.Cleaning = false
    ClearState(State)
end

local function AbortLoad(Message)
    State.ExecuteFinished = true
    if Message then
        Report(Message)
    end
    State.Cleanup()
end

local ScriptUrl = SelectedGame.Url
local FetchSuccess, ScriptSource = pcall(function()
    return game:HttpGet(ScriptUrl)
end)
if not FetchSuccess then
    AbortLoad("Could not download " .. SelectedGame.Name .. " loader: " .. tostring(ScriptSource))
    return
end
if type(ScriptSource) ~= "string" or ScriptSource == "" then
    AbortLoad("GitHub returned an empty " .. SelectedGame.Name .. " loader.")
    return
end
if IsNotFoundResponse(ScriptSource) then
    AbortLoad("GitHub returned 404 for " .. ScriptUrl .. ". Check the filename and letter case in the repository.")
    return
end

local CompileSuccess, ExecuteScript, CompileError = pcall(loadstring, ScriptSource, "@Eternium/" .. SelectedGame.Name)
if not CompileSuccess then
    AbortLoad("Could not compile the " .. SelectedGame.Name .. " loader: " .. tostring(ExecuteScript))
    return
end
if type(ExecuteScript) ~= "function" then
    AbortLoad("Could not compile the " .. SelectedGame.Name .. " loader: " .. tostring(CompileError))
    return
end

local ExecuteSuccess, ExecutionResult = pcall(ExecuteScript)
State.ExecuteFinished = true
State.UI = ExecutionEnvironment.EterniumUI or ExecutionEnvironment.EazyUI or ExecutionEnvironment.Library
if not ExecuteSuccess then
    AbortLoad(SelectedGame.Name .. " failed to start: " .. tostring(ExecutionResult))
    return
end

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

if not State.UI then
    AbortLoad(SelectedGame.Name .. " returned without registering EterniumUI. Check the UI module and game loader.")
    return
end
if State.StopRequested then
    State.Cleanup()
end
