local EterniumUI = (function()

local EterniumUI = {}
EterniumUI.Version = "1.0.0"
local EterniumUI_Destroyed = false

local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")
local CoreGui = game:GetService("CoreGui")
local GuiService = game:GetService("GuiService")
local TextService = game:GetService("TextService")

local function EterniumUI_C(r, g, b) return Color3.fromRGB(r, g, b) end

local EterniumUI_Brand = {
    Font = Enum.Font.GothamBold,
    FontBody = Enum.Font.Gotham,
    FontMedium = Enum.Font.GothamMedium,
    FontSidebar = Enum.Font.BuilderSansMedium,
    FontMono = Enum.Font.Code,
}

local EterniumUI_Locale = {
    Search = "Search...", SearchTab = "Search this tab...", SearchAll = "Search all tabs...", SearchEmpty = "No results found.",
    SearchScopeTab = "Tab", SearchScopeAll = "All",
    Navigation = "NAVIGATION", ControlPanel = "CONTROL PANEL",
    AllTabs = "All tabs", SearchTabs = "Search tabs...", NoTabs = "No tabs found.",
    Language = "Language", LanguageDesc = "Change the language of Eternium UI",
    InputPlaceholder = "Type here...", LogoutMessage = "Logged out. Restart to re-enter key.",
    ConfigUnregistered = "%d saved field(s) were not registered and were kept.",
    Loading = "Loading",
    PleaseWait = "Please wait...",
    JoinDiscord = "Join our Discord",
    DiscordSubtitle = "Get updates, support and exclusive features.\nCopy the invite link below to join.",
    EnterKey = "Enter Key",
    EnterKeySubtitle = "Enter your access key to continue",
    EnterKeyPlaceholder = "Enter key here...",
    Submit = "Submit",
    Cancel = "Cancel",
    Validating = "Validating...",
    InvalidKey = "Invalid key. Please try again.",
    AccessDenied = "Access denied.",
    Copied = "Copied!",
    CopyLink = "Copy Link",
    Skip = "Skip",
    None = "None",
    Configuration = "Configuration", Appearance = "Appearance",
    AutoSave = "Auto-Save", AutoSaveDesc = "Save settings automatically when changed",
    ConfigName = "Config Name", ConfigNameDesc = "Name used when saving a new config",
    SaveConfig = "Save Config", SaveConfigDesc = "Save current settings, theme and binds",
    SavedConfigs = "Saved Configs", SavedConfigsDesc = "Pick a saved config to load or delete",
    LoadConfig = "Load Config", LoadConfigDesc = "Load the selected config",
    SetAutoload = "Set Autoload Config", SetAutoloadDesc = "Loads the selected config on startup",
    ClearAutoload = "Clear Autoload", ClearAutoloadDesc = "Back to loading default",
    DeleteConfig = "Delete Config", DeleteConfigDesc = "Delete the selected config",
    ResetDefaults = "Reset to Defaults", ResetDefaultsDesc = "Reset and save the default settings",
    MinimizeKey = "Minimize Key", MinimizeKeyDesc = "Key to hide/show the hub",
    MinimizeMode = "Minimize Mode", MinimizeModeDesc = "How the window hides when minimized",
    Transparency = "Window Transparency", TransparencyDesc = "Adjust UI transparency (0-90%)",
    Theme = "Theme", ThemeDesc = "Change the UI theme",
    Scale = "Interface Scale", ScaleDesc = "Adjust the size of the interface",
    AccentColor = "Accent Color", AccentColorDesc = "Choose a custom highlight color",
    ResetAccent = "Reset Accent Color", ResetAccentDesc = "Restore the current theme's accent color",
    ReducedMotion = "Reduce Animations", ReducedMotionDesc = "Use shorter, subtler transitions",
    ConfirmDelete = "Delete config '%s'? This cannot be undone.",
    ConfirmReset = "Restore the defaults for '%s'?", Confirm = "Confirm",
    Save = "Save", Load = "Load", Set = "Set", Clear = "Clear", Delete = "Delete", Reset = "Reset",
    ConfigSaved = "Config '%s' saved.", ConfigLoaded = "Config '%s' loaded.",
    ConfigDeleted = "Config '%s' deleted.", ConfigReset = "Defaults restored and saved.",
    ConfigFailed = "Config operation failed: %s", AutoloadSet = "Autoload set to '%s'.",
    ConfigSavedAutoloadFailed = "Config '%s' was saved, but autoload failed: %s",
    ConfigDeletedAutoloadFailed = "Config deleted, but autoload could not be reset: %s",
    LegacyConfigManual = "Legacy file must be removed manually: %s",
    KeyChanged = "Minimize key set to %s", ThemeChanged = "Switched to %s theme",
    KeyTimeout = "Timeout validating key.",
}

local EterniumUI_DefaultLocale = table.clone(EterniumUI_Locale)
local EterniumUI_LocaleListeners = {}
local EterniumUI_CurrentLanguage = "en"
local EterniumUI_Languages = {
    en = {},
    ["pt-BR"] = {
        Search = "Buscar...", SearchTab = "Buscar nesta aba...", SearchAll = "Buscar em todas as abas...", SearchEmpty = "Nenhum resultado encontrado.",
        SearchScopeTab = "Aba", SearchScopeAll = "Todas",
        Navigation = "NAVEGAÇÃO", ControlPanel = "PAINEL DE CONTROLE",
        AllTabs = "Todas as abas", SearchTabs = "Buscar abas...", NoTabs = "Nenhuma aba encontrada.",
        Language = "Idioma", LanguageDesc = "Mudar o idioma da Eternium UI", InputPlaceholder = "Digite aqui...",
        LogoutMessage = "Sessão encerrada. Reinicie para inserir a chave novamente.",
        ConfigUnregistered = "%d campo(s) salvo(s) ainda não foram registrados e foram mantidos.",
        Loading = "Carregando", PleaseWait = "Aguarde...", JoinDiscord = "Entre no nosso Discord",
        DiscordSubtitle = "Receba novidades, suporte e recursos exclusivos.\nCopie o link abaixo para entrar.",
        EnterKey = "Digite a chave", EnterKeySubtitle = "Digite sua chave de acesso para continuar",
        EnterKeyPlaceholder = "Digite a chave aqui...", Submit = "Enviar", Cancel = "Cancelar",
        Validating = "Validando...", InvalidKey = "Chave inválida. Tente novamente.", AccessDenied = "Acesso negado.",
        Copied = "Copiado!", CopyLink = "Copiar link", Skip = "Pular", None = "Nenhum",
        Configuration = "Configurações", Appearance = "Aparência",
        AutoSave = "Salvamento automático", AutoSaveDesc = "Salvar configurações automaticamente ao alterar",
        ConfigName = "Nome da configuração", ConfigNameDesc = "Nome usado ao salvar uma configuração",
        SaveConfig = "Salvar configuração", SaveConfigDesc = "Salvar opções, tema e atalhos",
        SavedConfigs = "Configurações salvas", SavedConfigsDesc = "Escolha uma configuração para carregar ou excluir",
        LoadConfig = "Carregar configuração", LoadConfigDesc = "Carregar a configuração selecionada",
        SetAutoload = "Definir carregamento automático", SetAutoloadDesc = "Carregar a configuração selecionada ao iniciar",
        ClearAutoload = "Limpar carregamento automático", ClearAutoloadDesc = "Voltar a carregar a configuração padrão",
        DeleteConfig = "Excluir configuração", DeleteConfigDesc = "Excluir a configuração selecionada",
        ResetDefaults = "Restaurar padrões", ResetDefaultsDesc = "Restaurar e salvar as configurações padrão",
        MinimizeKey = "Tecla para minimizar", MinimizeKeyDesc = "Tecla para ocultar ou mostrar a interface",
        MinimizeMode = "Modo de minimizar", MinimizeModeDesc = "Como a janela fica ao minimizar",
        Transparency = "Transparência da janela", TransparencyDesc = "Ajustar transparência da interface (0-90%)",
        Theme = "Tema", ThemeDesc = "Mudar o tema da interface",
        Scale = "Escala da interface", ScaleDesc = "Ajustar o tamanho da interface",
        AccentColor = "Cor de destaque", AccentColorDesc = "Escolher uma cor para os detalhes",
        ResetAccent = "Restaurar cor de destaque", ResetAccentDesc = "Voltar à cor do tema atual",
        ReducedMotion = "Reduzir animações", ReducedMotionDesc = "Usar transições mais rápidas e discretas",
        ConfirmDelete = "Excluir a configuração '%s'? Essa ação não pode ser desfeita.",
        ConfirmReset = "Restaurar os padrões de '%s'?", Confirm = "Confirmar",
        Save = "Salvar", Load = "Carregar", Set = "Definir", Clear = "Limpar", Delete = "Excluir", Reset = "Restaurar",
        ConfigSaved = "Configuração '%s' salva.", ConfigLoaded = "Configuração '%s' carregada.",
        ConfigDeleted = "Configuração '%s' excluída.", ConfigReset = "Padrões restaurados e salvos.",
        ConfigFailed = "Falha na configuração: %s", AutoloadSet = "Carregamento automático definido para '%s'.",
        ConfigSavedAutoloadFailed = "Configuração '%s' salva, mas houve falha no carregamento automático: %s",
        ConfigDeletedAutoloadFailed = "Configuração excluída, mas não foi possível redefinir o carregamento automático: %s",
        LegacyConfigManual = "O arquivo antigo deve ser removido manualmente: %s",
        KeyChanged = "Tecla para minimizar definida como %s", ThemeChanged = "Tema alterado para %s",
        KeyTimeout = "Tempo esgotado ao validar a chave.",
    },
    es = {
        Search = "Buscar...", SearchTab = "Buscar en esta pestaña...", SearchAll = "Buscar en todas las pestañas...", SearchEmpty = "No se encontraron resultados.",
        SearchScopeTab = "Esta", SearchScopeAll = "Todas",
        Navigation = "NAVEGACIÓN", ControlPanel = "PANEL DE CONTROL",
        AllTabs = "Todas las pestañas", SearchTabs = "Buscar pestañas...", NoTabs = "No se encontraron pestañas.",
        Language = "Idioma", LanguageDesc = "Cambiar el idioma de Eternium UI", InputPlaceholder = "Escribe aquí...",
        LogoutMessage = "Sesión cerrada. Reinicia para introducir la clave de nuevo.",
        ConfigUnregistered = "%d campo(s) guardado(s) no estaban registrados y se conservaron.",
        Loading = "Cargando", PleaseWait = "Espera...", JoinDiscord = "Únete a nuestro Discord",
        DiscordSubtitle = "Recibe novedades, soporte y funciones exclusivas.\nCopia el enlace para unirte.",
        EnterKey = "Introduce la clave", EnterKeySubtitle = "Introduce tu clave de acceso para continuar",
        EnterKeyPlaceholder = "Escribe la clave aquí...", Submit = "Enviar", Cancel = "Cancelar",
        Validating = "Validando...", InvalidKey = "Clave inválida. Inténtalo de nuevo.", AccessDenied = "Acceso denegado.",
        Copied = "¡Copiado!", CopyLink = "Copiar enlace", Skip = "Omitir", None = "Ninguno",
        Configuration = "Configuración", Appearance = "Apariencia",
        AutoSave = "Guardado automático", AutoSaveDesc = "Guardar ajustes automáticamente al cambiarlos",
        ConfigName = "Nombre de configuración", ConfigNameDesc = "Nombre para guardar una configuración",
        SaveConfig = "Guardar configuración", SaveConfigDesc = "Guardar ajustes, tema y atajos",
        SavedConfigs = "Configuraciones guardadas", SavedConfigsDesc = "Elige una configuración para cargar o eliminar",
        LoadConfig = "Cargar configuración", LoadConfigDesc = "Cargar la configuración seleccionada",
        SetAutoload = "Definir carga automática", SetAutoloadDesc = "Cargar la configuración seleccionada al iniciar",
        ClearAutoload = "Limpiar carga automática", ClearAutoloadDesc = "Volver a cargar la configuración predeterminada",
        DeleteConfig = "Eliminar configuración", DeleteConfigDesc = "Eliminar la configuración seleccionada",
        ResetDefaults = "Restaurar valores", ResetDefaultsDesc = "Restaurar y guardar los valores predeterminados",
        MinimizeKey = "Tecla para minimizar", MinimizeKeyDesc = "Tecla para ocultar o mostrar la interfaz",
        MinimizeMode = "Modo de minimizar", MinimizeModeDesc = "Cómo se oculta la ventana al minimizar",
        Transparency = "Transparencia de ventana", TransparencyDesc = "Ajustar la transparencia (0-90%)",
        Theme = "Tema", ThemeDesc = "Cambiar el tema de la interfaz",
        Scale = "Escala de la interfaz", ScaleDesc = "Ajustar el tamaño de la interfaz",
        AccentColor = "Color de acento", AccentColorDesc = "Elegir un color para los detalles",
        ResetAccent = "Restaurar color de acento", ResetAccentDesc = "Volver al color del tema actual",
        ReducedMotion = "Reducir animaciones", ReducedMotionDesc = "Usar transiciones más rápidas y discretas",
        ConfirmDelete = "¿Eliminar la configuración '%s'? Esta acción no se puede deshacer.",
        ConfirmReset = "¿Restaurar los valores de '%s'?", Confirm = "Confirmar",
        Save = "Guardar", Load = "Cargar", Set = "Definir", Clear = "Limpiar", Delete = "Eliminar", Reset = "Restaurar",
        ConfigSaved = "Configuración '%s' guardada.", ConfigLoaded = "Configuración '%s' cargada.",
        ConfigDeleted = "Configuración '%s' eliminada.", ConfigReset = "Valores restaurados y guardados.",
        ConfigFailed = "Error de configuración: %s", AutoloadSet = "Carga automática definida para '%s'.",
        ConfigSavedAutoloadFailed = "Configuración '%s' guardada, pero falló la carga automática: %s",
        ConfigDeletedAutoloadFailed = "Configuración eliminada, pero no se pudo restablecer la carga automática: %s",
        LegacyConfigManual = "El archivo antiguo debe eliminarse manualmente: %s",
        KeyChanged = "Tecla para minimizar: %s", ThemeChanged = "Tema cambiado a %s",
        KeyTimeout = "Se agotó el tiempo para validar la clave.",
    },
}
local EterniumUI_LanguageNames = { en = "English", ["pt-BR"] = "Português (Brasil)", es = "Español" }
local EterniumUI_LanguageCodes = { ["English"] = "en", ["Português (Brasil)"] = "pt-BR", ["Español"] = "es" }
local EterniumUI_TextPresets = {
    en = {},
    ["pt-BR"] = {
        ["Tab"] = "Aba", ["Button"] = "Botão", ["Run"] = "Executar", ["Toggle"] = "Alternar",
        ["Slider"] = "Controle", ["Range"] = "Intervalo", ["Dropdown"] = "Lista", ["Input"] = "Entrada",
        ["Text Area"] = "Área de texto", ["Progress"] = "Progresso", ["Color"] = "Cor", ["Keybind"] = "Atalho",
        ["Fade"] = "Desvanecer", ["Shrink"] = "Encolher", ["Default"] = "Padrão", ["Purple"] = "Roxo", ["None"] = "Nenhum",
        ["Main"] = "Principal", ["Settings"] = "Configurações", ["General"] = "Geral", ["Home"] = "Início",
        ["About"] = "Sobre", ["Information"] = "Informações", ["Community"] = "Comunidade", ["Objective"] = "Objetivo",
        ["Local & Security"] = "Local e segurança", ["Version Info"] = "Informações da versão",
        ["Join Discord"] = "Entrar no Discord", ["Copy Link"] = "Copiar link", ["Copy link"] = "Copiar link",
        ["Player"] = "Jogador", ["Movement"] = "Movimentação", ["Combat"] = "Combate", ["Misc"] = "Diversos",
        ["Teleport"] = "Teletransporte",
        ["Auto Farm"] = "Coleta automática", ["Config"] = "Configuração", ["Status"] = "Estado",
        ["Invalid config name"] = "Nome de configuração inválido", ["Filesystem is unavailable"] = "Sistema de arquivos indisponível",
        ["Config not found"] = "Configuração não encontrada", ["Config not found or invalid"] = "Configuração não encontrada ou inválida",
        ["Window is applying a config or destroyed"] = "A janela está aplicando uma configuração ou foi destruída", ["unknown error"] = "erro desconhecido",
    },
    es = {
        ["Tab"] = "Pestaña", ["Button"] = "Botón", ["Run"] = "Ejecutar", ["Toggle"] = "Interruptor",
        ["Slider"] = "Control", ["Range"] = "Intervalo", ["Dropdown"] = "Lista", ["Input"] = "Entrada",
        ["Text Area"] = "Área de texto", ["Progress"] = "Progreso", ["Color"] = "Color", ["Keybind"] = "Atajo",
        ["Fade"] = "Desvanecer", ["Shrink"] = "Reducir", ["Default"] = "Predeterminado", ["Purple"] = "Púrpura", ["None"] = "Ninguno",
        ["Main"] = "Principal", ["Settings"] = "Configuración", ["General"] = "General", ["Home"] = "Inicio",
        ["About"] = "Acerca de", ["Information"] = "Información", ["Community"] = "Comunidad", ["Objective"] = "Objetivo",
        ["Local & Security"] = "Local y seguridad", ["Version Info"] = "Información de la versión",
        ["Join Discord"] = "Unirse a Discord", ["Copy Link"] = "Copiar enlace", ["Copy link"] = "Copiar enlace",
        ["Player"] = "Jugador", ["Movement"] = "Movimiento", ["Combat"] = "Combate", ["Misc"] = "Varios",
        ["Teleport"] = "Teletransporte",
        ["Auto Farm"] = "Recolección automática", ["Config"] = "Configuración", ["Status"] = "Estado",
        ["Invalid config name"] = "Nombre de configuración inválido", ["Filesystem is unavailable"] = "Sistema de archivos no disponible",
        ["Config not found"] = "Configuración no encontrada", ["Config not found or invalid"] = "Configuración no encontrada o inválida",
        ["Window is applying a config or destroyed"] = "La ventana está aplicando una configuración o fue destruida", ["unknown error"] = "error desconocido",
    },
}
local EterniumUI_CustomTexts = { en = {}, ["pt-BR"] = {}, es = {} }
local EterniumUI_TextBindings = {}
local EterniumUI_TextBindingsByOwner = {}
local EterniumUI_TextOwnerConnections = {}
local EterniumUI_ClearTextBindings

local function EterniumUI_ResolveLanguage(language)
    if type(language) ~= "string" then return nil end
    local code = language:lower():gsub("_", "-"):gsub("^%s+", ""):gsub("%s+$", "")
    return ({ en = "en", ["en-us"] = "en", ["en-gb"] = "en", pt = "pt-BR", ["pt-br"] = "pt-BR", es = "es", ["es-es"] = "es", ["es-mx"] = "es" })[code]
end

local function EterniumUI_TranslateText(value)
    if type(value) ~= "string" then return tostring(value or "") end
    local key = value:match("^loc:(.+)$")
    local lookup = key or value
    local custom = EterniumUI_CustomTexts[EterniumUI_CurrentLanguage]
    local preset = EterniumUI_TextPresets[EterniumUI_CurrentLanguage]
    local translated = (custom and custom[lookup]) or (preset and preset[lookup])
    if translated ~= nil then return translated end
    if key then return EterniumUI_CustomTexts.en[key] or EterniumUI_TextPresets.en[key] or ("[" .. key .. "]") end
    return value
end

local function EterniumUI_TranslateError(value)
    local message = tostring(value or "")
    local legacyPath = message:match("Legacy file must be removed manually: (.+)$")
    if legacyPath then return string.format(EterniumUI_Locale.LegacyConfigManual, legacyPath) end
    if message:match("Config not found$") then return EterniumUI_TranslateText("Config not found") end
    return EterniumUI_TranslateText(message)
end

local function EterniumUI_SearchOriginal(value)
    local source = tostring(value or "")
    local key = source:match("^loc:(.+)$")
    if key then
        local english = EterniumUI_CustomTexts.en[key] or EterniumUI_TextPresets.en[key]
        if english then return source .. " " .. english end
    end
    return source
end

local function EterniumUI_ApplyTextBinding(binding)
    local target = binding.target
    if not target or not target.Parent then return end
    if binding.apply then
        binding.apply()
        return
    end
    local text = EterniumUI_TranslateText(binding.source)
    if binding.transform then text = binding.transform(text) end
    target[binding.property] = text
    if binding.onChange then binding.onChange(text) end
end

local function EterniumUI_TrackTextBinding(binding, owner)
    owner = owner or binding.target
    binding.owner = owner
    EterniumUI_TextBindings[binding] = true
    if not EterniumUI_TextBindingsByOwner[owner] then
        EterniumUI_TextBindingsByOwner[owner] = {}
        local ok, connection = pcall(function()
            return owner.Destroying:Connect(function() EterniumUI_ClearTextBindings(owner) end)
        end)
        if ok then EterniumUI_TextOwnerConnections[owner] = connection end
    end
    EterniumUI_TextBindingsByOwner[owner][binding] = true
    EterniumUI_ApplyTextBinding(binding)
    return binding
end

local function EterniumUI_BindText(target, property, source, owner, onChange, transform)
    return EterniumUI_TrackTextBinding({ target = target, property = property, source = source, onChange = onChange, transform = transform }, owner)
end

local function EterniumUI_BindLocaleRefresh(owner, callback)
    return EterniumUI_TrackTextBinding({ target = owner, apply = callback }, owner)
end

local function EterniumUI_SetTextSource(binding, source)
    binding.source = source
    EterniumUI_ApplyTextBinding(binding)
end

EterniumUI_ClearTextBindings = function(owner)
    local list = EterniumUI_TextBindingsByOwner[owner]
    if list then
        for binding in pairs(list) do EterniumUI_TextBindings[binding] = nil end
        EterniumUI_TextBindingsByOwner[owner] = nil
    end
    local connection = EterniumUI_TextOwnerConnections[owner]
    if connection then
        if connection.Connected then connection:Disconnect() end
        EterniumUI_TextOwnerConnections[owner] = nil
    end
end

local function EterniumUI_OnLocaleChange(fn)
    table.insert(EterniumUI_LocaleListeners, fn)
    return fn
end

local function EterniumUI_RefreshLocale()
    for binding in pairs(EterniumUI_TextBindings) do
        local ok, err = pcall(EterniumUI_ApplyTextBinding, binding)

    end
    for _, fn in ipairs(EterniumUI_LocaleListeners) do pcall(fn) end
end

function EterniumUI:SetLocale(key, value)
    if EterniumUI_Destroyed then return false, "Library was destroyed" end
    if type(key) == "table" then
        for k, v in pairs(key) do EterniumUI_Locale[k] = v end
    elseif key and value then
        EterniumUI_Locale[key] = value
    else
        return
    end
    EterniumUI_RefreshLocale()
end

function EterniumUI:SetLanguage(language)
    if EterniumUI_Destroyed then return false, "Library was destroyed" end
    local resolved = EterniumUI_ResolveLanguage(language)
    if not resolved then return false, "Unknown language: " .. tostring(language) end
    for k, v in pairs(EterniumUI_DefaultLocale) do EterniumUI_Locale[k] = v end
    for k, v in pairs(EterniumUI_Languages[resolved]) do EterniumUI_Locale[k] = v end
    EterniumUI_CurrentLanguage = resolved
    EterniumUI_RefreshLocale()
    return true
end

function EterniumUI:GetLanguage()
    return EterniumUI_CurrentLanguage
end

function EterniumUI:ListLanguages()
    return { "en", "pt-BR", "es" }
end

function EterniumUI:Translate(text)
    return EterniumUI_TranslateText(text)
end

function EterniumUI:RegisterTranslations(language, translations)
    if EterniumUI_Destroyed then return false, "Library was destroyed" end
    local incoming
    if type(language) == "table" and translations == nil then
        incoming = language
    elseif type(language) == "string" and type(translations) == "table" then
        incoming = { [language] = translations }
    else
        return false, "Expected a language and a translation table"
    end
    local pending = {}
    for name, values in pairs(incoming) do
        local resolved = EterniumUI_ResolveLanguage(name)
        if not resolved or type(values) ~= "table" then return false, "Invalid translation language: " .. tostring(name) end
        pending[resolved] = pending[resolved] or {}
        for key, value in pairs(values) do
            if type(key) ~= "string" or key == "" or type(value) ~= "string" then return false, "Translations must map non-empty strings to strings" end
            pending[resolved][key] = value
        end
    end
    for name, values in pairs(pending) do
        for key, value in pairs(values) do EterniumUI_CustomTexts[name][key] = value end
    end
    EterniumUI_RefreshLocale()
    return true
end

local EterniumUI_Themes = {
    Default = {
        Background = EterniumUI_C(16, 17, 20),
        Card = EterniumUI_C(26, 27, 31),
        CardHover = EterniumUI_C(40, 41, 46),
        Border = EterniumUI_C(70, 72, 79),
        BorderHover = EterniumUI_C(89, 91, 99),
        TabActive = EterniumUI_C(52, 53, 58),
        Text = EterniumUI_C(242, 243, 245),
        TextDim = EterniumUI_C(168, 170, 178),
        Accent = EterniumUI_C(232, 234, 238),
        AccentDim = EterniumUI_C(177, 180, 188),
        Success = EterniumUI_C(115, 200, 150),
        Warning = EterniumUI_C(240, 180, 90),
        Error = EterniumUI_C(230, 95, 95),
        Info = EterniumUI_C(186, 200, 224),
        Radius = 10,
        RadiusWindow = 16,
    },
    Purple = {
        Background = EterniumUI_C(10, 11, 16),
        Card = EterniumUI_C(20, 21, 29),
        CardHover = EterniumUI_C(29, 30, 40),
        Border = EterniumUI_C(53, 53, 67),
        BorderHover = EterniumUI_C(77, 76, 96),
        TabActive = EterniumUI_C(30, 28, 43),
        Text = EterniumUI_C(243, 243, 248),
        TextDim = EterniumUI_C(166, 165, 181),
        Accent = EterniumUI_C(132, 115, 250),
        AccentDim = EterniumUI_C(105, 88, 208),
        Success = EterniumUI_C(115, 200, 150),
        Warning = EterniumUI_C(240, 180, 90),
        Error = EterniumUI_C(230, 95, 95),
        Info = EterniumUI_C(132, 115, 250),
        Radius = 8,
        RadiusWindow = 14,
    },
    Pitch = {
        Background = EterniumUI_C(5, 5, 6), Card = EterniumUI_C(12, 12, 14), CardHover = EterniumUI_C(20, 20, 23),
        Border = EterniumUI_C(28, 28, 32), BorderHover = EterniumUI_C(48, 48, 54), TabActive = EterniumUI_C(30, 12, 16),
        Text = EterniumUI_C(235, 235, 238), TextDim = EterniumUI_C(145, 145, 152),
        Accent = EterniumUI_C(244, 63, 94), AccentDim = EterniumUI_C(190, 40, 70),
        Success = EterniumUI_C(115, 200, 150), Warning = EterniumUI_C(240, 180, 90), Error = EterniumUI_C(230, 95, 95), Info = EterniumUI_C(244, 63, 94),
        Radius = 6, RadiusWindow = 10,
    },
    Light = {
        Background = EterniumUI_C(246, 247, 249), Card = EterniumUI_C(255, 255, 255), CardHover = EterniumUI_C(240, 242, 245),
        Border = EterniumUI_C(220, 224, 230), BorderHover = EterniumUI_C(190, 196, 205), TabActive = EterniumUI_C(224, 234, 252),
        Text = EterniumUI_C(25, 28, 35), TextDim = EterniumUI_C(100, 107, 117),
        Accent = EterniumUI_C(37, 99, 235), AccentDim = EterniumUI_C(28, 74, 176),
        Success = EterniumUI_C(22, 163, 74), Warning = EterniumUI_C(217, 119, 6), Error = EterniumUI_C(220, 38, 38), Info = EterniumUI_C(37, 99, 235),
        Radius = 8, RadiusWindow = 12,
    },
    Ocean = {
        Background = EterniumUI_C(6, 14, 26), Card = EterniumUI_C(10, 20, 36), CardHover = EterniumUI_C(15, 27, 46),
        Border = EterniumUI_C(24, 40, 62), BorderHover = EterniumUI_C(38, 60, 90), TabActive = EterniumUI_C(10, 32, 56),
        Text = EterniumUI_C(222, 234, 246), TextDim = EterniumUI_C(108, 128, 148),
        Accent = EterniumUI_C(56, 189, 248), AccentDim = EterniumUI_C(37, 140, 190),
        Success = EterniumUI_C(115, 200, 150), Warning = EterniumUI_C(240, 180, 90), Error = EterniumUI_C(230, 95, 95), Info = EterniumUI_C(56, 189, 248),
        Radius = 8, RadiusWindow = 12,
    },
    Sunset = {
        Background = EterniumUI_C(32, 15, 22), Card = EterniumUI_C(42, 20, 29), CardHover = EterniumUI_C(52, 26, 36),
        Border = EterniumUI_C(70, 34, 46), BorderHover = EterniumUI_C(100, 50, 64), TabActive = EterniumUI_C(58, 32, 20),
        Text = EterniumUI_C(246, 232, 226), TextDim = EterniumUI_C(158, 124, 118),
        Accent = EterniumUI_C(250, 204, 21), AccentDim = EterniumUI_C(196, 158, 12),
        Success = EterniumUI_C(115, 200, 150), Warning = EterniumUI_C(240, 180, 90), Error = EterniumUI_C(230, 95, 95), Info = EterniumUI_C(250, 204, 21),
        Radius = 10, RadiusWindow = 14,
    },
    Mono = {
        Background = EterniumUI_C(18, 18, 18), Card = EterniumUI_C(26, 26, 26), CardHover = EterniumUI_C(34, 34, 34),
        Border = EterniumUI_C(48, 48, 48), BorderHover = EterniumUI_C(72, 72, 72), TabActive = EterniumUI_C(40, 40, 40),
        Text = EterniumUI_C(238, 238, 238), TextDim = EterniumUI_C(132, 132, 132),
        Accent = EterniumUI_C(238, 238, 238), AccentDim = EterniumUI_C(179, 179, 179),
        Success = EterniumUI_C(238, 238, 238), Warning = EterniumUI_C(240, 180, 90), Error = EterniumUI_C(230, 95, 95), Info = EterniumUI_C(238, 238, 238),
        Radius = 4, RadiusWindow = 8,
    },
    Amethyst = {
        Background = EterniumUI_C(22, 17, 32), Card = EterniumUI_C(29, 23, 42), CardHover = EterniumUI_C(37, 30, 53),
        Border = EterniumUI_C(50, 42, 72), BorderHover = EterniumUI_C(74, 62, 104), TabActive = EterniumUI_C(40, 28, 62),
        Text = EterniumUI_C(238, 232, 248), TextDim = EterniumUI_C(138, 128, 158),
        Accent = EterniumUI_C(192, 132, 252), AccentDim = EterniumUI_C(147, 98, 196),
        Success = EterniumUI_C(115, 200, 150), Warning = EterniumUI_C(240, 180, 90), Error = EterniumUI_C(230, 95, 95), Info = EterniumUI_C(192, 132, 252),
        Radius = 8, RadiusWindow = 12,
    },
    Rose = {
        Background = EterniumUI_C(26, 14, 20), Card = EterniumUI_C(35, 19, 27), CardHover = EterniumUI_C(44, 25, 34),
        Border = EterniumUI_C(62, 34, 48), BorderHover = EterniumUI_C(92, 50, 70), TabActive = EterniumUI_C(52, 22, 38),
        Text = EterniumUI_C(248, 232, 238), TextDim = EterniumUI_C(158, 128, 140),
        Accent = EterniumUI_C(244, 114, 182), AccentDim = EterniumUI_C(190, 80, 138),
        Success = EterniumUI_C(115, 200, 150), Warning = EterniumUI_C(240, 180, 90), Error = EterniumUI_C(230, 95, 95), Info = EterniumUI_C(244, 114, 182),
        Radius = 8, RadiusWindow = 12,
    },
    Aqua = {
        Background = EterniumUI_C(8, 20, 20), Card = EterniumUI_C(12, 27, 27), CardHover = EterniumUI_C(17, 35, 35),
        Border = EterniumUI_C(28, 52, 50), BorderHover = EterniumUI_C(42, 76, 73), TabActive = EterniumUI_C(14, 42, 40),
        Text = EterniumUI_C(226, 242, 240), TextDim = EterniumUI_C(116, 140, 138),
        Accent = EterniumUI_C(45, 212, 191), AccentDim = EterniumUI_C(30, 160, 144),
        Success = EterniumUI_C(45, 212, 191), Warning = EterniumUI_C(240, 180, 90), Error = EterniumUI_C(230, 95, 95), Info = EterniumUI_C(45, 212, 191),
        Radius = 8, RadiusWindow = 12,
    },
    Nocturne = {
        Background = EterniumUI_C(9, 11, 22), Card = EterniumUI_C(14, 17, 30), CardHover = EterniumUI_C(20, 24, 40),
        Border = EterniumUI_C(30, 36, 58), BorderHover = EterniumUI_C(46, 54, 86), TabActive = EterniumUI_C(20, 24, 50),
        Text = EterniumUI_C(228, 232, 246), TextDim = EterniumUI_C(122, 130, 156),
        Accent = EterniumUI_C(129, 140, 248), AccentDim = EterniumUI_C(96, 105, 196),
        Success = EterniumUI_C(115, 200, 150), Warning = EterniumUI_C(240, 180, 90), Error = EterniumUI_C(230, 95, 95), Info = EterniumUI_C(129, 140, 248),
        Radius = 6, RadiusWindow = 10,
    },
    Pumpkin = {
        Background = EterniumUI_C(24, 17, 12), Card = EterniumUI_C(32, 23, 16), CardHover = EterniumUI_C(41, 29, 20),
        Border = EterniumUI_C(58, 42, 28), BorderHover = EterniumUI_C(87, 63, 42), TabActive = EterniumUI_C(52, 36, 20),
        Text = EterniumUI_C(244, 236, 228), TextDim = EterniumUI_C(156, 140, 124),
        Accent = EterniumUI_C(249, 115, 22), AccentDim = EterniumUI_C(194, 87, 14),
        Success = EterniumUI_C(115, 200, 150), Warning = EterniumUI_C(240, 180, 90), Error = EterniumUI_C(230, 95, 95), Info = EterniumUI_C(249, 115, 22),
        Radius = 10, RadiusWindow = 14,
    },
}

local EterniumUI_Theme = {}
for k, v in pairs(EterniumUI_Themes.Default) do EterniumUI_Theme[k] = v end

local EterniumUI_ThemeAliases = {
    default = "Default", padrao = "Default",
    purple = "Purple",
    pitch = "Pitch", escuro = "Pitch", dark = "Pitch",
    light = "Light", claro = "Light",
    ocean = "Ocean", oceano = "Ocean",
    sunset = "Sunset",
    mono = "Mono",
    amethyst = "Amethyst", ametista = "Amethyst",
    rose = "Rose", rosa = "Rose",
    aqua = "Aqua", agua = "Aqua",
    nocturne = "Nocturne", noite = "Nocturne",
    pumpkin = "Pumpkin", abobora = "Pumpkin",
}

local EterniumUI_CurrentThemeName = "Default"
local EterniumUI_AccentMode = "theme"
local EterniumUI_ThemeNames = { "Default", "Purple", "Pitch", "Light", "Ocean", "Sunset", "Mono", "Amethyst", "Rose", "Aqua", "Nocturne", "Pumpkin" }
local EterniumUI_CustomThemes = {}
local EterniumUI_ThemeListListeners = {}
local EterniumUI_Painters = {}
local EterniumUI_PaintersByElement = {}
local EterniumUI_TransSurf = {}
local EterniumUI_TransFactors = {}
local EterniumUI_StrokeSurf = {}
local EterniumUI_Connections = {}
local EterniumUI_ThemeListeners = {}
local EterniumUI_GlobalTransparency = 0
local EterniumUI_ReducedMotion = false
local EterniumUI_LogoAsset = nil
local EterniumUI_LogoLoading = false
local EterniumUI_LogoRequest = 0
local EterniumUI_LogoTask = nil
local EterniumUI_LogoWatchers = {}
local EterniumUI_CurrentWindow = nil
local EterniumUI_ScaleConns = {}
local EterniumUI_MIN_SIZE = Vector2.new(420, 300)
local EterniumUI_Destroying = false
local EterniumUI_DestroyState = { complete = false, focused = {}, notifications = nil, transient = nil, gui = false, notifyGui = false }
local EterniumUI_Windows = {}
local EterniumUI_ServiceConnections = {}
local EterniumUI_TransientGuis = {}
EterniumUI._Windows = EterniumUI_Windows

function EterniumUI:SetReducedMotion(enabled)
    if EterniumUI_Destroyed then return false, "Library was destroyed" end
    if type(enabled) ~= "boolean" then return false, "Expected a boolean" end
    EterniumUI_ReducedMotion = enabled
    for _, window in ipairs(EterniumUI_Windows) do
        if window._motionToggle then window._motionToggle:Set(enabled, true) end
    end
    return true
end

function EterniumUI:GetReducedMotion() return EterniumUI_ReducedMotion end

local function EterniumUI_ConnectGlobal(signal, callback)
    local connection = signal:Connect(function(...)
        if not EterniumUI_Destroyed then callback(...) end
    end)
    EterniumUI_ServiceConnections[connection] = true
    return connection
end

local function EterniumUI_SafeCall(callback, ...)
    if type(callback) ~= "function" then return true end
    local ok, result = pcall(callback, ...)

    return ok, result
end

local function EterniumUI_SafeUserCall(callback, ...)
    if type(callback) ~= "function" then return true end
    local caller = coroutine.running()
    if not caller or not coroutine.isyieldable() then return EterniumUI_SafeCall(callback, ...) end
    local args = table.pack(...)
    local finished, waiting = false, false
    local callOk, result
    local started, startErr = pcall(task.spawn, function()
        callOk, result = pcall(callback, table.unpack(args, 1, args.n))

        finished = true
        if waiting and coroutine.status(caller) == "suspended" then
            local ok, err = pcall(task.spawn, caller)

        end
    end)
    if not started then

        return EterniumUI_SafeCall(callback, table.unpack(args, 1, args.n))
    end
    if not finished then
        waiting = true
        repeat coroutine.yield() until finished
    end
    return callOk, result
end

local function EterniumUI_Copy(value)
    if type(value) ~= "table" then return value end
    local copy = {}
    for k, v in pairs(value) do copy[k] = EterniumUI_Copy(v) end
    return copy
end

local EterniumUI_Ease = {
    Fast = TweenInfo.new(0.14, Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
    Med = TweenInfo.new(0.22, Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
    Slow = TweenInfo.new(0.32, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
    Pop = TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
}

local function EterniumUI_Animate(target, info, properties)
    if EterniumUI_ReducedMotion then
        local duration = math.min(tonumber(info.Time) or 0.05, 0.05)
        info = TweenInfo.new(duration, info.EasingStyle or Enum.EasingStyle.Quart, info.EasingDirection or Enum.EasingDirection.Out)
    end
    return TweenService:Create(target, info, properties)
end

local EterniumUI_Notify = { Position = "BottomRight" }
EterniumUI_Notify.Queue = {}
EterniumUI_Notify.Visible = {}
EterniumUI_Notify.Max = 6

local EterniumUI_HoveredSlider = nil
local EterniumUI_Pointer = { input = nil, move = nil, finish = nil, ready = false }
local function EterniumUI_StartPointer(input, move, finish)
    if EterniumUI_Pointer.finish then EterniumUI_SafeCall(EterniumUI_Pointer.finish) end
    EterniumUI_Pointer.input, EterniumUI_Pointer.move, EterniumUI_Pointer.finish = input, move, finish
    if EterniumUI_Pointer.ready then return end
    EterniumUI_Pointer.ready = true
    EterniumUI_ConnectGlobal(UserInputService.InputChanged, function(event)
        local active = EterniumUI_Pointer.input
        if not active or not EterniumUI_Pointer.move then return end
        if (active.UserInputType == Enum.UserInputType.Touch and event == active) or
           (active.UserInputType == Enum.UserInputType.MouseButton1 and event.UserInputType == Enum.UserInputType.MouseMovement) then
            EterniumUI_SafeCall(EterniumUI_Pointer.move, event)
        end
    end)
    EterniumUI_ConnectGlobal(UserInputService.InputEnded, function(event)
        local active = EterniumUI_Pointer.input
        if active and (event == active or (active.UserInputType == Enum.UserInputType.MouseButton1 and event.UserInputType == Enum.UserInputType.MouseButton1)) then
            local done = EterniumUI_Pointer.finish
            EterniumUI_Pointer.input, EterniumUI_Pointer.move, EterniumUI_Pointer.finish = nil, nil, nil
            EterniumUI_SafeCall(done)
        end
    end)
end
local EterniumUI_CapturingKeybind = nil
local EterniumUI_LastCaptureInput = nil
local EterniumUI_KeybindHandlers, EterniumUI_KeybindDispatcherReady = {}, false
local function EterniumUI_RegisterKeybind(callback)
    table.insert(EterniumUI_KeybindHandlers, callback)
    if EterniumUI_KeybindDispatcherReady then return end
    EterniumUI_KeybindDispatcherReady = true
    EterniumUI_ConnectGlobal(UserInputService.InputBegan, function(input, processed)
        for _, handler in ipairs(EterniumUI_KeybindHandlers) do EterniumUI_SafeCall(handler, input, processed) end
    end)
    EterniumUI_ConnectGlobal(UserInputService.InputEnded, function(input)
        local capture = EterniumUI_CapturingKeybind
        if capture and capture._captureEnded then EterniumUI_SafeCall(capture._captureEnded, input) end
    end)
end
local function EterniumUI_CurrentModifiers(excluded)
    local function down(key) return key ~= excluded and UserInputService:IsKeyDown(key) end
    local result = ""
    if down(Enum.KeyCode.LeftControl) or down(Enum.KeyCode.RightControl) then result = result .. "Ctrl+" end
    if down(Enum.KeyCode.LeftShift) or down(Enum.KeyCode.RightShift) then result = result .. "Shift+" end
    if down(Enum.KeyCode.LeftAlt) or down(Enum.KeyCode.RightAlt) then result = result .. "Alt+" end
    return result
end
local function EterniumUI_ModifierToken(key)
    if key == Enum.KeyCode.LeftControl or key == Enum.KeyCode.RightControl then return "Ctrl+" end
    if key == Enum.KeyCode.LeftShift or key == Enum.KeyCode.RightShift then return "Shift+" end
    if key == Enum.KeyCode.LeftAlt or key == Enum.KeyCode.RightAlt then return "Alt+" end
    return nil
end
local function EterniumUI_UpgradeMinimizeKey(data)
    local entry, meta = data._minimize_key, data._meta
    if type(entry) ~= "table" or type(entry.value) ~= "string" or type(entry.mods) ~= "string" then return end
    if type(meta) == "table" and type(meta.minimizeKeyFormat) == "number" and meta.minimizeKeyFormat >= 2 then return end
    local key = Enum.KeyCode[entry.value]
    local token = key and EterniumUI_ModifierToken(key)
    if not token then return end
    local first, last = entry.mods:find(token, 1, true)
    if first then entry.mods = entry.mods:sub(1, first - 1) .. entry.mods:sub(last + 1) end
end
local EterniumUI_SliderDispatcherReady = false
local function EterniumUI_EnsureSliderDispatcher()
    if EterniumUI_SliderDispatcherReady then return end
    EterniumUI_SliderDispatcherReady = true
    EterniumUI_ConnectGlobal(UserInputService.InputBegan, function(i, p)
        if p or EterniumUI_CapturingKeybind then return end
        local slider = EterniumUI_HoveredSlider
        if not slider or UserInputService:GetFocusedTextBox() then return end
        local left = i.KeyCode == Enum.KeyCode.Left or i.KeyCode == Enum.KeyCode.DPadLeft
        local right = i.KeyCode == Enum.KeyCode.Right or i.KeyCode == Enum.KeyCode.DPadRight
        if not left and not right then return end
        if not slider.isVisible() then
            if EterniumUI_HoveredSlider == slider then EterniumUI_HoveredSlider = nil end
            return
        end
        if left then slider.dec() else slider.inc() end
    end)
end

local function EterniumUI_Paint(fn, element)
    local entry = { fn = fn, element = element }
    table.insert(EterniumUI_Painters, entry)
    if element then
        if not EterniumUI_PaintersByElement[element] then
            EterniumUI_PaintersByElement[element] = {}
        end
        table.insert(EterniumUI_PaintersByElement[element], entry)
    end
    return entry
end

local function EterniumUI_ClearPaintersFor(elementOrElements)
    local elements = typeof(elementOrElements) == "Instance" and { elementOrElements } or elementOrElements
    local removed, any = {}, false
    for _, element in ipairs(elements) do
        local list = EterniumUI_PaintersByElement[element]
        if list then
            for _, entry in ipairs(list) do removed[entry] = true end
            EterniumUI_PaintersByElement[element] = nil
            any = true
        end
    end
    if not any then return end
    local count, write = #EterniumUI_Painters, 1
    for read = 1, count do
        local entry = EterniumUI_Painters[read]
        if not removed[entry] then
            if read ~= write then EterniumUI_Painters[write] = entry end
            write = write + 1
        end
    end
    for i = write, count do EterniumUI_Painters[i] = nil end
end

local function EterniumUI_Connect(element, signal, fn)
    local conn = signal:Connect(function(...)
        if not EterniumUI_Destroyed then fn(...) end
    end)
    if not EterniumUI_Connections[element] then EterniumUI_Connections[element] = {} end
    table.insert(EterniumUI_Connections[element], conn)
    return conn
end

local function EterniumUI_RegTrans(inst, factor)
    local f = factor or 0.55
    table.insert(EterniumUI_TransSurf, inst)
    EterniumUI_TransFactors[inst] = f
    inst.BackgroundTransparency = EterniumUI_GlobalTransparency * f
    return inst
end

local function EterniumUI_OnThemeChange(fn)
    table.insert(EterniumUI_ThemeListeners, fn)
    return fn
end

local EterniumUI_RepaintQueued = false
local function EterniumUI_Repaint()
    if EterniumUI_RepaintQueued then return end
    EterniumUI_RepaintQueued = true
    task.defer(function()
        EterniumUI_RepaintQueued = false
        for i = #EterniumUI_Painters, 1, -1 do
            local entry = EterniumUI_Painters[i]
            local ok = pcall(entry.fn)
            if not ok then table.remove(EterniumUI_Painters, i) end
        end
    end)
end

EterniumUI_OnLocaleChange(function() EterniumUI_Repaint() end)

local function EterniumUI_ColorsEqual(a, b)
    return typeof(a) == "Color3" and typeof(b) == "Color3" and
        math.abs(a.R - b.R) < 0.00001 and math.abs(a.G - b.G) < 0.00001 and math.abs(a.B - b.B) < 0.00001
end

local function EterniumUI_SyncAccentControls(cancelPending)
    for _, window in ipairs(EterniumUI_Windows) do
        local picker = window._accentPicker
        if picker and picker._row and picker._row.Parent and (not EterniumUI_ColorsEqual(picker.Value, EterniumUI_Theme.Accent) or (cancelPending and window._pendingColorUpdates and window._pendingColorUpdates[picker])) then
            picker:Set(EterniumUI_Theme.Accent, true)
        end
    end
end

local function EterniumUI_SetAccentColor(color, useThemeAccent)
    if typeof(color) ~= "Color3" then return false, "Expected a Color3" end
    EterniumUI_AccentMode = useThemeAccent and "theme" or "custom"
    EterniumUI_Theme.Accent = color
    local original = EterniumUI_Themes[EterniumUI_CurrentThemeName] or EterniumUI_Themes.Default
    if EterniumUI_ColorsEqual(color, original.Accent) then
        EterniumUI_Theme.AccentDim = original.AccentDim
    else
        EterniumUI_Theme.AccentDim = EterniumUI_C(math.floor(color.R * 255 * 0.75), math.floor(color.G * 255 * 0.75), math.floor(color.B * 255 * 0.75))
    end
    EterniumUI_Repaint()
    EterniumUI_SyncAccentControls(useThemeAccent)
    return true
end

local function EterniumUI_ApplyThemeAndRepaint(name)
    local clean = tostring(name):lower():gsub("^%s+", ""):gsub("%s+$", "")
    local resolved = EterniumUI_ThemeAliases[clean] or name
    local t = EterniumUI_Themes[resolved] or EterniumUI_Themes.Default
    EterniumUI_CurrentThemeName = resolved
    EterniumUI_AccentMode = "theme"
    for k, v in pairs(t) do EterniumUI_Theme[k] = v end
    if not EterniumUI_Theme.Radius then EterniumUI_Theme.Radius = 6 end
    if not EterniumUI_Theme.RadiusWindow then EterniumUI_Theme.RadiusWindow = 10 end
    EterniumUI_Repaint()
    EterniumUI_SyncAccentControls(true)
    for _, fn in ipairs(EterniumUI_ThemeListeners) do
        pcall(fn, EterniumUI_CurrentThemeName)
    end
end

function EterniumUI:SetTheme(name)
    if EterniumUI_Destroyed then return false, "Library was destroyed" end
    EterniumUI_ApplyThemeAndRepaint(name)
end

function EterniumUI:GetTheme()
    return EterniumUI_CurrentThemeName
end

function EterniumUI:ListThemes()
    return table.clone(EterniumUI_ThemeNames)
end

function EterniumUI:RegisterTheme(name, colors, base)
    if EterniumUI_Destroyed then return false, "Library was destroyed" end
    if type(name) ~= "string" or type(colors) ~= "table" then return false, "Expected a theme name and a table of colors" end
    name = name:gsub("^%s+", ""):gsub("%s+$", "")
    if name == "" or #name > 80 then return false, "Invalid theme name" end
    local key = name:lower()
    local existing = EterniumUI_ThemeAliases[key]
    if existing and not EterniumUI_CustomThemes[existing] then return false, "A built-in theme or alias already uses this name" end
    if existing then name = existing end
    local baseName = type(base) == "string" and (EterniumUI_ThemeAliases[base:lower()] or base) or "Default"
    local parent = EterniumUI_Themes[baseName]
    if not parent then return false, "Unknown base theme" end
    local result = {}
    for k, v in pairs(parent) do result[k] = v end
    for k, v in pairs(colors) do
        if EterniumUI_Themes.Default[k] == nil then return false, "Unknown theme field: " .. tostring(k) end
        if typeof(v) ~= typeof(EterniumUI_Themes.Default[k]) then return false, "Invalid value for theme field: " .. tostring(k) end
        if type(v) == "number" and (v ~= v or v < 0 or v > 100) then return false, "Invalid radius: " .. tostring(k) end
        result[k] = v
    end
    if colors.Accent and colors.AccentDim == nil then
        result.AccentDim = Color3.new(colors.Accent.R * 0.75, colors.Accent.G * 0.75, colors.Accent.B * 0.75)
    end
    if not EterniumUI_CustomThemes[name] then table.insert(EterniumUI_ThemeNames, name) end
    EterniumUI_CustomThemes[name] = true
    EterniumUI_Themes[name] = result
    EterniumUI_ThemeAliases[key] = name
    for _, fn in ipairs(EterniumUI_ThemeListListeners) do pcall(fn, table.clone(EterniumUI_ThemeNames)) end
    if EterniumUI_CurrentThemeName == name then EterniumUI_ApplyThemeAndRepaint(name) end
    return true
end

function EterniumUI:SetAccent(color)
    if EterniumUI_Destroyed then return false, "Library was destroyed" end
    return EterniumUI_SetAccentColor(color)
end

EterniumUI.Compat = {
    files = (writefile and readfile and isfile) and true or false,
    folders = (makefolder and isfolder) and true or false,
    list = listfiles and true or false,
    hui = gethui and true or false,
    protect = protectgui and true or false,
    http = request and true or false,
    hooks = hookmetamethod and true or false,
}

local EterniumUI_DefaultLogoData = "iVBORw0KGgoAAAANSUhEUgAAAQsAAAE6CAYAAAABc3daAAAACXBIWXMAAAsTAAALEwEAmpwYAAAAAXNSR0IArs4c6QAAAARnQU1BAACxjwv8YQUAAAAOdEVYdFNvZnR3YXJlAEZpZ21hnrGWYwAABWpJREFUeAHt3NFRI0cUQNGWi3/IYJWBCWlDWWdiZ+AUnIGdgTORh7XGKyiJvawRmpHOqepqSRR/cKv7IbTZTQbAd/w0AAKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxAJK7waV92Ww2vwxYOCcLIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELILkbwFXZ7XbbaXuY1rx/Ong87182m81v4w3EAlbgSADux/MAzI8fxpmIBVzIFID5l3u7X/fjeRAO94sTC3hnr1wDnjyObyeAs50CzkEsIDhxCtiOD7wGXJpYcLPWdg24NLHg6py4BrwMw1WfAs5BLFiN/UlgO/699x9eAx72r43hFHA2YsFinIjB/NxJ4MLEgg9zcD0QgxUSC97NkRg8HjwXg5UTCzIxuG1iwX9exODw/wnEALG4Jd+JwXbAK8TiiuxjMC8x4F2JxYqciMHhgrMRiwURA5ZMLC7v8xSJz0MMWDixuLztgBXwGZxAIhZAIhZAIhZAIhZAIhZAIhZAIhZAIhZAIhZAIhZAIhZAIhZAIhZAIhZAIhZAIhZAIhZAIhZAIhZAIhZAIhZAIhZAIhZAIhZAIhZAIhZAIhZAIhZAIhZAIhZAIhZAIhZAIhZAIhZAIhZAIhZAIhZAIhZAIhZAIhZAcje4tF/3Cz7SX+ONxOLy/t5sNn8MWDjXECARCyARCyARCyARCyARCyARCyARCyARCyARCyARCyARCyARCyARCyARCyARCyARCyARCyARCyARCyARCyARCyARCyARCyARCyARCyARCyARCyARCyARCyARCyARCyARCyARCyARCyARCyARCyARCyARCyARCyARCyC5GwAHdrvddtoepvU4rftpfX0uFnBDphA8RWC7X5/2++Fr21PfKxZwJfYhmE8ET/scg3nNX/8hYgEr8EoIDl/74RAUYgELsJ8TzOt+PD8RPK2zhqAQCzizUwPD8e1EsB0rIBbwPxyE4Gk/djXYjishFnDCuQeGayMW3KQlDAzXRiy4Si8GhsfeTyAEbyQWrM61DAzXRixYlFsaGK6NWPBhXrzV+NjAcDtYLLHgXRgYXj+xIHllYCgEN0IsODUwnJc5AV+JxZXzlwPei1is2JGB4c8jfjYBvJVYLJSBIUuzmX4od4NL+n1afw4hYOHEAkh8ujeQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQ/APUH6mCV+sc5wAAAABJRU5ErkJggg=="

local function EterniumUI_DecodeLogo(value)
    local alphabet = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
    local bytes, accumulator, bits = {}, 0, 0
    for i = 1, #value do
        local character = value:sub(i, i)
        if character == "=" then break end
        local index = alphabet:find(character, 1, true)
        if not index then return nil end
        accumulator = accumulator * 64 + index - 1
        bits = bits + 6
        if bits >= 8 then
            bits = bits - 8
            local divisor = 2 ^ bits
            table.insert(bytes, string.char(math.floor(accumulator / divisor)))
            accumulator = accumulator % divisor
        end
    end
    return table.concat(bytes)
end

local function EterniumUI_SetLogoAsset(asset)
    if type(asset) ~= "string" or asset == "" then return false end
    EterniumUI_LogoAsset = asset
    for owner, callback in pairs(EterniumUI_LogoWatchers) do
        if owner.Parent then EterniumUI_SafeCall(callback, asset) end
    end
    table.clear(EterniumUI_LogoWatchers)
    return true
end

local function EterniumUI_CancelTask(pending)
    if not pending then return end
    if type(pending) == "thread" and (pending == coroutine.running() or coroutine.status(pending) ~= "suspended") then return end
    pcall(task.cancel, pending)
end

local function EterniumUI_CancelLogoTask()
    local pending = EterniumUI_LogoTask
    EterniumUI_LogoTask = nil
    EterniumUI_CancelTask(pending)
end

local function EterniumUI_LoadLogo(options)
    local supplied = options.LogoAsset
    if type(supplied) == "number" then supplied = "rbxassetid://" .. tostring(supplied) end
    if type(supplied) == "string" and supplied ~= "" then
        EterniumUI_LogoRequest = EterniumUI_LogoRequest + 1
        EterniumUI_CancelLogoTask()
        EterniumUI_LogoLoading = false
        EterniumUI_SetLogoAsset(supplied)
        return
    end
    if options.LoadLogo == false or EterniumUI_LogoAsset or EterniumUI_LogoLoading then return end
    local customAsset = type(getcustomasset) == "function" and getcustomasset or
        (type(getsynasset) == "function" and getsynasset or nil)
    if not customAsset or type(isfile) ~= "function" then return end
    local url = "eazyui-embedded-logo"
    local maxBytes = math.clamp(tonumber(options.LogoMaxBytes) or 4 * 1024 * 1024, 1024, 16 * 1024 * 1024)
    local hash = 0
    for i = 1, #url do hash = (hash * 131 + string.byte(url, i)) % 2147483647 end
    local filename = type(options.LogoCacheFile) == "string" and options.LogoCacheFile ~= "" and options.LogoCacheFile or
        ("eazyui_logo_" .. tostring(hash) .. ".png")
    local cached, existing = pcall(function()
        if isfile(filename) then return customAsset(filename) end
    end)
    if cached and type(existing) == "string" and existing ~= "" then
        EterniumUI_SetLogoAsset(existing)
        return
    end
    if type(writefile) ~= "function" then return end
    EterniumUI_LogoRequest = EterniumUI_LogoRequest + 1
    local requestId = EterniumUI_LogoRequest
    EterniumUI_LogoLoading = true
    EterniumUI_LogoTask = task.defer(function()
        if EterniumUI_Destroyed or requestId ~= EterniumUI_LogoRequest then return end
        local ok, result = pcall(function()
            local data
            local data = EterniumUI_DecodeLogo(EterniumUI_DefaultLogoData)
            if type(data) ~= "string" or data:sub(1, 8) ~= string.char(137, 80, 78, 71, 13, 10, 26, 10) then
                error("The logo response is not a PNG image")
            end
            if #data > maxBytes then error("The logo exceeds the configured size limit") end
            if EterniumUI_Destroyed or requestId ~= EterniumUI_LogoRequest then return nil end
            writefile(filename, data)
            return customAsset(filename)
        end)
        if EterniumUI_Destroyed or requestId ~= EterniumUI_LogoRequest then return end
        EterniumUI_LogoTask = nil
        EterniumUI_LogoLoading = false
        if ok and EterniumUI_SetLogoAsset(result) then return end
        table.clear(EterniumUI_LogoWatchers)

    end)
end

local function EterniumUI_CreateLogo(parent, size, color)
    local root = Instance.new("Frame")
    root.Name = "EterniumUI_Logo"
    root.Size = UDim2.fromOffset(size, size)
    root.BackgroundTransparency = 1
    root.Parent = parent
    local mark = Instance.new("Frame")
    mark.Name = "EterniumUI_LogoFallback"
    mark.AnchorPoint = Vector2.new(0.5, 0.5)
    mark.Position = UDim2.fromScale(0.5, 0.5)
    mark.Size = UDim2.fromScale(0.85, 1)
    mark.BackgroundTransparency = 1
    mark.Parent = root
    local bars = {}
    local function bar(x, y, w, h)
        local part = Instance.new("Frame")
        part.Position = UDim2.fromScale(x, y)
        part.Size = UDim2.fromScale(w, h)
        part.BorderSizePixel = 0
        part.Parent = mark
        table.insert(bars, part)
    end
    bar(0, 0, 0.36, 1)
    bar(0, 0, 1, 0.233)
    bar(0, 0.425, 0.95, 0.22)
    bar(0, 0.77, 1, 0.23)
    local image = Instance.new("ImageLabel")
    image.Name = "EterniumUI_LogoImage"
    image.Size = UDim2.fromScale(1, 1)
    image.BackgroundTransparency = 1
    image.ScaleType = Enum.ScaleType.Fit
    image.Active = false
    image.Image = ""
    image.Visible = false
    image.Parent = root
    local function repaint()
        local shade = color()
        image.ImageColor3 = shade
        for _, part in ipairs(bars) do part.BackgroundColor3 = shade end
    end
    repaint()
    EterniumUI_Paint(repaint, root)
    local fetchConnection
    local function setImage(asset)
        if not image.Parent then return end
        if fetchConnection then fetchConnection:Disconnect(); fetchConnection = nil end
        mark.Visible = false
        image.Image = asset
        image.Visible = true
        if asset:match("^rbxassetid://%d+$") then
            pcall(function()
                local provider = game:GetService("ContentProvider")
                local function updateStatus(status)
                    if not image.Parent or image.Image ~= asset then return end
                    if status == Enum.AssetFetchStatus.Failure then
                        image.Visible = false
                        mark.Visible = true
                    else
                        mark.Visible = false
                        image.Visible = true
                    end
                end
                fetchConnection = provider:GetAssetFetchStatusChangedSignal(asset):Connect(updateStatus)
                updateStatus(provider:GetAssetFetchStatus(asset))
            end)
        end
    end
    if EterniumUI_LogoAsset then
        setImage(EterniumUI_LogoAsset)
    elseif EterniumUI_LogoLoading then
        EterniumUI_LogoWatchers[root] = setImage
    end
    root.Destroying:Connect(function()
        if fetchConnection then fetchConnection:Disconnect(); fetchConnection = nil end
        EterniumUI_LogoWatchers[root] = nil
        EterniumUI_ClearPaintersFor(root)
    end)
    return root
end

local _ICON_LICENSE = [=[
MIT License
Copyright (c) 2025 Footages
Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:
The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.
THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
]=]

local EterniumUI_IconSets = { lucide = {
    ["house"] = "rbxassetid://98755624629571",
    ["crosshair"] = "rbxassetid://134242818164054",
    ["palette"] = "rbxassetid://86350350950064",
    ["eye"] = "rbxassetid://100033680381365",
    ["trending-up"] = "rbxassetid://81819858538839",
    ["zap"] = "rbxassetid://130551565616516",
    ["navigation"] = "rbxassetid://79308213542922",
    ["users"] = "rbxassetid://115398113982385",
    ["globe"] = "rbxassetid://114238209622913",
    ["star"] = "rbxassetid://136141469398409",
    ["sliders-horizontal"] = "rbxassetid://85538382643347",
    ["sliders"] = "rbxassetid://85538382643347",
    ["info"] = "rbxassetid://124560466474914",
}, phosphor = {} }
local EterniumUI_IconAliases = {
    home = "house", edit = "pencil", refresh = "refresh-cw", sliders = "sliders-horizontal",
    warning = "triangle-alert", unlock = "lock-open", error = "circle-x", success = "circle-check",
}
local EterniumUI_IconState, EterniumUI_IconTask = "idle", nil
local EterniumUI_IconWatchers = setmetatable({}, { __mode = "k" })

local function EterniumUI_ResolveIcon(icon)
    if type(icon) == "string" then
        if icon:match("^rbxassetid://%d+$") then return icon end
        local set, name = icon:match("^(%w+):(.+)$")
        set, name = (set or "lucide"):lower(), (name or icon):lower():gsub(" ", "-")
        local iconSet = EterniumUI_IconSets[set]
        if not iconSet then return nil end
        local asset = iconSet[name]
        if not asset and set == "lucide" then
            local alias = EterniumUI_IconAliases[name]
            asset = alias and iconSet[alias] or nil
        end
        return asset
    elseif type(icon) == "number" then
        return "rbxassetid://" .. tostring(icon)
    end
    return nil
end

local function EterniumUI_SetIconImage(image, icon)
    local asset = EterniumUI_ResolveIcon(icon)
    image.Image = asset or ""
    local placeholder = image:FindFirstChild("EterniumUI_IconPlaceholder")
    if asset then
        image.BackgroundTransparency = 1
        if placeholder then placeholder:Destroy() end
    else
        image.BackgroundColor3 = EterniumUI_Theme.TextDim
        image.BackgroundTransparency = 0.7
        if not placeholder then
            placeholder = Instance.new("UICorner")
            placeholder.Name = "EterniumUI_IconPlaceholder"
            placeholder.CornerRadius = UDim.new(0, 3)
            placeholder.Parent = image
        end
    end
    if EterniumUI_IconState == "loading" and type(icon) == "string" and not icon:match("^rbxassetid://%d+$") then
        EterniumUI_IconWatchers[image] = icon
    else
        EterniumUI_IconWatchers[image] = nil
    end
end

local function EterniumUI_LoadIconList()
    EterniumUI_IconState = "ready"
end

local function EterniumUI_CreateIcon(parent, icon, size)
    local img = Instance.new("ImageLabel")
    img.BackgroundTransparency = 1
    img.Size = UDim2.fromOffset(size or 16, size or 16)
    img.ScaleType = Enum.ScaleType.Fit
    img.Parent = parent
    if type(icon) == "string" and not icon:match("^rbxassetid://%d+$") then EterniumUI_LoadIconList() end
    EterniumUI_SetIconImage(img, icon)
    if icon == "chevron-down" or icon == "search" then
        local fallback = Instance.new("Frame")
        fallback.Name = "EterniumUI_IconFallback"
        fallback.Size = UDim2.fromScale(1, 1)
        fallback.BackgroundTransparency = 1
        fallback.BorderSizePixel = 0
        fallback.Active = false
        fallback.Parent = img
        local parts = {}
        local function part(x, y, width, height, rotation)
            local stroke = Instance.new("Frame")
            stroke.AnchorPoint = Vector2.new(0.5, 0.5)
            stroke.Position = UDim2.new(0.5, x, 0.5, y)
            stroke.Size = UDim2.fromOffset(width, height)
            stroke.Rotation = rotation
            stroke.BorderSizePixel = 0
            stroke.Active = false
            stroke.Parent = fallback
            table.insert(parts, stroke)
        end
        local ringStroke
        if icon == "chevron-down" then
            part(-2.3, 0, 6, 1.5, 45)
            part(2.3, 0, 6, 1.5, -45)
        else
            local ring = Instance.new("Frame")
            ring.Position = UDim2.fromOffset(1, 1)
            ring.Size = UDim2.fromOffset(9, 9)
            ring.BackgroundTransparency = 1
            ring.BorderSizePixel = 0
            ring.Active = false
            ring.Parent = fallback
            local corner = Instance.new("UICorner")
            corner.CornerRadius = UDim.new(1, 0)
            corner.Parent = ring
            ringStroke = Instance.new("UIStroke")
            ringStroke.Thickness = 1.5
            ringStroke.Parent = ring
            part(3.7, 3.7, 5, 1.5, 45)
        end
        local function syncFallback()
            local show = img.Image == ""
            fallback.Visible = show
            if show and img.BackgroundTransparency ~= 1 then img.BackgroundTransparency = 1 end
            local color = img.ImageColor3 or EterniumUI_Theme.TextDim
            for _, stroke in ipairs(parts) do stroke.BackgroundColor3 = color end
            if ringStroke then ringStroke.Color = color end
        end
        img:GetPropertyChangedSignal("Image"):Connect(syncFallback)
        img:GetPropertyChangedSignal("ImageColor3"):Connect(syncFallback)
        img:GetPropertyChangedSignal("BackgroundTransparency"):Connect(function()
            if img.Image == "" and img.BackgroundTransparency ~= 1 then img.BackgroundTransparency = 1 end
        end)
        syncFallback()
    end
    if EterniumUI_IconWatchers[img] then
        img.Destroying:Connect(function() EterniumUI_IconWatchers[img] = nil end)
    end
    return img
end

local EterniumUI_Visual = {
    RowInset = 14,
    RowHeight = 52,
    ControlText = 14,
    DetailText = 12,
    SectionHeight = 44,
    SectionPadding = 4,
}
local EterniumUI_TITLEBAR_HEIGHT = 54
local EterniumUI_NOTIFY_WIDTH = 300
local EterniumUI_ConfigFolder = "EazyUI_Configs"

local function EterniumUI_KeyFilePath(configId)
    local safeId = tostring(configId or "global"):gsub("[^%w%-_]", "_")
    return "eazyui_key_" .. safeId .. ".json"
end

local function EterniumUI_RandName(base)
    return base .. "_" .. tostring(math.random(10000000, 99999999))
end

local function EterniumUI_GuiParent()
    if type(gethui) == "function" then
        local ok, parent = pcall(gethui)
        if ok and parent then return parent end
    end
    local playerGui
    pcall(function()
        local player = game:GetService("Players").LocalPlayer
        if player then playerGui = player:FindFirstChildOfClass("PlayerGui") or player:WaitForChild("PlayerGui") end
    end)
    return playerGui or CoreGui
end

local function EterniumUI_InitGui(gui, order)
    gui.DisplayOrder = 1000 + order
    local applied = pcall(function() gui.OnTopOfCoreBlur = true end)
    if applied then
        local readable, value = pcall(function() return gui.OnTopOfCoreBlur end)
        if readable and value == false then applied = false end
    end
    if not applied and type(sethiddenproperty) == "function" then
        applied = pcall(sethiddenproperty, gui, "OnTopOfCoreBlur", true)
        if applied and type(gethiddenproperty) == "function" then
            local readable, value = pcall(gethiddenproperty, gui, "OnTopOfCoreBlur")
            if readable and value == false then applied = false end
        end
    end
    if not applied and type(setscriptable) == "function" and type(isscriptable) == "function" then
        local known, previous = pcall(isscriptable, gui, "OnTopOfCoreBlur")
        if known and type(previous) == "boolean" then
            local opened = pcall(setscriptable, gui, "OnTopOfCoreBlur", true)
            if opened then pcall(function() gui.OnTopOfCoreBlur = true end) end
            pcall(setscriptable, gui, "OnTopOfCoreBlur", previous)
        end
    end
    gui.Parent = EterniumUI_GuiParent()
    if protectgui then pcall(function() protectgui(gui) end) end
end

local function EterniumUI_Clamp(v, lo, hi) return math.clamp(v, lo, hi) end
local function EterniumUI_ResponsiveMinimum(base, available)
    return math.min(base, available, math.max(1, available - 96))
end

local function EterniumUI_Snap(v, minimum, maximum, step)
    v = EterniumUI_Clamp(tonumber(v) or minimum, minimum, maximum)
    if step <= 0 then return v end
    local snapped = minimum + math.floor((v - minimum) / step + 0.5) * step
    return EterniumUI_Clamp(snapped, minimum, maximum)
end

local function EterniumUI_NumberPrecision(number)
    local decimals, scaled = 0, math.abs(number)
    while decimals < 15 do
        local difference = math.abs(scaled - math.floor(scaled + 0.5))
        local tolerance = math.max(1, scaled) * 0.000000000000002
        if difference <= tolerance and (scaled == 0 or scaled >= 0.5) then break end
        decimals = decimals + 1
        scaled = scaled * 10
    end
    return decimals
end

local function EterniumUI_FormatStep(value, step)
    local decimals = math.max(EterniumUI_NumberPrecision(step), EterniumUI_NumberPrecision(value))
    local text = string.format("%." .. decimals .. "f", value)
    if value ~= 0 and tonumber(text) == 0 then return string.format("%.15g", value) end
    return text
end

local EterniumUI_SearchParents = {}
local EterniumUI_SearchRefresh = {}
local EterniumUI_SearchAccents = {
    ["á"] = "a", ["à"] = "a", ["â"] = "a", ["ã"] = "a", ["ä"] = "a", ["Á"] = "a", ["À"] = "a", ["Â"] = "a", ["Ã"] = "a", ["Ä"] = "a",
    ["é"] = "e", ["è"] = "e", ["ê"] = "e", ["ë"] = "e", ["É"] = "e", ["È"] = "e", ["Ê"] = "e", ["Ë"] = "e",
    ["í"] = "i", ["ì"] = "i", ["î"] = "i", ["ï"] = "i", ["Í"] = "i", ["Ì"] = "i", ["Î"] = "i", ["Ï"] = "i",
    ["ó"] = "o", ["ò"] = "o", ["ô"] = "o", ["õ"] = "o", ["ö"] = "o", ["Ó"] = "o", ["Ò"] = "o", ["Ô"] = "o", ["Õ"] = "o", ["Ö"] = "o",
    ["ú"] = "u", ["ù"] = "u", ["û"] = "u", ["ü"] = "u", ["Ú"] = "u", ["Ù"] = "u", ["Û"] = "u", ["Ü"] = "u",
    ["ç"] = "c", ["Ç"] = "c", ["ñ"] = "n", ["Ñ"] = "n",
}
local function EterniumUI_SearchText(value)
    local text = tostring(value or ""):lower()
    return (text:gsub("[\194-\244][\128-\191]*", function(c) return EterniumUI_SearchAccents[c] or c end))
end
local EterniumUI_UpperAccents = {
    ["á"] = "Á", ["à"] = "À", ["â"] = "Â", ["ã"] = "Ã", ["ä"] = "Ä", ["ç"] = "Ç",
    ["é"] = "É", ["è"] = "È", ["ê"] = "Ê", ["ë"] = "Ë", ["í"] = "Í", ["ì"] = "Ì", ["î"] = "Î", ["ï"] = "Ï",
    ["ó"] = "Ó", ["ò"] = "Ò", ["ô"] = "Ô", ["õ"] = "Õ", ["ö"] = "Ö", ["ñ"] = "Ñ",
    ["ú"] = "Ú", ["ù"] = "Ù", ["û"] = "Û", ["ü"] = "Ü",
}
local function EterniumUI_Upper(value)
    return (tostring(value or ""):upper():gsub("[\194-\244][\128-\191]*", function(c) return EterniumUI_UpperAccents[c] or c end))
end
local function EterniumUI_SetSearchText(row, title, description, originalTitle, originalDescription)
    if not row then return end
    local displayTitle, displayDescription = tostring(title or ""), tostring(description or "")
    local previousTitle, previousDescription = row:GetAttribute("EterniumUI_SearchTitle"), row:GetAttribute("EterniumUI_SearchDescription")
    row:SetAttribute("EterniumUI_SearchTitle", displayTitle)
    row:SetAttribute("EterniumUI_SearchDescription", displayDescription)
    local text = displayTitle .. " " .. displayDescription .. " " .. EterniumUI_SearchOriginal(originalTitle) .. " " .. EterniumUI_SearchOriginal(originalDescription)
    if row:GetAttribute("EterniumUI_SearchText") == text and previousTitle == displayTitle and previousDescription == displayDescription then return end
    row:SetAttribute("EterniumUI_SearchText", text)
    row:SetAttribute("EterniumUI_SearchFolded", EterniumUI_SearchText(text))
    local refresh = EterniumUI_SearchRefresh[row]
    if refresh then refresh() end
end
local function EterniumUI_LayoutChild(parent, child, skipSearch)
    local order = (parent:GetAttribute("EterniumUI_LayoutOrder") or 0) + 1
    parent:SetAttribute("EterniumUI_LayoutOrder", order)
    child.LayoutOrder = order
    child.Parent = parent
    local register = EterniumUI_SearchParents[parent]
    if register and not skipSearch then register(child) end
end

local function EterniumUI_Normalize(a, b)
    if type(a) == "string" then
        b = type(b) == "table" and b or {}
        b.Title = b.Title or a
        return b
    end
    return type(a) == "table" and a or {}
end

local EterniumUI_Environment
local function EterniumUI_TryEnvironment(candidate)
    if type(candidate) ~= "table" then return false end
    local ok = pcall(function()
        if type(candidate.EazyUIInstances) ~= "table" then candidate.EazyUIInstances = {} end
        candidate.EazyUI = candidate.EazyUI
    end)
    if ok then EterniumUI_Environment = candidate end
    return ok
end
pcall(function() if type(getgenv) == "function" then EterniumUI_TryEnvironment(getgenv()) end end)
if not EterniumUI_Environment then pcall(function() EterniumUI_TryEnvironment(shared) end) end
if not EterniumUI_Environment then pcall(function() EterniumUI_TryEnvironment(_G) end) end
EterniumUI.Compat.instances = EterniumUI_Environment ~= nil
local EterniumUI_PreviousInstance = EterniumUI_Environment and EterniumUI_Environment.EazyUI or nil
local EterniumUI_InstanceRegistry
if EterniumUI_Environment then
    EterniumUI_InstanceRegistry = EterniumUI_Environment.EazyUIInstances
    if EterniumUI_PreviousInstance then
        local found = false
        for _, instance in ipairs(EterniumUI_InstanceRegistry) do if instance == EterniumUI_PreviousInstance then found = true; break end end
        if not found then table.insert(EterniumUI_InstanceRegistry, EterniumUI_PreviousInstance) end
    end
end
local EterniumUI_InstancePrepared = false
local function EterniumUI_PrepareInstance(allowMultiple)
    if EterniumUI_InstancePrepared then return 0 end
    EterniumUI_InstancePrepared = true
    local previous = {}
    if EterniumUI_InstanceRegistry then
        for _, instance in ipairs(EterniumUI_InstanceRegistry) do
            if instance ~= EterniumUI and type(instance) == "table" and type(instance.Destroy) == "function" then table.insert(previous, instance) end
        end
    elseif EterniumUI_PreviousInstance and EterniumUI_PreviousInstance ~= EterniumUI then
        table.insert(previous, EterniumUI_PreviousInstance)
    end
    if not allowMultiple then
        local failures = {}
        for _, instance in ipairs(previous) do
            local ok, result, reason = pcall(instance.Destroy, instance)
            local failure
            if not ok then
                failure = tostring(result)
            elseif result == false then
                failure = tostring(reason or "Cleanup is already in progress")
            elseif EterniumUI_InstanceRegistry then
                local tracked = false
                for _, registered in ipairs(EterniumUI_InstanceRegistry) do
                    if registered == instance then tracked = true; break end
                end
                if tracked then
                    if result == true or type(instance._Windows) ~= "table" then
                        for i = #EterniumUI_InstanceRegistry, 1, -1 do
                            if EterniumUI_InstanceRegistry[i] == instance then table.remove(EterniumUI_InstanceRegistry, i) end
                        end
                    else
                        failure = "Previous execution did not confirm cleanup and remains registered"
                    end
                end
            end
            if failure then

                table.insert(failures, failure)
            end
        end
        pcall(function()
            if EterniumUI_Environment and EterniumUI_Environment.EazyUI == nil then EterniumUI_Environment.EazyUI = EterniumUI end
        end)
        EterniumUI_PreviousInstance = nil
        if #failures > 0 then
            EterniumUI_InstancePrepared = false
            return 0, table.concat(failures, "; ")
        end
        return 0
    end
    EterniumUI_PreviousInstance = nil
    return #previous
end

local EterniumUI_Gui = Instance.new("ScreenGui")
EterniumUI_Gui.Name = EterniumUI_RandName("UI")
EterniumUI_Gui.ResetOnSpawn = false
EterniumUI_Gui.IgnoreGuiInset = true
EterniumUI_Gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
EterniumUI_InitGui(EterniumUI_Gui, 0)

EterniumUI_Notify.Gui = Instance.new("ScreenGui")
EterniumUI_Notify.Gui.Name = EterniumUI_RandName("Notify")
EterniumUI_Notify.Gui.ResetOnSpawn = false
EterniumUI_Notify.Gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
EterniumUI_InitGui(EterniumUI_Notify.Gui, 100)

EterniumUI_Notify.Container = Instance.new("Frame")
EterniumUI_Notify.Container.Size = UDim2.fromOffset(EterniumUI_NOTIFY_WIDTH, 600)
EterniumUI_Notify.Container.BackgroundTransparency = 1
EterniumUI_Notify.Container.Parent = EterniumUI_Notify.Gui

EterniumUI_Notify.Layout = Instance.new("UIListLayout")
EterniumUI_Notify.Layout.Padding = UDim.new(0, 8)
EterniumUI_Notify.Layout.Parent = EterniumUI_Notify.Container

function EterniumUI_Notify.UpdatePosition()
    local viewport = Vector2.new(1280, 720)
    pcall(function() viewport = workspace.CurrentCamera.ViewportSize end)
    EterniumUI_NOTIFY_WIDTH = math.min(300, math.max(1, viewport.X - 32))
    EterniumUI_Notify.Container.Size = UDim2.new(0, EterniumUI_NOTIFY_WIDTH, 1, -40)
    for _, entry in ipairs(EterniumUI_Notify.Visible) do
        if not entry.closed and entry.holder and entry.holder.Parent then
            if entry.resize then
                entry.resize(EterniumUI_NOTIFY_WIDTH)
            else
                entry.holder.Size = UDim2.fromOffset(EterniumUI_NOTIFY_WIDTH, entry.height)
                if entry.card then entry.card.Size = UDim2.fromOffset(EterniumUI_NOTIFY_WIDTH, entry.height) end
            end
        end
    end
    local insetY = 0
    pcall(function()
        local top, bottom = GuiService:GetGuiInset()
        insetY = (top and top.Y or 0) + (bottom and bottom.Y or 0)
    end)
    local available = math.max(1, viewport.Y - insetY - 40)
    local function usedHeight()
        local height = 0
        for _, entry in ipairs(EterniumUI_Notify.Visible) do height = height + entry.height + 8 end
        return height
    end
    while #EterniumUI_Notify.Visible > 1 and usedHeight() - 8 > available do
        local oldest = EterniumUI_Notify.Visible[1]
        if oldest and oldest.destroy then oldest.destroy("Overflow") else break end
        if EterniumUI_Destroyed then break end
    end
    local pos = EterniumUI_Notify.Position
    if pos == "BottomRight" then
        EterniumUI_Notify.Container.AnchorPoint = Vector2.new(1, 1)
        EterniumUI_Notify.Container.Position = UDim2.new(1, -20, 1, -20)
        EterniumUI_Notify.Layout.VerticalAlignment = Enum.VerticalAlignment.Bottom
        EterniumUI_Notify.Layout.HorizontalAlignment = Enum.HorizontalAlignment.Right
    elseif pos == "BottomLeft" then
        EterniumUI_Notify.Container.AnchorPoint = Vector2.new(0, 1)
        EterniumUI_Notify.Container.Position = UDim2.new(0, 20, 1, -20)
        EterniumUI_Notify.Layout.VerticalAlignment = Enum.VerticalAlignment.Bottom
        EterniumUI_Notify.Layout.HorizontalAlignment = Enum.HorizontalAlignment.Left
    elseif pos == "TopRight" then
        EterniumUI_Notify.Container.AnchorPoint = Vector2.new(1, 0)
        EterniumUI_Notify.Container.Position = UDim2.new(1, -20, 0, 20)
        EterniumUI_Notify.Layout.VerticalAlignment = Enum.VerticalAlignment.Top
        EterniumUI_Notify.Layout.HorizontalAlignment = Enum.HorizontalAlignment.Right
    elseif pos == "TopLeft" then
        EterniumUI_Notify.Container.AnchorPoint = Vector2.new(0, 0)
        EterniumUI_Notify.Container.Position = UDim2.new(0, 20, 0, 20)
        EterniumUI_Notify.Layout.VerticalAlignment = Enum.VerticalAlignment.Top
        EterniumUI_Notify.Layout.HorizontalAlignment = Enum.HorizontalAlignment.Left
    end
end
EterniumUI_OnLocaleChange(EterniumUI_Notify.UpdatePosition)
EterniumUI_Notify.UpdatePosition()

local function EterniumUI_AddStroke(parent, color, thickness, owner, colorProvider)
    local s = Instance.new("UIStroke")
    s.Color = colorProvider and colorProvider() or color or EterniumUI_Theme.Border
    local fixedColor = color and color ~= EterniumUI_Theme.Border and color or nil
    s.Thickness = thickness or 1
    local isTextObj = parent:IsA("TextBox") or parent:IsA("TextLabel") or parent:IsA("TextButton")
    s.ApplyStrokeMode = isTextObj and Enum.ApplyStrokeMode.Border or Enum.ApplyStrokeMode.Contextual
    s.Parent = parent
    table.insert(EterniumUI_StrokeSurf, s)
    s.Transparency = 0.72
    EterniumUI_Paint(function()
        if colorProvider then
            s.Color = colorProvider()
        elseif isTextObj and parent:IsA("TextBox") then
            if UserInputService:GetFocusedTextBox() ~= parent then s.Color = EterniumUI_Theme.Border end
        else
            s.Color = fixedColor or EterniumUI_Theme.Border
        end
    end, owner or parent)
    return s
end

local function EterniumUI_AddRadius(parent, radius, owner)
    local c = Instance.new("UICorner")
    local themeField = radius == "Window" and "RadiusWindow" or (radius == "Theme" and "Radius" or nil)
    c.CornerRadius = UDim.new(0, themeField and EterniumUI_Theme[themeField] or radius or EterniumUI_Theme.Radius)
    c.Parent = parent
    if themeField then
        EterniumUI_Paint(function() c.CornerRadius = UDim.new(0, EterniumUI_Theme[themeField]) end, owner or parent)
    end
    return c
end

local function EterniumUI_ApplyTransparency(t)
    EterniumUI_GlobalTransparency = EterniumUI_Clamp(t, 0, 0.9)
    for _, inst in ipairs(EterniumUI_TransSurf) do
        if inst.Parent then
            inst.BackgroundTransparency = EterniumUI_GlobalTransparency * (EterniumUI_TransFactors[inst] or 0.55)
        end
    end
    for _, s in ipairs(EterniumUI_StrokeSurf) do
        if s.Parent then
            s.Transparency = EterniumUI_Clamp(0.72 + EterniumUI_GlobalTransparency * 0.1, 0, 1)
        end
    end
    for _, window in ipairs(EterniumUI_Windows) do
        if window._refreshTabTransparency then window:_refreshTabTransparency() end
    end
end

local EterniumUI_DropdownPopup = Instance.new("Frame")
EterniumUI_DropdownPopup.Name = "EterniumUI_DropdownPopup"
EterniumUI_DropdownPopup.BackgroundColor3 = EterniumUI_Theme.Background
EterniumUI_DropdownPopup.BorderSizePixel = 0
EterniumUI_DropdownPopup.ClipsDescendants = true
EterniumUI_DropdownPopup.Visible = false
EterniumUI_DropdownPopup.ZIndex = 60
EterniumUI_DropdownPopup.Parent = EterniumUI_Gui
EterniumUI_AddStroke(EterniumUI_DropdownPopup, EterniumUI_Theme.Border)
EterniumUI_AddRadius(EterniumUI_DropdownPopup, "Theme")
EterniumUI_RegTrans(EterniumUI_DropdownPopup)
EterniumUI_Paint(function()
    EterniumUI_DropdownPopup.BackgroundColor3 = EterniumUI_Theme.Background
end)

local EterniumUI_DropdownList = Instance.new("ScrollingFrame")
EterniumUI_DropdownList.Size = UDim2.new(1, 0, 1, 0)
EterniumUI_DropdownList.BackgroundTransparency = 1
EterniumUI_DropdownList.ClipsDescendants = true
EterniumUI_DropdownList.ZIndex = 61
EterniumUI_DropdownList.ScrollBarThickness = 3
EterniumUI_DropdownList.ScrollBarImageColor3 = EterniumUI_Theme.BorderHover
EterniumUI_DropdownList.AutomaticCanvasSize = Enum.AutomaticSize.Y
EterniumUI_DropdownList.CanvasSize = UDim2.new(0, 0, 0, 0)
EterniumUI_DropdownList.Visible = false
EterniumUI_DropdownList.Parent = EterniumUI_DropdownPopup

local EterniumUI_DropdownLayout = Instance.new("UIListLayout")
EterniumUI_DropdownLayout.Padding = UDim.new(0, 0)
EterniumUI_DropdownLayout.SortOrder = Enum.SortOrder.LayoutOrder
EterniumUI_DropdownLayout.Parent = EterniumUI_DropdownList

local EterniumUI_DropdownPad = Instance.new("UIPadding")
EterniumUI_DropdownPad.PaddingTop = UDim.new(0, 4)
EterniumUI_DropdownPad.PaddingBottom = UDim.new(0, 4)
EterniumUI_DropdownPad.Parent = EterniumUI_DropdownList

local EterniumUI_DropdownCurrent = nil
local EterniumUI_DropdownTransition = { Version = 0, Tween = nil }
function EterniumUI_DropdownTransition.CancelTween()
    local tween = EterniumUI_DropdownTransition.Tween
    EterniumUI_DropdownTransition.Tween = nil
    if tween then pcall(function() tween:Cancel() end) end
end
function EterniumUI_DropdownTransition.HideBar()
    local state = EterniumUI_DropdownTransition.BarState
    if not state then
        state = { thickness = EterniumUI_DropdownList.ScrollBarThickness, transparency = EterniumUI_DropdownList.ScrollBarImageTransparency }
        EterniumUI_DropdownTransition.BarState = state
    else
        if EterniumUI_DropdownList.ScrollBarThickness ~= 0 then state.thickness = EterniumUI_DropdownList.ScrollBarThickness end
        if EterniumUI_DropdownList.ScrollBarImageTransparency ~= 1 then state.transparency = EterniumUI_DropdownList.ScrollBarImageTransparency end
    end
    EterniumUI_DropdownList.ScrollBarThickness = 0
    EterniumUI_DropdownList.ScrollBarImageTransparency = 1
end
function EterniumUI_DropdownTransition.RestoreBar()
    local state = EterniumUI_DropdownTransition.BarState
    if not state then return end
    EterniumUI_DropdownTransition.BarState = nil
    if EterniumUI_DropdownList.ScrollBarThickness ~= 0 then state.thickness = EterniumUI_DropdownList.ScrollBarThickness end
    if EterniumUI_DropdownList.ScrollBarImageTransparency ~= 1 then state.transparency = EterniumUI_DropdownList.ScrollBarImageTransparency end
    EterniumUI_DropdownList.ScrollBarThickness = state.thickness
    EterniumUI_DropdownList.ScrollBarImageTransparency = state.transparency
end
EterniumUI_Paint(function()
    EterniumUI_DropdownList.ScrollBarImageColor3 = EterniumUI_Theme.BorderHover
    if EterniumUI_DropdownCurrent and EterniumUI_DropdownCurrent.refreshTheme then EterniumUI_DropdownCurrent.refreshTheme() end
end, EterniumUI_DropdownPopup)
EterniumUI_OnLocaleChange(function()
    local search = EterniumUI_DropdownList:FindFirstChild("EterniumUI_DropdownSearch")
    if search then search.PlaceholderText = EterniumUI_Locale.Search end
    if EterniumUI_DropdownCurrent and EterniumUI_DropdownCurrent.refreshOptions then EterniumUI_DropdownCurrent.refreshOptions() end
end)

local function EterniumUI_CloseDropdown(immediate)
    local prev = EterniumUI_DropdownCurrent
    if not prev and not immediate then return end
    EterniumUI_DropdownCurrent = nil
    EterniumUI_DropdownTransition.Version = EterniumUI_DropdownTransition.Version + 1
    local version = EterniumUI_DropdownTransition.Version
    EterniumUI_DropdownTransition.CancelTween()
    EterniumUI_DropdownTransition.HideBar()
    if prev then
        prev.refreshOptions, prev.refreshTheme = nil, nil
        local focused = UserInputService:GetFocusedTextBox()
        if focused and focused:IsDescendantOf(EterniumUI_DropdownPopup) then focused:ReleaseFocus() end
        if prev.sign and prev.sign.Parent then
            EterniumUI_Animate(prev.sign, EterniumUI_Ease.Med, { Rotation = 0 }):Play()
        end
    end
    if immediate then
        EterniumUI_DropdownList.Visible = false
        EterniumUI_DropdownPopup.Visible = false
        return
    end
    local w = EterniumUI_DropdownPopup.Size.X.Offset
    local tween = EterniumUI_Animate(EterniumUI_DropdownPopup, TweenInfo.new(0.15, Enum.EasingStyle.Quint), { Size = UDim2.fromOffset(w, 0) })
    EterniumUI_DropdownTransition.Tween = tween
    tween.Completed:Connect(function(state)
        if state == Enum.PlaybackState.Completed and not EterniumUI_Destroyed and version == EterniumUI_DropdownTransition.Version and not EterniumUI_DropdownCurrent then
            EterniumUI_DropdownList.Visible = false
            EterniumUI_DropdownPopup.Visible = false
            if EterniumUI_DropdownTransition.Tween == tween then EterniumUI_DropdownTransition.Tween = nil end
        end
    end)
    tween:Play()
end

local function EterniumUI_OpenDropdown(entry)
    if not entry or not entry.trigger or not entry.trigger.Parent then return end
    if EterniumUI_DropdownCurrent == entry then
        EterniumUI_CloseDropdown()
        return
    end
    if EterniumUI_DropdownCurrent then
        if EterniumUI_DropdownCurrent.sign and EterniumUI_DropdownCurrent.sign.Parent then
            EterniumUI_Animate(EterniumUI_DropdownCurrent.sign, EterniumUI_Ease.Med, { Rotation = 0 }):Play()
        end
        EterniumUI_DropdownCurrent.refreshOptions, EterniumUI_DropdownCurrent.refreshTheme = nil, nil
    end
    EterniumUI_DropdownCurrent = entry
    EterniumUI_DropdownTransition.Version = EterniumUI_DropdownTransition.Version + 1
    local version = EterniumUI_DropdownTransition.Version
    EterniumUI_DropdownTransition.CancelTween()
    EterniumUI_DropdownTransition.HideBar()
    for _, child in ipairs(EterniumUI_DropdownList:GetChildren()) do
        if child:IsA("TextButton") or child:IsA("TextBox") then child:Destroy() end
    end
    local optionButtons = {}
    local searchBox
    local function filterOptions()
        local q = searchBox and EterniumUI_SearchText(searchBox.Text) or ""
        for _, data in ipairs(optionButtons) do
            local visible = true
            if q ~= "" then
                local display = data.btn.Text
                if not data.folded or data.foldedDisplay ~= display then
                    data.foldedDisplay = display
                    data.folded = EterniumUI_SearchText(EterniumUI_SearchOriginal(data.name) .. " " .. display)
                end
                visible = data.folded:find(q, 1, true) ~= nil
            end
            if data.btn.Visible ~= visible then data.btn.Visible = visible end
        end
        EterniumUI_DropdownList.CanvasPosition = Vector2.new(0, 0)
    end
    entry.refreshOptions = function()
        for _, data in ipairs(optionButtons) do
            local display = entry.getDisplay(data.value)
            data.btn.Text = display
            data.label.Text = display
            if data.image and entry.getImage then
                local ok, image = pcall(entry.getImage, data.value)
                if ok and type(image) == "string" and image ~= "" then data.image.Image = image end
            end
            data.folded, data.foldedDisplay = nil, nil
        end
        filterOptions()
    end
    local popupScale = math.clamp(tonumber(entry.windowFrame:GetAttribute("EterniumUI_Scale")) or 1, 0.1, 1.2)
    local function px(value) return math.max(1, math.floor(value * popupScale + 0.5)) end
    EterniumUI_DropdownPad.PaddingTop = UDim.new(0, px(4))
    EterniumUI_DropdownPad.PaddingBottom = UDim.new(0, px(4))
    local optionHeight = px(entry.optionHeight or (UserInputService.TouchEnabled and 40 or 30))
    if entry.searchable then
        local search = Instance.new("TextBox")
        search.Name = "EterniumUI_DropdownSearch"
        search.Size = UDim2.new(1, 0, 0, optionHeight)
        search.LayoutOrder = 0
        search.BackgroundColor3 = EterniumUI_Theme.Card
        search.BorderSizePixel = 0
        search.Text = ""
        search.PlaceholderText = EterniumUI_Locale.Search
        search.Font = EterniumUI_Brand.FontBody
        search.TextSize = px(13)
        search.TextColor3 = EterniumUI_Theme.Text
        search.PlaceholderColor3 = EterniumUI_Theme.TextDim
        search.TextXAlignment = Enum.TextXAlignment.Left
        search.ClearTextOnFocus = false
        search.ZIndex = 61
        search.Parent = EterniumUI_DropdownList
        searchBox = search
        local sp = Instance.new("UIPadding")
        sp.PaddingLeft = UDim.new(0, px(10))
        sp.Parent = search
        search:GetPropertyChangedSignal("Text"):Connect(filterOptions)
    end
    local values = entry.getValues()
    local function isSelected(v)
        local selected = entry.getValue()
        if type(selected) == "table" then
            for _, sv in ipairs(selected) do if sv == v then return true end end
            return false
        end
        return v == selected
    end
    entry.refreshTheme = function()
        if searchBox then
            searchBox.BackgroundColor3 = EterniumUI_Theme.Card
            searchBox.TextColor3 = EterniumUI_Theme.Text
            searchBox.PlaceholderColor3 = EterniumUI_Theme.TextDim
        end
        for _, data in ipairs(optionButtons) do
            local selected = isSelected(data.value)
            data.btn.TextColor3 = selected and EterniumUI_Theme.Accent or EterniumUI_Theme.Text
            data.label.TextColor3 = data.btn.TextColor3
            data.btn.BackgroundColor3 = EterniumUI_Theme.CardHover
            data.indicator.BackgroundColor3 = EterniumUI_Theme.Accent
            data.indicator.Visible = selected
        end
    end
    for index, v in ipairs(values) do
        local op = Instance.new("TextButton")
        op.LayoutOrder = index
        op.Size = UDim2.new(1, 0, 0, optionHeight)
        op.BackgroundTransparency = 1
        op.Text = entry.getDisplay(v)
        op.TextTransparency = 1
        op.Font = EterniumUI_Brand.FontBody
        op.TextSize = px(13)
        op.TextColor3 = isSelected(v) and EterniumUI_Theme.Accent or EterniumUI_Theme.Text
        op.TextXAlignment = Enum.TextXAlignment.Left
        op.TextTruncate = Enum.TextTruncate.AtEnd
        op.AutoButtonColor = false
        op.ZIndex = 61
        op.Parent = EterniumUI_DropdownList
        local optionImage
        local labelLeft = px(12)
        local labelRight = px(38)
        if entry.getImage or entry.loadImage then
            local imageSize = px(entry.optionImageSize or 32)
            optionImage = Instance.new("ImageLabel")
            optionImage.Name = "EterniumUI_OptionImage"
            optionImage.AnchorPoint = Vector2.new(0, 0.5)
            optionImage.Position = UDim2.new(0, px(8), 0.5, 0)
            optionImage.Size = UDim2.fromOffset(imageSize, imageSize)
            optionImage.BackgroundColor3 = EterniumUI_Theme.Background
            optionImage.BackgroundTransparency = 0
            optionImage.BorderSizePixel = 0
            optionImage.Image = ""
            optionImage.ScaleType = Enum.ScaleType.Crop
            optionImage.ZIndex = 62
            optionImage.Parent = op
            local imageCorner = Instance.new("UICorner")
            imageCorner.CornerRadius = UDim.new(1, 0)
            imageCorner.Parent = optionImage
            labelLeft = px(48)
            labelRight = px(74)
            if entry.getImage then
                local ok, image = pcall(entry.getImage, v)
                if ok and type(image) == "string" and image ~= "" then optionImage.Image = image end
            end
            if optionImage.Image == "" and entry.loadImage then
                task.spawn(function()
                    local ok, image = pcall(entry.loadImage, v)
                    if ok and type(image) == "string" and image ~= "" and optionImage.Parent and EterniumUI_DropdownCurrent == entry then
                        optionImage.Image = image
                    end
                end)
            end
        end
        local optionLabel = Instance.new("TextLabel")
        optionLabel.Name = "EterniumUI_OptionLabel"
        optionLabel.Position = UDim2.fromOffset(labelLeft, 0)
        optionLabel.Size = UDim2.new(1, -labelRight, 1, 0)
        optionLabel.BackgroundTransparency = 1
        optionLabel.Text = op.Text
        optionLabel.Font = op.Font
        optionLabel.TextSize = op.TextSize
        optionLabel.TextColor3 = op.TextColor3
        optionLabel.TextXAlignment = Enum.TextXAlignment.Left
        optionLabel.TextTruncate = Enum.TextTruncate.AtEnd
        optionLabel.ZIndex = 62
        optionLabel.Parent = op
        local selectedDot = Instance.new("Frame")
        selectedDot.Name = "EterniumUI_SelectedDot"
        selectedDot.AnchorPoint = Vector2.new(0.5, 0.5)
        selectedDot.Position = UDim2.new(1, -px(14), 0.5, 0)
        selectedDot.Size = UDim2.fromOffset(px(6), px(6))
        selectedDot.BackgroundColor3 = EterniumUI_Theme.Accent
        selectedDot.BorderSizePixel = 0
        selectedDot.Visible = isSelected(v)
        selectedDot.ZIndex = 62
        selectedDot.Parent = op
        EterniumUI_AddRadius(selectedDot, px(3))
        table.insert(optionButtons, { btn = op, label = optionLabel, image = optionImage, name = tostring(v), value = v, indicator = selectedDot })
        op.MouseEnter:Connect(function()
            EterniumUI_Animate(op, TweenInfo.new(0.1), { BackgroundTransparency = 0, BackgroundColor3 = EterniumUI_Theme.CardHover }):Play()
            if not isSelected(v) then
                EterniumUI_Animate(op, TweenInfo.new(0.1), { TextColor3 = EterniumUI_Theme.Text }):Play()
                EterniumUI_Animate(optionLabel, TweenInfo.new(0.1), { TextColor3 = EterniumUI_Theme.Text }):Play()
            end
        end)
        op.MouseLeave:Connect(function()
            local color = isSelected(v) and EterniumUI_Theme.Accent or EterniumUI_Theme.Text
            EterniumUI_Animate(op, TweenInfo.new(0.1), { TextColor3 = color, BackgroundTransparency = 1 }):Play()
            EterniumUI_Animate(optionLabel, TweenInfo.new(0.1), { TextColor3 = color }):Play()
        end)
        op.Activated:Connect(function()
            entry.pick(v)
            if not entry.multi then
                EterniumUI_CloseDropdown()
            else
                if entry.refreshTheme then entry.refreshTheme() end
            end
        end)
    end
    local trigPos = entry.trigger.AbsolutePosition
    local trigSize = entry.trigger.AbsoluteSize
    local guiPos = EterniumUI_Gui.AbsolutePosition
    local winPos = entry.windowFrame.AbsolutePosition
    local winSize = entry.windowFrame.AbsoluteSize
    local popH = math.min(#values * optionHeight + px(entry.searchable and (UserInputService.TouchEnabled and 48 or 38) or 8), px(240), math.max(8, winSize.Y - px(12)))
    local popW = math.min(math.max(px(entry.width or 160), trigSize.X), math.max(1, winSize.X - px(12)))
    local winX = winPos.X - guiPos.X
    local winY = winPos.Y - guiPos.Y
    local x = trigPos.X - guiPos.X + trigSize.X - popW
    local y = trigPos.Y - guiPos.Y + trigSize.Y + px(4)
    if y + popH > winY + winSize.Y - px(6) then
        y = trigPos.Y - guiPos.Y - popH - px(4)
    end
    x = EterniumUI_Clamp(x, winX + px(6), winX + winSize.X - popW - px(6))
    y = EterniumUI_Clamp(y, winY + px(6), winY + winSize.Y - popH - px(6))
    EterniumUI_DropdownList.CanvasPosition = Vector2.new(0, 0)
    EterniumUI_DropdownPopup.Position = UDim2.fromOffset(x, y)
    EterniumUI_DropdownList.Visible = true
    EterniumUI_DropdownPopup.Visible = true
    EterniumUI_DropdownPopup.Size = UDim2.fromOffset(popW, 0)
    if entry.sign then
        EterniumUI_Animate(entry.sign, EterniumUI_Ease.Med, { Rotation = 180 }):Play()
    end
    local tween = EterniumUI_Animate(EterniumUI_DropdownPopup, EterniumUI_Ease.Med, { Size = UDim2.fromOffset(popW, popH) })
    EterniumUI_DropdownTransition.Tween = tween
    tween.Completed:Connect(function(state)
        if EterniumUI_DropdownTransition.Tween == tween then
            EterniumUI_DropdownTransition.Tween = nil
            if state == Enum.PlaybackState.Completed and version == EterniumUI_DropdownTransition.Version and EterniumUI_DropdownCurrent == entry and EterniumUI_DropdownPopup.Visible then
                EterniumUI_DropdownTransition.RestoreBar()
            end
        end
    end)
    tween:Play()
end

EterniumUI_ConnectGlobal(UserInputService.InputBegan, function(input, processed)
    if not EterniumUI_DropdownCurrent then return end
    if input.KeyCode == Enum.KeyCode.Escape then
        EterniumUI_CloseDropdown()
        return
    end
    if EterniumUI_DropdownCurrent and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
        local current = EterniumUI_DropdownCurrent
        if not current.trigger or not current.trigger.Parent then
            EterniumUI_CloseDropdown(true)
            return
        end
        local pos = input.Position
        local popPos = EterniumUI_DropdownPopup.AbsolutePosition
        local popSize = EterniumUI_DropdownPopup.AbsoluteSize
        local inPopup = pos.X >= popPos.X and pos.X <= popPos.X + popSize.X and pos.Y >= popPos.Y and pos.Y <= popPos.Y + popSize.Y
        local trigPos = current.trigger.AbsolutePosition
        local trigSize = current.trigger.AbsoluteSize
        local inTrig = pos.X >= trigPos.X and pos.X <= trigPos.X + trigSize.X and pos.Y >= trigPos.Y and pos.Y <= trigPos.Y + trigSize.Y
        if not inPopup and not inTrig then
            EterniumUI_CloseDropdown()
        end
    end
end)

local function EterniumUI_ViewportUsable()
    local vp = Vector2.new(1280, 720)
    pcall(function() vp = workspace.CurrentCamera.ViewportSize end)
    local inset, bottom = Vector2.new(0, 0), Vector2.new(0, 0)
    pcall(function()
        local a, b = GuiService:GetGuiInset()
        inset, bottom = a or inset, b or bottom
    end)
    return Vector2.new(math.max(1, vp.X - inset.X - bottom.X), math.max(1, vp.Y - inset.Y - bottom.Y)), inset, bottom
end

local function EterniumUI_MobileViewport(usable)
    return UserInputService.TouchEnabled and (not UserInputService.MouseEnabled or math.min(usable.X, usable.Y) <= 600)
end

local function EterniumUI_AutoViewportScale(usable)
    if EterniumUI_MobileViewport(usable) or (math.min(usable.X, usable.Y) <= 420 and math.max(usable.X, usable.Y) <= 900) then return 0.85 end
    return 1
end

local function EterniumUI_ViewportMargin(usable, frame)
    if EterniumUI_AutoViewportScale(usable) >= 1 then return 24 end
    local padding = frame and math.max(0, tonumber(frame:GetAttribute("EterniumUI_ViewportPadding")) or 0) or 0
    local limit = math.max(8, math.min(usable.X, usable.Y) - 1)
    return math.min(math.max(24, padding * 2), limit)
end

local function EterniumUI_BaseLogicalSize(baseSize, autoScale)
    local widthFactor = autoScale < 1 and 0.95 or 1
    return Vector2.new(baseSize.X * widthFactor / autoScale, baseSize.Y / autoScale)
end

local function EterniumUI_RebaseDesiredSize(frame, autoScale, fallbackSize)
    local previous = tonumber(frame:GetAttribute("EterniumUI_AutoScaleFactor"))
    if previous and previous > 0 and previous ~= autoScale and frame:GetAttribute("EterniumUI_UserResized") then
        local ratio = previous / autoScale
        local width = tonumber(frame:GetAttribute("EterniumUI_DesiredWidth")) or (fallbackSize and fallbackSize.X.Offset)
        local height = tonumber(frame:GetAttribute("EterniumUI_DesiredHeight")) or (fallbackSize and fallbackSize.Y.Offset)
        if width then frame:SetAttribute("EterniumUI_DesiredWidth", width * ratio) end
        if height then frame:SetAttribute("EterniumUI_DesiredHeight", height * ratio) end
    end
    frame:SetAttribute("EterniumUI_AutoScaleFactor", autoScale)
end

local function EterniumUI_ApplyResponsiveScale(frame, baseSize)
    local usable, inset, bottom = EterniumUI_ViewportUsable()
    local margin = EterniumUI_ViewportMargin(usable, frame)
    local autoScale = EterniumUI_AutoViewportScale(usable)
    EterniumUI_RebaseDesiredSize(frame, autoScale, frame.Size)
    local scale = math.clamp(tonumber(frame:GetAttribute("EterniumUI_UserScale")) or 1, 0.8, 1.2) * autoScale
    local maxW, maxH = math.max(1, (usable.X - margin) / scale), math.max(1, (usable.Y - margin) / scale)
    local base = EterniumUI_BaseLogicalSize(baseSize, autoScale)
    local desiredW = frame:GetAttribute("EterniumUI_UserResized") and (frame:GetAttribute("EterniumUI_DesiredWidth") or frame.Size.X.Offset) or base.X
    local desiredH = frame:GetAttribute("EterniumUI_UserResized") and (frame:GetAttribute("EterniumUI_DesiredHeight") or frame.Size.Y.Offset) or base.Y
    frame.Size = UDim2.fromOffset(math.min(math.max(1, desiredW), maxW), math.min(math.max(1, desiredH), maxH))
    local scaler = frame:FindFirstChild("EterniumUI_WindowScale")
    if not scaler then
        scaler = Instance.new("UIScale")
        scaler.Name = "EterniumUI_WindowScale"
        scaler.Parent = frame
    end
    frame:SetAttribute("EterniumUI_Scale", scale)
    if not frame:GetAttribute("EterniumUI_ScaleTweening") then
        scaler.Scale = scale * (tonumber(frame:GetAttribute("EterniumUI_FadeFactor")) or 1)
    end
    if not frame:GetAttribute("EterniumUI_Moved") then
        frame.Position = UDim2.new(0.5, (inset.X - bottom.X) / 2, 0.5, (inset.Y - bottom.Y) / 2)
    end
    return scale
end

local EterniumUI_Canvas = {}
function EterniumUI_Canvas.FrameVisualScale(frame)
    local scaler = frame:FindFirstChild("EterniumUI_WindowScale")
    return math.max(0.01, tonumber(scaler and scaler.Scale) or tonumber(frame:GetAttribute("EterniumUI_Scale")) or 1)
end

function EterniumUI_Canvas.CreateManager(frame, window)
    local manager = { suspended = false }
    local entries, byScroll, snapshots = {}, {}, {}
    local pending, flushQueued, generation, visibilityRefreshQueued = {}, false, 0, false
    local observed = {}
    local beganConnection, changedConnection
    local queuePendingRestore
    local heldBars = {}
    local barAddedConnection, barRemovingConnection
    local function releaseBar(scroll)
        local state = heldBars[scroll]
        if not state then return end
        heldBars[scroll] = nil
        state.thicknessConnection:Disconnect()
        state.transparencyConnection:Disconnect()
        pcall(function()
            if scroll.ScrollBarThickness ~= 0 then state.thickness = scroll.ScrollBarThickness end
            if scroll.ScrollBarImageTransparency ~= 1 then state.transparency = scroll.ScrollBarImageTransparency end
            scroll.ScrollBarThickness = state.thickness
            scroll.ScrollBarImageTransparency = state.transparency
            if not byScroll[scroll] and state.position then scroll.CanvasPosition = state.position end
        end)
    end
    local function holdBar(scroll)
        if heldBars[scroll] or not scroll:IsA("ScrollingFrame") then return end
        local state = {
            thickness = scroll.ScrollBarThickness,
            transparency = scroll.ScrollBarImageTransparency,
            position = scroll.CanvasPosition,
        }
        heldBars[scroll] = state
        state.thicknessConnection = scroll:GetPropertyChangedSignal("ScrollBarThickness"):Connect(function()
            if heldBars[scroll] ~= state then return end
            local value = scroll.ScrollBarThickness
            if value ~= 0 then state.thickness = value; scroll.ScrollBarThickness = 0 end
        end)
        state.transparencyConnection = scroll:GetPropertyChangedSignal("ScrollBarImageTransparency"):Connect(function()
            if heldBars[scroll] ~= state then return end
            local value = scroll.ScrollBarImageTransparency
            if value ~= 1 then state.transparency = value; scroll.ScrollBarImageTransparency = 1 end
        end)
        scroll.ScrollBarThickness = 0
        scroll.ScrollBarImageTransparency = 1
    end
    local function holdBars()
        if not barAddedConnection then
            barAddedConnection = frame.DescendantAdded:Connect(function(node)
                if manager.suspended and node:IsA("ScrollingFrame") and node:IsDescendantOf(frame) then holdBar(node) end
            end)
            barRemovingConnection = frame.DescendantRemoving:Connect(function(node)
                if not heldBars[node] then return end
                task.defer(function()
                    if heldBars[node] and not node:IsDescendantOf(frame) then releaseBar(node) end
                end)
            end)
        end
        for _, node in ipairs(frame:GetDescendants()) do
            if node:IsA("ScrollingFrame") then holdBar(node) end
        end
    end
    local function releaseBars()
        if barAddedConnection then barAddedConnection:Disconnect(); barAddedConnection = nil end
        if barRemovingConnection then barRemovingConnection:Disconnect(); barRemovingConnection = nil end
        for scroll in pairs(heldBars) do releaseBar(scroll) end
    end
    local function actuallyVisible(scroll)
        local current = scroll
        while current and current ~= frame do
            if current:IsA("GuiObject") and not current.Visible then return false end
            current = current.Parent
        end
        return current == frame and frame.Visible
    end

    local function canMeasure(entry)
        return not EterniumUI_Destroyed and frame.Parent and frame.Visible and not manager.suspended and
            not window.Minimized and entry.scroll.Parent and entry.scroll.Visible
    end
    local function updateNow(entry)
        if not canMeasure(entry) then entry.dirty = true; return false end
        local size = entry.layout.AbsoluteContentSize
        if not size or size.Y ~= size.Y then entry.dirty = true; return false end
        local scale = EterniumUI_Canvas.FrameVisualScale(frame)
        local top = entry.padding.PaddingTop.Offset
        local bottom = entry.padding.PaddingBottom.Offset
        local height = math.max(0, math.ceil(size.Y / scale)) + top + bottom
        local canvas = entry.scroll.CanvasSize
        if canvas.X.Scale ~= 0 or canvas.X.Offset ~= 0 or canvas.Y.Scale ~= 0 or canvas.Y.Offset ~= height then
            entry.scroll.CanvasSize = UDim2.fromOffset(0, height)
        end
        entry.dirty = false
        return true
    end
    local function flush()
        flushQueued = false
        local batch = pending
        pending = {}
        for entry in pairs(batch) do updateNow(entry) end
    end
    local function requestCanvas(entry)
        entry.dirty = true
        if not canMeasure(entry) then return end
        pending[entry] = true
        if flushQueued then return end
        flushQueued = true
        task.defer(flush)
    end

    local function disconnectObservers()
        if beganConnection then
            beganConnection:Disconnect()
            EterniumUI_ServiceConnections[beganConnection] = nil
            beganConnection = nil
        end
        if changedConnection then
            changedConnection:Disconnect()
            EterniumUI_ServiceConnections[changedConnection] = nil
            changedConnection = nil
        end
    end
    local function unobserve(snapshot)
        if snapshot then observed[snapshot] = nil end
        if not next(observed) then disconnectObservers() end
    end
    local function stopObserving()
        table.clear(observed)
        disconnectObservers()
    end
    local function cancelFromInput(input, keyboard)
        if not frame.Parent or not frame.Visible or window.Minimized then return end
        local point = input.Position
        for snapshot, entry in pairs(observed) do
            local scroll = entry.scroll
            if actuallyVisible(scroll) then
                local hit = keyboard
                if not hit and point then
                    local pos, size = scroll.AbsolutePosition, scroll.AbsoluteSize
                    hit = point.X >= pos.X and point.X <= pos.X + size.X and
                        point.Y >= pos.Y and point.Y <= pos.Y + size.Y
                end
                if hit then snapshot.cancelled = true end
            end
        end
    end
    local function observe(entry, snapshot)
        if not snapshot or snapshot.cancelled then return end
        observed[snapshot] = entry
        if beganConnection then return end
        beganConnection = EterniumUI_ConnectGlobal(UserInputService.InputBegan, function(input)
            local kind, key = input.UserInputType, input.KeyCode
            if kind == Enum.UserInputType.MouseButton1 or kind == Enum.UserInputType.Touch then
                cancelFromInput(input, false)
            elseif key == Enum.KeyCode.Up or key == Enum.KeyCode.Down or key == Enum.KeyCode.PageUp or
                   key == Enum.KeyCode.PageDown or key == Enum.KeyCode.Home or key == Enum.KeyCode.End or
                   key == Enum.KeyCode.DPadUp or key == Enum.KeyCode.DPadDown then
                cancelFromInput(input, true)
            end
        end)
        changedConnection = EterniumUI_ConnectGlobal(UserInputService.InputChanged, function(input)
            if input.UserInputType == Enum.UserInputType.MouseWheel or input.UserInputType == Enum.UserInputType.Touch then
                cancelFromInput(input, false)
            end
        end)
    end
    local function capture(entry)
        local scroll = entry.scroll
        local position = scroll.CanvasPosition
        local atBottom = false
        if position.Y > 0 and scroll.Visible and frame.Visible and scroll.AbsoluteWindowSize.Y > 0 then
            local lastBottom
            for _, child in ipairs(scroll:GetChildren()) do
                if child:IsA("GuiObject") and child.Visible then
                    local y = child.AbsolutePosition.Y + child.AbsoluteSize.Y
                    lastBottom = lastBottom and math.max(lastBottom, y) or y
                end
            end
            if lastBottom then
                local scale = EterniumUI_Canvas.FrameVisualScale(frame)
                local visibleBottom = scroll.AbsolutePosition.Y + scroll.AbsoluteWindowSize.Y
                local paddedBottom = lastBottom + entry.padding.PaddingBottom.Offset * scale
                atBottom = math.abs(visibleBottom - paddedBottom) <= math.max(4, scale * 3)
            end
        end
        return { position = position, atBottom = atBottom }
    end
    local function applySnapshot(entry)
        local snapshot = snapshots[entry]
        if not snapshot then return end
        if snapshot.cancelled then
            snapshots[entry] = nil
            unobserve(snapshot)
            return
        end
        if not canMeasure(entry) then return end
        local scroll = entry.scroll
        local target = snapshot.position
        if snapshot.atBottom then
            local endPosition = math.max(scroll.CanvasSize.Y.Offset, scroll.AbsoluteCanvasSize.Y) + 4
            target = Vector2.new(target.X, endPosition)
        end
        scroll.CanvasPosition = target
        snapshots[entry] = nil
        unobserve(snapshot)
    end
    queuePendingRestore = function(entry)
        local snapshot = snapshots[entry]
        if not snapshot or entry.restoreQueued or not canMeasure(entry) then return end
        if snapshot.cancelled then applySnapshot(entry); return end
        entry.restoreQueued = true
        local serial = generation
        observe(entry, snapshot)
        task.spawn(function()
            task.wait(); task.wait()
            if serial == generation and snapshots[entry] == snapshot and canMeasure(entry) then
                updateNow(entry)
                task.wait()
                if serial == generation and snapshots[entry] == snapshot and canMeasure(entry) then
                    applySnapshot(entry)
                end
            end
            entry.restoreQueued = false
            unobserve(snapshot)
            if snapshots[entry] and snapshots[entry] ~= snapshot then queuePendingRestore(entry) end
        end)
    end

    function manager:Register(scroll, layout, padding)
        local entry = { scroll = scroll, layout = layout, padding = padding, dirty = true }
        table.insert(entries, entry)
        byScroll[scroll] = entry
        if self.suspended then holdBar(scroll) end
        layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function() requestCanvas(entry) end)
        scroll:GetPropertyChangedSignal("Visible"):Connect(function()
            entry.visibilityVersion = (entry.visibilityVersion or 0) + 1
            if scroll.Visible then
                requestCanvas(entry)
                queuePendingRestore(entry)
                local version = entry.visibilityVersion
                task.delay(0.05, function()
                    if entry.visibilityVersion == version and scroll.Parent and scroll.Visible then requestCanvas(entry) end
                end)
            end
        end)
        requestCanvas(entry)
    end
    function manager:Forget(scroll)
        local entry = byScroll[scroll]
        local snapshot = entry and snapshots[entry]
        if snapshot then snapshots[entry] = nil; unobserve(snapshot) end
    end
    function manager:GetPosition(scroll)
        local entry = byScroll[scroll]
        local snapshot = entry and snapshots[entry]
        if snapshot and not snapshot.cancelled then return snapshot.position end
        return scroll and scroll.CanvasPosition
    end
    function manager:RestorePosition(scroll, position)
        local entry = byScroll[scroll]
        if not entry or not position then return end
        local previous = snapshots[entry]
        if previous then unobserve(previous) end
        local snapshot = { position = position, atBottom = false }
        snapshots[entry] = snapshot
        if canMeasure(entry) then
            observe(entry, snapshot)
            scroll.CanvasPosition = position
        end
        requestCanvas(entry)
        task.defer(function()
            if snapshots[entry] == snapshot and not snapshot.cancelled and canMeasure(entry) then
                scroll.CanvasPosition = position
            end
        end)
        queuePendingRestore(entry)
    end
    function manager:Suspend()
        generation = generation + 1
        stopObserving()
        for _, entry in ipairs(entries) do
            local previous = snapshots[entry]
            if entry.scroll.Parent and (not previous or previous.cancelled) then
                snapshots[entry] = capture(entry)
            end
        end
        self.suspended = true
        holdBars()
    end
    function manager:WatchRestoration()
        for _, entry in ipairs(entries) do
            local snapshot = snapshots[entry]
            if snapshot and entry.scroll.Visible then observe(entry, snapshot) end
        end
    end
    function manager:Resume(isCurrent)
        generation = generation + 1
        local serial = generation
        self:WatchRestoration()
        task.spawn(function()
            task.wait(); task.wait()
            if serial ~= generation or not isCurrent() then return end
            manager.suspended = false
            releaseBars()
            for _, update in ipairs(window._responsiveItems or {}) do update(window._compact, window._twoColumns) end
            for _, entry in ipairs(entries) do requestCanvas(entry) end
            task.wait(); task.wait()
            if serial ~= generation or not isCurrent() then return end
            for _, entry in ipairs(entries) do updateNow(entry) end
            task.wait()
            if serial ~= generation or not isCurrent() then return end
            for _, entry in ipairs(entries) do
                local snapshot = snapshots[entry]
                if snapshot then
                    if snapshot.cancelled or canMeasure(entry) then applySnapshot(entry) else unobserve(snapshot) end
                end
            end
        end)
    end
    frame:GetPropertyChangedSignal("Visible"):Connect(function()
        if not frame.Visible or manager.suspended or window.Minimized then return end
        for _, entry in ipairs(entries) do
            if entry.dirty then requestCanvas(entry) end
            if snapshots[entry] then queuePendingRestore(entry) end
        end
        if not visibilityRefreshQueued then
            visibilityRefreshQueued = true
            task.delay(0.05, function()
                visibilityRefreshQueued = false
                if not frame.Parent or not frame.Visible or manager.suspended or window.Minimized then return end
                for _, entry in ipairs(entries) do
                    if entry.scroll.Visible then requestCanvas(entry) end
                end
            end)
        end
    end)
    return manager
end

local function EterniumUI_ViewportLimits(frame)
    local origin, screenSize = EterniumUI_Gui.AbsolutePosition, EterniumUI_Gui.AbsoluteSize
    if screenSize.X <= 1 or screenSize.Y <= 1 then
        local ok, area = pcall(function() return GuiService:GetInsetArea(Enum.ScreenInsets.DeviceSafeInsets) end)
        if ok and area and area.Max.X > area.Min.X and area.Max.Y > area.Min.Y then
            origin = area.Min
            screenSize = area.Max - area.Min
        else
            local usable, inset, bottom = EterniumUI_ViewportUsable()
            origin = Vector2.new(-inset.X, -inset.Y)
            screenSize = Vector2.new(usable.X + inset.X + bottom.X, usable.Y + inset.Y + bottom.Y)
        end
    end
    local padding = math.max(0, tonumber(frame:GetAttribute("EterniumUI_ViewportPadding")) or 0)
    padding = math.min(padding, screenSize.X / 2, screenSize.Y / 2)
    local size = frame.AbsoluteSize
    local minX, minY = origin.X + padding, origin.Y + padding
    local maxX = math.max(minX, origin.X + screenSize.X - size.X - padding)
    local maxY = math.max(minY, origin.Y + screenSize.Y - size.Y - padding)
    return minX, maxX, minY, maxY
end

local function EterniumUI_ClampToViewport(frame)
    local minX, maxX, minY, maxY = EterniumUI_ViewportLimits(frame)
    local abs = frame.AbsolutePosition
    local dx = math.clamp(abs.X, minX, maxX) - abs.X
    local dy = math.clamp(abs.Y, minY, maxY) - abs.Y
    if dx ~= 0 or dy ~= 0 then
        local pos = frame.Position
        frame.Position = UDim2.new(pos.X.Scale, pos.X.Offset + dx, pos.Y.Scale, pos.Y.Offset + dy)
    end
end

local function EterniumUI_CleanupTransientGui(gui)
    local data = EterniumUI_TransientGuis[gui]
    if not data then return end
    EterniumUI_TransientGuis[gui] = nil
    EterniumUI_ClearTextBindings(gui)
    if data.connection then
        if data.connection.Connected then data.connection:Disconnect() end
        EterniumUI_ServiceConnections[data.connection] = nil
    end
    local painterOwners = gui:GetDescendants()
    table.insert(painterOwners, gui)
    EterniumUI_ClearPaintersFor(painterOwners)
    for i = #EterniumUI_TransSurf, 1, -1 do
        local inst = EterniumUI_TransSurf[i]
        if inst:IsDescendantOf(gui) then EterniumUI_TransFactors[inst] = nil; table.remove(EterniumUI_TransSurf, i) end
    end
    for i = #EterniumUI_StrokeSurf, 1, -1 do
        if EterniumUI_StrokeSurf[i]:IsDescendantOf(gui) then table.remove(EterniumUI_StrokeSurf, i) end
    end
end
local function EterniumUI_CloseTransientGui(gui)
    EterniumUI_CleanupTransientGui(gui)
    gui:Destroy()
end
local function EterniumUI_TrackTransientGui(gui, card, width, height)
    local data = {}
    EterniumUI_TransientGuis[gui] = data
    local scaler = Instance.new("UIScale")
    scaler.Name = "EterniumUI_DialogScale"
    scaler.Parent = card
    local function update()
        local usable = EterniumUI_ViewportUsable()
        scaler.Scale = math.min(1, math.max(0.1, (usable.X - 24) / width), math.max(0.1, (usable.Y - 24) / height))
    end
    update()
    pcall(function() data.connection = EterniumUI_ConnectGlobal(workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"), update) end)
    gui.Destroying:Connect(function() EterniumUI_CleanupTransientGui(gui) end)
end

local function EterniumUI_TopResizeDirection(frame, input)
    if frame:GetAttribute("EterniumUI_ShrinkBusy") then return nil end
    local rightMouse = input.UserInputType == Enum.UserInputType.MouseButton2
    local altMouse = input.UserInputType == Enum.UserInputType.MouseButton1 and
        (UserInputService:IsKeyDown(Enum.KeyCode.LeftAlt) or UserInputService:IsKeyDown(Enum.KeyCode.RightAlt))
    if not rightMouse and not altMouse then return nil end
    local x = input.Position.X - frame.AbsolutePosition.X
    local y = input.Position.Y - frame.AbsolutePosition.Y
    local width = frame.AbsoluteSize.X
    if x < 0 or x > width or y < 0 then return nil end
    if y < 24 and x < 24 then return "NW" end
    if y < 24 and x >= width - 24 then return "NE" end
    if y < 10 then return "N" end
    return nil
end

local function EterniumUI_SamePointer(started, ended)
    return started and (started == ended or
        ((started.UserInputType == Enum.UserInputType.MouseButton1 or started.UserInputType == Enum.UserInputType.MouseButton2) and
            ended.UserInputType == started.UserInputType))
end

local function EterniumUI_OverTitleControl(input, controls)
    if not input.Position then return false end
    for _, control in ipairs(controls) do
        if control.Visible then
            local position, size = control.AbsolutePosition, control.AbsoluteSize
            if input.Position.X >= position.X and input.Position.X < position.X + size.X and
               input.Position.Y >= position.Y and input.Position.Y < position.Y + size.Y then return true end
        end
    end
    return false
end

local function EterniumUI_MakeDraggable(frame, handle, interaction, controls)
    handle.Active = true
    local dragging, start, startPos, startAbsolute, dragInput = false, nil, nil, nil, nil
    local function finish()
        if not dragging then return end
        local finished = dragInput
        dragging, dragInput = false, nil
        if interaction.input == finished then interaction.mode, interaction.input, interaction.cancel = nil, nil, nil end
    end
    local function stop(i)
        if dragging and EterniumUI_SamePointer(dragInput, i) then finish() end
    end
    handle.InputBegan:Connect(function(i)
        if dragging or interaction.mode or EterniumUI_OverTitleControl(i, controls) or EterniumUI_TopResizeDirection(frame, i) then return end
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            dragging, dragInput = true, i
            interaction.mode, interaction.input, interaction.cancel = "drag", i, finish
            start, startPos, startAbsolute = i.Position, frame.Position, frame.AbsolutePosition
            frame:SetAttribute("EterniumUI_Moved", true)
            EterniumUI_CloseDropdown()
        end
    end)
    handle.InputEnded:Connect(stop)
    EterniumUI_ConnectGlobal(UserInputService.InputEnded, stop)
    EterniumUI_ConnectGlobal(UserInputService.InputChanged, function(i)
        if not dragging or not frame.Parent then return end
        if (dragInput.UserInputType == Enum.UserInputType.Touch and i == dragInput) or
           (dragInput.UserInputType == Enum.UserInputType.MouseButton1 and i.UserInputType == Enum.UserInputType.MouseMovement) then
            local d = i.Position - start
            local minX, maxX, minY, maxY = EterniumUI_ViewportLimits(frame)
            local x = math.clamp(startAbsolute.X + d.X, minX, maxX) - startAbsolute.X
            local y = math.clamp(startAbsolute.Y + d.Y, minY, maxY) - startAbsolute.Y
            frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + x, startPos.Y.Scale, startPos.Y.Offset + y)
        end
    end)
end

local EterniumUI_RESIZE_DEFS = {
    { id = "S",  pos = UDim2.new(0, 24, 1, -10), size = UDim2.new(1, -48, 0, 10) },
    { id = "W",  pos = UDim2.new(0, 0, 0, EterniumUI_TITLEBAR_HEIGHT), size = UDim2.new(0, 10, 1, -(EterniumUI_TITLEBAR_HEIGHT + 24)) },
    { id = "E",  pos = UDim2.new(1, -14, 0, EterniumUI_TITLEBAR_HEIGHT), size = UDim2.new(0, 10, 1, -(EterniumUI_TITLEBAR_HEIGHT + 24)) },
    { id = "SW", pos = UDim2.new(0, 0, 1, -24),  size = UDim2.fromOffset(24, 24) },
    { id = "SE", pos = UDim2.new(1, -28, 1, -24),size = UDim2.fromOffset(24, 24) },
}

local function EterniumUI_MakeResizable(frame, titlebar, interaction, controls, baseSize)
    local resizing, direction, startInput, startPoint, startSize, startPos, startAnchor = false, nil, nil, nil, nil, nil, nil
    local function finish()
        if not resizing then return end
        local finished = startInput
        resizing, direction, startInput = false, nil, nil
        if interaction.input == finished then interaction.mode, interaction.input, interaction.cancel = nil, nil, nil end
        if frame.Parent then EterniumUI_ClampToViewport(frame) end
    end
    local function stop(i)
        if resizing and EterniumUI_SamePointer(startInput, i) then finish() end
    end
    local function begin(i, dir, allowRight)
        if resizing or interaction.mode or frame:GetAttribute("EterniumUI_ShrinkBusy") then return end
        if i.UserInputType ~= Enum.UserInputType.MouseButton1 and i.UserInputType ~= Enum.UserInputType.Touch and
           not (allowRight and i.UserInputType == Enum.UserInputType.MouseButton2) then return end
        resizing, direction, startInput = true, dir, i
        interaction.mode, interaction.input, interaction.cancel = "resize", i, finish
        startPoint = i.Position
        startSize = Vector2.new(frame.Size.X.Offset, frame.Size.Y.Offset)
        startPos, startAnchor = frame.Position, frame.AnchorPoint
        if not frame:GetAttribute("EterniumUI_UserResized") then
            local base = EterniumUI_BaseLogicalSize(baseSize, tonumber(frame:GetAttribute("EterniumUI_AutoScaleFactor")) or 1)
            frame:SetAttribute("EterniumUI_DesiredWidth", base.X)
            frame:SetAttribute("EterniumUI_DesiredHeight", base.Y)
        end
        frame:SetAttribute("EterniumUI_UserResized", true)
        frame:SetAttribute("EterniumUI_Moved", true)
        EterniumUI_CloseDropdown()
    end
    for _, def in ipairs(EterniumUI_RESIZE_DEFS) do
        local h = Instance.new("Frame")
        h.Name = "EterniumUI_Resize_" .. def.id
        h.Active = true
        h.BackgroundTransparency = 1
        h.Position, h.Size = def.pos, def.size
        h.ZIndex = 200
        h.Parent = frame
        h.InputBegan:Connect(function(i) begin(i, def.id) end)
        h.InputEnded:Connect(stop)
    end
    titlebar.InputBegan:Connect(function(i)
        if EterniumUI_OverTitleControl(i, controls) then return end
        local direction = EterniumUI_TopResizeDirection(frame, i)
        if direction then begin(i, direction, true) end
    end)
    EterniumUI_ConnectGlobal(UserInputService.InputEnded, stop)
    EterniumUI_ConnectGlobal(UserInputService.InputChanged, function(i)
        if not resizing or not frame.Parent then return end
        if frame:GetAttribute("EterniumUI_ShrinkBusy") then finish(); return end
        if not ((startInput.UserInputType == Enum.UserInputType.Touch and i == startInput) or
                ((startInput.UserInputType == Enum.UserInputType.MouseButton1 or startInput.UserInputType == Enum.UserInputType.MouseButton2) and
                 i.UserInputType == Enum.UserInputType.MouseMovement)) then return end
        local usable = EterniumUI_ViewportUsable()
        local scale = frame:GetAttribute("EterniumUI_Scale") or 1
        local margin = EterniumUI_AutoViewportScale(usable) < 1 and EterniumUI_ViewportMargin(usable, frame) or 8
        local maxW, maxH = math.max(1, (usable.X - margin) / scale), math.max(1, (usable.Y - margin) / scale)
        local minW, minH = EterniumUI_ResponsiveMinimum(EterniumUI_MIN_SIZE.X, maxW), EterniumUI_ResponsiveMinimum(EterniumUI_MIN_SIZE.Y, maxH)
        local d = i.Position - startPoint
        local w, hgt, dx, dy = startSize.X, startSize.Y, 0, 0
        if direction:find("E") then w = EterniumUI_Clamp(startSize.X + d.X / scale, minW, maxW); dx = (w - startSize.X) * scale * startAnchor.X end
        if direction:find("W") then w = EterniumUI_Clamp(startSize.X - d.X / scale, minW, maxW); dx = -(w - startSize.X) * scale * (1 - startAnchor.X) end
        if direction:find("S") then hgt = EterniumUI_Clamp(startSize.Y + d.Y / scale, minH, maxH); dy = (hgt - startSize.Y) * scale * startAnchor.Y end
        if direction:find("N") then hgt = EterniumUI_Clamp(startSize.Y - d.Y / scale, minH, maxH); dy = -(hgt - startSize.Y) * scale * (1 - startAnchor.Y) end
        if direction:find("E") or direction:find("W") then frame:SetAttribute("EterniumUI_DesiredWidth", w) end
        if direction:find("S") or direction:find("N") then frame:SetAttribute("EterniumUI_DesiredHeight", hgt) end
        frame.Size = UDim2.fromOffset(w, hgt)
        frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + dx, startPos.Y.Scale, startPos.Y.Offset + dy)
    end)
end

local function EterniumUI_NewRow(page, height, element, useHitbox)
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, 0, 0, height)
    row.BackgroundColor3 = EterniumUI_Theme.CardHover
    row.BackgroundTransparency = 1
    row.BorderSizePixel = 0
    row.ClipsDescendants = true
    EterniumUI_LayoutChild(page, row)
    EterniumUI_AddRadius(row, "Theme")
    local divider = Instance.new("ImageLabel")
    divider.Name = "EterniumUI_RowDivider"
    divider.Position = UDim2.new(0, EterniumUI_Visual.RowInset, 1, -1)
    divider.Size = UDim2.new(1, -2 * EterniumUI_Visual.RowInset, 0, 1)
    divider.BackgroundColor3 = EterniumUI_Theme.Border
    divider.BackgroundTransparency = 0.55
    divider.BorderSizePixel = 0
    divider.Image = ""
    divider.Active = false
    divider.Parent = row

    local hoverTarget = row
    local hitbox = nil
    if useHitbox then
        hitbox = Instance.new("TextButton")
        hitbox.Name = "Hitbox"
        hitbox.Size = UDim2.new(1, 0, 1, 0)
        hitbox.BackgroundTransparency = 1
        hitbox.Text = ""
        hitbox.ZIndex = 2
        hitbox.AutoButtonColor = false
        hitbox.Parent = row
        hoverTarget = hitbox
    end

    local hovering = false
    local hoverTween
    local function setHover(value)
        hovering = value and not (element and element.Disabled)
        if hoverTween then pcall(function() hoverTween:Cancel() end) end
        hoverTween = EterniumUI_Animate(row, EterniumUI_Ease.Fast, { BackgroundTransparency = hovering and (0.65 + EterniumUI_GlobalTransparency * 0.2) or 1 })
        hoverTween:Play()
    end
    if element then
        element._clearRowHover = function()
            hovering = false
            if hoverTween then pcall(function() hoverTween:Cancel() end); hoverTween = nil end
            row.BackgroundTransparency = 1
        end
    end
    EterniumUI_Paint(function()
        if hoverTween then pcall(function() hoverTween:Cancel() end); hoverTween = nil end
        row.BackgroundColor3 = EterniumUI_Theme.CardHover
        row.BackgroundTransparency = hovering and not (element and element.Disabled) and (0.65 + EterniumUI_GlobalTransparency * 0.2) or 1
        divider.BackgroundColor3 = EterniumUI_Theme.Border
    end, element)
    EterniumUI_Connect(hoverTarget, hoverTarget.MouseEnter, function() setHover(true) end)
    EterniumUI_Connect(hoverTarget, hoverTarget.MouseLeave, function() setHover(false) end)
    return row, hitbox
end

local function EterniumUI_RowTitle(row, text, desc, rightPad, element)
    local pad = rightPad or 130
    local hasDescription = desc and desc ~= ""
    local l = Instance.new("TextLabel")
    l.Position = UDim2.fromOffset(EterniumUI_Visual.RowInset, hasDescription and 9 or 0)
    l.Size = hasDescription and UDim2.new(1, -pad, 0, 16) or UDim2.new(1, -pad, 1, 0)
    l.BackgroundTransparency = 1
    l.Text = EterniumUI_TranslateText(text)
    l.Font = EterniumUI_Brand.FontMedium
    l.TextSize = EterniumUI_Visual.ControlText
    l.TextColor3 = EterniumUI_Theme.Text
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.TextTruncate = Enum.TextTruncate.AtEnd
    l.Parent = row
    if element then element._titleLabel = l end
    EterniumUI_Paint(function() l.TextColor3 = EterniumUI_Theme.Text end, element)
    local descriptionLabel
    if hasDescription then
        local d = Instance.new("TextLabel")
        descriptionLabel = d
        d.Position = UDim2.fromOffset(EterniumUI_Visual.RowInset, 27)
        d.Size = UDim2.new(1, -pad, 0, 14)
        d.BackgroundTransparency = 1
        d.Text = EterniumUI_TranslateText(desc)
        d.Font = EterniumUI_Brand.FontBody
        d.TextSize = EterniumUI_Visual.DetailText
        d.TextColor3 = EterniumUI_Theme.TextDim
        d.TextXAlignment = Enum.TextXAlignment.Left
        d.TextTruncate = Enum.TextTruncate.AtEnd
        d.Parent = row
        if element then element._descriptionLabel = d end
        EterniumUI_Paint(function() d.TextColor3 = EterniumUI_Theme.TextDim end, element)
    end
    local function updateSearch()
        EterniumUI_SetSearchText(row, l.Text, descriptionLabel and descriptionLabel.Text or "", text, desc)
    end
    EterniumUI_BindText(l, "Text", text, row, updateSearch)
    if descriptionLabel then EterniumUI_BindText(descriptionLabel, "Text", desc, row, updateSearch) end
    return l, descriptionLabel
end

local function EterniumUI_InstallDisabled(element, row, options, render)
    local initial = options.Disabled == true or options.Enabled == false
    function element:SetDisabled(disabled)
        if EterniumUI_Destroyed or not row.Parent then return false, "Control was destroyed" end
        if type(disabled) ~= "boolean" then return false, "Expected a boolean" end
        self.Disabled = disabled
        row:SetAttribute("EterniumUI_Disabled", disabled)
        if self._titleLabel then self._titleLabel.TextTransparency = disabled and 0.5 or 0 end
        if self._descriptionLabel then self._descriptionLabel.TextTransparency = disabled and 0.5 or 0 end
        if self._clearRowHover then self._clearRowHover() end
        if render then render(disabled) end
        return true
    end
    function element:SetEnabled(enabled)
        if type(enabled) ~= "boolean" then return false, "Expected a boolean" end
        return self:SetDisabled(not enabled)
    end
    function element:IsDisabled() return self.Disabled == true end
    element:SetDisabled(initial)
end

local function EterniumUI_ValidConfigName(name)
    if type(name) ~= "string" then return false end
    if name == "" or name == "_autoload" or #name > 80 or name:match("^%s*$") then return false end
    if name:find("..", 1, true) or name:find('[\\/%c:*?"<>|]') then return false end
    return true
end

local function EterniumUI_ConfigDirectory(configId)
    return EterniumUI_ConfigFolder .. "/" .. tostring(configId)
end
local function EterniumUI_ConfigPath(configId, name)
    return EterniumUI_ConfigDirectory(configId) .. "/" .. name .. ".json"
end
local function EterniumUI_LegacyConfigPath(configId, name)
    return EterniumUI_ConfigFolder .. "/" .. tostring(configId) .. "_" .. name .. ".json"
end
local function EterniumUI_EnsureConfigDirectory(configId)
    if not isfolder(EterniumUI_ConfigFolder) then makefolder(EterniumUI_ConfigFolder) end
    local dir = EterniumUI_ConfigDirectory(configId)
    if not isfolder(dir) then makefolder(dir) end
end

local function EterniumUI_SaveConfig(placeId, configName, data)
    if not EterniumUI_ValidConfigName(configName) then return false, "Invalid config name" end
    if type(writefile) ~= "function" or type(isfolder) ~= "function" or type(makefolder) ~= "function" then
        return false, "Filesystem is unavailable"
    end
    local ok, err = pcall(function()
        EterniumUI_EnsureConfigDirectory(placeId)
        writefile(EterniumUI_ConfigPath(placeId, configName), HttpService:JSONEncode(data))
    end)
    if not ok then return false, tostring(err) end
    return true
end

local function EterniumUI_LoadConfig(placeId, configName)
    if not EterniumUI_ValidConfigName(configName) then return nil, "Invalid config name" end
    if type(readfile) ~= "function" or type(isfile) ~= "function" then return nil, "Filesystem is unavailable" end
    local ok, data = pcall(function()
        local path = EterniumUI_ConfigPath(placeId, configName)
        if not isfile(path) then path = EterniumUI_LegacyConfigPath(placeId, configName) end
        if not isfile(path) then return nil end
        return HttpService:JSONDecode(readfile(path))
    end)
    if not ok then return nil, tostring(data) end
    if type(data) ~= "table" then return nil, "Config not found or invalid" end
    return data
end

local function EterniumUI_DeleteConfig(placeId, configName)
    if not EterniumUI_ValidConfigName(configName) then return false, "Invalid config name" end
    if type(delfile) ~= "function" or type(isfile) ~= "function" then return false, "Filesystem is unavailable" end
    local ok, err = pcall(function()
        local path = EterniumUI_ConfigPath(placeId, configName)
        local legacy = EterniumUI_LegacyConfigPath(placeId, configName)

        if isfile(legacy) then error("Legacy file must be removed manually: " .. legacy) end
        if not isfile(path) then error("Config not found") end
        delfile(path)
    end)
    if not ok then return false, tostring(err) end
    return true
end

local function EterniumUI_ListConfigs(placeId)
    if type(listfiles) ~= "function" or type(isfolder) ~= "function" then return {} end
    local configs, seen = {}, {}
    local function add(name)
        if EterniumUI_ValidConfigName(name) and not seen[name] then seen[name] = true; table.insert(configs, name) end
    end
    local ok, files = pcall(function()
        local dir = EterniumUI_ConfigDirectory(placeId)
        return isfolder(dir) and listfiles(dir) or {}
    end)
    if ok then
        for _, file in ipairs(files) do
            local name = file:match("([^/\\]+)$") or file
            if name:sub(-5) == ".json" then add(name:sub(1, #name - 5)) end
        end
    end

    local legacyOk, legacyFiles = pcall(function()
        return isfolder(EterniumUI_ConfigFolder) and listfiles(EterniumUI_ConfigFolder) or {}
    end)
    if legacyOk then
        local base = tostring(placeId) .. "_"
        for _, file in ipairs(legacyFiles) do
            local name = file:match("([^/\\]+)$") or file
            if name:sub(1, #base) == base and name:sub(-5) == ".json" then add(name:sub(#base + 1, #name - 5)) end
        end
    end
    table.sort(configs)
    return configs
end

local function EterniumUI_AutoloadPath(configId)
    return EterniumUI_ConfigDirectory(configId) .. "/_autoload.json"
end
local function EterniumUI_LegacyAutoloadPath(configId)
    return EterniumUI_ConfigFolder .. "/" .. tostring(configId) .. "__autoload.json"
end
local function EterniumUI_GetAutoloadName(configId)
    if type(readfile) ~= "function" or type(isfile) ~= "function" then return nil end
    local ok, name = pcall(function()
        local path = EterniumUI_AutoloadPath(configId)
        if not isfile(path) then path = EterniumUI_LegacyAutoloadPath(configId) end
        if isfile(path) then
            local data = HttpService:JSONDecode(readfile(path))
            return type(data) == "table" and data.name or nil
        end
        return nil
    end)
    return ok and EterniumUI_ValidConfigName(name) and name or nil
end
local function EterniumUI_SetAutoloadName(configId, name)
    if not EterniumUI_ValidConfigName(name) then return false, "Invalid config name" end
    if type(writefile) ~= "function" or type(isfolder) ~= "function" or type(makefolder) ~= "function" then
        return false, "Filesystem is unavailable"
    end
    local ok, err = pcall(function()
        EterniumUI_EnsureConfigDirectory(configId)
        writefile(EterniumUI_AutoloadPath(configId), HttpService:JSONEncode({ name = name }))
    end)
    if not ok then return false, tostring(err) end
    return true
end

local function EterniumUI_SaveKey(key, duration, filename)
    if not writefile then return false end
    return pcall(function()
        writefile(filename, HttpService:JSONEncode({ key = key, timestamp = os.time(), expiresAt = os.time() + (duration or 86400) }))
    end)
end

local function EterniumUI_ClearKey(filename)
    if not delfile then return false end
    return pcall(function() if isfile(filename) then delfile(filename) end end)
end

local function EterniumUI_LoadKey(filename)
    if not readfile or not isfile then return nil end
    local ok, data = pcall(function()
        if isfile(filename) then
            local d = HttpService:JSONDecode(readfile(filename))
            if d.expiresAt and os.time() > d.expiresAt then EterniumUI_ClearKey(filename) return nil end
            return d.key
        end
        return nil
    end)
    return ok and data or nil
end

local EterniumUI_Startup = {}

function EterniumUI_Startup.ValidateKey(key, validator)
    if not key or key == "" then return false end
    if type(validator) == "function" then
        local success, result = pcall(validator, key)
        return success and result == true
    end
    return false
end

function EterniumUI_Startup.ValidateCachedKey(key, validator)
    if not key or key == "" then return false end
    local resolved, valid, cancelled = false, false, false
    local start = tick()
    local pending = task.spawn(function()
        local result = EterniumUI_Startup.ValidateKey(key, validator)
        if cancelled or EterniumUI_Destroyed or tick() - start >= 5 then return end
        valid, resolved = result, true
    end)
    while not resolved and not EterniumUI_Destroyed and tick() - start < 5 do task.wait(0.05) end
    if not resolved then
        cancelled = true
        EterniumUI_CancelTask(pending)
    end
    return resolved and valid
end

function EterniumUI_Startup.ShowLoadingScreen(title, subtitle, duration)
    local gui = Instance.new("ScreenGui")
    gui.Name = EterniumUI_RandName("Loading")
    gui.ResetOnSpawn = false
    gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    EterniumUI_InitGui(gui, 300)
    local card = Instance.new("Frame")
    card.AnchorPoint = Vector2.new(0.5, 0.5)
    card.Position = UDim2.new(0.5, 0, 0.5, 0)
    card.Size = UDim2.fromOffset(460, 170)
    card.BackgroundColor3 = EterniumUI_Theme.Background
    card.BorderSizePixel = 0
    card.Parent = gui
    EterniumUI_TrackTransientGui(gui, card, 460, 170)
    EterniumUI_AddRadius(card, "Window")
    local cardStroke = EterniumUI_AddStroke(card, EterniumUI_Theme.Border)
    local holder = Instance.new("Frame")
    holder.Size = UDim2.new(1, 0, 1, 0)
    holder.BackgroundTransparency = 1
    holder.Parent = card
    local lay = Instance.new("UIListLayout")
    lay.FillDirection = Enum.FillDirection.Vertical
    lay.HorizontalAlignment = Enum.HorizontalAlignment.Center
    lay.VerticalAlignment = Enum.VerticalAlignment.Center
    lay.Padding = UDim.new(0, 10)
    lay.Parent = holder
    local letter = Instance.new("CanvasGroup")
    letter.Size = UDim2.fromOffset(58, 58)
    letter.BackgroundTransparency = 1
    letter.GroupTransparency = 1
    letter.Parent = holder
    local loadingLogo = EterniumUI_CreateLogo(letter, 58, function() return EterniumUI_Theme.Accent end)
    loadingLogo.Size = UDim2.fromScale(1, 1)
    local fadeProp = "GroupTransparency"
    local titleLabel = Instance.new("TextLabel")
    titleLabel.Size = UDim2.fromOffset(420, 24)
    titleLabel.BackgroundTransparency = 1
    titleLabel.Text = title and EterniumUI_TranslateText(title) or EterniumUI_Locale.Loading
    titleLabel.Font = EterniumUI_Brand.Font
    titleLabel.TextSize = 18
    titleLabel.TextColor3 = EterniumUI_Theme.Text
    titleLabel.TextXAlignment = Enum.TextXAlignment.Center
    titleLabel.TextTruncate = Enum.TextTruncate.AtEnd
    titleLabel.TextTransparency = 1
    titleLabel.Parent = holder
    EterniumUI_Paint(function() titleLabel.TextColor3 = EterniumUI_Theme.Text end, gui)
    local subLabel = Instance.new("TextLabel")
    subLabel.Size = UDim2.fromOffset(420, 18)
    subLabel.BackgroundTransparency = 1
    subLabel.Text = subtitle and EterniumUI_TranslateText(subtitle) or EterniumUI_Locale.PleaseWait
    subLabel.Font = EterniumUI_Brand.FontBody
    subLabel.TextSize = 13
    subLabel.TextColor3 = EterniumUI_Theme.TextDim
    subLabel.TextXAlignment = Enum.TextXAlignment.Center
    subLabel.TextTruncate = Enum.TextTruncate.AtEnd
    subLabel.TextTransparency = 1
    subLabel.Parent = holder
    EterniumUI_Paint(function() subLabel.TextColor3 = EterniumUI_Theme.TextDim end, gui)
    EterniumUI_BindLocaleRefresh(gui, function()
        titleLabel.Text = title and EterniumUI_TranslateText(title) or EterniumUI_Locale.Loading
        subLabel.Text = subtitle and EterniumUI_TranslateText(subtitle) or EterniumUI_Locale.PleaseWait
    end)
    local fadeInfo = TweenInfo.new(0.35, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
    EterniumUI_Animate(letter, fadeInfo, { [fadeProp] = 0 }):Play()
    EterniumUI_Animate(titleLabel, fadeInfo, { TextTransparency = 0 }):Play()
    EterniumUI_Animate(subLabel, fadeInfo, { TextTransparency = 0 }):Play()
    local loadingDuration = tonumber(duration) or 2
    if loadingDuration ~= loadingDuration then loadingDuration = 2 end
    local loadingEnd = tick() + math.max(0, loadingDuration)
    while not EterniumUI_Destroyed and gui.Parent do
        local remaining = loadingEnd - tick()
        if remaining <= 0 then break end
        task.wait(math.min(remaining, 0.1))
    end
    if EterniumUI_Destroyed or not gui.Parent then return end
    local outInfo = TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
    EterniumUI_Animate(letter, outInfo, { [fadeProp] = 1 }):Play()
    EterniumUI_Animate(titleLabel, outInfo, { TextTransparency = 1 }):Play()
    EterniumUI_Animate(subLabel, outInfo, { TextTransparency = 1 }):Play()
    EterniumUI_Animate(card, outInfo, { BackgroundTransparency = 1 }):Play()
    EterniumUI_Animate(cardStroke, outInfo, { Transparency = 1 }):Play()
    local dialogScale = card:FindFirstChild("EterniumUI_DialogScale")
    if dialogScale then EterniumUI_Animate(dialogScale, outInfo, { Scale = dialogScale.Scale * 0.92 }):Play() end
    task.wait(0.32)
    if not EterniumUI_Destroyed then EterniumUI_CloseTransientGui(gui) end
end

function EterniumUI_Startup.ShowDiscordPrompt(invite, callback)
    local gui = Instance.new("ScreenGui")
    gui.Name = EterniumUI_RandName("Discord")
    gui.ResetOnSpawn = false
    gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    EterniumUI_InitGui(gui, 250)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.fromOffset(460, 280)
    frame.AnchorPoint = Vector2.new(0.5, 0.5)
    frame.Position = UDim2.new(0.5, 0, 0.5, 0)
    frame.BackgroundColor3 = EterniumUI_Theme.Background
    frame.BorderSizePixel = 0
    frame.Parent = gui
    EterniumUI_TrackTransientGui(gui, frame, 460, 280)
    EterniumUI_AddStroke(frame, EterniumUI_Theme.Border)
    EterniumUI_AddRadius(frame, "Window")
    EterniumUI_RegTrans(frame)
    EterniumUI_Paint(function() frame.BackgroundColor3 = EterniumUI_Theme.Background end, gui)
    local iconFrame = Instance.new("Frame")
    iconFrame.Size = UDim2.fromOffset(44, 44)
    iconFrame.Position = UDim2.new(0.5, -22, 0, 20)
    iconFrame.BackgroundColor3 = EterniumUI_Theme.Accent
    iconFrame.BorderSizePixel = 0
    iconFrame.Parent = frame
    EterniumUI_AddRadius(iconFrame, 10)
    EterniumUI_Paint(function() iconFrame.BackgroundColor3 = EterniumUI_Theme.Accent end, gui)
    local iconLetter = EterniumUI_CreateLogo(iconFrame, 34, function() return EterniumUI_Theme.Background end)
    iconLetter.Position = UDim2.fromOffset(5, 5)
    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, -40, 0, 24)
    title.Position = UDim2.new(0.5, 0, 0, 76)
    title.AnchorPoint = Vector2.new(0.5, 0)
    title.BackgroundTransparency = 1
    title.Text = EterniumUI_Locale.JoinDiscord
    title.Font = EterniumUI_Brand.Font
    title.TextSize = 18
    title.TextColor3 = EterniumUI_Theme.Text
    title.TextXAlignment = Enum.TextXAlignment.Center
    title.Parent = frame
    EterniumUI_Paint(function() title.TextColor3 = EterniumUI_Theme.Text end, gui)
    local sub = Instance.new("TextLabel")
    sub.Size = UDim2.new(1, -40, 0, 36)
    sub.Position = UDim2.new(0.5, 0, 0, 108)
    sub.AnchorPoint = Vector2.new(0.5, 0)
    sub.BackgroundTransparency = 1
    sub.Text = EterniumUI_Locale.DiscordSubtitle
    sub.Font = EterniumUI_Brand.FontBody
    sub.TextSize = EterniumUI_Visual.DetailText
    sub.TextColor3 = EterniumUI_Theme.TextDim
    sub.TextXAlignment = Enum.TextXAlignment.Center
    sub.TextWrapped = true
    sub.Parent = frame
    EterniumUI_Paint(function() sub.TextColor3 = EterniumUI_Theme.TextDim end, gui)
    local inviteLabel = Instance.new("Frame")
    inviteLabel.Size = UDim2.new(1, -40, 0, 44)
    inviteLabel.Position = UDim2.new(0.5, 0, 0, 156)
    inviteLabel.AnchorPoint = Vector2.new(0.5, 0)
    inviteLabel.BackgroundColor3 = EterniumUI_Theme.Card
    inviteLabel.BorderSizePixel = 0
    inviteLabel.Parent = frame
    EterniumUI_AddStroke(inviteLabel, EterniumUI_Theme.Border)
    EterniumUI_AddRadius(inviteLabel, "Theme")
    EterniumUI_RegTrans(inviteLabel)
    EterniumUI_Paint(function() inviteLabel.BackgroundColor3 = EterniumUI_Theme.Card end, gui)
    local inviteText = Instance.new("TextLabel")
    inviteText.Position = UDim2.fromOffset(12, 0)
    inviteText.Size = UDim2.new(1, -24, 1, 0)
    inviteText.BackgroundTransparency = 1
    inviteText.Text = "discord.gg/" .. invite
    inviteText.Font = EterniumUI_Brand.FontMono
    inviteText.TextSize = 14
    inviteText.TextColor3 = EterniumUI_Theme.Accent
    inviteText.TextXAlignment = Enum.TextXAlignment.Center
    inviteText.Parent = inviteLabel
    EterniumUI_Paint(function() inviteText.TextColor3 = EterniumUI_Theme.Accent end, gui)
    local copyBtn = Instance.new("TextButton")
    copyBtn.Size = UDim2.new(0.5, -24, 0, 44)
    copyBtn.Position = UDim2.new(0, 20, 0, 216)
    copyBtn.BackgroundColor3 = EterniumUI_Theme.Accent
    copyBtn.BorderSizePixel = 0
    copyBtn.Text = EterniumUI_Locale.CopyLink
    copyBtn.Font = EterniumUI_Brand.FontBody
    copyBtn.TextSize = 14
    copyBtn.TextColor3 = EterniumUI_Theme.Background
    copyBtn.AutoButtonColor = false
    copyBtn.Parent = frame
    EterniumUI_AddRadius(copyBtn, "Theme")
    EterniumUI_Paint(function() copyBtn.BackgroundColor3 = EterniumUI_Theme.Accent; copyBtn.TextColor3 = EterniumUI_Theme.Background end, gui)
    local skipBtn = Instance.new("TextButton")
    skipBtn.Size = UDim2.new(0.5, -24, 0, 44)
    skipBtn.Position = UDim2.new(0.5, 4, 0, 216)
    skipBtn.BackgroundColor3 = EterniumUI_Theme.Card
    skipBtn.BorderSizePixel = 0
    skipBtn.Text = EterniumUI_Locale.Skip
    skipBtn.Font = EterniumUI_Brand.FontBody
    skipBtn.TextSize = 14
    skipBtn.TextColor3 = EterniumUI_Theme.Text
    skipBtn.AutoButtonColor = false
    skipBtn.Parent = frame
    local showingLink = false
    EterniumUI_BindLocaleRefresh(gui, function()
        title.Text = EterniumUI_Locale.JoinDiscord
        sub.Text = EterniumUI_Locale.DiscordSubtitle
        skipBtn.Text = EterniumUI_Locale.Skip
        if not showingLink then copyBtn.Text = EterniumUI_Locale.CopyLink end
    end)
    local skipSt = EterniumUI_AddStroke(skipBtn, EterniumUI_Theme.Border)
    EterniumUI_AddRadius(skipBtn, "Theme")
    EterniumUI_Paint(function() skipBtn.BackgroundColor3 = EterniumUI_Theme.Card; skipBtn.TextColor3 = EterniumUI_Theme.Text end, gui)
    skipBtn.MouseEnter:Connect(function() EterniumUI_Animate(skipSt, EterniumUI_Ease.Fast, { Color = EterniumUI_Theme.BorderHover }):Play() end)
    skipBtn.MouseLeave:Connect(function() EterniumUI_Animate(skipSt, EterniumUI_Ease.Fast, { Color = EterniumUI_Theme.Border }):Play() end)
    copyBtn.Activated:Connect(function()
        local link = "https://discord.gg/" .. invite
        local copied = false
        if setclipboard then setclipboard(link); copied = true
        elseif toclipboard then toclipboard(link); copied = true end
        if copied then
            copyBtn.Text = EterniumUI_Locale.Copied
            task.delay(1.5, function()
                if copyBtn.Parent then copyBtn.Text = EterniumUI_Locale.CopyLink end
            end)
        else
            showingLink = true
            copyBtn.Text = link
            task.delay(3, function()
                showingLink = false
                if copyBtn.Parent then copyBtn.Text = EterniumUI_Locale.CopyLink end
            end)
            return
        end
        EterniumUI_CloseTransientGui(gui)
        callback(true)
    end)
    skipBtn.Activated:Connect(function() EterniumUI_CloseTransientGui(gui); callback(false) end)
    return gui
end

function EterniumUI_Startup.ShowKeyScreen(options, validator, callback)
    local gui = Instance.new("ScreenGui")
    gui.Name = EterniumUI_RandName("Key")
    gui.ResetOnSpawn = false
    gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    EterniumUI_InitGui(gui, 200)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.fromOffset(430, 280)
    frame.AnchorPoint = Vector2.new(0.5, 0.5)
    frame.Position = UDim2.new(0.5, 0, 0.5, 0)
    frame.BackgroundColor3 = EterniumUI_Theme.Background
    frame.BorderSizePixel = 0
    frame.Parent = gui
    EterniumUI_TrackTransientGui(gui, frame, 430, 280)
    EterniumUI_AddStroke(frame, EterniumUI_Theme.Border)
    EterniumUI_AddRadius(frame, "Window")
    EterniumUI_RegTrans(frame)
    EterniumUI_Paint(function() frame.BackgroundColor3 = EterniumUI_Theme.Background end, gui)
    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, -24, 0, 24)
    title.Position = UDim2.fromOffset(16, 18)
    title.BackgroundTransparency = 1
    title.Text = options.Title and EterniumUI_TranslateText(options.Title) or EterniumUI_Locale.EnterKey
    title.Font = EterniumUI_Brand.Font
    title.TextSize = 16
    title.TextColor3 = EterniumUI_Theme.Text
    title.TextXAlignment = Enum.TextXAlignment.Left
    title.Parent = frame
    EterniumUI_Paint(function() title.TextColor3 = EterniumUI_Theme.Text end, gui)
    local sub = Instance.new("TextLabel")
    sub.Size = UDim2.new(1, -24, 0, 18)
    sub.Position = UDim2.fromOffset(16, 46)
    sub.BackgroundTransparency = 1
    sub.Text = options.Subtitle and EterniumUI_TranslateText(options.Subtitle) or EterniumUI_Locale.EnterKeySubtitle
    sub.Font = EterniumUI_Brand.FontBody
    sub.TextSize = 12
    sub.TextColor3 = EterniumUI_Theme.TextDim
    sub.TextXAlignment = Enum.TextXAlignment.Left
    sub.Parent = frame
    EterniumUI_Paint(function() sub.TextColor3 = EterniumUI_Theme.TextDim end, gui)
    local input = Instance.new("TextBox")
    input.Size = UDim2.new(1, -32, 0, 38)
    input.Position = UDim2.fromOffset(16, 80)
    input.BackgroundColor3 = EterniumUI_Theme.Card
    input.BorderSizePixel = 0
    input.Text = ""
    input.PlaceholderText = EterniumUI_Locale.EnterKeyPlaceholder
    input.Font = EterniumUI_Brand.FontMono
    input.TextSize = 13
    input.TextColor3 = EterniumUI_Theme.Text
    input.PlaceholderColor3 = EterniumUI_Theme.TextDim
    input.TextXAlignment = Enum.TextXAlignment.Left
    input.ClearTextOnFocus = false
    input.Parent = frame
    local ist = EterniumUI_AddStroke(input, EterniumUI_Theme.Border)
    EterniumUI_AddRadius(input, "Theme")
    EterniumUI_RegTrans(input)
    EterniumUI_Paint(function() input.BackgroundColor3 = EterniumUI_Theme.Card; input.TextColor3 = EterniumUI_Theme.Text; input.PlaceholderColor3 = EterniumUI_Theme.TextDim end, gui)
    local ip = Instance.new("UIPadding")
    ip.PaddingLeft = UDim.new(0, 12); ip.PaddingRight = UDim.new(0, 12); ip.Parent = input
    input.Focused:Connect(function() ist.Color = EterniumUI_Theme.BorderHover end)
    input.FocusLost:Connect(function() ist.Color = EterniumUI_Theme.Border end)
    local note = Instance.new("TextLabel")
    note.Size = UDim2.new(1, -32, 0, 18)
    note.Position = UDim2.fromOffset(16, 124)
    note.BackgroundTransparency = 1
    note.Text = EterniumUI_TranslateText(options.Note or "")
    note.Font = EterniumUI_Brand.FontBody
    note.TextSize = 11
    note.TextColor3 = EterniumUI_Theme.TextDim
    note.TextXAlignment = Enum.TextXAlignment.Left
    note.Parent = frame
    EterniumUI_Paint(function() note.TextColor3 = EterniumUI_Theme.TextDim end, gui)
    local submit = Instance.new("TextButton")
    submit.Size = UDim2.new(0.5, -21, 0, 40)
    submit.Position = UDim2.new(0, 16, 0, 162)
    submit.BackgroundColor3 = EterniumUI_Theme.Accent
    submit.BorderSizePixel = 0
    submit.Text = EterniumUI_Locale.Submit
    submit.Font = EterniumUI_Brand.FontBody
    submit.TextSize = 13
    submit.TextColor3 = EterniumUI_Theme.Background
    submit.AutoButtonColor = false
    submit.Parent = frame
    EterniumUI_AddRadius(submit, "Theme")
    EterniumUI_Paint(function() submit.BackgroundColor3 = EterniumUI_Theme.Accent; submit.TextColor3 = EterniumUI_Theme.Background end, gui)
    local cancel = Instance.new("TextButton")
    cancel.Size = UDim2.new(0.5, -21, 0, 40)
    cancel.Position = UDim2.new(0.5, 5, 0, 162)
    cancel.BackgroundColor3 = EterniumUI_Theme.CardHover
    cancel.BorderSizePixel = 0
    cancel.Text = EterniumUI_Locale.Cancel
    cancel.Font = EterniumUI_Brand.FontBody
    cancel.TextSize = 13
    cancel.TextColor3 = EterniumUI_Theme.TextDim
    cancel.AutoButtonColor = false
    cancel.Parent = frame
    local cst = EterniumUI_AddStroke(cancel, EterniumUI_Theme.Border)
    EterniumUI_AddRadius(cancel, "Theme")
    EterniumUI_Paint(function() cancel.BackgroundColor3 = EterniumUI_Theme.CardHover; cancel.TextColor3 = EterniumUI_Theme.TextDim end, gui)
    cancel.MouseEnter:Connect(function() EterniumUI_Animate(cst, EterniumUI_Ease.Fast, { Color = EterniumUI_Theme.BorderHover }):Play() end)
    cancel.MouseLeave:Connect(function() EterniumUI_Animate(cst, EterniumUI_Ease.Fast, { Color = EterniumUI_Theme.Border }):Play() end)
    local err = Instance.new("TextLabel")
    err.Size = UDim2.new(1, -32, 0, 20)
    err.Position = UDim2.fromOffset(16, 214)
    err.BackgroundTransparency = 1
    err.Text = ""
    err.Font = EterniumUI_Brand.FontBody
    err.TextSize = 11
    err.TextColor3 = EterniumUI_Theme.Error
    err.TextXAlignment = Enum.TextXAlignment.Left
    err.Parent = frame
    local statusKey
    EterniumUI_BindLocaleRefresh(gui, function()
        title.Text = options.Title and EterniumUI_TranslateText(options.Title) or EterniumUI_Locale.EnterKey
        sub.Text = options.Subtitle and EterniumUI_TranslateText(options.Subtitle) or EterniumUI_Locale.EnterKeySubtitle
        note.Text = EterniumUI_TranslateText(options.Note or "")
        input.PlaceholderText = EterniumUI_Locale.EnterKeyPlaceholder
        submit.Text = EterniumUI_Locale.Submit
        cancel.Text = EterniumUI_Locale.Cancel
        err.Text = statusKey and EterniumUI_Locale[statusKey] or ""
    end)
    local submitting = false
    local validationTask, validationGeneration = nil, 0
    local function cancelValidation()
        validationGeneration = validationGeneration + 1
        local pending = validationTask
        validationTask = nil
        EterniumUI_CancelTask(pending)
    end
    gui.Destroying:Connect(cancelValidation)
    local function doSubmit()
        if submitting or not gui.Parent then return end
        submitting = true
        validationGeneration = validationGeneration + 1
        local generation = validationGeneration
        local key = input.Text
        statusKey = "Validating"
        err.Text = EterniumUI_Locale[statusKey]
        err.TextColor3 = EterniumUI_Theme.TextDim
        task.spawn(function()
            if generation ~= validationGeneration or EterniumUI_Destroyed or not gui.Parent then return end
            local resolved = false
            local result = false
            local start = tick()
            validationTask = task.defer(function()
                if generation ~= validationGeneration or EterniumUI_Destroyed or not gui.Parent or tick() - start >= 5 then return end
                local value = EterniumUI_Startup.ValidateKey(key, validator)
                if generation ~= validationGeneration or EterniumUI_Destroyed or not gui.Parent or tick() - start >= 5 then return end
                result = value
                resolved = true
                validationTask = nil
            end)
            while not resolved and generation == validationGeneration and not EterniumUI_Destroyed and gui.Parent and tick() - start < 5 do task.wait(0.05) end
            if generation ~= validationGeneration or EterniumUI_Destroyed or not gui.Parent then return end
            submitting = false
            if not resolved then
                cancelValidation()
                statusKey = "KeyTimeout"
                err.Text = EterniumUI_Locale[statusKey]
                err.TextColor3 = EterniumUI_Theme.Error
                return
            end
            if result then
                EterniumUI_SaveKey(key, options.Duration, options.FileName)
                EterniumUI_CloseTransientGui(gui)
                callback(true, key)
            else
                statusKey = "InvalidKey"
                err.Text = EterniumUI_Locale[statusKey]
                err.TextColor3 = EterniumUI_Theme.Error
                input.Text = ""
            end
        end)
    end
    submit.Activated:Connect(doSubmit)
    input.FocusLost:Connect(function(enter) if enter then doSubmit() end end)
    cancel.Activated:Connect(function() EterniumUI_CloseTransientGui(gui); callback(false, nil) end)
    input:CaptureFocus()
    return gui
end

function EterniumUI_Notify.TextHeight(text, size, width, font)
    local ok, bounds = pcall(function()
        return TextService:GetTextSize(tostring(text or ""), size, font or EterniumUI_Brand.FontBody, Vector2.new(math.max(1, width), 1000000))
    end)
    if ok and bounds and type(bounds.Y) == "number" and bounds.Y > 0 then return math.ceil(bounds.Y) end
    local chars = math.max(1, math.floor(math.max(1, width) / (size * 0.55)))
    local lines = 0
    for line in (tostring(text or "") .. "\n"):gmatch("(.-)\n") do
        lines = lines + math.max(1, math.ceil(#line / chars))
    end
    return math.max(size, math.ceil(lines * size * 1.2))
end

function EterniumUI_Notify.Metrics(title, content, hasInput, hasButtons, width, available)
    available = math.max(1, available)
    local titleHeight = math.min(42, math.max(16, EterniumUI_Notify.TextHeight(title, EterniumUI_Visual.ControlText, width - 72, EterniumUI_Brand.FontMedium)))
    local contentY = math.max(36, 13 + titleHeight + 4)
    local contentHeight = math.max(18, EterniumUI_Notify.TextHeight(content, EterniumUI_Visual.DetailText, width - 40))
    local extra = hasInput and 56 or (hasButtons and 54 or 14)
    local visibleHeight = math.min(contentHeight, math.max(1, available - contentY - extra))
    return {
        titleHeight = titleHeight, contentY = contentY, contentHeight = contentHeight,
        visibleHeight = visibleHeight, height = contentY + visibleHeight + extra,
    }
end

EterniumUI_Notify.Flushing = false
function EterniumUI_Notify.Flush()
    if EterniumUI_Notify.Flushing or EterniumUI_Destroyed then return end
    EterniumUI_Notify.Flushing = true
    local ok, err = pcall(function()
        while #EterniumUI_Notify.Queue > 0 and not EterniumUI_Destroyed do
            local nextEntry = EterniumUI_Notify.Queue[1]
            if nextEntry.measure then nextEntry.height = nextEntry.measure().height end
            local usable = EterniumUI_ViewportUsable()
            local available = math.max(1, usable.Y - 40)
            local function usedHeight()
                local height = 0
                for _, entry in ipairs(EterniumUI_Notify.Visible) do height = height + entry.height + 8 end
                return height
            end
            while #EterniumUI_Notify.Visible > 0 and (#EterniumUI_Notify.Visible >= EterniumUI_Notify.Max or usedHeight() + nextEntry.height > available) do
                local oldest = EterniumUI_Notify.Visible[1]
                if oldest and oldest.destroy then oldest.destroy("Overflow") else break end
                if EterniumUI_Destroyed then break end
            end
            if EterniumUI_Destroyed then break end
            local data = table.remove(EterniumUI_Notify.Queue, 1)
            if data then data.render() end
        end
    end)
    EterniumUI_Notify.Flushing = false

end

function EterniumUI:Notify(options)
    if EterniumUI_Destroyed then return false, "Library was destroyed" end
    options = options or {}
    local titleSource = tostring(options.Title or "Eternium")
    local contentSource = tostring(options.Content or "")
    local t, c
    local d = options.Duration
    local automaticDuration = d == nil
    local style = (options.Style or "Info"):lower()
    local buttons = options.Buttons or {}
    local onOpen = options.OnOpen
    local onClose = options.OnClose
    local inputCallback = options.InputCallback
    local hasInput = options.Input == true
    local hasButtons = #buttons > 0 or hasInput
    local cachedWidth, cachedAvailable, cachedMetrics
    local function resolveText(source, key, args, translateArg)
        local text = key and EterniumUI_Locale[key] or nil
        if text == nil then return EterniumUI_TranslateText(source) end
        if args then
            local formatted = table.clone(args)
            if translateArg and formatted[translateArg] ~= nil then
                formatted[translateArg] = EterniumUI_TranslateError(formatted[translateArg])
            end
            local ok, result = pcall(string.format, text, table.unpack(formatted))
            if ok then return result end
        end
        return text
    end
    local function updateText()
        local newTitle = resolveText(titleSource, options._TitleKey, options._TitleArgs)
        local newContent = resolveText(contentSource, options._ContentKey, options._ContentArgs, options._TranslateArg)
        if t ~= newTitle or c ~= newContent then
            t, c = newTitle, newContent
            cachedWidth, cachedAvailable, cachedMetrics = nil, nil, nil
        end
    end
    local function measure(width)
        updateText()
        width = width or EterniumUI_NOTIFY_WIDTH
        local usable = EterniumUI_ViewportUsable()
        local available = math.max(1, usable.Y - 40)
        if width ~= cachedWidth or available ~= cachedAvailable then
            cachedWidth, cachedAvailable = width, available
            cachedMetrics = EterniumUI_Notify.Metrics(t, c, hasInput, hasButtons, width, available)
        end
        return cachedMetrics
    end
    if d == nil then
        local metrics = measure()
        if metrics.contentHeight > metrics.visibleHeight then
            d = 0
        else
            d = math.clamp(math.ceil(#c / 20), 3, 20)
        end
    end
    local function styleColor()
        if style == "success" then return EterniumUI_Theme.Success end
        if style == "warning" then return EterniumUI_Theme.Warning end
        if style == "error" then return EterniumUI_Theme.Error end
        return EterniumUI_Theme.Info
    end
    local function borderColor()
        local base, tint = EterniumUI_Theme.Border, styleColor()
        return Color3.new((base.R + tint.R) * 0.5, (base.G + tint.G) * 0.5, (base.B + tint.B) * 0.5)
    end

    local function render()
        if EterniumUI_Destroyed then return end
        local destroyNotify, entry
        local holder = Instance.new("Frame")
        holder.Name = "EterniumUI_Notification"
        holder.Size = UDim2.fromOffset(0, measure().height)
        holder.BackgroundTransparency = 1
        holder.ClipsDescendants = true
        holder.Parent = EterniumUI_Notify.Container
        local card = Instance.new("Frame")
        card.Name = "EterniumUI_NotificationCard"
        card.BackgroundColor3 = EterniumUI_Theme.Card
        card.BorderSizePixel = 0
        card.Parent = holder
        EterniumUI_AddStroke(card, nil, nil, holder, borderColor)
        EterniumUI_AddRadius(card, "Window", holder)
        EterniumUI_RegTrans(card)
        EterniumUI_Paint(function() card.BackgroundColor3 = EterniumUI_Theme.Card end, holder)
        local tl = Instance.new("TextLabel")
        tl.Name = "EterniumUI_NotificationTitle"
        tl.Position = UDim2.fromOffset(16, 13)
        tl.BackgroundTransparency = 1
        tl.Text = t
        tl.Font = EterniumUI_Brand.FontMedium
        tl.TextSize = EterniumUI_Visual.ControlText
        tl.TextColor3 = EterniumUI_Theme.Text
        tl.TextXAlignment = Enum.TextXAlignment.Left
        tl.TextYAlignment = Enum.TextYAlignment.Top
        tl.TextWrapped = true
        tl.TextTruncate = Enum.TextTruncate.AtEnd
        tl.Parent = card
        EterniumUI_Paint(function() tl.TextColor3 = EterniumUI_Theme.Text end, holder)
        local close = Instance.new("TextButton")
        close.Size = UDim2.fromOffset(40, 36)
        close.Position = UDim2.new(1, -48, 0, 0)
        close.BackgroundTransparency = 1
        close.Text = "×"
        close.TextSize = 18
        close.Font = EterniumUI_Brand.FontBody
        close.TextColor3 = EterniumUI_Theme.TextDim
        close.AutoButtonColor = false
        close.Parent = card
        EterniumUI_Paint(function() close.TextColor3 = EterniumUI_Theme.TextDim end, holder)
        close.Activated:Connect(function() destroyNotify("Close") end)
        local scroll = Instance.new("ScrollingFrame")
        scroll.Name = "EterniumUI_NotificationScroll"
        scroll.BackgroundTransparency = 1
        scroll.BorderSizePixel = 0
        scroll.ClipsDescendants = true
        scroll.ScrollingDirection = Enum.ScrollingDirection.Y
        scroll.VerticalScrollBarInset = Enum.ScrollBarInset.None
        scroll.ScrollBarImageColor3 = EterniumUI_Theme.BorderHover
        scroll.Parent = card
        local cl = Instance.new("TextLabel")
        cl.Name = "EterniumUI_NotificationContent"
        cl.BackgroundTransparency = 1
        cl.Text = c
        cl.Font = EterniumUI_Brand.FontBody
        cl.TextSize = EterniumUI_Visual.DetailText
        cl.TextColor3 = EterniumUI_Theme.TextDim
        cl.TextXAlignment = Enum.TextXAlignment.Left
        cl.TextYAlignment = Enum.TextYAlignment.Top
        cl.TextWrapped = true
        cl.Parent = scroll
        EterniumUI_Paint(function() cl.TextColor3 = EterniumUI_Theme.TextDim; scroll.ScrollBarImageColor3 = EterniumUI_Theme.BorderHover end, holder)

        local inputBox, submit, btnRow
        if hasInput then
            inputBox = Instance.new("TextBox")
            inputBox.Size = UDim2.new(1, -112, 0, 36)
            inputBox.BackgroundColor3 = EterniumUI_Theme.Background
            inputBox.BorderSizePixel = 0
            inputBox.Text = ""
            inputBox.PlaceholderText = options.InputPlaceholder and EterniumUI_TranslateText(options.InputPlaceholder) or EterniumUI_Locale.InputPlaceholder
            inputBox.Font = EterniumUI_Brand.FontMono
            inputBox.TextSize = 12
            inputBox.TextColor3 = EterniumUI_Theme.Text
            inputBox.PlaceholderColor3 = EterniumUI_Theme.TextDim
            inputBox.TextXAlignment = Enum.TextXAlignment.Left
            inputBox.ClearTextOnFocus = false
            inputBox.Parent = card
            local ibst = EterniumUI_AddStroke(inputBox, EterniumUI_Theme.Border, nil, holder)
            EterniumUI_AddRadius(inputBox, 5)
            local ibpad = Instance.new("UIPadding")
            ibpad.PaddingLeft = UDim.new(0, 8); ibpad.PaddingRight = UDim.new(0, 8); ibpad.Parent = inputBox
            inputBox.Focused:Connect(function() ibst.Color = EterniumUI_Theme.BorderHover end)
            local function submitInput()
                if EterniumUI_Destroyed or not entry or entry.closed or entry.inputRunning then return end
                entry.inputRunning = true
                EterniumUI_SafeUserCall(inputCallback, inputBox.Text)
                entry.inputRunning = false
                if options.CloseOnInput ~= false then destroyNotify("Input") end
            end
            inputBox.FocusLost:Connect(function(enter)
                if EterniumUI_Destroyed then return end
                ibst.Color = EterniumUI_Theme.Border
                if enter then submitInput() end
            end)
            submit = Instance.new("TextButton")
            submit.Size = UDim2.fromOffset(72, 36)
            submit.BackgroundColor3 = EterniumUI_Theme.Background
            submit.BorderSizePixel = 0
            submit.Text = EterniumUI_Locale.Submit
            submit.Font = EterniumUI_Brand.FontBody
            submit.TextSize = 12
            submit.TextColor3 = EterniumUI_Theme.Text
            submit.AutoButtonColor = false
            submit.Parent = card
            EterniumUI_AddStroke(submit, EterniumUI_Theme.Border, nil, holder)
            EterniumUI_AddRadius(submit, 5)
            EterniumUI_Paint(function()
                submit.BackgroundColor3 = EterniumUI_Theme.Background
                submit.TextColor3 = EterniumUI_Theme.Text
                submit.Text = EterniumUI_Locale.Submit
                inputBox.PlaceholderText = options.InputPlaceholder and EterniumUI_TranslateText(options.InputPlaceholder) or EterniumUI_Locale.InputPlaceholder
            end, holder)
            submit.Activated:Connect(submitInput)
        end

        if hasButtons and not hasInput then
            btnRow = Instance.new("Frame")
            btnRow.Name = "EterniumUI_NotificationActions"
            btnRow.Size = UDim2.new(1, -32, 0, 34)
            btnRow.BackgroundTransparency = 1
            btnRow.Parent = card
            local btnLayout = Instance.new("UIListLayout")
            btnLayout.FillDirection = Enum.FillDirection.Horizontal
            btnLayout.Padding = UDim.new(0, 6)
            btnLayout.Parent = btnRow
            for _, btnData in ipairs(buttons) do
                local btn = Instance.new("TextButton")
                btn.Size = UDim2.new(1 / #buttons, -6 * (#buttons - 1) / #buttons, 1, 0)
                btn.BackgroundColor3 = EterniumUI_Theme.Background
                btn.BorderSizePixel = 0
                btn.Text = EterniumUI_TranslateText(btnData.Title or "")
                btn.Font = EterniumUI_Brand.FontBody
                btn.TextSize = 12
                btn.TextColor3 = EterniumUI_Theme.Text
                btn.AutoButtonColor = false
                btn.Parent = btnRow
                if btnData._TitleKey then
                    EterniumUI_BindLocaleRefresh(holder, function()
                        if btn.Parent then btn.Text = EterniumUI_Locale[btnData._TitleKey] or tostring(btnData.Title or "") end
                    end)
                else
                    EterniumUI_BindText(btn, "Text", btnData.Title or "", holder)
                end
                local bst = EterniumUI_AddStroke(btn, EterniumUI_Theme.Border, nil, holder)
                EterniumUI_AddRadius(btn, 5)
                EterniumUI_Paint(function() btn.BackgroundColor3 = EterniumUI_Theme.Background; btn.TextColor3 = EterniumUI_Theme.Text end, holder)
                btn.MouseEnter:Connect(function() EterniumUI_Animate(bst, EterniumUI_Ease.Fast, { Color = EterniumUI_Theme.BorderHover }):Play() end)
                btn.MouseLeave:Connect(function() EterniumUI_Animate(bst, EterniumUI_Ease.Fast, { Color = EterniumUI_Theme.Border }):Play() end)
                btn.Activated:Connect(function()
                    if EterniumUI_Destroyed or not entry or entry.closed or entry.actionRunning then return end
                    entry.actionRunning = true
                    EterniumUI_SafeUserCall(btnData.Callback)
                    destroyNotify("Action")
                end)
            end
        end

        local timer, timeoutTask, timerTween
        if d > 0 and not hasInput then
            timer = Instance.new("Frame")
            timer.Size = UDim2.new(1, -32, 0, 2)
            timer.Position = UDim2.new(0, 16, 1, -7)
            timer.BackgroundColor3 = styleColor()
            timer.BackgroundTransparency = 0.5
            timer.BorderSizePixel = 0
            timer.Parent = card
            EterniumUI_AddRadius(timer, 1)
            EterniumUI_Paint(function() timer.BackgroundColor3 = styleColor() end, holder)
        end
        entry = { holder = holder, card = card }
        entry.resize = function(width)
            if not holder.Parent then return end
            local metrics = measure(width)
            entry.height = metrics.height
            holder.Size = UDim2.fromOffset(width, metrics.height)
            card.Size = UDim2.fromOffset(width, metrics.height)
            tl.Size = UDim2.new(1, -72, 0, metrics.titleHeight)
            scroll.Position = UDim2.fromOffset(16, metrics.contentY)
            scroll.Size = UDim2.new(1, -32, 0, metrics.visibleHeight)
            scroll.CanvasSize = UDim2.fromOffset(0, metrics.contentHeight)
            scroll.ScrollBarThickness = metrics.contentHeight > metrics.visibleHeight and 3 or 0
            cl.Size = UDim2.new(1, -8, 0, metrics.contentHeight)
            local controlsY = metrics.contentY + metrics.visibleHeight + 8
            if inputBox then inputBox.Position = UDim2.fromOffset(16, controlsY) end
            if submit then submit.Position = UDim2.new(1, -88, 0, controlsY) end
            if btnRow then btnRow.Position = UDim2.fromOffset(16, controlsY) end
            if timer then timer.Visible = not (automaticDuration and metrics.contentHeight > metrics.visibleHeight) end
        end
        EterniumUI_BindLocaleRefresh(holder, function()
            updateText()
            tl.Text, cl.Text = t, c
            if inputBox then inputBox.PlaceholderText = options.InputPlaceholder and EterniumUI_TranslateText(options.InputPlaceholder) or EterniumUI_Locale.InputPlaceholder end
            if submit then submit.Text = EterniumUI_Locale.Submit end
        end)
        entry.resize(EterniumUI_NOTIFY_WIDTH)
        table.insert(EterniumUI_Notify.Visible, entry)
        local closeRunning, closeComplete, closeNotified, closeReason = false, false, false, nil
        destroyNotify = function(reason)
            if closeComplete or closeRunning then return end
            closeRunning = true
            entry.closed = true
            closeReason = closeReason or reason or "Closed"
            local ok, err = pcall(function()
                if timeoutTask then pcall(task.cancel, timeoutTask); timeoutTask = nil end
                if timerTween then pcall(function() timerTween:Cancel() end); timerTween = nil end
                EterniumUI_ClearTextBindings(holder)
                for i, e in ipairs(EterniumUI_Notify.Visible) do
                    if e == entry then table.remove(EterniumUI_Notify.Visible, i); break end
                end
                if not closeNotified then
                    closeNotified = true
                    EterniumUI_SafeUserCall(onClose, closeReason)
                end
                if holder.Parent then
                    if EterniumUI_Destroyed then
                        holder:Destroy()
                    else
                        EterniumUI_Animate(holder, TweenInfo.new(0.2, Enum.EasingStyle.Quint, Enum.EasingDirection.In), { Size = UDim2.fromOffset(0, entry.height) }):Play()
                        task.delay(0.22, function()
                            EterniumUI_ClearPaintersFor(holder)
                            for i = #EterniumUI_TransSurf, 1, -1 do
                                local inst = EterniumUI_TransSurf[i]
                                if inst == holder or inst:IsDescendantOf(holder) then EterniumUI_TransFactors[inst] = nil; table.remove(EterniumUI_TransSurf, i) end
                            end
                            for i = #EterniumUI_StrokeSurf, 1, -1 do
                                if EterniumUI_StrokeSurf[i]:IsDescendantOf(holder) then table.remove(EterniumUI_StrokeSurf, i) end
                            end
                            holder:Destroy()
                            if not EterniumUI_Destroyed then EterniumUI_Notify.Flush() end
                        end)
                    end
                end
            end)
            closeRunning = false
            if not ok then error(err, 0) end
            closeComplete = true
        end
        entry.destroy = destroyNotify
        holder.Size = UDim2.fromOffset(0, entry.height)
        EterniumUI_Animate(holder, TweenInfo.new(0.22, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { Size = UDim2.fromOffset(EterniumUI_NOTIFY_WIDTH, entry.height) }):Play()
        if timer then
            timerTween = TweenService:Create(timer, TweenInfo.new(d, Enum.EasingStyle.Linear), { Size = UDim2.new(0, 0, 0, 2) })
            timerTween:Play()
        end
        if d > 0 and not hasInput then
            timeoutTask = task.delay(d, function()
                timeoutTask = nil
                if holder.Parent then
                    local metrics = measure()
                    if not automaticDuration or metrics.contentHeight <= metrics.visibleHeight then destroyNotify("Timeout") end
                end
            end)
        end
        EterniumUI_SafeUserCall(onOpen)
    end

    table.insert(EterniumUI_Notify.Queue, { render = render, height = measure().height, measure = measure })
    EterniumUI_Notify.Flush()
end

function EterniumUI:CreateWindow(options)
    if EterniumUI_Destroyed then return nil, "Library was destroyed" end
    options = options or {}
    if type(options.ReducedMotion) == "boolean" then EterniumUI:SetReducedMotion(options.ReducedMotion) end
    local sidebarFont = options.SidebarFont
    if typeof(sidebarFont) ~= "EnumItem" or sidebarFont.EnumType ~= Enum.Font then sidebarFont = EterniumUI_Brand.FontSidebar end
    local sidebarTextSize = tonumber(options.SidebarTextSize)
    if not sidebarTextSize or sidebarTextSize ~= sidebarTextSize then sidebarTextSize = 14 end
    sidebarTextSize = math.clamp(sidebarTextSize, 12, 20)
    local sectionTextCase = type(options.SectionTextCase) == "string" and options.SectionTextCase:lower() or "original"
    local layoutOptions = type(options.Layout) == "table" and options.Layout or {}
    local EterniumUI_AllowTwoColumns = options.TwoColumns == true or layoutOptions.TwoColumns == true or tonumber(layoutOptions.Columns) == 2
    local EterniumUI_PagePadding = math.clamp(tonumber(layoutOptions.PagePadding) or 16, 8, 32)
    local EterniumUI_HeaderGap = math.max(4, math.floor(EterniumUI_PagePadding / 4))
    local EterniumUI_ColumnGap = math.clamp(tonumber(layoutOptions.ColumnGap) or 16, 6, 32)
    local EterniumUI_MinColumnWidth = math.clamp(tonumber(layoutOptions.MinColumnWidth) or 236, 180, 400)
    local EterniumUI_ColumnThreshold = EterniumUI_PagePadding * 2 + EterniumUI_ColumnGap + EterniumUI_MinColumnWidth * 2
    local searchEnabled = options.SearchEnabled ~= false and options.Search ~= false
    local EterniumUI_PreviousCount, EterniumUI_PreviousError = EterniumUI_PrepareInstance(options.AllowMultiple == true)
    if EterniumUI_PreviousError then
        error("[Eternium UI] Cannot create a window while previous cleanup is incomplete: " .. EterniumUI_PreviousError .. ". Retry after restoring access, or rejoin the server if the previous execution is stuck.", 2)
    end
    if options.Translations ~= nil then
        local ok, err = EterniumUI:RegisterTranslations(options.Translations)

    end

    local EterniumUI_Name = options.Name or "Eternium"
    local EterniumUI_SubTitle = options.SubTitle or ""
    if options.Language then EterniumUI:SetLanguage(options.Language) end
    if options.Theme then EterniumUI:SetTheme(options.Theme) end
    local EterniumUI_Size = options.Size or UDim2.fromOffset(760, 500)
    local EterniumUI_MinKey = options.MinimizeKey or Enum.KeyCode.RightControl
    local EterniumUI_MinMods = type(options.MinimizeModifiers) == "string" and options.MinimizeModifiers or ""
    local EterniumUI_MinMode = options.MinimizeMode or "fade"
    local EterniumUI_TransparencyStrength = math.clamp(tonumber(options.TransparencyStrength) or 0.4, 0, 1)
    local EterniumUI_ExpandedSidebarWidth = math.clamp(tonumber(options.SidebarWidth) or 178, 120, 300)
    local EterniumUI_CollapsedSidebarWidth = math.clamp(tonumber(options.CollapsedSidebarWidth) or 56, 48, EterniumUI_ExpandedSidebarWidth)
    local configId = options.ConfigId or game.PlaceId
    if options.ConfigId == nil and options.AllowMultiple == true then
        local base = tostring(game.PlaceId) .. "_" .. tostring(EterniumUI_Name):gsub("[^%w%-_]", "_")
        if #base > 100 then base = base:sub(1, 100) end
        local used = {}
        if EterniumUI_InstanceRegistry then
            for _, instance in ipairs(EterniumUI_InstanceRegistry) do
                if type(instance) == "table" and type(instance._Windows) == "table" then
                    for _, window in ipairs(instance._Windows) do if window.ConfigId then used[window.ConfigId] = true end end
                end
            end
        end
        configId = base
        local suffix = 2
        while used[tostring(configId)] do configId = base .. "_" .. suffix; suffix = suffix + 1 end
    end
    local EterniumUI_ConfigId = tostring(configId):gsub("[^%w%-%_ ]", "_")
    if EterniumUI_ConfigId == "" or EterniumUI_ConfigId:match("^%s*$") then EterniumUI_ConfigId = "global" end
    if options.AllowMultiple == true and options.ConfigId ~= nil and EterniumUI_InstanceRegistry then
        local duplicate = false
        for _, instance in ipairs(EterniumUI_InstanceRegistry) do
            if type(instance) == "table" and type(instance._Windows) == "table" then
                for _, window in ipairs(instance._Windows) do
                    if window.ConfigId == EterniumUI_ConfigId then duplicate = true; break end
                end
            end
            if duplicate then break end
        end

    end
    local EterniumUI_KeyFile = EterniumUI_KeyFilePath(EterniumUI_ConfigId)
    local EterniumUI_KeyDuration = options.KeyDuration or 86400
    EterniumUI_GlobalTransparency = EterniumUI_Clamp(options.Transparency or 0, 0, 0.9)
    local EterniumUI_AutoLoad = options.AutoLoad ~= false
    if options.NotifyPosition then
        EterniumUI_Notify.Position = options.NotifyPosition
        EterniumUI_Notify.UpdatePosition()
    end
    EterniumUI_LoadLogo(options)

    if options.LoadingTitle then
        EterniumUI_Startup.ShowLoadingScreen(options.LoadingTitle, options.LoadingSubtitle or "", options.LoadingDuration or 2)
        if EterniumUI_Destroyed then return nil, "Library was destroyed" end
    end
    if options.Discord and options.Discord.Enabled then
        local resolved = false
        local prompt = EterniumUI_Startup.ShowDiscordPrompt(options.Discord.Invite, function() resolved = true end)
        local start = tick()
        while not resolved and not EterniumUI_Destroyed and tick() - start < 30 do task.wait(0.1) end
        if prompt and prompt.Parent then EterniumUI_CloseTransientGui(prompt) end
        if EterniumUI_Destroyed then return nil, "Library was destroyed" end
    end
    if options.KeySystem and options.KeySystem.Enabled then
        local keyOptions = { Title = options.KeySystem.Title, Subtitle = options.KeySystem.Subtitle, Note = options.KeySystem.Note, FileName = EterniumUI_KeyFile, Duration = EterniumUI_KeyDuration }
        local savedKey = EterniumUI_LoadKey(EterniumUI_KeyFile)
        if EterniumUI_Destroyed then return nil, "Library was destroyed" end
        local savedKeyValid = savedKey and EterniumUI_Startup.ValidateCachedKey(savedKey, options.KeySystem.validator)
        if EterniumUI_Destroyed then return nil, "Library was destroyed" end
        if not savedKeyValid then
            local resolved, success = false, false
            local prompt = EterniumUI_Startup.ShowKeyScreen(keyOptions, options.KeySystem.validator, function(s) success = s; resolved = true end)
            local start = tick()
            while not resolved and not EterniumUI_Destroyed and tick() - start < 30 do task.wait(0.1) end
            if prompt and prompt.Parent then EterniumUI_CloseTransientGui(prompt) end
            if EterniumUI_Destroyed then return nil, "Library was destroyed" end
            if not success then
                EterniumUI:Notify({ Title = "Eternium UI", _ContentKey = "AccessDenied", Style = "Error", Duration = 3 })
                return nil
            end
        end
    end

    local EterniumUI_Window = {}
    EterniumUI_Window.Minimized = false
    EterniumUI_Window.ConfigData = {}
    EterniumUI_Window.Elements = {}
    EterniumUI_Window.CurrentConfig = "default"
    EterniumUI_Window._pendingConfigSync = nil
    EterniumUI_Window.MinimizeMode = EterniumUI_MinMode
    EterniumUI_Window.UIScale = tonumber(options.UIScale) or 1
    if EterniumUI_Window.UIScale ~= EterniumUI_Window.UIScale then EterniumUI_Window.UIScale = 1 end
    EterniumUI_Window.UIScale = math.clamp(EterniumUI_Window.UIScale, 0.8, 1.2)
    EterniumUI_Window.ConfigId = EterniumUI_ConfigId
    EterniumUI_Window.AutoSave = options.AutoSave ~= false
    EterniumUI_Window._pendingSaves = {}
    EterniumUI_Window._pendingColorUpdates = {}
    EterniumUI_Window._configRevision = 0
    EterniumUI_Window._elementFlags = {}
    EterniumUI_Window._applying = false
    EterniumUI_Window._hasLoadedConfig = false
    table.insert(EterniumUI_Windows, EterniumUI_Window)
    EterniumUI_CurrentWindow = EterniumUI_Window

    function EterniumUI_Window:SetAccent(color)
        if EterniumUI_Destroyed then return false, "Window was destroyed" end
        return EterniumUI_SetAccentColor(color)
    end

    function EterniumUI_Window:SetReducedMotion(enabled)
        return EterniumUI:SetReducedMotion(enabled)
    end

    function EterniumUI_Window:GetReducedMotion() return EterniumUI_ReducedMotion end

    function EterniumUI_Window:SetMinimizeMode(mode)
        if mode ~= "fade" and mode ~= "shrink" then return false end
        if mode == self.MinimizeMode then return true end
        local wasMinimized = self.Minimized
        if wasMinimized and self.SetMinimized then self:SetMinimized(false) end
        if self.MinimizeMode == "shrink" and self._finishShrink then self._finishShrink() end
        self.MinimizeMode = mode
        if self._minimizeModeDropdown then self._minimizeModeDropdown:Set(mode == "shrink" and "Shrink" or "Fade", true) end
        if wasMinimized and self.SetMinimized then self:SetMinimized(true) end
        return true
    end

    local function EterniumUI_SyncConfigDropdown(name)
        EterniumUI_Window._selectedConfig = name
        if not EterniumUI_Window._configDropdown then
            EterniumUI_Window._pendingConfigSync = name
            return
        end
        local currentValues = {}
        local getter = EterniumUI_Window._configDropdown.getValues
        if getter then
            for _, v in ipairs(getter()) do table.insert(currentValues, v) end
        end
        local found = false
        for _, v in ipairs(currentValues) do if v == name then found = true break end end
        if not found then
            table.insert(currentValues, name)
            EterniumUI_Window._configDropdown:SetValues(currentValues)
        end
        EterniumUI_Window._configDropdown:Set(name, true)
    end

    local function EterniumUI_ApplyElementData(el, data)
        if type(data) ~= "table" or data.type ~= el.Type then

            return false
        end
        local value = data.value
        local ok, err = pcall(function()
            if el.Type == "color" then
                if type(value) ~= "table" or type(value[1]) ~= "number" or type(value[2]) ~= "number" or type(value[3]) ~= "number" then error("invalid color") end
                el:Set(Color3.fromRGB(value[1], value[2], value[3]), false)
            elseif el.Type == "keybind" then
                el.Mods = type(data.mods) == "string" and data.mods or ""
                local key = type(value) == "string" and Enum.KeyCode[value] or nil
                el:Set(key, false)
                if el.Id == "_minimize_key" and key then EterniumUI_MinKey = key end
            elseif el.Type == "multi" or el.Type == "range" then
                if type(value) ~= "table" then error("expected an array") end
                el:Set(EterniumUI_Copy(value), false)
            elseif el.Type == "toggle" then
                if type(value) ~= "boolean" then error("expected a boolean") end
                el:Set(value, false)
            elseif el.Type == "slider" then
                if type(value) ~= "number" then error("expected a number") end
                el:Set(value, false, true)
            elseif el.Type == "input" or el.Type == "textarea" then
                if type(value) ~= "string" then error("expected text") end
                el:Set(value, false)
            else
                el:Set(value, false)
            end
        end)

        return ok
    end

    function EterniumUI_Window:_RegisterElement(el)
        if not el.Flag then return end
        if type(el.Flag) ~= "string" or el.Flag == "" then error("[Eternium UI] Flag must be a non-empty string", 2) end
        if el.Flag == "_meta" then error("[Eternium UI] Flag _meta is reserved", 2) end
        if self._elementFlags[el.Flag] then error("[Eternium UI] Duplicate Flag: " .. el.Flag, 2) end
        self._elementFlags[el.Flag] = el
        table.insert(self.Elements, el)
        if self._hasLoadedConfig and self.ConfigData[el.Id] then
            local wasApplying = self._applying
            self._applying = true
            EterniumUI_ApplyElementData(el, self.ConfigData[el.Id])
            self._applying = wasApplying
        end
    end

    local function EterniumUI_ApplyConfigData(data, isAutoLoad)
        if type(data) ~= "table" then return false end
        EterniumUI_UpgradeMinimizeKey(data)
        local ignored = 0
        if not isAutoLoad then
            for key in pairs(data) do
                if key ~= "_meta" and not EterniumUI_Window._elementFlags[key] then ignored = ignored + 1 end
            end
        end
        if type(data._meta) == "table" then
            local meta = data._meta
            if type(meta.theme) == "string" then EterniumUI_ApplyThemeAndRepaint(meta.theme) end
            if meta.accentMode == "theme" then
                local theme = EterniumUI_Themes[EterniumUI_CurrentThemeName] or EterniumUI_Themes.Default
                EterniumUI_SetAccentColor(theme.Accent, true)
            elseif type(meta.accent) == "table" then
                local r, g, b = tonumber(meta.accent[1]), tonumber(meta.accent[2]), tonumber(meta.accent[3])
                if r and g and b and r == r and g == g and b == b then
                    local legacyDefault = meta.accentMode == nil and type(meta.theme) == "string" and EterniumUI_CurrentThemeName == "Default" and (
                        (r == 255 and g == 139 and b == 64) or
                        (r == 247 and g == 147 and b == 82) or
                        (r == 235 and g == 235 and b == 237)
                    )
                    if legacyDefault then
                        local key, index = "legacyAccent", 1
                        while meta[key] ~= nil do
                            index = index + 1
                            key = "legacyAccent" .. tostring(index)
                        end
                        meta[key] = EterniumUI_Copy(meta.accent)
                    else
                        local color = Color3.fromRGB(math.clamp(r, 0, 255), math.clamp(g, 0, 255), math.clamp(b, 0, 255))
                        local theme = EterniumUI_Themes[EterniumUI_CurrentThemeName]
                        local useThemeAccent = meta.accentMode == nil and type(meta.theme) == "string" and theme and EterniumUI_ColorsEqual(color, theme.Accent)
                        EterniumUI_SetAccentColor(color, useThemeAccent)
                    end
                end
            end
            if type(meta.language) == "string" then EterniumUI:SetLanguage(meta.language) end
            if type(meta.transparency) == "number" then EterniumUI_Window:SetTransparency(meta.transparency) end
            if type(meta.autoSave) == "boolean" then EterniumUI_Window.AutoSave = meta.autoSave end
            if type(meta.uiScale) == "number" then EterniumUI_Window:SetScale(meta.uiScale) end
            if type(meta.reducedMotion) == "boolean" then EterniumUI_Window:SetReducedMotion(meta.reducedMotion) end
            if type(meta.searchScope) == "string" and EterniumUI_Window.SetSearchScope then EterniumUI_Window:SetSearchScope(meta.searchScope, true) end
            if meta.minimizeMode == "fade" or meta.minimizeMode == "shrink" then EterniumUI_Window:SetMinimizeMode(meta.minimizeMode) end
            if type(meta.windowSize) == "table" and EterniumUI_Window.Frame then
                local usable = EterniumUI_ViewportUsable()
                local scale = EterniumUI_Window.Frame:GetAttribute("EterniumUI_Scale") or 1
                local margin = EterniumUI_AutoViewportScale(usable) < 1 and EterniumUI_ViewportMargin(usable, EterniumUI_Window.Frame) or 8
                local maxW, maxH = math.max(1, (usable.X - margin) / scale), math.max(1, (usable.Y - margin) / scale)
                local autoScale = EterniumUI_Window._layoutAutoScale or 1
                local widthFactor = meta.windowSizeVersion ~= 2 and autoScale < 1 and 0.95 or 1
                local savedW, savedH = tonumber(meta.windowSize[1]) or 660, tonumber(meta.windowSize[2]) or 470
                if savedW ~= savedW or math.abs(savedW) == math.huge then savedW = 660 end
                if savedH ~= savedH or math.abs(savedH) == math.huge then savedH = 470 end
                local minW, minH = EterniumUI_ResponsiveMinimum(EterniumUI_MIN_SIZE.X, maxW), EterniumUI_ResponsiveMinimum(EterniumUI_MIN_SIZE.Y, maxH)
                local wantedW = math.max(minW, math.min(32768, savedW * widthFactor / autoScale))
                local wantedH = math.max(minH, math.min(32768, savedH / autoScale))
                local w, h = math.min(wantedW, maxW), math.min(wantedH, maxH)
                EterniumUI_Window.Frame:SetAttribute("EterniumUI_UserResized", true)
                EterniumUI_Window.Frame:SetAttribute("EterniumUI_DesiredWidth", wantedW)
                EterniumUI_Window.Frame:SetAttribute("EterniumUI_DesiredHeight", wantedH)
                if EterniumUI_Window._applyWindowSize then
                    EterniumUI_Window._applyWindowSize(w, h)
                else
                    EterniumUI_Window.Frame.Size = UDim2.fromOffset(w, h)
                end
            end
            if type(meta.windowPosition) == "table" and EterniumUI_Window.Frame then
                local savedX = tonumber(meta.windowPosition.x or meta.windowPosition[1])
                local savedY = tonumber(meta.windowPosition.y or meta.windowPosition[2])
                if savedX and savedY and savedX == savedX and savedY == savedY
                    and math.abs(savedX) ~= math.huge and math.abs(savedY) ~= math.huge then
                    local restoreWindow = EterniumUI_Window
                    restoreWindow._positionRestoreGeneration = (restoreWindow._positionRestoreGeneration or 0) + 1
                    local generation = restoreWindow._positionRestoreGeneration
                    restoreWindow._restoringWindowPosition = true
                    task.spawn(function()
                        task.wait(0.1)
                        local frame = restoreWindow.Frame
                        local gui = EterniumUI_Gui
                        if generation == restoreWindow._positionRestoreGeneration
                            and not EterniumUI_Destroyed and frame and frame.Parent and gui then
                            local guiOrigin = gui.AbsolutePosition
                            local guiSize = gui.AbsoluteSize
                            if guiSize.X > 1 and guiSize.Y > 1 then
                                local x = math.clamp(savedX, 0, 1)
                                local y = math.clamp(savedY, 0, 1)
                                local desiredTopLeft = Vector2.new(
                                    guiOrigin.X + guiSize.X * x - frame.AbsoluteSize.X * frame.AnchorPoint.X,
                                    guiOrigin.Y + guiSize.Y * y - frame.AbsoluteSize.Y * frame.AnchorPoint.Y
                                )
                                local delta = desiredTopLeft - frame.AbsolutePosition
                                local position = frame.Position
                                frame.Position = UDim2.new(
                                    position.X.Scale, position.X.Offset + delta.X,
                                    position.Y.Scale, position.Y.Offset + delta.Y
                                )
                                EterniumUI_ClampToViewport(frame)
                            end
                        end
                        task.wait(0.2)
                        if generation == restoreWindow._positionRestoreGeneration then
                            restoreWindow._restoringWindowPosition = false
                        end
                    end)
                end
            end
        end
        if EterniumUI_Window._themeDropdown then EterniumUI_Window._themeDropdown:Set(EterniumUI_CurrentThemeName, true) end
        if EterniumUI_Window._autoSaveToggle then EterniumUI_Window._autoSaveToggle:Set(EterniumUI_Window.AutoSave, true) end
        if EterniumUI_Window._transparencySlider then EterniumUI_Window._transparencySlider:Set(EterniumUI_GlobalTransparency * 100, true) end
        if EterniumUI_Window._minimizeModeDropdown then EterniumUI_Window._minimizeModeDropdown:Set(EterniumUI_Window.MinimizeMode == "shrink" and "Shrink" or "Fade", true) end
        if type(data._minimize_key) == "table" and type(data._minimize_key.value) == "string" then
            local key = Enum.KeyCode[data._minimize_key.value]
            if key then EterniumUI_MinKey = key; EterniumUI_MinMods = type(data._minimize_key.mods) == "string" and data._minimize_key.mods or "" end
        end
        for _, el in ipairs(EterniumUI_Window.Elements) do
            if data[el.Id] then EterniumUI_ApplyElementData(el, data[el.Id]) end
        end
        if ignored > 0 and not isAutoLoad then
            task.defer(function()
                if not EterniumUI_Destroyed then EterniumUI:Notify({ Title = "Config", _ContentKey = "ConfigUnregistered", _ContentArgs = { ignored }, Style = "Warning", Duration = 3 }) end
            end)
        end
        return true
    end

    local function EterniumUI_BuildWindow()
        local frame = Instance.new("CanvasGroup")
        frame.Name = "Window"
        frame.Size = UDim2.fromOffset(EterniumUI_Size.X.Offset * 0.96, EterniumUI_Size.Y.Offset * 0.96)
        frame.AnchorPoint = Vector2.new(0.5, 0.5)
        frame.Position = UDim2.new(0.5, 0, 0.5, 0)
        frame.BackgroundColor3 = EterniumUI_Theme.Background
        frame.BorderSizePixel = 0
        frame.ClipsDescendants = true
        frame.GroupTransparency = 0
        frame:SetAttribute("EterniumUI_ViewportPadding", math.max(0, tonumber(options.ViewportPadding) or 0))
        frame:SetAttribute("EterniumUI_UserScale", EterniumUI_Window.UIScale)
        frame:SetAttribute("EterniumUI_FadeFactor", 1)
        frame.Parent = EterniumUI_Gui
        local canvasManager = EterniumUI_Canvas.CreateManager(frame, EterniumUI_Window)
        if EterniumUI_PreviousCount > 0 then
            local offset = math.min(EterniumUI_PreviousCount, 5) * 24
            frame.Position = UDim2.new(0.5, offset, 0.5, offset)
            frame:SetAttribute("EterniumUI_Moved", true)
        end
        frame.BackgroundTransparency = 1
        EterniumUI_AddStroke(frame, EterniumUI_Theme.Border)
        EterniumUI_AddRadius(frame, "Window")
        EterniumUI_Paint(function() frame.BackgroundColor3 = EterniumUI_Theme.Background end)

        local titleSurface = Instance.new("Frame")
        titleSurface.Name = "EterniumUI_TitleSurface"
        titleSurface.Size = UDim2.new(1, 0, 0, EterniumUI_TITLEBAR_HEIGHT)
        titleSurface.BorderSizePixel = 0
        titleSurface.Parent = frame
        local contentSurface = Instance.new("Frame")
        contentSurface.Name = "EterniumUI_ContentSurface"
        contentSurface.Position = UDim2.fromOffset(0, EterniumUI_TITLEBAR_HEIGHT)
        contentSurface.Size = UDim2.new(1, 0, 1, -EterniumUI_TITLEBAR_HEIGHT)
        contentSurface.BorderSizePixel = 0
        contentSurface.Parent = frame
        local windowGradient = Instance.new("UIGradient")
        windowGradient.Name = "EterniumUI_WindowGlassGradient"
        windowGradient.Rotation = 90
        windowGradient.Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.new(0.96, 0.96, 0.96))
        windowGradient.Parent = contentSurface
        local function paintWindowGlass()
            local transparency = math.clamp(EterniumUI_GlobalTransparency * EterniumUI_TransparencyStrength, 0, 0.9)
            titleSurface.BackgroundColor3 = EterniumUI_Theme.Background:Lerp(EterniumUI_Theme.Card, 0.65)
            contentSurface.BackgroundColor3 = EterniumUI_Theme.Background:Lerp(EterniumUI_Theme.Text, 0.035)
            titleSurface.BackgroundTransparency = transparency
            contentSurface.BackgroundTransparency = transparency
            if frame:GetAttribute("EterniumUI_ShrinkBusy") then frame.BackgroundTransparency = transparency end
        end
        paintWindowGlass()
        EterniumUI_Paint(paintWindowGlass, frame)

        local EterniumUI_BaseSize = Vector2.new(EterniumUI_Size.X.Offset > 0 and EterniumUI_Size.X.Offset or 760, EterniumUI_Size.Y.Offset > 0 and EterniumUI_Size.Y.Offset or 500)
        local windowInteraction = {}
        local updateResponsiveLayout
        local fab
        local clampQueued = false
        local function onViewportChanged()
            if not frame.Parent then return end
            if windowInteraction.cancel then windowInteraction.cancel() end
            local usable = EterniumUI_ViewportUsable()
            local autoScale = EterniumUI_AutoViewportScale(usable)
            EterniumUI_Window._layoutAutoScale = autoScale
            if EterniumUI_Window.Minimized and EterniumUI_Window.MinimizeMode == "shrink" and EterniumUI_Window._resizeShrinkForViewport then
                local scale = EterniumUI_Window.UIScale * autoScale
                frame:SetAttribute("EterniumUI_Scale", scale)
                local scaler = frame:FindFirstChild("EterniumUI_WindowScale")
                if scaler then scaler.Scale = scale end
                EterniumUI_Window._resizeShrinkForViewport()
            else
                if not EterniumUI_Window.Minimized and EterniumUI_Window._finishShrink then EterniumUI_Window._finishShrink() end
                EterniumUI_ApplyResponsiveScale(frame, EterniumUI_BaseSize)
            end
            EterniumUI_Notify.UpdatePosition()
            local previous = EterniumUI_Window._compact
            EterniumUI_Window._mobile = EterniumUI_MobileViewport(usable)
            local scale = tonumber(frame:GetAttribute("EterniumUI_Scale")) or EterniumUI_Window.UIScale
            EterniumUI_Window._compact = usable.X / scale < 700 or frame.Size.X.Offset < 560
            if updateResponsiveLayout then
                if previous ~= nil and not previous and EterniumUI_Window._compact and EterniumUI_Window._sidebarOpen and EterniumUI_Window.SetSidebarCollapsed then
                    EterniumUI_Window:SetSidebarCollapsed(true, true)
                end
                updateResponsiveLayout()
            end
            if EterniumUI_DropdownCurrent and EterniumUI_DropdownCurrent.windowFrame == frame then EterniumUI_CloseDropdown() end
            local clampWindow = frame:GetAttribute("EterniumUI_Moved") or (EterniumUI_Window.Minimized and EterniumUI_Window.MinimizeMode == "shrink")
            if (clampWindow or fab) and not clampQueued then
                clampQueued = true
                task.defer(function()
                    clampQueued = false
                    if frame.Parent and (frame:GetAttribute("EterniumUI_Moved") or (EterniumUI_Window.Minimized and EterniumUI_Window.MinimizeMode == "shrink")) then EterniumUI_ClampToViewport(frame) end
                    if fab and fab.Parent then EterniumUI_ClampToViewport(fab) end
                end)
            end
        end
        local viewportQueued = false
        local function queueViewportChanged()
            if viewportQueued then return end
            viewportQueued = true
            task.defer(function()
                if not viewportQueued then return end
                viewportQueued = false
                onViewportChanged()
            end)
        end
        function EterniumUI_Window:SetScale(value)
            if EterniumUI_Destroyed then return false, "Window was destroyed" end
            local scale = tonumber(value)
            if not scale or scale ~= scale then return false, "Expected a number" end
            self.UIScale = math.clamp(scale, 0.8, 1.2)
            frame:SetAttribute("EterniumUI_UserScale", self.UIScale)
            if self._cancelScaleTween then self._cancelScaleTween() end
            viewportQueued = false
            onViewportChanged()
            if self._scaleSlider then self._scaleSlider:Set(self.UIScale * 100, true) end
            return true
        end

        function EterniumUI_Window:GetScale() return self.UIScale end

        EterniumUI_Window._responsiveItems = {}
        onViewportChanged()
        local cameraConnection
        local function bindCamera()
            if cameraConnection then
                if cameraConnection.Connected then cameraConnection:Disconnect() end
                EterniumUI_ScaleConns[cameraConnection] = nil
                cameraConnection = nil
            end
            pcall(function()
                cameraConnection = workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(queueViewportChanged)
                EterniumUI_ScaleConns[cameraConnection] = true
            end)
        end
        bindCamera()
        pcall(function()
            local conn = workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function() bindCamera(); queueViewportChanged() end)
            EterniumUI_ScaleConns[conn] = true
        end)
        pcall(function()
            local conn = EterniumUI_Gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(queueViewportChanged)
            EterniumUI_ScaleConns[conn] = true
        end)
        pcall(function()
            local conn = EterniumUI_Gui:GetPropertyChangedSignal("AbsolutePosition"):Connect(queueViewportChanged)
            EterniumUI_ScaleConns[conn] = true
        end)
        frame.GroupTransparency = 1
        EterniumUI_Animate(frame, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { GroupTransparency = 0 }):Play()

        local titlebar = Instance.new("Frame")
        titlebar.Size = UDim2.new(1, 0, 0, EterniumUI_TITLEBAR_HEIGHT)
        titlebar.BackgroundTransparency = 1
        titlebar.BorderSizePixel = 0
        titlebar.Parent = frame

        local tline = Instance.new("Frame")
        tline.Name = "EterniumUI_TitleDivider"
        tline.Size = UDim2.new(1, 0, 0, 1)
        tline.Position = UDim2.new(0, 0, 1, -1)
        tline.BackgroundColor3 = EterniumUI_Theme.Border
        tline.BorderSizePixel = 0
        tline.Parent = titlebar
        EterniumUI_RegTrans(tline, 1)
        EterniumUI_Paint(function() tline.BackgroundColor3 = EterniumUI_Theme.Border end)

        local tholder = Instance.new("Frame")
        tholder.BackgroundTransparency = 1
        tholder.ClipsDescendants = true
        tholder.Position = UDim2.fromOffset(16, 0)
        tholder.Size = UDim2.new(0.4, -16, 1, 0)
        tholder.Parent = titlebar

        local tlabel = Instance.new("TextLabel")
        tlabel.BackgroundTransparency = 1
        tlabel.Position = UDim2.fromOffset(0, 7)
        tlabel.Size = UDim2.new(1, 0, 0, 20)
        tlabel.Text = EterniumUI_TranslateText(EterniumUI_Name)
        tlabel.Font = EterniumUI_Brand.FontMedium
        tlabel.TextSize = 15
        tlabel.TextColor3 = EterniumUI_Theme.Text
        tlabel.TextXAlignment = Enum.TextXAlignment.Left
        tlabel.TextTruncate = Enum.TextTruncate.AtEnd
        tlabel.Parent = tholder
        EterniumUI_BindText(tlabel, "Text", EterniumUI_Name, frame)
        EterniumUI_Paint(function() tlabel.TextColor3 = EterniumUI_Theme.Text end, tlabel)

        local slabel = Instance.new("TextLabel")
        slabel.Name = "EterniumUI_TitleSubtitle"
        slabel.Position = UDim2.fromOffset(16, 29)
        slabel.Size = UDim2.new(0.4, -16, 0, 15)
        slabel.BackgroundTransparency = 1
        slabel.Text = EterniumUI_TranslateText(EterniumUI_SubTitle)
        slabel.Font = EterniumUI_Brand.FontBody
        slabel.TextSize = 12
        slabel.TextColor3 = EterniumUI_Theme.TextDim
        slabel.TextXAlignment = Enum.TextXAlignment.Left
        slabel.TextTruncate = Enum.TextTruncate.AtEnd
        slabel.Parent = titlebar
        EterniumUI_BindText(slabel, "Text", EterniumUI_SubTitle, frame)
        EterniumUI_Paint(function() slabel.TextColor3 = EterniumUI_Theme.TextDim end, slabel)

        local titleVersion = Instance.new("TextLabel")
        titleVersion.Name = "EterniumUI_TitleVersion"
        titleVersion.Position = UDim2.new(1, -140, 0.5, -10)
        titleVersion.Size = UDim2.fromOffset(52, 20)
        titleVersion.BackgroundTransparency = 1
        titleVersion.BorderSizePixel = 0
        titleVersion.Text = "v" .. EterniumUI.Version
        titleVersion.Font = EterniumUI_Brand.FontMono
        titleVersion.TextSize = 10
        titleVersion.TextColor3 = EterniumUI_Theme.TextDim
        titleVersion.Parent = titlebar
        EterniumUI_Paint(function() titleVersion.TextColor3 = EterniumUI_Theme.TextDim end, titleVersion)
        local mobileTabTitle = Instance.new("TextLabel")
        mobileTabTitle.Name = "EterniumUI_CompactTabTitle"
        mobileTabTitle.BackgroundTransparency = 1
        mobileTabTitle.Text = ""
        mobileTabTitle.Font = EterniumUI_Brand.Font
        mobileTabTitle.TextSize = 15
        mobileTabTitle.TextColor3 = EterniumUI_Theme.Text
        mobileTabTitle.TextXAlignment = Enum.TextXAlignment.Left
        mobileTabTitle.TextTruncate = Enum.TextTruncate.AtEnd
        mobileTabTitle.Active = false
        mobileTabTitle.Visible = false
        mobileTabTitle.Parent = titlebar

        local mobileTitleDivider = Instance.new("Frame")
        mobileTitleDivider.Name = "EterniumUI_CompactTitleDivider"
        mobileTitleDivider.Size = UDim2.fromOffset(1, 20)
        mobileTitleDivider.BackgroundColor3 = EterniumUI_Theme.Border
        mobileTitleDivider.BorderSizePixel = 0
        mobileTitleDivider.Active = false
        mobileTitleDivider.Visible = false
        mobileTitleDivider.Parent = titlebar
        EterniumUI_RegTrans(mobileTitleDivider, 1)
        EterniumUI_Paint(function()
            mobileTabTitle.TextColor3 = EterniumUI_Theme.Text
            mobileTitleDivider.BackgroundColor3 = EterniumUI_Theme.Border
        end, titlebar)

        local function updateTitleVersion()
            local width = math.max(1, frame.Size.X.Offset)
            local shrinking = EterniumUI_Window.Minimized and EterniumUI_Window.MinimizeMode == "shrink"
            local controlsWidth = searchEnabled and 130 or 86
            local showVersion = width >= 420 and not shrinking
            local right = math.max(16, width - controlsWidth - (showVersion and 64 or 0))
            local available = math.max(0, right - 16)
            local showSubtitle = width >= 220 and EterniumUI_TranslateText(EterniumUI_SubTitle) ~= "" and not shrinking
            tholder.Position = UDim2.fromOffset(16, 0)
            tholder.Size = UDim2.fromOffset(available, EterniumUI_TITLEBAR_HEIGHT)
            tlabel.Position = UDim2.fromOffset(0, showSubtitle and 7 or 0)
            tlabel.Size = showSubtitle and UDim2.new(1, 0, 0, 20) or UDim2.fromScale(1, 1)
            slabel.Position = UDim2.fromOffset(16, 29)
            slabel.Size = UDim2.fromOffset(available, 15)
            slabel.Visible = showSubtitle
            titleVersion.AnchorPoint = Vector2.new(1, 0.5)
            titleVersion.Position = UDim2.new(1, -(controlsWidth + 8), 0.5, 0)
            titleVersion.Size = UDim2.fromOffset(52, 18)
            titleVersion.TextXAlignment = Enum.TextXAlignment.Right
            titleVersion.Visible = showVersion
            mobileTitleDivider.Visible = false
            mobileTabTitle.Visible = false
        end
        EterniumUI_BindLocaleRefresh(slabel, updateTitleVersion)
        updateTitleVersion()

        local exitbtn = Instance.new("TextButton")
        exitbtn.Name = "EterniumUI_ExitButton"
        local titleControlSize = 30
        exitbtn.Size = UDim2.fromOffset(titleControlSize, titleControlSize)
        exitbtn.Position = UDim2.new(1, -40, 0.5, -15)
        exitbtn.BackgroundColor3 = EterniumUI_Theme.CardHover
        exitbtn.BackgroundTransparency = 1
        exitbtn.Text = "×"
        exitbtn.Font = Enum.Font.Gotham
        exitbtn.TextSize = 24
        exitbtn.TextColor3 = EterniumUI_Theme.TextDim
        exitbtn.AutoButtonColor = false
        exitbtn.Parent = titlebar
        EterniumUI_AddRadius(exitbtn, 6)
        local exitHovered = false
        EterniumUI_Paint(function()
            exitbtn.BackgroundColor3 = EterniumUI_Theme.CardHover
            exitbtn.TextColor3 = exitHovered and EterniumUI_Theme.Error or EterniumUI_Theme.TextDim
        end, exitbtn)

        local minbtn = Instance.new("TextButton")
        minbtn.Name = "EterniumUI_MinimizeButton"
        minbtn.Size = UDim2.fromOffset(titleControlSize, titleControlSize)
        minbtn.Position = UDim2.new(1, -76, 0.5, -15)
        minbtn.BackgroundColor3 = EterniumUI_Theme.CardHover
        minbtn.BackgroundTransparency = 1
        minbtn.Text = ""
        minbtn.AutoButtonColor = false
        minbtn.Parent = titlebar
        EterniumUI_AddRadius(minbtn, 6)
        local minicon = Instance.new("Frame")
        minicon.Name = "EterniumUI_MinimizeGlyph"
        minicon.Size = UDim2.fromOffset(16, 2)
        minicon.AnchorPoint = Vector2.new(0.5, 0.5)
        minicon.Position = UDim2.fromScale(0.5, 0.5)
        minicon.BackgroundColor3 = EterniumUI_Theme.TextDim
        minicon.BorderSizePixel = 0
        minicon.Active = false
        minicon.Parent = minbtn
        EterniumUI_AddRadius(minicon, 1)
        local minHovered, minIconTween = false, nil
        EterniumUI_Paint(function()
            if minIconTween then pcall(function() minIconTween:Cancel() end); minIconTween = nil end
            minbtn.BackgroundColor3 = EterniumUI_Theme.CardHover
            minicon.BackgroundColor3 = minHovered and EterniumUI_Theme.Text or EterniumUI_Theme.TextDim
        end, minbtn)

        local function EterniumUI_DockMuted()
            return EterniumUI_Theme.TextDim:Lerp(EterniumUI_Theme.Text, math.clamp(0.36 + EterniumUI_GlobalTransparency * 0.28, 0, 1))
        end
        local function EterniumUI_DockActiveColor()
            return EterniumUI_Theme.CardHover:Lerp(EterniumUI_Theme.Accent, 0.12)
        end
        local function EterniumUI_DockActiveTransparency()
            return math.clamp(0.20 + EterniumUI_GlobalTransparency * 0.35, 0, 0.9)
        end
        local sidebar = Instance.new("Frame")
        sidebar.Name = "EterniumUI_Dock"
        sidebar.AnchorPoint = Vector2.new(0.5, 1)
        sidebar.Position = UDim2.fromScale(0.5, 1)
        sidebar.Size = UDim2.fromOffset(560, 76)
        sidebar.BackgroundTransparency = 1
        sidebar.BorderSizePixel = 0
        sidebar.ClipsDescendants = false
        sidebar.ZIndex = 20
        sidebar.Parent = frame

        local glass = Instance.new("Frame")
        glass.Name = "EterniumUI_DockGlass"
        glass.Size = UDim2.fromScale(1, 1)
        glass.BackgroundColor3 = EterniumUI_Theme.Card
        glass.BorderSizePixel = 0
        glass.ZIndex = 20
        glass.Parent = sidebar
        local paintGlass
        do
            EterniumUI_AddRadius(glass, 12)
            local glassGradient = Instance.new("UIGradient")
            glassGradient.Name = "EterniumUI_DockGlassGradient"
            glassGradient.Rotation = 90
            glassGradient.Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.new(0.9, 0.9, 0.9))
            glassGradient.Parent = glass
            local glassStroke = Instance.new("UIStroke")
            glassStroke.Thickness = 1
            glassStroke.Parent = glass
            paintGlass = function()
                glass.BackgroundColor3 = EterniumUI_Theme.Card:Lerp(EterniumUI_Theme.Text, 0.10)
                glass.BackgroundTransparency = math.clamp(0.14 + EterniumUI_GlobalTransparency * 0.36, 0, 0.9)
                glassStroke.Color = EterniumUI_Theme.Text:Lerp(EterniumUI_Theme.Border, 0.55)
                glassStroke.Transparency = math.clamp(0.72 + EterniumUI_GlobalTransparency * 0.1, 0, 1)
            end
        end
        paintGlass()
        EterniumUI_Paint(paintGlass, glass)

        local tabsContainer = Instance.new("ScrollingFrame")
        tabsContainer.Name = "EterniumUI_DockTabs"
        tabsContainer.ScrollBarThickness = 0
        tabsContainer.CanvasSize = UDim2.fromOffset(0, 0)
        tabsContainer.AutomaticCanvasSize = Enum.AutomaticSize.None
        tabsContainer.ScrollingDirection = Enum.ScrollingDirection.X
        tabsContainer.BorderSizePixel = 0
        tabsContainer.BackgroundTransparency = 1
        tabsContainer.ClipsDescendants = true
        tabsContainer.Active = true
        tabsContainer.ZIndex = 22
        tabsContainer.Parent = sidebar

        local slay = Instance.new("UIListLayout")
        slay.FillDirection = Enum.FillDirection.Horizontal
        slay.VerticalAlignment = Enum.VerticalAlignment.Center
        slay.HorizontalAlignment = Enum.HorizontalAlignment.Left
        slay.Padding = UDim.new(0, 4)
        slay.SortOrder = Enum.SortOrder.LayoutOrder
        slay.Parent = tabsContainer

        local function dockButton(name, text)
            local button = Instance.new("TextButton")
            button.Name = name
            button.BackgroundColor3 = EterniumUI_Theme.CardHover
            button.BackgroundTransparency = 1
            button.BorderSizePixel = 0
            button.Text = text
            button.Font = EterniumUI_Brand.FontMedium
            button.TextSize = 20
            button.TextColor3 = EterniumUI_DockMuted()
            button.AutoButtonColor = false
            button.ZIndex = 23
            button.Parent = sidebar
            EterniumUI_AddRadius(button, 12)
            return button
        end
        local dockLeft = dockButton("EterniumUI_DockLeft", "‹")
        local dockRight = dockButton("EterniumUI_DockRight", "›")
        local dockMore = dockButton("EterniumUI_DockMore", "•••")
        dockMore.TextSize = 15
        EterniumUI_Paint(function()
            for _, button in ipairs({ dockLeft, dockRight, dockMore }) do
                button.BackgroundColor3 = EterniumUI_Theme.CardHover
                button.TextColor3 = EterniumUI_DockMuted()
            end
        end, sidebar)
        for _, button in ipairs({ dockLeft, dockRight, dockMore }) do
            button.MouseEnter:Connect(function()
                EterniumUI_Animate(button, EterniumUI_Ease.Fast, { BackgroundTransparency = 0.55, TextColor3 = EterniumUI_Theme.Text }):Play()
            end)
            button.MouseLeave:Connect(function()
                EterniumUI_Animate(button, EterniumUI_Ease.Fast, { BackgroundTransparency = 1, TextColor3 = EterniumUI_DockMuted() }):Play()
            end)
        end

        local userCard = Instance.new("Frame")
        userCard.Name = "EterniumUI_UserCard"
        userCard.AnchorPoint = Vector2.new(0, 1)
        userCard.Position = UDim2.new(0, 8, 1, -8)
        userCard.Size = UDim2.new(1, -16, 0, 52)
        userCard.BackgroundTransparency = 1
        userCard.BorderSizePixel = 0
        userCard.ClipsDescendants = true
        userCard.Parent = sidebar
        userCard.Visible = false
        local userAvatar = Instance.new("Frame")
        userAvatar.Name = "EterniumUI_UserAvatar"
        userAvatar.Size = UDim2.fromOffset(34, 34)
        userAvatar.Position = UDim2.new(0, 9, 0.5, -17)
        userAvatar.BackgroundColor3 = EterniumUI_Theme.CardHover
        userAvatar.BorderSizePixel = 0
        userAvatar.ClipsDescendants = true
        userAvatar.Parent = userCard
        EterniumUI_AddRadius(userAvatar, 17)
        EterniumUI_RegTrans(userAvatar)

        local userInitial = Instance.new("TextLabel")
        userInitial.Name = "EterniumUI_UserInitial"
        userInitial.Size = UDim2.fromScale(1, 1)
        userInitial.BackgroundTransparency = 1
        userInitial.Text = "?"
        userInitial.Font = EterniumUI_Brand.Font
        userInitial.TextSize = 14
        userInitial.TextColor3 = EterniumUI_Theme.Text
        userInitial.Parent = userAvatar

        local userImage = Instance.new("ImageLabel")
        userImage.Name = "EterniumUI_UserImage"
        userImage.Size = UDim2.fromScale(1, 1)
        userImage.BackgroundTransparency = 1
        userImage.Image = ""
        userImage.ScaleType = Enum.ScaleType.Crop
        userImage.Parent = userAvatar
        EterniumUI_AddRadius(userImage, 17)
        local function syncUserImage()
            userInitial.Visible = userImage.Image == "" or not userImage.IsLoaded
        end
        userImage:GetPropertyChangedSignal("IsLoaded"):Connect(syncUserImage)

        local displayName = Instance.new("TextLabel")
        displayName.Name = "EterniumUI_UserDisplayName"
        displayName.Position = UDim2.new(0, 52, 0, 9)
        displayName.Size = UDim2.new(1, -60, 0, 17)
        displayName.BackgroundTransparency = 1
        displayName.Text = "Player"
        displayName.Font = EterniumUI_Brand.FontMedium
        displayName.TextSize = 14
        displayName.TextColor3 = EterniumUI_Theme.Text
        displayName.TextXAlignment = Enum.TextXAlignment.Left
        displayName.TextTruncate = Enum.TextTruncate.AtEnd
        displayName.Parent = userCard

        local userName = Instance.new("TextLabel")
        userName.Name = "EterniumUI_UserName"
        userName.Position = UDim2.new(0, 52, 0, 27)
        userName.Size = UDim2.new(1, -60, 0, 14)
        userName.BackgroundTransparency = 1
        userName.Text = ""
        userName.Font = EterniumUI_Brand.FontBody
        userName.TextSize = 12
        userName.TextColor3 = EterniumUI_Theme.TextDim
        userName.TextXAlignment = Enum.TextXAlignment.Left
        userName.TextTruncate = Enum.TextTruncate.AtEnd
        userName.Parent = userCard

        local playerService
        pcall(function() playerService = game:GetService("Players") end)
        local function updateUser()
            local player
            pcall(function() player = playerService and playerService.LocalPlayer end)
            local name, shown, id = "", "Player", nil
            if player then
                pcall(function() name = tostring(player.Name or "") end)
                pcall(function() shown = tostring(player.DisplayName or player.Name or "Player") end)
                pcall(function() id = tonumber(player.UserId) end)
            end
            if shown == "" then shown = name ~= "" and name or "Player" end
            displayName.Text = shown
            userName.Text = name ~= "" and ("@" .. name) or ""
            userName.Visible = EterniumUI_Window._sidebarOpen == true and name ~= ""
            local ok, initial = pcall(function() return utf8.char(utf8.codepoint(shown, 1)) end)
            userInitial.Text = ok and initial or "?"
            userImage.Image = id and id > 0 and ("rbxthumb://type=AvatarHeadShot&id=" .. tostring(math.floor(id)) .. "&w=150&h=150") or ""
            syncUserImage()
        end
        updateUser()
        pcall(function()
            if playerService then EterniumUI_Connect(userCard, playerService:GetPropertyChangedSignal("LocalPlayer"), updateUser) end
        end)
        EterniumUI_Paint(function()
            userAvatar.BackgroundColor3 = EterniumUI_Theme.CardHover
            userInitial.TextColor3 = EterniumUI_Theme.Text
            displayName.TextColor3 = EterniumUI_Theme.Text
            userName.TextColor3 = EterniumUI_Theme.TextDim
        end, userCard)
        EterniumUI_Window.UserCard = userCard

        local content = Instance.new("Frame")
        content.Name = "EterniumUI_Content"
        content.Position = UDim2.fromOffset(0, EterniumUI_TITLEBAR_HEIGHT)
        content.Size = UDim2.new(1, 0, 1, -(EterniumUI_TITLEBAR_HEIGHT + 80))
        content.BackgroundTransparency = 1
        content.ClipsDescendants = true
        content.Parent = frame

        local sidebarBackdrop = Instance.new("TextButton")
        sidebarBackdrop.Name = "EterniumUI_DockBackdrop"
        sidebarBackdrop.BackgroundColor3 = Color3.new(0, 0, 0)
        sidebarBackdrop.BackgroundTransparency = 0.5
        sidebarBackdrop.BorderSizePixel = 0
        sidebarBackdrop.Text = ""
        sidebarBackdrop.AutoButtonColor = false
        sidebarBackdrop.Active = true
        sidebarBackdrop.ZIndex = 10
        sidebarBackdrop.Visible = false
        sidebarBackdrop.Parent = frame
        sidebarBackdrop.Activated:Connect(function()
            if EterniumUI_Window.SetSidebarCollapsed then EterniumUI_Window:SetSidebarCollapsed(true, true) end
        end)

        local dockPanel = Instance.new("Frame")
        dockPanel.Name = "EterniumUI_DockPanel"
        dockPanel.AnchorPoint = Vector2.new(0.5, 1)
        dockPanel.Position = UDim2.new(0.5, 0, 1, -84)
        dockPanel.Size = UDim2.fromOffset(380, 280)
        dockPanel.BackgroundColor3 = EterniumUI_Theme.Card
        dockPanel.BorderSizePixel = 0
        dockPanel.ClipsDescendants = true
        dockPanel.Visible = false
        dockPanel.ZIndex = 15
        dockPanel.Parent = frame
        EterniumUI_AddRadius(dockPanel, 14)
        EterniumUI_AddStroke(dockPanel, EterniumUI_Theme.Border)
        EterniumUI_RegTrans(dockPanel, 0.35)

        local dockPanelTitle = Instance.new("TextLabel")
        dockPanelTitle.Name = "EterniumUI_DockPanelTitle"
        dockPanelTitle.Position = UDim2.fromOffset(16, 8)
        dockPanelTitle.Size = UDim2.new(1, -64, 0, 32)
        dockPanelTitle.BackgroundTransparency = 1
        dockPanelTitle.Text = EterniumUI_Locale.AllTabs
        dockPanelTitle.Font = EterniumUI_Brand.FontMedium
        dockPanelTitle.TextSize = 14
        dockPanelTitle.TextXAlignment = Enum.TextXAlignment.Left
        dockPanelTitle.TextColor3 = EterniumUI_Theme.Text
        dockPanelTitle.ZIndex = 16
        dockPanelTitle.Parent = dockPanel

        local dockClose = Instance.new("TextButton")
        dockClose.Name = "EterniumUI_DockClose"
        dockClose.AnchorPoint = Vector2.new(1, 0)
        dockClose.Position = UDim2.new(1, -5, 0, 2)
        dockClose.Size = UDim2.fromOffset(40, 40)
        dockClose.BackgroundTransparency = 1
        dockClose.Text = "×"
        dockClose.Font = EterniumUI_Brand.FontBody
        dockClose.TextSize = 21
        dockClose.TextColor3 = EterniumUI_Theme.TextDim
        dockClose.AutoButtonColor = false
        dockClose.ZIndex = 16
        dockClose.Parent = dockPanel
        dockClose.Activated:Connect(function()
            if EterniumUI_Window.SetSidebarCollapsed then EterniumUI_Window:SetSidebarCollapsed(true, true) end
        end)

        local dockSearchSurface = Instance.new("Frame")
        dockSearchSurface.Name = "EterniumUI_DockSearchSurface"
        dockSearchSurface.Position = UDim2.fromOffset(12, 44)
        dockSearchSurface.Size = UDim2.new(1, -24, 0, 36)
        dockSearchSurface.BackgroundColor3 = EterniumUI_Theme.CardHover
        dockSearchSurface.BorderSizePixel = 0
        dockSearchSurface.ZIndex = 16
        dockSearchSurface.Parent = dockPanel
        EterniumUI_AddRadius(dockSearchSurface, 8)
        EterniumUI_RegTrans(dockSearchSurface, 0.3)
        local dockSearch = Instance.new("TextBox")
        dockSearch.Name = "EterniumUI_DockSearch"
        dockSearch.Position = UDim2.fromOffset(12, 0)
        dockSearch.Size = UDim2.new(1, -24, 1, 0)
        dockSearch.BackgroundTransparency = 1
        dockSearch.Text = ""
        dockSearch.PlaceholderText = EterniumUI_Locale.SearchTabs
        dockSearch.ClearTextOnFocus = false
        dockSearch.Font = EterniumUI_Brand.FontBody
        dockSearch.TextSize = 13
        dockSearch.TextXAlignment = Enum.TextXAlignment.Left
        dockSearch.TextColor3 = EterniumUI_Theme.Text
        dockSearch.PlaceholderColor3 = EterniumUI_Theme.TextDim
        dockSearch.ZIndex = 17
        dockSearch.Parent = dockSearchSurface

        local dockList = Instance.new("ScrollingFrame")
        dockList.Name = "EterniumUI_DockList"
        dockList.Position = UDim2.fromOffset(8, 86)
        dockList.Size = UDim2.new(1, -16, 1, -94)
        dockList.BackgroundTransparency = 1
        dockList.BorderSizePixel = 0
        dockList.ScrollBarThickness = 3
        dockList.ScrollBarImageColor3 = EterniumUI_Theme.BorderHover
        dockList.CanvasSize = UDim2.fromOffset(0, 0)
        dockList.AutomaticCanvasSize = Enum.AutomaticSize.None
        dockList.ScrollingDirection = Enum.ScrollingDirection.Y
        dockList.ClipsDescendants = true
        dockList.Visible = false
        dockList.ZIndex = 16
        dockList.Parent = dockPanel
        local dockListLayout = Instance.new("UIListLayout")
        dockListLayout.SortOrder = Enum.SortOrder.LayoutOrder
        dockListLayout.Padding = UDim.new(0, 2)
        dockListLayout.Parent = dockList
        local dockListPadding = Instance.new("UIPadding")
        dockListPadding.PaddingTop = UDim.new(0, 2)
        dockListPadding.PaddingBottom = UDim.new(0, 2)
        dockListPadding.PaddingLeft = UDim.new(0, 2)
        dockListPadding.PaddingRight = UDim.new(0, 5)
        dockListPadding.Parent = dockList
        canvasManager:Register(dockList, dockListLayout, dockListPadding)

        local dockEmpty = Instance.new("TextLabel")
        dockEmpty.Name = "EterniumUI_DockEmpty"
        dockEmpty.Position = UDim2.fromOffset(12, 86)
        dockEmpty.Size = UDim2.new(1, -24, 1, -94)
        dockEmpty.BackgroundTransparency = 1
        dockEmpty.Text = EterniumUI_Locale.NoTabs
        dockEmpty.Font = EterniumUI_Brand.FontBody
        dockEmpty.TextSize = 13
        dockEmpty.TextColor3 = EterniumUI_Theme.TextDim
        dockEmpty.TextWrapped = true
        dockEmpty.Visible = false
        dockEmpty.ZIndex = 17
        dockEmpty.Parent = dockPanel
        EterniumUI_Paint(function()
            dockPanel.BackgroundColor3 = EterniumUI_Theme.Card
            dockPanelTitle.TextColor3 = EterniumUI_Theme.Text
            dockClose.TextColor3 = EterniumUI_Theme.TextDim
            dockSearchSurface.BackgroundColor3 = EterniumUI_Theme.CardHover
            dockSearch.TextColor3 = EterniumUI_Theme.Text
            dockSearch.PlaceholderColor3 = EterniumUI_Theme.TextDim
            dockList.ScrollBarImageColor3 = EterniumUI_Theme.BorderHover
            dockEmpty.TextColor3 = EterniumUI_Theme.TextDim
        end, dockPanel)

        local function EterniumUI_ContentSidebarWidth() return 0 end

        local registry = {}
        local activeData = nil
        local function cancelDockAnimations(data)
            if not data or not data.DockTweens then return end
            for _, tween in pairs(data.DockTweens) do pcall(function() tween:Cancel() end) end
            table.clear(data.DockTweens)
        end
        local function animateDock(data, key, target, info, properties)
            data.DockTweens = data.DockTweens or {}
            local previous = data.DockTweens[key]
            if previous then pcall(function() previous:Cancel() end) end
            local tween = EterniumUI_Animate(target, info, properties)
            data.DockTweens[key] = tween
            tween.Completed:Connect(function()
                if data.DockTweens and data.DockTweens[key] == tween then data.DockTweens[key] = nil end
            end)
            tween:Play()
        end
        local function updateDockListFilter()
            local query = EterniumUI_SearchText(dockSearch.Text):gsub("^%s+", ""):gsub("%s+$", "")
            local count = 0
            for _, data in ipairs(registry) do
                local matches = query == "" or (data.DockSearchText or ""):find(query, 1, true) ~= nil
                if data.PanelButton and data.PanelButton.Parent then
                    if data.PanelButton.Visible ~= matches then data.PanelButton.Visible = matches end
                    if matches then count = count + 1 end
                end
            end
            dockEmpty.Visible = EterniumUI_Window._sidebarOpen == true and count == 0
        end
        dockSearch:GetPropertyChangedSignal("Text"):Connect(function()
            dockList.CanvasPosition = Vector2.new(0, 0)
            updateDockListFilter()
        end)
        EterniumUI_BindLocaleRefresh(dockPanel, function()
            dockPanelTitle.Text = EterniumUI_Locale.AllTabs
            dockSearch.PlaceholderText = EterniumUI_Locale.SearchTabs
            dockEmpty.Text = EterniumUI_Locale.NoTabs
            updateDockListFilter()
        end)
        local function registerResponsive(data, update)
            table.insert(EterniumUI_Window._responsiveItems, update)
            table.insert(data.ResponsiveItems, update)
        end
        function EterniumUI_Window:_refreshTabTransparency()
            paintWindowGlass()
            paintGlass()
            for _, button in ipairs({ dockLeft, dockRight, dockMore }) do
                button.TextColor3 = EterniumUI_DockMuted()
            end
            for _, data in ipairs(registry) do
                cancelDockAnimations(data)
                if data.Button.Parent then
                    data.Button.BackgroundColor3 = data.Active and EterniumUI_DockActiveColor() or EterniumUI_Theme.CardHover
                    data.Button.BackgroundTransparency = data.Active and EterniumUI_DockActiveTransparency() or 1
                    data.Label.TextColor3 = data.Active and EterniumUI_Theme.Text or EterniumUI_DockMuted()
                    data.IconInitial.TextColor3 = data.Active and EterniumUI_Theme.Accent or EterniumUI_DockMuted()
                    if data.Icon and data.Icon.Parent then data.Icon.ImageColor3 = data.Active and EterniumUI_Theme.Accent or EterniumUI_DockMuted() end
                end
                if data.PanelButton and data.PanelButton.Parent then
                    data.PanelButton.BackgroundTransparency = data.Active and EterniumUI_DockActiveTransparency() or 1
                    data.PanelButton.TextColor3 = data.Active and EterniumUI_Theme.Text or EterniumUI_DockMuted()
                end
            end
        end
        local searchHeight = 0
        local searchBox, searchEmpty, searchScopeButton, globalResults, pageHeading, compactSearchToggle
        local updateSearchLayout, updateSearchControls, selectTab
        local mobileSearchHeader, compactSearchOpen = false, false
        local searchValue = ""
        local searchGlobal = searchEnabled and (options.SearchScope == "global" or options.SearchScope == "all") or false
        local searchScrollPositions = {}
        local globalGroupPool, globalResultPool = {}, {}
        local refreshQueued, updatingSearchBox = false, false

        local function syncSectionVisibility(data)
            for _, group in ipairs(data.SearchSections) do
                local slot = group.header.Parent
                if slot and slot.Name == "EterniumUI_SectionBlock" and slot.Visible ~= group.header.Visible then
                    slot.Visible = group.header.Visible
                end
            end
            for _, group in ipairs(data.SectionRows) do
                local anyVisible = false
                for _, slot in ipairs(group.slots) do
                    if slot.Parent and slot.Visible then anyVisible = true; break end
                end
                if group.container.Parent and group.container.Visible ~= anyVisible then group.container.Visible = anyVisible end
            end
            for _, update in ipairs(data.ResponsiveItems) do update(EterniumUI_Window._compact, EterniumUI_Window._twoColumns) end
        end

        local function restoreSearch(data)
            if not data or not data.Searching then return end
            for _, item in ipairs(data.SearchItems) do
                if item.row.Parent and item.row.Visible ~= item.originalVisible then item.row.Visible = item.originalVisible end
                item.originalVisible = nil
            end
            for _, group in ipairs(data.SearchSections) do
                if group.header.Parent and group.header.Visible ~= group.originalHeader then group.header.Visible = group.originalHeader end
                if group.body and group.body.Parent and group.body.Visible ~= group.originalBody then group.body.Visible = group.originalBody end
                local rotation = group.originalBody and 0 or -90
                if group.chevron and group.chevron.Parent and group.chevron.Rotation ~= rotation then group.chevron.Rotation = rotation end
                group.originalHeader, group.originalBody, group.searchOverride = nil, nil, nil
            end
            data.Searching = false
            syncSectionVisibility(data)
        end

        local function filterSearch(data, query)
            if not data then return 0 end
            if query == "" then restoreSearch(data); return 0 end
            if not data.Searching then
                data.Searching = true
                for _, item in ipairs(data.SearchItems) do item.originalVisible = item.row.Visible end
                for _, group in ipairs(data.SearchSections) do
                    group.originalHeader = group.header.Visible
                    group.originalBody = group.body and group.body.Visible or false
                    group.searchOverride = nil
                end
            end
            for _, group in ipairs(data.SearchSections) do
                group.match = (group.header:GetAttribute("EterniumUI_SearchFolded") or ""):find(query, 1, true) ~= nil
                group.matches = 0
            end
            local count = 0
            for _, item in ipairs(data.SearchItems) do
                local row, group = item.row, item.section
                local inSection = not group or group.originalHeader
                local match = row.Parent and item.originalVisible and inSection and not row:GetAttribute("EterniumUI_SearchSkip") and
                    ((group and group.match) or (row:GetAttribute("EterniumUI_SearchFolded") or ""):find(query, 1, true) ~= nil)
                local visible = match and true or false
                if row.Visible ~= visible then row.Visible = visible end
                if match then
                    count = count + 1
                    if group then group.matches = group.matches + 1 end
                end
            end
            for _, group in ipairs(data.SearchSections) do
                local visible = group.originalHeader and (group.match or group.matches > 0)
                local headerVisible = visible and true or false
                if group.header.Visible ~= headerVisible then group.header.Visible = headerVisible end
                local bodyVisible = visible and (group.searchOverride == nil or group.searchOverride)
                local showBody = bodyVisible and true or false
                if group.body and group.body.Parent and group.body.Visible ~= showBody then group.body.Visible = showBody end
                local rotation = bodyVisible and 0 or -90
                if group.chevron and group.chevron.Parent and group.chevron.Rotation ~= rotation then group.chevron.Rotation = rotation end
                if visible and group.match and group.matches == 0 then count = count + 1 end
            end
            syncSectionVisibility(data)
            return count
        end

        local function hideUnusedGlobalResults(usedGroups, usedResults)
            for i = usedGroups + 1, #globalGroupPool do
                if globalGroupPool[i].Visible then globalGroupPool[i].Visible = false end
            end
            for i = usedResults + 1, #globalResultPool do
                local entry = globalResultPool[i]
                if entry.button.Visible then entry.button.Visible = false end
                entry.data, entry.row, entry.section = nil, nil, nil
            end
        end
        local function clearGlobalResults()
            hideUnusedGlobalResults(0, 0)
        end

        local function updateScopeText()
            local oldScope = searchScopeButton and searchScopeButton.Text
            local oldHint = searchBox and searchBox.PlaceholderText
            if searchScopeButton then
                searchScopeButton.Text = searchGlobal and EterniumUI_Locale.SearchScopeAll or EterniumUI_Locale.SearchScopeTab
                searchScopeButton.TextColor3 = searchGlobal and EterniumUI_Theme.Accent or EterniumUI_Theme.TextDim
            end
            if searchBox then searchBox.PlaceholderText = searchGlobal and EterniumUI_Locale.SearchAll or EterniumUI_Locale.SearchTab end
            if updateSearchLayout and searchBox and searchBox.Parent and
               (oldScope ~= searchScopeButton.Text or oldHint ~= searchBox.PlaceholderText) then
                updateSearchLayout(EterniumUI_Window._compact)
            end
        end

        local function renderGlobalResults(query)
            if not globalResults then return 0 end
            local total, order, groupCount = 0, 0, 0
            local function resultTitle(row)
                local title = row:GetAttribute("EterniumUI_SearchTitle") or ""
                if title:match("%S") then return title end
                local description = row:GetAttribute("EterniumUI_SearchDescription") or ""
                local summary = description:gsub("%s+", " "):gsub("^%s+", ""):gsub("%s+$", "")
                return summary
            end
            local function addGroup(title)
                order = order + 1
                groupCount = groupCount + 1
                local label = globalGroupPool[groupCount]
                if not label then
                    label = Instance.new("TextLabel")
                    label.Name = "EterniumUI_GlobalGroup"
                    label:SetAttribute("EterniumUI_GlobalEntry", true)
                    label.Size = UDim2.new(1, 0, 0, 29)
                    label.BackgroundTransparency = 1
                    label.Font = EterniumUI_Brand.FontMedium
                    label.TextSize = 12
                    label.TextXAlignment = Enum.TextXAlignment.Left
                    label.TextTruncate = Enum.TextTruncate.AtEnd
                    label.Parent = globalResults
                    globalGroupPool[groupCount] = label
                end
                if label.LayoutOrder ~= order then label.LayoutOrder = order end
                if label.Text ~= title then label.Text = title end
                if label.TextColor3 ~= EterniumUI_Theme.TextDim then label.TextColor3 = EterniumUI_Theme.TextDim end
                if not label.Visible then label.Visible = true end
            end
            local function addResult(data, row, section)
                local title = resultTitle(row)
                if title == "" then return end
                total = total + 1
                order = order + 1
                local entry = globalResultPool[total]
                if not entry then
                    local button = Instance.new("TextButton")
                    button.Name = "EterniumUI_GlobalResult"
                    button:SetAttribute("EterniumUI_GlobalEntry", true)
                    button.BorderSizePixel = 0
                    button.Font = EterniumUI_Brand.FontBody
                    button.TextSize = EterniumUI_Visual.ControlText
                    button.TextXAlignment = Enum.TextXAlignment.Left
                    button.TextTruncate = Enum.TextTruncate.AtEnd
                    button.AutoButtonColor = false
                    button.Parent = globalResults
                    EterniumUI_AddRadius(button, 6)
                    local pad = Instance.new("UIPadding")
                    pad.PaddingLeft = UDim.new(0, 10)
                    pad.PaddingRight = UDim.new(0, 10)
                    pad.Parent = button
                    entry = { button = button }
                    globalResultPool[total] = entry
                    button.MouseEnter:Connect(function() button.BackgroundTransparency = 0.5 end)
                    button.MouseLeave:Connect(function() button.BackgroundTransparency = 1 end)
                    button.Activated:Connect(function()
                        local target, targetRow, targetSection = entry.data, entry.row, entry.section
                        if EterniumUI_Destroyed or not target or not targetRow or not target.Page.Parent or not targetRow.Parent then return end
                        searchValue = ""
                        if mobileSearchHeader and compactSearchOpen then
                            compactSearchOpen = false
                            if searchBox and UserInputService:GetFocusedTextBox() == searchBox then searchBox:ReleaseFocus() end
                        end
                        if searchBox then searchBox.Text = "" end
                        if mobileSearchHeader and updateSearchLayout then updateSearchLayout(EterniumUI_Window._compact) end
                        if updateSearchControls then updateSearchControls() end
                        if selectTab then selectTab(target) end
                        if targetSection and targetSection.setCollapsed then targetSection.setCollapsed(false) end
                        task.delay(0.05, function()
                            if EterniumUI_Destroyed or activeData ~= target or searchValue ~= "" or not targetRow.Parent or not target.Page.Parent then return end
                            local scale = EterniumUI_Canvas.FrameVisualScale(frame)
                            local delta = (targetRow.AbsolutePosition.Y - target.Page.AbsolutePosition.Y) / scale
                            local maxY = math.max(0, target.Page.CanvasSize.Y.Offset - target.Page.AbsoluteSize.Y / scale)
                            local currentY = target.Page.CanvasPosition and target.Page.CanvasPosition.Y or 0
                            canvasManager:Forget(target.Page)
                            target.Page.CanvasPosition = Vector2.new(0, math.clamp(currentY + delta - EterniumUI_HeaderGap, 0, maxY))
                        end)
                    end)
                end
                entry.data, entry.row, entry.section = data, row, section
                local button = entry.button
                if button.LayoutOrder ~= order then button.LayoutOrder = order end
                local size, height = button.Size, UserInputService.TouchEnabled and 44 or 36
                if size.X.Scale ~= 1 or size.X.Offset ~= 0 or size.Y.Scale ~= 0 or size.Y.Offset ~= height then
                    button.Size = UDim2.new(1, 0, 0, height)
                end
                if button.BackgroundColor3 ~= EterniumUI_Theme.CardHover then button.BackgroundColor3 = EterniumUI_Theme.CardHover end
                if button.BackgroundTransparency ~= 1 then button.BackgroundTransparency = 1 end
                if button.TextColor3 ~= EterniumUI_Theme.Text then button.TextColor3 = EterniumUI_Theme.Text end
                if button.Text ~= title then button.Text = title end
                if not button.Visible then button.Visible = true end
            end
            for _, data in ipairs(registry) do
                local found = {}
                local sectionsWithItems, sectionMatches = {}, {}
                for _, item in ipairs(data.SearchItems) do
                    local row, section = item.row, item.section
                    local sectionVisible = not section or (section.header and section.header.Parent and section.header.Visible)
                    if row.Parent and row.Visible and sectionVisible and not row:GetAttribute("EterniumUI_SearchSkip") then
                        local sectionMatch = false
                        if section then
                            sectionMatch = sectionMatches[section]
                            if sectionMatch == nil then
                                sectionMatch = (section.header:GetAttribute("EterniumUI_SearchFolded") or ""):find(query, 1, true) ~= nil
                                sectionMatches[section] = sectionMatch
                            end
                        end
                        if (sectionMatch or (row:GetAttribute("EterniumUI_SearchFolded") or ""):find(query, 1, true) ~= nil) and resultTitle(row) ~= "" then
                            found[#found + 1] = row
                            found[#found + 1] = section or false
                            if section then sectionsWithItems[section] = true end
                        end
                    end
                end
                for _, section in ipairs(data.SearchSections) do
                    local header = section.header
                    if header and header.Parent and header.Visible and not sectionsWithItems[section] and
                       (header:GetAttribute("EterniumUI_SearchFolded") or ""):find(query, 1, true) then
                        found[#found + 1] = header
                        found[#found + 1] = section
                    end
                end
                if #found > 0 then
                    addGroup(data.Title)
                    for i = 1, #found, 2 do addResult(data, found[i], found[i + 1] or nil) end
                end
            end
            hideUnusedGlobalResults(groupCount, total)
            return total
        end

        local function applySearch(resetScroll)
            if EterniumUI_Destroyed or not frame.Parent then return end
            if resetScroll then table.clear(searchScrollPositions) end
            local query = EterniumUI_SearchText(searchValue):gsub("^%s+", ""):gsub("%s+$", "")
            local useGlobal = searchGlobal and query ~= "" and globalResults ~= nil
            local count
            if useGlobal then
                restoreSearch(activeData)
                count = renderGlobalResults(query)
                if activeData and activeData.Page and activeData.Page.Visible then activeData.Page.Visible = false end
                local showResults = count > 0
                if globalResults.Visible ~= showResults then globalResults.Visible = showResults end
                if resetScroll then
                    canvasManager:Forget(globalResults)
                    globalResults.CanvasPosition = Vector2.new(0, 0)
                end
            else
                if globalResults then
                    if globalResults.Visible then globalResults.Visible = false end
                    clearGlobalResults()
                end
                if activeData and activeData.Page and not activeData.Page.Visible then activeData.Page.Visible = true end
                count = filterSearch(activeData, query)
                if resetScroll and activeData and activeData.Page then
                    canvasManager:Forget(activeData.Page)
                    activeData.Page.CanvasPosition = Vector2.new(0, 0)
                end
            end
            if searchEmpty then
                local showEmpty = activeData ~= nil and query ~= "" and count == 0
                if searchEmpty.Visible ~= showEmpty then searchEmpty.Visible = showEmpty end
            end
        end

        local function queueSearch()
            if refreshQueued or not activeData or searchValue == "" then return end
            refreshQueued = true
            task.defer(function()
                refreshQueued = false
                if not EterniumUI_Destroyed then applySearch(false) end
            end)
        end

        do
            pageHeading = Instance.new("TextLabel")
            pageHeading.Name = "EterniumUI_ActiveTabTitle"
            pageHeading.Position = UDim2.fromOffset(EterniumUI_PagePadding, 20)
            pageHeading.Size = UDim2.new(0.58, -(EterniumUI_PagePadding * 1.5 + 8), 0, 24)
            pageHeading.BackgroundTransparency = 1
            pageHeading.Text = ""
            pageHeading.Font = EterniumUI_Brand.Font
            pageHeading.TextSize = 18
            pageHeading.TextColor3 = EterniumUI_Theme.Text
            pageHeading.TextXAlignment = Enum.TextXAlignment.Left
            pageHeading.TextTruncate = Enum.TextTruncate.AtEnd
            pageHeading.Parent = content
            EterniumUI_Paint(function() pageHeading.TextColor3 = EterniumUI_Theme.Text end, content)

            local compactSearchRing, compactSearchHandle
            if searchEnabled then
                compactSearchToggle = Instance.new("TextButton")
                compactSearchToggle.Name = "EterniumUI_CompactSearchToggle"
                compactSearchToggle.AnchorPoint = Vector2.new(1, 0.5)
                compactSearchToggle.Position = UDim2.new(1, -84, 0.5, 0)
                compactSearchToggle.Size = UDim2.fromOffset(44, 44)
                compactSearchToggle.BackgroundColor3 = EterniumUI_Theme.CardHover
                compactSearchToggle.BackgroundTransparency = 1
                compactSearchToggle.Text = ""
                compactSearchToggle.Font = EterniumUI_Brand.FontBody
                compactSearchToggle.TextSize = 22
                compactSearchToggle.TextColor3 = EterniumUI_Theme.TextDim
                compactSearchToggle.AutoButtonColor = false
                compactSearchToggle.Active = true
                compactSearchToggle.Visible = false
                compactSearchToggle.Parent = titlebar
                EterniumUI_AddRadius(compactSearchToggle, "Theme")

                compactSearchRing = Instance.new("Frame")
                compactSearchRing.Name = "EterniumUI_SearchToggleRing"
                compactSearchRing.AnchorPoint = Vector2.new(0.5, 0.5)
                compactSearchRing.Position = UDim2.new(0.5, -2, 0.5, -2)
                compactSearchRing.Size = UDim2.fromOffset(13, 13)
                compactSearchRing.BackgroundTransparency = 1
                compactSearchRing.Active = false
                compactSearchRing.BorderSizePixel = 0
                compactSearchRing.Parent = compactSearchToggle
                EterniumUI_AddRadius(compactSearchRing, 7)
                local compactSearchStroke = Instance.new("UIStroke")
                compactSearchStroke.Thickness = 1.5
                compactSearchStroke.Color = EterniumUI_Theme.TextDim
                compactSearchStroke.Parent = compactSearchRing

                compactSearchHandle = Instance.new("Frame")
                compactSearchHandle.Name = "EterniumUI_SearchToggleHandle"
                compactSearchHandle.Position = UDim2.new(0.5, 2, 0.5, 4)
                compactSearchHandle.Size = UDim2.fromOffset(7, 2)
                compactSearchHandle.Rotation = 45
                compactSearchHandle.BackgroundColor3 = EterniumUI_Theme.TextDim
                compactSearchHandle.Active = false
                compactSearchHandle.BorderSizePixel = 0
                compactSearchHandle.Parent = compactSearchToggle
                EterniumUI_Paint(function()
                    compactSearchToggle.BackgroundColor3 = EterniumUI_Theme.CardHover
                    compactSearchToggle.TextColor3 = EterniumUI_Theme.TextDim
                    compactSearchStroke.Color = EterniumUI_Theme.TextDim
                    compactSearchHandle.BackgroundColor3 = EterniumUI_Theme.TextDim
                end, compactSearchToggle)
            end

            local searchBar
            local searchBarWidth, scopeButtonWidth = 0, 42
            local stackedSearchControls, showSearchIcon = false, true
            local appliedSearchControls
            local cachedHint, cachedHintFont, cachedHintSize, cachedHintWidth
            local cachedScope, cachedScopeFont, cachedScopeSize, cachedScopeWidth
            local function measureSearchText(text, size, font)
                text = tostring(text or "")
                local ok, bounds = pcall(function()
                    return TextService:GetTextSize(text, size, font, Vector2.new(100000, 1000))
                end)
                if ok and bounds and type(bounds.X) == "number" and (bounds.X > 0 or text == "") then return math.ceil(bounds.X) end
                return math.ceil(#text * size * 0.6)
            end
            if searchEnabled then
                searchBar = Instance.new("Frame")
                searchBar.Name = "EterniumUI_SearchBar"
                searchBar.Position = UDim2.fromOffset(EterniumUI_PagePadding, 34)
                searchBar.Size = UDim2.new(1, -2 * EterniumUI_PagePadding, 0, 34)
                searchBar.BackgroundColor3 = EterniumUI_Theme.Card
                searchBar.BorderSizePixel = 0
                searchBar.Parent = content
                EterniumUI_AddRadius(searchBar, "Theme")
                local searchFocused, searchStroke = false, nil
                EterniumUI_Paint(function()
                    if searchStroke then searchStroke.Color = searchFocused and EterniumUI_Theme.Accent or EterniumUI_Theme.Border end
                end, searchBar)
                searchStroke = EterniumUI_AddStroke(searchBar, EterniumUI_Theme.Border)
                EterniumUI_RegTrans(searchBar)
                local searchIcon = EterniumUI_CreateIcon(searchBar, "search", 14)
                searchIcon.Name = "EterniumUI_SearchIcon"
                searchIcon.Position = UDim2.fromOffset(10, 10)
                searchIcon.ImageColor3 = EterniumUI_Theme.TextDim
                searchBox = Instance.new("TextBox")
                searchBox.Name = "EterniumUI_SearchInput"
                searchBox.Position = UDim2.fromOffset(30, 0)
                searchBox.Size = UDim2.new(1, -76, 1, 0)
                searchBox.BackgroundTransparency = 1
                searchBox.ClipsDescendants = true
                searchBox.Text = ""
                searchBox.PlaceholderText = EterniumUI_Locale.SearchTab
                searchBox.ClearTextOnFocus = false
                searchBox.Font = EterniumUI_Brand.FontBody
                searchBox.TextSize = 12
                searchBox.TextColor3 = EterniumUI_Theme.Text
                searchBox.PlaceholderColor3 = EterniumUI_Theme.TextDim
                searchBox.TextXAlignment = Enum.TextXAlignment.Left
                searchBox.Parent = searchBar
                searchBox.Focused:Connect(function()
                    searchFocused = true
                    EterniumUI_Animate(searchStroke, EterniumUI_Ease.Fast, { Color = EterniumUI_Theme.Accent }):Play()
                    EterniumUI_Animate(searchIcon, EterniumUI_Ease.Fast, { ImageColor3 = EterniumUI_Theme.Accent }):Play()
                end)
                searchBox.FocusLost:Connect(function()
                    searchFocused = false
                    EterniumUI_Animate(searchStroke, EterniumUI_Ease.Fast, { Color = EterniumUI_Theme.Border }):Play()
                    EterniumUI_Animate(searchIcon, EterniumUI_Ease.Fast, { ImageColor3 = EterniumUI_Theme.TextDim }):Play()
                end)
                local clear = Instance.new("TextButton")
                clear.Name = "EterniumUI_SearchClear"
                clear.AnchorPoint = Vector2.new(1, 0)
                clear.Position = UDim2.new(1, 0, 0, 0)
                clear.Size = UDim2.fromOffset(34, 34)
                clear.BackgroundTransparency = 1
                clear.Text = "×"
                clear.TextSize = 18
                clear.TextColor3 = EterniumUI_Theme.TextDim
                clear.Font = EterniumUI_Brand.FontBody
                clear.AutoButtonColor = false
                clear.Visible = false
                clear.Parent = searchBar
                searchScopeButton = Instance.new("TextButton")
                searchScopeButton.Name = "EterniumUI_SearchScope"
                searchScopeButton.AnchorPoint = Vector2.new(1, 0.5)
                searchScopeButton.Position = UDim2.new(1, 0, 0.5, 0)
                searchScopeButton.Size = UDim2.fromOffset(42, 28)
                searchScopeButton.BackgroundTransparency = 1
                searchScopeButton.Text = ""
                searchScopeButton.Font = EterniumUI_Brand.FontMedium
                searchScopeButton.TextSize = 11
                searchScopeButton.TextColor3 = EterniumUI_Theme.TextDim
                searchScopeButton.TextTruncate = Enum.TextTruncate.AtEnd
                searchScopeButton.AutoButtonColor = false
                searchScopeButton.Parent = searchBar
                updateSearchControls = function()
                    local hasText = searchValue ~= ""
                    local mobile = EterniumUI_Window._mobile == true
                    local rowWidth = stackedSearchControls and searchBarWidth or nil
                    if appliedSearchControls and appliedSearchControls.hasText == hasText and appliedSearchControls.mobile == mobile and
                       appliedSearchControls.stacked == stackedSearchControls and appliedSearchControls.showIcon == showSearchIcon and
                       appliedSearchControls.scopeWidth == scopeButtonWidth and appliedSearchControls.rowWidth == rowWidth then return end
                    appliedSearchControls = { hasText = hasText, mobile = mobile, stacked = stackedSearchControls, showIcon = showSearchIcon,
                        scopeWidth = scopeButtonWidth, rowWidth = rowWidth }
                    clear.Visible = hasText
                    if stackedSearchControls then
                        local inputLeft = showSearchIcon and 30 or 6
                        local inputHeight = mobile and 36 or 30
                        local buttonTop = mobile and 36 or 32
                        local buttonHeight = mobile and 36 or 28
                        searchIcon.Visible = showSearchIcon
                        searchIcon.Position = UDim2.fromOffset(10, math.floor((inputHeight - 14) / 2))
                        searchBox.Position = UDim2.fromOffset(inputLeft, 0)
                        searchBox.Size = UDim2.new(1, -(inputLeft + 6), 0, inputHeight)
                        local buttonLimit = math.max(1, (searchBarWidth - 12) / (hasText and 2 or 1))
                        searchScopeButton.AnchorPoint = Vector2.new(0, 0)
                        searchScopeButton.Position = UDim2.fromOffset(4, buttonTop)
                        searchScopeButton.Size = UDim2.fromOffset(math.min(scopeButtonWidth, buttonLimit), buttonHeight)
                        clear.AnchorPoint = Vector2.new(1, 0)
                        clear.Position = UDim2.new(1, -4, 0, buttonTop)
                        clear.Size = UDim2.fromOffset(math.min(mobile and 40 or 34, buttonLimit), buttonHeight)
                    else
                        local barHeight = mobile and 40 or 34
                        searchIcon.Visible = true
                        searchIcon.Position = UDim2.fromOffset(10, math.floor((barHeight - 14) / 2))
                        searchBox.Position = UDim2.fromOffset(30, 0)
                        local clearWidth = hasText and (mobile and 40 or 34) or 0
                        searchBox.Size = UDim2.new(1, -(30 + scopeButtonWidth + 4 + clearWidth), 1, 0)
                        searchScopeButton.AnchorPoint = Vector2.new(1, 0.5)
                        searchScopeButton.Position = UDim2.new(1, -clearWidth, 0.5, 0)
                        searchScopeButton.Size = UDim2.fromOffset(scopeButtonWidth, mobile and 40 or 28)
                        clear.AnchorPoint = Vector2.new(1, 0)
                        clear.Position = UDim2.new(1, 0, 0, 0)
                        clear.Size = UDim2.fromOffset(mobile and 40 or 34, barHeight)
                    end
                end
                updateScopeText()
                searchEmpty = Instance.new("TextLabel")
                searchEmpty.Name = "EterniumUI_SearchEmpty"
                searchEmpty.Position = UDim2.fromOffset(12, searchHeight)
                searchEmpty.Size = UDim2.new(1, -24, 1, -searchHeight)
                searchEmpty.BackgroundTransparency = 1
                searchEmpty.Text = EterniumUI_Locale.SearchEmpty
                searchEmpty.Font = EterniumUI_Brand.FontBody
                searchEmpty.TextSize = 13
                searchEmpty.TextColor3 = EterniumUI_Theme.TextDim
                searchEmpty.TextWrapped = true
                searchEmpty.Visible = false
                searchEmpty.Parent = content
                globalResults = Instance.new("ScrollingFrame")
                globalResults.Name = "EterniumUI_GlobalSearchResults"
                globalResults.Position = UDim2.fromOffset(0, searchHeight)
                globalResults.Size = UDim2.new(1, 0, 1, -searchHeight)
                globalResults.BackgroundTransparency = 1
                globalResults.BorderSizePixel = 0
                globalResults.ScrollBarThickness = 3
                globalResults.ScrollBarImageColor3 = EterniumUI_Theme.BorderHover
                globalResults.AutomaticCanvasSize = Enum.AutomaticSize.None
                globalResults.CanvasSize = UDim2.fromOffset(0, 0)
                globalResults.ScrollingDirection = Enum.ScrollingDirection.Y
                globalResults.Visible = false
                globalResults.Parent = content
                local resultsLayout = Instance.new("UIListLayout")
                resultsLayout.SortOrder = Enum.SortOrder.LayoutOrder
                resultsLayout.Padding = UDim.new(0, 2)
                resultsLayout.Parent = globalResults
                local resultsPadding = Instance.new("UIPadding")
                resultsPadding.PaddingTop = UDim.new(0, EterniumUI_HeaderGap)
                resultsPadding.PaddingBottom = UDim.new(0, 16)
                resultsPadding.PaddingLeft = UDim.new(0, EterniumUI_PagePadding)
                resultsPadding.PaddingRight = UDim.new(0, EterniumUI_PagePadding)
                resultsPadding.Parent = globalResults
                canvasManager:Register(globalResults, resultsLayout, resultsPadding)
                EterniumUI_Paint(function()
                    globalResults.ScrollBarImageColor3 = EterniumUI_Theme.BorderHover
                    for _, child in ipairs(globalResults:GetChildren()) do
                        if child:GetAttribute("EterniumUI_GlobalEntry") then
                            if child:IsA("TextButton") then
                                child.BackgroundColor3 = EterniumUI_Theme.CardHover
                                child.TextColor3 = EterniumUI_Theme.Text
                            elseif child:IsA("TextLabel") then
                                child.TextColor3 = EterniumUI_Theme.TextDim
                            end
                        end
                    end
                end, globalResults)
                EterniumUI_Paint(function()
                    searchBar.BackgroundColor3 = EterniumUI_Theme.Card
                    searchIcon.ImageColor3 = searchFocused and EterniumUI_Theme.Accent or EterniumUI_Theme.TextDim
                    searchBox.TextColor3 = EterniumUI_Theme.Text
                    searchBox.PlaceholderColor3 = EterniumUI_Theme.TextDim
                    clear.TextColor3 = EterniumUI_Theme.TextDim
                    updateScopeText()
                    searchEmpty.TextColor3 = EterniumUI_Theme.TextDim
                end, searchBar)
                EterniumUI_OnLocaleChange(function()
                    if searchBox.Parent then updateScopeText() end
                    if searchEmpty.Parent then searchEmpty.Text = EterniumUI_Locale.SearchEmpty end
                    queueSearch()
                end)
                searchBox:GetPropertyChangedSignal("Text"):Connect(function()
                    if updatingSearchBox then return end
                    searchValue = searchBox.Text
                    if mobileSearchHeader and searchValue ~= "" and not compactSearchOpen then
                        compactSearchOpen = true
                        if updateSearchLayout then updateSearchLayout(EterniumUI_Window._compact) end
                    end
                    updateSearchControls()
                    EterniumUI_CloseDropdown()
                    applySearch(true)
                end)
                clear.Activated:Connect(function() searchBox.Text = "" end)
                searchScopeButton.Activated:Connect(function()
                    EterniumUI_Window:SetSearchScope(searchGlobal and "tab" or "global")
                end)
                EterniumUI_Window.SearchBox = searchBox
                EterniumUI_Window.SearchScopeButton = searchScopeButton
                EterniumUI_Window.GlobalSearchResults = globalResults
            end
            updateSearchLayout = function(compact)
                local sidebarWidth = EterniumUI_ContentSidebarWidth()
                local contentWidth = math.max(0, frame.Size.X.Offset - sidebarWidth)
                local availableWidth = math.max(0, contentWidth - EterniumUI_PagePadding * 2)
                mobileSearchHeader = true
                pageHeading.Visible = activeData ~= nil
                if mobileSearchHeader and searchValue ~= "" then compactSearchOpen = true end
                local stacked = (compact and (EterniumUI_Window._layoutAutoScale or 1) >= 1) or contentWidth < EterniumUI_PagePadding * 2 + EterniumUI_MinColumnWidth * 1.5
                local hintWidth, neededSearchWidth = 0, 0
                if searchBar then
                    local hint, hintFont, hintSize = searchBox.PlaceholderText, searchBox.Font, searchBox.TextSize
                    if hint ~= cachedHint or hintFont ~= cachedHintFont or hintSize ~= cachedHintSize then
                        cachedHint, cachedHintFont, cachedHintSize = hint, hintFont, hintSize
                        cachedHintWidth = measureSearchText(hint, hintSize, hintFont)
                    end
                    local scope, scopeFont, scopeSize = searchScopeButton.Text, searchScopeButton.Font, searchScopeButton.TextSize
                    if scope ~= cachedScope or scopeFont ~= cachedScopeFont or scopeSize ~= cachedScopeSize then
                        cachedScope, cachedScopeFont, cachedScopeSize = scope, scopeFont, scopeSize
                        cachedScopeWidth = measureSearchText(scope, scopeSize, scopeFont)
                    end
                    hintWidth = cachedHintWidth or 0
                    scopeButtonWidth = math.clamp((cachedScopeWidth or 0) + 14, 42, 84)
                    neededSearchWidth = 30 + hintWidth + 8 + scopeButtonWidth
                    if availableWidth < neededSearchWidth + 120 + 8 then stacked = true end
                end
                if compactSearchToggle then
                    compactSearchToggle.Visible = mobileSearchHeader and not (EterniumUI_Window.Minimized and EterniumUI_Window.MinimizeMode == "shrink")
                    compactSearchToggle.Text = compactSearchOpen and "×" or ""
                    compactSearchRing.Visible = not compactSearchOpen
                    compactSearchHandle.Visible = not compactSearchOpen
                end
                if mobileSearchHeader then
                    stacked = true
                    pageHeading.Position = UDim2.fromOffset(EterniumUI_PagePadding, 8)
                    pageHeading.Size = UDim2.new(1, -(2 * EterniumUI_PagePadding), 0, 24)
                    pageHeading.TextSize = compact and 16 or 17
                else
                    pageHeading.Position = UDim2.fromOffset(EterniumUI_PagePadding, stacked and 6 or (searchEnabled and 21 or 16))
                    pageHeading.TextSize = stacked and 16 or 18
                end
                if searchBar then
                    searchBar.Visible = not mobileSearchHeader or compactSearchOpen
                    searchBar.AnchorPoint = stacked and Vector2.new(0, 0) or Vector2.new(1, 0)
                    searchBar.Position = stacked and UDim2.fromOffset(EterniumUI_PagePadding, mobileSearchHeader and 38 or 34) or UDim2.new(1, -EterniumUI_PagePadding, 0, 18)
                    local widthOffset
                    if stacked then
                        searchBarWidth = availableWidth
                        if not mobileSearchHeader then pageHeading.Size = UDim2.new(1, -2 * EterniumUI_PagePadding, 0, 24) end
                    else
                        local preferred = contentWidth * 0.48 - EterniumUI_PagePadding / 2
                        searchBarWidth = math.min(math.max(preferred, neededSearchWidth), availableWidth - 128)
                        widthOffset = searchBarWidth - contentWidth * 0.48
                        pageHeading.Size = UDim2.new(0.52, -(2 * EterniumUI_PagePadding + 8 + widthOffset), 0, 24)
                    end
                    stackedSearchControls = searchBarWidth < math.max(145, neededSearchWidth)
                    showSearchIcon = searchBarWidth >= 100 and (not stackedSearchControls or hintWidth <= searchBarWidth - 36)
                    local barHeight = stackedSearchControls and (EterniumUI_Window._mobile and 72 or 62) or (EterniumUI_Window._mobile and 40 or 34)
                    searchBar.Size = stacked and UDim2.new(1, -2 * EterniumUI_PagePadding, 0, barHeight) or UDim2.new(0.48, widthOffset, 0, barHeight)
                    updateSearchControls()
                elseif not mobileSearchHeader then
                    pageHeading.Size = UDim2.new(1, -2 * EterniumUI_PagePadding, 0, 24)
                end
                local bottom = pageHeading.Position.Y.Offset + pageHeading.Size.Y.Offset
                if searchBar and searchBar.Visible then bottom = math.max(bottom, searchBar.Position.Y.Offset + searchBar.Size.Y.Offset) end
                local nextHeight = bottom > 0 and bottom + EterniumUI_HeaderGap or 0
                if searchHeight ~= nextHeight then
                    searchHeight = nextHeight
                    if searchEmpty then
                        searchEmpty.Position = UDim2.fromOffset(12, searchHeight)
                        searchEmpty.Size = UDim2.new(1, -24, 1, -searchHeight)
                    end
                    if globalResults then
                        globalResults.Position = UDim2.fromOffset(0, searchHeight)
                        globalResults.Size = UDim2.new(1, 0, 1, -searchHeight)
                    end
                    for _, data in ipairs(registry) do
                        if data.Page and data.Page.Parent then
                            if data.PageTween then pcall(function() data.PageTween:Cancel() end); data.PageTween = nil end
                            data.Page.Position = UDim2.fromOffset(0, searchHeight)
                            data.Page.Size = UDim2.new(1, 0, 1, -searchHeight)
                        end
                    end
                end
            end
            if compactSearchToggle then
                compactSearchToggle.Activated:Connect(function()
                    if not mobileSearchHeader then return end
                    if EterniumUI_Window._sidebarOpen and EterniumUI_Window.SetSidebarCollapsed then EterniumUI_Window:SetSidebarCollapsed(true, true) end
                    compactSearchOpen = not compactSearchOpen
                    if not compactSearchOpen then
                        if UserInputService:GetFocusedTextBox() == searchBox then searchBox:ReleaseFocus() end
                        if searchValue ~= "" then EterniumUI_Window:SetSearch("") end
                    end
                    updateSearchLayout(EterniumUI_Window._compact)
                    if compactSearchOpen and searchBox and searchBox.Parent then searchBox:CaptureFocus() end
                end)
            end
            updateSearchLayout(EterniumUI_Window._compact)
        end
        local function updatePageHeading(data)
            if not pageHeading or not data then return end
            pageHeading.Text = data.Title
            pageHeading.Visible = true
            mobileTabTitle.Text = data.Title
        end
        function EterniumUI_Window:SetSearch(value)
            if EterniumUI_Destroyed then return false, "Window was destroyed" end
            searchValue = tostring(value or "")
            if searchBox then
                local wasUpdating = updatingSearchBox
                updatingSearchBox = true
                searchBox.Text = searchValue
                updatingSearchBox = wasUpdating
                searchValue = searchBox.Text
            end
            if mobileSearchHeader and searchValue ~= "" and not compactSearchOpen then
                compactSearchOpen = true
                if updateSearchLayout then updateSearchLayout(self._compact) end
            end
            if updateSearchControls then updateSearchControls() end
            EterniumUI_CloseDropdown()
            applySearch(true)
        end
        function EterniumUI_Window:GetSearch() return searchValue end
        function EterniumUI_Window:SetSearchScope(scope, silent)
            if EterniumUI_Destroyed then return false, "Window was destroyed" end
            if scope == "all" then scope = "global" end
            if scope ~= "tab" and scope ~= "global" then return false, "Expected tab or global" end
            if scope == "global" and not searchEnabled then return false, "Search UI is disabled" end
            if searchGlobal == (scope == "global") then return true end
            local filtered = searchValue:match("%S") ~= nil
            local page = activeData and activeData.Page
            local source = filtered and (searchGlobal and globalResults or page)
            local position = source and canvasManager:GetPosition(source)
            if source then
                if position then searchScrollPositions[source] = position end
                canvasManager:Forget(source)
            end
            restoreSearch(activeData)
            searchGlobal = scope == "global"
            updateScopeText()
            applySearch(false)
            local target = filtered and (searchGlobal and globalResults or page)
            local targetPosition = target and (searchScrollPositions[target] or position)
            if target and target ~= source and targetPosition then canvasManager:RestorePosition(target, targetPosition) end
            if not silent and self.AutoSave and self._ScheduleSave then self:_ScheduleSave(self.CurrentConfig) end
            return true
        end
        function EterniumUI_Window:GetSearchScope() return searchGlobal and "global" or "tab" end
        EterniumUI_Window._sidebarOpen = false
        local dockViewWidth, dockContentWidth = 1, 0
        local dockHeight = 76
        local ensureQueued, ensureTarget, ensureVersion = false, nil, 0
        local dockSettleDelay, dockMaxAttempts = 0.05, 12
        local dockLastMovement = -math.huge
        local updateDockLayout, queueDockLayout

        local function dockScrollBound()
            local maximum = math.max(0, dockContentWidth - dockViewWidth)
            local visualScale = tabsContainer.AbsoluteWindowSize.X / math.max(1, dockViewWidth)
            local frameScale = tonumber(frame:GetAttribute("EterniumUI_Scale")) or 1
            return maximum * math.max(1, visualScale, frameScale)
        end
        local function updateDockArrows()
            local position = tabsContainer.CanvasPosition.X
            local canLeft = position > 0.5
            local canRight = position < dockScrollBound() - 0.5
            local first, last = registry[1], registry[#registry]
            local view = tabsContainer.AbsoluteWindowSize.X
            if first and last and view > 0 and first.Button.AbsoluteSize.X > 0 and last.Button.AbsoluteSize.X > 0 then
                local origin = tabsContainer.AbsolutePosition.X
                local firstLeft = first.Button.AbsolutePosition.X - origin
                local lastRight = last.Button.AbsolutePosition.X - origin + last.Button.AbsoluteSize.X
                local expectedSpan = dockContentWidth * view / math.max(1, dockViewWidth)
                if math.abs((lastRight - firstLeft) - expectedSpan) <= math.max(2, expectedSpan * 0.02) then
                    canLeft = firstLeft < -0.5
                    canRight = lastRight > view + 0.5
                end
            end
            if dockLeft.Active ~= canLeft then dockLeft.Active = canLeft end
            if dockRight.Active ~= canRight then dockRight.Active = canRight end
            local leftTransparency, rightTransparency = canLeft and 0 or 0.6, canRight and 0 or 0.6
            if dockLeft.TextTransparency ~= leftTransparency then dockLeft.TextTransparency = leftTransparency end
            if dockRight.TextTransparency ~= rightTransparency then dockRight.TextTransparency = rightTransparency end
        end
        local arrowsQueued = false
        local function queueDockArrows()
            if arrowsQueued then return end
            arrowsQueued = true
            task.delay(0.05, function()
                arrowsQueued = false
                if frame.Parent and not EterniumUI_Destroyed then updateDockArrows() end
            end)
        end
        local function scrollDockTo(position)
            local nextPosition = math.clamp(position, 0, dockScrollBound())
            if math.abs(tabsContainer.CanvasPosition.X - nextPosition) > 0.0001 or tabsContainer.CanvasPosition.Y ~= 0 then
                dockLastMovement = tick()
                tabsContainer.CanvasPosition = Vector2.new(nextPosition, 0)
            end
            queueDockArrows()
        end
        local function dockSnapshot(data)
            if not data or not data.DockX or not data.DockWidth or not data.Button.Parent then return nil end
            local view, width = tabsContainer.AbsoluteWindowSize.X, data.Button.AbsoluteSize.X
            if view <= 0 or width <= 0 then return nil end
            local scale = view / math.max(1, dockViewWidth)
            if math.abs(width - data.DockWidth * scale) > math.max(2, width * 0.03) then return nil end
            local first, last = registry[1], registry[#registry]
            if not first or not last or first.Button.AbsoluteSize.X <= 0 or last.Button.AbsoluteSize.X <= 0 then return nil end
            local firstLeft = first.Button.AbsolutePosition.X - tabsContainer.AbsolutePosition.X
            local span = last.Button.AbsolutePosition.X + last.Button.AbsoluteSize.X - first.Button.AbsolutePosition.X
            local expectedSpan = dockContentWidth * scale
            if math.abs(span - expectedSpan) > math.max(2, expectedSpan * 0.02) then return nil end
            local position = tabsContainer.CanvasPosition.X
            if dockContentWidth > dockViewWidth then
                local visualOffset = -firstLeft
                local mismatch = math.min(math.abs(visualOffset - position), math.abs(visualOffset - position * scale))
                if mismatch > 2 then return nil end
            end
            return {
                left = data.Button.AbsolutePosition.X - tabsContainer.AbsolutePosition.X,
                width = width, view = view, scale = scale, position = position,
                dockX = data.DockX, dockWidth = data.DockWidth, dockView = dockViewWidth,
            }
        end
        local function dockCorrection(snapshot)
            if snapshot.width > snapshot.view + 0.5 then return snapshot.left end
            if snapshot.left < -0.25 then return snapshot.left end
            local right = snapshot.left + snapshot.width
            if right > snapshot.view + 0.25 then return right - snapshot.view end
            return 0
        end
        local function cancelEnsureDock()
            ensureVersion = ensureVersion + 1
            ensureTarget = nil
        end
        local function ensureDockVisible(data, version)
            if not data or not data.DockX or not data.DockWidth then return end
            local previous = dockSnapshot(data)
            if not previous or dockCorrection(previous) ~= 0 then
                local position = tabsContainer.CanvasPosition.X
                if data.DockX < position then
                    position = data.DockX
                elseif data.DockX + data.DockWidth > position + dockViewWidth then
                    position = data.DockX + data.DockWidth - dockViewWidth
                end
                scrollDockTo(position)
            end
            local function verify(attempt, before, visibleOnce)
                if version ~= ensureVersion or EterniumUI_Destroyed or not frame.Parent or EterniumUI_Window.Minimized
                    or not frame.Visible or not sidebar.Visible or activeData ~= data then return end
                local current = dockSnapshot(data)
                if not current then
                    if attempt < dockMaxAttempts then task.delay(dockSettleDelay, function() verify(attempt + 1, before, false) end) end
                    return
                end
                local difference = dockCorrection(current)
                if difference == 0 then
                    updateDockArrows()
                    if attempt < dockMaxAttempts and (not visibleOnce or tick() - dockLastMovement < dockSettleDelay * 4) then
                        task.delay(dockSettleDelay, function() verify(attempt + 1, current, true) end)
                    end
                    return
                end
                local rate = current.scale
                if before and before.dockX == current.dockX and before.dockWidth == current.dockWidth
                    and before.dockView == current.dockView and math.abs(before.view - current.view) < 1 then
                    local movedCanvas = current.position - before.position
                    local movedPixels = before.left - current.left
                    if math.abs(movedCanvas) > 0.25 then
                        if math.abs(movedPixels) < 0.1 then
                            if attempt < dockMaxAttempts then task.delay(dockSettleDelay, function() verify(attempt + 1, before, false) end) end
                            return
                        end
                        local measured = movedPixels / movedCanvas
                        if measured > math.min(1, current.scale) * 0.5 and measured < math.max(1, current.scale) * 2 then
                            rate = measured
                        end
                    end
                end
                if rate <= 0 then return end
                scrollDockTo(current.position + difference / rate)
                if attempt < dockMaxAttempts then task.delay(dockSettleDelay, function() verify(attempt + 1, current, false) end) end
            end
            task.delay(dockSettleDelay, function() verify(1, previous, false) end)
        end
        local function queueEnsureDock(data)
            ensureVersion = ensureVersion + 1
            ensureTarget = data
            if ensureQueued then return end
            ensureQueued = true
            task.defer(function()
                ensureQueued = false
                local target, version = ensureTarget, ensureVersion
                ensureTarget = nil
                if frame.Parent and not EterniumUI_Destroyed and not EterniumUI_Window.Minimized then ensureDockVisible(target, version) end
            end)
        end
        tabsContainer:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
            dockLastMovement = tick()
            queueDockArrows()
        end)
        tabsContainer.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1
                or input.UserInputType == Enum.UserInputType.MouseButton2 then cancelEnsureDock() end
        end)
        tabsContainer.InputChanged:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseWheel then cancelEnsureDock() end
        end)
        dockLeft.Activated:Connect(function()
            cancelEnsureDock()
            scrollDockTo(tabsContainer.CanvasPosition.X - math.max(80, dockViewWidth * 0.8))
        end)
        dockRight.Activated:Connect(function()
            cancelEnsureDock()
            scrollDockTo(tabsContainer.CanvasPosition.X + math.max(80, dockViewWidth * 0.8))
        end)

        local function updateSidebarTab(data)
            local hasIcon = data.Icon and data.Icon.Image ~= ""
            local buttonWidth = data.DockWidth or data.Button.Size.X.Offset
            local showIcon = hasIcon and buttonWidth >= 40 + sidebarTextSize
            data.IconInitial.Visible = false
            if data.Icon then
                data.Icon.Visible = showIcon
                data.Icon.AnchorPoint = Vector2.new(0, 0.5)
                data.Icon.Position = UDim2.new(0, 10, 0.5, 0)
                data.Icon.Size = UDim2.fromOffset(16, 16)
            end
            local textLeft = showIcon and 31 or math.min(7, math.floor(buttonWidth / 4))
            local textRight = showIcon and 9 or textLeft
            data.Label.Visible = true
            data.Label.Text = data.Title
            data.Label.Position = UDim2.fromOffset(textLeft, 0)
            data.Label.Size = UDim2.new(1, -(textLeft + textRight), 1, 0)
            data.Label.TextXAlignment = Enum.TextXAlignment.Center
        end
        local function measureDockTab(data, touchTarget)
            local hasIcon = data.Icon and data.Icon.Image ~= ""
            local mobile = EterniumUI_Window._mobile == true
            local minimum = mobile and touchTarget or 78
            local padding = mobile and (hasIcon and 40 or 16) or (hasIcon and 44 or 28)
            local cache = data.DockMeasure
            if cache and cache.title == data.Title and cache.icon == hasIcon and cache.minimum == minimum and cache.padding == padding then return cache.width end
            local ok, bounds = pcall(function()
                return TextService:GetTextSize(data.Title, sidebarTextSize, sidebarFont, Vector2.new(10000, 1000))
            end)
            local textWidth = ok and bounds and tonumber(bounds.X) or nil
            if not textWidth or textWidth ~= textWidth or textWidth < 0 then textWidth = #data.Title * sidebarTextSize * 0.6 end
            local width = math.clamp(math.ceil(textWidth) + padding, minimum, 190)
            data.DockMeasure = { title = data.Title, icon = hasIcon, minimum = minimum, padding = padding, width = width }
            return width
        end
        local lastResponsiveCompact, lastResponsiveMobile, lastResponsiveScale, lastTwoColumns
        local function EterniumUI_CanUseTwoColumns(sidebarWidth)
            if not EterniumUI_AllowTwoColumns then return false end
            local width = frame.Size.X.Offset - sidebarWidth
            if (EterniumUI_Window._layoutAutoScale or 1) < 1 then
                local minimum = EterniumUI_PagePadding * 2 + EterniumUI_ColumnGap + math.max(EterniumUI_MinColumnWidth, 300) * 2
                return width >= minimum
            end
            if EterniumUI_Window._compact then return false end
            return width >= EterniumUI_ColumnThreshold
        end
        updateDockLayout = function()
            local width = math.max(1, frame.Size.X.Offset)
            local height = math.max(1, frame.Size.Y.Offset)
            local margin = (EterniumUI_Window._compact or EterniumUI_Window._mobile) and 8 or 12
            local bottomInset = (EterniumUI_Window._compact or EterniumUI_Window._mobile) and 8 or 10
            local actualWidth = math.max(1, width - margin * 2)
            local visualScale = math.max(0.1, tonumber(frame:GetAttribute("EterniumUI_Scale")) or 1)
            local touchTarget = math.clamp(math.ceil(44 / visualScale), 44, 70)
            local tabHeight = EterniumUI_Window._mobile and touchTarget or 40
            dockHeight = tabHeight + 12
            sidebar.Size = UDim2.fromOffset(actualWidth, dockHeight)
            sidebar.Position = UDim2.new(0.5, 0, 1, -bottomInset)
            local top = math.floor((dockHeight - tabHeight) / 2)
            local padding = EterniumUI_Window._mobile and 8 or 7
            padding = math.min(padding, math.floor(actualWidth / 8))
            local moreGap, gap = 8, EterniumUI_Window._mobile and 2 or 4
            local moreWidth = math.min(EterniumUI_Window._mobile and touchTarget or 40, math.max(1, actualWidth - padding * 2 - moreGap - 1))
            slay.Padding = UDim.new(0, gap)
            local baseView = math.max(1, actualWidth - padding * 2 - moreWidth - moreGap)
            local widths = {}
            local fittedIntrinsic = math.max(0, #registry - 1) * gap
            for index, data in ipairs(registry) do
                local tabWidth = measureDockTab(data, touchTarget)
                widths[index] = tabWidth
                fittedIntrinsic = fittedIntrinsic + math.min(tabWidth, baseView)
            end
            local overflow = fittedIntrinsic > baseView
            local arrowWidth = overflow and (EterniumUI_Window._mobile and touchTarget or 30) or 0
            local minimumView = EterniumUI_Window._mobile and touchTarget or 64
            local showArrows = overflow and baseView - arrowWidth * 2 >= minimumView
            if not showArrows then arrowWidth = 0 end
            dockViewWidth = math.max(1, baseView - arrowWidth * 2)
            local extra = not overflow and #registry > 0 and math.floor(math.max(0, dockViewWidth - fittedIntrinsic) / #registry) or 0
            dockContentWidth = math.max(0, #registry - 1) * gap
            for index, data in ipairs(registry) do
                local buttonWidth = math.min(190, dockViewWidth, widths[index] + extra)
                data.DockWidth = buttonWidth
                local buttonSize = UDim2.fromOffset(buttonWidth, tabHeight)
                if data.Button.Size ~= buttonSize then data.Button.Size = buttonSize end
                if data.PanelButton then
                    local itemSize = UDim2.new(1, 0, 0, EterniumUI_Window._mobile and touchTarget or 42)
                    if data.PanelButton.Size ~= itemSize then data.PanelButton.Size = itemSize end
                end
                updateSidebarTab(data)
                dockContentWidth = dockContentWidth + buttonWidth
            end
            local canvasWidth = math.max(dockViewWidth, dockContentWidth)
            local start = not overflow and math.max(0, (dockViewWidth - dockContentWidth) / 2) or 0
            local x = start
            for _, data in ipairs(registry) do
                data.DockX = x
                x = x + data.DockWidth + gap
            end
            slay.HorizontalAlignment = overflow and Enum.HorizontalAlignment.Left or Enum.HorizontalAlignment.Center
            tabsContainer.Position = UDim2.fromOffset(padding + arrowWidth, top)
            tabsContainer.Size = UDim2.fromOffset(dockViewWidth, tabHeight)
            tabsContainer.CanvasSize = UDim2.fromOffset(canvasWidth, tabHeight)
            dockLeft.Visible, dockRight.Visible = showArrows, showArrows
            dockLeft.Position = UDim2.fromOffset(padding, top)
            dockLeft.Size = UDim2.fromOffset(arrowWidth, tabHeight)
            dockRight.Position = UDim2.fromOffset(padding + arrowWidth + dockViewWidth, top)
            dockRight.Size = UDim2.fromOffset(arrowWidth, tabHeight)
            dockMore.Position = UDim2.fromOffset(actualWidth - padding - moreWidth, top)
            dockMore.Size = UDim2.fromOffset(moreWidth, tabHeight)
            scrollDockTo(tabsContainer.CanvasPosition.X)
            if activeData then queueEnsureDock(activeData) end

            content.Position = UDim2.fromOffset(0, EterniumUI_TITLEBAR_HEIGHT)
            content.Size = UDim2.new(1, 0, 1, -(EterniumUI_TITLEBAR_HEIGHT + dockHeight + bottomInset + 8))
            sidebarBackdrop.Position = content.Position
            sidebarBackdrop.Size = content.Size
            sidebarBackdrop.Visible = EterniumUI_Window._sidebarOpen == true
            dockPanel.Visible = EterniumUI_Window._sidebarOpen == true
            local panelWidth = math.max(1, math.min(420, width - 24))
            local panelHeight = math.max(96, math.min(300, height - EterniumUI_TITLEBAR_HEIGHT - dockHeight - bottomInset - 16))
            dockPanel.Size = UDim2.fromOffset(panelWidth, panelHeight)
            dockPanel.Position = UDim2.new(0.5, 0, 1, -(dockHeight + bottomInset + 8))
            local panelHeader = EterniumUI_Window._mobile and touchTarget or 40
            local searchBoxHeight = EterniumUI_Window._mobile and touchTarget or 36
            local searchTop = panelHeader + 4
            local listTop = searchTop + searchBoxHeight + 6
            dockPanelTitle.Position = UDim2.fromOffset(16, 0)
            dockPanelTitle.Size = UDim2.new(1, -(panelHeader + 28), 0, panelHeader)
            dockClose.Position = UDim2.new(1, -4, 0, 0)
            dockClose.Size = UDim2.fromOffset(panelHeader, panelHeader)
            dockSearchSurface.Position = UDim2.fromOffset(12, searchTop)
            dockSearchSurface.Size = UDim2.new(1, -24, 0, searchBoxHeight)
            dockList.Position = UDim2.fromOffset(8, listTop)
            dockList.Size = UDim2.new(1, -16, 1, -(listTop + 8))
            dockEmpty.Position = UDim2.fromOffset(12, listTop)
            dockEmpty.Size = UDim2.new(1, -24, 1, -(listTop + 8))
            updateDockArrows()
        end
        local dockLayoutQueued = false
        queueDockLayout = function()
            if dockLayoutQueued then return end
            dockLayoutQueued = true
            task.defer(function()
                dockLayoutQueued = false
                if frame.Parent and not EterniumUI_Destroyed then updateDockLayout() end
            end)
        end
        updateResponsiveLayout = function()
            updateTitleVersion()
            local controlSize = EterniumUI_Window._mobile and 40 or 30
            local controlOffsetY = -controlSize / 2
            local controlSizeUDim = UDim2.fromOffset(controlSize, controlSize)
            exitbtn.Size = controlSizeUDim
            minbtn.Size = controlSizeUDim
            exitbtn.Position = EterniumUI_Window._mobile and UDim2.new(1, -48, 0.5, controlOffsetY) or UDim2.new(1, -40, 0.5, controlOffsetY)
            minbtn.Position = EterniumUI_Window._mobile and UDim2.new(1, -96, 0.5, controlOffsetY) or UDim2.new(1, -76, 0.5, controlOffsetY)
            if compactSearchToggle then
                compactSearchToggle.Position = UDim2.new(1, -44, 0.5, 0)
                compactSearchToggle.Size = UDim2.fromOffset(EterniumUI_Window._mobile and 44 or 38, EterniumUI_Window._mobile and 44 or 38)
            end
            updateDockLayout()
            if updateSearchLayout then updateSearchLayout(EterniumUI_Window._compact) end
            local twoColumns = EterniumUI_CanUseTwoColumns(0)
            EterniumUI_Window._twoColumns = twoColumns
            local autoScale = EterniumUI_Window._layoutAutoScale or 1
            if lastResponsiveCompact ~= EterniumUI_Window._compact or lastResponsiveMobile ~= EterniumUI_Window._mobile or lastResponsiveScale ~= autoScale or lastTwoColumns ~= twoColumns then
                lastResponsiveCompact, lastResponsiveMobile, lastResponsiveScale, lastTwoColumns = EterniumUI_Window._compact, EterniumUI_Window._mobile, autoScale, twoColumns
                for _, update in ipairs(EterniumUI_Window._responsiveItems) do update(EterniumUI_Window._compact, twoColumns) end
            end
        end
        function EterniumUI_Window:SetSidebarCollapsed(collapsed, silent)
            if EterniumUI_Destroyed or not frame.Parent then return false, "Window was destroyed" end
            local open = not (collapsed == true)
            if open and self.Minimized then return false, "Window is minimized" end
            if self._sidebarOpen == open then return true end
            self._sidebarOpen = open
            EterniumUI_CloseDropdown()
            if not open and UserInputService:GetFocusedTextBox() == dockSearch then dockSearch:ReleaseFocus() end
            if not open and dockSearch.Text ~= "" then dockSearch.Text = "" end
            dockPanel.Visible = open
            dockList.Visible = open
            sidebarBackdrop.Visible = open
            updateDockListFilter()
            return true
        end
        dockMore.Activated:Connect(function() EterniumUI_Window:SetSidebarCollapsed(EterniumUI_Window._sidebarOpen, true) end)
        EterniumUI_ConnectGlobal(UserInputService.InputBegan, function(input)
            if input.KeyCode == Enum.KeyCode.Escape and EterniumUI_Window._sidebarOpen then EterniumUI_Window:SetSidebarCollapsed(true, true) end
        end)
        updateResponsiveLayout()
        if options.SidebarCollapsed == false then EterniumUI_Window:SetSidebarCollapsed(false, true) end
        local lastFrameSize = frame.Size
        frame:GetPropertyChangedSignal("Size"):Connect(function()
            if not frame.Parent then return end
            if EterniumUI_DropdownCurrent and EterniumUI_DropdownCurrent.windowFrame == frame then EterniumUI_CloseDropdown() end
            local current = frame.Size
            if current == lastFrameSize then return end
            lastFrameSize = current
            if frame:GetAttribute("EterniumUI_ShrinkBusy") then return end
            local usable = EterniumUI_ViewportUsable()
            local mobile = EterniumUI_MobileViewport(usable)
            local scale = tonumber(frame:GetAttribute("EterniumUI_Scale")) or EterniumUI_Window.UIScale
            local compact = usable.X / scale < 700 or frame.Size.X.Offset < 560
            if compact and not EterniumUI_Window._compact and EterniumUI_Window._sidebarOpen then EterniumUI_Window:SetSidebarCollapsed(true, true) end
            EterniumUI_Window._compact, EterniumUI_Window._mobile = compact, mobile
            updateResponsiveLayout()
        end)

        local function animateSelection(data, active)
            if not data then return end
            data.Active = active
            animateDock(data, "button", data.Button, EterniumUI_Ease.Med, {
                BackgroundColor3 = active and EterniumUI_DockActiveColor() or EterniumUI_Theme.CardHover,
                BackgroundTransparency = active and EterniumUI_DockActiveTransparency() or 1,
            })
            animateDock(data, "label", data.Label, EterniumUI_Ease.Fast, {
                TextColor3 = active and EterniumUI_Theme.Text or EterniumUI_DockMuted(),
            })
            data.IconInitial.TextColor3 = active and EterniumUI_Theme.Accent or EterniumUI_DockMuted()
            if data.Icon then
                animateDock(data, "icon", data.Icon, EterniumUI_Ease.Fast, {
                    ImageColor3 = active and EterniumUI_Theme.Accent or EterniumUI_DockMuted(),
                })
            end
            if data.PanelButton then
                data.PanelButton.BackgroundColor3 = active and EterniumUI_DockActiveColor() or EterniumUI_Theme.CardHover
                data.PanelButton.BackgroundTransparency = active and EterniumUI_DockActiveTransparency() or 1
                data.PanelButton.TextColor3 = active and EterniumUI_Theme.Text or EterniumUI_DockMuted()
            end
        end
        selectTab = function(target)
            if not target then return end
            EterniumUI_CloseDropdown()
            local previous = activeData
            if previous ~= target then restoreSearch(previous) end
            activeData = target
            updatePageHeading(target)
            if EterniumUI_Window._sidebarOpen then EterniumUI_Window:SetSidebarCollapsed(true, true) end
            queueEnsureDock(target)
            if previous ~= target then
                if previous then
                    if previous.PageTween then pcall(function() previous.PageTween:Cancel() end); previous.PageTween = nil end
                    previous.Page.Visible = false
                    animateSelection(previous, false)
                end
                target.Page.Visible = true
                if target.PageTween then pcall(function() target.PageTween:Cancel() end) end
                local offset = EterniumUI_ReducedMotion and 0 or 6
                target.Page.Position = UDim2.fromOffset(0, searchHeight + offset)
                local tween = EterniumUI_Animate(target.Page, EterniumUI_Ease.Med, {
                    Position = UDim2.fromOffset(0, searchHeight),
                })
                target.PageTween = tween
                tween.Completed:Connect(function()
                    if target.PageTween == tween then target.PageTween = nil end
                end)
                tween:Play()
                animateSelection(target, true)
            end
            applySearch(searchValue:match("%S") ~= nil)
        end

        local isMobile = UserInputService.TouchEnabled
        local setMinimized
        if isMobile then
            fab = Instance.new("Frame")
            fab.Name = "EterniumUI_MobileFab"
            fab.Size = UDim2.fromOffset(60, 60)
            local usable = EterniumUI_ViewportUsable()
            local columns = math.max(1, math.floor(math.max(1, usable.X - 20) / 70))
            local index = EterniumUI_PreviousCount
            fab.Position = UDim2.new(0, 20 + (index % columns) * 70, 0.5, -30 + math.floor(index / columns) * 70)
            fab.BackgroundColor3 = EterniumUI_Theme.Accent
            fab.BorderSizePixel = 0
            fab.Active = true
            fab.Visible = false
            fab.ZIndex = 200
            fab.Parent = EterniumUI_Gui
            if EterniumUI_PreviousCount > 0 then task.defer(function() if fab.Parent then EterniumUI_ClampToViewport(fab) end end) end
            EterniumUI_AddStroke(fab, EterniumUI_Theme.Border)
            EterniumUI_AddRadius(fab, 30)
            EterniumUI_Paint(function() fab.BackgroundColor3 = EterniumUI_Theme.Accent end)

            local fabBtn = Instance.new("TextButton")
            fabBtn.Size = UDim2.new(1, 0, 1, 0)
            fabBtn.BackgroundTransparency = 1
            fabBtn.Text = ""
            fabBtn.Font = EterniumUI_Brand.Font
            fabBtn.TextSize = 28
            fabBtn.TextColor3 = EterniumUI_Theme.Background
            fabBtn.AutoButtonColor = false
            fabBtn.Active = true
            fabBtn.Parent = fab
            EterniumUI_Paint(function() fabBtn.TextColor3 = EterniumUI_Theme.Background end)
            local fabLogo = EterniumUI_CreateLogo(fabBtn, 36, function() return EterniumUI_Theme.Background end)
            fabLogo.AnchorPoint = Vector2.new(0.5, 0.5)
            fabLogo.Position = UDim2.fromScale(0.5, 0.5)

            local fabDidDrag = false
            fabBtn.Activated:Connect(function()
                if EterniumUI_Window.Minimized and not fabDidDrag then setMinimized(false) end
            end)

            local fabDragging = false
            local fabStartPos = nil
            local fabStartInput = nil
            local fabPointer = nil

            fabBtn.InputBegan:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                    fabDidDrag = false
                    fabDragging = true
                    fabPointer = input
                    fabStartInput = input.Position
                    fabStartPos = fab.Position
                end
            end)

            EterniumUI_ConnectGlobal(UserInputService.InputChanged, function(input)
                if fabDragging and fabStartInput and fabPointer and ((fabPointer.UserInputType == Enum.UserInputType.Touch and input == fabPointer) or (fabPointer.UserInputType == Enum.UserInputType.MouseButton1 and input.UserInputType == Enum.UserInputType.MouseMovement)) then
                    local delta = input.Position - fabStartInput
                    if math.abs(delta.X) + math.abs(delta.Y) > 6 then fabDidDrag = true end
                    fab.Position = UDim2.new(fabStartPos.X.Scale, fabStartPos.X.Offset + delta.X, fabStartPos.Y.Scale, fabStartPos.Y.Offset + delta.Y)
                end
            end)

            local function stopFabDrag(input)
                if fabDragging and (input == fabPointer or (fabPointer.UserInputType == Enum.UserInputType.MouseButton1 and input.UserInputType == Enum.UserInputType.MouseButton1)) then
                    fabDragging, fabStartInput, fabPointer = false, nil, nil
                    if fab.Parent then EterniumUI_ClampToViewport(fab) end
                end
            end
            fabBtn.InputEnded:Connect(stopFabDrag)
            EterniumUI_ConnectGlobal(UserInputService.InputEnded, stopFabDrag)
        end

        local minimizeVersion = 0
        local function recoverCanvases(version)
            canvasManager:Resume(function()
                return version == minimizeVersion and frame.Parent and not EterniumUI_Window.Minimized
            end)
            if activeData then queueEnsureDock(activeData) end
        end
        local fadeTween, fadeScaleTween, shrinkTween
        local expandedSize, savedVisibility, originalAnchor, shrinkPhase
        local windowScale = frame:FindFirstChild("EterniumUI_WindowScale")

        local function cancelTween(tween)
            if tween then pcall(function() tween:Cancel() end) end
        end

        EterniumUI_Window._cancelScaleTween = function()
            cancelTween(fadeScaleTween)
            fadeScaleTween = nil
            frame:SetAttribute("EterniumUI_ScaleTweening", false)
        end

        local function cancelFade()
            cancelTween(fadeTween)
            EterniumUI_Window._cancelScaleTween()
            fadeTween = nil
        end

        local function setAnchorPreservingTop(anchor)
            local oldAnchor, size, position = frame.AnchorPoint, frame.Size, frame.Position
            local dx, dy = anchor.X - oldAnchor.X, anchor.Y - oldAnchor.Y
            local scale = frame:GetAttribute("EterniumUI_Scale") or 1
            frame.Position = UDim2.new(
                position.X.Scale + size.X.Scale * dx * scale, position.X.Offset + size.X.Offset * dx * scale,
                position.Y.Scale + size.Y.Scale * dy * scale, position.Y.Offset + size.Y.Offset * dy * scale
            )
            frame.AnchorPoint = anchor
        end

        local function restoreShrinkContents()
            if not savedVisibility then return end
            for child, visible in pairs(savedVisibility) do
                if child == frame then
                    frame.BackgroundTransparency = visible
                elseif child == tline and child.Parent == titlebar then
                    child.Visible = visible
                elseif child.Parent == frame then
                    if child:IsA("UIStroke") then child.Enabled = visible else child.Visible = visible end
                end
            end
        end

        local function hideShrinkChild(child)
            if not savedVisibility or child == titlebar then return end
            if child:IsA("UIStroke") then
                if savedVisibility[child] == nil then savedVisibility[child] = child.Enabled end
                child.Enabled = false
            elseif child:IsA("GuiObject") then
                if savedVisibility[child] == nil then savedVisibility[child] = child.Visible end
                child.Visible = false
            end
        end
        local function hideShrinkContents()
            if savedVisibility[frame] == nil then savedVisibility[frame] = frame.BackgroundTransparency end
            frame.BackgroundTransparency = contentSurface.BackgroundTransparency
            for _, child in ipairs(frame:GetChildren()) do hideShrinkChild(child) end
            if savedVisibility[tline] == nil then savedVisibility[tline] = tline.Visible end
            tline.Visible = false
        end
        frame.ChildAdded:Connect(function(child)
            if shrinkPhase then hideShrinkChild(child) end
        end)

        EterniumUI_Window._finishShrink = function()
            if not shrinkPhase then return end
            if windowInteraction.cancel then windowInteraction.cancel() end
            minimizeVersion = minimizeVersion + 1
            cancelTween(shrinkTween)
            shrinkTween = nil
            frame.Size = expandedSize or UDim2.fromOffset(EterniumUI_BaseSize.X, EterniumUI_BaseSize.Y)
            restoreShrinkContents()
            if originalAnchor then setAnchorPreservingTop(originalAnchor) end
            frame:SetAttribute("EterniumUI_ShrinkBusy", false)
            shrinkPhase, savedVisibility, originalAnchor = nil, nil, nil
            updateResponsiveLayout()
            if not EterniumUI_Window.Minimized then recoverCanvases(minimizeVersion) end
        end

        EterniumUI_Window._applyWindowSize = function(width, height)
            if windowInteraction.cancel then windowInteraction.cancel() end
            local target = UDim2.fromOffset(width, height)
            if not shrinkPhase then
                frame.Size = target
                return
            end
            expandedSize = target
            if EterniumUI_Window.Minimized and EterniumUI_Window.MinimizeMode == "shrink" then
                cancelTween(shrinkTween)
                shrinkTween = nil
                local usable = EterniumUI_ViewportUsable()
                local scale = frame:GetAttribute("EterniumUI_Scale") or 1
                frame.Size = UDim2.fromOffset(width, math.min(EterniumUI_TITLEBAR_HEIGHT, math.max(1, (usable.Y - EterniumUI_ViewportMargin(usable, frame)) / scale)))
                hideShrinkContents()
                shrinkPhase = "collapsed"
            else
                EterniumUI_Window._finishShrink()
            end
        end

        EterniumUI_Window._resizeShrinkForViewport = function()
            if not shrinkPhase then return end
            cancelTween(shrinkTween)
            shrinkTween = nil
            local usable = EterniumUI_ViewportUsable()
            local scale = frame:GetAttribute("EterniumUI_Scale") or 1
            local margin = EterniumUI_ViewportMargin(usable, frame)
            local maxW, maxH = math.max(1, (usable.X - margin) / scale), math.max(1, (usable.Y - margin) / scale)
            local previous = expandedSize or frame.Size
            local autoScale = EterniumUI_AutoViewportScale(usable)
            EterniumUI_RebaseDesiredSize(frame, autoScale, previous)
            local base = EterniumUI_BaseLogicalSize(EterniumUI_BaseSize, autoScale)
            local wantedW = frame:GetAttribute("EterniumUI_UserResized") and (frame:GetAttribute("EterniumUI_DesiredWidth") or previous.X.Offset) or base.X
            local wantedH = frame:GetAttribute("EterniumUI_UserResized") and (frame:GetAttribute("EterniumUI_DesiredHeight") or previous.Y.Offset) or base.Y
            expandedSize = UDim2.fromOffset(math.min(math.max(1, wantedW), maxW), math.min(math.max(1, wantedH), maxH))
            local current, position, anchor = frame.Size, frame.Position, frame.AnchorPoint
            local target = UDim2.fromOffset(expandedSize.X.Offset, math.min(EterniumUI_TITLEBAR_HEIGHT, maxH))
            frame.Position = UDim2.new(
                position.X.Scale + (target.X.Scale - current.X.Scale) * anchor.X * scale,
                position.X.Offset + (target.X.Offset - current.X.Offset) * anchor.X * scale,
                position.Y.Scale + (target.Y.Scale - current.Y.Scale) * anchor.Y * scale,
                position.Y.Offset + (target.Y.Offset - current.Y.Offset) * anchor.Y * scale
            )
            frame.Size = target
            hideShrinkContents()
            shrinkPhase = "collapsed"
        end

        local function applyMinimizeFade(state, version)
            cancelFade()
            local fadeDuration = EterniumUI_ReducedMotion and 0.05 or 0.3
            local fadeInfo = TweenInfo.new(fadeDuration, Enum.EasingStyle.Quart, Enum.EasingDirection.InOut)
            local function fullScale() return tonumber(frame:GetAttribute("EterniumUI_Scale")) or EterniumUI_Window.UIScale end

            local function finishFade(exiting)
                task.delay(fadeDuration + 0.02, function()
                    if version ~= minimizeVersion or not frame.Parent then return end
                    fadeTween, fadeScaleTween = nil, nil
                    frame:SetAttribute("EterniumUI_ScaleTweening", false)
                    if EterniumUI_Window.MinimizeMode ~= "fade" then return end
                    if exiting and EterniumUI_Window.Minimized then
                        frame.Visible = false
                    elseif not exiting and not EterniumUI_Window.Minimized and frame:GetAttribute("EterniumUI_Moved") then
                        EterniumUI_ClampToViewport(frame)
                    end
                end)
            end

            if state then

                frame.Visible = true
                frame:SetAttribute("EterniumUI_FadeFactor", 0.92)
                frame:SetAttribute("EterniumUI_ScaleTweening", true)
                fadeTween = EterniumUI_Animate(frame, fadeInfo, { GroupTransparency = 1 })
                fadeScaleTween = EterniumUI_Animate(windowScale, fadeInfo, { Scale = fullScale() * 0.92 })
                fadeTween:Play()
                fadeScaleTween:Play()
                finishFade(true)
                return
            end

            local function restoreAtFullScale(normalize)
                if version ~= minimizeVersion or not frame.Parent or EterniumUI_Window.Minimized then return end
                if normalize then

                    frame.Visible = false
                    frame.GroupTransparency = 1
                    windowScale.Scale = fullScale()
                end
                frame:SetAttribute("EterniumUI_FadeFactor", 1)
                frame:SetAttribute("EterniumUI_ScaleTweening", false)
                frame.Visible = true
                recoverCanvases(version)
                fadeTween = EterniumUI_Animate(frame, fadeInfo, { GroupTransparency = 0 })
                fadeTween:Play()
                finishFade(false)
            end

            local scaleDiff = math.abs(windowScale.Scale - fullScale())
            if frame.Visible and frame.GroupTransparency < 0.9999 and scaleDiff > 0.000001 then

                local prepareDuration = EterniumUI_ReducedMotion and 0.02 or 0.06
                frame:SetAttribute("EterniumUI_FadeFactor", windowScale.Scale / fullScale())
                frame:SetAttribute("EterniumUI_ScaleTweening", true)
                fadeTween = EterniumUI_Animate(frame, TweenInfo.new(prepareDuration, Enum.EasingStyle.Quart, Enum.EasingDirection.InOut), { GroupTransparency = 1 })
                fadeTween:Play()
                task.delay(prepareDuration, function() restoreAtFullScale(true) end)
            elseif frame.Visible and scaleDiff <= 0.000001 then

                restoreAtFullScale(false)
            else
                restoreAtFullScale(true)
            end
        end

        local function applyMinimizeShrink(state, version)
            cancelTween(shrinkTween)
            shrinkTween = nil
            if state then
                if not shrinkPhase then
                    expandedSize = frame.Size
                    originalAnchor = frame.AnchorPoint
                    savedVisibility = {}
                    frame:SetAttribute("EterniumUI_ShrinkBusy", true)
                    setAnchorPreservingTop(Vector2.new(originalAnchor.X, 0))
                end
                shrinkPhase = "shrinking"
                hideShrinkContents()
                local current = frame.Size
                local target = UDim2.new(current.X.Scale, current.X.Offset, 0, EterniumUI_TITLEBAR_HEIGHT)
                shrinkTween = EterniumUI_Animate(frame, EterniumUI_Ease.Slow, { Size = target })
                shrinkTween:Play()
                task.delay(EterniumUI_ReducedMotion and 0.07 or 0.34, function()
                    if version == minimizeVersion and frame.Parent and EterniumUI_Window.Minimized and EterniumUI_Window.MinimizeMode == "shrink" then
                        shrinkTween = nil
                        shrinkPhase = "collapsed"
                    end
                end)
            else
                hideShrinkContents()
                shrinkPhase = "restoring"
                shrinkTween = EterniumUI_Animate(frame, EterniumUI_Ease.Slow, { Size = expandedSize or UDim2.fromOffset(EterniumUI_BaseSize.X, EterniumUI_BaseSize.Y) })
                shrinkTween:Play()
                task.delay(EterniumUI_ReducedMotion and 0.07 or 0.34, function()
                    if version ~= minimizeVersion or not frame.Parent or EterniumUI_Window.Minimized or EterniumUI_Window.MinimizeMode ~= "shrink" then return end
                    shrinkTween = nil
                    restoreShrinkContents()
                    if windowInteraction.cancel then windowInteraction.cancel() end
                    if originalAnchor then setAnchorPreservingTop(originalAnchor) end
                    frame:SetAttribute("EterniumUI_ShrinkBusy", false)
                    shrinkPhase, savedVisibility, originalAnchor = nil, nil, nil
                    updateResponsiveLayout()
                    recoverCanvases(version)
                    if frame:GetAttribute("EterniumUI_Moved") then
                        task.defer(function() if frame.Parent and not EterniumUI_Window.Minimized then EterniumUI_ClampToViewport(frame) end end)
                    end
                end)
            end
        end

        setMinimized = function(state)
            if not frame.Parent or EterniumUI_Window.Minimized == state then return end
            if state and type(EterniumUI_Window._SaveWindowPosition) == "function" then
                pcall(EterniumUI_Window._SaveWindowPosition, EterniumUI_Window)
            end
            if windowInteraction.cancel then windowInteraction.cancel() end
            minimizeVersion = minimizeVersion + 1
            local version = minimizeVersion
            EterniumUI_CloseDropdown(true)
            if state and EterniumUI_Window._sidebarOpen then EterniumUI_Window:SetSidebarCollapsed(true, true) end
            if state then
                cancelEnsureDock()
                canvasManager:Suspend()
                local focused = UserInputService:GetFocusedTextBox()
                if focused then focused:ReleaseFocus() end
            end
            EterniumUI_Window.Minimized = state
            if not state then canvasManager:WatchRestoration() end
            if isMobile and fab then fab.Visible = state end
            if EterniumUI_Window.MinimizeMode == "shrink" then
                updateTitleVersion()
                if updateSearchLayout then updateSearchLayout(EterniumUI_Window._compact) end
                cancelFade()
                frame.Visible = true
                frame.GroupTransparency = 0
                frame:SetAttribute("EterniumUI_FadeFactor", 1)
                windowScale.Scale = tonumber(frame:GetAttribute("EterniumUI_Scale")) or EterniumUI_Window.UIScale
                applyMinimizeShrink(state, version)
            else
                applyMinimizeFade(state, version)
            end
        end

        local function setMinHovered(hovered)
            minHovered = hovered
            EterniumUI_Animate(minbtn, EterniumUI_Ease.Fast, { BackgroundTransparency = hovered and 0 or 1 }):Play()
            cancelTween(minIconTween)
            minIconTween = EterniumUI_Animate(minicon, EterniumUI_Ease.Fast, { BackgroundColor3 = hovered and EterniumUI_Theme.Text or EterniumUI_Theme.TextDim })
            minIconTween:Play()
        end
        exitbtn.MouseEnter:Connect(function()
            exitHovered = true
            EterniumUI_Animate(exitbtn, EterniumUI_Ease.Fast, { BackgroundTransparency = 0, TextColor3 = EterniumUI_Theme.Error }):Play()
        end)
        exitbtn.MouseLeave:Connect(function()
            exitHovered = false
            EterniumUI_Animate(exitbtn, EterniumUI_Ease.Fast, { BackgroundTransparency = 1, TextColor3 = EterniumUI_Theme.TextDim }):Play()
        end)
        exitbtn.Activated:Connect(function()
            if EterniumUI_Window._SaveWindowPosition then
                pcall(EterniumUI_Window._SaveWindowPosition, EterniumUI_Window)
            end
            if type(EterniumUI._EterniumShutdown) == "function" then
                pcall(EterniumUI._EterniumShutdown)
            end
            EterniumUI:Destroy()
        end)

        minbtn.MouseEnter:Connect(function() setMinHovered(true) end)
        minbtn.MouseLeave:Connect(function() setMinHovered(false) end)
        minbtn.Activated:Connect(function() setMinimized(not EterniumUI_Window.Minimized) end)

        EterniumUI_ConnectGlobal(UserInputService.InputBegan, function(input, processed)
            if processed or EterniumUI_CapturingKeybind or EterniumUI_LastCaptureInput == input or UserInputService:GetFocusedTextBox() then return end
            if input.KeyCode == EterniumUI_MinKey and EterniumUI_CurrentModifiers(input.KeyCode) == EterniumUI_MinMods then setMinimized(not EterniumUI_Window.Minimized) end
        end)

        local titleControls = { exitbtn, minbtn }
        if compactSearchToggle then table.insert(titleControls, compactSearchToggle) end
        EterniumUI_MakeDraggable(frame, titlebar, windowInteraction, titleControls)
        EterniumUI_MakeResizable(frame, titlebar, windowInteraction, titleControls, EterniumUI_BaseSize)
        pcall(function()
            EterniumUI_ConnectGlobal(UserInputService.WindowFocusReleased, function()
                if windowInteraction.cancel then windowInteraction.cancel() end
                if EterniumUI_CapturingKeybind and EterniumUI_CapturingKeybind._cancelCapture then EterniumUI_CapturingKeybind._cancelCapture() end
            end)
        end)

        local EterniumUI_InlineTextWidths = setmetatable({}, { __mode = "k" })
        local function EterniumUI_MeasureInlineText(text, size, font)
            text = tostring(text or "")
            local ok, bounds = pcall(function()
                return TextService:GetTextSize(text, size, font, Vector2.new(100000, 1000))
            end)
            local measured = ok and bounds and tonumber(bounds.X)
            return measured and (measured > 0 or text == "") and measured or #text * size * 0.6
        end
        local function EterniumUI_InlineLabelWidth(label)
            if not label then return 0 end
            local text = tostring(label.Text or "")
            local cached = EterniumUI_InlineTextWidths[label]
            if not cached or cached.text ~= text or cached.size ~= label.TextSize or cached.font ~= label.Font then
                cached = { text = text, size = label.TextSize, font = label.Font,
                    width = EterniumUI_MeasureInlineText(text, label.TextSize, label.Font) }
                EterniumUI_InlineTextWidths[label] = cached
            end
            return cached.width
        end
        local function EterniumUI_InlineRowFits(row, title, description, titleShare)
            local width = row.AbsoluteSize.X / EterniumUI_Canvas.FrameVisualScale(frame)
            if width < 400 then return false end
            local available = width * (titleShare or 0.6) - 22
            return EterniumUI_InlineLabelWidth(title) <= available and EterniumUI_InlineLabelWidth(description) <= available
        end

        local function EterniumUI_ResponsiveSlider(data, row, title, value, track, cap, editButton, samples, getEditor)
            local reservedValueWidth = 0
            for _, text in ipairs(samples) do
                reservedValueWidth = math.max(reservedValueWidth, EterniumUI_MeasureInlineText(text, value.TextSize, value.Font))
            end
            local updating = false
            local lastWidth, lastMobile, lastValueWidth, lastTitleWidth
            local function update()
                if updating or canvasManager.suspended or not row.Parent then return end
                updating = true
                local width = row.AbsoluteSize.X / EterniumUI_Canvas.FrameVisualScale(frame)
                local mobile = EterniumUI_Window._mobile == true
                local valueWidth = math.max(44, math.ceil(math.max(reservedValueWidth, EterniumUI_InlineLabelWidth(value))) + 2)
                local measuredTitle = EterniumUI_InlineLabelWidth(title)
                if width == lastWidth and mobile == lastMobile and valueWidth == lastValueWidth and measuredTitle == lastTitleWidth then
                    updating = false
                    return
                end
                lastWidth, lastMobile, lastValueWidth, lastTitleWidth = width, mobile, valueWidth, measuredTitle
                local trackWidth = math.min(180, math.max(mobile and 112 or 96, math.floor(math.max(0, width - 28) * 0.34)))
                local trackX = width - EterniumUI_Visual.RowInset - valueWidth - 12 - trackWidth
                local titleWidth = trackX - EterniumUI_Visual.RowInset - 12
                local inline = width >= 320 and titleWidth >= math.max(64, measuredTitle)
                local height = inline and (mobile and 52 or EterniumUI_Visual.RowHeight) or (mobile and 72 or 64)
                if row.Size.Y.Offset ~= height then row.Size = UDim2.new(1, 0, 0, height) end
                if inline then
                    title.Position = UDim2.fromOffset(EterniumUI_Visual.RowInset, 0)
                    title.Size = UDim2.new(0, titleWidth, 1, 0)
                    value.AnchorPoint = Vector2.new(1, 0.5)
                    value.Position = UDim2.new(1, -EterniumUI_Visual.RowInset, 0.5, 0)
                    value.Size = UDim2.fromOffset(valueWidth, 20)
                    track.Position = UDim2.new(0, trackX, 0.5, -3)
                    track.Size = UDim2.fromOffset(trackWidth, 6)
                    cap.AnchorPoint = Vector2.new(0, 0.5)
                    cap.Position = UDim2.new(0, trackX, 0.5, 0)
                    cap.Size = UDim2.fromOffset(trackWidth, mobile and 44 or 34)
                    if editButton then
                        editButton.AnchorPoint = Vector2.new(1, 0.5)
                        editButton.Position = UDim2.new(1, -EterniumUI_Visual.RowInset, 0.5, 0)
                        editButton.Size = UDim2.fromOffset(valueWidth, mobile and 44 or 36)
                    end
                else
                    local titleShare = editButton and 0.6 or 0.55
                    title.Position = UDim2.fromOffset(EterniumUI_Visual.RowInset, 11)
                    title.Size = UDim2.new(titleShare, -22, 0, 16)
                    value.AnchorPoint = Vector2.new(1, 0)
                    value.Position = UDim2.new(1, -EterniumUI_Visual.RowInset, 0, 9)
                    value.Size = UDim2.new(1 - titleShare, -14, 0, 20)
                    track.Position = UDim2.fromOffset(EterniumUI_Visual.RowInset, mobile and 43 or 41)
                    track.Size = UDim2.new(1, -2 * EterniumUI_Visual.RowInset, 0, 6)
                    cap.AnchorPoint = Vector2.new(0, 0)
                    cap.Position = UDim2.fromOffset(EterniumUI_Visual.RowInset, mobile and 24 or 27)
                    cap.Size = UDim2.new(1, -2 * EterniumUI_Visual.RowInset, 0, mobile and 44 or 34)
                    if editButton then
                        editButton.AnchorPoint = Vector2.new(1, 0)
                        editButton.Position = UDim2.new(1, -EterniumUI_Visual.RowInset, 0, 0)
                        editButton.Size = UDim2.new(1 - titleShare, -14, 0, 36)
                    end
                end
                local editor = getEditor and getEditor()
                if editor and editor.Parent then
                    editor.AnchorPoint, editor.Position, editor.Size = value.AnchorPoint, value.Position, value.Size
                end
                updating = false
            end
            registerResponsive(data, update)
            row:GetPropertyChangedSignal("AbsoluteSize"):Connect(update)
            title:GetPropertyChangedSignal("Text"):Connect(update)
            value:GetPropertyChangedSignal("Text"):Connect(update)
            update()
        end

        local function EterniumUI_ResponsiveRow(data, row, title, description, control)
            local lastMode, lastMobile
            local function update(compact)
                if canvasManager.suspended or not row.Parent then return end
                local hasDescription = description ~= nil
                local mobile = EterniumUI_Window._mobile
                local width = row.AbsoluteSize.X / EterniumUI_Canvas.FrameVisualScale(frame)
                local narrow = width > 0 and width < 320
                local inline = (compact or mobile) and (EterniumUI_Window._layoutAutoScale or 1) < 1 and EterniumUI_InlineRowFits(row, title, description)
                local mode = inline and 1 or ((compact or mobile or narrow) and 2 or 3)
                if mode == lastMode and mobile == lastMobile then return end
                lastMode, lastMobile = mode, mobile
                if inline then
                    row.Size = UDim2.new(1, 0, 0, mobile and 52 or EterniumUI_Visual.RowHeight)
                    title.Position = UDim2.fromOffset(14, hasDescription and 9 or 0)
                    title.Size = UDim2.new(0.6, -22, hasDescription and 0 or 1, hasDescription and 16 or 0)
                    if description then description.Size = UDim2.new(0.6, -22, 0, 14) end
                    control.AnchorPoint = Vector2.new(1, 0.5)
                    control.Position = UDim2.new(1, -14, 0.5, 0)
                    control.Size = UDim2.new(0.4, -14, 0, mobile and 44 or 28)
                elseif compact or mobile or narrow then
                    row.Size = UDim2.new(1, 0, 0, (hasDescription and 92 or 76) + (mobile and 8 or 0))
                    title.Position = UDim2.fromOffset(14, hasDescription and 9 or 5)
                    title.Size = UDim2.new(1, -28, 0, hasDescription and 16 or 22)
                    if description then description.Size = UDim2.new(1, -28, 0, 14) end
                    control.AnchorPoint = Vector2.new(0, 0)
                    control.Position = UDim2.fromOffset(14, hasDescription and 50 or 34)
                    control.Size = UDim2.new(1, -28, 0, mobile and 44 or 36)
                else
                    row.Size = UDim2.new(1, 0, 0, mobile and 52 or EterniumUI_Visual.RowHeight)
                    title.Position = UDim2.fromOffset(14, hasDescription and 9 or 0)
                    title.Size = UDim2.new(0.6, -22, hasDescription and 0 or 1, hasDescription and 16 or 0)
                    if description then description.Size = UDim2.new(0.6, -22, 0, 14) end
                    control.AnchorPoint = Vector2.new(1, 0.5)
                    control.Position = UDim2.new(1, -14, 0.5, 0)
                    control.Size = UDim2.new(0.4, -14, 0, 28)
                end
            end
            registerResponsive(data, update)
            row:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
                update(EterniumUI_Window._compact)
            end)
            title:GetPropertyChangedSignal("Text"):Connect(function()
                if EterniumUI_Window._mobile or EterniumUI_Window._compact then update(EterniumUI_Window._compact) end
            end)
            if description then description:GetPropertyChangedSignal("Text"):Connect(function()
                if EterniumUI_Window._mobile or EterniumUI_Window._compact then update(EterniumUI_Window._compact) end
            end) end
            update(EterniumUI_Window._compact)
        end

        local function EterniumUI_ValidateFlag(flag)
            if flag == nil or flag == false then return end
            if type(flag) ~= "string" or flag == "" then error("[Eternium UI] Flag must be a non-empty string", 3) end
            if flag == "_meta" then error("[Eternium UI] Flag _meta is reserved for configuration metadata", 3) end
            if EterniumUI_Window._elementFlags[flag] then error("[Eternium UI] Duplicate Flag: " .. flag, 3) end
        end

        function EterniumUI_Window:AddTab(opt)
            opt = opt or {}
            local tabTitle = opt.Title or "Tab"
            local tabIcon = opt.Icon
            local data = { SearchItems = {}, SearchSections = {}, SectionRows = {}, ResponsiveItems = {} }
            local tab = {}

            local btn = Instance.new("TextButton")
            btn.Name = "EterniumUI_DockTab"
            btn.Size = UDim2.fromOffset(78, 40)
            btn.ZIndex = 23
            btn.BackgroundColor3 = EterniumUI_Theme.CardHover
            btn.BackgroundTransparency = 1
            btn.ClipsDescendants = true
            btn.Text = ""
            btn.AutoButtonColor = false
            btn.Parent = tabsContainer
            EterniumUI_AddRadius(btn, 8)

            local iconInitial = Instance.new("TextLabel")
            iconInitial.Name = "EterniumUI_TabIconInitial"
            iconInitial.ZIndex = 24
            iconInitial.Size = UDim2.fromOffset(28, 28)
            iconInitial.BackgroundTransparency = 1
            iconInitial.Font = sidebarFont
            iconInitial.TextSize = math.max(12, sidebarTextSize - 1)
            iconInitial.TextXAlignment = Enum.TextXAlignment.Center
            iconInitial.TextYAlignment = Enum.TextYAlignment.Center
            iconInitial.TextColor3 = EterniumUI_DockMuted()
            iconInitial.Text = ""
            iconInitial.Visible = false
            iconInitial.Parent = btn

            local iconLbl = nil
            local iconOffset = 18
            if tabIcon then
                iconLbl = EterniumUI_CreateIcon(btn, tabIcon, 18)
                if iconLbl then
                    iconLbl.Position = UDim2.new(0, 20, 0.5, -9)
                    iconLbl.ZIndex = 24
                    iconLbl.ImageColor3 = EterniumUI_DockMuted()
                    iconOffset = 44
                end
            end

            local lbl = Instance.new("TextLabel")
            lbl.ZIndex = 24
            lbl.Position = UDim2.fromOffset(iconOffset, 0)
            lbl.Size = UDim2.new(1, -(iconOffset + 6), 1, 0)
            lbl.BackgroundTransparency = 1
            lbl.Text = EterniumUI_TranslateText(tabTitle)
            lbl.Font = sidebarFont
            lbl.TextSize = sidebarTextSize
            lbl.TextColor3 = EterniumUI_DockMuted()
            lbl.TextXAlignment = Enum.TextXAlignment.Left
            lbl.TextTruncate = Enum.TextTruncate.AtEnd
            lbl.Parent = btn

            data.Button = btn; data.Label = lbl; data.Page = nil; data.Icon = iconLbl
            data.IconInitial = iconInitial; data.Active = false; data.Title = EterniumUI_TranslateText(tabTitle)
            data.DockSearchText = EterniumUI_SearchText(data.Title .. " " .. EterniumUI_SearchOriginal(tabTitle))
            local panelButton = Instance.new("TextButton")
            panelButton.Name = "EterniumUI_DockItem"
            panelButton.Size = UDim2.new(1, 0, 0, 42)
            panelButton.BackgroundColor3 = EterniumUI_Theme.CardHover
            panelButton.BackgroundTransparency = 1
            panelButton.BorderSizePixel = 0
            panelButton.Text = data.Title
            panelButton.Font = sidebarFont
            panelButton.TextSize = sidebarTextSize
            panelButton.TextColor3 = EterniumUI_DockMuted()
            panelButton.TextXAlignment = Enum.TextXAlignment.Left
            panelButton.TextTruncate = Enum.TextTruncate.AtEnd
            panelButton.AutoButtonColor = false
            panelButton.ZIndex = 17
            panelButton.Parent = dockList
            local panelButtonPadding = Instance.new("UIPadding")
            panelButtonPadding.PaddingLeft = UDim.new(0, 12)
            panelButtonPadding.PaddingRight = UDim.new(0, 12)
            panelButtonPadding.Parent = panelButton
            EterniumUI_AddRadius(panelButton, 8)
            data.PanelButton = panelButton
            panelButton.Activated:Connect(function() selectTab(data) end)
            panelButton.MouseEnter:Connect(function()
                if not data.Active then
                    EterniumUI_Animate(panelButton, EterniumUI_Ease.Fast, { BackgroundTransparency = 0.45, TextColor3 = EterniumUI_Theme.Text }):Play()
                end
            end)
            panelButton.MouseLeave:Connect(function()
                if not data.Active then
                    EterniumUI_Animate(panelButton, EterniumUI_Ease.Fast, { BackgroundTransparency = 1, TextColor3 = EterniumUI_DockMuted() }):Play()
                end
            end)

            EterniumUI_Paint(function()
                cancelDockAnimations(data)
                btn.BackgroundColor3 = data.Active and EterniumUI_DockActiveColor() or EterniumUI_Theme.CardHover
                btn.BackgroundTransparency = data.Active and EterniumUI_DockActiveTransparency() or 1
                iconInitial.TextColor3 = data.Active and EterniumUI_Theme.Accent or EterniumUI_DockMuted()
                lbl.TextColor3 = data.Active and EterniumUI_Theme.Text or EterniumUI_DockMuted()
                if iconLbl and iconLbl:IsA("ImageLabel") then
                    iconLbl.ImageColor3 = data.Active and EterniumUI_Theme.Accent or EterniumUI_DockMuted()
                end
                panelButton.BackgroundColor3 = data.Active and EterniumUI_DockActiveColor() or EterniumUI_Theme.CardHover
                panelButton.BackgroundTransparency = data.Active and EterniumUI_DockActiveTransparency() or 1
                panelButton.TextColor3 = data.Active and EterniumUI_Theme.Text or EterniumUI_DockMuted()
            end, btn)

            local page = Instance.new("ScrollingFrame")
            page.Position = UDim2.fromOffset(0, searchHeight)
            page.Size = UDim2.new(1, 0, 1, -searchHeight)
            page.BackgroundTransparency = 1
            page.BorderSizePixel = 0
            page.ScrollBarThickness = 3
            page.ScrollBarImageColor3 = EterniumUI_Theme.BorderHover
            EterniumUI_Paint(function() page.ScrollBarImageColor3 = EterniumUI_Theme.BorderHover end)
            page.CanvasSize = UDim2.new(0, 0, 0, 0)
            page.AutomaticCanvasSize = Enum.AutomaticSize.None
            page.ScrollingDirection = Enum.ScrollingDirection.Y
            page.Visible = false
            page.Parent = content
            data.Page = page
            local elementParent = page
            local play = Instance.new("UIListLayout")
            play.Padding = UDim.new(0, 8); play.SortOrder = Enum.SortOrder.LayoutOrder; play.Parent = page
            local ppad = Instance.new("UIPadding")
            ppad.PaddingTop = UDim.new(0, EterniumUI_HeaderGap); ppad.PaddingBottom = UDim.new(0, 16)
            ppad.PaddingLeft = UDim.new(0, EterniumUI_PagePadding); ppad.PaddingRight = UDim.new(0, EterniumUI_PagePadding); ppad.Parent = page
            canvasManager:Register(page, play, ppad)
            page:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
                if EterniumUI_DropdownCurrent and EterniumUI_DropdownCurrent.trigger and EterniumUI_DropdownCurrent.trigger:IsDescendantOf(page) then EterniumUI_CloseDropdown() end
            end)
            local function addSearchItem(row, section)
                local item = { row = row, section = section }
                if data.Searching then item.originalVisible = row.Visible end
                table.insert(data.SearchItems, item)
                EterniumUI_SearchRefresh[row] = queueSearch
                queueSearch()
                return item
            end
            EterniumUI_SearchParents[page] = function(child)
                if child:GetAttribute("EterniumUI_Section") then
                    local group = { header = child }
                    if data.Searching then group.originalHeader = child.Visible end
                    data._lastSearchSection = group
                    table.insert(data.SearchSections, group)
                    EterniumUI_SearchRefresh[child] = queueSearch
                    queueSearch()
                elseif child.Name == "EterniumUI_SectionBody" and data._lastSearchSection then
                    local group = data._lastSearchSection
                    group.body = child
                    if data.Searching then group.originalBody = child.Visible end
                    EterniumUI_SearchParents[child] = function(row) addSearchItem(row, group) end
                    queueSearch()
                else
                    addSearchItem(child, nil)
                end
            end

            table.insert(registry, data)
            btn.LayoutOrder = #registry
            panelButton.LayoutOrder = #registry
            updateSidebarTab(data)
            queueDockLayout()
            updateDockListFilter()
            if iconLbl then
                iconLbl:GetPropertyChangedSignal("Image"):Connect(function()
                    if not EterniumUI_Destroyed and iconLbl.Parent then updateSidebarTab(data); queueDockLayout() end
                end)
            end
            EterniumUI_BindLocaleRefresh(btn, function()
                data.Title = EterniumUI_TranslateText(tabTitle)
                data.DockSearchText = EterniumUI_SearchText(data.Title .. " " .. EterniumUI_SearchOriginal(tabTitle))
                panelButton.Text = data.Title
                updateSidebarTab(data)
                queueDockLayout()
                updateDockListFilter()
                if data.Active then updatePageHeading(data) end
                queueSearch()
            end)

            btn.MouseEnter:Connect(function()
                if not data.Active then
                    animateDock(data, "button", btn, EterniumUI_Ease.Fast, { BackgroundColor3 = EterniumUI_Theme.CardHover, BackgroundTransparency = 0.7 + EterniumUI_GlobalTransparency * 0.15 })
                    animateDock(data, "label", lbl, EterniumUI_Ease.Fast, { TextColor3 = EterniumUI_Theme.Text })
                    iconInitial.TextColor3 = EterniumUI_Theme.Text
                    if iconLbl and iconLbl:IsA("ImageLabel") then
                        animateDock(data, "icon", iconLbl, EterniumUI_Ease.Fast, { ImageColor3 = EterniumUI_Theme.Text })
                    end
                end
            end)
            btn.MouseLeave:Connect(function()
                if not data.Active then
                    animateDock(data, "button", btn, EterniumUI_Ease.Fast, { BackgroundTransparency = 1 })
                    animateDock(data, "label", lbl, EterniumUI_Ease.Fast, { TextColor3 = EterniumUI_DockMuted() })
                    iconInitial.TextColor3 = EterniumUI_DockMuted()
                    if iconLbl and iconLbl:IsA("ImageLabel") then
                        animateDock(data, "icon", iconLbl, EterniumUI_Ease.Fast, { ImageColor3 = EterniumUI_DockMuted() })
                    end
                end
            end)
            btn.Activated:Connect(function() selectTab(data) end)
            if #registry == 1 then selectTab(data) end

            local sectionRow
            local function addSectionBlock()
                if not sectionRow then
                    local container = Instance.new("Frame")
                    container.Name = "EterniumUI_SectionGrid"
                    container.Size = UDim2.new(1, 0, 0, 0)
                    container.AutomaticSize = Enum.AutomaticSize.Y
                    container.BackgroundTransparency = 1
                    EterniumUI_LayoutChild(page, container, true)
                    local layout = Instance.new("UIListLayout")
                    layout.FillDirection = Enum.FillDirection.Horizontal
                    layout.Padding = UDim.new(0, EterniumUI_ColumnGap)
                    layout.SortOrder = Enum.SortOrder.LayoutOrder
                    layout.Parent = container
                    local function makeColumn(name, order)
                        local column = Instance.new("Frame")
                        column.Name = name
                        column.LayoutOrder = order
                        column.Size = UDim2.new(1, 0, 0, 0)
                        column.AutomaticSize = Enum.AutomaticSize.Y
                        column.BackgroundTransparency = 1
                        column.Parent = container
                        local stack = Instance.new("UIListLayout")
                        stack.FillDirection = Enum.FillDirection.Vertical
                        stack.Padding = UDim.new(0, EterniumUI_ColumnGap)
                        stack.SortOrder = Enum.SortOrder.LayoutOrder
                        stack.Parent = column
                        return column
                    end
                    local left = makeColumn("EterniumUI_SectionColumnLeft", 1)
                    local right = makeColumn("EterniumUI_SectionColumnRight", 2)
                    right.Visible = false
                    local group = { container = container, layout = layout, left = left, right = right, slots = {}, split = false, visibleCount = 0 }
                    table.insert(data.SectionRows, group)
                    local function updateColumns(compact, twoColumns)
                        local visibleCount = 0
                        for _, slot in ipairs(group.slots) do
                            if slot.Visible then visibleCount = visibleCount + 1 end
                        end
                        local split = twoColumns and visibleCount > 1
                        group.visibleCount = visibleCount
                        group.split = split
                        local leftSize = split and UDim2.new(0.5, -EterniumUI_ColumnGap / 2, 0, 0) or UDim2.new(1, 0, 0, 0)
                        local rightSize = UDim2.new(0.5, -EterniumUI_ColumnGap / 2, 0, 0)
                        if left.Size ~= leftSize then left.Size = leftSize end
                        if right.Size ~= rightSize then right.Size = rightSize end
                        if right.Visible ~= split then right.Visible = split end
                        local visibleIndex = 0
                        for index, slot in ipairs(group.slots) do
                            if slot.Visible then visibleIndex = visibleIndex + 1 end
                            local target = split and slot.Visible and visibleIndex % 2 == 0 and right or left
                            if slot.Parent ~= target then slot.Parent = target end
                            if slot.LayoutOrder ~= index then slot.LayoutOrder = index end
                            local narrow = split and slot.Visible
                            if slot:GetAttribute("EterniumUI_ColumnNarrow") ~= narrow then slot:SetAttribute("EterniumUI_ColumnNarrow", narrow) end
                        end
                    end
                    group.firstResponsive = #data.ResponsiveItems + 1
                    group.update = updateColumns
                    registerResponsive(data, updateColumns)
                    sectionRow = group
                end
                local slot = Instance.new("Frame")
                slot.Name = "EterniumUI_SectionBlock"
                slot.Size = UDim2.new(1, 0, 0, 0)
                slot.AutomaticSize = Enum.AutomaticSize.Y
                slot.BackgroundColor3 = EterniumUI_Theme.Card
                slot.BorderSizePixel = 0
                EterniumUI_LayoutChild(sectionRow.left, slot, true)
                EterniumUI_AddRadius(slot, "Theme")
                EterniumUI_AddStroke(slot, EterniumUI_Theme.Border)
                EterniumUI_RegTrans(slot, EterniumUI_TransparencyStrength)
                EterniumUI_Paint(function() slot.BackgroundColor3 = EterniumUI_Theme.Card end, slot)
                local layout = Instance.new("UIListLayout")
                layout.Padding = UDim.new(0, 0)
                layout.SortOrder = Enum.SortOrder.LayoutOrder
                layout.Parent = slot
                EterniumUI_SearchParents[slot] = EterniumUI_SearchParents[page]
                table.insert(sectionRow.slots, slot)
                if not data.Searching and #sectionRow.slots > 2 and sectionRow.visibleCount == #sectionRow.slots - 1 then
                    local index = #sectionRow.slots
                    local target = sectionRow.split and index % 2 == 0 and sectionRow.right or sectionRow.left
                    if slot.Parent ~= target then slot.Parent = target end
                    slot.LayoutOrder = index
                    slot:SetAttribute("EterniumUI_ColumnNarrow", sectionRow.split)
                    sectionRow.visibleCount = index
                else
                    local wasSplit = sectionRow.split
                    sectionRow.update(EterniumUI_Window._compact, EterniumUI_Window._twoColumns)
                    if wasSplit ~= sectionRow.split then
                        for i = sectionRow.firstResponsive + 1, #data.ResponsiveItems do
                            data.ResponsiveItems[i](EterniumUI_Window._compact, EterniumUI_Window._twoColumns)
                        end
                    end
                end
                return slot
            end

            function tab:AddSection(o)
                o = o or {}
                local caseStyle = type(o.TextCase) == "string" and o.TextCase:lower() or sectionTextCase
                local caseTransform = (caseStyle == "upper" or caseStyle == "uppercase") and EterniumUI_Upper or nil
                local sectionBlock = addSectionBlock()
                local holder = Instance.new("Frame")
                holder:SetAttribute("EterniumUI_Section", true)
                holder.Size = UDim2.new(1, 0, 0, EterniumUI_Visual.SectionHeight)
                holder.BackgroundColor3 = EterniumUI_Theme.CardHover
                holder.BackgroundTransparency = 1
                holder.BorderSizePixel = 0
                EterniumUI_AddRadius(holder, "Theme")
                local function updateSectionLayout(compact)
                    local height = compact and (EterniumUI_Window._layoutAutoScale or 1) >= 1 and 48 or EterniumUI_Visual.SectionHeight
                    if holder.Size.Y.Offset ~= height then holder.Size = UDim2.new(1, 0, 0, height) end
                end
                registerResponsive(data, updateSectionLayout)
                updateSectionLayout(EterniumUI_Window._compact)
                EterniumUI_LayoutChild(sectionBlock, holder)

                local separator = Instance.new("Frame")
                separator.Name = "EterniumUI_SectionDivider"
                separator.Position = UDim2.new(0, 14, 1, -1)
                separator.Size = UDim2.new(1, -28, 0, 1)
                separator.BackgroundColor3 = EterniumUI_Theme.Border
                separator.BorderSizePixel = 0
                separator.Parent = holder
                EterniumUI_RegTrans(separator, 1)

                local t = Instance.new("TextLabel")
                t.Size = UDim2.new(1, -50, 1, 0)
                t.Position = UDim2.new(0, 14, 0, 0)
                t.BackgroundTransparency = 1
                t.Text = EterniumUI_TranslateText(o.Title)
                t.Font = EterniumUI_Brand.Font
                t.TextSize = 13
                t.TextColor3 = EterniumUI_Theme.Text
                t.TextXAlignment = Enum.TextXAlignment.Left
                t.TextTruncate = Enum.TextTruncate.AtEnd
                t.Parent = holder

                local chev = EterniumUI_CreateIcon(holder, "chevron-down", 14)
                if chev then
                    chev.AnchorPoint = Vector2.new(1, 0.5)
                    chev.Position = UDim2.new(1, -14, 0.5, 0)
                    chev.ImageColor3 = EterniumUI_Theme.TextDim
                end
                local headerHovering = false
                EterniumUI_Paint(function()
                    holder.BackgroundColor3 = EterniumUI_Theme.CardHover
                    holder.BackgroundTransparency = headerHovering and (0.65 + EterniumUI_GlobalTransparency * 0.2) or 1
                    separator.BackgroundColor3 = EterniumUI_Theme.Border
                    t.TextColor3 = EterniumUI_Theme.Text
                    if chev then chev.ImageColor3 = headerHovering and EterniumUI_Theme.Accent or EterniumUI_Theme.TextDim end
                end, holder)
                local body = Instance.new("Frame")
                body.Name = "EterniumUI_SectionBody"
                body.Size = UDim2.new(1, 0, 0, 0)
                body.AutomaticSize = Enum.AutomaticSize.Y
                body.BackgroundTransparency = 1
                body.BorderSizePixel = 0
                EterniumUI_LayoutChild(sectionBlock, body)
                local bodyLayout = Instance.new("UIListLayout")
                bodyLayout.Padding = UDim.new(0, 0)
                bodyLayout.SortOrder = Enum.SortOrder.LayoutOrder
                bodyLayout.Parent = body
                local bodyPadding = Instance.new("UIPadding")
                bodyPadding.PaddingTop = UDim.new(0, EterniumUI_Visual.SectionPadding)
                bodyPadding.PaddingBottom = UDim.new(0, EterniumUI_Visual.SectionPadding)
                bodyPadding.Parent = body
                elementParent = body
                local searchSection = data._lastSearchSection
                if searchSection then searchSection.chevron = chev end
                local collapsed = false
                local click = Instance.new("TextButton")
                click.Size = UDim2.new(1, 0, 1, 0)
                click.BackgroundTransparency = 1
                click.Text = ""
                click.AutoButtonColor = false
                click.Parent = holder
                click.MouseEnter:Connect(function()
                    headerHovering = true
                    EterniumUI_Animate(holder, EterniumUI_Ease.Fast, { BackgroundTransparency = 0.65 + EterniumUI_GlobalTransparency * 0.2 }):Play()
                    if chev then EterniumUI_Animate(chev, EterniumUI_Ease.Fast, { ImageColor3 = EterniumUI_Theme.Accent }):Play() end
                end)
                click.MouseLeave:Connect(function()
                    headerHovering = false
                    EterniumUI_Animate(holder, EterniumUI_Ease.Fast, { BackgroundTransparency = 1 }):Play()
                    if chev then EterniumUI_Animate(chev, EterniumUI_Ease.Fast, { ImageColor3 = EterniumUI_Theme.TextDim }):Play() end
                end)
                local function setCollapsed(value)
                    if EterniumUI_DropdownCurrent and EterniumUI_DropdownCurrent.trigger and EterniumUI_DropdownCurrent.trigger:IsDescendantOf(body) then EterniumUI_CloseDropdown() end
                    collapsed = value == true
                    if data.Searching and searchSection then
                        searchSection.searchOverride = not collapsed
                        searchSection.originalBody = not collapsed
                    end
                    if chev then EterniumUI_Animate(chev, EterniumUI_Ease.Med, { Rotation = collapsed and -90 or 0 }):Play() end
                    body.Visible = not collapsed
                end
                if searchSection then searchSection.setCollapsed = setCollapsed end
                click.Activated:Connect(function()
                    if data.Searching and searchSection then setCollapsed(body.Visible) else setCollapsed(not collapsed) end
                end)
                local titleSource = o.Title or ""
                local titleBinding = EterniumUI_BindText(t, "Text", titleSource, holder, function(translated)
                    EterniumUI_SetSearchText(holder, translated, "", titleSource, "")
                end, caseTransform)
                local obj = { _titleLabel = t, _row = holder, _isSection = true }
                function obj:Set(x)
                    titleSource = x or ""
                    EterniumUI_SetTextSource(titleBinding, titleSource)
                end
                return obj
            end

            function tab:AddDivider()
                local page = elementParent
                local div = Instance.new("Frame")
                div:SetAttribute("EterniumUI_SearchSkip", true)
                div.Size = UDim2.new(1, 0, 0, 1)
                div.BackgroundColor3 = EterniumUI_Theme.Border
                div.BorderSizePixel = 0
                EterniumUI_LayoutChild(page, div)
                EterniumUI_RegTrans(div, 1)
                EterniumUI_Paint(function() div.BackgroundColor3 = EterniumUI_Theme.Border end)
                local obj = { _row = div }
                function obj:Set(v)
                    if data.Searching then
                        for _, item in ipairs(data.SearchItems) do if item.row == div then item.originalVisible = v and true or false; break end end
                        div.Visible = false
                    else
                        div.Visible = v
                    end
                end
                return obj
            end

            function tab:AddParagraph(a, b)
                local page = elementParent
                local o = EterniumUI_Normalize(a, b)
                local row = Instance.new("Frame")
                row.Size = UDim2.new(1, 0, 0, 0)
                row.AutomaticSize = Enum.AutomaticSize.Y
                row.BackgroundTransparency = 1
                row.BorderSizePixel = 0
                EterniumUI_LayoutChild(page, row)
                local lay = Instance.new("UIListLayout")
                lay.Padding = UDim.new(0, 4); lay.SortOrder = Enum.SortOrder.LayoutOrder; lay.Parent = row
                local pad = Instance.new("UIPadding")
                pad.PaddingLeft = UDim.new(0, 14); pad.PaddingRight = UDim.new(0, 14)
                pad.PaddingTop = UDim.new(0, 12); pad.PaddingBottom = UDim.new(0, 12); pad.Parent = row
                local pt, cl
                if o.Title and o.Title ~= "" then
                    pt = Instance.new("TextLabel")
                    pt.Size = UDim2.new(1, 0, 0, 0); pt.AutomaticSize = Enum.AutomaticSize.Y
                    pt.BackgroundTransparency = 1; pt.Text = EterniumUI_TranslateText(o.Title); pt.LayoutOrder = 1
                    pt.Font = EterniumUI_Brand.FontMedium; pt.TextSize = EterniumUI_Visual.ControlText; pt.TextColor3 = EterniumUI_Theme.Text
                    pt.TextXAlignment = Enum.TextXAlignment.Left; pt.TextWrapped = true; pt.Parent = row
                    EterniumUI_Paint(function() pt.TextColor3 = EterniumUI_Theme.Text end)
                end
                local titleSource, contentSource = o.Title or "", o.Content or ""
                local contentBinding
                local function updateSearch()
                    EterniumUI_SetSearchText(row, pt and pt.Text or "", cl and cl.Text or "", titleSource, contentSource)
                end
                local function createContentLabel()
                    cl = Instance.new("TextLabel")
                    cl.Size = UDim2.new(1, 0, 0, 0); cl.AutomaticSize = Enum.AutomaticSize.Y
                    cl.BackgroundTransparency = 1; cl.Text = EterniumUI_TranslateText(contentSource); cl.LayoutOrder = 2
                    cl.Font = EterniumUI_Brand.FontBody; cl.TextSize = 12; cl.TextColor3 = EterniumUI_Theme.TextDim
                    cl.TextXAlignment = Enum.TextXAlignment.Left; cl.TextWrapped = true; cl.Parent = row
                    EterniumUI_Paint(function() cl.TextColor3 = EterniumUI_Theme.TextDim end)
                    contentBinding = EterniumUI_BindText(cl, "Text", contentSource, row, updateSearch)
                end
                if pt then EterniumUI_BindText(pt, "Text", titleSource, row, updateSearch) end
                if contentSource ~= "" then createContentLabel() elseif not pt then updateSearch() end
                local obj = {}
                function obj:Set(x)
                    if EterniumUI_Destroyed or not row.Parent then return end
                    contentSource = x or ""
                    if contentBinding then
                        EterniumUI_SetTextSource(contentBinding, contentSource)
                    elseif contentSource ~= "" then
                        createContentLabel()
                    else
                        updateSearch()
                    end
                end
                obj._row = row
                return obj
            end

            function tab:AddLabel(text)
                local page = elementParent
                local row = Instance.new("Frame")
                row.Size = UDim2.new(1, 0, 0, 0)
                row.AutomaticSize = Enum.AutomaticSize.Y
                row.BackgroundTransparency = 1
                EterniumUI_LayoutChild(page, row)
                local pad = Instance.new("UIPadding")
                pad.PaddingLeft = UDim.new(0, EterniumUI_Visual.RowInset); pad.PaddingRight = UDim.new(0, EterniumUI_Visual.RowInset); pad.Parent = row
                local t = Instance.new("TextLabel")
                t.Size = UDim2.new(1, 0, 0, 0); t.AutomaticSize = Enum.AutomaticSize.Y
                t.BackgroundTransparency = 1; t.Text = EterniumUI_TranslateText(text or "")
                t.Font = EterniumUI_Brand.FontBody; t.TextSize = 12; t.TextColor3 = EterniumUI_Theme.TextDim
                t.TextXAlignment = Enum.TextXAlignment.Left; t.TextWrapped = true; t.Parent = row
                EterniumUI_Paint(function() t.TextColor3 = EterniumUI_Theme.TextDim end)
                local source = text or ""
                local binding = EterniumUI_BindText(t, "Text", source, row, function(translated)
                    EterniumUI_SetSearchText(row, translated, "", source, "")
                end)
                local obj = {}
                function obj:Set(x)
                    source = x or ""
                    EterniumUI_SetTextSource(binding, source)
                end
                obj._row = row
                return obj
            end

            function tab:AddToggle(a, b)
                local page = elementParent
                local o = EterniumUI_Normalize(a, b)
                EterniumUI_ValidateFlag(o.Flag)
                local cb = o.Callback or function() end
                local rightCb = o.RightClick or o.RightCallback or function() end
                local middleCb = o.MiddleClick or o.MiddleCallback or function() end
                local id = o.Flag or o.Id or o.Title or "toggle_" .. os.clock()
                local obj = { Value = o.Default and true or false, Id = id, Flag = o.Flag, Type = "toggle", Default = o.Default and true or false }
                local row, hitbox = EterniumUI_NewRow(page, EterniumUI_Visual.RowHeight, obj, true)
                EterniumUI_RowTitle(row, o.Title or "Toggle", o.Description, 82, obj)
                local function updateToggleLayout(compact)
                    local height = (EterniumUI_Window._mobile or (compact and (EterniumUI_Window._layoutAutoScale or 1) >= 1)) and 52 or EterniumUI_Visual.RowHeight
                    if row.Size.Y.Offset ~= height then row.Size = UDim2.new(1, 0, 0, height) end
                end
                registerResponsive(data, updateToggleLayout)
                updateToggleLayout(EterniumUI_Window._compact)
                local track = Instance.new("Frame")
                track.Size = UDim2.fromOffset(42, 24)
                track.Position = UDim2.new(1, -56, 0.5, -12)
                track.BackgroundColor3 = EterniumUI_Theme.BorderHover
                track.BorderSizePixel = 0
                track.ZIndex = 1
                track.Parent = row
                EterniumUI_AddRadius(track, 12)
                local knob = Instance.new("Frame")
                knob.Size = UDim2.fromOffset(18, 18)
                knob.Position = UDim2.fromOffset(3, 3)
                knob.BackgroundColor3 = EterniumUI_Theme.TextDim
                knob.BorderSizePixel = 0
                knob.ZIndex = 1
                knob.Parent = track
                EterniumUI_AddRadius(knob, 9)
                local function renderTween()
                    local on = obj.Value
                    EterniumUI_Animate(track, TweenInfo.new(0.15), { BackgroundColor3 = on and EterniumUI_Theme.Accent or EterniumUI_Theme.BorderHover }):Play()
                    EterniumUI_Animate(knob, TweenInfo.new(0.18, Enum.EasingStyle.Quint), {
                        Position = UDim2.fromOffset(on and 21 or 3, 3),
                        BackgroundColor3 = on and EterniumUI_Theme.Background or EterniumUI_Theme.TextDim
                    }):Play()
                end
                EterniumUI_Paint(renderTween, obj)
                function obj:Set(state, silent)
                    obj.Value = state and true or false
                    renderTween()
                    if not silent then
                        if not obj.Disabled then EterniumUI_SafeUserCall(cb, obj.Value) end
                        if obj.Flag and EterniumUI_Window.AutoSave then
                            EterniumUI_Window.ConfigData[id] = { type = "toggle", value = obj.Value }
                            EterniumUI_Window:_ScheduleSave(EterniumUI_Window.CurrentConfig)
                        end
                    end
                end
                EterniumUI_Connect(hitbox, hitbox.Activated, function()
                    if not obj.Disabled then obj:Set(not obj.Value) end
                end)
                EterniumUI_Connect(hitbox, hitbox.InputBegan, function(i)
                    if obj.Disabled then return end
                    if i.UserInputType == Enum.UserInputType.MouseButton2 then
                        EterniumUI_SafeUserCall(rightCb, obj)
                    elseif i.UserInputType == Enum.UserInputType.MouseButton3 then
                        EterniumUI_SafeUserCall(middleCb, obj)
                    end
                end)
                EterniumUI_InstallDisabled(obj, row, o, function(disabled)
                    hitbox.Active = not disabled
                    track.BackgroundTransparency = disabled and 0.45 or 0
                    knob.BackgroundTransparency = disabled and 0.45 or 0
                end)
                renderTween()
                EterniumUI_Window:_RegisterElement(obj)
                obj._row = row
                return obj
            end

            function tab:AddButton(a, b)
                local page = elementParent
                local o = EterniumUI_Normalize(a, b)
                local cb = o.Callback or function() end
                local rightCb = o.RightClick or o.RightCallback or function() end
                local middleCb = o.MiddleClick or o.MiddleCallback or function() end
                local obj = {}
                local row, hitbox = EterniumUI_NewRow(page, EterniumUI_Visual.RowHeight, obj, true)
                local title, description = EterniumUI_RowTitle(row, o.Title or "Button", o.Description, nil, obj)
                local act = Instance.new("TextButton")
                act.AnchorPoint = Vector2.new(1, 0.5)
                act.Position = UDim2.new(1, -14, 0.5, 0)
                act.BackgroundColor3 = EterniumUI_Theme.CardHover
                act.BorderSizePixel = 0
                act.Text = EterniumUI_TranslateText(o.ButtonText or "Run")
                obj._buttonLabel = act
                act.Font = EterniumUI_Brand.FontMedium
                act.TextSize = 12
                act.TextColor3 = EterniumUI_Theme.Text
                act.TextTruncate = Enum.TextTruncate.AtEnd
                act.AutoButtonColor = false
                act.ZIndex = 3
                act.Parent = row
                local updateButtonLayout
                local buttonBinding = EterniumUI_BindText(act, "Text", o.ButtonText or "Run", row, function()
                    if updateButtonLayout then updateButtonLayout(EterniumUI_Window._compact) end
                end)
                local pressScale = Instance.new("UIScale")
                pressScale.Scale = 1
                pressScale.Parent = act
                local pressVersion = 0
                local pressTween
                EterniumUI_AddRadius(act, "Theme")
                local buttonStroke
                local buttonHovered = false
                local buttonColorTween, buttonStrokeTween
                local measuredText, measuredWidth
                local lastAvailable, lastDesired, lastStacked, lastMobile
                updateButtonLayout = function(compact)
                    if canvasManager.suspended or not row.Parent then return end
                    local mobile = EterniumUI_Window._mobile
                    local available = row.AbsoluteSize.X / EterniumUI_Canvas.FrameVisualScale(frame)
                    if available > 0 and act.Text ~= measuredText then
                        measuredText = act.Text
                        local ok, bounds = pcall(function()
                            return TextService:GetTextSize(act.Text, act.TextSize, act.Font, Vector2.new(100000, 1000))
                        end)
                        measuredWidth = ok and bounds and tonumber(bounds.X) or (#act.Text * act.TextSize * 0.55)
                    end
                    local desired = math.max(72, math.ceil(measuredWidth or 0) + 24)
                    local adaptive = compact or mobile or (available > 0 and available < 320)
                    local inline = adaptive and (EterniumUI_Window._layoutAutoScale or 1) < 1 and EterniumUI_InlineRowFits(row, title, description, 0.55) and desired <= available * 0.45 - 14
                    local stacked = adaptive and not inline
                    if available == lastAvailable and desired == lastDesired and stacked == lastStacked and mobile == lastMobile then return end
                    lastAvailable, lastDesired, lastStacked, lastMobile = available, desired, stacked, mobile
                    local height = stacked and ((description and 92 or 76) + (mobile and 8 or 0)) or (mobile and 52 or EterniumUI_Visual.RowHeight)
                    if row.Size.Y.Offset ~= height then row.Size = UDim2.new(1, 0, 0, height) end
                    act.AnchorPoint = stacked and Vector2.new(1, 0) or Vector2.new(1, 0.5)
                    act.Position = stacked and UDim2.new(1, -14, 0, description and 50 or 34) or UDim2.new(1, -14, 0.5, 0)
                    title.Position = UDim2.fromOffset(14, stacked and (description and 9 or 5) or (description and 9 or 0))
                    local controlHeight = mobile and 44 or (stacked and 36 or 30)
                    if available > 0 then
                        local limit = stacked and (available - 28) or (available * 0.45 - 14)
                        local width = math.min(desired, math.max(0, limit))
                        act.Size = UDim2.fromOffset(width, controlHeight)
                        title.Size = stacked and UDim2.new(1, -28, 0, description and 16 or 22) or UDim2.new(1, -(width + 36), description and 0 or 1, description and 16 or 0)
                        if description then description.Size = UDim2.new(1, stacked and -28 or -(width + 36), 0, 14) end
                    else
                        act.Size = stacked and UDim2.new(1, -28, 0, controlHeight) or UDim2.new(0.4, -14, 0, controlHeight)
                        title.Size = stacked and UDim2.new(1, -28, 0, description and 16 or 22) or UDim2.new(0.6, -22, description and 0 or 1, description and 16 or 0)
                        if description then description.Size = UDim2.new(stacked and 1 or 0.6, stacked and -28 or -22, 0, 14) end
                    end
                end
                registerResponsive(data, updateButtonLayout)
                row:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() updateButtonLayout(EterniumUI_Window._compact) end)
                act:GetPropertyChangedSignal("Text"):Connect(function() updateButtonLayout(EterniumUI_Window._compact) end)
                title:GetPropertyChangedSignal("Text"):Connect(function()
                    if EterniumUI_Window._mobile or EterniumUI_Window._compact then updateButtonLayout(EterniumUI_Window._compact) end
                end)
                if description then description:GetPropertyChangedSignal("Text"):Connect(function()
                    if EterniumUI_Window._mobile or EterniumUI_Window._compact then updateButtonLayout(EterniumUI_Window._compact) end
                end) end
                updateButtonLayout(EterniumUI_Window._compact)
                EterniumUI_Paint(function()
                    if buttonColorTween then pcall(function() buttonColorTween:Cancel() end); buttonColorTween = nil end
                    if buttonStrokeTween then pcall(function() buttonStrokeTween:Cancel() end); buttonStrokeTween = nil end
                    act.BackgroundColor3 = buttonHovered and EterniumUI_Theme.TabActive or EterniumUI_Theme.CardHover
                    act.TextColor3 = EterniumUI_Theme.Text
                    buttonStroke.Color = buttonHovered and EterniumUI_Theme.Accent or EterniumUI_Theme.Border
                end, obj)
                buttonStroke = EterniumUI_AddStroke(act, EterniumUI_Theme.Border)
                local function setButtonHover(hovered, immediate)
                    buttonHovered = hovered and not obj.Disabled
                    if buttonColorTween then pcall(function() buttonColorTween:Cancel() end); buttonColorTween = nil end
                    if buttonStrokeTween then pcall(function() buttonStrokeTween:Cancel() end); buttonStrokeTween = nil end
                    local background = buttonHovered and EterniumUI_Theme.TabActive or EterniumUI_Theme.CardHover
                    local border = buttonHovered and EterniumUI_Theme.Accent or EterniumUI_Theme.Border
                    if immediate then
                        act.BackgroundColor3 = background
                        buttonStroke.Color = border
                    else
                        buttonColorTween = EterniumUI_Animate(act, EterniumUI_Ease.Fast, { BackgroundColor3 = background })
                        buttonStrokeTween = EterniumUI_Animate(buttonStroke, EterniumUI_Ease.Fast, { Color = border })
                        buttonColorTween:Play()
                        buttonStrokeTween:Play()
                    end
                end
                act.MouseEnter:Connect(function() setButtonHover(true) end)
                act.MouseLeave:Connect(function() setButtonHover(false) end)
                function obj:Fire()
                    if obj.Disabled then return false, "Control is disabled" end
                    pressVersion = pressVersion + 1
                    local version = pressVersion
                    if pressTween then pcall(function() pressTween:Cancel() end) end
                    pressTween = EterniumUI_Animate(pressScale, EterniumUI_Ease.Fast, { Scale = 0.96 })
                    pressTween:Play()
                    task.delay(0.1, function()
                        if version == pressVersion and act.Parent then
                            if pressTween then pcall(function() pressTween:Cancel() end) end
                            pressTween = EterniumUI_Animate(pressScale, EterniumUI_Ease.Med, { Scale = 1 })
                            pressTween:Play()
                        end
                    end)
                    EterniumUI_SafeUserCall(cb)
                end
                act.Activated:Connect(function() obj:Fire() end)
                act.MouseButton2Click:Connect(function() if not obj.Disabled then EterniumUI_SafeUserCall(rightCb, obj) end end)
                EterniumUI_Connect(act, act.InputBegan, function(i)
                    if not obj.Disabled and i.UserInputType == Enum.UserInputType.MouseButton3 then EterniumUI_SafeUserCall(middleCb, obj) end
                end)
                EterniumUI_Connect(hitbox, hitbox.Activated, function() obj:Fire() end)
                EterniumUI_Connect(hitbox, hitbox.InputBegan, function(i)
                    if obj.Disabled then return end
                    if i.UserInputType == Enum.UserInputType.MouseButton2 then
                        EterniumUI_SafeUserCall(rightCb, obj)
                    elseif i.UserInputType == Enum.UserInputType.MouseButton3 then
                        EterniumUI_SafeUserCall(middleCb, obj)
                    end
                end)
                function obj:SetTitle(t)
                    EterniumUI_SetTextSource(buttonBinding, t or "")
                    updateButtonLayout(EterniumUI_Window._compact)
                end
                EterniumUI_InstallDisabled(obj, row, o, function(disabled)
                    act.Active = not disabled
                    hitbox.Active = not disabled
                    act.TextTransparency = disabled and 0.5 or 0
                    act.BackgroundTransparency = disabled and 0.5 or 0
                    if disabled then
                        pressVersion = pressVersion + 1
                        if pressTween then pcall(function() pressTween:Cancel() end); pressTween = nil end
                        pressScale.Scale = 1
                    end
                    setButtonHover(false, true)
                end)
                obj._row = row
                return obj
            end

            function tab:AddSlider(a, b)
                local page = elementParent
                local o = EterniumUI_Normalize(a, b)
                EterniumUI_ValidateFlag(o.Flag)
                local mn, mx, st = tonumber(o.Min) or 0, tonumber(o.Max) or 100, tonumber(o.Step) or 1
                if mn > mx then mn, mx = mx, mn end
                if st <= 0 then st = 1 end
                local cb = o.Callback or function() end
                local id = o.Flag or o.Id or o.Title or "slider_" .. os.clock()
                local obj = { Value = o.Default or mn, Id = id, Flag = o.Flag, Type = "slider", Default = o.Default or mn }
                local lastCallbackValue = obj.Value
                local row = EterniumUI_NewRow(page, 62, obj)
                local tl = Instance.new("TextLabel")
                tl.Position = UDim2.fromOffset(14, 11)
                tl.Size = UDim2.new(0.6, -22, 0, 16)
                tl.BackgroundTransparency = 1
                tl.Text = EterniumUI_TranslateText(o.Title or "Slider")
                obj._titleLabel = tl
                tl.Font = EterniumUI_Brand.FontMedium; tl.TextSize = EterniumUI_Visual.ControlText; tl.TextColor3 = EterniumUI_Theme.Text
                tl.TextXAlignment = Enum.TextXAlignment.Left; tl.TextTruncate = Enum.TextTruncate.AtEnd
                tl.Parent = row
                EterniumUI_BindText(tl, "Text", o.Title or "Slider", row, function(translated)
                    EterniumUI_SetSearchText(row, translated, EterniumUI_TranslateText(o.Description), o.Title or "Slider", o.Description)
                end)
                EterniumUI_Paint(function() tl.TextColor3 = EterniumUI_Theme.Text end, obj)
                local vl = Instance.new("TextLabel")
                vl.AnchorPoint = Vector2.new(1, 0)
                vl.Position = UDim2.new(1, -14, 0, 9)
                vl.Size = UDim2.new(0.4, -14, 0, 20)
                vl.BackgroundTransparency = 1
                vl.BorderSizePixel = 0
                vl.Font = EterniumUI_Brand.FontMono; vl.TextSize = 12; vl.TextColor3 = EterniumUI_Theme.TextDim
                vl.TextXAlignment = Enum.TextXAlignment.Right
                vl.TextTruncate = Enum.TextTruncate.AtEnd
                vl.Parent = row
                local valueHovered = false
                EterniumUI_Paint(function() vl.TextColor3 = valueHovered and EterniumUI_Theme.Accent or EterniumUI_Theme.TextDim end, obj)
                local track = Instance.new("Frame")
                track.Position = UDim2.fromOffset(14, 39)
                track.Size = UDim2.new(1, -28, 0, 6)
                track.BackgroundColor3 = EterniumUI_Theme.Border
                track.BorderSizePixel = 0
                track.Parent = row
                EterniumUI_AddRadius(track, 3)
                local fill = Instance.new("Frame")
                fill.Size = UDim2.new(0, 0, 1, 0)
                fill.BackgroundColor3 = EterniumUI_Theme.Accent
                fill.BorderSizePixel = 0
                fill.Parent = track
                EterniumUI_AddRadius(fill, 3)
                local knob = Instance.new("Frame")
                knob.AnchorPoint = Vector2.new(0.5, 0.5)
                knob.Size = UDim2.fromOffset(14, 14)
                knob.Position = UDim2.new(0, 0, 0.5, 0)
                knob.BackgroundColor3 = EterniumUI_Theme.Accent
                knob.BorderSizePixel = 0
                knob.Parent = track
                EterniumUI_AddRadius(knob, 7)
                local cap = Instance.new("TextButton")
                cap.Position = UDim2.fromOffset(14, 25)
                cap.Size = UDim2.new(1, -28, 0, 34)
                cap.BackgroundTransparency = 1
                cap.Text = ""
                cap.AutoButtonColor = false
                cap.ZIndex = 2
                cap.Parent = row
                local function fmt(n) return EterniumUI_FormatStep(n, st) end
                local renderedValue
                local function refreshVisual()
                    local r = (mx - mn) == 0 and 0 or (obj.Value - mn) / (mx - mn)
                    fill.Size = UDim2.new(r, 0, 1, 0)
                    knob.Position = UDim2.new(r, 0, 0.5, 0)
                    vl.Text = fmt(obj.Value)
                    renderedValue = obj.Value
                end
                EterniumUI_Paint(function()
                    track.BackgroundColor3 = EterniumUI_Theme.Border
                    fill.BackgroundColor3 = EterniumUI_Theme.Accent
                    knob.BackgroundColor3 = EterniumUI_Theme.Accent
                    refreshVisual()
                end, obj)
                local function applyVisual(raw)
                    local v = EterniumUI_Snap(raw, mn, mx, st)
                    obj.Value = v
                    if renderedValue == v then return end
                    refreshVisual()
                end
                local function applyFinal(silent, forceCallback)
                    if silent then lastCallbackValue = obj.Value; return end
                    if forceCallback or obj.Value ~= lastCallbackValue then
                        lastCallbackValue = obj.Value
                        EterniumUI_SafeUserCall(cb, obj.Value)
                        if obj.Flag and EterniumUI_Window.AutoSave then
                            EterniumUI_Window.ConfigData[id] = { type = "slider", value = obj.Value }
                            EterniumUI_Window:_ScheduleSave(EterniumUI_Window.CurrentConfig)
                        end
                    end
                end
                local function fromPtr(x)
                    local w = track.AbsoluteSize.X
                    if w <= 0 then return obj.Value end
                    return mn + EterniumUI_Clamp((x - track.AbsolutePosition.X) / w, 0, 1) * (mx - mn)
                end
                cap.InputBegan:Connect(function(i)
                    if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
                        applyVisual(fromPtr(i.Position.X))
                        EterniumUI_StartPointer(i, function(event) applyVisual(fromPtr(event.Position.X)) end, function() applyFinal(false) end)
                    end
                end)
                EterniumUI_EnsureSliderDispatcher()
                local function sliderInc()
                    applyVisual(obj.Value + st)
                    applyFinal(false)
                end
                local function sliderDec()
                    applyVisual(obj.Value - st)
                    applyFinal(false)
                end
                local function sliderVisible()
                    if EterniumUI_Window.Minimized or not EterniumUI_Gui.Enabled then return false end
                    local parent = row
                    while parent and parent ~= frame do
                        if parent:IsA("GuiObject") and not parent.Visible then return false end
                        parent = parent.Parent
                    end
                    return parent == frame and frame.Parent ~= nil and frame.Visible
                end
                local sliderSelection = { inc = sliderInc, dec = sliderDec, isVisible = sliderVisible }
                local function selectSlider()
                    EterniumUI_HoveredSlider = sliderSelection
                end
                local function deselectSlider()
                    if EterniumUI_HoveredSlider == sliderSelection then EterniumUI_HoveredSlider = nil end
                end
                row.MouseEnter:Connect(selectSlider)
                row.MouseLeave:Connect(deselectSlider)
                cap.SelectionGained:Connect(selectSlider)
                cap.SelectionLost:Connect(deselectSlider)
                local editBtn = Instance.new("TextButton")
                editBtn.AnchorPoint = Vector2.new(1, 0)
                editBtn.Position = UDim2.new(1, -14, 0, 0)
                editBtn.Size = UDim2.new(0.4, -14, 0, 36)
                editBtn.BackgroundTransparency = 1
                editBtn.Text = ""
                editBtn.AutoButtonColor = false
                editBtn.ZIndex = 3
                editBtn.Parent = row
                editBtn.MouseEnter:Connect(function()
                    valueHovered = true
                    EterniumUI_Animate(vl, EterniumUI_Ease.Fast, { TextColor3 = EterniumUI_Theme.Accent }):Play()
                end)
                editBtn.MouseLeave:Connect(function()
                    valueHovered = false
                    EterniumUI_Animate(vl, EterniumUI_Ease.Fast, { TextColor3 = EterniumUI_Theme.TextDim }):Play()
                end)
                local editingBox
                editBtn.Activated:Connect(function()
                    local box = Instance.new("TextBox")
                    editingBox = box
                    box.AnchorPoint = vl.AnchorPoint
                    box.Position = vl.Position
                    box.Size = vl.Size
                    box.BackgroundColor3 = EterniumUI_Theme.Card
                    box.BorderSizePixel = 0
                    box.Text = fmt(obj.Value)
                    box.Font = EterniumUI_Brand.FontMono
                    box.TextSize = EterniumUI_Visual.DetailText
                    box.TextColor3 = EterniumUI_Theme.Accent
                    box.TextXAlignment = Enum.TextXAlignment.Right
                    box.ZIndex = 4
                    box.Parent = row
                    EterniumUI_AddRadius(box, 4)
                    vl.Visible = false
                    editBtn.Visible = false
                    box:CaptureFocus()
                    box.FocusLost:Connect(function(enter)
                        if enter then
                            local n = tonumber(box.Text)
                            if n then applyVisual(n); applyFinal(false) end
                        end
                        box:Destroy()
                        if editingBox == box then editingBox = nil end
                        vl.Visible = true
                        editBtn.Visible = true
                    end)
                end)
                function obj:Set(n, silent, forceCallback)
                    applyVisual(tonumber(n) or mn)
                    applyFinal(silent, forceCallback == true)
                end
                applyVisual(obj.Value)
                EterniumUI_ResponsiveSlider(data, row, tl, vl, track, cap, editBtn, { fmt(mn), fmt(mx) }, function() return editingBox end)
                obj.Default, lastCallbackValue = obj.Value, obj.Value
                EterniumUI_Window:_RegisterElement(obj)
                obj._row = row
                return obj
            end

            function tab:AddRangeSlider(a, b)
                local page = elementParent
                local o = EterniumUI_Normalize(a, b)
                EterniumUI_ValidateFlag(o.Flag)
                local mn, mx, st = tonumber(o.Min) or 0, tonumber(o.Max) or 100, tonumber(o.Step) or 1
                if mn > mx then mn, mx = mx, mn end
                if st <= 0 then st = 1 end
                local cb = o.Callback or function() end
                local id = o.Flag or o.Id or o.Title or "range_" .. os.clock()
                local obj = {
                    MinValue = (type(o.Default) == "table" and o.Default[1]) or mn,
                    MaxValue = (type(o.Default) == "table" and o.Default[2]) or mx,
                    Id = id, Flag = o.Flag, Type = "range",
                    Default = { (type(o.Default) == "table" and o.Default[1]) or mn, (type(o.Default) == "table" and o.Default[2]) or mx }
                }
                obj.MinValue = EterniumUI_Snap(obj.MinValue, mn, mx, st)
                obj.MaxValue = EterniumUI_Snap(obj.MaxValue, mn, mx, st)
                if obj.MinValue > obj.MaxValue then obj.MinValue, obj.MaxValue = obj.MaxValue, obj.MinValue end
                obj.Default = { obj.MinValue, obj.MaxValue }
                local lastCallbackMin = obj.MinValue
                local lastCallbackMax = obj.MaxValue
                local row = EterniumUI_NewRow(page, 62, obj)
                local tl = Instance.new("TextLabel")
                tl.Position = UDim2.fromOffset(14, 11)
                tl.Size = UDim2.new(0.55, -22, 0, 16)
                tl.BackgroundTransparency = 1
                tl.Text = EterniumUI_TranslateText(o.Title or "Range")
                obj._titleLabel = tl
                tl.Font = EterniumUI_Brand.FontMedium; tl.TextSize = EterniumUI_Visual.ControlText; tl.TextColor3 = EterniumUI_Theme.Text
                tl.TextXAlignment = Enum.TextXAlignment.Left; tl.TextTruncate = Enum.TextTruncate.AtEnd
                tl.Parent = row
                EterniumUI_BindText(tl, "Text", o.Title or "Range", row, function(translated)
                    EterniumUI_SetSearchText(row, translated, EterniumUI_TranslateText(o.Description), o.Title or "Range", o.Description)
                end)
                EterniumUI_Paint(function() tl.TextColor3 = EterniumUI_Theme.Text end, obj)
                local vl = Instance.new("TextLabel")
                vl.AnchorPoint = Vector2.new(1, 0)
                vl.Position = UDim2.new(1, -14, 0, 9)
                vl.Size = UDim2.new(0.45, -14, 0, 20)
                vl.BackgroundTransparency = 1
                vl.BorderSizePixel = 0
                vl.Font = EterniumUI_Brand.FontMono; vl.TextSize = 12; vl.TextColor3 = EterniumUI_Theme.TextDim
                vl.TextXAlignment = Enum.TextXAlignment.Right
                vl.TextTruncate = Enum.TextTruncate.AtEnd
                vl.Parent = row
                EterniumUI_Paint(function() vl.TextColor3 = EterniumUI_Theme.TextDim end, obj)
                local track = Instance.new("Frame")
                track.Position = UDim2.fromOffset(14, 39)
                track.Size = UDim2.new(1, -28, 0, 6)
                track.BackgroundColor3 = EterniumUI_Theme.Border
                track.BorderSizePixel = 0
                track.Parent = row
                EterniumUI_AddRadius(track, 3)
                local fill = Instance.new("Frame")
                fill.BackgroundColor3 = EterniumUI_Theme.Accent
                fill.BorderSizePixel = 0
                fill.Parent = track
                EterniumUI_AddRadius(fill, 3)
                local knobMin = Instance.new("Frame")
                knobMin.AnchorPoint = Vector2.new(0.5, 0.5)
                knobMin.Size = UDim2.fromOffset(14, 14)
                knobMin.BackgroundColor3 = EterniumUI_Theme.Accent
                knobMin.BorderSizePixel = 0
                knobMin.ZIndex = 2
                knobMin.Parent = track
                EterniumUI_AddRadius(knobMin, 7)
                local knobMax = Instance.new("Frame")
                knobMax.AnchorPoint = Vector2.new(0.5, 0.5)
                knobMax.Size = UDim2.fromOffset(14, 14)
                knobMax.BackgroundColor3 = EterniumUI_Theme.Accent
                knobMax.BorderSizePixel = 0
                knobMax.ZIndex = 2
                knobMax.Parent = track
                EterniumUI_AddRadius(knobMax, 7)
                local cap = Instance.new("TextButton")
                cap.Position = UDim2.fromOffset(14, 25)
                cap.Size = UDim2.new(1, -28, 0, 34)
                cap.BackgroundTransparency = 1
                cap.Text = ""
                cap.AutoButtonColor = false
                cap.ZIndex = 3
                cap.Parent = row
                local function fmt(n) return EterniumUI_FormatStep(n, st) end
                local renderedMin, renderedMax
                local function refreshVisual()
                    local rMin = (mx - mn) == 0 and 0 or (obj.MinValue - mn) / (mx - mn)
                    local rMax = (mx - mn) == 0 and 0 or (obj.MaxValue - mn) / (mx - mn)
                    fill.Position = UDim2.new(rMin, 0, 0, 0)
                    fill.Size = UDim2.new(rMax - rMin, 0, 1, 0)
                    knobMin.Position = UDim2.new(rMin, 0, 0.5, 0)
                    knobMax.Position = UDim2.new(rMax, 0, 0.5, 0)
                    vl.Text = fmt(obj.MinValue) .. " - " .. fmt(obj.MaxValue)
                    renderedMin, renderedMax = obj.MinValue, obj.MaxValue
                end
                EterniumUI_Paint(function()
                    track.BackgroundColor3 = EterniumUI_Theme.Border
                    fill.BackgroundColor3 = EterniumUI_Theme.Accent
                    knobMin.BackgroundColor3 = EterniumUI_Theme.Accent
                    knobMax.BackgroundColor3 = EterniumUI_Theme.Accent
                    refreshVisual()
                end, obj)
                local function applyVisualMin(raw)
                    local v = math.min(EterniumUI_Snap(raw, mn, mx, st), obj.MaxValue)
                    obj.MinValue = v
                    if renderedMin == obj.MinValue and renderedMax == obj.MaxValue then return end
                    refreshVisual()
                end
                local function applyVisualMax(raw)
                    local v = math.max(EterniumUI_Snap(raw, mn, mx, st), obj.MinValue)
                    obj.MaxValue = v
                    if renderedMin == obj.MinValue and renderedMax == obj.MaxValue then return end
                    refreshVisual()
                end
                local function applyFinal(silent)
                    if not silent then
                        if obj.MinValue ~= lastCallbackMin or obj.MaxValue ~= lastCallbackMax then
                            lastCallbackMin = obj.MinValue
                            lastCallbackMax = obj.MaxValue
                            EterniumUI_SafeUserCall(cb, { obj.MinValue, obj.MaxValue })
                            if obj.Flag and EterniumUI_Window.AutoSave then
                                EterniumUI_Window.ConfigData[id] = { type = "range", value = { obj.MinValue, obj.MaxValue } }
                                EterniumUI_Window:_ScheduleSave(EterniumUI_Window.CurrentConfig)
                            end
                        end
                    end
                end
                local function fromPtr(x)
                    local w = track.AbsoluteSize.X
                    if w <= 0 then return 0 end
                    return mn + EterniumUI_Clamp((x - track.AbsolutePosition.X) / w, 0, 1) * (mx - mn)
                end
                cap.InputBegan:Connect(function(i)
                    if i.UserInputType ~= Enum.UserInputType.MouseButton1 and i.UserInputType ~= Enum.UserInputType.Touch then return end
                    local value = fromPtr(i.Position.X)
                    local useMin = math.abs(value - obj.MinValue) <= math.abs(value - obj.MaxValue)
                    local apply = useMin and applyVisualMin or applyVisualMax
                    apply(value)
                    EterniumUI_StartPointer(i, function(event) apply(fromPtr(event.Position.X)) end, function() applyFinal(false) end)
                end)
                function obj:Set(values, silent)
                    if type(values) == "table" then
                        local low = EterniumUI_Snap(values[1] or mn, mn, mx, st)
                        local high = EterniumUI_Snap(values[2] or mx, mn, mx, st)
                        obj.MinValue, obj.MaxValue = math.min(low, high), math.max(low, high)
                    end
                    lastCallbackMin, lastCallbackMax = obj.MinValue, obj.MaxValue
                    refreshVisual()
                    if not silent then
                        EterniumUI_SafeUserCall(cb, { obj.MinValue, obj.MaxValue })
                        if obj.Flag and EterniumUI_Window.AutoSave then
                            EterniumUI_Window.ConfigData[id] = { type = "range", value = { obj.MinValue, obj.MaxValue } }
                            EterniumUI_Window:_ScheduleSave(EterniumUI_Window.CurrentConfig)
                        end
                    end
                end
                refreshVisual()
                EterniumUI_ResponsiveSlider(data, row, tl, vl, track, cap, nil, { fmt(mn) .. " - " .. fmt(mx) })
                EterniumUI_Window:_RegisterElement(obj)
                obj._row = row
                return obj
            end

            function tab:AddBanner(o)
                local page = elementParent
                o = o or {}
                local holder = Instance.new("Frame")
                holder.Size = UDim2.new(1, 0, 0, o.Height or 96)
                holder.BackgroundColor3 = EterniumUI_Theme.Card
                holder.BorderSizePixel = 0
                holder.ClipsDescendants = true
                EterniumUI_LayoutChild(page, holder)
                EterniumUI_AddRadius(holder, "Theme")
                EterniumUI_AddStroke(holder, EterniumUI_Theme.Border)
                EterniumUI_RegTrans(holder)
                EterniumUI_Paint(function() holder.BackgroundColor3 = EterniumUI_Theme.Card end)
                if o.Image then
                    local img = Instance.new("ImageLabel")
                    img.Size = UDim2.new(1, 0, 1, 0)
                    img.BackgroundTransparency = 1
                    img.Image = o.Image
                    img.ScaleType = Enum.ScaleType.Crop
                    img.Parent = holder
                    EterniumUI_AddRadius(img, "Theme")
                end
                local titleLbl, subLbl
                if o.Title then
                    titleLbl = Instance.new("TextLabel")
                    titleLbl.Size = UDim2.new(1, -20, 0, 22)
                    titleLbl.Position = UDim2.new(0, 14, 0, 12)
                    titleLbl.BackgroundTransparency = 1
                    titleLbl.Text = EterniumUI_TranslateText(o.Title)
                    titleLbl.Font = EterniumUI_Brand.Font
                    titleLbl.TextSize = 16
                    titleLbl.TextColor3 = o.TextColor or EterniumUI_Theme.Text
                    titleLbl.TextXAlignment = Enum.TextXAlignment.Left
                    titleLbl.Parent = holder
                    EterniumUI_Paint(function() titleLbl.TextColor3 = o.TextColor or EterniumUI_Theme.Text end)
                end
                if o.SubTitle then
                    subLbl = Instance.new("TextLabel")
                    subLbl.Size = UDim2.new(1, -20, 0, 16)
                    subLbl.Position = UDim2.new(0, 14, 0, 36)
                    subLbl.BackgroundTransparency = 1
                    subLbl.Text = EterniumUI_TranslateText(o.SubTitle)
                    subLbl.Font = EterniumUI_Brand.FontBody
                    subLbl.TextSize = 12
                    subLbl.TextColor3 = o.SubColor or EterniumUI_Theme.TextDim
                    subLbl.TextXAlignment = Enum.TextXAlignment.Left
                    subLbl.Parent = holder
                    EterniumUI_Paint(function() subLbl.TextColor3 = o.SubColor or EterniumUI_Theme.TextDim end)
                end
                local titleSource, subSource = o.Title or "", o.SubTitle or ""
                local function updateSearch()
                    EterniumUI_SetSearchText(holder, titleLbl and titleLbl.Text or "", subLbl and subLbl.Text or "", titleSource, subSource)
                end
                local titleBinding = titleLbl and EterniumUI_BindText(titleLbl, "Text", titleSource, holder, updateSearch)
                local subBinding = subLbl and EterniumUI_BindText(subLbl, "Text", subSource, holder, updateSearch)
                if not titleLbl and not subLbl then updateSearch() end
                local obj = {}
                function obj:SetTitle(x)
                    titleSource = x or ""
                    if titleBinding then EterniumUI_SetTextSource(titleBinding, titleSource) else updateSearch() end
                end
                function obj:SetSubtitle(x)
                    subSource = x or ""
                    if subBinding then EterniumUI_SetTextSource(subBinding, subSource) else updateSearch() end
                end
                obj._holder = holder
                return obj
            end

            function tab:AddDropdown(a, b)
                local page = elementParent
                local o = EterniumUI_Normalize(a, b)
                EterniumUI_ValidateFlag(o.Flag)
                local values = o.Values or o.Options or {}
                local cb = o.Callback or function() end
                local multi = o.Multi == true
                local function displayValue(value)
                    local text = tostring(value)
                    return o.TranslateValues == false and text or EterniumUI_TranslateText(text)
                end
                local id = o.Flag or o.Id or o.Title or "dropdown_" .. os.clock()
                local defaultVal
                if multi then
                    if type(o.Default) == "table" then
                        defaultVal = EterniumUI_Copy(o.Default)
                    elseif o.Default ~= nil then
                        defaultVal = { o.Default }
                    else
                        defaultVal = {}
                    end
                else
                    defaultVal = o.Default
                end
                local obj = {
                    Value = multi and EterniumUI_Copy(defaultVal) or defaultVal,
                    Id = id, Flag = o.Flag,
                    Type = multi and "multi" or "dropdown",
                    Default = multi and EterniumUI_Copy(defaultVal) or defaultVal
                }
                local row = EterniumUI_NewRow(page, EterniumUI_Visual.RowHeight, obj)
                local titleLabel, descriptionLabel = EterniumUI_RowTitle(row, o.Title or "Dropdown", o.Description, 200, obj)
                local trigger = Instance.new("TextButton")
                trigger.Size = UDim2.fromOffset(170, 28)
                trigger.Position = UDim2.new(1, -184, 0.5, -14)
                trigger.BackgroundColor3 = EterniumUI_Theme.Background
                trigger.BorderSizePixel = 0
                trigger.Text = ""
                trigger.AutoButtonColor = false
                trigger.Parent = row
                EterniumUI_ResponsiveRow(data, row, titleLabel, descriptionLabel, trigger)
                local tst = EterniumUI_AddStroke(trigger, EterniumUI_Theme.Border)
                EterniumUI_AddRadius(trigger, "Theme")
                EterniumUI_RegTrans(trigger)
                local trigText = Instance.new("TextLabel")
                trigText.Size = UDim2.new(1, -34, 1, 0)
                trigText.Position = UDim2.fromOffset(12, 0)
                trigText.BackgroundTransparency = 1
                trigText.Font = EterniumUI_Brand.FontBody
                trigText.TextSize = 12
                trigText.TextColor3 = EterniumUI_Theme.Text
                trigText.TextXAlignment = Enum.TextXAlignment.Left
                trigText.TextTruncate = Enum.TextTruncate.AtEnd
                trigText.Parent = trigger
                local function updateTrigger()
                    if multi then
                        local labels = {}
                        for _, value in ipairs(obj.Value) do table.insert(labels, displayValue(value)) end
                        trigText.Text = #labels > 0 and table.concat(labels, ", ") or EterniumUI_Locale.None
                    else
                        trigText.Text = obj.Value == nil and EterniumUI_Locale.None or displayValue(obj.Value)
                    end
                end
                EterniumUI_BindLocaleRefresh(row, updateTrigger)
                local sign = EterniumUI_CreateIcon(trigger, "chevron-down", 14)
                if sign then
                    sign.AnchorPoint = Vector2.new(1, 0.5)
                    sign.Position = UDim2.new(1, -8, 0.5, 0)
                    sign.ImageColor3 = EterniumUI_Theme.TextDim
                end
                EterniumUI_Paint(function()
                    trigger.BackgroundColor3 = EterniumUI_Theme.Background
                    trigText.TextColor3 = EterniumUI_Theme.Text
                    if (multi and #obj.Value == 0) or (not multi and obj.Value == nil) then trigText.Text = EterniumUI_Locale.None end
                    if sign and sign:IsA("ImageLabel") then sign.ImageColor3 = EterniumUI_Theme.TextDim end
                end, obj)
                trigger.MouseEnter:Connect(function() EterniumUI_Animate(tst, EterniumUI_Ease.Fast, { Color = EterniumUI_Theme.BorderHover }):Play() end)
                trigger.MouseLeave:Connect(function() EterniumUI_Animate(tst, EterniumUI_Ease.Fast, { Color = EterniumUI_Theme.Border }):Play() end)
                local entry = {
                    trigger = trigger,
                    sign = sign,
                    windowFrame = frame,
                    width = 184,
                    searchable = o.Searchable and true or false,
                    multi = multi,
                    optionHeight = tonumber(o.OptionHeight),
                    optionImageSize = tonumber(o.OptionImageSize),
                    getImage = type(o.OptionImage) == "function" and o.OptionImage or nil,
                    loadImage = type(o.LoadOptionImage) == "function" and o.LoadOptionImage or nil,
                    getValues = function() return values end,
                    getValue = function() return obj.Value end,
                    getDisplay = type(o.DisplayValue) == "function" and o.DisplayValue or displayValue,
                    pick = function(v)
                        if multi then
                            local found = false
                            for i, item in ipairs(obj.Value) do
                                if item == v then table.remove(obj.Value, i); found = true; break end
                            end
                            if not found then table.insert(obj.Value, v) end
                            updateTrigger()
                            EterniumUI_SafeUserCall(cb, EterniumUI_Copy(obj.Value))
                            if obj.Flag and EterniumUI_Window.AutoSave then
                                EterniumUI_Window.ConfigData[id] = { type = "multi", value = EterniumUI_Copy(obj.Value) }
                                EterniumUI_Window:_ScheduleSave(EterniumUI_Window.CurrentConfig)
                            end
                        else
                            obj:Set(v, false)
                        end
                    end,
                }
                function obj:Set(v, silent)
                    if multi then
                        obj.Value = type(v) == "table" and EterniumUI_Copy(v) or {}
                    else
                        obj.Value = v
                    end
                    updateTrigger()
                    if EterniumUI_DropdownCurrent == entry and entry.refreshTheme then entry.refreshTheme() end
                    if not silent then
                        EterniumUI_SafeUserCall(cb, multi and EterniumUI_Copy(obj.Value) or obj.Value)
                        if obj.Flag and EterniumUI_Window.AutoSave then
                            EterniumUI_Window.ConfigData[id] = { type = multi and "multi" or "dropdown", value = multi and EterniumUI_Copy(obj.Value) or obj.Value }
                            EterniumUI_Window:_ScheduleSave(EterniumUI_Window.CurrentConfig)
                        end
                    end
                end
                function obj:SetValues(newValues)
                    values = type(newValues) == "table" and newValues or {}
                    if EterniumUI_DropdownCurrent == entry then EterniumUI_CloseDropdown() end
                end
                obj.getValues = function() return values end
                trigger.Activated:Connect(function() EterniumUI_OpenDropdown(entry) end)
                EterniumUI_Window:_RegisterElement(obj)
                obj._row = row
                return obj
            end

            function tab:AddInput(a, b)
                local page = elementParent
                local o = EterniumUI_Normalize(a, b)
                EterniumUI_ValidateFlag(o.Flag)
                local cb = o.Callback or function() end
                local id = o.Flag or o.Id or o.Title or "input_" .. os.clock()
                local obj = { Value = o.Default or "", Id = id, Flag = o.Flag, Type = "input", Default = o.Default or "" }
                local row = EterniumUI_NewRow(page, EterniumUI_Visual.RowHeight, obj)
                local titleLabel, descriptionLabel = EterniumUI_RowTitle(row, o.Title or "Input", o.Description, 200, obj)
                local box = Instance.new("TextBox")
                box.Size = UDim2.fromOffset(170, 28)
                box.Position = UDim2.new(1, -184, 0.5, -14)
                box.BackgroundColor3 = EterniumUI_Theme.Background
                box.BorderSizePixel = 0
                box.Text = obj.Value
                box.Font = EterniumUI_Brand.FontMono
                box.TextSize = 12
                box.TextColor3 = EterniumUI_Theme.Text
                box.PlaceholderText = EterniumUI_TranslateText(o.Placeholder or "...")
                box.PlaceholderColor3 = EterniumUI_Theme.TextDim
                box.TextXAlignment = Enum.TextXAlignment.Left
                box.ClearTextOnFocus = false
                box.Parent = row
                EterniumUI_BindText(box, "PlaceholderText", o.Placeholder or "...", row)
                EterniumUI_ResponsiveRow(data, row, titleLabel, descriptionLabel, box)
                local bst = EterniumUI_AddStroke(box, EterniumUI_Theme.Border)
                EterniumUI_AddRadius(box, "Theme")
                EterniumUI_RegTrans(box)
                EterniumUI_Paint(function()
                    box.BackgroundColor3 = EterniumUI_Theme.Background
                    box.TextColor3 = EterniumUI_Theme.Text
                    box.PlaceholderColor3 = EterniumUI_Theme.TextDim
                    if UserInputService:GetFocusedTextBox() == box then bst.Color = EterniumUI_Theme.Accent end
                end, obj)
                local bpad = Instance.new("UIPadding")
                bpad.PaddingLeft = UDim.new(0, 10); bpad.PaddingRight = UDim.new(0, 10); bpad.Parent = box
                EterniumUI_Connect(box, box.Focused, function() bst.Color = EterniumUI_Theme.Accent end)
                EterniumUI_Connect(box, box.FocusLost, function()
                    bst.Color = EterniumUI_Theme.Border
                    obj:Set(box.Text, false)
                end)
                function obj:Set(t, silent)
                    obj.Value = t or ""
                    box.Text = obj.Value
                    if not silent then
                        EterniumUI_SafeUserCall(cb, obj.Value)
                        if obj.Flag and EterniumUI_Window.AutoSave then
                            EterniumUI_Window.ConfigData[id] = { type = "input", value = t }
                            EterniumUI_Window:_ScheduleSave(EterniumUI_Window.CurrentConfig)
                        end
                    end
                end
                obj._box = box
                EterniumUI_Window:_RegisterElement(obj)
                obj._row = row
                return obj
            end

            function tab:AddTextArea(a, b)
                local page = elementParent
                local o = EterniumUI_Normalize(a, b)
                EterniumUI_ValidateFlag(o.Flag)
                local cb = o.Callback or function() end
                local id = o.Flag or o.Id or o.Title or "textarea_" .. os.clock()
                local obj = { Value = o.Default or "", Id = id, Flag = o.Flag, Type = "textarea", Default = o.Default or "" }
                local row = Instance.new("Frame")
                row.Size = UDim2.new(1, 0, 0, 116)
                row.BackgroundTransparency = 1
                row.BorderSizePixel = 0
                EterniumUI_LayoutChild(page, row)
                local tl = Instance.new("TextLabel")
                tl.Position = UDim2.fromOffset(14, 11)
                tl.Size = UDim2.new(1, -24, 0, 16)
                tl.BackgroundTransparency = 1
                tl.Text = EterniumUI_TranslateText(o.Title or "Text Area")
                obj._titleLabel = tl
                tl.Font = EterniumUI_Brand.FontMedium; tl.TextSize = EterniumUI_Visual.ControlText; tl.TextColor3 = EterniumUI_Theme.Text
                tl.TextXAlignment = Enum.TextXAlignment.Left
                tl.Parent = row
                EterniumUI_BindText(tl, "Text", o.Title or "Text Area", row, function(translated)
                    EterniumUI_SetSearchText(row, translated, EterniumUI_TranslateText(o.Description), o.Title or "Text Area", o.Description)
                end)
                EterniumUI_Paint(function() tl.TextColor3 = EterniumUI_Theme.Text end, obj)
                local box = Instance.new("TextBox")
                box.Size = UDim2.new(1, -28, 0, 76)
                box.Position = UDim2.fromOffset(14, 34)
                box.BackgroundColor3 = EterniumUI_Theme.Background
                box.BorderSizePixel = 0
                box.Text = obj.Value
                box.Font = EterniumUI_Brand.FontMono; box.TextSize = 12; box.TextColor3 = EterniumUI_Theme.Text
                box.PlaceholderText = EterniumUI_TranslateText(o.Placeholder or "...")
                box.PlaceholderColor3 = EterniumUI_Theme.TextDim
                box.TextXAlignment = Enum.TextXAlignment.Left
                box.TextYAlignment = Enum.TextYAlignment.Top
                box.TextWrapped = true
                box.ClearTextOnFocus = false
                box.MultiLine = true
                box.Parent = row
                EterniumUI_BindText(box, "PlaceholderText", o.Placeholder or "...", row)
                local bst = EterniumUI_AddStroke(box, EterniumUI_Theme.Border)
                EterniumUI_AddRadius(box, "Theme")
                EterniumUI_RegTrans(box)
                EterniumUI_Paint(function()
                    box.BackgroundColor3 = EterniumUI_Theme.Background
                    box.TextColor3 = EterniumUI_Theme.Text
                    box.PlaceholderColor3 = EterniumUI_Theme.TextDim
                    if UserInputService:GetFocusedTextBox() == box then bst.Color = EterniumUI_Theme.Accent end
                end, obj)
                local bpad = Instance.new("UIPadding")
                bpad.PaddingLeft = UDim.new(0, 10); bpad.PaddingRight = UDim.new(0, 10)
                bpad.PaddingTop = UDim.new(0, 8); bpad.PaddingBottom = UDim.new(0, 8); bpad.Parent = box
                EterniumUI_Connect(box, box.Focused, function() bst.Color = EterniumUI_Theme.Accent end)
                EterniumUI_Connect(box, box.FocusLost, function()
                    bst.Color = EterniumUI_Theme.Border
                    obj:Set(box.Text, false)
                end)
                function obj:Set(t, silent)
                    obj.Value = t or ""
                    box.Text = obj.Value
                    if not silent then
                        EterniumUI_SafeUserCall(cb, obj.Value)
                        if obj.Flag and EterniumUI_Window.AutoSave then
                            EterniumUI_Window.ConfigData[id] = { type = "textarea", value = t }
                            EterniumUI_Window:_ScheduleSave(EterniumUI_Window.CurrentConfig)
                        end
                    end
                end
                obj._box = box
                EterniumUI_Window:_RegisterElement(obj)
                obj._row = row
                return obj
            end

            function tab:AddProgressBar(a, b)
                local page = elementParent
                local o = EterniumUI_Normalize(a, b)
                local obj = { Value = o.Default or 0 }
                local row = EterniumUI_NewRow(page, 50, obj)
                local tl = Instance.new("TextLabel")
                tl.Position = UDim2.fromOffset(14, 11)
                tl.Size = UDim2.new(0.7, -22, 0, 16)
                tl.BackgroundTransparency = 1
                tl.Text = EterniumUI_TranslateText(o.Title or "Progress")
                obj._titleLabel = tl
                tl.Font = EterniumUI_Brand.FontMedium; tl.TextSize = EterniumUI_Visual.ControlText; tl.TextColor3 = EterniumUI_Theme.Text
                tl.TextXAlignment = Enum.TextXAlignment.Left
                tl.TextTruncate = Enum.TextTruncate.AtEnd
                tl.Parent = row
                EterniumUI_BindText(tl, "Text", o.Title or "Progress", row, function(translated)
                    EterniumUI_SetSearchText(row, translated, EterniumUI_TranslateText(o.Description), o.Title or "Progress", o.Description)
                end)
                EterniumUI_Paint(function() tl.TextColor3 = EterniumUI_Theme.Text end, obj)
                local vl = Instance.new("TextLabel")
                vl.AnchorPoint = Vector2.new(1, 0)
                vl.Position = UDim2.new(1, -14, 0, 11)
                vl.Size = UDim2.new(0.3, -14, 0, 16)
                vl.BackgroundTransparency = 1
                vl.Font = EterniumUI_Brand.FontMono; vl.TextSize = 12; vl.TextColor3 = EterniumUI_Theme.Accent
                vl.TextXAlignment = Enum.TextXAlignment.Right
                vl.TextTruncate = Enum.TextTruncate.AtEnd
                vl.Text = tostring(obj.Value) .. "%"
                vl.Parent = row
                EterniumUI_Paint(function() vl.TextColor3 = EterniumUI_Theme.Accent end, obj)
                local track = Instance.new("Frame")
                track.Position = UDim2.fromOffset(14, 34)
                track.Size = UDim2.new(1, -28, 0, 4)
                track.BackgroundColor3 = EterniumUI_Theme.Border
                track.BorderSizePixel = 0
                track.Parent = row
                EterniumUI_AddRadius(track, 2)
                local fill = Instance.new("Frame")
                fill.Size = UDim2.new(obj.Value / 100, 0, 1, 0)
                fill.BackgroundColor3 = EterniumUI_Theme.Accent
                fill.BorderSizePixel = 0
                fill.Parent = track
                EterniumUI_AddRadius(fill, 2)
                EterniumUI_Paint(function()
                    track.BackgroundColor3 = EterniumUI_Theme.Border
                    fill.BackgroundColor3 = EterniumUI_Theme.Accent
                end, obj)
                function obj:Set(val)
                    obj.Value = EterniumUI_Clamp(val, 0, 100)
                    EterniumUI_Animate(fill, TweenInfo.new(0.2, Enum.EasingStyle.Quint), { Size = UDim2.new(obj.Value / 100, 0, 1, 0) }):Play()
                    vl.Text = tostring(obj.Value) .. "%"
                end
                obj._row = row
                return obj
            end

            function tab:AddColorPicker(a, b)
                local page = elementParent
                local o = EterniumUI_Normalize(a, b)
                EterniumUI_ValidateFlag(o.Flag)
                local cb = o.Callback or function() end
                local id = o.Flag or o.Id or o.Title or "color_" .. os.clock()
                local def = o.Default or Color3.fromRGB(255, 255, 255)
                local obj = { Value = def, Id = id, Flag = o.Flag, Type = "color", Default = def }

                local h, s, v = def:ToHSV()

                local ROW_H = EterniumUI_Visual.RowHeight
                local BODY_H = 184

                local row = EterniumUI_NewRow(page, ROW_H, obj)

                local header = Instance.new("TextButton")
                header.Text = ""
                header.AutoButtonColor = false
                header.Name = "Header"
                header.Size = UDim2.new(1, 0, 0, ROW_H)
                header.Position = UDim2.fromOffset(0, 0)
                header.BackgroundTransparency = 1
                header.Parent = row

                local lbl = Instance.new("TextLabel")
                lbl.Position = UDim2.fromOffset(14, 0)
                lbl.Size = UDim2.new(1, -80, 1, 0)
                lbl.BackgroundTransparency = 1
                lbl.Text = EterniumUI_TranslateText(o.Title or "Color")
                obj._titleLabel = lbl
                lbl.Font = EterniumUI_Brand.FontMedium
                lbl.TextSize = EterniumUI_Visual.ControlText
                lbl.TextColor3 = EterniumUI_Theme.Text
                lbl.TextXAlignment = Enum.TextXAlignment.Left
                lbl.Parent = header
                EterniumUI_BindText(lbl, "Text", o.Title or "Color", row, function(translated)
                    EterniumUI_SetSearchText(row, translated, EterniumUI_TranslateText(o.Description), o.Title or "Color", o.Description)
                end)
                EterniumUI_Paint(function() lbl.TextColor3 = EterniumUI_Theme.Text end, obj)

                local swatch = Instance.new("Frame")
                swatch.AnchorPoint = Vector2.new(1, 0.5)
                swatch.Size = UDim2.fromOffset(28, 28)
                swatch.Position = UDim2.new(1, -52, 0.5, 0)
                swatch.BackgroundColor3 = def
                swatch.BorderSizePixel = 0
                swatch.Parent = header
                EterniumUI_AddStroke(swatch, EterniumUI_Theme.Border)
                EterniumUI_AddRadius(swatch, "Theme")

                local chev = EterniumUI_CreateIcon(header, "chevron-down", 14)
                if chev then
                    chev.AnchorPoint = Vector2.new(1, 0.5)
                    chev.Position = UDim2.new(1, -14, 0.5, 0)
                    chev.ImageColor3 = EterniumUI_Theme.TextDim
                end
                EterniumUI_Paint(function()
                    if chev and chev:IsA("ImageLabel") then chev.ImageColor3 = EterniumUI_Theme.TextDim end
                end, obj)

                local panel = Instance.new("Frame")
                panel.Position = UDim2.fromOffset(1, ROW_H)
                panel.Size = UDim2.new(1, -2, 0, 0)
                panel.BackgroundColor3 = EterniumUI_Theme.Background
                panel.BorderSizePixel = 0
                panel.ClipsDescendants = true
                panel.Parent = row
                EterniumUI_RegTrans(panel)
                EterniumUI_Paint(function() panel.BackgroundColor3 = EterniumUI_Theme.Background end, obj)

                local canvasBg = Instance.new("Frame")
                canvasBg.Position = UDim2.fromOffset(12, 12)
                canvasBg.Size = UDim2.new(1, -60, 0, 120)
                canvasBg.BackgroundColor3 = Color3.fromHSV(h, 1, 1)
                canvasBg.BorderSizePixel = 0
                canvasBg.Parent = panel
                EterniumUI_AddRadius(canvasBg, 6)
                EterniumUI_AddStroke(canvasBg, EterniumUI_Theme.Border, 1)
                EterniumUI_Paint(function()
                    canvasBg.BackgroundColor3 = Color3.fromHSV(h, 1, 1)
                end, obj)

                local whiteGrad = Instance.new("Frame")
                whiteGrad.Size = UDim2.new(1, 0, 1, 0)
                whiteGrad.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                whiteGrad.BorderSizePixel = 0
                whiteGrad.Parent = canvasBg
                EterniumUI_AddRadius(whiteGrad, 6)
                local wg = Instance.new("UIGradient")
                wg.Color = ColorSequence.new(Color3.new(1, 1, 1))
                wg.Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 0),
                    NumberSequenceKeypoint.new(1, 1),
                })
                wg.Parent = whiteGrad

                local blackGrad = Instance.new("Frame")
                blackGrad.Size = UDim2.new(1, 0, 1, 0)
                blackGrad.BackgroundColor3 = Color3.new(0, 0, 0)
                blackGrad.BorderSizePixel = 0
                blackGrad.Parent = canvasBg
                EterniumUI_AddRadius(blackGrad, 6)
                local bg2 = Instance.new("UIGradient")
                bg2.Rotation = 90
                bg2.Color = ColorSequence.new(Color3.new(0, 0, 0))
                bg2.Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 1),
                    NumberSequenceKeypoint.new(1, 0),
                })
                bg2.Parent = blackGrad

                local svCursor = Instance.new("Frame")
                svCursor.AnchorPoint = Vector2.new(0.5, 0.5)
                svCursor.Position = UDim2.new(s, 0, 1 - v, 0)
                svCursor.Size = UDim2.fromOffset(12, 12)
                svCursor.BackgroundColor3 = Color3.new(1, 1, 1)
                svCursor.BorderSizePixel = 0
                svCursor.ZIndex = 5
                svCursor.Parent = canvasBg
                EterniumUI_AddRadius(svCursor, 6)
                EterniumUI_AddStroke(svCursor, Color3.new(0, 0, 0), 2)

                local hueBar = Instance.new("Frame")
                hueBar.Position = UDim2.new(1, -40, 0, 12)
                hueBar.Size = UDim2.fromOffset(20, 120)
                hueBar.BackgroundColor3 = Color3.new(1, 1, 1)
                hueBar.BorderSizePixel = 0
                hueBar.Parent = panel
                EterniumUI_AddRadius(hueBar, 6)
                EterniumUI_AddStroke(hueBar, EterniumUI_Theme.Border, 1)

                local hueGrad = Instance.new("UIGradient")
                hueGrad.Rotation = 90
                hueGrad.Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255, 0, 0)),
                    ColorSequenceKeypoint.new(0.17, Color3.fromRGB(255, 255, 0)),
                    ColorSequenceKeypoint.new(0.33, Color3.fromRGB(0, 255, 0)),
                    ColorSequenceKeypoint.new(0.50, Color3.fromRGB(0, 255, 255)),
                    ColorSequenceKeypoint.new(0.67, Color3.fromRGB(0, 0, 255)),
                    ColorSequenceKeypoint.new(0.83, Color3.fromRGB(255, 0, 255)),
                    ColorSequenceKeypoint.new(1.00, Color3.fromRGB(255, 0, 0)),
                })
                hueGrad.Parent = hueBar

                local hueCursor = Instance.new("Frame")
                hueCursor.AnchorPoint = Vector2.new(0.5, 0.5)
                hueCursor.Position = UDim2.new(0.5, 0, h, 0)
                hueCursor.Size = UDim2.new(1, 4, 0, 4)
                hueCursor.BackgroundColor3 = Color3.new(1, 1, 1)
                hueCursor.BorderSizePixel = 0
                hueCursor.ZIndex = 5
                hueCursor.Parent = hueBar
                EterniumUI_AddRadius(hueCursor, 2)
                EterniumUI_AddStroke(hueCursor, Color3.new(0, 0, 0), 2)

                local bottomRow = Instance.new("Frame")
                bottomRow.Position = UDim2.fromOffset(12, 144)
                bottomRow.Size = UDim2.new(1, -24, 0, 28)
                bottomRow.BackgroundTransparency = 1
                bottomRow.Parent = panel

                local preview = Instance.new("Frame")
                preview.Size = UDim2.new(0, 28, 1, 0)
                preview.BackgroundColor3 = def
                preview.BorderSizePixel = 0
                preview.Parent = bottomRow
                EterniumUI_AddRadius(preview, 6)
                EterniumUI_AddStroke(preview, EterniumUI_Theme.Border, 1)

                local hexBox = Instance.new("TextBox")
                hexBox.Position = UDim2.fromOffset(36, 0)
                hexBox.Size = UDim2.new(1, -36, 1, 0)
                hexBox.BackgroundColor3 = EterniumUI_Theme.Card
                hexBox.BorderSizePixel = 0
                hexBox.Text = string.format("#%02X%02X%02X",
                    math.floor(def.R * 255 + 0.5),
                    math.floor(def.G * 255 + 0.5),
                    math.floor(def.B * 255 + 0.5))
                hexBox.Font = EterniumUI_Brand.FontMono
                hexBox.TextSize = 13
                hexBox.TextColor3 = EterniumUI_Theme.Text
                hexBox.TextXAlignment = Enum.TextXAlignment.Center
                hexBox.ClearTextOnFocus = false
                hexBox.Parent = bottomRow
                EterniumUI_AddRadius(hexBox, 6)
                EterniumUI_AddStroke(hexBox, EterniumUI_Theme.Border, 1)
                EterniumUI_Paint(function()
                    hexBox.BackgroundColor3 = EterniumUI_Theme.Card
                    hexBox.TextColor3 = EterniumUI_Theme.Text
                end, obj)

                local updateScheduled = false
                local colorGeneration = 0
                local function refreshUI()
                    local col = Color3.fromHSV(h, s, v)
                    obj.Value = col
                    swatch.BackgroundColor3 = col
                    preview.BackgroundColor3 = col
                    canvasBg.BackgroundColor3 = Color3.fromHSV(h, 1, 1)
                    svCursor.Position = UDim2.new(s, 0, 1 - v, 0)
                    hueCursor.Position = UDim2.new(0.5, 0, h, 0)
                    if not hexBox:IsFocused() then
                        hexBox.Text = string.format("#%02X%02X%02X",
                            math.floor(col.R * 255 + 0.5),
                            math.floor(col.G * 255 + 0.5),
                            math.floor(col.B * 255 + 0.5))
                    end
                end

                local function fire()
                    if updateScheduled then return end
                    updateScheduled = true
                    local generation = colorGeneration
                    local function flush(detachedCallback)
                        if not updateScheduled or generation ~= colorGeneration then return end
                        updateScheduled = false
                        if EterniumUI_Window._pendingColorUpdates[obj] == flush then EterniumUI_Window._pendingColorUpdates[obj] = nil end
                        if EterniumUI_Destroyed or not row.Parent then return end
                        local col, saveName, revision = obj.Value, nil, EterniumUI_Window._configRevision
                        local function scheduleColorSave()
                            if not obj.Flag or not EterniumUI_Window.AutoSave then return false end
                            local current = obj.Value
                            EterniumUI_Window.ConfigData[id] = {
                                type = "color",
                                value = {
                                    math.floor(current.R * 255 + 0.5),
                                    math.floor(current.G * 255 + 0.5),
                                    math.floor(current.B * 255 + 0.5),
                                }
                            }
                            return EterniumUI_Window:_ScheduleSave(EterniumUI_Window.CurrentConfig)
                        end
                        local originalName = EterniumUI_Window.CurrentConfig
                        if scheduleColorSave() then saveName = originalName end
                        local function notifyColor()
                            EterniumUI_SafeUserCall(cb, col)

                            if saveName and not EterniumUI_Destroyed and row.Parent and EterniumUI_Window.CurrentConfig == saveName and EterniumUI_Window._configRevision == revision then
                                scheduleColorSave()
                            end
                        end

                        if detachedCallback then task.spawn(notifyColor) else notifyColor() end
                    end
                    EterniumUI_Window._pendingColorUpdates[obj] = flush
                    task.delay(0.06, flush)
                end

                local function svFromPtr(x, y)
                    local ap = canvasBg.AbsolutePosition
                    local sz = canvasBg.AbsoluteSize
                    s = math.clamp((x - ap.X) / sz.X, 0, 1)
                    v = 1 - math.clamp((y - ap.Y) / sz.Y, 0, 1)
                    refreshUI()
                    fire()
                end

                local function hueFromPtr(y)
                    local ap = hueBar.AbsolutePosition
                    local sz = hueBar.AbsoluteSize
                    h = math.clamp((y - ap.Y) / sz.Y, 0, 1)
                    refreshUI()
                    fire()
                end

                local svCap = Instance.new("TextButton")
                svCap.BackgroundTransparency = 1
                svCap.Size = UDim2.new(1, 0, 1, 0)
                svCap.Text = ""
                svCap.AutoButtonColor = false
                svCap.ZIndex = 4
                svCap.Parent = canvasBg

                svCap.InputBegan:Connect(function(i)
                    if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
                        svFromPtr(i.Position.X, i.Position.Y)
                        EterniumUI_StartPointer(i, function(event) svFromPtr(event.Position.X, event.Position.Y) end)
                    end
                end)

                local hueCap = Instance.new("TextButton")
                hueCap.BackgroundTransparency = 1
                hueCap.Size = UDim2.new(1, 0, 1, 0)
                hueCap.Text = ""
                hueCap.AutoButtonColor = false
                hueCap.ZIndex = 4
                hueCap.Parent = hueBar

                hueCap.InputBegan:Connect(function(i)
                    if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
                        hueFromPtr(i.Position.Y)
                        EterniumUI_StartPointer(i, function(event) hueFromPtr(event.Position.Y) end)
                    end
                end)

                hexBox.FocusLost:Connect(function(enter)
                    if not enter then refreshUI(); return end
                    local hex = hexBox.Text:match("^#?(%x%x%x%x%x%x)$")
                    if hex then
                        local r = tonumber(hex:sub(1, 2), 16)
                        local g = tonumber(hex:sub(3, 4), 16)
                        local bl = tonumber(hex:sub(5, 6), 16)
                        local col = Color3.fromRGB(r, g, bl)
                        h, s, v = col:ToHSV()
                        refreshUI()
                        fire()
                    else
                        refreshUI()
                    end
                end)

                local function setOpen(state)
                    if state then
                        EterniumUI_Animate(row, EterniumUI_Ease.Med, {
                            Size = UDim2.new(1, 0, 0, ROW_H + BODY_H)
                        }):Play()
                        EterniumUI_Animate(panel, EterniumUI_Ease.Med, {
                            Size = UDim2.new(1, -2, 0, BODY_H)
                        }):Play()
                        if chev then
                            EterniumUI_Animate(chev, EterniumUI_Ease.Med, { Rotation = 180 }):Play()
                        end
                    else
                        EterniumUI_Animate(row, EterniumUI_Ease.Med, {
                            Size = UDim2.new(1, 0, 0, ROW_H)
                        }):Play()
                        EterniumUI_Animate(panel, EterniumUI_Ease.Med, {
                            Size = UDim2.new(1, -2, 0, 0)
                        }):Play()
                        if chev then
                            EterniumUI_Animate(chev, EterniumUI_Ease.Med, { Rotation = 0 }):Play()
                        end
                    end
                end

                header.Activated:Connect(function()
                    setOpen(row.Size.Y.Offset <= ROW_H)
                end)

                refreshUI()

                function obj:Set(color, silent)
                    colorGeneration = colorGeneration + 1
                    updateScheduled = false
                    EterniumUI_Window._pendingColorUpdates[obj] = nil
                    color = color or Color3.new(1, 1, 1)
                    h, s, v = color:ToHSV()
                    refreshUI()
                    if not silent then
                        if EterniumUI_Window._applying then EterniumUI_SafeUserCall(cb, obj.Value) else fire() end
                    end
                end
                function obj:Get()
                    return obj.Value
                end

                EterniumUI_Window:_RegisterElement(obj)
                obj._row = row
                return obj
            end

            function tab:AddKeybind(a, b)
                local page = elementParent
                local o = EterniumUI_Normalize(a, b)
                EterniumUI_ValidateFlag(o.Flag)
                local onTriggered = o.OnTriggered or o.Callback or function() end
                local onChanged = o.OnChanged or function() end
                local id = o.Flag or o.Id or o.Title or "keybind_" .. os.clock()
                local defaultKey = o.Default or Enum.KeyCode.RightShift
                local defaultMods = type(o.DefaultMods) == "string" and o.DefaultMods or ""
                local obj = { Value = defaultKey, Id = id, Flag = o.Flag, Type = "keybind", Default = defaultKey, DefaultMods = defaultMods, Mods = defaultMods }
                local listening = false
                local pendingKey, pendingMods = nil, nil
                local row = EterniumUI_NewRow(page, EterniumUI_Visual.RowHeight, obj)
                local titleLabel, descriptionLabel = EterniumUI_RowTitle(row, o.Title or "Keybind", o.Description, 130, obj)
                local kl = Instance.new("TextButton")
                kl.Position = UDim2.new(1, -110, 0.5, -13)
                kl.Size = UDim2.fromOffset(96, 26)
                kl.BackgroundColor3 = EterniumUI_Theme.Background
                kl.BorderSizePixel = 0
                kl.Text = obj.Value and (obj.Mods .. obj.Value.Name) or EterniumUI_Locale.None
                kl.Font = EterniumUI_Brand.FontMedium
                kl.TextSize = 12
                kl.TextColor3 = EterniumUI_Theme.Text
                kl.TextXAlignment = Enum.TextXAlignment.Center
                kl.TextTruncate = Enum.TextTruncate.AtEnd
                kl.AutoButtonColor = false
                kl.Parent = row
                local klst = EterniumUI_AddStroke(kl, EterniumUI_Theme.Border)
                EterniumUI_AddRadius(kl, "Theme")
                EterniumUI_RegTrans(kl)
                EterniumUI_Paint(function()
                    kl.BackgroundColor3 = EterniumUI_Theme.Background
                    kl.TextColor3 = EterniumUI_Theme.Text
                    if not listening then
                        klst.Color = EterniumUI_Theme.Border
                        if not obj.Value then kl.Text = EterniumUI_Locale.None end
                    end
                end, obj)
                EterniumUI_ResponsiveRow(data, row, titleLabel, descriptionLabel, kl)
                local function cancelCapture()
                    listening = false
                    pendingKey, pendingMods = nil, nil
                    if EterniumUI_CapturingKeybind == obj then EterniumUI_CapturingKeybind = nil end
                    kl.Text = obj.Value and (obj.Mods .. obj.Value.Name) or EterniumUI_Locale.None
                    klst.Color = EterniumUI_Theme.Border
                end
                obj._cancelCapture = cancelCapture
                function obj:Set(key, silent, modifiers)
                    if type(modifiers) == "string" then obj.Mods = modifiers end
                    obj.Value = key
                    kl.Text = key and (obj.Mods .. key.Name) or EterniumUI_Locale.None
                    if not silent then
                        EterniumUI_SafeUserCall(onChanged, key, obj.Mods)
                        if obj.Flag and EterniumUI_Window.AutoSave then
                            EterniumUI_Window.ConfigData[id] = { type = "keybind", value = key and key.Name or nil, mods = obj.Mods }
                            EterniumUI_Window:_ScheduleSave(EterniumUI_Window.CurrentConfig)
                        end
                    end
                end
                obj._captureEnded = function(input)
                    if not listening or input.UserInputType ~= Enum.UserInputType.Keyboard or input.KeyCode ~= pendingKey then return end
                    local key, mods = pendingKey, pendingMods
                    cancelCapture()
                    obj:Set(key, false, mods)
                end
                EterniumUI_RegisterKeybind(function(input, processed)
                    if EterniumUI_LastCaptureInput == input then return end
                    if listening then
                        if input.UserInputType ~= Enum.UserInputType.Keyboard then return end
                        if input.KeyCode == Enum.KeyCode.Escape then
                            EterniumUI_LastCaptureInput = input
                            task.defer(function() if EterniumUI_LastCaptureInput == input then EterniumUI_LastCaptureInput = nil end end)
                            cancelCapture()
                        elseif EterniumUI_ModifierToken(input.KeyCode) then
                            pendingKey, pendingMods = input.KeyCode, EterniumUI_CurrentModifiers(input.KeyCode)
                        elseif input.KeyCode ~= Enum.KeyCode.Unknown then
                            EterniumUI_LastCaptureInput = input
                            task.defer(function() if EterniumUI_LastCaptureInput == input then EterniumUI_LastCaptureInput = nil end end)
                            local mods = EterniumUI_CurrentModifiers(input.KeyCode)
                            cancelCapture()
                            obj:Set(input.KeyCode, false, mods)
                        end
                        return
                    end
                    if EterniumUI_CapturingKeybind or processed then return end
                    if obj.Value and input.KeyCode == obj.Value and not UserInputService:GetFocusedTextBox() and EterniumUI_CurrentModifiers(input.KeyCode) == obj.Mods then
                        EterniumUI_SafeUserCall(onTriggered, obj.Value, obj.Mods)
                    end
                end)
                kl.MouseEnter:Connect(function() if not listening then klst.Color = EterniumUI_Theme.BorderHover end end)
                kl.MouseLeave:Connect(function() if not listening then klst.Color = EterniumUI_Theme.Border end end)
                kl.Activated:Connect(function()
                    if EterniumUI_CapturingKeybind and EterniumUI_CapturingKeybind._cancelCapture then EterniumUI_CapturingKeybind._cancelCapture() end
                    EterniumUI_CapturingKeybind = obj
                    listening = true
                    kl.Text = "..."
                    klst.Color = EterniumUI_Theme.Accent
                end)
                EterniumUI_Window:_RegisterElement(obj)
                obj._row = row
                return obj
            end

            tab.CreateSection = tab.AddSection
            tab.CreateBanner = tab.AddBanner
            tab.CreateDivider = tab.AddDivider
            tab.CreateParagraph = tab.AddParagraph
            tab.CreateLabel = tab.AddLabel
            tab.CreateToggle = tab.AddToggle
            tab.CreateButton = tab.AddButton
            tab.CreateSlider = tab.AddSlider
            tab.CreateRangeSlider = tab.AddRangeSlider
            tab.CreateDropdown = tab.AddDropdown
            tab.CreateInput = tab.AddInput
            tab.CreateTextArea = tab.AddTextArea
            tab.CreateProgressBar = tab.AddProgressBar
            tab.CreateColorPicker = tab.AddColorPicker
            tab.CreateKeybind = tab.AddKeybind

            return tab
        end

        EterniumUI_Window.CreateTab = EterniumUI_Window.AddTab

        function EterniumUI_Window:SetTransparency(t)
            EterniumUI_ApplyTransparency(t)
            if self._transparencySlider then self._transparencySlider:Set(EterniumUI_GlobalTransparency * 100, true) end
        end

        function EterniumUI_Window:SetMinimizeKey(key, modifiers)
            EterniumUI_MinKey = key
            EterniumUI_MinMods = type(modifiers) == "string" and modifiers or ""
            if self._minimizeKeyBind then self._minimizeKeyBind:Set(key, true, EterniumUI_MinMods) end
        end

        function EterniumUI_Window:_BuildConfigData()
            local data = EterniumUI_Copy(self.ConfigData or {})
            data._meta = type(data._meta) == "table" and data._meta or {}
            local previousSize = data._meta.windowSize
            local previousSizeVersion = data._meta.windowSizeVersion
            data._meta.windowSize, data._meta.windowSizeVersion = nil, nil
            data._meta.theme = EterniumUI_CurrentThemeName
            data._meta.language = EterniumUI_CurrentLanguage
            data._meta.transparency = EterniumUI_GlobalTransparency
            data._meta.autoSave = self.AutoSave
            data._meta.minimizeMode = self.MinimizeMode
            data._meta.sidebarCollapsed = true
            data._meta.minimizeKeyFormat = 2
            data._meta.uiScale = self.UIScale
            data._meta.reducedMotion = EterniumUI_ReducedMotion
            data._meta.accent = { math.floor(EterniumUI_Theme.Accent.R * 255 + 0.5), math.floor(EterniumUI_Theme.Accent.G * 255 + 0.5), math.floor(EterniumUI_Theme.Accent.B * 255 + 0.5) }
            data._meta.accentMode = EterniumUI_AccentMode
            data._meta.searchScope = self:GetSearchScope()
            if self._GetWindowPositionSnapshot then
                local positionOk, position = pcall(self._GetWindowPositionSnapshot, self)
                if positionOk and position then
                    data._meta.windowPosition = position
                    data._meta.windowPositionVersion = 1
                end
            end

            local ok, width, height = pcall(function()
                local size = (shrinkPhase and expandedSize) or (self.Frame and self.Frame.Size)
                if not size then return end
                local autoScale = self._layoutAutoScale or 1
                local width, height
                if self.Frame and self.Frame:GetAttribute("EterniumUI_UserResized") then
                    width = tonumber(self.Frame:GetAttribute("EterniumUI_DesiredWidth")) or size.X.Offset
                    height = tonumber(self.Frame:GetAttribute("EterniumUI_DesiredHeight")) or size.Y.Offset
                else
                    local base = EterniumUI_BaseLogicalSize(EterniumUI_BaseSize, autoScale)
                    width, height = base.X, base.Y
                end
                return math.floor(width * autoScale + 0.5), math.floor(height * autoScale + 0.5)
            end)
            if ok and width ~= nil and height ~= nil then
                self._lastConfigWindowSize = { width, height }
                self._lastConfigWindowSizeVersion = 2
                self._warnedWindowSize = false
                data._meta.windowSize = { width, height }
                data._meta.windowSizeVersion = 2
            else
                local last = self._lastConfigWindowSize or previousSize
                if type(last) == "table" then
                    data._meta.windowSize = EterniumUI_Copy(last)
                    data._meta.windowSizeVersion = self._lastConfigWindowSize and self._lastConfigWindowSizeVersion or previousSizeVersion
                end
                if not ok and not self._warnedWindowSize then
                    self._warnedWindowSize = true

                end
            end
            for _, el in ipairs(self.Elements) do
                if el.Type == "color" then
                    data[el.Id] = { type = "color", value = { math.floor(el.Value.R * 255 + 0.5), math.floor(el.Value.G * 255 + 0.5), math.floor(el.Value.B * 255 + 0.5) } }
                elseif el.Type == "keybind" then
                    data[el.Id] = { type = "keybind", value = el.Value and el.Value.Name or nil, mods = el.Mods }
                elseif el.Type == "multi" then
                    data[el.Id] = { type = "multi", value = EterniumUI_Copy(el.Value) }
                elseif el.Type == "range" then
                    data[el.Id] = { type = "range", value = { el.MinValue, el.MaxValue } }
                else
                    data[el.Id] = { type = el.Type, value = el.Value }
                end
            end
            return data
        end

        function EterniumUI_Window:_FlushPendingColorUpdates(sharedCounts)

            local counts = self._colorFlushCounts
            if not counts then
                counts = sharedCounts or {}
                self._colorFlushCounts, self._colorFlushDepth = counts, 0
            end
            local flushed = 0
            self._colorFlushDepth = self._colorFlushDepth + 1
            while not EterniumUI_Destroyed do
                local selected, flush
                for obj, callback in pairs(self._pendingColorUpdates) do
                    if (counts[obj] or 0) < 32 then selected, flush = obj, callback; break end
                end
                if not selected then break end
                counts[selected] = (counts[selected] or 0) + 1
                flushed = flushed + 1
                EterniumUI_SafeCall(flush, true)
            end
            if flushed > 0 and next(self._pendingColorUpdates) and not EterniumUI_Destroyed then

                for obj in pairs(self._pendingColorUpdates) do
                    if obj.Flag and self.AutoSave then self:_ScheduleSave(self.CurrentConfig); break end
                end
            end
            self._colorFlushDepth = self._colorFlushDepth - 1
            if self._colorFlushDepth == 0 then
                self._colorFlushCounts, self._colorFlushDepth = nil, nil
            end
            return flushed
        end

        function EterniumUI_Window:_CancelPendingSave(name)
            local pending = self._pendingSaves[name]
            if pending and pending.timer then pcall(task.cancel, pending.timer) end
            self._pendingSaves[name] = nil
        end

        function EterniumUI_Window:_ScheduleSave(configName)
            if self._applying or EterniumUI_Destroyed or not self.AutoSave then return false end
            configName = configName or self.CurrentConfig
            if not EterniumUI_ValidConfigName(configName) then return false, "Invalid config name" end

            local built, data = pcall(self._BuildConfigData, self)
            if not built then

                return false, tostring(data)
            end
            local pending = { data = data }
            local scheduled, timer = pcall(task.delay, 1, function()
                if EterniumUI_Destroyed or self._pendingSaves[configName] ~= pending then return end
                local ok, err = EterniumUI_SaveConfig(EterniumUI_ConfigId, configName, pending.data)
                pending.timer = nil
                if ok and self._pendingSaves[configName] == pending then
                    self._pendingSaves[configName] = nil
                elseif not ok then

                end
            end)
            if not scheduled then

                return false, tostring(timer)
            end
            pending.timer = timer
            self:_CancelPendingSave(configName)
            self._pendingSaves[configName] = pending
            return true
        end

        function EterniumUI_Window:_RefreshPendingCurrentSnapshot()
            if self._applying or EterniumUI_Destroyed then return true end
            local configName = self.CurrentConfig
            local pending = self._pendingSaves[configName]
            if not pending then return true end
            local ok, data = pcall(self._BuildConfigData, self)
            if not ok then return false, tostring(data) end
            if self._pendingSaves[configName] == pending then pending.data = data end
            return true
        end

        function EterniumUI_Window:_FlushSaveSnapshots()
            if EterniumUI_Destroyed then return false, "Window was destroyed" end
            local names = {}
            for name in pairs(self._pendingSaves) do table.insert(names, name) end
            for _, name in ipairs(names) do
                local pending = self._pendingSaves[name]
                if pending then
                    local ok, err = EterniumUI_SaveConfig(EterniumUI_ConfigId, name, pending.data)
                    if not ok then return false, err end
                    if self._pendingSaves[name] == pending then self:_CancelPendingSave(name) end
                end
            end
            return true
        end

        function EterniumUI_Window:FlushSaves()
            if EterniumUI_Destroyed then return false, "Window was destroyed" end
            self:_FlushPendingColorUpdates()
            local refreshed, refreshErr = self:_RefreshPendingCurrentSnapshot()
            if not refreshed then return false, refreshErr end
            return self:_FlushSaveSnapshots()
        end

        function EterniumUI_Window:SaveConfig(configName)
            if self._applying or EterniumUI_Destroyed then return false, "Window is applying a config or destroyed" end
            configName = configName or self.CurrentConfig
            if not EterniumUI_ValidConfigName(configName) then return false, "Invalid config name" end
            self:_FlushPendingColorUpdates()
            if self._applying or EterniumUI_Destroyed then return false, "Window is applying a config or destroyed" end
            local built, data = pcall(self._BuildConfigData, self)
            if not built then return false, tostring(data) end
            local previousPending = self._pendingSaves[configName]
            local ok, err = EterniumUI_SaveConfig(EterniumUI_ConfigId, configName, data)
            if not ok then return false, err end
            if self._pendingSaves[configName] == previousPending then self:_CancelPendingSave(configName) end
            self._configRevision = self._configRevision + 1
            self.ConfigData = data
            self.CurrentConfig = configName
            if self._configDropdown then self._configDropdown:SetValues(EterniumUI_ListConfigs(EterniumUI_ConfigId)) end
            EterniumUI_SyncConfigDropdown(configName)
            return true
        end

        function EterniumUI_Window:LoadConfig(configName)
            if EterniumUI_Destroyed then return false, "Window was destroyed" end
            configName = configName or self.CurrentConfig
            local flushed, flushErr = self:FlushSaves()
            if not flushed then return false, flushErr end
            local data, err = EterniumUI_LoadConfig(EterniumUI_ConfigId, configName)
            if not data then return false, err end
            self._configRevision = self._configRevision + 1
            self.CurrentConfig = configName
            self.ConfigData = EterniumUI_Copy(data)
            self._lastConfigWindowSize = nil
            self._hasLoadedConfig = true
            self._applying = true
            local ok, result = pcall(EterniumUI_ApplyConfigData, self.ConfigData, false)
            self._applying = false
            if not ok then return false, tostring(result) end
            EterniumUI_SyncConfigDropdown(configName)
            return result
        end

        function EterniumUI_Window:ResetConfig(configName)
            if EterniumUI_Destroyed then return false, "Window was destroyed" end
            configName = configName or self.CurrentConfig
            if not EterniumUI_ValidConfigName(configName) then return false, "Invalid config name" end
            self._configRevision = self._configRevision + 1
            self:_CancelPendingSave(configName)
            self.ConfigData = {}
            self.CurrentConfig = configName
            self._applying = true
            for _, el in ipairs(self.Elements) do
                if el.Default ~= nil or el.Type == "dropdown" then
                    if el.Type == "keybind" then el.Mods = el.DefaultMods or "" end
                    local default = (el.Type == "multi" or el.Type == "range") and EterniumUI_Copy(el.Default) or el.Default
                    local ok, err = pcall(el.Set, el, default, false, el.Type == "slider" and true or nil)

                end
            end
            self._applying = false
            return self:SaveConfig(configName)
        end

        function EterniumUI_Window:DeleteConfig(configName)
            if EterniumUI_Destroyed then return false, "Window was destroyed" end
            configName = configName or self.CurrentConfig
            if not EterniumUI_ValidConfigName(configName) then return false, "Invalid config name" end
            self:_FlushPendingColorUpdates()
            if EterniumUI_Destroyed then return false, "Window was destroyed" end
            local ok, err = EterniumUI_DeleteConfig(EterniumUI_ConfigId, configName)
            if not ok then return false, err end
            self._configRevision = self._configRevision + 1
            self:_CancelPendingSave(configName)
            if self.CurrentConfig == configName then self.CurrentConfig = "default"; self.ConfigData = {} end
            if self._selectedConfig == configName then self._selectedConfig = nil end
            if self._configDropdown then self._configDropdown:SetValues(EterniumUI_ListConfigs(EterniumUI_ConfigId)); self._configDropdown:Set(nil, true) end
            if EterniumUI_GetAutoloadName(EterniumUI_ConfigId) == configName then
                local cleared, clearErr = EterniumUI_SetAutoloadName(EterniumUI_ConfigId, "default")
                if not cleared then return true, "Config deleted, but autoload could not be reset: " .. tostring(clearErr) end
            end
            return true
        end

        function EterniumUI_Window:ListConfigs()
            if EterniumUI_Destroyed then return {} end
            return EterniumUI_ListConfigs(EterniumUI_ConfigId)
        end

        function EterniumUI_Window:BuildConfigSection(tab)
            if tab._ezConfigBuilt then return end
            tab._ezConfigBuilt = true
            local savedConfigsDropdown, themeDropdown, languageDropdown
            local confirmationOpen = false
            local function confirmAction(key, name, callback)
                if confirmationOpen then return end
                confirmationOpen = true
                local finished = false
                EterniumUI:Notify({
                    _TitleKey = "Confirm", _ContentKey = key, _ContentArgs = { name }, Style = "Warning", Duration = 0,
                    Buttons = {
                        { _TitleKey = "Cancel", Title = EterniumUI_Locale.Cancel },
                        { _TitleKey = "Confirm", Title = EterniumUI_Locale.Confirm, Callback = function()
                            if finished or EterniumUI_Destroyed then return end
                            finished = true
                            callback()
                        end },
                    },
                    OnClose = function() finished = true; confirmationOpen = false end,
                })
            end
            local function persistAppearance()
                if EterniumUI_Window.AutoSave then EterniumUI_Window:_ScheduleSave(EterniumUI_Window.CurrentConfig) end
            end
            local function report(ok, successKey, err, argument)
                local args = ok and (argument ~= nil and { argument } or nil) or { tostring(err or "unknown error") }
                EterniumUI:Notify({ Title = "Config", _ContentKey = ok and successKey or "ConfigFailed", _ContentArgs = args, _TranslateArg = not ok and 1 or nil, Style = ok and "Success" or "Error", Duration = 3 })
            end
            local function selected() return EterniumUI_Window._selectedConfig or EterniumUI_Window.CurrentConfig end
            local function localized(control, titleKey, descriptionKey, buttonKey)
                local function update()
                    if not control or not control._row or not control._row.Parent then return end
                    if control._isSection then
                        control:Set(EterniumUI_Locale[titleKey])
                        EterniumUI_SetSearchText(control._row, control._titleLabel.Text, "", EterniumUI_DefaultLocale[titleKey], "")
                    else
                        if control._titleLabel then control._titleLabel.Text = EterniumUI_Locale[titleKey] end
                        if control._descriptionLabel and descriptionKey then control._descriptionLabel.Text = EterniumUI_Locale[descriptionKey] end
                        if control._buttonLabel and buttonKey then control._buttonLabel.Text = EterniumUI_Locale[buttonKey] end
                        EterniumUI_SetSearchText(control._row, EterniumUI_Locale[titleKey], descriptionKey and EterniumUI_Locale[descriptionKey] or "", EterniumUI_DefaultLocale[titleKey], descriptionKey and EterniumUI_DefaultLocale[descriptionKey] or "")
                    end
                end
                EterniumUI_OnLocaleChange(update)
                update()
                return control
            end
            localized(tab:AddSection({ Title = EterniumUI_Locale.Configuration }), "Configuration")
            EterniumUI_Window._autoSaveToggle = localized(tab:AddToggle({
                Title = EterniumUI_Locale.AutoSave, Description = EterniumUI_Locale.AutoSaveDesc,
                Default = EterniumUI_Window.AutoSave,
                Callback = function(value)
                    EterniumUI_Window.AutoSave = value
                    if not EterniumUI_Window._applying then
                        local ok, err = EterniumUI_Window:SaveConfig(EterniumUI_Window.CurrentConfig)
                        if not ok then report(false, "", err) end
                    end
                end,
            }), "AutoSave", "AutoSaveDesc")
            local configNameInput = localized(tab:AddInput({
                Title = EterniumUI_Locale.ConfigName, Description = EterniumUI_Locale.ConfigNameDesc,
                Placeholder = "default", Default = "",
            }), "ConfigName", "ConfigNameDesc")
            localized(tab:AddButton({
                Title = EterniumUI_Locale.SaveConfig, Description = EterniumUI_Locale.SaveConfigDesc, ButtonText = EterniumUI_Locale.Save,
                Callback = function()
                    local name = configNameInput.Value ~= "" and configNameInput.Value or EterniumUI_Window.CurrentConfig
                    local ok, err = EterniumUI_Window:SaveConfig(name)
                    if ok then
                        if savedConfigsDropdown then savedConfigsDropdown:SetValues(EterniumUI_Window:ListConfigs()) end
                        EterniumUI_SyncConfigDropdown(name)
                        local autoloadOk, autoloadErr = EterniumUI_SetAutoloadName(EterniumUI_ConfigId, name)
                        if not autoloadOk then
                            EterniumUI:Notify({ Title = "Config", _ContentKey = "ConfigSavedAutoloadFailed", _ContentArgs = { name, tostring(autoloadErr) }, _TranslateArg = 2, Style = "Warning", Duration = 4 })
                            return
                        end
                    end
                    report(ok, "ConfigSaved", err, name)
                end,
            }), "SaveConfig", "SaveConfigDesc", "Save")
            savedConfigsDropdown = localized(tab:AddDropdown({
                Title = EterniumUI_Locale.SavedConfigs, Description = EterniumUI_Locale.SavedConfigsDesc,
                Values = EterniumUI_Window:ListConfigs(), Default = nil, TranslateValues = false,
                Callback = function(name) EterniumUI_Window._selectedConfig = name end,
            }), "SavedConfigs", "SavedConfigsDesc")
            EterniumUI_Window._configDropdown = savedConfigsDropdown
            if EterniumUI_Window._pendingConfigSync then
                EterniumUI_SyncConfigDropdown(EterniumUI_Window._pendingConfigSync)
                EterniumUI_Window._pendingConfigSync = nil
            end
            localized(tab:AddButton({
                Title = EterniumUI_Locale.LoadConfig, Description = EterniumUI_Locale.LoadConfigDesc, ButtonText = EterniumUI_Locale.Load,
                Callback = function()
                    local name = selected()
                    local ok, err = EterniumUI_Window:LoadConfig(name)
                    report(ok, "ConfigLoaded", err, name)
                end,
            }), "LoadConfig", "LoadConfigDesc", "Load")
            localized(tab:AddButton({
                Title = EterniumUI_Locale.SetAutoload, Description = EterniumUI_Locale.SetAutoloadDesc, ButtonText = EterniumUI_Locale.Set,
                Callback = function()
                    local name = selected()
                    local data, loadErr = EterniumUI_LoadConfig(EterniumUI_ConfigId, name)
                    if not data then report(false, "", loadErr); return end
                    local ok, err = EterniumUI_SetAutoloadName(EterniumUI_ConfigId, name)
                    report(ok, "AutoloadSet", err, name)
                end,
            }), "SetAutoload", "SetAutoloadDesc", "Set")
            localized(tab:AddButton({
                Title = EterniumUI_Locale.ClearAutoload, Description = EterniumUI_Locale.ClearAutoloadDesc, ButtonText = EterniumUI_Locale.Clear,
                Callback = function()
                    local ok, err = EterniumUI_SetAutoloadName(EterniumUI_ConfigId, "default")
                    report(ok, "AutoloadSet", err, "default")
                end,
            }), "ClearAutoload", "ClearAutoloadDesc", "Clear")
            localized(tab:AddButton({
                Title = EterniumUI_Locale.DeleteConfig, Description = EterniumUI_Locale.DeleteConfigDesc, ButtonText = EterniumUI_Locale.Delete,
                Callback = function()
                    local name = selected()
                    confirmAction("ConfirmDelete", name, function()
                        local ok, err = EterniumUI_Window:DeleteConfig(name)
                        if ok and err then
                            local prefix = "Config deleted, but autoload could not be reset: "
                            if err:sub(1, #prefix) == prefix then
                                EterniumUI:Notify({ Title = "Config", _ContentKey = "ConfigDeletedAutoloadFailed", _ContentArgs = { err:sub(#prefix + 1) }, _TranslateArg = 1, Style = "Warning", Duration = 4 })
                            else
                                EterniumUI:Notify({ Title = "Config", Content = err, Style = "Warning", Duration = 4 })
                            end
                        else
                            report(ok, "ConfigDeleted", err, name)
                        end
                    end)
                end,
            }), "DeleteConfig", "DeleteConfigDesc", "Delete")
            localized(tab:AddButton({
                Title = EterniumUI_Locale.ResetDefaults, Description = EterniumUI_Locale.ResetDefaultsDesc, ButtonText = EterniumUI_Locale.Reset,
                Callback = function()
                    local name = EterniumUI_Window.CurrentConfig
                    confirmAction("ConfirmReset", name, function()
                        local ok, err = EterniumUI_Window:ResetConfig(name)
                        report(ok, "ConfigReset", err)
                    end)
                end,
            }), "ResetDefaults", "ResetDefaultsDesc", "Reset")
            localized(tab:AddSection({ Title = EterniumUI_Locale.Appearance }), "Appearance")
            EterniumUI_Window._minimizeKeyBind = localized(tab:AddKeybind({
                Title = EterniumUI_Locale.MinimizeKey, Description = EterniumUI_Locale.MinimizeKeyDesc,
                Flag = "_minimize_key", Default = EterniumUI_MinKey, DefaultMods = EterniumUI_MinMods,
                OnChanged = function(key, modifiers)
                    if key then
                        EterniumUI_MinKey = key
                        EterniumUI_MinMods = modifiers or ""
                        persistAppearance()
                        if not EterniumUI_Window._applying then EterniumUI:Notify({ _TitleKey = "MinimizeKey", _ContentKey = "KeyChanged", _ContentArgs = { key.Name }, Style = "Success", Duration = 2 }) end
                    end
                end,
            }), "MinimizeKey", "MinimizeKeyDesc")
            EterniumUI_Window._minimizeModeDropdown = localized(tab:AddDropdown({
                Title = EterniumUI_Locale.MinimizeMode, Description = EterniumUI_Locale.MinimizeModeDesc,
                Values = { "Fade", "Shrink" }, Default = EterniumUI_Window.MinimizeMode == "shrink" and "Shrink" or "Fade",
                Callback = function(mode) EterniumUI_Window:SetMinimizeMode(mode:lower()); persistAppearance() end,
            }), "MinimizeMode", "MinimizeModeDesc")
            EterniumUI_Window._transparencySlider = localized(tab:AddSlider({
                Title = EterniumUI_Locale.Transparency, Description = EterniumUI_Locale.TransparencyDesc,
                Min = 0, Max = 90, Default = math.floor(EterniumUI_GlobalTransparency * 100), Step = 5,
                Callback = function(v) EterniumUI_Window:SetTransparency(v / 100); persistAppearance() end,
            }), "Transparency", "TransparencyDesc")
            EterniumUI_Window._scaleSlider = localized(tab:AddSlider({
                Title = EterniumUI_Locale.Scale, Description = EterniumUI_Locale.ScaleDesc,
                Min = 80, Max = 120, Default = EterniumUI_Window.UIScale * 100, Step = 5,
                Callback = function(v) EterniumUI_Window:SetScale(v / 100); persistAppearance() end,
            }), "Scale", "ScaleDesc")
            EterniumUI_Window._motionToggle = localized(tab:AddToggle({
                Title = EterniumUI_Locale.ReducedMotion, Description = EterniumUI_Locale.ReducedMotionDesc, Default = EterniumUI_ReducedMotion,
                Callback = function(enabled) EterniumUI_Window:SetReducedMotion(enabled); persistAppearance() end,
            }), "ReducedMotion", "ReducedMotionDesc")
            themeDropdown = localized(tab:AddDropdown({
                Title = EterniumUI_Locale.Theme, Description = EterniumUI_Locale.ThemeDesc,
                Values = EterniumUI:ListThemes(), Default = EterniumUI_CurrentThemeName,
                Callback = function(theme)
                    EterniumUI:SetTheme(theme)
                    persistAppearance()
                    EterniumUI:Notify({ _TitleKey = "Theme", _ContentKey = "ThemeChanged", _ContentArgs = { theme }, Style = "Success", Duration = 2 })
                end,
            }), "Theme", "ThemeDesc")
            EterniumUI_OnThemeChange(function(name)
                if themeDropdown and themeDropdown.Value ~= name then themeDropdown:Set(name, true) end
            end)
            table.insert(EterniumUI_ThemeListListeners, function(names)
                if themeDropdown and themeDropdown._row and themeDropdown._row.Parent then themeDropdown:SetValues(names) end
            end)
            EterniumUI_Window._themeDropdown = themeDropdown
            EterniumUI_Window._accentPicker = localized(tab:AddColorPicker({
                Title = EterniumUI_Locale.AccentColor, Description = EterniumUI_Locale.AccentColorDesc, Default = EterniumUI_Theme.Accent,
                Callback = function(color) EterniumUI_Window:SetAccent(color); persistAppearance() end,
            }), "AccentColor", "AccentColorDesc")
            localized(tab:AddButton({
                Title = EterniumUI_Locale.ResetAccent, Description = EterniumUI_Locale.ResetAccentDesc, ButtonText = EterniumUI_Locale.Reset,
                Callback = function()
                    local theme = EterniumUI_Themes[EterniumUI_CurrentThemeName] or EterniumUI_Themes.Default
                    if not EterniumUI_Destroyed then EterniumUI_SetAccentColor(theme.Accent, true) end
                    persistAppearance()
                end,
            }), "ResetAccent", "ResetAccentDesc", "Reset")
            languageDropdown = localized(tab:AddDropdown({
                Title = EterniumUI_Locale.Language, Description = EterniumUI_Locale.LanguageDesc,
                Values = { "English", "Português (Brasil)", "Español" }, Default = EterniumUI_LanguageNames[EterniumUI_CurrentLanguage],
                Callback = function(name)
                    local code = EterniumUI_LanguageCodes[name]
                    if code and EterniumUI:SetLanguage(code) then persistAppearance() end
                end,
            }), "Language", "LanguageDesc")
            EterniumUI_OnLocaleChange(function()
                if languageDropdown and languageDropdown.Value ~= EterniumUI_LanguageNames[EterniumUI_CurrentLanguage] then
                    languageDropdown:Set(EterniumUI_LanguageNames[EterniumUI_CurrentLanguage], true)
                end
            end)
            EterniumUI_Window._languageDropdown = languageDropdown
        end

        EterniumUI_Window.Frame = frame
        EterniumUI_Window.Titlebar = titlebar
        EterniumUI_Window.Sidebar = sidebar

        function EterniumUI_Window:_GetWindowPositionSnapshot()
            local currentFrame = self.Frame
            local gui = EterniumUI_Gui
            if not currentFrame or not currentFrame.Parent or not gui or self.Minimized then return nil end
            if currentFrame:GetAttribute("EterniumUI_ShrinkBusy") then return nil end
            local guiSize = gui.AbsoluteSize
            if guiSize.X <= 1 or guiSize.Y <= 1 then return nil end
            local guiOrigin = gui.AbsolutePosition
            local absolute = currentFrame.AbsolutePosition
            local size = currentFrame.AbsoluteSize
            local anchor = currentFrame.AnchorPoint
            local anchorX = absolute.X + size.X * anchor.X
            local anchorY = absolute.Y + size.Y * anchor.Y
            return {
                x = math.clamp((anchorX - guiOrigin.X) / guiSize.X, 0, 1),
                y = math.clamp((anchorY - guiOrigin.Y) / guiSize.Y, 0, 1),
            }
        end

        function EterniumUI_Window:_SaveWindowPosition()
            if EterniumUI_Destroyed or self._applying or self._restoringWindowPosition then return false end
            local position = self:_GetWindowPositionSnapshot()
            if not position then return false end
            local configName = EterniumUI_GetAutoloadName(EterniumUI_ConfigId) or self.CurrentConfig or "default"
            if not EterniumUI_ValidConfigName(configName) then configName = "default" end

            local data = EterniumUI_LoadConfig(EterniumUI_ConfigId, configName)
            if type(data) ~= "table" then
                local built, result = pcall(self._BuildConfigData, self)
                if not built then return false, tostring(result) end
                data = result
            end

            data._meta = type(data._meta) == "table" and data._meta or {}
            data._meta.windowPosition = position
            data._meta.windowPositionVersion = 1
            local saved, err = EterniumUI_SaveConfig(EterniumUI_ConfigId, configName, data)
            if not saved then return false, err end

            if self.CurrentConfig == configName then
                self.ConfigData = type(self.ConfigData) == "table" and self.ConfigData or {}
                self.ConfigData._meta = type(self.ConfigData._meta) == "table" and self.ConfigData._meta or {}
                self.ConfigData._meta.windowPosition = position
                self.ConfigData._meta.windowPositionVersion = 1
            end

            local pending = self._pendingSaves and self._pendingSaves[configName]
            if pending and type(pending.data) == "table" then
                pending.data._meta = type(pending.data._meta) == "table" and pending.data._meta or {}
                pending.data._meta.windowPosition = position
                pending.data._meta.windowPositionVersion = 1
            end
            return true
        end

        local positionSaveGeneration = 0
        EterniumUI_ConnectGlobal(frame:GetPropertyChangedSignal("Position"), function()
            if EterniumUI_Destroyed or EterniumUI_Window._applying
                or EterniumUI_Window._restoringWindowPosition or EterniumUI_Window.Minimized
                or frame:GetAttribute("EterniumUI_ShrinkBusy") then
                return
            end
            positionSaveGeneration = positionSaveGeneration + 1
            local generation = positionSaveGeneration
            task.delay(0.85, function()
                if generation ~= positionSaveGeneration or EterniumUI_Destroyed
                    or not frame.Parent or EterniumUI_Window.Minimized
                    or EterniumUI_Window._restoringWindowPosition then
                    return
                end
                EterniumUI_Window:_SaveWindowPosition()
            end)
        end)
        EterniumUI_Window.Dock = sidebar
        EterniumUI_Window.TabBar = tabsContainer
        EterniumUI_Window.TabList = dockList
        EterniumUI_Window.Content = content
        function EterniumUI_Window:SetMinimized(state) setMinimized(state == true) end

        function EterniumUI_Window:LoadAutoConfig()
            if EterniumUI_Destroyed then return false, "Window was destroyed" end
            if not EterniumUI_AutoLoad then return false, "AutoLoad is disabled" end
            if self._autoLoaded then return false, "AutoLoad already attempted" end
            self._autoLoaded = true
            local name = EterniumUI_GetAutoloadName(EterniumUI_ConfigId) or "default"
            local saved, err = EterniumUI_LoadConfig(EterniumUI_ConfigId, name)
            if not saved then return false, err end
            self._configRevision = self._configRevision + 1
            self.ConfigData = EterniumUI_Copy(saved)
            self.CurrentConfig = name
            self._lastConfigWindowSize = nil
            self._hasLoadedConfig = true
            self._applying = true
            local ok, result = pcall(EterniumUI_ApplyConfigData, self.ConfigData, true)
            self._applying = false
            if not ok then return false, tostring(result) end
            EterniumUI_SyncConfigDropdown(name)
            EterniumUI_Repaint()
            EterniumUI_ApplyTransparency(EterniumUI_GlobalTransparency)
            return result
        end

        if EterniumUI_AutoLoad then EterniumUI_Window:LoadAutoConfig() end

        return EterniumUI_Window
    end

    return EterniumUI_BuildWindow()
end

function EterniumUI:Destroy()
    if EterniumUI_DestroyState.complete then return true end
    if EterniumUI_Destroying then return false, "Destruction is already in progress" end
    for _, window in ipairs(EterniumUI_Windows) do
        if type(window._SaveWindowPosition) == "function" then
            pcall(window._SaveWindowPosition, window)
        end
    end
    EterniumUI_Destroying = true
    local ok, err = pcall(function()
        if not EterniumUI_Destroyed then
            local focused = UserInputService:GetFocusedTextBox()
            if focused then
                for _, window in ipairs(EterniumUI_Windows) do
                    for _, element in ipairs(window.Elements) do
                        if element._box == focused then
                            local text = focused.Text
                            if EterniumUI_DestroyState.focused[element] ~= text then
                                local ok, err = pcall(element.Set, element, text, false)
                                if ok then
                                    EterniumUI_DestroyState.focused[element] = text
                                else
                                    error("[Eternium UI] Could not commit focused text: " .. tostring(err), 0)
                                end
                            end
                        end
                    end
                end
            end

            local shutdownColorCounts = {}
            for _ = 1, 32 do
                local madeProgress = false
                for _, window in ipairs(EterniumUI_Windows) do
                    if window._FlushPendingColorUpdates and next(window._pendingColorUpdates or {}) then
                        if window:_FlushPendingColorUpdates(shutdownColorCounts) > 0 then madeProgress = true end
                    end
                end
                if not madeProgress then break end
            end

            local failedWindows = {}
            for _ = 1, 32 do
                local madeProgress = false
                for _, window in ipairs(EterniumUI_Windows) do
                    if window._FlushPendingColorUpdates and next(window._pendingColorUpdates or {}) then
                        if window:_FlushPendingColorUpdates(shutdownColorCounts) > 0 then madeProgress = true end
                    end
                end
                for _, window in ipairs(EterniumUI_Windows) do
                    if window._FlushSaveSnapshots and not failedWindows[window] and next(window._pendingSaves or {}) then
                        madeProgress = true
                        if window._RefreshPendingCurrentSnapshot then
                            local refreshed, refreshErr = window:_RefreshPendingCurrentSnapshot()

                        end
                        local ok, err = window:_FlushSaveSnapshots()
                        if not ok then
                            failedWindows[window] = true

                        end
                    end
                end
                if not madeProgress then break end
            end
            for _, window in ipairs(EterniumUI_Windows) do
                if next(window._pendingColorUpdates or {}) then

                    for obj in pairs(window._pendingColorUpdates) do
                        if obj.Flag and window.AutoSave then window:_ScheduleSave(window.CurrentConfig); break end
                    end
                end
                if window._FlushSaveSnapshots and not failedWindows[window] and next(window._pendingSaves or {}) then
                    if window._RefreshPendingCurrentSnapshot then
                        local refreshed, refreshErr = window:_RefreshPendingCurrentSnapshot()

                    end
                    local ok, err = window:_FlushSaveSnapshots()

                end

                for name in pairs(window._pendingSaves or {}) do window:_CancelPendingSave(name) end
            end
            EterniumUI_CloseDropdown()
            EterniumUI_Destroyed = true
        end
        EterniumUI_CapturingKeybind = nil
        EterniumUI_HoveredSlider = nil
        EterniumUI_LastCaptureInput = nil
        EterniumUI_Pointer.input, EterniumUI_Pointer.move, EterniumUI_Pointer.finish = nil, nil, nil
        table.clear(EterniumUI_KeybindHandlers)
        EterniumUI_LogoRequest = EterniumUI_LogoRequest + 1
        EterniumUI_LogoLoading = false
        EterniumUI_CancelLogoTask()
        table.clear(EterniumUI_LogoWatchers)
        if EterniumUI_IconTask then pcall(function() task.cancel(EterniumUI_IconTask) end); EterniumUI_IconTask = nil end
        table.clear(EterniumUI_IconWatchers)
        for connection in pairs(EterniumUI_ServiceConnections) do
            if connection.Connected then connection:Disconnect() end
        end
        table.clear(EterniumUI_ServiceConnections)
        table.clear(EterniumUI_Notify.Queue)
        if not EterniumUI_DestroyState.notifications then EterniumUI_DestroyState.notifications = table.clone(EterniumUI_Notify.Visible) end
        while #EterniumUI_DestroyState.notifications > 0 do
            local entry = EterniumUI_DestroyState.notifications[1]
            if entry.destroy then entry.destroy("Destroy") end
            table.remove(EterniumUI_DestroyState.notifications, 1)
        end
        table.clear(EterniumUI_Notify.Visible)
        table.clear(EterniumUI_Windows)
        if not EterniumUI_DestroyState.transient then
            EterniumUI_DestroyState.transient = {}
            for gui in pairs(EterniumUI_TransientGuis) do EterniumUI_DestroyState.transient[gui] = true end
        end
        for gui in pairs(EterniumUI_DestroyState.transient) do
            EterniumUI_CloseTransientGui(gui)
            EterniumUI_DestroyState.transient[gui] = nil
        end
        table.clear(EterniumUI_TransientGuis)
        if not EterniumUI_DestroyState.gui then
            EterniumUI_Gui:Destroy()
            EterniumUI_DestroyState.gui = true
        end
        if not EterniumUI_DestroyState.notifyGui then
            EterniumUI_Notify.Gui:Destroy()
            EterniumUI_DestroyState.notifyGui = true
        end
        table.clear(EterniumUI_Painters)
        table.clear(EterniumUI_PaintersByElement)
        table.clear(EterniumUI_TransSurf)
        table.clear(EterniumUI_TransFactors)
        table.clear(EterniumUI_StrokeSurf)
        for _, list in pairs(EterniumUI_Connections) do
            for _, conn in ipairs(list) do
                if conn.Connected then conn:Disconnect() end
            end
        end
        table.clear(EterniumUI_Connections)
        for conn in pairs(EterniumUI_ScaleConns) do
            if conn.Connected then conn:Disconnect() end
        end
        table.clear(EterniumUI_ScaleConns)
        table.clear(EterniumUI_ThemeListeners)
        table.clear(EterniumUI_ThemeListListeners)
        table.clear(EterniumUI_LocaleListeners)
        for owner in pairs(EterniumUI_TextBindingsByOwner) do EterniumUI_ClearTextBindings(owner) end
        for owner in pairs(EterniumUI_TextOwnerConnections) do EterniumUI_ClearTextBindings(owner) end
        table.clear(EterniumUI_TextBindings)
        table.clear(EterniumUI_TextBindingsByOwner)
        table.clear(EterniumUI_TextOwnerConnections)
        table.clear(EterniumUI_SearchParents)
        table.clear(EterniumUI_SearchRefresh)
        EterniumUI_PreviousInstance = nil
        EterniumUI_CurrentWindow = nil
        table.clear(EterniumUI_DestroyState.focused)
        if EterniumUI_Environment and EterniumUI_Environment.EazyUI == EterniumUI then
            local previous
            if EterniumUI_InstanceRegistry then
                for i = #EterniumUI_InstanceRegistry, 1, -1 do
                    if EterniumUI_InstanceRegistry[i] ~= EterniumUI then previous = EterniumUI_InstanceRegistry[i]; break end
                end
            end
            EterniumUI_Environment.EazyUI = previous
        end
        if EterniumUI_InstanceRegistry then
            for i = #EterniumUI_InstanceRegistry, 1, -1 do if EterniumUI_InstanceRegistry[i] == EterniumUI then table.remove(EterniumUI_InstanceRegistry, i) end end
        end
        EterniumUI_DestroyState.complete = true
    end)
    EterniumUI_Destroying = false
    if not ok then error(err, 0) end
    return true
end

function EterniumUI:Logout()
    if EterniumUI_CurrentWindow then
        local configId = EterniumUI_CurrentWindow.ConfigId or tostring(game.PlaceId)
        EterniumUI_ClearKey(EterniumUI_KeyFilePath(configId))
    end
    EterniumUI:Notify({ Title = "Eternium UI", _ContentKey = "LogoutMessage", Style = "Info", Duration = 3 })
end

if EterniumUI_Environment then
    table.insert(EterniumUI_InstanceRegistry, EterniumUI)
    EterniumUI_Environment.EazyUI = EterniumUI
end

return EterniumUI
end)()

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local TeleportService = game:GetService("TeleportService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local HttpService = game:GetService("HttpService")
local Lighting = game:GetService("Lighting")
local MaterialService = game:GetService("MaterialService")
local LocalPlayer = Players.LocalPlayer

local ETERNIUM_VERSION = "1.1.1"
local eterniumClosing = false

local EterniumAimSettings = { Bone = "Head", Trigger = false, TriggerRange = 300, AutoFire = false, WallCheck = true, FOVCircle = false, FOVRadius = 120, AutoKill = false, AutoThrow = false }
local EterniumVisualSettings = {
    ForceField = false, ForceFieldColor = Color3.fromRGB(0, 170, 255),
    AuraOn = false, AuraSel = {},
    KillEffect = false, KillEffectColor = Color3.fromRGB(255, 0, 0),
    ChinaHat = false, ChinaHatColor = Color3.fromRGB(255, 123, 123),
    Headless = false, Korblox = false, RemoveAccessories = false,
    RTX = false, SkyOn = false, SkyType = "Sunset",
    WeatherOn = false, WeatherType = "LightRain", WeatherIntensity = 1, WeatherColor = Color3.fromRGB(200, 200, 255),
    Crosshair = false, CrosshairColor = Color3.fromRGB(255, 255, 255),
    ToolSpin = false, ToolSpinMode = 1, ToolSpinSpeed = 1,
    FFTools = false, FFToolsColor = Color3.fromRGB(255, 0, 255),
    Textures = false, TextureTheme = "minecraft",
    LightOn = false, AmbientOn = false, AmbientColor = Color3.fromRGB(255, 123, 123),
    TimeOn = false, TimeValue = 12,
    CCOn = false, CCSat = 0, CCCon = 0, CCBri = 0,
}
local EterniumESPSettings = {
    PlayerESP = false, PlayerESPRoles = { Murderer = true, Sheriff = true, Innocent = true, Hero = true },
    NameESP = false, NameRoles = { Murderer = true, Sheriff = true, Innocent = true, Hero = true },
    Box2D = false, DisplayName = false, Username = true, Avatar = false,
    Gun = false, Trap = false, Beam = false,
    Coin = false, CoinColor = Color3.fromRGB(255, 215, 0),
}
local ROLE_COLORS = {
    Murderer = Color3.fromRGB(255, 0, 0),
    Sheriff = Color3.fromRGB(0, 132, 255),
    Hero = Color3.fromRGB(255, 200, 0),
    Innocent = Color3.fromRGB(56, 255, 112),
}
local EterniumMiscSettings = { InfJump = false, AntiAFK = false, AutoGun = false, SilentAim = false, AntiVoid = false, AutoRejoin = false }
local EterniumMovementSettings = { Noclip = false, Fly = false, WalkSpeed = 16, JumpPower = 50, FlySpeed = 40 }
local EterniumFarmSettings = { On = false, Type = nil, ResetBag = false, ShootBag = false, KillAllBag = false }

local FARM_SPEED = 20
local FARM_DEPTH = 4

local refreshESP, stopFarming

local EterniumState = {
    roleCache = {}, murdererCache = { plr = nil, time = 0 }, roundActive = false,
    fadeConn = nil, noclipConn = nil, afkConn = nil,
    flyConn = nil, flyBV = nil, flyBG = nil, flyUpUntil = nil,
    triggerConn = nil, fireConn = nil, killConn = nil, throwConn = nil,
    voidConn = nil, safeCF = nil,
    beamSegs = {}, beamConn = nil, beamTick = 0,
    fovGui = nil,
    highlights = {}, tags = {}, gunHL = nil, gunBB = nil, itemHLs = { Coin = {} }, trapHLs = {},
    emoteTrack = nil, oldNamecall = nil,
    ffOrig = {}, auraAssets = {}, auraParts = {},
    hatParts = {}, killConns = {},
    rtxOrig = nil, skyOrig = nil,
    weatherPart = nil, weatherEmitter = nil, weatherConn = nil,
    crossLines = {}, crossOutlines = {}, crossConn = nil, crossRot = 0,
    spinConn = nil, spinGrip = nil,
    ffToolOrig = {},
    texObjects = {},
    ccEffect = nil, lightConn = nil,
    headlessOriginals = setmetatable({}, { __mode = "k" }), headlessCharacter = nil, headlessCharacterConnection = nil,
    accessoryRemoval = { character = nil, connection = nil, detached = {} },
    korbloxState = { character = nil, humanoid = nil, kind = nil, applied = false, r6Created = {}, r6Detached = {}, r15Originals = {}, r15Replacements = {}, r6Target = nil, r6TargetLocalTransparency = nil },
    korbloxToken = 0,
    farm = { active = false, laid = false, tween = nil, holdConn = nil, noclipConn = nil, orig = {}, collected = 0, total = 0, allDone = false, seen = false, bagBusy = false, startTime = 0, container = nil, containerCheck = 0, coinId = nil, done = setmetatable({}, { __mode = "k" }) },
}

local function getRootPart()
    local c = LocalPlayer.Character
    return c and c:FindFirstChild("HumanoidRootPart")
end
local function getLocalHumanoid()
    local c = LocalPlayer.Character
    return c and c:FindFirstChildOfClass("Humanoid")
end
local originalHumanoidSettings = {}
do
    local humanoid = getLocalHumanoid()
    if humanoid then
        originalHumanoidSettings.WalkSpeed = humanoid.WalkSpeed
        originalHumanoidSettings.JumpPower = humanoid.JumpPower
        originalHumanoidSettings.UseJumpPower = humanoid.UseJumpPower
        originalHumanoidSettings.PlatformStand = humanoid.PlatformStand
        originalHumanoidSettings.FallingDown = humanoid:GetStateEnabled(Enum.HumanoidStateType.FallingDown)
        originalHumanoidSettings.Ragdoll = humanoid:GetStateEnabled(Enum.HumanoidStateType.Ragdoll)
        originalHumanoidSettings.Seated = humanoid:GetStateEnabled(Enum.HumanoidStateType.Seated)
    end
end
local originalMouseIconEnabled = UserInputService.MouseIconEnabled
local S_flyControls
local S_flyControlsTried = false
local function flyControls()
    if S_flyControls then return S_flyControls end
    if S_flyControlsTried then return nil end
    local ok, module = pcall(function()
        local scripts = LocalPlayer:FindFirstChild("PlayerScripts")
        if not scripts then return nil end
        S_flyControlsTried = true
        local req = require
        return req(scripts:WaitForChild("PlayerModule", 3))
    end)
    if ok and type(module) == "table" then
        local okGet, controls = pcall(function() return module:GetControls() end)
        if okGet and controls then S_flyControls = controls end
    end
    return S_flyControls
end
local function flyMoveVector()
    local cam = workspace.CurrentCamera
    if not cam then return Vector3.zero end
    local mv = Vector3.zero
    local controls = flyControls()
    if controls then
        local ok, v = pcall(function() return controls:GetMoveVector() end)
        if ok and typeof(v) == "Vector3" and v.Magnitude > 0.01 then
            mv = cam.CFrame:VectorToWorldSpace(v)
        end
    end
    if mv.Magnitude <= 0.01 then
        if UserInputService:IsKeyDown(Enum.KeyCode.W) then mv = mv + cam.CFrame.LookVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.EterniumState) then mv = mv - cam.CFrame.LookVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.A) then mv = mv - cam.CFrame.RightVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.D) then mv = mv + cam.CFrame.RightVector end
    end
    if mv.Magnitude <= 0.01 then
        local hum = getLocalHumanoid()
        if hum and hum.MoveDirection.Magnitude > 0.05 then
            mv = hum.MoveDirection
        end
    end
    if UserInputService:IsKeyDown(Enum.KeyCode.Space)
        or UserInputService:IsKeyDown(Enum.KeyCode.ButtonA)
        or (EterniumState.flyUpUntil and tick() < EterniumState.flyUpUntil) then
        mv = mv + Vector3.yAxis
    end
    if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) or UserInputService:IsKeyDown(Enum.KeyCode.ButtonB) then
        mv = mv - Vector3.yAxis
    end
    return mv
end

local function roleFromCache(p)
    local i = EterniumState.roleCache[p.Name]
    return i and i.Role or nil
end
local function hasTool(parent, name)
    if not parent then return false end
    for _, t in ipairs(parent:GetChildren()) do
        if t:IsA("Tool") and t.Name:lower():find(name, 1, true) then return true end
    end
    return false
end
local function scanRole(p)
    local c = p.Character
    local bp = p:FindFirstChildOfClass("Backpack")
    if hasTool(c, "knife") or hasTool(bp, "knife") then return "Murderer" end
    if hasTool(c, "gun") or hasTool(bp, "gun") then return "Sheriff" end
    return nil
end
local function getRole(p)
    local cached = roleFromCache(p)
    if cached then return cached end
    local scanned = scanRole(p)
    if scanned then
        EterniumState.roleCache[p.Name] = { Role = scanned, Dead = false }
        return scanned
    end
    return "Innocent"
end
local function isMurderer(p)
    if not p or p == LocalPlayer or not p.Parent then return false end
    local cached = EterniumState.roleCache[p.Name]
    if cached and cached.Dead then return false end
    if cached and cached.Role == "Murderer" then return true end
    local c = p.Character
    local bp = p:FindFirstChildOfClass("Backpack")
    return hasTool(c, "knife") or hasTool(bp, "knife")
end
local function getMurderer()
    local now = tick()
    local c = EterniumState.murdererCache.plr
    if c and c.Parent and c.Character and (now - EterniumState.murdererCache.time) < 0.15 then return c end
    local found = nil
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and isMurderer(p) then found = p; break end
    end
    EterniumState.murdererCache.plr = found
    EterniumState.murdererCache.time = now
    return found
end
local function getSheriff()
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and getRole(p) == "Sheriff" then return p end
    end
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer then
            local c = p.Character
            local bp = p:FindFirstChildOfClass("Backpack")
            if hasTool(c, "gun") or hasTool(bp, "gun") then return p end
        end
    end
    return nil
end
local function isLocalSheriff()
    if roleFromCache(LocalPlayer) == "Sheriff" then return true end
    local c = LocalPlayer.Character
    local bp = LocalPlayer:FindFirstChildOfClass("Backpack")
    return hasTool(c, "gun") or hasTool(bp, "gun")
end
local function isLocalMurderer()
    if roleFromCache(LocalPlayer) == "Murderer" then return true end
    local c = LocalPlayer.Character
    local bp = LocalPlayer:FindFirstChildOfClass("Backpack")
    return hasTool(c, "knife") or hasTool(bp, "knife")
end
local function localKnife()
    local c = LocalPlayer.Character
    if not c then return nil end
    for _, t in ipairs(c:GetChildren()) do
        if t:IsA("Tool") and t.Name:lower():find("knife", 1, true) then return t end
    end
    return nil
end
local function targetPart(char)
    if not char then return nil end
    if EterniumAimSettings.Bone == "Head" then return char:FindFirstChild("Head") end
    return char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso") or char:FindFirstChild("HumanoidRootPart")
end
local function gunOrigin()
    local c = LocalPlayer.Character
    if not c then return nil end
    local h = c:FindFirstChild("HumanoidRootPart")
    if not h then return nil end
    local att = h:FindFirstChild("GunRaycastAttachment")
    return att and att.WorldCFrame or h.CFrame
end
local function equippedGun()
    local c = LocalPlayer.Character
    if not c then return nil end
    for _, t in ipairs(c:GetChildren()) do
        if t:IsA("Tool") and t.Name:lower():find("gun", 1, true) then return t end
    end
    local bp = LocalPlayer:FindFirstChildOfClass("Backpack")
    if bp then
        for _, t in ipairs(bp:GetChildren()) do
            if t:IsA("Tool") and t.Name:lower():find("gun", 1, true) then
                local h = getLocalHumanoid()
                if h then pcall(function() h:EquipTool(t) end); task.wait(0.1) end
                return c:FindFirstChild(t.Name)
            end
        end
    end
    return nil
end
local function shootRemote(gun)
    if not gun then return nil end
    local direct = gun:FindFirstChild("Shoot")
    if direct and (direct:IsA("RemoteEvent") or direct:IsA("RemoteFunction")) then
        return direct
    end
    for _, name in ipairs({ "ShootGun", "Shoot" }) do
        local found = gun:FindFirstChild(name, true)
        if found and (found:IsA("RemoteFunction") or found:IsA("RemoteEvent")) then
            return found
        end
    end
    return nil
end
local function predict(part, shooterPart)
    if not part then return nil end
    local ok, ping = pcall(function() return LocalPlayer:GetNetworkPing() end)
    if not ok or not ping then ping = 0.05 end
    local relativeVel = part.AssemblyLinearVelocity
    if shooterPart then
        relativeVel = relativeVel - shooterPart.AssemblyLinearVelocity
    end
    return part.Position + relativeVel * (ping * 1.15)
end
local function charFromPart(part)
    local cur = part
    while cur and cur ~= workspace do
        if cur:IsA("Model") then
            local p = Players:GetPlayerFromCharacter(cur)
            if p then return p end
        end
        cur = cur.Parent
    end
    return nil
end
local function pathHit(from, to, tChar)
    local dir = to - from
    local dist = dir.Magnitude
    if dist < 0.5 then return "clear" end
    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    local ignore = { workspace.CurrentCamera }
    if LocalPlayer.Character then table.insert(ignore, LocalPlayer.Character) end
    if tChar then
        for _, part in ipairs(tChar:GetDescendants()) do
            if part:IsA("Accessory") or part:IsA("Accoutrement") then
                table.insert(ignore, part)
            end
        end
    end
    params.FilterDescendantsInstances = ignore
    params.IgnoreWater = true
    local res = workspace:Raycast(from, dir.Unit * (dist + 1), params)
    if not res then return "clear" end
    if tChar and (res.Instance:IsDescendantOf(tChar) or res.Instance == tChar) then return "target" end
    local hp = charFromPart(res.Instance)
    if hp and hp ~= LocalPlayer and getRole(hp) ~= "Murderer" then return "innocent" end
    return "wall"
end
local function canShoot(from, to, tChar)
    local hit = pathHit(from, to, tChar)
    if hit == "innocent" then return false end
    if not EterniumAimSettings.WallCheck then return true end
    return hit ~= "wall"
end
local function fireAt(part, plr, throughWalls)
    if plr and not isMurderer(plr) then return false end
    local gun = equippedGun()
    if not gun then return false end
    local rem = shootRemote(gun)
    if not rem then return false end
    local my = getRootPart()
    if not my then return false end
    local aim = predict(part, my) or part.Position
    if rem:IsA("RemoteFunction") then
        local ok = pcall(function() rem:InvokeServer(1, aim, "AH") end)
        return ok
    end
    local origin
    if throughWalls then
        origin = CFrame.new(part.Position + Vector3.new(0, 3, 0), part.Position)
    else
        origin = gunOrigin() or my.CFrame
        if not canShoot(my.Position, part.Position, plr and plr.Character) then return false end
    end
    return pcall(function() rem:FireServer(origin, CFrame.new(aim)) end)
end
local function throwKnifeAt(target)
    local knife = localKnife()
    if not knife then return false end
    local my = getRootPart()
    local tp = target.Character and target.Character:FindFirstChild("HumanoidRootPart")
    if not my or not tp then return false end
    if not canShoot(my.Position, tp.Position, target.Character) then return false end
    local ev = knife:FindFirstChild("Events")
    local throw = ev and (ev:FindFirstChild("KnifeThrown") or ev:FindFirstChild("Throw")) or knife:FindFirstChild("Throw")
    local pred = tp.Position + tp.AssemblyLinearVelocity * 0.3
    local from = CFrame.new(my.Position + Vector3.new(0, 2, 0))
    if throw and throw:IsA("RemoteEvent") then
        return pcall(function() throw:FireServer(from, CFrame.new(pred)) end)
    elseif throw and throw:IsA("RemoteFunction") then
        return pcall(function() throw:InvokeServer(from, CFrame.new(pred)) end)
    end
    return false
end
local function nearestVictim()
    local my = getRootPart()
    if not my then return nil end
    local best, bd = nil, math.huge
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character then
            local h = p.Character:FindFirstChild("HumanoidRootPart")
            if h then
                local d = (my.Position - h.Position).Magnitude
                if d < bd then bd = d; best = p end
            end
        end
    end
    return best, bd
end
local function killAllAura()
    local knife = localKnife()
    if not knife then
        local bp = LocalPlayer:FindFirstChildOfClass("Backpack")
        if bp then
            for _, t in ipairs(bp:GetChildren()) do
                if t:IsA("Tool") and t.Name:lower():find("knife", 1, true) then
                    local h = getLocalHumanoid()
                    if h then pcall(function() h:EquipTool(t) end) end
                    task.wait(0.3)
                    knife = localKnife()
                    break
                end
            end
        end
    end
    if not knife then return false end
    local ev = knife:FindFirstChild("Events")
    if not ev then return false end
    local stab = ev:FindFirstChild("KnifeStabbed")
    local touch = ev:FindFirstChild("HandleTouched")
    if not stab or not touch then return false end
    local saved = {}
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character then
            local h = p.Character:FindFirstChild("HumanoidRootPart")
            if h then
                saved[p] = { size = h.Size, trans = h.Transparency, coll = h.CanCollide }
                h.Size = Vector3.new(60, 60, 60)
                h.Transparency = 1
                h.CanCollide = false
            end
        end
    end
    local start = tick()
    task.spawn(function()
        while tick() - start < 5 do
            pcall(function() stab:FireServer() end)
            for _, p in ipairs(Players:GetPlayers()) do
                if p ~= LocalPlayer and p.Character then
                    local ph = p.Character:FindFirstChildOfClass("Humanoid")
                    if ph and ph.Health > 0 then
                        for _, part in ipairs(p.Character:GetChildren()) do
                            if part:IsA("BasePart") then pcall(function() touch:FireServer(part) end) end
                        end
                    end
                end
            end
            task.wait(0.03)
        end
        for p, data in pairs(saved) do
            if p.Character then
                local h = p.Character:FindFirstChild("HumanoidRootPart")
                if h then
                    h.Size = data.size
                    h.Transparency = data.trans
                    h.CanCollide = data.coll
                end
            end
        end
    end)
    return true
end

pcall(function()
    EterniumState.oldNamecall = hookmetamethod(game, "__namecall", newcclosure(function(self, ...)
        if EterniumMiscSettings.SilentAim and not checkcaller() and typeof(self) == "Instance" then
            local method = getnamecallmethod()
            local targetRemote = (method == "FireServer" and self.Name == "Shoot")
                or (method == "InvokeServer" and (self.Name == "ShootGun" or self.Name == "Shoot"))
            if targetRemote then
                local m = getMurderer()
                if m and m.Character then
                    local tp = targetPart(m.Character)
                    local my = getRootPart()
                    if tp and my and canShoot(my.Position, tp.Position, m.Character) then
                        local args = table.pack(...)
                        local pred = predict(tp, my)
                        if pred and args.n >= 2 then
                            if method == "FireServer" then
                                args[2] = CFrame.new(pred)
                            else
                                args[2] = pred
                            end
                            return EterniumState.oldNamecall(self, table.unpack(args, 1, args.n))
                        end
                    end
                end
            end
        end
        return EterniumState.oldNamecall(self, ...)
    end))
end)

local function getFade()
    local rem = ReplicatedStorage:FindFirstChild("Remotes")
    if not rem then return nil end
    local gp = rem:FindFirstChild("Gameplay")
    if not gp then return nil end
    return gp:FindFirstChild("Fade")
end
local function clearHL(p)
    if EterniumState.highlights[p] then EterniumState.highlights[p]:Destroy(); EterniumState.highlights[p] = nil end
    if EterniumState.tags[p] then
        if EterniumState.tags[p].bb and EterniumState.tags[p].bb.Parent then EterniumState.tags[p].bb:Destroy() end
        if EterniumState.tags[p].box and EterniumState.tags[p].box.Parent then EterniumState.tags[p].box:Destroy() end
        EterniumState.tags[p] = nil
    end
end
local function clearAllHL()
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer then clearHL(p) end
    end
end

local function findGunDrop()
    for _, o in ipairs(workspace:GetChildren()) do
        if o:IsA("BasePart") and o.Name:lower():find("gundrop") then return o end
        if o:IsA("Model") then
            local f = o:FindFirstChild("GunDrop", true)
            if f and f:IsA("BasePart") then return f end
        end
    end
    return workspace:FindFirstChild("GunDrop", true)
end
local function applyGunESP()
    if not EterniumESPSettings.Gun then
        if EterniumState.gunHL and EterniumState.gunHL.Parent then EterniumState.gunHL:Destroy() end
        EterniumState.gunHL = nil
        if EterniumState.gunBB and EterniumState.gunBB.Parent then EterniumState.gunBB:Destroy() end
        EterniumState.gunBB = nil
        return
    end
    local g = findGunDrop()
    if not g then
        if EterniumState.gunHL and EterniumState.gunHL.Parent then EterniumState.gunHL:Destroy() end
        EterniumState.gunHL = nil
        if EterniumState.gunBB and EterniumState.gunBB.Parent then EterniumState.gunBB:Destroy() end
        EterniumState.gunBB = nil
        return
    end
    if not EterniumState.gunHL or not EterniumState.gunHL.Parent or EterniumState.gunHL.Parent ~= g then
        if EterniumState.gunHL then EterniumState.gunHL:Destroy() end
        local h = Instance.new("Highlight")
        h.FillColor = Color3.fromRGB(255, 200, 0)
        h.FillTransparency = 0.3
        h.OutlineTransparency = 1
        h.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
        h.Parent = g
        EterniumState.gunHL = h
    end
    if not EterniumState.gunBB or not EterniumState.gunBB.Parent or EterniumState.gunBB.Parent ~= g then
        if EterniumState.gunBB then EterniumState.gunBB:Destroy() end
        local bb = Instance.new("BillboardGui")
        bb.Size = UDim2.new(0, 160, 0, 24)
        bb.StudsOffset = Vector3.new(0, 3, 0)
        bb.AlwaysOnTop = true
        bb.Adornee = g
        bb.Parent = g
        local lbl = Instance.new("TextLabel")
        lbl.Size = UDim2.new(1, 0, 1, 0)
        lbl.BackgroundTransparency = 1
        lbl.Text = "Gun dropped here!"
        lbl.TextColor3 = Color3.fromRGB(255, 200, 0)
        lbl.Font = Enum.Font.Code
        lbl.TextSize = 13
        lbl.TextStrokeTransparency = 1
        lbl.Parent = bb
        EterniumState.gunBB = bb
    end
end

local function nameHas(obj, itemType)
    return obj and obj.Name:lower():find(itemType:lower(), 1, true) ~= nil
end
local function kindFromValue(value, isCandy)
    if value == nil then return nil end
    if isCandy then return "Candy" end
    local v = tostring(value):lower()
    if v:find("candy", 1, true) then return "Candy" end
    return "Coin"
end
local function itemKind(obj)
    if not obj then return nil end
    local candy = obj:GetAttribute("CandyID")
    local coin = obj:GetAttribute("CoinID")
    local item = obj:GetAttribute("ItemID")
    local value = candy or coin or item
    if value ~= nil then return kindFromValue(value, candy ~= nil) end
    local visual = obj:FindFirstChild("CoinVisual") or obj:FindFirstChild("CandyVisual")
    if visual then
        local c2 = visual:GetAttribute("CandyID")
        local c1 = visual:GetAttribute("CoinID")
        local v2 = c2 or c1
        if v2 ~= nil then return kindFromValue(v2, c2 ~= nil) end
    end
    if nameHas(obj, "candy") then return "Candy" end
    if nameHas(obj, "coin") then return "Coin" end
    local parent = obj.Parent
    if parent and (parent:IsA("Model") or parent:IsA("Folder")) then
        if nameHas(parent, "candy") then return "Candy" end
        if nameHas(parent, "coin") then return "Coin" end
    end
    return nil
end
local function isTargetItem(obj, itemType)
    if not obj or not itemType then return false end
    if not obj:IsA("BasePart") then return false end
    return itemKind(obj) == itemType
end
local function typeMatches(typ, farmType)
    if not typ then return true end
    if EterniumState.farm.coinId and typ == EterniumState.farm.coinId then return true end
    if typ == farmType then return true end
    local t = tostring(typ):lower()
    if farmType == "Candy" then return t:find("candy") ~= nil end
    if farmType == "Coin" then return t:find("candy") == nil end
    return true
end

local function findTargetContainer(itemType)
    if EterniumState.farm.container and EterniumState.farm.container.Parent then
        return EterniumState.farm.container
    end
    EterniumState.farm.container = nil
    local now = tick()
    if now - EterniumState.farm.containerCheck < 1 then return nil end
    EterniumState.farm.containerCheck = now
    local namesToCheck = { "CoinContainer", "CandyContainer", "ItemContainer", "CandyBagContainer" }
    for _, name in ipairs(namesToCheck) do
        local direct = workspace:FindFirstChild(name)
        if direct then
            EterniumState.farm.container = direct
            return direct
        end
    end
    for _, obj in ipairs(workspace:GetChildren()) do
        if obj:IsA("Model") or obj:IsA("Folder") then
            for _, name in ipairs(namesToCheck) do
                local c = obj:FindFirstChild(name)
                if c then
                    EterniumState.farm.container = c
                    return c
                end
            end
        end
    end
    for _, obj in ipairs(workspace:GetDescendants()) do
        if obj.Name == "CoinContainer" or obj.Name == "CandyContainer" or obj.Name == "ItemContainer" then
            EterniumState.farm.container = obj
            return obj
        end
    end
    if itemType == "Candy" then
        for _, obj in ipairs(workspace:GetDescendants()) do
            if obj:IsA("Model") and obj.Name:lower():find("candy") then
                for _, child in ipairs(obj:GetChildren()) do
                    if child:IsA("BasePart") then
                        EterniumState.farm.container = obj
                        return obj
                    end
                end
            end
        end
    end
    if itemType == "Coin" then
        for _, obj in ipairs(workspace:GetDescendants()) do
            if obj:IsA("Model") and obj.Name:lower():find("coin") then
                for _, child in ipairs(obj:GetChildren()) do
                    if child:IsA("BasePart") then
                        EterniumState.farm.container = obj
                        return obj
                    end
                end
            end
        end
    end
    return nil
end

local function isItemCollectible(item, itemType)
    if not item or not itemType then return false end
    if not isTargetItem(item, itemType) then return false end
    if not item.CanTouch then return false end
    if itemType == "Coin" and item.Transparency ~= 1 then return false end
    return item:FindFirstChild("TouchInterest") ~= nil or item:FindFirstChild("TouchTransmitter") ~= nil
end

local function coinDone(coin)
    return coin ~= nil and EterniumState.farm.done[coin] ~= nil
end
local function markCoinDone(coin)
    if coin then EterniumState.farm.done[coin] = true end
end
local function clearDone()
    EterniumState.farm.done = setmetatable({}, { __mode = "k" })
end
local function findNearestItem(container, itemType)
    if not container or not itemType then return nil, math.huge end
    local hrp = getRootPart()
    if not hrp then return nil, math.huge end
    local best, bd = nil, math.huge
    for _, item in ipairs(container:GetDescendants()) do
        if isItemCollectible(item, itemType) and not coinDone(item) then
            local d = (hrp.Position - item.Position).Magnitude
            if d < bd then bd = d; best = item end
        end
    end
    return best, bd
end

local function isTouchItem(item)
    return item and (item:FindFirstChild("TouchInterest") or item:FindFirstChild("TouchTransmitter")) ~= nil
end
local function countItems(container, itemType)
    if not container or not itemType then return 0, 0 end
    local total, collectible = 0, 0
    for _, item in ipairs(container:GetDescendants()) do
        if isTargetItem(item, itemType) and isTouchItem(item) then
            total = total + 1
            if isItemCollectible(item, itemType) then collectible = collectible + 1 end
        end
    end
    return total, collectible
end

local function clearItemHL(itemType)
    if not EterniumState.itemHLs[itemType] then return end
    for _, hl in ipairs(EterniumState.itemHLs[itemType]) do
        if hl.Parent then hl:Destroy() end
    end
    EterniumState.itemHLs[itemType] = {}
end

local function applyItemESP(itemType)
    local isEnabled = itemType == "Coin" and EterniumESPSettings.Coin
    local color = EterniumESPSettings.CoinColor
    if not isEnabled then
        clearItemHL(itemType)
        return
    end
    local container = findTargetContainer(itemType)
    if not container then
        clearItemHL(itemType)
        return
    end
    for _, item in ipairs(container:GetDescendants()) do
        if isTargetItem(item, itemType) then
            local hl = item:FindFirstChild("ESP_HL")
            if not hl then
                hl = Instance.new("Highlight")
                hl.Name = "ESP_HL"
                hl.Adornee = item
                hl.FillTransparency = 0.3
                hl.OutlineTransparency = 0
                hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                hl.Parent = item
                table.insert(EterniumState.itemHLs[itemType], hl)
            end
            hl.FillColor = color
            hl.OutlineColor = color
        end
    end
end

local function applyRoles(data)
    if type(data) ~= "table" then return end
    for name, info in pairs(data) do
        if type(info) == "table" and info.Role then
            EterniumState.roleCache[name] = { Role = info.Role, Dead = info.Dead or false }
        end
    end
    refreshESP()
end
local function hookFade()
    if EterniumState.fadeConn then EterniumState.fadeConn:Disconnect(); EterniumState.fadeConn = nil end
    local ev = getFade()
    if not ev then return end
    EterniumState.fadeConn = ev.OnClientEvent:Connect(function(...)
        EterniumState.roleCache = {}
        EterniumState.murdererCache.plr = nil
        EterniumState.murdererCache.time = 0
        EterniumState.roundActive = true
        for _, arg in ipairs({ ... }) do
            if type(arg) == "table" then applyRoles(arg) end
        end
        refreshESP()
    end)
end
hookFade()
task.spawn(function()
    while not eterniumClosing do
        task.wait(3)
        if not EterniumState.fadeConn or not getFade() then hookFade() end
    end
end)

local function applyESP(plr)
    if plr == LocalPlayer then return end
    local char = plr.Character
    if not char then clearHL(plr); return end
    if not EterniumState.roundActive then clearHL(plr); return end
    local cached = EterniumState.roleCache[plr.Name]
    if cached and cached.Dead then clearHL(plr); return end
    local role = getRole(plr)
    local col = ROLE_COLORS[role] or ROLE_COLORS.Innocent
    if EterniumESPSettings.PlayerESP and EterniumESPSettings.PlayerESPRoles[role] then
        local hl = EterniumState.highlights[plr]
        if not hl or not hl.Parent or hl.Parent ~= char then
            if hl then hl:Destroy() end
            hl = Instance.new("Highlight")
            hl.Name = "PlayerHighlight"
            hl.FillTransparency = 0.5
            hl.OutlineTransparency = 0
            hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
            hl.Parent = char
            EterniumState.highlights[plr] = hl
        end
        hl.FillColor = col
        hl.OutlineColor = col
    elseif EterniumState.highlights[plr] then
        EterniumState.highlights[plr]:Destroy()
        EterniumState.highlights[plr] = nil
    end
    if EterniumESPSettings.NameESP and EterniumESPSettings.NameRoles[role] then
        local tag = EterniumState.tags[plr]
        local head = char:FindFirstChild("Head")
        local hrp = char:FindFirstChild("HumanoidRootPart")
        if head and hrp then
            if not tag or not tag.bb or not tag.bb.Parent then
                if tag then
                    if tag.bb then tag.bb:Destroy() end
                    if tag.box then tag.box:Destroy() end
                end
                tag = {}
                local bb = Instance.new("BillboardGui")
                bb.Name = "NameESP"
                bb.AlwaysOnTop = true
                bb.Size = UDim2.new(0, 200, 0, 80)
                bb.StudsOffset = Vector3.new(0, 2, 0)
                bb.Parent = head
                local frame = Instance.new("Frame")
                frame.Name = "AvatarFrame"
                frame.BackgroundColor3 = Color3.new(1, 1, 1)
                frame.Size = UDim2.new(0, 40, 0, 40)
                frame.Position = UDim2.new(0.5, -20, 0, 0)
                frame.BorderSizePixel = 2
                frame.Parent = bb
                local fc = Instance.new("UICorner")
                fc.CornerRadius = UDim.new(1, 0)
                fc.Parent = frame
                local img = Instance.new("ImageLabel")
                img.Name = "Avatar"
                img.BackgroundTransparency = 1
                img.Size = UDim2.new(1, 0, 1, 0)
                img.Parent = frame
                local ic = Instance.new("UICorner")
                ic.CornerRadius = UDim.new(1, 0)
                ic.Parent = img
                local lbl = Instance.new("TextLabel")
                lbl.Name = "NameLabel"
                lbl.BackgroundTransparency = 1
                lbl.Size = UDim2.new(0, 200, 0, 20)
                lbl.Position = UDim2.new(0, 0, 0, 45)
                lbl.Font = Enum.Font.GothamBold
                lbl.TextSize = 14
                lbl.TextStrokeTransparency = 0
                lbl.TextStrokeColor3 = Color3.new(0, 0, 0)
                lbl.Parent = bb
                tag.bb = bb
                tag.lbl = lbl
                tag.frame = frame
                tag.img = img
                tag.box = nil
                tag.thumb = false
                EterniumState.tags[plr] = tag
                task.spawn(function()
                    local ok, url = pcall(function()
                        return Players:GetUserThumbnailAsync(plr.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size150x150)
                    end)
                    if ok and url and tag.img then
                        tag.img.Image = url
                        tag.thumb = true
                    end
                end)
            end
            if tag.lbl then
                if EterniumESPSettings.DisplayName then
                    tag.lbl.Text = plr.DisplayName
                elseif EterniumESPSettings.Username then
                    tag.lbl.Text = plr.Name
                else
                    tag.lbl.Text = ""
                end
                tag.lbl.TextColor3 = col
            end
            if tag.frame then
                tag.frame.Visible = EterniumESPSettings.Avatar
                tag.frame.BorderColor3 = col
            end
            if EterniumESPSettings.Box2D then
                if not tag.box or not tag.box.Parent then
                    local box = Instance.new("BillboardGui")
                    box.Name = "Box2D"
                    box.AlwaysOnTop = true
                    box.Size = UDim2.new(4, 0, 5, 0)
                    box.Parent = hrp
                    local bf = Instance.new("Frame")
                    bf.Name = "BoxFrame"
                    bf.BackgroundTransparency = 1
                    bf.Size = UDim2.new(1, 0, 1, 0)
                    bf.BorderSizePixel = 2
                    bf.Parent = box
                    local bs = Instance.new("UIStroke")
                    bs.Name = "Stroke"
                    bs.Thickness = 2
                    bs.Parent = bf
                    tag.box = box
                end
                local bf = tag.box:FindFirstChild("BoxFrame")
                if bf then
                    local bs = bf:FindFirstChild("Stroke")
                    if bs then bs.Color = col end
                end
            elseif tag.box then
                tag.box:Destroy()
                tag.box = nil
            end
        end
    elseif EterniumState.tags[plr] then
        if EterniumState.tags[plr].bb then EterniumState.tags[plr].bb:Destroy() end
        if EterniumState.tags[plr].box then EterniumState.tags[plr].box:Destroy() end
        EterniumState.tags[plr] = nil
    end
end
function refreshESP()
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer then applyESP(p) end
    end
    applyGunESP()
    applyItemESP("Coin")
end

local function resetRound()
    EterniumState.roundActive = false
    EterniumState.roleCache = {}
    EterniumState.murdererCache.plr = nil
    EterniumState.murdererCache.time = 0
    EterniumState.farm.collected = 0
    EterniumState.farm.total = 0
    EterniumState.farm.allDone = false
    EterniumState.farm.seen = false
    EterniumState.farm.coinId = nil
    EterniumState.farm.bagBusy = false
    EterniumState.farm.container = nil
    EterniumState.farm.containerCheck = 0
    clearDone()
    stopFarming()
    clearAllHL()
    refreshESP()
end

local function setupRoundListeners()
    local rem = ReplicatedStorage:FindFirstChild("Remotes")
    if not rem then return end
    local gp = rem:FindFirstChild("Gameplay")
    if not gp then return end
    local roundEnd = gp:FindFirstChild("RoundEndFade")
    if roundEnd then
        roundEnd.OnClientEvent:Connect(function()
            EterniumState.roundActive = false
            EterniumState.roleCache = {}
            EterniumState.murdererCache.plr = nil
            EterniumState.murdererCache.time = 0
            EterniumState.farm.collected = 0
            EterniumState.farm.total = 0
            EterniumState.farm.allDone = false
            EterniumState.farm.seen = false
            EterniumState.farm.coinId = nil
            EterniumState.farm.bagBusy = false
            EterniumState.farm.container = nil
            EterniumState.farm.containerCheck = 0
            clearDone()
            stopFarming()
            clearAllHL()
            refreshESP()
        end)
    end
    local roundStart = gp:FindFirstChild("RoundStart")
    if roundStart then
        roundStart.OnClientEvent:Connect(function()
            EterniumState.roundActive = true
            EterniumState.farm.collected = 0
            EterniumState.farm.total = 0
            EterniumState.farm.allDone = false
            EterniumState.farm.seen = false
            EterniumState.farm.coinId = nil
            EterniumState.farm.bagBusy = false
            EterniumState.farm.container = nil
            EterniumState.farm.containerCheck = 0
            clearDone()
            task.wait(0.5)
            refreshESP()
        end)
    end
    local coinEvent = gp:FindFirstChild("CoinCollected")
    if coinEvent then
        coinEvent.OnClientEvent:Connect(function(typ, collected, total)
            if EterniumFarmSettings.On and typeMatches(typ, EterniumFarmSettings.Type or "Coin") then
                EterniumState.farm.collected = tonumber(collected) or EterniumState.farm.collected
                EterniumState.farm.total = tonumber(total) or EterniumState.farm.total
                if EterniumState.farm.total > 0 and EterniumState.farm.collected >= EterniumState.farm.total and not EterniumState.farm.allDone then
                    EterniumState.farm.allDone = true
                    stopFarming()
                end
            end
        end)
    end
end

local function findMap()
    for _, obj in ipairs(workspace:GetChildren()) do
        if obj:GetAttribute("MapID") then return obj end
    end
    return nil
end

task.spawn(function()
    local noMapTime = 0
    while not eterniumClosing do
        task.wait(0.5)
        local hasMap = findMap() ~= nil
        if hasMap then
            noMapTime = 0
            if not EterniumState.roundActive then
                for _, p in ipairs(Players:GetPlayers()) do
                    if scanRole(p) then
                        EterniumState.roundActive = true
                        break
                    end
                end
            end
        else
            noMapTime = noMapTime + 0.5
            if noMapTime >= 1 and EterniumState.roundActive then
                resetRound()
            end
        end
    end
end)

task.spawn(function()
    while not eterniumClosing do
        task.wait(1.5)
        if EterniumState.roundActive then
            local changed = false
            for _, p in ipairs(Players:GetPlayers()) do
                local cached = EterniumState.roleCache[p.Name]
                if not cached or not cached.Role then
                    local scanned = scanRole(p)
                    if scanned then
                        EterniumState.roleCache[p.Name] = { Role = scanned, Dead = false }
                        changed = true
                    end
                end
            end
            if changed then refreshESP() end
        end
    end
end)

local function bindPlayerRoles(p)
    local function onToolChange()
        task.wait(0.05)
        if not EterniumState.roundActive then return end
        local scanned = scanRole(p)
        if scanned then
            EterniumState.roleCache[p.Name] = { Role = scanned, Dead = false }
            refreshESP()
        end
    end
    local function bindChar(char)
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then
            hum.Died:Connect(function()
                EterniumState.roleCache[p.Name] = nil
                if EterniumState.murdererCache.plr == p then
                    EterniumState.murdererCache.plr = nil
                    EterniumState.murdererCache.time = 0
                end
                clearHL(p)
            end)
        end
        char.ChildAdded:Connect(function(child)
            if child:IsA("Tool") then onToolChange() end
        end)
    end
    p.CharacterAdded:Connect(bindChar)
    if p.Character then bindChar(p.Character) end
    local function bindBp(bp)
        bp.ChildAdded:Connect(function(child)
            if child:IsA("Tool") then onToolChange() end
        end)
    end
    local bp = p:FindFirstChildOfClass("Backpack")
    if bp then bindBp(bp) end
    p.ChildAdded:Connect(function(child)
        if child:IsA("Backpack") then bindBp(child) end
    end)
end

local function clearBeam()
    for _, seg in ipairs(EterniumState.beamSegs) do
        if seg.beam then seg.beam:Destroy() end
        if seg.a then seg.a:Destroy() end
        if seg.b then seg.b:Destroy() end
        if seg.p0 then seg.p0:Destroy() end
        if seg.p1 then seg.p1:Destroy() end
    end
    EterniumState.beamSegs = {}
end
local function beamSeg()
    local p0 = Instance.new("Part")
    p0.Size = Vector3.new(0.1, 0.1, 0.1)
    p0.Transparency = 1
    p0.CanCollide = false
    p0.Anchored = true
    p0.Massless = true
    p0.Parent = workspace
    local p1 = Instance.new("Part")
    p1.Size = Vector3.new(0.1, 0.1, 0.1)
    p1.Transparency = 1
    p1.CanCollide = false
    p1.Anchored = true
    p1.Massless = true
    p1.Parent = workspace
    local a = Instance.new("Attachment")
    a.Parent = p0
    local b = Instance.new("Attachment")
    b.Parent = p1
    local beam = Instance.new("Beam")
    beam.Attachment0 = a
    beam.Attachment1 = b
    beam.FaceCamera = true
    beam.Width0 = 0.15
    beam.Width1 = 0.15
    beam.Transparency = NumberSequence.new(0.2)
    beam.LightEmission = 1
    beam.Parent = p0
    return { beam = beam, a = a, b = b, p0 = p0, p1 = p1 }
end
local function beamPath(from, to, tChar)
    local pts = { from }
    local cur = from
    for _ = 1, 14 do
        local diff = to - cur
        if diff.Magnitude < 1 then break end
        local params = RaycastParams.new()
        params.FilterType = Enum.RaycastFilterType.Exclude
        local ignore = { workspace.CurrentCamera }
        if LocalPlayer.Character then table.insert(ignore, LocalPlayer.Character) end
        params.FilterDescendantsInstances = ignore
        params.IgnoreWater = true
        local res = workspace:Raycast(cur, diff, params)
        if not res then table.insert(pts, to); break end
        if tChar and (res.Instance:IsDescendantOf(tChar) or res.Instance == tChar) then table.insert(pts, to); break end
        local hp = charFromPart(res.Instance)
        if hp and hp ~= LocalPlayer and getRole(hp) == "Murderer" then table.insert(pts, to); break end
        local hit = res.Position
        local nrm = res.Normal
        local trav = hit - cur
        if trav.Magnitude < 0.1 then table.insert(pts, to); break end
        local perp = nrm:Cross(Vector3.yAxis)
        if perp.Magnitude < 0.01 then perp = nrm:Cross(Vector3.xAxis) end
        perp = perp.Unit
        local sa = hit + perp * 3
        local sb = hit - perp * 3
        local pick = ((sa - to).Magnitude < (sb - to).Magnitude) and sa or sb
        pick = pick + trav.Unit * 0.5
        if (pick - cur).Magnitude < 0.5 then pick = cur + trav.Unit end
        table.insert(pts, pick)
        cur = pick
    end
    if (pts[#pts] - to).Magnitude > 1 then table.insert(pts, to) end
    return pts
end
local function updateBeam()
    if not EterniumESPSettings.Beam then
        if #EterniumState.beamSegs > 0 then clearBeam() end
        return
    end
    local my = getRootPart()
    local m = getMurderer()
    if not my or not m or not m.Character then clearBeam(); return end
    local tp = targetPart(m.Character)
    if not tp then clearBeam(); return end
    local pts = beamPath(my.Position, tp.Position, m.Character)
    local need = #pts - 1
    if need < 1 then clearBeam(); return end
    while #EterniumState.beamSegs < need do table.insert(EterniumState.beamSegs, beamSeg()) end
    while #EterniumState.beamSegs > need do
        local seg = table.remove(EterniumState.beamSegs)
        seg.beam:Destroy(); seg.a:Destroy(); seg.b:Destroy(); seg.p0:Destroy(); seg.p1:Destroy()
    end
    local hit = pathHit(my.Position, tp.Position, m.Character)
    local col
    if hit == "clear" or hit == "target" then col = Color3.fromRGB(0, 255, 100)
    elseif hit == "innocent" then col = Color3.fromRGB(255, 130, 0)
    else col = Color3.fromRGB(255, 50, 50) end
    for i = 1, need do
        local seg = EterniumState.beamSegs[i]
        seg.p0.CFrame = CFrame.new(pts[i])
        seg.p1.CFrame = CFrame.new(pts[i + 1])
        seg.beam.Color = ColorSequence.new(col)
    end
end
local function beamLoop()
    if EterniumState.beamConn then return end
    EterniumState.beamConn = RunService.Heartbeat:Connect(function()
        local now = tick()
        if now - EterniumState.beamTick < 0.033 then return end
        EterniumState.beamTick = now
        updateBeam()
    end)
end
local function beamStop()
    if EterniumState.beamConn then EterniumState.beamConn:Disconnect(); EterniumState.beamConn = nil end
    clearBeam()
end

local AURA_ASSETS = {
    starlight = "rbxassetid://134645216613107",
    heavenly = "rbxassetid://139300897520961",
    ribbon = "rbxassetid://132069507632161",
    sakura = "rbxassetid://81755778619404",
    angel = "rbxassetid://97658130917593",
    wind = "rbxassetid://80694081850877",
    flow = "rbxassetid://119913533725648",
    star = "rbxassetid://73754563740680",
}
task.spawn(function()
    for name, id in pairs(AURA_ASSETS) do
        local ok, obj = pcall(function() return game:GetObjects(id)[1] end)
        if ok and obj then EterniumState.auraAssets[name] = obj end
    end
end)
local function clearAuras()
    for _, part in ipairs(EterniumState.auraParts) do pcall(function() part:Destroy() end) end
    EterniumState.auraParts = {}
end
local function applyAuras()
    clearAuras()
    if not EterniumVisualSettings.AuraOn then return end
    local char = LocalPlayer.Character
    if not char then return end
    local count = 0
    for _ in pairs(EterniumVisualSettings.AuraSel) do count = count + 1 end
    if count == 0 then return end
    for name in pairs(EterniumVisualSettings.AuraSel) do
        local asset = EterniumState.auraAssets[name]
        if asset then
            local clone = asset:Clone()
            for _, part in ipairs(clone:GetChildren()) do
                local target = char:FindFirstChild(part.Name)
                if target then
                    for _, child in ipairs(part:GetChildren()) do
                        local c = child:Clone()
                        c.Parent = target
                        table.insert(EterniumState.auraParts, c)
                    end
                end
            end
            clone:Destroy()
        end
    end
end

local function applyForceField()
    local char = LocalPlayer.Character
    if not char then return end
    if not EterniumVisualSettings.ForceField then
        for part, data in pairs(EterniumState.ffOrig) do
            if part and part.Parent then
                part.Material = data.mat
                part.Color = data.col
            end
        end
        EterniumState.ffOrig = {}
        return
    end
    for _, part in ipairs(char:GetDescendants()) do
        if part:IsA("BasePart") or part:IsA("MeshPart") then
            local insideTool = false
            local par = part.Parent
            while par and par ~= char do
                if par:IsA("Tool") then insideTool = true; break end
                par = par.Parent
            end
            if not insideTool then
                if not EterniumState.ffOrig[part] then
                    EterniumState.ffOrig[part] = { mat = part.Material, col = part.Color }
                end
                part.Material = Enum.Material.ForceField
                part.Color = EterniumVisualSettings.ForceFieldColor
            end
        end
    end
end

local function applyChinaHat()
    for _, part in ipairs(EterniumState.hatParts) do pcall(function() part:Destroy() end) end
    EterniumState.hatParts = {}
    if not EterniumVisualSettings.ChinaHat then return end
    local char = LocalPlayer.Character
    if not char then return end
    local head = char:FindFirstChild("Head")
    if not head then return end
    local hat = Instance.new("Part")
    hat.Name = "ChinaHat"
    hat.Size = Vector3.new(1, 1, 1)
    hat.Color = EterniumVisualSettings.ChinaHatColor
    hat.Material = Enum.Material.Neon
    hat.Transparency = 0.2
    hat.CanCollide = false
    hat.Anchored = false
    hat.Parent = char
    table.insert(EterniumState.hatParts, hat)
    local mesh = Instance.new("SpecialMesh")
    mesh.MeshType = Enum.MeshType.FileMesh
    mesh.MeshId = "rbxassetid://1033714"
    mesh.Scale = Vector3.new(1.7, 1.1, 1.7)
    mesh.Parent = hat
    table.insert(EterniumState.hatParts, mesh)
    local weld = Instance.new("Weld")
    weld.Part0 = head
    weld.Part1 = hat
    weld.C0 = CFrame.new(0, 0.9, 0)
    weld.Parent = hat
    table.insert(EterniumState.hatParts, weld)
    local light = Instance.new("PointLight")
    light.Color = EterniumVisualSettings.ChinaHatColor
    light.Brightness = 1
    light.Range = 12
    light.Shadows = true
    light.Parent = hat
    table.insert(EterniumState.hatParts, light)
end

local function disconnectHeadlessTracking()
    if EterniumState.headlessCharacterConnection then
        pcall(function() EterniumState.headlessCharacterConnection:Disconnect() end)
        EterniumState.headlessCharacterConnection = nil
    end
    EterniumState.headlessCharacter = nil
    for object, record in pairs(EterniumState.headlessOriginals) do
        if record.connections then
            for _, connection in pairs(record.connections) do
                if connection then
                    pcall(function() connection:Disconnect() end)
                end
            end
        end
        if object and object.Parent and record.values then
            for property, original in pairs(record.values) do
                pcall(function() object[property] = original end)
            end
        end
        EterniumState.headlessOriginals[object] = nil
    end
end

local function stopAccessoryRemoval(restore)
    local state = EterniumState.accessoryRemoval
    if state.connection then
        pcall(function() state.connection:Disconnect() end)
        state.connection = nil
    end
    for accessory, record in pairs(state.detached) do
        if restore and accessory and accessory.Parent == nil then
            local parent = record.parent
            local canRestore = parent ~= nil and parent.Parent ~= nil
            if canRestore then
                pcall(function() accessory.Parent = parent end)
            end
        end
        state.detached[accessory] = nil
    end
    state.character = nil
end

local function detachCharacterAccessory(accessory, character)
    if not accessory or not character or not accessory.Parent then return end
    if not (accessory:IsA("Accessory") or accessory:IsA("Accoutrement")) then return end
    if not accessory:IsDescendantOf(character) then return end
    local state = EterniumState.accessoryRemoval
    if state.detached[accessory] then return end
    local originalParent = accessory.Parent
    state.detached[accessory] = { parent = originalParent }
    pcall(function() accessory.Parent = nil end)
end

local function startAccessoryRemoval(character)
    if not EterniumVisualSettings.RemoveAccessories or not character then return end
    local state = EterniumState.accessoryRemoval
    if state.character ~= character then
        stopAccessoryRemoval(false)
        state.character = character
    end
    if not state.connection then
        state.connection = character.DescendantAdded:Connect(function(object)
            if EterniumVisualSettings.RemoveAccessories and state.character == character then
                detachCharacterAccessory(object, character)
            end
        end)
    end
    for _, object in ipairs(character:GetDescendants()) do
        detachCharacterAccessory(object, character)
    end
end

local function trackHeadlessProperty(object, property)
    if not object or not object.Parent then return end
    local record = EterniumState.headlessOriginals[object]
    if not record then
        record = { values = {}, connections = {} }
        EterniumState.headlessOriginals[object] = record
    end
    if record.values[property] == nil then
        local ok, original = pcall(function() return object[property] end)
        if not ok then return end
        record.values[property] = original
    end
    if not record.connections[property] then
        local ok, connection = pcall(function()
            return object:GetPropertyChangedSignal(property):Connect(function()
                if EterniumVisualSettings.Headless and object.Parent then
                    pcall(function()
                        if object[property] ~= 1 then object[property] = 1 end
                    end)
                end
            end)
        end)
        if ok then record.connections[property] = connection end
    end
    pcall(function()
        if object[property] ~= 1 then object[property] = 1 end
    end)
end

local function hideHeadlessPart(head)
    if not head or not head:IsA("BasePart") then return end
    trackHeadlessProperty(head, "Transparency")
    trackHeadlessProperty(head, "LocalTransparencyModifier")
    for _, object in ipairs(head:GetDescendants()) do
        if object:IsA("Decal") or object:IsA("Texture") then
            trackHeadlessProperty(object, "Transparency")
        end
    end
end

local function applyHeadless()
    if not EterniumVisualSettings.Headless then
        disconnectHeadlessTracking()
        return true
    end

    local character = LocalPlayer.Character
    if not character then return false end

    if EterniumState.headlessCharacter ~= character then
        disconnectHeadlessTracking()
        EterniumState.headlessCharacter = character
    end

    local headCount = 0
    for _, object in ipairs(character:GetDescendants()) do
        if object:IsA("BasePart") and object.Name == "Head" then
            hideHeadlessPart(object)
            headCount += 1
        end
    end

    if not EterniumState.headlessCharacterConnection then
        EterniumState.headlessCharacterConnection = character.DescendantAdded:Connect(function(object)
            if not EterniumVisualSettings.Headless or not object then return end
            if object:IsA("BasePart") and object.Name == "Head" then
                hideHeadlessPart(object)
                return
            end
            if object:IsA("Decal") or object:IsA("Texture") then
                local ancestor = object.Parent
                while ancestor and ancestor ~= character do
                    if ancestor:IsA("BasePart") and ancestor.Name == "Head" then
                        trackHeadlessProperty(object, "Transparency")
                        break
                    end
                    ancestor = ancestor.Parent
                end
            end
        end)
    end

    return headCount > 0
end

local KORBLOX_ASSET_ID = 139607718
local KORBLOX_R15_PARTS = {
    { name = "RightUpperLeg", bodyPart = Enum.BodyPartR15.RightUpperLeg },
    { name = "RightLowerLeg", bodyPart = Enum.BodyPartR15.RightLowerLeg },
    { name = "RightFoot", bodyPart = Enum.BodyPartR15.RightFoot },
}
local korbloxAssetRoots

local function getKorbloxDescendants(roots)
    local descendants = {}
    for _, root in ipairs(roots) do
        table.insert(descendants, root)
        for _, object in ipairs(root:GetDescendants()) do
            table.insert(descendants, object)
        end
    end
    return descendants
end

local function findKorbloxFolder(roots, names)
    for _, object in ipairs(getKorbloxDescendants(roots)) do
        if (object:IsA("Folder") or object:IsA("Model")) and names[object.Name] then
            return object
        end
    end
end

local function findKorbloxCharacterMesh(roots)
    for _, object in ipairs(getKorbloxDescendants(roots)) do
        if object:IsA("CharacterMesh") and object.BodyPart == Enum.BodyPart.RightLeg then
            return object
        end
    end
end

local function findKorbloxSpecialMesh(roots)
    for _, object in ipairs(getKorbloxDescendants(roots)) do
        if object:IsA("SpecialMesh") then return object end
    end
end

local function findKorbloxMeshPart(roots)
    for _, object in ipairs(getKorbloxDescendants(roots)) do
        if object:IsA("MeshPart") then return object end
    end
end

local function findKorbloxBodyPart(roots, partName)
    local normalized = partName:lower():gsub("[^%w]", "")
    for _, object in ipairs(getKorbloxDescendants(roots)) do
        if object:IsA("BasePart") then
            local name = object.Name:lower():gsub("[^%w]", "")
            if name == normalized then return object end
        end
    end
end

local function loadKorbloxAsset()
    if korbloxAssetRoots then return korbloxAssetRoots end
    local ok, objects = pcall(function()
        return game:GetObjects("rbxassetid://" .. KORBLOX_ASSET_ID)
    end)
    if not ok then return nil, tostring(objects) end
    if type(objects) ~= "table" or #objects == 0 then
        return nil, "Roblox did not return the Korblox asset."
    end
    korbloxAssetRoots = objects
    return korbloxAssetRoots
end

local function newKorbloxState()
    return {
        character = nil,
        humanoid = nil,
        kind = nil,
        applied = false,
        r6Created = {},
        r6Detached = {},
        r15Originals = {},
        r15Replacements = {},
        r6Target = nil,
        r6TargetLocalTransparency = nil,
    }
end

local function restoreKorblox()
    local state = EterniumState.korbloxState
    local character = state and state.character
    local restoreFailed = false

    if state and state.kind == "R15" then
        if state.humanoid and state.humanoid.Parent and character and character.Parent then
            for _, entry in ipairs(KORBLOX_R15_PARTS) do
                local original = state.r15Originals[entry.name]
                if original then
                    local ok, restored = pcall(function()
                        return state.humanoid:ReplaceBodyPartR15(entry.bodyPart, original)
                    end)

                    if ok and restored then
                        local replacement = state.r15Replacements[entry.name]
                        if replacement and replacement ~= original then
                            pcall(function()
                                if replacement.Parent then
                                    replacement:Destroy()
                                end
                            end)
                        end
                        state.r15Originals[entry.name] = nil
                        state.r15Replacements[entry.name] = nil
                    else
                        restoreFailed = true
                    end
                end
            end
        else
            for _, original in pairs(state.r15Originals) do
                if original then pcall(function() original:Destroy() end) end
            end
        end
    elseif state and state.kind == "R6" then
        for _, object in ipairs(state.r6Created) do
            if object then pcall(function() object:Destroy() end) end
        end
        for _, entry in ipairs(state.r6Detached) do
            if entry.object and entry.parent then
                pcall(function() entry.object.Parent = entry.parent end)
            end
        end
        if state.r6Target and state.r6Target.Parent and state.r6TargetLocalTransparency ~= nil then
            pcall(function()
                state.r6Target.LocalTransparencyModifier = state.r6TargetLocalTransparency
            end)
        end
    end

    if restoreFailed then
        state.applied = false
        return false
    end

    EterniumState.korbloxState = newKorbloxState()
    return true
end

local function applyKorbloxR6(character, roots, state)
    local folder = findKorbloxFolder(roots, { R6 = true })
    local sources = folder and { folder } or roots
    local characterMesh = findKorbloxCharacterMesh(sources)

    if characterMesh then
        for _, object in ipairs(character:GetChildren()) do
            if object:IsA("CharacterMesh") and object.BodyPart == Enum.BodyPart.RightLeg then
                table.insert(state.r6Detached, { object = object, parent = object.Parent })
                object.Parent = nil
            end
        end
        local replacement = characterMesh:Clone()
        replacement.Parent = character
        table.insert(state.r6Created, replacement)
        return true
    end

    local specialMesh = findKorbloxSpecialMesh(sources)
    if specialMesh then
        local meshId = tonumber(tostring(specialMesh.MeshId):match("%d+"))
        local textureId = tonumber(tostring(specialMesh.TextureId):match("%d+")) or 0
        if meshId and meshId > 0 then
            local replacement = Instance.new("CharacterMesh")
            replacement.BodyPart = Enum.BodyPart.RightLeg
            replacement.MeshId = meshId
            replacement.BaseTextureId = textureId
            replacement.Parent = character
            table.insert(state.r6Created, replacement)
            return true
        end
    end

    local source = findKorbloxMeshPart(sources)
    local target = character:FindFirstChild("Right Leg") or character:FindFirstChild("RightLeg")
    if source and target and target:IsA("BasePart") then
        local replacement = source:Clone()
        replacement.Name = "KorbloxVisual_RightLeg"
        replacement.CFrame = target.CFrame
        replacement.Anchored = false
        replacement.CanCollide = false
        replacement.CanTouch = false
        replacement.CanQuery = false
        replacement.Massless = true
        replacement.Parent = character
        local weld = Instance.new("WeldConstraint")
        weld.Part0 = target
        weld.Part1 = replacement
        weld.Parent = replacement
        state.r6Target = target
        state.r6TargetLocalTransparency = target.LocalTransparencyModifier
        target.LocalTransparencyModifier = 1
        table.insert(state.r6Created, replacement)
        return true
    end
    return false
end

local function applyKorbloxR15(character, humanoid, roots, state)
    local fixed = findKorbloxFolder(roots, { R15Fixed = true })
    if not fixed then
        fixed = findKorbloxFolder(roots, { R15 = true })
    end
    local artistIntent = findKorbloxFolder(roots, { R15ArtistIntent = true })
    local sources = {}

    for _, entry in ipairs(KORBLOX_R15_PARTS) do
        sources[entry.name] = fixed and findKorbloxBodyPart({ fixed }, entry.name) or nil
        if not sources[entry.name] and artistIntent then
            sources[entry.name] = findKorbloxBodyPart({ artistIntent }, entry.name)
        end
    end

    local count = 0
    for _, entry in ipairs(KORBLOX_R15_PARTS) do
        local source = sources[entry.name]
        local original = character:FindFirstChild(entry.name)
        if source and original and original:IsA("BasePart") then
            local originalBackup = original:Clone()
            originalBackup.Name = entry.name
            originalBackup.Parent = nil

            local replacement = source:Clone()
            replacement.Name = entry.name
            replacement.Anchored = false
            replacement.CanCollide = false
            replacement.CanTouch = false
            replacement.CanQuery = false
            replacement.Massless = true
            replacement.CFrame = original.CFrame

            local ok, result = pcall(function()
                return humanoid:ReplaceBodyPartR15(entry.bodyPart, replacement)
            end)

            if ok and result then
                state.r15Originals[entry.name] = originalBackup
                state.r15Replacements[entry.name] = replacement
                count += 1
            else
                pcall(function() originalBackup:Destroy() end)
                pcall(function() replacement:Destroy() end)
            end
        end
    end
    return count == #KORBLOX_R15_PARTS
end

local function applyKorblox()
    EterniumState.korbloxToken += 1
    local token = EterniumState.korbloxToken

    if not EterniumVisualSettings.Korblox then
        local restored = restoreKorblox()
        if not restored and not eterniumClosing then
            EterniumUI:Notify({ Title = "Korblox", Content = "Could not restore every original R15 leg part. Reset your character and try again.", Style = "Error", Duration = 5 })
        end
        return
    end

    local character = LocalPlayer.Character
    if not character then
        EterniumUI:Notify({ Title = "Korblox", Content = "Your character is not ready yet.", Style = "Warning", Duration = 3 })
        return
    end
    if EterniumState.korbloxState.character == character and EterniumState.korbloxState.applied then return end
    if EterniumState.korbloxState.character == character
        and EterniumState.korbloxState.kind == "R15"
        and next(EterniumState.korbloxState.r15Originals) ~= nil then
        if not restoreKorblox() then
            EterniumUI:Notify({ Title = "Korblox", Content = "Could not restore the previous R15 leg parts. Reset your character and try again.", Style = "Error", Duration = 5 })
            return
        end
    end
    if EterniumState.korbloxState.character and EterniumState.korbloxState.character ~= character then
        restoreKorblox()
    end

    task.spawn(function()
        local humanoid = character:FindFirstChildOfClass("Humanoid") or character:WaitForChild("Humanoid", 10)
        if token ~= EterniumState.korbloxToken or not EterniumVisualSettings.Korblox or LocalPlayer.Character ~= character then return end
        if not humanoid then
            EterniumUI:Notify({ Title = "Korblox", Content = "Could not find your character's humanoid.", Style = "Error", Duration = 4 })
            return
        end

        local roots, assetError = loadKorbloxAsset()
        if token ~= EterniumState.korbloxToken or not EterniumVisualSettings.Korblox or LocalPlayer.Character ~= character then return end
        if not roots then
            EterniumUI:Notify({ Title = "Korblox", Content = "Could not load asset 139607718. " .. tostring(assetError or "Asset unavailable."), Style = "Error", Duration = 5 })
            return
        end

        local state = newKorbloxState()
        state.character = character
        state.humanoid = humanoid
        state.kind = humanoid.RigType == Enum.HumanoidRigType.R6 and "R6" or "R15"
        EterniumState.korbloxState = state

        local applyOk, success = pcall(function()
            if humanoid.RigType == Enum.HumanoidRigType.R6 then
                return applyKorbloxR6(character, roots, state)
            elseif humanoid.RigType == Enum.HumanoidRigType.R15 then
                return applyKorbloxR15(character, humanoid, roots, state)
            end
            return false
        end)

        if token ~= EterniumState.korbloxToken or not EterniumVisualSettings.Korblox then
            restoreKorblox()
            return
        end

        if applyOk and success then
            state.applied = true
            EterniumUI:Notify({ Title = "Korblox", Content = state.kind .. " Korblox applied.", Style = "Success", Duration = 3 })
        else
            restoreKorblox()
            local message = applyOk and (state.kind .. " Korblox parts were not found in the asset.") or tostring(success)
            EterniumUI:Notify({ Title = "Korblox", Content = "Could not apply Korblox. " .. message, Style = "Error", Duration = 5 })
        end
    end)
end

local function setupKillEffect()
    for _, c in ipairs(EterniumState.killConns) do
        if c then c:Disconnect() end
    end
    EterniumState.killConns = {}
    if not EterniumVisualSettings.KillEffect then return end
    local function onDeath(victim, victimChar)
        if victim == LocalPlayer then return end
        if not isLocalMurderer() and not isLocalSheriff() then return end
        local hrp = victimChar and victimChar:FindFirstChild("HumanoidRootPart")
        if not hrp then return end
        local clone = victimChar:Clone()
        local cloneHrp = clone:FindFirstChild("HumanoidRootPart")
        if cloneHrp then cloneHrp.Transparency = 1 end
        for _, part in ipairs(clone:GetDescendants()) do
            if part:IsA("BasePart") or part:IsA("MeshPart") then
                if part.Name ~= "HumanoidRootPart" then
                    part.Anchored = true
                    part.CanCollide = false
                    part.Material = Enum.Material.Neon
                    part.Color = EterniumVisualSettings.KillEffectColor
                    part.Transparency = 0
                    if part:IsA("MeshPart") then part.TextureID = "" end
                end
            elseif part:IsA("Decal") or part:IsA("Texture") then
                part:Destroy()
            elseif part:IsA("Script") or part:IsA("LocalScript") or part:IsA("ModuleScript") then
                part:Destroy()
            elseif part:IsA("Humanoid") or part:IsA("Tool") then
                part:Destroy()
            end
        end
        for _, w in ipairs(clone:GetDescendants()) do
            if w:IsA("Weld") or w:IsA("Motor6D") then w:Destroy() end
        end
        for _, part in ipairs(clone:GetDescendants()) do
            if part:IsA("BasePart") or part:IsA("MeshPart") then part.Anchored = true end
        end
        pcall(function() clone:SetPrimaryPartCFrame(hrp.CFrame) end)
        clone.Parent = workspace
        task.spawn(function()
            for i = 1, 60 do
                task.wait(2 / 60)
                for _, part in ipairs(clone:GetDescendants()) do
                    if part:IsA("BasePart") or part:IsA("MeshPart") then
                        part.Transparency = math.min(1, part.Transparency + 1 / 60)
                    end
                end
            end
            clone:Destroy()
        end)
    end
    local function bindChar(plr, char)
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then
            table.insert(EterniumState.killConns, hum.Died:Connect(function() onDeath(plr, char) end))
        end
    end
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer then
            if plr.Character then bindChar(plr, plr.Character) end
            table.insert(EterniumState.killConns, plr.CharacterAdded:Connect(function(char)
                task.wait(0.3)
                if EterniumVisualSettings.KillEffect then bindChar(plr, char) end
            end))
        end
    end
    table.insert(EterniumState.killConns, Players.PlayerAdded:Connect(function(plr)
        table.insert(EterniumState.killConns, plr.CharacterAdded:Connect(function(char)
            task.wait(0.3)
            if EterniumVisualSettings.KillEffect then bindChar(plr, char) end
        end))
    end))
end

local function applyRTX()
    for _, obj in ipairs(Lighting:GetChildren()) do
        if obj.Name:find("RTX Shaders") then obj:Destroy() end
    end
    if not EterniumVisualSettings.RTX then
        if EterniumState.rtxOrig then
            Lighting.Brightness = EterniumState.rtxOrig.Brightness
            Lighting.ColorShift_Bottom = EterniumState.rtxOrig.ColorShift_Bottom
            Lighting.ColorShift_Top = EterniumState.rtxOrig.ColorShift_Top
            Lighting.OutdoorAmbient = EterniumState.rtxOrig.OutdoorAmbient
            Lighting.ClockTime = EterniumState.rtxOrig.ClockTime
            Lighting.FogColor = EterniumState.rtxOrig.FogColor
            Lighting.FogEnd = EterniumState.rtxOrig.FogEnd
            Lighting.FogStart = EterniumState.rtxOrig.FogStart
            Lighting.ExposureCompensation = EterniumState.rtxOrig.ExposureCompensation
            Lighting.ShadowSoftness = EterniumState.rtxOrig.ShadowSoftness
            Lighting.Ambient = EterniumState.rtxOrig.Ambient
            EterniumState.rtxOrig = nil
        end
        return
    end
    if not EterniumState.rtxOrig then
        EterniumState.rtxOrig = {
            Brightness = Lighting.Brightness,
            ColorShift_Bottom = Lighting.ColorShift_Bottom,
            ColorShift_Top = Lighting.ColorShift_Top,
            OutdoorAmbient = Lighting.OutdoorAmbient,
            ClockTime = Lighting.ClockTime,
            FogColor = Lighting.FogColor,
            FogEnd = Lighting.FogEnd,
            FogStart = Lighting.FogStart,
            ExposureCompensation = Lighting.ExposureCompensation,
            ShadowSoftness = Lighting.ShadowSoftness,
            Ambient = Lighting.Ambient,
        }
    end
    local bloom = Instance.new("BloomEffect")
    bloom.Name = "Bloom (RTX Shaders)"
    bloom.Intensity = 0.1
    bloom.Threshold = 0
    bloom.Size = 100
    bloom.Parent = Lighting
    local tropic = Instance.new("Sky")
    tropic.Name = "Tropic (RTX Shaders)"
    tropic.SkyboxUp = "http://www.roblox.com/asset/?id=169210149"
    tropic.SkyboxLf = "http://www.roblox.com/asset/?id=169210133"
    tropic.SkyboxBk = "http://www.roblox.com/asset/?id=169210090"
    tropic.SkyboxFt = "http://www.roblox.com/asset/?id=169210121"
    tropic.StarCount = 100
    tropic.SkyboxDn = "http://www.roblox.com/asset/?id=169210108"
    tropic.SkyboxRt = "http://www.roblox.com/asset/?id=169210143"
    tropic.Parent = bloom
    local sunset = Instance.new("Sky")
    sunset.Name = "Sunset (RTX Shaders)"
    sunset.SkyboxUp = "rbxassetid://323493360"
    sunset.SkyboxLf = "rbxassetid://323494252"
    sunset.SkyboxBk = "rbxassetid://323494035"
    sunset.SkyboxFt = "rbxassetid://323494130"
    sunset.SkyboxDn = "rbxassetid://323494368"
    sunset.SunAngularSize = 14
    sunset.SkyboxRt = "rbxassetid://323494067"
    sunset.Parent = Lighting
    Lighting.Brightness = 2.14
    Lighting.ColorShift_Bottom = Color3.fromRGB(11, 0, 20)
    Lighting.ColorShift_Top = Color3.fromRGB(240, 127, 14)
    Lighting.OutdoorAmbient = Color3.fromRGB(34, 0, 49)
    Lighting.ClockTime = 6.7
    Lighting.FogColor = Color3.fromRGB(94, 76, 106)
    Lighting.FogEnd = 1000
    Lighting.FogStart = 0
    Lighting.ExposureCompensation = 0.24
    Lighting.ShadowSoftness = 0
    Lighting.Ambient = Color3.fromRGB(59, 33, 27)
end

local SKYBOXES = {
    Sunset = { Bk = "http://www.roblox.com/asset/?id=458016711", Dn = "http://www.roblox.com/asset/?id=458016826", Ft = "http://www.roblox.com/asset/?id=458016532", Lf = "http://www.roblox.com/asset/?id=458016655", Rt = "http://www.roblox.com/asset/?id=458016782", Up = "http://www.roblox.com/asset/?id=458016792" },
    Night = { Bk = "rbxassetid://48020371", Dn = "rbxassetid://48020144", Ft = "rbxassetid://48020234", Lf = "rbxassetid://48020211", Rt = "rbxassetid://48020254", Up = "rbxassetid://48020383" },
    Minecraft = { Bk = "rbxassetid://1876545003", Dn = "rbxassetid://1876544331", Ft = "rbxassetid://1876542941", Lf = "rbxassetid://1876543392", Rt = "rbxassetid://1876543764", Up = "rbxassetid://1876544642" },
    Evening = { Bk = "http://www.roblox.com/asset/?id=7950569153", Dn = "http://www.roblox.com/asset/?id=7950570785", Ft = "http://www.roblox.com/asset/?id=7950572449", Lf = "http://www.roblox.com/asset/?id=7950573918", Rt = "http://www.roblox.com/asset/?id=7950575055", Up = "http://www.roblox.com/asset/?id=7950627627" },
    Purple = { Bk = "rbxassetid://159454299", Dn = "rbxassetid://159454296", Ft = "rbxassetid://159454293", Lf = "rbxassetid://159454286", Rt = "rbxassetid://159454300", Up = "rbxassetid://159454288" },
    Pink = { Bk = "rbxassetid://271042516", Dn = "rbxassetid://271077243", Ft = "rbxassetid://271042556", Lf = "rbxassetid://271042310", Rt = "rbxassetid://271042467", Up = "rbxassetid://271077958" },
    Chill = { Bk = "rbxassetid://5084575798", Dn = "rbxassetid://5084575916", Ft = "rbxassetid://5103949679", Lf = "rbxassetid://5103948542", Rt = "rbxassetid://5103948784", Up = "rbxassetid://5084576400" },
}
local function applySky()
    local sky = Lighting:FindFirstChildOfClass("Sky")
    if EterniumVisualSettings.SkyOn then
        if not EterniumState.skyOrig then
            if sky then
                EterniumState.skyOrig = { Bk = sky.SkyboxBk, Dn = sky.SkyboxDn, Ft = sky.SkyboxFt, Lf = sky.SkyboxLf, Rt = sky.SkyboxRt, Up = sky.SkyboxUp }
            end
        end
        if not sky then
            sky = Instance.new("Sky")
            sky.Parent = Lighting
            EterniumState.skyCreated = sky
        end
        local data = SKYBOXES[EterniumVisualSettings.SkyType]
        if data then
            sky.SkyboxBk = data.Bk
            sky.SkyboxDn = data.Dn
            sky.SkyboxFt = data.Ft
            sky.SkyboxLf = data.Lf
            sky.SkyboxRt = data.Rt
            sky.SkyboxUp = data.Up
        end
    else
        if EterniumState.skyCreated and EterniumState.skyCreated.Parent then
            EterniumState.skyCreated:Destroy()
        elseif EterniumState.skyOrig and sky then
            sky.SkyboxBk = EterniumState.skyOrig.Bk
            sky.SkyboxDn = EterniumState.skyOrig.Dn
            sky.SkyboxFt = EterniumState.skyOrig.Ft
            sky.SkyboxLf = EterniumState.skyOrig.Lf
            sky.SkyboxRt = EterniumState.skyOrig.Rt
            sky.SkyboxUp = EterniumState.skyOrig.Up
        end
        EterniumState.skyCreated = nil
        EterniumState.skyOrig = nil
    end
end

local WEATHER_CONFIGS = {
    Rain = { BaseRate = 1500, Texture = "rbxassetid://1822883048", Speed = NumberRange.new(120, 180), Lifetime = NumberRange.new(2.5, 3.5), Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.8), NumberSequenceKeypoint.new(0.5, 0.9), NumberSequenceKeypoint.new(1, 0.7) }), SpreadAngle = Vector2.new(12, 12), Acceleration = Vector3.new(0, -30, 0), Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.1), NumberSequenceKeypoint.new(0.7, 0.3), NumberSequenceKeypoint.new(1, 1) }), EmissionDirection = Enum.NormalId.Bottom, LightEmission = 0.3, LightInfluence = 0.4 },
    Snow = { BaseRate = 150, Texture = "rbxassetid://605668174", SpreadAngle = Vector2.new(40, 40), Speed = NumberRange.new(8, 20), Lifetime = NumberRange.new(12, 18), Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.6), NumberSequenceKeypoint.new(0.5, 0.9), NumberSequenceKeypoint.new(1, 0.7) }), Rotation = NumberRange.new(-180, 180), RotSpeed = NumberRange.new(-60, 60), Acceleration = Vector3.new(0, -6, 0), Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.15), NumberSequenceKeypoint.new(0.8, 0.4), NumberSequenceKeypoint.new(1, 1) }), EmissionDirection = Enum.NormalId.Bottom, LightEmission = 0.4, LightInfluence = 0.3 },
    LightRain = { BaseRate = 600, Texture = "rbxasset://textures/particles/sparkles_main.dds", Speed = NumberRange.new(70, 110), Lifetime = NumberRange.new(3, 4), Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.35), NumberSequenceKeypoint.new(0.5, 0.4), NumberSequenceKeypoint.new(1, 0.3) }), SpreadAngle = Vector2.new(8, 8), Acceleration = Vector3.new(0, -18, 0), Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(0.7, 0.5), NumberSequenceKeypoint.new(1, 1) }), EmissionDirection = Enum.NormalId.Bottom, LightEmission = 0.5, LightInfluence = 0.3 },
}
local function applyWeather()
    if EterniumState.weatherPart then EterniumState.weatherPart:Destroy(); EterniumState.weatherPart = nil end
    if EterniumState.weatherEmitter then EterniumState.weatherEmitter:Destroy(); EterniumState.weatherEmitter = nil end
    if EterniumState.weatherConn then EterniumState.weatherConn:Disconnect(); EterniumState.weatherConn = nil end
    if not EterniumVisualSettings.WeatherOn then return end
    local part = Instance.new("Part")
    part.Size = Vector3.new(200, 1, 200)
    part.CanCollide = false
    part.Massless = true
    part.CastShadow = false
    part.Transparency = 1
    part.Anchored = true
    part.Name = "WeatherPart"
    part.Parent = workspace
    EterniumState.weatherPart = part
    local cfg = WEATHER_CONFIGS[EterniumVisualSettings.WeatherType]
    if not cfg then return end
    local emitter = Instance.new("ParticleEmitter")
    emitter.Parent = part
    emitter.Color = ColorSequence.new(EterniumVisualSettings.WeatherColor)
    emitter.Rate = cfg.BaseRate * EterniumVisualSettings.WeatherIntensity
    emitter.LightEmission = 0
    emitter.ZOffset = -1
    for k, v in pairs(cfg) do
        if k ~= "BaseRate" then
            pcall(function() emitter[k] = v end)
        end
    end
    EterniumState.weatherEmitter = emitter
    EterniumState.weatherConn = RunService.Heartbeat:Connect(function()
        if not EterniumState.weatherPart or not EterniumState.weatherPart.Parent then return end
        local hrp = getRootPart()
        local cam = workspace.CurrentCamera
        if hrp then
            EterniumState.weatherPart.CFrame = CFrame.new(hrp.Position.X, hrp.Position.Y + 50, hrp.Position.Z)
        elseif cam then
            EterniumState.weatherPart.CFrame = cam.CFrame * CFrame.new(0, 50, 0)
        end
    end)
end

local function applyCrosshair()
    for _, l in ipairs(EterniumState.crossLines) do pcall(function() l:Remove() end) end
    for _, o in ipairs(EterniumState.crossOutlines) do pcall(function() o:Remove() end) end
    EterniumState.crossLines = {}
    EterniumState.crossOutlines = {}
    if EterniumState.crossConn then EterniumState.crossConn:Disconnect(); EterniumState.crossConn = nil end
    if not EterniumVisualSettings.Crosshair then
        UserInputService.MouseIconEnabled = true
        return
    end
    local hasDrawing = pcall(function() return Drawing.new("Line") end)
    for _, l in ipairs(EterniumState.crossLines) do pcall(function() l:Remove() end) end
    EterniumState.crossLines = {}
    if not hasDrawing then
        EterniumUI:Notify({ Title = "Visuals", Content = "Crosshair needs Drawing API support.", Style = "Warning", Duration = 3 })
        EterniumVisualSettings.Crosshair = false
        UserInputService.MouseIconEnabled = true
        return
    end
    UserInputService.MouseIconEnabled = false
    for i = 1, 4 do
        local outline = Drawing.new("Line")
        outline.Thickness = 3
        outline.Color = Color3.fromRGB(0, 0, 0)
        outline.Transparency = 1
        outline.Visible = true
        table.insert(EterniumState.crossOutlines, outline)
        local line = Drawing.new("Line")
        line.Thickness = 1.5
        line.Color = EterniumVisualSettings.CrosshairColor
        line.Transparency = 1
        line.Visible = true
        table.insert(EterniumState.crossLines, line)
    end
    EterniumState.crossConn = RunService.RenderStepped:Connect(function()
        if not EterniumVisualSettings.Crosshair or #EterniumState.crossLines < 4 then return end
        local mouse = UserInputService:GetMouseLocation()
        EterniumState.crossRot = EterniumState.crossRot + math.rad(2)
        if EterniumState.crossRot >= math.pi * 2 then EterniumState.crossRot = 0 end
        local gap = 6
        local size = 12
        local dirs = {
            { from = Vector2.new(0, -gap - size), to = Vector2.new(0, -gap) },
            { from = Vector2.new(0, gap), to = Vector2.new(0, gap + size) },
            { from = Vector2.new(-gap - size, 0), to = Vector2.new(-gap, 0) },
            { from = Vector2.new(gap, 0), to = Vector2.new(gap + size, 0) },
        }
        local cosR = math.cos(EterniumState.crossRot)
        local sinR = math.sin(EterniumState.crossRot)
        for i = 1, 4 do
            local ff = dirs[i].from + mouse
            local tt = dirs[i].to + mouse
            local rf = Vector2.new(mouse.X + (ff.X - mouse.X) * cosR - (ff.Y - mouse.Y) * sinR, mouse.Y + (ff.X - mouse.X) * sinR + (ff.Y - mouse.Y) * cosR)
            local rt = Vector2.new(mouse.X + (tt.X - mouse.X) * cosR - (tt.Y - mouse.Y) * sinR, mouse.Y + (tt.X - mouse.X) * sinR + (tt.Y - mouse.Y) * cosR)
            if EterniumState.crossOutlines[i] then
                EterniumState.crossOutlines[i].From = rf
                EterniumState.crossOutlines[i].To = rt
            end
            if EterniumState.crossLines[i] then
                EterniumState.crossLines[i].From = rf
                EterniumState.crossLines[i].To = rt
            end
        end
    end)
end

local function stopToolSpin()
    if EterniumState.spinConn then EterniumState.spinConn:Disconnect(); EterniumState.spinConn = nil end
    local char = LocalPlayer.Character
    if char then
        local tool = char:FindFirstChildOfClass("Tool")
        if tool and EterniumState.spinGrip then
            tool.Grip = EterniumState.spinGrip
            EterniumState.spinGrip = nil
        end
    end
end
local function startToolSpin()
    stopToolSpin()
    if not EterniumVisualSettings.ToolSpin then return end
    local angle = 0
    local elapsed = 0
    EterniumState.spinConn = RunService.Heartbeat:Connect(function(dt)
        local char = LocalPlayer.Character
        if not char then return end
        local tool = char:FindFirstChildOfClass("Tool")
        if not tool then return end
        if not EterniumState.spinGrip then EterniumState.spinGrip = tool.Grip end
        elapsed = elapsed + dt
        if EterniumVisualSettings.ToolSpinMode == 1 then
            angle = angle + (360 * EterniumVisualSettings.ToolSpinSpeed) * dt
            if angle >= 360 then angle = angle - 360 end
            tool.Grip = EterniumState.spinGrip * CFrame.Angles(math.rad(angle), 0, 0)
        elseif EterniumVisualSettings.ToolSpinMode == 2 then
            angle = angle - (360 * EterniumVisualSettings.ToolSpinSpeed) * dt
            if angle <= -360 then angle = angle + 360 end
            tool.Grip = EterniumState.spinGrip * CFrame.Angles(math.rad(angle), 0, 0)
        else
            local period = 2 / EterniumVisualSettings.ToolSpinSpeed
            local t = (elapsed % period) / period
            local x = 1.70158 * 1.525
            local h = t * 2
            local eased
            if h < 1 then
                eased = 0.5 * (h * h * ((x + 1) * h - x))
            else
                h = h - 2
                eased = 0.5 * (h * h * ((x + 1) * h + x) + 2)
            end
            local swing = math.sin(eased * math.pi * 2) * 180
            tool.Grip = EterniumState.spinGrip * CFrame.Angles(math.rad(swing), 0, 0)
        end
    end)
end
local function bindToolSpin(char)
    if not char then return end
    char.ChildAdded:Connect(function(child)
        if child:IsA("Tool") and EterniumVisualSettings.ToolSpin then
            EterniumState.spinGrip = nil
            task.wait(0.1)
            startToolSpin()
        end
    end)
    char.ChildRemoved:Connect(function(child)
        if child:IsA("Tool") then EterniumState.spinGrip = nil end
    end)
end

local function applyFFTools()
    local char = LocalPlayer.Character
    if not char then return end
    local tool = char:FindFirstChildOfClass("Tool")
    if not EterniumVisualSettings.FFTools then
        for part, data in pairs(EterniumState.ffToolOrig) do
            if part and part.Parent then
                part.Material = data.Material
                part.Color = data.Color
            end
        end
        EterniumState.ffToolOrig = {}
        return
    end
    if not tool then return end
    for _, part in ipairs(tool:GetDescendants()) do
        if part:IsA("BasePart") or part:IsA("MeshPart") then
            if not EterniumState.ffToolOrig[part] then
                EterniumState.ffToolOrig[part] = { Material = part.Material, Color = part.Color }
            end
            part.Material = Enum.Material.ForceField
            part.Color = EterniumVisualSettings.FFToolsColor
        end
    end
end

local TEXTURE_THEMES = {
    minecraft = {
        { "Wood", "128754006217410" }, { "WoodPlanks", "8676581022" }, { "Brick", "8139086777" }, { "Cobblestone", "17874801808" },
        { "Concrete", "9405731606" }, { "DiamondPlate", "14197861013" }, { "Fabric", "9744916443" }, { "Granite", "4714662147" },
        { "Grass", "9267183930" }, { "Ice", "11413423466" }, { "Marble", "14974016515" }, { "Metal", "14524282848" },
        { "Sand", "11119324718" }, { "Slate", "7801228489" },
    },
    playboi = {
        { "Wood", "14784281899" }, { "WoodPlanks", "14784281899" }, { "Brick", "12647798329" }, { "Cobblestone", "12647798329" },
        { "Concrete", "12647798329" }, { "DiamondPlate", "128808789797567" }, { "Fabric", "128808789797567" }, { "Granite", "4722586771" },
        { "Grass", "17303981964" }, { "Ice", "17303981964" }, { "Marble", "17303981964" }, { "Metal", "114917525242362" },
        { "Sand", "114917525242362" }, { "Slate", "114917525242362" },
    },
    icey = {
        { "Wood", "5933003775" }, { "WoodPlanks", "5933003775" }, { "Brick", "17295828838" }, { "Cobblestone", "11760888310" },
        { "Concrete", "109017797659108" }, { "DiamondPlate", "11760888310" }, { "Fabric", "140018484507153" }, { "Granite", "16833201065" },
        { "Grass", "140018484507153" }, { "Ice", "1090177976591089" }, { "Marble", "62967586" }, { "Metal", "11760888310" },
        { "Sand", "16833201065" }, { "Slate", "7397414089" },
    },
}
local function clearTextures()
    for _, obj in ipairs(EterniumState.texObjects) do pcall(function() obj:Destroy() end) end
    EterniumState.texObjects = {}
    for _, mat in ipairs(Enum.Material:GetEnumItems()) do
        pcall(function() MaterialService:SetBaseMaterialOverride(mat, "") end)
    end
end
local function applyTextures()
    clearTextures()
    if not EterniumVisualSettings.Textures then return end
    local theme = TEXTURE_THEMES[EterniumVisualSettings.TextureTheme]
    if not theme then return end
    for _, entry in ipairs(theme) do
        local matName = entry[1]
        local id = entry[2]
        if not id:find("rbxassetid://") and not id:find("http") then
            id = "rbxassetid://" .. id
        end
        pcall(function()
            local variant = Instance.new("MaterialVariant")
            variant.Name = "Texture_" .. matName
            variant.BaseMaterial = Enum.Material[matName]
            variant.ColorMap = id
            variant.NormalMap = id
            variant.RoughnessMap = id
            variant.MetalnessMap = id
            variant.StudsPerTile = 5
            variant.Parent = MaterialService
            table.insert(EterniumState.texObjects, variant)
            MaterialService:SetBaseMaterialOverride(Enum.Material[matName], variant.Name)
        end)
    end
end

local LIGHT_DEFAULTS = { Ambient = nil, FogColor = nil, ClockTime = nil }
local function startLightLoop()
    if EterniumState.lightConn then return end
    if LIGHT_DEFAULTS.Ambient == nil then
        LIGHT_DEFAULTS.Ambient = Lighting.Ambient
        LIGHT_DEFAULTS.FogColor = Lighting.FogColor
        LIGHT_DEFAULTS.ClockTime = Lighting.ClockTime
    end
    EterniumState.lightConn = RunService.Heartbeat:Connect(function()
        if not EterniumVisualSettings.LightOn then return end
        if EterniumVisualSettings.AmbientOn then Lighting.Ambient = EterniumVisualSettings.AmbientColor end
        if EterniumVisualSettings.TimeOn then Lighting.ClockTime = EterniumVisualSettings.TimeValue end
    end)
end
local function stopLightLoop()
    if EterniumState.lightConn then EterniumState.lightConn:Disconnect(); EterniumState.lightConn = nil end
    if LIGHT_DEFAULTS.Ambient then
        Lighting.Ambient = LIGHT_DEFAULTS.Ambient
        Lighting.FogColor = LIGHT_DEFAULTS.FogColor
        Lighting.ClockTime = LIGHT_DEFAULTS.ClockTime
    end
    if EterniumState.ccEffect then EterniumState.ccEffect:Destroy(); EterniumState.ccEffect = nil end
end
local function applyCC()
    if EterniumState.ccEffect then EterniumState.ccEffect:Destroy(); EterniumState.ccEffect = nil end
    if not EterniumVisualSettings.CCOn then return end
    local cc = Instance.new("ColorCorrectionEffect")
    cc.Name = "CustomColorCorrection"
    cc.Parent = Lighting
    cc.Saturation = EterniumVisualSettings.CCSat
    cc.Contrast = EterniumVisualSettings.CCCon
    cc.Brightness = EterniumVisualSettings.CCBri
    cc.Enabled = true
    EterniumState.ccEffect = cc
end

local function restoreNormalGravity()
    local hrp = getRootPart()
    if not hrp then return end
    local g = hrp:FindFirstChild("FarmGravity")
    if g then g:Destroy() end
    local p = hrp:FindFirstChild("FarmPose")
    if p then p:Destroy() end
    local att = hrp:FindFirstChild("FarmHoldAttachment")
    if att then att:Destroy() end
end
local function addFarmGravity()
    local hrp = getRootPart()
    if not hrp then return end
    restoreNormalGravity()
    local att = Instance.new("Attachment")
    att.Name = "FarmHoldAttachment"
    att.Parent = hrp
    local hold = Instance.new("LinearVelocity")
    hold.Name = "FarmGravity"
    hold.Attachment0 = att
    hold.RelativeTo = Enum.ActuatorRelativeTo.World
    hold.VelocityConstraintMode = Enum.VelocityConstraintMode.Vector
    hold.ForceLimitsEnabled = false
    hold.VectorVelocity = Vector3.zero
    hold.Parent = hrp
    local pose = Instance.new("AlignOrientation")
    pose.Name = "FarmPose"
    pose.Attachment0 = att
    pose.Mode = Enum.OrientationAlignmentMode.OneAttachment
    pose.CFrame = CFrame.Angles(math.rad(90), 0, 0)
    pose.RigidityEnabled = true
    pose.Parent = hrp
end
local function farmRestoreParts()
    if next(EterniumState.farm.orig) == nil then return end
    local char = LocalPlayer.Character
    if not char then EterniumState.farm.orig = {}; return end
    for part, data in pairs(EterniumState.farm.orig) do
        if part and part.Parent then
            part.CanCollide = data.CanCollide
            part.Massless = data.Massless
        end
    end
    EterniumState.farm.orig = {}
end
local function farmStopNoclip()
    if EterniumState.farm.noclipConn then EterniumState.farm.noclipConn:Disconnect(); EterniumState.farm.noclipConn = nil end
end
local function farmStartNoclip()
    if EterniumState.farm.noclipConn then return end
    EterniumState.farm.noclipConn = RunService.Stepped:Connect(function()
        local char = LocalPlayer.Character
        if char then
            for _, part in ipairs(char:GetDescendants()) do
                if part:IsA("BasePart") then part.CanCollide = false end
            end
        end
    end)
end

function stopFarming()
    if EterniumState.farm.holdConn then EterniumState.farm.holdConn:Disconnect(); EterniumState.farm.holdConn = nil end
    if EterniumState.farm.tween then pcall(function() EterniumState.farm.tween:Cancel() end); EterniumState.farm.tween = nil end
    farmStopNoclip()
    if not (EterniumState.farm.active or EterniumState.farm.laid) then return end
    EterniumState.farm.active = false
    farmRestoreParts()
    local hrp = getRootPart()
    if hrp and EterniumState.farm.laid then
        hrp.Velocity = Vector3.zero
        hrp.RotVelocity = Vector3.zero
        hrp.CFrame = hrp.CFrame * CFrame.Angles(math.rad(-90), 0, 0)
        hrp.CFrame = hrp.CFrame + Vector3.new(0, 2.5, 0)
    end
    EterniumState.farm.laid = false
    local hum = getLocalHumanoid()
    if hum then
        hum.PlatformStand = false
        hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
        hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
    end
    restoreNormalGravity()
end

local function startFarming()
    if EterniumState.farm.active then return end
    local hrp = getRootPart()
    local hum = getLocalHumanoid()
    if not hrp or not hum then return end
    if LocalPlayer:GetAttribute("Alive") == false then return end
    addFarmGravity()
    EterniumState.farm.orig = {}
    local char = LocalPlayer.Character
    for _, part in ipairs(char:GetDescendants()) do
        if part:IsA("BasePart") then
            EterniumState.farm.orig[part] = { CanCollide = part.CanCollide, Massless = part.Massless }
        end
    end
    hrp.CFrame = hrp.CFrame - Vector3.new(0, 2.5, 0)
    hrp.CFrame = hrp.CFrame * CFrame.Angles(math.rad(90), 0, 0)
    hum.PlatformStand = true
    hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
    hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
    EterniumState.farm.laid = true
    EterniumState.farm.active = true
end

local function farmTween(hrp, point, speed)
    if not hrp or not hrp.Parent then return false end
    if EterniumState.farm.tween then pcall(function() EterniumState.farm.tween:Cancel() end); EterniumState.farm.tween = nil end
    local pose = hrp:FindFirstChild("FarmPose")
    if pose then pose.Enabled = false end
    local target = CFrame.new(point) * CFrame.Angles(math.rad(90), 0, 0)
    local dist = (hrp.Position - point).Magnitude
    local duration = math.clamp(dist / speed, 0.12, 2.5)
    local tw = TweenService:Create(hrp, TweenInfo.new(duration, Enum.EasingStyle.Linear), { CFrame = target })
    EterniumState.farm.tween = tw
    local finished = false
    local conn = tw.Completed:Connect(function() finished = true end)
    tw:Play()
    local startedAt = os.clock()
    while not finished and os.clock() - startedAt < duration + 1 do
        RunService.Heartbeat:Wait()
    end
    conn:Disconnect()
    if EterniumState.farm.tween == tw then EterniumState.farm.tween = nil end
    if not finished then pcall(function() tw:Cancel() end) end
    if pose and pose.Parent then pose.Enabled = true end
    return finished
end

local function farmContact(hrp, item, farmType)
    if not hrp or not item or not item.Parent then return false end
    if not isItemCollectible(item, farmType) then return false end
    if (hrp.Position - item.Position).Magnitude > 6 then return false end
    local touched = pcall(function()
        firetouchinterest(hrp, item, 0)
    end)
    if not touched then return false end
    task.wait(0.12)
    pcall(function() firetouchinterest(hrp, item, 1) end)
    return true
end

task.spawn(function()
    while not eterniumClosing do
        RunService.Heartbeat:Wait()
        pcall(function()
            local farmType = EterniumFarmSettings.Type
            local alive = LocalPlayer:GetAttribute("Alive") ~= false
            if alive then
                local h = getLocalHumanoid()
                if h and h.Health <= 0 then alive = false end
            end
            if EterniumFarmSettings.On and farmType and not EterniumState.farm.allDone and alive and EterniumState.roundActive then
                local container = findTargetContainer(farmType)
                local item, dist = findNearestItem(container, farmType)
                if item and EterniumFarmSettings.On and EterniumFarmSettings.Type == farmType then
                    EterniumState.farm.seen = true
                    local vis = item:FindFirstChild("CoinVisual")
                    EterniumState.farm.coinId = item:GetAttribute("CoinID") or item:GetAttribute("CandyID")
                        or (vis and (vis:GetAttribute("CoinID") or vis:GetAttribute("CandyID")))
                        or EterniumState.farm.coinId
                    if not EterniumState.farm.active then startFarming() end
                    local hrp = getRootPart()
                    local hum = getLocalHumanoid()
                    if hrp and hum then
                        hrp.Velocity = Vector3.zero
                        hrp.RotVelocity = Vector3.zero
                        farmStartNoclip()
                        if EterniumState.farm.holdConn then EterniumState.farm.holdConn:Disconnect() end
                        EterniumState.farm.holdConn = RunService.Heartbeat:Connect(function()
                            if not EterniumFarmSettings.On or not hrp.Parent then return end
                            hrp.Velocity = Vector3.zero
                            hrp.RotVelocity = Vector3.zero
                            local g = hrp:FindFirstChild("FarmGravity")
                            if g and g:IsA("LinearVelocity") then g.VectorVelocity = Vector3.zero end
                            local h = getLocalHumanoid()
                            if h then h.PlatformStand = true end
                        end)
                        local coinPos = item.Position
                        if coinPos.Y < (workspace.FallenPartsDestroyHeight or -100) + 20 then
                            markCoinDone(item)
                        else
                            local travelY = coinPos.Y - FARM_DEPTH
                            farmTween(hrp, Vector3.new(coinPos.X, travelY, coinPos.Z), FARM_SPEED)
                            farmContact(hrp, item, farmType)
                            task.wait(0.4)
                            if EterniumFarmSettings.On and EterniumFarmSettings.Type == farmType and item and item.Parent and isItemCollectible(item, farmType) then
                                if farmContact(hrp, item, farmType) then task.wait(0.35) end
                            end
                            if EterniumFarmSettings.On and EterniumFarmSettings.Type == farmType and item and item.Parent and isItemCollectible(item, farmType) then
                                local lx = hrp.CFrame.LookVector
                                local alt = Vector3.new(coinPos.X + lx.X * 0.4, travelY - 0.5, coinPos.Z + lx.Z * 0.4)
                                farmTween(hrp, alt, FARM_SPEED)
                                farmContact(hrp, item, farmType)
                                task.wait(0.25)
                            end
                            markCoinDone(item)
                        end
                        task.wait(0.1)
                        if EterniumState.farm.holdConn then EterniumState.farm.holdConn:Disconnect(); EterniumState.farm.holdConn = nil end
                        if EterniumState.farm.tween then pcall(function() EterniumState.farm.tween:Cancel() end); EterniumState.farm.tween = nil end
                        if hrp.Parent then
                            hrp.Velocity = Vector3.zero
                            hrp.RotVelocity = Vector3.zero
                        end
                    end
                else
                    stopFarming()
                end
            else
                stopFarming()
            end
        end)
    end
end)

task.spawn(function()
    while not eterniumClosing do
        task.wait(0.5)
        if EterniumFarmSettings.On and not EterniumState.farm.bagBusy and EterniumState.farm.allDone and LocalPlayer:GetAttribute("Alive") ~= false then
            EterniumState.farm.bagBusy = true
            stopFarming()
            local murderer = isLocalMurderer()
            local sheriff = isLocalSheriff()
            if murderer and EterniumFarmSettings.KillAllBag then
                EterniumUI:Notify({ Title = "Bag Full", Content = "Killing all players...", Style = "Info", Duration = 2 })
                killAllAura()
            elseif sheriff and EterniumFarmSettings.ShootBag then
                local m = getMurderer()
                if m and m.Character then
                    local tp = targetPart(m.Character)
                    if tp then fireAt(tp, m, true) end
                end
            elseif EterniumFarmSettings.ResetBag and not murderer then
                EterniumUI:Notify({ Title = "Bag Full", Content = "Resetting character...", Style = "Info", Duration = 2 })
                task.wait(0.4)
                if eterniumClosing then break end
                local oldChar = LocalPlayer.Character
                local hum = getLocalHumanoid()
                if hum then hum.Health = 0 end
                local started = tick()
                while not eterniumClosing and (tick() - started) < 10 do
                    task.wait(0.2)
                    local c = LocalPlayer.Character
                    local h = getLocalHumanoid()
                    if c and c ~= oldChar and h and h.Health > 0 then break end
                end
                task.wait(0.8)
                if eterniumClosing then break end
                EterniumState.farm.allDone = false
                EterniumState.farm.seen = false
                EterniumState.farm.coinId = nil
                EterniumState.farm.collected = 0
                EterniumState.farm.total = 0
                EterniumState.farm.container = nil
                EterniumState.farm.containerCheck = 0
            end
            EterniumState.farm.bagBusy = false
        end
    end
end)

setupRoundListeners()

local function grabGun(obj)
    task.spawn(function()
        local start = tick()
        while obj and obj.Parent and (tick() - start) < 5 do
            local c = LocalPlayer.Character
            if not c then break end
            if equippedGun() then break end
            local part = obj:IsA("BasePart") and obj or obj:FindFirstChildOfClass("BasePart") or obj:FindFirstChildWhichIsA("BasePart", true)
            if not part then break end
            for _, n in ipairs({ "HumanoidRootPart", "RightHand", "LeftHand" }) do
                local b = c:FindFirstChild(n)
                if b then
                    pcall(function() firetouchinterest(part, b, 0) end)
                    task.wait(0.02)
                    pcall(function() firetouchinterest(part, b, 1) end)
                end
            end
            task.wait(0.1)
        end
    end)
end

local noclipOriginals = setmetatable({}, { __mode = "k" })
local function setNoClip(state)
    if state then
        local c = LocalPlayer.Character
        if not c then return end
        for _, p in ipairs(c:GetDescendants()) do
            if p:IsA("BasePart") then
                if noclipOriginals[p] == nil then
                    noclipOriginals[p] = p.CanCollide
                end
                p.CanCollide = false
            end
        end
    else
        for part, canCollide in pairs(noclipOriginals) do
            if part and part.Parent then
                pcall(function() part.CanCollide = canCollide end)
            end
            noclipOriginals[part] = nil
        end
    end
end
local function startFly()
    if EterniumState.flyConn then return end
    local hrp = getRootPart()
    local hum = getLocalHumanoid()
    if not hrp or not hum then return end
    hum.PlatformStand = true
    EterniumState.flyConn = RunService.Heartbeat:Connect(function()
        if not EterniumMovementSettings.Fly then return end
        local cur = getRootPart()
        if not cur then return end
        local hum = getLocalHumanoid()
        if hum and not hum.PlatformStand then hum.PlatformStand = true end
        if not EterniumState.flyBV or not EterniumState.flyBV.Parent then
            EterniumState.flyBV = Instance.new("BodyVelocity")
            EterniumState.flyBV.MaxForce = Vector3.new(1e5, 1e5, 1e5)
            EterniumState.flyBV.P = 1250
            EterniumState.flyBV.Parent = cur
        end
        if not EterniumState.flyBG or not EterniumState.flyBG.Parent then
            EterniumState.flyBG = Instance.new("BodyGyro")
            EterniumState.flyBG.MaxTorque = Vector3.new(1e5, 1e5, 1e5)
            EterniumState.flyBG.P = 1e4
            EterniumState.flyBG.Parent = cur
        end
        local cam = workspace.CurrentCamera
        if not cam then return end
        local mv = flyMoveVector()
        EterniumState.flyBV.Velocity = mv.Magnitude > 0.01 and mv.Unit * EterniumMovementSettings.FlySpeed or Vector3.zero
        EterniumState.flyBG.CFrame = cam.CFrame
    end)
end
local function stopFly()
    if EterniumState.flyConn then EterniumState.flyConn:Disconnect(); EterniumState.flyConn = nil end
    if EterniumState.flyBV then EterniumState.flyBV:Destroy(); EterniumState.flyBV = nil end
    if EterniumState.flyBG then EterniumState.flyBG:Destroy(); EterniumState.flyBG = nil end
    local hum = getLocalHumanoid()
    if hum then hum.PlatformStand = false end
end
local function startVoid()
    if EterniumState.voidConn then return end
    EterniumState.voidConn = RunService.Heartbeat:Connect(function()
        if not EterniumMiscSettings.AntiVoid then return end
        local hrp = getRootPart()
        if not hrp then EterniumState.safeCF = nil; return end
        if hrp.Position.Y >= 10 then EterniumState.safeCF = hrp.CFrame
        elseif hrp.Position.Y <= -30 and EterniumState.safeCF then
            hrp.CFrame = EterniumState.safeCF
            hrp.Velocity = Vector3.zero
        end
    end)
end
local function stopVoid()
    if EterniumState.voidConn then EterniumState.voidConn:Disconnect(); EterniumState.voidConn = nil end
    EterniumState.safeCF = nil
end

local EMOTES = {
    { name = "Take the L", id = "74430100028293" },
    { name = "Gamgam Style", id = "129764254213842" },
    { name = "Fly", id = "77529400769588" },
    { name = "Zombie Walk", id = "81931167118728" },
    { name = "Jamal Brasil", id = "83796130837213" },
    { name = "Headless Korblox", id = "84323682148776" },
    { name = "Insane Bug", id = "86036950557685" },
    { name = "Kick", id = "92249489340640" },
    { name = "Mini Box", id = "113994067684875" },
}
local function playEmote(id)
    local c = LocalPlayer.Character
    if not c then return end
    local h = c:FindFirstChildOfClass("Humanoid")
    if not h then return end
    local an = h:FindFirstChildOfClass("Animator")
    if not an then return end
    if EterniumState.emoteTrack then pcall(function() EterniumState.emoteTrack:Stop(0.1) end); EterniumState.emoteTrack = nil end
    local anim = Instance.new("Animation")
    anim.AnimationId = "rbxassetid://" .. id
    local ok, track = pcall(function() return an:LoadAnimation(anim) end)
    if ok and track then
        track.Priority = Enum.AnimationPriority.Action
        track.Looped = true
        track:Play(0.1)
        EterniumState.emoteTrack = track
    end
end

local function teleportLobby()
    local my = getRootPart()
    if not my then return false end
    local lobby = workspace:FindFirstChild("RegularLobby")
    if lobby then
        local spawns = lobby:FindFirstChild("Spawns")
        if spawns and #spawns:GetChildren() > 0 then
            my.CFrame = spawns:GetChildren()[1].CFrame
            return true
        end
    end
    for _, obj in ipairs(workspace:GetChildren()) do
        local spawns = obj:FindFirstChild("Spawns")
        if spawns and #spawns:GetChildren() > 0 then
            my.CFrame = spawns:GetChildren()[1].CFrame
            return true
        end
    end
    return false
end
local function teleportMap()
    local my = getRootPart()
    if not my then return false end
    local map = findMap()
    if not map then return false end
    local spawns = map:FindFirstChild("Spawns")
    if not spawns or #spawns:GetChildren() == 0 then return false end
    my.CFrame = spawns:GetChildren()[1].CFrame
    return true
end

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
local ConfigTab = EterniumWindow:AddTab({ Title = "Config", Icon = "sliders" });

(function()
local TrollTab = EterniumWindow._EterniumTrollTab
local MiscTab = EterniumWindow._EterniumMiscTab
TrollTab:AddSection({ Title = "Role Fling" })

local hubClosing = false
local trollActiveFling = nil
local trollFlingManager = {
    FlingVelocity = Vector3.new(9e7, -9e8, 9e7),
    FlingAngularVelocity = Vector3.new(9e8, 9e8, 9e8),
    MoverFlingVelocity = Vector3.new(9e8, 9e8, 9e8),
}

local function trollIsFiniteNumber(value)
    return type(value) == "number" and value == value and value ~= math.huge and value ~= -math.huge
end

local function trollIsFiniteVector(value)
    return typeof(value) == "Vector3"
        and trollIsFiniteNumber(value.X)
        and trollIsFiniteNumber(value.Y)
        and trollIsFiniteNumber(value.Z)
end

local function trollSetFlingVelocity(part)
    if not part then return end
    pcall(function() part.AssemblyLinearVelocity = trollFlingManager.FlingVelocity end)
    pcall(function() part.AssemblyAngularVelocity = trollFlingManager.FlingAngularVelocity end)
    pcall(function() part.Velocity = trollFlingManager.FlingVelocity end)
    pcall(function() part.RotVelocity = trollFlingManager.FlingAngularVelocity end)
end

local function trollSetMoverVelocity(mover)
    if mover then pcall(function() mover.Velocity = trollFlingManager.MoverFlingVelocity end) end
end

local function trollClearVelocity(part)
    if not part then return end
    pcall(function() part.AssemblyLinearVelocity = Vector3.zero end)
    pcall(function() part.AssemblyAngularVelocity = Vector3.zero end)
    pcall(function() part.Velocity = Vector3.zero end)
    pcall(function() part.RotVelocity = Vector3.zero end)
end

local function trollGetPartVelocity(part)
    local best = Vector3.zero
    local bestSq = 0
    if not part then return best, 0 end
    local ok, velocity = pcall(function() return part.AssemblyLinearVelocity end)
    if ok and trollIsFiniteVector(velocity) then
        best = velocity
        bestSq = velocity:Dot(velocity)
    end
    local legacyOk, legacyVelocity = pcall(function() return part.Velocity end)
    if legacyOk and trollIsFiniteVector(legacyVelocity) then
        local legacySq = legacyVelocity:Dot(legacyVelocity)
        if legacySq > bestSq then
            best = legacyVelocity
            bestSq = legacySq
        end
    end
    return best, math.sqrt(bestSq)
end

local function trollGetCharacter(player)
    if not player or not player:IsA("Player") then return nil end
    local character = player.Character
    if character and character.Parent and character:IsDescendantOf(workspace) then return character end
    return character
end

local function trollGetRoot(model)
    if not model then return nil end
    local humanoid = model:FindFirstChildOfClass("Humanoid")
    if humanoid and humanoid.RootPart then return humanoid.RootPart end
    return model:FindFirstChild("HumanoidRootPart") or model:FindFirstChildWhichIsA("BasePart")
end

local function trollGetHumanoid(model)
    return model and model:FindFirstChildOfClass("Humanoid") or nil
end

local function trollGetHead(model)
    return model and (model:FindFirstChild("Head") or model:FindFirstChildWhichIsA("BasePart")) or nil
end

local function trollGetLobbyPosition()
    local lobby = workspace:FindFirstChild("Lobby") or workspace:FindFirstChild("RegularLobby")
    if not lobby then return nil end
    if lobby:IsA("BasePart") then return lobby.Position end
    if lobby.PrimaryPart then return lobby.PrimaryPart.Position end
    for _, part in ipairs(lobby:GetDescendants()) do
        if part:IsA("BasePart") then return part.Position end
    end
    return nil
end

local function trollIsPlayerInLobby(player)
    local character = player and player.Character
    local root = character and character:FindFirstChild("HumanoidRootPart")
    local lobbyPosition = trollGetLobbyPosition()
    return root ~= nil and lobbyPosition ~= nil and (root.Position - lobbyPosition).Magnitude < 75
end

local function trollIsRoundActive()
    if EterniumState.roundActive then return true end
    local timer = workspace:FindFirstChild("RoundTimerPart")
    local time = timer and timer:GetAttribute("Time")
    return time ~= nil and time > 0
end

local function trollIsSeated(player)
    local humanoid = player and player.Character and player.Character:FindFirstChildOfClass("Humanoid")
    return humanoid and (humanoid.SeatPart or humanoid:GetState() == Enum.HumanoidStateType.Seated) or false
end

local function trollCleanupFling()
    local state = trollActiveFling
    if not state then return end
    trollActiveFling = nil
    if state.bodyVelocity then pcall(function() state.bodyVelocity:Destroy() end) end
    if state.weldedPart then pcall(function() state.weldedPart:Destroy() end) end
    if state.fpdh ~= nil then pcall(function() workspace.FallenPartsDestroyHeight = state.fpdh end) end
    local humanoid = getLocalHumanoid()
    if humanoid then
        pcall(function() humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated, true) end)
        pcall(function() humanoid:ChangeState(Enum.HumanoidStateType.GettingUp) end)
    end
    local camera = workspace.CurrentCamera
    if camera and humanoid then pcall(function() camera.CameraSubject = humanoid end) end
end

local function trollFlingPlayer(target)
    if hubClosing or trollActiveFling or not target or target == LocalPlayer then return false end
    if not trollIsRoundActive() or trollIsPlayerInLobby(target) or trollIsSeated(target) then return false end

    local targetCharacter = trollGetCharacter(target)
    local targetHumanoid = trollGetHumanoid(targetCharacter)
    if not targetCharacter or not targetHumanoid or targetHumanoid.Health <= 0 then return false end

    local character = trollGetCharacter(LocalPlayer) or LocalPlayer.Character
    local humanoid = trollGetHumanoid(character)
    local rootPart = humanoid and humanoid.RootPart or trollGetRoot(character)
    local targetRoot = trollGetRoot(targetCharacter)
    local targetHead = trollGetHead(targetCharacter)
    if not rootPart or not humanoid or not targetRoot or targetHumanoid.Health <= 0 then return false end

    local accessory = targetCharacter:FindFirstChildOfClass("Accessory")
    local accessoryHandle = accessory and accessory:FindFirstChild("Handle")
    local camera = workspace.CurrentCamera
    local originalCameraSubject = camera and camera.CameraSubject
    local oldCFrame = rootPart.CFrame
    local originalFallenHeight = workspace.FallenPartsDestroyHeight

    local flingPart = Instance.new("Part")
    flingPart.Name = "EterniumTrollFlingPart"
    flingPart.Anchored = false
    flingPart.CanCollide = false
    flingPart.Transparency = 1
    flingPart.Size = Vector3.new(1, 1, 1)
    flingPart.CFrame = rootPart.CFrame
    flingPart.Parent = workspace

    local weld = Instance.new("WeldConstraint")
    weld.Part0 = flingPart
    weld.Part1 = rootPart
    weld.Parent = flingPart

    local state = {
        weldedPart = flingPart,
        bodyVelocity = nil,
        fpdh = originalFallenHeight,
        oldCFrame = oldCFrame,
        oldCameraSubject = originalCameraSubject,
    }
    trollActiveFling = state

    local ok = pcall(function()
        workspace.FallenPartsDestroyHeight = 0 / 0
        if camera then
            if targetHead then
                camera.CameraSubject = targetHead
            elseif accessoryHandle then
                camera.CameraSubject = accessoryHandle
            else
                camera.CameraSubject = targetHumanoid
            end
        end

        local bodyVelocity = Instance.new("BodyVelocity")
        state.bodyVelocity = bodyVelocity
        bodyVelocity.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
        bodyVelocity.Parent = flingPart
        trollSetMoverVelocity(bodyVelocity)

        humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated, false)

        local function moveAround(part, offset, angle)
            if hubClosing or trollActiveFling ~= state or not part.Parent or not character.Parent then return end
            local targetCFrame = CFrame.new(part.Position) * offset * angle
            flingPart.CFrame = targetCFrame
            character:PivotTo(targetCFrame)
            trollSetFlingVelocity(flingPart)
        end

        local basePart = targetRoot
        if targetHead and (targetRoot.Position - targetHead.Position).Magnitude > 5 then
            basePart = targetHead
        elseif not basePart then
            basePart = targetHead or accessoryHandle
        end
        if not basePart then return end

        local startTime = tick()
        local angle = 0
        while not hubClosing and trollActiveFling == state and tick() - startTime < 2
            and target and target.Parent == Players and targetHumanoid.Parent
            and targetHumanoid.Health > 0 and basePart:IsDescendantOf(targetCharacter) do
            local _, baseSpeed = trollGetPartVelocity(basePart)
            local move = targetHumanoid.MoveDirection
            angle = angle + 100
            if baseSpeed < 50 then
                local offset = move * baseSpeed / 1.25
                moveAround(basePart, CFrame.new(0, 1.5, 0) + offset, CFrame.Angles(math.rad(angle), 0, 0))
                task.wait()
                moveAround(basePart, CFrame.new(0, -1.5, 0) + offset, CFrame.Angles(math.rad(angle), 0, 0))
                task.wait()
                moveAround(basePart, CFrame.new(2.25, 1.5, -2.25) + offset, CFrame.Angles(math.rad(angle), 0, 0))
                task.wait()
                moveAround(basePart, CFrame.new(-2.25, -1.5, 2.25) + offset, CFrame.Angles(math.rad(angle), 0, 0))
                task.wait()
            else
                local _, targetSpeed = trollGetPartVelocity(targetRoot)
                moveAround(basePart, CFrame.new(0, 1.5, targetHumanoid.WalkSpeed), CFrame.Angles(math.rad(90), 0, 0))
                task.wait()
                moveAround(basePart, CFrame.new(0, -1.5, -targetHumanoid.WalkSpeed), CFrame.Angles(0, 0, 0))
                task.wait()
                moveAround(basePart, CFrame.new(0, 1.5, targetSpeed / 1.25), CFrame.Angles(math.rad(90), 0, 0))
                task.wait()
                moveAround(basePart, CFrame.new(0, -1.5, 0), CFrame.Angles(math.rad(-90), 0, 0))
                task.wait()
            end
        end

        if not hubClosing and rootPart.Parent and character.Parent then
            local restorePosition = oldCFrame * CFrame.new(0, 0.5, 0)
            local restoreStart = tick()
            repeat
                if not rootPart.Parent or not character.Parent then break end
                rootPart.CFrame = restorePosition
                character:PivotTo(restorePosition)
                humanoid:ChangeState(Enum.HumanoidStateType.GettingUp)
                for _, part in ipairs(character:GetChildren()) do
                    if part:IsA("BasePart") then trollClearVelocity(part) end
                end
                task.wait()
            until (rootPart.Position - oldCFrame.Position).Magnitude < 25 or tick() - restoreStart > 1
        end
    end)

    trollCleanupFling()
    if not ok and camera and originalCameraSubject and originalCameraSubject.Parent then
        pcall(function() camera.CameraSubject = originalCameraSubject end)
    end
    return ok
end

local autoFlingMurdererEnabled = false
local autoFlingSheriffEnabled = false
local autoFlingCooldown = 5
local lastFlingMurdererTime = 0
local lastFlingSheriffTime = 0

TrollTab:AddButton({ Title = "Fling Murderer", Description = "Run the role fling sequence against the current murderer", ButtonText = "Fling", Callback = function()
    local target = getMurderer()
    if target then
        task.spawn(trollFlingPlayer, target)
    else
        EterniumUI:Notify({ Title = "Troll", Content = "No murderer found.", Style = "Warning", Duration = 2 })
    end
end })

TrollTab:AddToggle({ Title = "Auto Fling Murderer", Description = "Automatically target the murderer during active rounds", Flag = "AutoFlingMurderer", Default = false, Callback = function(state)
    autoFlingMurdererEnabled = state
    if state then lastFlingMurdererTime = tick() end
end })

TrollTab:AddButton({ Title = "Fling Sheriff", Description = "Run the role fling sequence against the current sheriff", ButtonText = "Fling", Callback = function()
    local target = getSheriff()
    if target then
        task.spawn(trollFlingPlayer, target)
    else
        EterniumUI:Notify({ Title = "Troll", Content = "No sheriff found.", Style = "Warning", Duration = 2 })
    end
end })

TrollTab:AddToggle({ Title = "Auto Fling Sheriff", Description = "Automatically target the sheriff during active rounds", Flag = "AutoFlingSheriff", Default = false, Callback = function(state)
    autoFlingSheriffEnabled = state
    if state then lastFlingSheriffTime = tick() end
end })

TrollTab:AddSection({ Title = "Player Fling" })

local playerHeadshotCache = {}
local selectedPlayerUsername = nil

local function getPlayerDropdownValues()
    local values = {}
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer then
            table.insert(values, player.Name)
        end
    end
    table.sort(values, function(a, b)
        local playerA = Players:FindFirstChild(a)
        local playerB = Players:FindFirstChild(b)
        local nameA = playerA and playerA.DisplayName or a
        local nameB = playerB and playerB.DisplayName or b
        local foldedA = string.lower(nameA .. " " .. a)
        local foldedB = string.lower(nameB .. " " .. b)
        return foldedA < foldedB
    end)
    return values
end

local function getPlayerDropdownLabel(username)
    local player = Players:FindFirstChild(username)
    if not player then return tostring(username) end
    return string.format("%s (@%s)", player.DisplayName, player.Name)
end

local function getCachedPlayerHeadshot(username)
    local player = Players:FindFirstChild(username)
    return player and playerHeadshotCache[player.UserId] or nil
end

local function loadPlayerHeadshot(username)
    local player = Players:FindFirstChild(username)
    if not player then return nil end
    local cached = playerHeadshotCache[player.UserId]
    if cached then return cached end
    local ok, image = pcall(function()
        return Players:GetUserThumbnailAsync(player.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100)
    end)
    if ok and type(image) == "string" then
        playerHeadshotCache[player.UserId] = image
        return image
    end
    return nil
end

local selectedPlayerDropdown = TrollTab:AddDropdown({
    Title = "Select Player",
    Description = "Choose a player by display name and username",
    Values = getPlayerDropdownValues(),
    Default = nil,
    Searchable = true,
    TranslateValues = false,
    OptionHeight = 46,
    OptionImageSize = 32,
    DisplayValue = getPlayerDropdownLabel,
    OptionImage = getCachedPlayerHeadshot,
    LoadOptionImage = loadPlayerHeadshot,
    Callback = function(username)
        selectedPlayerUsername = username
    end,
})

local function refreshPlayerDropdown()
    if hubClosing or not selectedPlayerDropdown then return end
    local values = getPlayerDropdownValues()
    selectedPlayerDropdown:SetValues(values)
    if selectedPlayerUsername then
        local found = false
        for _, username in ipairs(values) do
            if username == selectedPlayerUsername then
                found = true
                break
            end
        end
        if not found then
            selectedPlayerUsername = nil
            selectedPlayerDropdown:Set(nil, true)
        end
    end
end

local playerListAddedConnection = Players.PlayerAdded:Connect(function()
    task.defer(refreshPlayerDropdown)
end)

local playerListRemovingConnection = Players.PlayerRemoving:Connect(function(player)
    playerHeadshotCache[player.UserId] = nil
    task.defer(refreshPlayerDropdown)
end)

TrollTab:AddButton({
    Title = "Fling Selected Player",
    Description = "Fling the player selected in the dropdown",
    ButtonText = "Fling",
    Callback = function()
        local username = selectedPlayerUsername or selectedPlayerDropdown.Value
        local target = username and Players:FindFirstChild(username)
        if not target or target == LocalPlayer then
            EterniumUI:Notify({ Title = "Troll", Content = "Select a player first.", Style = "Warning", Duration = 2 })
            return
        end
        if not trollIsRoundActive() then
            EterniumUI:Notify({ Title = "Troll", Content = "This can only be used during an active round.", Style = "Warning", Duration = 2 })
            return
        end
        if trollIsPlayerInLobby(target) then
            EterniumUI:Notify({ Title = "Troll", Content = "That player is in the lobby.", Style = "Warning", Duration = 2 })
            return
        end
        task.spawn(trollFlingPlayer, target)
    end,
})


local autoFlingConnection = RunService.Heartbeat:Connect(function()
    if hubClosing or EterniumWindow.Minimized or not trollIsRoundActive() then return end
    local now = tick()
    if autoFlingMurdererEnabled and now - lastFlingMurdererTime >= autoFlingCooldown then
        local target = getMurderer()
        if target and target.Character and not trollIsPlayerInLobby(target) then
            local humanoid = target.Character:FindFirstChildOfClass("Humanoid")
            if humanoid and humanoid.Health > 0 then
                lastFlingMurdererTime = now
                task.spawn(trollFlingPlayer, target)
            end
        end
    end
    if autoFlingSheriffEnabled and now - lastFlingSheriffTime >= autoFlingCooldown then
        local target = getSheriff()
        if target and target.Character and not trollIsPlayerInLobby(target) then
            local humanoid = target.Character:FindFirstChildOfClass("Humanoid")
            local backpack = target:FindFirstChildOfClass("Backpack")
            if humanoid and humanoid.Health > 0 and (hasTool(target.Character, "gun") or hasTool(backpack, "gun")) then
                lastFlingSheriffTime = now
                task.spawn(trollFlingPlayer, target)
            end
        end
    end
end)



MiscTab:AddSection({ Title = "Role Tools" })

local function miscSendChatMessage(message)
    pcall(function()
        local textChat = game:GetService("TextChatService")
        local channels = textChat:FindFirstChild("TextChannels")
        local general = channels and channels:FindFirstChild("RBXGeneral")
        if general then general:SendAsync(message) end
    end)
end

MiscTab:AddButton({ Title = "Expose Murderer", Description = "Send the detected murderer name to chat", ButtonText = "Send", Callback = function()
    local target = getMurderer()
    if target then
        miscSendChatMessage("Murderer is " .. target.Name)
    else
        EterniumUI:Notify({ Title = "Misc", Content = "No murderer found.", Style = "Warning", Duration = 2 })
    end
end })

MiscTab:AddButton({ Title = "Expose Sheriff", Description = "Send the detected sheriff name to chat", ButtonText = "Send", Callback = function()
    local target = getSheriff()
    if target then
        miscSendChatMessage("Sheriff is " .. target.Name)
    else
        EterniumUI:Notify({ Title = "Misc", Content = "No sheriff found.", Style = "Warning", Duration = 2 })
    end
end })

local miscSpectateMurderer = false
local miscSpectateSheriff = false
local miscActiveSpectateRole = nil
local miscSavedCameraSubject = nil
local miscHasSavedCameraSubject = false
local miscSpectateConnection = nil
local miscLastSpectateUpdate = 0

local function miscGetLivingHumanoid(player)
    local character = player and player.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    if not humanoid or humanoid.Health <= 0 then return nil end
    return humanoid
end

local function miscUpdateSpectate()
    if hubClosing then return end
    local now = tick()
    if miscLastSpectateUpdate > 0 and now - miscLastSpectateUpdate < 0.25 then return end
    miscLastSpectateUpdate = now
    local camera = workspace.CurrentCamera
    if not camera then return end
    local target
    if miscActiveSpectateRole == "Murderer" and miscSpectateMurderer then
        target = getMurderer()
    elseif miscActiveSpectateRole == "Sheriff" and miscSpectateSheriff then
        target = getSheriff()
    end
    local subject = miscGetLivingHumanoid(target) or miscGetLivingHumanoid(LocalPlayer)
    if subject and camera.CameraSubject ~= subject then camera.CameraSubject = subject end
end

local function miscSetupSpectate()
    if miscSpectateConnection then
        miscSpectateConnection:Disconnect()
        miscSpectateConnection = nil
    end
    if miscSpectateMurderer or miscSpectateSheriff then
        local camera = workspace.CurrentCamera
        if camera and not miscHasSavedCameraSubject then
            miscSavedCameraSubject = camera.CameraSubject
            miscHasSavedCameraSubject = true
        end
        miscLastSpectateUpdate = 0
        miscUpdateSpectate()
        miscSpectateConnection = RunService.RenderStepped:Connect(miscUpdateSpectate)
        return
    end
    local camera = workspace.CurrentCamera
    if camera and miscHasSavedCameraSubject then
        local subject = miscSavedCameraSubject
        if not subject or not subject:IsDescendantOf(game) then subject = miscGetLivingHumanoid(LocalPlayer) end
        if subject then camera.CameraSubject = subject end
    end
    miscSavedCameraSubject = nil
    miscHasSavedCameraSubject = false
end

MiscTab:AddToggle({ Title = "Spectate Murderer", Description = "Continuously follow the current murderer", Flag = "MiscSpectateMurderer", Default = false, Callback = function(state)
    miscSpectateMurderer = state
    if state then miscActiveSpectateRole = "Murderer" end
    if not state and miscActiveSpectateRole == "Murderer" then
        miscActiveSpectateRole = miscSpectateSheriff and "Sheriff" or nil
    end
    miscSetupSpectate()
end })

MiscTab:AddToggle({ Title = "Spectate Sheriff", Description = "Continuously follow the current sheriff", Flag = "MiscSpectateSheriff", Default = false, Callback = function(state)
    miscSpectateSheriff = state
    if state then miscActiveSpectateRole = "Sheriff" end
    if not state and miscActiveSpectateRole == "Sheriff" then
        miscActiveSpectateRole = miscSpectateMurderer and "Murderer" or nil
    end
    miscSetupSpectate()
end })

MiscTab:AddSection({ Title = "Quick Travel" })

local function miscTeleportToPlayer(target)
    local targetRoot = target and target.Character and target.Character:FindFirstChild("HumanoidRootPart")
    local localRoot = getRootPart()
    if targetRoot and localRoot then
        localRoot.CFrame = targetRoot.CFrame
        return true
    end
    return false
end

MiscTab:AddButton({ Title = "Teleport to Murderer", Description = "Teleport to the current murderer", ButtonText = "Go", Callback = function()
    if not miscTeleportToPlayer(getMurderer()) then
        EterniumUI:Notify({ Title = "Misc", Content = "Murderer not available.", Style = "Warning", Duration = 2 })
    end
end })

MiscTab:AddButton({ Title = "Teleport to Sheriff", Description = "Teleport to the current sheriff", ButtonText = "Go", Callback = function()
    if not miscTeleportToPlayer(getSheriff()) then
        EterniumUI:Notify({ Title = "Misc", Content = "Sheriff not available.", Style = "Warning", Duration = 2 })
    end
end })

MiscTab:AddButton({ Title = "Server Hop", Description = "Join a populated public server", ButtonText = "Hop", Callback = function()
    task.spawn(function()
        local placeId = game.PlaceId
        if not placeId then return end
        local candidates = {}
        local cursor = ""
        local pageCount = 0
        local maxPages = 10
        local minPlayers = 6
        while pageCount < maxPages and not hubClosing do
            local url = string.format(
                "https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&limit=100&cursor=%s",
                placeId,
                HttpService:UrlEncode(cursor)
            )
            local success, body = pcall(function() return game:HttpGet(url) end)
            if not success then break end
            local data
            local decoded = pcall(function() data = HttpService:JSONDecode(body) end)
            if not decoded or not data or type(data.data) ~= "table" then break end
            for _, server in ipairs(data.data) do
                if server.id ~= game.JobId and server.playing < server.maxPlayers then
                    table.insert(candidates, { id = server.id, playing = server.playing })
                end
            end
            cursor = data.nextPageCursor or ""
            if cursor == "" then break end
            pageCount = pageCount + 1
            task.wait(0.1)
        end
        if #candidates == 0 or hubClosing then
            EterniumUI:Notify({ Title = "Misc", Content = "No available servers found.", Style = "Warning", Duration = 3 })
            return
        end
        table.sort(candidates, function(a, b) return a.playing > b.playing end)
        local selected = {}
        local fallback = {}
        for _, server in ipairs(candidates) do
            if server.playing >= minPlayers then
                table.insert(selected, server.id)
            else
                table.insert(fallback, server.id)
            end
        end
        if #selected == 0 then selected = fallback end
        for _, serverId in ipairs(selected) do
            if hubClosing then return end
            local success = pcall(function()
                TeleportService:TeleportToPlaceInstance(placeId, serverId, LocalPlayer)
            end)
            if success then return end
            task.wait(0.5)
        end
        pcall(function() TeleportService:Teleport(placeId) end)
    end)
end })

MiscTab:AddButton({ Title = "Rejoin Server", Description = "Reconnect to this server instance", ButtonText = "Rejoin", Callback = function()
    if not game.PlaceId or not game.JobId then return end
    pcall(function() TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, LocalPlayer) end)
end })

MiscTab:AddSection({ Title = "Movement & Protection" })

local miscAntiFlingEnabled = false
local miscAntiFlingGuards = {}
local miscAntiFlingOriginals = {}
local miscAntiFlingDescConnection = nil

local function miscIsLocalPart(part)
    if not part or not part.Parent then return false end
    if Players:GetPlayerFromCharacter(part.Parent) == LocalPlayer then return true end
    local character = LocalPlayer.Character
    return character ~= nil and part:IsDescendantOf(character)
end

local function miscGuardPart(part)
    if not part or miscAntiFlingGuards[part] or miscIsLocalPart(part) then return end
    pcall(function()
        miscAntiFlingOriginals[part] = {
            CanCollide = part.CanCollide,
            CustomPhysicalProperties = part.CustomPhysicalProperties,
        }
        part.CustomPhysicalProperties = PhysicalProperties.new(0.0001, 0, 0, 0, 0)
    end)
    local connection
    connection = RunService.Heartbeat:Connect(function()
        if hubClosing or not miscAntiFlingEnabled or not part.Parent or miscIsLocalPart(part) then
            if connection then connection:Disconnect() end
            miscAntiFlingGuards[part] = nil
            return
        end
        if EterniumWindow.Minimized or (EterniumFarmSettings and EterniumFarmSettings.On and EterniumState.farm.active) then return end
        pcall(function()
            part.AssemblyLinearVelocity = Vector3.zero
            part.AssemblyAngularVelocity = Vector3.zero
            part.CanCollide = false
        end)
    end)
    miscAntiFlingGuards[part] = connection
end

local function miscSetAntiFling(state)
    miscAntiFlingEnabled = state
    if state then
        for _, item in ipairs(workspace:GetDescendants()) do
            if item:IsA("BasePart") and item.Name == "HumanoidRootPart" and not item.Anchored then
                miscGuardPart(item)
            end
        end
        if not miscAntiFlingDescConnection then
            miscAntiFlingDescConnection = workspace.DescendantAdded:Connect(function(item)
                if not miscAntiFlingEnabled or hubClosing then return end
                if item:IsA("BasePart") and item.Name == "HumanoidRootPart" then
                    task.delay(2, function()
                        if miscAntiFlingEnabled and item.Parent then miscGuardPart(item) end
                    end)
                end
            end)
        end
    else
        if miscAntiFlingDescConnection then
            miscAntiFlingDescConnection:Disconnect()
            miscAntiFlingDescConnection = nil
        end
        for part, connection in pairs(miscAntiFlingGuards) do
            if connection then pcall(function() connection:Disconnect() end) end
            local original = miscAntiFlingOriginals[part]
            if original and part and part.Parent then
                pcall(function()
                    part.CanCollide = original.CanCollide
                    part.CustomPhysicalProperties = original.CustomPhysicalProperties
                end)
            end
            miscAntiFlingGuards[part] = nil
            miscAntiFlingOriginals[part] = nil
        end
    end
end

MiscTab:AddToggle({ Title = "Anti-Fling", Description = "Reduce unwanted character collisions and velocity", Flag = "MiscAntiFling", Default = false, Callback = miscSetAntiFling })

local miscWalkFlingEnabled = false
local miscWalkFlingSession = 0

local function miscStopWalkFling()
    miscWalkFlingSession = miscWalkFlingSession + 1
end

local function miscStartWalkFling()
    if not miscWalkFlingEnabled or hubClosing then return end
    miscWalkFlingSession = miscWalkFlingSession + 1
    local session = miscWalkFlingSession
    task.spawn(function()
        while miscWalkFlingEnabled and session == miscWalkFlingSession and not hubClosing do
            local character = LocalPlayer.Character
            local root = character and character:FindFirstChild("HumanoidRootPart")
            local humanoid = character and character:FindFirstChildOfClass("Humanoid")
            if root and humanoid and humanoid.Health > 0 then
                RunService.Heartbeat:Wait()
                pcall(function()
                    local velocity = root.AssemblyLinearVelocity
                    root.AssemblyLinearVelocity = velocity * 99999999 + Vector3.new(0, 99999999, 0)
                    RunService.RenderStepped:Wait()
                    root.AssemblyLinearVelocity = velocity
                    RunService.Stepped:Wait()
                    root.AssemblyLinearVelocity = velocity
                end)
            else
                RunService.Heartbeat:Wait()
            end
        end
    end)
end

MiscTab:AddToggle({ Title = "Walk Fling", Description = "Apply the reference movement fling while moving", Flag = "MiscWalkFling", Default = false, Callback = function(state)
    miscWalkFlingEnabled = state
    if state then
        miscStartWalkFling()
    else
        miscStopWalkFling()
    end
end })

local miscFloatEnabled = false
local miscFloatPart = nil
local miscFloatConnection = nil
local miscFloatInputConnections = {}
local miscFloatGui = nil
local miscFloatControls = { increase = false, decrease = false, isTyping = false }

local function miscStopFloat()
    miscFloatEnabled = false
    if miscFloatConnection then
        miscFloatConnection:Disconnect()
        miscFloatConnection = nil
    end
    for _, connection in ipairs(miscFloatInputConnections) do
        pcall(function() connection:Disconnect() end)
    end
    table.clear(miscFloatInputConnections)
    if miscFloatPart then
        pcall(function() miscFloatPart:Destroy() end)
        miscFloatPart = nil
    end
    if miscFloatGui then
        pcall(function() miscFloatGui:Destroy() end)
        miscFloatGui = nil
    end
    miscFloatControls.increase = false
    miscFloatControls.decrease = false
    miscFloatControls.isTyping = false
end

local function miscCreateFloatGui()
    local playerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")
    if not playerGui then return end
    local gui = Instance.new("ScreenGui")
    gui.Name = "EterniumFloatControls"
    gui.ResetOnSpawn = false
    gui.Parent = playerGui
    miscFloatGui = gui
    local function makeButton(label, y, down, up)
        local button = Instance.new("TextButton")
        button.Name = "Float" .. label
        button.AnchorPoint = Vector2.new(1, 0.5)
        button.Position = UDim2.new(1, -24, y, 0)
        button.Size = UDim2.fromOffset(68, 44)
        button.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
        button.Text = label
        button.TextColor3 = Color3.new(1, 1, 1)
        button.TextScaled = true
        button.Font = Enum.Font.GothamBold
        button.AutoButtonColor = true
        button.Parent = gui
        local corner = Instance.new("UICorner")
        corner.CornerRadius = UDim.new(0, 6)
        corner.Parent = button
        local stroke = Instance.new("UIStroke")
        stroke.Color = Color3.new(1, 1, 1)
        stroke.Thickness = 1
        stroke.Parent = button
        button.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then down() end
        end)
        button.InputEnded:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then up() end
        end)
        return button
    end
    makeButton("UP", 0.5, function() miscFloatControls.increase = true end, function() miscFloatControls.increase = false end)
    makeButton("DOWN", 0.65, function() miscFloatControls.decrease = true end, function() miscFloatControls.decrease = false end)
end

local function miscStartFloat()
    miscStopFloat()
    miscFloatEnabled = true
    local isMobile = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
    if isMobile then
        miscCreateFloatGui()
    else
        table.insert(miscFloatInputConnections, UserInputService.TextBoxFocused:Connect(function()
            miscFloatControls.isTyping = true
        end))
        table.insert(miscFloatInputConnections, UserInputService.TextBoxFocusReleased:Connect(function()
            miscFloatControls.isTyping = false
        end))
        table.insert(miscFloatInputConnections, UserInputService.InputBegan:Connect(function(input, processed)
            if processed or miscFloatControls.isTyping then return end
            if input.KeyCode == Enum.KeyCode.E then miscFloatControls.increase = true end
            if input.KeyCode == Enum.KeyCode.Q then miscFloatControls.decrease = true end
        end))
        table.insert(miscFloatInputConnections, UserInputService.InputEnded:Connect(function(input)
            if input.KeyCode == Enum.KeyCode.E then miscFloatControls.increase = false end
            if input.KeyCode == Enum.KeyCode.Q then miscFloatControls.decrease = false end
        end))
    end
    miscFloatPart = Instance.new("Part")
    miscFloatPart.Name = "EterniumFloatPart"
    miscFloatPart.Size = Vector3.new(10, 2, 10)
    miscFloatPart.Transparency = 1
    miscFloatPart.Anchored = true
    miscFloatPart.CanCollide = true
    miscFloatPart.Parent = workspace
    miscFloatConnection = RunService.RenderStepped:Connect(function()
        if not miscFloatEnabled or not miscFloatPart or hubClosing then return end
        local character = LocalPlayer.Character
        local root = character and character:FindFirstChild("HumanoidRootPart")
        local humanoid = character and character:FindFirstChildOfClass("Humanoid")
        if not root or not humanoid then return end
        local rootHalf = root.Size.Y * 0.5
        local feetFromRoot
        if humanoid.RigType == Enum.HumanoidRigType.R6 then
            feetFromRoot = rootHalf + ((humanoid.HipHeight and humanoid.HipHeight > 0) and humanoid.HipHeight or 2)
        else
            feetFromRoot = rootHalf + (humanoid.HipHeight or 2)
        end
        local offset = feetFromRoot + miscFloatPart.Size.Y * 0.5
        if miscFloatControls.increase then offset = math.max(0, offset - 1.5) end
        if miscFloatControls.decrease then offset = offset + 1.5 end
        miscFloatPart.CFrame = CFrame.new(root.Position.X, root.Position.Y - offset, root.Position.Z)
    end)
end

MiscTab:AddToggle({ Title = "Float", Description = "Stand on an invisible platform; E/Q or mobile buttons adjust height", Flag = "MiscFloat", Default = false, Callback = function(state)
    if state then
        miscStartFloat()
    else
        miscStopFloat()
    end
end })

local function miscCleanup()
    if hubClosing then return end
    hubClosing = true
    autoFlingMurdererEnabled = false
    autoFlingSheriffEnabled = false
    if autoFlingConnection then autoFlingConnection:Disconnect(); autoFlingConnection = nil end
    if playerListAddedConnection then playerListAddedConnection:Disconnect(); playerListAddedConnection = nil end
    if playerListRemovingConnection then playerListRemovingConnection:Disconnect(); playerListRemovingConnection = nil end
    table.clear(playerHeadshotCache)
    trollCleanupFling()
    miscSpectateMurderer = false
    miscSpectateSheriff = false
    if miscSpectateConnection then
        miscSpectateConnection:Disconnect()
        miscSpectateConnection = nil
    end
    local camera = workspace.CurrentCamera
    local humanoid = getLocalHumanoid()
    if camera and humanoid then pcall(function() camera.CameraSubject = humanoid end) end
    miscSetAntiFling(false)
    miscWalkFlingEnabled = false
    miscStopWalkFling()
    miscStopFloat()
    if EterniumState.noclipConn then
        EterniumState.noclipConn:Disconnect()
        EterniumState.noclipConn = nil
    end
    EterniumMovementSettings.Noclip = false
    if not EterniumState.farm.active then setNoClip(false) end
end

EterniumWindow._EterniumCleanup = miscCleanup

if EterniumWindow.Frame then
    EterniumWindow.Frame.Destroying:Connect(miscCleanup)
end

end)()

MainTab:AddSection({ Title = "Player" })
MainTab:AddSlider({ Title = "Walk Speed", Description = "Ground movement speed", Min = 4, Max = 150, Default = 16, Step = 1, Flag = "WalkSpeed", Callback = function(v)
    EterniumMovementSettings.WalkSpeed = v
    local h = getLocalHumanoid()
    if h then h.WalkSpeed = v end
end })
MainTab:AddSlider({ Title = "Jump Power", Description = "Jump height", Min = 10, Max = 200, Default = 50, Step = 5, Flag = "JumpPower", Callback = function(v)
    EterniumMovementSettings.JumpPower = v
    local h = getLocalHumanoid()
    if h then h.JumpPower = v; h.UseJumpPower = true end
end })
MainTab:AddToggle({ Title = "Infinite Jump", Description = "Jump again while airborne", Flag = "InfJump", Default = false, Callback = function(v) EterniumMiscSettings.InfJump = v end })
MainTab:AddToggle({ Title = "Anti-AFK", Description = "Block the idle kick", Flag = "AntiAFK", Default = true, Callback = function(v)
    EterniumMiscSettings.AntiAFK = v
    if EterniumState.afkConn then EterniumState.afkConn:Disconnect(); EterniumState.afkConn = nil end
    if v then
        local vu = game:GetService("VirtualUser")
        EterniumState.afkConn = LocalPlayer.Idled:Connect(function()
            vu:Button2Down(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
            task.wait(1)
            vu:Button2Up(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
        end)
    end
end })

CombatTab:AddSection({ Title = "Aimbot" })
CombatTab:AddDropdown({ Title = "Target Bone", Description = "Body part used by targeting features", Values = { "Head", "Torso" }, Default = "Head", Flag = "Bone", Callback = function(v) EterniumAimSettings.Bone = v end })
CombatTab:AddToggle({ Title = "FOV Circle", Description = "Draw the lock radius on screen", Flag = "FOVCircle", Default = false, Callback = function(v)
    EterniumAimSettings.FOVCircle = v
    if v then
        if not EterniumState.fovGui then
            EterniumState.fovGui = Instance.new("ScreenGui")
            EterniumState.fovGui.Name = "EterniumFOV"
            EterniumState.fovGui.ResetOnSpawn = false
            EterniumState.fovGui.IgnoreGuiInset = true
            pcall(function() EterniumState.fovGui.Parent = game:GetService("CoreGui") end)
            if not EterniumState.fovGui.Parent then EterniumState.fovGui.Parent = LocalPlayer:WaitForChild("PlayerGui") end
            local f = Instance.new("Frame")
            f.Name = "Circle"
            f.BackgroundTransparency = 1
            f.AnchorPoint = Vector2.new(0.5, 0.5)
            f.Size = UDim2.new(0, EterniumAimSettings.FOVRadius * 2, 0, EterniumAimSettings.FOVRadius * 2)
            f.Position = UDim2.new(0.5, 0, 0.5, 0)
            f.Parent = EterniumState.fovGui
            local st = Instance.new("UIStroke")
            st.Thickness = 2
            st.Color = Color3.fromRGB(255, 255, 255)
            st.Transparency = 0.3
            st.Parent = f
            local co = Instance.new("UICorner")
            co.CornerRadius = UDim.new(1, 0)
            co.Parent = f
        end
        EterniumState.fovGui.Enabled = true
    else
        if EterniumState.fovGui then EterniumState.fovGui.Enabled = false end
    end
end })
CombatTab:AddSlider({ Title = "FOV Radius", Description = "Circle size in pixels", Min = 40, Max = 500, Default = 120, Step = 10, Flag = "FOVRadius", Callback = function(v)
    EterniumAimSettings.FOVRadius = v
    if EterniumState.fovGui then
        local f = EterniumState.fovGui:FindFirstChild("Circle")
        if f then f.Size = UDim2.new(0, v * 2, 0, v * 2) end
    end
end })

CombatTab:AddSection({ Title = "Trigger" })
CombatTab:AddToggle({ Title = "Trigger Bot", Description = "Fire when the crosshair is over the murderer", Flag = "Trigger", Default = false, Callback = function(v)
    EterniumAimSettings.Trigger = v
    if EterniumState.triggerConn then EterniumState.triggerConn:Disconnect(); EterniumState.triggerConn = nil end
    if v then
        local last = 0
        EterniumState.triggerConn = RunService.RenderStepped:Connect(function()
            if not EterniumAimSettings.Trigger then return end
            if not isLocalSheriff() then return end
            local m = getMurderer()
            if not m or not m.Character then return end
            local tp = targetPart(m.Character)
            local my = getRootPart()
            if not tp or not my then return end
            if (my.Position - tp.Position).Magnitude > EterniumAimSettings.TriggerRange then return end
            local cam = workspace.CurrentCamera
            local sp, on = cam:WorldToViewportPoint(tp.Position)
            if not on or sp.Z < 0 then return end
            local mouse = UserInputService:GetMouseLocation()
            if (Vector2.new(sp.X, sp.Y) - mouse).Magnitude > 28 then return end
            if not canShoot(my.Position, tp.Position, m.Character) then return end
            local now = tick()
            if now - last < 0.15 then return end
            last = now
            fireAt(tp, m, false)
        end)
    end
end })
CombatTab:AddSlider({ Title = "Trigger Range", Description = "Maximum trigger distance", Min = 20, Max = 500, Default = 300, Step = 10, Flag = "TriggerRange", Callback = function(v) EterniumAimSettings.TriggerRange = v end })
CombatTab:AddToggle({ Title = "Auto Fire", Description = "Continuous fire at the murderer", Flag = "AutoFire", Default = false, Callback = function(v)
    EterniumAimSettings.AutoFire = v
    if EterniumState.fireConn then EterniumState.fireConn:Disconnect(); EterniumState.fireConn = nil end
    if v then
        local last = 0
        EterniumState.fireConn = RunService.RenderStepped:Connect(function()
            if not EterniumAimSettings.AutoFire then return end
            local m = getMurderer()
            if not m or not m.Character then return end
            local tp = targetPart(m.Character)
            local my = getRootPart()
            if not tp or not my then return end
            if not canShoot(my.Position, tp.Position, m.Character) then return end
            local now = tick()
            if now - last < 0.15 then return end
            last = now
            fireAt(tp, m, false)
        end)
    end
end })
CombatTab:AddToggle({ Title = "Silent Aim", Description = "Manual shots redirect to the murderer", Flag = "SilentAim", Default = false, Callback = function(v) EterniumMiscSettings.SilentAim = v end })

CombatTab:AddSection({ Title = "Sheriff" })
CombatTab:AddToggle({ Title = "Auto Kill Murderer", Description = "Fire through walls while you hold the gun", Flag = "AutoKill", Default = false, Callback = function(v)
    EterniumAimSettings.AutoKill = v
end })
task.spawn(function()
    local last = 0
    local busy = false
    while not eterniumClosing do
        RunService.Heartbeat:Wait()
        pcall(function()
            if not EterniumAimSettings.AutoKill or busy then return end
            if not isLocalSheriff() then return end
            local now = tick()
            if now - last < 0.15 then return end
            local m = getMurderer()
            if not m or not m.Character then return end
            local tp = targetPart(m.Character)
            if not tp then return end
            last = now
            busy = true
            task.spawn(function()
                pcall(fireAt, tp, m, true)
                busy = false
            end)
        end)
    end
end)
CombatTab:AddToggle({ Title = "Wall Check", Description = "Skip shots blocked by walls", Flag = "WallCheck", Default = true, Callback = function(v) EterniumAimSettings.WallCheck = v end })
CombatTab:AddButton({ Title = "Shoot Murderer", Description = "Fire once at the current murderer", ButtonText = "Shoot", Callback = function()
    local m = getMurderer()
    if not m or not m.Character then
        EterniumUI:Notify({ Title = "Combat", Content = "No murderer found.", Style = "Warning", Duration = 2 })
        return
    end
    local tp = targetPart(m.Character)
    if tp and fireAt(tp, m, false) then
        EterniumUI:Notify({ Title = "Combat", Content = "Shot fired.", Style = "Success", Duration = 2 })
    else
        EterniumUI:Notify({ Title = "Combat", Content = "Could not fire.", Style = "Error", Duration = 2 })
    end
end })
CombatTab:AddToggle({ Title = "Auto Get Dropped Gun", Description = "Pull the gun to you the moment it drops", Flag = "AutoGun", Default = false, Callback = function(v)
    EterniumMiscSettings.AutoGun = v
    if v then
        task.spawn(function()
            task.wait(0.2)
            local g = findGunDrop()
            if g and not equippedGun() then grabGun(g) end
        end)
    end
end })
CombatTab:AddButton({ Title = "Grab Dropped Gun", Description = "Pull the current dropped gun to you", ButtonText = "Grab", Callback = function()
    local g = findGunDrop()
    if g then
        grabGun(g)
        EterniumUI:Notify({ Title = "Combat", Content = "Grabbing gun.", Style = "Success", Duration = 2 })
    else
        EterniumUI:Notify({ Title = "Combat", Content = "No dropped gun found.", Style = "Warning", Duration = 2 })
    end
end })

CombatTab:AddSection({ Title = "Murderer" })
CombatTab:AddToggle({ Title = "Auto Knife Throw", Description = "Throw the knife at the nearest player in sight", Flag = "AutoThrow", Default = false, Callback = function(v)
    EterniumAimSettings.AutoThrow = v
    if EterniumState.throwConn then EterniumState.throwConn:Disconnect(); EterniumState.throwConn = nil end
    if v then
        local last = 0
        EterniumState.throwConn = RunService.Heartbeat:Connect(function()
            if not EterniumAimSettings.AutoThrow then return end
            if not isLocalMurderer() then return end
            local now = tick()
            if now - last < 1.5 then return end
            local t, d = nearestVictim()
            if t and d < 200 then
                if throwKnifeAt(t) then last = now end
            end
        end)
    end
end })
CombatTab:AddButton({ Title = "Knife Throw", Description = "Throw the knife at the nearest player in sight", ButtonText = "Throw", Callback = function()
    if not isLocalMurderer() then
        EterniumUI:Notify({ Title = "Combat", Content = "You are not the murderer.", Style = "Error", Duration = 2 })
        return
    end
    local t = nearestVictim()
    if not t then
        EterniumUI:Notify({ Title = "Combat", Content = "No players nearby.", Style = "Error", Duration = 2 })
        return
    end
    local ok = throwKnifeAt(t)
    EterniumUI:Notify({ Title = "Combat", Content = ok and ("Knife thrown at " .. t.Name) or "Knife remote not found.", Style = ok and "Success" or "Error", Duration = 2 })
end })
CombatTab:AddButton({ Title = "Kill Everyone", Description = "Knife aura that hits every player for 5 seconds", ButtonText = "Activate", Callback = function()
    if not isLocalMurderer() then
        EterniumUI:Notify({ Title = "Combat", Content = "You are not the murderer.", Style = "Error", Duration = 2 })
        return
    end
    if killAllAura() then
        EterniumUI:Notify({ Title = "Combat", Content = "Kill aura active for 5 seconds.", Style = "Success", Duration = 2 })
    else
        EterniumUI:Notify({ Title = "Combat", Content = "No knife equipped.", Style = "Error", Duration = 2 })
    end
end })

VisualsTab:AddSection({ Title = "Character Visuals" })
VisualsTab:AddToggle({ Title = "Force Field Body", Description = "Apply ForceField material to all body parts", Flag = "ForceField", Default = false, Callback = function(v)
    EterniumVisualSettings.ForceField = v
    applyForceField()
end })
VisualsTab:AddColorPicker({ Title = "Force Field Color", Description = "Color of the force field material", Default = Color3.fromRGB(0, 170, 255), Flag = "FFColor", Callback = function(c)
    EterniumVisualSettings.ForceFieldColor = c
    if EterniumVisualSettings.ForceField then applyForceField() end
end })
VisualsTab:AddToggle({ Title = "Character Aura", Description = "Attach particle aura models to your character", Flag = "AuraOn", Default = false, Callback = function(v)
    EterniumVisualSettings.AuraOn = v
    applyAuras()
end })
VisualsTab:AddDropdown({ Title = "Aura Types", Description = "Pick which aura effects to stack", Multi = true, Values = { "angel", "starlight", "heavenly", "ribbon", "sakura", "wind", "flow", "star" }, Default = {}, Flag = "AuraSel", Callback = function(list)
    EterniumVisualSettings.AuraSel = {}
    for _, name in ipairs(list) do EterniumVisualSettings.AuraSel[name] = true end
    if EterniumVisualSettings.AuraOn then applyAuras() end
end })
VisualsTab:AddToggle({ Title = "Kill Effect", Description = "Spawn a neon clone of whoever you kill", Flag = "KillEffect", Default = false, Callback = function(v)
    EterniumVisualSettings.KillEffect = v
    setupKillEffect()
end })
VisualsTab:AddColorPicker({ Title = "Kill Effect Color", Description = "Color of the neon clones", Default = Color3.fromRGB(255, 0, 0), Flag = "KillColor", Callback = function(c) EterniumVisualSettings.KillEffectColor = c end })
VisualsTab:AddToggle({ Title = "China Hat", Description = "Glowing cone hat welded to your head", Flag = "ChinaHat", Default = false, Callback = function(v)
    EterniumVisualSettings.ChinaHat = v
    applyChinaHat()
end })
VisualsTab:AddColorPicker({ Title = "China Hat Color", Description = "Color of the hat and its light", Default = Color3.fromRGB(255, 123, 123), Flag = "HatColor", Callback = function(c)
    EterniumVisualSettings.ChinaHatColor = c
    if EterniumVisualSettings.ChinaHat then applyChinaHat() end
end })

VisualsTab:AddSection({ Title = "Character Modifications" })
VisualsTab:AddToggle({ Title = "Headless", Description = "Hide your head without removing accessories", Flag = "Headless", Default = false, Callback = function(v)
    EterniumVisualSettings.Headless = v
    local applied = applyHeadless()
    if v and not applied then
        task.spawn(function()
            local character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
            local head = character:WaitForChild("Head", 8)
            if EterniumVisualSettings.Headless and LocalPlayer.Character == character and head then
                applyHeadless()
                EterniumUI:Notify({ Title = "Headless", Content = "Headless applied.", Style = "Success", Duration = 3 })
            elseif EterniumVisualSettings.Headless then
                EterniumUI:Notify({ Title = "Headless", Content = "Could not find your character's head.", Style = "Error", Duration = 4 })
            end
        end)
    elseif v then
        EterniumUI:Notify({ Title = "Headless", Content = "Headless applied.", Style = "Success", Duration = 3 })
    end
end })
VisualsTab:AddToggle({ Title = "Korblox", Description = "Apply the Korblox right leg on R6 and R15", Flag = "Korblox", Default = false, Callback = function(v)
    EterniumVisualSettings.Korblox = v
    applyKorblox()
end })
VisualsTab:AddToggle({ Title = "Remove Accessories", Description = "Remove your hats and accessories", Flag = "RemoveAccessories", Default = false, Callback = function(v)
    EterniumVisualSettings.RemoveAccessories = v
    if v then
        startAccessoryRemoval(LocalPlayer.Character)
    else
        stopAccessoryRemoval(true)
    end
end })

VisualsTab:AddSection({ Title = "Sky & Weather" })
VisualsTab:AddToggle({ Title = "RTX Shaders", Description = "Bloom, sunset sky and full lighting override", Flag = "RTX", Default = false, Callback = function(v)
    EterniumVisualSettings.RTX = v
    applyRTX()
end })
VisualsTab:AddToggle({ Title = "Custom Sky", Description = "Replace the skybox with a custom theme", Flag = "SkyOn", Default = false, Callback = function(v)
    EterniumVisualSettings.SkyOn = v
    applySky()
end })
VisualsTab:AddDropdown({ Title = "Sky Theme", Description = "Skybox preset to apply", Values = { "Sunset", "Night", "Minecraft", "Evening", "Purple", "Pink", "Chill" }, Default = "Sunset", Flag = "SkyType", Callback = function(v)
    EterniumVisualSettings.SkyType = v
    if EterniumVisualSettings.SkyOn then applySky() end
end })
VisualsTab:AddToggle({ Title = "Weather Effect", Description = "Rain or snow particles that follow you", Flag = "WeatherOn", Default = false, Callback = function(v)
    EterniumVisualSettings.WeatherOn = v
    applyWeather()
end })
VisualsTab:AddDropdown({ Title = "Weather Type", Description = "Particle preset for the weather", Values = { "LightRain", "Rain", "Snow" }, Default = "LightRain", Flag = "WeatherType", Callback = function(v)
    EterniumVisualSettings.WeatherType = v
    if EterniumVisualSettings.WeatherOn then applyWeather() end
end })
VisualsTab:AddColorPicker({ Title = "Weather Color", Description = "Tint of the weather particles", Default = Color3.fromRGB(200, 200, 255), Flag = "WeatherColor", Callback = function(c)
    EterniumVisualSettings.WeatherColor = c
    if EterniumVisualSettings.WeatherOn then applyWeather() end
end })
VisualsTab:AddSlider({ Title = "Weather Intensity", Description = "Particle spawn rate multiplier", Min = 0.1, Max = 10, Default = 1, Step = 0.1, Flag = "WeatherInt", Callback = function(v)
    EterniumVisualSettings.WeatherIntensity = v
    if EterniumState.weatherEmitter and EterniumState.weatherEmitter.Parent then
        local cfg = WEATHER_CONFIGS[EterniumVisualSettings.WeatherType]
        if cfg then EterniumState.weatherEmitter.Rate = cfg.BaseRate * v end
    end
end })

VisualsTab:AddSection({ Title = "Tool Manipulations" })
VisualsTab:AddToggle({ Title = "Tool Spin", Description = "Rotate your equipped tool continuously", Flag = "ToolSpin", Default = false, Callback = function(v)
    EterniumVisualSettings.ToolSpin = v
    if v then startToolSpin() else stopToolSpin() end
end })
VisualsTab:AddDropdown({ Title = "Spin Mode", Description = "Rotation pattern of the tool spin", Values = { "360 Forward", "360 Back", "Forward then Back" }, Default = "360 Forward", Flag = "SpinMode", Callback = function(v)
    EterniumVisualSettings.ToolSpinMode = v == "360 Forward" and 1 or v == "360 Back" and 2 or 3
    if EterniumVisualSettings.ToolSpin then startToolSpin() end
end })
VisualsTab:AddSlider({ Title = "Spin Speed", Description = "Rotations per second", Min = 0.1, Max = 5, Default = 1, Step = 0.1, Flag = "SpinSpeed", Callback = function(v)
    EterniumVisualSettings.ToolSpinSpeed = v
    if EterniumVisualSettings.ToolSpin then startToolSpin() end
end })
VisualsTab:AddToggle({ Title = "Force Field Tools", Description = "Apply ForceField material to your equipped tool", Flag = "FFTools", Default = false, Callback = function(v)
    EterniumVisualSettings.FFTools = v
    applyFFTools()
end })
VisualsTab:AddColorPicker({ Title = "Force Field Tools Color", Description = "Color of the tool force field", Default = Color3.fromRGB(255, 0, 255), Flag = "FFToolColor", Callback = function(c)
    EterniumVisualSettings.FFToolsColor = c
    if EterniumVisualSettings.FFTools then applyFFTools() end
end })

VisualsTab:AddSection({ Title = "Material Textures" })
VisualsTab:AddToggle({ Title = "Material Textures", Description = "Override every game material with a texture pack", Flag = "Textures", Default = false, Callback = function(v)
    EterniumVisualSettings.Textures = v
    applyTextures()
end })
VisualsTab:AddDropdown({ Title = "Texture Pack", Description = "Theme used for the material override", Values = { "minecraft", "playboi", "icey" }, Default = "minecraft", Flag = "TexTheme", Callback = function(v)
    EterniumVisualSettings.TextureTheme = v
    if EterniumVisualSettings.Textures then applyTextures() end
end })

VisualsTab:AddSection({ Title = "Lighting & Effects" })
VisualsTab:AddToggle({ Title = "Custom Lighting", Description = "Master switch for ambient and time overrides", Flag = "LightOn", Default = false, Callback = function(v)
    EterniumVisualSettings.LightOn = v
    if v then startLightLoop() else stopLightLoop() end
end })
VisualsTab:AddToggle({ Title = "Custom Ambient", Description = "Override the ambient light color", Flag = "AmbientOn", Default = false, Callback = function(v) EterniumVisualSettings.AmbientOn = v end })
VisualsTab:AddColorPicker({ Title = "Ambient Color", Description = "Color of the ambient light", Default = Color3.fromRGB(255, 123, 123), Flag = "AmbientColor", Callback = function(c) EterniumVisualSettings.AmbientColor = c end })
VisualsTab:AddToggle({ Title = "Custom Time", Description = "Lock the time of day", Flag = "TimeOn", Default = false, Callback = function(v) EterniumVisualSettings.TimeOn = v end })
VisualsTab:AddSlider({ Title = "Time Value", Description = "Hour of day from 0 to 24", Min = 0, Max = 24, Default = 12, Step = 0.5, Flag = "TimeValue", Callback = function(v) EterniumVisualSettings.TimeValue = v end })
VisualsTab:AddToggle({ Title = "Color Correction", Description = "Saturation, contrast and brightness filter", Flag = "CCOn", Default = false, Callback = function(v)
    EterniumVisualSettings.CCOn = v
    applyCC()
end })
VisualsTab:AddSlider({ Title = "Saturation", Description = "Color saturation from -1 to 1", Min = -1, Max = 1, Default = 0, Step = 0.05, Flag = "CCSat", Callback = function(v)
    EterniumVisualSettings.CCSat = v
    if EterniumState.ccEffect then EterniumState.ccEffect.Saturation = v end
end })
VisualsTab:AddSlider({ Title = "Contrast", Description = "Image contrast from -1 to 1", Min = -1, Max = 1, Default = 0, Step = 0.05, Flag = "CCCon", Callback = function(v)
    EterniumVisualSettings.CCCon = v
    if EterniumState.ccEffect then EterniumState.ccEffect.Contrast = v end
end })
VisualsTab:AddSlider({ Title = "Brightness", Description = "Image brightness from -1 to 1", Min = -1, Max = 1, Default = 0, Step = 0.05, Flag = "CCBri", Callback = function(v)
    EterniumVisualSettings.CCBri = v
    if EterniumState.ccEffect then EterniumState.ccEffect.Brightness = v end
end })

VisualsTab:AddSection({ Title = "Crosshair" })
VisualsTab:AddToggle({ Title = "Custom Crosshair", Description = "Rotating crosshair that replaces your cursor", Flag = "Crosshair", Default = false, Callback = function(v)
    EterniumVisualSettings.Crosshair = v
    applyCrosshair()
end })
VisualsTab:AddColorPicker({ Title = "Crosshair Color", Description = "Color of the crosshair lines", Default = Color3.fromRGB(255, 255, 255), Flag = "CrossColor", Callback = function(c)
    EterniumVisualSettings.CrosshairColor = c
    for _, line in ipairs(EterniumState.crossLines) do
        if line then line.Color = c end
    end
end })

ESPTab:AddSection({ Title = "Player ESP" })
ESPTab:AddToggle({ Title = "Player ESP", Description = "Highlight players with their role color", Flag = "PlayerESP", Default = false, Callback = function(v)
    EterniumESPSettings.PlayerESP = v
    refreshESP()
end })
ESPTab:AddDropdown({ Title = "Player ESP Roles", Description = "Which roles get highlighted", Multi = true, Values = { "Murderer", "Sheriff", "Innocent", "Hero" }, Default = { "Murderer", "Sheriff", "Innocent", "Hero" }, Flag = "PlayerESPRoles", Callback = function(list)
    EterniumESPSettings.PlayerESPRoles = { Murderer = false, Sheriff = false, Innocent = false, Hero = false }
    for _, r in ipairs(list) do EterniumESPSettings.PlayerESPRoles[r] = true end
    refreshESP()
end })
ESPTab:AddSection({ Title = "Name Tags" })
ESPTab:AddToggle({ Title = "Name ESP", Description = "Name tag with role color above each head", Flag = "NameESP", Default = false, Callback = function(v)
    EterniumESPSettings.NameESP = v
    refreshESP()
end })
ESPTab:AddDropdown({ Title = "Name ESP Roles", Description = "Which roles get name tags", Multi = true, Values = { "Murderer", "Sheriff", "Innocent", "Hero" }, Default = { "Murderer", "Sheriff", "Innocent", "Hero" }, Flag = "NameRoles", Callback = function(list)
    EterniumESPSettings.NameRoles = { Murderer = false, Sheriff = false, Innocent = false, Hero = false }
    for _, r in ipairs(list) do EterniumESPSettings.NameRoles[r] = true end
    refreshESP()
end })
ESPTab:AddDropdown({ Title = "Tag Options", Description = "Extra elements on the name tag", Multi = true, Values = { "2D Box", "Display Name", "Username", "Avatar" }, Default = { "Username" }, Flag = "TagOpts", Callback = function(list)
    EterniumESPSettings.Box2D = false
    EterniumESPSettings.DisplayName = false
    EterniumESPSettings.Username = false
    EterniumESPSettings.Avatar = false
    for _, opt in ipairs(list) do
        if opt == "2D Box" then EterniumESPSettings.Box2D = true
        elseif opt == "Display Name" then EterniumESPSettings.DisplayName = true
        elseif opt == "Username" then EterniumESPSettings.Username = true
        elseif opt == "Avatar" then EterniumESPSettings.Avatar = true end
    end
    refreshESP()
end })
ESPTab:AddSection({ Title = "Role Colors" })
ESPTab:AddColorPicker({ Title = "Murderer Color", Description = "Color used for murderer highlights", Default = Color3.fromRGB(255, 0, 0), Flag = "ColMurderer", Callback = function(c) ROLE_COLORS.Murderer = c; refreshESP() end })
ESPTab:AddColorPicker({ Title = "Sheriff Color", Description = "Color used for sheriff highlights", Default = Color3.fromRGB(0, 132, 255), Flag = "ColSheriff", Callback = function(c) ROLE_COLORS.Sheriff = c; refreshESP() end })
ESPTab:AddColorPicker({ Title = "Innocent Color", Description = "Color used for innocent highlights", Default = Color3.fromRGB(56, 255, 112), Flag = "ColInnocent", Callback = function(c) ROLE_COLORS.Innocent = c; refreshESP() end })
ESPTab:AddColorPicker({ Title = "Hero Color", Description = "Color used for hero highlights", Default = Color3.fromRGB(255, 200, 0), Flag = "ColHero", Callback = function(c) ROLE_COLORS.Hero = c; refreshESP() end })
ESPTab:AddSection({ Title = "Items & Beam" })
ESPTab:AddToggle({ Title = "Gun ESP", Description = "Highlight and label the dropped gun", Flag = "GunESP", Default = false, Callback = function(v)
    EterniumESPSettings.Gun = v
    applyGunESP()
end })
ESPTab:AddToggle({ Title = "Coin ESP", Description = "Highlight every coin on the map", Flag = "CoinESP", Default = false, Callback = function(v)
    EterniumESPSettings.Coin = v
    applyItemESP("Coin")
end })
ESPTab:AddColorPicker({ Title = "Coin Color", Description = "Color used for coin highlights", Default = Color3.fromRGB(255, 215, 0), Flag = "CoinColor", Callback = function(c)
    EterniumESPSettings.CoinColor = c
    if EterniumESPSettings.Coin then applyItemESP("Coin") end
end })
ESPTab:AddToggle({ Title = "Trap ESP", Description = "Highlight murderer traps in red", Flag = "TrapESP", Default = false, Callback = function(v) EterniumESPSettings.Trap = v end })
ESPTab:AddToggle({ Title = "Beam to Murderer", Description = "Path line that bends around walls", Flag = "Beam", Default = false, Callback = function(v)
    EterniumESPSettings.Beam = v
    if v then beamLoop() else beamStop() end
end })

FarmTab:AddSection({ Title = "Coin Farm" })
local function setFarm(type, state)
    if state then
        stopFarming()
        EterniumFarmSettings.On = true
        EterniumFarmSettings.Type = type
        EterniumState.farm.container = nil
        EterniumState.farm.containerCheck = 0
        clearDone()
        EterniumState.farm.allDone = false
        EterniumState.farm.seen = false
        EterniumState.farm.coinId = nil
        EterniumState.farm.collected = 0
        EterniumState.farm.total = 0
        EterniumState.farm.startTime = os.time()
        EterniumState.farm.bagBusy = false
        task.spawn(function()
            task.wait(0.3)
            local c = findTargetContainer(type)
            local total, collectible = 0, 0
            if c then total, collectible = countItems(c, type) end
            if total > 0 and collectible > 0 then
                EterniumUI:Notify({ Title = "Farm", Content = "Found " .. total .. " " .. type:lower() .. "s (" .. collectible .. " collectible).", Style = "Success", Duration = 3 })
            else
                EterniumUI:Notify({ Title = "Farm", Content = "No " .. type:lower() .. "s yet. Waiting for the round to start.", Style = "Warning", Duration = 3 })
            end
        end)
    else
        if EterniumFarmSettings.Type == type then
            EterniumFarmSettings.On = false
            EterniumFarmSettings.Type = nil
            stopFarming()
        end
    end
end

FarmTab:AddToggle({ Title = "Farm Coins", Description = "Lie down, fly through walls and collect every coin", Flag = "FarmCoins", Default = false, Callback = function(v) setFarm("Coin", v) end })

FarmTab:AddSection({ Title = "Bag Full Actions" })
FarmTab:AddToggle({ Title = "Reset When Bag Full", Description = "Innocent: respawn as soon as the bag is full", Flag = "BagReset", Default = false, Callback = function(v) EterniumFarmSettings.ResetBag = v end })
FarmTab:AddToggle({ Title = "Shoot Murderer When Bag Full", Description = "Sheriff: fire at the murderer when the bag is full", Flag = "BagShoot", Default = false, Callback = function(v) EterniumFarmSettings.ShootBag = v end })
FarmTab:AddToggle({ Title = "Kill All When Bag Full", Description = "Murderer: knife aura when the bag is full", Flag = "BagKillAll", Default = false, Callback = function(v) EterniumFarmSettings.KillAllBag = v end })
FarmTab:AddSection({ Title = "Live Stats" })
local statsPara = FarmTab:AddParagraph({ Title = "Live Stats", Content = "Status: Idle\nItems: 0/0\nSession: 00:00:00\nRate: 0/h" })
task.spawn(function()
    while not eterniumClosing do
        task.wait(1)
        if EterniumFarmSettings.On then
            local elapsed = os.time() - EterniumState.farm.startTime
            local hh = math.floor(elapsed / 3600)
            local mm = math.floor((elapsed % 3600) / 60)
            local ss = math.floor(elapsed % 60)
            local statusText = "Waiting for round"
            if EterniumState.farm.allDone then
                statusText = "Bag full"
            elseif EterniumState.farm.active then
                statusText = "Farming"
            elseif EterniumState.roundActive then
                statusText = "Waiting for coins"
            end
            local rate = 0
            if elapsed > 0 and EterniumState.farm.collected > 0 then
                rate = math.floor((EterniumState.farm.collected / elapsed) * 3600)
            end
            statsPara:Set(string.format("Status: %s\nItems: %d/%d\nSession: %02d:%02d:%02d\nRate: %d/h", statusText, EterniumState.farm.collected, EterniumState.farm.total, hh, mm, ss, rate))
        else
            statsPara:Set("Status: Idle\nItems: 0/0\nSession: 00:00:00\nRate: 0/h")
        end
    end
end)

MovementTab:AddSection({ Title = "Flight" })
MovementTab:AddToggle({ Title = "Fly", Description = "WASD to move, Space up, Ctrl down", Flag = "Fly", Default = false, Callback = function(v)
    EterniumMovementSettings.Fly = v
    if v then startFly() else stopFly() end
end })
MovementTab:AddSlider({ Title = "Fly Speed", Description = "Flight velocity", Min = 5, Max = 200, Default = 40, Step = 5, Flag = "FlySpeed", Callback = function(v) EterniumMovementSettings.FlySpeed = v end })
MovementTab:AddSection({ Title = "Modifiers" })
MovementTab:AddToggle({ Title = "Noclip", Description = "Walk through solid objects", Flag = "Noclip", Default = false, Callback = function(v)
    EterniumMovementSettings.Noclip = v
    if EterniumState.noclipConn then EterniumState.noclipConn:Disconnect(); EterniumState.noclipConn = nil end
    if v then
        EterniumState.noclipConn = RunService.Stepped:Connect(function() setNoClip(true) end)
    else
        if not EterniumState.farm.active then setNoClip(false) end
    end
end })
MovementTab:AddToggle({ Title = "Anti-Void", Description = "Return to last safe ground if you fall", Flag = "AntiVoid", Default = false, Callback = function(v)
    EterniumMiscSettings.AntiVoid = v
    if v then startVoid() else stopVoid() end
end })

TeleportTab:AddSection({ Title = "Roles" })
TeleportTab:AddButton({ Title = "To Murderer", Description = "Teleport next to the murderer", ButtonText = "Go", Callback = function()
    local m = getMurderer()
    local my = getRootPart()
    if m and m.Character and my then
        local h = m.Character:FindFirstChild("HumanoidRootPart")
        if h then my.CFrame = h.CFrame + Vector3.new(0, 4, 4) end
    else
        EterniumUI:Notify({ Title = "Teleport", Content = "No murderer found.", Style = "Warning", Duration = 2 })
    end
end })
TeleportTab:AddButton({ Title = "To Sheriff", Description = "Teleport next to the sheriff", ButtonText = "Go", Callback = function()
    local s = getSheriff()
    local my = getRootPart()
    if s and s.Character and my then
        local h = s.Character:FindFirstChild("HumanoidRootPart")
        if h then my.CFrame = h.CFrame + Vector3.new(0, 4, 4) end
    else
        EterniumUI:Notify({ Title = "Teleport", Content = "No sheriff found.", Style = "Warning", Duration = 2 })
    end
end })
TeleportTab:AddSection({ Title = "Map" })
TeleportTab:AddButton({ Title = "To Dropped Gun", Description = "Teleport to the gun on the ground", ButtonText = "Go", Callback = function()
    local g = findGunDrop()
    local my = getRootPart()
    if g and my then
        my.CFrame = g.CFrame + Vector3.new(0, 2, 0)
    else
        EterniumUI:Notify({ Title = "Teleport", Content = "No dropped gun found.", Style = "Warning", Duration = 2 })
    end
end })
TeleportTab:AddButton({ Title = "To Lobby", Description = "Teleport to the lobby spawn area", ButtonText = "Go", Callback = function()
    if not teleportLobby() then
        EterniumUI:Notify({ Title = "Teleport", Content = "Lobby spawn not found.", Style = "Warning", Duration = 2 })
    end
end })
TeleportTab:AddButton({ Title = "Map TP", Description = "Teleport to the current map spawn", ButtonText = "Go", Callback = function()
    if not teleportMap() then
        EterniumUI:Notify({ Title = "Teleport", Content = "Map spawn not found.", Style = "Warning", Duration = 2 })
    end
end })

PlayersTab:AddSection({ Title = "Spectate" })
PlayersTab:AddButton({ Title = "Spectate Murderer", Description = "Follow the murderer camera", ButtonText = "Watch", Callback = function()
    local m = getMurderer()
    if not m or not m.Character then
        EterniumUI:Notify({ Title = "Spectate", Content = "No murderer found.", Style = "Warning", Duration = 2 })
        return
    end
    local h = m.Character:FindFirstChildOfClass("Humanoid")
    if h then
        workspace.CurrentCamera.CameraSubject = h
        EterniumUI:Notify({ Title = "Spectate", Content = "Watching " .. m.DisplayName, Style = "Success", Duration = 2 })
    end
end })
PlayersTab:AddButton({ Title = "Spectate Sheriff", Description = "Follow the sheriff camera", ButtonText = "Watch", Callback = function()
    local s = getSheriff()
    if not s or not s.Character then
        EterniumUI:Notify({ Title = "Spectate", Content = "No sheriff found.", Style = "Warning", Duration = 2 })
        return
    end
    local h = s.Character:FindFirstChildOfClass("Humanoid")
    if h then
        workspace.CurrentCamera.CameraSubject = h
        EterniumUI:Notify({ Title = "Spectate", Content = "Watching " .. s.DisplayName, Style = "Success", Duration = 2 })
    end
end })
PlayersTab:AddButton({ Title = "Stop Spectating", Description = "Return to your own camera", ButtonText = "Stop", Callback = function()
    local h = getLocalHumanoid()
    if h then workspace.CurrentCamera.CameraSubject = h end
end })

EmotesTab:AddSection({ Title = "Animations" })
EmotesTab:AddButton({ Title = "Stop Emote", Description = "Stop the looping animation", ButtonText = "Stop", Callback = function()
    if EterniumState.emoteTrack then pcall(function() EterniumState.emoteTrack:Stop(0.1) end); EterniumState.emoteTrack = nil end
end })
for _, e in ipairs(EMOTES) do
    EmotesTab:AddButton({ Title = e.name, Description = "Loop this animation for everyone to see", ButtonText = "Play", Callback = function() playEmote(e.id) end })
end

ServerTab:AddSection({ Title = "Server" })
ServerTab:AddButton({ Title = "Rejoin Server", Description = "Reconnect to this server", ButtonText = "Rejoin", Callback = function()
    pcall(function() TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, LocalPlayer) end)
end })
ServerTab:AddButton({ Title = "Server Hop", Description = "Join the smallest available server", ButtonText = "Hop", Callback = function()
    local ok, result = pcall(function()
        local url = "https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=Asc&limit=100"
        return HttpService:JSONDecode(game:HttpGet(url))
    end)
    if not ok or not result or not result.data then
        EterniumUI:Notify({ Title = "Server", Content = "Could not fetch the server list.", Style = "Error", Duration = 3 })
        return
    end
    local pick = nil
    for _, srv in ipairs(result.data) do
        if srv.id ~= game.JobId and tonumber(srv.playing) < tonumber(srv.maxPlayers) then
            if not pick or (tonumber(srv.playing) or 0) < (tonumber(pick.playing) or 0) then pick = srv end
        end
    end
    if not pick then
        EterniumUI:Notify({ Title = "Server", Content = "No open servers found.", Style = "Warning", Duration = 3 })
        return
    end
    EterniumUI:Notify({ Title = "Server", Content = "Hopping to a server with " .. tostring(pick.playing) .. " players.", Style = "Info", Duration = 3 })
    task.wait(0.3)
    pcall(function() TeleportService:TeleportToPlaceInstance(game.PlaceId, pick.id, LocalPlayer) end)
end })

EterniumWindow:BuildConfigSection(ConfigTab)

workspace.DescendantAdded:Connect(function(obj)
    if eterniumClosing then return end
    if EterniumMiscSettings.AutoGun then
        local n = obj.Name
        if n == "GunDrop" or n == "DroppedGun" or n:lower():find("gundrop") then
            if not equippedGun() then
                task.wait(0.1)
                if not equippedGun() then grabGun(obj) end
            end
        end
    end
    if EterniumESPSettings.Trap and obj.Name == "Trap" then
        local hl = Instance.new("Highlight")
        hl.Name = "EterniumTrapESP"
        hl.Adornee = obj
        hl.FillColor = Color3.fromRGB(255, 60, 60)
        hl.FillTransparency = 0.5
        hl.OutlineColor = Color3.fromRGB(255, 60, 60)
        hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
        hl.Parent = obj
        table.insert(EterniumState.trapHLs, hl)
        EterniumUI:Notify({ Title = "Trap", Content = "Murderer placed a trap.", Style = "Warning", Duration = 3 })
    end
end)

UserInputService.JumpRequest:Connect(function()
    if eterniumClosing then return end
    if EterniumMovementSettings.Fly then EterniumState.flyUpUntil = tick() + 0.25 end
    if EterniumMiscSettings.InfJump then
        local h = getLocalHumanoid()
        if h then h:ChangeState(Enum.HumanoidStateType.Jumping) end
    end
end)

UserInputService.InputBegan:Connect(function(input, gp)
    if eterniumClosing then return end
    if gp then return end
    if UserInputService:GetFocusedTextBox() then return end
    if input.KeyCode == Enum.KeyCode.O then
        EterniumESPSettings.PlayerESP = not EterniumESPSettings.PlayerESP
        refreshESP()
    elseif input.KeyCode == Enum.KeyCode.B then
        EterniumAimSettings.AutoFire = not EterniumAimSettings.AutoFire
    end
end)

RunService.Heartbeat:Connect(function()
    if eterniumClosing then return end
    if EterniumVisualSettings.ForceField then applyForceField() end
    if EterniumVisualSettings.FFTools then applyFFTools() end
end)

local function bindPlayer(p)
    if eterniumClosing then return end
    p.CharacterAdded:Connect(function(char)
        if eterniumClosing then return end
        task.wait(0.1)
        if EterniumESPSettings.PlayerESP or EterniumESPSettings.NameESP then
            applyESP(p)
        end
    end)
    p.CharacterRemoving:Connect(function() clearHL(p) end)
    if p.Character and (EterniumESPSettings.PlayerESP or EterniumESPSettings.NameESP) then
        applyESP(p)
    end
end
for _, p in ipairs(Players:GetPlayers()) do
    bindPlayer(p)
    bindPlayerRoles(p)
end
Players.PlayerAdded:Connect(function(p)
    if eterniumClosing then return end
    bindPlayer(p)
    bindPlayerRoles(p)
end)
Players.PlayerRemoving:Connect(function(p)
    clearHL(p)
    EterniumState.roleCache[p.Name] = nil
    if EterniumState.murdererCache.plr == p then EterniumState.murdererCache.plr = nil end
    if p == LocalPlayer and EterniumMiscSettings.AutoRejoin then
        pcall(function()
            TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, p)
        end)
    end
end)

task.spawn(function()
    while not eterniumClosing do
        RunService.Heartbeat:Wait()
        if EterniumMiscSettings.AutoRejoin then
            local lp = Players.LocalPlayer
            if not lp or not lp.Parent then
                pcall(function()
                    TeleportService:Teleport(game.PlaceId)
                end)
                break
            end
        end
    end
end)

if LocalPlayer.Character then bindToolSpin(LocalPlayer.Character) end

LocalPlayer.CharacterAppearanceLoaded:Connect(function(char)
    if eterniumClosing or char ~= LocalPlayer.Character then return end
    if EterniumVisualSettings.Headless then applyHeadless() end
    if EterniumVisualSettings.Korblox then applyKorblox() end
    if EterniumVisualSettings.RemoveAccessories then startAccessoryRemoval(char) end
end)

LocalPlayer.CharacterAdded:Connect(function(char)
    if eterniumClosing then return end
    EterniumState.murdererCache.plr = nil
    EterniumState.murdererCache.time = 0
    EterniumState.safeCF = nil
    EterniumState.emoteTrack = nil
    EterniumState.spinGrip = nil
    if EterniumState.farm.holdConn then EterniumState.farm.holdConn:Disconnect(); EterniumState.farm.holdConn = nil end
    if EterniumState.farm.tween then pcall(function() EterniumState.farm.tween:Cancel() end); EterniumState.farm.tween = nil end
    farmStopNoclip()
    EterniumState.farm.active = false
    EterniumState.farm.laid = false
    EterniumState.farm.orig = {}
    if EterniumFarmSettings.On then
        EterniumState.farm.allDone = false
        EterniumState.farm.seen = false
        EterniumState.farm.coinId = nil
        EterniumState.farm.container = nil
        EterniumState.farm.containerCheck = 0
        EterniumState.farm.bagBusy = false
    end
    clearBeam()
    restoreNormalGravity()
    char:WaitForChild("Humanoid")
    task.wait(0.5)
    if EterniumVisualSettings.RemoveAccessories then startAccessoryRemoval(char) end
    bindToolSpin(char)
    if EterniumMovementSettings.Fly then startFly() end
    local h = getLocalHumanoid()
    if h then
        h.WalkSpeed = EterniumMovementSettings.WalkSpeed
        h.JumpPower = EterniumMovementSettings.JumpPower
        h.UseJumpPower = true
    end
    if EterniumVisualSettings.ForceField then applyForceField() end
    if EterniumVisualSettings.AuraOn then applyAuras() end
    if EterniumVisualSettings.ChinaHat then applyChinaHat() end
    if EterniumVisualSettings.Headless then applyHeadless() end
    if EterniumVisualSettings.Korblox then applyKorblox() end
    if EterniumVisualSettings.ToolSpin then startToolSpin() end
    refreshESP()
end)

task.spawn(function()
    while not eterniumClosing do
        task.wait(1)
        if EterniumESPSettings.PlayerESP or EterniumESPSettings.NameESP or EterniumESPSettings.Gun or EterniumESPSettings.Coin then refreshESP() end
    end
end)


local eterniumShutdownComplete = false
EterniumUI._EterniumShutdown = function()
    if eterniumShutdownComplete then return end
    eterniumShutdownComplete = true
    eterniumClosing = true

    if EterniumWindow._EterniumCleanup then
        pcall(EterniumWindow._EterniumCleanup)
    end

    local restoreHeadTransparency = EterniumVisualSettings.Headless or next(EterniumState.headlessOriginals) ~= nil
    local restoreKorblox = EterniumVisualSettings.Korblox or EterniumState.korbloxState.character ~= nil
    local restoreRTX = EterniumVisualSettings.RTX or EterniumState.rtxOrig ~= nil
    local restoreSky = EterniumVisualSettings.SkyOn or EterniumState.skyOrig ~= nil or EterniumState.skyCreated ~= nil
    local restoreTextures = EterniumVisualSettings.Textures or #EterniumState.texObjects > 0

    EterniumAimSettings.Trigger = false
    EterniumAimSettings.AutoFire = false
    EterniumAimSettings.AutoKill = false
    EterniumAimSettings.AutoThrow = false
    EterniumMiscSettings.InfJump = false
    EterniumMiscSettings.AntiAFK = false
    EterniumMiscSettings.AutoGun = false
    EterniumMiscSettings.SilentAim = false
    EterniumMiscSettings.AntiVoid = false
    EterniumMiscSettings.AutoRejoin = false
    EterniumMovementSettings.Fly = false
    EterniumMovementSettings.Noclip = false
    EterniumFarmSettings.On = false
    EterniumFarmSettings.Type = nil
    EterniumFarmSettings.ResetBag = false
    EterniumFarmSettings.ShootBag = false
    EterniumFarmSettings.KillAllBag = false

    EterniumVisualSettings.ForceField = false
    EterniumVisualSettings.AuraOn = false
    EterniumVisualSettings.KillEffect = false
    EterniumVisualSettings.ChinaHat = false
    EterniumVisualSettings.Headless = false
    EterniumVisualSettings.Korblox = false
    EterniumVisualSettings.RemoveAccessories = false
    pcall(function() stopAccessoryRemoval(true) end)
    EterniumVisualSettings.RTX = false
    EterniumVisualSettings.SkyOn = false
    EterniumVisualSettings.WeatherOn = false
    EterniumVisualSettings.Crosshair = false
    EterniumVisualSettings.ToolSpin = false
    EterniumVisualSettings.FFTools = false
    EterniumVisualSettings.Textures = false
    EterniumVisualSettings.LightOn = false
    EterniumVisualSettings.AmbientOn = false
    EterniumVisualSettings.TimeOn = false
    EterniumVisualSettings.CCOn = false

    EterniumESPSettings.PlayerESP = false
    EterniumESPSettings.NameESP = false
    EterniumESPSettings.Gun = false
    EterniumESPSettings.Trap = false
    EterniumESPSettings.Beam = false
    EterniumESPSettings.Coin = false

    local connections = {
        EterniumState.fadeConn, EterniumState.noclipConn, EterniumState.afkConn, EterniumState.flyConn,
        EterniumState.triggerConn, EterniumState.fireConn, EterniumState.killConn, EterniumState.throwConn, EterniumState.voidConn,
        EterniumState.beamConn, EterniumState.weatherConn, EterniumState.crossConn, EterniumState.spinConn, EterniumState.lightConn,
        EterniumState.farm.holdConn, EterniumState.farm.noclipConn,
    }
    for _, connection in ipairs(connections) do
        if connection then pcall(function() connection:Disconnect() end) end
    end
    EterniumState.fadeConn = nil
    EterniumState.noclipConn = nil
    EterniumState.afkConn = nil
    EterniumState.flyConn = nil
    EterniumState.triggerConn = nil
    EterniumState.fireConn = nil
    EterniumState.killConn = nil
    EterniumState.throwConn = nil
    EterniumState.voidConn = nil
    EterniumState.beamConn = nil
    EterniumState.weatherConn = nil
    EterniumState.crossConn = nil
    EterniumState.spinConn = nil
    EterniumState.lightConn = nil

    for _, connection in ipairs(EterniumState.killConns) do
        if connection then pcall(function() connection:Disconnect() end) end
    end
    table.clear(EterniumState.killConns)

    pcall(stopFarming)
    pcall(farmStopNoclip)
    pcall(farmRestoreParts)
    pcall(restoreNormalGravity)
    pcall(stopFly)
    pcall(stopVoid)
    pcall(function() setNoClip(false) end)

    pcall(applyForceField)
    pcall(clearAuras)
    pcall(setupKillEffect)
    pcall(applyChinaHat)
    if restoreHeadTransparency then pcall(applyHeadless) end
    if restoreKorblox then pcall(applyKorblox) end
    pcall(stopLightLoop)
    if restoreRTX then pcall(applyRTX) end
    if restoreSky then pcall(applySky) end
    pcall(applyWeather)
    pcall(applyCrosshair)
    pcall(stopToolSpin)
    pcall(applyFFTools)
    if restoreTextures then pcall(clearTextures) end
    pcall(applyCC)

    for part, data in pairs(EterniumState.ffOrig) do
        if part and part.Parent then
            pcall(function()
                part.Material = data.mat
                part.Color = data.col
            end)
        end
        EterniumState.ffOrig[part] = nil
    end
    for part, data in pairs(EterniumState.ffToolOrig) do
        if part and part.Parent then
            pcall(function()
                part.Material = data.Material
                part.Color = data.Color
            end)
        end
        EterniumState.ffToolOrig[part] = nil
    end

    pcall(clearAllHL)
    pcall(applyGunESP)
    pcall(clearItemHL, "Coin")
    pcall(beamStop)
    for _, highlight in ipairs(EterniumState.trapHLs) do
        if highlight and highlight.Parent then pcall(function() highlight:Destroy() end) end
    end
    table.clear(EterniumState.trapHLs)

    if EterniumState.fovGui then
        pcall(function() EterniumState.fovGui:Destroy() end)
        EterniumState.fovGui = nil
    end
    if EterniumState.emoteTrack then
        pcall(function() EterniumState.emoteTrack:Stop(0.1) end)
        EterniumState.emoteTrack = nil
    end

    local humanoid = getLocalHumanoid()
    if humanoid then
        pcall(function()
            humanoid.PlatformStand = false
            humanoid.WalkSpeed = originalHumanoidSettings.WalkSpeed or 16
            humanoid.JumpPower = originalHumanoidSettings.JumpPower or 50
            if originalHumanoidSettings.UseJumpPower ~= nil then
                humanoid.UseJumpPower = originalHumanoidSettings.UseJumpPower
            else
                humanoid.UseJumpPower = true
            end
            humanoid.PlatformStand = originalHumanoidSettings.PlatformStand == true
            if originalHumanoidSettings.FallingDown ~= nil then
                humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown, originalHumanoidSettings.FallingDown)
            end
            if originalHumanoidSettings.Ragdoll ~= nil then
                humanoid:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, originalHumanoidSettings.Ragdoll)
            end
            if originalHumanoidSettings.Seated ~= nil then
                humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated, originalHumanoidSettings.Seated)
            end
        end)
    end
    if workspace.CurrentCamera and humanoid then
        pcall(function() workspace.CurrentCamera.CameraSubject = humanoid end)
    end
    UserInputService.MouseIconEnabled = originalMouseIconEnabled
end

EterniumUI:Notify({ Title = "Eternium", Content = "Loaded v" .. ETERNIUM_VERSION, Style = "Success", Duration = 3 })
