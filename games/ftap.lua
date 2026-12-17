local ModuleBaseUrl = "https://raw.githubusercontent.com/undeited/eternium/refs/heads/main/"
local ModulePaths = {
    { Name = "EterniumUI", Path = "libraries/ui.lua" },
    { Name = "Library", Path = "games/ftap/adapter.lua" },
    { Name = "ThemeManager", Path = "games/ftap/theme.lua" },
    { Name = "SaveManager", Path = "games/ftap/saves.lua" },
    { Name = "Bootstrap", Path = "games/ftap/bootstrap.lua" },
}
local MainPartPaths = {
    "games/ftap/scripts/core.lua",
    "games/ftap/scripts/movement.lua",
    "games/ftap/scripts/physics.lua",
    "games/ftap/scripts/blobman.lua",
    "games/ftap/scripts/gameplay.lua",
    "games/ftap/scripts/combat.lua",
    "games/ftap/scripts/visuals.lua",
}
local ModuleSources = {}

local function DownloadSource(Path, Name)
    local FetchSuccess, Source = pcall(function()
        return game:HttpGet(ModuleBaseUrl .. Path)
    end)

    if not FetchSuccess then
        error("Eternium could not download FTAP module " .. Name .. ": " .. tostring(Source), 0)
    end

    if type(Source) ~= "string" or Source == "" then
        error("Eternium received an empty FTAP module: " .. Name, 0)
    end

    return Source
end

for _, Module in ipairs(ModulePaths) do
    ModuleSources[Module.Name] = DownloadSource(Module.Path, Module.Name)
end

local MainParts = {}
for Index, ModulePath in ipairs(MainPartPaths) do
    MainParts[Index] = DownloadSource(ModulePath, "Main Part " .. tostring(Index))
end
ModuleSources.Main = table.concat(MainParts, "\n")

local CompileSuccess, ExecuteBootstrap, CompileError = pcall(loadstring, ModuleSources.Bootstrap, "@eternium/ftap/bootstrap")

if not CompileSuccess then
    error("Eternium could not compile FTAP: " .. tostring(ExecuteBootstrap), 0)
end

if type(ExecuteBootstrap) ~= "function" then
    error("Eternium could not compile FTAP: " .. tostring(CompileError), 0)
end

local ExecuteSuccess, ExecutionResult, ExecutionError = pcall(ExecuteBootstrap, ModuleSources)

if not ExecuteSuccess then
    error("Eternium could not start FTAP: " .. tostring(ExecutionResult), 0)
end

if ExecutionResult == nil and ExecutionError ~= nil then
    error("FTAP could not initialize: " .. tostring(ExecutionError), 0)
end

return ExecutionResult
