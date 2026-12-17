local GameScripts = {
    [142823291] = {
        Name = "Murder Mystery 2",
        Url = "https://raw.githubusercontent.com/undeited/Eternium/refs/heads/main/games/mm2.lua",
    },
    [6961824067] = {
        Name = "Fling Things and People",
        Url = "https://raw.githubusercontent.com/undeited/Eternium/refs/heads/main/games/ftap.lua",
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

local function AbortLoad()
    State.ExecuteFinished = true
    State.UI = nil
    State.Cleanup()
end

local ScriptUrl = SelectedGame.Url
if type(ScriptUrl) ~= "string" or ScriptUrl == "" or ScriptUrl:find("PASTE_", 1, true) then
    AbortLoad()
    return
end

local FetchSuccess, ScriptSource = pcall(function()
    return game:HttpGet(ScriptUrl)
end)

if not FetchSuccess or type(ScriptSource) ~= "string" or ScriptSource == "" then
    AbortLoad()
    return
end

local CompileSuccess, ExecuteScript = pcall(loadstring, ScriptSource)
if not CompileSuccess or type(ExecuteScript) ~= "function" then
    AbortLoad()
    return
end

local ExecuteSuccess, ExecutionResult = pcall(ExecuteScript)
State.ExecuteFinished = true
State.UI = ExecutionEnvironment.EterniumUI or ExecutionEnvironment.EazyUI or ExecutionEnvironment.Library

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
    State.Cleanup()
end
