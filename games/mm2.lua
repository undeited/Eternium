local ModuleBaseUrl = "https://raw.githubusercontent.com/undeited/Eternium/refs/heads/main/"
local ModulePaths = {
    "libraries/ui.lua",
    "games/mm2/core.lua",
    "games/mm2/esp.lua",
    "games/mm2/character.lua",
    "games/mm2/visuals.lua",
    "games/mm2/farming.lua",
    "games/mm2/movement.lua",
    "games/mm2/window.lua",
    "games/mm2/troll.lua",
    "games/mm2/misc.lua",
    "games/mm2/interface.lua",
}

local ModuleSources = {}

for _, ModulePath in ipairs(ModulePaths) do
    local FetchSuccess, ModuleSource = pcall(function()
        return game:HttpGet(ModuleBaseUrl .. ModulePath)
    end)

    if not FetchSuccess then
        error("Eternium could not download module " .. ModulePath .. ": " .. tostring(ModuleSource), 0)
    end

    if type(ModuleSource) ~= "string" or ModuleSource == "" then
        error("Eternium received an empty module: " .. ModulePath, 0)
    end

    ModuleSources[#ModuleSources + 1] = ModuleSource
end

local CombinedSource = table.concat(ModuleSources)
local CompileSuccess, ExecuteModules, CompileError = pcall(loadstring, CombinedSource, "@Eternium/MM2")

if not CompileSuccess then
    error("Eternium could not compile its modules: " .. tostring(ExecuteModules), 0)
end

if type(ExecuteModules) ~= "function" then
    error("Eternium could not compile its modules: " .. tostring(CompileError), 0)
end

return ExecuteModules()
