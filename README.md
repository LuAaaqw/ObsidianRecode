# Unified Obsidian UI Library


A single-file Luau UI library built from the uploaded current Obsidian `Library.lua`, with compatible Resonance v2.9 add-ons embedded.

## Included in one file

- **Current Obsidian core** — window, tabs, groupboxes, tabboxes, pop-outs, search, notifications, dialogs, loading UI, keybind menu, color picker, viewport, image/video elements and current animation behavior.
- **Resonance v2.9 compatibility** — restores `Library:GetSwatchBorder(Color3)`.
- **Lucide icons** — an embedded offline fallback provider is installed automatically. It uses the Roblox asset-ID fallback, so the library does not need to download a separate `Icons.lua` or icon sprite sheets. A custom icon provider can still be supplied with `Library:SetIconModule(provider)`.
- **ThemeManager** — embedded and available as `Library.ThemeManager`.
- **SaveManager** — embedded and available as `Library.SaveManager`.

The newer Obsidian implementations of pop-out sizing, disabled dropdown value positioning, Cursor methods, tab transitions and window fading were kept. The older `FadeInstance` helper was not copied because the current core uses a `CanvasGroup`-based transition instead.

## Load

Publish `Library.lua` to GitHub, then load it from your Raw URL:

```lua
local Library = loadstring(game:HttpGet(
    "https://raw.githubusercontent.com/OWNER/REPOSITORY/main/Library.lua"
))()

local Window = Library:CreateWindow({
    Title = "My Hub",
    Footer = "My Hub",
})

local SettingsTab = Window:AddTab("Settings")
Library.ThemeManager:ApplyToTab(SettingsTab)
Library.SaveManager:BuildConfigSection(SettingsTab)

-- Optional: load the saved autoload configuration after building the UI.
Library.SaveManager:LoadAutoloadConfig()
```

The library is returned directly, rather than a wrapper table. No separate `Icons.lua`, `ThemeManager.lua`, or `SaveManager.lua` is required.

## Manager access

```lua
local ThemeManager = Library.ThemeManager
local SaveManager = Library.SaveManager

ThemeManager:SetFolder("MyHub")
SaveManager:SetFolder("MyHub")
SaveManager:SetSubFolder("MyGame") -- optional
```

Call `ThemeManager:ApplyToTab(tab)` or `ThemeManager:ApplyToGroupbox(groupbox)` to create the theme controls. Call `SaveManager:BuildConfigSection(tab)` to create configuration controls.

## Runtime requirements

This source targets a Luau executor environment. Some features require executor filesystem functions (`isfile`, `isfolder`, `writefile`, `makefolder`, `listfiles`) and clipboard support. Without filesystem APIs, the main UI still loads, but persistent theme/config saving is unavailable. The embedded icon fallback does not require file access or an extra HTTP request.

Review all code before execution. This is not a Roblox Studio drop-in ModuleScript.

## Source and redistribution notes

The Obsidian core is derived from the upstream `deividcomsono/Obsidian` source. The embedded managers, compatibility helper and Roblox Lucide adapter were taken from the supplied Resonance v2.9 bundle. Lucide and Feather notices are included in `NOTICE.txt`.

**Important:** the supplied Resonance notice contains `Copyright (c) 2026 Project Resonance. All rights reserved.` This package preserves that notice; it does not grant permission to redistribute Project Resonance-owned modifications. Obtain the relevant permission before publishing the merged source publicly. The exact upstream MIT `LICENSE` for the `mstudio45/lucide-roblox-direct` adapter must also be copied from its repository into the release. The Obsidian MIT and Lucide ISC / Feather MIT notices are retained separately.

This package does not claim affiliation with or endorsement by Obsidian or Project Resonance.
