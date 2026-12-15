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

local ScriptUrl = SelectedGame.Url
if type(ScriptUrl) ~= "string" or ScriptUrl == "" or ScriptUrl:find("PASTE_", 1, true) then
    return
end

local FetchSuccess, ScriptSource = pcall(function()
    return game:HttpGet(ScriptUrl)
end)

if not FetchSuccess or type(ScriptSource) ~= "string" or ScriptSource == "" then
    return
end

local CompileSuccess, ExecuteScript = pcall(loadstring, ScriptSource)
if not CompileSuccess or type(ExecuteScript) ~= "function" then
    return
end

pcall(ExecuteScript)
