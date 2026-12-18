## Loadstring

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/undeited/eternium/refs/heads/main/loader.lua?v=1.2.2"))()
```

## Supported Games

- [Murder Mystery 2](https://www.roblox.com/games/142823291/Murder-Mystery-2)
- [Giant Simulator: REBORN](https://www.roblox.com/games/12645083079/Giant-Simulator-REBORN)
- [Fling Things And People](https://www.roblox.com/games/6961824067/Fling-Things-and-People)
- [Muscle Legends](https://www.roblox.com/games/3623096087/Muscle-Legends)
- [Steal An Egg](https://www.roblox.com/games/107778070777162/Steal-An-Egg)

Version: 1.2.2

Settings includes config save/load, autoload, delete/reset, Auto-Save control, and the full 7,907-entry ISO language catalogue. UI text uses asynchronous online translation for supported language codes, saves completed translations in a local cache, and refreshes controls when translations finish. Format placeholders are protected. Languages without a provider translation model remain selectable but use English fallback. Internet access is required for first-time translations.

Lucide icons use the complete [lucide-roblox-direct](https://github.com/notpoiu/lucide-roblox-direct) sprite registry. On first use, Eternium fetches the pinned registry and prebuilt sprite sheets. Executors with local asset-cache APIs save the sheets for later use; other supported environments use the registry's hosted Roblox image assets. Internet access is required for the initial load.

Online translation first uses public LibreTranslate-compatible endpoints when the executor provides an HTTP request function, then uses Google's public translation web endpoint as fallback. The Google translation language mappings include the published NMT language codes where they match the catalogue. Public services can rate-limit, change availability, or alter supported languages. Translated strings are cached locally when filesystem APIs are available.
