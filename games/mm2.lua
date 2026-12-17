local ModuleBaseUrl = "https://raw.githubusercontent.com/undeited/eternium/refs/heads/main/"
local UIModulePath = "libraries/ui.lua"
local ModulePaths = {
    "games/mm2/core.lua",
    "games/mm2/esp.lua",
    "games/mm2/effects.lua",
    "games/mm2/world.lua",
    "games/mm2/farming.lua",
    "games/mm2/movement.lua",
    "games/mm2/layout.lua",
    "games/mm2/trolling.lua",
    "games/mm2/misc.lua",
    "games/mm2/controls.lua",
}

local function DownloadSource(Path)
    local FetchSuccess, Source = pcall(function()
        return game:HttpGet(ModuleBaseUrl .. Path)
    end)
    if not FetchSuccess then
        error("Eternium could not download " .. Path .. ": " .. tostring(Source), 0)
    end
    if type(Source) ~= "string" or Source == "" then
        error("Eternium received an empty module: " .. Path, 0)
    end
    return Source
end

local UISource = DownloadSource(UIModulePath)
local UICompileSuccess, UIChunk, UICompileError = pcall(loadstring, UISource, "@Eternium/libraries/ui.lua")
if not UICompileSuccess then
    error("Eternium could not compile its UI library: " .. tostring(UIChunk), 0)
end
if type(UIChunk) ~= "function" then
    error("Eternium could not compile its UI library: " .. tostring(UICompileError), 0)
end

local UIExecuteSuccess, EterniumUI = pcall(UIChunk)
if not UIExecuteSuccess then
    error("Eternium could not initialize its UI library: " .. tostring(EterniumUI), 0)
end
if type(EterniumUI) ~= "table" then
    error("Eternium's UI library did not return a table.", 0)
end

local ModuleSources = {}
for _, ModulePath in ipairs(ModulePaths) do
    ModuleSources[#ModuleSources + 1] = DownloadSource(ModulePath)
end

local CombinedSource = "local EterniumUI = ...\n" .. table.concat(ModuleSources, "\n")
local CompileSuccess, ExecuteModules, CompileError = pcall(loadstring, CombinedSource, "@Eternium/MM2")
if not CompileSuccess then
    error("Eternium could not compile its MM2 modules: " .. tostring(ExecuteModules), 0)
end
if type(ExecuteModules) ~= "function" then
    error("Eternium could not compile its MM2 modules: " .. tostring(CompileError), 0)
end

return ExecuteModules(EterniumUI)
