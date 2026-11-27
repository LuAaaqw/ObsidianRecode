-- RECODE_PATCH: self-preserving-obfuscation-v2
local v1 = (cloneref or clonereference or function(v2: any)
    return v2
end)
local v3: CoreGui = v1(game:GetService("CoreGui"))
local v4: GuiService = v1(game:GetService("GuiService"))
local v5: Players = v1(game:GetService("Players"))
local v6: RunService = v1(game:GetService("RunService"))
local v7: SoundService = v1(game:GetService("SoundService"))
local v8: UserInputService = v1(game:GetService("UserInputService"))
local v9: TextService = v1(game:GetService("TextService"))
local v10: Teams = v1(game:GetService("Teams"))
local v11: TweenService = v1(game:GetService("TweenService"))

local v12 = getgenv or function()
    return shared
end
local v13 = setclipboard or nil
local v14 = protectgui or (syn and syn.protect_gui) or function() end
local v15 = gethui or function()
    return v3
end

local v16 = v5.LocalPlayer or v5.PlayerAdded:Wait()
local v17 = v1(v16:GetMouse())

local v18 = {}
local v19 = {}
local v20 = {}
local v21 = {}
local v22 = {}

local v23 = "https://raw.githubusercontent.com/deividcomsono/Obsidian/refs/heads/main/"
local v24 = {}
local v25 = {
    TransparencyTexture = {
        RobloxId = 139785960036434,
        Path = "Obsidian/assets/TransparencyTexture.png",
        URL = v23 .. "assets/TransparencyTexture.png",

        Id = nil,
    },

    SaturationMap = {
        RobloxId = 4155801252,
        Path = "Obsidian/assets/SaturationMap.png",
        URL = v23 .. "assets/SaturationMap.png",

        Id = nil,
    },

    LoadingIcon = {
        RobloxId = 97544096941083,
        Path = "Obsidian/assets/LoadingIcon.png",
        URL = v23 .. "assets/LoadingIcon.png",

        Id = nil,
    },

    CheckIcon = {
        RobloxId = 97682394690683,
        Path = "Obsidian/assets/CheckIcon.png",
        URL = v23 .. "assets/CheckIcon.png",

        Id = nil,
    },
}
do
    local function v26(v27: string, v28: boolean?)
        if not isfolder or not makefolder then
            return
        end

        local v29 = v27:split("/")
        local v30 = ""

        if v28 then
            table.remove(v29, #v29)
        end

        for v31, v32 in ipairs(v29) do
            if not isfolder(v30 .. v32) then
                makefolder(v30 .. v32)
            end

            v30 = v30 .. v32 .. "/"
        end

        return v30
    end

    function v24.AddAsset(
        v33: string,
        v34: number,
        v35: string,
        v36: boolean?
    )
        if v25[v33] ~= nil then
            error(string.format("Asset %q already exists", v33))
        end

        assert(typeof(v34) == "number", "RobloxAssetId must be a number")

        v25[v33] = {
            RobloxId = v34,
            Path = string.format("Obsidian/custom_assets/%s", v33),
            URL = v35,

            Id = nil,
        }

        v24.DownloadAsset(v33, v36)
    end

    function v24.GetAsset(v37: string)
        if not v25[v37] then
            return nil
        end

        local v38 = v25[v37]
        if v38.Id then
            return v38.Id
        end

        local v39 = string.format("rbxassetid://%s", v38.RobloxId)

        if getcustomasset then
            local v40, v41 = pcall(getcustomasset, v38.Path)

            if v40 and v41 then
                v39 = v41
            end
        end

        v38.Id = v39
        return v39
    end

    function v24.DownloadAsset(v42: string, v43: boolean?)
        if not getcustomasset or not writefile or not isfile then
            return false, "missing functions"
        end

        local v44 = v25[v42]

        v26(v44.Path, true)

        if v43 ~= true and isfile(v44.Path) then
            return true, nil
        end

        local v45, v46 = pcall(function()
            writefile(v44.Path, game:HttpGet(v44.URL))
        end)

        return v45, v46
    end

    for v47, v48 in v25 do
        v24.DownloadAsset(v47)
    end
end

local v49 = {
    LocalPlayer = v16,
    IsRobloxFocused = true,

    --// Device \\--
    DevicePlatform = nil,
    IsMobile = false,

    --// Obsidian Windows \\--
    ScreenGui = nil,
    Floats = nil,
    Overlay = nil,

    Window = nil,
    WindowContainer = nil,

    --// Search \\--
    SearchText = "",
    Searching = false,
    GlobalSearch = false,
    LastSearchTab = nil,

    --// Tabs \\--
    ActiveTab = nil,
    PreviousTab = nil,
    Tabs = {},
    TabButtons = {},

    --// Dependency Boxes \\--
    DependencyBoxes = {},

    --// Keybinds Frame \\--
    KeybindFrame = nil,
    KeybindContainer = nil,
    KeybindToggles = {},
    KeybindMenu = nil,

    --// Notifications \\--
    Notifications = {},
    NotifySide = "Right",
    NotifyTweenInfo = TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),

    --// Dialogues \\--
    Dialogues = {},
    ActiveDialog = nil,

    --// Loading Window \\--
    ActiveLoading = nil,

    --// Context Menu \\--
    ContextMenus = {}, 

    --// Corners \\--
    Corners = {},
    SpecificCorners = {},

    --// Animations \\--
    TweenInfo = TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),

    TabTransitionInfo = TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
    TabSwipeOffset = 26,
    TabSwipeFrom = "bottom",

    WindowAnimationInfo = TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
    DropdownTransitionInfo = TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
    KeyPickerTransitionInfo = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),

    GroupboxTweenInfo = TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
    RotatingChevronTweenInfo = TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out),

    Animations = {
        ToggleWindow = false,
        TabSwitch = false,
        Groupbox = false,
        Dropdown = false,
        KeyPicker = false
    },

    --// States \\--
    Toggled = false,
    Unloaded = false,

    --// Elements \\--
    Labels = v18,
    Buttons = v19,
    Toggles = v20,
    Options = v21,

    --// Options \\--
    ToggleKeybind = Enum.KeyCode.RightControl,
    ShowToggleFrameInKeybinds = true,

    NotifyOnError = false,
    ShowCustomCursor = true,
    ForceCheckbox = false,

    CantDragForced = false,
    DraggableElements = {},

    --// Pop Out \\--
    PopOutSnapDistance = 80,
    PopOutDragThreshold = 8,
    PopOutHoldTime = 0.15,

    --// Signals \\--
    Signals = {},
    UnloadSignals = {},

    OriginalMinSize = Vector2.new(480, 360),
    MinSize = Vector2.new(480, 360),
    DPIScale = 1,
    CornerRadius = 4,

    --// Scheme \\--
    IsLightTheme = false,
    Scheme = {
        BackgroundColor = Color3.fromRGB(15, 15, 15),
        MainColor = Color3.fromRGB(25, 25, 25),
        AccentColor = Color3.fromRGB(125, 85, 255),
        OutlineColor = Color3.fromRGB(40, 40, 40),
        FontColor = Color3.new(1, 1, 1),
        Font = Font.fromEnum(Enum.Font.Code),

        RedColor = Color3.fromRGB(255, 50, 50),
        DestructiveColor = Color3.fromRGB(220, 38, 38),
        DarkColor = Color3.new(0, 0, 0),
        WhiteColor = Color3.new(1, 1, 1),

        BackgroundImage = ""
    },

    --// Registry \\--
    Registry = {},
    Scales = {},
    ScalesOffset = {},

    --// Mouse \\--
    OriginalMouseIconEnabled = v8.MouseIconEnabled,
    ShowCursorBinding = string.sub(tostring({}), 10),

    --// Image Manager \\--
    ImageManager = v24,

    --// Misc \\--
    Notify = nil, Toggle = nil -- we love luau lsp
}

if v6:IsStudio() then
    if v8.TouchEnabled and not v8.MouseEnabled then
        v49.IsMobile = true
        v49.OriginalMinSize = Vector2.new(480, 240)
    else
        v49.IsMobile = false
        v49.OriginalMinSize = Vector2.new(480, 360)
    end
else
    pcall(function()
        v49.DevicePlatform = v8:GetPlatform()
    end)

    v49.IsMobile = (v49.DevicePlatform == Enum.Platform.Android or v49.DevicePlatform == Enum.Platform.IOS)
    v49.OriginalMinSize = v49.IsMobile and Vector2.new(480, 240) or Vector2.new(480, 360)
end

local v50 = {
    --// UI \\--
    Frame = {
        BorderSizePixel = 0,
    },
    ImageLabel = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
    },
    ImageButton = {
        AutoButtonColor = false,
        BorderSizePixel = 0,
    },
    ScrollingFrame = {
        BorderSizePixel = 0,
    },
    TextLabel = {
        BorderSizePixel = 0,
        FontFace = "Font",
        RichText = true,
        TextColor3 = "FontColor",
    },
    TextButton = {
        AutoButtonColor = false,
        BorderSizePixel = 0,
        FontFace = "Font",
        RichText = true,
        TextColor3 = "FontColor",
    },
    TextBox = {
        BorderSizePixel = 0,
        FontFace = "Font",
        PlaceholderColor3 = function()
            local v51, v52, v53 = v49.Scheme.FontColor:ToHSV()
            return Color3.fromHSV(v51, v52, v53 / 2)
        end,
        Text = "",
        TextColor3 = "FontColor",
    },
    UIListLayout = {
        SortOrder = Enum.SortOrder.LayoutOrder,
    },
    UIStroke = {
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
    },

    --// Library \\--
    Window = {
        Title = "No Title",
        Footer = "No Footer",

        Position = UDim2.fromOffset(6, 6),
        Size = UDim2.fromOffset(720, 600),
        IconSize = UDim2.fromOffset(30, 30),

        AutoShow = true,
        Center = true,
        Resizable = true,
        AlwaysOnTop = false,

        --// Window Snapping \\--
        Snapping = false,
        SnapDistance = 28,
        SnapMargin = 8,
        SnapAvoidCoreGui = true,

        SearchbarSize = UDim2.fromScale(1, 1),
        GlobalSearch = false,

        CornerRadius = 4,
        NotifySide = "Right",
        ShowCustomCursor = true,

        Font = Enum.Font.Code,
        ToggleKeybind = Enum.KeyCode.RightControl,

        ShowMobileButtons = true,
        MobileButtonsSide = "Left",

        UnlockMouseWhileOpen = true,

        EnableSidebarResize = false,
        EnableCompacting = true,
        DisableCompactingSnap = false,
        SidebarCompacted = false,
        MinContainerWidth = 256,

        --// Snapping \\--
        MinSidebarWidth = 128,
        SidebarCompactWidth = 48,
        SidebarCollapseThreshold = 0.5,

        --// Dragging \\--
        CompactWidthActivation = 128,

        --// Background \\--
        BackgroundImage = "",

        --// Animations \\--
        Animations = {
            ToggleWindow = false,
            TabSwitch = false,
            Groupbox = false,
            Dropdown = false,
            KeyPicker = false,
        },

        TabTransitionTime = 0.22,
        TabSwipeOffset = 26,
        TabSwipeFrom = "bottom",
        TabButtonsStyle = {
            Gap = 0,
            Padding = 0,
            CornerRadius = 0,
            Indicator = false,
            IndicatorWidth = 2,
            IndicatorHeight = 20,
        },
    },
    Groupbox = {
        Side = 1,
        Name = "Groupbox",
        IconName = nil,
        Description = nil,
        Visible = true,
        Collapsed = false,
        DisableCollapsing = false,
        MaxHeight = nil,
        PopOut = true,
        MaxPopOutHeight = nil,
        PopOutWidth = nil,
    },
    Tabbox = {
        Side = 1,
        Name = nil,
        MaxHeight = nil,
        PopOut = true,
        MaxPopOutHeight = nil,
        PopOutWidth = nil,
    },
    Settings = {
        Width = nil,
    },
    Dialog = {
        Title = "Dialog",
        Description = "Description",
        AutoDismiss = true,
        OutsideClickDismiss = true,
        FooterButtons = {}
    },
    Loading = {
        Title = "mspaint",
        Icon = 95816097006870,
        IconSize = UDim2.fromOffset(30, 30),

        LoadingIcon = v24.GetAsset("LoadingIcon"),
        LoadingIconColor = nil,
        LoadingIconTweenTime = 1,

        CurrentStep = 0,
        TotalSteps = 10,

        ShowSidebar = false,
        AutoResizeHeight = false,
        AlwaysOnTop = true,

        WindowWidth = 450,
        WindowHeight = 275,

        ContentWidth = 450,
        SidebarWidth = 250,
    },
    Toggle = {
        Text = "Toggle",
        Default = false,

        Callback = function() end,
        Changed = function() end,

        Risky = false,
        Disabled = false,
        Visible = true,
    },
    Input = {
        Text = "Input",
        Default = "",
        Finished = false,
        Numeric = false,
        ClearTextOnFocus = true,
        ClearTextOnBlur = false,
        Placeholder = "",
        AllowEmpty = true,
        EmptyReset = "---",

        Callback = function() end,
        Changed = function() end,
        VerifyValue = nil,

        Disabled = false,
        Visible = true,
    },
    Slider = {
        Text = "Slider",
        Default = 0,
        Min = 0,
        Max = 100,
        Rounding = 0,

        Prefix = "",
        Suffix = "",

        Callback = function() end,
        Changed = function() end,

        Disabled = false,
        Visible = true,

        AllowRightClickInput = true
    },
    Dropdown = {
        Values = {},
        DisabledValues = {},
        ValueImages = {},

        Multi = false,
        DragSelect = false,
        MaxVisibleDropdownItems = 8,
        KeepDisabledValuePosition = false,
        AutoWidth = false,

        Callback = function() end,
        Changed = function() end,

        Disabled = false,
        Visible = true,
    },
    Viewport = {
        Object = nil,
        Camera = nil,
        Clone = true,
        AutoFocus = true,
        Interactive = false,
        Height = 200,
        Visible = true,
    },
    Image = {
        Image = "",
        Transparency = 0,
        BackgroundTransparency = 0,
        Color = Color3.new(1, 1, 1),
        RectOffset = Vector2.zero,
        RectSize = Vector2.zero,
        ScaleType = Enum.ScaleType.Fit,
        Height = 200,
        Visible = true,
    },
    Video = {
        Video = "",
        Looped = false,
        Playing = false,
        Volume = 1,
        Height = 200,
        Visible = true,
    },
    UIPassthrough = {
        Instance = nil,
        Height = 24,
        Visible = true,
    },

    --// Addons \\-
    KeyPicker = {
        Text = "KeyPicker",

        Default = "None",
        DefaultModifiers = {},

        Blacklisted = {},
        BlacklistedModifiers = {},
        Whitelisted = {},
        WhitelistedModifiers = {},

        Mode = "Toggle",
        Modes = { "Always", "Toggle", "Hold" },
        SyncToggleState = false,

        Callback = function() end,
        ChangedCallback = function() end,
        Changed = function() end,
        Clicked = function() end,
    },
    ColorPicker = {
        Default = Color3.new(1, 1, 1),

        Resizable = true,

        Callback = function() end,
        Changed = function() end,
    },
}

local v54 = {
    Bottom = { 0, 1 },
    Right = { 1, 0 },
}
local v55 = {
    Left = { 0.5, 1 },
    Right = { 0.5, 1 },
}
local v56 = {
    left = 1,
    right = 2,
}

--// Scheme Functions \\--
local v57 = {
    RedColor = "Red",
    WhiteColor = "White",
    DarkColor = "Dark"
}

local v58 = {
    Red = "RedColor",
    White = "WhiteColor",
    Dark = "DarkColor"
}

local function v59(v60)
    if not v60 then
        return nil
    end

    local v61 = v57[v60]
    if v61 and v49.Scheme[v61] ~= nil then
        v49.Scheme[v60] = v49.Scheme[v61]
        v49.Scheme[v61] = nil

        return v49.Scheme[v60]
    end

    local v62 = v58[v60]
    if v62 and v49.Scheme[v62] ~= nil then
        warn(string.format("Scheme Value %q is deprecated, please use %q instead.", v60, v62))
        return v49.Scheme[v62]
    end

    return v49.Scheme[v60]
end

local function v63(): Color3
    local v64 = v49.Scheme.FontColor
    return (v64.R * 0.299 + v64.G * 0.587 + v64.B * 0.114) > 0.5 and v49.Scheme.DarkColor or v49.Scheme.WhiteColor
end

--// Basic Functions \\--
local function v65(v66, v67, v68)
    local v69 = Instance.new("BindableEvent")
    local v70 = v66:Once(function(...)
        if not v68 or typeof(v68) == "function" and v68(...) then
            v69:Fire(true)
        else
            v69:Fire(false)
        end
    end)
    task.delay(v67, function()
        v70:Disconnect()
        v69:Fire(false)
    end)

    local v71 = v69.Event:Wait()
    v69:Destroy()

    return v71
end

local function v72(v73: InputObject, v74: boolean?)
    return v73.UserInputType == Enum.UserInputType.MouseButton1
        or (v74 == true and v73.UserInputType == Enum.UserInputType.MouseButton2)
        or v73.UserInputType == Enum.UserInputType.Touch
end
local function v75(v76: InputObject, v77: boolean?)
    return v72(v76, v77)
        and v76.UserInputState == Enum.UserInputState.Begin
        and v49.IsRobloxFocused
end
local function v78(v79: InputObject)
    return (v79.UserInputType == Enum.UserInputType.MouseMovement or v79.UserInputType == Enum.UserInputType.Touch)
        and v79.UserInputState == Enum.UserInputState.Change
end
local function v80(v81: InputObject, v82: boolean?)
    return v72(v81, v82)
        and (v81.UserInputState == Enum.UserInputState.Begin or v81.UserInputState == Enum.UserInputState.Change)
        and v49.IsRobloxFocused
end
local function v83(v84: InputObject)
    return v84.UserInputType == Enum.UserInputType.MouseButton1 or
        v84.UserInputType == Enum.UserInputType.MouseButton2 or
        v84.UserInputType == Enum.UserInputType.MouseButton3
end
local function v85(v86: InputObject)
    return (v86.UserInputType == Enum.UserInputType.MouseMovement or v86.UserInputType == Enum.UserInputType.Touch)
        and v49.IsRobloxFocused
end

local function v87(v88: { [any]: any })
    local v89 = 0

    for v90, v91 in v88 do
        v89 += 1
    end

    return v89
end
local function v92(v93: { [any]: any })
    for v94 in v93 do
        if typeof(v94) ~= "number" or v94 < 1 or v94 % 1 ~= 0 then
            return false
        end
    end

    return true
end

local function v95(v96: any): boolean
    return typeof(v96) == "table" and v96.DropdownDivider == true
end

function v49:DropdownDivider(v97: string?)
    return { DropdownDivider = true, Title = v97 }
end

local function v98(v99: TweenBase, v100: boolean?)
    if not v99 then
        return
    end

    if v99.PlaybackState == Enum.PlaybackState.Playing then
        v99:Cancel()
    end

    if v100 == true then
        pcall(v99.Destroy, v99)
    end
end

local function v101(v102: string)
    return v102:match("^%s*(.-)%s*$")
end
local function v103(v104, v105)
    assert(v105 >= 0, "Invalid rounding number.")

    if v105 == 0 then
        return math.floor(v104)
    end

    return tonumber(string.format("%." .. v105 .. "f", v104))
end

--// Fuzzy Search \\--
local function v106(v107: string): string
    return (v107:lower():gsub("[\195\206\208][\128-\191]", function(v108)
        local v109 = utf8.codepoint(v108)
        if (v109 >= 0xC0 and v109 <= 0xDE and v109 ~= 0xD7) or (v109 >= 0x391 and v109 <= 0x3AB) or (v109 >= 0x410 and v109 <= 0x42F) then
            return utf8.char(v109 + 32)
        elseif v109 >= 0x400 and v109 <= 0x40F then
            return utf8.char(v109 + 80)
        end

        return v108
    end))
end

local function v110(v111: string, v112: string): (boolean, number)
    if v112 == "" then
        return true, 0
    end
    if v111 == "" then
        return false, 0
    end

    --// Fast path: literal substring match (also the best possible score) \\--
    local v113 = v111:find(v112, 1, true)
    if v113 then
        local v114 = v113 > 1 and v111:sub(v113 - 1, v113 - 1) or ""
        local v115 = v113 == 1 or v114:match("[%s%p_]") ~= nil

        return true, 1e5 - v113 + (v115 and 500 or 0) + (v112:len() * 5)
    end

    --// Fallback: fuzzy, in-order, non-consecutive character matching \\--
    local v116, v117 = {}, {}
    for v118 in v111:gmatch(utf8.charpattern) do table.insert(v116, v118) end
    for v119 in v112:gmatch(utf8.charpattern) do table.insert(v117, v119) end

    local v120, v121 = #v116, #v117
    if v121 > v120 then
        return false, 0
    end

    local v122 = 1
    local v123 = 0
    local v124 = 0
    local v125 = 0

    for v126 = 1, v120 do
        if v122 > v121 then
            break
        end

        if v116[v126] == v117[v122] then
            local v127 = v126 > 1 and v116[v126 - 1] or ""
            local v128 = v126 == 1 or v127:match("[%s%p_]") ~= nil

            v124 = (v125 == v126 - 1) and (v124 + 1) or 1
            v123 += 1 + (v128 and 6 or 0) + math.min(v124 - 1, 5) * 3

            v125 = v126
            v122 += 1
        end
    end

    if v122 <= v121 then
        return false, 0 --// Not every Search character was found, in order
    end

    v123 -= (v125 - v121) * 0.05 --// Slightly favour tighter matches
    return true, v123
end

local function v129(v130: string): string
    return (v130:gsub("%s+", ""))
end

local function v131(v132: any, v133: string): (boolean, number)
    if typeof(v132) ~= "string" or v132 == "" then
        return false, 0
    end

    return v110(v106(v132), v133)
end

local function v134(v135: any, v136: string): number
    if typeof(v135) ~= "string" or v135 == "" then
        return 0
    end

    local v137 = v129(v106(v135))
    local v138, v139 = v110(v137, v136)
    if not v138 then
        return 0
    end

    if v137 == v136 then
        v139 += 1000
    end

    return v139
end

local function v140(v141, v142: string, v143: boolean?): boolean
    if not v141 then
        return false
    end
    if v143 then
        return true
    end

    if v131(v141.Text, v142) then
        return true
    end
    if v131(v141.Tooltip, v142) then
        return true
    end
    if v131(v141.DisabledTooltip, v142) then
        return true
    end

    --// Optional: search inside Dropdown value lists, so e.g. searching a specific option name reveals the Dropdown that contains it \\--
    if typeof(v141.Values) == "table" then
        local v144 = 0
        for v145, v146 in v141.Values do
            v144 += 1
            if v144 > 200 then
                break
            end

            if v95(v146) then
                continue
            end

            if v131(v146, v142) or (typeof(v146) ~= "string" and v131(tostring(v146), v142)) then
                return true
            end
            if typeof(v145) == "string" and v131(v145, v142) then
                return true
            end
        end
    end

    return false
end

local function v147(v148: boolean?)
    local v149 = v5:GetPlayers()

    if v148 then
        local v150 = table.find(v149, v16)
        if v150 then
            table.remove(v149, v150)
        end
    end

    table.sort(v149, function(v151, v152)
        return v151.Name:lower() < v152.Name:lower()
    end)

    return v149
end
local function v153()
    local v154 = v10:GetTeams()

    table.sort(v154, function(v155, v156)
        return v155.Name:lower() < v156.Name:lower()
    end)

    return v154
end

function v49:UpdateDependencyBoxes()
    for v157, v158 in v49.DependencyBoxes do
        v158:Update(true)
    end

    if v49.Searching then
        v49:UpdateSearch(v49.SearchText)
    end
end

function v49:UpdateAddons(v159)
    if not v159 or not v159.Addons then
        return
    end

    for v160, v161 in v159.Addons do
        v161:Update()
    end
end

local function v162(v163, v164, v165: boolean?)
    local v166 = 0
    local v167 = 0

    for v168, v169 in v163.Elements do
        if v169.Type == "Divider" then
            v169.Holder.Visible = false
            continue
        elseif v169.SubButton then
            --// Check if any of the Buttons Name matches with Search
            local v170 = false

            --// Check if Search matches Element's Name and if Element is Visible
            if v140(v169, v164, v165) and v169.Visible then
                v170 = true
                v167 = math.max(v167, v134(v169.Text, v164))
            else
                v169.Base.Visible = false
            end
            if v140(v169.SubButton, v164, v165) and v169.SubButton.Visible then
                v170 = true
                v167 = math.max(v167, v134(v169.SubButton.Text, v164))
            else
                v169.SubButton.Base.Visible = false
            end
            v169.Holder.Visible = v170
            if v170 then
                v166 += 1
            end

            continue
        end

        --// Check if Search matches Element's Name and if Element is Visible
        if v169.Text and v140(v169, v164, v165) and v169.Visible then
            v169.Holder.Visible = true
            v166 += 1
            v167 = math.max(v167, v134(v169.Text, v164))
        else
            v169.Holder.Visible = false
        end
    end

    for v171, v172 in v163.DependencyBoxes do
        if not v172.Visible then
            continue
        end

        local v173, v174 = v162(v172, v164, v165)
        v166 += v173
        if v174 > v167 then
            v167 = v174
        end
    end

    v163.Holder.Visible = v166 > 0
    return v166, v167
end
local function v175(v176)
    for v177, v178 in v176.Elements do
        v178.Holder.Visible = v178.Visible ~= false

        if v178.SubButton then
            v178.Base.Visible = v178.Visible
            v178.SubButton.Base.Visible = v178.SubButton.Visible
        end
    end

    for v179, v180 in v176.DependencyBoxes do
        v175(v180)
    end

    v176.Holder.Visible = v176.Visible
    if v176.Visible then
        v176:Resize()
    end
end

--// Pop Out
function SyncPopOutVisibility(v181: any)
    if not v181.PopOutFloat then
        return
    end

    v181.PopOutFloat.Visible = v181.BoxHolder.Visible ~= false and v181.Visible ~= false
end

local function v182(v183: Instance, v184: Instance)
    local v185 = v49.Registry[v183]
    if v185 then
        local v186 = {}
        for v187, v188 in v185 do
            if v187 ~= "FontFace" then
                v186[v187] = v188
            end
        end
        if next(v186) then
            v49.Registry[v184] = v186
        end
    end

    local v189 = v183:GetChildren()
    local v190 = v184:GetChildren()
    for v191 = 1, math.min(#v189, #v190) do
        v182(v189[v191], v190[v191])
    end
end

local function v192(v193: GuiObject)
    for v194, v195 in v193:QueryDescendants("TextLabel, TextButton, TextBox") do
        v195.TextTransparency = math.max(v195.TextTransparency, 0.45)
    end

    for v196, v197 in v193:QueryDescendants("ImageLabel, ImageButton") do
        v197.ImageTransparency = math.max(v197.ImageTransparency, 0.45)
    end

    for v198, v199 in v193:QueryDescendants("GuiButton") do
        v199.Active = false
        v199.AutoButtonColor = false
    end
end

local function v200(v201: Vector2): boolean
    local v202 = v49.Window and v49.Window.MainFrame
    if not v202 or not v49.Toggled or not v202.Visible then
        return true
    end

    return not v49:MouseIsOverFrame(v202, v201)
end

local function v203(v204: Vector2): GuiObject?
    local v205: GuiObject? = nil
    local v206 = -math.huge
    local v207 = v49.Floats

    for v208, v209 in v49.DraggableElements do
        if not v209 or not v209.Parent or not v209.Visible then
            continue
        end
        if v207 and v209.Parent ~= v207 then
            continue
        end
        if not v49:MouseIsOverFrame(v209, v204) then
            continue
        end

        local v210 = tonumber(select(2, pcall(function() return v209:GetSiblingIndex() end))) or 0
        local v211 = v209.ZIndex * 100000 + v210
        if v211 >= v206 then
            v206 = v211
            v205 = v209
        end
    end

    return v205
end

local function v212(v213: any, v214: number): number
    local v215 = v213.PopOutFloat
    local v216 = v49.ScreenGui
    if not v215 or not v216 then
        return math.huge
    end

    local v217 = 12 * v49.DPIScale
    local v218 = v216.AbsolutePosition.Y + v216.AbsoluteSize.Y - v217
    local v219 = math.min(v218 - v215.AbsolutePosition.Y, v216.AbsoluteSize.Y * 0.9)
    local v220 = math.max(0, v219 / v49.DPIScale - v214)

    local v221 = v213.PopOutMaxHeight
    if typeof(v221) == "number" then
        return math.min(v220, math.max(0, v221))
    end

    return v220
end

--// Search
local function v222(v223, v224)
    if not v223 then
        return false, 0
    end

    local v225 = false
    local v226 = 0

    --// If the Tab itself matches Search (by name/description), don't filter out its contents -- pull everything in the Tab along with it \\--
    local v227 = v131(v223.Name, v224) or v131(v223.Description, v224)
    v226 = math.max(v226, v134(v223.Name, v224), v134(v223.Description, v224))

    for v228, v229 in v223.Groupboxes do
        if v229.Visible == false then
            continue
        end

        --// Optional: matching the Groupbox's own name/description reveals every element inside it, without needing each one to match too
        local v230 = v227 or (v131(v229.Name, v224) or v131(v229.Description, v224))
        v226 = math.max(v226, v134(v229.Name, v224), v134(v229.Description, v224))

        local v231 = 0
        for v232, v233 in v229.Elements do
            if v233.Type == "Divider" then
                v233.Holder.Visible = false
                continue
            elseif v233.SubButton then
                --// Check if any of the Buttons Name matches with Search
                local v234 = false
                if v140(v233, v224, v230) and v233.Visible then
                    v234 = true
                    v226 = math.max(v226, v134(v233.Text, v224))
                else
                    v233.Base.Visible = false
                end

                if v140(v233.SubButton, v224, v230) and v233.SubButton.Visible then
                    v234 = true
                    v226 = math.max(v226, v134(v233.SubButton.Text, v224))
                else
                    v233.SubButton.Base.Visible = false
                end

                v233.Holder.Visible = v234
                if v234 then
                    v231 += 1
                end

                continue
            end

            --// Check if Search matches Element's Name and if Element is Visible
            if v233.Text and v140(v233, v224, v230) and v233.Visible then
                v233.Holder.Visible = true
                v231 += 1
                v226 = math.max(v226, v134(v233.Text, v224))
            else
                v233.Holder.Visible = false
            end
        end

        for v235, v236 in v229.DependencyBoxes do
            if not v236.Visible then
                continue
            end

            local v237, v238 = v162(v236, v224, v230)
            v231 += v237
            if v238 > v226 then
                v226 = v238
            end
        end

        --// Update Groupbox Size and Visibility if found any element
        if v231 > 0 then
            v229:Resize()
            v225 = true
        end
        v229.BoxHolder.Visible = v231 > 0
        SyncPopOutVisibility(v229)
    end

    for v239, v240 in v223.Tabboxes do
        local v241 = 0
        local v242 = {}
        local v243 = {}

        for v244, v245 in v240.Tabs do
            v242[v245] = 0

            --// Optional: matching a Tabbox sub-tab's own name reveals every element inside it, without needing each one to match too
            local v246 = v227 or v131(v245.Name, v224)
            local v247 = v134(v245.Name, v224)
            v226 = math.max(v226, v247)

            for v248, v249 in v245.Elements do
                if v249.Type == "Divider" then
                    v249.Holder.Visible = false
                    continue
                elseif v249.SubButton then
                    --// Check if any of the Buttons Name matches with Search
                    local v250 = false
                    if v140(v249, v224, v246) and v249.Visible then
                        v250 = true
                        local v251 = v134(v249.Text, v224)
                        v247 = math.max(v247, v251)
                        v226 = math.max(v226, v251)
                    else
                        v249.Base.Visible = false
                    end

                    if v140(v249.SubButton, v224, v246) and v249.SubButton.Visible then
                        v250 = true
                        local v252 = v134(v249.SubButton.Text, v224)
                        v247 = math.max(v247, v252)
                        v226 = math.max(v226, v252)
                    else
                        v249.SubButton.Base.Visible = false
                    end

                    v249.Holder.Visible = v250
                    if v250 then
                        v242[v245] += 1
                    end

                    continue
                end

                --// Check if Search matches Element's Name and if Element is Visible
                if v249.Text and v140(v249, v224, v246) and v249.Visible then
                    v249.Holder.Visible = true
                    v242[v245] += 1
                    local v253 = v134(v249.Text, v224)
                    v247 = math.max(v247, v253)
                    v226 = math.max(v226, v253)
                else
                    v249.Holder.Visible = false
                end
            end

            for v254, v255 in v245.DependencyBoxes do
                if not v255.Visible then
                    continue
                end

                local v256, v257 = v162(v255, v224, v246)
                v242[v245] += v256
                v247 = math.max(v247, v257)
                v226 = math.max(v226, v257)
            end

            v243[v245] = v247
        end

        local v258 = nil
        local v259 = -1

        for v260, v261 in v242 do
            v260.ButtonHolder.Visible = v261 > 0
            if v261 > 0 then
                v241 += 1
                v225 = true

                local v262 = v243[v260] or 0
                if v262 > v259 then
                    v259 = v262
                    v258 = v260
                end
            end
        end

        local v263 = v240.ActiveTab
        local v264 = v263 and (v242[v263] or 0) > 0
        local v265 = v263 and (v243[v263] or -1) or -1

        if v264 and v265 >= v259 then
            v263:Resize()
        elseif v258 then
            v258:Show()
        end

        --// Update Tabbox Visibility if any visible
        v240.BoxHolder.Visible = v241 > 0
        SyncPopOutVisibility(v240)
    end

    return v225, v226
end

local function v266(v267)
    if not v267 then
        return
    end

    for v268, v269 in v267.Groupboxes do
        for v270, v271 in v269.Elements do
            v271.Holder.Visible = v271.Visible ~= false

            if v271.SubButton then
                v271.Base.Visible = v271.Visible
                v271.SubButton.Base.Visible = v271.SubButton.Visible
            end
        end

        for v272, v273 in v269.DependencyBoxes do
            v175(v273)
        end

        v269:Resize()
        v269.BoxHolder.Visible = v269.Visible ~= false
        SyncPopOutVisibility(v269)
    end

    for v274, v275 in v267.Tabboxes do
        for v276, v277 in v275.Tabs do
            for v278, v279 in v277.Elements do
                v279.Holder.Visible = v279.Visible ~= false

                if v279.SubButton then
                    v279.Base.Visible = v279.Visible
                    v279.SubButton.Base.Visible = v279.SubButton.Visible
                end
            end

            for v280, v281 in v277.DependencyBoxes do
                v175(v281)
            end

            v277.ButtonHolder.Visible = true
        end

        if v275.ActiveTab then
            v275.ActiveTab:Resize()
        end
        v275.BoxHolder.Visible = true
        SyncPopOutVisibility(v275)
    end
end

function v49:UpdateSearch(v282)
    v49.SearchText = v282

    local v283 = {}
    for v284, v285 in v49.Tabs do
        if typeof(v285) == "table" and not v285.IsKeyTab and not v285.IsCustomTab and not v285.HasSubTabs then
            table.insert(v283, v285)
        end
    end

    for v286, v287 in v283 do
        v266(v287)
    end

    local v288 = v129(v106(v282))
    if v101(v288) == "" then
        v49.Searching = false
        v49.LastSearchTab = nil
        return
    end
    if not v49.GlobalSearch and v49.ActiveTab and v49.ActiveTab.IsKeyTab then
        v49.Searching = false
        v49.LastSearchTab = nil
        return
    end

    v49.Searching = true

    local v289 = nil
    local v290 = -1
    local v291 = -1
    local v292 = false
    local v293 = v49.ActiveTab and (v49.ActiveTab.ActiveSubTab or v49.ActiveTab)

    for v294, v295 in v283 do
        local v296, v297 = v222(v295, v288)
        if not v296 then
            continue
        end

        if v295 == v293 then
            v292 = true
            v291 = v297
        end
        if v297 > v290 then
            v290 = v297
            v289 = v295
        end
    end

    if not v49.GlobalSearch then
        for v298, v299 in v283 do
            if v299 ~= v289 then
                v266(v299)
            end
        end
    end

    local v300 = v292 and v291 >= v290
    if v300 and v49.ActiveTab then
        v49.ActiveTab:RefreshSides()
    elseif v289 then
        local v301 = v282
        task.defer(function()
            if v49.SearchText ~= v301 then
                return
            end

            local v302 = v49.ActiveTab and (v49.ActiveTab.ActiveSubTab or v49.ActiveTab)
            if v302 ~= v289 then
                v289:Show()
            elseif v49.ActiveTab then
                v49.ActiveTab:RefreshSides()
            end
        end)
    end

    v49.LastSearchTab = nil
end

function v49:AddToRegistry(v303, v304)
    v49.Registry[v303] = v304
end

function v49:RemoveFromRegistry(v305)
    v49.Registry[v305] = nil
end

function v49:UpdateColorsUsingRegistry()
    for v306, v307 in v49.Registry do
        for v308, v309 in v307 do
            local v310 = v59(v309)

            if v310 or typeof(v309) == "function" then
                v306[v308] = v310 or v309()
            end
        end
    end
end

function v49:SetDPIScale(v311: number)
    v49.DPIScale = v311 / 100
    v49.MinSize = v49.OriginalMinSize * v49.DPIScale

    for v312, v313 in v49.Scales do
        v313.Scale = v49.DPIScale - (tonumber(v49.ScalesOffset[v313]) or 0)
    end

    for v314, v315 in v21 do
        if v315.Type == "Dropdown" then
            v315:RecalculateListSize()
            v315:RefreshPool()
        end
    end

    for v316, v317 in v49.Notifications do
        v317:Resize()
    end
end

function v49:GiveSignal(v318: RBXScriptConnection | RBXScriptSignal)
    local v319 = typeof(v318)
    if v318 and (v319 == "RBXScriptConnection" or v319 == "RBXScriptSignal") then
        table.insert(v49.Signals, v318)
    end

    return v318
end

function IsValidCustomIcon(v320: string)
    return typeof(v320) == "string" and (v320:match("^rbxasset://textures/") or v320:match("roblox%.com/asset/%?id=") or v320:match("rbxthumb://type="))
end

local function v321(v322: string, v323: boolean)
    return typeof(v322) == "string" and (v322:match("^content://") or (v322:match("^rbxasset://%x+/") or v322:match("^rbxasset://[^/]+/")) or (v323 == true and v322:match("^rbxassetid://")))
end

type Icon = {
    Url: string,
    Id: number,
    IconName: string,
    ImageRectOffset: Vector2,
    ImageRectSize: Vector2,
    FontFace: Font?,
    Text: string?,
    Custom: boolean?,
}

type IconModule = {
    Icons: { string },
    GetAsset: (Name: string) -> Icon?,
}

local v324 = false
local v325: IconModule | nil = nil

function v49:GetIcon(v326: string): Icon?
    if not v324 or not v325 then
        return nil
    end

    local v327, v328 = pcall(v325.GetAsset, v326)
    return if v327 then v328 else nil
end

function v49:GetCustomIcon(v329: string): any
    if not v329 then
        return nil
    end

    if tonumber(v329) then
        v329 = string.format("rbxassetid://%s", tostring(v329))
    end

    if v321(v329, true) then
        return {
            Url = v329,
            ImageRectOffset = Vector2.zero,
            ImageRectSize = Vector2.zero,
        }
    elseif IsValidCustomIcon(v329) then
        return {
            Url = v329,
            ImageRectOffset = Vector2.zero,
            ImageRectSize = Vector2.zero,
            Custom = true,
        }
    end

    local v330 = v49:GetIcon(v329)
    if v330 then
        return v330
    end

    return nil
end

function v49:Validate(v331: { [string]: any }, v332: { [string]: any }): { [string]: any }
    if typeof(v331) ~= "table" then
        return v332
    end

    for v333, v334 in v332 do
        if typeof(v333) == "number" then
            continue
        end

        if typeof(v334) == "table" then
            v331[v333] = v49:Validate(v331[v333], v334)
        elseif v331[v333] == nil then
            v331[v333] = v334
        end
    end

    return v331
end

--// Creator Functions \\--
local function v335(v336: { [string]: any }, v337: GuiObject)
    local v338 = v49.Registry[v337] or {}

    for v339, v340 in v336 do
        if v339 ~= "Text" then
            local v341 = v59(v340)

            if v341 or typeof(v340) == "function" then
                v338[v339] = v340
                v340 = v341 or v340()
            else
                v338[v339] = nil
            end
        end

        v337[v339] = v340
    end

    if v87(v338) > 0 then
        v49.Registry[v337] = v338
    end
end

local function v342(v343: string, v344: { [string]: any }): any
    local v345 = Instance.new(v343)

    if v50[v343] then
        v335(v50[v343], v345)
    end
    v335(v344, v345)

    if v344["Parent"] and not v344["ZIndex"] then
        pcall(function()
            v345.ZIndex = v344.Parent.ZIndex
        end)
    end

    return v345
end

--// Icon Instances \\--
local v346 = { ImageColor3 = "TextColor3", ImageTransparency = "TextTransparency" }
local v347 = { "Name", "AnchorPoint", "Position", "Size", "SizeConstraint", "LayoutOrder", "ZIndex", "Visible", "Rotation", "ImageColor3", "ImageTransparency" }

local function v348(v349: string, v350: { [string]: any }): { [string]: any }
    if v349 ~= "TextLabel" and v349 ~= "TextButton" then
        return v350
    end

    local v351: { [string]: any } = {}
    for v352, v353 in v350 do
        v351[v346[v352] or v352] = v353
    end

    return v351
end

local function v354(v355: Icon?): boolean
    return v355 ~= nil and v355.FontFace ~= nil
end

local function v356(v357: Icon?): { [string]: any }
    return {
        Image = v357 and v357.Url or "",
        ImageRectOffset = v357 and v357.ImageRectOffset or Vector2.zero,
        ImageRectSize = v357 and v357.ImageRectSize or Vector2.zero,
    }
end

local function v358(v359: GuiObject, v360: { [string]: any })
    v335(v348(v359.ClassName, v360), v359)
end

local function v361(v362: GuiObject, v363: { [string]: any }): Tween
    local v364 = v11:Create(v362, v49.TweenInfo, v348(v362.ClassName, v363))
    v364:Play()

    return v364
end

function v49:CreateIcon(v365: Icon?, v366: { [string]: any }?, v367: boolean?): GuiObject
    local v368 = v354(v365)
    local v369 = (if v368 then "Text" else "Image") .. (if v367 then "Button" else "Label")

    local v370: { [string]: any } = {
        BackgroundTransparency = 1,
        ImageColor3 = Color3.new(1, 1, 1),
    }

    if not v368 then
        v370.ScaleType = Enum.ScaleType.Fit
    end

    if v366 then
        for v371, v372 in v366 do
            v370[v371] = v372
        end
    end

    return v49:ApplyIcon(v342(v369, v348(v369, v370)), v365)
end

function v49:ApplyIcon(v373: GuiObject, v374: Icon?): GuiObject
    local v375 = v354(v374)
    local v376 = v373:IsA("TextLabel") or v373:IsA("TextButton")

    if v375 ~= v376 then
        local v377 = v49.Registry[v373] or {}
        local v378: { [string]: any } = { Parent = v373.Parent }

        for v379, v380 in v347 do
            local v381 = if v376 then v346[v380] or v380 else v380
            v378[v380] = if v377[v381] ~= nil then v377[v381] else (v373 :: any)[v381]
        end

        local v382 = v49:CreateIcon(v374, v378, v373:IsA("GuiButton"))
        v49:RemoveFromRegistry(v373)
        v373:Destroy()

        return v382
    end

    if v375 and v374 then
        v335({
            FontFace = v374.FontFace,
            RichText = false,
            Text = v374.Text,
            TextScaled = true,
        }, v373)

        if not v373:FindFirstChild("IconPadding") then
            v342("UIPadding", {
                Name = "IconPadding",
                PaddingLeft = UDim.new(-0.5, -0.5),
                PaddingRight = UDim.new(-0.5, 0),
                Parent = v373,
            })
        end
    else
        v335(v356(v374), v373)
    end

    return v373
end

--// DEPRECATED
function v49:ApplyLucideIcon(v383: ImageLabel | ImageButton, v384: Icon, v385: number?)
    warn("Obsidian:ApplyLucideIcon is deprecated, please use Obsidian:CreateIcon or Obsidian:ApplyIcon instead.")

    v383.Rotation = v385 or v383.Rotation
    v335(v356(v384), v383)
end

--// Main Instances \\-
local function v386(v387: Instance, v388: Instance | () -> Instance)
    local v389, v390 = pcall(function()
        if not v388 then
            v388 = v3
        end

        local v391
        if typeof(v388) == "function" then
            v391 = v388()
        else
            v391 = v388
        end

        v387.Parent = v391
    end)

    if not (v389 and v387.Parent) then
        v387.Parent = v49.LocalPlayer:WaitForChild("PlayerGui", math.huge)
    end
end

local function v392(v393: Instance, v394: boolean?)
    if v394 then
        v386(v393, v3)
        return
    end

    pcall(v14, v393)
    v386(v393, v15)
end

local function v395(v396: ScreenGui, v397: boolean)
    if not v396 then
        return
    end

    pcall(function()
        if sethiddenproperty then
            sethiddenproperty(v396, "OnTopOfCoreBlur", v397)
        elseif setscriptable then
            setscriptable(v396, "OnTopOfCoreBlur", true)
            v396.OnTopOfCoreBlur = v397
            setscriptable(v396, "OnTopOfCoreBlur", false)
        end
    end)
end

local v398 = v342("ScreenGui", {
    Name = "Obsidian",
    DisplayOrder = 998,
    ResetOnSpawn = false,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
})
v392(v398)
v49.ScreenGui = v398

v398.DescendantRemoving:Connect(function(v399)
    task.defer(function()
        if v399.Parent and v399:IsDescendantOf(v398) then
            return
        end

        v49:RemoveFromRegistry(v399)
    end)
end)

local v400 = v342("TextButton", {
    BackgroundTransparency = 1,
    Modal = false,
    Size = UDim2.fromScale(0, 0),
    AnchorPoint = Vector2.zero,
    Text = "",
    ZIndex = -999,
    Parent = v398,
})

--// Floats and Overlays
local v401 = v342("Frame", {
    BackgroundTransparency = 1,
    Size = UDim2.fromScale(1, 1),
    ZIndex = 10,
    Active = false,
    Parent = v398,
})

local v402 = v342("Frame", {
    BackgroundTransparency = 1,
    Size = UDim2.fromScale(1, 1),
    ZIndex = 20,
    Active = false,
    Parent = v398,
})

v49.Floats = v401
v49.Overlay = v402

--// Cursor
local v403
local v404
local v405 = {}
local v406
do
    v403 = v342("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundTransparency = 1,
        Size = UDim2.fromOffset(1, 1),
        Visible = false,
        ZIndex = 11000,
        Parent = v398,
    })

    v404 = v342("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundTransparency = 1,
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(11, 11),
        Parent = v403,
    })

    v342("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundColor3 = "DarkColor",
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.new(1, 0, 0, 3),
        ZIndex = 1,
        Parent = v404,
    })
    table.insert(v405, v342("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundColor3 = "WhiteColor",
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.new(1, -2, 0, 1),
        ZIndex = 2,
        Parent = v404,
    }))

    v342("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundColor3 = "DarkColor",
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.new(0, 3, 1, 0),
        ZIndex = 1,
        Parent = v404,
    })
    table.insert(v405, v342("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundColor3 = "WhiteColor",
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.new(0, 1, 1, -2),
        ZIndex = 2,
        Parent = v404,
    }))

    v406 = v49:CreateIcon(nil, {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(20, 20),
        ZIndex = 3,
        Visible = false,
        Parent = v403,
    })
end

local function v407()
    pcall(function() 
        v6:UnbindFromRenderStep(v49.ShowCursorBinding)
        v6.RenderStepped:Wait()
    end)

    v8.MouseIconEnabled = v49.OriginalMouseIconEnabled
    if v403 then v403.Visible = false end
end

--// Notification \\--
local v408
local v409 = {}
do
    v408 = v342("Frame", {
        AnchorPoint = Vector2.new(1, 0),
        BackgroundTransparency = 1,
        Position = UDim2.new(1, -6, 0, 6),
        Size = UDim2.new(0, 300, 1, -6),
        ZIndex = 200,
        Parent = v398,
    })
    table.insert(
        v49.Scales,
        v342("UIScale", {
            Parent = v408,
        })
    )
end

--// Icons \\--
local v410, v411, v412, v413, v414, v415, v416, v417
function v49:SetIconModule(v418: IconModule)
    v324 = true
    v325 = v418

    v410 = v49:GetIcon("check")
    v411 = v49:GetIcon("chevron-up")
    v412 = v49:GetIcon("move-diagonal-2")
    v413 = v49:GetIcon("key")
    v414 = v49:GetIcon("move")
    v415 = v49:GetIcon("square-arrow-down-left")
    v416 = v49:GetIcon("x")
    v417 = v49:GetIcon("settings")
end


--// Embedded Lucide provider (Resonance v2.9 fallback; no file/network dependency)
local function v419()
    local v420 = {}
    local v421 = true
    local v422 = {{"align-vertical-distribute-center","chevron-down","list-restart","table-cells-split","gavel","dna-off","refresh-ccw-dot","venus","bean","circle-question-mark","folder-code","bolt","heater","feather","align-horizontal-distribute-center","grip-vertical","pill-bottle","person-standing","badge-swiss-franc","between-horizontal-end","file-braces-corner","rotate-cw","house-plus","bus-front","shield-ellipsis","between-vertical-end","globe-lock","tags","concierge-bell","bookmark-minus","file-down","picture-in-picture","messages-square","scissors","file-check-corner","phone-call","anchor","hand-helping","text-wrap","birdhouse","wifi-off","cloud-alert","message-square","cloud-download","folder-plus","cctv-off","mirror-round","user-round","pointer","between-horizontal-start","chevrons-up-down","brush","message-circle-more","parentheses","book-up-2","flame","chevrons-up","square-dashed","square-mouse-pointer","superscript","signal","wifi-cog","hexagon","navigation-2-off","eye-off","arrows-up-from-line","file-code-corner","square-centerline-dashed-horizontal","panels-right-bottom","scaling","hash","arrow-left-from-line","ship","ticket-percent","calendar-clock","x","non-binary","voicemail","presentation","tree-palm","badge","captions-off","align-vertical-justify-center","download","mouse-right","lens-convex","focus","diamond-percent","arrow-big-up","volume-x","mouse-pointer-click","face-slightly-smiling-plus","hard-drive","grid-2x2-x","package-minus","cloud","pipette","corner-left-down","badge-cent","cloud-lightning","user-round-pen","arrow-left-to-line","book-open-text","monitor-cloud","parking-meter","cat","heart-handshake","dam","trees","ham","circle-pause","chess-king","bean-off","rat","separator-horizontal","ambulance","signal-zero","citrus","phone-missed","calendar-off","chart-column","battery-medium","square-minus","star-check","decimals-arrow-left","folder-output","menu","image-down","terminal","circle-dot-dashed","medal","cake-slice","git-graph","armchair","tickets","qr-code","copy","goal","trending-down","creative-commons","layers-arrow-down","ev-charger","user-star","road","nfc","align-center-horizontal","car","notebook-tabs","ear","videotape","sun-moon","chart-scatter","podium","toolbox","calendar","calendar-cog","gallery-horizontal","clipboard-x","list-sort-ascending","book-open","circle-pile","rectangle-ellipsis","badge-plus","badge-info","file-headphone","bow-arrow","clipboard-pen-line","user-round-key","folder-search","utensils-crossed","arrow-up","arrow-up-from-dot","align-vertical-justify-start","layers-minus","pause","shrub","flag","biceps-flexed","align-horizontal-distribute-end","donut","calendar-plus-2","move-vertical","file-pen-line","badge-russian-ruble","radius","pilcrow","corner-left-up","georgian-lari","cable","book-user","square-arrow-down","circle-plus","view","cctv","circle-arrow-left","square-off","octagon-alert","panel-bottom-dashed","book-a","align-end-vertical","thumbs-up","globe","rabbit","layers-plus","banknote-arrow-down","message-square-off","dice-4","message-circle-x","folder-x","message-circle-warning","map","move","arrow-up-left","award","arrow-down-wide-narrow","unfold-horizontal","lens-concave","motorbike","music-4","shield-x","file-volume","disc-3","file-signal","columns-4","archive-x","square-dashed-kanban","mouse-pointer-2","clock-arrow-up","clock-fading","pencil-sparkles","vegan","star-plus","message-circle-plus","credit-card-plus","fast-forward","user-pen","chess-knight","wifi-pen","files","send-to-back","alarm-clock","shopping-basket","send","brush-cleaning","skip-back","book-audio","file-scan","midi-port","message-square-dashed","chevrons-left","umbrella","skip-forward","clipboard-copy","map-pin-off","arrow-up-from-line","circle-chevron-up","circle-small","align-vertical-space-between","lamp-desk","circle-arrow-up","zap","beaker","paintbrush","broccoli","chevron-up","pen-tool","database-check","form","pencil-ruler","dna","arrow-big-down-dash","chart-area","bug-off","card-sim","map-pin-search","eye-dashed","ellipse","spell-check","popcorn","blocks","layer-arrow-up","microchip","badge-minus","cloud-sun","circle","shield-alert","map-minus","separator-vertical","scan-square","ampersands","user-search","fence","square-user-round","sunrise","strikethrough","calendar-days","folder-bookmark","banknote-arrow-up","zoom-out","dollar-sign","message-square-quote","zoom-in","zodiac-virgo","list-chevrons-down-up","list-minus","cloud-hail","contact","eye-closed","app-window-mac","folder-lock","ellipsis","copy-check","zodiac-pisces","satellite","bookmark-plus","text-align-justify","folder-key","coffee","circle-power","zodiac-libra","hourglass","tickets-plane","folder-git","zodiac-leo","bomb","layers-2","battery-full","zodiac-gemini","user-minus","chart-gantt","folder-tree","command","badge-dollar-sign","align-start-vertical","briefcase-conveyor-belt","message-circle-question-mark","square-arrow-out-up-right","bluetooth-off","save","square-square","cannabis","zodiac-aries","book","grip-horizontal","circle-minus","audio-waveform","moon-star","arrow-down-narrow-wide","zodiac-aquarius","database-backup","wand","receipt-turkish-lira","robot-arm","calendar-minus-2","copy-minus","x-line-top","folder-input","book-image","stamp","mouse-left","tag-plus","shirt","infinity","server-off","move-up","worm","workflow","plug-2","wine-off","chess-rook","brackets","calendar-heart","list-ordered","wine","star-x","mic-off","wind-arrow-down","arrow-big-left","square-split-horizontal","joystick","phone-forwarded","clover","sun-snow","sofa","wifi-sync","square-arrow-out-up-left","funnel-x","wifi-high","clock-2","calendar-fold","fish-off","baby","database-x","fold-vertical","wifi","hop","face-angry","van","cigarette","minus","wheat-off","wheat","diamond-plus","weight-tilde","file-chart-column","triangle-dashed","git-pull-request-closed","badge-check","weight","shrimp","layers-arrow-up","plug-zap","heading-4","chess-queen","graduation-cap","grid-3x2","zodiac-sagittarius","webcam-off","square-dashed-bottom-code","clock-7","ethernet-port","scan-text","webcam","shower-head","equal-not","waypoints","move-down","clock-arrow-down","ticket-slash","ruler","waves-vertical","waves-ladder","circle-user-round","waves-horizontal","settings-2","list-filter","map-pin-check","egg-off","waves-arrow-down","cog","dog","watch","swords","spotlight","panel-right-dashed","washing-machine","paper-bag","truck-electric","house-wifi","check-line","wand-sparkles","bubbles","bot","chart-bar-increasing","wallpaper","playing-card","air-vent","wallet-minimal","dot","wallet-cards","wallet","file-symlink","clipboard-paste","chevron-last","book-heart","vote","circle-parking","globe-check","cloud-check","panel-left","circle-chevron-right","volume-off","search-alert","squares-unite","arrow-down-up","git-fork","forward","brain-circuit","between-vertical-start","database","panel-right","volume-1","volume","volleyball","log-out","git-branch-plus","clipboard-minus","file-text","touchpad","video","ship-wheel","table-rows-split","milk-off","tv-minimal","cloud-upload","banknote","vibrate","message-circle-dashed-check","drumstick","venus-and-mars","calendar-search","pound-sterling","map-pin-x-inside","bell-ring","circle-chevron-left","vector-polygon","arrow-down","arrow-up-down","folder-dot","vault","badge-x","whole-word","monitor","disc-2","trending-up-down","utility-pole","user-shield","utensils","tv-minimal-play","circle-stop","align-vertical-space-around","users-round","users","user-x","arrow-big-down","circle-parking-off","calendar-x-2","user-plus","move-diagonal-2","bandage","gallery-horizontal-end","panel-top-dashed","user-round-x","user-round-search","tram-front","message-square-plus","fuel","user-round-cog","audio-lines","user-round-check","user-round-arrow-left","user-lock","flip-vertical-2","rocket","user-key","ear-off","square-chart-gantt","save-check","shuffle","user","printer","megaphone-off","usb-c-port","arrow-big-right","section","file-clock","magnet","toy-brick","square-chevron-down","dice-1","drill","app-window","robot-vacuum","hand-metal","upload","spell-check-2","unplug","square","list-plus","unlink","rotate-ccw-key","university","chart-pie","ungroup","unfold-vertical","copy-slash","wind","undo-2","layout-panel-left","undo","circle-percent","underline","circle-arrow-out-down-right","square-x","italic","chart-column-increasing","umbrella-off","step-forward","type-outline","a-arrow-down","broom-sparkles","sticker","folder-minus","file-minus","flower","turntable","turkish-lira","truck","import","badge-turkish-lira","square-terminal","file-music","trophy","beef","route-off","file-user","folder-search-2","square-radical","triangle-alert","image-upscale","book-type","triangle","signpost-big","trending-up","cloudy","thermometer-snowflake","square-percent","tree-deciduous","navigation-off","arrow-left","car-taxi-front","trash-2","message-square-share","chevrons-right-left","transgender","chevron-left","train-front-tunnel","milestone","file-chart-column-increasing","traffic-cone","square-dimensions","face-slightly-smiling","align-end-horizontal","layer-arrow-down","equal","megaphone","calendar-x","tractor","tower-control","egg","receipt-swiss-franc","touchpad-off","ship-cargo","circle-pound-sterling","video-off","japanese-yen","torus","tornado","tool-case","library","file-terminal","circle-chevron-down","accessibility","toilet","square-library","amphora","salad","tally-2","toggle-left","timer-reset","pin-off","timer","sheet","circle-check-big","timeline","ticket-x","map-pinned","corner-down-left","circuit-board","square-dot","list-clock","save-plus","monitor-check","folder-open-dot","book-dashed","line-squiggle","thermometer-sun","bluetooth","tree-pine","receipt-indian-rupee","thermometer","theater","heading-3","text-quote","origami","text-cursor-input","flask-conical","text-cursor","funnel","square-star","folder-sync","ice-cream-cone","zodiac-ophiuchus","text-align-end","text-align-center","arrow-up-narrow-wide","fishing-hook","test-tubes","test-tube-diagonal","brick-wall-fire","frame","calendar-arrow-down","clock-12","star-minus","switch-camera","tent","images","lollipop","book-text","telescope","lamp-floor","file-plus-corner","image","iteration-cw","badge-euro","bike","angle","tangent","settings","list-chevrons-up-down","tally-3","calendar-minus","scan-box","option","banknote-check","scroll-text","server-plus","tag","tablets","tablet-smartphone","toggle-right","table-properties","ferris-wheel","camera-off","table-of-contents","table-columns-split","table-cells-merge","table-2","table","group","syringe","battery","cookie","tent-tree","swiss-franc","rectangle-horizontal","snail","sunset","sun-medium","bitcoin","sun-dim","battery-plus","database-search","school","file-diff","folder-open","subscript","stretch-vertical","spline-pointer","stretch-horizontal","axis-3d","mic-audio-lines","stone","binoculars","house-plug","sticky-note-x","chart-bar-stacked","rose","factory","mail-minus","git-commit-vertical","sticky-note-check","sticky-note","stethoscope","clipboard-pen","bottle-wine","alarm-clock-off","step-back","list","star-off","square-arrow-right","sandwich","badge-pound-sterling","bookmark-check","star","wrench-off","squirrel","a-arrow-up","clock-check","flag-off","squircle","vibrate-off","face-grinning","zodiac-cancer","squares-exclude","file-code","square-user","chart-column-big","square-text","monitor-pause","cassette-tape","battery-low","square-stack","square-split-vertical","signpost","square-slash","calendar-arrow-up","landmark","fish-symbol","square-sigma","loader","bold","dice-2","file-type","clipboard-clock","beer","lectern","square-scissors","square-round-corner","layers","binary","move-diagonal","square-plus","door-closed","square-play","layout-template","square-pilcrow","square-pi","monitor-off","bookmark-off","hand-heart","square-pause","scan-qr-code","message-square-check","iteration-ccw","square-parking","radar","brain","square-m","square-kanban","bed-single","key","clock-11","square-equal","ticket-plus","arrow-up-0-1","bell-electric","square-divide","heading","book-open-check","panel-top-close","lasso-select","soup","speech","puzzle","square-dashed-bottom","bus","square-code","audio-lines-x","chart-no-axes-gantt","file-spreadsheet","square-chevron-up","clipboard-list","pen-line","contact-round","square-chevron-left","keyboard-off","rewind","file-badge","battery-warning","mail-question-mark","arrow-down-from-line","briefcase","biohazard","rectangle-circle","braces","scale-3d","panel-top-bottom-dashed","mail-x","square-dashed-mouse-pointer","user-cog","lock-open","square-centerline-dashed-vertical","pizza","list-indent-decrease","arrow-up-wide-narrow","square-bottom-dashed-scissors","clock-5","square-asterisk","rotate-ccw","align-horizontal-justify-center","square-arrow-up-right","antenna","memory-stick","scan-eye","search","square-check","heart-plus","square-arrow-right-exit","map-pin-minus-inside","git-merge","gallery-vertical-end","square-arrow-right-enter","hand-coins","zodiac-capricorn","wifi-low","move-right","clock","file-pen","git-compare-arrows","cloud-sun-rain","align-horizontal-justify-start","square-arrow-out-down-left","headset","square-arrow-down-right","calendar-plus","git-commit-horizontal","arrow-down-z-a","bath","navigation-2","unlink-2","sprout","spray-can","folder-check","sport-shoe","book-key","ribbon","microwave","smartphone-nfc","gallery-vertical","shield-plus","folder","square-dashed-text","map-pin-pen","move-up-left","speaker","folder-heart","sparkles","sparkle","spade","arrow-up-a-z","file-up","square-dashed-top-solid","solar-panel","soap-dispenser-droplet","snowflake","swatch-book","receipt-cent","spool","folder-archive","folder-symlink","columns-3","ban","message-square-x","paint-roller","chevrons-left-right-ellipsis","archive","smartphone","sliders-vertical","building-2","circle-slash-2","sliders-horizontal","cake","cloud-rain","chart-bar","circle-play","wrench","skull","siren","signature","flag-triangle-right","signal-medium","signal-low","bell","keyboard","sigma","music-3","chart-bar-big","user-check","proportions","eject","plane","webhook-off","carrot","square-arrow-left","file-cog","circle-dashed","move-up-right","panels-left-bottom","shopping-bag","mailbox","squares-subtract","shield-user","shield-question-mark","split","list-sort-descending","shield-off","forklift","hand-platter","alarm-clock-minus","heart-x","eraser","book-marked","shield-lock","bluetooth-connected","rotate-ccw-square","chart-no-axes-column","cannabis-off","folder-kanban","shield-keyhole","mars-stroke","shield-half","shield-cog-corner","shield-cog","file-box","shield-check","paint-bucket","glass-water","shield-ban","glasses","piggy-bank","shield","cuboid","cloud-off","check-check","activity","axe","plane-takeoff","shelving-unit","cloud-rain-wind","shell","clipboard","copy-x","file-axis-3d","radical","chart-column-decreasing","share","bug-play","align-vertical-distribute-start","shapes","waves-arrow-up","tally-5","server-crash","server-cog","server","circle-divide","send-horizontal","search-x","search-slash","life-buoy","search-code","cloud-sync","volume-2","battery-charging","russian-ruble","square-arrow-up-left","brick-wall-shield","footprints","scroll","building","screen-share-off","screen-share","list-indent-increase","tag-x","book-alert","link-2","astroid","bell-minus","image-up","closed-caption","drum","arrow-up-z-a","sun","scan-search","pyramid","file-key","monitor-up","scan-face","scissors-line-dashed","scan-barcode","scan","ratio","ticket-check","combine","printer-check","save-off","mountain","mars","picture-in-picture-2","radio-off","flower-2","house-heart","squares-intersect","saudi-riyal","satellite-dish","keyboard-music","star-half","playing-cards-fan","code-xml","pencil-line","mails","brain-cog","tablet","sailboat","pi","trash","book-down","hdmi-port","trailer","case-upper","circle-fading-arrow-up","rows-4","croissant","rows-3","rows-2","barcode","router","route","bed","rectangle-vertical","divide","grape","rotate-cw-fading-clock","party-popper","file-chart-pie","rotate-ccw-clock","rotate-3d","dice-6","roller-coaster","blender","notepad-text","zap-off","square-check-big","link","reply","replace-all","laptop-minimal","replace","repeat-off","map-pin-minus","repeat-2","chart-spline","message-square-more","repeat-1","chart-candlestick","repeat","arrow-down-a-z","remove-formatting","regex","move-horizontal","file-sliders","refrigerator","refresh-cw-off","cup-soda","refresh-cw","power","sword","radio","redo","earth","slice","dice-3","milk","mouse-pointer-ban","crown","circle-slash","circle-star","rotate-cw-square","atom","package-x","bed-double","rectangle-goggles","circle-dot","file-exclamation-point","hand-fist","message-circle-code","folder-git-2","message-square-code","grip","towel-rack","receipt-russian-ruble","arrow-big-left-dash","circle-arrow-right","dumbbell","receipt-japanese-yen","receipt-euro","phone-incoming","scale","rainbow","flashlight","panel-top-open","panel-right-close","radio-receiver","notebook","redo-2","radiation","square-menu","quote","monitor-smartphone","laptop","scan-line","clock-4","square-arrow-up","book-minus","file-question-mark","projector","line-dot-right-horizontal","save-pen","arrow-down-to-line","power-off","refresh-ccw","venetian-mask","calendar-check-2","popsicle","spline","banknote-x","git-pull-request-create-arrow","link-2-off","circle-check","plus","plug","playing-cards","play-off","play","plane-landing","timer-off","arrow-big-right-dash","pin","pill","message-square-diff","backpack","pilcrow-left","pickaxe","piano","circle-alert","mic-signal","arrow-down-right","phone-off","receipt","wifi-zero","phone","flashlight-off","phi","percent","image-off","pentagon","pencil-off","database-arrow-down","pen-off","square-chevron-right","mail-search","heading-2","bone-fracture","pc-case","moon","parasol","paperclip","tally-1","ampersand","ad","shopping-cart","align-vertical-justify-end","panel-top","alarm-smoke","panel-right-open","file-input","clock-8","hand-grab","cloud-cog","blend","hd","radio-tower","list-tree","droplet","panel-left-right-dashed","eye","panel-left-open","panel-left-dashed","banana","gpu","message-square-lock","file-minus-corner","circle-equal","face-slightly-frowning","panel-bottom-close","panel-bottom","panda","text-initial","arrow-up-right","paintbrush-vertical","leafy-green","message-square-dot","file-chart-line","columns-3-cog","package-search","package-plus","minimize-2","package-open","component","cone","package-2","file-image","package","palette","barrel","gallery-thumbnails","orbit","cpu","omega","thumbs-down","merge","hamburger","octagon-pause","hat-glasses","code","octagon-minus","monitor-cog","nut-off","nut","file-video-camera","notepad-text-dashed","kanban","bone","apple","rocking-chair","bot-off","list-collapse","mic","newspaper","circle-arrow-out-up-left","network","cable-car","arrow-down-left","square-activity","navigation","cigarette-off","music-2","message-circle","circle-arrow-out-up-right","car-battery","face-neutral","fold-horizontal","shovel","calendar-1","cloud-moon","square-arrow-out-down-right","move-left","clock-plus","circle-euro","cloud-snow","anvil","arrow-big-up-dash","move-down-right","move-down-left","move-3d","maximize","mouse-pointer","mouse-off","chevrons-down-up","clipboard-plus","circle-x","list-end","lock-keyhole-open","circle-ellipsis","chevrons-right","audio-lines-off","message-square-reply","corner-down-right","cloud-backup","summary","lamp-wall-down","mop","paw-print","ellipsis-vertical","globe-off","square-stop","arrow-up-1-0","align-horizontal-justify-end","scan-heart","align-vertical-distribute-end","heart-crack","airplay","monitor-stop","monitor-speaker","monitor-play","monitor-x","bell-check","database-minus","square-pen","map-pin-plus","monitor-dot","dice-5","octagon","ticket","locate","lock-keyhole","train-front","bookmark","microscope","album","mic-vocal","chart-bar-decreasing","database-plus","calendar-sync","funnel-plus","store","circle-arrow-down","notebook-pen","egg-fried","case-sensitive","message-square-warning","corner-right-up","message-square-text","ruler-dimension-line","user-round-plus","panel-left-close","message-square-heart","pilcrow-right","user-round-minus","message-circle-off","message-circle-heart","mail-plus","message-circle-dashed","message-circle-check","maximize-2","mouse-pointer-2-off","drone","slash","credit-card-x","aperture","arrow-right-left","layout-panel-top","vector-square","circle-gauge","map-pin-x","check","text-search","arrow-down-to-dot","monitor-down","delete","chef-hat","fan","map-pin","file-archive","signal-high","inbox","flip-horizontal-2","bell-off","image-play","align-horizontal-space-between","mail-clock","calendar-check","database-zap","droplets","mail-check","broom","mail-badge","layout-list","file-search","mail","alarm-clock-plus","circle-dollar-sign","usb","house","receipt-pound-sterling","logs","log-in","id-card","mouse","minimize","lock","calculator","galaxy","locate-fixed","book-x","mirror-rectangular","loader-pinwheel","loader-circle","crosshair","headphone-off","asterisk","list-video","octagon-x","languages","lightbulb","alarm-clock-check","guitar","list-music","beer-off","scooter","square-parking-off","notebook-text","arrow-right-to-line","ticket-minus","tally-4","zodiac-taurus","list-checks","door-open","flag-triangle-left","grid-3x3","file","list-check","pocket-knife","book-copy","castle","car-front","clock-alert","reply-all","cloud-moon-rain","clipboard-type","line-style","list-todo","printer-x","calendar-range","list-start","ligature","a-large-small","library-big","leaf","map-plus","layout-grid","layout-freeform","layout-dashboard","database-arrow-up","arrow-right-from-line","flame-kindling","square-power","lasso","bring-to-front","bird","land-plot","bell-plus","lamp-wall-up","lamp-ceiling","lamp","folders","mail-warning","key-square","file-play","kayak","chevrons-left-right","chart-line","file-lock","cast","circle-fading-plus","clock-10","undo-dot","target","list-filter-plus","inspection-panel","drama","info","baseline","martini","contrast","indian-rupee","candy-off","image-plus","book-check","image-minus","book-lock","id-card-lanyard","briefcase-medical","calendars","text-align-start","ice-cream-bowl","hop-off","warehouse","sticky-notes","drafting-compass","save-all","hotel","hospital","highlighter","helicopter","heart-pulse","fishing-rod","book-headphones","credit-card","heart-off","heart-minus","heart","shredder","panel-bottom-open","heading-6","heading-5","credit-card-check","balloon","map-pin-plus-inside","bookmark-x","badge-question-mark","pen","heading-1","candy-cane","haze","hard-hat","gamepad-2","hard-drive-upload","hard-drive-download","external-link","handbag","shield-minus","circle-off","dessert","eclipse","church","hand","cylinder","badge-japanese-yen","hammer","receipt-text","fingerprint-pattern","grid-2x2-check","grid-2x2","globe-x","file-output","disc-album","git-pull-request-draft","arrow-down-0-1","captions","git-pull-request-create","construction","philippine-peso","badge-alert","git-merge-conflict","folder-pen","cross","git-compare","chevron-right","sticky-note-minus","square-arrow-down-left","share-2","git-branch","gift","ghost","gem","gauge","gamepad-directional","chess-pawn","gamepad","briefcase-business","fullscreen","message-circle-reply","folder-up","triangle-right","folder-clock","folder-root","mop-sparkles","type","webhook","compass","align-horizontal-distribute-start","folder-cog","folder-closed","pointer-off","turtle","camera","flask-round","flask-conical-off","git-pull-request","bluetooth-searching","arrow-up-to-line","squircle-dashed","clock-3","badge-percent","face-expressionless","fish","fire-extinguisher","grid-2x2-plus","film","box","file-x-corner","clock-1","file-heart","file-x","space","file-type-corner","file-stack","file-search-corner","corner-up-left","clock-6","zodiac-scorpio","key-round","headphones","tv","file-digit","file-check","rss","file-braces","at-sign","map-pin-check-inside","sticky-note-off","music","handshake","expand","circle-user","copy-plus","euro","equal-approximately","shrink","earth-lock","droplet-off","search-check","clipboard-check","columns-2","dock","disc","align-center-vertical","diff","dices","diamond-minus","cloud-fog","mosque","diameter","map-pin-house","package-check","chevron-first","pencil","currency","list-x","crop","caravan","corner-up-right","corner-right-down","clock-arrow-left","copyright","copyleft","badge-indian-rupee","boxes","redo-dot","container","align-start-horizontal","chart-column-stacked","file-plus","git-pull-request-arrow","computer","decimals-arrow-right","bell-dot","folder-down","coins","club","align-horizontal-space-around","door-closed-locked","cloud-drizzle","diamond","blinds","clock-arrow-right","clock-9","book-search","git-branch-minus","clapperboard","recycle","mountain-snow","luggage","circle-arrow-out-down-left","bot-message-square","phone-outgoing","smartphone-charging","chevrons-down","train-track","chess-bishop","cherry","sticky-note-plus","chart-no-axes-column-increasing","chart-no-axes-column-decreasing","chart-network","chart-no-axes-combined","metronome","case-lower","arrow-down-1-0","credit-card-minus","candy","arrow-left-right","lightbulb-off","panels-top-left","beef-off","locate-off","bug","test-tube","brick-wall","cooking-pot","boom-box","book-up","book-plus","laptop-minimal-check","mail-open","square-function","baggage-claim","variable","arrow-right","archive-restore"},{if getcustomasset and not v421 then getcustomasset("lucide-icons/1.png") else "rbxassetid://97854828246256",if getcustomasset and not v421 then getcustomasset("lucide-icons/2.png") else "rbxassetid://96738291359702"},{[48]={{1,{24,24},{150,25}},{1,{24,24},{175,450}},{1,{24,24},{825,250}},{1,{24,24},{925,850}},{1,{24,24},{750,200}},{1,{24,24},{100,700}},{1,{24,24},{425,900}},{2,{24,24},{50,300}},{1,{24,24},{50,350}},{1,{24,24},{175,500}},{1,{24,24},{0,900}},{1,{24,24},{50,400}},{1,{24,24},{650,350}},{1,{24,24},{425,425}},{1,{24,24},{25,100}},{1,{24,24},{750,225}},{1,{24,24},{750,525}},{1,{24,24},{500,750}},{1,{24,24},{300,75}},{1,{24,24},{100,325}},{1,{24,24},{250,600}},{1,{24,24},{925,450}},{1,{24,24},{375,625}},{1,{24,24},{500,50}},{1,{24,24},{775,675}},{1,{24,24},{50,375}},{1,{24,24},{125,825}},{1,{24,24},{825,975}},{1,{24,24},{325,425}},{1,{24,24},{300,200}},{1,{24,24},{800,75}},{1,{24,24},{875,400}},{1,{24,24},{200,925}},{1,{24,24},{550,850}},{1,{24,24},{100,750}},{1,{24,24},{425,825}},{1,{24,24},{75,125}},{1,{24,24},{475,500}},{2,{24,24},{0,25}},{1,{24,24},{325,125}},{2,{24,24},{275,150}},{1,{24,24},{475,250}},{1,{24,24},{225,900}},{1,{24,24},{375,350}},{1,{24,24},{550,375}},{1,{24,24},{425,175}},{1,{24,24},{600,550}},{2,{24,24},{150,175}},{1,{24,24},{925,375}},{1,{24,24},{75,350}},{1,{24,24},{525,125}},{1,{24,24},{100,425}},{1,{24,24},{825,300}},{1,{24,24},{925,325}},{1,{24,24},{450,50}},{1,{24,24},{450,450}},{1,{24,24},{500,150}},{1,{24,24},{650,925}},{1,{24,24},{775,825}},{1,{24,24},{925,825}},{1,{24,24},{550,925}},{2,{24,24},{350,75}},{1,{24,24},{600,400}},{1,{24,24},{975,225}},{1,{24,24},{725,125}},{1,{24,24},{225,100}},{1,{24,24},{25,825}},{1,{24,24},{625,925}},{1,{24,24},{300,925}},{1,{24,24},{900,500}},{1,{24,24},{225,750}},{1,{24,24},{75,200}},{1,{24,24},{975,500}},{2,{24,24},{75,25}},{1,{24,24},{200,350}},{2,{24,24},{400,50}},{1,{24,24},{800,400}},{2,{24,24},{275,100}},{1,{24,24},{775,525}},{2,{24,24},{225,0}},{1,{24,24},{225,150}},{1,{24,24},{200,375}},{1,{24,24},{75,100}},{1,{24,24},{700,125}},{1,{24,24},{675,500}},{1,{24,24},{600,450}},{1,{24,24},{200,700}},{1,{24,24},{500,300}},{1,{24,24},{125,125}},{2,{24,24},{150,225}},{1,{24,24},{725,450}},{1,{24,24},{550,300}},{1,{24,24},{275,700}},{1,{24,24},{875,100}},{1,{24,24},{300,900}},{1,{24,24},{0,725}},{1,{24,24},{650,625}},{1,{24,24},{650,125}},{1,{24,24},{225,125}},{1,{24,24},{275,450}},{2,{24,24},{250,75}},{1,{24,24},{25,250}},{1,{24,24},{75,400}},{1,{24,24},{550,600}},{1,{24,24},{900,350}},{1,{24,24},{450,150}},{1,{24,24},{825,175}},{1,{24,24},{100,675}},{2,{24,24},{175,50}},{1,{24,24},{650,325}},{1,{24,24},{350,325}},{1,{24,24},{300,325}},{1,{24,24},{75,325}},{1,{24,24},{950,375}},{1,{24,24},{725,700}},{1,{24,24},{175,25}},{1,{24,24},{575,900}},{1,{24,24},{625,75}},{1,{24,24},{350,900}},{1,{24,24},{25,525}},{1,{24,24},{100,500}},{1,{24,24},{200,200}},{1,{24,24},{800,800}},{1,{24,24},{900,775}},{1,{24,24},{650,150}},{1,{24,24},{600,325}},{1,{24,24},{125,975}},{1,{24,24},{200,800}},{1,{24,24},{875,975}},{1,{24,24},{650,25}},{1,{24,24},{225,875}},{1,{24,24},{400,150}},{1,{24,24},{425,525}},{1,{24,24},{50,175}},{2,{24,24},{75,50}},{1,{24,24},{575,725}},{1,{24,24},{775,0}},{1,{24,24},{25,925}},{2,{24,24},{150,75}},{1,{24,24},{475,300}},{1,{24,24},{50,975}},{1,{24,24},{850,0}},{2,{24,24},{75,250}},{1,{24,24},{650,700}},{1,{24,24},{825,375}},{1,{24,24},{125,0}},{1,{24,24},{75,500}},{1,{24,24},{750,450}},{1,{24,24},{400,425}},{2,{24,24},{325,50}},{1,{24,24},{800,925}},{1,{24,24},{500,125}},{1,{24,24},{975,325}},{2,{24,24},{25,125}},{1,{24,24},{425,150}},{1,{24,24},{175,375}},{1,{24,24},{950,0}},{1,{24,24},{325,375}},{1,{24,24},{800,275}},{1,{24,24},{50,425}},{1,{24,24},{300,375}},{1,{24,24},{625,700}},{1,{24,24},{0,350}},{1,{24,24},{100,250}},{1,{24,24},{750,125}},{1,{24,24},{50,450}},{1,{24,24},{425,275}},{2,{24,24},{300,25}},{1,{24,24},{475,450}},{2,{24,24},{325,25}},{1,{24,24},{250,75}},{1,{24,24},{100,200}},{1,{24,24},{25,150}},{1,{24,24},{950,100}},{1,{24,24},{850,400}},{1,{24,24},{725,750}},{1,{24,24},{500,400}},{1,{24,24},{0,425}},{1,{24,24},{0,125}},{1,{24,24},{825,0}},{1,{24,24},{0,550}},{1,{24,24},{325,850}},{1,{24,24},{500,375}},{1,{24,24},{325,50}},{1,{24,24},{325,975}},{1,{24,24},{775,500}},{1,{24,24},{625,150}},{1,{24,24},{700,250}},{1,{24,24},{425,125}},{1,{24,24},{400,100}},{1,{24,24},{975,575}},{1,{24,24},{250,425}},{2,{24,24},{300,75}},{1,{24,24},{400,200}},{1,{24,24},{350,300}},{1,{24,24},{750,850}},{1,{24,24},{575,625}},{1,{24,24},{750,475}},{1,{24,24},{450,25}},{1,{24,24},{50,75}},{2,{24,24},{25,50}},{1,{24,24},{50,900}},{1,{24,24},{525,775}},{1,{24,24},{925,125}},{1,{24,24},{75,300}},{1,{24,24},{425,700}},{1,{24,24},{350,450}},{1,{24,24},{675,450}},{1,{24,24},{350,575}},{1,{24,24},{700,425}},{1,{24,24},{375,725}},{1,{24,24},{300,875}},{1,{24,24},{50,250}},{1,{24,24},{0,325}},{1,{24,24},{150,125}},{2,{24,24},{125,150}},{1,{24,24},{625,425}},{1,{24,24},{925,250}},{1,{24,24},{225,950}},{1,{24,24},{550,900}},{1,{24,24},{900,0}},{1,{24,24},{200,600}},{1,{24,24},{275,600}},{1,{24,24},{475,275}},{1,{24,24},{100,125}},{1,{24,24},{750,825}},{1,{24,24},{775,400}},{1,{24,24},{625,100}},{1,{24,24},{575,150}},{1,{24,24},{600,650}},{2,{24,24},{125,225}},{1,{24,24},{800,875}},{1,{24,24},{775,350}},{1,{24,24},{400,375}},{1,{24,24},{450,400}},{2,{24,24},{75,225}},{1,{24,24},{275,350}},{2,{24,24},{250,175}},{1,{24,24},{800,100}},{1,{24,24},{775,650}},{1,{24,24},{50,50}},{1,{24,24},{900,575}},{1,{24,24},{750,675}},{1,{24,24},{125,400}},{1,{24,24},{925,575}},{1,{24,24},{400,75}},{1,{24,24},{350,525}},{1,{24,24},{800,350}},{1,{24,24},{575,550}},{1,{24,24},{600,50}},{2,{24,24},{250,25}},{1,{24,24},{900,600}},{1,{24,24},{525,175}},{1,{24,24},{625,475}},{1,{24,24},{75,225}},{1,{24,24},{50,600}},{1,{24,24},{100,575}},{1,{24,24},{200,0}},{1,{24,24},{450,575}},{1,{24,24},{200,450}},{2,{24,24},{350,100}},{1,{24,24},{100,300}},{1,{24,24},{850,375}},{1,{24,24},{200,325}},{1,{24,24},{50,575}},{1,{24,24},{725,525}},{1,{24,24},{0,775}},{1,{24,24},{225,700}},{1,{24,24},{625,625}},{1,{24,24},{75,725}},{1,{24,24},{25,200}},{1,{24,24},{375,225}},{1,{24,24},{50,475}},{1,{24,24},{25,550}},{1,{24,24},{525,575}},{1,{24,24},{750,100}},{1,{24,24},{200,625}},{1,{24,24},{825,700}},{1,{24,24},{900,400}},{1,{24,24},{200,250}},{1,{24,24},{100,925}},{1,{24,24},{875,275}},{1,{24,24},{50,300}},{1,{24,24},{75,650}},{1,{24,24},{675,25}},{1,{24,24},{900,550}},{1,{24,24},{775,325}},{1,{24,24},{700,725}},{1,{24,24},{675,725}},{1,{24,24},{125,75}},{2,{24,24},{125,200}},{1,{24,24},{400,450}},{1,{24,24},{875,775}},{1,{24,24},{975,775}},{1,{24,24},{925,800}},{1,{24,24},{150,400}},{1,{24,24},{100,800}},{1,{24,24},{50,325}},{2,{24,24},{475,0}},{1,{24,24},{0,800}},{1,{24,24},{375,750}},{2,{24,24},{0,450}},{2,{24,24},{25,425}},{1,{24,24},{225,825}},{1,{24,24},{925,150}},{1,{24,24},{300,425}},{1,{24,24},{225,525}},{1,{24,24},{775,75}},{1,{24,24},{200,25}},{1,{24,24},{700,225}},{1,{24,24},{150,675}},{1,{24,24},{100,650}},{2,{24,24},{125,325}},{1,{24,24},{550,825}},{1,{24,24},{250,250}},{1,{24,24},{950,950}},{1,{24,24},{725,200}},{1,{24,24},{625,125}},{1,{24,24},{200,475}},{2,{24,24},{175,275}},{1,{24,24},{450,550}},{2,{24,24},{100,25}},{1,{24,24},{825,100}},{2,{24,24},{200,250}},{1,{24,24},{25,425}},{1,{24,24},{75,950}},{1,{24,24},{250,150}},{2,{24,24},{225,225}},{2,{24,24},{100,200}},{1,{24,24},{75,525}},{1,{24,24},{400,525}},{1,{24,24},{425,325}},{1,{24,24},{175,175}},{1,{24,24},{175,0}},{1,{24,24},{300,225}},{1,{24,24},{750,375}},{1,{24,24},{850,700}},{1,{24,24},{150,300}},{1,{24,24},{975,425}},{1,{24,24},{675,950}},{1,{24,24},{225,350}},{2,{24,24},{300,150}},{1,{24,24},{350,150}},{1,{24,24},{775,200}},{1,{24,24},{450,225}},{1,{24,24},{25,300}},{1,{24,24},{225,925}},{1,{24,24},{275,0}},{2,{24,24},{325,125}},{1,{24,24},{25,750}},{2,{24,24},{375,25}},{1,{24,24},{700,625}},{1,{24,24},{625,725}},{1,{24,24},{75,475}},{1,{24,24},{75,675}},{2,{24,24},{425,25}},{1,{24,24},{775,150}},{1,{24,24},{225,250}},{1,{24,24},{925,750}},{1,{24,24},{850,325}},{1,{24,24},{900,900}},{1,{24,24},{950,525}},{1,{24,24},{875,150}},{1,{24,24},{625,800}},{1,{24,24},{350,825}},{2,{24,24},{25,400}},{2,{24,24},{50,375}},{1,{24,24},{400,875}},{2,{24,24},{100,325}},{1,{24,24},{200,425}},{1,{24,24},{500,25}},{1,{24,24},{100,450}},{1,{24,24},{875,200}},{2,{24,24},{75,350}},{1,{24,24},{775,900}},{1,{24,24},{975,175}},{2,{24,24},{150,275}},{1,{24,24},{225,25}},{1,{24,24},{725,900}},{1,{24,24},{700,325}},{1,{24,24},{400,850}},{1,{24,24},{725,25}},{1,{24,24},{775,950}},{1,{24,24},{600,900}},{2,{24,24},{225,200}},{1,{24,24},{875,675}},{1,{24,24},{75,850}},{2,{24,24},{325,100}},{1,{24,24},{175,525}},{1,{24,24},{125,425}},{1,{24,24},{700,200}},{1,{24,24},{300,50}},{1,{24,24},{725,75}},{1,{24,24},{150,750}},{2,{24,24},{175,250}},{1,{24,24},{525,475}},{1,{24,24},{675,175}},{2,{24,24},{250,100}},{1,{24,24},{425,225}},{1,{24,24},{650,500}},{2,{24,24},{425,0}},{2,{24,24},{400,25}},{1,{24,24},{475,325}},{2,{24,24},{25,375}},{1,{24,24},{175,675}},{2,{24,24},{50,175}},{1,{24,24},{325,625}},{1,{24,24},{200,150}},{2,{24,24},{0,400}},{1,{24,24},{775,700}},{1,{24,24},{975,75}},{1,{24,24},{375,900}},{1,{24,24},{25,950}},{1,{24,24},{225,400}},{1,{24,24},{975,0}},{1,{24,24},{825,150}},{2,{24,24},{100,350}},{2,{24,24},{125,275}},{1,{24,24},{800,775}},{1,{24,24},{50,650}},{1,{24,24},{25,800}},{1,{24,24},{650,750}},{2,{24,24},{100,300}},{1,{24,24},{825,650}},{1,{24,24},{100,725}},{2,{24,24},{150,250}},{1,{24,24},{500,675}},{1,{24,24},{700,25}},{2,{24,24},{25,75}},{1,{24,24},{700,675}},{2,{24,24},{175,225}},{2,{24,24},{200,200}},{1,{24,24},{25,650}},{2,{24,24},{225,175}},{1,{24,24},{550,875}},{1,{24,24},{75,975}},{1,{24,24},{725,375}},{1,{24,24},{275,550}},{2,{24,24},{275,125}},{1,{24,24},{600,150}},{1,{24,24},{25,775}},{2,{24,24},{300,100}},{1,{24,24},{800,950}},{1,{24,24},{675,850}},{1,{24,24},{525,700}},{2,{24,24},{325,75}},{1,{24,24},{250,975}},{2,{24,24},{225,25}},{1,{24,24},{350,650}},{1,{24,24},{425,200}},{2,{24,24},{400,0}},{1,{24,24},{75,450}},{1,{24,24},{100,400}},{1,{24,24},{300,300}},{2,{24,24},{0,375}},{1,{24,24},{475,800}},{1,{24,24},{75,0}},{2,{24,24},{50,325}},{1,{24,24},{725,100}},{2,{24,24},{75,300}},{2,{24,24},{25,350}},{1,{24,24},{175,700}},{1,{24,24},{450,250}},{1,{24,24},{125,500}},{1,{24,24},{250,225}},{2,{24,24},{100,275}},{1,{24,24},{375,300}},{1,{24,24},{150,800}},{1,{24,24},{425,300}},{1,{24,24},{575,650}},{1,{24,24},{75,575}},{2,{24,24},{175,200}},{1,{24,24},{975,450}},{1,{24,24},{700,950}},{1,{24,24},{175,100}},{1,{24,24},{450,500}},{1,{24,24},{200,725}},{1,{24,24},{475,50}},{1,{24,24},{25,400}},{1,{24,24},{675,125}},{1,{24,24},{475,750}},{2,{24,24},{225,150}},{2,{24,24},{125,250}},{2,{24,24},{250,125}},{1,{24,24},{325,750}},{1,{24,24},{600,350}},{1,{24,24},{475,225}},{1,{24,24},{125,750}},{2,{24,24},{125,50}},{2,{24,24},{350,25}},{1,{24,24},{475,975}},{1,{24,24},{825,950}},{1,{24,24},{750,400}},{2,{24,24},{75,175}},{1,{24,24},{25,700}},{1,{24,24},{400,0}},{2,{24,24},{0,350}},{1,{24,24},{900,225}},{1,{24,24},{475,350}},{2,{24,24},{75,275}},{1,{24,24},{525,50}},{1,{24,24},{850,450}},{1,{24,24},{500,600}},{1,{24,24},{150,275}},{1,{24,24},{100,550}},{2,{24,24},{175,175}},{1,{24,24},{100,175}},{1,{24,24},{125,175}},{1,{24,24},{900,25}},{2,{24,24},{200,150}},{1,{24,24},{250,125}},{2,{24,24},{375,50}},{1,{24,24},{250,900}},{1,{24,24},{225,575}},{2,{24,24},{125,100}},{2,{24,24},{275,75}},{2,{24,24},{100,225}},{2,{24,24},{300,50}},{2,{24,24},{100,150}},{1,{24,24},{50,625}},{1,{24,24},{0,175}},{2,{24,24},{0,325}},{2,{24,24},{350,0}},{2,{24,24},{50,275}},{1,{24,24},{0,225}},{1,{24,24},{400,275}},{1,{24,24},{475,100}},{2,{24,24},{50,250}},{1,{24,24},{600,575}},{1,{24,24},{100,275}},{1,{24,24},{0,925}},{1,{24,24},{400,825}},{2,{24,24},{175,150}},{2,{24,24},{200,125}},{2,{24,24},{100,100}},{1,{24,24},{400,725}},{1,{24,24},{150,775}},{2,{24,24},{325,0}},{1,{24,24},{50,275}},{2,{24,24},{0,300}},{2,{24,24},{25,275}},{2,{24,24},{125,175}},{1,{24,24},{275,625}},{1,{24,24},{575,775}},{2,{24,24},{150,150}},{1,{24,24},{425,400}},{1,{24,24},{575,975}},{1,{24,24},{475,900}},{1,{24,24},{700,775}},{2,{24,24},{25,300}},{1,{24,24},{700,600}},{1,{24,24},{200,900}},{2,{24,24},{250,50}},{1,{24,24},{175,75}},{1,{24,24},{825,600}},{1,{24,24},{50,800}},{1,{24,24},{225,850}},{2,{24,24},{50,125}},{1,{24,24},{925,650}},{1,{24,24},{425,375}},{1,{24,24},{625,200}},{1,{24,24},{175,50}},{1,{24,24},{600,750}},{1,{24,24},{450,525}},{2,{24,24},{275,25}},{1,{24,24},{850,675}},{2,{24,24},{300,0}},{1,{24,24},{800,850}},{1,{24,24},{850,225}},{2,{24,24},{0,275}},{1,{24,24},{425,925}},{2,{24,24},{50,225}},{1,{24,24},{525,100}},{2,{24,24},{75,200}},{2,{24,24},{100,175}},{1,{24,24},{25,725}},{2,{24,24},{125,300}},{2,{24,24},{200,75}},{1,{24,24},{775,275}},{2,{24,24},{150,125}},{1,{24,24},{325,350}},{2,{24,24},{225,50}},{1,{24,24},{300,350}},{1,{24,24},{825,825}},{1,{24,24},{800,225}},{1,{24,24},{150,450}},{2,{24,24},{275,0}},{1,{24,24},{700,975}},{2,{24,24},{25,225}},{1,{24,24},{0,0}},{1,{24,24},{175,350}},{1,{24,24},{950,750}},{1,{24,24},{675,250}},{1,{24,24},{575,300}},{1,{24,24},{225,675}},{2,{24,24},{150,100}},{2,{24,24},{175,75}},{2,{24,24},{200,50}},{1,{24,24},{950,75}},{1,{24,24},{275,100}},{1,{24,24},{925,725}},{1,{24,24},{550,325}},{2,{24,24},{250,0}},{1,{24,24},{375,50}},{1,{24,24},{900,475}},{1,{24,24},{25,850}},{1,{24,24},{500,425}},{1,{24,24},{850,775}},{2,{24,24},{75,150}},{1,{24,24},{50,950}},{1,{24,24},{475,25}},{2,{24,24},{0,225}},{1,{24,24},{500,975}},{2,{24,24},{100,125}},{1,{24,24},{750,0}},{2,{24,24},{25,25}},{1,{24,24},{625,975}},{2,{24,24},{0,200}},{1,{24,24},{925,275}},{1,{24,24},{0,275}},{1,{24,24},{100,475}},{2,{24,24},{50,150}},{1,{24,24},{325,800}},{1,{24,24},{575,75}},{2,{24,24},{75,125}},{1,{24,24},{100,525}},{2,{24,24},{175,25}},{1,{24,24},{775,375}},{1,{24,24},{200,650}},{2,{24,24},{0,175}},{1,{24,24},{625,950}},{1,{24,24},{525,325}},{1,{24,24},{75,50}},{1,{24,24},{125,900}},{1,{24,24},{75,750}},{1,{24,24},{175,925}},{1,{24,24},{450,125}},{2,{24,24},{25,150}},{2,{24,24},{75,100}},{1,{24,24},{250,575}},{1,{24,24},{750,575}},{2,{24,24},{150,25}},{1,{24,24},{500,950}},{1,{24,24},{225,450}},{2,{24,24},{375,0}},{1,{24,24},{725,300}},{2,{24,24},{175,0}},{2,{24,24},{0,150}},{2,{24,24},{50,100}},{1,{24,24},{550,500}},{1,{24,24},{150,725}},{1,{24,24},{125,525}},{1,{24,24},{50,0}},{2,{24,24},{75,75}},{1,{24,24},{875,725}},{1,{24,24},{100,100}},{1,{24,24},{625,750}},{1,{24,24},{950,875}},{2,{24,24},{125,25}},{2,{24,24},{0,125}},{1,{24,24},{700,575}},{2,{24,24},{150,0}},{1,{24,24},{975,475}},{1,{24,24},{175,475}},{2,{24,24},{50,75}},{2,{24,24},{0,100}},{1,{24,24},{425,675}},{1,{24,24},{700,75}},{1,{24,24},{650,50}},{1,{24,24},{975,625}},{1,{24,24},{175,875}},{1,{24,24},{400,975}},{1,{24,24},{575,575}},{1,{24,24},{650,275}},{1,{24,24},{325,150}},{1,{24,24},{400,650}},{2,{24,24},{0,50}},{1,{24,24},{100,350}},{2,{24,24},{200,25}},{1,{24,24},{850,475}},{2,{24,24},{75,0}},{2,{24,24},{50,0}},{1,{24,24},{50,925}},{2,{24,24},{0,0}},{1,{24,24},{375,825}},{1,{24,24},{975,950}},{1,{24,24},{350,550}},{1,{24,24},{950,975}},{1,{24,24},{50,875}},{1,{24,24},{975,675}},{1,{24,24},{425,500}},{1,{24,24},{275,725}},{2,{24,24},{150,300}},{1,{24,24},{975,925}},{1,{24,24},{900,975}},{1,{24,24},{25,275}},{1,{24,24},{625,275}},{1,{24,24},{925,950}},{1,{24,24},{975,900}},{1,{24,24},{400,125}},{1,{24,24},{175,750}},{1,{24,24},{300,250}},{1,{24,24},{200,500}},{1,{24,24},{850,825}},{1,{24,24},{850,900}},{1,{24,24},{900,950}},{1,{24,24},{975,50}},{1,{24,24},{275,800}},{1,{24,24},{500,0}},{1,{24,24},{950,900}},{1,{24,24},{425,600}},{1,{24,24},{425,450}},{1,{24,24},{25,975}},{1,{24,24},{750,275}},{1,{24,24},{150,200}},{1,{24,24},{450,0}},{1,{24,24},{50,150}},{1,{24,24},{850,975}},{1,{24,24},{525,900}},{1,{24,24},{200,850}},{1,{24,24},{925,900}},{1,{24,24},{50,500}},{1,{24,24},{850,550}},{1,{24,24},{425,775}},{1,{24,24},{25,350}},{1,{24,24},{450,950}},{1,{24,24},{600,825}},{1,{24,24},{850,950}},{1,{24,24},{925,875}},{1,{24,24},{975,825}},{2,{24,24},{100,50}},{1,{24,24},{850,925}},{1,{24,24},{375,475}},{1,{24,24},{375,200}},{1,{24,24},{875,900}},{1,{24,24},{900,875}},{1,{24,24},{950,825}},{1,{24,24},{975,800}},{1,{24,24},{800,975}},{1,{24,24},{700,275}},{1,{24,24},{775,975}},{1,{24,24},{125,275}},{1,{24,24},{150,600}},{1,{24,24},{925,925}},{1,{24,24},{875,875}},{1,{24,24},{575,750}},{1,{24,24},{675,825}},{1,{24,24},{950,800}},{1,{24,24},{825,900}},{1,{24,24},{300,150}},{1,{24,24},{850,875}},{1,{24,24},{175,225}},{1,{24,24},{750,50}},{1,{24,24},{600,800}},{1,{24,24},{850,25}},{1,{24,24},{625,300}},{1,{24,24},{900,825}},{1,{24,24},{950,775}},{1,{24,24},{800,725}},{1,{24,24},{975,750}},{1,{24,24},{325,25}},{1,{24,24},{150,975}},{1,{24,24},{750,950}},{1,{24,24},{400,50}},{1,{24,24},{400,600}},{1,{24,24},{825,875}},{1,{24,24},{275,325}},{1,{24,24},{500,850}},{1,{24,24},{500,350}},{1,{24,24},{125,950}},{1,{24,24},{525,425}},{1,{24,24},{925,775}},{1,{24,24},{800,900}},{1,{24,24},{975,725}},{1,{24,24},{400,300}},{1,{24,24},{75,425}},{1,{24,24},{100,0}},{1,{24,24},{725,950}},{1,{24,24},{625,450}},{1,{24,24},{825,850}},{1,{24,24},{775,775}},{1,{24,24},{600,775}},{1,{24,24},{375,0}},{1,{24,24},{325,175}},{1,{24,24},{750,925}},{2,{24,24},{0,425}},{1,{24,24},{950,725}},{1,{24,24},{25,0}},{1,{24,24},{600,125}},{1,{24,24},{575,325}},{1,{24,24},{975,700}},{2,{24,24},{25,325}},{1,{24,24},{625,225}},{2,{24,24},{275,175}},{1,{24,24},{775,875}},{1,{24,24},{0,850}},{1,{24,24},{850,800}},{1,{24,24},{200,400}},{1,{24,24},{900,750}},{1,{24,24},{425,725}},{1,{24,24},{525,75}},{1,{24,24},{225,175}},{1,{24,24},{650,975}},{1,{24,24},{700,925}},{1,{24,24},{975,525}},{1,{24,24},{750,875}},{1,{24,24},{275,275}},{1,{24,24},{300,725}},{1,{24,24},{675,225}},{1,{24,24},{775,850}},{1,{24,24},{550,525}},{1,{24,24},{75,375}},{1,{24,24},{400,400}},{1,{24,24},{75,800}},{1,{24,24},{550,150}},{1,{24,24},{325,100}},{1,{24,24},{650,400}},{1,{24,24},{800,825}},{1,{24,24},{825,800}},{1,{24,24},{900,150}},{1,{24,24},{425,25}},{1,{24,24},{575,600}},{1,{24,24},{900,725}},{1,{24,24},{775,50}},{1,{24,24},{925,700}},{1,{24,24},{725,325}},{1,{24,24},{950,675}},{1,{24,24},{975,650}},{1,{24,24},{450,700}},{1,{24,24},{275,225}},{1,{24,24},{500,475}},{1,{24,24},{675,925}},{1,{24,24},{725,675}},{1,{24,24},{625,500}},{1,{24,24},{775,250}},{1,{24,24},{700,900}},{1,{24,24},{500,800}},{1,{24,24},{425,100}},{1,{24,24},{850,750}},{1,{24,24},{900,700}},{1,{24,24},{0,400}},{1,{24,24},{575,450}},{1,{24,24},{225,475}},{1,{24,24},{950,650}},{2,{24,24},{50,50}},{1,{24,24},{200,100}},{1,{24,24},{250,175}},{1,{24,24},{600,975}},{1,{24,24},{950,50}},{1,{24,24},{100,375}},{1,{24,24},{425,800}},{1,{24,24},{175,850}},{1,{24,24},{550,950}},{1,{24,24},{875,650}},{1,{24,24},{625,675}},{1,{24,24},{775,800}},{1,{24,24},{475,75}},{1,{24,24},{825,750}},{1,{24,24},{75,250}},{1,{24,24},{550,75}},{1,{24,24},{225,650}},{1,{24,24},{850,725}},{1,{24,24},{500,200}},{1,{24,24},{775,475}},{1,{24,24},{250,500}},{1,{24,24},{900,675}},{1,{24,24},{525,500}},{1,{24,24},{700,650}},{1,{24,24},{300,550}},{1,{24,24},{150,250}},{1,{24,24},{950,150}},{1,{24,24},{25,225}},{1,{24,24},{250,275}},{1,{24,24},{375,75}},{1,{24,24},{650,675}},{1,{24,24},{525,0}},{1,{24,24},{950,450}},{1,{24,24},{450,775}},{1,{24,24},{875,225}},{1,{24,24},{725,850}},{2,{24,24},{175,125}},{1,{24,24},{400,675}},{1,{24,24},{600,950}},{1,{24,24},{625,650}},{1,{24,24},{975,100}},{1,{24,24},{300,25}},{1,{24,24},{650,900}},{1,{24,24},{100,600}},{1,{24,24},{675,875}},{1,{24,24},{375,975}},{1,{24,24},{125,25}},{1,{24,24},{725,825}},{1,{24,24},{25,175}},{1,{24,24},{150,950}},{1,{24,24},{825,575}},{1,{24,24},{850,575}},{1,{24,24},{950,625}},{1,{24,24},{750,250}},{1,{24,24},{800,750}},{1,{24,24},{675,425}},{1,{24,24},{375,575}},{1,{24,24},{900,50}},{1,{24,24},{825,725}},{1,{24,24},{575,400}},{2,{24,24},{250,200}},{2,{24,24},{300,125}},{1,{24,24},{425,750}},{1,{24,24},{525,200}},{1,{24,24},{475,400}},{1,{24,24},{500,450}},{1,{24,24},{100,625}},{1,{24,24},{75,75}},{1,{24,24},{925,625}},{1,{24,24},{875,125}},{1,{24,24},{550,975}},{1,{24,24},{575,0}},{1,{24,24},{550,400}},{1,{24,24},{125,150}},{1,{24,24},{300,100}},{1,{24,24},{950,250}},{2,{24,24},{25,250}},{1,{24,24},{625,900}},{1,{24,24},{650,875}},{1,{24,24},{75,825}},{1,{24,24},{700,825}},{1,{24,24},{200,275}},{1,{24,24},{675,675}},{1,{24,24},{825,325}},{1,{24,24},{725,775}},{1,{24,24},{875,75}},{1,{24,24},{625,825}},{1,{24,24},{325,600}},{1,{24,24},{700,875}},{1,{24,24},{600,500}},{1,{24,24},{400,775}},{1,{24,24},{900,625}},{1,{24,24},{800,125}},{1,{24,24},{925,600}},{1,{24,24},{950,575}},{1,{24,24},{975,550}},{1,{24,24},{150,150}},{1,{24,24},{50,825}},{1,{24,24},{675,900}},{1,{24,24},{575,925}},{1,{24,24},{625,875}},{1,{24,24},{650,850}},{1,{24,24},{900,850}},{1,{24,24},{900,425}},{1,{24,24},{725,800}},{1,{24,24},{125,775}},{1,{24,24},{450,475}},{1,{24,24},{500,250}},{1,{24,24},{150,225}},{1,{24,24},{250,875}},{1,{24,24},{900,325}},{1,{24,24},{650,0}},{1,{24,24},{75,150}},{1,{24,24},{700,800}},{1,{24,24},{775,725}},{1,{24,24},{550,0}},{1,{24,24},{150,525}},{1,{24,24},{800,700}},{1,{24,24},{375,175}},{1,{24,24},{150,575}},{1,{24,24},{250,350}},{1,{24,24},{275,400}},{2,{24,24},{450,0}},{1,{24,24},{875,625}},{1,{24,24},{950,550}},{1,{24,24},{525,950}},{1,{24,24},{525,375}},{1,{24,24},{600,875}},{1,{24,24},{625,850}},{1,{24,24},{125,300}},{1,{24,24},{500,525}},{1,{24,24},{675,800}},{1,{24,24},{250,925}},{1,{24,24},{350,250}},{2,{24,24},{200,100}},{1,{24,24},{650,650}},{1,{24,24},{225,600}},{1,{24,24},{550,725}},{2,{24,24},{75,325}},{1,{24,24},{0,575}},{1,{24,24},{950,600}},{1,{24,24},{875,0}},{1,{24,24},{25,625}},{1,{24,24},{375,800}},{1,{24,24},{325,900}},{1,{24,24},{925,550}},{1,{24,24},{825,275}},{1,{24,24},{725,925}},{1,{24,24},{575,875}},{1,{24,24},{600,850}},{1,{24,24},{750,775}},{1,{24,24},{775,300}},{1,{24,24},{650,800}},{1,{24,24},{250,675}},{1,{24,24},{425,550}},{1,{24,24},{0,75}},{1,{24,24},{700,300}},{1,{24,24},{50,775}},{1,{24,24},{150,325}},{1,{24,24},{700,750}},{1,{24,24},{175,275}},{1,{24,24},{400,950}},{1,{24,24},{600,25}},{1,{24,24},{250,325}},{1,{24,24},{750,175}},{1,{24,24},{725,725}},{1,{24,24},{350,750}},{1,{24,24},{750,700}},{1,{24,24},{825,625}},{1,{24,24},{800,650}},{1,{24,24},{275,575}},{1,{24,24},{850,600}},{1,{24,24},{925,300}},{1,{24,24},{200,750}},{1,{24,24},{875,575}},{1,{24,24},{175,775}},{1,{24,24},{850,425}},{1,{24,24},{525,925}},{1,{24,24},{200,575}},{1,{24,24},{200,525}},{1,{24,24},{450,175}},{1,{24,24},{25,25}},{1,{24,24},{350,0}},{1,{24,24},{575,700}},{1,{24,24},{925,525}},{1,{24,24},{175,550}},{1,{24,24},{950,500}},{1,{24,24},{300,400}},{1,{24,24},{0,750}},{1,{24,24},{325,525}},{1,{24,24},{450,850}},{1,{24,24},{175,425}},{1,{24,24},{450,975}},{1,{24,24},{25,500}},{1,{24,24},{100,75}},{1,{24,24},{500,925}},{2,{24,24},{250,150}},{1,{24,24},{875,950}},{1,{24,24},{650,775}},{1,{24,24},{675,750}},{1,{24,24},{575,850}},{1,{24,24},{0,650}},{1,{24,24},{800,625}},{1,{24,24},{875,550}},{1,{24,24},{900,525}},{1,{24,24},{525,525}},{1,{24,24},{925,500}},{1,{24,24},{50,675}},{2,{24,24},{200,175}},{1,{24,24},{275,125}},{1,{24,24},{675,700}},{1,{24,24},{750,800}},{1,{24,24},{375,150}},{1,{24,24},{275,650}},{1,{24,24},{425,975}},{1,{24,24},{525,25}},{1,{24,24},{500,900}},{1,{24,24},{475,925}},{1,{24,24},{950,125}},{1,{24,24},{875,925}},{1,{24,24},{425,50}},{1,{24,24},{325,725}},{1,{24,24},{175,150}},{1,{24,24},{225,200}},{1,{24,24},{75,925}},{1,{24,24},{500,225}},{1,{24,24},{500,325}},{1,{24,24},{275,50}},{1,{24,24},{750,975}},{1,{24,24},{700,700}},{1,{24,24},{600,700}},{1,{24,24},{650,225}},{1,{24,24},{300,850}},{1,{24,24},{800,600}},{1,{24,24},{575,825}},{1,{24,24},{875,525}},{1,{24,24},{625,775}},{1,{24,24},{925,400}},{2,{24,24},{0,75}},{1,{24,24},{450,300}},{1,{24,24},{750,550}},{1,{24,24},{450,925}},{1,{24,24},{875,300}},{1,{24,24},{325,775}},{1,{24,24},{900,375}},{1,{24,24},{425,875}},{1,{24,24},{250,650}},{1,{24,24},{425,575}},{1,{24,24},{750,900}},{1,{24,24},{525,850}},{1,{24,24},{575,800}},{1,{24,24},{550,475}},{1,{24,24},{875,800}},{1,{24,24},{450,825}},{1,{24,24},{675,75}},{1,{24,24},{675,575}},{1,{24,24},{800,300}},{1,{24,24},{450,75}},{1,{24,24},{950,850}},{1,{24,24},{650,725}},{1,{24,24},{975,300}},{2,{24,24},{25,175}},{1,{24,24},{300,175}},{1,{24,24},{125,850}},{2,{24,24},{200,0}},{1,{24,24},{550,50}},{1,{24,24},{525,150}},{1,{24,24},{775,600}},{1,{24,24},{325,450}},{1,{24,24},{800,575}},{1,{24,24},{825,550}},{1,{24,24},{375,25}},{1,{24,24},{850,525}},{1,{24,24},{875,500}},{1,{24,24},{425,0}},{1,{24,24},{550,775}},{1,{24,24},{125,675}},{1,{24,24},{950,25}},{1,{24,24},{975,400}},{1,{24,24},{875,375}},{1,{24,24},{125,725}},{1,{24,24},{450,900}},{1,{24,24},{475,875}},{1,{24,24},{300,500}},{1,{24,24},{525,825}},{1,{24,24},{250,200}},{1,{24,24},{650,550}},{2,{24,24},{375,75}},{1,{24,24},{975,600}},{1,{24,24},{300,750}},{1,{24,24},{725,625}},{1,{24,24},{800,550}},{1,{24,24},{225,800}},{1,{24,24},{775,575}},{1,{24,24},{850,500}},{1,{24,24},{650,450}},{1,{24,24},{875,475}},{1,{24,24},{475,150}},{1,{24,24},{450,675}},{1,{24,24},{900,450}},{1,{24,24},{225,375}},{1,{24,24},{825,525}},{1,{24,24},{50,200}},{1,{24,24},{925,425}},{1,{24,24},{950,400}},{1,{24,24},{475,700}},{1,{24,24},{250,625}},{1,{24,24},{975,375}},{1,{24,24},{375,950}},{1,{24,24},{175,600}},{1,{24,24},{350,975}},{1,{24,24},{800,500}},{1,{24,24},{825,925}},{1,{24,24},{350,950}},{1,{24,24},{450,875}},{1,{24,24},{350,475}},{1,{24,24},{825,675}},{1,{24,24},{375,425}},{1,{24,24},{725,425}},{1,{24,24},{750,425}},{1,{24,24},{225,550}},{1,{24,24},{125,550}},{1,{24,24},{75,600}},{1,{24,24},{950,425}},{1,{24,24},{125,200}},{1,{24,24},{975,250}},{1,{24,24},{25,375}},{1,{24,24},{600,725}},{1,{24,24},{625,50}},{1,{24,24},{775,100}},{1,{24,24},{550,425}},{1,{24,24},{925,200}},{1,{24,24},{850,75}},{1,{24,24},{600,525}},{1,{24,24},{725,250}},{2,{24,24},{100,75}},{1,{24,24},{775,550}},{1,{24,24},{250,0}},{1,{24,24},{225,425}},{1,{24,24},{450,375}},{1,{24,24},{825,500}},{1,{24,24},{875,450}},{1,{24,24},{375,875}},{1,{24,24},{925,475}},{1,{24,24},{975,350}},{1,{24,24},{400,500}},{1,{24,24},{375,850}},{1,{24,24},{550,675}},{1,{24,24},{400,900}},{1,{24,24},{700,500}},{1,{24,24},{500,825}},{1,{24,24},{475,825}},{1,{24,24},{825,775}},{1,{24,24},{550,750}},{1,{24,24},{375,775}},{1,{24,24},{200,825}},{1,{24,24},{750,650}},{1,{24,24},{125,575}},{1,{24,24},{700,850}},{1,{24,24},{125,350}},{1,{24,24},{375,500}},{1,{24,24},{675,625}},{1,{24,24},{425,625}},{1,{24,24},{425,950}},{1,{24,24},{200,75}},{1,{24,24},{825,475}},{1,{24,24},{400,925}},{2,{24,24},{100,250}},{1,{24,24},{250,300}},{1,{24,24},{875,425}},{1,{24,24},{775,750}},{1,{24,24},{0,375}},{1,{24,24},{300,650}},{1,{24,24},{350,700}},{1,{24,24},{150,500}},{1,{24,24},{325,950}},{1,{24,24},{350,925}},{1,{24,24},{425,850}},{1,{24,24},{525,750}},{1,{24,24},{500,775}},{1,{24,24},{600,675}},{2,{24,24},{25,100}},{1,{24,24},{200,50}},{1,{24,24},{675,600}},{1,{24,24},{725,550}},{1,{24,24},{550,575}},{1,{24,24},{275,75}},{1,{24,24},{825,450}},{1,{24,24},{925,350}},{1,{24,24},{950,325}},{1,{24,24},{400,250}},{1,{24,24},{950,200}},{1,{24,24},{250,25}},{1,{24,24},{325,925}},{1,{24,24},{675,650}},{2,{24,24},{200,225}},{1,{24,24},{275,975}},{1,{24,24},{425,475}},{1,{24,24},{475,775}},{1,{24,24},{525,725}},{1,{24,24},{150,850}},{1,{24,24},{550,700}},{1,{24,24},{650,600}},{1,{24,24},{75,700}},{1,{24,24},{750,500}},{1,{24,24},{875,700}},{1,{24,24},{925,175}},{1,{24,24},{75,900}},{1,{24,24},{0,450}},{1,{24,24},{800,450}},{1,{24,24},{200,950}},{1,{24,24},{950,300}},{1,{24,24},{975,275}},{1,{24,24},{975,850}},{1,{24,24},{150,50}},{1,{24,24},{0,50}},{1,{24,24},{875,600}},{1,{24,24},{50,125}},{1,{24,24},{350,875}},{1,{24,24},{25,75}},{1,{24,24},{500,725}},{1,{24,24},{675,200}},{1,{24,24},{25,675}},{1,{24,24},{525,450}},{1,{24,24},{400,325}},{1,{24,24},{275,175}},{1,{24,24},{150,825}},{1,{24,24},{375,925}},{1,{24,24},{700,375}},{1,{24,24},{550,275}},{1,{24,24},{600,625}},{1,{24,24},{700,150}},{1,{24,24},{625,600}},{1,{24,24},{650,575}},{1,{24,24},{125,250}},{1,{24,24},{0,950}},{1,{24,24},{475,650}},{1,{24,24},{600,275}},{1,{24,24},{575,100}},{1,{24,24},{575,275}},{1,{24,24},{775,450}},{1,{24,24},{700,525}},{1,{24,24},{800,425}},{1,{24,24},{975,975}},{1,{24,24},{0,300}},{1,{24,24},{875,350}},{1,{24,24},{675,375}},{1,{24,24},{525,600}},{1,{24,24},{150,700}},{1,{24,24},{525,225}},{1,{24,24},{225,975}},{1,{24,24},{250,950}},{1,{24,24},{700,450}},{1,{24,24},{275,925}},{1,{24,24},{375,375}},{1,{24,24},{300,450}},{1,{24,24},{350,850}},{1,{24,24},{700,175}},{1,{24,24},{950,275}},{1,{24,24},{825,400}},{1,{24,24},{350,50}},{1,{24,24},{925,25}},{1,{24,24},{400,800}},{1,{24,24},{500,275}},{1,{24,24},{450,750}},{2,{24,24},{50,25}},{1,{24,24},{975,150}},{1,{24,24},{625,350}},{1,{24,24},{525,675}},{1,{24,24},{200,775}},{1,{24,24},{650,100}},{1,{24,24},{550,650}},{1,{24,24},{525,625}},{1,{24,24},{625,575}},{1,{24,24},{600,600}},{1,{24,24},{0,875}},{1,{24,24},{675,525}},{1,{24,24},{675,350}},{1,{24,24},{475,0}},{1,{24,24},{150,75}},{1,{24,24},{550,800}},{1,{24,24},{125,375}},{1,{24,24},{150,900}},{1,{24,24},{900,250}},{1,{24,24},{850,350}},{1,{24,24},{275,375}},{1,{24,24},{875,325}},{1,{24,24},{450,100}},{1,{24,24},{0,250}},{1,{24,24},{600,925}},{1,{24,24},{900,300}},{1,{24,24},{450,200}},{1,{24,24},{275,900}},{1,{24,24},{650,475}},{1,{24,24},{250,400}},{1,{24,24},{150,425}},{1,{24,24},{600,250}},{1,{24,24},{175,725}},{1,{24,24},{850,625}},{1,{24,24},{325,225}},{1,{24,24},{225,500}},{1,{24,24},{900,650}},{1,{24,24},{450,725}},{1,{24,24},{550,175}},{1,{24,24},{550,125}},{1,{24,24},{125,600}},{1,{24,24},{0,200}},{1,{24,24},{150,100}},{1,{24,24},{525,650}},{1,{24,24},{550,625}},{1,{24,24},{625,550}},{1,{24,24},{250,850}},{1,{24,24},{700,475}},{1,{24,24},{825,350}},{1,{24,24},{25,600}},{1,{24,24},{375,325}},{1,{24,24},{700,0}},{1,{24,24},{125,925}},{1,{24,24},{450,625}},{1,{24,24},{600,75}},{1,{24,24},{550,100}},{1,{24,24},{100,225}},{1,{24,24},{350,775}},{1,{24,24},{675,100}},{1,{24,24},{450,275}},{1,{24,24},{875,850}},{1,{24,24},{400,625}},{1,{24,24},{975,200}},{1,{24,24},{825,425}},{1,{24,24},{175,650}},{1,{24,24},{100,850}},{1,{24,24},{950,700}},{1,{24,24},{175,125}},{1,{24,24},{100,50}},{1,{24,24},{775,625}},{1,{24,24},{125,50}},{1,{24,24},{850,150}},{1,{24,24},{50,25}},{1,{24,24},{325,825}},{1,{24,24},{350,800}},{1,{24,24},{400,750}},{1,{24,24},{275,875}},{1,{24,24},{300,125}},{1,{24,24},{800,0}},{1,{24,24},{650,950}},{1,{24,24},{550,550}},{1,{24,24},{500,650}},{1,{24,24},{325,475}},{1,{24,24},{475,725}},{2,{24,24},{125,0}},{1,{24,24},{475,600}},{1,{24,24},{425,650}},{2,{24,24},{150,50}},{1,{24,24},{200,300}},{1,{24,24},{850,300}},{1,{24,24},{0,100}},{1,{24,24},{925,225}},{1,{24,24},{325,275}},{1,{24,24},{775,25}},{1,{24,24},{500,75}},{1,{24,24},{100,825}},{1,{24,24},{725,975}},{1,{24,24},{375,275}},{1,{24,24},{775,425}},{1,{24,24},{300,525}},{1,{24,24},{575,25}},{1,{24,24},{275,850}},{1,{24,24},{575,200}},{1,{24,24},{300,825}},{1,{24,24},{725,650}},{2,{24,24},{225,100}},{1,{24,24},{675,550}},{1,{24,24},{500,625}},{1,{24,24},{800,475}},{2,{24,24},{275,50}},{1,{24,24},{800,325}},{1,{24,24},{850,275}},{1,{24,24},{975,125}},{1,{24,24},{875,250}},{1,{24,24},{950,175}},{1,{24,24},{275,825}},{1,{24,24},{800,375}},{1,{24,24},{600,225}},{1,{24,24},{850,650}},{1,{24,24},{375,400}},{1,{24,24},{225,0}},{1,{24,24},{275,25}},{1,{24,24},{750,300}},{2,{24,24},{150,200}},{1,{24,24},{475,200}},{1,{24,24},{475,625}},{1,{24,24},{400,225}},{2,{24,24},{25,0}},{1,{24,24},{225,50}},{1,{24,24},{475,675}},{1,{24,24},{600,200}},{1,{24,24},{375,250}},{1,{24,24},{475,375}},{1,{24,24},{450,650}},{1,{24,24},{350,500}},{1,{24,24},{650,825}},{1,{24,24},{925,100}},{1,{24,24},{300,600}},{1,{24,24},{200,225}},{1,{24,24},{125,875}},{1,{24,24},{25,125}},{1,{24,24},{150,925}},{1,{24,24},{225,325}},{1,{24,24},{700,100}},{1,{24,24},{525,300}},{1,{24,24},{175,900}},{1,{24,24},{150,375}},{1,{24,24},{200,875}},{1,{24,24},{800,250}},{1,{24,24},{300,575}},{1,{24,24},{850,250}},{1,{24,24},{75,25}},{1,{24,24},{675,0}},{2,{24,24},{225,75}},{1,{24,24},{325,675}},{1,{24,24},{800,525}},{1,{24,24},{300,775}},{1,{24,24},{350,725}},{1,{24,24},{225,775}},{1,{24,24},{650,525}},{1,{24,24},{675,475}},{1,{24,24},{375,700}},{1,{24,24},{350,200}},{1,{24,24},{25,900}},{1,{24,24},{525,550}},{1,{24,24},{375,125}},{1,{24,24},{625,525}},{1,{24,24},{575,500}},{1,{24,24},{600,475}},{1,{24,24},{250,525}},{1,{24,24},{925,75}},{1,{24,24},{200,125}},{1,{24,24},{675,400}},{1,{24,24},{500,700}},{1,{24,24},{275,750}},{1,{24,24},{450,600}},{1,{24,24},{25,50}},{1,{24,24},{675,300}},{1,{24,24},{900,175}},{1,{24,24},{350,75}},{1,{24,24},{525,875}},{1,{24,24},{725,875}},{1,{24,24},{725,475}},{1,{24,24},{250,50}},{2,{24,24},{100,0}},{1,{24,24},{900,925}},{2,{24,24},{50,400}},{1,{24,24},{250,800}},{1,{24,24},{750,75}},{1,{24,24},{550,350}},{1,{24,24},{800,175}},{1,{24,24},{825,75}},{1,{24,24},{275,775}},{1,{24,24},{300,975}},{1,{24,24},{350,125}},{1,{24,24},{475,125}},{1,{24,24},{125,450}},{1,{24,24},{725,0}},{1,{24,24},{750,600}},{1,{24,24},{250,475}},{1,{24,24},{350,350}},{1,{24,24},{375,675}},{1,{24,24},{725,350}},{1,{24,24},{725,575}},{1,{24,24},{550,25}},{1,{24,24},{750,325}},{1,{24,24},{500,550}},{1,{24,24},{0,25}},{1,{24,24},{575,475}},{1,{24,24},{700,350}},{1,{24,24},{400,700}},{1,{24,24},{825,225}},{1,{24,24},{850,200}},{1,{24,24},{875,175}},{1,{24,24},{50,725}},{1,{24,24},{300,0}},{1,{24,24},{475,425}},{1,{24,24},{875,750}},{1,{24,24},{150,875}},{1,{24,24},{225,300}},{1,{24,24},{350,100}},{1,{24,24},{325,700}},{1,{24,24},{175,250}},{1,{24,24},{375,650}},{1,{24,24},{475,550}},{1,{24,24},{350,675}},{1,{24,24},{300,625}},{1,{24,24},{900,200}},{1,{24,24},{600,425}},{1,{24,24},{450,425}},{1,{24,24},{650,375}},{1,{24,24},{625,25}},{1,{24,24},{50,550}},{1,{24,24},{625,250}},{1,{24,24},{500,100}},{1,{24,24},{500,175}},{1,{24,24},{250,450}},{2,{24,24},{175,100}},{1,{24,24},{975,875}},{1,{24,24},{100,950}},{1,{24,24},{825,200}},{1,{24,24},{650,175}},{1,{24,24},{850,175}},{1,{24,24},{325,75}},{1,{24,24},{300,800}},{1,{24,24},{175,575}},{1,{24,24},{900,125}},{1,{24,24},{300,275}},{1,{24,24},{100,900}},{1,{24,24},{375,100}},{1,{24,24},{175,825}},{1,{24,24},{175,300}},{1,{24,24},{250,750}},{1,{24,24},{275,250}},{1,{24,24},{400,175}},{1,{24,24},{925,975}},{1,{24,24},{300,700}},{1,{24,24},{550,450}},{2,{24,24},{350,50}},{1,{24,24},{775,925}},{1,{24,24},{675,150}},{1,{24,24},{500,875}},{1,{24,24},{475,525}},{1,{24,24},{500,500}},{1,{24,24},{575,425}},{1,{24,24},{625,375}},{1,{24,24},{725,275}},{1,{24,24},{600,300}},{1,{24,24},{275,200}},{1,{24,24},{350,425}},{1,{24,24},{775,225}},{1,{24,24},{800,200}},{1,{24,24},{675,325}},{1,{24,24},{800,675}},{1,{24,24},{725,500}},{1,{24,24},{975,25}},{1,{24,24},{0,975}},{1,{24,24},{450,325}},{1,{24,24},{175,200}},{1,{24,24},{575,525}},{1,{24,24},{225,275}},{1,{24,24},{350,25}},{1,{24,24},{700,550}},{1,{24,24},{100,875}},{1,{24,24},{325,250}},{1,{24,24},{175,800}},{1,{24,24},{250,725}},{1,{24,24},{850,100}},{1,{24,24},{300,675}},{1,{24,24},{325,650}},{1,{24,24},{800,50}},{1,{24,24},{375,600}},{1,{24,24},{675,775}},{1,{24,24},{425,250}},{1,{24,24},{575,225}},{1,{24,24},{325,500}},{1,{24,24},{475,175}},{1,{24,24},{400,575}},{1,{24,24},{125,650}},{1,{24,24},{75,275}},{1,{24,24},{600,375}},{1,{24,24},{725,600}},{1,{24,24},{750,150}},{1,{24,24},{925,50}},{1,{24,24},{850,125}},{1,{24,24},{75,875}},{1,{24,24},{525,350}},{1,{24,24},{175,625}},{1,{24,24},{250,700}},{1,{24,24},{100,150}},{1,{24,24},{175,400}},{1,{24,24},{275,675}},{1,{24,24},{275,475}},{1,{24,24},{450,800}},{1,{24,24},{250,100}},{1,{24,24},{400,550}},{1,{24,24},{575,350}},{1,{24,24},{275,500}},{1,{24,24},{475,475}},{1,{24,24},{75,550}},{1,{24,24},{900,800}},{1,{24,24},{575,950}},{1,{24,24},{475,950}},{1,{24,24},{575,375}},{1,{24,24},{650,300}},{1,{24,24},{675,275}},{1,{24,24},{725,225}},{1,{24,24},{775,175}},{1,{24,24},{825,125}},{1,{24,24},{250,375}},{1,{24,24},{800,150}},{1,{24,24},{325,200}},{1,{24,24},{125,800}},{1,{24,24},{725,400}},{1,{24,24},{375,550}},{2,{24,24},{25,200}},{1,{24,24},{50,850}},{1,{24,24},{525,400}},{1,{24,24},{175,975}},{2,{24,24},{0,250}},{2,{24,24},{50,350}},{1,{24,24},{400,350}},{1,{24,24},{150,0}},{1,{24,24},{925,0}},{1,{24,24},{25,875}},{1,{24,24},{950,350}},{2,{24,24},{125,125}},{1,{24,24},{350,225}},{1,{24,24},{325,575}},{1,{24,24},{375,525}},{1,{24,24},{225,725}},{1,{24,24},{125,325}},{1,{24,24},{325,0}},{1,{24,24},{675,975}},{1,{24,24},{150,550}},{1,{24,24},{25,325}},{1,{24,24},{650,200}},{1,{24,24},{650,250}},{1,{24,24},{725,175}},{1,{24,24},{900,75}},{1,{24,24},{775,125}},{1,{24,24},{25,475}},{1,{24,24},{875,25}},{1,{24,24},{275,425}},{1,{24,24},{725,150}},{1,{24,24},{850,50}},{1,{24,24},{525,975}},{1,{24,24},{100,775}},{1,{24,24},{200,675}},{1,{24,24},{325,550}},{1,{24,24},{550,225}},{1,{24,24},{75,625}},{2,{24,24},{75,375}},{1,{24,24},{625,400}},{1,{24,24},{900,100}},{2,{24,24},{50,200}},{1,{24,24},{825,50}},{1,{24,24},{75,775}},{1,{24,24},{750,625}},{1,{24,24},{225,625}},{1,{24,24},{150,175}},{1,{24,24},{750,350}},{1,{24,24},{875,825}},{1,{24,24},{200,975}},{1,{24,24},{350,625}},{1,{24,24},{825,25}},{1,{24,24},{0,675}},{1,{24,24},{50,700}},{1,{24,24},{0,825}},{1,{24,24},{125,700}},{1,{24,24},{750,725}},{1,{24,24},{375,450}},{1,{24,24},{575,250}},{1,{24,24},{950,475}},{1,{24,24},{575,125}},{1,{24,24},{550,200}},{1,{24,24},{50,750}},{1,{24,24},{150,650}},{1,{24,24},{100,25}},{1,{24,24},{250,550}},{1,{24,24},{275,525}},{1,{24,24},{525,275}},{1,{24,24},{325,400}},{1,{24,24},{950,225}},{1,{24,24},{550,250}},{1,{24,24},{700,400}},{1,{24,24},{325,875}},{1,{24,24},{150,475}},{1,{24,24},{575,675}},{1,{24,24},{150,625}},{1,{24,24},{650,425}},{1,{24,24},{300,475}},{1,{24,24},{50,525}},{1,{24,24},{525,250}},{1,{24,24},{600,175}},{1,{24,24},{675,50}},{1,{24,24},{725,50}},{1,{24,24},{750,25}},{1,{24,24},{125,225}},{1,{24,24},{0,500}},{1,{24,24},{475,850}},{1,{24,24},{200,550}},{1,{24,24},{0,150}},{1,{24,24},{125,475}},{1,{24,24},{400,475}},{1,{24,24},{350,600}},{1,{24,24},{350,400}},{1,{24,24},{625,175}},{1,{24,24},{275,150}},{1,{24,24},{875,50}},{1,{24,24},{575,175}},{1,{24,24},{700,50}},{1,{24,24},{50,100}},{1,{24,24},{800,25}},{1,{24,24},{350,375}},{1,{24,24},{450,350}},{1,{24,24},{225,225}},{1,{24,24},{650,75}},{1,{24,24},{0,700}},{1,{24,24},{0,475}},{1,{24,24},{625,325}},{1,{24,24},{600,100}},{1,{24,24},{525,800}},{1,{24,24},{900,275}},{1,{24,24},{250,825}},{1,{24,24},{325,325}},{1,{24,24},{150,350}},{1,{24,24},{300,950}},{1,{24,24},{750,750}},{1,{24,24},{0,625}},{2,{24,24},{125,75}},{1,{24,24},{325,300}},{1,{24,24},{350,275}},{1,{24,24},{850,850}},{1,{24,24},{625,0}},{1,{24,24},{0,600}},{1,{24,24},{25,575}},{1,{24,24},{575,50}},{1,{24,24},{175,950}},{1,{24,24},{600,0}},{1,{24,24},{75,175}},{1,{24,24},{425,350}},{1,{24,24},{275,300}},{1,{24,24},{50,225}},{1,{24,24},{475,575}},{1,{24,24},{275,950}},{1,{24,24},{400,25}},{1,{24,24},{500,575}},{1,{24,24},{0,525}},{1,{24,24},{950,925}},{1,{24,24},{350,175}},{1,{24,24},{125,625}},{1,{24,24},{175,325}},{1,{24,24},{425,75}},{1,{24,24},{25,450}},{1,{24,24},{250,775}},{1,{24,24},{100,975}},{1,{24,24},{925,675}},{1,{24,24},{200,175}},{2,{24,24},{225,125}},{1,{24,24},{225,75}},{1,{24,24},{125,100}}}}}
    local v423: { string } = v422[1]
    local v424: { string } = v422[2]
    local v425: { [number]: { number | { number } } } = v422[3]

    v420.Icons = v423
    function v420.GetAsset(v426: string)
        local v427 = 48
        local v428 = table.find(v423, v426)
        if not v428 then
            return nil
        end

        local v429 = math.huge
        local v430 = v427
        for v431, v432 in v425 do
            local v433 = math.abs(v427 - v431)
            if v433 < v429 then
                v429 = v433
                v430 = v431
            end
        end

        local v434 = v425[v430][v428]
        if v434 then
            return {
                IconName = v426,
                Url = v424[v434[1]],
                ImageRectSize = Vector2.new(v434[2][1], v434[2][2]),
                ImageRectOffset = Vector2.new(v434[3][1], v434[3][2]),
            }
        end

        return nil
    end

    return v420
end

local v435 = v419()
v49:SetIconModule(v435)
v49.EmbeddedIconProvider = v435

-- The embedded provider is the default. Applications can replace it at runtime
-- through Library:SetIconModule(customProvider).

--// Lib Functions \\--
v49.Cursor = {}

function v49.Cursor:ResetCross()
    for v436, v437 in v405 do
        v49.Registry[v437].BackgroundColor3 = "WhiteColor"
        v437.BackgroundColor3 = v49.Scheme.WhiteColor
    end
end

function v49.Cursor:ResetIcon()
    v404.Visible = true
    v406.Visible = false
    v406.Size = UDim2.fromOffset(20, 20)
    v358(v406, { ImageColor3 = Color3.new(1, 1, 1) })
end

function v49.Cursor:ResetCursor()
    v49.Cursor:ResetCross()
    v49.Cursor:ResetIcon()
end

function v49.Cursor:ChangeCrossColor(v438: Color3)
    assert(typeof(v438) == "Color3", "Color3 expected.")
    for v439, v440 in v405 do
        v440.BackgroundColor3 = v438
        v49.Registry[v440].BackgroundColor3 = nil
    end
end

function v49.Cursor:ChangeIcon(v441: string)
    if not v441 or v441 == "" then
        v49.Cursor:ResetIcon()
        return
    end

    local v442 = v49:GetCustomIcon(v441)
    assert(v442, "Image must be a valid Roblox asset or a valid URL or a valid lucide icon.")

    v404.Visible = false
    v406 = v49:ApplyIcon(v406, v442)
    v406.Visible = true
end

function v49.Cursor:ChangeIconColor(v443: Color3)
    assert(typeof(v443) == "Color3", "Color3 expected.")
    v358(v406, { ImageColor3 = v443 })
end

function v49.Cursor:ChangeIconSize(v444: UDim2)
    assert(typeof(v444) == "UDim2", "UDim2 expected.")
    v406.Size = v444
end

--// DEPRECATED
function v49:ChangeCursorCrossColor(v445: Color3)
    warn("Obsidian:ChangeCursorCrossColor is deprecated, please use Obsidian.Cursor:ChangeCrossColor instead.")
    v49.Cursor:ChangeCrossColor(v445)
end

--// DEPRECATED
function v49:ResetCursorCross()
    warn("Obsidian:ResetCursorCross is deprecated, please use Obsidian.Cursor:ResetCross instead.")
    v49.Cursor:ResetCross()
end

--// DEPRECATED
function v49:ChangeCursorIcon(v446: string)
    warn("Obsidian:ChangeCursorIcon is deprecated, please use Obsidian.Cursor:ChangeIcon instead.")
    v49.Cursor:ChangeIcon(v446)
end

--// DEPRECATED
function v49:ChangeCursorIconColor(v447: Color3)
    warn("Obsidian:ChangeCursorIconColor is deprecated, please use Obsidian.Cursor:ChangeIconColor instead.")
    v49.Cursor:ChangeIconColor(v447)
end

--// DEPRECATED
function v49:ChangeCursorIconSize(v448: UDim2)
    warn("Obsidian:ChangeCursorIconSize is deprecated, please use Obsidian.Cursor:ChangeIconSize instead.")
    v49.Cursor:ChangeIconSize(v448)
end

--// DEPRECATED
function v49:ResetCursorIcon()
    warn("Obsidian:ResetCursorIcon is deprecated, please use Obsidian.Cursor:ResetIcon instead.")
    v49.Cursor:ResetIcon()
end

--// Colors \\--
function v49:GetBetterColor(v449: Color3, v450: number): Color3
    v450 = v450 * (v49.IsLightTheme and -4 or 2)
    return Color3.fromRGB(
        math.clamp(v449.R * 255 + v450, 0, 255),
        math.clamp(v449.G * 255 + v450, 0, 255),
        math.clamp(v449.B * 255 + v450, 0, 255)
    )
end

function v49:GetLighterColor(v451: Color3): Color3
    local v452, v453, v454 = v451:ToHSV()
    return Color3.fromHSV(v452, math.max(0, v453 - 0.1), math.min(1, v454 + 0.1))
end

function v49:GetDarkerColor(v455: Color3): Color3
    local v456, v457, v458 = v455:ToHSV()
    return Color3.fromHSV(v456, v457, v458 / 2)
end

--// Resonance v2.9 compatibility helper
function v49:GetSwatchBorder(v459: Color3): Color3
    if typeof(v459) ~= "Color3" then
        return Color3.fromRGB(190, 190, 190)
    end

    local v460 = (v459.R + v459.G + v459.B) / 3
    if v460 < 0.35 then
        return Color3.fromRGB(190, 190, 190)
    end

    return v49:GetDarkerColor(v459)
end

function v49:GetKeyString(v461: Enum.KeyCode)
    if v461.EnumType == Enum.KeyCode and v461.Value > 33 and v461.Value < 127 then
        return string.char(v461.Value)
    end

    return v461.Name
end

function v49:GetTextBounds(v462: string, v463: Font, v464: number, v465: number?): (number, number)
    local v466 = v49.DPIScale
    local v467 = Instance.new("GetTextBoundsParams")
    v467.Text = v462
    v467.RichText = true
    v467.Font = v463
    v467.Size = v464 * v466
    if v465 then
        v467.Width = v465 * v466
    else
        v467.Width = workspace.CurrentCamera.ViewportSize.X - 32
    end

    local v468 = v9:GetTextBoundsAsync(v467)
    return math.ceil(v468.X / v466), math.ceil(v468.Y / v466)
end

function v49:MouseIsOverFrame(v469: GuiObject, v470: Vector2): boolean
    local v471, v472 = v469.AbsolutePosition, v469.AbsoluteSize
    return v470.X >= v471.X
        and v470.X <= v471.X + v472.X
        and v470.Y >= v471.Y
        and v470.Y <= v471.Y + v472.Y
end

function v49:IsInsideFrame(v473: GuiObject, v474: GuiObject)
    local v475 = v474.AbsolutePosition
    local v476 = v474.AbsoluteSize

    local v477 = v473.AbsolutePosition
    local v478 = v473.AbsoluteSize

    return v475.X >= v477.X
        and v475.X + v476.X <= v477.X + v478.X
        and v475.Y >= v477.Y
        and v475.Y + v476.Y <= v477.Y + v478.Y
end

function v49:SafeCallback(v479: (...any) -> ...any, ...: any)
    if not (v479 and typeof(v479) == "function") then
        return
    end

    local v480 = table.pack(xpcall(v479, function(v481)
        task.defer(error, debug.traceback(v481, 2))
        if v49.NotifyOnError and v49.Notify then
            v49:Notify(v481)
        end

        return v481
    end, ...))

    if not v480[1] then
        return nil
    end

    return table.unpack(v480, 2, v480.n)
end

function GetOverlappingDraggable(v482: GuiObject, v483: Vector2?)
    local v484 = v483 or v482.AbsolutePosition
    local v485 = v482.AbsoluteSize

    for v486, v487 in ipairs(v49.DraggableElements) do
        if v487 == v482 or not v487.Visible or not v487.Parent then
            continue
        end

        local v488 = v487.AbsolutePosition
        local v489 = v487.AbsoluteSize

        if v484.X < v488.X + v489.X and
            v484.X + v485.X > v488.X and
            v484.Y < v488.Y + v489.Y and
            v484.Y + v485.Y > v488.Y then
            return v487
        end
    end

    return nil
end

function GetNonOverlappingPosition(v490: GuiObject, v491: UDim2?)
    local v492 = (workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(1920, 1080)) - Vector2.new(100, 100)
    local v493 = v491 and Vector2.new(v491.X.Offset, v491.Y.Offset) or Vector2.new(6, 6)
    local v494 = 6

    local v495 = v493.X
    local v496 = v493.Y

    local v497 = v490.AbsoluteSize
    if v497.X == 0 and v497.Y == 0 then
        v6.RenderStepped:Wait()
        v497 = v490.AbsoluteSize
    end

    if v497.X == 0 then v497 = Vector2.new(150, 40) end

    local v498 = v497.X

    while true do
        local v499 = GetOverlappingDraggable(v490, Vector2.new(v495, v496))
        if not v499 then
            break
        end

        if v499.AbsoluteSize.X > v498 then
            v498 = v499.AbsoluteSize.X
        end

        local v500 = v499.AbsolutePosition.Y + v499.AbsoluteSize.Y + v494
        if v500 + v497.Y > v492.Y - v494 then
            local v501 = v495 + v498 + v494

            if v501 + v497.X > v492.X - v494 then
                break
            end

            v496 = v493.Y
            v495 = v501
            v498 = v497.X
        else
            v496 = v500
        end
    end

    return UDim2.fromOffset(v495, v496)
end

function PositionDraggable(v502: GuiObject, v503: UDim2?)
    v502.Position = GetNonOverlappingPosition(v502, v503)
end

--// Window Snapping \\--
local function v504(): (Vector2, Vector2)
    local v505, v506, v507 = pcall(function()
        return v4:GetGuiInset()
    end)

    if v505 and v506 and v507 then
        return v506, v507
    end

    return Vector2.zero, Vector2.zero
end

local function v508(v509: Vector2, v510: Vector2, v511: number, v512: boolean)
    local v513, v514 = Vector2.zero, v510

    if v512 then
        local v515, v516 = v504()
        v513 = v515
        v514 = v510 - v516
    end

    local v517 = {
        LeftEdge = v513.X + v511,
        Center = v513.X + (v514.X - v513.X - v509.X) / 2,
        RightEdge = v514.X - v509.X - v511,
    }
    local v518 = {
        TopEdge = v513.Y + v511,
        Center = v513.Y + (v514.Y - v513.Y - v509.Y) / 2,
        BottomEdge = v514.Y - v509.Y - v511,
    }

    return v517, v518
end

local function v519(v520: number, v521: { [string]: number }, v522: number): (number?, string?)
    local v523, v524, v525 = nil, nil, v522

    for v526, v527 in v521 do
        local v528 = math.abs(v520 - v527)
        if v528 <= v525 then
            v525 = v528
            v523 = v526
            v524 = v527
        end
    end

    return v524, v523
end

local function v529(v530: string, v531: number, v532: number): number
    if v530 == "RightEdge" or v530 == "BottomEdge" then
        return v531 + v532
    elseif v530 == "Center" then
        return v531 + v532 / 2
    end

    return v531 -- LeftEdge / TopEdge
end

function v49:MakeDraggable(
    v533: GuiObject,
    v534: GuiObject,
    v535: boolean?,
    v536: boolean?,
    v537: { Enabled: boolean, Distance: number?, Margin: number?, AvoidCoreGui: boolean? }?
)
    local v538
    local v539
    local v540 = false
    local v541
    local v542
    local v543

    local v544, v545

    local function v546()
        if not v544 then
            v544 = v342("Frame", {
                BackgroundColor3 = "AccentColor",
                BackgroundTransparency = 0.25,
                BorderSizePixel = 0,
                AnchorPoint = Vector2.new(0.5, 0),
                Size = UDim2.new(0, 2, 1, 0),
                Visible = false,
                ZIndex = 10000,
                Parent = v398,
            })
        end

        if not v545 then
            v545 = v342("Frame", {
                BackgroundColor3 = "AccentColor",
                BackgroundTransparency = 0.25,
                BorderSizePixel = 0,
                AnchorPoint = Vector2.new(0, 0.5),
                Size = UDim2.new(1, 0, 0, 2),
                Visible = false,
                ZIndex = 10000,
                Parent = v398,
            })
        end

        return v544, v545
    end

    local function v547()
        if v544 then
            v544.Visible = false
        end
        if v545 then
            v545.Visible = false
        end
    end

    v542 = v534.InputBegan:Connect(function(v548: InputObject)
        if not v75(v548) or v536 and v49.CantDragForced then
            return
        end

        v538 = v548.Position
        v539 = v533.Position
        v540 = true

        v541 = v548.Changed:Connect(function()
            if v548.UserInputState ~= Enum.UserInputState.End then
                return
            end

            v540 = false
            v547()

            if v541 and v541.Connected then
                v541:Disconnect()
                v541 = nil
            end
        end)
    end)

    v543 = v8.InputChanged:Connect(function(v549: InputObject)
        if
            (not v535 and not v49.Toggled)
            or (v536 and v49.CantDragForced)
            or not (v398 and v398.Parent)
        then
            v540 = false
            v547()

            if v541 and v541.Connected then
                v541:Disconnect()
                v541 = nil
            end

            return
        end

        if v540 and v78(v549) then
            local v550 = v549.Position - v538
            local v551 = v539.X.Offset + v550.X
            local v552 = v539.Y.Offset + v550.Y

            if v537 and v537.Enabled then
                local v553 = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(1920, 1080)
                local v554 = v537.Distance or 28
                local v555 = v537.Margin or 8

                local v556 = v539.X.Scale * v553.X + v551
                local v557 = v539.Y.Scale * v553.Y + v552

                local v558 = v533.AbsoluteSize
                local v559, v560 = v508(v558, v553, v555, v537.AvoidCoreGui ~= false)
                local v561, v562 = v519(v556, v559, v554)
                local v563, v564 = v519(v557, v560, v554)

                if v561 then
                    v551 = v561 - v539.X.Scale * v553.X
                end
                if v563 then
                    v552 = v563 - v539.Y.Scale * v553.Y
                end

                local v565, v566 = v546()
                v565.Visible = v561 ~= nil
                if v561 then
                    v565.Position = UDim2.fromOffset(v529(v562, v561, v558.X), 0)
                end

                v566.Visible = v563 ~= nil
                if v563 then
                    v566.Position = UDim2.fromOffset(0, v529(v564, v563, v558.Y))
                end
            end

            v533.Position = UDim2.new(v539.X.Scale, v551, v539.Y.Scale, v552)
        end
    end)

    v49:GiveSignal(v543)
    v49:GiveSignal(v542)

    v533.Destroying:Once(function()
        if v543 and v543.Connected then
            v543:Disconnect()
        end

        if v542 and v542.Connected then
            v542:Disconnect()
        end

        if v541 and v541.Connected then
            v541:Disconnect()
        end

        if v544 then
            v544:Destroy()
        end
        if v545 then
            v545:Destroy()
        end

        local v567 = table.find(v49.Signals, v543)
        if v567 then
            table.remove(v49.Signals, v567)
        end

        local v568 = table.find(v49.Signals, v542)
        if v568 then
            table.remove(v49.Signals, v568)
        end
    end)
end

function v49:MakeResizable(v569: GuiObject, v570: GuiObject, v571: () -> ()?)
    local v572
    local v573
    local v574 = false
    local v575
    local v576
    local v577

    v576 = v570.InputBegan:Connect(function(v578: InputObject)
        if not v75(v578) then
            return
        end

        v572 = v578.Position
        v573 = v569.Size
        v574 = true

        v575 = v578.Changed:Connect(function()
            if v578.UserInputState ~= Enum.UserInputState.End then
                return
            end

            v574 = false
            if v575 and v575.Connected then
                v575:Disconnect()
                v575 = nil
            end
        end)
    end)

    v577 = v8.InputChanged:Connect(function(v579: InputObject)
        if not v569.Visible or not (v398 and v398.Parent) then
            v574 = false
            if v575 and v575.Connected then
                v575:Disconnect()
                v575 = nil
            end

            return
        end

        if v574 and v78(v579) then
            local v580 = v579.Position - v572
            v569.Size = UDim2.new(
                v573.X.Scale,
                math.clamp(v573.X.Offset + v580.X, v49.MinSize.X, math.huge),
                v573.Y.Scale,
                math.clamp(v573.Y.Offset + v580.Y, v49.MinSize.Y, math.huge)
            )
            if v571 then
                v49:SafeCallback(v571)
            end
        end
    end)

    v49:GiveSignal(v577)
    v49:GiveSignal(v576)

    v569.Destroying:Once(function()
        if v577 and v577.Connected then
            v577:Disconnect()
        end

        if v576 and v576.Connected then
            v576:Disconnect()
        end

        if v575 and v575.Connected then
            v575:Disconnect()
        end

        local v581 = table.find(v49.Signals, v577)
        if v581 then
            table.remove(v49.Signals, v581)
        end

        local v582 = table.find(v49.Signals, v576)
        if v582 then
            table.remove(v49.Signals, v582)
        end
    end)
end

function v49:MakeCover(v583: GuiObject, v584: string)
    local v585 = v54[v584] or { 0, 0 }
    local v586 = v55[v584] or { 1, 0.5 }

    local v587 = v342("Frame", {
        AnchorPoint = Vector2.new(v585[1], v585[2]),
        BackgroundColor3 = v583.BackgroundColor3,
        Position = UDim2.fromScale(v585[1], v585[2]),
        Size = UDim2.fromScale(v586[1], v586[2]),
        Parent = v583,
    })

    return v587
end

function v49:MakeLine(v588: GuiObject, v589)
    local v590 = v342("Frame", {
        AnchorPoint = v589.AnchorPoint or Vector2.zero,
        BackgroundColor3 = "OutlineColor",
        LayoutOrder = v589.LayoutOrder or 0,
        Position = v589.Position,
        Size = v589.Size,
        ZIndex = v589.ZIndex or v588.ZIndex,
        Parent = v588,
    })

    return v590
end

function v49:AddOutline(v591: GuiObject)
    local v592 = v342("UIStroke", {
        Color = "OutlineColor",
        Thickness = 1,
        ZIndex = 2,
        Parent = v591,
    })
    local v593 = v342("UIStroke", {
        Color = "DarkColor",
        Thickness = 1.5,
        ZIndex = 1,
        Parent = v591,
    })
    return v592, v593
end

function v49:AddBlank(v594: GuiObject, v595: UDim2)
    return v342("Frame", {
        BackgroundTransparency = 1,
        Size = v595 or UDim2.fromScale(0, 0),
        Parent = v594,
    })
end

--// Animations \\--
local v596 = setmetatable({}, { __mode = "k" })

function v49:PlayTabAnimation(v597, v598: boolean, v599: (() -> ())?, v600: any?)
    if type(v597) ~= "table" or not v597.Container then
        if v599 then
            v599()
        end

        return
    end

    local v601 = v597.Container :: Frame
    local v602 = v596[v601]
    if v602 then
        v98(v602, true)
        v596[v601] = nil
    end

    local v603 = v601.ZIndex
    if not (v49.Animations and v49.Animations.TabSwitch) then
        v601.Visible = v598
        v601.Position = UDim2.fromScale(0, 0)
        v601.ZIndex = v603

        if v599 then
            v599()
        end

        return
    end

    if v598 then
        local v604 = v49.TabTransitionInfo or TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
        local v605 = v49.TabSwipeOffset or 26
        local v606 = string.lower(v49.TabSwipeFrom or "bottom")
        local v607
        local v608 = {
            Left = UDim2.fromOffset(-v605, 0),
            Right = UDim2.fromOffset(v605, 0),
            Top = UDim2.fromOffset(0, -v605),
            Bottom = UDim2.fromOffset(0, v605),
        }

        v600 = v600 or v49.PreviousTab
        if v606 == "auto" and v600 then
            local v609 = v597.Button.LayoutOrder
            local v610 = v600.Button.LayoutOrder
            if v609 and v610 and v597.IsSubTab then
                v607 = v609 > v610 and v608.Right or v608.Left
            elseif v609 and v610 then -- this may be unnecessary but oh well
                v607 = v609 > v610 and v608.Top or v608.Bottom -- bigger order means its under the current button
            else
                v607 = v608.Bottom
            end
        elseif v606 == "left" then
            v607 = v608.Left
        elseif v606 == "top" then
            v607 = v608.Top
        elseif v606 == "right" then
            v607 = v608.Right
        else -- bottom (Default)
            v607 = v608.Bottom
        end

        v601.ZIndex = v603 + 1
        v601.Position = v607
        v601.Visible = true

        local v611 = v11:Create(v601, v604, {
            Position = UDim2.fromScale(0, 0)
        })

        v596[v601] = v611
        v611:Play()

        local v612; v612 = v611.Completed:Connect(function(v613)
            if v612 then
                v612:Disconnect()
            end

            if v596[v601] == v611 then
                v596[v601] = nil
            end

            if v613 == Enum.PlaybackState.Cancelled then
                return
            end

            v601.ZIndex = v603
            if v599 then
                v599()
            end
        end)
    else
        v601.Visible = false
        v601.Position = UDim2.fromScale(0, 0)
        v601.ZIndex = v603

        if v599 then
            v599()
        end
    end
end

--// Pop Out \\--
function v49:MakeBoxPopOut(v614: any, v615: {
    Enabled: boolean?,
    Header: GuiObject?,
    Children: (() -> { GuiObject })?,
    Before: (() -> ())?,
    After: (() -> ())?,
    MaxPopOutHeight: number?,
    PopOutWidth: number?,
})
    v614.PoppedOut = false
    v614.PopOutEnabled = v615.Enabled ~= false
    v614.PopOutFloat = nil
    v614.PopOutPlaceholder = nil
    v614.PopOutMaxHeight = if typeof(v615.MaxPopOutHeight) == "number" then v615.MaxPopOutHeight else nil
    v614.PopOutWidth = if typeof(v615.PopOutWidth) == "number" then v615.PopOutWidth else nil

    if not v614.PopOutEnabled then
        function v614:SetPoppedOut(v616: boolean, v617: UDim2) end
        function v614:TogglePoppedOut() end
        function v614:RefreshPopOutPlaceholder() end
        function v614:SetMaxPopOutHeight(v618: number?) end
        function v614:SetPopOutWidth(v619: number?) end
        return
    end

    local v620 = v614.BoxHolder
    local v621 = v614.Holder
    local v622 = v615.Header

    local v623
    local v624
    local v625
    local v626

    local v627: { GuiObject } = {}
    local v628: { [GuiObject]: Instance? } = {}
    local v629: { [GuiObject]: number } = {}

    local v630: "Idle" | "Holding" | "Dragging" = "Idle"
    local v631: InputObject?
    local v632: Vector2?

    local v633: UDim2?
    local v634: RBXScriptConnection?
    local v635 = false

    --// UI Handler
    local function v636(): number
        if typeof(v614.PopOutWidth) == "number" then
            return math.max(50, math.floor(v614.PopOutWidth + 0.5))
        end

        if typeof(v614.PopOutDockedWidth) == "number" then
            return math.max(50, math.floor(v614.PopOutDockedWidth + 0.5))
        end

        local v637 = v621.AbsoluteSize.X / v49.DPIScale
        if v637 < 50 then
            v637 = 200
        end

        return math.max(50, math.floor(v637 + 0.5))
    end

    local function v638()
        if not (v614.PoppedOut and v625) then
            return
        end

        v625.Size = UDim2.fromOffset(v636(), v625.Size.Y.Offset)
        if v614.Resize then
            v614:Resize()
        end
    end

    local function v639()
        if not v625 or not v401 then
            return
        end

        local v640 = v625.ZIndex
        for v641, v642 in v401:GetChildren() do
            if v642:IsA("GuiObject") and v642 ~= v625 then
                v640 = math.max(v640, v642.ZIndex)
            end
        end

        v625.ZIndex = v640 + 1
        if v625.Parent == v401 then
            v625.Parent = v402
        end
        v625.Parent = v401
    end

    local function v643()
        local v644 = v342("Frame", {
            AutomaticSize = Enum.AutomaticSize.Y,
            BackgroundColor3 = "BackgroundColor",
            BackgroundTransparency = 0.12,
            ClipsDescendants = true,
            Size = UDim2.new(1, 0, 0, 0),
            Parent = v620,
        })
        table.insert(
            v49.Corners,
            v342("UICorner", {
                CornerRadius = UDim.new(0, v49.CornerRadius),
                Parent = v644,
            })
        )
        v49:AddOutline(v644)

        v624 = v622:Clone()
        v624.Parent = v644
        v182(v622, v624)
        v192(v624)

        if v415 then
            local v645 = v49:CreateIcon(v415, {
                AnchorPoint = Vector2.new(1, 0.5),
                ImageColor3 = "WhiteColor",
                Position = UDim2.new(1, -8, 0.5, 0),
                Size = UDim2.fromOffset(22, 22),
                ZIndex = v624.ZIndex + 1,
                Parent = v644,
            }, true)
            v645.MouseButton1Click:Connect(function()
                v614:SetPoppedOut(false)
            end)
        end

        return v644
    end

    function v614:RefreshPopOutPlaceholder()
        if not v614.PoppedOut or not v623 or not v622 then
            return
        end

        if v624 then
            v624:Destroy()
            v624 = nil
        end

        v624 = v622:Clone()
        v624.Parent = v623
        v182(v622, v624)
        v192(v624)
    end

    function v614:SetPoppedOut(v646: boolean, v647: UDim2?)
        if not v614.PopOutEnabled or v614.Destroyed then
            return
        end

        v646 = v646 == true
        if v614.PoppedOut == v646 then
            if v646 and v647 and v625 then
                v625.Position = v647
            end
            return
        end

        if v646 then
            if v615.Before then
                v615.Before()
            end

            local v648 = if v615.Children then v615.Children() else { v621 }
            v627 = {}

            table.clear(v628)
            table.clear(v629)

            for v649, v650 in v648 do
                if not v650 or not v650.Parent then
                    continue
                end

                table.insert(v627, v650)
                v628[v650] = v650.Parent
                v629[v650] = v650.LayoutOrder
            end

            if #v627 == 0 then
                return
            end

            local v651 = v621.AbsoluteSize.X / v49.DPIScale
            if v651 < 50 then
                v651 = 200
            end
            v614.PopOutDockedWidth = math.max(50, math.floor(v651 + 0.5))

            local v652 = v636()

            local v653 = v621.AbsolutePosition
            v623 = v643()
            v614.PopOutPlaceholder = v623

            v625 = v342("Frame", {
                Active = true,
                AutomaticSize = Enum.AutomaticSize.Y,
                BackgroundTransparency = 1,
                Position = v647 or UDim2.fromOffset(
                    v653.X / v49.DPIScale,
                    v653.Y / v49.DPIScale
                ),
                Size = UDim2.fromOffset(v652, 0),
                ZIndex = 1,
                Parent = v401,
            })
            v626 = v342("UIScale", {
                Parent = v625,
            })
            table.insert(v49.Scales, v626)
            v626.Scale = v49.DPIScale - (tonumber(v49.ScalesOffset[v626]) or 0)

            v342("UIListLayout", {
                Padding = UDim.new(0, 6),
                Parent = v625,
            })

            for v654, v655 in v627 do
                v655.Parent = v625
            end

            if not table.find(v49.DraggableElements, v625) then
                table.insert(v49.DraggableElements, v625)
            end

            v614.PopOutFloat = v625
            v614.PoppedOut = true
            SyncPopOutVisibility(v614)
            v639()

            v625:GetPropertyChangedSignal("AbsolutePosition"):Connect(function()
                v614:Resize()
            end)

            if v615.After then
                v615.After()
            end

            return
        end

        if v625 then
            local v656 = table.find(v49.DraggableElements, v625)
            if v656 then
                table.remove(v49.DraggableElements, v656)
            end
        end

        if v626 then
            local v657 = table.find(v49.Scales, v626)
            if v657 then
                table.remove(v49.Scales, v657)
            end

            v626 = nil
        end

        for v658, v659 in v627 do
            if not v659 or not v659.Parent then
                continue
            end

            v659.Parent = v628[v659] or v620
            v659.LayoutOrder = v629[v659] or 0
        end

        if v623 then
            v623:Destroy()
            v623 = nil
        end
        
        v624 = nil

        if v625 then
            v625:Destroy()
            v625 = nil
        end

        v614.PopOutFloat = nil
        v614.PopOutPlaceholder = nil
        v614.PopOutDockedWidth = nil
        v614.PoppedOut = false

        table.clear(v627)
        table.clear(v628)
        table.clear(v629)

        if v615.After then
            v615.After()
        end
    end

    function v614:TogglePoppedOut()
        v614:SetPoppedOut(not v614.PoppedOut)
    end

    function v614:SetMaxPopOutHeight(v660: number?)
        if v660 ~= nil then
            assert(typeof(v660) == "number", "Height must be a number or nil")
            assert(v660 >= 0, "Height must be higher than 0")
        end

        v614.PopOutMaxHeight = v660
        if v614.PoppedOut and v614.Resize then
            v614:Resize()
        end
    end

    function v614:SetPopOutWidth(v661: number?)
        if v661 ~= nil then
            assert(typeof(v661) == "number", "Width must be a number or nil")
            assert(v661 >= 0, "Width must be higher than 0")
        end

        v614.PopOutWidth = v661
        v638()
    end

    --// Drag Handler
    local function v662()
        if v630 == "Idle" then
            return
        end

        local v663 = v630 == "Dragging"
        local v664 = v635
        v630 = "Idle"
        v631 = nil
        v632 = nil
        v633 = nil
        v635 = false

        if v634 and v634.Connected then
            v634:Disconnect()
            v634 = nil
        end

        if not v663 or not v614.PoppedOut or not v625 then
            return
        end

        local v665 = v625.AbsolutePosition + (v625.AbsoluteSize * 0.5)
        local v666 = false
        if v49.Toggled and v623 and v623.Parent then
            local v667 = v623.AbsolutePosition + (v623.AbsoluteSize * 0.5)
            v666 = (v665 - v667).Magnitude <= v49.PopOutSnapDistance
        end

        if v666 or (v664 and not v200(v665)) then
            v614:SetPoppedOut(false)
        end
    end

    local function v668(v669: InputObject)
        if v630 ~= "Idle" or v614.Destroyed or not (v398 and v398.Parent) then
            return
        end

        local v670 = Vector2.new(v669.Position.X, v669.Position.Y)
        local v671 = v203(v670)
        if v614.PoppedOut then
            if not v625 or v671 ~= v625 then
                return
            end
        elseif v671 ~= nil and not v622:IsDescendantOf(v671) then
            return
        end

        v630 = "Holding"
        v631 = v669
        v632 = Vector2.new(v669.Position.X, v669.Position.Y)
        v633 = nil
        v635 = false

        if v614.PoppedOut and v625 then
            v639()
        end

        v634 = v669.Changed:Connect(function()
            if v669.UserInputState == Enum.UserInputState.End then
                v662()
            end
        end)

        task.delay(v49.PopOutHoldTime, function()
            if (v630 :: any) ~= "Holding" or v631 ~= v669 then
                return
            end

            v630 = "Dragging"
            if v614.PoppedOut and v625 then
                v639()
                v633 = v625.Position
            end
        end)
    end

    local function v672(v673: InputObject)
        if v630 ~= "Dragging" or not v632 then
            return
        end
        if not (v398 and v398.Parent) then
            v662()
            return
        end

        local v674 = Vector2.new(v673.Position.X, v673.Position.Y)
        local v675 = v674 - v632

        if not v614.PoppedOut then
            if v675.Magnitude < v49.PopOutDragThreshold then
                return
            end

            v614:SetPoppedOut(true)
            if not v625 then
                return
            end

            v639()
            v633 = v625.Position
            v635 = true
        elseif v675.Magnitude >= v49.PopOutDragThreshold then
            v635 = true
        end

        if v625 and v633 then
            v625.Position = UDim2.new(
                v633.X.Scale,
                v633.X.Offset + v675.X,
                v633.Y.Scale,
                v633.Y.Offset + v675.Y
            )
        end
    end

    local function v676(v677: GuiObject)
        v49:GiveSignal(v677.InputBegan:Connect(function(v678: InputObject)
            if v75(v678) then
                v668(v678)
            end
        end))
    end

    v676(v622)
    for v679, v680 in v622:QueryDescendants("GuiObject:not(ImageButton)") do
        v676(v680)
    end

    v49:GiveSignal(v622.DescendantAdded:Connect(function(v681)
        if v681:IsA("GuiObject") and not v681:IsA("ImageButton") then
            v676(v681)
        end
    end))

    v49:GiveSignal(v8.InputChanged:Connect(function(v682: InputObject)
        if v78(v682) then
            v672(v682)
        end
    end))
end

--// Deprecated \\--
function v49:MakeOutline(v683: GuiObject, v684: number?, v685: number?)
    warn("Obsidian:MakeOutline is deprecated, please use Obsidian:AddOutline instead.")
    local v686 = v342("Frame", {
        BackgroundColor3 = "DarkColor",
        Position = UDim2.fromOffset(-2, -2),
        Size = UDim2.new(1, 4, 1, 4),
        ZIndex = v685,
        Parent = v683,
    })

    local v687 = v342("Frame", {
        BackgroundColor3 = "OutlineColor",
        Position = UDim2.fromOffset(1, 1),
        Size = UDim2.new(1, -2, 1, -2),
        ZIndex = v685,
        Parent = v686,
    })

    if v684 and v684 > 0 then
        v342("UICorner", {
            CornerRadius = UDim.new(0, v684 + 1),
            Parent = v686,
        })
        v342("UICorner", {
            CornerRadius = UDim.new(0, v684),
            Parent = v687,
        })
    end

    return v686, v687
end

function v49:AddDraggableLabel(...)
    local v688 = select(1, ...)
    local v689
    local v690
    local v691 = "left"

    if typeof(v688) == "table" then
        v689 = v688.Text
        v690 = v688.Icon
        v691 = v688.IconPosition or "left"
    elseif typeof(v688) == "string" then
        v689 = v688
        v690 = select(2, ...)
        v691 = select(3, ...) or "left"
    end

    if typeof(v691) ~= "string" then
        v691 = "left"
    end

    v691 = string.lower(v691)
    assert(v691 == "left" or v691 == "right", "Icon Position needs to be either 'left' or 'right'.")

    local v692 = {
        Connections = {},
        Destroyed = false
    }

    local v693
    local v694 = v342("TextLabel", {
        AutomaticSize = Enum.AutomaticSize.XY,
        BackgroundColor3 = "BackgroundColor",
        Size = UDim2.fromOffset(0, 0),
        Position = UDim2.fromOffset(6, 6),
        Text = v689,
        TextSize = 15,
        ZIndex = 1,
        Parent = v401,
    })

    table.insert(
        v49.Corners,
        v342("UICorner", {
            CornerRadius = UDim.new(0, v49.CornerRadius),
            Parent = v694,
        })
    )

    local v695 = v342("UIPadding", {
        PaddingBottom = UDim.new(0, 6),
        PaddingLeft = UDim.new(0, 12),
        PaddingRight = UDim.new(0, 12),
        PaddingTop = UDim.new(0, 6),
        Parent = v694,
    })
    table.insert(
        v49.Scales,
        v342("UIScale", {
            Parent = v694,
        })
    )

    v49:AddOutline(v694)
    v49:MakeDraggable(v694, v694, true)

    function v692:SetText(v696: string)
        v694.Text = v696
    end

    function v692:SetIcon(v697: string)
        v690 = v697

        local v698 = v690 and v101(tostring(v690)) ~= ""
        if v698 then
            local v699 = v49:GetCustomIcon(v690)
            assert(v699, "Icon must be a valid Roblox asset or a valid URL or a valid lucide icon.")

            v693 = if v693 then v49:ApplyIcon(v693, v699) else v49:CreateIcon(v699, {
                ImageColor3 = "FontColor",
                Size = UDim2.fromOffset(16, 16),
                ZIndex = 2,
                Parent = v694,
            })
        end

        if v693 then v693.Visible = v698 end
        v692:SetIconPosition(v691)
    end

    function v692:SetIconPosition(v700: string)
        v691 = string.lower(v700)
        assert(v691 == "left" or v691 == "right", "Icon Position needs to be either 'left' or 'right'.")

        local v701 = v690 and v101(tostring(v690)) ~= ""
        v695.PaddingLeft = UDim.new(0, (v701 and v691 == "left") and 34 or 12)
        v695.PaddingRight = UDim.new(0, (v701 and v691 == "right") and 34 or 12)

        if v693 then
            if v691 == "left" then
                v693.AnchorPoint = Vector2.new(0, 0.5)
                v693.Position = UDim2.new(0, -22, 0.5, 0)
            else
                v693.AnchorPoint = Vector2.new(1, 0.5)
                v693.Position = UDim2.new(1, 22, 0.5, 0)
            end
        end
    end

    function v692:SetVisible(v702: boolean)
        v694.Visible = v702
    end

    v692:SetIcon(v690)
    v692.Label = v694

    if not table.find(v49.DraggableElements, v694) then
        table.insert(v49.DraggableElements, v694)
    end

    PositionDraggable(v694, v694.Position)

    function v692:Destroy()
        v692.Destroyed = true

        if v692.Connections then
            for v703, v704 in v692.Connections do
                v704:Disconnect()
            end
        end

        local v705 = table.find(v49.DraggableElements, v694)
        if v705 then
            table.remove(v49.DraggableElements, v705)
        end

        if v694 then
            v694:Destroy()
        end
    end

    return v692
end

function v49:AddDraggableButton(...)
    local v706 = select(1, ...)

    local v707
    local v708
    local v709
    local v710

    if typeof(v706) == "table" then
        v707 = v706.Text
        v708 = v706.Callback or v706.Func
        v709 = v706.ExcludeScaling
        v710 = v706.ExcludeDragging
    elseif typeof(v706) == "string" then
        v707 = v706
        v708 = select(2, ...)
        v709 = select(3, ...)
        v710 = select(4, ...)
    end

    local v711 = {
        Connections = {},
        Destroyed = false
    }

    local v712 = v342("TextButton", {
        BackgroundColor3 = "BackgroundColor",
        Position = UDim2.fromOffset(6, 6),
        TextSize = 16,
        ZIndex = 1,
        Parent = v401,
    })
    table.insert(
        v49.Corners,
        v342("UICorner", {
            CornerRadius = UDim.new(0, v49.CornerRadius),
            Parent = v712,
        })
    )
    if not v709 then
        table.insert(
            v49.Scales,
            v342("UIScale", {
                Parent = v712,
            })
        )
    end
    v49:AddOutline(v712)

    local v713
    v712.InputBegan:Connect(function(v714: InputObject)
        if IsMouseInput(Input) then
            PressPosition = Button.AbsolutePosition
        end
    end)
    Button.Activated:Connect(function()
        if PressPosition and (Button.AbsolutePosition - PressPosition).Magnitude > 10 then
            return
        end

        Library:SafeCallback(Func, DraggableButton)
    end)

    function v711:SetText(v715: string)
        local v716, v717 = v49:GetTextBounds(v715, v49.Scheme.Font, 16)

        v712.Text = v715
        v712.Size = UDim2.fromOffset(v716 * 2, v717 * 2)
    end

    if not v710 then
        v49:MakeDraggable(v712, v712, true)
    end
    v711:SetText(v707)
    v711.Button = v712

    if not table.find(v49.DraggableElements, v712) then
        table.insert(v49.DraggableElements, v712)
    end

    PositionDraggable(v712, v712.Position)

    function v711:Destroy()
        v711.Destroyed = true

        if v711.Connections then
            for v718, v719 in v711.Connections do
                v719:Disconnect()
            end
        end

        local v720 = table.find(v49.DraggableElements, v712)
        if v720 then
            table.remove(v49.DraggableElements, v720)
        end

        if v712 then
            v712:Destroy()
        end
    end

    return v711
end

function v49:AddDraggableMenu(v721: string)
    local v722 = v342("Frame", {
        AutomaticSize = Enum.AutomaticSize.XY,
        BackgroundColor3 = "BackgroundColor",
        Position = UDim2.fromOffset(6, 6),
        Size = UDim2.fromOffset(0, 0),
        ZIndex = 1,
        Parent = v401,
    })
    table.insert(
        v49.Corners,
        v342("UICorner", {
            CornerRadius = UDim.new(0, v49.CornerRadius),
            Parent = v722,
        })
    )
    table.insert(
        v49.Scales,
        v342("UIScale", {
            Parent = v722,
        })
    )
    v49:AddOutline(v722)

    local v723 = v49:MakeLine(v722, {
        Position = UDim2.fromOffset(0, 34),
        Size = UDim2.new(1, 0, 0, 1),
    })

    local v724 = v342("TextLabel", {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 34),
        Text = v721,
        TextSize = 15,
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = v722,
    })
    local v725 = v342("UIPadding", {
        PaddingLeft = UDim.new(0, 12),
        PaddingRight = UDim.new(0, 12),
        Parent = v724,
    })

    local v726 = v342("Frame", {
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(0, 35),
        Size = UDim2.new(1, 0, 1, -35),
        Parent = v722,
    })
    v342("UIListLayout", {
        Padding = UDim.new(0, 7),
        Parent = v726,
    })
    v342("UIPadding", {
        PaddingBottom = UDim.new(0, 7),
        PaddingLeft = UDim.new(0, 7),
        PaddingRight = UDim.new(0, 7),
        PaddingTop = UDim.new(0, 7),
        Parent = v726,
    })

    v49:MakeDraggable(v722, v724, true)

    if not table.find(v49.DraggableElements, v722) then
        table.insert(v49.DraggableElements, v722)
    end

    PositionDraggable(v722, v722.Position)

    return v722, v726, v724, v723, v725
end

function v49:AddDraggableImageButton(...)
    local v727 = select(1, ...)

    local v728
    local v729
    local v730
    local v731
    local v732

    if typeof(v727) == "table" then
        v728 = v727.Icon
        v729 = v727.IconSize or 24
        v730 = v727.Callback or v727.Func
        v731 = v727.ExcludeScaling
        v732 = v727.ExcludeDragging
    elseif typeof(v727) == "string" or typeof(v727) == "number" then
        v728 = v727
        v729 = select(2, ...)
        v730 = select(3, ...)
        v731 = select(4, ...)
        v732 = select(5, ...)
    end

    local v733 = {}

    local v734 = v342("TextButton", {
        BackgroundColor3 = "BackgroundColor",
        Position = UDim2.fromOffset(6, 6),
        Size = UDim2.fromOffset(v729 + 12, v729 + 12),
        Text = "",
        ZIndex = 1,
        Parent = v401,
    })

    local v735 = v49:CreateIcon(nil, {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(v729, v729),
        ImageColor3 = "FontColor",
        ZIndex = 2,
        Parent = v734,
    })

    table.insert(
        v49.Corners,
        v342("UICorner", {
            CornerRadius = UDim.new(0, v49.CornerRadius),
            Parent = v734,
        })
    )
    if not v731 then
        table.insert(
            v49.Scales,
            v342("UIScale", {
                Parent = v734,
            })
        )
    end
    v49:AddOutline(v734)

    local v736
    v734.InputBegan:Connect(function(v737: InputObject)
        if IsMouseInput(Input) then
            PressPosition = Button.AbsolutePosition
        end
    end)
    Button.Activated:Connect(function()
        if PressPosition and (Button.AbsolutePosition - PressPosition).Magnitude > 10 then
            return
        end

        Library:SafeCallback(Func, DraggableImageButton)
    end)

    function v733:SetIcon(v738: string)
        v728 = v738 or v728

        local v739 = v49:GetCustomIcon(v728)
        assert(v739, "Icon must be a valid Roblox asset or a valid URL or a valid lucide icon.")

        v735 = v49:ApplyIcon(v735, v739)
    end

    function v733:SetIconSize(v740: number)
        v729 = v740
        v735.Size = UDim2.fromOffset(v729, v729)
        v734.Size = UDim2.fromOffset(v729 + 12, v729 + 12)
    end

    if not v732 then
        v49:MakeDraggable(v734, v734, true)
    end
    v733:SetIcon(v728)
    v733.Button = v734

    if not table.find(v49.DraggableElements, v734) then
        table.insert(v49.DraggableElements, v734)
    end

    PositionDraggable(v734, v734.Position)

    return v733
end

--// Watermark - Deprecated \\--
do
    local v741 = v49:AddDraggableLabel("")
    v741:SetVisible(false)

    function v49:SetWatermark(v742: string)
        warn("Watermark is deprecated, please use Library:AddDraggableLabel instead.")
        v741:SetText(v742)
    end

    function v49:SetWatermarkVisibility(v743: boolean)
        warn("Watermark is deprecated, please use Library:AddDraggableLabel instead.")
        v741:SetVisible(v743)
    end
end

--// Context Menu \\--
local v744

local function v745(v746: any?, v747: ((Menu: any) -> boolean)?)
    local v748 = {}

    while v744 and v744 ~= v746 and not v748[v744] do
        local v749 = v744
        if v747 and not v747(v749) then
            break
        end

        v748[v749] = true
        v749:Close()
    end
end

function v49:AddContextMenu(
    v750: GuiObject,
    v751: UDim2 | () -> (),
    v752: { [number]: number } | () -> {},
    v753: number?,
    v754: (Active: boolean) -> ()?,
    v755: boolean?,
    v756: ("top" | "bottom" | "no_left" | "no_top_left")?, -- stupid way of doing this
    v757: ("Dropdown" | "KeyPicker" | "none")?
)
    local v758
    local v759 = v750:FindFirstAncestorOfClass("ScreenGui")
    local v760 = v402
    if v759 and v759 ~= v398 and v49.ActiveLoading and v759 == v49.ActiveLoading.ScreenGui then
        v760 = v759
    end

    if v753 then
        v758 = v342("ScrollingFrame", {
            AutomaticCanvasSize = Enum.AutomaticSize.None,
            AutomaticSize = v753 == 1 and Enum.AutomaticSize.Y or Enum.AutomaticSize.None,
            BackgroundColor3 = "BackgroundColor",
            BottomImage = "rbxasset://textures/ui/Scroll/scroll-middle.png",
            CanvasSize = UDim2.fromOffset(0, 0),
            ScrollBarImageColor3 = "OutlineColor",
            ScrollBarThickness = v753 == 2 and 2 or 0,
            Size = typeof(v751) == "function" and v751() or v751,
            TopImage = "rbxasset://textures/ui/Scroll/scroll-middle.png",
            Visible = false,
            ZIndex = 1,
            Parent = v760,
        })
    else
        v758 = v342("Frame", {
            BackgroundColor3 = "BackgroundColor",
            Size = typeof(v751) == "function" and v751() or v751,
            Visible = false,
            ZIndex = 1,
            Parent = v760,
        })
    end
    table.insert(
        v49.Scales,
        v342("UIScale", {
            Parent = v758,
        })
    )

    v342("UIStroke", {
        Color = "OutlineColor",
        Parent = v758,
    })

    local v761;
    if v755 ~= true then
        if v756 == "top" then
            v761 = v342("UICorner", {
                TopLeftRadius = UDim.new(0, v49.CornerRadius / 2),
                TopRightRadius = UDim.new(0, v49.CornerRadius / 2),
                BottomRightRadius = UDim.new(0, 0),
                BottomLeftRadius = UDim.new(0, 0),
                Parent = v758,
            }); table.insert(v49.SpecificCorners, v761)
        elseif v756 == "bottom" then
            v761 = v342("UICorner", {
                TopLeftRadius = UDim.new(0, 0),
                TopRightRadius = UDim.new(0, 0),
                BottomRightRadius = UDim.new(0, v49.CornerRadius / 2),
                BottomLeftRadius = UDim.new(0, v49.CornerRadius / 2),
                Parent = v758,
            }); table.insert(v49.SpecificCorners, v761)
        elseif v756 == "no_left" then
            v761 = v342("UICorner", {
                TopLeftRadius = UDim.new(0, 0),
                TopRightRadius = UDim.new(0, v49.CornerRadius / 2),
                BottomRightRadius = UDim.new(0, v49.CornerRadius / 2),
                BottomLeftRadius = UDim.new(0, 0),
                Parent = v758,
            }); table.insert(v49.SpecificCorners, v761)
        elseif v756 == "no_top_left" then
            v761 = v342("UICorner", {
                TopLeftRadius = UDim.new(0, 0),
                TopRightRadius = UDim.new(0, v49.CornerRadius / 2),
                BottomRightRadius = UDim.new(0, v49.CornerRadius / 2),
                BottomLeftRadius = UDim.new(0, v49.CornerRadius / 2),
                Parent = v758,
            }); table.insert(v49.SpecificCorners, v761)
        else
            v761 = v342("UICorner", {
                CornerRadius = UDim.new(0, v49.CornerRadius / 2),
                Parent = v758,
            }); table.insert(v49.Corners, v761)
        end
    end

    local v762 = {
        Connections = {},
        Destroyed = false,

        Active = false,
        ActiveCallback = v754,

        Holder = v750,
        Menu = v758,
        Corner = v761,

        List = nil,
        Signal = nil,

        Size = v751,
        AutoSizeY = v753 == 1,

        OpenCloseTween = nil,
        Animated = function()
            if not v757 or v757 == "none" then
                return false
            end

            if not (v49.Animations and v49.Animations[v757] == true) then
                return false
            end

            return true, v49[string.format("%sTransitionInfo", v757)] or TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
        end
    }

    if v753 == 1 then
        v762.List = v342("UIListLayout", {
            Parent = v758,
        })
    end

    function v762:Open()
        if v744 == v762 then
            return
        end

        local v763 = nil
        local v764 = v744
        while v764 do
            if v750:IsDescendantOf(v764.Menu) then
                v763 = v764
                break
            end
            v764 = v764.ParentMenu
        end

        v745(v763)

        v762.ParentMenu = v763
        v744 = v762
        v762.Active = true
        v758.ZIndex = v763 and v763.Menu.ZIndex + 1 or 1

        local v765 = if v760 == v402 then v402 else v760
        v758.Parent = nil
        v758.Parent = v765

        if typeof(v752) == "function" then
            v758.Position = UDim2.fromOffset(
                math.floor(v750.AbsolutePosition.X + v752()[1]),
                math.floor(v750.AbsolutePosition.Y + v752()[2])
            )
        else
            v758.Position = UDim2.fromOffset(
                math.floor(v750.AbsolutePosition.X + v752[1]),
                math.floor(v750.AbsolutePosition.Y + v752[2])
            )
        end

        local v766 = typeof(v762.Size) == "function" and v762.Size() or v762.Size

        if typeof(v754) == "function" then
            v49:SafeCallback(v754, true)
        end

        if v762.OpenCloseTween then
            v98(v762.OpenCloseTween, true)
            v762.OpenCloseTween = nil
        end

        local v767, v768 = v762.Animated()
        if v767 == true then
            local v769 = v766
            if v762.AutoSizeY then
                local v770 = v758.AbsoluteSize.Y

                v758.AutomaticSize = Enum.AutomaticSize.None
                v769 = UDim2.new(v766.X.Scale, v766.X.Offset, 0, v770)
            end

            v758.Size = UDim2.new(v769.X.Scale, v769.X.Offset, 0, 0)
            v758.Visible = true

            local v771 = v11:Create(v758, v768, { Size = v769 })
            v762.OpenCloseTween = v771

            local v772; v772 = v49:GiveSignal(v771.Completed:Once(function()
                if v772 then
                    v772:Disconnect()
                end

                if v762.OpenCloseTween == v771 then
                    v98(v762.OpenCloseTween, true)
                    v762.OpenCloseTween = nil

                    if v762.AutoSizeY then
                        v758.AutomaticSize = Enum.AutomaticSize.Y
                    end
                end
            end))

            v771:Play()
        else
            v758.Size = v766
            v758.Visible = true
        end

        v762.Signal = v750:GetPropertyChangedSignal("AbsolutePosition"):Connect(function()
            if typeof(v752) == "function" then
                v758.Position = UDim2.fromOffset(
                    math.floor(v750.AbsolutePosition.X + v752()[1]),
                    math.floor(v750.AbsolutePosition.Y + v752()[2])
                )
            else
                v758.Position = UDim2.fromOffset(
                    math.floor(v750.AbsolutePosition.X + v752[1]),
                    math.floor(v750.AbsolutePosition.Y + v752[2])
                )
            end

            local v773 = v762.ParentMenu ~= nil or v49:IsInsideFrame(v49.WindowContainer, v750)
            if not v773 then
                for v774, v775 in v49.DraggableElements do
                    if not (v775 and v49:IsInsideFrame(v775, v750)) then
                        continue
                    end

                    v773 = true
                    break
                end
            end

            if not v773 and v762.Active then
                v762:Close()
            end
        end)
    end

    function v762:Close()
        if v744 ~= v762 then
            return
        end

        if v762.Signal then
            v762.Signal:Disconnect()
            v762.Signal = nil
        end

        v762.Active = false
        v744 = v762.ParentMenu
        v762.ParentMenu = nil

        if typeof(v754) == "function" then
            v49:SafeCallback(v754, false)
        end

        if v762.OpenCloseTween then
            v98(v762.OpenCloseTween, true)
            v762.OpenCloseTween = nil
        end

        local v776, v777 = v762.Animated()
        if v776 == true then
            if v762.AutoSizeY then
                v758.AutomaticSize = Enum.AutomaticSize.None
            end

            local v778 = v758.Size
            local v779 = UDim2.new(v778.X.Scale, v778.X.Offset, 0, 0)

            local v780 = v11:Create(v758, v777, { Size = v779 })
            v762.OpenCloseTween = v780

            local v781; v781 = v49:GiveSignal(v780.Completed:Once(function(v782)
                if v781 then
                    v781:Disconnect()
                end

                if v762.OpenCloseTween == v780 then
                    v98(v762.OpenCloseTween, true)
                    v762.OpenCloseTween = nil

                    v758.Visible = false
                    if v762.AutoSizeY then
                        v758.AutomaticSize = Enum.AutomaticSize.Y
                    end
                end
            end))

            v780:Play()
        else
            v758.Visible = false
        end
    end

    function v762:Toggle()
        if v762.Active then
            v762:Close()
        else
            v762:Open()
        end
    end

    function v762:SetSize(v783)
        v762.Size = v783
        v758.Size = typeof(v783) == "function" and v783() or v783
    end

    function v762:Destroy()
        v762.Destroyed = true

        if v762.Connections then
            for v784, v785 in v762.Connections do
                v785:Disconnect()
            end
        end

        if v762.Active then
            v745(v762)
            v762:Close()
        end

        if v762.OpenCloseTween then
            v98(v762.OpenCloseTween, true)
            v762.OpenCloseTween = nil
        end

        local v786 = table.find(v49.ContextMenus, v762)
        if v786 then
            table.remove(v49.ContextMenus, v786)
        end

        if v758 then
            v758:Destroy()
        end
    end

    table.insert(v49.ContextMenus, v762)
    return v762
end

v49:GiveSignal(v8.InputBegan:Connect(function(v787: InputObject)
    if v49.Unloaded then
        return
    end

    if v75(v787, true) then
        local v788 = v787.Position

        v745(nil, function(v789)
            return not (v49:MouseIsOverFrame(v789.Menu, v788) or v49:MouseIsOverFrame(v789.Holder, v788))
        end)
    end
end))

--// Tooltip \\--
local v790 = v342("TextLabel", {
    BackgroundColor3 = "BackgroundColor",
    TextSize = 14,
    TextWrapped = true,
    Visible = false,
    ZIndex = 30,
    Parent = v398,
})
v342("UIPadding", {
    PaddingBottom = UDim.new(0, 2),
    PaddingLeft = UDim.new(0, 4),
    PaddingRight = UDim.new(0, 4),
    PaddingTop = UDim.new(0, 2),
    Parent = v790,
})
table.insert(
    v49.Scales,
    v342("UIScale", {
        Parent = v790,
    })
)
v342("UIStroke", {
    Color = "OutlineColor",
    Parent = v790,
})
table.insert(
    v49.Corners,
    v342("UICorner", {
        CornerRadius = UDim.new(0, v49.CornerRadius / 2),
        Parent = v790,
    })
)

local v791 = 0
local v792 = ""
local v793 = 0

local function v794(v795: boolean?)
    if v49.Unloaded or not v790.Visible then
        return
    end

    local v796 = math.max(
        40,
        (workspace.CurrentCamera.ViewportSize.X - v790.AbsolutePosition.X - 8) / v49.DPIScale
    )

    if
        not v795
        and v790.Text == v792
        and math.abs(v796 - v793) < 1
        and v790.Size.X.Offset > 0
    then
        return
    end

    v791 += 1
    local v797 = v791
    local v798 = v790.Text

    local v799, v800 = v49:GetTextBounds(v798, v790.FontFace, v790.TextSize, v796)
    if v797 ~= v791 or v790.Text ~= v798 then
        return
    end

    v792 = v798
    v793 = v796
    v790.Size = UDim2.fromOffset(v799 + 8, v800 + 4)
end

v790:GetPropertyChangedSignal("AbsolutePosition"):Connect(function()
    v794(false)
end)

local v801
function v49:AddTooltip(v802: string, v803: string, v804: GuiObject)
    local v805 = {
        Disabled = false,
        Hovering = false,
        Signals = {},
    }

    local function v806()
        if
            v801 == v804
            or v49.ActiveDialog
            or (v744 and not v804:IsDescendantOf(v744.Menu) and v49:MouseIsOverFrame(v744.Menu, v17))
            or (v805.Disabled and typeof(v803) ~= "string")
            or (not v805.Disabled and typeof(v802) ~= "string")
        then
            return
        end
        v801 = v804

        local v807 = v804:FindFirstAncestorOfClass("ScreenGui")
        if v807 and v807 ~= v398 and v49.ActiveLoading and v807 == v49.ActiveLoading.ScreenGui then
            v790.Parent = v807
        else
            v790.Parent = v398
        end

        v790.Text = v805.Disabled and v803 or v802
        v790.Position = UDim2.fromOffset(
            v17.X + (v49.ShowCustomCursor and 8 or 14),
            v17.Y + (v49.ShowCustomCursor and 8 or 12)
        )
        v790.Visible = true
        v794(true)

        while
            (v49.Toggled or v49.ActiveLoading)
            and not v49.ActiveDialog
            and v49:MouseIsOverFrame(v804, v17)
            and not (v744 and not v804:IsDescendantOf(v744.Menu) and v49:MouseIsOverFrame(v744.Menu, v17))
        do
            v790.Position = UDim2.fromOffset(
                v17.X + (v49.ShowCustomCursor and 8 or 14),
                v17.Y + (v49.ShowCustomCursor and 8 or 12)
            )

            v6.RenderStepped:Wait()
        end

        v790.Visible = false
        v801 = nil
    end

    local function v808(v809: RBXScriptConnection | RBXScriptSignal)
        local v810 = typeof(v809)
        if v809 and (v810 == "RBXScriptConnection" or v810 == "RBXScriptSignal") then
            table.insert(v805.Signals, v809)
        end

        return v809
    end

    v808(v804.MouseEnter:Connect(v806))
    v808(v804.MouseMoved:Connect(v806))
    v808(v804.MouseLeave:Connect(function()
        if v801 ~= v804 then
            return
        end

        v790.Visible = false
        v801 = nil
    end))

    function v805:Destroy()
        for v811 = #v805.Signals, 1, -1 do
            local v812 = table.remove(v805.Signals, v811)
            if v812 and v812.Connected then
                v812:Disconnect()
            end
        end

        if v801 == v804 then
            if v790 then
                v790.Visible = false
            end

            v801 = nil
        end
    end

    table.insert(v22, v790)
    return v805
end

function v49:OnUnload(v813)
    table.insert(v49.UnloadSignals, v813)
end

local v814, v815 = {}, {}
do
    local v816 = {}

    function v816:AddKeyPicker(v817, v818)
        if self.Destroyed then return nil end

        v818 = v49:Validate(v818, v50.KeyPicker)

        local v819 = self
        local v820 = v819.TextLabel

        if v819.Type == "Button" or v819.Type == "SubButton" then
            assert(v818.Mode == "Press", "KeyPicker on Buttons can only be applied with the 'Press' mode.")

            v820 = v819.Base
        end

        local v821 = {
            Connections = {},

            Text = v818.Text,
            Value = v818.Default, -- Key
            Modifiers = v818.DefaultModifiers, -- Modifiers
            DisplayValue = v818.Default, -- Picker Text

            Blacklisted = v818.Blacklisted,
            BlacklistedModifiers = v818.BlacklistedModifiers,
            Whitelisted = v818.Whitelisted,
            WhitelistedModifiers = v818.WhitelistedModifiers,

            Toggled = false,
            Mode = v818.Mode,
            SyncToggleState = v818.SyncToggleState,

            NoUI = v818.NoUI == true,
            MenuVisible = v818.NoUI ~= true,

            Callback = v818.Callback,
            ChangedCallback = v818.ChangedCallback,
            Changed = v818.Changed,
            Clicked = v818.Clicked,

            Type = "KeyPicker",
            Idx = v817,
        }

        if v821.Mode == "Press" then
            assert(v819.Type == "Label" or v819.Type == "Button" or v819.Type == "SubButton", "KeyPicker with the mode 'Press' can be only applied on Labels and Buttons.")

            v821.SyncToggleState = false
            v818.Modes = { "Press" }
            v818.Mode = "Press"
        end

        if v821.SyncToggleState then
            v818.Modes = { "Toggle", "Hold" }

            if not table.find(v818.Modes, v818.Mode) then
                v818.Mode = "Toggle"
            end
        end

        local v822 = false
        local v823 = v819.Type == "Button" or v819.Type == "SubButton"

        -- Special Keys
        local v824 = {
            ["MB1"] = Enum.UserInputType.MouseButton1,
            ["MB2"] = Enum.UserInputType.MouseButton2,
            ["MB3"] = Enum.UserInputType.MouseButton3,
        }

        local v825 = {
            [Enum.UserInputType.MouseButton1] = "MB1",
            [Enum.UserInputType.MouseButton2] = "MB2",
            [Enum.UserInputType.MouseButton3] = "MB3",
        }

        -- Modifiers
        local v826 = {
            ["LAlt"] = Enum.KeyCode.LeftAlt,
            ["RAlt"] = Enum.KeyCode.RightAlt,

            ["LCtrl"] = Enum.KeyCode.LeftControl,
            ["RCtrl"] = Enum.KeyCode.RightControl,

            ["LShift"] = Enum.KeyCode.LeftShift,
            ["RShift"] = Enum.KeyCode.RightShift,

            ["Tab"] = Enum.KeyCode.Tab,
            ["CapsLock"] = Enum.KeyCode.CapsLock,
        }

        local v827 = {
            [Enum.KeyCode.LeftAlt] = "LAlt",
            [Enum.KeyCode.RightAlt] = "RAlt",

            [Enum.KeyCode.LeftControl] = "LCtrl",
            [Enum.KeyCode.RightControl] = "RCtrl",

            [Enum.KeyCode.LeftShift] = "LShift",
            [Enum.KeyCode.RightShift] = "RShift",

            [Enum.KeyCode.Tab] = "Tab",
            [Enum.KeyCode.CapsLock] = "CapsLock",
        }

        local v828 = function(v829)
            return v829.UserInputType == Enum.UserInputType.Keyboard and v827[v829.KeyCode] ~= nil
        end

        local v830 = function()
            local v831 = {}

            for v832, v833 in v826 do
                if table.find(v831, v832) then
                    continue
                end
                if not v8:IsKeyDown(v833) then
                    continue
                end

                table.insert(v831, v832)
            end

            return v831
        end

        local v834 = function(v835)
            if not (typeof(v835) == "table" and v87(v835) > 0) then
                return true
            end

            local v836 = v830()
            local v837 = true

            for v838, v839 in v835 do
                if table.find(v836, v839) then
                    continue
                end

                v837 = false
                break
            end

            return v837
        end

        local v840 = function(v841)
            if not v841 then
                return false
            end

            if v825[v841.UserInputType] ~= nil then
                return v8:IsMouseButtonPressed(v841.UserInputType)
                    and not v8:GetFocusedTextBox()
            elseif v841.UserInputType == Enum.UserInputType.Keyboard then
                return v8:IsKeyDown(v841.KeyCode) and not v8:GetFocusedTextBox()
            else
                return false
            end
        end

        local v842 = function(v843)
            local v844 = {}

            for v845, v846 in v843 do
                table.insert(v844, v826[v846])
            end

            return v844
        end

        local v847 = function(v848)
            if typeof(v848) ~= "table" then
                return {}
            end

            local v849 = {}

            for v850, v851 in v848 do
                if not v826[v851] then
                    continue
                end

                table.insert(v849, v851)
            end

            return v849
        end

        v821.Modifiers = v847(v821.Modifiers)

        local v852 = true
        local v853 = nil
        local v854 = 85
        local v855

        local v856
        local v857
        local v858 = function(v859)
            if v859 ~= Enum.PlaybackState.Completed then
                return
            end

            task.wait(1.5)
            if v857 then
                v857:Play()
            end
        end

        local v860 = function(v861)
            if v861 ~= Enum.PlaybackState.Completed then
                return
            end

            task.wait(1.5)
            if v856 then
                v856:Play()
            end
        end

        local v862, v863
        local v864 = function()
            if v862 then
                v862:Disconnect()
                v862 = nil
            end

            if v863 then
                v863:Disconnect()
                v863 = nil
            end

            if v856 then
                v98(v856, true)
                v856 = nil
            end

            if v857 then
                v98(v857, true)
                v857 = nil
            end

            v6.RenderStepped:Wait()
        end

        local v865 = v342("TextButton", {
            BackgroundColor3 = "MainColor",
            Size = UDim2.fromOffset(21, 21),
            Text = (v823 and v852) and "" or v821.Value,
            TextSize = 14,
            TextTransparency = 0.4,
            Parent = v820,
        })

        if v823 and v852 then
            v865.ClipsDescendants = true

            v855 = v342("TextLabel", {
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 1, 0),
                Position = UDim2.new(0, 0, 0, 0),
                Text = v821.Value,
                TextSize = 14,
                TextXAlignment = Enum.TextXAlignment.Center,
                Parent = v865,
            })
        end

        v342("UIStroke", {
            Color = "OutlineColor",
            Parent = v865,
        })

        local v866 = v342("UICorner", {
            TopLeftRadius = UDim.new(0, v49.CornerRadius / 2),
            TopRightRadius = UDim.new(0, v49.CornerRadius / 2),
            BottomRightRadius = UDim.new(0, v49.CornerRadius / 2),
            BottomLeftRadius = UDim.new(0, v49.CornerRadius / 2),
            Parent = v865,
        }); table.insert(v49.SpecificCorners, v866)

        local v867 = nil

        local function v868(v869: number)
            v98(v867)
            v867 = nil

            v865.TextTransparency = v869
            if v855 then
                v855.TextTransparency = v869
            end
        end

        local function v870(v871: number)
            v98(v867)

            v867 = v11:Create(v865, v49.TweenInfo, {
                TextTransparency = v871,
            })
            v867:Play()

            if v855 then
                v11:Create(v855, v49.TweenInfo, {
                    TextTransparency = v871,
                }):Play()
            end
        end

        table.insert(v821.Connections, v865.MouseEnter:Connect(function()
            if v819.Disabled then
                return
            end

            v870(0)
        end))

        table.insert(v821.Connections, v865.MouseLeave:Connect(function()
            if v819.Disabled then
                return
            end

            v870(0.4)
        end))

        if v823 then
            local v872 = v342("Frame", {
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, 21),
                Parent = v820.Parent,
            })

            v342("UIListLayout", {
                FillDirection = Enum.FillDirection.Horizontal,
                Padding = UDim.new(0, 6),
                Parent = v872,
            })

            v342("UIFlexItem", {
                FlexMode = Enum.UIFlexMode.Fill,
                Parent = v820,
            })

            v820.Parent = v872
            v865.Parent = v872

            v865.Size = UDim2.new(0, 18, 1, 0)
        end

        local v873 = { Normal = v821.Mode ~= "Toggle" }
        do
            local v874 = v342("TextButton", {
                BackgroundColor3 = "MainColor",
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, 16),
                Text = "",
                Visible = not v818.NoUI,
                Parent = v49.KeybindContainer,
            })
            table.insert(
                v49.Corners,
                v342("UICorner", {
                    CornerRadius = UDim.new(0, v49.CornerRadius / 2),
                    Parent = v874,
                })
            )
            local v875 = v342("UIStroke", {
                Color = "OutlineColor",
                Enabled = false,
                Parent = v874,
            })
            local v876 = v342("UIPadding", {
                Parent = v874,
            })

            local v877 = v342("TextLabel", {
                AutomaticSize = Enum.AutomaticSize.X,
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(0, 1),
                Text = "",
                TextSize = 14,
                TextTransparency = 0.5,
                TextXAlignment = Enum.TextXAlignment.Left,
                Parent = v874,
            })

            local v878 = v342("Frame", {
                AnchorPoint = Vector2.new(0, 0.5),
                BackgroundColor3 = "MainColor",
                Position = UDim2.fromScale(0, 0.5),
                Size = UDim2.fromOffset(14, 14),
                SizeConstraint = Enum.SizeConstraint.RelativeYY,
                Parent = v874,
            })
            table.insert(
                v49.Corners,
                v342("UICorner", {
                    CornerRadius = UDim.new(0, v49.CornerRadius / 2),
                    Parent = v878,
                })
            )
            v342("UIStroke", {
                Color = "OutlineColor",
                Parent = v878,
            })

            local v879 = v49:CreateIcon(v410, {
                ImageColor3 = "FontColor",
                ImageTransparency = 1,
                Position = UDim2.fromOffset(2, 2),
                Size = UDim2.new(1, -4, 1, -4),
                Parent = v878,
            })

            function v873:Display(v880)
                if v821.Mode == "Press" then
                    v877.TextTransparency = 0.4
                    v358(v879, { ImageTransparency = 1 })
                    return
                end

                v877.TextTransparency = v880 and 0 or 0.5
                v358(v879, { ImageTransparency = v880 and 0 or 1 })
            end

            function v873:SetText(v881)
                v877.Text = v881
            end

            function v873:SetVisibility(v882)
                v874.Visible = v882
            end

            function v873:SetNormal(v883)
                v873.Normal = v883

                local v884 = v821.Mode == "Press"
                v874.Active = not v883 or v884
                v878.Visible = not v883
                v875.Enabled = v884
                v874.BackgroundTransparency = v884 and 0 or 1
                v874.AutomaticSize = v884 and Enum.AutomaticSize.X or Enum.AutomaticSize.None
                v874.Size = v884 and UDim2.fromOffset(0, 20) or UDim2.new(1, 0, 0, 16)
                v876.PaddingLeft = UDim.new(0, v884 and 8 or 0)
                v876.PaddingRight = UDim.new(0, v884 and 8 or 0)

                v877.AutomaticSize = Enum.AutomaticSize.X
                v877.Size = UDim2.fromScale(0, 1)
                v877.TextXAlignment = Enum.TextXAlignment.Left
                v877.Position = (not v884 and not v883) and UDim2.fromOffset(22, 0) or UDim2.fromOffset(0, 0)
            end

            v821.DoClick = function(...) end --// make luau lsp shut up
            table.insert(v821.Connections, v874.MouseButton1Click:Connect(function()
                if v821.Mode == "Press" then
                    v821:DoClick()
                    return
                end

                if v873.Normal then
                    return
                end

                v821.Toggled = not v821.Toggled
                v821:DoClick()
                v821:Update()
            end))
            table.insert(v821.Connections, v874.MouseEnter:Connect(function()
                if v821.Mode == "Press" and not v819.Disabled then
                    v877.TextTransparency = 0
                end
            end))
            table.insert(v821.Connections, v874.MouseLeave:Connect(function()
                if v821.Mode == "Press" then
                    v877.TextTransparency = 0.4
                end
            end))

            v873.Holder = v874
            v873.Label = v877
            v873.Checkbox = v878
            v873.Loaded = true
            table.insert(v49.KeybindToggles, v873)
        end

        local v885 = {}
        local v886 = {}
        local v887 = v87(v818.Modes) + 1
        local v888 = if v887 == 1 then "no_left" else "no_top_left"

        local v889
        v889 = v49:AddContextMenu(v865, UDim2.fromOffset(62, 0), function()
            return { v865.AbsoluteSize.X + 1.5, 0.5 }
        end, 1, function(v890: boolean)
            local v891 = UDim.new(0, v49.CornerRadius / 2)
            local v892 = UDim.new(0, 0)

            v866.TopLeftRadius = v891
            v866.BottomLeftRadius = v891
            v866.TopRightRadius = v890 and v892 or v891
            v866.BottomRightRadius = v890 and v892 or v891

            local v893 = v889 and v889.Corner
            if v893 then
                if v888 == "no_left" then
                    v893.TopLeftRadius = v892
                    v893.BottomLeftRadius = v892
                    v893.TopRightRadius = v891
                    v893.BottomRightRadius = v891
                else
                    v893.TopLeftRadius = v892
                    v893.TopRightRadius = v891
                    v893.BottomRightRadius = v891
                    v893.BottomLeftRadius = v891
                end
            end

            for v894, v895 in v886 do
                local v896 = v895.Corner
                if v895.Style == "single" then
                    v896.TopLeftRadius = v892
                    v896.BottomLeftRadius = v892
                    v896.TopRightRadius = v891
                    v896.BottomRightRadius = v891
                elseif v895.Style == "first" then
                    v896.TopLeftRadius = v892
                    v896.TopRightRadius = v891
                    v896.BottomLeftRadius = v892
                    v896.BottomRightRadius = v892
                elseif v895.Style == "last" then
                    v896.TopLeftRadius = v892
                    v896.TopRightRadius = v892
                    v896.BottomLeftRadius = v891
                    v896.BottomRightRadius = v891
                end
            end
        end, false, v888, "KeyPicker")
        v821.Menu = v889

        for v897, v898 in v818.Modes do
            local v899 = {}

            local v900 = v342("TextButton", {
                BackgroundColor3 = "MainColor",
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, v823 and 21 or (v887 == 1 and 18 or 19)),
                Text = v898,
                TextSize = 14,
                TextTransparency = 0.5,
                Parent = v889.Menu,
            })

            if v897 == 1 and v887 == 1 then
                local v901 = v342("UICorner", {
                    TopLeftRadius = UDim.new(0, 0),
                    TopRightRadius = UDim.new(0, v49.CornerRadius / 2),
                    BottomLeftRadius = UDim.new(0, 0),
                    BottomRightRadius = UDim.new(0, v49.CornerRadius / 2),
                    Parent = v900,
                })
                table.insert(v49.SpecificCorners, v901)
                table.insert(v886, { Corner = v901, Style = "single" })
            elseif v897 == 1 then
                local v902 = v342("UICorner", {
                    TopLeftRadius = UDim.new(0, 0),
                    TopRightRadius = UDim.new(0, v49.CornerRadius / 2),
                    BottomLeftRadius = UDim.new(0, 0),
                    BottomRightRadius = UDim.new(0, 0),
                    Parent = v900,
                })
                table.insert(v49.SpecificCorners, v902)
                table.insert(v886, { Corner = v902, Style = "first" })
            elseif v897 == v887 then
                local v903 = v342("UICorner", {
                    TopLeftRadius = UDim.new(0, 0),
                    TopRightRadius = UDim.new(0, 0),
                    BottomLeftRadius = UDim.new(0, v49.CornerRadius / 2),
                    BottomRightRadius = UDim.new(0, v49.CornerRadius / 2),
                    Parent = v900,
                })
                table.insert(v49.SpecificCorners, v903)
                table.insert(v886, { Corner = v903, Style = "last" })
            end

            function v899:Select()
                for v904, v905 in v885 do
                    v905:Deselect()
                end

                v821.Mode = v898

                v900.BackgroundTransparency = 0
                v900.TextTransparency = 0

                v889:Close()
                if v821.Update then
                    v821:Update()
                end
            end

            function v899:Deselect()
                v821.Mode = nil

                v900.BackgroundTransparency = 1
                v900.TextTransparency = 0.5
            end

            table.insert(v821.Connections, v900.MouseButton1Click:Connect(function()
                v899:Select()
            end))

            table.insert(v821.Connections, v900.MouseEnter:Connect(function()
                if v821.Mode == v898 then
                    return
                end

                v11:Create(v900, v49.TweenInfo, {
                    BackgroundTransparency = 0.7,
                    TextTransparency = 0.1,
                }):Play()
            end))

            table.insert(v821.Connections, v900.MouseLeave:Connect(function()
                if v821.Mode == v898 then
                    return
                end

                v11:Create(v900, v49.TweenInfo, {
                    BackgroundTransparency = 1,
                    TextTransparency = 0.5,
                }):Play()
            end))

            if v821.Mode == v898 then
                v899:Select()
            end

            v885[v898] = v899
        end

        do
            local v906 = v342("TextButton", {
                BackgroundColor3 = "MainColor",
                BackgroundTransparency = 1,
                LayoutOrder = v887,
                Size = UDim2.new(1, 0, 0, v823 and 21 or 19),
                Text = "Remove",
                TextSize = 14,
                TextTransparency = 0.5,
                Parent = v889.Menu,
            })

            local v907 = v342("UICorner", {
                TopLeftRadius = UDim.new(0, 0),
                TopRightRadius = UDim.new(0, 0),
                BottomLeftRadius = UDim.new(0, v49.CornerRadius / 2),
                BottomRightRadius = UDim.new(0, v49.CornerRadius / 2),
                Parent = v906,
            })
            table.insert(v49.SpecificCorners, v907)
            table.insert(v886, { Corner = v907, Style = "last" })

            table.insert(v821.Connections, v906.MouseButton1Click:Connect(function()
                v889:Close()
                v821:SetValue({ "None", v821.Mode, {} })
            end))

            table.insert(v821.Connections, v906.MouseEnter:Connect(function()
                v11:Create(v906, v49.TweenInfo, {
                    BackgroundTransparency = 0.7,
                    TextTransparency = 0.1,
                }):Play()
            end))

            table.insert(v821.Connections, v906.MouseLeave:Connect(function()
                v11:Create(v906, v49.TweenInfo, {
                    BackgroundTransparency = 1,
                    TextTransparency = 0.5,
                }):Play()
            end))
        end

        local v908 = function(v909, v910: boolean?)
            v822 = v909
            v49.IsPicking = v909

            if v819 then
                v819.AnyKeyPickerPicking = v822
            end

            if v823 then
                v820.Visible = not v822
                v853 = nil
                v6.RenderStepped:Wait()
            end

            if v910 ~= true then
                (v821 :: any):Update()
            end
        end

        function v821:Display(v911)
            if v49.Unloaded then
                return
            end

            local v912 = v911 or v821.DisplayValue
            if v823 and v852 then
                local v913, v914 = v49:GetTextBounds(
                    v912,
                    v865.FontFace,
                    v865.TextSize,
                    10000
                )

                local v915 = v913 + 9
                local v916 = v853 ~= v912
                local v917

                v855.Text = v912
                v853 = v912

                if v822 then
                    v865.Size = UDim2.new(1, 0, 1, 0)
                    v6.RenderStepped:Wait()
                    v917 = v865.AbsoluteSize.X

                    if v917 <= 0 then
                        v917 = v854
                    end
                else
                    v917 = math.min(v915, v854)
                    v865.Size = UDim2.new(0, v917, 1, 0)
                end

                if v915 > v917 then
                    v855.TextXAlignment = Enum.TextXAlignment.Left
                    v855.Size = UDim2.new(0, v915, 1, 0)

                    local v918 = v915 - v917 - 4.5
                    if v918 > 0 then
                        if v916 or not v856 then
                            v855.Position = UDim2.fromOffset(4.5, 0)
                            v864()

                            local v919 = math.max(v918 / 25, 0.35)
                            local v920 = TweenInfo.new(
                                v919,
                                Enum.EasingStyle.Linear,
                                Enum.EasingDirection.InOut
                            )

                            v856 = v11:Create(v855, v920, {
                                Position = UDim2.fromOffset(-v918, 0),
                            })

                            v857 = v11:Create(v855, v920, {
                                Position = UDim2.fromOffset(4.5, 0),
                            })

                            v856:Play()

                            if v862 then
                                v862:Disconnect()
                            end

                            if v863 then
                                v863:Disconnect()
                            end

                            v862 = v856.Completed:Connect(v858)
                            v863 = v857.Completed:Connect(v860)
                        end
                    else
                        v864()

                        v855.TextXAlignment = Enum.TextXAlignment.Center
                        v855.Size = UDim2.new(1, 0, 1, 0)
                        v855.Position = UDim2.new(0, 0, 0, 0)
                    end
                else
                    v864()

                    v855.TextXAlignment = Enum.TextXAlignment.Center
                    v855.Size = UDim2.new(1, 0, 1, 0)
                    v855.Position = UDim2.new(0, 0, 0, 0)
                end
            else
                local v921, v922 = v49:GetTextBounds(
                    v912,
                    v865.FontFace,
                    v865.TextSize,
                    v820.AbsoluteSize.X / v49.DPIScale
                )
                v865.Text = v912
                v865.Size = v823 and UDim2.new(0, v921 + 9, 1, 0) or UDim2.fromOffset(v921 + 9, 21)
            end
        end

        function v821:Update()
            local v923 = v819.Disabled == true

            if v923 and v822 then
                v908(false, true)
            end

            v821:Display()

            v865.Active = not v923
            v868(v923 and 0.8 or 0.4)

            if v923 then
                if v889.Active then
                    v889:Close()
                end
            end

            if v821.Mode == "Toggle" and v819.Type == "Toggle" and v819.Disabled then
                v873:SetVisibility(false)
                return
            end

            local v924 = v821:GetState()
            local v925 = v49.ShowToggleFrameInKeybinds and v821.Mode == "Toggle"

            if v821.SyncToggleState and v819.Value ~= v924 then
                v819:SetValue(v924)
                v924 = v821:GetState()
            end

            if v818.NoUI then
                return
            end

            if v873.Loaded then
                if v925 then
                    v873:SetNormal(false)
                else
                    v873:SetNormal(true)
                end

                v873:SetText(("[%s] %s (%s)"):format(v821.DisplayValue, v821.Text, v821.Mode))
                v873:SetVisibility(v821.MenuVisible ~= false)
                v873:Display(v924)
            end
        end

        function v821:GetState()
            if v821.Mode == "Always" then
                return true
            elseif v821.Mode == "Hold" then
                local v926 = v821.Value
                if v926 == "None" then
                    return false
                end

                if not v834(v821.Modifiers) then
                    return false
                end

                if v822 then
                    return false
                end

                if v824[v926] ~= nil then
                    if v49.Toggled then
                        return false
                    end

                    return v8:IsMouseButtonPressed(v824[v926])
                        and not v8:GetFocusedTextBox()
                else
                    return v8:IsKeyDown(Enum.KeyCode[v926] :: any) and not v8:GetFocusedTextBox()
                end
            else
                return v821.Toggled
            end
        end

        function v821:OnChanged(v927)
            v821.Changed = v927
        end

        function v821:OnClick(v928)
            v821.Clicked = v928
        end

        function v821:DoClick()
            if v822 or v819.Disabled then
                return
            end

            if v821.Mode == "Press" then
                if v821.Toggled and v818.WaitForCallback == true then
                    return
                end

                v821.Toggled = true
            end

            v49:SafeCallback(v821.Callback, v821.Toggled)
            v49:SafeCallback(v821.Clicked, v821.Toggled)

            if v823 then
                v49:SafeCallback(v819.Func, v821.Toggled)
            end

            if v49.ToggleKeybind == v821 and v49.Toggle then
                v49:Toggle()
            end

            if v821.Mode == "Press" then
                v821.Toggled = false
            end
        end

        function v821:RunChanged(v929, v930)
            if v819.Disabled then
                return
            end

            if v929 == nil or v930 == nil then
                v929, v930 = pcall(function()
                    if v821.Value == "None" then
                        return nil
                    end

                    if v824[v821.Value] == nil then
                        return Enum.KeyCode[v821.Value]
                    end

                    return v824[v821.Value]
                end)
            end

            local v931 = v842(v821.Modifiers)
            v49:SafeCallback(v821.ChangedCallback, v930, v931)
            v49:SafeCallback(v821.Changed, v930, v931)
        end

        function v821:SetValue(v932)
            local v933, v934, v935 = v932[1], v932[2], v932[3]

            local v936, v937 = pcall(function()
                if v933 == "None" then
                    v933 = nil
                    return nil
                end

                if v824[v933] == nil then
                    return Enum.KeyCode[v933]
                end

                return v824[v933]
            end)

            if v933 == nil then
                v821.Value = "None"
            elseif v936 then
                v821.Value = v933
            else
                v821.Value = "Unknown"
            end

            v821.Modifiers =
                v847(if typeof(v935) == "table" then v935 else v821.Modifiers)
            v821.DisplayValue = if v87(v821.Modifiers) > 0
                then (table.concat(v821.Modifiers, " + ") .. " + " .. v821.Value)
                else v821.Value

            if v885[v934] then
                v885[v934]:Select()
            end

            v821:Update()
            v821:RunChanged(v936, v937)
        end

        function v821:SetText(v938)
            v821.Text = v938
            v873:SetText(v938)
            v821:Update()

            local v939 = v49.KeybindMenu
            if v939 and v939.SettingsOpen then
                v939:RefreshSettings()
            end
        end

        function v821:SetMenuVisibility(v940: boolean)
            assert(typeof(v940) == "boolean", "Visible must be a boolean")

            v821.MenuVisible = v940
            v821:Update()

            local v941 = v49.KeybindMenu
            if v941 and v941.SettingsOpen then
                v941:RefreshSettings()
            end
        end

        table.insert(v821.Connections, v865.MouseButton1Click:Connect(function()
            if v822 or v49.IsPicking or v819.Disabled then
                return
            end

            v908(true)

            if v823 and v852 then
                v821:Display("...")
            else
                v865.Text = "..."
                v865.Size = v823 and UDim2.new(0, 29, 1, 0) or UDim2.fromOffset(29, 21)
            end

            -- Wait for any input --
            local v942 = {}
            local v943 = nil

            local v944 = function(v945)
                if v945.KeyCode == Enum.KeyCode.Escape then
                    return true
                end

                local v946 = v828(v945)
                local v947
                if v825[v945.UserInputType] ~= nil then
                    v947 = v825[v945.UserInputType]
                elseif v945.UserInputType == Enum.UserInputType.Keyboard then
                    if v946 then
                        v947 = v827[v945.KeyCode]
                    else
                        v947 = v945.KeyCode.Name
                    end
                end

                if v947 then
                    if v946 then
                        if v821.WhitelistedModifiers and #v821.WhitelistedModifiers > 0 and not table.find(v821.WhitelistedModifiers, v947) then
                            return false
                        end

                        if v821.BlacklistedModifiers and table.find(v821.BlacklistedModifiers, v947) then
                            return false
                        end
                    else
                        if v821.Whitelisted and #v821.Whitelisted > 0 and not table.find(v821.Whitelisted, v947) then
                            return false
                        end

                        if v821.Blacklisted and table.find(v821.Blacklisted, v947) then
                            return false
                        end
                    end
                end

                return true
            end

            -- Wait for the first valid InputBegan --
            while true do
                local v948 = v8.InputBegan:Wait()
                if v8:GetFocusedTextBox() ~= nil then
                    v908(false)
                    return
                end

                if v944(v948) then
                    v943 = v948
                    break
                end
            end

            -- If it's a modifier key, we wait for either its release or another input --
            while v828(v943) do
                if v943.KeyCode == Enum.KeyCode.Escape then
                    break
                end

                -- Display the current state including the current modifier key --
                local v949 = v827[v943.KeyCode]
                if v949 then
                    local v950 = if #v942 > 0 then table.concat(v942, " + ") .. " + " .. v949 .. " + ..." else v949 .. " + ..."
                    v821:Display(v950)
                end

                local v951 = nil
                local v952 = false

                local v953
                local v954

                v953 = v8.InputBegan:Connect(function(v955)
                    if v8:GetFocusedTextBox() ~= nil then
                        return
                    end
                    if v944(v955) then
                        v951 = v955
                    end
                end)

                v954 = v8.InputEnded:Connect(function(v956)
                    if v956.KeyCode == v943.KeyCode then
                        v952 = true
                    end
                end)

                repeat
                    task.wait()
                until v952 or v951 or v8:GetFocusedTextBox() ~= nil or v49.Unloaded

                if v953 then v953:Disconnect() end
                if v954 then v954:Disconnect() end

                if v8:GetFocusedTextBox() ~= nil or v49.Unloaded then
                    v908(false)
                    return
                end

                if v952 then
                    break -- Use modifier key as bind
                elseif v951 then
                    -- Add another modifier or continue to normal key
                    local v957 = v827[v943.KeyCode]
                    if v957 and not table.find(v942, v957) then
                        v942[#v942 + 1] = v957
                    end

                    v943 = v951
                    if v943.KeyCode == Enum.KeyCode.Escape then
                        break
                    end
                end
            end

            local v958 = "Unknown"
            if v825[v943.UserInputType] ~= nil then
                v958 = v825[v943.UserInputType]
            elseif v943.UserInputType == Enum.UserInputType.Keyboard then
                v958 = v943.KeyCode == Enum.KeyCode.Escape and "None" or v943.KeyCode.Name
            end

            v942 = if v943.KeyCode == Enum.KeyCode.Escape or v958 == "Unknown" then {} else v942

            v821.Toggled = if v819.Type == "Toggle" then v819.Value else false
            v821:SetValue({ v958, v821.Mode, v942 })

            repeat
                task.wait()
            until not v840(v943) or v8:GetFocusedTextBox()

            v908(false)
        end))

        table.insert(v821.Connections, v865.MouseButton2Click:Connect(function()
            if v819.Disabled then
                return
            end

            v889:Toggle()
        end))

        table.insert(v821.Connections, v8.InputBegan:Connect(function(v959: InputObject)
            if v49.Unloaded then
                return
            end

            local v960 = v83(v959)
            if
                v819.Disabled
                or v821.Mode == "Always"
                or v821.Value == "Unknown"
                or v821.Value == "None"
                or v822
                or v49.IsPicking
                or v8:GetFocusedTextBox()
                or (v960 and v49.Toggled)
            then
                return
            end

            local v961 = v821.Value
            local v962 = v834(v821.Modifiers)
            local v963 = false

            if
                v961
                and v962 == true
                and (
                    v825[v959.UserInputType] == v961
                    or (v959.UserInputType == Enum.UserInputType.Keyboard and v959.KeyCode.Name == v961)
                )
            then
                v963 = true
            end

            if v963 then
                if v821.Mode == "Toggle" then
                    v821.Toggled = not v821.Toggled
                    v821:DoClick()
                elseif v821.Mode == "Press" then
                    v821:DoClick()
                elseif v821.Mode == "Hold" then
                    InputChanged = v959.Changed:Connect(function()
                        if v821:GetState() then
                            return
                        end

                        v821:Update()
                        if InputChanged and InputChanged.Connected then
                            InputChanged:Disconnect()
                            InputChanged = nil
                        end
                    end)
                end

                v821:Update()
            end
        end))

        v821:Update()

        if not v819.Addons then
            v819.Addons = {}
        end

        table.insert(v819.Addons, v821)

        v821.Default = v821.Value
        v821.DefaultModifiers = table.clone(v821.Modifiers or {})

        function v821:Destroy()
            v821.Destroyed = true

            if v862 then
                v862:Disconnect()
                v862 = nil
            end

            if v863 then
                v863:Disconnect()
                v863 = nil
            end

            if v821.Connections then
                for v964, v965 in v821.Connections do
                    v965:Disconnect()
                end
            end

            if v873 and v873.Loaded then
                if v873.Holder then
                    v873.Holder:Destroy()
                end
                local v966 = table.find(v49.KeybindToggles, v873)
                if v966 then
                    table.remove(v49.KeybindToggles, v966)
                end
            end

            if v889 then
                v889:Destroy()
            end

            if v823 and v852 then
                if v856 then
                    v856:Destroy()
                end

                if v857 then
                    v857:Destroy()
                end
            end

            if v865 then
                v865:Destroy()
            end

            if v819 and v819.Addons then
                local v967 = table.find(v819.Addons, v821)

                if v967 then
                    table.remove(v819.Addons, v967)
                end
            end

            v21[v817] = nil

            local v968 = v49.KeybindMenu
            if v968 and v968.SettingsOpen then
                v968:RefreshSettings()
            end
        end

        v21[v817] = v821

        local v969 = v49.KeybindMenu
        if v969 and v969.SettingsOpen then
            v969:RefreshSettings()
        end

        return self
    end

    local v970 = {}
    for v971 = 0, 1, 0.1 do
        table.insert(v970, ColorSequenceKeypoint.new(v971, Color3.fromHSV(v971, 1, 1)))
    end
    function v816:AddColorPicker(v972, v973)
        if self.Destroyed then return nil end

        v973 = v49:Validate(v973, v50.ColorPicker)

        local v974 = self
        local v975 = v974.TextLabel

        local v976 = {
            Connections = {},
            Destroyed = false,

            Value = v973.Default,

            Transparency = v973.Transparency or 0,
            Title = v973.Title,

            Callback = v973.Callback,
            Changed = v973.Changed,

            Type = "ColorPicker",
        }
        v976.Hue, v976.Sat, v976.Vib = v976.Value:ToHSV()

        local v977 = v342("TextButton", {
            BackgroundColor3 = v976.Value,
            Size = UDim2.fromOffset(21, 21),
            Text = "",
            Parent = v975,
        })

        local v978 = v342("UIStroke", {
            Color = v49:GetDarkerColor(v976.Value),
            Parent = v977,
        })

        local v979 = v342("UICorner", {
            TopLeftRadius = UDim.new(0, v49.CornerRadius / 2),
            TopRightRadius = UDim.new(0, v49.CornerRadius / 2),
            BottomRightRadius = UDim.new(0, v49.CornerRadius / 2),
            BottomLeftRadius = UDim.new(0, v49.CornerRadius / 2),
            Parent = v977,
        }); table.insert(v49.SpecificCorners, v979)

        local v980 = v342("ImageLabel", {
            Image = v24.GetAsset("TransparencyTexture"),
            ImageTransparency = (1 - v976.Transparency),
            ScaleType = Enum.ScaleType.Tile,
            Position = UDim2.new(0, -1, 0, -1),
            Size = UDim2.new(1, 2, 1, 2),
            TileSize = UDim2.fromOffset(9, 9),
            Parent = v977,
        })

        table.insert(
            v49.Corners,
            v342("UICorner", {
                CornerRadius = UDim.new(0, v49.CornerRadius / 2),
                Parent = v980,
            })
        )

        --// Color Menu \\--
        local v981 = v49.IsMobile and 140 or 200
        local v982 = 16
        local v983 = v981 + v982 + 6 + 12
        if v973.Transparency then
            v983 += v982 + 6
        end

        local v984
        local v985
        v984 = v49:AddContextMenu(
            v977,
            UDim2.fromOffset(v983, 0),
            function()
                return { 0.5, v977.AbsoluteSize.Y + 1.5 }
            end,
            1, function(v986: boolean)
                local v987 = UDim.new(0, v49.CornerRadius / 2)
                local v988 = UDim.new(0, 0)

                v979.TopLeftRadius = v987
                v979.TopRightRadius = v987
                v979.BottomRightRadius = v986 and v988 or v987
                v979.BottomLeftRadius = v986 and v988 or v987

                local v989 = v984 and v984.Corner
                if v989 then
                    v989.TopLeftRadius = v988
                    v989.TopRightRadius = v987
                    v989.BottomRightRadius = v987
                    v989.BottomLeftRadius = v987
                end

                if v985 then
                    v985.TopLeftRadius = v988
                    v985.TopRightRadius = v988
                    v985.BottomLeftRadius = v987
                    v985.BottomRightRadius = v987
                end
            end, false, "no_top_left")
        v984.List.Padding = UDim.new(0, 0)
        v976.ColorMenu = v984

        --// Content Holder \\--
        local v990 = v342("Frame", {
            AutomaticSize = Enum.AutomaticSize.Y,
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 0),
            Parent = v984.Menu,
        })
        v342("UIListLayout", {
            Padding = UDim.new(0, 8),
            Parent = v990,
        })
        v342("UIPadding", {
            PaddingBottom = UDim.new(0, 6),
            PaddingLeft = UDim.new(0, 6),
            PaddingRight = UDim.new(0, 6),
            PaddingTop = UDim.new(0, 6),
            Parent = v990,
        })

        --// Footer \\--
        local v991 = v49.IsMobile and 30 or 22

        local v992 = v342("Frame", {
            BackgroundColor3 = function()
                return v49:GetBetterColor(v49.Scheme.BackgroundColor, 4)
            end,
            Size = UDim2.new(1, 0, 0, v991),
            Parent = v984.Menu,
        })
        v985 = v342("UICorner", {
            TopLeftRadius = UDim.new(0, 0),
            TopRightRadius = UDim.new(0, 0),
            BottomLeftRadius = UDim.new(0, v49.CornerRadius / 2),
            BottomRightRadius = UDim.new(0, v49.CornerRadius / 2),
            Parent = v992,
        })
        table.insert(v49.SpecificCorners, v985)
        v49:MakeLine(v992, {
            Position = UDim2.fromScale(0, 0),
            Size = UDim2.new(1, 0, 0, 1),
        })

        local v993 = v342("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            Parent = v992,
        })
        v342("UIPadding", {
            PaddingLeft = UDim.new(0, 6),
            PaddingRight = UDim.new(0, v973.Resizable and (v991 + 4) or 6),
            Parent = v993,
        })

        local v994 = v342("TextLabel", {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            Text = "",
            TextSize = 14,
            TextTransparency = 0.5,
            TextTruncate = Enum.TextTruncate.AtEnd,
            TextXAlignment = Enum.TextXAlignment.Center,
            Parent = v993,
        })

        local function v995()
            v994.Text = string.format(
                "#%s • %d, %d, %d",
                v976.Value:ToHex(),
                math.floor(v976.Value.R * 255),
                math.floor(v976.Value.G * 255),
                math.floor(v976.Value.B * 255)
            )
        end
        v995()

        if typeof(v976.Title) == "string" then
            v342("TextLabel", {
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, 8),
                Text = v976.Title,
                TextSize = 14,
                TextXAlignment = Enum.TextXAlignment.Left,
                Parent = v990,
            })
        end

        local v996 = v342("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, v981),
            Parent = v990,
        })
        v342("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            Padding = UDim.new(0, 6),
            Parent = v996,
        })

        --// Sat Map
        local v997 = v342("ImageButton", {
            BackgroundColor3 = v976.Value,
            Image = v24.GetAsset("SaturationMap"),
            Size = UDim2.fromOffset(v981, v981),
            Parent = v996,
        })

        local v998 = v342("Frame", {
            AnchorPoint = Vector2.new(0.5, 0.5),
            BackgroundColor3 = "WhiteColor",
            Size = UDim2.fromOffset(6, 6),
            Parent = v997,
        })
        v342("UICorner", {
            CornerRadius = UDim.new(1, 0),
            Parent = v998,
        })
        v342("UIStroke", {
            Color = "DarkColor",
            Parent = v998,
        })

        --// Hue
        local v999 = v342("TextButton", {
            Size = UDim2.fromOffset(v982, v981),
            Text = "",
            Parent = v996,
        })
        v342("UIGradient", {
            Color = ColorSequence.new(v970),
            Rotation = 90,
            Parent = v999,
        })

        local v1000 = v342("Frame", {
            AnchorPoint = Vector2.new(0.5, 0.5),
            BackgroundColor3 = "WhiteColor",
            BorderColor3 = "DarkColor",
            BorderSizePixel = 1,
            Position = UDim2.fromScale(0.5, v976.Hue),
            Size = UDim2.new(1, 2, 0, 1),
            Parent = v999,
        })

        --// Alpha
        local v1001, v1002, v1003
        if v973.Transparency then
            v1001 = v342("ImageButton", {
                Image = v24.GetAsset("TransparencyTexture"),
                ScaleType = Enum.ScaleType.Tile,
                Size = UDim2.fromOffset(v982, v981),
                TileSize = UDim2.fromOffset(8, 8),
                Parent = v996,
            })

            v1002 = v342("Frame", {
                BackgroundColor3 = v976.Value,
                Size = UDim2.fromScale(1, 1),
                Parent = v1001,
            })
            v342("UIGradient", {
                Rotation = 90,
                Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 0),
                    NumberSequenceKeypoint.new(1, 1),
                }),
                Parent = v1002,
            })

            v1003 = v342("Frame", {
                AnchorPoint = Vector2.new(0.5, 0.5),
                BackgroundColor3 = "WhiteColor",
                BorderColor3 = "DarkColor",
                BorderSizePixel = 1,
                Position = UDim2.fromScale(0.5, v976.Transparency),
                Size = UDim2.new(1, 2, 0, 1),
                Parent = v1001,
            })
        end

        --// Resizing \\--
        local v1004
        if v973.Resizable then
            local v1005 = 200
            local v1006 = v982
            local v1007 = 6
            local v1008 = 140

            v976.MapWidth = v981
            v976.MapHeight = v981

            local function v1009(v1010)
                return math.clamp(math.floor((v1010 / v1005) * v1006 + 0.5), 12, 24)
            end

            local function v1011(v1012)
                local v1013 = v1009(v1012)
                local v1014 = v1012 + v1013 + v1007
                if v973.Transparency then
                    v1014 += (v1013 + v1007)
                end

                return v1014 + 12
            end

            local v1015 = 6 + 6 + 8 + 20 + 8 + 20 + v991
            if typeof(v976.Title) == "string" then
                v1015 += 8 + 8
            end

            local function v1016(v1017, v1018)
                local v1019 = workspace.CurrentCamera
                if not v1019 then
                    return v1017, v1018
                end

                local v1020 = v1019.ViewportSize
                local v1021 = 12

                local v1022 = v1020.X - v984.Menu.AbsolutePosition.X - v1021
                local v1023 = v1020.Y - v984.Menu.AbsolutePosition.Y - v1021 - v1015

                while v1017 > v1008 and v1011(v1017) > v1022 do
                    v1017 -= 4
                end

                if v1018 > v1023 then
                    v1018 = math.max(v1008, math.floor(v1023))
                end

                return v1017, v1018
            end

            local function v1024(v1025, v1026)
                v1025 = math.max(v1008, math.floor(v1025 + 0.5))
                v1026 = math.max(v1008, math.floor(v1026 + 0.5))
                v1025, v1026 = v1016(v1025, v1026)

                if v1025 == v976.MapWidth and v1026 == v976.MapHeight then
                    return
                end

                local v1027 = v1009(v1025)
                local v1028 = math.clamp(math.floor((math.min(v1025, v1026) / v1005) * 6 + 0.5), 4, 10)

                v996.Size = UDim2.new(1, 0, 0, v1026)
                v997.Size = UDim2.fromOffset(v1025, v1026)
                v998.Size = UDim2.fromOffset(v1028, v1028)
                v999.Size = UDim2.new(0, v1027, 0, v1026)

                if v1001 then
                    v1001.Size = UDim2.new(0, v1027, 0, v1026)
                end

                v976.MapWidth = v1025
                v976.MapHeight = v1026
                v984:SetSize(UDim2.new(0, v1011(v1025), 0, 0))
            end

            v1004 = v342("TextButton", {
                AnchorPoint = Vector2.new(1, 0),
                BackgroundTransparency = 1,
                Position = UDim2.new(1, -v49.CornerRadius / 4, 0, 0),
                Size = UDim2.fromScale(1, 1),
                SizeConstraint = Enum.SizeConstraint.RelativeYY,
                Text = "",
                Parent = v992,
            })
            v49:CreateIcon(v412, {
                ImageColor3 = "FontColor",
                ImageTransparency = 0.5,
                Position = UDim2.fromOffset(2, 2),
                Size = UDim2.new(1, -4, 1, -4),
                Parent = v1004,
            })

            table.insert(v976.Connections, v1004.InputBegan:Connect(function(v1029: InputObject)
                v49.CantDragForced = true
                local v1030 = Vector2.new(v17.X, v17.Y)
                local v1031 = v976.MapWidth
                local v1032 = v976.MapHeight

                while v80(v1029) and not v976.Destroyed do
                    local v1033 = Vector2.new(v17.X, v17.Y) - v1030
                    v1024(v1031 + v1033.X, v1032 + v1033.Y)

                    v6.RenderStepped:Wait()
                end

                v49.CantDragForced = false
            end))
        end

        local v1034 = v342("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 20),
            Parent = v990,
        })
        v342("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalFlex = Enum.UIFlexAlignment.Fill,
            Padding = UDim.new(0, 8),
            Parent = v1034,
        })

        local v1035 = v342("TextBox", {
            BackgroundColor3 = "MainColor",
            ClearTextOnFocus = false,
            Size = UDim2.fromScale(1, 1),
            Text = "#??????",
            TextSize = 14,
            Parent = v1034,
        })

        local v1036 = v342("UIStroke", {
            Color = "OutlineColor",
            Parent = v1035,
        })

        table.insert(
            v49.Corners,
            v342("UICorner", {
                CornerRadius = UDim.new(0, v49.CornerRadius / 2),
                Parent = v1035,
            })
        )

        local v1037 = v342("TextBox", {
            BackgroundColor3 = "MainColor",
            ClearTextOnFocus = false,
            Size = UDim2.fromScale(1, 1),
            Text = "?, ?, ?",
            TextSize = 14,
            Parent = v1034,
        })

        local v1038 = v342("UIStroke", {
            Color = "OutlineColor",
            Parent = v1037,
        })

        table.insert(
            v49.Corners,
            v342("UICorner", {
                CornerRadius = UDim.new(0, v49.CornerRadius / 2),
                Parent = v1037,
            })
        )

        --// Context Menu \\--
        local v1039
        v1039 = v49:AddContextMenu(v977, UDim2.fromOffset(93, 0), function()
            return { v977.AbsoluteSize.X + 1.5, 0.5 }
        end, 1, function(v1040: boolean)
            local v1041 = UDim.new(0, v49.CornerRadius / 2)
            local v1042 = UDim.new(0, 0)

            v979.TopLeftRadius = v1041
            v979.BottomLeftRadius = v1041
            v979.TopRightRadius = v1040 and v1042 or v1041
            v979.BottomRightRadius = v1040 and v1042 or v1041

            local v1043 = v1039 and v1039.Corner
            if v1043 then
                v1043.TopLeftRadius = v1042
                v1043.TopRightRadius = v1041
                v1043.BottomRightRadius = v1041
                v1043.BottomLeftRadius = v1041
            end
        end, false, "no_top_left")
        v976.ContextMenu = v1039
        v1039.List.Padding = UDim.new(0, 6)
        do
            local function v1044(v1045, v1046)
                local v1047 = v342("TextButton", {
                    BackgroundColor3 = "MainColor",
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 0, 21),
                    Text = v1045,
                    TextSize = 14,
                    Parent = v1039.Menu,
                })

                table.insert(v976.Connections, v1047.MouseButton1Click:Connect(function()
                    v49:SafeCallback(v1046)
                    v1039:Close()
                end))

                table.insert(v976.Connections, v1047.MouseEnter:Connect(function()
                    v11:Create(v1047, v49.TweenInfo, {
                        BackgroundTransparency = 0.7,
                    }):Play()
                end))

                table.insert(v976.Connections, v1047.MouseLeave:Connect(function()
                    v11:Create(v1047, v49.TweenInfo, {
                        BackgroundTransparency = 1,
                    }):Play()
                end))
            end

            v1044("Copy color", function()
                v49.CopiedColor = { v976.Value, v976.Transparency }
            end)

            v976.SetValueRGB = function(...) end --// make luau lsp shut up
            v1044("Paste color", function()
                if not v49.CopiedColor then
                    return
                end

                v976:SetValueRGB(v49.CopiedColor[1], v49.CopiedColor[2])
            end)

            if v13 then
                v1044("Copy Hex", function()
                    v13(tostring(v976.Value:ToHex()))
                end)

                v1044("Copy RGB", function()
                    v13(table.concat({
                        math.floor(v976.Value.R * 255),
                        math.floor(v976.Value.G * 255),
                        math.floor(v976.Value.B * 255),
                    }, ", "))
                end)
            end
        end

        --// Copy/Paste Buttons \\--
        local v1048 = v342("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 20),
            Parent = v990,
        })
        v342("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalFlex = Enum.UIFlexAlignment.Fill,
            Padding = UDim.new(0, 8),
            Parent = v1048,
        })

        local v1049 = v342("TextButton", {
            BackgroundColor3 = "MainColor",
            Size = UDim2.fromScale(1, 1),
            Text = "Copy color",
            TextSize = 14,
            Parent = v1048,
        })
        v342("UIStroke", {
            Color = "OutlineColor",
            Parent = v1049,
        })
        table.insert(
            v49.Corners,
            v342("UICorner", {
                CornerRadius = UDim.new(0, v49.CornerRadius / 2),
                Parent = v1049,
            })
        )

        local v1050 = v342("TextButton", {
            BackgroundColor3 = "MainColor",
            Size = UDim2.fromScale(1, 1),
            Text = "Paste color",
            TextSize = 14,
            Parent = v1048,
        })
        v342("UIStroke", {
            Color = "OutlineColor",
            Parent = v1050,
        })
        table.insert(
            v49.Corners,
            v342("UICorner", {
                CornerRadius = UDim.new(0, v49.CornerRadius / 2),
                Parent = v1050,
            })
        )

        local v1051 = v1049.Text
        local v1052 = v1050.Text
        local v1053 = 0
        local v1054 = 0

        table.insert(v976.Connections, v1049.MouseEnter:Connect(function()
            v11:Create(v1049, v49.TweenInfo, {
                BackgroundColor3 = v49:GetBetterColor(v49.Scheme.MainColor, 10),
            }):Play()
        end))

        table.insert(v976.Connections, v1049.MouseLeave:Connect(function()
            v11:Create(v1049, v49.TweenInfo, {
                BackgroundColor3 = v49.Scheme.MainColor,
            }):Play()
        end))

        table.insert(v976.Connections, v1050.MouseEnter:Connect(function()
            v11:Create(v1050, v49.TweenInfo, {
                BackgroundColor3 = v49:GetBetterColor(v49.Scheme.MainColor, 10),
            }):Play()
        end))

        table.insert(v976.Connections, v1050.MouseLeave:Connect(function()
            v11:Create(v1050, v49.TweenInfo, {
                BackgroundColor3 = v49.Scheme.MainColor,
            }):Play()
        end))

        table.insert(v976.Connections, v1049.MouseButton1Click:Connect(function()
            v49.CopiedColor = { v976.Value, v976.Transparency }

            v1053 += 1
            local v1055 = v1053
            v1049.Text = "Copied color"

            task.delay(1, function()
                if v976.Destroyed or v1055 ~= v1053 then
                    return
                end

                v1049.Text = v1051
            end)
        end))

        table.insert(v976.Connections, v1050.MouseButton1Click:Connect(function()
            v1054 += 1
            local v1056 = v1054

            if not v49.CopiedColor then
                v1050.Text = "Nothing to paste"
            else
                v976:SetValueRGB(v49.CopiedColor[1], v49.CopiedColor[2])
                v1050.Text = "Pasted color"
            end

            task.delay(1, function()
                if v976.Destroyed or v1056 ~= v1054 then
                    return
                end

                v1050.Text = v1052
            end)
        end))

        --// End \\--
        function v976:SetHSVFromRGB(v1057)
            v976.Hue, v976.Sat, v976.Vib = v1057:ToHSV()
        end

        function v976:Display()
            if v49.Unloaded then
                return
            end

            v976.Value = Color3.fromHSV(v976.Hue, v976.Sat, v976.Vib)

            v997.BackgroundColor3 = Color3.fromHSV(v976.Hue, 1, 1)
            if v1002 then
                v1002.BackgroundColor3 = v976.Value
            end

            v998.Position = UDim2.fromScale(v976.Sat, 1 - v976.Vib)
            v1000.Position = UDim2.fromScale(0.5, v976.Hue)
            if v1003 then
                v1003.Position = UDim2.fromScale(0.5, v976.Transparency)
            end

            v1035.Text = "#" .. v976.Value:ToHex()
            v1037.Text = table.concat({
                math.floor(v976.Value.R * 255),
                math.floor(v976.Value.G * 255),
                math.floor(v976.Value.B * 255),
            }, ", ")

            v995()
        end

        local function v1058(v1059: boolean)
            v977.Active = not v1059
            v978.Transparency = v1059 and 0.5 or 0
            v977.BackgroundTransparency = v1059 and 0.5 or 0

            if v1059 then
                v977.BackgroundColor3 = v976.Value:Lerp(v49.Scheme.BackgroundColor, 0.5)
                v980.ImageTransparency = math.clamp((1 - v976.Transparency) + 0.5, 0, 1)
            else
                v977.BackgroundColor3 = v976.Value
                v978.Color = v49:GetDarkerColor(v976.Value)
                v980.ImageTransparency = (1 - v976.Transparency)
            end
        end

        function v976:RunChanged()
            if v974.Disabled then
                return
            end

            v49:SafeCallback(v976.Callback, v976.Value)
            v49:SafeCallback(v976.Changed, v976.Value)
        end

        function v976:Update()
            v976:Display()

            local v1060 = v974.Disabled == true
            v1058(v1060)

            if v1060 then
                if v984.Active then
                    v984:Close()
                end

                if v1039.Active then
                    v1039:Close()
                end
            end

            v976:RunChanged()
        end

        function v976:OnChanged(v1061)
            v976.Changed = v1061
        end

        function v976:SetValue(v1062, v1063)
            if typeof(v1062) == "Color3" then
                v976:SetValueRGB(v1062, v1063)
                return
            end

            local v1064 = Color3.fromHSV(v1062[1], v1062[2], v1062[3])
            v976.Transparency = v973.Transparency and v1063 or 0
            v976:SetHSVFromRGB(v1064)
            v976:Update()
        end

        function v976:SetValueRGB(v1065, v1066)
            v976.Transparency = v973.Transparency and v1066 or 0
            v976:SetHSVFromRGB(v1065)
            v976:Update()
        end

        table.insert(v976.Connections, v977.MouseButton1Click:Connect(function()
            if v974.Disabled then
                return
            end

            v984:Toggle()
        end))

        table.insert(v976.Connections, v977.MouseButton2Click:Connect(function()
            if v974.Disabled then
                return
            end

            v1039:Toggle()
        end))

        table.insert(v976.Connections, v997.InputBegan:Connect(function(v1067: InputObject)
            while v80(v1067) and not v976.Destroyed do
                local v1068 = v997.AbsolutePosition.X
                local v1069 = v1068 + v997.AbsoluteSize.X
                local v1070 = math.clamp(v17.X, v1068, v1069)

                local v1071 = v997.AbsolutePosition.Y
                local v1072 = v1071 + v997.AbsoluteSize.Y
                local v1073 = math.clamp(v17.Y, v1071, v1072)

                local v1074 = v976.Sat
                local v1075 = v976.Vib
                v976.Sat = (v1070 - v1068) / (v1069 - v1068)
                v976.Vib = 1 - ((v1073 - v1071) / (v1072 - v1071))

                if v976.Sat ~= v1074 or v976.Vib ~= v1075 then
                    v976:Update()
                end

                v6.RenderStepped:Wait()
            end
        end))

        table.insert(v976.Connections, v999.InputBegan:Connect(function(v1076: InputObject)
            while v80(v1076) and not v976.Destroyed do
                local v1077 = v999.AbsolutePosition.Y
                local v1078 = v1077 + v999.AbsoluteSize.Y
                local v1079 = math.clamp(v17.Y, v1077, v1078)

                local v1080 = v976.Hue
                v976.Hue = (v1079 - v1077) / (v1078 - v1077)

                if v976.Hue ~= v1080 then
                    v976:Update()
                end

                v6.RenderStepped:Wait()
            end
        end))

        if v1001 then
            table.insert(v976.Connections, v1001.InputBegan:Connect(function(v1081: InputObject)
                while v80(v1081) and not v976.Destroyed do
                    local v1082 = v1001.AbsolutePosition.Y
                    local v1083 = v1001.AbsolutePosition.Y + v1001.AbsoluteSize.Y
                    local v1084 = math.clamp(v17.Y, v1082, v1083)

                    local v1085 = v976.Transparency
                    v976.Transparency = (v1084 - v1082) / (v1083 - v1082)

                    if v976.Transparency ~= v1085 then
                        v976:Update()
                    end

                    v6.RenderStepped:Wait()
                end
            end))
        end

        table.insert(v976.Connections, v1035.FocusLost:Connect(function(v1086)
            if not v1086 then
                return
            end

            local v1087, v1088 = pcall(Color3.fromHex, v1035.Text)
            if v1087 and typeof(v1088) == "Color3" then
                v976.Hue, v976.Sat, v976.Vib = v1088:ToHSV()
            end

            v976:Update()
        end))

        table.insert(v976.Connections, v1037.FocusLost:Connect(function(v1089)
            if not v1089 then
                return
            end

            local v1090, v1091, v1092 = v1037.Text:match("(%d+),%s*(%d+),%s*(%d+)")
            if v1090 and v1091 and v1092 then
                v976:SetHSVFromRGB(Color3.fromRGB(v1090, v1091, v1092))
            end

            v976:Update()
        end))

        for v1093, v1094 in {
            { v1035, v1036 },
            { v1037, v1038 }
        } do
            local v1095, v1096 = v1094[1], v1094[2]

            table.insert(v976.Connections, v1095.Focused:Connect(function()
                v49.Registry[v1096].Color = "AccentColor"
                v11:Create(v1096, v49.TweenInfo, {
                    Color = v49.Scheme.AccentColor,
                }):Play()
            end))

            table.insert(v976.Connections, v1095.FocusLost:Connect(function()
                v49.Registry[v1096].Color = "OutlineColor"
                v11:Create(v1096, v49.TweenInfo, {
                    Color = v49.Scheme.OutlineColor,
                }):Play()
            end))
        end

        v976:Update()

        if not v974.Addons then
            v974.Addons = {}
        end

        table.insert(v974.Addons, v976)

        v976.Default = v976.Value

        function v976:Destroy()
            v976.Destroyed = true

            if v976.Connections then
                for v1097, v1098 in v976.Connections do
                    v1098:Disconnect()
                end
            end

            if v984 then
                v984:Destroy()
            end

            if v1004 then
                v1004:Destroy()
            end

            if v1039 then
                v1039:Destroy()
            end

            if v977 then
                v977:Destroy()
            end

            if v974 and v974.Addons then
                local v1099 = table.find(v974.Addons, v976)

                if v1099 then
                    table.remove(v974.Addons, v1099)
                end
            end

            v21[v972] = nil
        end

        v21[v972] = v976

        return self
    end

    function v816:AddSettings(v1100)
        if self.Destroyed then return nil end

        local v1101 = self
        if v1101.Settings and not v1101.Settings.Destroyed then
            return v1101.Settings
        end

        v1100 = v49:Validate(v1100, v50.Settings)

        local v1102 = {
            Connections = {},
            Destroyed = false,

            Elements = {},
            DependencyBoxes = {},

            Width = v1100.Width,

            Type = "Settings",
            Parent = v1101,
        }

        local v1103 = v1101.Type == "Button" or v1101.Type == "SubButton"
        local v1104 = v1101.Type == "Input" or v1101.Type == "Dropdown"
        local v1105 = v1104 and v1101.Container or nil

        local v1106 = v342("TextButton", {
            BackgroundColor3 = "MainColor",
            Size = UDim2.fromOffset(18, 18),
            Text = "",
        })

        v342("UIStroke", {
            Color = "OutlineColor",
            Parent = v1106,
        })

        local v1107 = v342("UICorner", {
            TopLeftRadius = UDim.new(0, v49.CornerRadius / 2),
            TopRightRadius = UDim.new(0, v49.CornerRadius / 2),
            BottomRightRadius = UDim.new(0, v49.CornerRadius / 2),
            BottomLeftRadius = UDim.new(0, v49.CornerRadius / 2),
            Parent = v1106,
        }); table.insert(v49.SpecificCorners, v1107)

        v342("UIPadding", {
            PaddingBottom = UDim.new(0, 3),
            PaddingLeft = UDim.new(0, 3),
            PaddingRight = UDim.new(0, 3),
            PaddingTop = UDim.new(0, 3),
            Parent = v1106,
        })

        local v1108 = v49:CreateIcon(v417, {
            ImageColor3 = "FontColor",
            ImageTransparency = 0.5,
            Size = UDim2.fromScale(1, 1),
            Parent = v1106,
        })

        if v1103 then
            v342("UIFlexItem", {
                FlexMode = Enum.UIFlexMode.None,
                Parent = v1106,
            })

            v1106.LayoutOrder = v1101.Base.LayoutOrder + 1
            v1106.Size = UDim2.new(0, 21, 1, 0)
            v1106.Parent = v1101.Base.Parent
        elseif v1104 then
            local v1109 = v1105.Size.Y.Offset
            v1105.Size = UDim2.new(1, -(v1109 + 6), 0, v1109)

            v1106.AnchorPoint = Vector2.new(1, 1)
            v1106.Position = UDim2.fromScale(1, 1)
            v1106.Size = UDim2.fromOffset(v1109, v1109)
            v1106.Parent = v1101.Holder
        else
            v1106.Size = UDim2.fromOffset(21, 21)
            v1106.Parent = v1101.TextLabel
        end

        local function v1110()
            if typeof(v1102.Width) == "number" then
                return UDim2.fromOffset(v1102.Width, 0)
            end

            if not v49.WindowContainer then
                return UDim2.fromOffset(200, 0)
            end

            local v1111 = (v49.WindowContainer.AbsoluteSize.X / v49.DPIScale - 12) / 2 - 7
            return UDim2.fromOffset(math.floor(v1111), 0)
        end

        local v1112; v1112 = v49:AddContextMenu(v1106, v1110, function()
            return { 0.5, v1106.AbsoluteSize.Y + 1.5 }
        end, 1, function(v1113: boolean)
            local v1114 = UDim.new(0, v49.CornerRadius / 2)
            local v1115 = UDim.new(0, 0)

            v1107.TopLeftRadius = v1114
            v1107.TopRightRadius = v1114
            v1107.BottomRightRadius = v1113 and v1115 or v1114
            v1107.BottomLeftRadius = v1113 and v1115 or v1114

            local v1116 = v1112 and v1112.Corner
            if v1116 then
                v1116.TopLeftRadius = v1115
                v1116.TopRightRadius = v1114
                v1116.BottomRightRadius = v1114
                v1116.BottomLeftRadius = v1114
            end

            if v1101.Disabled then
                return
            end

            v358(v1108, { ImageTransparency = v1113 and 0 or 0.5 })
        end, false, "no_top_left")
        v1102.Menu = v1112

        local v1117 = v342("Frame", {
            AutomaticSize = Enum.AutomaticSize.Y,
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 0),
            Parent = v1112.Menu,
        })
        v342("UIListLayout", {
            Padding = UDim.new(0, 8),
            Parent = v1117,
        })
        v342("UIPadding", {
            PaddingBottom = UDim.new(0, 7),
            PaddingLeft = UDim.new(0, 7),
            PaddingRight = UDim.new(0, 7),
            PaddingTop = UDim.new(0, 7),
            Parent = v1117,
        })

        v1102.Holder = v1117
        v1102.Container = v1117
        v1102.Gear = v1106

        function v1102:Resize() end

        function v1102:SetWidth(v1118: number?)
            if v1118 ~= nil then
                assert(typeof(v1118) == "number", "Width must be a number or nil")
                assert(v1118 >= 0, "Width must be higher than 0")
            end

            v1102.Width = v1118
            v1112:SetSize(v1110)
        end

        function v1102:Open()
            if v1101.Disabled then
                return
            end

            v1112:Open()
        end

        function v1102:Close()
            if not v1112.Active then
                return
            end

            v745(v1112)

            v1112:Close()
        end

        function v1102:Toggle()
            if v1112.Active then
                v1102:Close()
            else
                v1102:Open()
            end
        end

        function v1102:Update()
            local v1119 = v1101.Disabled == true

            v1106.Active = not v1119
            v1106.BackgroundColor3 = v1119 and v49.Scheme.BackgroundColor or v49.Scheme.MainColor
            v49.Registry[v1106].BackgroundColor3 = v1119 and "BackgroundColor" or "MainColor"
            v358(v1108, { ImageTransparency = v1119 and 0.8 or (v1112.Active and 0 or 0.5) })

            if v1119 then
                v1102:Close()
            end
        end

        table.insert(v1102.Connections, v1106.MouseButton1Click:Connect(function()
            v1102:Toggle()
        end))

        table.insert(v1102.Connections, v1106.MouseEnter:Connect(function()
            if v1101.Disabled then
                return
            end

            v361(v1108, { ImageTransparency = 0 })
        end))

        table.insert(v1102.Connections, v1106.MouseLeave:Connect(function()
            if v1101.Disabled then
                return
            end

            v361(v1108, { ImageTransparency = v1112.Active and 0 or 0.5 })
        end))

        setmetatable(v1102, v815)

        function v1102:Destroy()
            v1102.Destroyed = true

            for v1120, v1121 in v1102.Connections do
                v1121:Disconnect()
            end

            for v1122 = #v1102.Elements, 1, -1 do
                local v1123 = v1102.Elements[v1122]
                if v1123 and v1123.Destroy then
                    v1123:Destroy()
                end
            end

            for v1124 = #v1102.DependencyBoxes, 1, -1 do
                local v1125 = v1102.DependencyBoxes[v1124]
                if v1125 and v1125.Destroy then
                    v1125:Destroy()
                end
            end

            v1112:Destroy()

            if v1105 and v1105.Parent then
                v1105.Size = UDim2.new(1, 0, 0, v1105.Size.Y.Offset)
            end

            if v1106 then
                v1106:Destroy()
            end

            if v1101.Addons then
                local v1126 = table.find(v1101.Addons, v1102)
                if v1126 then
                    table.remove(v1101.Addons, v1126)
                end
            end

            if v1101.Settings == v1102 then
                v1101.Settings = nil
            end
        end

        if not v1101.Addons then
            v1101.Addons = {}
        end

        table.insert(v1101.Addons, v1102)
        v1101.Settings = v1102

        v1102:Update()

        return v1102
    end

    v814.__index = v816
    v814.__namecall = function(v1127, v1128, ...)
        return v816[v1128](v1127, ...)
    end
end

do
    local v1129 = {}

    function v1129:AddDivider(...)
        if self.Destroyed then return nil end

        local v1130 = select(1, ...)
        local v1131
        local v1132 = 0
        local v1133 = 0

        if typeof(v1130) == "table" then
            v1131 = v1130.Text
            v1132 = v1130.MarginTop or v1130.Margin or 0
            v1133 = v1130.MarginBottom or v1130.Margin or 0
        elseif typeof(v1130) == "string" then
            v1131 = v1130
        end

        local v1134 = self
        local v1135 = v1134.Container

        local v1136 = v342("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 6 + v1132 + v1133),
            Parent = v1135,
        })

        local v1137 = v342("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 1, 0),
            Parent = v1136,
        })

        v342("UIPadding", {
            PaddingTop = UDim.new(0, v1132),
            PaddingBottom = UDim.new(0, v1133),
            Parent = v1136,
        })

        if v1131 then
            local v1138 = v342("TextLabel", {
                AutomaticSize = Enum.AutomaticSize.X,
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(1, 1),
                Text = v1131,
                TextSize = 14,
                TextTransparency = 0.5,
                TextXAlignment = Enum.TextXAlignment.Center,
                Parent = v1137,
            })

            local v1139, v1140 = v49:GetTextBounds(v1131, v1138.FontFace, v1138.TextSize, v1138.AbsoluteSize.X / v49.DPIScale)
            local v1141 = v1139 // 2 + 10

            v342("Frame", {
                AnchorPoint = Vector2.new(0, 0.5),
                BackgroundColor3 = "MainColor",
                BorderColor3 = "OutlineColor",
                BorderSizePixel = 1,
                Position = UDim2.fromScale(0, 0.5),
                Size = UDim2.new(0.5, -v1141, 0, 2),
                Parent = v1137,
            })
            v342("Frame", {
                AnchorPoint = Vector2.new(1, 0.5),
                BackgroundColor3 = "MainColor",
                BorderColor3 = "OutlineColor",
                BorderSizePixel = 1,
                Position = UDim2.fromScale(1, 0.5),
                Size = UDim2.new(0.5, -v1141, 0, 2),
                Parent = v1137,
            })
        else
            v342("Frame", {
                AnchorPoint = Vector2.new(0, 0.5),
                BackgroundColor3 = "MainColor",
                BorderColor3 = "OutlineColor",
                BorderSizePixel = 1,
                Position = UDim2.fromScale(0, 0.5),
                Size = UDim2.new(1, 0, 0, 2),
                Parent = v1137,
            })
        end

        v1134:Resize()

        local v1142 = {
            Connections = {},
            Destroyed = false,

            Holder = v1136,
            Text = v1131,
            MarginTop = v1132,
            MarginBottom = v1133,
            Type = "Divider",

            Parent = v1134,
        }

        function v1142:SetVisible(v1143)
            v1136.Visible = v1143 == true
            v1134:Resize()
        end

        function v1142:Destroy()
            v1142.Destroyed = true

            if v1142.Connections then
                for v1144, v1145 in v1142.Connections do
                    v1145:Disconnect()
                end
            end

            if v1136 then
                v1136:Destroy()
            end

            local v1146 = table.find(v1134.Elements, v1142)
            if v1146 then
                table.remove(v1134.Elements, v1146)
            end

            v1134:Resize()
        end

        table.insert(v1134.Elements, v1142)
        return v1142
    end

    function v1129:AddLabel(...)
        if self.Destroyed then return nil end

        local v1147 = {}
        local v1148 = {}

        local v1149 = select(1, ...)
        local v1150 = select(2, ...)

        if typeof(v1149) == "table" or typeof(v1150) == "table" then
            local v1151 = typeof(v1149) == "table" and v1149 or v1150

            v1147.Text = v1151.Text or ""
            v1147.DoesWrap = v1151.DoesWrap or false
            v1147.Size = v1151.Size or 14
            v1147.Visible = if typeof(v1151.Visible) == "boolean" then v1151.Visible else true
            v1147.Idx = typeof(v1150) == "table" and v1149 or nil
        else
            v1147.Text = v1149 or ""
            v1147.DoesWrap = v1150 or false
            v1147.Size = 14
            v1147.Visible = true
            v1147.Idx = select(3, ...) or nil
        end

        local v1152 = self
        local v1153 = v1152.Container

        local v1154 = {
            Connections = {},
            Destroyed = false,

            Text = v1147.Text,
            DoesWrap = v1147.DoesWrap,

            Addons = v1148,

            Visible = v1147.Visible,
            Type = "Label",

            Parent = v1152,
        }

        local v1155 = v342("TextLabel", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 18),
            Text = v1154.Text,
            TextSize = v1147.Size,
            TextWrapped = v1154.DoesWrap,
            TextXAlignment = v1152.IsKeyTab and Enum.TextXAlignment.Center or Enum.TextXAlignment.Left,
            Visible = v1154.Visible,
            Parent = v1153,
        })

        function v1154:Display()
            if not v1154.DoesWrap then
                return
            end

            local v1156 = v1155.AbsoluteSize.X / v49.DPIScale
            if v1156 <= 0 then return end

            local v1157, v1158 = v49:GetTextBounds(v1154.Text, v1155.FontFace, v1155.TextSize, v1156)
            v1155.Size = UDim2.new(1, 0, 0, v1158 + 4)
        end

        function v1154:SetVisible(v1159: boolean)
            v1154.Visible = v1159

            v1155.Visible = v1154.Visible
            v1152:Resize()
        end

        function v1154:SetText(v1160: string)
            v1154.Text = v1160
            v1155.Text = v1160

            v1154:Display()
            v1152:Resize()
        end

        if v1154.DoesWrap then
            v1154:Display()

            local v1161 = v1155.AbsoluteSize
            table.insert(v1154.Connections, v1155:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
                if v1155.AbsoluteSize == v1161 then
                    return
                end

                v1154:Display()
                v1161 = v1155.AbsoluteSize

                v1152:Resize()
            end))
        else
            v342("UIListLayout", {
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Right,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                Padding = UDim.new(0, 6),
                Parent = v1155,
            })
        end

        v1152:Resize()

        v1154.TextLabel = v1155
        v1154.Container = v1153
        if not v1147.DoesWrap then
            setmetatable(v1154, v814)
        end

        v1154.Holder = v1155
        table.insert(v1152.Elements, v1154)

        if v1147.Idx then
            v18[v1147.Idx] = v1154
        else
            table.insert(v18, v1154)
        end

        function v1154:Destroy()
            v1154.Destroyed = true

            if v1154.Connections then
                for v1162, v1163 in v1154.Connections do
                    v1163:Disconnect()
                end
            end

            if v1154.Addons then
                for v1164 = #v1154.Addons, 1, -1 do
                    local v1165 = table.remove(v1154.Addons, v1164)
                    if v1165 and v1165.Destroy then
                        v1165:Destroy()
                    end
                end
            end

            if v1155 then
                v1155:Destroy()
            end

            local v1166 = table.find(v1152.Elements, v1154)
            if v1166 then
                table.remove(v1152.Elements, v1166)
            end

            v1152:Resize()

            if v1147.Idx then
                v18[v1147.Idx] = nil
            else
                local v1167 = table.find(v18, v1154)

                if v1167 then
                    table.remove(v18, v1167)
                end
            end
        end

        return v1154
    end

    function v1129:AddButton(...)
        if self.Destroyed then return nil end

        local function v1168(...)
            local v1169 = {}

            local v1170 = select(1, ...)
            local v1171 = select(2, ...)

            if typeof(v1170) == "table" or typeof(v1171) == "table" then
                local v1172 = typeof(v1170) == "table" and v1170 or v1171

                v1169.Text = v1172.Text or ""
                v1169.Func = v1172.Func or v1172.Callback or function() end
                v1169.DoubleClick = v1172.DoubleClick
                v1169.Icon = v1172.Icon or v1172.IconName

                v1169.Tooltip = v1172.Tooltip
                v1169.DisabledTooltip = v1172.DisabledTooltip

                v1169.Risky = v1172.Risky or false
                v1169.Disabled = v1172.Disabled or false
                v1169.Visible = if typeof(v1172.Visible) == "boolean" then v1172.Visible else true
                v1169.Idx = typeof(v1171) == "table" and v1170 or nil
            else
                v1169.Text = v1170 or ""
                v1169.Func = v1171 or function() end
                v1169.DoubleClick = false
                v1169.Icon = nil

                v1169.Tooltip = nil
                v1169.DisabledTooltip = nil

                v1169.Risky = false
                v1169.Disabled = false
                v1169.Visible = true
                v1169.Idx = select(3, ...) or nil
            end

            return v1169
        end
        local v1173 = v1168(...)

        local v1174 = self
        local v1175 = v1174.Container

        local v1176 = {
            Connections = {},
            Destroyed = false,

            Text = v1173.Text,
            Func = v1173.Func,
            DoubleClick = v1173.DoubleClick,
            Icon = v1173.Icon,

            Tooltip = v1173.Tooltip,
            DisabledTooltip = v1173.DisabledTooltip,
            TooltipTable = nil,

            Risky = v1173.Risky,
            Disabled = v1173.Disabled,
            Visible = v1173.Visible,
            Locked = false,

            Base = nil,
            Stroke = nil,
            Content = nil,
            Label = nil,
            IconImage = nil,

            Addons = {},

            Tween = nil,
            Type = "Button",

            Parent = v1174,
        }

        local v1177 = v342("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 21),
            Parent = v1175,
        })

        v342("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalFlex = Enum.UIFlexAlignment.Fill,
            Padding = UDim.new(0, 6),
            Parent = v1177,
        })

        local function v1178(v1179, v1180)
            local v1181 = v1179.Content
            if not v1181 then
                return
            end

            local v1182 = v49:GetCustomIcon(v1180)
            if v1182 then
                v1179.IconImage = if v1179.IconImage then v49:ApplyIcon(v1179.IconImage, v1182) else v49:CreateIcon(v1182, {
                    LayoutOrder = 0,
                    Size = UDim2.fromOffset(14, 14),
                    Parent = v1181,
                })

                v1179.IconImage.Visible = true
                v358(v1179.IconImage, {
                    ImageColor3 = if v1179.Risky then "RedColor" elseif v1182.Custom then "WhiteColor" else "FontColor",
                    ImageTransparency = v1179.Disabled and 0.8 or 0.4,
                })
            elseif v1179.IconImage then
                v1179.IconImage.Visible = false
            end
        end

        local function v1183(v1184)
            local v1185 = v342("TextButton", {
                Active = not v1184.Disabled,
                BackgroundColor3 = v1184.Disabled and "BackgroundColor" or "MainColor",
                LayoutOrder = v1184.Type == "SubButton" and 2 or 0,
                Size = UDim2.fromScale(1, 1),
                Text = "",
                Visible = v1184.Visible,
                Parent = v1177,
            })

            local v1186 = v342("UIStroke", {
                Color = "OutlineColor",
                Transparency = v1184.Disabled and 0.5 or 0,
                Parent = v1185,
            })

            table.insert(
                v49.Corners,
                v342("UICorner", {
                    CornerRadius = UDim.new(0, v49.CornerRadius / 2),
                    Parent = v1185,
                })
            )

            local v1187 = v342("Frame", {
                AnchorPoint = Vector2.new(0.5, 0.5),
                AutomaticSize = Enum.AutomaticSize.X,
                BackgroundTransparency = 1,
                Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.fromOffset(0, 16),
                Parent = v1185,
            })
            v342("UIListLayout", {
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                Padding = UDim.new(0, 6),
                Parent = v1187,
            })
            v342("UIPadding", {
                PaddingLeft = UDim.new(0, 8),
                PaddingRight = UDim.new(0, 8),
                Parent = v1187,
            })

            v1184.Content = v1187
            v1184.Label = v342("TextLabel", {
                AutomaticSize = Enum.AutomaticSize.X,
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                Size = UDim2.fromOffset(0, 16),
                Text = v1184.Text,
                TextSize = 14,
                TextTransparency = v1184.Disabled and 0.8 or 0.4,
                Visible = v1184.Text ~= "",
                Parent = v1187,
            })

            if v1184.Risky then
                v1184.Label.TextColor3 = v49.Scheme.RedColor
                v49.Registry[v1184.Label].TextColor3 = "RedColor"
            end

            v1178(v1184, v1184.Icon)

            return v1185, v1186
        end

        local function v1188(v1189)
            table.insert(v1189.Connections, v1189.Base.MouseEnter:Connect(function()
                if v1189.Disabled then
                    return
                end

                v1189.Tween = v11:Create(v1189.Label, v49.TweenInfo, {
                    TextTransparency = 0,
                })
                v1189.Tween:Play()

                if v1189.IconImage and v1189.IconImage.Visible then
                    v361(v1189.IconImage, { ImageTransparency = 0 })
                end
            end))
            table.insert(v1189.Connections, v1189.Base.MouseLeave:Connect(function()
                if v1189.Disabled then
                    return
                end

                v1189.Tween = v11:Create(v1189.Label, v49.TweenInfo, {
                    TextTransparency = 0.4,
                })
                v1189.Tween:Play()

                if v1189.IconImage and v1189.IconImage.Visible then
                    v361(v1189.IconImage, { ImageTransparency = 0.4 })
                end
            end))

            table.insert(v1189.Connections, v1189.Base.MouseButton1Click:Connect(function()
                if v1189.Disabled or v1189.Locked then
                    return
                end

                if v1189.DoubleClick then
                    v1189.Locked = true

                    local v1190 = false
                    if v1189.IconImage then
                        v1190 = v1189.IconImage.Visible
                        v1189.IconImage.Visible = false
                    end

                    v1189.Label.Text = "Are you sure?"
                    v1189.Label.Visible = true
                    v1189.Label.TextColor3 = v49.Scheme.AccentColor
                    v49.Registry[v1189.Label].TextColor3 = "AccentColor"

                    local v1191 = v65(v1189.Base.MouseButton1Click, 0.5)

                    v1189.Label.Text = v1189.Text
                    v1189.Label.Visible = v1189.Text ~= ""
                    v1189.Label.TextColor3 = v1189.Risky and v49.Scheme.RedColor or v49.Scheme.FontColor
                    v49.Registry[v1189.Label].TextColor3 = v1189.Risky and "RedColor" or "FontColor"

                    if v1189.IconImage then
                        v1189.IconImage.Visible = v1190
                    end

                    if v1191 then
                        v49:SafeCallback(v1189.Func)
                    end

                    v6.RenderStepped:Wait()
                    v1189.Locked = false
                    return
                end

                v49:SafeCallback(v1189.Func)
            end))
        end

        v1176.Base, v1176.Stroke = v1183(v1176)
        v1188(v1176)

        function v1176:AddButton(...)
            local v1192 = v1168(...)

            local v1193 = {
                Connections = {},
                Destroyed = false,

                Text = v1192.Text,
                Func = v1192.Func,
                DoubleClick = v1192.DoubleClick,
                Icon = v1192.Icon,

                Tooltip = v1192.Tooltip,
                DisabledTooltip = v1192.DisabledTooltip,
                TooltipTable = nil,

                Risky = v1192.Risky,
                Disabled = v1192.Disabled,
                Visible = v1192.Visible,
                Locked = false,

                Base = nil,
                Stroke = nil,
                Content = nil,
                Label = nil,
                IconImage = nil,

                Addons = {},

                Tween = nil,
                Type = "SubButton",
            }

            v1176.SubButton = v1193
            v1193.Base, v1193.Stroke = v1183(v1193)
            v1188(v1193)

            function v1193:UpdateColors()
                if v49.Unloaded then
                    return
                end

                v98(v1193.Tween)

                v1193.Base.BackgroundColor3 = v1193.Disabled and v49.Scheme.BackgroundColor or v49.Scheme.MainColor
                v1193.Label.TextTransparency = v1193.Disabled and 0.8 or 0.4
                v1193.Stroke.Transparency = v1193.Disabled and 0.5 or 0

                if v1193.IconImage and v1193.IconImage.Visible then
                    v358(v1193.IconImage, { ImageTransparency = v1193.Disabled and 0.8 or 0.4 })
                end

                v49.Registry[v1193.Base].BackgroundColor3 = v1193.Disabled and "BackgroundColor"
                    or "MainColor"
            end

            function v1193:SetDisabled(v1194: boolean)
                v1193.Disabled = v1194

                if v1193.TooltipTable then
                    v1193.TooltipTable.Disabled = v1193.Disabled
                end

                v1193.Base.Active = not v1193.Disabled
                v1193:UpdateColors()
                v49:UpdateAddons(v1193)
            end

            function v1193:SetVisible(v1195: boolean)
                v1193.Visible = v1195

                v1193.Base.Visible = v1193.Visible
                v1174:Resize()
            end

            function v1193:SetText(v1196: string)
                v1193.Text = v1196
                v1193.Label.Text = v1196
                v1193.Label.Visible = v1196 ~= ""
            end

            function v1193:SetIcon(v1197: string?)
                v1193.Icon = v1197
                v1178(v1193, v1197)
            end

            if typeof(v1193.Tooltip) == "string" or typeof(v1193.DisabledTooltip) == "string" then
                v1193.TooltipTable =
                    v49:AddTooltip(v1193.Tooltip, v1193.DisabledTooltip, v1193.Base)
                v1193.TooltipTable.Disabled = v1193.Disabled
            end

            v1193:UpdateColors()

            if v1192.Idx then
                v19[v1192.Idx] = v1193
            else
                table.insert(v19, v1193)
            end

            v1193.AddKeyPicker = v814.__index.AddKeyPicker
            v1193.AddSettings = v814.__index.AddSettings

            function v1193:Destroy()
                v1193.Destroyed = true

                if v1193.Connections then
                    for v1198, v1199 in v1193.Connections do
                        v1199:Disconnect()
                    end
                end

                if v1193.Addons then
                    for v1200 = #v1193.Addons, 1, -1 do
                        local v1201 = table.remove(v1193.Addons, v1200)
                        if v1201 and v1201.Destroy then
                            v1201:Destroy()
                        end
                    end
                end

                if v1193.TooltipTable then
                    v1193.TooltipTable:Destroy()
                end

                if v1193.Tween then
                    v1193.Tween:Destroy()
                end

                if v1193.Base then
                    v1193.Base:Destroy()
                end

                if v1192.Idx then
                    v19[v1192.Idx] = nil
                else
                    local v1202 = table.find(v19, v1193)

                    if v1202 then
                        table.remove(v19, v1202)
                    end
                end
            end

            return v1193
        end

        function v1176:UpdateColors()
            if v49.Unloaded then
                return
            end

            v98(v1176.Tween)

            v1176.Base.BackgroundColor3 = v1176.Disabled and v49.Scheme.BackgroundColor or v49.Scheme.MainColor
            v1176.Label.TextTransparency = v1176.Disabled and 0.8 or 0.4
            v1176.Stroke.Transparency = v1176.Disabled and 0.5 or 0

            if v1176.IconImage and v1176.IconImage.Visible then
                v358(v1176.IconImage, { ImageTransparency = v1176.Disabled and 0.8 or 0.4 })
            end

            v49.Registry[v1176.Base].BackgroundColor3 = v1176.Disabled and "BackgroundColor" or "MainColor"
        end

        function v1176:SetDisabled(v1203: boolean)
            v1176.Disabled = v1203

            if v1176.TooltipTable then
                v1176.TooltipTable.Disabled = v1176.Disabled
            end

            v1176.Base.Active = not v1176.Disabled
            v1176:UpdateColors()
            v49:UpdateAddons(v1176)
        end

        function v1176:SetVisible(v1204: boolean)
            v1176.Visible = v1204

            v1177.Visible = v1176.Visible
            v1174:Resize()
        end

        function v1176:SetText(v1205: string)
            v1176.Text = v1205
            v1176.Label.Text = v1205
            v1176.Label.Visible = v1205 ~= ""
        end

        function v1176:SetIcon(v1206: string?)
            v1176.Icon = v1206
            v1178(v1176, v1206)
        end

        if typeof(v1176.Tooltip) == "string" or typeof(v1176.DisabledTooltip) == "string" then
            v1176.TooltipTable = v49:AddTooltip(v1176.Tooltip, v1176.DisabledTooltip, v1176.Base)
            v1176.TooltipTable.Disabled = v1176.Disabled
        end

        v1176:UpdateColors()
        v1174:Resize()

        v1176.Holder = v1177
        table.insert(v1174.Elements, v1176)

        if v1173.Idx then
            v19[v1173.Idx] = v1176
        else
            table.insert(v19, v1176)
        end

        v1176.AddKeyPicker = v814.__index.AddKeyPicker
        v1176.AddSettings = v814.__index.AddSettings

        function v1176:Destroy()
            v1176.Destroyed = true

            if v1176.Connections then
                for v1207, v1208 in v1176.Connections do
                    v1208:Disconnect()
                end
            end

            if v1176.Addons then
                for v1209 = #v1176.Addons, 1, -1 do
                    local v1210 = table.remove(v1176.Addons, v1209)
                    if v1210 and v1210.Destroy then
                        v1210:Destroy()
                    end
                end
            end

            if v1176.TooltipTable then
                v1176.TooltipTable:Destroy()
            end

            if v1176.Tween then
                v1176.Tween:Destroy()
            end

            if v1176.SubButton then
                v1176.SubButton:Destroy()
            end

            if v1177 then
                v1177:Destroy()
            end

            local v1211 = table.find(v1174.Elements, v1176)
            if v1211 then
                table.remove(v1174.Elements, v1211)
            end

            v1174:Resize()

            if v1173.Idx then
                v19[v1173.Idx] = nil
            else
                local v1212 = table.find(v19, v1176)

                if v1212 then
                    table.remove(v19, v1212)
                end
            end
        end

        return v1176
    end

    function v1129:AddCheckbox(v1213, v1214)
        if self.Destroyed then return nil end

        v1214 = v49:Validate(v1214, v50.Toggle)

        local v1215 = self
        local v1216 = v1215.Container

        local v1217 = {
            Connections = {},
            Destroyed = false,

            Text = v1214.Text,
            Value = v1214.Default,

            Tooltip = v1214.Tooltip,
            DisabledTooltip = v1214.DisabledTooltip,
            TooltipTable = nil,

            Callback = v1214.Callback,
            Changed = v1214.Changed,

            Risky = v1214.Risky,
            Disabled = v1214.Disabled,
            Visible = v1214.Visible,

            Addons = {},
            AnyKeyPickerPicking = false,

            Variant = "Checkbox",
            Type = "Toggle",

            Parent = v1215,
        }

        local v1218 = v342("TextButton", {
            Active = not v1217.Disabled,
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 18),
            Text = "",
            Visible = v1217.Visible,
            Parent = v1216,
        })

        local v1219 = v342("TextLabel", {
            BackgroundTransparency = 1,
            Position = UDim2.fromOffset(26, 0),
            Size = UDim2.new(1, -26, 1, 0),
            Text = v1217.Text,
            TextSize = 14,
            TextTransparency = 0.4,
            TextXAlignment = Enum.TextXAlignment.Left,
            Parent = v1218,
        })

        v342("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Right,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            Padding = UDim.new(0, 6),
            Parent = v1219,
        })

        local v1220 = v342("Frame", {
            BackgroundColor3 = "MainColor",
            Size = UDim2.fromScale(1, 1),
            SizeConstraint = Enum.SizeConstraint.RelativeYY,
            Parent = v1218,
        })
        table.insert(
            v49.Corners,
            v342("UICorner", {
                CornerRadius = UDim.new(0, v49.CornerRadius / 2),
                Parent = v1220,
            })
        )

        local v1221 = v342("UIStroke", {
            Color = "OutlineColor",
            Parent = v1220,
        })

        local v1222 = v49:CreateIcon(v410, {
            ImageColor3 = "FontColor",
            ImageTransparency = 1,
            Position = UDim2.fromOffset(2, 2),
            Size = UDim2.new(1, -4, 1, -4),
            Parent = v1220,
        })

        function v1217:UpdateColors()
            v1217:Display()
        end

        function v1217:Display()
            if v49.Unloaded then
                return
            end

            v1221.Transparency = v1217.Disabled and 0.5 or 0

            if v1217.Disabled then
                v1219.TextTransparency = 0.8
                v358(v1222, { ImageTransparency = v1217.Value and 0.8 or 1 })

                v1220.BackgroundColor3 = v49.Scheme.BackgroundColor
                v49.Registry[v1220].BackgroundColor3 = "BackgroundColor"

                return
            end

            v11:Create(v1219, v49.TweenInfo, {
                TextTransparency = v1217.Value and 0 or 0.4,
            }):Play()
            v361(v1222, { ImageTransparency = v1217.Value and 0 or 1 })

            v1220.BackgroundColor3 = v49.Scheme.MainColor
            v49.Registry[v1220].BackgroundColor3 = "MainColor"
        end

        function v1217:OnChanged(v1223)
            v1217.Changed = v1223
        end

        function v1217:RunChanged()
            if v1217.Disabled then
                return
            end

            v49:SafeCallback(v1217.Callback, v1217.Value)
            v49:SafeCallback(v1217.Changed, v1217.Value)
        end

        function v1217:SetValue(v1224)
            v1217.Value = v1224
            v1217:Display()

            for v1225, v1226 in v1217.Addons do
                if v1226.Type == "KeyPicker" and v1226.SyncToggleState then
                    v1226.Toggled = v1217.Value
                    v1226:Update()
                end
            end

            if not v1217.Disabled then
                v49:UpdateDependencyBoxes()
            end

            if not v1217.AnyKeyPickerPicking then
                v1217:RunChanged()
            end
        end

        function v1217:SetDisabled(v1227: boolean)
            v1217.Disabled = v1227

            if v1217.TooltipTable then
                v1217.TooltipTable.Disabled = v1217.Disabled
            end

            v49:UpdateAddons(v1217)

            v1218.Active = not v1217.Disabled
            v1217:Display()

            v49:UpdateDependencyBoxes()
        end

        function v1217:SetVisible(v1228: boolean)
            v1217.Visible = v1228

            v1218.Visible = v1217.Visible
            v1215:Resize()
        end

        function v1217:SetText(v1229: string)
            v1217.Text = v1229
            v1219.Text = v1229
        end

        table.insert(v1217.Connections, v1218.MouseButton1Click:Connect(function()
            if v1217.Disabled then
                return
            end

            v1217:SetValue(not v1217.Value)
        end))

        if typeof(v1217.Tooltip) == "string" or typeof(v1217.DisabledTooltip) == "string" then
            v1217.TooltipTable = v49:AddTooltip(v1217.Tooltip, v1217.DisabledTooltip, v1218)
            v1217.TooltipTable.Disabled = v1217.Disabled
        end

        if v1217.Risky then
            v1219.TextColor3 = v49.Scheme.RedColor
            v49.Registry[v1219].TextColor3 = "RedColor"
        end

        v1217:Display()
        v1215:Resize()

        v1217.TextLabel = v1219
        v1217.Container = v1216
        setmetatable(v1217, v814)

        v1217.Holder = v1218
        table.insert(v1215.Elements, v1217)

        v1217.Default = v1217.Value

        v20[v1213] = v1217

        function v1217:Destroy()
            v1217.Destroyed = true

            if v1217.Connections then
                for v1230, v1231 in v1217.Connections do
                    v1231:Disconnect()
                end
            end

            if v1217.TooltipTable then
                v1217.TooltipTable:Destroy()
            end

            if v1218 then
                v1218:Destroy()
            end

            if v1217.Addons then
                for v1232 = #v1217.Addons, 1, -1 do
                    local v1233 = table.remove(v1217.Addons, v1232)
                    if v1233 and v1233.Destroy then
                        v1233:Destroy()
                    end
                end
            end

            local v1234 = table.find(v1215.Elements, v1217)
            if v1234 then
                table.remove(v1215.Elements, v1234)
            end

            v1215:Resize()
            v20[v1213] = nil
        end

        return v1217
    end

    function v1129:AddToggle(v1235, v1236)
        if self.Destroyed then return nil end

        if v49.ForceCheckbox then
            return v1129.AddCheckbox(self, v1235, v1236)
        end

        v1236 = v49:Validate(v1236, v50.Toggle)

        local v1237 = self
        local v1238 = v1237.Container

        local v1239 = {
            Connections = {},
            Destroyed = false,

            Text = v1236.Text,
            Value = v1236.Default,

            Tooltip = v1236.Tooltip,
            DisabledTooltip = v1236.DisabledTooltip,
            TooltipTable = nil,

            Callback = v1236.Callback,
            Changed = v1236.Changed,

            Risky = v1236.Risky,
            Disabled = v1236.Disabled,
            Visible = v1236.Visible,

            Addons = {},
            AnyKeyPickerPicking = false,

            Variant = "Switch",
            Type = "Toggle",

            Parent = v1237,
        }

        local v1240 = v342("TextButton", {
            Active = not v1239.Disabled,
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 18),
            Text = "",
            Visible = v1239.Visible,
            Parent = v1238,
        })

        local v1241 = v342("TextLabel", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, -38, 1, 0),
            Text = v1239.Text,
            TextSize = 14,
            TextTransparency = 0.4,
            TextXAlignment = Enum.TextXAlignment.Left,
            Parent = v1240,
        })

        v342("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Right,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            Padding = UDim.new(0, 6),
            Parent = v1241,
        })

        local v1242 = v342("Frame", {
            AnchorPoint = Vector2.new(1, 0),
            BackgroundColor3 = "MainColor",
            Position = UDim2.fromScale(1, 0),
            Size = UDim2.fromOffset(32, 18),
            Parent = v1240,
        })
        v342("UICorner", {
            CornerRadius = UDim.new(1, 0),
            Parent = v1242,
        })
        v342("UIPadding", {
            PaddingBottom = UDim.new(0, 2),
            PaddingLeft = UDim.new(0, 2),
            PaddingRight = UDim.new(0, 2),
            PaddingTop = UDim.new(0, 2),
            Parent = v1242,
        })
        local v1243 = v342("UIStroke", {
            Color = "OutlineColor",
            Parent = v1242,
        })

        local v1244 = v342("Frame", {
            BackgroundColor3 = "FontColor",
            Size = UDim2.fromScale(1, 1),
            SizeConstraint = Enum.SizeConstraint.RelativeYY,
            Parent = v1242,
        })
        v342("UICorner", {
            CornerRadius = UDim.new(1, 0),
            Parent = v1244,
        })

        function v1239:UpdateColors()
            v1239:Display()
        end

        function v1239:Display()
            if v49.Unloaded then
                return
            end

            local v1245 = v1239.Value and 1 or 0

            v1242.BackgroundTransparency = v1239.Disabled and 0.75 or 0
            v1243.Transparency = v1239.Disabled and 0.75 or 0

            v1242.BackgroundColor3 = v1239.Value and v49.Scheme.AccentColor or v49.Scheme.MainColor
            v1243.Color = v1239.Value and v49.Scheme.AccentColor or v49.Scheme.OutlineColor

            v49.Registry[v1242].BackgroundColor3 = v1239.Value and "AccentColor" or "MainColor"
            v49.Registry[v1243].Color = v1239.Value and "AccentColor" or "OutlineColor"

            if v1239.Disabled then
                v1241.TextTransparency = 0.8
                v1244.AnchorPoint = Vector2.new(v1245, 0)
                v1244.Position = UDim2.fromScale(v1245, 0)

                v1244.BackgroundColor3 = v49:GetDarkerColor(v49.Scheme.FontColor)
                v49.Registry[v1244].BackgroundColor3 = function()
                    return v49:GetDarkerColor(v49.Scheme.FontColor)
                end

                return
            end

            v11:Create(v1241, v49.TweenInfo, {
                TextTransparency = v1239.Value and 0 or 0.4,
            }):Play()
            v11:Create(v1244, v49.TweenInfo, {
                AnchorPoint = Vector2.new(v1245, 0),
                Position = UDim2.fromScale(v1245, 0),
            }):Play()

            v1244.BackgroundColor3 = v49.Scheme.FontColor
            v49.Registry[v1244].BackgroundColor3 = "FontColor"
        end

        function v1239:OnChanged(v1246)
            v1239.Changed = v1246
        end

        function v1239:RunChanged()
            if v1239.Disabled then
                return
            end

            v49:SafeCallback(v1239.Callback, v1239.Value)
            v49:SafeCallback(v1239.Changed, v1239.Value)
        end

        function v1239:SetValue(v1247)
            v1239.Value = v1247
            v1239:Display()

            for v1248, v1249 in v1239.Addons do
                if v1249.Type == "KeyPicker" and v1249.SyncToggleState then
                    v1249.Toggled = v1239.Value
                    v1249:Update()
                end
            end

            if not v1239.Disabled then
                v49:UpdateDependencyBoxes()
            end

            if not v1239.AnyKeyPickerPicking then
                v1239:RunChanged()
            end
        end

        function v1239:SetDisabled(v1250: boolean)
            v1239.Disabled = v1250

            if v1239.TooltipTable then
                v1239.TooltipTable.Disabled = v1239.Disabled
            end

            v49:UpdateAddons(v1239)

            v1240.Active = not v1239.Disabled
            v1239:Display()

            v49:UpdateDependencyBoxes()
        end

        function v1239:SetVisible(v1251: boolean)
            v1239.Visible = v1251

            v1240.Visible = v1239.Visible
            v1237:Resize()
        end

        function v1239:SetText(v1252: string)
            v1239.Text = v1252
            v1241.Text = v1252
        end

        table.insert(v1239.Connections, v1240.MouseButton1Click:Connect(function()
            if v1239.Disabled then
                return
            end

            v1239:SetValue(not v1239.Value)
        end))

        if typeof(v1239.Tooltip) == "string" or typeof(v1239.DisabledTooltip) == "string" then
            v1239.TooltipTable = v49:AddTooltip(v1239.Tooltip, v1239.DisabledTooltip, v1240)
            v1239.TooltipTable.Disabled = v1239.Disabled
        end

        if v1239.Risky then
            v1241.TextColor3 = v49.Scheme.RedColor
            v49.Registry[v1241].TextColor3 = "RedColor"
        end

        v1239:Display()
        v1237:Resize()

        v1239.TextLabel = v1241
        v1239.Container = v1238
        setmetatable(v1239, v814)

        v1239.Holder = v1240
        table.insert(v1237.Elements, v1239)

        v1239.Default = v1239.Value

        v20[v1235] = v1239

        function v1239:Destroy()
            v1239.Destroyed = true

            if v1239.Connections then
                for v1253, v1254 in v1239.Connections do
                    v1254:Disconnect()
                end
            end

            if v1239.TooltipTable then
                v1239.TooltipTable:Destroy()
            end

            if v1240 then
                v1240:Destroy()
            end

            if v1239.Addons then
                for v1255 = #v1239.Addons, 1, -1 do
                    local v1256 = table.remove(v1239.Addons, v1255)
                    if v1256 and v1256.Destroy then
                        v1256:Destroy()
                    end
                end
            end

            local v1257 = table.find(v1237.Elements, v1239)
            if v1257 then
                table.remove(v1237.Elements, v1257)
            end

            v1237:Resize()
            v20[v1235] = nil
        end

        return v1239
    end

    function v1129:AddInput(v1258, v1259)
        if self.Destroyed then return nil end

        if typeof(v1259) == "table" and (typeof(v1259.VerifyValue) == "function" and v1259.Finished ~= true) then
            v1259.Finished = true
        end

        v1259 = v49:Validate(v1259, v50.Input)

        local v1260 = self
        local v1261 = v1260.Container

        local v1262 = {
            Connections = {},
            Destroyed = false,

            Text = v1259.Text,
            Value = v1259.Default,

            Finished = v1259.Finished,
            Numeric = v1259.Numeric,
            ClearTextOnFocus = v1259.ClearTextOnFocus,
            ClearTextOnBlur = v1259.ClearTextOnBlur,
            Placeholder = v1259.Placeholder,
            AllowEmpty = v1259.AllowEmpty,
            EmptyReset = v1259.EmptyReset,

            Tooltip = v1259.Tooltip,
            DisabledTooltip = v1259.DisabledTooltip,
            TooltipTable = nil,

            Callback = v1259.Callback,
            Changed = v1259.Changed,
            VerifyValue = v1259.VerifyValue,

            Disabled = v1259.Disabled,
            Visible = v1259.Visible,

            Addons = {},

            Holder = nil,
            Label = nil,
            Container = nil,

            Type = "Input",
        }

        local v1263 = v342("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 39),
            Visible = v1262.Visible,
            Parent = v1261,
        })

        local v1264 = v342("TextLabel", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 14),
            Text = v1262.Text,
            TextSize = 14,
            TextXAlignment = Enum.TextXAlignment.Left,
            Parent = v1263,
        })

        local v1265 = v342("TextBox", {
            AnchorPoint = Vector2.new(0, 1),
            BackgroundColor3 = "MainColor",
            ClearTextOnFocus = not v1262.Disabled and v1262.ClearTextOnFocus,
            PlaceholderText = v1262.Placeholder,
            Position = UDim2.fromScale(0, 1),
            Size = UDim2.new(1, 0, 0, 21),
            Text = v1262.Value,
            TextEditable = not v1262.Disabled,
            TextScaled = true,
            TextXAlignment = Enum.TextXAlignment.Left,
            Parent = v1263,
        })

        v342("UIPadding", {
            PaddingBottom = UDim.new(0, 3),
            PaddingLeft = UDim.new(0, 8),
            PaddingRight = UDim.new(0, 8),
            PaddingTop = UDim.new(0, 4),
            Parent = v1265,
        })

        local v1266 = v342("UIStroke", {
            Color = "OutlineColor",
            Parent = v1265,
        })

        table.insert(
            v49.Corners,
            v342("UICorner", {
                CornerRadius = UDim.new(0, v49.CornerRadius / 2),
                Parent = v1265,
            })
        )

        function v1262:UpdateColors()
            if v49.Unloaded then
                return
            end

            v1264.TextTransparency = v1262.Disabled and 0.8 or 0
            v1265.TextTransparency = v1262.Disabled and 0.8 or 0
            v1266.Transparency = v1262.Disabled and 0.5 or 0

            v1265.BackgroundColor3 = v1262.Disabled and v49.Scheme.BackgroundColor or v49.Scheme.MainColor
            v49.Registry[v1265].BackgroundColor3 = v1262.Disabled and "BackgroundColor" or "MainColor"
        end

        function v1262:OnChanged(v1267)
            v1262.Changed = v1267
        end

        function v1262:RunChanged()
            if v1262.Disabled then
                return
            end

            v49:SafeCallback(v1262.Callback, v1262.Value)
            v49:SafeCallback(v1262.Changed, v1262.Value)
        end

        function v1262:SetValue(v1268)
            if not v1262.AllowEmpty and v101(v1268) == "" then
                v1268 = v1262.EmptyReset
            end

            if v1259.MaxLength and #v1268 > v1259.MaxLength then
                v1268 = v1268:sub(1, v1259.MaxLength)
            end

            if v1262.Numeric then
                if #tostring(v1268) > 0 and not tonumber(v1268) then
                    v1268 = v1262.Value
                end
            end

            if typeof(v1259.VerifyValue) == "function" and (v1268 ~= v1262.EmptyReset and v1259.VerifyValue(v1268) ~= true) then
                v1268 = v1262.EmptyReset
            end

            v1262.Value = v1268
            v1265.Text = v1268

            v1262:RunChanged()
        end

        function v1262:SetDisabled(v1269: boolean)
            v1262.Disabled = v1269

            if v1262.TooltipTable then
                v1262.TooltipTable.Disabled = v1262.Disabled
            end

            v1265.ClearTextOnFocus = not v1262.Disabled and v1262.ClearTextOnFocus
            v1265.TextEditable = not v1262.Disabled
            v1262:UpdateColors()

            v49:UpdateAddons(v1262)
        end

        function v1262:SetVisible(v1270: boolean)
            v1262.Visible = v1270

            v1263.Visible = v1262.Visible
            v1260:Resize()
        end

        function v1262:SetText(v1271: string)
            v1262.Text = v1271
            v1264.Text = v1271
        end

        if v1262.Finished then
            table.insert(v1262.Connections, v1265.FocusLost:Connect(function(v1272)
                if not v1272 then
                    if v1262.ClearTextOnBlur then
                        v1265.Text = v1262.Value
                    end

                    return
                end

                v1262:SetValue(v1265.Text)
            end))
        else
            table.insert(v1262.Connections, v1265:GetPropertyChangedSignal("Text"):Connect(function()
                if v1265.Text == v1262.Value then return end

                v1262:SetValue(v1265.Text)
            end))
        end

        table.insert(v1262.Connections, v1265.Focused:Connect(function()
            if v1262.Disabled then
                return
            end

            v49.Registry[v1266].Color = "AccentColor"
            v11:Create(v1266, v49.TweenInfo, {
                Color = v49.Scheme.AccentColor,
            }):Play()
        end))

        table.insert(v1262.Connections, v1265.FocusLost:Connect(function()
            if v1262.Disabled then
                return
            end

            v49.Registry[v1266].Color = "OutlineColor"
            v11:Create(v1266, v49.TweenInfo, {
                Color = v49.Scheme.OutlineColor,
            }):Play()
        end))

        if typeof(v1262.Tooltip) == "string" or typeof(v1262.DisabledTooltip) == "string" then
            v1262.TooltipTable = v49:AddTooltip(v1262.Tooltip, v1262.DisabledTooltip, v1265)
            v1262.TooltipTable.Disabled = v1262.Disabled
        end

        v1260:Resize()

        v1262.Holder = v1263
        v1262.Label = v1264
        v1262.Container = v1265

        v1262.AddSettings = v814.__index.AddSettings
        table.insert(v1260.Elements, v1262)

        v1262.Default = v1262.Value
        if typeof(v1259.VerifyValue) == "function" and (v1262.Default ~= v1262.EmptyReset and v1259.VerifyValue(v1262.Default) ~= true) then
            v1262:SetValue(v1262.EmptyReset)
            v1262.Default = v1262.EmptyReset
        end

        v1262:UpdateColors()
        v21[v1258] = v1262

        function v1262:Destroy()
            v1262.Destroyed = true

            if v1262.Connections then
                for v1273, v1274 in v1262.Connections do
                    v1274:Disconnect()
                end
            end

            if v1262.Addons then
                for v1275 = #v1262.Addons, 1, -1 do
                    local v1276 = table.remove(v1262.Addons, v1275)
                    if v1276 and v1276.Destroy then
                        v1276:Destroy()
                    end
                end
            end

            if v1262.TooltipTable then
                v1262.TooltipTable:Destroy()
            end

            if v1263 then
                v1263:Destroy()
            end

            local v1277 = table.find(v1260.Elements, v1262)
            if v1277 then
                table.remove(v1260.Elements, v1277)
            end

            v1260:Resize()
            v21[v1258] = nil
        end

        return v1262
    end

    function v1129:AddSlider(v1278, v1279)
        if self.Destroyed then return nil end

        v1279 = v49:Validate(v1279, v50.Slider)

        local v1280 = self
        local v1281 = v1280.Container

        local v1282 = {
            Connections = {},
            Destroyed = false,

            Text = v1279.Text,
            Value = v1279.Default,

            Min = v1279.Min,
            Max = v1279.Max,

            Prefix = v1279.Prefix,
            Suffix = v1279.Suffix,
            Compact = v1279.Compact,
            Rounding = v1279.Rounding,
            HideMax = v1279.HideMax,

            Tooltip = v1279.Tooltip,
            DisabledTooltip = v1279.DisabledTooltip,
            TooltipTable = nil,

            Callback = v1279.Callback,
            Changed = v1279.Changed,

            Disabled = v1279.Disabled,
            Visible = v1279.Visible,

            AllowRightClickInput = v1279.AllowRightClickInput,

            Type = "Slider",
        }

        local v1283 = v342("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, v1279.Compact and 15 or 33),
            Visible = v1282.Visible,
            Parent = v1281,
        })

        local v1284
        if not v1279.Compact then
            v1284 = v342("TextLabel", {
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, 14),
                Text = v1282.Text,
                TextSize = 14,
                TextXAlignment = Enum.TextXAlignment.Left,
                Parent = v1283,
            })
        end

        local v1285 = v342("TextButton", {
            Active = not v1282.Disabled,
            AnchorPoint = Vector2.new(0, 1),
            BackgroundColor3 = "MainColor",
            Position = UDim2.fromScale(0, 1),
            Size = UDim2.new(1, 0, 0, 15),
            Text = "",
            Parent = v1283,
        })

        v342("UIStroke", {
            Color = "OutlineColor",
            Parent = v1285,
        })

        local v1286 = v342("TextLabel", {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            Text = "",
            TextSize = 14,
            ZIndex = v1285.ZIndex + 2,
            Parent = v1285,
        })
        v342("UIStroke", {
            ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual,
            Color = v63,
            LineJoinMode = Enum.LineJoinMode.Miter,
            Parent = v1286,
        })

        local v1287
        if v1279.AllowRightClickInput then
            v1287 = v342("TextBox", {
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(1, 1),
                Text = "",
                TextSize = 14,
                ZIndex = v1285.ZIndex + 3,
                Visible = false,
                ClearTextOnFocus = false,
                Parent = v1285,
            })
            v342("UIStroke", {
                ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual,
                Color = v63,
                LineJoinMode = Enum.LineJoinMode.Miter,
                Parent = v1287,
            })
        end

        local v1288 = v342("Frame", {
            BackgroundColor3 = "AccentColor",
            Size = UDim2.fromScale(0.5, 1),
            ZIndex = v1285.ZIndex + 1,
            Parent = v1285,
        })

        table.insert(
            v49.Corners,
            v342("UICorner", {
                CornerRadius = UDim.new(0, v49.CornerRadius / 2),
                Parent = v1285,
            })
        )

        table.insert(
            v49.Corners,
            v342("UICorner", {
                CornerRadius = UDim.new(0, v49.CornerRadius / 2),
                Parent = v1288,
            })
        )

        function v1282:UpdateColors()
            if v49.Unloaded then
                return
            end

            if v1284 then
                v1284.TextTransparency = v1282.Disabled and 0.8 or 0
            end
            v1286.TextTransparency = v1282.Disabled and 0.8 or 0

            if v1279.AllowRightClickInput then
                v1287.TextTransparency = v1282.Disabled and 0.8 or 0
            end

            v1288.BackgroundColor3 = v1282.Disabled and v49.Scheme.OutlineColor or v49.Scheme.AccentColor
            v49.Registry[v1288].BackgroundColor3 = v1282.Disabled and "OutlineColor" or "AccentColor"
        end

        function v1282:Display()
            if v49.Unloaded then
                return
            end

            local v1289 = nil
            if v1279.FormatDisplayValue then
                v1289 = v1279.FormatDisplayValue(v1282, v1282.Value)
            end

            if v1289 then
                v1286.Text = tostring(v1289)
            else
                if v1279.Compact then
                    v1286.Text =
                        string.format("%s: %s%s%s", v1282.Text, v1282.Prefix, v1282.Value, v1282.Suffix)
                elseif v1279.HideMax then
                    v1286.Text = string.format("%s%s%s", v1282.Prefix, v1282.Value, v1282.Suffix)
                else
                    v1286.Text = string.format(
                        "%s%s%s/%s%s%s",
                        v1282.Prefix,
                        v1282.Value,
                        v1282.Suffix,
                        v1282.Prefix,
                        v1282.Max,
                        v1282.Suffix
                    )
                end
            end

            local v1290 = (v1282.Value - v1282.Min) / (v1282.Max - v1282.Min)
            v1288.Size = UDim2.fromScale(v1290, 1)
        end

        function v1282:OnChanged(v1291)
            v1282.Changed = v1291
        end

        function v1282:SetMax(v1292)
            assert(v1292 > v1282.Min, "Max value cannot be less than the current min value.")

            v1282:SetValue(math.clamp(v1282.Value, v1282.Min, v1292))
            v1282.Max = v1292
            v1282:Display()
        end

        function v1282:SetMin(v1293)
            assert(v1293 < v1282.Max, "Min value cannot be greater than the current max value.")

            v1282:SetValue(math.clamp(v1282.Value, v1293, v1282.Max))
            v1282.Min = v1293
            v1282:Display()
        end

        function v1282:RunChanged()
            if v1282.Disabled then
                return
            end

            v49:SafeCallback(v1282.Callback, v1282.Value)
            v49:SafeCallback(v1282.Changed, v1282.Value)
        end

        function v1282:SetValue(v1294)
            local v1295 = tonumber(v1294)
            if not v1295 or v1295 == v1282.Value then
                return
            end

            v1295 = math.clamp(v1295, v1282.Min, v1282.Max)

            v1282.Value = v1295
            v1282:Display()

            v1282:RunChanged()
        end

        function v1282:SetDisabled(v1296: boolean)
            v1282.Disabled = v1296

            if v1282.TooltipTable then
                v1282.TooltipTable.Disabled = v1282.Disabled
            end

            v1285.Active = not v1282.Disabled
            v1282:UpdateColors()
        end

        function v1282:SetVisible(v1297: boolean)
            v1282.Visible = v1297

            v1283.Visible = v1282.Visible
            v1280:Resize()
        end

        function v1282:SetText(v1298: string)
            v1282.Text = v1298
            if v1284 then
                v1284.Text = v1298
                return
            end
            v1282:Display()
        end

        function v1282:SetPrefix(v1299: string)
            v1282.Prefix = v1299
            v1282:Display()
        end

        function v1282:SetSuffix(v1300: string)
            v1282.Suffix = v1300
            v1282:Display()
        end

        if v1279.AllowRightClickInput then
            local v1301 = ""
            table.insert(v1282.Connections, v1287:GetPropertyChangedSignal("Text"):Connect(function()
                local v1302 = v1287.Text
                local v1303 = tonumber(v1302)

                if #tostring(v1302) > 0 and not v1303 and v1302 ~= "-" then
                    v1287.Text = v1301
                else
                    if v1282.Rounding == 0 and v1302:find("%.") then
                        v1287.Text = v1301
                        return
                    end

                    local v1304 = v1302:find("%.")
                    if v1304 and v1282.Rounding > 0 then
                        local v1305 = #v1302 - v1304
                        if v1305 > v1282.Rounding then
                            v1287.Text = v1301
                            return
                        end
                    end

                    v1301 = v1302
                end
            end))

            table.insert(v1282.Connections, v1287.FocusLost:Connect(function()
                v1287.Visible = false
                v1286.Visible = true

                local v1306 = tonumber(v1287.Text)
                if not v1306 then
                    return
                end

                v1306 = v103(v1306, v1282.Rounding)
                v1282:SetValue(v1306)
            end))
        end

        local v1307 = 0
        table.insert(v1282.Connections, v1285.InputBegan:Connect(function(v1308: InputObject)
            local v1309 = v75(v1308) or v1308.UserInputType == Enum.UserInputType.MouseButton2
            if not v1309 or v1282.Disabled then
                return
            end

            if v1279.AllowRightClickInput then
                local v1310 = v1308.UserInputType == Enum.UserInputType.MouseButton2
                local v1311 = false

                if v49.IsMobile and v1308.UserInputType == Enum.UserInputType.Touch then
                    if tick() - v1307 < 0.3 then
                        v1311 = true
                    end

                    v1307 = tick()
                end

                if v1310 or v1311 then
                    v1287.Text = tostring(v1282.Value)
                    v1287.Visible = true
                    v1286.Visible = false

                    task.spawn(v1287.CaptureFocus, v1287)
                    return
                end
            end

            if not v75(v1308) then
                return
            end

            if v49.ActiveTab then
                for v1312, v1313 in v49.ActiveTab.Sides do
                    v1313.ScrollingEnabled = false
                end
            end

            if v49.ActiveLoading and v49.ActiveLoading.Sidebar then
                v49.ActiveLoading.Sidebar.Container.ScrollingEnabled = false
            end

            while v80(v1308) and not v1282.Destroyed do
                local v1314 = v17.X
                local v1315 = math.clamp((v1314 - v1285.AbsolutePosition.X) / v1285.AbsoluteSize.X, 0, 1)

                local v1316 = v1282.Value
                v1282.Value = v103(v1282.Min + ((v1282.Max - v1282.Min) * v1315), v1282.Rounding)

                v1282:Display()
                if v1282.Value ~= v1316 then
                    v1282:RunChanged()
                end

                v6.RenderStepped:Wait()
            end

            if v49.ActiveTab then
                for v1317, v1318 in v49.ActiveTab.Sides do
                    v1318.ScrollingEnabled = true
                end
            end

            if v49.ActiveLoading and v49.ActiveLoading.Sidebar then
                v49.ActiveLoading.Sidebar.Container.ScrollingEnabled = true
            end
        end))

        if typeof(v1282.Tooltip) == "string" or typeof(v1282.DisabledTooltip) == "string" then
            v1282.TooltipTable = v49:AddTooltip(v1282.Tooltip, v1282.DisabledTooltip, v1285)
            v1282.TooltipTable.Disabled = v1282.Disabled
        end

        v1282:UpdateColors()
        v1282:Display()
        v1280:Resize()

        v1282.Holder = v1283
        table.insert(v1280.Elements, v1282)

        v1282.Default = v1282.Value

        v21[v1278] = v1282

        function v1282:Destroy()
            v1282.Destroyed = true

            if v1282.Connections then
                for v1319, v1320 in v1282.Connections do
                    v1320:Disconnect()
                end
            end

            if v1282.TooltipTable then
                v1282.TooltipTable:Destroy()
            end

            if v1283 then
                v1283:Destroy()
            end

            local v1321 = table.find(v1280.Elements, v1282)
            if v1321 then
                table.remove(v1280.Elements, v1321)
            end

            v1280:Resize()
            v21[v1278] = nil
        end

        return v1282
    end

    function v1129:AddDropdown(v1322, v1323)
        if self.Destroyed then return nil end

        v1323 = v49:Validate(v1323, v50.Dropdown)

        local v1324 = self
        local v1325 = v1324.Container

        if v1323.SpecialType == "Player" then
            v1323.Values = v147(v1323.ExcludeLocalPlayer)
            v1323.AllowNull = true
        elseif v1323.SpecialType == "Team" then
            v1323.Values = v153()
            v1323.AllowNull = true
        end

        local v1326 = {
            Connections = {},
            Destroyed = false,

            Text = typeof(v1323.Text) == "string" and v1323.Text or nil,

            Value = v1323.Multi and {} or nil,
            Values = v1323.Values,
            DisabledValues = v1323.DisabledValues,
            ValueImages = v1323.ValueImages,
            FormatValue = v1323.FormatValue,
            FormatDisplayValue = v1323.FormatDisplayValue,
            FormatListValue = v1323.FormatListValue,

            Multi = v1323.Multi,
            DragSelect = v1323.Multi and not v49.IsMobile and v1323.DragSelect == true,
            KeepDisabledValuePosition = v1323.KeepDisabledValuePosition == true,

            SpecialType = v1323.SpecialType,
            ExcludeLocalPlayer = v1323.ExcludeLocalPlayer,
            EnablePlayerImages = v1323.EnablePlayerImages,

            Tooltip = v1323.Tooltip,
            DisabledTooltip = v1323.DisabledTooltip,
            TooltipTable = nil,

            Callback = v1323.Callback,
            Changed = v1323.Changed,

            Disabled = v1323.Disabled,
            Visible = v1323.Visible,

            Addons = {},

            Holder = nil,
            Label = nil,
            Container = nil,

            Type = "Dropdown",
        }

        local v1327 = v342("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, v1326.Text and 39 or 21),
            Visible = v1326.Visible,
            Parent = v1325,
        })

        local v1328 = v342("TextLabel", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 14),
            Text = v1326.Text,
            TextSize = 14,
            TextXAlignment = Enum.TextXAlignment.Left,
            Visible = not not v1323.Text,
            ZIndex = 3,
            Parent = v1327,
        })

        local v1329 = v342("TextButton", {
            AnchorPoint = Vector2.new(0, 1),
            BackgroundColor3 = "MainColor",
            Position = UDim2.fromScale(0, 1),
            Size = UDim2.new(1, 0, 0, 21),
            Text = "",
            TextTransparency = 1,
            ZIndex = 2,
            Parent = v1327,
        })

        v342("UIPadding", {
            PaddingLeft = UDim.new(0, 8),
            PaddingRight = UDim.new(0, 4),
            Parent = v1329,
        })

        local v1330 = v342("UIStroke", {
            Color = "OutlineColor",
            Parent = v1329,
        })

        local v1331 = v342("UICorner", {
            TopLeftRadius = UDim.new(0, v49.CornerRadius / 2),
            TopRightRadius = UDim.new(0, v49.CornerRadius / 2),
            BottomRightRadius = UDim.new(0, v49.CornerRadius / 2),
            BottomLeftRadius = UDim.new(0, v49.CornerRadius / 2),
            Parent = v1329,
        }); table.insert(v49.SpecificCorners, v1331)

        local v1332 = v49:CreateIcon(nil, {
            Position = UDim2.fromOffset(-4, 3),
            Size = UDim2.fromOffset(16, 16),
            ImageTransparency = 1,
            ZIndex = 2,
            Parent = v1329,
        })

        local v1333 = v342("TextButton", {
            Active = not v1326.Disabled,
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 21),
            Text = "---",
            TextSize = 14,
            TextXAlignment = Enum.TextXAlignment.Left,
            ZIndex = 2,
            Parent = v1329,
        })

        local v1334 = v49:CreateIcon(v411, {
            AnchorPoint = Vector2.new(1, 0.5),
            ImageColor3 = "FontColor",
            ImageTransparency = 0.5,
            Position = UDim2.fromScale(1, 0.5),
            Size = UDim2.fromOffset(16, 16),
            Parent = v1329,
        })

        local v1335
        if v1323.Searchable then
            v1335 = v342("TextBox", {
                BackgroundTransparency = 1,
                PlaceholderText = "Search...",
                Position = UDim2.fromOffset(-8, 0),
                Size = UDim2.new(1, -12, 1, 0),
                TextSize = 14,
                TextXAlignment = Enum.TextXAlignment.Left,
                Visible = false,
                Parent = v1333,
            })
            v342("UIPadding", {
                PaddingLeft = UDim.new(0, 8),
                Parent = v1335,
            })

            table.insert(v1326.Connections, v1335.Focused:Connect(function()
                v49.Registry[v1330].Color = "AccentColor"
                v11:Create(v1330, v49.TweenInfo, {
                    Color = v49.Scheme.AccentColor,
                }):Play()
            end))

            table.insert(v1326.Connections, v1335.FocusLost:Connect(function()
                v49.Registry[v1330].Color = "OutlineColor"
                v11:Create(v1330, v49.TweenInfo, {
                    Color = v49.Scheme.OutlineColor,
                }):Play()
            end))
        end

        local v1336 = function(v1337, v1338)
            if not v1337 then
                return nil
            end

            local v1339 = nil
            if v1326.SpecialType == "Player" and v1326.EnablePlayerImages == true then
                local v1340 = v1337
                if typeof(v1340) ~= "Instance" and v1338 ~= nil then
                    v1340 = v1338
                end

                if typeof(v1340) == "Instance" and v1340:IsA("Player") then
                    v1339 = { Url = string.format("rbxthumb://type=AvatarHeadShot&id=%s&w=48&h=48", tostring(v1340.UserId)) }
                end
            end

            if v1326.ValueImages then
                local v1341 = v1326.ValueImages[v1337]
                if v1341 == nil and v1338 ~= nil then
                    v1341 = v1326.ValueImages[v1338]
                end

                if v1341 then
                    v1339 = v49:GetCustomIcon(v1341)
                end
            end

            return v1339
        end

        local v1342
        v1342 = v49:AddContextMenu(
            v1329,
            function()
                return UDim2.fromOffset((v1329.AbsoluteSize.X / v49.DPIScale), 0)
            end,
            function()
                return { 0.5, v1329.AbsoluteSize.Y + 1.5 }
            end,
            2,
            function(v1343: boolean)
                v1333.TextTransparency = (v1343 and v1335) and 1 or 0

                v358(v1334, { ImageTransparency = v1343 and 0 or 0.5, Rotation = v1343 and 180 or 0 })

                if v1335 then
                    v1335.Text = ""
                    v1335.Visible = v1343
                end

                local v1344 = UDim.new(0, v49.CornerRadius / 2)
                local v1345 = UDim.new(0, 0)

                v1331.TopLeftRadius = v1344
                v1331.TopRightRadius = v1344
                v1331.BottomRightRadius = v1343 and v1345 or v1344
                v1331.BottomLeftRadius = v1343 and v1345 or v1344

                local v1346 = v1342 and v1342.Corner
                if v1346 then
                    v1346.TopLeftRadius = v1345
                    v1346.TopRightRadius = v1345
                    v1346.BottomRightRadius = v1344
                    v1346.BottomLeftRadius = v1344
                end
            end,
            false,
            "bottom",
            "Dropdown"
        )
        v1326.Menu = v1342

        local v1347 = 21
        local v1348 = math.max(1, v1323.MaxVisibleDropdownItems + 2)
        local v1349 = {}
        local v1350 = {}
        local v1351 = {}

        local function v1352()
            local v1353 = v1329.AbsoluteSize.X / v49.DPIScale
            if not v1323.AutoWidth then
                return v1353
            end

            for v1354, v1355 in v1350 do
                local v1356 = v1351[v1355.FormattedValue]
                if not v1356 then
                    v1356 = v49:GetTextBounds(v1355.FormattedValue, v49.Scheme.Font, 14)
                    v1351[v1355.FormattedValue] = v1356
                end

                local v1357 = 16
                if v1355.ValueImage then
                    v1357 += 18
                end

                if v1355.IsDivider and v1355.Title then
                    v1357 += 40
                end

                v1353 = math.max(v1353, v1356 + v1357)
            end

            return math.ceil(v1353)
        end

        function v1326:RecalculateListSize(v1358)
            local v1359 = v1358 or #v1350
            local v1360 = math.clamp(v1359 * v1347, 0, v1323.MaxVisibleDropdownItems * v1347)

            v1342.Menu.CanvasSize = UDim2.fromOffset(0, v1359 * v1347)

            v1342:SetSize(function()
                return UDim2.fromOffset(v1352(), v1360)
            end)
        end

        function v1326:UpdateColors()
            if v49.Unloaded then
                return
            end

            v1328.TextTransparency = v1326.Disabled and 0.8 or 0
            v1333.TextTransparency = v1326.Disabled and 0.8 or 0
            v358(v1332, { ImageTransparency = v1326.Disabled and 0.8 or 0 })
            v358(v1334, { ImageTransparency = v1326.Disabled and 0.8 or v1342.Active and 0 or 0.5 })
        end

        function v1326:Display()
            if v49.Unloaded then
                return
            end

            local v1361 = ""
            local v1362 = nil
            local v1363 = not v92(v1326.Values)
            local v1364 = v1326.FormatDisplayValue or v1326.FormatValue

            if v1323.Multi then
                for v1365, v1366 in v1326.Values do
                    local v1367 = v1363 and v1365 or v1366

                    if not v95(v1366) and v1326.Value[v1367] then
                        if not v1362 then
                            v1362 = v1336(v1367, v1366)
                        end

                        v1361 = v1361
                            .. (v1364 and tostring(v1364(v1366)) or tostring(v1366))
                            .. ", "
                    end
                end

                v1361 = v1361:sub(1, #v1361 - 2)
            else
                local v1368 = v1326.Value
                if v1363 and v1326.Value ~= nil then
                    v1368 = v1326.Values[v1326.Value]
                end

                v1362 = v1336(v1326.Value, v1368)
                v1361 = v1368 and tostring(v1368) or ""

                if v1361 ~= "" and v1364 then
                    v1361 = tostring(v1364(v1361))
                end
            end

            local v1369 = v1361:gsub("<[^>]*>", "")
            if utf8.len(v1369) and utf8.len(v1369) > 25 then
                v1361 = v1369:sub(1, utf8.offset(v1369, 23) - 1) .. "..."
            end

            v1333.Text = (v1361 == "" and "---" or v1361)

            v1332 = v49:ApplyIcon(v1332, v1362)
            v358(v1332, { ImageTransparency = if v1362 then 0 else 1 })

            v1333.Size = v1362 and UDim2.new(1, -8, 0, 21) or UDim2.new(1, 0, 0, 21)
            v1333.Position = v1362 and UDim2.fromOffset(14, 0) or UDim2.fromOffset(0, 0)
        end

        function v1326:OnChanged(v1370)
            v1326.Changed = v1370
        end

        function v1326:GetActiveValues(v1371)
            local v1372 = {}

            if v1323.Multi then
                for v1373, v1374 in v1326.Value do
                    table.insert(v1372, v1373)
                end
            else
                if v1326.Value then
                    table.insert(v1372, v1326.Value)
                end
            end

            return v1371 == true and v87(v1372) or v1372
        end

        local v1375 = false
        local v1376 = nil
        local v1377 = nil
        local v1378 = nil
        local v1379 = nil
        local v1380 = {}
        local v1381 = nil
        local v1382 = nil

        local function v1383()
            local v1384 = v1326.Values
            local v1385 = v1326.DisabledValues
            local v1386 = not v92(v1384)
            local v1387 = v1326.FormatListValue or v1326.FormatValue

            --// Fuzzy-match dropdown values the same way the sidebar search
            --// does, so e.g. "clr" can find "Clear Inventory" in a list \\--
            local v1388 = v1335 and v129(v106(v1335.Text)) or ""
            local v1389 = v1388 ~= ""

            local v1390 = {}
            for v1391 in v1384 do
                table.insert(v1390, v1391)
            end

            if not v1386 then
                table.sort(v1390)
            end

            local v1392 = { { Items = {} } }
            local v1393 = 0

            for v1394, v1395 in v1390 do
                local v1396 = v1384[v1395]

                if v95(v1396) then
                    if not v1386 then
                        local v1397 = v1396.Title and tostring(v1396.Title) or nil

                        table.insert(v1392, {
                            Divider = {
                                IsDivider = true,
                                Title = v1397,
                                FormattedValue = v1397 or "",
                            },
                            Items = {},
                        })
                    end

                    continue
                end

                local v1398 = v1386 and v1395 or v1396
                local v1399 = tostring(v1387 and v1387(v1396) or v1396)

                local v1400 = 0
                if v1389 then
                    local v1401, v1402 = v110(v106((v1399:gsub("<[^>]*>", ""))), v1388)
                    if not v1401 then
                        continue
                    end
                    v1400 = v1402
                end

                local v1403 = table.find(v1385, v1398) ~= nil
                    or (v1396 ~= nil and v1396 ~= v1398 and table.find(v1385, v1396) ~= nil)

                local v1404 = {
                    Value = v1398,
                    RawValue = v1396,
                    FormattedValue = v1399,
                    IsDisabled = v1403,
                    ValueImage = v1336(v1398, v1396),
                    MatchScore = v1400,
                    Order = v1393 + 1,
                }

                v1393 += 1
                table.insert(v1392[#v1392].Items, v1404)
            end

            table.clear(v1350)

            for v1405, v1406 in v1392 do
                local v1407 = v1406.Items
                if v1389 then
                    if #v1407 == 0 then
                        continue
                    end

                    --// Best matches first; ties fall back to original order \\--
                    table.sort(v1407, function(v1408, v1409)
                        if v1408.MatchScore ~= v1409.MatchScore then
                            return v1408.MatchScore > v1409.MatchScore
                        end
                        return v1408.Order < v1409.Order
                    end)
                end

                if v1406.Divider then
                    table.insert(v1350, v1406.Divider)
                end

                if v1326.KeepDisabledValuePosition then
                    for v1410, v1411 in v1407 do
                        table.insert(v1350, v1411)
                    end

                    continue
                end

                for v1412, v1413 in v1407 do
                    if not v1413.IsDisabled then
                        table.insert(v1350, v1413)
                    end
                end

                for v1414, v1415 in v1407 do
                    if v1415.IsDisabled then
                        table.insert(v1350, v1415)
                    end
                end
            end
        end

        local function v1416()
            local v1417 = #v1350
            if v1417 <= v1348 then
                return 1
            end

            local v1418 = v1417 - v1348 + 1
            local v1419 = v1342.Menu.CanvasPosition.Y / v49.DPIScale
            local v1420 = math.floor(v1419 / v1347) + 1
            return math.clamp(v1420, 1, v1418)
        end

        function v1326:RefreshPool()
            local v1421 = #v1350
            local v1422 = v1416()

            for v1423, v1424 in v1349 do
                local v1425 = v1422 + v1423 - 1
                local v1426 = v1350[v1425]

                v1424.Entry = v1426
                v1424.Index = v1426 and v1425 or nil

                if not v1426 then
                    v1424.Container.Visible = false
                    continue
                end

                v1424.Container.Visible = true
                v1424.Container.Position = UDim2.fromOffset(0, (v1425 - 1) * v1347)

                local v1427 = v1425 == v1421
                v1424.Corner.BottomRightRadius = v1427 and UDim.new(0, v49.CornerRadius / 2) or UDim.new(0, 0)
                v1424.Corner.BottomLeftRadius = v1427 and UDim.new(0, v49.CornerRadius / 2) or UDim.new(0, 0)

                v1424.Button.Text = v1426.FormattedValue
                v1424.Button.TextXAlignment = v1426.IsDivider and Enum.TextXAlignment.Center or Enum.TextXAlignment.Left
                v1424.LeftLine.Visible = v1426.IsDivider == true
                v1424.RightLine.Visible = v1426.IsDivider == true and v1426.Title ~= nil

                if v1426.IsDivider then
                    v1424.Image.Visible = false
                    v1424.Button.Size = UDim2.new(1, 0, 0, v1347 - 1)
                    v1424.Button.Position = UDim2.fromOffset(0, 0)

                    if v1426.Title then
                        local v1428 = v49:GetTextBounds(v1426.Title, v49.Scheme.Font, 14)
                        local v1429 = v1428 // 2 + 10

                        v1424.LeftLine.Size = UDim2.new(0.5, -7 - v1429, 0, 2)
                        v1424.RightLine.Size = UDim2.new(0.5, -7 - v1429, 0, 2)
                    else
                        v1424.LeftLine.Size = UDim2.new(1, -14, 0, 2)
                    end

                    v1424:UpdateButton()
                    continue
                end

                if v1426.ValueImage then
                    v1424.Image = v49:ApplyIcon(v1424.Image, v1426.ValueImage)
                    v1424.Image.Visible = true
                    v1424.Button.Size = UDim2.new(1, -18, 0, v1347)
                    v1424.Button.Position = UDim2.fromOffset(18, 0)
                else
                    v1424.Image.Visible = false
                    v1424.Button.Size = UDim2.new(1, 0, 0, v1347)
                    v1424.Button.Position = UDim2.fromOffset(0, 0)
                end

                v1424:UpdateButton()
            end
        end

        function v1326:RunChanged()
            if v1326.Disabled then
                return
            end

            v49:SafeCallback(v1326.Callback, v1326.Value)
            v49:SafeCallback(v1326.Changed, v1326.Value)
        end

        local function v1430()
            v1375 = false
            v1376 = nil
            v1377 = nil
            v1378 = nil
            v1379 = nil
            table.clear(v1380)

            if v1381 then
                v1381:Disconnect()
                v1381 = nil
            end

            if v1382 then
                v1382:Disconnect()
                v1382 = nil
            end
        end

        local v1431 = 0

        local function v1432(v1433, v1434)
            local v1435 = v1350[v1433]
            if not v1435 or v1435.IsDisabled or v1435.IsDivider then
                return
            end

            local v1436 = v1380[v1435.Value]
            if v1434 then
                v1436 = not v1436
            end

            local v1437 = v1436 and true or false
            local v1438 = v1326.Value[v1435.Value] and true or false
            if v1437 == v1438 then
                return
            end

            if not v1437 and v1431 == 1 and not v1323.AllowNull then
                return
            end

            v1326.Value[v1435.Value] = v1437 and true or nil
            v1431 += v1437 and 1 or -1
        end

        local function v1439(v1440, v1441, v1442)
            for v1443 = v1440, v1441 do
                v1432(v1443, v1442)
            end
        end

        local function v1444(v1445)
            if v1445 == nil or v1445 == v1379 then
                return
            end

            v1379 = v1445

            local v1446 = math.min(v1376, v1445)
            local v1447 = math.max(v1376, v1445)
            v1431 = v1326:GetActiveValues(true)

            if v1377 == nil then
                v1439(v1446, v1447, true)
            else
                if v1377 < v1446 then
                    v1439(v1377, v1446 - 1, false)
                end
                if v1378 > v1447 then
                    v1439(v1447 + 1, v1378, false)
                end
                if v1446 < v1377 then
                    v1439(v1446, v1377 - 1, true)
                end
                if v1447 > v1378 then
                    v1439(v1378 + 1, v1447, true)
                end
            end

            v1377 = v1446
            v1378 = v1447

            for v1448, v1449 in v1349 do
                v1449:UpdateButton()
            end
        end

        local function v1450()
            local v1451 = {
                Entry = nil,
                Index = nil
            }

            local v1452 = v342("Frame", {
                BackgroundColor3 = "MainColor",
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, v1347),
                Visible = false,
                Parent = v1342.Menu,
            })

            local v1453 = v342("UICorner", {
                TopLeftRadius = UDim.new(0, 0),
                TopRightRadius = UDim.new(0, 0),
                BottomRightRadius = UDim.new(0, 0),
                BottomLeftRadius = UDim.new(0, 0),
                Parent = v1452,
            }); table.insert(v49.SpecificCorners, v1453)

            local v1454 = v49:CreateIcon(nil, {
                ImageTransparency = 0.5,
                Size = UDim2.fromOffset(16, 16),
                Position = UDim2.fromOffset(4, 3),
                Visible = false,
                Parent = v1452,
            })

            local v1455 = v342("TextButton", {
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, v1347),
                RichText = true,
                Text = "",
                TextSize = 14,
                TextTransparency = 0.5,
                TextXAlignment = Enum.TextXAlignment.Left,
                Parent = v1452,
            })
            v342("UIPadding", {
                PaddingLeft = UDim.new(0, 7),
                PaddingRight = UDim.new(0, 7),
                Parent = v1455,
            })

            local v1456 = v342("Frame", {
                BackgroundColor3 = "MainColor",
                BorderColor3 = "OutlineColor",
                BorderSizePixel = 1,
                Position = UDim2.fromOffset(7, (v1347 - 1) / 2 - 1),
                Visible = false,
                Parent = v1452,
            })

            local v1457 = v342("Frame", {
                AnchorPoint = Vector2.new(1, 0),
                BackgroundColor3 = "MainColor",
                BorderColor3 = "OutlineColor",
                BorderSizePixel = 1,
                Position = UDim2.new(1, -7, 0, (v1347 - 1) / 2 - 1),
                Visible = false,
                Parent = v1452,
            })

            v1451.Container = v1452
            v1451.Corner = v1453
            v1451.Image = v1454
            v1451.Button = v1455
            v1451.LeftLine = v1456
            v1451.RightLine = v1457

            function v1451:UpdateButton()
                local v1458 = v1451.Entry
                if not v1458 then
                    return
                end

                if v1458.IsDivider then
                    v1451.Selected = false
                    v1452.BackgroundTransparency = 1
                    v1455.TextTransparency = 0.5
                    return
                end

                local v1459
                if v1323.Multi then
                    v1459 = v1326.Value[v1458.Value]
                else
                    v1459 = v1326.Value == v1458.Value
                end

                v1451.Selected = v1459 and true or false

                v1452.BackgroundTransparency = v1459 and 0 or 1
                v1455.TextTransparency = v1458.IsDisabled and 0.8 or v1459 and 0 or 0.5

                if v1458.ValueImage then
                    v358(v1451.Image, { ImageTransparency = v1458.IsDisabled and 0.8 or v1459 and 0 or 0.5 })
                end
            end

            table.insert(v1326.Connections, v1455.MouseButton1Click:Connect(function()
                local v1460 = v1451.Entry
                if not v1460 or v1460.IsDisabled or v1460.IsDivider or v1375 then
                    return
                end

                local v1461
                if v1323.Multi then
                    v1461 = v1326.Value[v1460.Value]
                else
                    v1461 = v1326.Value == v1460.Value
                end

                local v1462 = not v1461
                if not (v1326:GetActiveValues(true) == 1 and not v1462 and not v1323.AllowNull) then
                    v1461 = v1462
                    if v1323.Multi then
                        v1326.Value[v1460.Value] = v1461 and true or nil
                    else
                        v1326.Value = v1461 and v1460.Value or nil
                    end

                    for v1463, v1464 in v1349 do
                        v1464:UpdateButton()
                    end
                end

                v1451:UpdateButton()
                v1326:Display()

                v49:UpdateDependencyBoxes()
                v1326:RunChanged()
            end))

            table.insert(v1326.Connections, v1455.MouseEnter:Connect(function()
                local v1465 = v1451.Entry
                if not v1465 or v1465.IsDisabled or v1465.IsDivider then
                    return
                end

                if v1451.Selected then
                    return
                end

                v11:Create(v1452, v49.TweenInfo, {
                    BackgroundTransparency = 0.85,
                }):Play()
                v11:Create(v1455, v49.TweenInfo, {
                    TextTransparency = 0.25,
                }):Play()

                v361(v1451.Image, { ImageTransparency = 0.25 })
            end))

            table.insert(v1326.Connections, v1455.MouseLeave:Connect(function()
                local v1466 = v1451.Entry
                if not v1466 or v1466.IsDisabled or v1466.IsDivider then
                    return
                end

                if v1451.Selected then
                    return
                end

                v11:Create(v1452, v49.TweenInfo, {
                    BackgroundTransparency = 1,
                }):Play()
                v11:Create(v1455, v49.TweenInfo, {
                    TextTransparency = 0.5,
                }):Play()

                v361(v1451.Image, { ImageTransparency = 0.5 })
            end))

            table.insert(v1326.Connections, v1455.InputBegan:Connect(function(v1467)
                if not (v1323.Multi and v1326.DragSelect and not v49.IsMobile) then
                    return
                end

                local v1468 = v1451.Entry
                if not v1468 or v1468.IsDisabled or v1468.IsDivider then
                    return
                end

                if not v72(v1467) then
                    return
                end

                v1375 = true
                v1376 = v1451.Index
                table.clear(v1380)

                for v1469, v1470 in v1350 do
                    if v1470.IsDivider then continue end
                    v1380[v1470.Value] = v1326.Value[v1470.Value]
                end

                v1444(v1451.Index)

                if v1381 then v1381:Disconnect() end
                if v1382 then v1382:Disconnect() end

                v1382 = v49:GiveSignal(v8.InputChanged:Connect(function(v1471)
                    if not v85(v1471) and v1471 ~= v1467 then
                        return
                    end

                    local v1472 = v1471.Position
                    for v1473, v1474 in v1349 do
                        if v1474.Entry and v49:MouseIsOverFrame(v1474.Button, v1472) then
                            v1444(v1474.Index)
                            break
                        end
                    end
                end))

                v1381 = v49:GiveSignal(v8.InputEnded:Connect(function(v1475)
                    if v1475 ~= v1467 and not (v72(v1475) and v1475.UserInputType == v1467.UserInputType) then
                        return
                    end

                    v1326:Display()
                    v49:UpdateDependencyBoxes()
                    v1326:RunChanged()

                    v1430()
                end))

                table.insert(v1326.Connections, v1381)
                table.insert(v1326.Connections, v1382)
            end))

            return v1451
        end

        function v1326:BuildDropdownList()
            v1430()

            v1383()

            v1342.Menu.CanvasPosition = Vector2.new(0, 0)

            v1326:RefreshPool()
            v1326:RecalculateListSize(#v1350)
        end

        for v1476 = 1, v1348 do
            table.insert(v1349, v1450())
        end

        table.insert(v1326.Connections, v1342.Menu:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
            v1326:RefreshPool()
        end))

        local function v1477(v1478)
            if v95(v1478) then
                return false
            end

            if v92(v1326.Values) then
                for v1479, v1480 in v1326.Values do
                    if v1480 == v1478 then
                        return true
                    end
                end

                return false
            end

            return v1326.Values[v1478] ~= nil
        end

        function v1326:SetValue(v1481)
            if v1323.Multi then
                if typeof(v1481) == "string" then
                    v1481 = if v1481 == "" then {} else { [v1481] = true }
                end

                local v1482 = {}

                for v1483, v1484 in v1481 or {} do
                    if typeof(v1484) ~= "boolean" then
                        v1482[v1484] = true
                    elseif v1484 and v1477(v1483) then
                        v1482[v1483] = true
                    end
                end

                v1326.Value = v1482
            else
                if v1477(v1481) then
                    v1326.Value = v1481
                elseif not v1481 then
                    v1326.Value = nil
                end
            end

            v1326:Display()
            for v1485, v1486 in v1349 do
                v1486:UpdateButton()
            end

            if not v1326.Disabled then
                v49:UpdateDependencyBoxes()
            end

            v1326:RunChanged()
        end

        function v1326:SetValues(v1487)
            v1326.Values = v1487

            local v1488 = false
            if v1323.Multi then
                for v1489 in v1326.Value do
                    if not v1477(v1489) then
                        v1326.Value[v1489] = nil
                        v1488 = true
                    end
                end

            elseif v1326.Value ~= nil and not v1477(v1326.Value) then
                v1326.Value = nil
                v1488 = true
            end

            v1326:BuildDropdownList()
            v1326:Display()

            if v1488 and not v1326.Disabled then
                v49:UpdateDependencyBoxes()
            end

            if v1488 then
                v1326:RunChanged()
            end
        end

        function v1326:AddValues(v1490)
            if typeof(v1490) ~= "table" and typeof(v1490) ~= "string" then
                return
            end

            local v1491 = not v92(v1326.Values)
            if v1491 then
                if typeof(v1490) == "string" then
                    v1326.Values[v1490] = v1490

                elseif v92(v1490) then
                    for v1492, v1493 in v1490 do
                        v1326.Values[v1493] = v1493
                    end

                else
                    for v1494, v1495 in v1490 do
                        v1326.Values[v1494] = v1495
                    end
                end
            else
                if typeof(v1490) == "table" then
                    for v1496, v1497 in v1490 do
                        table.insert(v1326.Values, v1497)
                    end
                else
                    table.insert(v1326.Values, v1490)
                end
            end

            v1326:BuildDropdownList()
        end

        function v1326:SetDisabledValues(v1498)
            v1326.DisabledValues = v1498
            v1326:BuildDropdownList()
        end

        function v1326:AddDisabledValues(v1499)
            if typeof(v1499) == "table" then
                for v1500, v1501 in v1499 do
                    table.insert(v1326.DisabledValues, v1501)
                end
            elseif typeof(v1499) == "string" then
                table.insert(v1326.DisabledValues, v1499)
            else
                return
            end

            v1326:BuildDropdownList()
        end

        function v1326:SetValueImages(v1502)
            if typeof(v1502) ~= "table" then
                return
            end

            v1326.ValueImages = v1502
            v1326:BuildDropdownList()
        end

        function v1326:AddValueImages(v1503)
            if typeof(v1503) ~= "table" then
                return
            end

            for v1504, v1505 in v1503 do
                v1326.ValueImages[v1504] = v1505
            end

            v1326:BuildDropdownList()
        end

        function v1326:SetDisabled(v1506: boolean)
            v1326.Disabled = v1506

            if v1326.TooltipTable then
                v1326.TooltipTable.Disabled = v1326.Disabled
            end

            v1342:Close()
            v1333.Active = not v1326.Disabled
            v1326:UpdateColors()
            v49:UpdateAddons(v1326)

            v49:UpdateDependencyBoxes()
        end

        function v1326:SetVisible(v1507: boolean)
            v1326.Visible = v1507

            v1327.Visible = v1326.Visible
            v1324:Resize()
        end

        function v1326:SetText(v1508: string)
            v1326.Text = v1508
            v1327.Size = UDim2.new(1, 0, 0, v1508 and 39 or 21)

            v1328.Text = v1508 and v1508 or ""
            v1328.Visible = not not v1508
        end

        function v1326:SetDragSelect(v1509: boolean)
            if not v1323.Multi or v49.IsMobile then
                v1509 = false
            end

            v1326.DragSelect = v1509 == true
            v1326:BuildDropdownList()
        end

        local v1510 = function()
            if v1326.Disabled then
                return
            end

            v1342:Toggle()
        end

        table.insert(v1326.Connections, v1329.MouseButton1Click:Connect(v1510))
        table.insert(v1326.Connections, v1333.MouseButton1Click:Connect(v1510))

        if v1335 then
            table.insert(v1326.Connections, v1335:GetPropertyChangedSignal("Text"):Connect(v1326.BuildDropdownList))
        end

        local v1511 = (function()
            local v1512 = {}
            local v1513 = v1323.Default
            if v1513 == nil then
                return v1512
            end

            local v1514 = not v92(v1326.Values)
            local function v1515(v1516)
                if v1514 then
                    return v1326.Values[v1516] ~= nil and v1516 or nil
                end

                for v1517, v1518 in v1326.Values do
                    if v1518 == v1516 then
                        return v1518
                    end
                end

                return nil
            end

            local v1519 = typeof(v1513)
            if v1519 == "string" then
                local v1520 = v1515(v1513)
                if v1520 ~= nil then
                    table.insert(v1512, v1520)
                end

            elseif v1519 == "table" then
                for v1521, v1522 in v1513 do
                    local v1523 = v1515(v1522)
                    if v1523 ~= nil then
                        table.insert(v1512, v1523)
                    end
                end

            elseif v1326.Values[v1513] ~= nil and not v95(v1326.Values[v1513]) then
                table.insert(v1512, v1514 and v1513 or v1326.Values[v1513])
            end

            return v1512
        end)()

        for v1524, v1525 in v1511 do
            if v1323.Multi then
                v1326.Value[v1525] = true
            else
                v1326.Value = v1525
                break
            end
        end

        if typeof(v1326.Tooltip) == "string" or typeof(v1326.DisabledTooltip) == "string" then
            v1326.TooltipTable = v49:AddTooltip(v1326.Tooltip, v1326.DisabledTooltip, v1329)
            v1326.TooltipTable.Disabled = v1326.Disabled
        end

        v1326:UpdateColors()
        v1326:Display()
        v1326:BuildDropdownList()
        v1324:Resize()

        v1326.Holder = v1327
        v1326.Label = v1328
        v1326.Container = v1329

        v1326.AddSettings = v814.__index.AddSettings
        table.insert(v1324.Elements, v1326)

        v1326.Default = v1511
        v1326.DefaultValues = v1326.Values

        v21[v1322] = v1326

        function v1326:Destroy()
            v1326.Destroyed = true

            v1430()

            if v1326.Connections then
                for v1526, v1527 in v1326.Connections do
                    v1527:Disconnect()
                end
            end

            if v1326.Addons then
                for v1528 = #v1326.Addons, 1, -1 do
                    local v1529 = table.remove(v1326.Addons, v1528)
                    if v1529 and v1529.Destroy then
                        v1529:Destroy()
                    end
                end
            end

            if v1326.TooltipTable then
                v1326.TooltipTable:Destroy()
            end

            if v1342 then
                v1342:Destroy()
            end

            if v1327 then
                v1327:Destroy()
            end

            local v1530 = table.find(v1324.Elements, v1326)
            if v1530 then
                table.remove(v1324.Elements, v1530)
            end

            v1324:Resize()
            v21[v1322] = nil
        end

        return v1326
    end

    function v1129:AddViewport(v1531, v1532)
        if self.Destroyed then return nil end

        v1532 = v49:Validate(v1532, v50.Viewport)

        local v1533 = self
        local v1534 = v1533.Container

        local v1535, v1536 = false, false
        local v1537, v1538 = nil, 0

        local v1539 = v1532.Object
        if v1532.Clone and typeof(v1532.Object) == "Instance" then
            if v1532.Object.Archivable then
                v1539 = v1539:Clone()
            else
                v1532.Object.Archivable = true
                v1539 = v1539:Clone()
                v1532.Object.Archivable = false
            end
        end

        local v1540 = {
            Connections = {},
            Destroyed = false,

            Object = v1539 :: PVInstance,
            Camera = if not v1532.Camera then Instance.new("Camera") else v1532.Camera,
            Interactive = v1532.Interactive,
            AutoFocus = v1532.AutoFocus,
            Visible = v1532.Visible,
            Type = "Viewport",
        }

        assert(
            typeof(v1540.Object) == "Instance" and (v1540.Object:IsA("BasePart") or v1540.Object:IsA("Model")),
            "Instance must be a BasePart or Model."
        )

        assert(
            typeof(v1540.Camera) == "Instance" and v1540.Camera:IsA("Camera"),
            "Camera must be a valid Camera instance."
        )

        local function v1541(v1542)
            if v1542:IsA("BasePart") then
                return v1542.Size
            end

            return select(2, v1542:GetBoundingBox())
        end

        local function v1543()
            local v1544 = v1541(v1540.Object)
            local v1545 = math.max(v1544.X, v1544.Y, v1544.Z)
            local v1546 = v1545 * 2
            local v1547 = (v1540.Object :: PVInstance):GetPivot().Position

            v1540.Camera.CFrame = CFrame.new(v1547 + Vector3.new(0, v1545 / 2, v1546), v1547)
        end

        local function v1548()
            return (v1540.Object :: PVInstance):GetPivot().Position
        end

        local function v1549(v1550: number, v1551: number)
            local v1552 = v1548()
            local v1553 = v1540.Camera

            local v1554 = CFrame.fromAxisAngle(Vector3.new(0, 1, 0), v1550)
            v1553.CFrame = CFrame.new(v1552) * v1554 * CFrame.new(-v1552) * v1553.CFrame

            local v1555 = CFrame.fromAxisAngle(v1553.CFrame.RightVector, v1551)
            local v1556 = CFrame.new(v1552) * v1555 * CFrame.new(-v1552) * v1553.CFrame

            if v1556.UpVector.Y > 0.1 then
                v1553.CFrame = v1556
            end
        end

        local function v1557(v1558: number)
            v1540.Camera.CFrame += v1540.Camera.CFrame.LookVector * v1558
        end

        local v1559 = v342("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, v1532.Height),
            Visible = v1540.Visible,
            Parent = v1534,
        })

        local v1560 = v342("Frame", {
            AnchorPoint = Vector2.new(0, 1),
            BackgroundColor3 = "MainColor",
            BorderColor3 = "OutlineColor",
            BorderSizePixel = 1,
            Position = UDim2.fromScale(0, 1),
            Size = UDim2.fromScale(1, 1),
            Parent = v1559,
        })

        v342("UIPadding", {
            PaddingBottom = UDim.new(0, 3),
            PaddingLeft = UDim.new(0, 8),
            PaddingRight = UDim.new(0, 8),
            PaddingTop = UDim.new(0, 4),
            Parent = v1560,
        })

        local v1561 = v342("ViewportFrame", {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            Parent = v1560,
            CurrentCamera = v1540.Camera,
            Active = v1540.Interactive,
        })

        table.insert(v1540.Connections, v1561.MouseEnter:Connect(function()
            if not v1540.Interactive then
                return
            end

            for v1562, v1563 in v1533.Tab.Sides do
                v1563.ScrollingEnabled = false
            end
        end))

        table.insert(v1540.Connections, v1561.MouseLeave:Connect(function()
            if not v1540.Interactive then
                return
            end

            for v1564, v1565 in v1533.Tab.Sides do
                v1565.ScrollingEnabled = true
            end
        end))

        table.insert(v1540.Connections, v1561.InputBegan:Connect(function(v1566)
            if not v1540.Interactive then
                return
            end

            if v1566.UserInputType == Enum.UserInputType.MouseButton2 or (v1566.UserInputType == Enum.UserInputType.Touch and not v1536) then
                v1535 = true
                v1537 = v1566.Position
            end
        end))

        table.insert(v1540.Connections, v8.InputEnded:Connect(function(v1567)
            if v49.Unloaded then
                return
            end

            if not v1540.Interactive then
                return
            end

            if v1567.UserInputType == Enum.UserInputType.MouseButton2 or v1567.UserInputType == Enum.UserInputType.Touch then
                v1535 = false
            end
        end))

        table.insert(v1540.Connections, v8.InputChanged:Connect(function(v1568)
            if v49.Unloaded then
                return
            end

            if not v1540.Interactive or not v1535 or v1536 then
                return
            end

            if
                v1568.UserInputType == Enum.UserInputType.MouseMovement
                or v1568.UserInputType == Enum.UserInputType.Touch
            then
                local v1569 = v1568.Position - v1537
                v1537 = v1568.Position

                v1549(-v1569.X * 0.01, -v1569.Y * 0.01)
            end
        end))

        table.insert(v1540.Connections, v1561.InputChanged:Connect(function(v1570)
            if not v1540.Interactive then
                return
            end

            if v1570.UserInputType == Enum.UserInputType.MouseWheel then
                v1557(v1570.Position.Z * 2)
            end
        end))

        table.insert(v1540.Connections, v8.TouchPinch:Connect(function(v1571, v1572, v1573, v1574)
            if v49.Unloaded then
                return
            end

            if not v1540.Interactive or not v49:MouseIsOverFrame(v1561, v1571[1]) then
                return
            end

            if v1574 == Enum.UserInputState.Begin then
                v1536 = true
                v1535 = false
                v1538 = (v1571[1] - v1571[2]).Magnitude
            elseif v1574 == Enum.UserInputState.Change then
                local v1575 = (v1571[1] - v1571[2]).Magnitude
                local v1576 = (v1575 - v1538) * 0.1
                v1538 = v1575
                v1557(v1576)
            elseif v1574 == Enum.UserInputState.End or v1574 == Enum.UserInputState.Cancel then
                v1536 = false
            end
        end))

        ;(v1540.Object :: PVInstance).Parent = v1561
        if v1540.AutoFocus then
            v1543()
        end

        function v1540:SetObject(v1577: Instance, v1578: boolean?)
            assert(v1577, "Object cannot be nil.")

            if v1578 then
                v1577 = v1577:Clone()
            end

            if v1540.Object then
                v1540.Object:Destroy()
            end

            v1540.Object = v1577
            ;(v1540.Object :: PVInstance).Parent = v1561

            v1533:Resize()
        end

        function v1540:SetHeight(v1579: number)
            assert(v1579 > 0, "Height must be greater than 0.")

            v1559.Size = UDim2.new(1, 0, 0, v1579)
            v1533:Resize()
        end

        function v1540:Focus()
            if not v1540.Object then
                return
            end

            v1543()
        end

        function v1540:SetCamera(v1580: Instance)
            assert(
                v1580 and typeof(v1580) == "Instance" and v1580:IsA("Camera"),
                "Camera must be a valid Camera instance."
            )

            v1540.Camera = v1580
            v1561.CurrentCamera = v1580
        end

        function v1540:SetCameraCFrame(v1581: CFrame)
            assert(typeof(v1581) == "CFrame", "CFrame must be a valid CFrame.")

            v1540.Camera.CFrame = v1581
        end

        function v1540:GetCameraCFrame(): CFrame
            return v1540.Camera.CFrame
        end

        function v1540:Rotate(v1582: number, v1583: number?)
            if not v1540.Object then
                return
            end

            v1549(math.rad(v1582 or 0), math.rad(v1583 or 0))
        end

        function v1540:Zoom(v1584: number)
            assert(typeof(v1584) == "number", "Amount must be a number.")

            v1557(v1584)
        end

        function v1540:LookAt(v1585: Vector3?)
            if not v1585 and not v1540.Object then
                return
            end

            v1540.Camera.CFrame = CFrame.lookAt(v1540.Camera.CFrame.Position, v1585 or v1548())
        end

        function v1540:SetDistance(v1586: number)
            assert(typeof(v1586) == "number" and v1586 > 0, "Distance must be greater than 0.")
            if not v1540.Object then
                return
            end

            local v1587 = v1548()
            local v1588 = v1540.Camera.CFrame.Position - v1587
            local v1589 = v1588.Magnitude > 0 and v1588.Unit or -v1540.Camera.CFrame.LookVector

            v1540.Camera.CFrame = CFrame.lookAt(v1587 + v1589 * v1586, v1587)
        end

        function v1540:GetDistance(): number
            if not v1540.Object then
                return 0
            end

            return (v1540.Camera.CFrame.Position - v1548()).Magnitude
        end

        function v1540:SetFieldOfView(v1590: number)
            assert(typeof(v1590) == "number", "FieldOfView must be a number.")

            v1540.Camera.FieldOfView = math.clamp(v1590, 1, 120)
        end

        function v1540:SetInteractive(v1591: boolean)
            v1540.Interactive = v1591
            v1561.Active = v1591
        end

        function v1540:SetVisible(v1592: boolean)
            v1540.Visible = v1592

            v1559.Visible = v1540.Visible
            v1533:Resize()
        end

        v1533:Resize()

        v1540.Holder = v1559
        table.insert(v1533.Elements, v1540)

        v21[v1531] = v1540

        function v1540:Destroy()
            v1540.Destroyed = true

            if v1540.Connections then
                for v1593, v1594 in v1540.Connections do
                    v1594:Disconnect()
                end
            end

            if v1559 then
                v1559:Destroy()
            end

            local v1595 = table.find(v1533.Elements, v1540)
            if v1595 then
                table.remove(v1533.Elements, v1595)
            end

            v1533:Resize()
            v21[v1531] = nil
        end

        return v1540
    end

    function v1129:AddImage(v1596, v1597)
        if self.Destroyed then return nil end

        v1597 = v49:Validate(v1597, v50.Image)

        local v1598 = self
        local v1599 = v1598.Container

        local v1600 = {
            Connections = {},
            Destroyed = false,

            Image = v1597.Image,
            Color = v1597.Color,
            RectOffset = v1597.RectOffset,
            RectSize = v1597.RectSize,
            Height = v1597.Height,
            ScaleType = v1597.ScaleType,
            Transparency = v1597.Transparency,
            BackgroundTransparency = v1597.BackgroundTransparency,

            Visible = v1597.Visible,
            Type = "Image",
        }

        local v1601 = v342("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, v1597.Height),
            Visible = v1600.Visible,
            Parent = v1599,
        })

        local v1602 = v342("Frame", {
            AnchorPoint = Vector2.new(0, 1),
            BackgroundColor3 = "MainColor",
            BackgroundTransparency = v1600.BackgroundTransparency,
            ClipsDescendants = true,
            Position = UDim2.fromScale(0, 1),
            Size = UDim2.fromScale(1, 1),
            Parent = v1601,
        })
        table.insert(
            v49.Corners,
            v342("UICorner", {
                CornerRadius = UDim.new(0, v49.CornerRadius / 2),
                Parent = v1602,
            })
        )
        v342("UIStroke", {
            Color = "OutlineColor",
            Parent = v1602,
        })

        v342("UIPadding", {
            PaddingBottom = UDim.new(0, 3),
            PaddingLeft = UDim.new(0, 8),
            PaddingRight = UDim.new(0, 8),
            PaddingTop = UDim.new(0, 4),
            Parent = v1602,
        })

        local v1603 = v49:GetCustomIcon(v1600.Image)
        assert(v1603, "Image must be a valid Roblox asset or a valid URL or a valid lucide icon.")

        local v1604 = v342("ImageLabel", {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            ImageTransparency = v1600.Transparency,
            ImageColor3 = v1600.Color,
            ScaleType = v1600.ScaleType,
            Parent = v1602,
        })
        v335(v356(v1603), v1604)

        function v1600:SetHeight(v1605: number)
            assert(v1605 > 0, "Height must be greater than 0.")

            v1600.Height = v1605
            v1601.Size = UDim2.new(1, 0, 0, v1605)
            v1598:Resize()
        end

        function v1600:SetImage(v1606: string)
            assert(typeof(v1606) == "string", "Image must be a string.")

            local v1607 = v49:GetCustomIcon(v1606)
            assert(v1607, "Image must be a valid Roblox asset or a valid URL or a valid lucide icon.")

            v1600.RectOffset = v1607.ImageRectOffset
            v1600.RectSize = v1607.ImageRectSize

            v335(v356(v1607), v1604)
            v1600.Image = v1607.Url
        end

        function v1600:SetColor(v1608: Color3)
            assert(typeof(v1608) == "Color3", "Color must be a Color3 value.")

            v1604.ImageColor3 = v1608
            v1600.Color = v1608
        end

        function v1600:SetRectOffset(v1609: Vector2)
            assert(typeof(v1609) == "Vector2", "RectOffset must be a Vector2 value.")

            v1604.ImageRectOffset = v1609
            v1600.RectOffset = v1609
        end

        function v1600:SetRectSize(v1610: Vector2)
            assert(typeof(v1610) == "Vector2", "RectSize must be a Vector2 value.")

            v1604.ImageRectSize = v1610
            v1600.RectSize = v1610
        end

        function v1600:SetScaleType(v1611: Enum.ScaleType)
            assert(
                typeof(v1611) == "EnumItem" and v1611:IsA("ScaleType"),
                "ScaleType must be a valid Enum.ScaleType."
            )

            v1604.ScaleType = v1611
            v1600.ScaleType = v1611
        end

        function v1600:SetTransparency(v1612: number)
            assert(typeof(v1612) == "number", "Transparency must be a number between 0 and 1.")
            assert(v1612 >= 0 and v1612 <= 1, "Transparency must be between 0 and 1.")

            v1604.ImageTransparency = v1612
            v1600.Transparency = v1612
        end

        function v1600:SetVisible(v1613: boolean)
            v1600.Visible = v1613

            v1601.Visible = v1600.Visible
            v1598:Resize()
        end

        v1598:Resize()

        v1600.Holder = v1601
        table.insert(v1598.Elements, v1600)

        v21[v1596] = v1600

        function v1600:Destroy()
            v1600.Destroyed = true

            if v1601 then
                v1601:Destroy()
            end

            local v1614 = table.find(v1598.Elements, v1600)
            if v1614 then
                table.remove(v1598.Elements, v1614)
            end

            v1598:Resize()
            v21[v1596] = nil
        end

        return v1600
    end

    function v1129:AddVideo(v1615, v1616)
        if self.Destroyed then return nil end

        v1616 = v49:Validate(v1616, v50.Video)

        local v1617 = self
        local v1618 = v1617.Container

        local v1619 = {
            Connections = {},
            Destroyed = false,

            Video = v1616.Video,
            Looped = v1616.Looped,
            Playing = v1616.Playing,
            Volume = v1616.Volume,
            Height = v1616.Height,
            Visible = v1616.Visible,

            Type = "Video",
        }

        local v1620 = v342("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, v1616.Height),
            Visible = v1619.Visible,
            Parent = v1618,
        })

        local v1621 = v342("Frame", {
            AnchorPoint = Vector2.new(0, 1),
            BackgroundColor3 = "MainColor",
            BorderColor3 = "OutlineColor",
            BorderSizePixel = 1,
            Position = UDim2.fromScale(0, 1),
            Size = UDim2.fromScale(1, 1),
            Parent = v1620,
        })

        v342("UIPadding", {
            PaddingBottom = UDim.new(0, 3),
            PaddingLeft = UDim.new(0, 8),
            PaddingRight = UDim.new(0, 8),
            PaddingTop = UDim.new(0, 4),
            Parent = v1621,
        })

        local v1622 = v342("VideoFrame", {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            Video = v1619.Video,
            Looped = v1619.Looped,
            Volume = v1619.Volume,
            Parent = v1621,
        })

        v1622.Playing = v1619.Playing

        function v1619:SetHeight(v1623: number)
            assert(v1623 > 0, "Height must be greater than 0.")

            v1619.Height = v1623
            v1620.Size = UDim2.new(1, 0, 0, v1623)
            v1617:Resize()
        end

        function v1619:SetVideo(v1624: string)
            assert(typeof(v1624) == "string", "Video must be a string.")

            v1622.Video = v1624
            v1619.Video = v1624
        end

        function v1619:SetLooped(v1625: boolean)
            assert(typeof(v1625) == "boolean", "Looped must be a boolean.")

            v1622.Looped = v1625
            v1619.Looped = v1625
        end

        function v1619:SetVolume(v1626: number)
            assert(typeof(v1626) == "number", "Volume must be a number between 0 and 10.")

            v1622.Volume = v1626
            v1619.Volume = v1626
        end

        function v1619:SetPlaying(v1627: boolean)
            assert(typeof(v1627) == "boolean", "Playing must be a boolean.")

            v1622.Playing = v1627
            v1619.Playing = v1627
        end

        function v1619:Play()
            v1622.Playing = true
            v1619.Playing = true
        end

        function v1619:Pause()
            v1622.Playing = false
            v1619.Playing = false
        end

        function v1619:SetVisible(v1628: boolean)
            v1619.Visible = v1628

            v1620.Visible = v1619.Visible
            v1617:Resize()
        end

        v1617:Resize()

        v1619.Holder = v1620
        v1619.VideoFrame = v1622
        table.insert(v1617.Elements, v1619)

        v21[v1615] = v1619

        function v1619:Destroy()
            v1619.Destroyed = true

            if v1619.Connections then
                for v1629, v1630 in v1619.Connections do
                    v1630:Disconnect()
                end
            end

            if v1620 then
                v1620:Destroy()
            end

            local v1631 = table.find(v1617.Elements, v1619)
            if v1631 then
                table.remove(v1617.Elements, v1631)
            end

            v1617:Resize()
            v21[v1615] = nil
        end

        return v1619
    end

    function v1129:AddUIPassthrough(v1632, v1633)
        if self.Destroyed then return nil end

        v1633 = v49:Validate(v1633, v50.UIPassthrough)

        local v1634 = self
        local v1635 = v1634.Container

        assert(v1633.Instance, "Instance must be provided.")
        assert(
            typeof(v1633.Instance) == "Instance" and v1633.Instance:IsA("GuiBase2d"),
            "Instance must inherit from GuiBase2d."
        )
        assert(typeof(v1633.Height) == "number" and v1633.Height > 0, "Height must be a number greater than 0.")

        local v1636 = {
            Connections = {},
            Destroyed = false,

            Instance = v1633.Instance,
            Height = v1633.Height,
            Visible = v1633.Visible,

            Type = "UIPassthrough",
        }

        local v1637 = v342("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, v1633.Height),
            Visible = v1636.Visible,
            Parent = v1635,
        })

        v1636.Instance.Parent = v1637

        v1634:Resize()

        function v1636:SetHeight(v1638: number)
            assert(typeof(v1638) == "number" and v1638 > 0, "Height must be a number greater than 0.")

            v1636.Height = v1638
            v1637.Size = UDim2.new(1, 0, 0, v1638)
            v1634:Resize()
        end

        function v1636:SetInstance(v1639: Instance)
            assert(v1639, "Instance must be provided.")
            assert(
                typeof(v1639) == "Instance" and v1639:IsA("GuiBase2d"),
                "Instance must inherit from GuiBase2d."
            )

            if v1636.Instance then
                v1636.Instance.Parent = nil
            end

            v1636.Instance = v1639
            v1636.Instance.Parent = v1637
        end

        function v1636:SetVisible(v1640: boolean)
            v1636.Visible = v1640

            v1637.Visible = v1636.Visible
            v1634:Resize()
        end

        v1636.Holder = v1637
        table.insert(v1634.Elements, v1636)

        v21[v1632] = v1636

        function v1636:Destroy()
            v1636.Destroyed = true

            if v1636.Connections then
                for v1641, v1642 in v1636.Connections do
                    v1642:Disconnect()
                end
            end

            if v1637 then
                v1637:Destroy()
            end

            local v1643 = table.find(v1634.Elements, v1636)
            if v1643 then
                table.remove(v1634.Elements, v1643)
            end

            v1634:Resize()
            v21[v1632] = nil
        end

        return v1636
    end

    function v1129:AddDependencyBox()
        if self.Destroyed then return nil end

        local v1644 = self
        local v1645 = v1644.Container

        local v1646
        local v1647

        do
            v1646 = v342("Frame", {
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(1, 1),
                Visible = false,
                Parent = v1645,
            })

            v1647 = v342("UIListLayout", {
                Padding = UDim.new(0, 8),
                Parent = v1646,
            })
        end

        local v1648 = {
            Connections = {},
            Destroyed = false,

            Visible = false,
            Dependencies = {},

            Holder = v1646,
            Container = v1646,

            Elements = {},
            DependencyBoxes = {}
        }

        function v1648:Resize()
            v1646.Size = UDim2.new(1, 0, 0, v1647.AbsoluteContentSize.Y / v49.DPIScale)
            v1644:Resize()
        end

        function v1648:Update(v1649)
            for v1650, v1651 in v1648.Dependencies do
                local v1652 = v1651[1]
                local v1653 = v1651[2]

                if v1652.Disabled then
                    v1646.Visible = false
                    v1648.Visible = false
                    return
                end

                if v1652.Type == "Toggle" and v1652.Value ~= v1653 then
                    v1646.Visible = false
                    v1648.Visible = false
                    return
                elseif v1652.Type == "Dropdown" then
                    if typeof(v1652.Value) == "table" then
                        if not v1652.Value[v1653] then
                            v1646.Visible = false
                            v1648.Visible = false
                            return
                        end
                    else
                        if v1652.Value ~= v1653 then
                            v1646.Visible = false
                            v1648.Visible = false
                            return
                        end
                    end
                end
            end

            v1648.Visible = true
            v1646.Visible = true
            if not v49.Searching then
                task.defer(function()
                    v1648:Resize()
                end)
            elseif not v1649 then
                v49:UpdateSearch(v49.SearchText)
            end
        end

        table.insert(v1648.Connections, v1647:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
            if not v1648.Visible then
                return
            end

            v1648:Resize()
        end))

        function v1648:SetupDependencies(v1654)
            for v1655, v1656 in v1654 do
                assert(typeof(v1656) == "table", "Dependency should be a table.")
                assert(v1656[1] ~= nil, "Dependency is missing element.")
                assert(v1656[2] ~= nil, "Dependency is missing expected value.")
            end

            v1648.Dependencies = v1654
            v1648:Update()
        end

        table.insert(v1648.Connections, v1646:GetPropertyChangedSignal("Visible"):Connect(function()
            v1648:Resize()
        end))

        setmetatable(v1648, v815)

        table.insert(v1644.DependencyBoxes, v1648)
        table.insert(v49.DependencyBoxes, v1648)

        function v1648:Destroy()
            v1648.Destroyed = true

            if v1648.Connections then
                for v1657, v1658 in v1648.Connections do
                    v1658:Disconnect()
                end
            end

            for v1659, v1660 in v1648.Elements do
                if v1660.Destroy then
                    v1660:Destroy()
                end
            end

            for v1661, v1662 in v1648.DependencyBoxes do
                if v1662.Destroy then
                    v1662:Destroy()
                end
            end

            if v1646 then
                v1646:Destroy()
            end

            local v1663 = table.find(v1644.DependencyBoxes, v1648)
            if v1663 then
                table.remove(v1644.DependencyBoxes, v1663)
            end

            local v1664 = table.find(v49.DependencyBoxes, v1648)
            if v1664 then
                table.remove(v49.DependencyBoxes, v1664)
            end
        end

        return v1648
    end

    function v1129:AddDependencyGroupbox()
        if self.Destroyed then return nil end

        local v1665 = self
        local v1666 = v1665.Tab
        local v1667 = v1665.BoxHolder

        local v1668
        local v1669

        do
            v1668 = v342("Frame", {
                BackgroundColor3 = "BackgroundColor",
                Size = UDim2.fromScale(1, 0),
                Visible = false,
                Parent = v1667,
            })
            table.insert(
                v49.Corners,
                v342("UICorner", {
                    CornerRadius = UDim.new(0, v49.CornerRadius),
                    Parent = v1668,
                })
            )
            v49:AddOutline(v1668)

            v1669 = v342("UIListLayout", {
                Padding = UDim.new(0, 8),
                Parent = v1668,
            })
            v342("UIPadding", {
                PaddingBottom = UDim.new(0, 7),
                PaddingLeft = UDim.new(0, 7),
                PaddingRight = UDim.new(0, 7),
                PaddingTop = UDim.new(0, 7),
                Parent = v1668,
            })
        end

        local v1670 = {
            Connections = {},
            Destroyed = false,

            Visible = false,
            Dependencies = {},

            BoxHolder = v1667,
            Holder = v1668,
            Container = v1668,

            Tab = v1666,
            Elements = {},
            DependencyBoxes = {},
        }

        function v1670:Resize()
            v1668.Size = UDim2.new(1, 0, 0, (v1669.AbsoluteContentSize.Y / v49.DPIScale) + 18)
            if v1665.RefreshBoxHolderLayout then
                v1665.RefreshBoxHolderLayout()
            end
        end

        function v1670:Update(v1671)
            for v1672, v1673 in v1670.Dependencies do
                local v1674 = v1673[1]
                local v1675 = v1673[2]

                if v1674.Disabled then
                    v1668.Visible = false
                    v1670.Visible = false
                    return
                end

                if v1674.Type == "Toggle" and v1674.Value ~= v1675 then
                    v1668.Visible = false
                    v1670.Visible = false
                    return
                elseif v1674.Type == "Dropdown" then
                    if typeof(v1674.Value) == "table" then
                        if not v1674.Value[v1675] then
                            v1668.Visible = false
                            v1670.Visible = false
                            return
                        end
                    else
                        if v1674.Value ~= v1675 then
                            v1668.Visible = false
                            v1670.Visible = false
                            return
                        end
                    end
                end
            end

            v1670.Visible = true
            if not v49.Searching then
                v1668.Visible = true
                v1670:Resize()
            elseif not v1671 then
                v49:UpdateSearch(v49.SearchText)
            end
        end

        function v1670:SetupDependencies(v1676)
            for v1677, v1678 in v1676 do
                assert(typeof(v1678) == "table", "Dependency should be a table.")
                assert(v1678[1] ~= nil, "Dependency is missing element.")
                assert(v1678[2] ~= nil, "Dependency is missing expected value.")
            end

            v1670.Dependencies = v1676
            v1670:Update()
        end

        setmetatable(v1670, v815)

        table.insert(v1666.DependencyGroupboxes, v1670)
        table.insert(v49.DependencyBoxes, v1670 :: any)

        function v1670:Destroy()
            v1670.Destroyed = true

            if v1670.Connections then
                for v1679, v1680 in v1670.Connections do
                    v1680:Disconnect()
                end
            end

            for v1681, v1682 in v1670.Elements do
                if v1682.Destroy then
                    v1682:Destroy()
                end
            end

            for v1683, v1684 in v1670.DependencyBoxes do
                if v1684.Destroy then
                    v1684:Destroy()
                end
            end

            if v1668 then
                v1668:Destroy()
            end

            local v1685 = table.find(v1666.DependencyGroupboxes, v1670)
            if v1685 then
                table.remove(v1666.DependencyGroupboxes, v1685)
            end

            local v1686 = table.find(v49.DependencyBoxes, v1670)
            if v1686 then
                table.remove(v49.DependencyBoxes, v1686)
            end
        end

        return v1670
    end

    v815.__index = v1129
    v815.__namecall = function(v1687, v1688, ...)
        return v1129[v1688](v1687, ...)
    end
end

function v49:SetFont(v1689)
    if typeof(v1689) == "EnumItem" then
        v1689 = Font.fromEnum(v1689 :: any)
    end

    v49.Scheme.Font = v1689
    v49:UpdateColorsUsingRegistry()

    for v1690, v1691 in v18 do
        if v1691.DoesWrap then
            v1691:Display()
            v1691.Parent:Resize()
        end
    end

    if v49.Window and v49.Window.RefreshTitleSize then
        v49.Window:RefreshTitleSize()
    end
end

function v49:SetBackgroundImage(v1692: string | number)
    assert(typeof(v1692) == "string" or typeof(v1692) == "number", "Expected string/number got " .. typeof(v1692))

    v49.Scheme.BackgroundImage = v1692
    if v49.Window then
        v49.Window:SetBackgroundImage(v1692)
    end

    v49:UpdateColorsUsingRegistry()
end

local function v1693(): (boolean, boolean)
    local v1694 = tostring(v49.NotifySide):lower()
    return v1694:find("left") ~= nil, v1694:find("bottom") ~= nil
end

function v49:UpdateNotificationPositions(v1695: boolean?)
    local v1696, v1697 = v1693()
    local v1698, v1699, v1700 = v1696 and 0 or 1, v1697 and 1 or 0, v1697 and -1 or 1
    local v1701 = 0

    for v1702, v1703 in v409 do
        local v1704 = v49.Notifications[v1703]
        if not (v1704 and v1703.Parent) then continue end

        local v1705 = UDim2.new(v1698, 0, v1699, v1701 * v1700)
        if v1695 or not v1704.PositionInitialized then
            v1703.Position = v1705
            v1704.PositionInitialized = true

        elseif v1703.Position ~= v1705 then
            v11:Create(v1703, v49.NotifyTweenInfo, {
                Position = v1705,
            }):Play()
        end

        v1701 = v1701 + v1703.AbsoluteSize.Y / v49.DPIScale + 8
    end
end

function v49:SetNotifySide(v1706: "Left" | "Right" | "TopLeft" | "TopRight" | "BottomLeft" | "BottomRight" | string)
    v49.NotifySide = v1706

    local v1707, v1708 = v1693()
    local v1709 = Vector2.new(v1707 and 0 or 1, v1708 and 1 or 0)
    v408.AnchorPoint = v1709
    v408.Position = UDim2.new(v1709.X, v1707 and 6 or -6, v1709.Y, v1708 and -6 or 6)

    for v1710 in v49.Notifications do
        if not (v1710 and v1710.Parent) then continue end
        v1710.AnchorPoint = v1709
    end

    if v49.UpdateNotificationPositions then
        v49:UpdateNotificationPositions(true)
    end
end

function v49:Notify(...)
    local v1711 = {}
    local v1712 = select(1, ...)

    if typeof(v1712) == "table" then
        v1711.Title = tostring(v1712.Title)
        v1711.TitleColor = v1712.TitleColor

        v1711.Description = tostring(v1712.Description)
        v1711.DescriptionColor = v1712.DescriptionColor

        v1711.Time = v1712.Time or 5
        v1711.SoundId = v1712.SoundId
        v1711.Steps = v1712.Steps
        v1711.Persist = v1712.Persist

        v1711.Callback = typeof(v1712.Callback) == "function" and v1712.Callback or nil
        v1711.Closable = v1712.Closable == true

        v1711.Icon = v1712.Icon
        v1711.BigIcon = v1712.BigIcon
        v1711.IconColor = v1712.IconColor

        v1711.Volume = tonumber(v1712.Volume) or 3
    else
        v1711.Description = tostring(v1712)
        v1711.Time = select(2, ...) or 5
        v1711.SoundId = select(3, ...)
        v1711.Volume = select(4, ...) or 3
    end
    v1711.Destroyed = false

    local v1713 = false
    local v1714 = nil
    if typeof(v1711.Time) == "Instance" then
        v1714 = v1711.Time.Destroying:Connect(function()
            v1713 = true

            v1714:Disconnect()
            v1714 = nil
        end)
    end

    local v1715, v1716 = v1693()
    local v1717 = v342("Frame", {
        AnchorPoint = Vector2.new(v1715 and 0 or 1, v1716 and 1 or 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1,
        Size = UDim2.fromOffset(0, 0),
        Visible = false,
        Parent = v408,
    })

    local v1718 = v342("Frame", {
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundColor3 = "MainColor",
        Position = v1715 and UDim2.new(-1, -8, 0, 0) or UDim2.new(1, 8, 0, 0),
        Size = UDim2.new(1, 0, 0, 0),
        ZIndex = 5,
        Parent = v1717,
    })
    table.insert(
        v49.Corners,
        v342("UICorner", {
            CornerRadius = UDim.new(0, v49.CornerRadius),
            Parent = v1718,
        })
    )
    v49:AddOutline(v1718)

    local v1719 = v342("Frame", {
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 0),
        Parent = v1718,
    })
    v342("UIListLayout", {
        Padding = UDim.new(0, 4),
        Parent = v1719,
    })
    v342("UIPadding", {
        PaddingBottom = UDim.new(0, 8),
        PaddingLeft = UDim.new(0, 8),
        PaddingRight = UDim.new(0, 8),
        PaddingTop = UDim.new(0, 8),
        Parent = v1719,
    })

    local v1720
    if v1711.Closable then
        v1720 = v49:CreateIcon(v416, {
            AnchorPoint = Vector2.new(1, 0),
            ImageColor3 = "FontColor",
            ImageTransparency = 0.5,
            Position = UDim2.new(1, -8, 0, 8),
            Size = UDim2.fromOffset(14, 14),
            ZIndex = 6,
            Parent = v1718,
        }, true)

        v1720.MouseEnter:Connect(function()
            v361(v1720, { ImageTransparency = 0 })
        end)
        v1720.MouseLeave:Connect(function()
            v361(v1720, { ImageTransparency = 0.5 })
        end)
        v1720.MouseButton1Click:Connect(function()
            v1711:Destroy("user")
        end)
    end

    local v1721 = v342("Frame", {
        BackgroundTransparency = 1,
        AutomaticSize = Enum.AutomaticSize.XY,
        Size = UDim2.fromOffset(0, 0),
        Parent = v1719,
    })

    if v1711.BigIcon then
        v342("UIListLayout", {
            Padding = UDim.new(0, 8),
            FillDirection = Enum.FillDirection.Horizontal,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            Parent = v1721,
        })
    end

    local v1722
    if v1711.BigIcon then
        local v1723 = v49:GetCustomIcon(v1711.BigIcon)
        if v1723 then
            v1722 = v49:CreateIcon(v1723, {
                Size = UDim2.fromOffset(24, 24),
                ImageColor3 = v1711.IconColor or "AccentColor",
                Parent = v1721,
            })
        end
    end

    local v1724 = v342("Frame", {
        BackgroundTransparency = 1,
        AutomaticSize = Enum.AutomaticSize.XY,
        Size = UDim2.fromOffset(0, 0),
        Parent = v1721,
    })
    v342("UIListLayout", {
        Padding = UDim.new(0, 4),
        Parent = v1724,
    })

    local v1725
    if v1711.Title then
        v1725 = v342("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.fromOffset(0, 0),
            Parent = v1724,
        })
    end

    local v1726
    if v1711.Icon and v1725 then
        local v1727 = v49:GetCustomIcon(v1711.Icon)
        if v1727 then
            v1726 = v49:CreateIcon(v1727, {
                AnchorPoint = Vector2.new(0, 0.5),
                Position = UDim2.new(0, 0, 0.5, 1),
                Size = UDim2.fromOffset(15, 15),
                ImageColor3 = v1711.IconColor or "FontColor",
                Parent = v1725,
            })
        end
    end

    local v1728
    local v1729
    local v1730 = 0
    local v1731 = 0

    local v1732

    if v1711.Title then
        v1728 = v342("TextLabel", {
            AutomaticSize = Enum.AutomaticSize.None,
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.new(0, (v1726 and 21 or 0), 0.5, 0),
            Size = UDim2.fromScale(0, 0),
            Text = v1711.Title,
            TextColor3 = v1711.TitleColor or "FontColor",
            TextSize = 15,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Center,
            TextWrapped = true,
            Parent = v1725,
        })
    end

    if v1711.Description then
        v1729 = v342("TextLabel", {
            AutomaticSize = Enum.AutomaticSize.None,
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(0, 0),
            Text = v1711.Description,
            TextColor3 = v1711.DescriptionColor or "FontColor",
            TextSize = 14,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextWrapped = true,
            Parent = v1724,
        })
    end

    function v1711:Resize()
        local v1733 = v1722 and 32 or 0
        local v1734 = v1726 and 21 or 0
        local v1735 = v1711.Closable and 20 or 0
        local v1736 = math.max(
            40,
            (v408.AbsoluteSize.X / v49.DPIScale) - 24 - v1733 - v1735
        )

        if v1728 then
            local v1737, v1738 = v49:GetTextBounds(v1728.Text, v1728.FontFace, v1728.TextSize, v1736 - v1734)
            v1728.Size = UDim2.fromOffset(v1737, v1738)
            v1730 = v1737 + v1734
            v1725.Size = UDim2.fromOffset(v1730, math.max(v1738, v1726 and 16 or 0))
        end

        if v1729 then
            local v1739, v1740 = v49:GetTextBounds(v1729.Text, v1729.FontFace, v1729.TextSize, v1736)
            v1729.Size = UDim2.fromOffset(v1739, v1740)
            v1731 = v1739
        end

        v1717.Size = UDim2.fromOffset(math.max(v1730, v1731) + 24 + v1733 + v1735, 0)

        if v49.Notifications[v1717] then
            task.defer(function()
                if v1711.Destroyed or not v1717.Parent then
                    return
                end

                if v1717.AbsoluteSize.Y <= 0 then
                    task.defer(function()
                        if v1711.Destroyed or not v1717.Parent then
                            return
                        end

                        v49:UpdateNotificationPositions(true)
                    end)
                    return
                end

                v49:UpdateNotificationPositions(true)
            end)
        end
    end

    function v1711:ChangeTitle(v1741)
        if v1728 then
            v1711.Title = tostring(v1741)
            v1728.Text = v1711.Title
            v1711:Resize()
        end
    end

    function v1711:ChangeDescription(v1742)
        if v1729 then
            v1711.Description = tostring(v1742)
            v1729.Text = v1711.Description
            v1711:Resize()
        end
    end

    function v1711:ChangeStep(v1743)
        if v1732 and v1711.Steps then
            v1743 = math.clamp(v1743 or 0, 0, v1711.Steps)
            v1732.Size = UDim2.fromScale(v1743 / v1711.Steps, 1)
        end
    end

    function v1711:Destroy(v1744)
        if v1711.Destroyed then
            return
        end

        v1744 = v1744 or "script"
        v1711.Destroyed = true

        if v1711.Callback then
            pcall(v1711.Callback, v1744)
        end

        if typeof(v1711.Time) == "Instance" then
            pcall(v1711.Time.Destroy, v1711.Time)
        end

        if v1714 then
            v1714:Disconnect()
        end

        if v1717 then
            local v1745 = table.find(v409, v1717)
            if v1745 then
                table.remove(v409, v1745)
            end
        end

        v49:UpdateNotificationPositions()

        v11
            :Create(v1718, v49.NotifyTweenInfo, {
                Position = v1693() and UDim2.new(-1, -8, 0, -2) or UDim2.new(1, 8, 0, -2),
            })
            :Play()

        task.delay(v49.NotifyTweenInfo.Time, function()
            v49.Notifications[v1717] = nil
            v1717:Destroy()
        end)
    end

    local v1746 = v342("Frame", {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 7),
        Visible = (v1711.Persist ~= true and typeof(v1711.Time) ~= "Instance") or typeof(v1711.Steps) == "number",
        Parent = v1719,
    })
    local v1747 = v342("Frame", {
        BackgroundColor3 = "BackgroundColor",
        BorderColor3 = "OutlineColor",
        BorderSizePixel = 1,
        Position = UDim2.fromOffset(0, 3),
        Size = UDim2.new(1, 0, 0, 2),
        Parent = v1746,
    })
    v1732 = v342("Frame", {
        BackgroundColor3 = "AccentColor",
        Size = UDim2.fromScale(1, 1),
        Parent = v1747,
    })

    if typeof(v1711.Time) == "Instance" then
        v1732.Size = UDim2.fromScale(0, 1)
    end
    if v1711.SoundId then
        local v1748 = v1711.SoundId
        if typeof(v1748) == "number" then
            v1748 = string.format("rbxassetid://%d", v1748)
        end

        v342("Sound", {
            SoundId = v1748,
            Volume = tonumber(v1711.Volume) or 3,
            PlayOnRemove = true,
            Parent = v7,
        }):Destroy()
    end

    v1711.Holder = v1718

    table.insert(v409, v1717)
    v49.Notifications[v1717] = v1711

    v1711:Resize()

    v1717.Visible = true
    v11:Create(v1718, v49.NotifyTweenInfo, {
        Position = UDim2.fromOffset(0, 0),
    }):Play()

    task.defer(function()
        if not v1711.Destroyed then
            v49:UpdateNotificationPositions(true)
        end
    end)

    task.delay(v49.NotifyTweenInfo.Time, function()
        if v1711.Persist then
            return
        elseif typeof(v1711.Time) == "Instance" then
            repeat
                task.wait()
            until v1713 or v1711.Destroyed
        else
            v11
                :Create(v1732, TweenInfo.new(v1711.Time, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut), {
                    Size = UDim2.fromScale(0, 1),
                })
                :Play()
            task.wait(v1711.Time)
        end

        v1711:Destroy("timer")
    end)

    return v1711
end

function v49:CreateWindow(v1749)
    v1749 = v49:Validate(v1749, v50.Window)
    local v1750: Vector2 = workspace.CurrentCamera.ViewportSize
    if v6:IsStudio() and v1750.X <= 5 and v1750.Y <= 5 then
        repeat
            v1750 = workspace.CurrentCamera.ViewportSize
            task.wait()
        until v1750.X > 5 and v1750.Y > 5
    end

    local v1751 = v1750.X - 64
    local v1752 = v1750.Y - 64

    v49.OriginalMinSize =
        Vector2.new(math.min(v49.OriginalMinSize.X, v1751), math.min(v49.OriginalMinSize.Y, v1752))
    v49.MinSize = Vector2.new(math.min(v1749.MinContainerWidth, v1751), v49.OriginalMinSize.Y)

    v1749.Size = UDim2.fromOffset(
        math.clamp(v1749.Size.X.Offset, v49.MinSize.X, v1751),
        math.clamp(v1749.Size.Y.Offset, v49.MinSize.Y, v1752)
    )
    if typeof(v1749.Font) == "EnumItem" then
        v1749.Font = Font.fromEnum(v1749.Font :: any)
    end
    v1749.CornerRadius = math.min(v1749.CornerRadius, 20)

    local v1753 = v1749.TabButtonsStyle

    --// Old Naming \\--
    if v1749.Compact ~= nil then
        v1749.SidebarCompacted = v1749.Compact
    end
    if v1749.SidebarMinWidth ~= nil then
        v1749.MinSidebarWidth = v1749.SidebarMinWidth
    end
    v1749.MinSidebarWidth = math.max(64 + v1753.Padding * 2, v1749.MinSidebarWidth)
    v1749.SidebarCompactWidth = math.max(40 + v1753.Padding * 2, v1749.SidebarCompactWidth)
    v1749.SidebarCollapseThreshold = math.clamp(v1749.SidebarCollapseThreshold, 0.1, 0.9)
    v1749.CompactWidthActivation = math.max(40 + v1753.Padding * 2, v1749.CompactWidthActivation)
    v1749.SnapDistance = math.max(0, v1749.SnapDistance)
    v1749.SnapMargin = math.max(0, v1749.SnapMargin)

    v49.CornerRadius = v1749.CornerRadius
    v49:SetNotifySide(v1749.NotifySide)
    v49.ShowCustomCursor = v1749.ShowCustomCursor
    v49.Scheme.Font = v1749.Font
    v49.ToggleKeybind = v1749.ToggleKeybind
    v49.GlobalSearch = v1749.GlobalSearch

    v49.Animations = v1749.Animations
    v49.TabTransitionInfo = TweenInfo.new(
        math.max(0, v1749.TabTransitionTime or 0.22),
        Enum.EasingStyle.Quad,
        Enum.EasingDirection.Out
    )
    v49.TabSwipeOffset = math.max(1, v1749.TabSwipeOffset or 26)
    v49.TabSwipeFrom = v1749.TabSwipeFrom or "right"

    local v1754 = v1749.SearchbarSize == UDim2.fromScale(1, 1)
    local v1755
    local v1756
    local v1757
    local v1758
    local v1759
    local v1760
    local v1761
    local v1762
    local v1763
    local v1764
    local v1765
    local v1766
    local v1767
    local v1768
    local v1769 = false
    local v1770
    local v1771
    local v1772
    local v1773
    local v1774 = {
        Enabled = v1749.Snapping,
        Distance = v1749.SnapDistance,
        Margin = v1749.SnapMargin,
        AvoidCoreGui = v1749.SnapAvoidCoreGui,
    }

    local v1775 = math.ceil(v1749.Size.X.Offset * 0.3)
    local v1776 = v1749.SidebarCompacted
    local v1777 = v1775
    local v1778

    do
        local v1779, v1780, v1781, v1782, v1783 = v49:AddDraggableMenu("Keybinds")
        v1779.AnchorPoint = Vector2.new(0, 0.5)
        v1779.Position = UDim2.new(0, 6, 0.5, 0)
        v1779.Visible = false
        v1783.PaddingRight = UDim.new(0, 34)

        local v1784 = v342("Frame", {
            AnchorPoint = Vector2.new(1, 0.5),
            AutomaticSize = Enum.AutomaticSize.X,
            BackgroundTransparency = 1,
            Position = UDim2.new(1, -8, 0, 17),
            Size = UDim2.fromOffset(0, 22),
            ZIndex = 2,
            Parent = v1779,
        })
        v342("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Right,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            Padding = UDim.new(0, 4),
            Parent = v1784,
        })

        local v1785 = v49:CreateIcon(v417, {
            ImageColor3 = "FontColor",
            LayoutOrder = 1,
            Size = UDim2.fromOffset(18, 18),
            Visible = false,
            ZIndex = 2,
            Parent = v1784,
        }, true)

        local v1786 = v49:CreateIcon(v411, {
            ImageColor3 = "FontColor",
            LayoutOrder = 2,
            Rotation = 180,
            Size = UDim2.fromOffset(18, 18),
            ZIndex = 2,
            Parent = v1784,
        }, true)

        local v1787, v1788, v1789, v1790, v1791 = v49:AddDraggableMenu("Visible Keybinds")
        v1787.Visible = false
        v1791.PaddingRight = UDim.new(0, 34)

        local v1792 = v49:CreateIcon(v416, {
            AnchorPoint = Vector2.new(1, 0.5),
            ImageColor3 = "FontColor",
            Position = UDim2.new(1, -8, 0, 17),
            Size = UDim2.fromOffset(18, 18),
            ZIndex = 2,
            Parent = v1787,
        }, true)

        local v1793 = {
            VisibilityControl = false,
            Collapsed = false,
            SettingsOpen = false,
            Frame = v1779,
            Container = v1780,
            SettingsFrame = v1787,
            SettingsContainer = v1788,
        }

        function v1793:RefreshSettings()
            for v1794, v1795 in v1788:GetChildren() do
                if v1795:IsA("GuiObject") and not v1795:IsA("UIListLayout") and not v1795:IsA("UIPadding") then
                    v1795:Destroy()
                end
            end

            for v1796, v1797 in v21 do
                if v1797.Type ~= "KeyPicker" or v1797.NoUI == true then
                    continue
                end

                local v1798 = v342("TextButton", {
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 0, 16),
                    Text = "",
                    Parent = v1788,
                })

                local v1799 = v1797.MenuVisible ~= false
                v342("TextLabel", {
                    AutomaticSize = Enum.AutomaticSize.X,
                    BackgroundTransparency = 1,
                    Position = UDim2.fromOffset(22, 0),
                    Size = UDim2.fromScale(0, 1),
                    Text = ("[%s] %s (%s)"):format(
                        v1797.DisplayValue or v1797.Value or "None",
                        v1797.Text or tostring(v1796),
                        v1797.Mode or "Toggle"
                    ),
                    TextSize = 14,
                    TextTransparency = v1799 and 0 or 0.5,
                    Parent = v1798,
                })

                local v1800 = v342("Frame", {
                    AnchorPoint = Vector2.new(0, 0.5),
                    BackgroundColor3 = "MainColor",
                    Position = UDim2.fromScale(0, 0.5),
                    Size = UDim2.fromOffset(14, 14),
                    Parent = v1798,
                })
                table.insert(
                    v49.Corners,
                    v342("UICorner", {
                        CornerRadius = UDim.new(0, v49.CornerRadius / 2),
                        Parent = v1800,
                    })
                )
                v342("UIStroke", {
                    Color = "OutlineColor",
                    Parent = v1800,
                })

                v49:CreateIcon(v410, {
                    ImageColor3 = "FontColor",
                    ImageTransparency = v1799 and 0 or 1,
                    Position = UDim2.fromOffset(2, 2),
                    Size = UDim2.new(1, -4, 1, -4),
                    Parent = v1800,
                })

                v1798.MouseButton1Click:Connect(function()
                    local v1801 = v21[v1796]
                    if not (v1801 and v1801.Type == "KeyPicker" and v1801.SetMenuVisibility) then
                        return
                    end

                    v1801:SetMenuVisibility(v1801.MenuVisible == false)
                end)
            end
        end

        function v1793:SetCollapsed(v1802: boolean)
            v1802 = v1802 == true
            v1793.Collapsed = v1802

            v1780.Visible = not v1802
            v1782.Visible = not v1802

            if v1802 then
                local v1803 = math.max(160, v1779.AbsoluteSize.X / v49.DPIScale)
                v1779.AutomaticSize = Enum.AutomaticSize.None
                v1779.Size = UDim2.fromOffset(v1803, 34)
                v1786.Rotation = 0
            else
                v1779.AutomaticSize = Enum.AutomaticSize.XY
                v1779.Size = UDim2.fromOffset(0, 0)
                v1786.Rotation = 180
            end
        end

        function v1793:ToggleCollapsed()
            v1793:SetCollapsed(not v1793.Collapsed)
        end

        function v1793:SetSettingsOpen(v1804: boolean)
            v1804 = v1804 == true
            if v1804 and not v1793.VisibilityControl then
                return
            end

            v1793.SettingsOpen = v1804
            v1787.Visible = v1804

            if v1804 then
                v1793:RefreshSettings()

                local v1805 = v401.AbsoluteSize
                local v1806 = v1779.AbsolutePosition - v401.AbsolutePosition
                local v1807 = v1779.AbsoluteSize
                local v1808 = v1787.AbsoluteSize

                local v1809 = v1806.X + v1807.X + 8
                if v1809 + v1808.X > v1805.X then
                    v1809 = v1806.X - v1808.X - 8
                end

                v1787.Position = UDim2.fromOffset(
                    math.clamp(v1809, 0, math.max(0, v1805.X - v1808.X)),
                    math.clamp(v1806.Y, 0, math.max(0, v1805.Y - v1808.Y))
                )
            end
        end

        function v1793:ToggleSettings()
            v1793:SetSettingsOpen(not v1793.SettingsOpen)
        end

        function v1793:SetVisibilityControl(v1810: boolean)
            v1810 = v1810 == true
            v1793.VisibilityControl = v1810
            v1785.Visible = v1810
            v1783.PaddingRight = UDim.new(0, v1810 and 56 or 34)

            if not v1810 then
                v1793:SetSettingsOpen(false)
            end
        end

        function v1793:Destroy()
            local v1811 = table.find(v49.DraggableElements, v1787)
            if v1811 then
                table.remove(v49.DraggableElements, v1811)
            end

            v1787:Destroy()
            v1793.SettingsFrame = nil
            v1793.SettingsContainer = nil
            v1793.SettingsOpen = false
            v49.KeybindMenu = nil
        end

        v1785.MouseButton1Click:Connect(function()
            v1793:ToggleSettings()
        end)
        v1786.MouseButton1Click:Connect(function()
            v1793:ToggleCollapsed()
        end)
        v1792.MouseButton1Click:Connect(function()
            v1793:SetSettingsOpen(false)
        end)

        v49.KeybindFrame = v1779
        v49.KeybindContainer = v1780
        v49.KeybindMenu = v1793

        v1755 = v342("TextButton", {
            BackgroundColor3 = function()
                return v49:GetBetterColor(v49.Scheme.BackgroundColor, -1)
            end,
            Name = "Main",
            Text = "",
            Position = v1749.Position,
            Size = v1749.Size,
            Visible = false,
            Parent = v398,
        })
        table.insert(
            v49.Corners,
            v342("UICorner", {
                CornerRadius = UDim.new(0, v1749.CornerRadius),
                Parent = v1755,
            })
        )
        table.insert(
            v49.Scales,
            v342("UIScale", {
                Parent = v1755,
            })
        )
        v49:AddOutline(v1755)
        v49:MakeLine(v1755, {
            Position = UDim2.fromOffset(0, 48),
            Size = UDim2.new(1, 0, 0, 1),
        })

        v1756 = v342("Frame", {
            BackgroundColor3 = "OutlineColor",
            Position = UDim2.fromOffset(v1775, 0),
            Size = UDim2.new(0, 1, 1, -21),
            Parent = v1755,
            ZIndex = 2
        })

        local v1812 = v49:GetCustomIcon(v1749.BackgroundImage)
        v1769 = v1812 ~= nil
        v1768 = v342("ImageLabel", {
            Active = false,
            Position = UDim2.fromScale(0, 0),
            Size = UDim2.fromScale(1, 1),
            ScaleType = Enum.ScaleType.Stretch,
            ZIndex = v402.ZIndex + 1,
            BackgroundTransparency = 1,
            ImageTransparency = 0.75,
            Visible = false,
            Parent = v398,
        })
        v335(v356(v1812), v1768)

        table.insert(
            v49.Corners,
            v342("UICorner", {
                CornerRadius = UDim.new(0, v1749.CornerRadius),
                Parent = v1768,
            })
        )

        v49:GiveSignal(v6.RenderStepped:Connect(function()
            if not (v1768 and v1755) then
                return
            end

            local v1813 = v1769 and v1755.Visible
            v1768.Visible = v1813

            if not v1813 then
                return
            end

            v1768.Position = UDim2.fromOffset(
                v1755.AbsolutePosition.X,
                v1755.AbsolutePosition.Y
            )
            v1768.Size = UDim2.fromOffset(
                v1755.AbsoluteSize.X,
                v1755.AbsoluteSize.Y
            )
        end))

        if v1749.Center then
            v1755.Position = UDim2.new(0.5, -v1755.Size.X.Offset / 2, 0.5, -v1755.Size.Y.Offset / 2)
        end

        --// Top Bar \\-
        v1773 = v342("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 48),
            Parent = v1755,
        })
        v49:MakeDraggable(v1755, v1773, false, true, v1774)

        --// Title \\--
        v1757 = v342("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.new(0, v1775, 1, 0),
            Parent = v1773,
        })
        v342("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            Padding = UDim.new(0, 6),
            Parent = v1757,
        })

        if v1749.Icon then
            v1759 = v49:CreateIcon(v49:GetCustomIcon(v1749.Icon), {
                Size = v1749.IconSize,
                Parent = v1757,
            })
        else
            v1759 = v342("TextLabel", {
                BackgroundTransparency = 1,
                Size = v1749.IconSize,
                Text = v1749.Title:sub(1, 1),
                TextScaled = true,
                Visible = false,
                Parent = v1757,
            })
        end

        v1758 = v342("TextLabel", {
            BackgroundTransparency = 1,
            Size = UDim2.fromOffset(0, 0),
            Text = v1749.Title,
            TextSize = 20,
            TextTruncate = Enum.TextTruncate.AtEnd,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Center,
            Parent = v1757,
        })

        v1778 = function()
            local v1814 = 0
            if v1759 and v1759.Visible then
                v1814 = v1759.Size.X.Offset + 6
            end

            local v1815 = math.max(0, (v1757.AbsoluteSize.X / v49.DPIScale) - v1814 - 12)
            local v1816 = v49:GetTextBounds(v1758.Text, v49.Scheme.Font, v1758.TextSize)
            v1758.Size = UDim2.new(0, math.min(v1816, v1815), 1, 0)
        end
        v1778()

        --// Top Right Bar \\--
        v1760 = v342("Frame", {
            AnchorPoint = Vector2.new(1, 0.5),
            BackgroundTransparency = 1,
            Position = UDim2.new(1, -49, 0.5, 0),
            Size = UDim2.new(1, -v1775 - 57 - 1, 1, -16),
            Parent = v1773,
        })

        v342("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            Padding = UDim.new(0, 8),
            Parent = v1760,
        })

        v1762 = v342("Frame", {
            Size = UDim2.fromScale(v1749.DisableSearch and 1 or 0.5, 1),
            Visible = false,
            BackgroundTransparency = 1,
            Parent = v1760,
        })

        v342("UIFlexItem", {
            FlexMode = Enum.UIFlexMode.Grow,
            Parent = v1762,
        })

        v342("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            Parent = v1762,
        })

        v342("UIPadding", {
            PaddingBottom = UDim.new(0, 8),
            PaddingLeft = UDim.new(0, 8),
            PaddingRight = UDim.new(0, 8),
            PaddingTop = UDim.new(0, 8),
            Parent = v1762,
        })

        v1763 = v342("TextLabel", {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            Text = "",
            TextSize = 14,
            TextXAlignment = Enum.TextXAlignment.Left,
            Parent = v1762,
        })

        v1764 = v342("TextLabel", {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            Text = "",
            TextWrapped = true,
            TextSize = 14,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextTransparency = 0.5,
            Parent = v1762,
        })

        v1761 = v342("TextBox", {
            BackgroundColor3 = "MainColor",
            PlaceholderText = "Search",
            Size = v1749.SearchbarSize,
            TextScaled = true,
            Visible = not (v1749.DisableSearch or false),
            Parent = v1760,
        })
        v342("UIFlexItem", {
            FlexMode = Enum.UIFlexMode.Shrink,
            Parent = v1761,
        })
        table.insert(
            v49.Corners,
            v342("UICorner", {
                CornerRadius = UDim.new(0, v1749.CornerRadius),
                Parent = v1761,
            })
        )
        v342("UIPadding", {
            PaddingBottom = UDim.new(0, 8),
            PaddingLeft = UDim.new(0, 8),
            PaddingRight = UDim.new(0, 8),
            PaddingTop = UDim.new(0, 8),
            Parent = v1761,
        })
        local v1817 = v342("UIStroke", {
            Color = "OutlineColor",
            Parent = v1761,
        })

        v49:GiveSignal(v1761.Focused:Connect(function()
            v49.Registry[v1817].Color = "AccentColor"
            v11:Create(v1817, v49.TweenInfo, {
                Color = v49.Scheme.AccentColor,
            }):Play()
        end))

        v49:GiveSignal(v1761.FocusLost:Connect(function()
            v49.Registry[v1817].Color = "OutlineColor"
            v11:Create(v1817, v49.TweenInfo, {
                Color = v49.Scheme.OutlineColor,
            }):Play()
        end))

        local v1818 = v49:GetIcon("search")
        if v1818 then
            v49:CreateIcon(v1818, {
                ImageColor3 = "FontColor",
                ImageTransparency = 0.5,
                Size = UDim2.fromScale(1, 1),
                SizeConstraint = Enum.SizeConstraint.RelativeYY,
                Parent = v1761,
            })
        end

        if v414 then
            v49:CreateIcon(v414, {
                AnchorPoint = Vector2.new(1, 0.5),
                ImageColor3 = "OutlineColor",
                Position = UDim2.new(1, -10, 0.5, 0),
                Size = UDim2.fromOffset(28, 28),
                SizeConstraint = Enum.SizeConstraint.RelativeYY,
                Parent = v1773,
            })
        end

        --// Bottom Bar \\--
        local v1819 = v342("Frame", {
            AnchorPoint = Vector2.new(0, 1),
            BackgroundTransparency = 1,
            ClipsDescendants = true,
            Position = UDim2.fromScale(0, 1),
            Size = UDim2.new(1, 0, 0, 20),
            ZIndex = 3,
            Parent = v1755,
        })

        v1770 = v342("Frame", {
            AnchorPoint = Vector2.new(0, 1),
            BackgroundColor3 = function()
                return v49:GetBetterColor(v49.Scheme.BackgroundColor, 4)
            end,
            Position = UDim2.fromScale(0, 1),
            Size = UDim2.new(1, 0, 0, math.max(20, v1749.CornerRadius * 2)),
            ZIndex = 3,
            Parent = v1819,
        })
        v49:MakeLine(v1755, {
            AnchorPoint = Vector2.new(0, 1),
            Position = UDim2.new(0, 0, 1, -20),
            Size = UDim2.new(1, 0, 0, 1),
            ZIndex = 3,
        })

        local v1820 = v342("Frame", {
            AnchorPoint = Vector2.new(0, 1),
            BackgroundTransparency = 1,
            Position = UDim2.fromScale(0, 1),
            Size = UDim2.new(1, 0, 0, 20),
            ZIndex = 4,
            Parent = v1755,
        })
        v1771 = v342("UICorner", {
            TopLeftRadius = UDim.new(0, 0),
            TopRightRadius = UDim.new(0, 0),
            BottomLeftRadius = UDim.new(0, v1749.CornerRadius),
            BottomRightRadius = UDim.new(0, v1749.CornerRadius),
            Parent = v1770,
        })

        --// Footer \\-
        v1772 = v342("TextLabel", {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            Text = v1749.Footer,
            TextSize = 14,
            TextTransparency = 0.5,
            Parent = v1820,
        })

        --// Resize Button \\--
        if v1749.Resizable then
            v1765 = v342("TextButton", {
                AnchorPoint = Vector2.new(1, 0),
                BackgroundTransparency = 1,
                Position = UDim2.new(1, -v1749.CornerRadius / 4, 0, 0),
                Size = UDim2.fromScale(1, 1),
                SizeConstraint = Enum.SizeConstraint.RelativeYY,
                Text = "",
                Parent = v1820,
            })

            v49:MakeResizable(v1755, v1765, function()
                for v1821, v1822 in v49.Tabs do
                    v1822:Resize(true)
                end
            end)
        end

        v49:CreateIcon(v412, {
            ImageColor3 = "FontColor",
            ImageTransparency = 0.5,
            Position = UDim2.fromOffset(2, 2),
            Size = UDim2.new(1, -4, 1, -4),
            Parent = v1765,
        })

        --// Tabs \\--
        v1766 = v342("ScrollingFrame", {
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            BackgroundColor3 = "BackgroundColor",
            CanvasSize = UDim2.fromScale(0, 0),
            Position = UDim2.fromOffset(0, 49),
            ScrollBarImageTransparency = 1,
            ScrollBarThickness = 0,
            Size = UDim2.new(0, v1775, 1, -70),
            Parent = v1755,
        })
        v342("UIListLayout", {
            Padding = UDim.new(0, v1753.Gap),
            Parent = v1766,
        })
        v342("UIPadding", {
            PaddingBottom = UDim.new(0, v1753.Padding),
            PaddingLeft = UDim.new(0, v1753.Padding),
            PaddingRight = UDim.new(0, v1753.Padding),
            PaddingTop = UDim.new(0, v1753.Padding),
            Parent = v1766,
        })

        --// Container \\--
        v1767 = v342("Frame", {
            AnchorPoint = Vector2.new(1, 0),
            BackgroundColor3 = function()
                return v49:GetBetterColor(v49.Scheme.BackgroundColor, 1)
            end,
            ClipsDescendants = true,
            Name = "Container",
            Position = UDim2.new(1, 0, 0, 49),
            Size = UDim2.new(1, -v1775 - 1, 1, -70),
            Parent = v1755,
        })
        v342("UIPadding", {
            PaddingBottom = UDim.new(0, 0),
            PaddingLeft = UDim.new(0, 6),
            PaddingRight = UDim.new(0, 6),
            PaddingTop = UDim.new(0, 0),
            Parent = v1767,
        })

        v49.WindowContainer = v1767
    end

    --// Window Table \\--
    local v1823 = {}
    local v1824 = false

    local function v1825(v1826, v1827, v1828)
        local v1829 = v1826[v1827]
        if v1829.Offset == 0 and v1829.Scale == 0 then
            return
        end

        v1826[v1827] = v1828
    end

    function v1823:ChangeTitle(v1830)
        assert(typeof(v1830) == "string", "Expected string for title got: " .. typeof(v1830))

        v1758.Text = v1830
        v1749.Title = v1830
        v1778()
    end

    function v1823:RefreshTitleSize()
        v1778()
    end

    function v1823:SetBackgroundImage(v1831: string)
        local v1832 = false

        if typeof(v1831) == "string" then
            local v1833 = v49:GetCustomIcon(v1831)

            if v1833 then
                v1832 = true

                v335(v356(v1833), v1768)
            elseif v1831:match("http://") or v1831:match("https://") then
                local v1834 = v1831:match("(.+)%..+$")
                local v1835, v1836 = v1831:match("^(https?://)([^/]+)");

                if v1834 and v1836 then
                    local v1837 = string.sub(v1831, #v1834 + 1, #v1831)
                    local v1838 = v1834:gsub("\\", "/"):find("/[^/]*$")
                    local v1839 = v1838 and v1831:sub(v1838 + 1) or nil

                    if v1839 then
                        v1832 = true

                        local v1840 = v1836 .. v1839
                        if #v1840 > 255 then
                            local v1841 = 255 - #v1836 - #v1837
                            if v1841 < 0 then
                                v1840 = v1836 .. v1837
                            else
                                v1840 = v1836 .. string.sub(v1839:sub(1, #v1839 - #v1837), 1, v1841) .. v1837
                            end
                        end

                        if v25[v1839] == nil then
                            v24.AddAsset(v1839, 0, v1831)
                        else
                            v24.DownloadAsset(v1839, true)
                        end

                        v335(v356({ Url = v24.GetAsset(v1839) }), v1768)
                    end
                end
            end
        end

        if not v1832 then
            v335(v356(nil), v1768)
        end

        v1769 = v1832
        v1749.BackgroundImage = v1831
    end

    function v1823:SetFooter(v1842: string)
        assert(typeof(v1842) == "string", "Expected string for footer got: " .. typeof(v1842))

        v1772.Text = v1842
        v1749.Footer = v1842
    end

    function v1823:SetAlwaysOnTop(v1843: boolean)
        v1749.AlwaysOnTop = v1843 == true
        v395(v49.ScreenGui, v1749.AlwaysOnTop)
    end

    function v1823:SetSnapping(v1844: boolean, v1845: number?, v1846: number?, v1847: boolean?)
        v1749.Snapping = v1844 == true
        v1774.Enabled = v1749.Snapping

        if v1845 then
            v1749.SnapDistance = math.max(0, v1845)
            v1774.Distance = v1749.SnapDistance
        end

        if v1846 then
            v1749.SnapMargin = math.max(0, v1846)
            v1774.Margin = v1749.SnapMargin
        end

        if v1847 ~= nil then
            v1749.SnapAvoidCoreGui = v1847 == true
            v1774.AvoidCoreGui = v1749.SnapAvoidCoreGui
        end
    end

    function v1823:SetCornerRadius(v1848: number)
        assert(typeof(v1848) == "number", "Expected number for Radius got: " .. typeof(v1848))
        v1848 = math.min(v1848, 20)

        local v1849 = UDim.new(0, v1848 / 2)
        local v1850 = UDim.new(0, v1848)
        local v1851 = v49.CornerRadius / 2

        for v1852, v1853 in v49.Corners do
            if math.abs(v1853.CornerRadius.Offset - v1851) < 0.001 then
                v1853.CornerRadius = v1849
            else
                v1853.CornerRadius = v1850
            end
        end

        for v1854, v1855 in v49.SpecificCorners do
            v1825(v1855, "TopRightRadius", v1849)
            v1825(v1855, "TopLeftRadius", v1849)
            v1825(v1855, "BottomRightRadius", v1849)
            v1825(v1855, "BottomLeftRadius", v1849)
        end

        v49.CornerRadius = v1848
        v1749.CornerRadius = v1848

        if v1765 then
            v1765.Position = UDim2.new(1, -v1848 / 4, 0, 0)
        end
        if v1771 then
            v1770.Size = UDim2.new(1, 0, 0, math.max(20, v1848 * 2))
            v1771.BottomLeftRadius = v1850
            v1771.BottomRightRadius = v1850
        end

        for v1856, v1857 in v49.ContextMenus do
            if v1857.Destroyed then
                continue
            end

            if typeof(v1857.ActiveCallback) ~= "function" then
                continue
            end

            if not v1857.Active then
                local v1858 = false
                for v1859, v1860 in v49.ContextMenus do
                    if v1860 == v1857 then 
                        continue
                    end
   
                    if v1860.Active and v1860.Holder == v1857.Holder then
                        v1858 = true
                        break
                    end
                end

                if v1858 then
                    continue
                end

                v1857.ActiveCallback(false)
                continue
            end

            v1857.ActiveCallback(true)
        end

        for v1861, v1862 in v21 do
            if v1862.Type == "Dropdown" and v1862.RefreshPool then
                v1862:RefreshPool()
            end
        end

        for v1863, v1864 in v49.Tabs do
            if v1864.IsKeyTab then
                continue
            end

            for v1865, v1866 in v1864.Tabboxes do
                v1866:UpdateCorners()
            end
        end
    end

    function v1823:SetAnimations(v1867: { [string]: boolean }?, v1868: number?, v1869: number?, v1870: ("left" | "right" | "top" | "bottom" | string)?)
        if typeof(v1867) == "table" then
            v1749.Animations = v1867
            v49.Animations = v1867
        end

        if typeof(v1868) == "number" then
            local v1871 = TweenInfo.new(
                math.max(0, v1868 or 0.22),
                Enum.EasingStyle.Quad,
                Enum.EasingDirection.Out
            )

            v1749.TabTransitionInfo = v1871
            v49.TabTransitionInfo = v1871
        end

        if typeof(v1869) == "number" then
            v1869 = math.max(1, v1869)

            v1749.TabSwipeOffset = v1869
            v49.TabSwipeOffset = v1869
        end

        if typeof(v1870) == "string" then
            v1870 = string.lower(v1870)

            v1749.TabSwipeFrom = v1870
            v49.TabSwipeFrom = v1870
        end
    end

    local function v1872()
        v1776 = v1823:GetSidebarWidth() == v1749.SidebarCompactWidth
        if v1749.DisableCompactingSnap then
            v1776 = v1823:GetSidebarWidth() <= v1749.CompactWidthActivation
        end

        v1758.Visible = not v1776
        if not v1749.Icon then
            v1759.Visible = v1776
        end

        for v1873, v1874 in v49.TabButtons do
            if not v1874.Icon then
                continue
            end

            v1874.Label.Visible = not v1776
            v1874.Padding.PaddingBottom = UDim.new(0, v1776 and 6 or 11)
            v1874.Padding.PaddingLeft = UDim.new(0, v1776 and 6 or 12)
            v1874.Padding.PaddingRight = UDim.new(0, v1776 and 6 or 12)
            v1874.Padding.PaddingTop = UDim.new(0, v1776 and 6 or 11)
            v1874.Icon.SizeConstraint = v1776 and Enum.SizeConstraint.RelativeXY or Enum.SizeConstraint.RelativeYY
        end
    end

    function v1823:IsSidebarCompacted()
        return v1776
    end

    function v1823:SetCompact(v1875)
        v1823:SetSidebarWidth(v1875 and v1749.SidebarCompactWidth or v1777)
    end

    function v1823:GetSidebarWidth()
        return v1766.Size.X.Offset
    end

    function v1823:SetSidebarWidth(v1876)
        v1876 = math.clamp(v1876, 48, v1755.Size.X.Offset - v1749.MinContainerWidth - 1)

        v1756.Position = UDim2.fromOffset(v1876, 0)

        v1757.Size = UDim2.new(0, v1876, 1, 0)
        v1760.Size = UDim2.new(1, -v1876 - 57 - 1, 1, -16)
        v1766.Size = UDim2.new(0, v1876, 1, -70)
        v1767.Size = UDim2.new(1, -v1876 - 1, 1, -70)

        if v1749.EnableCompacting then
            v1872()
        end
    
        v1778()
        if not v1776 then
            v1777 = v1876
        end
    end

    function v1823:ShowTabInfo(v1877, v1878)
        v1763.Text = v1877
        v1764.Text = v1878 or ""
        v1764.Visible = typeof(v1878) == "string" and v1878 ~= ""

        if v1754 then
            v1761.Size = UDim2.fromScale(0.5, 1)
        end
        v1762.Visible = true
    end

    function v1823:HideTabInfo()
        v1762.Visible = false
        if v1754 then
            v1761.Size = UDim2.fromScale(1, 1)
        end
    end

    local function v1879(v1880, ...)
        local v1881 = nil
        local v1882 = nil
        local v1883 = nil
        local v1884 = nil
        local v1885 = nil
        local v1886 = false

        if select("#", ...) == 1 and typeof(...) == "table" then
            local v1887 = select(1, ...)
            v1881 = v1887.Name or "Tab"
            v1882 = v1887.Icon
            v1883 = v1887.Description
            v1884 = v1887.Tooltip
            v1885 = v1887.Order
            v1886 = v1887.SubTabs == true and v1880 == nil
        else
            v1881 = select(1, ...)
            v1882 = select(2, ...)
            v1883 = select(3, ...)
            v1885 = select(4, ...)
        end

        if not tonumber(v1885) then
            v1885 = if v1880 then v1880.SubTabCount + 1 else #v1766:GetChildren()
        end

        local v1888 = if v1880 then v1880.Name .. "/" .. v1881 else v1881

        local v1889: TextButton
        local v1890
        local v1891
        local v1892
        local v1893

        local v1894
        local v1895
        local v1896

        local v1897
        local v1898

        v1882 = v49:GetCustomIcon(v1882)
        if v1880 then
            v1889 = v342("TextButton", {
                AutomaticSize = Enum.AutomaticSize.X,
                BackgroundColor3 = "MainColor",
                LayoutOrder = v1885,
                Size = UDim2.fromScale(0, 1),
                Text = "",
                Parent = v1880.SubTabBar,
            })
            table.insert(
                v49.Corners,
                v342("UICorner", {
                    CornerRadius = UDim.new(0, v49.CornerRadius / 2),
                    Parent = v1889,
                })
            )

            v1891 = v342("UIStroke", {
                Color = "OutlineColor",
                Parent = v1889,
            })
            v49:AddToRegistry(v1891, {
                Color = function()
                    return if v1880.ActiveSubTab and v1880.ActiveSubTab.Button == v1889 then v49.Scheme.AccentColor else v49.Scheme.OutlineColor
                end,
            })

            v342("UIPadding", {
                PaddingLeft = UDim.new(0, 8),
                PaddingRight = UDim.new(0, 8),
                Parent = v1889,
            })
            v342("UIListLayout", {
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                Padding = UDim.new(0, 6),
                SortOrder = Enum.SortOrder.LayoutOrder,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                Parent = v1889,
            })

            if v1882 then
                v1893 = v49:CreateIcon(v1882, {
                    ImageColor3 = v1882.Custom and "WhiteColor" or "AccentColor",
                    ImageTransparency = 0.5,
                    LayoutOrder = 1,
                    Size = UDim2.fromOffset(16, 16),
                    Parent = v1889,
                })
            end

            v1892 = v342("TextLabel", {
                AutomaticSize = Enum.AutomaticSize.X,
                BackgroundTransparency = 1,
                LayoutOrder = 2,
                Size = UDim2.fromOffset(0, 16),
                Text = v1881,
                TextSize = 14,
                TextTransparency = 0.5,
                Parent = v1889,
            })
        else
            v1889 = v342("TextButton", {
                BackgroundColor3 = "MainColor",
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, 40),
                Text = "",
                LayoutOrder = v1885,
                Parent = v1766,
            })
            v342("UICorner", {
                CornerRadius = UDim.new(0, v1753.CornerRadius),
                Parent = v1889,
            })

            if v1753.Indicator then
                v1890 = v342("Frame", {
                    AnchorPoint = Vector2.new(1, 0.5),
                    BackgroundColor3 = "AccentColor",
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0, -2, 0.5, 0),
                    Size = UDim2.fromOffset(v1753.IndicatorWidth, v1753.IndicatorHeight),
                    Parent = v1889,
                })

                v342("UICorner", {
                    CornerRadius = UDim.new(1, 0),
                    Parent = v1890,
                })
            end

            local v1899 = v342("Frame", {
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(1, 1),
                Parent = v1889,
            })
            local v1900 = v342("UIPadding", {
                PaddingBottom = UDim.new(0, v1776 and 6 or 11),
                PaddingLeft = UDim.new(0, v1776 and 6 or 12),
                PaddingRight = UDim.new(0, v1776 and 6 or 12),
                PaddingTop = UDim.new(0, v1776 and 6 or 11),
                Parent = v1899,
            })
            v1892 = v342("TextLabel", {
                BackgroundTransparency = 1,
                Position = UDim2.fromOffset(30, 0),
                Size = UDim2.new(1, -30, 1, 0),
                Text = v1881,
                TextSize = 16,
                TextTransparency = 0.5,
                TextXAlignment = Enum.TextXAlignment.Left,
                Visible = not v1776,
                Parent = v1899,
            })

            if v1882 then
                v1893 = v49:CreateIcon(v1882, {
                    ImageColor3 = v1882.Custom and "WhiteColor" or "AccentColor",
                    ImageTransparency = 0.5,
                    Size = UDim2.fromScale(1, 1),
                    SizeConstraint = v1776 and Enum.SizeConstraint.RelativeXY or Enum.SizeConstraint.RelativeYY,
                    Parent = v1899,
                })
            end

            table.insert(v49.TabButtons, {
                Label = v1892,
                Padding = v1900,
                Icon = v1893,
            })
        end

        --// Tab Container \\--
        v1894 = v342("Frame", {
            BackgroundTransparency = 1,
            Position = UDim2.fromScale(0, 0),
            Size = UDim2.fromScale(1, 1),
            Visible = false,
            Parent = if v1880 then v1880.SubTabHolder else v1767,
        })

        if v1886 then
            v1897 = v342("ScrollingFrame", {
                AutomaticCanvasSize = Enum.AutomaticSize.X,
                BackgroundTransparency = 1,
                CanvasSize = UDim2.fromScale(0, 0),
                Position = UDim2.fromOffset(2, 5),
                ScrollBarThickness = 0,
                ScrollingDirection = Enum.ScrollingDirection.X,
                Size = UDim2.new(1, -4, 0, 30),
                Parent = v1894,
            })
            v342("UIListLayout", {
                FillDirection = Enum.FillDirection.Horizontal,
                Padding = UDim.new(0, 8),
                SortOrder = Enum.SortOrder.LayoutOrder,
                Parent = v1897,
            })
            v342("UIPadding", {
                PaddingBottom = UDim.new(0, 3),
                PaddingLeft = UDim.new(0, 1),
                PaddingRight = UDim.new(0, 1),
                PaddingTop = UDim.new(0, 3),
                Parent = v1897,
            })

            v49:MakeLine(v1894, {
                Position = UDim2.fromOffset(-6, 40),
                Size = UDim2.new(1, 12, 0, 1),
            })

            v1898 = v342("Frame", {
                BackgroundTransparency = 1,
                ClipsDescendants = true,
                Position = UDim2.fromOffset(0, 41),
                Size = UDim2.new(1, 0, 1, -41),
                Parent = v1894,
            })
        else
            v1895 = v342("ScrollingFrame", {
                AutomaticCanvasSize = Enum.AutomaticSize.Y,
                BackgroundTransparency = 1,
                CanvasSize = UDim2.fromScale(0, 0),
                ScrollBarImageTransparency = 1,
                ScrollBarThickness = 0,
                Size = UDim2.new(0.5, -3, 1, 0),
                Parent = v1894,
            })
            v342("UIListLayout", {
                Padding = UDim.new(0, 2),
                Parent = v1895,
            })
            v342("UIPadding", {
                PaddingBottom = UDim.new(0, 2),
                PaddingLeft = UDim.new(0, 2),
                PaddingRight = UDim.new(0, 2),
                PaddingTop = UDim.new(0, 2),
                Parent = v1895,
            })
            do
                v342("Frame", {
                    BackgroundTransparency = 1,
                    LayoutOrder = -1,
                    Parent = v1895,
                })
                v342("Frame", {
                    BackgroundTransparency = 1,
                    LayoutOrder = 1,
                    Parent = v1895,
                })
            end

            v1896 = v342("ScrollingFrame", {
                AnchorPoint = Vector2.new(1, 0),
                AutomaticCanvasSize = Enum.AutomaticSize.Y,
                BackgroundTransparency = 1,
                CanvasSize = UDim2.fromScale(0, 0),
                Position = UDim2.fromScale(1, 0),
                ScrollBarImageTransparency = 1,
                ScrollBarThickness = 0,
                Size = UDim2.new(0.5, -3, 1, 0),
                Parent = v1894,
            })
            v342("UIListLayout", {
                Padding = UDim.new(0, 2),
                Parent = v1896,
            })
            v342("UIPadding", {
                PaddingBottom = UDim.new(0, 2),
                PaddingLeft = UDim.new(0, 2),
                PaddingRight = UDim.new(0, 2),
                PaddingTop = UDim.new(0, 2),
                Parent = v1896,
            })
            do
                v342("Frame", {
                    BackgroundTransparency = 1,
                    LayoutOrder = -1,
                    Parent = v1896,
                })
                v342("Frame", {
                    BackgroundTransparency = 1,
                    LayoutOrder = 1,
                    Parent = v1896,
                })
            end
        end

        --// Tab Table \\--
        local v1901 = {
            Name = v1881,
            Description = v1883,

            Tooltip = v1884,
            TooltipTable = nil,

            Connections = {},
            Destroyed = false,

            Window = v1823,
            ParentTab = v1880,
            IsSubTab = v1880 ~= nil,

            Button = v1889,
            Container = v1894,
            Sides = {
                v1895,
                v1896,
            },
            WarningBox = {
                IsNormal = false,
                LockSize = false,
                Visible = false,
                Title = "WARNING",
                Text = "",
            },

            Groupboxes = {},
            Tabboxes = {},
            DependencyGroupboxes = {},

            --// Sub Tabs \\--
            HasSubTabs = v1886,
            SubTabBar = v1897,
            SubTabHolder = v1898,

            SubTabs = {},
            SubTabCount = 0,
            ActiveSubTab = nil,
            PreviousSubTab = nil,
        }

        --// Warning Box \\--
        local v1902 = v342("Frame", {
            AutomaticSize = Enum.AutomaticSize.Y,
            BackgroundTransparency = 1,
            Position = UDim2.fromOffset(0, 7),
            Size = UDim2.fromScale(1, 0),
            Visible = false,
            Parent = v1894,
        })

        local v1903
        local v1904
        local v1905
        local v1906
        local v1907
        local v1908
        local v1909
        do
            v1903 = v342("Frame", {
                BackgroundColor3 = Color3.fromRGB(127, 0, 0),
                Position = UDim2.fromOffset(2, 0),
                Size = UDim2.new(1, -5, 0, 0),
                Parent = v1902,
            })
            v49:AddToRegistry(v1903, {
                BackgroundColor3 = function()
                    return v1901.WarningBox.IsNormal == true and v49.Scheme.BackgroundColor or Color3.fromRGB(127, 0, 0)
                end
            })
            table.insert(
                v49.Corners,
                v342("UICorner", {
                    CornerRadius = UDim.new(0, v1749.CornerRadius),
                    Parent = v1903,
                })
            )
            v1904, v1905 = v49:AddOutline(v1903)
            v49:AddToRegistry(v1904, {
                Color = function()
                    return v1901.WarningBox.IsNormal == true and v49.Scheme.OutlineColor or Color3.fromRGB(255, 50, 50)
                end
            })
            v49:AddToRegistry(v1905, {
                Color = function()
                    return v1901.WarningBox.IsNormal == true and v49.Scheme.DarkColor or Color3.fromRGB(85, 0, 0)
                end
            })

            v1906 = v342("ScrollingFrame", {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Size = UDim2.fromScale(1, 1),
                CanvasSize = UDim2.new(0, 0, 0, 0),
                ScrollBarThickness = 3,
                ScrollingDirection = Enum.ScrollingDirection.Y,
                Parent = v1903,
            })
            v342("UIPadding", {
                PaddingBottom = UDim.new(0, 4),
                PaddingLeft = UDim.new(0, 6),
                PaddingRight = UDim.new(0, 6),
                PaddingTop = UDim.new(0, 4),
                Parent = v1906,
            })

            v1907 = v342("TextLabel", {
                BackgroundTransparency = 1,
                Size = UDim2.new(1, -4, 0, 14),
                Text = "",
                TextColor3 = Color3.fromRGB(255, 50, 50),
                TextSize = 14,
                TextXAlignment = Enum.TextXAlignment.Left,
                Parent = v1906,
            })
            v49:AddToRegistry(v1907, {
                TextColor3 = function()
                    return v1901.WarningBox.IsNormal == true and v49.Scheme.FontColor or Color3.fromRGB(255, 50, 50)
                end
            })

            v1908 = v342("UIStroke", {
                ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual,
                Color = Color3.fromRGB(169, 0, 0),
                LineJoinMode = Enum.LineJoinMode.Miter,
                Parent = v1907,
            })
            v49:AddToRegistry(v1908, {
                Color = function()
                    return v1901.WarningBox.IsNormal == true and v49.Scheme.OutlineColor or Color3.fromRGB(169, 0, 0)
                end
            })

            v1909 = v342("TextLabel", {
                BackgroundTransparency = 1,
                Position = UDim2.fromOffset(0, 16),
                Size = UDim2.new(1, -4, 0, 0),
                Text = "",
                TextSize = 14,
                TextWrapped = true,
                Parent = v1906,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Top,
            })

            v342("UIStroke", {
                ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual,
                Color = v63,
                LineJoinMode = Enum.LineJoinMode.Miter,
                Parent = v1909,
            })
        end

        --// Tab Handlers \\--
        function v1901:UpdateWarningBox(v1910)
            if v1886 then
                error(string.format("Tab '%s' uses SubTabs, update the warning box of a subtab instead", v1881))
            end

            if typeof(v1910.IsNormal) == "boolean" then
                v1901.WarningBox.IsNormal = v1910.IsNormal
            end
            if typeof(v1910.LockSize) == "boolean" then
                v1901.WarningBox.LockSize = v1910.LockSize
            end
            if typeof(v1910.Visible) == "boolean" then
                v1901.WarningBox.Visible = v1910.Visible
            end
            if typeof(v1910.Title) == "string" then
                v1901.WarningBox.Title = v1910.Title
            end
            if typeof(v1910.Text) == "string" then
                v1901.WarningBox.Text = v1910.Text
            end

            v1902.Visible = v1901.WarningBox.Visible
            v1907.Text = v1901.WarningBox.Title
            v1909.Text = v1901.WarningBox.Text
            v1901:Resize(true)

            v1903.BackgroundColor3 = v49.Registry[v1903].BackgroundColor3()
            v1905.Color = v49.Registry[v1905].Color()
            v1904.Color = v49.Registry[v1904].Color()
            v1907.TextColor3 = v49.Registry[v1907].TextColor3()
            v1908.Color = v49.Registry[v1908].Color()
        end

        function v1901:RefreshSides()
            if v1886 then
                if v1901.ActiveSubTab then
                    v1901.ActiveSubTab:RefreshSides()
                end

                return
            end

            local v1911 = v1902.Visible and v1903.Size.Y.Offset + 8 or 0
            local v1912 = v1894.AbsoluteSize.X / v49.DPIScale
            local v1913 = math.floor(v1912 / 2 - 3)

            v1895.Position = UDim2.fromOffset(0, v1911)
            v1895.Size = UDim2.new(0, v1913, 1, -v1911)

            v1896.Position = UDim2.new(1, 0, 0, v1911)
            v1896.Size = UDim2.new(0, v1912 - v1913 - 6, 1, -v1911)
        end
        table.insert(v1901.Connections, v1894:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() v1901:RefreshSides() end))

        function v1901:Resize(v1914: boolean?)
            if v1914 then
                local v1915 = math.floor((v1894.AbsoluteSize.Y / v49.DPIScale) / 3.25)
                local v1916, v1917 = v49:GetTextBounds(
                    v1909.Text,
                    v49.Scheme.Font,
                    v1909.TextSize,
                    v1909.AbsoluteSize.X / v49.DPIScale
                )

                local v1918 = 24 + v1917
                if v1901.WarningBox.LockSize == true and v1918 >= v1915 then
                    v1906.CanvasSize = UDim2.fromOffset(0, v1918)
                    v1918 = v1915
                else
                    v1906.CanvasSize = UDim2.fromOffset(0, 0)
                end

                v1909.Size = UDim2.new(1, -4, 0, v1917)
                v1903.Size = UDim2.new(1, -5, 0, v1918 + 4)
            end

            v1901:RefreshSides()
        end

        local function v1919(v1920, v1921)
            v1921 = v49:Validate(v1921, v50.Tabbox)
            local v1922 = v1920
            local v1923 = v1922.Type == "Groupbox" or v1922.Type == "SubTab"

            if typeof(v1921.Side) == "string" then
                local v1924 = string.lower(v1921.Side)
                if not v56[v1924] then
                    error(string.format("Invalid side: %s", v1921.Side))
                end

                v1921.Side = v56[v1924]
            end

            local v1925 = v342("Frame", {
                AutomaticSize = Enum.AutomaticSize.Y,
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(1, 0),
                Parent = if v1923 then v1922.Container else (v1921.Side == 1 and v1895 or v1896),
            })
            v342("UIListLayout", {
                Padding = UDim.new(0, 6),
                Parent = v1925,
            })
            v342("UIPadding", {
                PaddingBottom = UDim.new(0, 4),
                PaddingTop = UDim.new(0, 4),
                Parent = v1925,
            })

            local v1926
            local v1927

            do
                v1926 = v342("Frame", {
                    BackgroundColor3 = "BackgroundColor",
                    Size = UDim2.fromScale(1, 0),
                    Parent = v1925,
                })
                table.insert(
                    v49.Corners,
                    v342("UICorner", {
                        CornerRadius = UDim.new(0, v1749.CornerRadius),
                        Parent = v1926,
                    })
                )
                v49:AddOutline(v1926)

                v1927 = v342("Frame", {
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 0, 34),
                    Parent = v1926,
                })
                v342("UIListLayout", {
                    FillDirection = Enum.FillDirection.Horizontal,
                    HorizontalFlex = Enum.UIFlexAlignment.Fill,
                    Parent = v1927,
                })
            end

            local v1928 = 0
            local v1929
            local v1930

            local v1931: any = {
                Type = "Tabbox",

                Connections = {},
                Destroyed = false,

                Visible = true,
                ActiveTab = nil,
                MaxHeight = v1921.MaxHeight,

                BoxHolder = v1925,
                Holder = v1926,
                Tabs = {},

                ParentBox = if v1923 then v1922 else nil,
            }

            function v1931:UpdateCorners()
                for v1932, v1933 in v1931.Tabs do
                    v1933:UpdateCorners()
                end
            end

            function v1931:Resize()
                if v1931.ActiveTab then
                    v1931.ActiveTab:Resize()
                end
            end

            function v1931:SetMaxHeight(v1934: number?)
                if v1934 ~= nil then
                    assert(typeof(v1934) == "number", "MaxHeight must be a number or nil")
                    assert(v1934 > 0, "MaxHeight must be higher than 0")
                end

                v1931.MaxHeight = v1934
                v1931:Resize()
            end

            function v1931:AddTab(v1935, v1936, v1937)
                v1928 = v1928 + 1
                local v1938 = v1928

                v1930 = v1938
                if not v1929 then
                    v1929 = v1938
                end

                local v1939 = v1935 == nil or v101(tostring(v1935)) == ""
                local v1940 = v1939 and tostring(v1938) or v1935

                local v1941 = v342("TextButton", {
                    BackgroundColor3 = "MainColor",
                    BackgroundTransparency = 0,
                    Size = UDim2.fromOffset(0, 34),
                    Text = "",
                    Parent = v1927,
                })

                local v1942 = v342("UICorner", {
                    TopLeftRadius = UDim.new(0, v1749.CornerRadius),
                    TopRightRadius = UDim.new(0, v1749.CornerRadius),
                    BottomRightRadius = UDim.new(0, 0),
                    BottomLeftRadius = UDim.new(0, 0),
                    Parent = v1941,
                }); table.insert(v49.SpecificCorners, v1942)

                local v1943 = v342("Frame", {
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    AutomaticSize = Enum.AutomaticSize.X,
                    BackgroundTransparency = 1,
                    Position = UDim2.fromScale(0.5, 0.5),
                    Size = UDim2.fromOffset(0, 16),
                    Parent = v1941,
                })
                v342("UIListLayout", {
                    FillDirection = Enum.FillDirection.Horizontal,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    Padding = UDim.new(0, 8),
                    Parent = v1943,
                })

                local v1944
                local v1945 = v49:GetCustomIcon(v1936)
                if v1945 then
                    v1944 = v49:CreateIcon(v1945, {
                        ImageColor3 = v1945.Custom and "WhiteColor" or "AccentColor",
                        ImageTransparency = 0.5,
                        Size = v1939 and UDim2.fromOffset(16, 16) or UDim2.fromOffset(18, 18),
                        Parent = v1943,
                    })
                end

                local v1946
                if not v1939 then
                    v1946 = v342("TextLabel", {
                        AutomaticSize = Enum.AutomaticSize.X,
                        BackgroundTransparency = 1,
                        Size = UDim2.fromOffset(0, 16),
                        Text = v1935,
                        TextSize = 15,
                        TextTransparency = 0.5,
                        Parent = v1943,
                    })
                end

                local v1947 = v49:MakeLine(v1941, {
                    AnchorPoint = Vector2.new(0, 1),
                    Position = UDim2.new(0, 0, 1, 1),
                    Size = UDim2.new(1, 0, 0, 1),
                })

                local v1948 = v342("ScrollingFrame", {
                    AutomaticCanvasSize = Enum.AutomaticSize.None,
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    CanvasSize = UDim2.fromOffset(0, 0),
                    Position = UDim2.fromOffset(0, 35),
                    ScrollBarImageTransparency = 1,
                    ScrollBarThickness = 0,
                    ScrollingEnabled = false,
                    Size = UDim2.new(1, 0, 1, -35),
                    Visible = false,
                    Parent = v1926,
                })
                local v1949 = v342("UIListLayout", {
                    Padding = UDim.new(0, 8),
                    Parent = v1948,
                })
                v342("UIPadding", {
                    PaddingBottom = UDim.new(0, 7),
                    PaddingLeft = UDim.new(0, 7),
                    PaddingRight = UDim.new(0, 7),
                    PaddingTop = UDim.new(0, 7),
                    Parent = v1948,
                })

                local v1950 = {
                    Type = "SubTab",
                    Name = v1935,
                    MaxHeight = v1937,

                    Connections = {},
                    Destroyed = false,

                    ButtonHolder = v1941,
                    Container = v1948,
                    ButtonCorner = v1942,

                    Tab = v1901,
                    Tabbox = v1931,

                    Elements = {},
                    DependencyBoxes = {},
                }

                function v1950:Show()
                    if v1931.ActiveTab then
                        v1931.ActiveTab:Hide()
                    end

                    v1941.BackgroundTransparency = 1

                    if v1946 then
                        v1946.TextTransparency = 0
                    end
                    if v1944 then
                        v358(v1944, { ImageTransparency = 0 })
                    end

                    v1947.Visible = false

                    v1948.Visible = true

                    v1931.ActiveTab = v1950
                    v1950:Resize()
                    v1931:RefreshPopOutPlaceholder()
                end

                function v1950:Hide()
                    v1941.BackgroundTransparency = 0

                    if v1946 then
                        v1946.TextTransparency = 0.5
                    end
                    if v1944 then
                        v358(v1944, { ImageTransparency = 0.5 })
                    end
                    v1947.Visible = true
                    v1948.Visible = false

                    v1931.ActiveTab = nil
                end

                function v1950:Resize()
                    if v1931.ActiveTab ~= v1950 then
                        return
                    end

                    local v1951 = (v1949.AbsoluteContentSize.Y / v49.DPIScale) + 14
                    local v1952 = v1951
                    local v1953 = v1950.MaxHeight or v1931.MaxHeight
                    if v1931.PoppedOut then
                        v1952 = math.min(v1951, v212(v1931, 35))
                    elseif typeof(v1953) == "number" then
                        v1952 = math.min(v1951, math.max(v1953 - 35, 0))
                    end

                    local v1954 = v1951 > v1952 + 1
                    v1948.CanvasSize = UDim2.fromOffset(0, if v1954 then v1951 else 0)
                    v1948.ScrollingEnabled = v1954
                    v1926.Size = UDim2.new(1, 0, 0, v1952 + 35)

                    if v1923 then
                        v1922:Resize()
                    end
                end

                function v1950:SetMaxHeight(v1955: number?)
                    if v1955 ~= nil then
                        assert(typeof(v1955) == "number", "MaxHeight must be a number or nil")
                        assert(v1955 > 0, "MaxHeight must be higher than 0")
                    end

                    v1950.MaxHeight = v1955
                    v1950:Resize()
                end

                function v1950:UpdateCorners()
                    local v1956 = v1749.CornerRadius

                    v1942.TopLeftRadius = UDim.new(0, v1938 == v1929 and v1956 or 0)
                    v1942.TopRightRadius = UDim.new(0, v1938 == v1930 and v1956 or 0)
                end

                function v1950:Destroy()
                    v1950.Destroyed = true

                    if v1950.Connections then
                        for v1957, v1958 in v1950.Connections do
                            v1958:Disconnect()
                        end
                    end

                    for v1959, v1960 in v1950.Elements do
                        if v1960.Destroy then
                            v1960:Destroy()
                        end
                    end

                    for v1961, v1962 in v1950.DependencyBoxes do
                        if v1962.Destroy then
                            v1962:Destroy()
                        end
                    end

                    if v1948 then
                        v1948:Destroy()
                    end

                    if v1941 then
                        v1941:Destroy()
                    end
                end

                --// Execution \\--
                if not v1931.ActiveTab then
                    v1950:Show()
                end

                v1941.MouseButton1Click:Connect(v1950.Show)

                v1950.AddTabbox = v1919
                setmetatable(v1950, v815)

                v1931.Tabs[v1940] = v1950
                v1931:UpdateCorners()

                return v1950, v1940
            end

            v49:MakeBoxPopOut(v1931, {
                Enabled = v1921.PopOut ~= false,
                MaxPopOutHeight = v1921.MaxPopOutHeight,
                PopOutWidth = v1921.PopOutWidth,

                Header = v1927,
                Children = function()
                    return { v1926 }
                end,

                After = function()
                    if v1931.ActiveTab then
                        v1931.ActiveTab:Resize()
                    end
                    if v1923 then
                        v1922:Resize()
                    end
                end,
            })

            function v1931:Destroy()
                if v1931.PoppedOut then
                    v1931:SetPoppedOut(false)
                end

                v1931.Destroyed = true

                if v1931.Connections then
                    for v1963, v1964 in v1931.Connections do
                        v1964:Disconnect()
                    end
                end

                for v1965, v1966 in v1931.Tabs do
                    if v1966.Destroy then
                        v1966:Destroy()
                    end
                end

                if v1926 then
                    v1926:Destroy()
                end

                if v1925 then
                    v1925:Destroy()
                end
            end

            if v1921.Name then
                v1901.Tabboxes[v1921.Name] = v1931
            else
                table.insert(v1901.Tabboxes, v1931)
            end

            return v1931
        end

        v1901.AddTabbox = function(v1967, v1968)
            if v1886 then
                error(string.format("Tab '%s' uses SubTabs, add tabboxes to a subtab instead", v1881))
            end

            return v1919(v1967, v1968)
        end

        --// Deprecated - Use Tab:AddTabbox instead.
        function v1901:AddLeftTabbox(v1969)
            return v1901:AddTabbox({ Side = 1, Name = v1969 })
        end

        --// Deprecated - Use Tab:AddTabbox instead.
        function v1901:AddRightTabbox(v1970)
            return v1901:AddTabbox({ Side = 2, Name = v1970 })
        end

        function v1901:AddGroupbox(v1971)
            if v1886 then
                error(string.format("Tab '%s' uses SubTabs, add groupboxes to a subtab instead", v1881))
            end

            v1971 = v49:Validate(v1971, v50.Groupbox)

            if typeof(v1971.Side) == "string" then
                local v1972 = string.lower(v1971.Side)
                if not v56[v1972] then
                    error(string.format("Invalid side: %s", v1971.Side))
                end

                v1971.Side = v56[v1972]
            end

            local v1973 = v342("Frame", {
                AutomaticSize = Enum.AutomaticSize.Y,
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(1, 0),
                Parent = (v1971.Side == 1) and v1895 or v1896,
            })
            local v1974 = v342("UIListLayout", {
                Padding = UDim.new(0, 6),
                Parent = v1973,
            })
            v342("UIPadding", {
                PaddingBottom = UDim.new(0, 4),
                PaddingTop = UDim.new(0, 4),
                Parent = v1973,
            })

            local v1975

            local v1976
            local v1977
            local v1978

            local v1979
            local v1980

            local v1981
            local v1982

            do
                v1975 = v342("Frame", {
                    BackgroundColor3 = "BackgroundColor",
                    Size = UDim2.fromScale(1, 0),
                    Parent = v1973,
                })
                table.insert(
                    v49.Corners,
                    v342("UICorner", {
                        CornerRadius = UDim.new(0, v1749.CornerRadius),
                        Parent = v1975,
                    })
                )
                v342("UIListLayout", {
                    Parent = v1975,
                })
                v49:AddOutline(v1975)

                v1976 = v342("Frame", {
                    AutomaticSize = Enum.AutomaticSize.Y,
                    BackgroundTransparency = 1,
                    Size = UDim2.fromScale(1, 0),
                    Parent = v1975,
                })
                v342("UIPadding", {
                    PaddingBottom = UDim.new(0, 6),
                    PaddingLeft = UDim.new(0, 6),
                    PaddingRight = UDim.new(0, 6),
                    PaddingTop = UDim.new(0, 6),
                    Parent = v1976,
                })

                local v1983 = v49:GetCustomIcon(v1971.IconName)
                if v1983 then
                    v49:CreateIcon(v1983, {
                        AnchorPoint = Vector2.new(0, 0.5),
                        ImageColor3 = v1983.Custom and "WhiteColor" or "AccentColor",
                        Position = UDim2.fromScale(0, 0.5),
                        Size = UDim2.fromOffset(22, 22),
                        Parent = v1976,
                    })
                end

                local v1984 = if v1971.DisableCollapsing ~= true then 22 else 0
                local v1985 = v342("Frame", {
                    AutomaticSize = Enum.AutomaticSize.Y,
                    BackgroundTransparency = 1,
                    Position = UDim2.fromOffset(v1983 and 24 or 0, 0),
                    Size = UDim2.new(1, -v1984 - (v1983 and 24 or 0), 0, 0),
                    Parent = v1976,
                })
                v342("UIListLayout", {
                    Parent = v1985,
                })
                v342("UIPadding", {
                    PaddingBottom = UDim.new(0, 3),
                    PaddingLeft = UDim.new(0, 6),
                    PaddingRight = UDim.new(0, 6),
                    PaddingTop = UDim.new(0, 3),
                    Parent = v1985,
                })

                v1977 = v342("TextLabel", {
                    AutomaticSize = Enum.AutomaticSize.Y,
                    BackgroundTransparency = 1,
                    Size = UDim2.fromScale(1, 0),
                    Text = v1971.Name,
                    TextSize = 15,
                    TextWrapped = true,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Parent = v1985,
                })
                v342("UIPadding", {
                    PaddingBottom = UDim.new(0, 1),
                    Parent = v1977,
                })

                v1978 = v342("TextLabel", {
                    AutomaticSize = Enum.AutomaticSize.Y,
                    BackgroundTransparency = 1,
                    Size = UDim2.fromScale(1, 0),
                    Text = v1971.Description or "",
                    TextSize = 14,
                    TextTransparency = 0.5,
                    TextWrapped = true,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Visible = (v1971.Description ~= nil),
                    Parent = v1985,
                })

                v1981 = v49:CreateIcon(v411, {
                    Visible = v1971.DisableCollapsing ~= true,
                    AnchorPoint = Vector2.new(1, 0.5),
                    ImageColor3 = "WhiteColor",
                    Position = UDim2.fromScale(1, 0.5),
                    Rotation = 180,
                    Size = UDim2.fromOffset(22, 22),
                    Parent = v1976,
                }, true)

                v1982 = v49:MakeLine(v1975, {
                    LayoutOrder = 1,
                    Size = UDim2.new(1, 0, 0, 1),
                })

                v1979 = v342("ScrollingFrame", {
                    AutomaticCanvasSize = Enum.AutomaticSize.None,
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    CanvasSize = UDim2.fromOffset(0, 0),
                    LayoutOrder = 2,
                    ScrollBarImageTransparency = 1,
                    ScrollBarThickness = 0,
                    ScrollingEnabled = false,
                    Size = UDim2.fromScale(1, 0),
                    Parent = v1975,
                })

                v1980 = v342("UIListLayout", {
                    Padding = UDim.new(0, 8),
                    Parent = v1979,
                })
                v342("UIPadding", {
                    PaddingBottom = UDim.new(0, 7),
                    PaddingLeft = UDim.new(0, 7),
                    PaddingRight = UDim.new(0, 7),
                    PaddingTop = UDim.new(0, 7),
                    Parent = v1979,
                })
            end

            local v1986: any = {
                Type = "Groupbox",

                Name = v1971.Name,
                Description = v1971.Description,

                Connections = {},
                Destroyed = false,

                Visible = true,
                Collapsed = false,
                MaxHeight = v1971.MaxHeight,

                BoxHolder = v1973,
                Holder = v1975,
                Container = v1979,

                Tab = v1901,
                DependencyBoxes = {},
                Elements = {}
            }

            local v1987
            local v1988

            local function v1989()
                v1973.AutomaticSize = Enum.AutomaticSize.None
                v1973.Size = UDim2.new(1, 0, 0, v1974.AbsoluteContentSize.Y / v49.DPIScale + 8)
                v1973.AutomaticSize = Enum.AutomaticSize.Y
            end
            v1986.RefreshBoxHolderLayout = v1989

            function v1986:Resize()
                if v1987 then
                    v98(v1987, true)
                    v1987 = nil
                end

                local v1990 = (v1976.AbsoluteSize.Y / v49.DPIScale)
                local v1991 = (v1980.AbsoluteContentSize.Y / v49.DPIScale) + 14
                local v1992 = v1991
                if v1986.PoppedOut then
                    v1992 = math.min(v1992, v212(v1986, v1990 + 1))
                elseif typeof(v1986.MaxHeight) == "number" then
                    v1992 = math.min(v1992, math.max(v1986.MaxHeight - v1990 - 1, 0))
                end

                local v1993 = v1991 > v1992 + 1
                v1979.CanvasSize = UDim2.fromOffset(0, if v1993 then v1991 else 0)
                v1979.ScrollingEnabled = v1993

                local v1994 = UDim2.new(1, 0, 0, if v1986.Collapsed then v1990 else (v1990 + 1 + v1992))
                v1979.Size = UDim2.new(1, 0, 0, v1992)
                v1982.Visible = not v1986.Collapsed

                if v49.Animations and v49.Animations.Groupbox then
                    local v1995 = v49.GroupboxTweenInfo or TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
                    local v1996 = v11:Create(v1975, v1995, { Size = v1994 })
                    v1987 = v1996

                    local v1997; v1997 = v49:GiveSignal(v1996.Completed:Once(function()
                        if v1997 then
                            v1997:Disconnect()
                        end

                        if v1987 == v1996 then
                            v98(v1987, true)
                            v1987 = nil
                        end

                        v1989()
                    end))

                    v1996:Play()
                else
                    v1975.Size = v1994
                    v1989()
                end
            end

            table.insert(v1986.Connections, v1980:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
                if v1986.Visible == false or v1986.Destroyed then
                    return
                end

                v1986:Resize()
            end))

            function v1986:SetDescription(v1998: string | nil)
                v1986.Description = v1998
                v1978.Text = v1998 or ""
                v1978.Visible = (v1998 ~= nil)

                v1986:Resize()
            end

            function v1986:SetCollapsed(v1999: boolean)
                if v1971.DisableCollapsing == true then return end
                v1986.Collapsed = v1999

                if v1988 then
                    v98(v1988, true)
                    v1988 = nil
                end

                local v2000 = if v1999 then 0 else 180

                v1979.Visible = not v1999
                if v49.Animations and v49.Animations.Groupbox then
                    local v2001 = v49.GroupboxTweenInfo or TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
                    local v2002 = v11:Create(v1981, v2001, { Rotation = v2000 })
                    v1988 = v2002

                    local v2003; v2003 = v49:GiveSignal(v2002.Completed:Connect(function()
                        if v2003 then
                            v2003:Disconnect()
                        end

                        if v1988 == v2002 then
                            v98(v1988, true)
                            v1988 = nil
                        end
                    end))

                    v2002:Play()
                else
                    v1981.Rotation = v2000
                end

                v1986:Resize()
            end

            function v1986:ToggleCollapsed()
                if v1971.DisableCollapsing == true then return end
                v1986:SetCollapsed(not v1986.Collapsed)
            end

            function v1986:SetMaxHeight(v2004: number?)
                if v2004 ~= nil then
                    assert(typeof(v2004) == "number", "MaxHeight must be a number or nil")
                    assert(v2004 > 0, "MaxHeight must be higher than 0")
                end

                v1986.MaxHeight = v2004
                v1986:Resize()
            end

            v49:MakeBoxPopOut(v1986, {
                Enabled = v1971.PopOut ~= false,
                MaxPopOutHeight = v1971.MaxPopOutHeight,
                PopOutWidth = v1971.PopOutWidth,

                Header = v1976,
                Children = function()
                    local v2005 = {}
                    for v2006, v2007 in v1973:GetChildren() do
                        if v2007:IsA("GuiObject") and v2007 ~= v1986.PopOutPlaceholder then
                            table.insert(v2005, v2007)
                        end
                    end
                    return v2005
                end,

                Before = function()
                    v1981.Visible = false
                end,
                After = function()
                    v1981.Visible = v1971.DisableCollapsing ~= true
                    v1986:Resize()
                end
            })

            function v1986:Destroy()
                if v1986.PoppedOut then
                    v1986:SetPoppedOut(false)
                end

                v1986.Destroyed = true

                if v1987 then
                    v98(v1987, true)
                    v1987 = nil
                end

                if v1988 then
                    v98(v1988, true)
                    v1988 = nil
                end

                if v1986.Connections then
                    for v2008, v2009 in v1986.Connections do
                        v2009:Disconnect()
                    end
                end

                for v2010, v2011 in v1986.Elements do
                    if v2011.Destroy then
                        v2011:Destroy()
                    end
                end
                table.clear(v1986.Elements)

                for v2012, v2013 in v1986.DependencyBoxes do
                    if v2013.Destroy then
                        v2013:Destroy()
                    end
                end
                table.clear(v1986.DependencyBoxes)

                if v1975 then
                    v1975:Destroy()
                end

                if v1973 then
                    v1973:Destroy()
                end
            end

            function v1986:SetVisible(v2014: boolean)
                v1986.Visible = v2014
                v1973.Visible = v2014
                SyncPopOutVisibility(v1986)

                if v2014 == true and v49.Searching then
                    v49:UpdateSearch(v49.SearchText)
                end
            end

            function v1986:Show()
                v1986:SetVisible(true)
            end

            function v1986:Hide()
                v1986:SetVisible(false)
            end

            if v1971.DisableCollapsing ~= true then
                v1981.MouseButton1Click:Connect(function()
                    v1986:ToggleCollapsed()
                end)
            end

            v1986.AddTabbox = v1919
            setmetatable(v1986, v815)

            v1986:Resize()
            v1901.Groupboxes[v1971.Name] = v1986

            if v1971.Visible == false then
                v1986:Hide()
            end

            if v1971.DisableCollapsing ~= true and v1971.Collapsed == true then
                v1986:SetCollapsed(true)
            end

            return v1986
        end

        --// Deprecated - Use Tab:AddGroupbox instead.
        function v1901:AddLeftGroupbox(v2015, v2016, v2017, v2018, v2019)
            return v1901:AddGroupbox({ Side = 1, Name = v2015, IconName = v2016, Visible = v2017, Collapsed = v2018, DisableCollapsing = v2019 })
        end

        --// Deprecated - Use Tab:AddGroupbox instead.
        function v1901:AddRightGroupbox(v2020, v2021, v2022, v2023, v2024)
            return v1901:AddGroupbox({ Side = 2, Name = v2020, IconName = v2021, Visible = v2022, Collapsed = v2023, DisableCollapsing = v2024 })
        end

        local function v2025()
            if v1880 then
                return v1880.ActiveSubTab == v1901
            end

            return v49.ActiveTab == v1901
        end

        function v1901:Hover(v2026)
            if v2025() then
                return
            end

            v11:Create(v1892, v49.TweenInfo, {
                TextTransparency = v2026 and 0.25 or 0.5,
            }):Play()
            if v1893 then
                v361(v1893, { ImageTransparency = v2026 and 0.25 or 0.5 })
            end
        end

        function v1901:UpdateTabInfo()
            local v2027 = v1901.ActiveSubTab
            if v2027 then
                local v2028 = string.format('<font transparency="0.5">%s /</font> <b>%s</b>', v1881, v2027.Name)
                v1823:ShowTabInfo(v2028, v2027.Description or v1883)
            elseif v1883 then
                v1823:ShowTabInfo(v1881, v1883)
            else
                v1823:HideTabInfo()
            end
        end

        local function v2029(v2030: boolean)
            if v1891 then
                local v2031 = v11:Create(v1891, v49.TweenInfo, {
                    Color = v2030 and v49.Scheme.AccentColor or v49.Scheme.OutlineColor,
                })

                local v2032; v2032 = v2031.Completed:Connect(function(v2033)
                    v2032:Disconnect()
                    if v2033 ~= Enum.PlaybackState.Completed or not v49.Registry[v1891] then
                        return
                    end

                    v1891.Color = v49.Registry[v1891].Color()
                end)

                v2031:Play()
            else
                v11:Create(v1889, v49.TweenInfo, {
                    BackgroundTransparency = v2030 and 0 or 1,
                }):Play()
            end
            if v1890 then
                v11:Create(v1890, v49.TweenInfo, {
                    BackgroundTransparency = v2030 and 0 or 1,
                }):Play()
            end
            v11:Create(v1892, v49.TweenInfo, {
                TextTransparency = v2030 and 0 or 0.5,
            }):Play()
            if v1893 then
                v361(v1893, { ImageTransparency = v2030 and 0 or 0.5 })
            end
        end

        function v1901:Show(v2034: boolean?)
            if v1880 then
                if v1880.ActiveSubTab == v1901 then
                    if not v2034 and v49.ActiveTab ~= v1880 then
                        v1880:Show()
                    end

                    return
                end

                local v2035 = v49.ActiveTab == v1880
                if v1880.ActiveSubTab then
                    v1880.ActiveSubTab:Hide()
                end

                v1880.ActiveSubTab = v1901
                v1880.Sides = v1901.Sides
                v2029(true)

                if v2035 then
                    v49:PlayTabAnimation(v1901, true, nil, v1880.PreviousSubTab)
                    v1901:RefreshSides()
                    v1880:UpdateTabInfo()

                    if v49.Searching then
                        v49:UpdateSearch(v49.SearchText)
                    end
                else
                    v1894.Position = UDim2.fromScale(0, 0)
                    v1894.Visible = true
                    v1901:RefreshSides()

                    if not v2034 then
                        v1880:Show()
                    end
                end

                return
            end

            if v49.ActiveTab == v1901 then
                return
            end

            if v49.ActiveTab then
                v49.ActiveTab:Hide()
            end

            v2029(true)
            v1901:UpdateTabInfo()

            v49:PlayTabAnimation(v1901, true)
            v1901:RefreshSides()

            v49.ActiveTab = v1901

            if v49.Searching then
                v49:UpdateSearch(v49.SearchText)
            end
        end

        function v1901:Hide()
            v2029(false)

            if v1880 then
                v49:PlayTabAnimation(v1901, false)

                v1880.PreviousSubTab = v1901
                if v1880.ActiveSubTab == v1901 then
                    v1880.ActiveSubTab = nil
                    v1880.Sides = {}
                end

                return
            end

            v49:PlayTabAnimation(v1901, false)
            v1823:HideTabInfo()

            v49.PreviousTab = v1901
            v49.ActiveTab = nil
        end

        function v1901:SetVisible(v2036: boolean)
            v1889.Visible = v2036

            if v2036 or not v2025() then
                return
            end

            v1901:Hide()

            if v1880 then
                for v2037, v2038 in v1880.SubTabs do
                    if v2038 ~= v1901 and v2038.Button.Visible then
                        v2038:Show()
                        break
                    end
                end
            end
        end

        function v1901:AddSubTab(...)
            if not v1886 then
                error(string.format("Tab '%s' was not created with SubTabs = true", v1881))
            end

            local v2039 = v1879(v1901, ...)
            v1901.SubTabCount += 1
            table.insert(v1901.SubTabs, v2039)

            if not v1901.ActiveSubTab then
                v2039:Show(true)
            end

            return v2039
        end

        function v1901:SetOrder(v2040: number)
            v1885 = v2040
            v1889.LayoutOrder = v1885
        end

        function v1901:SetTooltip(v2041: string?)
            v1901.Tooltip = v2041

            if v1901.TooltipTable then
                v1901.TooltipTable:Destroy()
                v1901.TooltipTable = nil
            end

            if typeof(v2041) == "string" then
                v1901.TooltipTable = v49:AddTooltip(v2041, nil, v1889)
            end
        end

        function v1901:Destroy()
            v1901.Destroyed = true

            if v1901.Connections then
                for v2042, v2043 in v1901.Connections do
                    v2043:Disconnect()
                end
            end

            if v1901.TooltipTable then
                v1901.TooltipTable:Destroy()
                v1901.TooltipTable = nil
            end

            for v2044, v2045 in v1901.Groupboxes do
                if v2045.Destroy then
                    v2045:Destroy()
                end
            end
            table.clear(v1901.Groupboxes)

            for v2046, v2047 in v1901.Tabboxes do
                if v2047.Destroy then
                    v2047:Destroy()
                end
            end
            table.clear(v1901.Tabboxes)

            for v2048, v2049 in v1901.DependencyGroupboxes do
                if v2049.Destroy then
                    v2049:Destroy()
                end
            end

            for v2050 = #v1901.SubTabs, 1, -1 do
                local v2051 = v1901.SubTabs[v2050]
                if v2051 and not v2051.Destroyed then
                    v2051:Destroy()
                end
            end
            table.clear(v1901.SubTabs)

            if v1880 then
                local v2052 = table.find(v1880.SubTabs, v1901)
                if v2052 then
                    table.remove(v1880.SubTabs, v2052)
                end

                if v1880.ActiveSubTab == v1901 then
                    v1880.ActiveSubTab = nil
                    v1880.Sides = {}

                    local v2053 = v1880.SubTabs[1]
                    if v2053 then
                        v2053:Show(true)
                    end

                    if v49.ActiveTab == v1880 then
                        v1880:UpdateTabInfo()
                    end
                end
            end

            if v1894 then
                v1894:Destroy()
            end

            if v1889 then
                for v2054, v2055 in v49.TabButtons do
                    if typeof(v2055) == "table" and v2055.Button == v1889 then
                        table.remove(v49.TabButtons, v2054)
                        break
                    end
                end

                v1889:Destroy()
            end

            v49.Tabs[v1888] = nil
        end

        --// Execution \\--
        if typeof(v1884) == "string" then
            v1901.TooltipTable = v49:AddTooltip(v1884, nil, v1889)
        end

        if not v1880 and not v49.ActiveTab then
            v1901:Show()
        end

        v1889.MouseEnter:Connect(function()
            v1901:Hover(true)
        end)
        v1889.MouseLeave:Connect(function()
            v1901:Hover(false)
        end)
        v1889.MouseButton1Click:Connect(function()
            v1901:Show()
        end)

        v49.Tabs[v1888] = v1901

        return v1901
    end

    function v1823:AddTab(...)
        return v1879(nil, ...)
    end

    function v1823:AddKeyTab(...)
        local v2056 = nil
        local v2057 = nil
        local v2058 = nil
        local v2059 = nil
        local v2060 = nil

        if select("#", ...) == 1 and typeof(...) == "table" then
            local v2061 = select(1, ...)
            v2056 = v2061.Name or "Tab"
            v2057 = v2061.Icon
            v2058 = v2061.Description
            v2059 = v2061.Tooltip
            v2060 = v2061.Order
        else
            v2056 = select(1, ...) or "Tab"
            v2057 = select(2, ...)
            v2058 = select(3, ...)
            v2060 = select(4, ...)
        end

        if not tonumber(v2060) then
            v2060 = #v1766:GetChildren()
        end

        v2057 = v2057 or "key"

        local v2062: TextButton
        local v2063
        local v2064
        local v2065

        local v2066

        v2057 = if v2057 == "key" then v413 else v49:GetCustomIcon(v2057)
        do
            v2062 = v342("TextButton", {
                BackgroundColor3 = "MainColor",
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, 40),
                Text = "",
                LayoutOrder = v2060,
                Parent = v1766,
            })
            v342("UICorner", {
                CornerRadius = UDim.new(0, v1753.CornerRadius),
                Parent = v2062,
            })

            if v1753.Indicator then
                v2063 = v342("Frame", {
                    AnchorPoint = Vector2.new(1, 0.5),
                    BackgroundColor3 = "AccentColor",
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0, -2, 0.5, 0),
                    Size = UDim2.fromOffset(v1753.IndicatorWidth, v1753.IndicatorHeight),
                    Parent = v2062,
                })

                v342("UICorner", {
                    CornerRadius = UDim.new(1, 0),
                    Parent = v2063,
                })
            end

            local v2067 = v342("Frame", {
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(1, 1),
                Parent = v2062,
            })
            local v2068 = v342("UIPadding", {
                PaddingBottom = UDim.new(0, v1776 and 6 or 11),
                PaddingLeft = UDim.new(0, v1776 and 6 or 12),
                PaddingRight = UDim.new(0, v1776 and 6 or 12),
                PaddingTop = UDim.new(0, v1776 and 6 or 11),
                Parent = v2067,
            })

            v2064 = v342("TextLabel", {
                BackgroundTransparency = 1,
                Position = UDim2.fromOffset(30, 0),
                Size = UDim2.new(1, -30, 1, 0),
                Text = v2056,
                TextSize = 16,
                TextTransparency = 0.5,
                TextXAlignment = Enum.TextXAlignment.Left,
                Visible = not v1776,
                Parent = v2067,
            })

            if v2057 then
                v2065 = v49:CreateIcon(v2057, {
                    ImageColor3 = v2057.Custom and "WhiteColor" or "AccentColor",
                    ImageTransparency = 0.5,
                    Size = UDim2.fromScale(1, 1),
                    SizeConstraint = v1776 and Enum.SizeConstraint.RelativeXY or Enum.SizeConstraint.RelativeYY,
                    Parent = v2067,
                })
            end

            table.insert(v49.TabButtons, {
                Label = v2064,
                Padding = v2068,
                Icon = v2065,
            })

            --// Tab Container \\--
            v2066 = v342("ScrollingFrame", {
                AutomaticCanvasSize = Enum.AutomaticSize.Y,
                BackgroundTransparency = 1,
                CanvasSize = UDim2.fromScale(0, 0),
                ScrollBarThickness = 0,
                Position = UDim2.fromScale(0, 0),
                Size = UDim2.fromScale(1, 1),
                Visible = false,
                Parent = v1767,
            })
            v342("UIListLayout", {
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                Padding = UDim.new(0, 8),
                VerticalAlignment = Enum.VerticalAlignment.Center,
                Parent = v2066,
            })
            v342("UIPadding", {
                PaddingLeft = UDim.new(0, 1),
                PaddingRight = UDim.new(0, 1),
                Parent = v2066,
            })
        end

        --// Tab Table \\--
        local v2069 = {
            Description = v2058,
            IsKeyTab = true,

            Tooltip = v2059,
            TooltipTable = nil,

            Elements = {},

            Window = v1823,
            Button = v2062,
            Container = v2066
        }

        function v2069:AddKeyBox(v2070)
            assert(typeof(v2070) == "function", "Callback must be a function")

            local v2071 = v342("Frame", {
                BackgroundTransparency = 1,
                Size = UDim2.new(0.75, 0, 0, 21),
                Parent = v2066,
            })

            local v2072 = v342("TextBox", {
                BackgroundColor3 = "MainColor",
                PlaceholderText = "Key",
                Size = UDim2.new(1, -71, 1, 0),
                TextSize = 14,
                TextXAlignment = Enum.TextXAlignment.Left,
                Parent = v2071,
            })
            v342("UIPadding", {
                PaddingLeft = UDim.new(0, 8),
                PaddingRight = UDim.new(0, 8),
                Parent = v2072,
            })
            local v2073 = v342("UIStroke", {
                Color = "OutlineColor",
                Parent = v2072,
            })
            table.insert(
                v49.Corners,
                v342("UICorner", {
                    CornerRadius = UDim.new(0, v49.CornerRadius / 2),
                    Parent = v2072,
                })
            )

            v2072.Focused:Connect(function()
                v49.Registry[v2073].Color = "AccentColor"
                v11:Create(v2073, v49.TweenInfo, {
                    Color = v49.Scheme.AccentColor,
                }):Play()
            end)

            v2072.FocusLost:Connect(function()
                v49.Registry[v2073].Color = "OutlineColor"
                v11:Create(v2073, v49.TweenInfo, {
                    Color = v49.Scheme.OutlineColor,
                }):Play()
            end)

            local v2074 = v342("TextButton", {
                AnchorPoint = Vector2.new(1, 0),
                BackgroundColor3 = "MainColor",
                Position = UDim2.fromScale(1, 0),
                Size = UDim2.new(0, 63, 1, 0),
                Text = "Execute",
                TextSize = 14,
                TextTransparency = 0.4,
                Parent = v2071,
            })
            v342("UIStroke", {
                Color = "OutlineColor",
                Parent = v2074,
            })
            table.insert(
                v49.Corners,
                v342("UICorner", {
                    CornerRadius = UDim.new(0, v49.CornerRadius / 2),
                    Parent = v2074,
                })
            )

            v2074.MouseEnter:Connect(function()
                v11:Create(v2074, v49.TweenInfo, {
                    TextTransparency = 0,
                }):Play()
            end)

            v2074.MouseLeave:Connect(function()
                v11:Create(v2074, v49.TweenInfo, {
                    TextTransparency = 0.4,
                }):Play()
            end)

            v2074.InputBegan:Connect(function(v2075)
                if not v75(v2075) then
                    return
                end

                if not v49:MouseIsOverFrame(v2074, v2075.Position) then
                    return
                end

                v2070(v2072.Text)
            end)
        end

        function v2069:Destroy()
            if v2066 then
                v2066:Destroy()
            end

            if v2062 then
                for v2076, v2077 in v49.TabButtons do
                    if typeof(v2077) == "table" and v2077.Button == v2062 then
                        table.remove(v49.TabButtons, v2076)
                        break
                    end
                end

                v2062:Destroy()
            end

            v49.Tabs[v2056] = nil
        end

        function v2069:SetOrder(v2078: number)
            v2060 = v2078
            v2062.LayoutOrder = v2060
        end

        function v2069:RefreshSides() end
        function v2069:Resize() end
        function v2069:UpdateCorners() end

        function v2069:Hover(v2079)
            if v49.ActiveTab == v2069 then
                return
            end

            v11:Create(v2064, v49.TweenInfo, {
                TextTransparency = v2079 and 0.25 or 0.5,
            }):Play()
            if v2065 then
                v361(v2065, { ImageTransparency = v2079 and 0.25 or 0.5 })
            end
        end

        function v2069:Show()
            if v49.ActiveTab == v2069 then
                return
            end

            if v49.ActiveTab then
                v49.ActiveTab:Hide()
            end

            v11:Create(v2062, v49.TweenInfo, {
                BackgroundTransparency = 0,
            }):Play()

            if v2063 then
                v11:Create(v2063, v49.TweenInfo, {
                    BackgroundTransparency = 0,
                }):Play()
            end

            v11:Create(v2064, v49.TweenInfo, {
                TextTransparency = 0,
            }):Play()

            if v2065 then
                v361(v2065, { ImageTransparency = 0 })
            end

            v49:PlayTabAnimation(v2069, true)

            if v2058 then
                v1823:ShowTabInfo(v2056, v2058)
            end

            v2069:RefreshSides()

            v49.ActiveTab = v2069

            if v49.Searching then
                v49:UpdateSearch(v49.SearchText)
            end
        end

        function v2069:Hide()
            v11:Create(v2062, v49.TweenInfo, {
                BackgroundTransparency = 1,
            }):Play()

            if v2063 then
                v11:Create(v2063, v49.TweenInfo, {
                    BackgroundTransparency = 1,
                }):Play()
            end

            v11:Create(v2064, v49.TweenInfo, {
                TextTransparency = 0.5,
            }):Play()

            if v2065 then
                v361(v2065, { ImageTransparency = 0.5 })
            end

            v49:PlayTabAnimation(v2069, false)
            v1823:HideTabInfo()

            v49.PreviousTab = v2069
            v49.ActiveTab = nil
        end

        function v2069:SetVisible(v2080: boolean)
            v2062.Visible = v2080

            if not v2080 and v49.ActiveTab == v2069 then
                v2069:Hide()
            end
        end

        function v2069:SetTooltip(v2081: string?)
            v2069.Tooltip = v2081

            if v2069.TooltipTable then
                v2069.TooltipTable:Destroy()
                v2069.TooltipTable = nil
            end

            if typeof(v2081) == "string" then
                v2069.TooltipTable = v49:AddTooltip(v2081, nil, v2062)
            end
        end

        --// Execution \\--
        if typeof(v2059) == "string" then
            v2069.TooltipTable = v49:AddTooltip(v2059, nil, v2062)
        end

        if not v49.ActiveTab then
            v2069:Show()
        end

        v2062.MouseEnter:Connect(function()
            v2069:Hover(true)
        end)
        v2062.MouseLeave:Connect(function()
            v2069:Hover(false)
        end)
        v2062.MouseButton1Click:Connect(v2069.Show)

        v2069.Container = v2066
        setmetatable(v2069, v815)

        v49.Tabs[v2056] = v2069

        return v2069
    end

    function v1823:AddCustomTab(...)
        local v2082 = nil
        local v2083 = nil
        local v2084 = nil
        local v2085 = nil
        local v2086 = nil

        if select("#", ...) == 1 and typeof(...) == "table" then
            local v2087 = select(1, ...)
            v2082 = v2087.Name or "Tab"
            v2083 = v2087.Icon
            v2084 = v2087.Description
            v2085 = v2087.Tooltip
            v2086 = v2087.Order
        else
            v2082 = select(1, ...) or "Tab"
            v2083 = select(2, ...)
            v2084 = select(3, ...)
            v2086 = select(4, ...)
        end

        if not tonumber(v2086) then
            v2086 = #v1766:GetChildren()
        end

        local v2088: TextButton
        local v2089
        local v2090
        local v2091

        local v2092

        v2083 = v49:GetCustomIcon(v2083)
        do
            v2088 = v342("TextButton", {
                BackgroundColor3 = "MainColor",
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, 40),
                Text = "",
                LayoutOrder = v2086,
                Parent = v1766,
            })
            v342("UICorner", {
                CornerRadius = UDim.new(0, v1753.CornerRadius),
                Parent = v2088,
            })

            if v1753.Indicator then
                v2089 = v342("Frame", {
                    AnchorPoint = Vector2.new(1, 0.5),
                    BackgroundColor3 = "AccentColor",
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0, -2, 0.5, 0),
                    Size = UDim2.fromOffset(v1753.IndicatorWidth, v1753.IndicatorHeight),
                    Parent = v2088,
                })

                v342("UICorner", {
                    CornerRadius = UDim.new(1, 0),
                    Parent = v2089,
                })
            end

            local v2093 = v342("Frame", {
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(1, 1),
                Parent = v2088,
            })
            local v2094 = v342("UIPadding", {
                PaddingBottom = UDim.new(0, v1776 and 6 or 11),
                PaddingLeft = UDim.new(0, v1776 and 6 or 12),
                PaddingRight = UDim.new(0, v1776 and 6 or 12),
                PaddingTop = UDim.new(0, v1776 and 6 or 11),
                Parent = v2093,
            })

            v2090 = v342("TextLabel", {
                BackgroundTransparency = 1,
                Position = UDim2.fromOffset(30, 0),
                Size = UDim2.new(1, -30, 1, 0),
                Text = v2082,
                TextSize = 16,
                TextTransparency = 0.5,
                TextXAlignment = Enum.TextXAlignment.Left,
                Visible = not v1776,
                Parent = v2093,
            })

            if v2083 then
                v2091 = v49:CreateIcon(v2083, {
                    ImageColor3 = v2083.Custom and "WhiteColor" or "AccentColor",
                    ImageTransparency = 0.5,
                    Size = UDim2.fromScale(1, 1),
                    SizeConstraint = v1776 and Enum.SizeConstraint.RelativeXY or Enum.SizeConstraint.RelativeYY,
                    Parent = v2093,
                })
            end

            table.insert(v49.TabButtons, {
                Label = v2090,
                Padding = v2094,
                Icon = v2091,
            })

            --// Tab Container \\--
            v2092 = v342("Frame", {
                BackgroundTransparency = 1,
                Position = UDim2.fromScale(0, 0),
                Size = UDim2.fromScale(1, 1),
                Visible = false,
                Parent = v1767,
            })
        end

        --// Tab Table \\--
        local v2095 = {
            Name = v2082,
            Description = v2084,
            IsCustomTab = true,

            Tooltip = v2085,
            TooltipTable = nil,

            Connections = {},
            Destroyed = false,

            Window = v1823,
            Button = v2088,
            Container = v2092,
            Sides = {},

            Groupboxes = {},
            Tabboxes = {},
            DependencyGroupboxes = {},
        }

        function v2095:RefreshSides() end
        function v2095:Resize() end
        function v2095:UpdateCorners() end

        function v2095:Hover(v2096)
            if v49.ActiveTab == v2095 then
                return
            end

            v11:Create(v2090, v49.TweenInfo, {
                TextTransparency = v2096 and 0.25 or 0.5,
            }):Play()
            if v2091 then
                v361(v2091, { ImageTransparency = v2096 and 0.25 or 0.5 })
            end
        end

        function v2095:Show()
            if v49.ActiveTab == v2095 then
                return
            end

            if v49.ActiveTab then
                v49.ActiveTab:Hide()
            end

            v11:Create(v2088, v49.TweenInfo, {
                BackgroundTransparency = 0,
            }):Play()

            if v2089 then
                v11:Create(v2089, v49.TweenInfo, {
                    BackgroundTransparency = 0,
                }):Play()
            end

            v11:Create(v2090, v49.TweenInfo, {
                TextTransparency = 0,
            }):Play()

            if v2091 then
                v361(v2091, { ImageTransparency = 0 })
            end

            v49:PlayTabAnimation(v2095, true)

            if v2084 then
                v1823:ShowTabInfo(v2082, v2084)
            end

            v49.ActiveTab = v2095

            if v49.Searching then
                v49:UpdateSearch(v49.SearchText)
            end
        end

        function v2095:Hide()
            v11:Create(v2088, v49.TweenInfo, {
                BackgroundTransparency = 1,
            }):Play()

            if v2089 then
                v11:Create(v2089, v49.TweenInfo, {
                    BackgroundTransparency = 1,
                }):Play()
            end

            v11:Create(v2090, v49.TweenInfo, {
                TextTransparency = 0.5,
            }):Play()

            if v2091 then
                v361(v2091, { ImageTransparency = 0.5 })
            end

            v49:PlayTabAnimation(v2095, false)
            v1823:HideTabInfo()

            v49.PreviousTab = v2095
            v49.ActiveTab = nil
        end

        function v2095:SetVisible(v2097: boolean)
            v2088.Visible = v2097

            if not v2097 and v49.ActiveTab == v2095 then
                v2095:Hide()
            end
        end

        function v2095:SetOrder(v2098: number)
            v2086 = v2098
            v2088.LayoutOrder = v2086
        end

        function v2095:SetTooltip(v2099: string?)
            v2095.Tooltip = v2099

            if v2095.TooltipTable then
                v2095.TooltipTable:Destroy()
                v2095.TooltipTable = nil
            end

            if typeof(v2099) == "string" then
                v2095.TooltipTable = v49:AddTooltip(v2099, nil, v2088)
            end
        end

        function v2095:Destroy()
            v2095.Destroyed = true

            if v2095.Connections then
                for v2100, v2101 in v2095.Connections do
                    v2101:Disconnect()
                end
            end

            if v2095.TooltipTable then
                v2095.TooltipTable:Destroy()
                v2095.TooltipTable = nil
            end

            if v49.ActiveTab == v2095 then
                v2095:Hide()
            end

            if v2092 then
                v2092:Destroy()
            end

            if v2088 then
                for v2102, v2103 in v49.TabButtons do
                    if typeof(v2103) == "table" and v2103.Button == v2088 then
                        table.remove(v49.TabButtons, v2102)
                        break
                    end
                end

                v2088:Destroy()
            end

            v49.Tabs[v2082] = nil
        end

        --// Execution \\--
        if typeof(v2085) == "string" then
            v2095.TooltipTable = v49:AddTooltip(v2085, nil, v2088)
        end

        if not v49.ActiveTab then
            v2095:Show()
        end

        table.insert(v2095.Connections, v2088.MouseEnter:Connect(function()
            v2095:Hover(true)
        end))
        table.insert(v2095.Connections, v2088.MouseLeave:Connect(function()
            v2095:Hover(false)
        end))
        table.insert(v2095.Connections, v2088.MouseButton1Click:Connect(v2095.Show))

        v49.Tabs[v2082] = v2095

        return v2092, v2095
    end

    function v1823:AddDialog(v2104, v2105)
        v2105 = v49:Validate(v2105, v50.Dialog)

        local v2106
        local v2107
        local v2108
        local v2109
        local v2110 = {}

        v2107 = v342("TextButton", {
            AutoButtonColor = false,
            BackgroundColor3 = "DarkColor",
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            Text = "",
            Active = false,
            ZIndex = 9000,
            Visible = true,
            Parent = v1755,
        })
        v11:Create(v2107, v49.TweenInfo, {
            BackgroundTransparency = 0.5,
        }):Play()

        v2106 = v342("TextButton", {
            AnchorPoint = Vector2.new(0.5, 0.5),
            BackgroundColor3 = "BackgroundColor",
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromOffset(300, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            Text = "",
            AutoButtonColor = false,
            ZIndex = 1,
            Parent = v2107,
        })
        table.insert(
            v49.Corners,
            v342("UICorner", {
                CornerRadius = UDim.new(0, v1749.CornerRadius),
                Parent = v2106,
            })
        )
        v49:AddOutline(v2106)

        local v2111 = v342("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            ZIndex = 2,
            Parent = v2106,
        })
        local v2112 = v342("UIScale", {
            Scale = 0.95,
            Parent = v2106,
        })
        v11:Create(v2112, v49.TweenInfo, {
            Scale = 1
        }):Play()
        local v2113 = v342("UIPadding", {
            PaddingBottom = UDim.new(0, 15),
            PaddingLeft = UDim.new(0, 15),
            PaddingRight = UDim.new(0, 15),
            PaddingTop = UDim.new(0, 15),
            Parent = v2111,
        })
        local v2114 = v342("UIListLayout", {
            Padding = UDim.new(0, 10),
            SortOrder = Enum.SortOrder.LayoutOrder,
            Parent = v2111,
        })

        local v2115 = v342("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            LayoutOrder = 1,
            ZIndex = 2,
            Parent = v2111,
        })
        v342("UIListLayout", {
            Padding = UDim.new(0, 6),
            SortOrder = Enum.SortOrder.LayoutOrder,
            Parent = v2115,
        })
        v342("UIPadding", {
            PaddingBottom = UDim.new(0, 5),
            Parent = v2115,
        })

        local v2116 = v342("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 20),
            AutomaticSize = Enum.AutomaticSize.Y,
            LayoutOrder = 1,
            ZIndex = 2,
            Parent = v2115,
        })
        v342("UIListLayout", {
            Padding = UDim.new(0, 6),
            FillDirection = Enum.FillDirection.Horizontal,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Parent = v2116,
        })

        if v2105.Icon then
            local v2117 = v49:GetCustomIcon(v2105.Icon)
            if v2117 then
                v49:CreateIcon(v2117, {
                    Size = UDim2.fromOffset(16, 16),
                    ImageColor3 = v2105.TitleColor or "FontColor",
                    LayoutOrder = 1,
                    ZIndex = 2,
                    Parent = v2116,
                })
            end
        end

        local v2118 = v342("TextLabel", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 18),
            AutomaticSize = Enum.AutomaticSize.Y,
            Text = v2105.Title,
            TextSize = 18,
            TextColor3 = v2105.TitleColor or "FontColor",
            TextXAlignment = Enum.TextXAlignment.Left,
            LayoutOrder = 2,
            ZIndex = 2,
            Parent = v2116,
        })

        local v2119 = v342("TextLabel", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 14),
            AutomaticSize = Enum.AutomaticSize.Y,
            Text = v2105.Description,
            TextSize = 14,
            TextTransparency = v2105.DescriptionColor and 0 or 0.2,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextColor3 = v2105.DescriptionColor or "FontColor",
            TextWrapped = true,
            LayoutOrder = 2,
            ZIndex = 2,
            Parent = v2115,
        })

        v2108 = v342("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            LayoutOrder = 4,
            ZIndex = 2,
            Parent = v2111,
        })
        local v2120 = v342("UIListLayout", {
            Padding = UDim.new(0, 8),
            SortOrder = Enum.SortOrder.LayoutOrder,
            Parent = v2108,
        })
        v342("UIPadding", {
            PaddingBottom = UDim.new(0, 5),
            Parent = v2108,
        })

        local v2121 = v342("Frame", {
            BackgroundColor3 = "OutlineColor",
            BackgroundTransparency = 0,
            BorderSizePixel = 0,
            Size = UDim2.new(1, 0, 0, 1),
            LayoutOrder = 5,
            ZIndex = 2,
            Parent = v2111,
        })

        v2109 = v342("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            LayoutOrder = 6,
            ZIndex = 2,
            Parent = v2111,
        })
        v342("UIListLayout", {
            Padding = UDim.new(0, 8),
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Right,
            Wraps = true,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Parent = v2109,
        })
        v342("UIPadding", {
            PaddingTop = UDim.new(0, 5),
            Parent = v2109,
        })

        local v2122 = {
            Destroyed = false,
            Elements = {},
            Container = v2108,
            OutsideClickDismiss = v2105.OutsideClickDismiss,
        }

        function v2122:Resize()
            local v2123 = (v1755.AbsoluteSize.X / v49.DPIScale) * 0.75
            local v2124 = 400

            local v2125 = 0
            local v2126 = 0
            local v2127 = false

            for v2128, v2129 in v2110 do
                v2127 = true
                v2126 = v2126 + 1
                v2125 = v2125 + v2129.Container.Size.X.Offset
            end

            local v2130 = v2124
            if v2127 then
                local v2131 = v2125 + ((v2126 - 1) * 8) + 30
                v2130 = math.max(v2124, math.min(v2131, v2123))
            end

            v2106.Size = UDim2.fromOffset(v2130, 0)

            local v2132, v2133 = v49:GetTextBounds(v2119.Text, v49.Scheme.Font, 14, v2130 - 30)
            v2119.Size = UDim2.new(1, 0, 0, v2133)

            local v2134 = false
            for v2135, v2136 in v2108:GetChildren() do
                if not v2136:IsA("UIListLayout") and not v2136:IsA("UIPadding") then
                    v2134 = true
                    break
                end
            end
            v2108.Visible = v2134

            v2109.Visible = v2127
            v2121.Visible = v2127
        end

        function v2122:SetTitle(v2137)
            v2118.Text = v2137
            v2122:Resize()
        end

        function v2122:SetDescription(v2138)
            v2119.Text = v2138
            v2122:Resize()
        end

        function v2122:Dismiss()
            if v2122.Destroyed then
                return
            end

            v2122.Destroyed = true

            if v49.ActiveDialog == v2122 then
                v49.ActiveDialog = nil
            end

            for v2139 = #v2122.Elements, 1, -1 do
                local v2140 = v2122.Elements[v2139]
                if v2140 and v2140.Destroy then
                    v2140:Destroy()
                end
            end
            table.clear(v2122.Elements)

            local v2141 = v11:Create(v2112, v49.TweenInfo, { Scale = 0.95 })
            v11:Create(v2107, v49.TweenInfo, { BackgroundTransparency = 1 }):Play()
            v2141:Play()

            task.delay(v49.TweenInfo.Time, function()
                v2107:Destroy()
            end)
            v49.Dialogues[v2104] = nil
        end

        v2107.MouseButton1Click:Connect(function()
            if v2105.OutsideClickDismiss then
                v2122:Dismiss()
            end
        end)

        function v2122:RemoveFooterButton(v2142)
            if v2110[v2142] then
                v2110[v2142].Container:Destroy()
                v2110[v2142] = nil
            end
        end

        function v2122:SetButtonDisabled(v2143, v2144)
            if v2110[v2143] and type(v2110[v2143].SetDisabled) == "function" then
                v2110[v2143]:SetDisabled(v2144)
            end
        end

        function v2122:SetButtonOrder(v2145, v2146)
            if v2110[v2145] and v2110[v2145].Container then
                v2110[v2145].Container.LayoutOrder = v2146
            end
        end

        function v2122:AddFooterButton(v2147, v2148)
            v2122:RemoveFooterButton(v2147)

            local v2149 = v2148.WaitTime or 0

            local v2150 = v342("Frame", {
                BackgroundTransparency = 1,
                Size = UDim2.fromOffset(0, 26),
                LayoutOrder = v2148.Order or 0,
                ZIndex = 2,
                Parent = v2109,
            })

            local v2151 = "MainColor"
            local v2152 = "OutlineColor"
            local v2153 = v2148.Variant or "Primary"

            if v2153 == "Primary" then
                v2151 = "FontColor"
                v2152 = "FontColor"
            elseif v2153 == "Secondary" then
                v2151 = "MainColor"
                v2152 = "OutlineColor"
            elseif v2153 == "Destructive" then
                v2151 = "DestructiveColor"
                v2152 = "DestructiveColor"
            elseif v2153 == "Ghost" then
                v2151 = "BackgroundColor"
                v2152 = "BackgroundColor"
            end

            local v2154 = v342("TextButton", {
                BackgroundColor3 = v2151,
                BorderColor3 = v2152,
                BackgroundTransparency = v2149 > 0 and 0.5 or 0,
                Size = UDim2.fromOffset(0, 26),
                Text = "",
                AutoButtonColor = false,
                ZIndex = 2,
                Parent = v2150,
            })
            v49:AddOutline(v2154)
            table.insert(
                v49.Corners,
                v342("UICorner", {
                    CornerRadius = UDim.new(0, v49.CornerRadius),
                    Parent = v2154
                })
            )

            local v2155 = v342("UIPadding", {
                PaddingLeft = UDim.new(0, 15),
                PaddingRight = UDim.new(0, 15),
                Parent = v2154,
            })

            local v2156 = v49.Scheme.FontColor
            if v2153 == "Primary" then
                v2156 = v49.Scheme.BackgroundColor
            elseif v2153 == "Destructive" then
                v2156 = Color3.new(1, 1, 1)
            end

            local v2157 = v342("TextLabel", {
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(1, 1),
                Text = v2148.Title or v2147,
                TextColor3 = v2156,
                TextTransparency = v2149 > 0 and 0.5 or 0,
                TextSize = 14,
                ZIndex = 2,
                Parent = v2154,
            })

            local v2158, v2159 = v49:GetTextBounds(v2157.Text, v49.Scheme.Font, 14, 250)
            v2150.Size = UDim2.fromOffset(v2158 + 30, 26)
            v2154.Size = UDim2.fromOffset(v2158 + 30, 26)

            local v2160
            if v2149 > 0 then
                v2160 = v342("Frame", {
                    BackgroundColor3 = "AccentColor",
                    BorderSizePixel = 0,
                    Position = UDim2.new(0, 0, 1, -2),
                    Size = UDim2.new(0, 0, 0, 2),
                    ZIndex = 2,
                    Parent = v2154,
                })
                table.insert(
                    v49.Corners,
                    v342("UICorner", {
                        CornerRadius = UDim.new(0, v49.CornerRadius),
                        Parent = v2160
                    })
                )
            end

            local v2161 = v2149 <= 0

            local v2162 = {
                Container = v2150,
                SetDisabled = function(v2163, v2164)
                    v2161 = not v2164
                    if v2164 then
                        v11:Create(v2154, v49.TweenInfo, { BackgroundTransparency = 0.5 }):Play()
                        v11:Create(v2157, v49.TweenInfo, { TextTransparency = 0.5 }):Play()
                    else
                        v11:Create(v2154, v49.TweenInfo, { BackgroundTransparency = 0 }):Play()
                        v11:Create(v2157, v49.TweenInfo, { TextTransparency = 0 }):Play()
                    end
                end
            }

            local v2165 = typeof(v2151) == "Color3" and v2151 or v49.Scheme[v2151]
            local v2166 = v2153 == "Ghost" and v49.Scheme.MainColor or v49:GetBetterColor(v2165, 10)

            v2154.MouseEnter:Connect(function()
                if not v2161 then return end
                v11:Create(v2154, v49.TweenInfo, {
                    BackgroundColor3 = v2166
                }):Play()
            end)
            v2154.MouseLeave:Connect(function()
                if not v2161 then return end
                v11:Create(v2154, v49.TweenInfo, {
                    BackgroundColor3 = v2165
                }):Play()
            end)

            v2154.MouseButton1Click:Connect(function()
                if not v2161 then return end
                if v2148.Callback then
                    v2148.Callback(v2122)
                end
                if v2105.AutoDismiss then
                    v2122:Dismiss()
                end
            end)

            if v2149 > 0 then
                v11:Create(v2160, TweenInfo.new(v2149, Enum.EasingStyle.Linear), {
                    Size = UDim2.new(1, 0, 0, 2)
                }):Play()

                task.delay(v2149, function()
                    v2162:SetDisabled(false)
                    if v2160 then
                        v11:Create(v2160, v49.TweenInfo, {
                            BackgroundTransparency = 1
                        }):Play()
                    end
                end)
            end

            v2110[v2147] = v2162
        end

        for v2167, v2168 in v2105.FooterButtons do
            if type(v2167) == "number" and v2168.Id then v2167 = v2168.Id end
            v2122:AddFooterButton(v2167, v2168)
        end

        setmetatable(v2122, v815)
        v49.Dialogues[v2104] = v2122

        v2122:Resize()

        v49.ActiveDialog = v2122
        return v2122
    end

    function v1823:Toggle(v2169: boolean?)
        if v1824 then
            return
        end

        if v49.ActiveLoading then
            if v2169 == true then
                return
            end

            if not v49.Toggled then
                return
            end
        end

        if typeof(v2169) == "boolean" then
            v49.Toggled = v2169
        else
            v49.Toggled = not v49.Toggled
        end

        if v49.Animations and v49.Animations.ToggleWindow == true then
            local v2170 = v49.Toggled
            v1824 = true

            local v2171 = v342("CanvasGroup", {
                BackgroundTransparency = 1,
                GroupTransparency = v2170 and 1 or 0,
                Name = "MainFade",
                Size = UDim2.fromScale(1, 1),
                ZIndex = v1755.ZIndex,
                Parent = v398,
            })

            v1755.Visible = true
            v1755.Parent = v2171

            task.spawn(function()
                v6.Heartbeat:Wait()
                v6.Heartbeat:Wait()

                v11:Create(v2171, v49.WindowAnimationInfo, { GroupTransparency = v2170 and 0 or 1 }):Play()
                task.wait(v49.WindowAnimationInfo.Time)

                v1824 = false
                if v49.Unloaded then
                    return
                end

                v1755.Visible = v49.Toggled
                v1755.Parent = v398
                v2171:Destroy()
            end)
        else
            v1755.Visible = v49.Toggled
        end

        if v1749.UnlockMouseWhileOpen then
            v400.Modal = v49.Toggled
        end

        if v49.Toggled and not v49.IsMobile then
            local v2172 = v49.ShowCursorBinding
            v49.OriginalMouseIconEnabled = v8.MouseIconEnabled

            pcall(function() v6:UnbindFromRenderStep(v2172) end)
            v6:BindToRenderStep(v2172, Enum.RenderPriority.Last.Value, function()
                v8.MouseIconEnabled = not v49.ShowCustomCursor

                v403.Position = UDim2.fromOffset(v17.X, v17.Y)
                v403.Visible = v49.ShowCustomCursor

                if v49.Unloaded == true or not (v49.Toggled and v398 and v398.Parent) then
                    v407()
                end
            end)
        elseif not v49.Toggled then
            v407()
            v790.Visible = false

            v745()
        end
    end

    function v49:Toggle(v2173: boolean?)
        return v1823:Toggle(v2173)
    end

    if v1749.EnableSidebarResize then
        local v2174 = (v1749.MinSidebarWidth + v1749.SidebarCompactWidth) * v1749.SidebarCollapseThreshold
        local v2175, v2176
        local v2177 = false
        local v2178

        local v2179 = v342("TextButton", {
            AnchorPoint = Vector2.new(0.5, 0),
            BackgroundTransparency = 1,
            Position = UDim2.fromScale(0.5, 0),
            Size = UDim2.new(0, 8, 1, 0),
            Text = "",
            Parent = v1756,
        })
        v2179.MouseEnter:Connect(function()
            v11:Create(v1756, v49.TweenInfo, {
                BackgroundColor3 = v49:GetLighterColor(v49.Scheme.OutlineColor),
            }):Play()
        end)
        v2179.MouseLeave:Connect(function()
            if v2177 then
                return
            end
            v11:Create(v1756, v49.TweenInfo, {
                BackgroundColor3 = v49.Scheme.OutlineColor,
            }):Play()
        end)

        v2179.InputBegan:Connect(function(v2180: InputObject)
            if not v75(v2180) then
                return
            end

            v49.CantDragForced = true

            v2175 = v2180.Position
            v2176 = v1823:GetSidebarWidth()
            v2177 = true

            v2178 = v2180.Changed:Connect(function()
                if v2180.UserInputState ~= Enum.UserInputState.End then
                    return
                end

                v49.CantDragForced = false
                v11:Create(v1756, v49.TweenInfo, {
                    BackgroundColor3 = v49.Scheme.OutlineColor,
                }):Play()

                v2177 = false
                if v2178 and v2178.Connected then
                    v2178:Disconnect()
                    v2178 = nil
                end
            end)
        end)

        v49:GiveSignal(v8.InputChanged:Connect(function(v2181: InputObject)
            if not v49.Toggled or not (v398 and v398.Parent) then
                v2177 = false
                if v2178 and v2178.Connected then
                    v2178:Disconnect()
                    v2178 = nil
                end

                return
            end

            if v2177 and v78(v2181) then
                local v2182 = v2181.Position - v2175
                local v2183 = v2176 + v2182.X

                if v1749.DisableCompactingSnap then
                    v1823:SetSidebarWidth(v2183)
                    return
                end

                if v2183 > v2174 then
                    v1823:SetSidebarWidth(math.max(v2183, v1749.MinSidebarWidth))
                else
                    v1823:SetSidebarWidth(v1749.SidebarCompactWidth)
                end
            end
        end))
    end

    v1823:SetAlwaysOnTop(v1749.AlwaysOnTop)
    if v1749.EnableCompacting and v1749.SidebarCompacted then
        v1823:SetSidebarWidth(v1749.SidebarCompactWidth)
    end
    if v1749.AutoShow and not v49.ActiveLoading then
        task.spawn(v49.Toggle)
    end

    if v49.IsMobile then
        local v2184 = v49:AddDraggableButton("Toggle", function()
            v49:Toggle()
        end, true)

        local v2185 = v49:AddDraggableButton("Lock", function(v2186)
            v49.CantDragForced = not v49.CantDragForced
            v2186:SetText(v49.CantDragForced and "Unlock" or "Lock")
        end, true)

        if v1749.MobileButtonsSide == "Right" then
            v2184.Button.AnchorPoint = Vector2.new(1, 0)
            v2184.Button.Position = UDim2.new(1, -6, 0, 6)

            v2185.Button.AnchorPoint = Vector2.new(1, 0)
            v2185.Button.Position = UDim2.new(1, -(v2184.Button.Size.X.Offset + 12), 0, 6)
        else
            v2184.Button.AnchorPoint = Vector2.new(0, 0)
            v2184.Button.Position = UDim2.fromOffset(6, 6)

            v2185.Button.AnchorPoint = Vector2.new(0, 0)
            v2185.Button.Position = UDim2.fromOffset(v2184.Button.Size.X.Offset + 12, 6)
        end

        if v1749.ShowMobileButtons == false then
            v2184.Button.Visible = false
            v2185.Button.Visible = false
        end
    end

    --// Execution \\--
    v49:GiveSignal(v1761:GetPropertyChangedSignal("Text"):Connect(function()
        v49:UpdateSearch(v1761.Text)
    end))

    v49:GiveSignal(v8.InputBegan:Connect(function(v2187: InputObject)
        if v49.Unloaded then
            return
        end

        if v2187.KeyCode == Enum.KeyCode.Escape then
            -- Releasing focus from a text input takes priority and never toggles the window --
            local v2188 = v8:GetFocusedTextBox()
            if v2188 then
                v2188:ReleaseFocus()
                return
            end

            -- Dismiss the topmost dialog before closing any open menu --
            if v49.ActiveDialog and v49.ActiveDialog.OutsideClickDismiss ~= false then
                v49.ActiveDialog:Dismiss()
                return
            end

            if v744 then
                v744:Close()
                return
            end

            return
        end

        if v8:GetFocusedTextBox() then
            return
        end

        if v2187.KeyCode == v49.ToggleKeybind then
            v49:Toggle()
        end
    end))

    v49:GiveSignal(v8.WindowFocused:Connect(function()
        v49.IsRobloxFocused = true
    end))
    v49:GiveSignal(v8.WindowFocusReleased:Connect(function()
        v49.IsRobloxFocused = false
    end))

    v1823.MainFrame = v1755
    v49.Window = v1823

    return v1823
end

function v49:CreateLoading(v2189)
    if v49.ActiveLoading then
        warn("Loading GUI already exists, you cannot create multiple Loading GUIs.")
        return v49.ActiveLoading
    end

    v2189 = v49:Validate(v2189, v50.Loading)

    local v2190 = {
        CurrentStep = v2189.CurrentStep,
        TotalSteps = v2189.TotalSteps,

        ShowSidebar = v2189.ShowSidebar,
        AutoResizeHeight = v2189.AutoResizeHeight,
        AlwaysOnTop = v2189.AlwaysOnTop,

        IsError = false,
        Destroyed = false,

        WindowWidth = v2189.WindowWidth,
        WindowHeight = v2189.WindowHeight,
        BaseWindowHeight = v2189.WindowHeight,
        WindowErrorHeight = v2189.WindowHeight,

        ContentWidth = v2189.ContentWidth,
        SidebarWidth = v2189.SidebarWidth,
    }

    --// ScreenGui \\--
    local v2191 = v342("ScreenGui", {
        Name = "ObsidianLoading",
        DisplayOrder = 999,
        ResetOnSpawn = false
    })
    v392(v2191)
    v2190.ScreenGui = v2191
    v395(v2191, v2189.AlwaysOnTop)

    v2191.DescendantRemoving:Connect(function(v2192)
        task.defer(function()
            if v2192.Parent and v2192:IsDescendantOf(v2191) then
                return
            end

            v49:RemoveFromRegistry(v2192)
        end)
    end)

    --// Main Frame \\--
    local v2193 = v342("TextButton", {
        Name = "Main",
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundColor3 = function()
            return v49:GetBetterColor(v49.Scheme.BackgroundColor, -1)
        end,
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(v2190.ShowSidebar and (v2190.ContentWidth + v2190.SidebarWidth) or v2190.WindowWidth, v2190.WindowHeight),
        ClipsDescendants = true,
        Text = "",
        AutoButtonColor = false,
        Parent = v2191,
    })
    v49:AddOutline(v2193)
    table.insert(v49.Corners, v342("UICorner", { CornerRadius = UDim.new(0, v49.CornerRadius), Parent = v2193 }))

    local v2194 = v342("UIScale", {
        Scale = v49.IsMobile and 0.8 or 1,
        Parent = v2193
    })
    table.insert(v49.Scales, v2194)
    v49.ScalesOffset[v2194] = v49.IsMobile and 0.2 or 0

    --// Layout Containers \\--
    local v2195 = v342("Frame", {
        Name = "Content",
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(0, 0),
        Size = UDim2.new(0, v2190.ContentWidth, 1, 0),
        Parent = v2193,
    })

    local v2196 = v342("Frame", {
        Name = "SideBar",
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(v2190.ContentWidth, 0),
        Size = UDim2.new(0, v2190.ShowSidebar and v2190.SidebarWidth or 0, 1, 0),
        ClipsDescendants = true,
        Visible = v2190.ShowSidebar,
        Parent = v2193,
    })
    local v2197 = v342("UICorner", { CornerRadius = UDim.new(0, v49.CornerRadius), Parent = v2196 })
    table.insert(v49.Corners, v2197)

    v49:AddOutline(v2196)

    local v2198 = v342("Frame", {
        BackgroundColor3 = "OutlineColor",
        BorderSizePixel = 0,
        Position = UDim2.fromOffset(0, 0),
        Size = UDim2.new(0, 1, 1, 0),
        Visible = v2190.ShowSidebar,
        Parent = v2196,
    })

    --// Top Bar \\--
    local v2199 = v342("Frame", {
        Name = "TopBar",
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 48),
        ZIndex = 2,
        Parent = v2195,
    })
    v49:MakeDraggable(v2193, v2199, true, true)

    local v2200 = v342("Frame", {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 1, 0),
        Parent = v2199,
    })
    v342("UIListLayout", {
        FillDirection = Enum.FillDirection.Horizontal,
        HorizontalAlignment = Enum.HorizontalAlignment.Left,
        VerticalAlignment = Enum.VerticalAlignment.Center,
        Padding = UDim.new(0, 6),
        Parent = v2200,
    })
    v342("UIPadding", {
        PaddingLeft = UDim.new(0, 12),
        Parent = v2200,
    })

    if v2189.Icon then
        v49:CreateIcon(v49:GetCustomIcon(v2189.Icon), {
            Size = v2189.IconSize,
            Parent = v2200,
        })
    else
        v342("TextLabel", {
            BackgroundTransparency = 1,
            Size = v2189.IconSize,
            Text = v2189.Title:sub(1, 1),
            TextScaled = true,
            Visible = false,
            Parent = v2200,
        })
    end

    local v2201 = v2189.Icon and (v2189.IconSize.X.Offset + 6) or 0
    local v2202 = math.max(0, (v2200.AbsoluteSize.X / v49.DPIScale) - v2201 - 12)
    local v2203 = math.min(
        v49:GetTextBounds(v2189.Title, v49.Scheme.Font, 20),
        v2202
    )
    local v2204 = v342("TextLabel", {
        BackgroundTransparency = 1,
        Size = UDim2.new(0, v2203, 1, 0),
        Text = v2189.Title,
        TextSize = 20,
        TextTruncate = Enum.TextTruncate.AtEnd,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
        Parent = v2200,
    })

    v49:MakeLine(v2195, {
        Position = UDim2.fromOffset(0, 48),
        Size = UDim2.new(1, 0, 0, 1),
    })

    --// Loading Content Elements \\--
    local v2205 = v342("Frame", {
        Name = "InnerContent",
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(0, 49),
        Size = UDim2.new(1, 0, 1, -49),
        Parent = v2195,
    })

    v342("UIListLayout", {
        FillDirection = Enum.FillDirection.Vertical,
        HorizontalAlignment = Enum.HorizontalAlignment.Center,
        VerticalAlignment = Enum.VerticalAlignment.Center,
        Padding = UDim.new(0, 12),
        Parent = v2205,
    })

    local v2206 = v342("Frame", {
        Name = "IconHolder",
        BackgroundTransparency = 1,
        Size = UDim2.fromOffset(64, 64),
        Parent = v2205,
    })

    local v2207 = v49:CreateIcon(v49:GetCustomIcon(v2189.LoadingIcon), {
        Name = "LoaderIcon",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(1, 1),
        ImageColor3 = v2189.LoadingIconColor or ((v2189.LoadingIcon == v50.Loading.LoadingIcon) and "AccentColor" or "WhiteColor"),
        Parent = v2206,
    })

    local v2208
    if v2189.LoadingIconTweenTime > 0 then
        v2208 = v11:Create(
            v2207,
            TweenInfo.new(v2189.LoadingIconTweenTime, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, -1),
            { Rotation = 360 }
        )
        v2208:Play()
    end

    local v2209 = v342("TextLabel", {
        BackgroundTransparency = 1,
        AutomaticSize = v2190.AutoResizeHeight and Enum.AutomaticSize.Y or Enum.AutomaticSize.XY,
        Size = v2190.AutoResizeHeight and UDim2.new(1, -60, 0, 0) or UDim2.fromOffset(0, 0),
        Text = "",
        TextSize = 18,
        TextWrapped = v2190.AutoResizeHeight,
        Parent = v2205,
    })

    local v2210 = v342("TextLabel", {
        BackgroundTransparency = 1,
        AutomaticSize = v2190.AutoResizeHeight and Enum.AutomaticSize.Y or Enum.AutomaticSize.XY,
        Size = v2190.AutoResizeHeight and UDim2.new(1, -60, 0, 0) or UDim2.fromOffset(0, 0),
        Text = "",
        TextSize = 14,
        TextTransparency = 0.5,
        TextWrapped = v2190.AutoResizeHeight,
        Parent = v2205,
    })

    --// Progress Bar \\--
    local v2211 = v342("Frame", {
        BackgroundColor3 = "MainColor",
        Size = UDim2.new(0.7, 0, 0, 15),
        Parent = v2205,
    })
    v49:AddOutline(v2211)
    table.insert(v49.Corners, v342("UICorner", { CornerRadius = UDim.new(0, v49.CornerRadius / 2), Parent = v2211 }))

    local v2212 = v342("Frame", {
        BackgroundColor3 = "AccentColor",
        BorderSizePixel = 0,
        Size = UDim2.fromScale(0, 1),
        Parent = v2211,
    })
    table.insert(v49.Corners, v342("UICorner", { CornerRadius = UDim.new(0, v49.CornerRadius / 2), Parent = v2212 }))

    local v2213 = v342("TextLabel", {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1),
        Text = "",
        TextSize = 14,
        ZIndex = 2,
        Parent = v2211,
    })
    v342("UIStroke", {
        ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual,
        Color = v63,
        LineJoinMode = Enum.LineJoinMode.Miter,
        Parent = v2213,
    })

    --// Sidebar Object \\--
    local v2214 = v342("ScrollingFrame", {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        CanvasSize = UDim2.new(0, 0, 0, 0),
        Size = UDim2.fromScale(1, 1),
        ScrollBarThickness = 2,
        ScrollBarImageColor3 = "OutlineColor",
        Parent = v2196,
    })
    local v2215 = v342("UIListLayout", {
        Padding = UDim.new(0, 8),
        SortOrder = Enum.SortOrder.LayoutOrder,
        Parent = v2214,
    })
    v342("UIPadding", {
        PaddingBottom = UDim.new(0, 12),
        PaddingLeft = UDim.new(0, 12),
        PaddingRight = UDim.new(0, 12),
        PaddingTop = UDim.new(0, 12),
        Parent = v2214,
    })

    local v2216 = {
        Elements = {},
        DependencyBoxes = {},
        Tabboxes = {},

        BoxHolder = v2214,
        Container = v2214,

        Resize = function(v2217)
            v2214.CanvasSize = UDim2.fromOffset(0, v2215.AbsoluteContentSize.Y + 24)
        end,
        Tab = {
            Elements = {},
            DependencyBoxes = {},
            DependencyGroupboxes = {},
            Tabboxes = {},
        },
    }

    v2215:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        v2216:Resize()
    end)

    setmetatable(v2216, v815)
    v2190.Sidebar = v2216

    --// Error Frame \\--
    local v2218 = v342("Frame", {
        Name = "Error",
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(0, 49),
        Size = UDim2.new(1, 0, 1, -49),
        ClipsDescendants = true,
        Visible = false,
        Parent = v2195,
    })

    local v2219 = v342("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(15, 15),
        Size = UDim2.new(1, -30, 0, 18),
        Text = "Error",
        TextColor3 = "RedColor",
        TextSize = 18,
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = v2218,
    })

    local v2220 = v342("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(15, 39),
        Size = UDim2.new(1, -30, 1, -90),
        Text = "Error Message",
        TextSize = 14,
        TextTransparency = 0.2,
        TextWrapped = true,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Top,
        Parent = v2218,
    })

    local v2221 = v342("Frame", {
        BackgroundColor3 = "OutlineColor",
        BackgroundTransparency = 0,
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.new(0.5, 0, 1, -48),
        Size = UDim2.new(1, -30, 0, 1),
        Visible = false,
        Parent = v2218,
    })

    local v2222 = v342("Frame", {
        AnchorPoint = Vector2.new(0.5, 1),
        BackgroundTransparency = 1,
        Position = UDim2.new(0.5, 0, 1, 0),
        Size = UDim2.new(1, 0, 0, 42),
        Visible = false,
        Parent = v2218,
    })
    v342("UIListLayout", {
        Padding = UDim.new(0, 8),
        FillDirection = Enum.FillDirection.Horizontal,
        HorizontalAlignment = Enum.HorizontalAlignment.Right,
        VerticalAlignment = Enum.VerticalAlignment.Center,
        SortOrder = Enum.SortOrder.LayoutOrder,
        Parent = v2222,
    })
    v342("UIPadding", {
        PaddingTop = UDim.new(0, 5),
        PaddingBottom = UDim.new(0, 15),
        PaddingRight = UDim.new(0, 15),
        Parent = v2222,
    })

    function v2190:UpdateLayout()
        if v2190.IsError then
            v2190:RecalculateErrorHeight()
        end

        local v2223 = v2190.ShowSidebar
        local v2224 = v2223 and (v2190.ContentWidth + v2190.SidebarWidth) or v2190.WindowWidth
        local v2225 = v2190.IsError and v2190.WindowErrorHeight or v2190.WindowHeight

        if v2223 then
            v2196.Visible = true
            v2198.Visible = true
        end

        v11:Create(v2193, v49.TweenInfo, { Size = UDim2.fromOffset(v2224, v2225) }):Play()
        v11:Create(v2196, v49.TweenInfo, { Position = UDim2.fromOffset(v2190.ContentWidth, 0), Size = UDim2.new(0, v2223 and v2190.SidebarWidth or 0, 1, 0) }):Play()
        v11:Create(v2195, v49.TweenInfo, { Size = UDim2.new(0, v2223 and v2190.ContentWidth or v2190.WindowWidth, 1, 0) }):Play()

        if not v2223 then
            task.delay(v49.TweenInfo.Time, function()
                if not v2190.ShowSidebar then
                    v2196.Visible = false
                    v2198.Visible = false
                end
            end)
        end
    end

    --// Content Page \\--
    function v2190:RecalculateLoadingHeight()
        if not v2190.AutoResizeHeight then
            return
        end

        local v2226 =
              49 -- TopBar
            + 48 -- Padding
            + v2205.UIListLayout.AbsoluteContentSize.Y

        v2190.WindowHeight = math.max(v2190.BaseWindowHeight, v2226)
    end

    function v2190:SetMessage(v2227)
        v2209.Text = v2227

        if v2190.AutoResizeHeight then
            v2190:RecalculateLoadingHeight()
            v2190:UpdateLayout()
        end
    end

    function v2190:SetDescription(v2228)
        v2210.Text = v2228

        if v2190.AutoResizeHeight then
            v2190:RecalculateLoadingHeight()
            v2190:UpdateLayout()
        end
    end

    function v2190:SetLoadingIcon(v2229)
        local v2230 = v49:GetCustomIcon(v2229)
        assert(v2230, "Image must be a valid Roblox asset or a valid URL or a valid lucide icon.")

        local v2231 = v49:ApplyIcon(v2207, v2230)
        if v2231 ~= v2207 then
            v2207 = v2231
            v2190:SetLoadingIconTweenTime(v2189.LoadingIconTweenTime)
        end
    end

    function v2190:SetLoadingIconTweenTime(v2232)
        v2189.LoadingIconTweenTime = v2232

        if v2208 then
            v98(v2208, true)
            v2208 = nil
        end

        if v2232 > 0 then
            v2208 = v11:Create(
                v2207,
                TweenInfo.new(v2232, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, -1),
                { Rotation = 360 }
            )
            v2208:Play()
        else
            v2207.Rotation = 0
        end
    end

    function v2190:SetLoadingIconColor(v2233)
        v358(v2207, { ImageColor3 = v2233 })
    end

    function v2190:SetCurrentStep(v2234)
        v2190.CurrentStep = math.clamp(v2234, 0, v2190.TotalSteps)

        local v2235 = v2190.CurrentStep / v2190.TotalSteps
        v11:Create(v2212, v49.TweenInfo, { Size = UDim2.fromScale(v2235, 1) }):Play()

        v2213.Text = string.format("%d/%d", v2190.CurrentStep, v2190.TotalSteps)
    end

    function v2190:SetTotalSteps(v2236)
        v2190.TotalSteps = v2236
        v2190:SetCurrentStep(v2190.CurrentStep)
    end

    --// Size \\--
    function v2190:SetWindowHeight(v2237)
        v2190.WindowHeight = v2237
        v2190:UpdateLayout()
    end

    function v2190:SetWindowWidth(v2238)
        v2190.WindowWidth = v2238
        v2190:UpdateLayout()
    end

    function v2190:SetContentWidth(v2239)
        v2190.ContentWidth = v2239
        v2190:UpdateLayout()
    end

    function v2190:SetSidebarWidth(v2240)
        v2190.SidebarWidth = v2240
        v2190:UpdateLayout()
    end

    --// Sidebar \\--
    function v2190:ShowSidebarPage(v2241)
        v2190.ShowSidebar = v2241
        v2190:UpdateLayout()
    end

    --// Error Page \\--
    function v2190:ShowErrorPage(v2242)
        v2190.IsError = v2242
        v2205.Visible = not v2242
        v2218.Visible = v2242

        if v2190.ShowSidebar then
            v2190:ShowSidebarPage(not v2242)
        else
            v2190:UpdateLayout()
        end
    end

    function v2190:RecalculateErrorHeight()
        local v2243 = (v2190.ShowSidebar and v2190.ContentWidth or v2190.WindowWidth) - 30
        local v2244, v2245 = v49:GetTextBounds(v2220.Text, v49.Scheme.Font, 14, v2243)

        v2220.Size = UDim2.new(1, -30, 0, v2245)

        local v2246 = v2222.Visible
        local v2247 =
              49                        -- TopBar
            + 15                        -- Padding Top
            + 18                        -- Title Height
            + 6                         -- Padding between Title and Label
            + v2245                    -- Label Height
            + 15                        -- Padding between Label and Buttons
            + (v2246 and 48 or 0)  -- Buttons Area

        v2190.WindowErrorHeight = v2247 -- math.max(Loading.WindowHeight, RequiredHeight)
    end

    function v2190:SetErrorMessage(v2248)
        v2220.Text = v2248
        v2190:UpdateLayout()
    end

    function v2190:SetErrorButtons(v2249)
        assert(typeof(v2249) == "table", "Buttons must be a table")

        for v2250, v2251 in v2222:GetChildren() do
            if v2251:IsA("Frame") then
                v2251:Destroy()
            end
        end

        local v2252 = v87(v2249) > 0
        v2222.Visible = v2252
        v2221.Visible = v2252

        for v2253, v2254 in v2249 do
            local v2255 = v342("Frame", {
                BackgroundTransparency = 1,
                Size = UDim2.fromOffset(0, 26),
                Parent = v2222,
            })

            local v2256 = "MainColor"
            local v2257 = "OutlineColor"
            local v2258 = v2254.Variant or "Primary"

            if v2258 == "Primary" then
                v2256 = "FontColor"
                v2257 = "FontColor"
            elseif v2258 == "Secondary" then
                v2256 = "MainColor"
                v2257 = "OutlineColor"
            elseif v2258 == "Destructive" then
                v2256 = "DestructiveColor"
                v2257 = "DestructiveColor"
            elseif v2258 == "Ghost" then
                v2256 = "BackgroundColor"
                v2257 = "BackgroundColor"
            end

            local v2259 = v342("TextButton", {
                BackgroundColor3 = v2256,
                BorderColor3 = v2257,
                Size = UDim2.fromOffset(0, 26),
                Text = "",
                AutoButtonColor = false,
                Parent = v2255,
            })
            v49:AddOutline(v2259)
            table.insert(
                v49.Corners,
                v342("UICorner", {
                    CornerRadius = UDim.new(0, v49.CornerRadius),
                    Parent = v2259
                })
            )

            v342("UIPadding", {
                PaddingLeft = UDim.new(0, 15),
                PaddingRight = UDim.new(0, 15),
                Parent = v2259,
            })

            local v2260 = v49.Scheme.FontColor
            if v2258 == "Primary" then
                v2260 = v49.Scheme.BackgroundColor
            elseif v2258 == "Destructive" then
                v2260 = Color3.new(1, 1, 1)
            end

            local v2261 = v342("TextLabel", {
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(1, 1),
                Text = v2254.Title or v2253,
                TextColor3 = v2260,
                TextSize = 14,
                Parent = v2259,
            })

            local v2262, v2263 = v49:GetTextBounds(v2261.Text, v49.Scheme.Font, 14, 250)
            v2255.Size = UDim2.fromOffset(v2262 + 30, 26)
            v2259.Size = UDim2.fromOffset(v2262 + 30, 26)

            local v2264 = typeof(v2256) == "Color3" and v2256 or v49.Scheme[v2256]
            local v2265 = v2258 == "Ghost" and v49.Scheme.MainColor or v49:GetBetterColor(v2264, 10)

            v2259.MouseEnter:Connect(function()
                v11:Create(v2259, v49.TweenInfo, {
                    BackgroundColor3 = v2265
                }):Play()
            end)
            v2259.MouseLeave:Connect(function()
                v11:Create(v2259, v49.TweenInfo, {
                    BackgroundColor3 = v2264
                }):Play()
            end)

            v2259.MouseButton1Click:Connect(function()
                if v2254.Callback then
                    v2254.Callback(v2190)
                end
            end)
        end

        v2190:UpdateLayout()
    end

    --// Destroy/Continue \\--
    function v2190:Destroy()
        if v2208 then
            v98(v2208, true)
            v2208 = nil
        end

        v2191:Destroy()
        v2190.Destroyed = true
        v49.ActiveLoading = nil

        if v49.Toggle and v49.Toggled == false and v49.Unloaded ~= true then
            v49:Toggle(true)
        end
    end

    v2190.Continue = v2190.Destroy;

    if v49.Toggle and v49.Toggled and v49.Unloaded ~= true then
        v49:Toggle(false)
    end

    v2190:SetCurrentStep(v2190.CurrentStep)

    v49.ActiveLoading = v2190
    return v2190
end

local function v2266()
    if v49.Unloaded then
        return
    end

    local v2267, v2268 = v147(), v147(true)
    for v2269, v2270 in v21 do
        if v2270.Type == "Dropdown" and v2270.SpecialType == "Player" then
            v2270:SetValues(v2270.ExcludeLocalPlayer and v2268 or v2267)
        end
    end
end

local function v2271()
    if v49.Unloaded then
        return
    end

    local v2272 = v153()
    for v2273, v2274 in v21 do
        if v2274.Type == "Dropdown" and v2274.SpecialType == "Team" then
            v2274:SetValues(v2272)
        end
    end
end

v49:GiveSignal(v5.PlayerAdded:Connect(v2266))
v49:GiveSignal(v5.PlayerRemoving:Connect(v2266))

v49:GiveSignal(v10.ChildAdded:Connect(v2271))
v49:GiveSignal(v10.ChildRemoved:Connect(v2271))

function v49:Unload()
    v49.Unloaded = true

    --// Disconnect connections
    for v2275 = #v49.Signals, 1, -1 do
        local v2276 = table.remove(v49.Signals, v2275)

        if v2276 and v2276.Connected then
            v2276:Disconnect()
        end
    end

    --// Run Unload Callbacks
    for v2277 = 1, #v49.UnloadSignals do
        local v2278 = table.remove(v49.UnloadSignals, 1)

        if v2278 then
            v49:SafeCallback(v2278)
        end
    end

    --// Destroy elements
    for v2279 = #v49.Tabs, 1, -1 do
        local v2280 = table.remove(v49.Tabs, v2279)

        if v2280 and v2280.Destroy then
            v49:SafeCallback(v2280.Destroy, v2280)
        end
    end

    for v2281 = #v22, 1, -1 do
        local v2282 = table.remove(v22, v2281)

        if v2282 and v2282.Destroy then
            v49:SafeCallback(v2282.Destroy, v2282)
        end
    end

    if v49.ActiveLoading then
        v49.ActiveLoading:Destroy()
    end

    if v49.KeybindMenu then
        v49.KeybindMenu:Destroy()
    end

    if v398 then
        v398:Destroy()
    end

    --// Clear tables
    table.clear(v49.Registry)

    table.clear(v21)
    table.clear(v20)
    table.clear(v19)
    table.clear(v18)
    table.clear(v22)

    table.clear(v49.Tabs)
    table.clear(v49.TabButtons)

    table.clear(v49.Scales)
    table.clear(v49.ScalesOffset)

    table.clear(v49.Corners)
    table.clear(v49.SpecificCorners)
    table.clear(v49.ContextMenus)

    table.clear(v49.Notifications)
    table.clear(v49.Dialogues)
    table.clear(v49.DraggableElements)
    table.clear(v49.KeybindToggles)
    table.clear(v49.DependencyBoxes)

    table.clear(v596)

    v49.Toggle = function(...) end
    v49.ScreenGui = nil
    v49.Floats = nil
    v49.Overlay = nil
    v49.WindowContainer = nil
    v49.KeybindFrame = nil
    v49.KeybindContainer = nil
    v49.KeybindMenu = nil

    if v12().ObsidianThemeManager == v49.ThemeManager then
        v12().ObsidianThemeManager = nil
    end

    v12().Library = nil
end


--// Embedded add-ons: ThemeManager + SaveManager
-- These modules originate from the supplied Resonance v2.9 bundle. Their public
-- APIs remain available through Library.ThemeManager and Library.SaveManager.
local function v2283()
    local v2284 = (v1 or clonereference or function(v2285: any)
        return v2285
    end)
    local v2286 = (clonefunction or copyfunction or function(v2287) 
        return v2287 
    end)

    local v2288: HttpService = v2284(game:GetService("HttpService"))

    local v2289, v2290, v2291 = isfolder, isfile, listfiles
    local v2292, v2293, v2294 = v2286(v2289), v2286(v2290), v2286(v2291)
    local v2295, v2296 = pcall(function() return v2292("test" .. tostring(math.random(1000000, 9999999))) end)

    if v2295 == false or typeof(v2296) ~= "boolean" then
        v2289 = function(v2297)
            local v2298, v2299 = pcall(v2292, v2297)
            return (if v2298 then v2299 else false)
        end

        v2290 = function(v2300)
            local v2301, v2302 = pcall(v2293, v2300)
            return (if v2301 then v2302 else false)
        end

        v2291 = function(v2303)
            local v2304, v2305 = pcall(v2294, v2303)
            return (if v2304 then v2305 else {})
        end
    end

    local v2306 = 4.5 
    local v2307 = 0.03928 
    local v2308 = 12.92 
    local v2309 = 0.055 
    local v2310 = 1.055 
    local v2311 = 2.4 
    local v2312,
          v2313,
          v2314 = 0.2126, 0.7152, 0.0722 
    local v2315 = 0.05 

    local v2316 = { "FontColor", "MainColor", "AccentColor", "BackgroundColor", "OutlineColor" }

    local v2317 = {
        Library = nil,

        Folder = "ObsidianLibSettings",

        AppliedToTab = false,
        DefaultThemeName = nil,

        ContrastLabel = nil,
        ContrastWasPoor = false,

        BuiltInThemes = {
            ["Default"] = {
                1,
                { FontColor = "ffffff", MainColor = "191919", AccentColor = "7d55ff", BackgroundColor = "0f0f0f", OutlineColor = "282828", BackgroundImage = "" },
            },
            ["BBot"] = {
                2,
                { FontColor = "ffffff", MainColor = "1e1e1e", AccentColor = "7e48a3", BackgroundColor = "232323", OutlineColor = "141414", BackgroundImage = "" },
            },
            ["Fatality"] = {
                3,
                { FontColor = "ffffff", MainColor = "1e1842", AccentColor = "c50754", BackgroundColor = "191335", OutlineColor = "3c355d", BackgroundImage = "" },
            },
            ["Jester"] = {
                4,
                { FontColor = "ffffff", MainColor = "242424", AccentColor = "db4467", BackgroundColor = "1c1c1c", OutlineColor = "373737", BackgroundImage = "" },
            },
            ["Mint"] = {
                5,
                { FontColor = "ffffff", MainColor = "242424", AccentColor = "3db488", BackgroundColor = "1c1c1c", OutlineColor = "373737", BackgroundImage = "" },
            },
            ["Tokyo Night"] = {
                6,
                { FontColor = "ffffff", MainColor = "191925", AccentColor = "6759b3", BackgroundColor = "16161f", OutlineColor = "323232", BackgroundImage = "" },
            },
            ["Ubuntu"] = {
                7,
                { FontColor = "ffffff", MainColor = "3e3e3e", AccentColor = "e2581e", BackgroundColor = "323232", OutlineColor = "191919", BackgroundImage = "" },
            },
            ["Quartz"] = {
                8,
                { FontColor = "ffffff", MainColor = "232330", AccentColor = "426e87", BackgroundColor = "1d1b26", OutlineColor = "27232f", BackgroundImage = "" },
            },
            ["Nord"] = {
                9,
                { FontColor = "eceff4", MainColor = "3b4252", AccentColor = "88c0d0", BackgroundColor = "2e3440", OutlineColor = "4c566a", BackgroundImage = "" },
            },
            ["Dracula"] = {
                10,
                { FontColor = "f8f8f2", MainColor = "44475a", AccentColor = "ff79c6", BackgroundColor = "282a36", OutlineColor = "6272a4", BackgroundImage = "" },
            },
            ["Monokai"] = {
                11,
                { FontColor = "f8f8f2", MainColor = "272822", AccentColor = "f92672", BackgroundColor = "1e1f1c", OutlineColor = "49483e", BackgroundImage = "" },
            },
            ["Gruvbox"] = {
                12,
                { FontColor = "ebdbb2", MainColor = "3c3836", AccentColor = "fb4934", BackgroundColor = "282828", OutlineColor = "504945", BackgroundImage = "" },
            },
            ["Solarized"] = {
                13,
                { FontColor = "839496", MainColor = "073642", AccentColor = "cb4b16", BackgroundColor = "002b36", OutlineColor = "586e75", BackgroundImage = "" },
            },
            ["Catppuccin"] = {
                14,
                { FontColor = "d9e0ee", MainColor = "302d41", AccentColor = "f5c2e7", BackgroundColor = "1e1e2e", OutlineColor = "575268", BackgroundImage = "" },
            },
            ["One Dark"] = {
                15,
                { FontColor = "abb2bf", MainColor = "282c34", AccentColor = "c678dd", BackgroundColor = "21252b", OutlineColor = "5c6370", BackgroundImage = "" },
            },
            ["Cyberpunk"] = {
                16,
                { FontColor = "f9f9f9", MainColor = "262335", AccentColor = "00ff9f", BackgroundColor = "1a1a2e", OutlineColor = "413c5e", BackgroundImage = "" },
            },
            ["Oceanic Next"] = {
                17,
                { FontColor = "d8dee9", MainColor = "1b2b34", AccentColor = "6699cc", BackgroundColor = "16232a", OutlineColor = "343d46", BackgroundImage = "" },
            },
            ["Material"] = {
                18,
                { FontColor = "eeffff", MainColor = "212121", AccentColor = "82aaff", BackgroundColor = "151515", OutlineColor = "424242", BackgroundImage = "" },
            }
        }
    }

    function v2317:SetLibrary(v2318)
        v2317.Library = v2318
    end

    local function v2319(v2320: string)
        return v2320:match("^%s*(.-)%s*$")
    end

    local function v2321(v2322: string): boolean
        return if typeof(v2322) == "string" then v2319(v2322) == "" else true
    end

    local function v2323(v2324: string): boolean
        return typeof(v2324) == "string" and (
            v2319(v2324) ~= "" and 
            not v2324:match("^%s*$") and 
            not v2324:find('[<>:"|%?%*%z]')
        )
    end

    local function v2325(v2326: number): number
        if v2326 <= v2307 then
            return v2326 / v2308
        end

        return ((v2326 + v2309) / v2310) ^ v2311
    end

    local function v2327(v2328: Color3): number
        local v2329 = v2325(v2328.R)
        local v2330 = v2325(v2328.G)
        local v2331 = v2325(v2328.B)

        return v2312 * v2329 + v2313 * v2330 + v2314 * v2331
    end

    local function v2332(v2333: Color3, v2334: Color3): number
        local v2335 = v2327(v2333)
        local v2336 = v2327(v2334)

        local v2337 = math.max(v2335, v2336)
        local v2338 = math.min(v2335, v2336)

        return (v2337 + v2315) / (v2338 + v2315)
    end

    local function v2339(v2340: any): boolean
        if typeof(v2340) ~= "table" then
            return false
        end

        for v2341, v2342 in v2316 do
            if typeof(v2340[v2342]) ~= "string" then
                return false
            end
        end

        return true
    end

    local function v2343(v2344: string): {string}
    	local v2345 = {}
    	local v2346 = ""

    	for v2347 in string.gmatch(v2344, "[^/]+") do
    		v2346 = if v2346 == "" then v2347 else (v2346 .. "/" .. v2347)
    		table.insert(v2345, v2346)
    	end

    	return v2345
    end

    local function v2348(): false | string
        if v2321(v2317.Folder) then
            return false
        end

        return string.format("%s/themes", v2317.Folder)
    end

    local v2349 = v2348

    local function v2350(v2351: string): false | string
        local v2352 = v2349()
        return if v2352 == false then false else string.format("%s/%s.json", v2352, v2351)
    end

    local function v2353(v2354: string, v2355: boolean): boolean
        if v2317.BuiltInThemes[v2354] then
            return true
        end

        local v2356 = v2350(v2354)
        return if v2356 == false then false else v2290(v2356)
    end

    local function v2357(): false | string
        local v2358 = v2349()
        return if v2358 == false then false else string.format("%s/default.txt", v2358)
    end

    function v2317:GetPaths(): {string}
        local v2359 = v2348()
        return if v2359 == false then {} else v2343(v2359)
    end

    function v2317:BuildFolderTree(v2360: boolean?)
        local v2361 = v2317:GetPaths()
        if #v2361 == 0 then
            return false
        end

        if v2360 == true then
            if v2289(v2361[1]) then
                return true
            end
        end

        for v2362, v2363 in v2361 do
            if v2289(v2363) then continue end
            
            makefolder(v2363)
        end

        return true
    end

    function v2317:CheckFolderTree()
        return v2317:BuildFolderTree(true)
    end

    function v2317:SetFolder(v2364: string)
        assert(v2323(v2364), "Invalid path provided")

        v2317.Folder = v2364
        v2317:BuildFolderTree()
    end

    function v2317:ReloadCustomThemes()
        local v2365 = v2349()
        if v2365 == false then
            return {}
        end

        pcall(makefolder, v2365)
        local v2366, v2367 = pcall(v2291, v2365)
        if not (v2366 and typeof(v2367) == "table") then
            v2317.Library:Notify(string.format("Failed to load theme list: %s", tostring(v2367)))
            return {}
        end

        local v2368 = {}
        for v2369, v2370 in v2367 do
            local v2371 = v2370:match("(.+)%..+$")
            if not v2371 then continue end

            local v2372 = v2371:gsub("\\", "/"):find("/[^/]*$")
            local v2373 = v2372 and v2371:sub(v2372 + 1) or v2371
            if not v2373 or v2373 == "default" then continue end

            table.insert(v2368, v2373)
        end

        return v2368
    end

    function v2317:GetCustomTheme(v2374: string): any
        if v2321(v2374) then
            return nil
        end

        local v2375 = v2350(v2374)
        if v2375 == false or not v2290(v2375) then
            return nil
        end

        local v2376, v2377 = pcall(readfile, v2375)
        if not v2376 then
            return nil
        end

        local v2378, v2379 = pcall(v2288.JSONDecode, v2288, v2377)
        if not v2378 or typeof(v2379) ~= "table" then
            return nil
        end

        return v2379
    end

    local function v2380(): {[string]: any}
        local v2381 = v2317.Library
        local v2382 = {
            FontFace = v2381.Options.FontFace.Value,
            BackgroundImage = v2381.Options.BackgroundImage.Value
        }

        for v2383, v2384 in v2316 do
            v2382[v2384] = v2381.Options[v2384].Value:ToHex()
        end

        return v2382
    end

    function v2317:SaveCustomTheme(v2385: string): any
        if v2321(v2385) then
            return false, "Invalid theme name provided"
        end

        if string.lower(v2385) == "default" then
            return false, "Invalid theme name provided"
        end

        local v2386 = v2350(v2385)
        if v2386 == false then
            return false, "Invalid theme name provided"
        end

        v2317:CheckFolderTree()

        local v2387, v2388, v2389 = v2317:SaveJSON()
        if not v2388 then
            return false, v2389
        end

        local v2390, v2391 = pcall(writefile, v2386, v2387)
        if not v2390 then
            return false, "Failed to write theme file: " .. tostring(v2391)
        end

        return true
    end

    function v2317:Delete(v2392: string): (boolean | string?)
        if v2321(v2392) then
            return false, "No theme is selected"
        end

        local v2393 = v2350(v2392)
        if v2393 == false or not v2290(v2393) then
            return false, "Theme file does not exist"
        end

        local v2394, v2395 = pcall(delfile, v2393)
        if not v2394 then
            return false, "Failed to delete theme file: " .. tostring(v2395)
        end

        if v2392 == v2317.DefaultThemeName then
            v2317:DeleteDefaultTheme()
        end

        return true
    end

    function v2317:GetDefaultTheme(): (string, boolean, string?)
        v2317:CheckFolderTree()

        local v2396 = v2357()
        if v2396 == false then
            return "none", false, "Invalid path provided"
        end

        if not v2290(v2396) then
            return "none", false, "Default theme is not set"
        end

        local v2397, v2398 = pcall(readfile, v2396)
        if not (v2397 and typeof(v2398) == "string") then
            return "none", false, v2398
        end

        local v2399 = v2353(v2398, true)
        if not v2399 then
            return "none", false, "Theme file not found"
        end

        v2317.DefaultThemeName = v2398
        return v2398, true
    end

    function v2317:SetDefaultTheme(v2400: any)
        assert(v2317.Library, "Library is not set, call ThemeManager:SetLibrary(Library) first.")
        assert(not v2317.AppliedToTab, "Cannot set default theme after applying ThemeManager to a tab!")

        local v2401 = v2317.Library
        local v2402 = v2317.BuiltInThemes["Default"][2]

        local v2403 = {}
        local v2404 = {}

        for v2405, v2406 in v2316 do
            local v2407 = v2400[v2406]
            local v2408 = typeof(v2407)
            
            if v2408 == "Color3" then
                v2403[v2406] = v2407
                v2404[v2406] = string.format("#%s", v2407:ToHex())

            elseif v2408 == "string" then
                v2403[v2406] = Color3.fromHex(v2407)
                v2404[v2406] = if v2407:sub(1, 1) == "#" then v2407 else string.format("#%s", v2407)
            
            else
                local v2409 = v2402[v2406]
                v2403[v2406] = Color3.fromHex(v2409)
                v2404[v2406] = v2409
            end
        end

        local v2410 = v2400["FontFace"]
        local v2411 = typeof(v2410)
        
        if v2411 == "EnumItem" then
            v2403.Font = Font.fromEnum(v2410)
            v2404.FontFace = v2410.Name

        elseif v2411 == "string" then
            v2403.Font = Font.fromEnum(Enum.Font[v2410] :: Enum.Font)
            v2404.FontFace = v2410
        
        else
            v2403.Font = Font.fromEnum(Enum.Font.Code)
            v2404.FontFace = "Code"
        end

        for v2412, v2413 in { "RedColor", "DestructiveColor", "DarkColor", "WhiteColor" } do
            v2403[v2413] = v2401.Scheme[v2413]
        end

        v2401.Scheme = v2403
        v2317.BuiltInThemes["Default"] = { 1, v2404 }

        v2401:UpdateColorsUsingRegistry()
    end

    function v2317:SaveDefault(v2414: string): (boolean, string?)
        if v2321(v2414) then
            return false, "No theme is selected"
        end

        v2317:CheckFolderTree()

        local v2415 = v2357()
        if v2415 == false then
            return false, "Invalid path provided"
        end

        if not v2353(v2414, true) then
            return false, "Theme does not exist"
        end

        local v2416, v2417 = pcall(writefile, v2415, v2414)
        if not v2416 then
            return false, v2417
        end

        v2317.DefaultThemeName = v2414
        return true
    end

    function v2317:LoadDefault()
        local v2418, v2419, v2420 = v2317:GetDefaultTheme()
        if not v2419 or v2420 then
            if v2420 ~= "Default theme is not set" then
                v2317.Library:Notify(string.format("Failed to apply default theme: %s", v2420))
            end

            return
        end

        if not v2317:GetCustomTheme(v2418) then
            v2317.Library.Options.ThemeManager_ThemeList:SetValue(v2418)
            return
        end

        local v2421, v2422 = v2317:ApplyTheme(v2418)
        if not v2421 then
            v2317.Library:Notify(string.format("Failed to apply default theme: %s", v2422))
            return
        end

        v2317.Library:Notify(string.format("Successfully applied default theme %q", v2418))
    end

    function v2317:DeleteDefaultTheme(): (boolean, string?)
        v2317:CheckFolderTree()

        local v2423 = v2357()
        if v2423 == false then
            return false, "Invalid path provided"
        end

        if not v2290(v2423) then
            return false, "Default theme is not set"
        end

        local v2424, v2425 = pcall(delfile, v2423)
        if not v2424 then
            return false, v2425
        end

        v2317.DefaultThemeName = nil
        return true
    end

    function v2317:GetContrastReport(): { Ratio: number, PairName: string, Passes: boolean }
        local v2426 = v2317.Library
        local v2427 = v2426.Options.FontColor
        local v2428 = v2426.Options.BackgroundColor
        local v2429 = v2426.Options.MainColor

        if not (v2427 and v2428 and v2429) then
            return { Ratio = math.huge, PairName = "", Passes = true }
        end

        local v2430 = v2427.Value
        local v2431 = {
            { Name = "font color vs. background color", Color = v2428.Value },
            { Name = "font color vs. main color", Color = v2429.Value },
        }

        local v2432, v2433 = math.huge, ""
        for v2434, v2435 in v2431 do
            local v2436 = v2332(v2430, v2435.Color)
            if v2436 < v2432 then
                v2432 = v2436
                v2433 = v2435.Name
            end
        end

        return {
            Ratio = v2432,
            PairName = v2433,
            Passes = v2432 >= v2306,
        }
    end

    function v2317:UpdateContrastWarning()
        local v2437 = v2317.ContrastLabel
        if not v2437 or v2437.Destroyed then
            return
        end

        local v2438 = v2317.Library
        local v2439 = v2317:GetContrastReport()
        local v2440 = v2437.TextLabel

        if not v2438.Registry[v2440] then
            v2438:AddToRegistry(v2440, {})
        end

        if v2439.Passes then
            v2437:SetText(string.format("Contrast check: good (%.1f:1)", v2439.Ratio))

            v2440.TextColor3 = v2438.Scheme.FontColor
            v2438.Registry[v2440].TextColor3 = "FontColor"
        else
            v2437:SetText(string.format(
                "Low contrast (%.1f:1) between %s. Aim for at least %.1f:1 so text stays readable.",
                v2439.Ratio, v2439.PairName, v2306
            ))

            v2440.TextColor3 = v2438.Scheme.RedColor
            v2438.Registry[v2440].TextColor3 = "RedColor"

            if not v2317.ContrastWasPoor then
                v2438:Notify({
                    Title = "Low contrast theme",
                    Description = string.format(
                        "Your %s has a contrast ratio of %.1f:1, below the recommended %.1f:1. Text may be hard to read.",
                        v2439.PairName, v2439.Ratio, v2306
                    ),
                    Time = 10,
                })
            end
        end

        v2317.ContrastWasPoor = not v2439.Passes
    end

    function v2317:ThemeUpdate()
        local v2441 = v2317.Library

        for v2442, v2443 in v2316 do
            local v2444 = v2441.Options[v2443]
            if not v2444 then continue end

            v2441.Scheme[v2443] = v2444.Value
        end

        v2441:UpdateColorsUsingRegistry()
        v2317:UpdateContrastWarning()
    end

    function v2317:ApplyThemeData(v2445: any): (boolean, string?)
        if typeof(v2445) ~= "table" then
            return false, "Invalid theme data"
        end

        local v2446 = v2317.Library

        for v2447, v2448 in v2445 do
            if v2447 == "VideoLink" then
                continue
            end

            local v2449 = v2446.Options[v2447]
            local v2450 = v2448

            if v2447 == "FontFace" then
                if typeof(v2448) ~= "string" or not Enum.Font[v2448] then continue end
                v2317.Library:SetFont(Enum.Font[v2448])

            elseif v2447 == "BackgroundImage" then
                if typeof(v2448) ~= "string" then continue end
                v2317.Library:SetBackgroundImage(v2448)

            elseif table.find(v2316, v2447) then
                local v2451, v2452 = pcall(Color3.fromHex, v2448)
                if not v2451 then continue end

                v2450 = v2452
                v2446.Scheme[v2447] = v2450

            else
                continue 
            end

            if v2449 then
                v2449:SetValue(v2450)
            end
        end

        v2317:ThemeUpdate()
        return true
    end

    function v2317:ApplyTheme(v2453: string)
        if v2321(v2453) then
            return false, "No theme is selected"
        end

        local v2454 = v2317:GetCustomTheme(v2453)
        local v2455 = v2454 or v2317.BuiltInThemes[v2453]
        
        if not v2455 then
            return false, "Theme not found"
        end
        
        local v2456 = v2454 or v2455[2]
        return v2317:ApplyThemeData(v2456)
    end

    function v2317:SaveJSON(): (string, boolean, string?)
        local v2457 = v2380()

        local v2458, v2459 = pcall(v2288.JSONEncode, v2288, v2457)
        if not v2458 then
            return "", false, "Failed to encode data"
        end

        return v2459, true
    end

    function v2317:LoadJSON(v2460: string): (boolean, string?)
        if v2321(v2460) then
            return false, "No JSON provided"
        end

        local v2461, v2462 = pcall(v2288.JSONDecode, v2288, v2460)
        if not v2461 or not v2339(v2462) then
            return false, "Failed to decode theme data"
        end

        return v2317:ApplyThemeData(v2462)
    end

    local function v2463(
        v2464: () -> boolean,

        v2465: string, 
        v2466: string, 
        v2467: string,

        v2468: string,
        v2469: () -> nil
    )
        if v2464() == false then
            return v2469()
        end

        return v2317.Library.Window:AddDialog(v2465, {
            Title = v2466,
            Description = v2467,
            AutoDismiss = false,

            FooterButtons = {
                Cancel = {
                    Title = "Cancel",
                    Variant = "Ghost",
                    Order = 1,
                    Callback = function(v2470)
                        v2470:Dismiss()
                    end
                },

                DestructiveAction = {
                    Title = v2468,
                    Variant = "Destructive",
                    Order = 2,
                    Callback = function(v2471)
                        v2471:Dismiss()
                        v2469()
                    end
                }
            }
        })
    end

    function v2317:CreateThemeManager(v2472: any)
        assert(v2317.Library, "Library is not set, call ThemeManager:SetLibrary(Library) first.")

        local v2473 = {}
        for v2474, v2475 in v2317.BuiltInThemes do
            table.insert(v2473, v2474)
        end

        local v2476, v2477, v2478, v2479, v2480, v2481, v2482
        local function v2483()
            v2476:SetValues(v2317:ReloadCustomThemes())
            v2476:SetValue(nil)

            v2478:SetValues(v2473)
        end

        local function v2484()
            local v2485, v2486, v2487 = v2317:GetDefaultTheme()

            v2481:SetText(string.format("Current default theme: %s", v2485))
            if v2476 then v2483() end
        end

        table.sort(v2473, function(v2488, v2489)
            return v2317.BuiltInThemes[v2488][1] < v2317.BuiltInThemes[v2489][1]
        end)

        local function v2490(v2491, v2492)
            v2472:AddLabel(v2491):AddColorPicker(v2492, {
                Default = v2317.Library.Scheme[v2492]
            })

            return v2317.Library.Options[v2492]
        end

        local v2493 = v2490("Background color", "BackgroundColor")
        local v2494 = v2490("Main color", "MainColor")
        local v2495 = v2490("Accent color", "AccentColor")
        local v2496 = v2490("Outline color", "OutlineColor")
        local v2497 = v2490("Font color", "FontColor")

        v2317.ContrastLabel = v2472:AddLabel({
            Text = "Contrast check: n/a",
            DoesWrap = true,
        })

        v2472:AddDropdown("FontFace", {
            Text = "Font Face",
            Default = "Code",
            
            Values = { "BuilderSans", "Code", "Fantasy", "Gotham", "Jura", "Roboto", "RobotoMono", "SourceSans" },
            AllowNull = false,
            Multi = false
        })
        
        v2472:AddInput("BackgroundImage", { 
            Text = "Background Image",

            Default = "",
            Finished = true,
            ClearTextOnFocus = false,
            ClearTextOnBlur = false
        })

        v2472:AddDivider()

        v2472:AddDropdown("ThemeManager_ThemeList", { 
            Text = "Theme list", 

            Values = v2473,
            AllowNull = true,
            Multi = false,

            FormatDisplayValue = function(v2498: any)
                if v2498 ~= "Default" and v2498 == v2317.DefaultThemeName then
                    return string.format("%s (default)", v2498)
                end

                return v2498
            end,
            FormatListValue = function(v2499: any)
                if v2499 ~= "Default" and v2499 == v2317.DefaultThemeName then
                    return string.format("%s (default)", v2499)
                end

                return v2499
            end
        })

        v2472:AddButton("Set as default", function()
            local v2500 = v2478.Value
            v2317:SaveDefault(v2500)

            v2317.Library:Notify(string.format("Successfully set default theme to %q", v2500))
            v2484()
        end)

        v2472:AddDivider()

        v2477 = v2472:AddInput("ThemeManager_CustomThemeName", { 
            Text = "Custom theme name" 
        })

        local function v2501(v2502: string, v2503: string, v2504: (() -> nil)?)
            local function v2505()
                local v2506, v2507 = v2317:SaveCustomTheme(v2502)
                if not v2506 then
                    v2317.Library:Notify(string.format("Failed to save theme %q: %s", v2502, v2507))
                    return
                end

                v2317.Library:Notify(string.format(v2503, v2502))
                if v2504 then v2504() end
            end

            local v2508 = v2317:GetContrastReport()
            if v2508.Passes then
                v2505()
                return
            end

            v2463(
                function(): boolean
                    return true
                end,

                "ThemeManager_LowContrastSave",
                "Low contrast theme",
                string.format(
                    "This theme has a contrast ratio of %.1f:1 between %s, below the recommended %.1f:1. Text may be hard to read. Save anyway?",
                    v2508.Ratio, v2508.PairName, v2306
                ),

                "Save Anyway",
                v2505
            )
        end

        v2472:AddButton("Create theme", function()
            local v2509 = v2477.Value
            if v2321(v2509) then
                v2317.Library:Notify("Theme name cannot be empty.")
                return
            end

            if string.lower(v2509) == "default" then
                v2317.Library:Notify("Invalid theme name provided.")
                return
            end

            v2463(
                function(): boolean
                    return v2317:GetCustomTheme(v2509) ~= nil
                end,

                "ThemeManager_CreateTheme",
                "Theme already exists",
                string.format("A custom theme named %q already exists. Overwriting it will replace it with your current colors.", v2509),

                "Overwrite",
                function()
                    v2501(v2509, "Successfully created theme %q", v2483)
                end
            )
        end)

        v2472:AddDivider()

        v2476 = v2472:AddDropdown("ThemeManager_CustomThemeList", { 
            Text = "Custom themes",

            Values = v2317:ReloadCustomThemes(), 
            AllowNull = true,
            Multi = false,

            FormatDisplayValue = function(v2510: any)
                if v2510 == v2317.DefaultThemeName then
                    return string.format("%s (default)", v2510)
                end

                return v2510
            end,
            FormatListValue = function(v2511: any)
                if v2511 == v2317.DefaultThemeName then
                    return string.format("%s (default)", v2511)
                end

                return v2511
            end
        })

        v2472:AddButton("Load theme", function()
            local v2512 = v2476.Value
            if v2321(v2512) then
                v2317.Library:Notify("Please select a theme first.")
                return
            end

            v2317:ApplyTheme(v2512)
            v2317.Library:Notify(string.format("Successfully loaded theme %q", v2512))
        end)

        v2472:AddButton("Overwrite theme", function()
            local v2513 = v2476.Value
            if v2321(v2513) then
                v2317.Library:Notify("Please select a theme first.")
                return
            end

            v2463(
                function(): boolean
                    return true
                end,

                "ThemeManager_OverwriteTheme",
                "Overwrite theme",
                string.format("Are you sure you want to overwrite %q with your current colors? This cannot be undone.", v2513),

                "Overwrite",
                function()
                    v2501(v2513, "Successfully overwrote theme %q")
                end
            )
        end)

        v2472:AddButton("Delete theme", function()
            local v2514 = v2476.Value
            if v2321(v2514) then
                v2317.Library:Notify("Please select a theme first.")
                return
            end

            v2463(
                function(): boolean
                    return true
                end,

                "ThemeManager_DeleteTheme",
                "Delete theme",
                string.format("Are you sure you want to delete %q? This cannot be undone.", v2514),
                
                "Delete",
                function()
                    local v2515, v2516 = v2317:Delete(v2514)
                    if not v2515 then
                        v2317.Library:Notify(string.format("Failed to delete theme: %s", v2516))
                        return
                    end

                    v2317.Library:Notify(string.format("Successfully deleted theme %q", v2514))
                    v2484()
                end
            )
        end)

        v2472:AddButton("Refresh list", v2483)

        v2472:AddButton("Set as default", function()
            local v2517 = v2476.Value
            if v2321(v2517) then
                v2317.Library:Notify("Please select a theme first.")
                return
            end

            v2317:SaveDefault(v2517)
            v2317.Library:Notify(string.format("Successfully set default theme to %q", v2517))
            v2484()
        end)

        v2472:AddButton("Reset default", function()
            v2463(
                function(): boolean
                    return true
                end,

                "ThemeManager_ResetDefault",
                "Reset default theme",
                "Are you sure you want to clear the default theme? The library will revert to its built-in default on next load.",
                
                "Reset",
                function()
                    local v2518, v2519 = v2317:DeleteDefaultTheme()
                    if not v2518 then
                        v2317.Library:Notify(string.format("Failed to reset default theme: %s", v2519))
                        return
                    end

                    v2317.Library:Notify("Successfully reset default theme.")
                    v2484()
                end
            )
        end)

        v2481 = v2472:AddLabel("Current default theme: ...", true);

        v2472:AddDivider()

        v2472:AddInput("ThemeManager_ThemeJSON", {
            Text = "Theme JSON"
        })

        v2472:AddButton("Import theme", function()
            local v2520 = v2482.Value
            if v2321(v2520) then
                v2317.Library:Notify("Theme JSON cannot be empty")
                return
            end

            v2463(
                function(): boolean
                    return true
                end,

                "ThemeManager_ImportTheme",
                "Import theme",
                "Are you sure you want to import this theme? Your current colors will be overwritten.",

                "Import",
                function()
                    local v2521, v2522 = v2317:LoadJSON(v2520)
                    if not v2521 then
                        v2317.Library:Notify(string.format("Failed to import theme: %s", v2522))
                        return
                    end

                    v2317.Library:Notify("Successfully imported theme")
                end
            )
        end)

        v2472:AddButton("Export current theme", function()
            local v2523, v2524, v2525 = v2317:SaveJSON()
            if not v2524 then
                v2317.Library:Notify(v2525)
                return
            end

            v2482:SetValue(v2523)
            if v13 then
                v13(v2523)
                v2317.Library:Notify("Copied theme to your clipboard")
            end
        end)

        v2476, v2477, v2478, v2479, v2480, v2482 =
            v2317.Library.Options.ThemeManager_CustomThemeList,
            v2317.Library.Options.ThemeManager_CustomThemeName,
            v2317.Library.Options.ThemeManager_ThemeList,
            v2317.Library.Options.FontFace,
            v2317.Library.Options.BackgroundImage,
            v2317.Library.Options.ThemeManager_ThemeJSON;

        v2478:OnChanged(function()
            v2317:ApplyTheme(v2478.Value)
        end)

        local function v2526()
            v2317:ThemeUpdate()
        end

        v2493:OnChanged(v2526)
        v2494:OnChanged(v2526)
        v2495:OnChanged(v2526)
        v2496:OnChanged(v2526)
        v2497:OnChanged(v2526)
        v2479:OnChanged(function(v2527) v2317.Library:SetFont(Enum.Font[v2527]) end)
        v2480:OnChanged(function(v2528) v2317.Library:SetBackgroundImage(v2528) end)

        v2317:LoadDefault()
        v2317:UpdateContrastWarning()
        v2317.AppliedToTab = true
        v2484()

        return v2472
    end

    function v2317:CreateGroupBox(v2529: any, v2530: string)
        return v2529:AddGroupbox({
            Side = "Left",
            Name = "Themes",
            IconName = v2530 or "paintbrush",
        })
    end

    function v2317:ApplyToTab(v2531: any, v2532: string)
        local v2533 = v2317:CreateGroupBox(v2531, v2532)
        return v2317:CreateThemeManager(v2533)
    end

    function v2317:ApplyToGroupbox(v2534: any)
        return v2317:CreateThemeManager(v2534)
    end

    v12().ObsidianThemeManager = v2317
    return v2317
end

local function v2535()
    local v2536 = (v1 or clonereference or function(v2537: any)
        return v2537
    end)
    local v2538 = (clonefunction or copyfunction or function(v2539) 
        return v2539 
    end)

    local v2540: HttpService = v2536(game:GetService("HttpService"))

    local v2541, v2542, v2543 = isfolder, isfile, listfiles
    local v2544, v2545, v2546 = v2538(v2541), v2538(v2542), v2538(v2543)
    local v2547, v2548 = pcall(function() return v2544("test" .. tostring(math.random(1000000, 9999999))) end)

    if v2547 == false or typeof(v2548) ~= "boolean" then
        v2541 = function(v2549)
            local v2550, v2551 = pcall(v2544, v2549)
            return (if v2550 then v2551 else false)
        end

        v2542 = function(v2552)
            local v2553, v2554 = pcall(v2545, v2552)
            return (if v2553 then v2554 else false)
        end

        v2543 = function(v2555)
            local v2556, v2557 = pcall(v2546, v2555)
            return (if v2556 then v2557 else {})
        end
    end

    local v2558 = {
        Library = nil,

        Folder = "ObsidianLibSettings",
        SubFolder = "",

        Ignore = {},
        LoadingOrder = {},
        UseLoadingOrder = false,

        AutoloadConfig = nil
    }

    function v2558:SetLibrary(v2559)
        v2558.Library = v2559
    end

    local v2560 = {
        UDim2 = {
            Encode = function(v2561: UDim2)
                return {
                    X = { Scale = v2561.X.Scale, Offset = v2561.X.Offset },
                    Y = { Scale = v2561.Y.Scale, Offset = v2561.Y.Offset }
                }
            end,

            Decode = function(v2562: any)
                local v2563 = typeof(v2562)
                if v2563 == "table" then
                    return UDim2.new(v2562.X.Scale, v2562.X.Offset, v2562.Y.Scale, v2562.Y.Offset)
                elseif v2563 == "UDim2" then
                    return v2562
                end

                return nil
            end
        }
    }

    local v2564 = {}; do
        local function v2565(
            v2566: string, 
            v2567: string, 
            
            v2568: (string, any, ...any) -> any, 
            v2569: (any?, any) -> any,
            v2570: boolean?
        )
            v2564[v2566] = { 
                Save = function(v2571: string, v2572: any, ...)
                    local v2573 = v2568(v2571, v2572, ...)
                    v2573.type = v2566
                    v2573.idx = v2571

                    return v2573
                end, 

                Load = function(v2574: string?, v2575: any)
                    if v2570 == true then
                        return v2569(nil, v2575)
                    end

                    local v2576 = v2558.Library and v2558.Library[v2567]
                    local v2577 = v2576 and v2576[v2574]
                    return v2569(v2577, v2575)
                end
            }
        end

        v2565(
            "Toggle", "Toggles",
            function(v2578: string, v2579: any)
                return { value = v2579.Value }
            end,
            function(v2580: any?, v2581: any)
                if not v2580 then return end
                if v2580.Value == v2581.value then return end
                
                v2580:SetValue(v2581.value)
            end
        )

        v2565(
            "Slider", "Options",
            function(v2582: string, v2583: any)
                return { value = tostring(v2583.Value) }
            end,
            function(v2584: any?, v2585: any)
                if not v2584 then return end
                if v2584.Value == v2585.value then
                    v2584:RunChanged()
                    return
                end

                v2584:SetValue(v2585.value)
            end
        )

        v2565(
            "Dropdown", "Options",
            function(v2586: string, v2587: any)
                return { value = v2587.Value, multi = v2587.Multi }
            end,
            function(v2588: any?, v2589: any)
                if not v2588 then return end
                if v2588.Value == v2589.value then
                    v2588:RunChanged()
                    return
                end
                
                v2588:SetValue(v2589.value)
            end
        )

        v2565(
            "ColorPicker", "Options",
            function(v2590: string, v2591: any)
                return { value = v2591.Value:ToHex(), transparency = v2591.Transparency }
            end,
            function(v2592: any?, v2593: any)
                if not v2592 then return end
                
                v2592:SetValueRGB(Color3.fromHex(v2593.value), v2593.transparency)
            end
        )

        v2565(
            "KeyPicker", "Options",
            function(v2594: string, v2595: any)
                return { mode = v2595.Mode, key = v2595.Value, modifiers = v2595.Modifiers, toggled = v2595.Toggled }
            end,
            function(v2596: any?, v2597: any)
                if not v2596 then return end
                
                v2596:SetValue({ v2597.key, v2597.mode, v2597.modifiers })
                if v2597.mode == "Toggle" and v2597.toggled ~= nil then
                    v2596.Toggled = v2597.toggled
                    v2596:Update()
                end
            end
        )

        v2565(
            "Input", "Options",
            function(v2598: string, v2599: any)
                return { text = v2599.Value }
            end,
            function(v2600: any?, v2601: any)
                if not v2600 then return end
                if typeof(v2601.text) ~= "string" then return end

                if v2600.Value == v2601.text then
                    v2600:RunChanged()
                    return
                end

                v2600:SetValue(v2601.text)
            end
        )

        v2565(
            "Groupbox", "Tabs",
            function(v2602: string, v2603: any, v2604: string)
                return {
                    tabIdx = v2604,
                    collapsed = v2603.Collapsed,
                    poppedOut = v2603.PoppedOut == true,
                    popoutPos = if v2603.PoppedOut and v2603.PopOutFloat then v2560.UDim2.Encode(v2603.PopOutFloat.Position) else nil,
                }
            end,
            function(v2605, v2606: any)
                local v2607, v2608 = v2606.tabIdx, v2606.idx
                if typeof(v2607) ~= "string" or typeof(v2608) ~= "string" then return end

                local v2609 = v2558.Library and v2558.Library.Tabs
                local v2610 = v2609 and v2609[v2607]
                if not v2610 then return end

                local v2611 = v2610.Groupboxes[v2608]
                if not v2611 then return end

                if v2611.Collapsed ~= v2606.collapsed then
                    v2611:SetCollapsed(v2606.collapsed == true)
                end

                if v2611.PopOutEnabled then
                    if v2606.poppedOut == true then
                        local v2612 = v2560.UDim2.Decode(v2606.popoutPos)
                        v2611:SetPoppedOut(true, v2612)
                    elseif v2611.PoppedOut then
                        v2611:SetPoppedOut(false)
                    end
                end
            end,
            true
        )

        v2565(
            "Tabbox", "Tabs",
            function(v2613: string, v2614: any, v2615: string)
                return {
                    tabIdx = v2615,
                    poppedOut = v2614.PoppedOut == true,
                    popoutPos = if v2614.PoppedOut and v2614.PopOutFloat then v2560.UDim2.Encode(v2614.PopOutFloat.Position) else nil,
                }
            end,
            function(v2616, v2617: any)
                local v2618, v2619 = v2617.tabIdx, v2617.idx
                if typeof(v2618) ~= "string" or typeof(v2619) ~= "string" then return end

                local v2620 = v2558.Library and v2558.Library.Tabs
                local v2621 = v2620 and v2620[v2618]
                if not v2621 then return end

                local v2622 = v2621.Tabboxes and v2621.Tabboxes[v2619]
                if not v2622 then return end

                if v2622.PopOutEnabled then
                    if v2617.poppedOut == true then
                        local v2623 = v2560.UDim2.Decode(v2617.popoutPos)
                        v2622:SetPoppedOut(true, v2623)
                    elseif v2622.PoppedOut then
                        v2622:SetPoppedOut(false)
                    end
                end
            end,
            true
        )
    end

    local function v2624(v2625: string)
        return v2625:match("^%s*(.-)%s*$")
    end

    local function v2626(v2627: string): boolean
        return if typeof(v2627) == "string" then v2624(v2627) == "" else true
    end

    local function v2628(v2629: string): boolean
        return typeof(v2629) == "string" and (
            v2624(v2629) ~= "" and 
            not v2629:match("^%s*$") and 
            not v2629:find('[<>:"|%?%*%z]')
        )
    end

    local function v2630(v2631: string): {string}
        local v2632 = {}
        local v2633 = ""

        for v2634 in string.gmatch(v2631, "[^/]+") do
            v2633 = if v2633 == "" then v2634 else (v2633 .. "/" .. v2634)
            table.insert(v2632, v2633)
        end

        return v2632
    end

    local function v2635(): false | string
        if v2626(v2558.Folder) then
            return false
        end

        return string.format("%s/settings", v2558.Folder)
    end

    local function v2636(): false | string
        if v2626(v2558.Folder) or v2626(v2558.SubFolder) then
            return false
        end

        return string.format("%s/settings/%s", v2558.Folder, v2558.SubFolder)
    end

    local function v2637(): false | string
        local v2638 = v2636()
        return if v2638 == false then v2635() else v2638
    end

    local function v2639(v2640: string): false | string
        local v2641 = v2637()
        return if v2641 == false then false else string.format("%s/%s.json", v2641, v2640)
    end

    local function v2642(v2643: string): boolean
        local v2644 = v2639(v2643)
        return if v2644 == false then false else v2542(v2644)
    end

    local function v2645(): false | string
        local v2646 = v2637()
        return if v2646 == false then false else string.format("%s/autoload.txt", v2646)
    end

    function v2558:SetLoadingOrder(v2647: boolean, v2648: {string}?)
        v2558.UseLoadingOrder = v2647 == true
        v2558.LoadingOrder = typeof(v2648) == "table" and v2648 or v2558.LoadingOrder
    end

    function v2558:SetIgnoreIndexes(v2649: {string}?)
        assert(typeof(v2649) == "table", "Expected table, got " .. typeof(v2649))

        for v2650, v2651 in v2649 do
            v2558.Ignore[v2651] = true
        end
    end

    function v2558:IgnoreThemeSettings()
        v2558:SetIgnoreIndexes({
            "BackgroundColor", "MainColor", "AccentColor", "OutlineColor", "FontColor", "FontFace", "BackgroundImage",
            "ThemeManager_ThemeList", "ThemeManager_CustomThemeList", "ThemeManager_CustomThemeName", "ThemeManager_ThemeJSON"
        })
    end

    function v2558:GetPaths(): {string}
        local v2652 = v2636()
        if v2652 == false then
            local v2653 = v2635()
            return if v2653 == false then {} else v2630(v2653)
        end

        return v2630(v2652)
    end

    function v2558:BuildFolderTree(v2654: boolean?)
        local v2655 = v2558:GetPaths()
        if #v2655 == 0 then
            return false
        end

        if v2654 == true then
            if v2541(v2655[1]) then
                return true
            end
        end

        for v2656, v2657 in v2655 do
            if v2541(v2657) then continue end
            
            makefolder(v2657)
        end

        return true
    end

    function v2558:CheckFolderTree()
        return v2558:BuildFolderTree(true)
    end

    function v2558:CheckSubFolder(v2658: boolean)
        local v2659 = v2636()
        if v2659 == false then
            return false
        end

        local v2660 = v2541(v2659)
        if not v2658 then
            return v2660
        end

        makefolder(v2659)
        return true
    end

    function v2558:SetFolder(v2661: string)
        assert(v2628(v2661), "Invalid path provided")

        v2558.Folder = v2661
        v2558:BuildFolderTree()
    end

    function v2558:SetSubFolder(v2662: string)
        assert(v2628(v2662), "Invalid path provided")

        v2558.SubFolder = v2662
        v2558:BuildFolderTree()
    end

    function v2558:RefreshConfigList()
        local v2663 = v2637()
        if v2663 == false then
            return {}
        end

        pcall(makefolder, v2663)
        local v2664, v2665 = pcall(v2543, v2663)
        if not (v2664 and typeof(v2665) == "table") then
            v2558.Library:Notify(string.format("Failed to load config list: %s", tostring(v2665)))
            return {}
        end

        local v2666 = {}
        for v2667, v2668 in v2665 do
            local v2669 = v2668:match("(.+)%..+$")
            if not v2669 then continue end

            local v2670 = v2669:gsub("\\", "/"):find("/[^/]*$")
            local v2671 = v2670 and v2669:sub(v2670 + 1) or v2669
            if not v2671 or v2671 == "autoload" then continue end

            table.insert(v2666, v2671)
        end

        return v2666
    end

    function v2558:SaveJSON(v2672)
        local v2673 = v2558.Library
        local v2674 = v2558.Ignore
        local v2675 = {
            timestamp = os.date("%d.%m.%Y %H:%M:%S"),
            name = v2672 or "",

            objects = {},
            keybindMenu = if v2673.KeybindFrame then {
                visible = v2673.KeybindFrame.Visible,
                position = v2560.UDim2.Encode(v2673.KeybindFrame.Position)
            } else nil
        }

        for v2676, v2677 in v2673.Toggles do
            if not v2677.Type then continue end
            if v2674[v2676] then continue end

            local v2678 = v2564[v2677.Type]
            if not v2678 then continue end

            table.insert(v2675.objects, v2678.Save(v2676, v2677))
        end

        for v2679, v2680 in v2673.Options do
            if not v2680.Type then continue end
            if v2674[v2679] then continue end

            local v2681 = v2564[v2680.Type]
            if not v2681 then continue end

            table.insert(v2675.objects, v2681.Save(v2679, v2680))
        end

        for v2682, v2683 in v2673.Tabs do
            if v2683.Groupboxes then
                for v2684, v2685 in v2683.Groupboxes do
                    if typeof(v2684) ~= "string" or v2674[v2684] then continue end

                    local v2686 = v2564.Groupbox
                    if not v2686 then continue end

                    table.insert(v2675.objects, v2686.Save(v2684, v2685, v2682))
                end
            end

            if v2683.Tabboxes then
                for v2687, v2688 in v2683.Tabboxes do
                    if typeof(v2687) ~= "string" or v2674[v2687] then continue end

                    local v2689 = v2564.Tabbox
                    if not v2689 then continue end

                    table.insert(v2675.objects, v2689.Save(v2687, v2688, v2682))
                end
            end
        end

        local v2690, v2691 = pcall(v2540.JSONEncode, v2540, v2675)
        if not v2690 then
            return "", false, "Failed to encode data"
        end

        return v2691, true
    end

    function v2558:Save(v2692: string): (boolean, string?)
        if v2626(v2692) then
            return false, "Invalid config name provided"
        end

        if string.lower(v2692) == "autoload" then
            return false, "Invalid config name provided"
        end

        local v2693 = v2639(v2692)
        if v2693 == false then
            return false, "Invalid config name provided"
        end

        v2558:CheckFolderTree()

        local v2694, v2695, v2696 = v2558:SaveJSON(v2692)
        if not v2695 then
            return false, v2696
        end

        local v2697, v2698 = pcall(writefile, v2693, v2694)
        if not v2697 then
            return false, "Failed to write config file: " .. tostring(v2698)
        end

        return true
    end

    function v2558:LoadJSON(v2699: string)
        if v2626(v2699) then
            return false, "No JSON provided"
        end

        local v2700, v2701 = pcall(v2540.JSONDecode, v2540, v2699)
        if not v2700 or typeof(v2701) ~= "table" or typeof(v2701.objects) ~= "table" then
            return false, "Failed to decode config data"
        end

        local v2702 = v2558.Library
        local v2703 = v2558.LoadingOrder
        local v2704 = v2558.Ignore

        if v2558.UseLoadingOrder == true and typeof(v2703) == "table" then
            table.sort(v2701.objects, function(v2705, v2706)
                local v2707 = table.find(v2703, v2705.type) or math.huge
                local v2708 = table.find(v2703, v2706.type) or math.huge
                return v2707 < v2708
            end)
        end

        if v2702.KeybindFrame and typeof(v2701.keybindMenu) == "table" then
            local v2709 = v2701.keybindMenu
            local v2710 = v2709.visible == true
            local v2711 = v2560.UDim2.Decode(v2709.position)

            v2702.KeybindFrame.Visible = v2710
            v2702.KeybindFrame.Position = v2711 or v2702.KeybindFrame.Position
            
            local v2712 = v2702.Options and v2702.Options.KeybindMenuOpen
            if v2712 then
                v2712:SetValue(v2710)
            end
        end

        for v2713, v2714 in v2701.objects do
            if not v2714.type then continue end
            if v2704[v2714.idx] then continue end

            local v2715 = v2564[v2714.type]
            if not v2715 then continue end

            task.defer(v2715.Load, v2714.idx, v2714)
        end

        return true
    end

    function v2558:Load(v2716: string): (boolean, string?)
        if v2626(v2716) then
            return false, "No config is selected"
        end

        local v2717 = v2639(v2716)
        if v2717 == false or not v2542(v2717) then
            return false, "Config file does not exist"
        end

        local v2718, v2719 = pcall(readfile, v2717)
        if not v2718 then
            return false, "Failed to read config file"
        end

        return v2558:LoadJSON(v2719)
    end

    function v2558:Delete(v2720: string): (boolean | string?)
        if v2626(v2720) then
            return false, "No config is selected"
        end

        local v2721 = v2639(v2720)
        if v2721 == false or not v2542(v2721) then
            return false, "Config file does not exist"
        end

        local v2722, v2723 = pcall(delfile, v2721)
        if not v2722 then
            return false, "Failed to delete config file: " .. tostring(v2723)
        end

        if v2720 == v2558.AutoloadConfig then
            v2558:DeleteAutoLoadConfig()
        end

        return true
    end

    function v2558:GetAutoloadConfig(): (string, boolean, string?)
        v2558:CheckFolderTree()

        local v2724 = v2645()
        if v2724 == false then
            return "none", false, "Invalid path provided"
        end

        if not v2542(v2724) then
            return "none", false, "Autoload config is not set"
        end

        local v2725, v2726 = pcall(readfile, v2724)
        if not (v2725 and typeof(v2726) == "string") then
            return "none", false, v2726
        end

        local v2727 = v2642(v2726)
        if not v2727 then
            return "none", false, "Config file not found"
        end

        v2558.AutoloadConfig = v2726
        return v2726, true
    end

    function v2558:SaveAutoloadConfig(v2728: string): (boolean, string?)
        if v2626(v2728) then
            return false, "No config is selected"
        end

        v2558:CheckFolderTree()

        local v2729 = v2645()
        if v2729 == false then
            return false, "Invalid path provided"
        end

        if not v2642(v2728) then
            return false, "Config does not exist"
        end

        local v2730, v2731 = pcall(writefile, v2729, v2728)
        if not v2730 then
            return false, v2731
        end

        v2558.AutoloadConfig = v2728
        return true
    end

    function v2558:LoadAutoloadConfig()
        local v2732, v2733, v2734 = v2558:GetAutoloadConfig()
        if not v2733 or v2734 then
            if v2734 ~= "Autoload config is not set" then
                v2558.Library:Notify(string.format("Failed to load autoload config: %s", v2734))
            end

            return
        end

        local v2735, v2736 = v2558:Load(v2732)
        if not v2735 then
            v2558.Library:Notify(string.format("Failed to load autoload config: %s", v2736))
            return
        end

        v2558.Library:Notify(string.format("Successfully loaded autoload config %q", v2732))
    end

    function v2558:DeleteAutoLoadConfig(): (boolean, string?)
        v2558:CheckFolderTree()

        local v2737 = v2645()
        if v2737 == false then
            return false, "Invalid path provided"
        end

        if not v2542(v2737) then
            return false, "Autoload config is not set"
        end

        local v2738, v2739 = pcall(delfile, v2737)
        if not v2738 then
            return false, v2739
        end

        v2558.AutoloadConfig = nil
        return true
    end

    local function v2740(
        v2741: () -> boolean,

        v2742: string, 
        v2743: string, 
        v2744: string,

        v2745: string,
        v2746: () -> nil
    )
        if v2741() == false then
            return v2746()
        end

        return v2558.Library.Window:AddDialog(v2742, {
            Title = v2743,
            Description = v2744,
            AutoDismiss = false,

            FooterButtons = {
                Cancel = {
                    Title = "Cancel",
                    Variant = "Ghost",
                    Order = 1,
                    Callback = function(v2747)
                        v2747:Dismiss()
                    end
                },

                DestructiveAction = {
                    Title = v2745,
                    Variant = "Destructive",
                    Order = 2,
                    Callback = function(v2748)
                        v2748:Dismiss()
                        v2746()
                    end
                }
            }
        })
    end

    function v2558:BuildConfigSection(v2749: any, v2750: string)
        assert(v2558.Library, "Library is not set, call SaveManager:SetLibrary(Library) first.")
        local v2751 = v2749:AddGroupbox({
            Side = "Right",
            Name = "Configuration",
            IconName = v2750 or "folder-cog",
        })

        local v2752, v2753, v2754, v2755
        local function v2756()
            v2753:SetValues(v2558:RefreshConfigList())
            v2753:SetValue(nil)
        end

        local function v2757()
            local v2758, v2759, v2760 = v2558:GetAutoloadConfig()

            v2755:SetText(string.format("Current autoload config: %s", v2758))
            if v2753 then v2756() end
        end

        v2751:AddInput("SaveManager_ConfigName", {
            Text = "Config name"
        })

        v2751:AddButton("Create config", function()
            local v2761 = v2752.Value
            if v2626(v2761) then
                v2558.Library:Notify("Configuration name cannot be empty.")
                return
            end

            if string.lower(v2761) == "autoload" then
                v2558.Library:Notify("Invalid config name provided.")
                return
            end
            
            v2740(
                function(): boolean
                    return v2642(v2761)
                end,

                "SaveManager_CreateConfig",
                "Config already exists",
                string.format("A config named %q already exists. Overwriting will replace it with your current settings.", v2761),

                "Overwrite",
                function()
                    local v2762, v2763 = v2558:Save(v2761)
                    if not v2762 then
                        v2558.Library:Notify(string.format("Failed to create config %q: %s", v2761, v2763))
                        return
                    end

                    v2558.Library:Notify(string.format("Successfully created config %q", v2761))
                    v2756()
                end
            )
        end)

        v2751:AddDivider()

        v2751:AddDropdown("SaveManager_ConfigList", {
            Text = "Config list",

            Values = v2558:RefreshConfigList(),
            AllowNull = true,
            Multi = false,

            FormatDisplayValue = function(v2764: any)
                if v2764 == v2558.AutoloadConfig then
                    return string.format("%s (autoload)", v2764)
                end

                return v2764
            end,
            FormatListValue = function(v2765: any)
                if v2765 == v2558.AutoloadConfig then
                    return string.format("%s (autoload)", v2765)
                end

                return v2765
            end
        })

        v2751:AddButton({
            Text = "Load config",
            DoubleClick = false,

            Func = function()
                local v2766 = v2753.Value
                if v2626(v2766) then
                    v2558.Library:Notify("Please select a config first.")
                    return
                end

                v2740(
                    function(): boolean
                        return true 
                    end,

                    "SaveManager_LoadConfig",
                    "Load config",
                    string.format("Are you sure you want to load %q? Your current settings will be overwritten.", v2766),

                    "Load",
                    function()
                        local v2767, v2768 = v2558:Load(v2766)
                        if not v2767 then
                            v2558.Library:Notify(string.format("Failed to load config %q: %s", v2766, v2768))
                            return
                        end

                        v2558.Library:Notify(string.format("Successfully loaded config %q", v2766))
                    end
                )
            end
        })
        
        v2751:AddButton({
            Text = "Overwrite config",
            DoubleClick = false,

            Func = function()
                local v2769 = v2753.Value
                if v2626(v2769) then
                    v2558.Library:Notify("Please select a config first.")
                    return
                end

                v2740(
                    function(): boolean
                        return true 
                    end,

                    "SaveManager_OverwriteConfig",
                    "Overwrite config",
                    string.format("Are you sure you want to overwrite %q with your current settings? This cannot be undone.", v2769),

                    "Overwrite",
                    function()
                        local v2770, v2771 = v2558:Save(v2769)
                        if not v2770 then
                            v2558.Library:Notify(string.format("Failed to overwrite config %q: %s", v2769, v2771))
                            return
                        end

                        v2558.Library:Notify(string.format("Successfully overwrote config %q", v2769))
                    end
                )
            end
        })

        v2751:AddButton({
            Text = "Delete config",
            DoubleClick = false,

            Func = function()
                local v2772 = v2753.Value
                if v2626(v2772) then
                    v2558.Library:Notify("Please select a config first.")
                    return
                end

                v2740(
                    function(): boolean
                        return true 
                    end,

                    "SaveManager_DeleteConfig",
                    "Delete config",
                    string.format("Are you sure you want to delete %q? This cannot be undone.", v2772),
                    
                    "Delete",
                    function()
                        local v2773, v2774 = v2558:Delete(v2772)
                        if not v2773 then
                            v2558.Library:Notify(string.format("Failed to delete config %q: %s", v2772, v2774))
                            return
                        end

                        v2558.Library:Notify(string.format("Successfully deleted config %q", v2772))
                        v2757()
                    end
                )
            end
        })

        v2751:AddButton("Refresh list", v2756)

        v2751:AddButton({
            Text = "Set as autoload",
            DoubleClick = false,

            Func = function()
                local v2775 = v2753.Value
                if v2626(v2775) then
                    v2558.Library:Notify("Please select a config first.")
                    return
                end

                local v2776, v2777 = v2558:SaveAutoloadConfig(v2775)
                if not v2776 then
                    v2558.Library:Notify(string.format("Failed to set autoload config %q: %s", v2775, v2777))
                    return
                end

                v2558.Library:Notify(string.format("Successfully set autoload config to %q", v2775))
                v2757()
            end
        })

        v2751:AddButton({
            Text = "Reset autoload",
            DoubleClick = false,

            Func = function()
                v2740(
                    function(): boolean
                        return true 
                    end,

                    "SaveManager_ResetAutoload",
                    "Reset autoload config",
                    "Are you sure you want to clear the autoload config? No config will be loaded automatically on next launch.",
                    
                    "Reset",
                    function()
                        local v2778, v2779 = v2558:DeleteAutoLoadConfig()
                        if not v2778 then
                            v2558.Library:Notify(string.format("Failed to reset autoload config: %s", v2779))
                            return
                        end

                        v2558.Library:Notify("Successfully reset autoload config.")
                        v2757()
                    end
                )
            end
        })

        v2755 = v2751:AddLabel("Current autoload config: ...", true);

        v2751:AddDivider()

        v2751:AddInput("SaveManager_JSON", {
            Text = "Config JSON"
        })

        v2751:AddButton("Import config", function()
            local v2780 = v2754.Value
            if v2626(v2780) then
                v2558.Library:Notify("Configuration JSON cannot be empty")
                return
            end

            v2740(
                function(): boolean
                    return true 
                end,

                "SaveManager_ImportConfig",
                "Import config",
                "Are you sure you want to import this configuration? Your current settings will be overwritten.",

                "Import",
                function()
                    local v2781, v2782 = v2558:LoadJSON(v2780)
                    if not v2781 then
                        v2558.Library:Notify(string.format("Failed to import config: %s", v2782))
                        return
                    end

                    v2558.Library:Notify("Successfully imported config")
                end
            )
        end)

        v2751:AddButton("Export current config", function()
            local v2783, v2784, v2785 = v2558:SaveJSON()
            if not v2784  then
                v2558.Library:Notify(v2785)
                return
            end

            v2754:SetValue(v2783)
            if v13 then
                v13(v2783)
                v2558.Library:Notify("Copied config to your clipboard")
            end
        end)

        v2752, v2753, v2754 =
            v2558.Library.Options.SaveManager_ConfigName, 
            v2558.Library.Options.SaveManager_ConfigList,
            v2558.Library.Options.SaveManager_JSON;

        v2757()
        v2558:SetIgnoreIndexes({ "SaveManager_ConfigList", "SaveManager_ConfigName", "SaveManager_JSON" })

        return v2751
    end

    if makefolder then
        pcall(v2558.BuildFolderTree, v2558)
    end
    return v2558
end

local v2786 = v2283()
v2786:SetLibrary(v49)
v49.ThemeManager = v2786

local v2787 = v2535()
v2787:SetLibrary(v49)
v49.SaveManager = v2787

v12().Library = v49
return v49
