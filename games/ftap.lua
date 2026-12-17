local ScriptUrl = "https://raw.githubusercontent.com/undeited/Eternium/refs/heads/main/games/ftap/main.lua"

local FetchSuccess, ScriptSource = pcall(function()
    return game:HttpGet(ScriptUrl)
end)

if not FetchSuccess then
    error("Eternium could not download Fling Things and People: " .. tostring(ScriptSource), 0)
end

if type(ScriptSource) ~= "string" or ScriptSource == "" then
    error("Eternium received an empty Fling Things and People script.", 0)
end

local CompileSuccess, ExecuteScript, CompileError = pcall(loadstring, ScriptSource, "@Eternium/FlingThingsAndPeople")

if not CompileSuccess then
    error("Eternium could not compile Fling Things and People: " .. tostring(ExecuteScript), 0)
end

if type(ExecuteScript) ~= "function" then
    error("Eternium could not compile Fling Things and People: " .. tostring(CompileError), 0)
end

local ExecuteSuccess, ExecutionResult, ExecutionError = pcall(ExecuteScript)

if not ExecuteSuccess then
    error("Eternium could not start Fling Things and People: " .. tostring(ExecutionResult), 0)
end

if ExecutionResult == nil and ExecutionError ~= nil then
    error("Fling Things and People could not initialize: " .. tostring(ExecutionError), 0)
end

return ExecutionResult
