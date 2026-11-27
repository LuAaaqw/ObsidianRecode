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

function v49:DropdownDivider(v98: string?)
    return { DropdownDivider = true, Title = v98 }
end

local function v99(v100: TweenBase, v101: boolean?)
    if not v100 then
        return
    end

    if v100.PlaybackState == Enum.PlaybackState.Playing then
        v100:Cancel()
    end

    if v101 == true then
        pcall(v100.Destroy, v100)
    end
end

local function v102(v103: string)
    return v103:match("^%s*(.-)%s*$")
end
local function v104(v105, v106)
    assert(v106 >= 0, "Invalid rounding number.")

    if v106 == 0 then
        return math.floor(v105)
    end

    return tonumber(string.format("%." .. v106 .. "f", v105))
end

--// Fuzzy Search \\--
local function v107(v108: string): string
    return (v108:lower():gsub("[\195\206\208][\128-\191]", function(v109)
        local v110 = utf8.codepoint(v109)
        if (v110 >= 0xC0 and v110 <= 0xDE and v110 ~= 0xD7) or (v110 >= 0x391 and v110 <= 0x3AB) or (v110 >= 0x410 and v110 <= 0x42F) then
            return utf8.char(v110 + 32)
        elseif v110 >= 0x400 and v110 <= 0x40F then
            return utf8.char(v110 + 80)
        end

        return v109
    end))
end

local function v111(v112: string, v113: string): (boolean, number)
    if v113 == "" then
        return true, 0
    end
    if v112 == "" then
        return false, 0
    end

    --// Fast path: literal substring match (also the best possible score) \\--
    local v114 = v112:find(v113, 1, true)
    if v114 then
        local v115 = v114 > 1 and v112:sub(v114 - 1, v114 - 1) or ""
        local v116 = v114 == 1 or v115:match("[%s%p_]") ~= nil

        return true, 1e5 - v114 + (v116 and 500 or 0) + (v113:len() * 5)
    end

    --// Fallback: fuzzy, in-order, non-consecutive character matching \\--
    local v117, v118 = {}, {}
    for v119 in v112:gmatch(utf8.charpattern) do table.insert(v117, v119) end
    for v120 in v113:gmatch(utf8.charpattern) do table.insert(v118, v120) end

    local v121, v122 = #v117, #v118
    if v122 > v121 then
        return false, 0
    end

    local v123 = 1
    local v124 = 0
    local v125 = 0
    local v126 = 0

    for v127 = 1, v121 do
        if v123 > v122 then
            break
        end

        if v117[v127] == v118[v123] then
            local v128 = v127 > 1 and v117[v127 - 1] or ""
            local v129 = v127 == 1 or v128:match("[%s%p_]") ~= nil

            v125 = (v126 == v127 - 1) and (v125 + 1) or 1
            v124 += 1 + (v129 and 6 or 0) + math.min(v125 - 1, 5) * 3

            v126 = v127
            v123 += 1
        end
    end

    if v123 <= v122 then
        return false, 0 --// Not every Search character was found, in order
    end

    v124 -= (v126 - v122) * 0.05 --// Slightly favour tighter matches
    return true, v124
end

local function v130(v131: string): string
    return (v131:gsub("%s+", ""))
end

local function v132(v133: any, v134: string): (boolean, number)
    if typeof(v133) ~= "string" or v133 == "" then
        return false, 0
    end

    return v111(v107(v133), v134)
end

local function v135(v136: any, v137: string): number
    if typeof(v136) ~= "string" or v136 == "" then
        return 0
    end

    local v138 = v130(v107(v136))
    local v139, v140 = v111(v138, v137)
    if not v139 then
        return 0
    end

    if v138 == v137 then
        v140 += 1000
    end

    return v140
end

local function v141(v142, v143: string, v144: boolean?): boolean
    if not v142 then
        return false
    end
    if v144 then
        return true
    end

    if v132(v142.Text, v143) then
        return true
    end
    if v132(v142.Tooltip, v143) then
        return true
    end
    if v132(v142.DisabledTooltip, v143) then
        return true
    end

    --// Optional: search inside Dropdown value lists, so e.g. searching a specific option name reveals the Dropdown that contains it \\--
    if typeof(v142.Values) == "table" then
        local v145 = 0
        for v146, v147 in v142.Values do
            v145 += 1
            if v145 > 200 then
                break
            end

            if v95(v147) then
                continue
            end

            if v132(v147, v143) or (typeof(v147) ~= "string" and v132(tostring(v147), v143)) then
                return true
            end
            if typeof(v146) == "string" and v132(v146, v143) then
                return true
            end
        end
    end

    return false
end

local function v148(v149: boolean?)
    local v150 = v5:GetPlayers()

    if v149 then
        local v151 = table.find(v150, v16)
        if v151 then
            table.remove(v150, v151)
        end
    end

    table.sort(v150, function(v152, v153)
        return v152.Name:lower() < v153.Name:lower()
    end)

    return v150
end
local function v154()
    local v155 = v10:GetTeams()

    table.sort(v155, function(v156, v157)
        return v156.Name:lower() < v157.Name:lower()
    end)

    return v155
end

function v49:UpdateDependencyBoxes()
    for v159, v160 in v49.DependencyBoxes do
        v160:Update(true)
    end

    if v49.Searching then
        v49:UpdateSearch(v49.SearchText)
    end
end

function v49:UpdateAddons(v162)
    if not v162 or not v162.Addons then
        return
    end

    for v163, v164 in v162.Addons do
        v164:Update()
    end
end

local function v165(v166, v167, v168: boolean?)
    local v169 = 0
    local v170 = 0

    for v171, v172 in v166.Elements do
        if v172.Type == "Divider" then
            v172.Holder.Visible = false
            continue
        elseif v172.SubButton then
            --// Check if any of the Buttons Name matches with Search
            local v173 = false

            --// Check if Search matches Element's Name and if Element is Visible
            if v141(v172, v167, v168) and v172.Visible then
                v173 = true
                v170 = math.max(v170, v135(v172.Text, v167))
            else
                v172.Base.Visible = false
            end
            if v141(v172.SubButton, v167, v168) and v172.SubButton.Visible then
                v173 = true
                v170 = math.max(v170, v135(v172.SubButton.Text, v167))
            else
                v172.SubButton.Base.Visible = false
            end
            v172.Holder.Visible = v173
            if v173 then
                v169 += 1
            end

            continue
        end

        --// Check if Search matches Element's Name and if Element is Visible
        if v172.Text and v141(v172, v167, v168) and v172.Visible then
            v172.Holder.Visible = true
            v169 += 1
            v170 = math.max(v170, v135(v172.Text, v167))
        else
            v172.Holder.Visible = false
        end
    end

    for v174, v175 in v166.DependencyBoxes do
        if not v175.Visible then
            continue
        end

        local v176, v177 = v165(v175, v167, v168)
        v169 += v176
        if v177 > v170 then
            v170 = v177
        end
    end

    v166.Holder.Visible = v169 > 0
    return v169, v170
end
local function v178(v179)
    for v180, v181 in v179.Elements do
        v181.Holder.Visible = v181.Visible ~= false

        if v181.SubButton then
            v181.Base.Visible = v181.Visible
            v181.SubButton.Base.Visible = v181.SubButton.Visible
        end
    end

    for v182, v183 in v179.DependencyBoxes do
        v178(v183)
    end

    v179.Holder.Visible = v179.Visible
    if v179.Visible then
        v179:Resize()
    end
end

--// Pop Out
function SyncPopOutVisibility(v184: any)
    if not v184.PopOutFloat then
        return
    end

    v184.PopOutFloat.Visible = v184.BoxHolder.Visible ~= false and v184.Visible ~= false
end

local function v185(v186: Instance, v187: Instance)
    local v188 = v49.Registry[v186]
    if v188 then
        local v189 = {}
        for v190, v191 in v188 do
            if v190 ~= "FontFace" then
                v189[v190] = v191
            end
        end
        if next(v189) then
            v49.Registry[v187] = v189
        end
    end

    local v192 = v186:GetChildren()
    local v193 = v187:GetChildren()
    for v194 = 1, math.min(#v192, #v193) do
        v185(v192[v194], v193[v194])
    end
end

local function v195(v196: GuiObject)
    for v197, v198 in v196:QueryDescendants("TextLabel, TextButton, TextBox") do
        v198.TextTransparency = math.max(v198.TextTransparency, 0.45)
    end

    for v199, v200 in v196:QueryDescendants("ImageLabel, ImageButton") do
        v200.ImageTransparency = math.max(v200.ImageTransparency, 0.45)
    end

    for v201, v202 in v196:QueryDescendants("GuiButton") do
        v202.Active = false
        v202.AutoButtonColor = false
    end
end

local function v203(v204: Vector2): boolean
    local v205 = v49.Window and v49.Window.MainFrame
    if not v205 or not v49.Toggled or not v205.Visible then
        return true
    end

    return not v49:MouseIsOverFrame(v205, v204)
end

local function v206(v207: Vector2): GuiObject?
    local v208: GuiObject? = nil
    local v209 = -math.huge
    local v210 = v49.Floats

    for v211, v212 in v49.DraggableElements do
        if not v212 or not v212.Parent or not v212.Visible then
            continue
        end
        if v210 and v212.Parent ~= v210 then
            continue
        end
        if not v49:MouseIsOverFrame(v212, v207) then
            continue
        end

        local v213 = tonumber(select(2, pcall(function() return v212:GetSiblingIndex() end))) or 0
        local v214 = v212.ZIndex * 100000 + v213
        if v214 >= v209 then
            v209 = v214
            v208 = v212
        end
    end

    return v208
end

local function v215(v216: any, v217: number): number
    local v218 = v216.PopOutFloat
    local v219 = v49.ScreenGui
    if not v218 or not v219 then
        return math.huge
    end

    local v220 = 12 * v49.DPIScale
    local v221 = v219.AbsolutePosition.Y + v219.AbsoluteSize.Y - v220
    local v222 = math.min(v221 - v218.AbsolutePosition.Y, v219.AbsoluteSize.Y * 0.9)
    local v223 = math.max(0, v222 / v49.DPIScale - v217)

    local v224 = v216.PopOutMaxHeight
    if typeof(v224) == "number" then
        return math.min(v223, math.max(0, v224))
    end

    return v223
end

--// Search
local function v225(v226, v227)
    if not v226 then
        return false, 0
    end

    local v228 = false
    local v229 = 0

    --// If the Tab itself matches Search (by name/description), don't filter out its contents -- pull everything in the Tab along with it \\--
    local v230 = v132(v226.Name, v227) or v132(v226.Description, v227)
    v229 = math.max(v229, v135(v226.Name, v227), v135(v226.Description, v227))

    for v231, v232 in v226.Groupboxes do
        if v232.Visible == false then
            continue
        end

        --// Optional: matching the Groupbox's own name/description reveals every element inside it, without needing each one to match too
        local v233 = v230 or (v132(v232.Name, v227) or v132(v232.Description, v227))
        v229 = math.max(v229, v135(v232.Name, v227), v135(v232.Description, v227))

        local v234 = 0
        for v235, v236 in v232.Elements do
            if v236.Type == "Divider" then
                v236.Holder.Visible = false
                continue
            elseif v236.SubButton then
                --// Check if any of the Buttons Name matches with Search
                local v237 = false
                if v141(v236, v227, v233) and v236.Visible then
                    v237 = true
                    v229 = math.max(v229, v135(v236.Text, v227))
                else
                    v236.Base.Visible = false
                end

                if v141(v236.SubButton, v227, v233) and v236.SubButton.Visible then
                    v237 = true
                    v229 = math.max(v229, v135(v236.SubButton.Text, v227))
                else
                    v236.SubButton.Base.Visible = false
                end

                v236.Holder.Visible = v237
                if v237 then
                    v234 += 1
                end

                continue
            end

            --// Check if Search matches Element's Name and if Element is Visible
            if v236.Text and v141(v236, v227, v233) and v236.Visible then
                v236.Holder.Visible = true
                v234 += 1
                v229 = math.max(v229, v135(v236.Text, v227))
            else
                v236.Holder.Visible = false
            end
        end

        for v238, v239 in v232.DependencyBoxes do
            if not v239.Visible then
                continue
            end

            local v240, v241 = v165(v239, v227, v233)
            v234 += v240
            if v241 > v229 then
                v229 = v241
            end
        end

        --// Update Groupbox Size and Visibility if found any element
        if v234 > 0 then
            v232:Resize()
            v228 = true
        end
        v232.BoxHolder.Visible = v234 > 0
        SyncPopOutVisibility(v232)
    end

    for v242, v243 in v226.Tabboxes do
        local v244 = 0
        local v245 = {}
        local v246 = {}

        for v247, v248 in v243.Tabs do
            v245[v248] = 0

            --// Optional: matching a Tabbox sub-tab's own name reveals every element inside it, without needing each one to match too
            local v249 = v230 or v132(v248.Name, v227)
            local v250 = v135(v248.Name, v227)
            v229 = math.max(v229, v250)

            for v251, v252 in v248.Elements do
                if v252.Type == "Divider" then
                    v252.Holder.Visible = false
                    continue
                elseif v252.SubButton then
                    --// Check if any of the Buttons Name matches with Search
                    local v253 = false
                    if v141(v252, v227, v249) and v252.Visible then
                        v253 = true
                        local v254 = v135(v252.Text, v227)
                        v250 = math.max(v250, v254)
                        v229 = math.max(v229, v254)
                    else
                        v252.Base.Visible = false
                    end

                    if v141(v252.SubButton, v227, v249) and v252.SubButton.Visible then
                        v253 = true
                        local v255 = v135(v252.SubButton.Text, v227)
                        v250 = math.max(v250, v255)
                        v229 = math.max(v229, v255)
                    else
                        v252.SubButton.Base.Visible = false
                    end

                    v252.Holder.Visible = v253
                    if v253 then
                        v245[v248] += 1
                    end

                    continue
                end

                --// Check if Search matches Element's Name and if Element is Visible
                if v252.Text and v141(v252, v227, v249) and v252.Visible then
                    v252.Holder.Visible = true
                    v245[v248] += 1
                    local v256 = v135(v252.Text, v227)
                    v250 = math.max(v250, v256)
                    v229 = math.max(v229, v256)
                else
                    v252.Holder.Visible = false
                end
            end

            for v257, v258 in v248.DependencyBoxes do
                if not v258.Visible then
                    continue
                end

                local v259, v260 = v165(v258, v227, v249)
                v245[v248] += v259
                v250 = math.max(v250, v260)
                v229 = math.max(v229, v260)
            end

            v246[v248] = v250
        end

        local v261 = nil
        local v262 = -1

        for v263, v264 in v245 do
            v263.ButtonHolder.Visible = v264 > 0
            if v264 > 0 then
                v244 += 1
                v228 = true

                local v265 = v246[v263] or 0
                if v265 > v262 then
                    v262 = v265
                    v261 = v263
                end
            end
        end

        local v266 = v243.ActiveTab
        local v267 = v266 and (v245[v266] or 0) > 0
        local v268 = v266 and (v246[v266] or -1) or -1

        if v267 and v268 >= v262 then
            v266:Resize()
        elseif v261 then
            v261:Show()
        end

        --// Update Tabbox Visibility if any visible
        v243.BoxHolder.Visible = v244 > 0
        SyncPopOutVisibility(v243)
    end

    return v228, v229
end

local function v269(v270)
    if not v270 then
        return
    end

    for v271, v272 in v270.Groupboxes do
        for v273, v274 in v272.Elements do
            v274.Holder.Visible = v274.Visible ~= false

            if v274.SubButton then
                v274.Base.Visible = v274.Visible
                v274.SubButton.Base.Visible = v274.SubButton.Visible
            end
        end

        for v275, v276 in v272.DependencyBoxes do
            v178(v276)
        end

        v272:Resize()
        v272.BoxHolder.Visible = v272.Visible ~= false
        SyncPopOutVisibility(v272)
    end

    for v277, v278 in v270.Tabboxes do
        for v279, v280 in v278.Tabs do
            for v281, v282 in v280.Elements do
                v282.Holder.Visible = v282.Visible ~= false

                if v282.SubButton then
                    v282.Base.Visible = v282.Visible
                    v282.SubButton.Base.Visible = v282.SubButton.Visible
                end
            end

            for v283, v284 in v280.DependencyBoxes do
                v178(v284)
            end

            v280.ButtonHolder.Visible = true
        end

        if v278.ActiveTab then
            v278.ActiveTab:Resize()
        end
        v278.BoxHolder.Visible = true
        SyncPopOutVisibility(v278)
    end
end

function v49:UpdateSearch(v286)
    v49.SearchText = v286

    local v287 = {}
    for v288, v289 in v49.Tabs do
        if typeof(v289) == "table" and not v289.IsKeyTab and not v289.IsCustomTab and not v289.HasSubTabs then
            table.insert(v287, v289)
        end
    end

    for v290, v291 in v287 do
        v269(v291)
    end

    local v292 = v130(v107(v286))
    if v102(v292) == "" then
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

    local v293 = nil
    local v294 = -1
    local v295 = -1
    local v296 = false
    local v297 = v49.ActiveTab and (v49.ActiveTab.ActiveSubTab or v49.ActiveTab)

    for v298, v299 in v287 do
        local v300, v301 = v225(v299, v292)
        if not v300 then
            continue
        end

        if v299 == v297 then
            v296 = true
            v295 = v301
        end
        if v301 > v294 then
            v294 = v301
            v293 = v299
        end
    end

    if not v49.GlobalSearch then
        for v302, v303 in v287 do
            if v303 ~= v293 then
                v269(v303)
            end
        end
    end

    local v304 = v296 and v295 >= v294
    if v304 and v49.ActiveTab then
        v49.ActiveTab:RefreshSides()
    elseif v293 then
        local v305 = v286
        task.defer(function()
            if v49.SearchText ~= v305 then
                return
            end

            local v306 = v49.ActiveTab and (v49.ActiveTab.ActiveSubTab or v49.ActiveTab)
            if v306 ~= v293 then
                v293:Show()
            elseif v49.ActiveTab then
                v49.ActiveTab:RefreshSides()
            end
        end)
    end

    v49.LastSearchTab = nil
end

function v49:AddToRegistry(v308, v309)
    v49.Registry[v308] = v309
end

function v49:RemoveFromRegistry(v311)
    v49.Registry[v311] = nil
end

function v49:UpdateColorsUsingRegistry()
    for v313, v314 in v49.Registry do
        for v315, v316 in v314 do
            local v317 = v59(v316)

            if v317 or typeof(v316) == "function" then
                v313[v315] = v317 or v316()
            end
        end
    end
end

function v49:SetDPIScale(v319: number)
    v49.DPIScale = v319 / 100
    v49.MinSize = v49.OriginalMinSize * v49.DPIScale

    for v320, v321 in v49.Scales do
        v321.Scale = v49.DPIScale - (tonumber(v49.ScalesOffset[v321]) or 0)
    end

    for v322, v323 in v21 do
        if v323.Type == "Dropdown" then
            v323:RecalculateListSize()
            v323:RefreshPool()
        end
    end

    for v324, v325 in v49.Notifications do
        v325:Resize()
    end
end

function v49:GiveSignal(v327: RBXScriptConnection | RBXScriptSignal)
    local v328 = typeof(v327)
    if v327 and (v328 == "RBXScriptConnection" or v328 == "RBXScriptSignal") then
        table.insert(v49.Signals, v327)
    end

    return v327
end

function IsValidCustomIcon(v329: string)
    return typeof(v329) == "string" and (v329:match("^rbxasset://textures/") or v329:match("roblox%.com/asset/%?id=") or v329:match("rbxthumb://type="))
end

local function v330(v331: string, v332: boolean)
    return typeof(v331) == "string" and (v331:match("^content://") or (v331:match("^rbxasset://%x+/") or v331:match("^rbxasset://[^/]+/")) or (v332 == true and v331:match("^rbxassetid://")))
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

local v333 = false
local v334: IconModule | nil = nil

function v49:GetIcon(v336: string): Icon?
    if not v333 or not v334 then
        return nil
    end

    local v337, v338 = pcall(v334.GetAsset, v336)
    return if v337 then v338 else nil
end

function v49:GetCustomIcon(v340: string): any
    if not v340 then
        return nil
    end

    if tonumber(v340) then
        v340 = string.format("rbxassetid://%s", tostring(v340))
    end

    if v330(v340, true) then
        return {
            Url = v340,
            ImageRectOffset = Vector2.zero,
            ImageRectSize = Vector2.zero,
        }
    elseif IsValidCustomIcon(v340) then
        return {
            Url = v340,
            ImageRectOffset = Vector2.zero,
            ImageRectSize = Vector2.zero,
            Custom = true,
        }
    end

    local v341 = v49:GetIcon(v340)
    if v341 then
        return v341
    end

    return nil
end

function v49:Validate(v343: { [string]: any }, v344: { [string]: any }): { [string]: any }
    if typeof(v343) ~= "table" then
        return v344
    end

    for v345, v346 in v344 do
        if typeof(v345) == "number" then
            continue
        end

        if typeof(v346) == "table" then
            v343[v345] = v49:Validate(v343[v345], v346)
        elseif v343[v345] == nil then
            v343[v345] = v346
        end
    end

    return v343
end

--// Creator Functions \\--
local function v347(v348: { [string]: any }, v349: GuiObject)
    local v350 = v49.Registry[v349] or {}

    for v351, v352 in v348 do
        if v351 ~= "Text" then
            local v353 = v59(v352)

            if v353 or typeof(v352) == "function" then
                v350[v351] = v352
                v352 = v353 or v352()
            else
                v350[v351] = nil
            end
        end

        v349[v351] = v352
    end

    if v87(v350) > 0 then
        v49.Registry[v349] = v350
    end
end

local function v354(v355: string, v356: { [string]: any }): any
    local v357 = Instance.new(v355)

    if v50[v355] then
        v347(v50[v355], v357)
    end
    v347(v356, v357)

    if v356["Parent"] and not v356["ZIndex"] then
        pcall(function()
            v357.ZIndex = v356.Parent.ZIndex
        end)
    end

    return v357
end

--// Icon Instances \\--
local v358 = { ImageColor3 = "TextColor3", ImageTransparency = "TextTransparency" }
local v359 = { "Name", "AnchorPoint", "Position", "Size", "SizeConstraint", "LayoutOrder", "ZIndex", "Visible", "Rotation", "ImageColor3", "ImageTransparency" }

local function v360(v361: string, v362: { [string]: any }): { [string]: any }
    if v361 ~= "TextLabel" and v361 ~= "TextButton" then
        return v362
    end

    local v363: { [string]: any } = {}
    for v364, v365 in v362 do
        v363[v358[v364] or v364] = v365
    end

    return v363
end

local function v366(v367: Icon?): boolean
    return v367 ~= nil and v367.FontFace ~= nil
end

local function v368(v369: Icon?): { [string]: any }
    return {
        Image = v369 and v369.Url or "",
        ImageRectOffset = v369 and v369.ImageRectOffset or Vector2.zero,
        ImageRectSize = v369 and v369.ImageRectSize or Vector2.zero,
    }
end

local function v370(v371: GuiObject, v372: { [string]: any })
    v347(v360(v371.ClassName, v372), v371)
end

local function v373(v374: GuiObject, v375: { [string]: any }): Tween
    local v376 = v11:Create(v374, v49.TweenInfo, v360(v374.ClassName, v375))
    v376:Play()

    return v376
end

function v49:CreateIcon(v378: Icon?, v379: { [string]: any }?, v380: boolean?): GuiObject
    local v381 = v366(v378)
    local v382 = (if v381 then "Text" else "Image") .. (if v380 then "Button" else "Label")

    local v383: { [string]: any } = {
        BackgroundTransparency = 1,
        ImageColor3 = Color3.new(1, 1, 1),
    }

    if not v381 then
        v383.ScaleType = Enum.ScaleType.Fit
    end

    if v379 then
        for v384, v385 in v379 do
            v383[v384] = v385
        end
    end

    return v49:ApplyIcon(v354(v382, v360(v382, v383)), v378)
end

function v49:ApplyIcon(v387: GuiObject, v388: Icon?): GuiObject
    local v389 = v366(v388)
    local v390 = v387:IsA("TextLabel") or v387:IsA("TextButton")

    if v389 ~= v390 then
        local v391 = v49.Registry[v387] or {}
        local v392: { [string]: any } = { Parent = v387.Parent }

        for v393, v394 in v359 do
            local v395 = if v390 then v358[v394] or v394 else v394
            v392[v394] = if v391[v395] ~= nil then v391[v395] else (v387 :: any)[v395]
        end

        local v396 = v49:CreateIcon(v388, v392, v387:IsA("GuiButton"))
        v49:RemoveFromRegistry(v387)
        v387:Destroy()

        return v396
    end

    if v389 and v388 then
        v347({
            FontFace = v388.FontFace,
            RichText = false,
            Text = v388.Text,
            TextScaled = true,
        }, v387)

        if not v387:FindFirstChild("IconPadding") then
            v354("UIPadding", {
                Name = "IconPadding",
                PaddingLeft = UDim.new(-0.5, -0.5),
                PaddingRight = UDim.new(-0.5, 0),
                Parent = v387,
            })
        end
    else
        v347(v368(v388), v387)
    end

    return v387
end

--// DEPRECATED
function v49:ApplyLucideIcon(v398: ImageLabel | ImageButton, v399: Icon, v400: number?)
    warn("Obsidian:ApplyLucideIcon is deprecated, please use Obsidian:CreateIcon or Obsidian:ApplyIcon instead.")

    v398.Rotation = v400 or v398.Rotation
    v347(v368(v399), v398)
end

--// Main Instances \\-
local function v401(v402: Instance, v403: Instance | () -> Instance)
    local v404, v405 = pcall(function()
        if not v403 then
            v403 = v3
        end

        local v406
        if typeof(v403) == "function" then
            v406 = v403()
        else
            v406 = v403
        end

        v402.Parent = v406
    end)

    if not (v404 and v402.Parent) then
        v402.Parent = v49.LocalPlayer:WaitForChild("PlayerGui", math.huge)
    end
end

local function v407(v408: Instance, v409: boolean?)
    if v409 then
        v401(v408, v3)
        return
    end

    pcall(v14, v408)
    v401(v408, v15)
end

local function v410(v411: ScreenGui, v412: boolean)
    if not v411 then
        return
    end

    pcall(function()
        if sethiddenproperty then
            sethiddenproperty(v411, "OnTopOfCoreBlur", v412)
        elseif setscriptable then
            setscriptable(v411, "OnTopOfCoreBlur", true)
            v411.OnTopOfCoreBlur = v412
            setscriptable(v411, "OnTopOfCoreBlur", false)
        end
    end)
end

local v413 = v354("ScreenGui", {
    Name = "Obsidian",
    DisplayOrder = 998,
    ResetOnSpawn = false,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
})
v407(v413)
v49.ScreenGui = v413

v413.DescendantRemoving:Connect(function(v414)
    task.defer(function()
        if v414.Parent and v414:IsDescendantOf(v413) then
            return
        end

        v49:RemoveFromRegistry(v414)
    end)
end)

local v415 = v354("TextButton", {
    BackgroundTransparency = 1,
    Modal = false,
    Size = UDim2.fromScale(0, 0),
    AnchorPoint = Vector2.zero,
    Text = "",
    ZIndex = -999,
    Parent = v413,
})

--// Floats and Overlays
local v416 = v354("Frame", {
    BackgroundTransparency = 1,
    Size = UDim2.fromScale(1, 1),
    ZIndex = 10,
    Active = false,
    Parent = v413,
})

local v417 = v354("Frame", {
    BackgroundTransparency = 1,
    Size = UDim2.fromScale(1, 1),
    ZIndex = 20,
    Active = false,
    Parent = v413,
})

v49.Floats = v416
v49.Overlay = v417

--// Cursor
local v418
local v419
local v420 = {}
local v421
do
    v418 = v354("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundTransparency = 1,
        Size = UDim2.fromOffset(1, 1),
        Visible = false,
        ZIndex = 11000,
        Parent = v413,
    })

    v419 = v354("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundTransparency = 1,
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(11, 11),
        Parent = v418,
    })

    v354("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundColor3 = "DarkColor",
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.new(1, 0, 0, 3),
        ZIndex = 1,
        Parent = v419,
    })
    table.insert(v420, v354("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundColor3 = "WhiteColor",
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.new(1, -2, 0, 1),
        ZIndex = 2,
        Parent = v419,
    }))

    v354("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundColor3 = "DarkColor",
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.new(0, 3, 1, 0),
        ZIndex = 1,
        Parent = v419,
    })
    table.insert(v420, v354("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundColor3 = "WhiteColor",
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.new(0, 1, 1, -2),
        ZIndex = 2,
        Parent = v419,
    }))

    v421 = v49:CreateIcon(nil, {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(20, 20),
        ZIndex = 3,
        Visible = false,
        Parent = v418,
    })
end

local function v422()
    pcall(function() 
        v6:UnbindFromRenderStep(v49.ShowCursorBinding)
        v6.RenderStepped:Wait()
    end)

    v8.MouseIconEnabled = v49.OriginalMouseIconEnabled
    if v418 then v418.Visible = false end
end

--// Notification \\--
local v423
local v424 = {}
do
    v423 = v354("Frame", {
        AnchorPoint = Vector2.new(1, 0),
        BackgroundTransparency = 1,
        Position = UDim2.new(1, -6, 0, 6),
        Size = UDim2.new(0, 300, 1, -6),
        ZIndex = 200,
        Parent = v413,
    })
    table.insert(
        v49.Scales,
        v354("UIScale", {
            Parent = v423,
        })
    )
end

--// Icons \\--
local v425, v426, v427, v428, v429, v430, v431, v432
function v49:SetIconModule(v434: IconModule)
    v333 = true
    v334 = v434

    v425 = v49:GetIcon("check")
    v426 = v49:GetIcon("chevron-up")
    v427 = v49:GetIcon("move-diagonal-2")
    v428 = v49:GetIcon("key")
    v429 = v49:GetIcon("move")
    v430 = v49:GetIcon("square-arrow-down-left")
    v431 = v49:GetIcon("x")
    v432 = v49:GetIcon("settings")
end


--// Embedded Lucide provider (Resonance v2.9 fallback; no file/network dependency)
local function v435()
    local v436 = {}
    local v437 = true
    local v438 = {{"align-vertical-distribute-center","chevron-down","list-restart","table-cells-split","gavel","dna-off","refresh-ccw-dot","venus","bean","circle-question-mark","folder-code","bolt","heater","feather","align-horizontal-distribute-center","grip-vertical","pill-bottle","person-standing","badge-swiss-franc","between-horizontal-end","file-braces-corner","rotate-cw","house-plus","bus-front","shield-ellipsis","between-vertical-end","globe-lock","tags","concierge-bell","bookmark-minus","file-down","picture-in-picture","messages-square","scissors","file-check-corner","phone-call","anchor","hand-helping","text-wrap","birdhouse","wifi-off","cloud-alert","message-square","cloud-download","folder-plus","cctv-off","mirror-round","user-round","pointer","between-horizontal-start","chevrons-up-down","brush","message-circle-more","parentheses","book-up-2","flame","chevrons-up","square-dashed","square-mouse-pointer","superscript","signal","wifi-cog","hexagon","navigation-2-off","eye-off","arrows-up-from-line","file-code-corner","square-centerline-dashed-horizontal","panels-right-bottom","scaling","hash","arrow-left-from-line","ship","ticket-percent","calendar-clock","x","non-binary","voicemail","presentation","tree-palm","badge","captions-off","align-vertical-justify-center","download","mouse-right","lens-convex","focus","diamond-percent","arrow-big-up","volume-x","mouse-pointer-click","face-slightly-smiling-plus","hard-drive","grid-2x2-x","package-minus","cloud","pipette","corner-left-down","badge-cent","cloud-lightning","user-round-pen","arrow-left-to-line","book-open-text","monitor-cloud","parking-meter","cat","heart-handshake","dam","trees","ham","circle-pause","chess-king","bean-off","rat","separator-horizontal","ambulance","signal-zero","citrus","phone-missed","calendar-off","chart-column","battery-medium","square-minus","star-check","decimals-arrow-left","folder-output","menu","image-down","terminal","circle-dot-dashed","medal","cake-slice","git-graph","armchair","tickets","qr-code","copy","goal","trending-down","creative-commons","layers-arrow-down","ev-charger","user-star","road","nfc","align-center-horizontal","car","notebook-tabs","ear","videotape","sun-moon","chart-scatter","podium","toolbox","calendar","calendar-cog","gallery-horizontal","clipboard-x","list-sort-ascending","book-open","circle-pile","rectangle-ellipsis","badge-plus","badge-info","file-headphone","bow-arrow","clipboard-pen-line","user-round-key","folder-search","utensils-crossed","arrow-up","arrow-up-from-dot","align-vertical-justify-start","layers-minus","pause","shrub","flag","biceps-flexed","align-horizontal-distribute-end","donut","calendar-plus-2","move-vertical","file-pen-line","badge-russian-ruble","radius","pilcrow","corner-left-up","georgian-lari","cable","book-user","square-arrow-down","circle-plus","view","cctv","circle-arrow-left","square-off","octagon-alert","panel-bottom-dashed","book-a","align-end-vertical","thumbs-up","globe","rabbit","layers-plus","banknote-arrow-down","message-square-off","dice-4","message-circle-x","folder-x","message-circle-warning","map","move","arrow-up-left","award","arrow-down-wide-narrow","unfold-horizontal","lens-concave","motorbike","music-4","shield-x","file-volume","disc-3","file-signal","columns-4","archive-x","square-dashed-kanban","mouse-pointer-2","clock-arrow-up","clock-fading","pencil-sparkles","vegan","star-plus","message-circle-plus","credit-card-plus","fast-forward","user-pen","chess-knight","wifi-pen","files","send-to-back","alarm-clock","shopping-basket","send","brush-cleaning","skip-back","book-audio","file-scan","midi-port","message-square-dashed","chevrons-left","umbrella","skip-forward","clipboard-copy","map-pin-off","arrow-up-from-line","circle-chevron-up","circle-small","align-vertical-space-between","lamp-desk","circle-arrow-up","zap","beaker","paintbrush","broccoli","chevron-up","pen-tool","database-check","form","pencil-ruler","dna","arrow-big-down-dash","chart-area","bug-off","card-sim","map-pin-search","eye-dashed","ellipse","spell-check","popcorn","blocks","layer-arrow-up","microchip","badge-minus","cloud-sun","circle","shield-alert","map-minus","separator-vertical","scan-square","ampersands","user-search","fence","square-user-round","sunrise","strikethrough","calendar-days","folder-bookmark","banknote-arrow-up","zoom-out","dollar-sign","message-square-quote","zoom-in","zodiac-virgo","list-chevrons-down-up","list-minus","cloud-hail","contact","eye-closed","app-window-mac","folder-lock","ellipsis","copy-check","zodiac-pisces","satellite","bookmark-plus","text-align-justify","folder-key","coffee","circle-power","zodiac-libra","hourglass","tickets-plane","folder-git","zodiac-leo","bomb","layers-2","battery-full","zodiac-gemini","user-minus","chart-gantt","folder-tree","command","badge-dollar-sign","align-start-vertical","briefcase-conveyor-belt","message-circle-question-mark","square-arrow-out-up-right","bluetooth-off","save","square-square","cannabis","zodiac-aries","book","grip-horizontal","circle-minus","audio-waveform","moon-star","arrow-down-narrow-wide","zodiac-aquarius","database-backup","wand","receipt-turkish-lira","robot-arm","calendar-minus-2","copy-minus","x-line-top","folder-input","book-image","stamp","mouse-left","tag-plus","shirt","infinity","server-off","move-up","worm","workflow","plug-2","wine-off","chess-rook","brackets","calendar-heart","list-ordered","wine","star-x","mic-off","wind-arrow-down","arrow-big-left","square-split-horizontal","joystick","phone-forwarded","clover","sun-snow","sofa","wifi-sync","square-arrow-out-up-left","funnel-x","wifi-high","clock-2","calendar-fold","fish-off","baby","database-x","fold-vertical","wifi","hop","face-angry","van","cigarette","minus","wheat-off","wheat","diamond-plus","weight-tilde","file-chart-column","triangle-dashed","git-pull-request-closed","badge-check","weight","shrimp","layers-arrow-up","plug-zap","heading-4","chess-queen","graduation-cap","grid-3x2","zodiac-sagittarius","webcam-off","square-dashed-bottom-code","clock-7","ethernet-port","scan-text","webcam","shower-head","equal-not","waypoints","move-down","clock-arrow-down","ticket-slash","ruler","waves-vertical","waves-ladder","circle-user-round","waves-horizontal","settings-2","list-filter","map-pin-check","egg-off","waves-arrow-down","cog","dog","watch","swords","spotlight","panel-right-dashed","washing-machine","paper-bag","truck-electric","house-wifi","check-line","wand-sparkles","bubbles","bot","chart-bar-increasing","wallpaper","playing-card","air-vent","wallet-minimal","dot","wallet-cards","wallet","file-symlink","clipboard-paste","chevron-last","book-heart","vote","circle-parking","globe-check","cloud-check","panel-left","circle-chevron-right","volume-off","search-alert","squares-unite","arrow-down-up","git-fork","forward","brain-circuit","between-vertical-start","database","panel-right","volume-1","volume","volleyball","log-out","git-branch-plus","clipboard-minus","file-text","touchpad","video","ship-wheel","table-rows-split","milk-off","tv-minimal","cloud-upload","banknote","vibrate","message-circle-dashed-check","drumstick","venus-and-mars","calendar-search","pound-sterling","map-pin-x-inside","bell-ring","circle-chevron-left","vector-polygon","arrow-down","arrow-up-down","folder-dot","vault","badge-x","whole-word","monitor","disc-2","trending-up-down","utility-pole","user-shield","utensils","tv-minimal-play","circle-stop","align-vertical-space-around","users-round","users","user-x","arrow-big-down","circle-parking-off","calendar-x-2","user-plus","move-diagonal-2","bandage","gallery-horizontal-end","panel-top-dashed","user-round-x","user-round-search","tram-front","message-square-plus","fuel","user-round-cog","audio-lines","user-round-check","user-round-arrow-left","user-lock","flip-vertical-2","rocket","user-key","ear-off","square-chart-gantt","save-check","shuffle","user","printer","megaphone-off","usb-c-port","arrow-big-right","section","file-clock","magnet","toy-brick","square-chevron-down","dice-1","drill","app-window","robot-vacuum","hand-metal","upload","spell-check-2","unplug","square","list-plus","unlink","rotate-ccw-key","university","chart-pie","ungroup","unfold-vertical","copy-slash","wind","undo-2","layout-panel-left","undo","circle-percent","underline","circle-arrow-out-down-right","square-x","italic","chart-column-increasing","umbrella-off","step-forward","type-outline","a-arrow-down","broom-sparkles","sticker","folder-minus","file-minus","flower","turntable","turkish-lira","truck","import","badge-turkish-lira","square-terminal","file-music","trophy","beef","route-off","file-user","folder-search-2","square-radical","triangle-alert","image-upscale","book-type","triangle","signpost-big","trending-up","cloudy","thermometer-snowflake","square-percent","tree-deciduous","navigation-off","arrow-left","car-taxi-front","trash-2","message-square-share","chevrons-right-left","transgender","chevron-left","train-front-tunnel","milestone","file-chart-column-increasing","traffic-cone","square-dimensions","face-slightly-smiling","align-end-horizontal","layer-arrow-down","equal","megaphone","calendar-x","tractor","tower-control","egg","receipt-swiss-franc","touchpad-off","ship-cargo","circle-pound-sterling","video-off","japanese-yen","torus","tornado","tool-case","library","file-terminal","circle-chevron-down","accessibility","toilet","square-library","amphora","salad","tally-2","toggle-left","timer-reset","pin-off","timer","sheet","circle-check-big","timeline","ticket-x","map-pinned","corner-down-left","circuit-board","square-dot","list-clock","save-plus","monitor-check","folder-open-dot","book-dashed","line-squiggle","thermometer-sun","bluetooth","tree-pine","receipt-indian-rupee","thermometer","theater","heading-3","text-quote","origami","text-cursor-input","flask-conical","text-cursor","funnel","square-star","folder-sync","ice-cream-cone","zodiac-ophiuchus","text-align-end","text-align-center","arrow-up-narrow-wide","fishing-hook","test-tubes","test-tube-diagonal","brick-wall-fire","frame","calendar-arrow-down","clock-12","star-minus","switch-camera","tent","images","lollipop","book-text","telescope","lamp-floor","file-plus-corner","image","iteration-cw","badge-euro","bike","angle","tangent","settings","list-chevrons-up-down","tally-3","calendar-minus","scan-box","option","banknote-check","scroll-text","server-plus","tag","tablets","tablet-smartphone","toggle-right","table-properties","ferris-wheel","camera-off","table-of-contents","table-columns-split","table-cells-merge","table-2","table","group","syringe","battery","cookie","tent-tree","swiss-franc","rectangle-horizontal","snail","sunset","sun-medium","bitcoin","sun-dim","battery-plus","database-search","school","file-diff","folder-open","subscript","stretch-vertical","spline-pointer","stretch-horizontal","axis-3d","mic-audio-lines","stone","binoculars","house-plug","sticky-note-x","chart-bar-stacked","rose","factory","mail-minus","git-commit-vertical","sticky-note-check","sticky-note","stethoscope","clipboard-pen","bottle-wine","alarm-clock-off","step-back","list","star-off","square-arrow-right","sandwich","badge-pound-sterling","bookmark-check","star","wrench-off","squirrel","a-arrow-up","clock-check","flag-off","squircle","vibrate-off","face-grinning","zodiac-cancer","squares-exclude","file-code","square-user","chart-column-big","square-text","monitor-pause","cassette-tape","battery-low","square-stack","square-split-vertical","signpost","square-slash","calendar-arrow-up","landmark","fish-symbol","square-sigma","loader","bold","dice-2","file-type","clipboard-clock","beer","lectern","square-scissors","square-round-corner","layers","binary","move-diagonal","square-plus","door-closed","square-play","layout-template","square-pilcrow","square-pi","monitor-off","bookmark-off","hand-heart","square-pause","scan-qr-code","message-square-check","iteration-ccw","square-parking","radar","brain","square-m","square-kanban","bed-single","key","clock-11","square-equal","ticket-plus","arrow-up-0-1","bell-electric","square-divide","heading","book-open-check","panel-top-close","lasso-select","soup","speech","puzzle","square-dashed-bottom","bus","square-code","audio-lines-x","chart-no-axes-gantt","file-spreadsheet","square-chevron-up","clipboard-list","pen-line","contact-round","square-chevron-left","keyboard-off","rewind","file-badge","battery-warning","mail-question-mark","arrow-down-from-line","briefcase","biohazard","rectangle-circle","braces","scale-3d","panel-top-bottom-dashed","mail-x","square-dashed-mouse-pointer","user-cog","lock-open","square-centerline-dashed-vertical","pizza","list-indent-decrease","arrow-up-wide-narrow","square-bottom-dashed-scissors","clock-5","square-asterisk","rotate-ccw","align-horizontal-justify-center","square-arrow-up-right","antenna","memory-stick","scan-eye","search","square-check","heart-plus","square-arrow-right-exit","map-pin-minus-inside","git-merge","gallery-vertical-end","square-arrow-right-enter","hand-coins","zodiac-capricorn","wifi-low","move-right","clock","file-pen","git-compare-arrows","cloud-sun-rain","align-horizontal-justify-start","square-arrow-out-down-left","headset","square-arrow-down-right","calendar-plus","git-commit-horizontal","arrow-down-z-a","bath","navigation-2","unlink-2","sprout","spray-can","folder-check","sport-shoe","book-key","ribbon","microwave","smartphone-nfc","gallery-vertical","shield-plus","folder","square-dashed-text","map-pin-pen","move-up-left","speaker","folder-heart","sparkles","sparkle","spade","arrow-up-a-z","file-up","square-dashed-top-solid","solar-panel","soap-dispenser-droplet","snowflake","swatch-book","receipt-cent","spool","folder-archive","folder-symlink","columns-3","ban","message-square-x","paint-roller","chevrons-left-right-ellipsis","archive","smartphone","sliders-vertical","building-2","circle-slash-2","sliders-horizontal","cake","cloud-rain","chart-bar","circle-play","wrench","skull","siren","signature","flag-triangle-right","signal-medium","signal-low","bell","keyboard","sigma","music-3","chart-bar-big","user-check","proportions","eject","plane","webhook-off","carrot","square-arrow-left","file-cog","circle-dashed","move-up-right","panels-left-bottom","shopping-bag","mailbox","squares-subtract","shield-user","shield-question-mark","split","list-sort-descending","shield-off","forklift","hand-platter","alarm-clock-minus","heart-x","eraser","book-marked","shield-lock","bluetooth-connected","rotate-ccw-square","chart-no-axes-column","cannabis-off","folder-kanban","shield-keyhole","mars-stroke","shield-half","shield-cog-corner","shield-cog","file-box","shield-check","paint-bucket","glass-water","shield-ban","glasses","piggy-bank","shield","cuboid","cloud-off","check-check","activity","axe","plane-takeoff","shelving-unit","cloud-rain-wind","shell","clipboard","copy-x","file-axis-3d","radical","chart-column-decreasing","share","bug-play","align-vertical-distribute-start","shapes","waves-arrow-up","tally-5","server-crash","server-cog","server","circle-divide","send-horizontal","search-x","search-slash","life-buoy","search-code","cloud-sync","volume-2","battery-charging","russian-ruble","square-arrow-up-left","brick-wall-shield","footprints","scroll","building","screen-share-off","screen-share","list-indent-increase","tag-x","book-alert","link-2","astroid","bell-minus","image-up","closed-caption","drum","arrow-up-z-a","sun","scan-search","pyramid","file-key","monitor-up","scan-face","scissors-line-dashed","scan-barcode","scan","ratio","ticket-check","combine","printer-check","save-off","mountain","mars","picture-in-picture-2","radio-off","flower-2","house-heart","squares-intersect","saudi-riyal","satellite-dish","keyboard-music","star-half","playing-cards-fan","code-xml","pencil-line","mails","brain-cog","tablet","sailboat","pi","trash","book-down","hdmi-port","trailer","case-upper","circle-fading-arrow-up","rows-4","croissant","rows-3","rows-2","barcode","router","route","bed","rectangle-vertical","divide","grape","rotate-cw-fading-clock","party-popper","file-chart-pie","rotate-ccw-clock","rotate-3d","dice-6","roller-coaster","blender","notepad-text","zap-off","square-check-big","link","reply","replace-all","laptop-minimal","replace","repeat-off","map-pin-minus","repeat-2","chart-spline","message-square-more","repeat-1","chart-candlestick","repeat","arrow-down-a-z","remove-formatting","regex","move-horizontal","file-sliders","refrigerator","refresh-cw-off","cup-soda","refresh-cw","power","sword","radio","redo","earth","slice","dice-3","milk","mouse-pointer-ban","crown","circle-slash","circle-star","rotate-cw-square","atom","package-x","bed-double","rectangle-goggles","circle-dot","file-exclamation-point","hand-fist","message-circle-code","folder-git-2","message-square-code","grip","towel-rack","receipt-russian-ruble","arrow-big-left-dash","circle-arrow-right","dumbbell","receipt-japanese-yen","receipt-euro","phone-incoming","scale","rainbow","flashlight","panel-top-open","panel-right-close","radio-receiver","notebook","redo-2","radiation","square-menu","quote","monitor-smartphone","laptop","scan-line","clock-4","square-arrow-up","book-minus","file-question-mark","projector","line-dot-right-horizontal","save-pen","arrow-down-to-line","power-off","refresh-ccw","venetian-mask","calendar-check-2","popsicle","spline","banknote-x","git-pull-request-create-arrow","link-2-off","circle-check","plus","plug","playing-cards","play-off","play","plane-landing","timer-off","arrow-big-right-dash","pin","pill","message-square-diff","backpack","pilcrow-left","pickaxe","piano","circle-alert","mic-signal","arrow-down-right","phone-off","receipt","wifi-zero","phone","flashlight-off","phi","percent","image-off","pentagon","pencil-off","database-arrow-down","pen-off","square-chevron-right","mail-search","heading-2","bone-fracture","pc-case","moon","parasol","paperclip","tally-1","ampersand","ad","shopping-cart","align-vertical-justify-end","panel-top","alarm-smoke","panel-right-open","file-input","clock-8","hand-grab","cloud-cog","blend","hd","radio-tower","list-tree","droplet","panel-left-right-dashed","eye","panel-left-open","panel-left-dashed","banana","gpu","message-square-lock","file-minus-corner","circle-equal","face-slightly-frowning","panel-bottom-close","panel-bottom","panda","text-initial","arrow-up-right","paintbrush-vertical","leafy-green","message-square-dot","file-chart-line","columns-3-cog","package-search","package-plus","minimize-2","package-open","component","cone","package-2","file-image","package","palette","barrel","gallery-thumbnails","orbit","cpu","omega","thumbs-down","merge","hamburger","octagon-pause","hat-glasses","code","octagon-minus","monitor-cog","nut-off","nut","file-video-camera","notepad-text-dashed","kanban","bone","apple","rocking-chair","bot-off","list-collapse","mic","newspaper","circle-arrow-out-up-left","network","cable-car","arrow-down-left","square-activity","navigation","cigarette-off","music-2","message-circle","circle-arrow-out-up-right","car-battery","face-neutral","fold-horizontal","shovel","calendar-1","cloud-moon","square-arrow-out-down-right","move-left","clock-plus","circle-euro","cloud-snow","anvil","arrow-big-up-dash","move-down-right","move-down-left","move-3d","maximize","mouse-pointer","mouse-off","chevrons-down-up","clipboard-plus","circle-x","list-end","lock-keyhole-open","circle-ellipsis","chevrons-right","audio-lines-off","message-square-reply","corner-down-right","cloud-backup","summary","lamp-wall-down","mop","paw-print","ellipsis-vertical","globe-off","square-stop","arrow-up-1-0","align-horizontal-justify-end","scan-heart","align-vertical-distribute-end","heart-crack","airplay","monitor-stop","monitor-speaker","monitor-play","monitor-x","bell-check","database-minus","square-pen","map-pin-plus","monitor-dot","dice-5","octagon","ticket","locate","lock-keyhole","train-front","bookmark","microscope","album","mic-vocal","chart-bar-decreasing","database-plus","calendar-sync","funnel-plus","store","circle-arrow-down","notebook-pen","egg-fried","case-sensitive","message-square-warning","corner-right-up","message-square-text","ruler-dimension-line","user-round-plus","panel-left-close","message-square-heart","pilcrow-right","user-round-minus","message-circle-off","message-circle-heart","mail-plus","message-circle-dashed","message-circle-check","maximize-2","mouse-pointer-2-off","drone","slash","credit-card-x","aperture","arrow-right-left","layout-panel-top","vector-square","circle-gauge","map-pin-x","check","text-search","arrow-down-to-dot","monitor-down","delete","chef-hat","fan","map-pin","file-archive","signal-high","inbox","flip-horizontal-2","bell-off","image-play","align-horizontal-space-between","mail-clock","calendar-check","database-zap","droplets","mail-check","broom","mail-badge","layout-list","file-search","mail","alarm-clock-plus","circle-dollar-sign","usb","house","receipt-pound-sterling","logs","log-in","id-card","mouse","minimize","lock","calculator","galaxy","locate-fixed","book-x","mirror-rectangular","loader-pinwheel","loader-circle","crosshair","headphone-off","asterisk","list-video","octagon-x","languages","lightbulb","alarm-clock-check","guitar","list-music","beer-off","scooter","square-parking-off","notebook-text","arrow-right-to-line","ticket-minus","tally-4","zodiac-taurus","list-checks","door-open","flag-triangle-left","grid-3x3","file","list-check","pocket-knife","book-copy","castle","car-front","clock-alert","reply-all","cloud-moon-rain","clipboard-type","line-style","list-todo","printer-x","calendar-range","list-start","ligature","a-large-small","library-big","leaf","map-plus","layout-grid","layout-freeform","layout-dashboard","database-arrow-up","arrow-right-from-line","flame-kindling","square-power","lasso","bring-to-front","bird","land-plot","bell-plus","lamp-wall-up","lamp-ceiling","lamp","folders","mail-warning","key-square","file-play","kayak","chevrons-left-right","chart-line","file-lock","cast","circle-fading-plus","clock-10","undo-dot","target","list-filter-plus","inspection-panel","drama","info","baseline","martini","contrast","indian-rupee","candy-off","image-plus","book-check","image-minus","book-lock","id-card-lanyard","briefcase-medical","calendars","text-align-start","ice-cream-bowl","hop-off","warehouse","sticky-notes","drafting-compass","save-all","hotel","hospital","highlighter","helicopter","heart-pulse","fishing-rod","book-headphones","credit-card","heart-off","heart-minus","heart","shredder","panel-bottom-open","heading-6","heading-5","credit-card-check","balloon","map-pin-plus-inside","bookmark-x","badge-question-mark","pen","heading-1","candy-cane","haze","hard-hat","gamepad-2","hard-drive-upload","hard-drive-download","external-link","handbag","shield-minus","circle-off","dessert","eclipse","church","hand","cylinder","badge-japanese-yen","hammer","receipt-text","fingerprint-pattern","grid-2x2-check","grid-2x2","globe-x","file-output","disc-album","git-pull-request-draft","arrow-down-0-1","captions","git-pull-request-create","construction","philippine-peso","badge-alert","git-merge-conflict","folder-pen","cross","git-compare","chevron-right","sticky-note-minus","square-arrow-down-left","share-2","git-branch","gift","ghost","gem","gauge","gamepad-directional","chess-pawn","gamepad","briefcase-business","fullscreen","message-circle-reply","folder-up","triangle-right","folder-clock","folder-root","mop-sparkles","type","webhook","compass","align-horizontal-distribute-start","folder-cog","folder-closed","pointer-off","turtle","camera","flask-round","flask-conical-off","git-pull-request","bluetooth-searching","arrow-up-to-line","squircle-dashed","clock-3","badge-percent","face-expressionless","fish","fire-extinguisher","grid-2x2-plus","film","box","file-x-corner","clock-1","file-heart","file-x","space","file-type-corner","file-stack","file-search-corner","corner-up-left","clock-6","zodiac-scorpio","key-round","headphones","tv","file-digit","file-check","rss","file-braces","at-sign","map-pin-check-inside","sticky-note-off","music","handshake","expand","circle-user","copy-plus","euro","equal-approximately","shrink","earth-lock","droplet-off","search-check","clipboard-check","columns-2","dock","disc","align-center-vertical","diff","dices","diamond-minus","cloud-fog","mosque","diameter","map-pin-house","package-check","chevron-first","pencil","currency","list-x","crop","caravan","corner-up-right","corner-right-down","clock-arrow-left","copyright","copyleft","badge-indian-rupee","boxes","redo-dot","container","align-start-horizontal","chart-column-stacked","file-plus","git-pull-request-arrow","computer","decimals-arrow-right","bell-dot","folder-down","coins","club","align-horizontal-space-around","door-closed-locked","cloud-drizzle","diamond","blinds","clock-arrow-right","clock-9","book-search","git-branch-minus","clapperboard","recycle","mountain-snow","luggage","circle-arrow-out-down-left","bot-message-square","phone-outgoing","smartphone-charging","chevrons-down","train-track","chess-bishop","cherry","sticky-note-plus","chart-no-axes-column-increasing","chart-no-axes-column-decreasing","chart-network","chart-no-axes-combined","metronome","case-lower","arrow-down-1-0","credit-card-minus","candy","arrow-left-right","lightbulb-off","panels-top-left","beef-off","locate-off","bug","test-tube","brick-wall","cooking-pot","boom-box","book-up","book-plus","laptop-minimal-check","mail-open","square-function","baggage-claim","variable","arrow-right","archive-restore"},{if getcustomasset and not v437 then getcustomasset("lucide-icons/1.png") else "rbxassetid://97854828246256",if getcustomasset and not v437 then getcustomasset("lucide-icons/2.png") else "rbxassetid://96738291359702"},{[48]={{1,{24,24},{150,25}},{1,{24,24},{175,450}},{1,{24,24},{825,250}},{1,{24,24},{925,850}},{1,{24,24},{750,200}},{1,{24,24},{100,700}},{1,{24,24},{425,900}},{2,{24,24},{50,300}},{1,{24,24},{50,350}},{1,{24,24},{175,500}},{1,{24,24},{0,900}},{1,{24,24},{50,400}},{1,{24,24},{650,350}},{1,{24,24},{425,425}},{1,{24,24},{25,100}},{1,{24,24},{750,225}},{1,{24,24},{750,525}},{1,{24,24},{500,750}},{1,{24,24},{300,75}},{1,{24,24},{100,325}},{1,{24,24},{250,600}},{1,{24,24},{925,450}},{1,{24,24},{375,625}},{1,{24,24},{500,50}},{1,{24,24},{775,675}},{1,{24,24},{50,375}},{1,{24,24},{125,825}},{1,{24,24},{825,975}},{1,{24,24},{325,425}},{1,{24,24},{300,200}},{1,{24,24},{800,75}},{1,{24,24},{875,400}},{1,{24,24},{200,925}},{1,{24,24},{550,850}},{1,{24,24},{100,750}},{1,{24,24},{425,825}},{1,{24,24},{75,125}},{1,{24,24},{475,500}},{2,{24,24},{0,25}},{1,{24,24},{325,125}},{2,{24,24},{275,150}},{1,{24,24},{475,250}},{1,{24,24},{225,900}},{1,{24,24},{375,350}},{1,{24,24},{550,375}},{1,{24,24},{425,175}},{1,{24,24},{600,550}},{2,{24,24},{150,175}},{1,{24,24},{925,375}},{1,{24,24},{75,350}},{1,{24,24},{525,125}},{1,{24,24},{100,425}},{1,{24,24},{825,300}},{1,{24,24},{925,325}},{1,{24,24},{450,50}},{1,{24,24},{450,450}},{1,{24,24},{500,150}},{1,{24,24},{650,925}},{1,{24,24},{775,825}},{1,{24,24},{925,825}},{1,{24,24},{550,925}},{2,{24,24},{350,75}},{1,{24,24},{600,400}},{1,{24,24},{975,225}},{1,{24,24},{725,125}},{1,{24,24},{225,100}},{1,{24,24},{25,825}},{1,{24,24},{625,925}},{1,{24,24},{300,925}},{1,{24,24},{900,500}},{1,{24,24},{225,750}},{1,{24,24},{75,200}},{1,{24,24},{975,500}},{2,{24,24},{75,25}},{1,{24,24},{200,350}},{2,{24,24},{400,50}},{1,{24,24},{800,400}},{2,{24,24},{275,100}},{1,{24,24},{775,525}},{2,{24,24},{225,0}},{1,{24,24},{225,150}},{1,{24,24},{200,375}},{1,{24,24},{75,100}},{1,{24,24},{700,125}},{1,{24,24},{675,500}},{1,{24,24},{600,450}},{1,{24,24},{200,700}},{1,{24,24},{500,300}},{1,{24,24},{125,125}},{2,{24,24},{150,225}},{1,{24,24},{725,450}},{1,{24,24},{550,300}},{1,{24,24},{275,700}},{1,{24,24},{875,100}},{1,{24,24},{300,900}},{1,{24,24},{0,725}},{1,{24,24},{650,625}},{1,{24,24},{650,125}},{1,{24,24},{225,125}},{1,{24,24},{275,450}},{2,{24,24},{250,75}},{1,{24,24},{25,250}},{1,{24,24},{75,400}},{1,{24,24},{550,600}},{1,{24,24},{900,350}},{1,{24,24},{450,150}},{1,{24,24},{825,175}},{1,{24,24},{100,675}},{2,{24,24},{175,50}},{1,{24,24},{650,325}},{1,{24,24},{350,325}},{1,{24,24},{300,325}},{1,{24,24},{75,325}},{1,{24,24},{950,375}},{1,{24,24},{725,700}},{1,{24,24},{175,25}},{1,{24,24},{575,900}},{1,{24,24},{625,75}},{1,{24,24},{350,900}},{1,{24,24},{25,525}},{1,{24,24},{100,500}},{1,{24,24},{200,200}},{1,{24,24},{800,800}},{1,{24,24},{900,775}},{1,{24,24},{650,150}},{1,{24,24},{600,325}},{1,{24,24},{125,975}},{1,{24,24},{200,800}},{1,{24,24},{875,975}},{1,{24,24},{650,25}},{1,{24,24},{225,875}},{1,{24,24},{400,150}},{1,{24,24},{425,525}},{1,{24,24},{50,175}},{2,{24,24},{75,50}},{1,{24,24},{575,725}},{1,{24,24},{775,0}},{1,{24,24},{25,925}},{2,{24,24},{150,75}},{1,{24,24},{475,300}},{1,{24,24},{50,975}},{1,{24,24},{850,0}},{2,{24,24},{75,250}},{1,{24,24},{650,700}},{1,{24,24},{825,375}},{1,{24,24},{125,0}},{1,{24,24},{75,500}},{1,{24,24},{750,450}},{1,{24,24},{400,425}},{2,{24,24},{325,50}},{1,{24,24},{800,925}},{1,{24,24},{500,125}},{1,{24,24},{975,325}},{2,{24,24},{25,125}},{1,{24,24},{425,150}},{1,{24,24},{175,375}},{1,{24,24},{950,0}},{1,{24,24},{325,375}},{1,{24,24},{800,275}},{1,{24,24},{50,425}},{1,{24,24},{300,375}},{1,{24,24},{625,700}},{1,{24,24},{0,350}},{1,{24,24},{100,250}},{1,{24,24},{750,125}},{1,{24,24},{50,450}},{1,{24,24},{425,275}},{2,{24,24},{300,25}},{1,{24,24},{475,450}},{2,{24,24},{325,25}},{1,{24,24},{250,75}},{1,{24,24},{100,200}},{1,{24,24},{25,150}},{1,{24,24},{950,100}},{1,{24,24},{850,400}},{1,{24,24},{725,750}},{1,{24,24},{500,400}},{1,{24,24},{0,425}},{1,{24,24},{0,125}},{1,{24,24},{825,0}},{1,{24,24},{0,550}},{1,{24,24},{325,850}},{1,{24,24},{500,375}},{1,{24,24},{325,50}},{1,{24,24},{325,975}},{1,{24,24},{775,500}},{1,{24,24},{625,150}},{1,{24,24},{700,250}},{1,{24,24},{425,125}},{1,{24,24},{400,100}},{1,{24,24},{975,575}},{1,{24,24},{250,425}},{2,{24,24},{300,75}},{1,{24,24},{400,200}},{1,{24,24},{350,300}},{1,{24,24},{750,850}},{1,{24,24},{575,625}},{1,{24,24},{750,475}},{1,{24,24},{450,25}},{1,{24,24},{50,75}},{2,{24,24},{25,50}},{1,{24,24},{50,900}},{1,{24,24},{525,775}},{1,{24,24},{925,125}},{1,{24,24},{75,300}},{1,{24,24},{425,700}},{1,{24,24},{350,450}},{1,{24,24},{675,450}},{1,{24,24},{350,575}},{1,{24,24},{700,425}},{1,{24,24},{375,725}},{1,{24,24},{300,875}},{1,{24,24},{50,250}},{1,{24,24},{0,325}},{1,{24,24},{150,125}},{2,{24,24},{125,150}},{1,{24,24},{625,425}},{1,{24,24},{925,250}},{1,{24,24},{225,950}},{1,{24,24},{550,900}},{1,{24,24},{900,0}},{1,{24,24},{200,600}},{1,{24,24},{275,600}},{1,{24,24},{475,275}},{1,{24,24},{100,125}},{1,{24,24},{750,825}},{1,{24,24},{775,400}},{1,{24,24},{625,100}},{1,{24,24},{575,150}},{1,{24,24},{600,650}},{2,{24,24},{125,225}},{1,{24,24},{800,875}},{1,{24,24},{775,350}},{1,{24,24},{400,375}},{1,{24,24},{450,400}},{2,{24,24},{75,225}},{1,{24,24},{275,350}},{2,{24,24},{250,175}},{1,{24,24},{800,100}},{1,{24,24},{775,650}},{1,{24,24},{50,50}},{1,{24,24},{900,575}},{1,{24,24},{750,675}},{1,{24,24},{125,400}},{1,{24,24},{925,575}},{1,{24,24},{400,75}},{1,{24,24},{350,525}},{1,{24,24},{800,350}},{1,{24,24},{575,550}},{1,{24,24},{600,50}},{2,{24,24},{250,25}},{1,{24,24},{900,600}},{1,{24,24},{525,175}},{1,{24,24},{625,475}},{1,{24,24},{75,225}},{1,{24,24},{50,600}},{1,{24,24},{100,575}},{1,{24,24},{200,0}},{1,{24,24},{450,575}},{1,{24,24},{200,450}},{2,{24,24},{350,100}},{1,{24,24},{100,300}},{1,{24,24},{850,375}},{1,{24,24},{200,325}},{1,{24,24},{50,575}},{1,{24,24},{725,525}},{1,{24,24},{0,775}},{1,{24,24},{225,700}},{1,{24,24},{625,625}},{1,{24,24},{75,725}},{1,{24,24},{25,200}},{1,{24,24},{375,225}},{1,{24,24},{50,475}},{1,{24,24},{25,550}},{1,{24,24},{525,575}},{1,{24,24},{750,100}},{1,{24,24},{200,625}},{1,{24,24},{825,700}},{1,{24,24},{900,400}},{1,{24,24},{200,250}},{1,{24,24},{100,925}},{1,{24,24},{875,275}},{1,{24,24},{50,300}},{1,{24,24},{75,650}},{1,{24,24},{675,25}},{1,{24,24},{900,550}},{1,{24,24},{775,325}},{1,{24,24},{700,725}},{1,{24,24},{675,725}},{1,{24,24},{125,75}},{2,{24,24},{125,200}},{1,{24,24},{400,450}},{1,{24,24},{875,775}},{1,{24,24},{975,775}},{1,{24,24},{925,800}},{1,{24,24},{150,400}},{1,{24,24},{100,800}},{1,{24,24},{50,325}},{2,{24,24},{475,0}},{1,{24,24},{0,800}},{1,{24,24},{375,750}},{2,{24,24},{0,450}},{2,{24,24},{25,425}},{1,{24,24},{225,825}},{1,{24,24},{925,150}},{1,{24,24},{300,425}},{1,{24,24},{225,525}},{1,{24,24},{775,75}},{1,{24,24},{200,25}},{1,{24,24},{700,225}},{1,{24,24},{150,675}},{1,{24,24},{100,650}},{2,{24,24},{125,325}},{1,{24,24},{550,825}},{1,{24,24},{250,250}},{1,{24,24},{950,950}},{1,{24,24},{725,200}},{1,{24,24},{625,125}},{1,{24,24},{200,475}},{2,{24,24},{175,275}},{1,{24,24},{450,550}},{2,{24,24},{100,25}},{1,{24,24},{825,100}},{2,{24,24},{200,250}},{1,{24,24},{25,425}},{1,{24,24},{75,950}},{1,{24,24},{250,150}},{2,{24,24},{225,225}},{2,{24,24},{100,200}},{1,{24,24},{75,525}},{1,{24,24},{400,525}},{1,{24,24},{425,325}},{1,{24,24},{175,175}},{1,{24,24},{175,0}},{1,{24,24},{300,225}},{1,{24,24},{750,375}},{1,{24,24},{850,700}},{1,{24,24},{150,300}},{1,{24,24},{975,425}},{1,{24,24},{675,950}},{1,{24,24},{225,350}},{2,{24,24},{300,150}},{1,{24,24},{350,150}},{1,{24,24},{775,200}},{1,{24,24},{450,225}},{1,{24,24},{25,300}},{1,{24,24},{225,925}},{1,{24,24},{275,0}},{2,{24,24},{325,125}},{1,{24,24},{25,750}},{2,{24,24},{375,25}},{1,{24,24},{700,625}},{1,{24,24},{625,725}},{1,{24,24},{75,475}},{1,{24,24},{75,675}},{2,{24,24},{425,25}},{1,{24,24},{775,150}},{1,{24,24},{225,250}},{1,{24,24},{925,750}},{1,{24,24},{850,325}},{1,{24,24},{900,900}},{1,{24,24},{950,525}},{1,{24,24},{875,150}},{1,{24,24},{625,800}},{1,{24,24},{350,825}},{2,{24,24},{25,400}},{2,{24,24},{50,375}},{1,{24,24},{400,875}},{2,{24,24},{100,325}},{1,{24,24},{200,425}},{1,{24,24},{500,25}},{1,{24,24},{100,450}},{1,{24,24},{875,200}},{2,{24,24},{75,350}},{1,{24,24},{775,900}},{1,{24,24},{975,175}},{2,{24,24},{150,275}},{1,{24,24},{225,25}},{1,{24,24},{725,900}},{1,{24,24},{700,325}},{1,{24,24},{400,850}},{1,{24,24},{725,25}},{1,{24,24},{775,950}},{1,{24,24},{600,900}},{2,{24,24},{225,200}},{1,{24,24},{875,675}},{1,{24,24},{75,850}},{2,{24,24},{325,100}},{1,{24,24},{175,525}},{1,{24,24},{125,425}},{1,{24,24},{700,200}},{1,{24,24},{300,50}},{1,{24,24},{725,75}},{1,{24,24},{150,750}},{2,{24,24},{175,250}},{1,{24,24},{525,475}},{1,{24,24},{675,175}},{2,{24,24},{250,100}},{1,{24,24},{425,225}},{1,{24,24},{650,500}},{2,{24,24},{425,0}},{2,{24,24},{400,25}},{1,{24,24},{475,325}},{2,{24,24},{25,375}},{1,{24,24},{175,675}},{2,{24,24},{50,175}},{1,{24,24},{325,625}},{1,{24,24},{200,150}},{2,{24,24},{0,400}},{1,{24,24},{775,700}},{1,{24,24},{975,75}},{1,{24,24},{375,900}},{1,{24,24},{25,950}},{1,{24,24},{225,400}},{1,{24,24},{975,0}},{1,{24,24},{825,150}},{2,{24,24},{100,350}},{2,{24,24},{125,275}},{1,{24,24},{800,775}},{1,{24,24},{50,650}},{1,{24,24},{25,800}},{1,{24,24},{650,750}},{2,{24,24},{100,300}},{1,{24,24},{825,650}},{1,{24,24},{100,725}},{2,{24,24},{150,250}},{1,{24,24},{500,675}},{1,{24,24},{700,25}},{2,{24,24},{25,75}},{1,{24,24},{700,675}},{2,{24,24},{175,225}},{2,{24,24},{200,200}},{1,{24,24},{25,650}},{2,{24,24},{225,175}},{1,{24,24},{550,875}},{1,{24,24},{75,975}},{1,{24,24},{725,375}},{1,{24,24},{275,550}},{2,{24,24},{275,125}},{1,{24,24},{600,150}},{1,{24,24},{25,775}},{2,{24,24},{300,100}},{1,{24,24},{800,950}},{1,{24,24},{675,850}},{1,{24,24},{525,700}},{2,{24,24},{325,75}},{1,{24,24},{250,975}},{2,{24,24},{225,25}},{1,{24,24},{350,650}},{1,{24,24},{425,200}},{2,{24,24},{400,0}},{1,{24,24},{75,450}},{1,{24,24},{100,400}},{1,{24,24},{300,300}},{2,{24,24},{0,375}},{1,{24,24},{475,800}},{1,{24,24},{75,0}},{2,{24,24},{50,325}},{1,{24,24},{725,100}},{2,{24,24},{75,300}},{2,{24,24},{25,350}},{1,{24,24},{175,700}},{1,{24,24},{450,250}},{1,{24,24},{125,500}},{1,{24,24},{250,225}},{2,{24,24},{100,275}},{1,{24,24},{375,300}},{1,{24,24},{150,800}},{1,{24,24},{425,300}},{1,{24,24},{575,650}},{1,{24,24},{75,575}},{2,{24,24},{175,200}},{1,{24,24},{975,450}},{1,{24,24},{700,950}},{1,{24,24},{175,100}},{1,{24,24},{450,500}},{1,{24,24},{200,725}},{1,{24,24},{475,50}},{1,{24,24},{25,400}},{1,{24,24},{675,125}},{1,{24,24},{475,750}},{2,{24,24},{225,150}},{2,{24,24},{125,250}},{2,{24,24},{250,125}},{1,{24,24},{325,750}},{1,{24,24},{600,350}},{1,{24,24},{475,225}},{1,{24,24},{125,750}},{2,{24,24},{125,50}},{2,{24,24},{350,25}},{1,{24,24},{475,975}},{1,{24,24},{825,950}},{1,{24,24},{750,400}},{2,{24,24},{75,175}},{1,{24,24},{25,700}},{1,{24,24},{400,0}},{2,{24,24},{0,350}},{1,{24,24},{900,225}},{1,{24,24},{475,350}},{2,{24,24},{75,275}},{1,{24,24},{525,50}},{1,{24,24},{850,450}},{1,{24,24},{500,600}},{1,{24,24},{150,275}},{1,{24,24},{100,550}},{2,{24,24},{175,175}},{1,{24,24},{100,175}},{1,{24,24},{125,175}},{1,{24,24},{900,25}},{2,{24,24},{200,150}},{1,{24,24},{250,125}},{2,{24,24},{375,50}},{1,{24,24},{250,900}},{1,{24,24},{225,575}},{2,{24,24},{125,100}},{2,{24,24},{275,75}},{2,{24,24},{100,225}},{2,{24,24},{300,50}},{2,{24,24},{100,150}},{1,{24,24},{50,625}},{1,{24,24},{0,175}},{2,{24,24},{0,325}},{2,{24,24},{350,0}},{2,{24,24},{50,275}},{1,{24,24},{0,225}},{1,{24,24},{400,275}},{1,{24,24},{475,100}},{2,{24,24},{50,250}},{1,{24,24},{600,575}},{1,{24,24},{100,275}},{1,{24,24},{0,925}},{1,{24,24},{400,825}},{2,{24,24},{175,150}},{2,{24,24},{200,125}},{2,{24,24},{100,100}},{1,{24,24},{400,725}},{1,{24,24},{150,775}},{2,{24,24},{325,0}},{1,{24,24},{50,275}},{2,{24,24},{0,300}},{2,{24,24},{25,275}},{2,{24,24},{125,175}},{1,{24,24},{275,625}},{1,{24,24},{575,775}},{2,{24,24},{150,150}},{1,{24,24},{425,400}},{1,{24,24},{575,975}},{1,{24,24},{475,900}},{1,{24,24},{700,775}},{2,{24,24},{25,300}},{1,{24,24},{700,600}},{1,{24,24},{200,900}},{2,{24,24},{250,50}},{1,{24,24},{175,75}},{1,{24,24},{825,600}},{1,{24,24},{50,800}},{1,{24,24},{225,850}},{2,{24,24},{50,125}},{1,{24,24},{925,650}},{1,{24,24},{425,375}},{1,{24,24},{625,200}},{1,{24,24},{175,50}},{1,{24,24},{600,750}},{1,{24,24},{450,525}},{2,{24,24},{275,25}},{1,{24,24},{850,675}},{2,{24,24},{300,0}},{1,{24,24},{800,850}},{1,{24,24},{850,225}},{2,{24,24},{0,275}},{1,{24,24},{425,925}},{2,{24,24},{50,225}},{1,{24,24},{525,100}},{2,{24,24},{75,200}},{2,{24,24},{100,175}},{1,{24,24},{25,725}},{2,{24,24},{125,300}},{2,{24,24},{200,75}},{1,{24,24},{775,275}},{2,{24,24},{150,125}},{1,{24,24},{325,350}},{2,{24,24},{225,50}},{1,{24,24},{300,350}},{1,{24,24},{825,825}},{1,{24,24},{800,225}},{1,{24,24},{150,450}},{2,{24,24},{275,0}},{1,{24,24},{700,975}},{2,{24,24},{25,225}},{1,{24,24},{0,0}},{1,{24,24},{175,350}},{1,{24,24},{950,750}},{1,{24,24},{675,250}},{1,{24,24},{575,300}},{1,{24,24},{225,675}},{2,{24,24},{150,100}},{2,{24,24},{175,75}},{2,{24,24},{200,50}},{1,{24,24},{950,75}},{1,{24,24},{275,100}},{1,{24,24},{925,725}},{1,{24,24},{550,325}},{2,{24,24},{250,0}},{1,{24,24},{375,50}},{1,{24,24},{900,475}},{1,{24,24},{25,850}},{1,{24,24},{500,425}},{1,{24,24},{850,775}},{2,{24,24},{75,150}},{1,{24,24},{50,950}},{1,{24,24},{475,25}},{2,{24,24},{0,225}},{1,{24,24},{500,975}},{2,{24,24},{100,125}},{1,{24,24},{750,0}},{2,{24,24},{25,25}},{1,{24,24},{625,975}},{2,{24,24},{0,200}},{1,{24,24},{925,275}},{1,{24,24},{0,275}},{1,{24,24},{100,475}},{2,{24,24},{50,150}},{1,{24,24},{325,800}},{1,{24,24},{575,75}},{2,{24,24},{75,125}},{1,{24,24},{100,525}},{2,{24,24},{175,25}},{1,{24,24},{775,375}},{1,{24,24},{200,650}},{2,{24,24},{0,175}},{1,{24,24},{625,950}},{1,{24,24},{525,325}},{1,{24,24},{75,50}},{1,{24,24},{125,900}},{1,{24,24},{75,750}},{1,{24,24},{175,925}},{1,{24,24},{450,125}},{2,{24,24},{25,150}},{2,{24,24},{75,100}},{1,{24,24},{250,575}},{1,{24,24},{750,575}},{2,{24,24},{150,25}},{1,{24,24},{500,950}},{1,{24,24},{225,450}},{2,{24,24},{375,0}},{1,{24,24},{725,300}},{2,{24,24},{175,0}},{2,{24,24},{0,150}},{2,{24,24},{50,100}},{1,{24,24},{550,500}},{1,{24,24},{150,725}},{1,{24,24},{125,525}},{1,{24,24},{50,0}},{2,{24,24},{75,75}},{1,{24,24},{875,725}},{1,{24,24},{100,100}},{1,{24,24},{625,750}},{1,{24,24},{950,875}},{2,{24,24},{125,25}},{2,{24,24},{0,125}},{1,{24,24},{700,575}},{2,{24,24},{150,0}},{1,{24,24},{975,475}},{1,{24,24},{175,475}},{2,{24,24},{50,75}},{2,{24,24},{0,100}},{1,{24,24},{425,675}},{1,{24,24},{700,75}},{1,{24,24},{650,50}},{1,{24,24},{975,625}},{1,{24,24},{175,875}},{1,{24,24},{400,975}},{1,{24,24},{575,575}},{1,{24,24},{650,275}},{1,{24,24},{325,150}},{1,{24,24},{400,650}},{2,{24,24},{0,50}},{1,{24,24},{100,350}},{2,{24,24},{200,25}},{1,{24,24},{850,475}},{2,{24,24},{75,0}},{2,{24,24},{50,0}},{1,{24,24},{50,925}},{2,{24,24},{0,0}},{1,{24,24},{375,825}},{1,{24,24},{975,950}},{1,{24,24},{350,550}},{1,{24,24},{950,975}},{1,{24,24},{50,875}},{1,{24,24},{975,675}},{1,{24,24},{425,500}},{1,{24,24},{275,725}},{2,{24,24},{150,300}},{1,{24,24},{975,925}},{1,{24,24},{900,975}},{1,{24,24},{25,275}},{1,{24,24},{625,275}},{1,{24,24},{925,950}},{1,{24,24},{975,900}},{1,{24,24},{400,125}},{1,{24,24},{175,750}},{1,{24,24},{300,250}},{1,{24,24},{200,500}},{1,{24,24},{850,825}},{1,{24,24},{850,900}},{1,{24,24},{900,950}},{1,{24,24},{975,50}},{1,{24,24},{275,800}},{1,{24,24},{500,0}},{1,{24,24},{950,900}},{1,{24,24},{425,600}},{1,{24,24},{425,450}},{1,{24,24},{25,975}},{1,{24,24},{750,275}},{1,{24,24},{150,200}},{1,{24,24},{450,0}},{1,{24,24},{50,150}},{1,{24,24},{850,975}},{1,{24,24},{525,900}},{1,{24,24},{200,850}},{1,{24,24},{925,900}},{1,{24,24},{50,500}},{1,{24,24},{850,550}},{1,{24,24},{425,775}},{1,{24,24},{25,350}},{1,{24,24},{450,950}},{1,{24,24},{600,825}},{1,{24,24},{850,950}},{1,{24,24},{925,875}},{1,{24,24},{975,825}},{2,{24,24},{100,50}},{1,{24,24},{850,925}},{1,{24,24},{375,475}},{1,{24,24},{375,200}},{1,{24,24},{875,900}},{1,{24,24},{900,875}},{1,{24,24},{950,825}},{1,{24,24},{975,800}},{1,{24,24},{800,975}},{1,{24,24},{700,275}},{1,{24,24},{775,975}},{1,{24,24},{125,275}},{1,{24,24},{150,600}},{1,{24,24},{925,925}},{1,{24,24},{875,875}},{1,{24,24},{575,750}},{1,{24,24},{675,825}},{1,{24,24},{950,800}},{1,{24,24},{825,900}},{1,{24,24},{300,150}},{1,{24,24},{850,875}},{1,{24,24},{175,225}},{1,{24,24},{750,50}},{1,{24,24},{600,800}},{1,{24,24},{850,25}},{1,{24,24},{625,300}},{1,{24,24},{900,825}},{1,{24,24},{950,775}},{1,{24,24},{800,725}},{1,{24,24},{975,750}},{1,{24,24},{325,25}},{1,{24,24},{150,975}},{1,{24,24},{750,950}},{1,{24,24},{400,50}},{1,{24,24},{400,600}},{1,{24,24},{825,875}},{1,{24,24},{275,325}},{1,{24,24},{500,850}},{1,{24,24},{500,350}},{1,{24,24},{125,950}},{1,{24,24},{525,425}},{1,{24,24},{925,775}},{1,{24,24},{800,900}},{1,{24,24},{975,725}},{1,{24,24},{400,300}},{1,{24,24},{75,425}},{1,{24,24},{100,0}},{1,{24,24},{725,950}},{1,{24,24},{625,450}},{1,{24,24},{825,850}},{1,{24,24},{775,775}},{1,{24,24},{600,775}},{1,{24,24},{375,0}},{1,{24,24},{325,175}},{1,{24,24},{750,925}},{2,{24,24},{0,425}},{1,{24,24},{950,725}},{1,{24,24},{25,0}},{1,{24,24},{600,125}},{1,{24,24},{575,325}},{1,{24,24},{975,700}},{2,{24,24},{25,325}},{1,{24,24},{625,225}},{2,{24,24},{275,175}},{1,{24,24},{775,875}},{1,{24,24},{0,850}},{1,{24,24},{850,800}},{1,{24,24},{200,400}},{1,{24,24},{900,750}},{1,{24,24},{425,725}},{1,{24,24},{525,75}},{1,{24,24},{225,175}},{1,{24,24},{650,975}},{1,{24,24},{700,925}},{1,{24,24},{975,525}},{1,{24,24},{750,875}},{1,{24,24},{275,275}},{1,{24,24},{300,725}},{1,{24,24},{675,225}},{1,{24,24},{775,850}},{1,{24,24},{550,525}},{1,{24,24},{75,375}},{1,{24,24},{400,400}},{1,{24,24},{75,800}},{1,{24,24},{550,150}},{1,{24,24},{325,100}},{1,{24,24},{650,400}},{1,{24,24},{800,825}},{1,{24,24},{825,800}},{1,{24,24},{900,150}},{1,{24,24},{425,25}},{1,{24,24},{575,600}},{1,{24,24},{900,725}},{1,{24,24},{775,50}},{1,{24,24},{925,700}},{1,{24,24},{725,325}},{1,{24,24},{950,675}},{1,{24,24},{975,650}},{1,{24,24},{450,700}},{1,{24,24},{275,225}},{1,{24,24},{500,475}},{1,{24,24},{675,925}},{1,{24,24},{725,675}},{1,{24,24},{625,500}},{1,{24,24},{775,250}},{1,{24,24},{700,900}},{1,{24,24},{500,800}},{1,{24,24},{425,100}},{1,{24,24},{850,750}},{1,{24,24},{900,700}},{1,{24,24},{0,400}},{1,{24,24},{575,450}},{1,{24,24},{225,475}},{1,{24,24},{950,650}},{2,{24,24},{50,50}},{1,{24,24},{200,100}},{1,{24,24},{250,175}},{1,{24,24},{600,975}},{1,{24,24},{950,50}},{1,{24,24},{100,375}},{1,{24,24},{425,800}},{1,{24,24},{175,850}},{1,{24,24},{550,950}},{1,{24,24},{875,650}},{1,{24,24},{625,675}},{1,{24,24},{775,800}},{1,{24,24},{475,75}},{1,{24,24},{825,750}},{1,{24,24},{75,250}},{1,{24,24},{550,75}},{1,{24,24},{225,650}},{1,{24,24},{850,725}},{1,{24,24},{500,200}},{1,{24,24},{775,475}},{1,{24,24},{250,500}},{1,{24,24},{900,675}},{1,{24,24},{525,500}},{1,{24,24},{700,650}},{1,{24,24},{300,550}},{1,{24,24},{150,250}},{1,{24,24},{950,150}},{1,{24,24},{25,225}},{1,{24,24},{250,275}},{1,{24,24},{375,75}},{1,{24,24},{650,675}},{1,{24,24},{525,0}},{1,{24,24},{950,450}},{1,{24,24},{450,775}},{1,{24,24},{875,225}},{1,{24,24},{725,850}},{2,{24,24},{175,125}},{1,{24,24},{400,675}},{1,{24,24},{600,950}},{1,{24,24},{625,650}},{1,{24,24},{975,100}},{1,{24,24},{300,25}},{1,{24,24},{650,900}},{1,{24,24},{100,600}},{1,{24,24},{675,875}},{1,{24,24},{375,975}},{1,{24,24},{125,25}},{1,{24,24},{725,825}},{1,{24,24},{25,175}},{1,{24,24},{150,950}},{1,{24,24},{825,575}},{1,{24,24},{850,575}},{1,{24,24},{950,625}},{1,{24,24},{750,250}},{1,{24,24},{800,750}},{1,{24,24},{675,425}},{1,{24,24},{375,575}},{1,{24,24},{900,50}},{1,{24,24},{825,725}},{1,{24,24},{575,400}},{2,{24,24},{250,200}},{2,{24,24},{300,125}},{1,{24,24},{425,750}},{1,{24,24},{525,200}},{1,{24,24},{475,400}},{1,{24,24},{500,450}},{1,{24,24},{100,625}},{1,{24,24},{75,75}},{1,{24,24},{925,625}},{1,{24,24},{875,125}},{1,{24,24},{550,975}},{1,{24,24},{575,0}},{1,{24,24},{550,400}},{1,{24,24},{125,150}},{1,{24,24},{300,100}},{1,{24,24},{950,250}},{2,{24,24},{25,250}},{1,{24,24},{625,900}},{1,{24,24},{650,875}},{1,{24,24},{75,825}},{1,{24,24},{700,825}},{1,{24,24},{200,275}},{1,{24,24},{675,675}},{1,{24,24},{825,325}},{1,{24,24},{725,775}},{1,{24,24},{875,75}},{1,{24,24},{625,825}},{1,{24,24},{325,600}},{1,{24,24},{700,875}},{1,{24,24},{600,500}},{1,{24,24},{400,775}},{1,{24,24},{900,625}},{1,{24,24},{800,125}},{1,{24,24},{925,600}},{1,{24,24},{950,575}},{1,{24,24},{975,550}},{1,{24,24},{150,150}},{1,{24,24},{50,825}},{1,{24,24},{675,900}},{1,{24,24},{575,925}},{1,{24,24},{625,875}},{1,{24,24},{650,850}},{1,{24,24},{900,850}},{1,{24,24},{900,425}},{1,{24,24},{725,800}},{1,{24,24},{125,775}},{1,{24,24},{450,475}},{1,{24,24},{500,250}},{1,{24,24},{150,225}},{1,{24,24},{250,875}},{1,{24,24},{900,325}},{1,{24,24},{650,0}},{1,{24,24},{75,150}},{1,{24,24},{700,800}},{1,{24,24},{775,725}},{1,{24,24},{550,0}},{1,{24,24},{150,525}},{1,{24,24},{800,700}},{1,{24,24},{375,175}},{1,{24,24},{150,575}},{1,{24,24},{250,350}},{1,{24,24},{275,400}},{2,{24,24},{450,0}},{1,{24,24},{875,625}},{1,{24,24},{950,550}},{1,{24,24},{525,950}},{1,{24,24},{525,375}},{1,{24,24},{600,875}},{1,{24,24},{625,850}},{1,{24,24},{125,300}},{1,{24,24},{500,525}},{1,{24,24},{675,800}},{1,{24,24},{250,925}},{1,{24,24},{350,250}},{2,{24,24},{200,100}},{1,{24,24},{650,650}},{1,{24,24},{225,600}},{1,{24,24},{550,725}},{2,{24,24},{75,325}},{1,{24,24},{0,575}},{1,{24,24},{950,600}},{1,{24,24},{875,0}},{1,{24,24},{25,625}},{1,{24,24},{375,800}},{1,{24,24},{325,900}},{1,{24,24},{925,550}},{1,{24,24},{825,275}},{1,{24,24},{725,925}},{1,{24,24},{575,875}},{1,{24,24},{600,850}},{1,{24,24},{750,775}},{1,{24,24},{775,300}},{1,{24,24},{650,800}},{1,{24,24},{250,675}},{1,{24,24},{425,550}},{1,{24,24},{0,75}},{1,{24,24},{700,300}},{1,{24,24},{50,775}},{1,{24,24},{150,325}},{1,{24,24},{700,750}},{1,{24,24},{175,275}},{1,{24,24},{400,950}},{1,{24,24},{600,25}},{1,{24,24},{250,325}},{1,{24,24},{750,175}},{1,{24,24},{725,725}},{1,{24,24},{350,750}},{1,{24,24},{750,700}},{1,{24,24},{825,625}},{1,{24,24},{800,650}},{1,{24,24},{275,575}},{1,{24,24},{850,600}},{1,{24,24},{925,300}},{1,{24,24},{200,750}},{1,{24,24},{875,575}},{1,{24,24},{175,775}},{1,{24,24},{850,425}},{1,{24,24},{525,925}},{1,{24,24},{200,575}},{1,{24,24},{200,525}},{1,{24,24},{450,175}},{1,{24,24},{25,25}},{1,{24,24},{350,0}},{1,{24,24},{575,700}},{1,{24,24},{925,525}},{1,{24,24},{175,550}},{1,{24,24},{950,500}},{1,{24,24},{300,400}},{1,{24,24},{0,750}},{1,{24,24},{325,525}},{1,{24,24},{450,850}},{1,{24,24},{175,425}},{1,{24,24},{450,975}},{1,{24,24},{25,500}},{1,{24,24},{100,75}},{1,{24,24},{500,925}},{2,{24,24},{250,150}},{1,{24,24},{875,950}},{1,{24,24},{650,775}},{1,{24,24},{675,750}},{1,{24,24},{575,850}},{1,{24,24},{0,650}},{1,{24,24},{800,625}},{1,{24,24},{875,550}},{1,{24,24},{900,525}},{1,{24,24},{525,525}},{1,{24,24},{925,500}},{1,{24,24},{50,675}},{2,{24,24},{200,175}},{1,{24,24},{275,125}},{1,{24,24},{675,700}},{1,{24,24},{750,800}},{1,{24,24},{375,150}},{1,{24,24},{275,650}},{1,{24,24},{425,975}},{1,{24,24},{525,25}},{1,{24,24},{500,900}},{1,{24,24},{475,925}},{1,{24,24},{950,125}},{1,{24,24},{875,925}},{1,{24,24},{425,50}},{1,{24,24},{325,725}},{1,{24,24},{175,150}},{1,{24,24},{225,200}},{1,{24,24},{75,925}},{1,{24,24},{500,225}},{1,{24,24},{500,325}},{1,{24,24},{275,50}},{1,{24,24},{750,975}},{1,{24,24},{700,700}},{1,{24,24},{600,700}},{1,{24,24},{650,225}},{1,{24,24},{300,850}},{1,{24,24},{800,600}},{1,{24,24},{575,825}},{1,{24,24},{875,525}},{1,{24,24},{625,775}},{1,{24,24},{925,400}},{2,{24,24},{0,75}},{1,{24,24},{450,300}},{1,{24,24},{750,550}},{1,{24,24},{450,925}},{1,{24,24},{875,300}},{1,{24,24},{325,775}},{1,{24,24},{900,375}},{1,{24,24},{425,875}},{1,{24,24},{250,650}},{1,{24,24},{425,575}},{1,{24,24},{750,900}},{1,{24,24},{525,850}},{1,{24,24},{575,800}},{1,{24,24},{550,475}},{1,{24,24},{875,800}},{1,{24,24},{450,825}},{1,{24,24},{675,75}},{1,{24,24},{675,575}},{1,{24,24},{800,300}},{1,{24,24},{450,75}},{1,{24,24},{950,850}},{1,{24,24},{650,725}},{1,{24,24},{975,300}},{2,{24,24},{25,175}},{1,{24,24},{300,175}},{1,{24,24},{125,850}},{2,{24,24},{200,0}},{1,{24,24},{550,50}},{1,{24,24},{525,150}},{1,{24,24},{775,600}},{1,{24,24},{325,450}},{1,{24,24},{800,575}},{1,{24,24},{825,550}},{1,{24,24},{375,25}},{1,{24,24},{850,525}},{1,{24,24},{875,500}},{1,{24,24},{425,0}},{1,{24,24},{550,775}},{1,{24,24},{125,675}},{1,{24,24},{950,25}},{1,{24,24},{975,400}},{1,{24,24},{875,375}},{1,{24,24},{125,725}},{1,{24,24},{450,900}},{1,{24,24},{475,875}},{1,{24,24},{300,500}},{1,{24,24},{525,825}},{1,{24,24},{250,200}},{1,{24,24},{650,550}},{2,{24,24},{375,75}},{1,{24,24},{975,600}},{1,{24,24},{300,750}},{1,{24,24},{725,625}},{1,{24,24},{800,550}},{1,{24,24},{225,800}},{1,{24,24},{775,575}},{1,{24,24},{850,500}},{1,{24,24},{650,450}},{1,{24,24},{875,475}},{1,{24,24},{475,150}},{1,{24,24},{450,675}},{1,{24,24},{900,450}},{1,{24,24},{225,375}},{1,{24,24},{825,525}},{1,{24,24},{50,200}},{1,{24,24},{925,425}},{1,{24,24},{950,400}},{1,{24,24},{475,700}},{1,{24,24},{250,625}},{1,{24,24},{975,375}},{1,{24,24},{375,950}},{1,{24,24},{175,600}},{1,{24,24},{350,975}},{1,{24,24},{800,500}},{1,{24,24},{825,925}},{1,{24,24},{350,950}},{1,{24,24},{450,875}},{1,{24,24},{350,475}},{1,{24,24},{825,675}},{1,{24,24},{375,425}},{1,{24,24},{725,425}},{1,{24,24},{750,425}},{1,{24,24},{225,550}},{1,{24,24},{125,550}},{1,{24,24},{75,600}},{1,{24,24},{950,425}},{1,{24,24},{125,200}},{1,{24,24},{975,250}},{1,{24,24},{25,375}},{1,{24,24},{600,725}},{1,{24,24},{625,50}},{1,{24,24},{775,100}},{1,{24,24},{550,425}},{1,{24,24},{925,200}},{1,{24,24},{850,75}},{1,{24,24},{600,525}},{1,{24,24},{725,250}},{2,{24,24},{100,75}},{1,{24,24},{775,550}},{1,{24,24},{250,0}},{1,{24,24},{225,425}},{1,{24,24},{450,375}},{1,{24,24},{825,500}},{1,{24,24},{875,450}},{1,{24,24},{375,875}},{1,{24,24},{925,475}},{1,{24,24},{975,350}},{1,{24,24},{400,500}},{1,{24,24},{375,850}},{1,{24,24},{550,675}},{1,{24,24},{400,900}},{1,{24,24},{700,500}},{1,{24,24},{500,825}},{1,{24,24},{475,825}},{1,{24,24},{825,775}},{1,{24,24},{550,750}},{1,{24,24},{375,775}},{1,{24,24},{200,825}},{1,{24,24},{750,650}},{1,{24,24},{125,575}},{1,{24,24},{700,850}},{1,{24,24},{125,350}},{1,{24,24},{375,500}},{1,{24,24},{675,625}},{1,{24,24},{425,625}},{1,{24,24},{425,950}},{1,{24,24},{200,75}},{1,{24,24},{825,475}},{1,{24,24},{400,925}},{2,{24,24},{100,250}},{1,{24,24},{250,300}},{1,{24,24},{875,425}},{1,{24,24},{775,750}},{1,{24,24},{0,375}},{1,{24,24},{300,650}},{1,{24,24},{350,700}},{1,{24,24},{150,500}},{1,{24,24},{325,950}},{1,{24,24},{350,925}},{1,{24,24},{425,850}},{1,{24,24},{525,750}},{1,{24,24},{500,775}},{1,{24,24},{600,675}},{2,{24,24},{25,100}},{1,{24,24},{200,50}},{1,{24,24},{675,600}},{1,{24,24},{725,550}},{1,{24,24},{550,575}},{1,{24,24},{275,75}},{1,{24,24},{825,450}},{1,{24,24},{925,350}},{1,{24,24},{950,325}},{1,{24,24},{400,250}},{1,{24,24},{950,200}},{1,{24,24},{250,25}},{1,{24,24},{325,925}},{1,{24,24},{675,650}},{2,{24,24},{200,225}},{1,{24,24},{275,975}},{1,{24,24},{425,475}},{1,{24,24},{475,775}},{1,{24,24},{525,725}},{1,{24,24},{150,850}},{1,{24,24},{550,700}},{1,{24,24},{650,600}},{1,{24,24},{75,700}},{1,{24,24},{750,500}},{1,{24,24},{875,700}},{1,{24,24},{925,175}},{1,{24,24},{75,900}},{1,{24,24},{0,450}},{1,{24,24},{800,450}},{1,{24,24},{200,950}},{1,{24,24},{950,300}},{1,{24,24},{975,275}},{1,{24,24},{975,850}},{1,{24,24},{150,50}},{1,{24,24},{0,50}},{1,{24,24},{875,600}},{1,{24,24},{50,125}},{1,{24,24},{350,875}},{1,{24,24},{25,75}},{1,{24,24},{500,725}},{1,{24,24},{675,200}},{1,{24,24},{25,675}},{1,{24,24},{525,450}},{1,{24,24},{400,325}},{1,{24,24},{275,175}},{1,{24,24},{150,825}},{1,{24,24},{375,925}},{1,{24,24},{700,375}},{1,{24,24},{550,275}},{1,{24,24},{600,625}},{1,{24,24},{700,150}},{1,{24,24},{625,600}},{1,{24,24},{650,575}},{1,{24,24},{125,250}},{1,{24,24},{0,950}},{1,{24,24},{475,650}},{1,{24,24},{600,275}},{1,{24,24},{575,100}},{1,{24,24},{575,275}},{1,{24,24},{775,450}},{1,{24,24},{700,525}},{1,{24,24},{800,425}},{1,{24,24},{975,975}},{1,{24,24},{0,300}},{1,{24,24},{875,350}},{1,{24,24},{675,375}},{1,{24,24},{525,600}},{1,{24,24},{150,700}},{1,{24,24},{525,225}},{1,{24,24},{225,975}},{1,{24,24},{250,950}},{1,{24,24},{700,450}},{1,{24,24},{275,925}},{1,{24,24},{375,375}},{1,{24,24},{300,450}},{1,{24,24},{350,850}},{1,{24,24},{700,175}},{1,{24,24},{950,275}},{1,{24,24},{825,400}},{1,{24,24},{350,50}},{1,{24,24},{925,25}},{1,{24,24},{400,800}},{1,{24,24},{500,275}},{1,{24,24},{450,750}},{2,{24,24},{50,25}},{1,{24,24},{975,150}},{1,{24,24},{625,350}},{1,{24,24},{525,675}},{1,{24,24},{200,775}},{1,{24,24},{650,100}},{1,{24,24},{550,650}},{1,{24,24},{525,625}},{1,{24,24},{625,575}},{1,{24,24},{600,600}},{1,{24,24},{0,875}},{1,{24,24},{675,525}},{1,{24,24},{675,350}},{1,{24,24},{475,0}},{1,{24,24},{150,75}},{1,{24,24},{550,800}},{1,{24,24},{125,375}},{1,{24,24},{150,900}},{1,{24,24},{900,250}},{1,{24,24},{850,350}},{1,{24,24},{275,375}},{1,{24,24},{875,325}},{1,{24,24},{450,100}},{1,{24,24},{0,250}},{1,{24,24},{600,925}},{1,{24,24},{900,300}},{1,{24,24},{450,200}},{1,{24,24},{275,900}},{1,{24,24},{650,475}},{1,{24,24},{250,400}},{1,{24,24},{150,425}},{1,{24,24},{600,250}},{1,{24,24},{175,725}},{1,{24,24},{850,625}},{1,{24,24},{325,225}},{1,{24,24},{225,500}},{1,{24,24},{900,650}},{1,{24,24},{450,725}},{1,{24,24},{550,175}},{1,{24,24},{550,125}},{1,{24,24},{125,600}},{1,{24,24},{0,200}},{1,{24,24},{150,100}},{1,{24,24},{525,650}},{1,{24,24},{550,625}},{1,{24,24},{625,550}},{1,{24,24},{250,850}},{1,{24,24},{700,475}},{1,{24,24},{825,350}},{1,{24,24},{25,600}},{1,{24,24},{375,325}},{1,{24,24},{700,0}},{1,{24,24},{125,925}},{1,{24,24},{450,625}},{1,{24,24},{600,75}},{1,{24,24},{550,100}},{1,{24,24},{100,225}},{1,{24,24},{350,775}},{1,{24,24},{675,100}},{1,{24,24},{450,275}},{1,{24,24},{875,850}},{1,{24,24},{400,625}},{1,{24,24},{975,200}},{1,{24,24},{825,425}},{1,{24,24},{175,650}},{1,{24,24},{100,850}},{1,{24,24},{950,700}},{1,{24,24},{175,125}},{1,{24,24},{100,50}},{1,{24,24},{775,625}},{1,{24,24},{125,50}},{1,{24,24},{850,150}},{1,{24,24},{50,25}},{1,{24,24},{325,825}},{1,{24,24},{350,800}},{1,{24,24},{400,750}},{1,{24,24},{275,875}},{1,{24,24},{300,125}},{1,{24,24},{800,0}},{1,{24,24},{650,950}},{1,{24,24},{550,550}},{1,{24,24},{500,650}},{1,{24,24},{325,475}},{1,{24,24},{475,725}},{2,{24,24},{125,0}},{1,{24,24},{475,600}},{1,{24,24},{425,650}},{2,{24,24},{150,50}},{1,{24,24},{200,300}},{1,{24,24},{850,300}},{1,{24,24},{0,100}},{1,{24,24},{925,225}},{1,{24,24},{325,275}},{1,{24,24},{775,25}},{1,{24,24},{500,75}},{1,{24,24},{100,825}},{1,{24,24},{725,975}},{1,{24,24},{375,275}},{1,{24,24},{775,425}},{1,{24,24},{300,525}},{1,{24,24},{575,25}},{1,{24,24},{275,850}},{1,{24,24},{575,200}},{1,{24,24},{300,825}},{1,{24,24},{725,650}},{2,{24,24},{225,100}},{1,{24,24},{675,550}},{1,{24,24},{500,625}},{1,{24,24},{800,475}},{2,{24,24},{275,50}},{1,{24,24},{800,325}},{1,{24,24},{850,275}},{1,{24,24},{975,125}},{1,{24,24},{875,250}},{1,{24,24},{950,175}},{1,{24,24},{275,825}},{1,{24,24},{800,375}},{1,{24,24},{600,225}},{1,{24,24},{850,650}},{1,{24,24},{375,400}},{1,{24,24},{225,0}},{1,{24,24},{275,25}},{1,{24,24},{750,300}},{2,{24,24},{150,200}},{1,{24,24},{475,200}},{1,{24,24},{475,625}},{1,{24,24},{400,225}},{2,{24,24},{25,0}},{1,{24,24},{225,50}},{1,{24,24},{475,675}},{1,{24,24},{600,200}},{1,{24,24},{375,250}},{1,{24,24},{475,375}},{1,{24,24},{450,650}},{1,{24,24},{350,500}},{1,{24,24},{650,825}},{1,{24,24},{925,100}},{1,{24,24},{300,600}},{1,{24,24},{200,225}},{1,{24,24},{125,875}},{1,{24,24},{25,125}},{1,{24,24},{150,925}},{1,{24,24},{225,325}},{1,{24,24},{700,100}},{1,{24,24},{525,300}},{1,{24,24},{175,900}},{1,{24,24},{150,375}},{1,{24,24},{200,875}},{1,{24,24},{800,250}},{1,{24,24},{300,575}},{1,{24,24},{850,250}},{1,{24,24},{75,25}},{1,{24,24},{675,0}},{2,{24,24},{225,75}},{1,{24,24},{325,675}},{1,{24,24},{800,525}},{1,{24,24},{300,775}},{1,{24,24},{350,725}},{1,{24,24},{225,775}},{1,{24,24},{650,525}},{1,{24,24},{675,475}},{1,{24,24},{375,700}},{1,{24,24},{350,200}},{1,{24,24},{25,900}},{1,{24,24},{525,550}},{1,{24,24},{375,125}},{1,{24,24},{625,525}},{1,{24,24},{575,500}},{1,{24,24},{600,475}},{1,{24,24},{250,525}},{1,{24,24},{925,75}},{1,{24,24},{200,125}},{1,{24,24},{675,400}},{1,{24,24},{500,700}},{1,{24,24},{275,750}},{1,{24,24},{450,600}},{1,{24,24},{25,50}},{1,{24,24},{675,300}},{1,{24,24},{900,175}},{1,{24,24},{350,75}},{1,{24,24},{525,875}},{1,{24,24},{725,875}},{1,{24,24},{725,475}},{1,{24,24},{250,50}},{2,{24,24},{100,0}},{1,{24,24},{900,925}},{2,{24,24},{50,400}},{1,{24,24},{250,800}},{1,{24,24},{750,75}},{1,{24,24},{550,350}},{1,{24,24},{800,175}},{1,{24,24},{825,75}},{1,{24,24},{275,775}},{1,{24,24},{300,975}},{1,{24,24},{350,125}},{1,{24,24},{475,125}},{1,{24,24},{125,450}},{1,{24,24},{725,0}},{1,{24,24},{750,600}},{1,{24,24},{250,475}},{1,{24,24},{350,350}},{1,{24,24},{375,675}},{1,{24,24},{725,350}},{1,{24,24},{725,575}},{1,{24,24},{550,25}},{1,{24,24},{750,325}},{1,{24,24},{500,550}},{1,{24,24},{0,25}},{1,{24,24},{575,475}},{1,{24,24},{700,350}},{1,{24,24},{400,700}},{1,{24,24},{825,225}},{1,{24,24},{850,200}},{1,{24,24},{875,175}},{1,{24,24},{50,725}},{1,{24,24},{300,0}},{1,{24,24},{475,425}},{1,{24,24},{875,750}},{1,{24,24},{150,875}},{1,{24,24},{225,300}},{1,{24,24},{350,100}},{1,{24,24},{325,700}},{1,{24,24},{175,250}},{1,{24,24},{375,650}},{1,{24,24},{475,550}},{1,{24,24},{350,675}},{1,{24,24},{300,625}},{1,{24,24},{900,200}},{1,{24,24},{600,425}},{1,{24,24},{450,425}},{1,{24,24},{650,375}},{1,{24,24},{625,25}},{1,{24,24},{50,550}},{1,{24,24},{625,250}},{1,{24,24},{500,100}},{1,{24,24},{500,175}},{1,{24,24},{250,450}},{2,{24,24},{175,100}},{1,{24,24},{975,875}},{1,{24,24},{100,950}},{1,{24,24},{825,200}},{1,{24,24},{650,175}},{1,{24,24},{850,175}},{1,{24,24},{325,75}},{1,{24,24},{300,800}},{1,{24,24},{175,575}},{1,{24,24},{900,125}},{1,{24,24},{300,275}},{1,{24,24},{100,900}},{1,{24,24},{375,100}},{1,{24,24},{175,825}},{1,{24,24},{175,300}},{1,{24,24},{250,750}},{1,{24,24},{275,250}},{1,{24,24},{400,175}},{1,{24,24},{925,975}},{1,{24,24},{300,700}},{1,{24,24},{550,450}},{2,{24,24},{350,50}},{1,{24,24},{775,925}},{1,{24,24},{675,150}},{1,{24,24},{500,875}},{1,{24,24},{475,525}},{1,{24,24},{500,500}},{1,{24,24},{575,425}},{1,{24,24},{625,375}},{1,{24,24},{725,275}},{1,{24,24},{600,300}},{1,{24,24},{275,200}},{1,{24,24},{350,425}},{1,{24,24},{775,225}},{1,{24,24},{800,200}},{1,{24,24},{675,325}},{1,{24,24},{800,675}},{1,{24,24},{725,500}},{1,{24,24},{975,25}},{1,{24,24},{0,975}},{1,{24,24},{450,325}},{1,{24,24},{175,200}},{1,{24,24},{575,525}},{1,{24,24},{225,275}},{1,{24,24},{350,25}},{1,{24,24},{700,550}},{1,{24,24},{100,875}},{1,{24,24},{325,250}},{1,{24,24},{175,800}},{1,{24,24},{250,725}},{1,{24,24},{850,100}},{1,{24,24},{300,675}},{1,{24,24},{325,650}},{1,{24,24},{800,50}},{1,{24,24},{375,600}},{1,{24,24},{675,775}},{1,{24,24},{425,250}},{1,{24,24},{575,225}},{1,{24,24},{325,500}},{1,{24,24},{475,175}},{1,{24,24},{400,575}},{1,{24,24},{125,650}},{1,{24,24},{75,275}},{1,{24,24},{600,375}},{1,{24,24},{725,600}},{1,{24,24},{750,150}},{1,{24,24},{925,50}},{1,{24,24},{850,125}},{1,{24,24},{75,875}},{1,{24,24},{525,350}},{1,{24,24},{175,625}},{1,{24,24},{250,700}},{1,{24,24},{100,150}},{1,{24,24},{175,400}},{1,{24,24},{275,675}},{1,{24,24},{275,475}},{1,{24,24},{450,800}},{1,{24,24},{250,100}},{1,{24,24},{400,550}},{1,{24,24},{575,350}},{1,{24,24},{275,500}},{1,{24,24},{475,475}},{1,{24,24},{75,550}},{1,{24,24},{900,800}},{1,{24,24},{575,950}},{1,{24,24},{475,950}},{1,{24,24},{575,375}},{1,{24,24},{650,300}},{1,{24,24},{675,275}},{1,{24,24},{725,225}},{1,{24,24},{775,175}},{1,{24,24},{825,125}},{1,{24,24},{250,375}},{1,{24,24},{800,150}},{1,{24,24},{325,200}},{1,{24,24},{125,800}},{1,{24,24},{725,400}},{1,{24,24},{375,550}},{2,{24,24},{25,200}},{1,{24,24},{50,850}},{1,{24,24},{525,400}},{1,{24,24},{175,975}},{2,{24,24},{0,250}},{2,{24,24},{50,350}},{1,{24,24},{400,350}},{1,{24,24},{150,0}},{1,{24,24},{925,0}},{1,{24,24},{25,875}},{1,{24,24},{950,350}},{2,{24,24},{125,125}},{1,{24,24},{350,225}},{1,{24,24},{325,575}},{1,{24,24},{375,525}},{1,{24,24},{225,725}},{1,{24,24},{125,325}},{1,{24,24},{325,0}},{1,{24,24},{675,975}},{1,{24,24},{150,550}},{1,{24,24},{25,325}},{1,{24,24},{650,200}},{1,{24,24},{650,250}},{1,{24,24},{725,175}},{1,{24,24},{900,75}},{1,{24,24},{775,125}},{1,{24,24},{25,475}},{1,{24,24},{875,25}},{1,{24,24},{275,425}},{1,{24,24},{725,150}},{1,{24,24},{850,50}},{1,{24,24},{525,975}},{1,{24,24},{100,775}},{1,{24,24},{200,675}},{1,{24,24},{325,550}},{1,{24,24},{550,225}},{1,{24,24},{75,625}},{2,{24,24},{75,375}},{1,{24,24},{625,400}},{1,{24,24},{900,100}},{2,{24,24},{50,200}},{1,{24,24},{825,50}},{1,{24,24},{75,775}},{1,{24,24},{750,625}},{1,{24,24},{225,625}},{1,{24,24},{150,175}},{1,{24,24},{750,350}},{1,{24,24},{875,825}},{1,{24,24},{200,975}},{1,{24,24},{350,625}},{1,{24,24},{825,25}},{1,{24,24},{0,675}},{1,{24,24},{50,700}},{1,{24,24},{0,825}},{1,{24,24},{125,700}},{1,{24,24},{750,725}},{1,{24,24},{375,450}},{1,{24,24},{575,250}},{1,{24,24},{950,475}},{1,{24,24},{575,125}},{1,{24,24},{550,200}},{1,{24,24},{50,750}},{1,{24,24},{150,650}},{1,{24,24},{100,25}},{1,{24,24},{250,550}},{1,{24,24},{275,525}},{1,{24,24},{525,275}},{1,{24,24},{325,400}},{1,{24,24},{950,225}},{1,{24,24},{550,250}},{1,{24,24},{700,400}},{1,{24,24},{325,875}},{1,{24,24},{150,475}},{1,{24,24},{575,675}},{1,{24,24},{150,625}},{1,{24,24},{650,425}},{1,{24,24},{300,475}},{1,{24,24},{50,525}},{1,{24,24},{525,250}},{1,{24,24},{600,175}},{1,{24,24},{675,50}},{1,{24,24},{725,50}},{1,{24,24},{750,25}},{1,{24,24},{125,225}},{1,{24,24},{0,500}},{1,{24,24},{475,850}},{1,{24,24},{200,550}},{1,{24,24},{0,150}},{1,{24,24},{125,475}},{1,{24,24},{400,475}},{1,{24,24},{350,600}},{1,{24,24},{350,400}},{1,{24,24},{625,175}},{1,{24,24},{275,150}},{1,{24,24},{875,50}},{1,{24,24},{575,175}},{1,{24,24},{700,50}},{1,{24,24},{50,100}},{1,{24,24},{800,25}},{1,{24,24},{350,375}},{1,{24,24},{450,350}},{1,{24,24},{225,225}},{1,{24,24},{650,75}},{1,{24,24},{0,700}},{1,{24,24},{0,475}},{1,{24,24},{625,325}},{1,{24,24},{600,100}},{1,{24,24},{525,800}},{1,{24,24},{900,275}},{1,{24,24},{250,825}},{1,{24,24},{325,325}},{1,{24,24},{150,350}},{1,{24,24},{300,950}},{1,{24,24},{750,750}},{1,{24,24},{0,625}},{2,{24,24},{125,75}},{1,{24,24},{325,300}},{1,{24,24},{350,275}},{1,{24,24},{850,850}},{1,{24,24},{625,0}},{1,{24,24},{0,600}},{1,{24,24},{25,575}},{1,{24,24},{575,50}},{1,{24,24},{175,950}},{1,{24,24},{600,0}},{1,{24,24},{75,175}},{1,{24,24},{425,350}},{1,{24,24},{275,300}},{1,{24,24},{50,225}},{1,{24,24},{475,575}},{1,{24,24},{275,950}},{1,{24,24},{400,25}},{1,{24,24},{500,575}},{1,{24,24},{0,525}},{1,{24,24},{950,925}},{1,{24,24},{350,175}},{1,{24,24},{125,625}},{1,{24,24},{175,325}},{1,{24,24},{425,75}},{1,{24,24},{25,450}},{1,{24,24},{250,775}},{1,{24,24},{100,975}},{1,{24,24},{925,675}},{1,{24,24},{200,175}},{2,{24,24},{225,125}},{1,{24,24},{225,75}},{1,{24,24},{125,100}}}}}
    local v439: { string } = v438[1]
    local v440: { string } = v438[2]
    local v441: { [number]: { number | { number } } } = v438[3]

    v436.Icons = v439
    function v436.GetAsset(v442: string)
        local v443 = 48
        local v444 = table.find(v439, v442)
        if not v444 then
            return nil
        end

        local v445 = math.huge
        local v446 = v443
        for v447, v448 in v441 do
            local v449 = math.abs(v443 - v447)
            if v449 < v445 then
                v445 = v449
                v446 = v447
            end
        end

        local v450 = v441[v446][v444]
        if v450 then
            return {
                IconName = v442,
                Url = v440[v450[1]],
                ImageRectSize = Vector2.new(v450[2][1], v450[2][2]),
                ImageRectOffset = Vector2.new(v450[3][1], v450[3][2]),
            }
        end

        return nil
    end

    return v436
end

local v451 = v435()
v49:SetIconModule(v451)
v49.EmbeddedIconProvider = v451

-- The embedded provider is the default. Applications can replace it at runtime
-- through Library:SetIconModule(customProvider).

--// Lib Functions \\--
v49.Cursor = {}

function v49.Cursor:ResetCross()
    for v453, v454 in v420 do
        v49.Registry[v454].BackgroundColor3 = "WhiteColor"
        v454.BackgroundColor3 = v49.Scheme.WhiteColor
    end
end

function v49.Cursor:ResetIcon()
    v419.Visible = true
    v421.Visible = false
    v421.Size = UDim2.fromOffset(20, 20)
    v370(v421, { ImageColor3 = Color3.new(1, 1, 1) })
end

function v49.Cursor:ResetCursor()
    v49.Cursor:ResetCross()
    v49.Cursor:ResetIcon()
end

function v49.Cursor:ChangeCrossColor(v458: Color3)
    assert(typeof(v458) == "Color3", "Color3 expected.")
    for v459, v460 in v420 do
        v460.BackgroundColor3 = v458
        v49.Registry[v460].BackgroundColor3 = nil
    end
end

function v49.Cursor:ChangeIcon(v462: string)
    if not v462 or v462 == "" then
        v49.Cursor:ResetIcon()
        return
    end

    local v463 = v49:GetCustomIcon(v462)
    assert(v463, "Image must be a valid Roblox asset or a valid URL or a valid lucide icon.")

    v419.Visible = false
    v421 = v49:ApplyIcon(v421, v463)
    v421.Visible = true
end

function v49.Cursor:ChangeIconColor(v465: Color3)
    assert(typeof(v465) == "Color3", "Color3 expected.")
    v370(v421, { ImageColor3 = v465 })
end

function v49.Cursor:ChangeIconSize(v467: UDim2)
    assert(typeof(v467) == "UDim2", "UDim2 expected.")
    v421.Size = v467
end

--// DEPRECATED
function v49:ChangeCursorCrossColor(v469: Color3)
    warn("Obsidian:ChangeCursorCrossColor is deprecated, please use Obsidian.Cursor:ChangeCrossColor instead.")
    v49.Cursor:ChangeCrossColor(v469)
end

--// DEPRECATED
function v49:ResetCursorCross()
    warn("Obsidian:ResetCursorCross is deprecated, please use Obsidian.Cursor:ResetCross instead.")
    v49.Cursor:ResetCross()
end

--// DEPRECATED
function v49:ChangeCursorIcon(v472: string)
    warn("Obsidian:ChangeCursorIcon is deprecated, please use Obsidian.Cursor:ChangeIcon instead.")
    v49.Cursor:ChangeIcon(v472)
end

--// DEPRECATED
function v49:ChangeCursorIconColor(v474: Color3)
    warn("Obsidian:ChangeCursorIconColor is deprecated, please use Obsidian.Cursor:ChangeIconColor instead.")
    v49.Cursor:ChangeIconColor(v474)
end

--// DEPRECATED
function v49:ChangeCursorIconSize(v476: UDim2)
    warn("Obsidian:ChangeCursorIconSize is deprecated, please use Obsidian.Cursor:ChangeIconSize instead.")
    v49.Cursor:ChangeIconSize(v476)
end

--// DEPRECATED
function v49:ResetCursorIcon()
    warn("Obsidian:ResetCursorIcon is deprecated, please use Obsidian.Cursor:ResetIcon instead.")
    v49.Cursor:ResetIcon()
end

--// Colors \\--
function v49:GetBetterColor(v479: Color3, v480: number): Color3
    v480 = v480 * (v49.IsLightTheme and -4 or 2)
    return Color3.fromRGB(
        math.clamp(v479.R * 255 + v480, 0, 255),
        math.clamp(v479.G * 255 + v480, 0, 255),
        math.clamp(v479.B * 255 + v480, 0, 255)
    )
end

function v49:GetLighterColor(v482: Color3): Color3
    local v483, v484, v485 = v482:ToHSV()
    return Color3.fromHSV(v483, math.max(0, v484 - 0.1), math.min(1, v485 + 0.1))
end

function v49:GetDarkerColor(v487: Color3): Color3
    local v488, v489, v490 = v487:ToHSV()
    return Color3.fromHSV(v488, v489, v490 / 2)
end

--// Resonance v2.9 compatibility helper
function v49:GetSwatchBorder(v492: Color3): Color3
    if typeof(v492) ~= "Color3" then
        return Color3.fromRGB(190, 190, 190)
    end

    local v493 = (v492.R + v492.G + v492.B) / 3
    if v493 < 0.35 then
        return Color3.fromRGB(190, 190, 190)
    end

    return v49:GetDarkerColor(v492)
end

function v49:GetKeyString(v495: Enum.KeyCode)
    if v495.EnumType == Enum.KeyCode and v495.Value > 33 and v495.Value < 127 then
        return string.char(v495.Value)
    end

    return v495.Name
end

function v49:GetTextBounds(v497: string, v498: Font, v499: number, v500: number?): (number, number)
    local v501 = v49.DPIScale
    local v502 = Instance.new("GetTextBoundsParams")
    v502.Text = v497
    v502.RichText = true
    v502.Font = v498
    v502.Size = v499 * v501
    if v500 then
        v502.Width = v500 * v501
    else
        v502.Width = workspace.CurrentCamera.ViewportSize.X - 32
    end

    local v503 = v9:GetTextBoundsAsync(v502)
    return math.ceil(v503.X / v501), math.ceil(v503.Y / v501)
end

function v49:MouseIsOverFrame(v505: GuiObject, v506: Vector2): boolean
    local v507, v508 = v505.AbsolutePosition, v505.AbsoluteSize
    return v506.X >= v507.X
        and v506.X <= v507.X + v508.X
        and v506.Y >= v507.Y
        and v506.Y <= v507.Y + v508.Y
end

function v49:IsInsideFrame(v510: GuiObject, v511: GuiObject)
    local v512 = v511.AbsolutePosition
    local v513 = v511.AbsoluteSize

    local v514 = v510.AbsolutePosition
    local v515 = v510.AbsoluteSize

    return v512.X >= v514.X
        and v512.X + v513.X <= v514.X + v515.X
        and v512.Y >= v514.Y
        and v512.Y + v513.Y <= v514.Y + v515.Y
end

function v49:SafeCallback(v517: (...any) -> ...any, ...: any)
    if not (v517 and typeof(v517) == "function") then
        return
    end

    local v518 = table.pack(xpcall(v517, function(v519)
        task.defer(error, debug.traceback(v519, 2))
        if v49.NotifyOnError and v49.Notify then
            v49:Notify(v519)
        end

        return v519
    end, ...))

    if not v518[1] then
        return nil
    end

    return table.unpack(v518, 2, v518.n)
end

function GetOverlappingDraggable(v520: GuiObject, v521: Vector2?)
    local v522 = v521 or v520.AbsolutePosition
    local v523 = v520.AbsoluteSize

    for v524, v525 in ipairs(v49.DraggableElements) do
        if v525 == v520 or not v525.Visible or not v525.Parent then
            continue
        end

        local v526 = v525.AbsolutePosition
        local v527 = v525.AbsoluteSize

        if v522.X < v526.X + v527.X and
            v522.X + v523.X > v526.X and
            v522.Y < v526.Y + v527.Y and
            v522.Y + v523.Y > v526.Y then
            return v525
        end
    end

    return nil
end

function GetNonOverlappingPosition(v528: GuiObject, v529: UDim2?)
    local v530 = (workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(1920, 1080)) - Vector2.new(100, 100)
    local v531 = v529 and Vector2.new(v529.X.Offset, v529.Y.Offset) or Vector2.new(6, 6)
    local v532 = 6

    local v533 = v531.X
    local v534 = v531.Y

    local v535 = v528.AbsoluteSize
    if v535.X == 0 and v535.Y == 0 then
        v6.RenderStepped:Wait()
        v535 = v528.AbsoluteSize
    end

    if v535.X == 0 then v535 = Vector2.new(150, 40) end

    local v536 = v535.X

    while true do
        local v537 = GetOverlappingDraggable(v528, Vector2.new(v533, v534))
        if not v537 then
            break
        end

        if v537.AbsoluteSize.X > v536 then
            v536 = v537.AbsoluteSize.X
        end

        local v538 = v537.AbsolutePosition.Y + v537.AbsoluteSize.Y + v532
        if v538 + v535.Y > v530.Y - v532 then
            local v539 = v533 + v536 + v532

            if v539 + v535.X > v530.X - v532 then
                break
            end

            v534 = v531.Y
            v533 = v539
            v536 = v535.X
        else
            v534 = v538
        end
    end

    return UDim2.fromOffset(v533, v534)
end

function PositionDraggable(v540: GuiObject, v541: UDim2?)
    v540.Position = GetNonOverlappingPosition(v540, v541)
end

--// Window Snapping \\--
local function v542(): (Vector2, Vector2)
    local v543, v544, v545 = pcall(function()
        return v4:GetGuiInset()
    end)

    if v543 and v544 and v545 then
        return v544, v545
    end

    return Vector2.zero, Vector2.zero
end

local function v546(v547: Vector2, v548: Vector2, v549: number, v550: boolean)
    local v551, v552 = Vector2.zero, v548

    if v550 then
        local v553, v554 = v542()
        v551 = v553
        v552 = v548 - v554
    end

    local v555 = {
        LeftEdge = v551.X + v549,
        Center = v551.X + (v552.X - v551.X - v547.X) / 2,
        RightEdge = v552.X - v547.X - v549,
    }
    local v556 = {
        TopEdge = v551.Y + v549,
        Center = v551.Y + (v552.Y - v551.Y - v547.Y) / 2,
        BottomEdge = v552.Y - v547.Y - v549,
    }

    return v555, v556
end

local function v557(v558: number, v559: { [string]: number }, v560: number): (number?, string?)
    local v561, v562, v563 = nil, nil, v560

    for v564, v565 in v559 do
        local v566 = math.abs(v558 - v565)
        if v566 <= v563 then
            v563 = v566
            v561 = v564
            v562 = v565
        end
    end

    return v562, v561
end

local function v567(v568: string, v569: number, v570: number): number
    if v568 == "RightEdge" or v568 == "BottomEdge" then
        return v569 + v570
    elseif v568 == "Center" then
        return v569 + v570 / 2
    end

    return v569 -- LeftEdge / TopEdge
end

function v49:MakeDraggable(
    v572: GuiObject,
    v573: GuiObject,
    v574: boolean?,
    v575: boolean?,
    v576: { Enabled: boolean, Distance: number?, Margin: number?, AvoidCoreGui: boolean? }?
)
    local v577
    local v578
    local v579 = false
    local v580
    local v581
    local v582

    local v583, v584

    local function v585()
        if not v583 then
            v583 = v354("Frame", {
                BackgroundColor3 = "AccentColor",
                BackgroundTransparency = 0.25,
                BorderSizePixel = 0,
                AnchorPoint = Vector2.new(0.5, 0),
                Size = UDim2.new(0, 2, 1, 0),
                Visible = false,
                ZIndex = 10000,
                Parent = v413,
            })
        end

        if not v584 then
            v584 = v354("Frame", {
                BackgroundColor3 = "AccentColor",
                BackgroundTransparency = 0.25,
                BorderSizePixel = 0,
                AnchorPoint = Vector2.new(0, 0.5),
                Size = UDim2.new(1, 0, 0, 2),
                Visible = false,
                ZIndex = 10000,
                Parent = v413,
            })
        end

        return v583, v584
    end

    local function v586()
        if v583 then
            v583.Visible = false
        end
        if v584 then
            v584.Visible = false
        end
    end

    v581 = v573.InputBegan:Connect(function(v587: InputObject)
        if not v75(v587) or v575 and v49.CantDragForced then
            return
        end

        v577 = v587.Position
        v578 = v572.Position
        v579 = true

        v580 = v587.Changed:Connect(function()
            if v587.UserInputState ~= Enum.UserInputState.End then
                return
            end

            v579 = false
            v586()

            if v580 and v580.Connected then
                v580:Disconnect()
                v580 = nil
            end
        end)
    end)

    v582 = v8.InputChanged:Connect(function(v588: InputObject)
        if
            (not v574 and not v49.Toggled)
            or (v575 and v49.CantDragForced)
            or not (v413 and v413.Parent)
        then
            v579 = false
            v586()

            if v580 and v580.Connected then
                v580:Disconnect()
                v580 = nil
            end

            return
        end

        if v579 and v78(v588) then
            local v589 = v588.Position - v577
            local v590 = v578.X.Offset + v589.X
            local v591 = v578.Y.Offset + v589.Y

            if v576 and v576.Enabled then
                local v592 = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(1920, 1080)
                local v593 = v576.Distance or 28
                local v594 = v576.Margin or 8

                local v595 = v578.X.Scale * v592.X + v590
                local v596 = v578.Y.Scale * v592.Y + v591

                local v597 = v572.AbsoluteSize
                local v598, v599 = v546(v597, v592, v594, v576.AvoidCoreGui ~= false)
                local v600, v601 = v557(v595, v598, v593)
                local v602, v603 = v557(v596, v599, v593)

                if v600 then
                    v590 = v600 - v578.X.Scale * v592.X
                end
                if v602 then
                    v591 = v602 - v578.Y.Scale * v592.Y
                end

                local v604, v605 = v585()
                v604.Visible = v600 ~= nil
                if v600 then
                    v604.Position = UDim2.fromOffset(v567(v601, v600, v597.X), 0)
                end

                v605.Visible = v602 ~= nil
                if v602 then
                    v605.Position = UDim2.fromOffset(0, v567(v603, v602, v597.Y))
                end
            end

            v572.Position = UDim2.new(v578.X.Scale, v590, v578.Y.Scale, v591)
        end
    end)

    v49:GiveSignal(v582)
    v49:GiveSignal(v581)

    v572.Destroying:Once(function()
        if v582 and v582.Connected then
            v582:Disconnect()
        end

        if v581 and v581.Connected then
            v581:Disconnect()
        end

        if v580 and v580.Connected then
            v580:Disconnect()
        end

        if v583 then
            v583:Destroy()
        end
        if v584 then
            v584:Destroy()
        end

        local v606 = table.find(v49.Signals, v582)
        if v606 then
            table.remove(v49.Signals, v606)
        end

        local v607 = table.find(v49.Signals, v581)
        if v607 then
            table.remove(v49.Signals, v607)
        end
    end)
end

function v49:MakeResizable(v609: GuiObject, v610: GuiObject, v611: () -> ()?)
    local v612
    local v613
    local v614 = false
    local v615
    local v616
    local v617

    v616 = v610.InputBegan:Connect(function(v618: InputObject)
        if not v75(v618) then
            return
        end

        v612 = v618.Position
        v613 = v609.Size
        v614 = true

        v615 = v618.Changed:Connect(function()
            if v618.UserInputState ~= Enum.UserInputState.End then
                return
            end

            v614 = false
            if v615 and v615.Connected then
                v615:Disconnect()
                v615 = nil
            end
        end)
    end)

    v617 = v8.InputChanged:Connect(function(v619: InputObject)
        if not v609.Visible or not (v413 and v413.Parent) then
            v614 = false
            if v615 and v615.Connected then
                v615:Disconnect()
                v615 = nil
            end

            return
        end

        if v614 and v78(v619) then
            local v620 = v619.Position - v612
            v609.Size = UDim2.new(
                v613.X.Scale,
                math.clamp(v613.X.Offset + v620.X, v49.MinSize.X, math.huge),
                v613.Y.Scale,
                math.clamp(v613.Y.Offset + v620.Y, v49.MinSize.Y, math.huge)
            )
            if v611 then
                v49:SafeCallback(v611)
            end
        end
    end)

    v49:GiveSignal(v617)
    v49:GiveSignal(v616)

    v609.Destroying:Once(function()
        if v617 and v617.Connected then
            v617:Disconnect()
        end

        if v616 and v616.Connected then
            v616:Disconnect()
        end

        if v615 and v615.Connected then
            v615:Disconnect()
        end

        local v621 = table.find(v49.Signals, v617)
        if v621 then
            table.remove(v49.Signals, v621)
        end

        local v622 = table.find(v49.Signals, v616)
        if v622 then
            table.remove(v49.Signals, v622)
        end
    end)
end

function v49:MakeCover(v624: GuiObject, v625: string)
    local v626 = v54[v625] or { 0, 0 }
    local v627 = v55[v625] or { 1, 0.5 }

    local v628 = v354("Frame", {
        AnchorPoint = Vector2.new(v626[1], v626[2]),
        BackgroundColor3 = v624.BackgroundColor3,
        Position = UDim2.fromScale(v626[1], v626[2]),
        Size = UDim2.fromScale(v627[1], v627[2]),
        Parent = v624,
    })

    return v628
end

function v49:MakeLine(v630: GuiObject, v631)
    local v632 = v354("Frame", {
        AnchorPoint = v631.AnchorPoint or Vector2.zero,
        BackgroundColor3 = "OutlineColor",
        LayoutOrder = v631.LayoutOrder or 0,
        Position = v631.Position,
        Size = v631.Size,
        ZIndex = v631.ZIndex or v630.ZIndex,
        Parent = v630,
    })

    return v632
end

function v49:AddOutline(v634: GuiObject)
    local v635 = v354("UIStroke", {
        Color = "OutlineColor",
        Thickness = 1,
        ZIndex = 2,
        Parent = v634,
    })
    local v636 = v354("UIStroke", {
        Color = "DarkColor",
        Thickness = 1.5,
        ZIndex = 1,
        Parent = v634,
    })
    return v635, v636
end

function v49:AddBlank(v638: GuiObject, v639: UDim2)
    return v354("Frame", {
        BackgroundTransparency = 1,
        Size = v639 or UDim2.fromScale(0, 0),
        Parent = v638,
    })
end

--// Animations \\--
local v640 = setmetatable({}, { __mode = "k" })

function v49:PlayTabAnimation(v642, v643: boolean, v644: (() -> ())?, v645: any?)
    if type(v642) ~= "table" or not v642.Container then
        if v644 then
            v644()
        end

        return
    end

    local v646 = v642.Container :: Frame
    local v647 = v640[v646]
    if v647 then
        v99(v647, true)
        v640[v646] = nil
    end

    local v648 = v646.ZIndex
    if not (v49.Animations and v49.Animations.TabSwitch) then
        v646.Visible = v643
        v646.Position = UDim2.fromScale(0, 0)
        v646.ZIndex = v648

        if v644 then
            v644()
        end

        return
    end

    if v643 then
        local v649 = v49.TabTransitionInfo or TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
        local v650 = v49.TabSwipeOffset or 26
        local v651 = string.lower(v49.TabSwipeFrom or "bottom")
        local v652
        local v653 = {
            Left = UDim2.fromOffset(-v650, 0),
            Right = UDim2.fromOffset(v650, 0),
            Top = UDim2.fromOffset(0, -v650),
            Bottom = UDim2.fromOffset(0, v650),
        }

        v645 = v645 or v49.PreviousTab
        if v651 == "auto" and v645 then
            local v654 = v642.Button.LayoutOrder
            local v655 = v645.Button.LayoutOrder
            if v654 and v655 and v642.IsSubTab then
                v652 = v654 > v655 and v653.Right or v653.Left
            elseif v654 and v655 then -- this may be unnecessary but oh well
                v652 = v654 > v655 and v653.Top or v653.Bottom -- bigger order means its under the current button
            else
                v652 = v653.Bottom
            end
        elseif v651 == "left" then
            v652 = v653.Left
        elseif v651 == "top" then
            v652 = v653.Top
        elseif v651 == "right" then
            v652 = v653.Right
        else -- bottom (Default)
            v652 = v653.Bottom
        end

        v646.ZIndex = v648 + 1
        v646.Position = v652
        v646.Visible = true

        local v656 = v11:Create(v646, v649, {
            Position = UDim2.fromScale(0, 0)
        })

        v640[v646] = v656
        v656:Play()

        local v657; v657 = v656.Completed:Connect(function(v658)
            if v657 then
                v657:Disconnect()
            end

            if v640[v646] == v656 then
                v640[v646] = nil
            end

            if v658 == Enum.PlaybackState.Cancelled then
                return
            end

            v646.ZIndex = v648
            if v644 then
                v644()
            end
        end)
    else
        v646.Visible = false
        v646.Position = UDim2.fromScale(0, 0)
        v646.ZIndex = v648

        if v644 then
            v644()
        end
    end
end

--// Pop Out \\--
function v49:MakeBoxPopOut(v660: any, v661: {
    Enabled: boolean?,
    Header: GuiObject?,
    Children: (() -> { GuiObject })?,
    Before: (() -> ())?,
    After: (() -> ())?,
    MaxPopOutHeight: number?,
    PopOutWidth: number?,
})
    v660.PoppedOut = false
    v660.PopOutEnabled = v661.Enabled ~= false
    v660.PopOutFloat = nil
    v660.PopOutPlaceholder = nil
    v660.PopOutMaxHeight = if typeof(v661.MaxPopOutHeight) == "number" then v661.MaxPopOutHeight else nil
    v660.PopOutWidth = if typeof(v661.PopOutWidth) == "number" then v661.PopOutWidth else nil

    if not v660.PopOutEnabled then
        function v660:SetPoppedOut(v663: boolean, v664: UDim2) end
        function v660:TogglePoppedOut() end
        function v660:RefreshPopOutPlaceholder() end
        function v660:SetMaxPopOutHeight(v668: number?) end
        function v660:SetPopOutWidth(v670: number?) end
        return
    end

    local v671 = v660.BoxHolder
    local v672 = v660.Holder
    local v673 = v661.Header

    local v674
    local v675
    local v676
    local v677

    local v678: { GuiObject } = {}
    local v679: { [GuiObject]: Instance? } = {}
    local v680: { [GuiObject]: number } = {}

    local v681: "Idle" | "Holding" | "Dragging" = "Idle"
    local v682: InputObject?
    local v683: Vector2?

    local v684: UDim2?
    local v685: RBXScriptConnection?
    local v686 = false

    --// UI Handler
    local function v687(): number
        if typeof(v660.PopOutWidth) == "number" then
            return math.max(50, math.floor(v660.PopOutWidth + 0.5))
        end

        if typeof(v660.PopOutDockedWidth) == "number" then
            return math.max(50, math.floor(v660.PopOutDockedWidth + 0.5))
        end

        local v688 = v672.AbsoluteSize.X / v49.DPIScale
        if v688 < 50 then
            v688 = 200
        end

        return math.max(50, math.floor(v688 + 0.5))
    end

    local function v689()
        if not (v660.PoppedOut and v676) then
            return
        end

        v676.Size = UDim2.fromOffset(v687(), v676.Size.Y.Offset)
        if v660.Resize then
            v660:Resize()
        end
    end

    local function v690()
        if not v676 or not v416 then
            return
        end

        local v691 = v676.ZIndex
        for v692, v693 in v416:GetChildren() do
            if v693:IsA("GuiObject") and v693 ~= v676 then
                v691 = math.max(v691, v693.ZIndex)
            end
        end

        v676.ZIndex = v691 + 1
        if v676.Parent == v416 then
            v676.Parent = v417
        end
        v676.Parent = v416
    end

    local function v694()
        local v695 = v354("Frame", {
            AutomaticSize = Enum.AutomaticSize.Y,
            BackgroundColor3 = "BackgroundColor",
            BackgroundTransparency = 0.12,
            ClipsDescendants = true,
            Size = UDim2.new(1, 0, 0, 0),
            Parent = v671,
        })
        table.insert(
            v49.Corners,
            v354("UICorner", {
                CornerRadius = UDim.new(0, v49.CornerRadius),
                Parent = v695,
            })
        )
        v49:AddOutline(v695)

        v675 = v673:Clone()
        v675.Parent = v695
        v185(v673, v675)
        v195(v675)

        if v430 then
            local v696 = v49:CreateIcon(v430, {
                AnchorPoint = Vector2.new(1, 0.5),
                ImageColor3 = "WhiteColor",
                Position = UDim2.new(1, -8, 0.5, 0),
                Size = UDim2.fromOffset(22, 22),
                ZIndex = v675.ZIndex + 1,
                Parent = v695,
            }, true)
            v696.MouseButton1Click:Connect(function()
                v660:SetPoppedOut(false)
            end)
        end

        return v695
    end

    function v660:RefreshPopOutPlaceholder()
        if not v660.PoppedOut or not v674 or not v673 then
            return
        end

        if v675 then
            v675:Destroy()
            v675 = nil
        end

        v675 = v673:Clone()
        v675.Parent = v674
        v185(v673, v675)
        v195(v675)
    end

    function v660:SetPoppedOut(v699: boolean, v700: UDim2?)
        if not v660.PopOutEnabled or v660.Destroyed then
            return
        end

        v699 = v699 == true
        if v660.PoppedOut == v699 then
            if v699 and v700 and v676 then
                v676.Position = v700
            end
            return
        end

        if v699 then
            if v661.Before then
                v661.Before()
            end

            local v701 = if v661.Children then v661.Children() else { v672 }
            v678 = {}

            table.clear(v679)
            table.clear(v680)

            for v702, v703 in v701 do
                if not v703 or not v703.Parent then
                    continue
                end

                table.insert(v678, v703)
                v679[v703] = v703.Parent
                v680[v703] = v703.LayoutOrder
            end

            if #v678 == 0 then
                return
            end

            local v704 = v672.AbsoluteSize.X / v49.DPIScale
            if v704 < 50 then
                v704 = 200
            end
            v660.PopOutDockedWidth = math.max(50, math.floor(v704 + 0.5))

            local v705 = v687()

            local v706 = v672.AbsolutePosition
            v674 = v694()
            v660.PopOutPlaceholder = v674

            v676 = v354("Frame", {
                Active = true,
                AutomaticSize = Enum.AutomaticSize.Y,
                BackgroundTransparency = 1,
                Position = v700 or UDim2.fromOffset(
                    v706.X / v49.DPIScale,
                    v706.Y / v49.DPIScale
                ),
                Size = UDim2.fromOffset(v705, 0),
                ZIndex = 1,
                Parent = v416,
            })
            v677 = v354("UIScale", {
                Parent = v676,
            })
            table.insert(v49.Scales, v677)
            v677.Scale = v49.DPIScale - (tonumber(v49.ScalesOffset[v677]) or 0)

            v354("UIListLayout", {
                Padding = UDim.new(0, 6),
                Parent = v676,
            })

            for v707, v708 in v678 do
                v708.Parent = v676
            end

            if not table.find(v49.DraggableElements, v676) then
                table.insert(v49.DraggableElements, v676)
            end

            v660.PopOutFloat = v676
            v660.PoppedOut = true
            SyncPopOutVisibility(v660)
            v690()

            v676:GetPropertyChangedSignal("AbsolutePosition"):Connect(function()
                v660:Resize()
            end)

            if v661.After then
                v661.After()
            end

            return
        end

        if v676 then
            local v709 = table.find(v49.DraggableElements, v676)
            if v709 then
                table.remove(v49.DraggableElements, v709)
            end
        end

        if v677 then
            local v710 = table.find(v49.Scales, v677)
            if v710 then
                table.remove(v49.Scales, v710)
            end

            v677 = nil
        end

        for v711, v712 in v678 do
            if not v712 or not v712.Parent then
                continue
            end

            v712.Parent = v679[v712] or v671
            v712.LayoutOrder = v680[v712] or 0
        end

        if v674 then
            v674:Destroy()
            v674 = nil
        end
        
        v675 = nil

        if v676 then
            v676:Destroy()
            v676 = nil
        end

        v660.PopOutFloat = nil
        v660.PopOutPlaceholder = nil
        v660.PopOutDockedWidth = nil
        v660.PoppedOut = false

        table.clear(v678)
        table.clear(v679)
        table.clear(v680)

        if v661.After then
            v661.After()
        end
    end

    function v660:TogglePoppedOut()
        v660:SetPoppedOut(not v660.PoppedOut)
    end

    function v660:SetMaxPopOutHeight(v715: number?)
        if v715 ~= nil then
            assert(typeof(v715) == "number", "Height must be a number or nil")
            assert(v715 >= 0, "Height must be higher than 0")
        end

        v660.PopOutMaxHeight = v715
        if v660.PoppedOut and v660.Resize then
            v660:Resize()
        end
    end

    function v660:SetPopOutWidth(v717: number?)
        if v717 ~= nil then
            assert(typeof(v717) == "number", "Width must be a number or nil")
            assert(v717 >= 0, "Width must be higher than 0")
        end

        v660.PopOutWidth = v717
        v689()
    end

    --// Drag Handler
    local function v718()
        if v681 == "Idle" then
            return
        end

        local v719 = v681 == "Dragging"
        local v720 = v686
        v681 = "Idle"
        v682 = nil
        v683 = nil
        v684 = nil
        v686 = false

        if v685 and v685.Connected then
            v685:Disconnect()
            v685 = nil
        end

        if not v719 or not v660.PoppedOut or not v676 then
            return
        end

        local v721 = v676.AbsolutePosition + (v676.AbsoluteSize * 0.5)
        local v722 = false
        if v49.Toggled and v674 and v674.Parent then
            local v723 = v674.AbsolutePosition + (v674.AbsoluteSize * 0.5)
            v722 = (v721 - v723).Magnitude <= v49.PopOutSnapDistance
        end

        if v722 or (v720 and not v203(v721)) then
            v660:SetPoppedOut(false)
        end
    end

    local function v724(v725: InputObject)
        if v681 ~= "Idle" or v660.Destroyed or not (v413 and v413.Parent) then
            return
        end

        local v726 = Vector2.new(v725.Position.X, v725.Position.Y)
        local v727 = v206(v726)
        if v660.PoppedOut then
            if not v676 or v727 ~= v676 then
                return
            end
        elseif v727 ~= nil and not v673:IsDescendantOf(v727) then
            return
        end

        v681 = "Holding"
        v682 = v725
        v683 = Vector2.new(v725.Position.X, v725.Position.Y)
        v684 = nil
        v686 = false

        if v660.PoppedOut and v676 then
            v690()
        end

        v685 = v725.Changed:Connect(function()
            if v725.UserInputState == Enum.UserInputState.End then
                v718()
            end
        end)

        task.delay(v49.PopOutHoldTime, function()
            if (v681 :: any) ~= "Holding" or v682 ~= v725 then
                return
            end

            v681 = "Dragging"
            if v660.PoppedOut and v676 then
                v690()
                v684 = v676.Position
            end
        end)
    end

    local function v728(v729: InputObject)
        if v681 ~= "Dragging" or not v683 then
            return
        end
        if not (v413 and v413.Parent) then
            v718()
            return
        end

        local v730 = Vector2.new(v729.Position.X, v729.Position.Y)
        local v731 = v730 - v683

        if not v660.PoppedOut then
            if v731.Magnitude < v49.PopOutDragThreshold then
                return
            end

            v660:SetPoppedOut(true)
            if not v676 then
                return
            end

            v690()
            v684 = v676.Position
            v686 = true
        elseif v731.Magnitude >= v49.PopOutDragThreshold then
            v686 = true
        end

        if v676 and v684 then
            v676.Position = UDim2.new(
                v684.X.Scale,
                v684.X.Offset + v731.X,
                v684.Y.Scale,
                v684.Y.Offset + v731.Y
            )
        end
    end

    local function v732(v733: GuiObject)
        v49:GiveSignal(v733.InputBegan:Connect(function(v734: InputObject)
            if v75(v734) then
                v724(v734)
            end
        end))
    end

    v732(v673)
    for v735, v736 in v673:QueryDescendants("GuiObject:not(ImageButton)") do
        v732(v736)
    end

    v49:GiveSignal(v673.DescendantAdded:Connect(function(v737)
        if v737:IsA("GuiObject") and not v737:IsA("ImageButton") then
            v732(v737)
        end
    end))

    v49:GiveSignal(v8.InputChanged:Connect(function(v738: InputObject)
        if v78(v738) then
            v728(v738)
        end
    end))
end

--// Deprecated \\--
function v49:MakeOutline(v740: GuiObject, v741: number?, v742: number?)
    warn("Obsidian:MakeOutline is deprecated, please use Obsidian:AddOutline instead.")
    local v743 = v354("Frame", {
        BackgroundColor3 = "DarkColor",
        Position = UDim2.fromOffset(-2, -2),
        Size = UDim2.new(1, 4, 1, 4),
        ZIndex = v742,
        Parent = v740,
    })

    local v744 = v354("Frame", {
        BackgroundColor3 = "OutlineColor",
        Position = UDim2.fromOffset(1, 1),
        Size = UDim2.new(1, -2, 1, -2),
        ZIndex = v742,
        Parent = v743,
    })

    if v741 and v741 > 0 then
        v354("UICorner", {
            CornerRadius = UDim.new(0, v741 + 1),
            Parent = v743,
        })
        v354("UICorner", {
            CornerRadius = UDim.new(0, v741),
            Parent = v744,
        })
    end

    return v743, v744
end

function v49:AddDraggableLabel(...)
    local v746 = select(1, ...)
    local v747
    local v748
    local v749 = "left"

    if typeof(v746) == "table" then
        v747 = v746.Text
        v748 = v746.Icon
        v749 = v746.IconPosition or "left"
    elseif typeof(v746) == "string" then
        v747 = v746
        v748 = select(2, ...)
        v749 = select(3, ...) or "left"
    end

    if typeof(v749) ~= "string" then
        v749 = "left"
    end

    v749 = string.lower(v749)
    assert(v749 == "left" or v749 == "right", "Icon Position needs to be either 'left' or 'right'.")

    local v750 = {
        Connections = {},
        Destroyed = false
    }

    local v751
    local v752 = v354("TextLabel", {
        AutomaticSize = Enum.AutomaticSize.XY,
        BackgroundColor3 = "BackgroundColor",
        Size = UDim2.fromOffset(0, 0),
        Position = UDim2.fromOffset(6, 6),
        Text = v747,
        TextSize = 15,
        ZIndex = 1,
        Parent = v416,
    })

    table.insert(
        v49.Corners,
        v354("UICorner", {
            CornerRadius = UDim.new(0, v49.CornerRadius),
            Parent = v752,
        })
    )

    local v753 = v354("UIPadding", {
        PaddingBottom = UDim.new(0, 6),
        PaddingLeft = UDim.new(0, 12),
        PaddingRight = UDim.new(0, 12),
        PaddingTop = UDim.new(0, 6),
        Parent = v752,
    })
    table.insert(
        v49.Scales,
        v354("UIScale", {
            Parent = v752,
        })
    )

    v49:AddOutline(v752)
    v49:MakeDraggable(v752, v752, true)

    function v750:SetText(v755: string)
        v752.Text = v755
    end

    function v750:SetIcon(v757: string)
        v748 = v757

        local v758 = v748 and v102(tostring(v748)) ~= ""
        if v758 then
            local v759 = v49:GetCustomIcon(v748)
            assert(v759, "Icon must be a valid Roblox asset or a valid URL or a valid lucide icon.")

            v751 = if v751 then v49:ApplyIcon(v751, v759) else v49:CreateIcon(v759, {
                ImageColor3 = "FontColor",
                Size = UDim2.fromOffset(16, 16),
                ZIndex = 2,
                Parent = v752,
            })
        end

        if v751 then v751.Visible = v758 end
        v750:SetIconPosition(v749)
    end

    function v750:SetIconPosition(v761: string)
        v749 = string.lower(v761)
        assert(v749 == "left" or v749 == "right", "Icon Position needs to be either 'left' or 'right'.")

        local v762 = v748 and v102(tostring(v748)) ~= ""
        v753.PaddingLeft = UDim.new(0, (v762 and v749 == "left") and 34 or 12)
        v753.PaddingRight = UDim.new(0, (v762 and v749 == "right") and 34 or 12)

        if v751 then
            if v749 == "left" then
                v751.AnchorPoint = Vector2.new(0, 0.5)
                v751.Position = UDim2.new(0, -22, 0.5, 0)
            else
                v751.AnchorPoint = Vector2.new(1, 0.5)
                v751.Position = UDim2.new(1, 22, 0.5, 0)
            end
        end
    end

    function v750:SetVisible(v764: boolean)
        v752.Visible = v764
    end

    v750:SetIcon(v748)
    v750.Label = v752

    if not table.find(v49.DraggableElements, v752) then
        table.insert(v49.DraggableElements, v752)
    end

    PositionDraggable(v752, v752.Position)

    function v750:Destroy()
        v750.Destroyed = true

        if v750.Connections then
            for v766, v767 in v750.Connections do
                v767:Disconnect()
            end
        end

        local v768 = table.find(v49.DraggableElements, v752)
        if v768 then
            table.remove(v49.DraggableElements, v768)
        end

        if v752 then
            v752:Destroy()
        end
    end

    return v750
end

function v49:AddDraggableButton(...)
    local v770 = select(1, ...)

    local v771
    local v772
    local v773
    local v774

    if typeof(v770) == "table" then
        v771 = v770.Text
        v772 = v770.Callback or v770.Func
        v773 = v770.ExcludeScaling
        v774 = v770.ExcludeDragging
    elseif typeof(v770) == "string" then
        v771 = v770
        v772 = select(2, ...)
        v773 = select(3, ...)
        v774 = select(4, ...)
    end

    local v775 = {
        Connections = {},
        Destroyed = false
    }

    local v776 = v354("TextButton", {
        BackgroundColor3 = "BackgroundColor",
        Position = UDim2.fromOffset(6, 6),
        TextSize = 16,
        ZIndex = 1,
        Parent = v416,
    })
    table.insert(
        v49.Corners,
        v354("UICorner", {
            CornerRadius = UDim.new(0, v49.CornerRadius),
            Parent = v776,
        })
    )
    if not v773 then
        table.insert(
            v49.Scales,
            v354("UIScale", {
                Parent = v776,
            })
        )
    end
    v49:AddOutline(v776)

    local v777
    v776.InputBegan:Connect(function(v778: InputObject)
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

    function v775:SetText(v780: string)
        local v781, v782 = v49:GetTextBounds(v780, v49.Scheme.Font, 16)

        v776.Text = v780
        v776.Size = UDim2.fromOffset(v781 * 2, v782 * 2)
    end

    if not v774 then
        v49:MakeDraggable(v776, v776, true)
    end
    v775:SetText(v771)
    v775.Button = v776

    if not table.find(v49.DraggableElements, v776) then
        table.insert(v49.DraggableElements, v776)
    end

    PositionDraggable(v776, v776.Position)

    function v775:Destroy()
        v775.Destroyed = true

        if v775.Connections then
            for v784, v785 in v775.Connections do
                v785:Disconnect()
            end
        end

        local v786 = table.find(v49.DraggableElements, v776)
        if v786 then
            table.remove(v49.DraggableElements, v786)
        end

        if v776 then
            v776:Destroy()
        end
    end

    return v775
end

function v49:AddDraggableMenu(v788: string)
    local v789 = v354("Frame", {
        AutomaticSize = Enum.AutomaticSize.XY,
        BackgroundColor3 = "BackgroundColor",
        Position = UDim2.fromOffset(6, 6),
        Size = UDim2.fromOffset(0, 0),
        ZIndex = 1,
        Parent = v416,
    })
    table.insert(
        v49.Corners,
        v354("UICorner", {
            CornerRadius = UDim.new(0, v49.CornerRadius),
            Parent = v789,
        })
    )
    table.insert(
        v49.Scales,
        v354("UIScale", {
            Parent = v789,
        })
    )
    v49:AddOutline(v789)

    local v790 = v49:MakeLine(v789, {
        Position = UDim2.fromOffset(0, 34),
        Size = UDim2.new(1, 0, 0, 1),
    })

    local v791 = v354("TextLabel", {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 34),
        Text = v788,
        TextSize = 15,
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = v789,
    })
    local v792 = v354("UIPadding", {
        PaddingLeft = UDim.new(0, 12),
        PaddingRight = UDim.new(0, 12),
        Parent = v791,
    })

    local v793 = v354("Frame", {
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(0, 35),
        Size = UDim2.new(1, 0, 1, -35),
        Parent = v789,
    })
    v354("UIListLayout", {
        Padding = UDim.new(0, 7),
        Parent = v793,
    })
    v354("UIPadding", {
        PaddingBottom = UDim.new(0, 7),
        PaddingLeft = UDim.new(0, 7),
        PaddingRight = UDim.new(0, 7),
        PaddingTop = UDim.new(0, 7),
        Parent = v793,
    })

    v49:MakeDraggable(v789, v791, true)

    if not table.find(v49.DraggableElements, v789) then
        table.insert(v49.DraggableElements, v789)
    end

    PositionDraggable(v789, v789.Position)

    return v789, v793, v791, v790, v792
end

function v49:AddDraggableImageButton(...)
    local v795 = select(1, ...)

    local v796
    local v797
    local v798
    local v799
    local v800

    if typeof(v795) == "table" then
        v796 = v795.Icon
        v797 = v795.IconSize or 24
        v798 = v795.Callback or v795.Func
        v799 = v795.ExcludeScaling
        v800 = v795.ExcludeDragging
    elseif typeof(v795) == "string" or typeof(v795) == "number" then
        v796 = v795
        v797 = select(2, ...)
        v798 = select(3, ...)
        v799 = select(4, ...)
        v800 = select(5, ...)
    end

    local v801 = {}

    local v802 = v354("TextButton", {
        BackgroundColor3 = "BackgroundColor",
        Position = UDim2.fromOffset(6, 6),
        Size = UDim2.fromOffset(v797 + 12, v797 + 12),
        Text = "",
        ZIndex = 1,
        Parent = v416,
    })

    local v803 = v49:CreateIcon(nil, {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(v797, v797),
        ImageColor3 = "FontColor",
        ZIndex = 2,
        Parent = v802,
    })

    table.insert(
        v49.Corners,
        v354("UICorner", {
            CornerRadius = UDim.new(0, v49.CornerRadius),
            Parent = v802,
        })
    )
    if not v799 then
        table.insert(
            v49.Scales,
            v354("UIScale", {
                Parent = v802,
            })
        )
    end
    v49:AddOutline(v802)

    local v804
    v802.InputBegan:Connect(function(v805: InputObject)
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

    function v801:SetIcon(v807: string)
        v796 = v807 or v796

        local v808 = v49:GetCustomIcon(v796)
        assert(v808, "Icon must be a valid Roblox asset or a valid URL or a valid lucide icon.")

        v803 = v49:ApplyIcon(v803, v808)
    end

    function v801:SetIconSize(v810: number)
        v797 = v810
        v803.Size = UDim2.fromOffset(v797, v797)
        v802.Size = UDim2.fromOffset(v797 + 12, v797 + 12)
    end

    if not v800 then
        v49:MakeDraggable(v802, v802, true)
    end
    v801:SetIcon(v796)
    v801.Button = v802

    if not table.find(v49.DraggableElements, v802) then
        table.insert(v49.DraggableElements, v802)
    end

    PositionDraggable(v802, v802.Position)

    return v801
end

--// Watermark - Deprecated \\--
do
    local v811 = v49:AddDraggableLabel("")
    v811:SetVisible(false)

    function v49:SetWatermark(v813: string)
        warn("Watermark is deprecated, please use Library:AddDraggableLabel instead.")
        v811:SetText(v813)
    end

    function v49:SetWatermarkVisibility(v815: boolean)
        warn("Watermark is deprecated, please use Library:AddDraggableLabel instead.")
        v811:SetVisible(v815)
    end
end

--// Context Menu \\--
local v816

local function v817(v818: any?, v819: ((Menu: any) -> boolean)?)
    local v820 = {}

    while v816 and v816 ~= v818 and not v820[v816] do
        local v821 = v816
        if v819 and not v819(v821) then
            break
        end

        v820[v821] = true
        v821:Close()
    end
end

function v49:AddContextMenu(
    v823: GuiObject,
    v824: UDim2 | () -> (),
    v825: { [number]: number } | () -> {},
    v826: number?,
    v827: (Active: boolean) -> ()?,
    v828: boolean?,
    v829: ("top" | "bottom" | "no_left" | "no_top_left")?, -- stupid way of doing this
    v830: ("Dropdown" | "KeyPicker" | "none")?
)
    local v831
    local v832 = v823:FindFirstAncestorOfClass("ScreenGui")
    local v833 = v417
    if v832 and v832 ~= v413 and v49.ActiveLoading and v832 == v49.ActiveLoading.ScreenGui then
        v833 = v832
    end

    if v826 then
        v831 = v354("ScrollingFrame", {
            AutomaticCanvasSize = Enum.AutomaticSize.None,
            AutomaticSize = v826 == 1 and Enum.AutomaticSize.Y or Enum.AutomaticSize.None,
            BackgroundColor3 = "BackgroundColor",
            BottomImage = "rbxasset://textures/ui/Scroll/scroll-middle.png",
            CanvasSize = UDim2.fromOffset(0, 0),
            ScrollBarImageColor3 = "OutlineColor",
            ScrollBarThickness = v826 == 2 and 2 or 0,
            Size = typeof(v824) == "function" and v824() or v824,
            TopImage = "rbxasset://textures/ui/Scroll/scroll-middle.png",
            Visible = false,
            ZIndex = 1,
            Parent = v833,
        })
    else
        v831 = v354("Frame", {
            BackgroundColor3 = "BackgroundColor",
            Size = typeof(v824) == "function" and v824() or v824,
            Visible = false,
            ZIndex = 1,
            Parent = v833,
        })
    end
    table.insert(
        v49.Scales,
        v354("UIScale", {
            Parent = v831,
        })
    )

    v354("UIStroke", {
        Color = "OutlineColor",
        Parent = v831,
    })

    local v834;
    if v828 ~= true then
        if v829 == "top" then
            v834 = v354("UICorner", {
                TopLeftRadius = UDim.new(0, v49.CornerRadius / 2),
                TopRightRadius = UDim.new(0, v49.CornerRadius / 2),
                BottomRightRadius = UDim.new(0, 0),
                BottomLeftRadius = UDim.new(0, 0),
                Parent = v831,
            }); table.insert(v49.SpecificCorners, v834)
        elseif v829 == "bottom" then
            v834 = v354("UICorner", {
                TopLeftRadius = UDim.new(0, 0),
                TopRightRadius = UDim.new(0, 0),
                BottomRightRadius = UDim.new(0, v49.CornerRadius / 2),
                BottomLeftRadius = UDim.new(0, v49.CornerRadius / 2),
                Parent = v831,
            }); table.insert(v49.SpecificCorners, v834)
        elseif v829 == "no_left" then
            v834 = v354("UICorner", {
                TopLeftRadius = UDim.new(0, 0),
                TopRightRadius = UDim.new(0, v49.CornerRadius / 2),
                BottomRightRadius = UDim.new(0, v49.CornerRadius / 2),
                BottomLeftRadius = UDim.new(0, 0),
                Parent = v831,
            }); table.insert(v49.SpecificCorners, v834)
        elseif v829 == "no_top_left" then
            v834 = v354("UICorner", {
                TopLeftRadius = UDim.new(0, 0),
                TopRightRadius = UDim.new(0, v49.CornerRadius / 2),
                BottomRightRadius = UDim.new(0, v49.CornerRadius / 2),
                BottomLeftRadius = UDim.new(0, v49.CornerRadius / 2),
                Parent = v831,
            }); table.insert(v49.SpecificCorners, v834)
        else
            v834 = v354("UICorner", {
                CornerRadius = UDim.new(0, v49.CornerRadius / 2),
                Parent = v831,
            }); table.insert(v49.Corners, v834)
        end
    end

    local v835 = {
        Connections = {},
        Destroyed = false,

        Active = false,
        ActiveCallback = v827,

        Holder = v823,
        Menu = v831,
        Corner = v834,

        List = nil,
        Signal = nil,

        Size = v824,
        AutoSizeY = v826 == 1,

        OpenCloseTween = nil,
        Animated = function()
            if not v830 or v830 == "none" then
                return false
            end

            if not (v49.Animations and v49.Animations[v830] == true) then
                return false
            end

            return true, v49[string.format("%sTransitionInfo", v830)] or TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
        end
    }

    if v826 == 1 then
        v835.List = v354("UIListLayout", {
            Parent = v831,
        })
    end

    function v835:Open()
        if v816 == v835 then
            return
        end

        local v837 = nil
        local v838 = v816
        while v838 do
            if v823:IsDescendantOf(v838.Menu) then
                v837 = v838
                break
            end
            v838 = v838.ParentMenu
        end

        v817(v837)

        v835.ParentMenu = v837
        v816 = v835
        v835.Active = true
        v831.ZIndex = v837 and v837.Menu.ZIndex + 1 or 1

        local v839 = if v833 == v417 then v417 else v833
        v831.Parent = nil
        v831.Parent = v839

        if typeof(v825) == "function" then
            v831.Position = UDim2.fromOffset(
                math.floor(v823.AbsolutePosition.X + v825()[1]),
                math.floor(v823.AbsolutePosition.Y + v825()[2])
            )
        else
            v831.Position = UDim2.fromOffset(
                math.floor(v823.AbsolutePosition.X + v825[1]),
                math.floor(v823.AbsolutePosition.Y + v825[2])
            )
        end

        local v840 = typeof(v835.Size) == "function" and v835.Size() or v835.Size

        if typeof(v827) == "function" then
            v49:SafeCallback(v827, true)
        end

        if v835.OpenCloseTween then
            v99(v835.OpenCloseTween, true)
            v835.OpenCloseTween = nil
        end

        local v841, v842 = v835.Animated()
        if v841 == true then
            local v843 = v840
            if v835.AutoSizeY then
                local v844 = v831.AbsoluteSize.Y

                v831.AutomaticSize = Enum.AutomaticSize.None
                v843 = UDim2.new(v840.X.Scale, v840.X.Offset, 0, v844)
            end

            v831.Size = UDim2.new(v843.X.Scale, v843.X.Offset, 0, 0)
            v831.Visible = true

            local v845 = v11:Create(v831, v842, { Size = v843 })
            v835.OpenCloseTween = v845

            local v846; v846 = v49:GiveSignal(v845.Completed:Once(function()
                if v846 then
                    v846:Disconnect()
                end

                if v835.OpenCloseTween == v845 then
                    v99(v835.OpenCloseTween, true)
                    v835.OpenCloseTween = nil

                    if v835.AutoSizeY then
                        v831.AutomaticSize = Enum.AutomaticSize.Y
                    end
                end
            end))

            v845:Play()
        else
            v831.Size = v840
            v831.Visible = true
        end

        v835.Signal = v823:GetPropertyChangedSignal("AbsolutePosition"):Connect(function()
            if typeof(v825) == "function" then
                v831.Position = UDim2.fromOffset(
                    math.floor(v823.AbsolutePosition.X + v825()[1]),
                    math.floor(v823.AbsolutePosition.Y + v825()[2])
                )
            else
                v831.Position = UDim2.fromOffset(
                    math.floor(v823.AbsolutePosition.X + v825[1]),
                    math.floor(v823.AbsolutePosition.Y + v825[2])
                )
            end

            local v847 = v835.ParentMenu ~= nil or v49:IsInsideFrame(v49.WindowContainer, v823)
            if not v847 then
                for v848, v849 in v49.DraggableElements do
                    if not (v849 and v49:IsInsideFrame(v849, v823)) then
                        continue
                    end

                    v847 = true
                    break
                end
            end

            if not v847 and v835.Active then
                v835:Close()
            end
        end)
    end

    function v835:Close()
        if v816 ~= v835 then
            return
        end

        if v835.Signal then
            v835.Signal:Disconnect()
            v835.Signal = nil
        end

        v835.Active = false
        v816 = v835.ParentMenu
        v835.ParentMenu = nil

        if typeof(v827) == "function" then
            v49:SafeCallback(v827, false)
        end

        if v835.OpenCloseTween then
            v99(v835.OpenCloseTween, true)
            v835.OpenCloseTween = nil
        end

        local v851, v852 = v835.Animated()
        if v851 == true then
            if v835.AutoSizeY then
                v831.AutomaticSize = Enum.AutomaticSize.None
            end

            local v853 = v831.Size
            local v854 = UDim2.new(v853.X.Scale, v853.X.Offset, 0, 0)

            local v855 = v11:Create(v831, v852, { Size = v854 })
            v835.OpenCloseTween = v855

            local v856; v856 = v49:GiveSignal(v855.Completed:Once(function(v857)
                if v856 then
                    v856:Disconnect()
                end

                if v835.OpenCloseTween == v855 then
                    v99(v835.OpenCloseTween, true)
                    v835.OpenCloseTween = nil

                    v831.Visible = false
                    if v835.AutoSizeY then
                        v831.AutomaticSize = Enum.AutomaticSize.Y
                    end
                end
            end))

            v855:Play()
        else
            v831.Visible = false
        end
    end

    function v835:Toggle()
        if v835.Active then
            v835:Close()
        else
            v835:Open()
        end
    end

    function v835:SetSize(v860)
        v835.Size = v860
        v831.Size = typeof(v860) == "function" and v860() or v860
    end

    function v835:Destroy()
        v835.Destroyed = true

        if v835.Connections then
            for v862, v863 in v835.Connections do
                v863:Disconnect()
            end
        end

        if v835.Active then
            v817(v835)
            v835:Close()
        end

        if v835.OpenCloseTween then
            v99(v835.OpenCloseTween, true)
            v835.OpenCloseTween = nil
        end

        local v864 = table.find(v49.ContextMenus, v835)
        if v864 then
            table.remove(v49.ContextMenus, v864)
        end

        if v831 then
            v831:Destroy()
        end
    end

    table.insert(v49.ContextMenus, v835)
    return v835
end

v49:GiveSignal(v8.InputBegan:Connect(function(v865: InputObject)
    if v49.Unloaded then
        return
    end

    if v75(v865, true) then
        local v866 = v865.Position

        v817(nil, function(v867)
            return not (v49:MouseIsOverFrame(v867.Menu, v866) or v49:MouseIsOverFrame(v867.Holder, v866))
        end)
    end
end))

--// Tooltip \\--
local v868 = v354("TextLabel", {
    BackgroundColor3 = "BackgroundColor",
    TextSize = 14,
    TextWrapped = true,
    Visible = false,
    ZIndex = 30,
    Parent = v413,
})
v354("UIPadding", {
    PaddingBottom = UDim.new(0, 2),
    PaddingLeft = UDim.new(0, 4),
    PaddingRight = UDim.new(0, 4),
    PaddingTop = UDim.new(0, 2),
    Parent = v868,
})
table.insert(
    v49.Scales,
    v354("UIScale", {
        Parent = v868,
    })
)
v354("UIStroke", {
    Color = "OutlineColor",
    Parent = v868,
})
table.insert(
    v49.Corners,
    v354("UICorner", {
        CornerRadius = UDim.new(0, v49.CornerRadius / 2),
        Parent = v868,
    })
)

local v869 = 0
local v870 = ""
local v871 = 0

local function v872(v873: boolean?)
    if v49.Unloaded or not v868.Visible then
        return
    end

    local v874 = math.max(
        40,
        (workspace.CurrentCamera.ViewportSize.X - v868.AbsolutePosition.X - 8) / v49.DPIScale
    )

    if
        not v873
        and v868.Text == v870
        and math.abs(v874 - v871) < 1
        and v868.Size.X.Offset > 0
    then
        return
    end

    v869 += 1
    local v875 = v869
    local v876 = v868.Text

    local v877, v878 = v49:GetTextBounds(v876, v868.FontFace, v868.TextSize, v874)
    if v875 ~= v869 or v868.Text ~= v876 then
        return
    end

    v870 = v876
    v871 = v874
    v868.Size = UDim2.fromOffset(v877 + 8, v878 + 4)
end

v868:GetPropertyChangedSignal("AbsolutePosition"):Connect(function()
    v872(false)
end)

local v879
function v49:AddTooltip(v881: string, v882: string, v883: GuiObject)
    local v884 = {
        Disabled = false,
        Hovering = false,
        Signals = {},
    }

    local function v885()
        if
            v879 == v883
            or v49.ActiveDialog
            or (v816 and not v883:IsDescendantOf(v816.Menu) and v49:MouseIsOverFrame(v816.Menu, v17))
            or (v884.Disabled and typeof(v882) ~= "string")
            or (not v884.Disabled and typeof(v881) ~= "string")
        then
            return
        end
        v879 = v883

        local v886 = v883:FindFirstAncestorOfClass("ScreenGui")
        if v886 and v886 ~= v413 and v49.ActiveLoading and v886 == v49.ActiveLoading.ScreenGui then
            v868.Parent = v886
        else
            v868.Parent = v413
        end

        v868.Text = v884.Disabled and v882 or v881
        v868.Position = UDim2.fromOffset(
            v17.X + (v49.ShowCustomCursor and 8 or 14),
            v17.Y + (v49.ShowCustomCursor and 8 or 12)
        )
        v868.Visible = true
        v872(true)

        while
            (v49.Toggled or v49.ActiveLoading)
            and not v49.ActiveDialog
            and v49:MouseIsOverFrame(v883, v17)
            and not (v816 and not v883:IsDescendantOf(v816.Menu) and v49:MouseIsOverFrame(v816.Menu, v17))
        do
            v868.Position = UDim2.fromOffset(
                v17.X + (v49.ShowCustomCursor and 8 or 14),
                v17.Y + (v49.ShowCustomCursor and 8 or 12)
            )

            v6.RenderStepped:Wait()
        end

        v868.Visible = false
        v879 = nil
    end

    local function v887(v888: RBXScriptConnection | RBXScriptSignal)
        local v889 = typeof(v888)
        if v888 and (v889 == "RBXScriptConnection" or v889 == "RBXScriptSignal") then
            table.insert(v884.Signals, v888)
        end

        return v888
    end

    v887(v883.MouseEnter:Connect(v885))
    v887(v883.MouseMoved:Connect(v885))
    v887(v883.MouseLeave:Connect(function()
        if v879 ~= v883 then
            return
        end

        v868.Visible = false
        v879 = nil
    end))

    function v884:Destroy()
        for v891 = #v884.Signals, 1, -1 do
            local v892 = table.remove(v884.Signals, v891)
            if v892 and v892.Connected then
                v892:Disconnect()
            end
        end

        if v879 == v883 then
            if v868 then
                v868.Visible = false
            end

            v879 = nil
        end
    end

    table.insert(v22, v868)
    return v884
end

function v49:OnUnload(v894)
    table.insert(v49.UnloadSignals, v894)
end

local v895, v896 = {}, {}
do
    local v897 = {}

    function v897:AddKeyPicker(v899, v900)
        if v898.Destroyed then return nil end

        v900 = v49:Validate(v900, v50.KeyPicker)

        local v901 = v898
        local v902 = v901.TextLabel

        if v901.Type == "Button" or v901.Type == "SubButton" then
            assert(v900.Mode == "Press", "KeyPicker on Buttons can only be applied with the 'Press' mode.")

            v902 = v901.Base
        end

        local v903 = {
            Connections = {},

            Text = v900.Text,
            Value = v900.Default, -- Key
            Modifiers = v900.DefaultModifiers, -- Modifiers
            DisplayValue = v900.Default, -- Picker Text

            Blacklisted = v900.Blacklisted,
            BlacklistedModifiers = v900.BlacklistedModifiers,
            Whitelisted = v900.Whitelisted,
            WhitelistedModifiers = v900.WhitelistedModifiers,

            Toggled = false,
            Mode = v900.Mode,
            SyncToggleState = v900.SyncToggleState,

            NoUI = v900.NoUI == true,
            MenuVisible = v900.NoUI ~= true,

            Callback = v900.Callback,
            ChangedCallback = v900.ChangedCallback,
            Changed = v900.Changed,
            Clicked = v900.Clicked,

            Type = "KeyPicker",
            Idx = v899,
        }

        if v903.Mode == "Press" then
            assert(v901.Type == "Label" or v901.Type == "Button" or v901.Type == "SubButton", "KeyPicker with the mode 'Press' can be only applied on Labels and Buttons.")

            v903.SyncToggleState = false
            v900.Modes = { "Press" }
            v900.Mode = "Press"
        end

        if v903.SyncToggleState then
            v900.Modes = { "Toggle", "Hold" }

            if not table.find(v900.Modes, v900.Mode) then
                v900.Mode = "Toggle"
            end
        end

        local v904 = false
        local v905 = v901.Type == "Button" or v901.Type == "SubButton"

        -- Special Keys
        local v906 = {
            ["MB1"] = Enum.UserInputType.MouseButton1,
            ["MB2"] = Enum.UserInputType.MouseButton2,
            ["MB3"] = Enum.UserInputType.MouseButton3,
        }

        local v907 = {
            [Enum.UserInputType.MouseButton1] = "MB1",
            [Enum.UserInputType.MouseButton2] = "MB2",
            [Enum.UserInputType.MouseButton3] = "MB3",
        }

        -- Modifiers
        local v908 = {
            ["LAlt"] = Enum.KeyCode.LeftAlt,
            ["RAlt"] = Enum.KeyCode.RightAlt,

            ["LCtrl"] = Enum.KeyCode.LeftControl,
            ["RCtrl"] = Enum.KeyCode.RightControl,

            ["LShift"] = Enum.KeyCode.LeftShift,
            ["RShift"] = Enum.KeyCode.RightShift,

            ["Tab"] = Enum.KeyCode.Tab,
            ["CapsLock"] = Enum.KeyCode.CapsLock,
        }

        local v909 = {
            [Enum.KeyCode.LeftAlt] = "LAlt",
            [Enum.KeyCode.RightAlt] = "RAlt",

            [Enum.KeyCode.LeftControl] = "LCtrl",
            [Enum.KeyCode.RightControl] = "RCtrl",

            [Enum.KeyCode.LeftShift] = "LShift",
            [Enum.KeyCode.RightShift] = "RShift",

            [Enum.KeyCode.Tab] = "Tab",
            [Enum.KeyCode.CapsLock] = "CapsLock",
        }

        local v910 = function(v911)
            return v911.UserInputType == Enum.UserInputType.Keyboard and v909[v911.KeyCode] ~= nil
        end

        local v912 = function()
            local v913 = {}

            for v914, v915 in v908 do
                if table.find(v913, v914) then
                    continue
                end
                if not v8:IsKeyDown(v915) then
                    continue
                end

                table.insert(v913, v914)
            end

            return v913
        end

        local v916 = function(v917)
            if not (typeof(v917) == "table" and v87(v917) > 0) then
                return true
            end

            local v918 = v912()
            local v919 = true

            for v920, v921 in v917 do
                if table.find(v918, v921) then
                    continue
                end

                v919 = false
                break
            end

            return v919
        end

        local v922 = function(v923)
            if not v923 then
                return false
            end

            if v907[v923.UserInputType] ~= nil then
                return v8:IsMouseButtonPressed(v923.UserInputType)
                    and not v8:GetFocusedTextBox()
            elseif v923.UserInputType == Enum.UserInputType.Keyboard then
                return v8:IsKeyDown(v923.KeyCode) and not v8:GetFocusedTextBox()
            else
                return false
            end
        end

        local v924 = function(v925)
            local v926 = {}

            for v927, v928 in v925 do
                table.insert(v926, v908[v928])
            end

            return v926
        end

        local v929 = function(v930)
            if typeof(v930) ~= "table" then
                return {}
            end

            local v931 = {}

            for v932, v933 in v930 do
                if not v908[v933] then
                    continue
                end

                table.insert(v931, v933)
            end

            return v931
        end

        v903.Modifiers = v929(v903.Modifiers)

        local v934 = true
        local v935 = nil
        local v936 = 85
        local v937

        local v938
        local v939
        local v940 = function(v941)
            if v941 ~= Enum.PlaybackState.Completed then
                return
            end

            task.wait(1.5)
            if v939 then
                v939:Play()
            end
        end

        local v942 = function(v943)
            if v943 ~= Enum.PlaybackState.Completed then
                return
            end

            task.wait(1.5)
            if v938 then
                v938:Play()
            end
        end

        local v944, v945
        local v946 = function()
            if v944 then
                v944:Disconnect()
                v944 = nil
            end

            if v945 then
                v945:Disconnect()
                v945 = nil
            end

            if v938 then
                v99(v938, true)
                v938 = nil
            end

            if v939 then
                v99(v939, true)
                v939 = nil
            end

            v6.RenderStepped:Wait()
        end

        local v947 = v354("TextButton", {
            BackgroundColor3 = "MainColor",
            Size = UDim2.fromOffset(21, 21),
            Text = (v905 and v934) and "" or v903.Value,
            TextSize = 14,
            TextTransparency = 0.4,
            Parent = v902,
        })

        if v905 and v934 then
            v947.ClipsDescendants = true

            v937 = v354("TextLabel", {
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 1, 0),
                Position = UDim2.new(0, 0, 0, 0),
                Text = v903.Value,
                TextSize = 14,
                TextXAlignment = Enum.TextXAlignment.Center,
                Parent = v947,
            })
        end

        v354("UIStroke", {
            Color = "OutlineColor",
            Parent = v947,
        })

        local v948 = v354("UICorner", {
            TopLeftRadius = UDim.new(0, v49.CornerRadius / 2),
            TopRightRadius = UDim.new(0, v49.CornerRadius / 2),
            BottomRightRadius = UDim.new(0, v49.CornerRadius / 2),
            BottomLeftRadius = UDim.new(0, v49.CornerRadius / 2),
            Parent = v947,
        }); table.insert(v49.SpecificCorners, v948)

        local v949 = nil

        local function v950(v951: number)
            v99(v949)
            v949 = nil

            v947.TextTransparency = v951
            if v937 then
                v937.TextTransparency = v951
            end
        end

        local function v952(v953: number)
            v99(v949)

            v949 = v11:Create(v947, v49.TweenInfo, {
                TextTransparency = v953,
            })
            v949:Play()

            if v937 then
                v11:Create(v937, v49.TweenInfo, {
                    TextTransparency = v953,
                }):Play()
            end
        end

        table.insert(v903.Connections, v947.MouseEnter:Connect(function()
            if v901.Disabled then
                return
            end

            v952(0)
        end))

        table.insert(v903.Connections, v947.MouseLeave:Connect(function()
            if v901.Disabled then
                return
            end

            v952(0.4)
        end))

        if v905 then
            local v954 = v354("Frame", {
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, 21),
                Parent = v902.Parent,
            })

            v354("UIListLayout", {
                FillDirection = Enum.FillDirection.Horizontal,
                Padding = UDim.new(0, 6),
                Parent = v954,
            })

            v354("UIFlexItem", {
                FlexMode = Enum.UIFlexMode.Fill,
                Parent = v902,
            })

            v902.Parent = v954
            v947.Parent = v954

            v947.Size = UDim2.new(0, 18, 1, 0)
        end

        local v955 = { Normal = v903.Mode ~= "Toggle" }
        do
            local v956 = v354("TextButton", {
                BackgroundColor3 = "MainColor",
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, 16),
                Text = "",
                Visible = not v900.NoUI,
                Parent = v49.KeybindContainer,
            })
            table.insert(
                v49.Corners,
                v354("UICorner", {
                    CornerRadius = UDim.new(0, v49.CornerRadius / 2),
                    Parent = v956,
                })
            )
            local v957 = v354("UIStroke", {
                Color = "OutlineColor",
                Enabled = false,
                Parent = v956,
            })
            local v958 = v354("UIPadding", {
                Parent = v956,
            })

            local v959 = v354("TextLabel", {
                AutomaticSize = Enum.AutomaticSize.X,
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(0, 1),
                Text = "",
                TextSize = 14,
                TextTransparency = 0.5,
                TextXAlignment = Enum.TextXAlignment.Left,
                Parent = v956,
            })

            local v960 = v354("Frame", {
                AnchorPoint = Vector2.new(0, 0.5),
                BackgroundColor3 = "MainColor",
                Position = UDim2.fromScale(0, 0.5),
                Size = UDim2.fromOffset(14, 14),
                SizeConstraint = Enum.SizeConstraint.RelativeYY,
                Parent = v956,
            })
            table.insert(
                v49.Corners,
                v354("UICorner", {
                    CornerRadius = UDim.new(0, v49.CornerRadius / 2),
                    Parent = v960,
                })
            )
            v354("UIStroke", {
                Color = "OutlineColor",
                Parent = v960,
            })

            local v961 = v49:CreateIcon(v425, {
                ImageColor3 = "FontColor",
                ImageTransparency = 1,
                Position = UDim2.fromOffset(2, 2),
                Size = UDim2.new(1, -4, 1, -4),
                Parent = v960,
            })

            function v955:Display(v963)
                if v903.Mode == "Press" then
                    v959.TextTransparency = 0.4
                    v370(v961, { ImageTransparency = 1 })
                    return
                end

                v959.TextTransparency = v963 and 0 or 0.5
                v370(v961, { ImageTransparency = v963 and 0 or 1 })
            end

            function v955:SetText(v965)
                v959.Text = v965
            end

            function v955:SetVisibility(v967)
                v956.Visible = v967
            end

            function v955:SetNormal(v969)
                v955.Normal = v969

                local v970 = v903.Mode == "Press"
                v956.Active = not v969 or v970
                v960.Visible = not v969
                v957.Enabled = v970
                v956.BackgroundTransparency = v970 and 0 or 1
                v956.AutomaticSize = v970 and Enum.AutomaticSize.X or Enum.AutomaticSize.None
                v956.Size = v970 and UDim2.fromOffset(0, 20) or UDim2.new(1, 0, 0, 16)
                v958.PaddingLeft = UDim.new(0, v970 and 8 or 0)
                v958.PaddingRight = UDim.new(0, v970 and 8 or 0)

                v959.AutomaticSize = Enum.AutomaticSize.X
                v959.Size = UDim2.fromScale(0, 1)
                v959.TextXAlignment = Enum.TextXAlignment.Left
                v959.Position = (not v970 and not v969) and UDim2.fromOffset(22, 0) or UDim2.fromOffset(0, 0)
            end

            v903.DoClick = function(...) end --// make luau lsp shut up
            table.insert(v903.Connections, v956.MouseButton1Click:Connect(function()
                if v903.Mode == "Press" then
                    v903:DoClick()
                    return
                end

                if v955.Normal then
                    return
                end

                v903.Toggled = not v903.Toggled
                v903:DoClick()
                v903:Update()
            end))
            table.insert(v903.Connections, v956.MouseEnter:Connect(function()
                if v903.Mode == "Press" and not v901.Disabled then
                    v959.TextTransparency = 0
                end
            end))
            table.insert(v903.Connections, v956.MouseLeave:Connect(function()
                if v903.Mode == "Press" then
                    v959.TextTransparency = 0.4
                end
            end))

            v955.Holder = v956
            v955.Label = v959
            v955.Checkbox = v960
            v955.Loaded = true
            table.insert(v49.KeybindToggles, v955)
        end

        local v971 = {}
        local v972 = {}
        local v973 = v87(v900.Modes) + 1
        local v974 = if v973 == 1 then "no_left" else "no_top_left"

        local v975
        v975 = v49:AddContextMenu(v947, UDim2.fromOffset(62, 0), function()
            return { v947.AbsoluteSize.X + 1.5, 0.5 }
        end, 1, function(v976: boolean)
            local v977 = UDim.new(0, v49.CornerRadius / 2)
            local v978 = UDim.new(0, 0)

            v948.TopLeftRadius = v977
            v948.BottomLeftRadius = v977
            v948.TopRightRadius = v976 and v978 or v977
            v948.BottomRightRadius = v976 and v978 or v977

            local v979 = v975 and v975.Corner
            if v979 then
                if v974 == "no_left" then
                    v979.TopLeftRadius = v978
                    v979.BottomLeftRadius = v978
                    v979.TopRightRadius = v977
                    v979.BottomRightRadius = v977
                else
                    v979.TopLeftRadius = v978
                    v979.TopRightRadius = v977
                    v979.BottomRightRadius = v977
                    v979.BottomLeftRadius = v977
                end
            end

            for v980, v981 in v972 do
                local v982 = v981.Corner
                if v981.Style == "single" then
                    v982.TopLeftRadius = v978
                    v982.BottomLeftRadius = v978
                    v982.TopRightRadius = v977
                    v982.BottomRightRadius = v977
                elseif v981.Style == "first" then
                    v982.TopLeftRadius = v978
                    v982.TopRightRadius = v977
                    v982.BottomLeftRadius = v978
                    v982.BottomRightRadius = v978
                elseif v981.Style == "last" then
                    v982.TopLeftRadius = v978
                    v982.TopRightRadius = v978
                    v982.BottomLeftRadius = v977
                    v982.BottomRightRadius = v977
                end
            end
        end, false, v974, "KeyPicker")
        v903.Menu = v975

        for v983, v984 in v900.Modes do
            local v985 = {}

            local v986 = v354("TextButton", {
                BackgroundColor3 = "MainColor",
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, v905 and 21 or (v973 == 1 and 18 or 19)),
                Text = v984,
                TextSize = 14,
                TextTransparency = 0.5,
                Parent = v975.Menu,
            })

            if v983 == 1 and v973 == 1 then
                local v987 = v354("UICorner", {
                    TopLeftRadius = UDim.new(0, 0),
                    TopRightRadius = UDim.new(0, v49.CornerRadius / 2),
                    BottomLeftRadius = UDim.new(0, 0),
                    BottomRightRadius = UDim.new(0, v49.CornerRadius / 2),
                    Parent = v986,
                })
                table.insert(v49.SpecificCorners, v987)
                table.insert(v972, { Corner = v987, Style = "single" })
            elseif v983 == 1 then
                local v988 = v354("UICorner", {
                    TopLeftRadius = UDim.new(0, 0),
                    TopRightRadius = UDim.new(0, v49.CornerRadius / 2),
                    BottomLeftRadius = UDim.new(0, 0),
                    BottomRightRadius = UDim.new(0, 0),
                    Parent = v986,
                })
                table.insert(v49.SpecificCorners, v988)
                table.insert(v972, { Corner = v988, Style = "first" })
            elseif v983 == v973 then
                local v989 = v354("UICorner", {
                    TopLeftRadius = UDim.new(0, 0),
                    TopRightRadius = UDim.new(0, 0),
                    BottomLeftRadius = UDim.new(0, v49.CornerRadius / 2),
                    BottomRightRadius = UDim.new(0, v49.CornerRadius / 2),
                    Parent = v986,
                })
                table.insert(v49.SpecificCorners, v989)
                table.insert(v972, { Corner = v989, Style = "last" })
            end

            function v985:Select()
                for v991, v992 in v971 do
                    v992:Deselect()
                end

                v903.Mode = v984

                v986.BackgroundTransparency = 0
                v986.TextTransparency = 0

                v975:Close()
                if v903.Update then
                    v903:Update()
                end
            end

            function v985:Deselect()
                v903.Mode = nil

                v986.BackgroundTransparency = 1
                v986.TextTransparency = 0.5
            end

            table.insert(v903.Connections, v986.MouseButton1Click:Connect(function()
                v985:Select()
            end))

            table.insert(v903.Connections, v986.MouseEnter:Connect(function()
                if v903.Mode == v984 then
                    return
                end

                v11:Create(v986, v49.TweenInfo, {
                    BackgroundTransparency = 0.7,
                    TextTransparency = 0.1,
                }):Play()
            end))

            table.insert(v903.Connections, v986.MouseLeave:Connect(function()
                if v903.Mode == v984 then
                    return
                end

                v11:Create(v986, v49.TweenInfo, {
                    BackgroundTransparency = 1,
                    TextTransparency = 0.5,
                }):Play()
            end))

            if v903.Mode == v984 then
                v985:Select()
            end

            v971[v984] = v985
        end

        do
            local v994 = v354("TextButton", {
                BackgroundColor3 = "MainColor",
                BackgroundTransparency = 1,
                LayoutOrder = v973,
                Size = UDim2.new(1, 0, 0, v905 and 21 or 19),
                Text = "Remove",
                TextSize = 14,
                TextTransparency = 0.5,
                Parent = v975.Menu,
            })

            local v995 = v354("UICorner", {
                TopLeftRadius = UDim.new(0, 0),
                TopRightRadius = UDim.new(0, 0),
                BottomLeftRadius = UDim.new(0, v49.CornerRadius / 2),
                BottomRightRadius = UDim.new(0, v49.CornerRadius / 2),
                Parent = v994,
            })
            table.insert(v49.SpecificCorners, v995)
            table.insert(v972, { Corner = v995, Style = "last" })

            table.insert(v903.Connections, v994.MouseButton1Click:Connect(function()
                v975:Close()
                v903:SetValue({ "None", v903.Mode, {} })
            end))

            table.insert(v903.Connections, v994.MouseEnter:Connect(function()
                v11:Create(v994, v49.TweenInfo, {
                    BackgroundTransparency = 0.7,
                    TextTransparency = 0.1,
                }):Play()
            end))

            table.insert(v903.Connections, v994.MouseLeave:Connect(function()
                v11:Create(v994, v49.TweenInfo, {
                    BackgroundTransparency = 1,
                    TextTransparency = 0.5,
                }):Play()
            end))
        end

        local v996 = function(v997, v998: boolean?)
            v904 = v997
            v49.IsPicking = v997

            if v901 then
                v901.AnyKeyPickerPicking = v904
            end

            if v905 then
                v902.Visible = not v904
                v935 = nil
                v6.RenderStepped:Wait()
            end

            if v998 ~= true then
                (v903 :: any):Update()
            end
        end

        function v903:Display(v1000)
            if v49.Unloaded then
                return
            end

            local v1001 = v1000 or v903.DisplayValue
            if v905 and v934 then
                local v1002, v1003 = v49:GetTextBounds(
                    v1001,
                    v947.FontFace,
                    v947.TextSize,
                    10000
                )

                local v1004 = v1002 + 9
                local v1005 = v935 ~= v1001
                local v1006

                v937.Text = v1001
                v935 = v1001

                if v904 then
                    v947.Size = UDim2.new(1, 0, 1, 0)
                    v6.RenderStepped:Wait()
                    v1006 = v947.AbsoluteSize.X

                    if v1006 <= 0 then
                        v1006 = v936
                    end
                else
                    v1006 = math.min(v1004, v936)
                    v947.Size = UDim2.new(0, v1006, 1, 0)
                end

                if v1004 > v1006 then
                    v937.TextXAlignment = Enum.TextXAlignment.Left
                    v937.Size = UDim2.new(0, v1004, 1, 0)

                    local v1007 = v1004 - v1006 - 4.5
                    if v1007 > 0 then
                        if v1005 or not v938 then
                            v937.Position = UDim2.fromOffset(4.5, 0)
                            v946()

                            local v1008 = math.max(v1007 / 25, 0.35)
                            local v1009 = TweenInfo.new(
                                v1008,
                                Enum.EasingStyle.Linear,
                                Enum.EasingDirection.InOut
                            )

                            v938 = v11:Create(v937, v1009, {
                                Position = UDim2.fromOffset(-v1007, 0),
                            })

                            v939 = v11:Create(v937, v1009, {
                                Position = UDim2.fromOffset(4.5, 0),
                            })

                            v938:Play()

                            if v944 then
                                v944:Disconnect()
                            end

                            if v945 then
                                v945:Disconnect()
                            end

                            v944 = v938.Completed:Connect(v940)
                            v945 = v939.Completed:Connect(v942)
                        end
                    else
                        v946()

                        v937.TextXAlignment = Enum.TextXAlignment.Center
                        v937.Size = UDim2.new(1, 0, 1, 0)
                        v937.Position = UDim2.new(0, 0, 0, 0)
                    end
                else
                    v946()

                    v937.TextXAlignment = Enum.TextXAlignment.Center
                    v937.Size = UDim2.new(1, 0, 1, 0)
                    v937.Position = UDim2.new(0, 0, 0, 0)
                end
            else
                local v1010, v1011 = v49:GetTextBounds(
                    v1001,
                    v947.FontFace,
                    v947.TextSize,
                    v902.AbsoluteSize.X / v49.DPIScale
                )
                v947.Text = v1001
                v947.Size = v905 and UDim2.new(0, v1010 + 9, 1, 0) or UDim2.fromOffset(v1010 + 9, 21)
            end
        end

        function v903:Update()
            local v1013 = v901.Disabled == true

            if v1013 and v904 then
                v996(false, true)
            end

            v903:Display()

            v947.Active = not v1013
            v950(v1013 and 0.8 or 0.4)

            if v1013 then
                if v975.Active then
                    v975:Close()
                end
            end

            if v903.Mode == "Toggle" and v901.Type == "Toggle" and v901.Disabled then
                v955:SetVisibility(false)
                return
            end

            local v1014 = v903:GetState()
            local v1015 = v49.ShowToggleFrameInKeybinds and v903.Mode == "Toggle"

            if v903.SyncToggleState and v901.Value ~= v1014 then
                v901:SetValue(v1014)
                v1014 = v903:GetState()
            end

            if v900.NoUI then
                return
            end

            if v955.Loaded then
                if v1015 then
                    v955:SetNormal(false)
                else
                    v955:SetNormal(true)
                end

                v955:SetText(("[%s] %s (%s)"):format(v903.DisplayValue, v903.Text, v903.Mode))
                v955:SetVisibility(v903.MenuVisible ~= false)
                v955:Display(v1014)
            end
        end

        function v903:GetState()
            if v903.Mode == "Always" then
                return true
            elseif v903.Mode == "Hold" then
                local v1017 = v903.Value
                if v1017 == "None" then
                    return false
                end

                if not v916(v903.Modifiers) then
                    return false
                end

                if v904 then
                    return false
                end

                if v906[v1017] ~= nil then
                    if v49.Toggled then
                        return false
                    end

                    return v8:IsMouseButtonPressed(v906[v1017])
                        and not v8:GetFocusedTextBox()
                else
                    return v8:IsKeyDown(Enum.KeyCode[v1017] :: any) and not v8:GetFocusedTextBox()
                end
            else
                return v903.Toggled
            end
        end

        function v903:OnChanged(v1019)
            v903.Changed = v1019
        end

        function v903:OnClick(v1021)
            v903.Clicked = v1021
        end

        function v903:DoClick()
            if v904 or v901.Disabled then
                return
            end

            if v903.Mode == "Press" then
                if v903.Toggled and v900.WaitForCallback == true then
                    return
                end

                v903.Toggled = true
            end

            v49:SafeCallback(v903.Callback, v903.Toggled)
            v49:SafeCallback(v903.Clicked, v903.Toggled)

            if v905 then
                v49:SafeCallback(v901.Func, v903.Toggled)
            end

            if v49.ToggleKeybind == v903 and v49.Toggle then
                v49:Toggle()
            end

            if v903.Mode == "Press" then
                v903.Toggled = false
            end
        end

        function v903:RunChanged(v1024, v1025)
            if v901.Disabled then
                return
            end

            if v1024 == nil or v1025 == nil then
                v1024, v1025 = pcall(function()
                    if v903.Value == "None" then
                        return nil
                    end

                    if v906[v903.Value] == nil then
                        return Enum.KeyCode[v903.Value]
                    end

                    return v906[v903.Value]
                end)
            end

            local v1026 = v924(v903.Modifiers)
            v49:SafeCallback(v903.ChangedCallback, v1025, v1026)
            v49:SafeCallback(v903.Changed, v1025, v1026)
        end

        function v903:SetValue(v1028)
            local v1029, v1030, v1031 = v1028[1], v1028[2], v1028[3]

            local v1032, v1033 = pcall(function()
                if v1029 == "None" then
                    v1029 = nil
                    return nil
                end

                if v906[v1029] == nil then
                    return Enum.KeyCode[v1029]
                end

                return v906[v1029]
            end)

            if v1029 == nil then
                v903.Value = "None"
            elseif v1032 then
                v903.Value = v1029
            else
                v903.Value = "Unknown"
            end

            v903.Modifiers =
                v929(if typeof(v1031) == "table" then v1031 else v903.Modifiers)
            v903.DisplayValue = if v87(v903.Modifiers) > 0
                then (table.concat(v903.Modifiers, " + ") .. " + " .. v903.Value)
                else v903.Value

            if v971[v1030] then
                v971[v1030]:Select()
            end

            v903:Update()
            v903:RunChanged(v1032, v1033)
        end

        function v903:SetText(v1035)
            v903.Text = v1035
            v955:SetText(v1035)
            v903:Update()

            local v1036 = v49.KeybindMenu
            if v1036 and v1036.SettingsOpen then
                v1036:RefreshSettings()
            end
        end

        function v903:SetMenuVisibility(v1038: boolean)
            assert(typeof(v1038) == "boolean", "Visible must be a boolean")

            v903.MenuVisible = v1038
            v903:Update()

            local v1039 = v49.KeybindMenu
            if v1039 and v1039.SettingsOpen then
                v1039:RefreshSettings()
            end
        end

        table.insert(v903.Connections, v947.MouseButton1Click:Connect(function()
            if v904 or v49.IsPicking or v901.Disabled then
                return
            end

            v996(true)

            if v905 and v934 then
                v903:Display("...")
            else
                v947.Text = "..."
                v947.Size = v905 and UDim2.new(0, 29, 1, 0) or UDim2.fromOffset(29, 21)
            end

            -- Wait for any input --
            local v1040 = {}
            local v1041 = nil

            local v1042 = function(v1043)
                if v1043.KeyCode == Enum.KeyCode.Escape then
                    return true
                end

                local v1044 = v910(v1043)
                local v1045
                if v907[v1043.UserInputType] ~= nil then
                    v1045 = v907[v1043.UserInputType]
                elseif v1043.UserInputType == Enum.UserInputType.Keyboard then
                    if v1044 then
                        v1045 = v909[v1043.KeyCode]
                    else
                        v1045 = v1043.KeyCode.Name
                    end
                end

                if v1045 then
                    if v1044 then
                        if v903.WhitelistedModifiers and #v903.WhitelistedModifiers > 0 and not table.find(v903.WhitelistedModifiers, v1045) then
                            return false
                        end

                        if v903.BlacklistedModifiers and table.find(v903.BlacklistedModifiers, v1045) then
                            return false
                        end
                    else
                        if v903.Whitelisted and #v903.Whitelisted > 0 and not table.find(v903.Whitelisted, v1045) then
                            return false
                        end

                        if v903.Blacklisted and table.find(v903.Blacklisted, v1045) then
                            return false
                        end
                    end
                end

                return true
            end

            -- Wait for the first valid InputBegan --
            while true do
                local v1046 = v8.InputBegan:Wait()
                if v8:GetFocusedTextBox() ~= nil then
                    v996(false)
                    return
                end

                if v1042(v1046) then
                    v1041 = v1046
                    break
                end
            end

            -- If it's a modifier key, we wait for either its release or another input --
            while v910(v1041) do
                if v1041.KeyCode == Enum.KeyCode.Escape then
                    break
                end

                -- Display the current state including the current modifier key --
                local v1047 = v909[v1041.KeyCode]
                if v1047 then
                    local v1048 = if #v1040 > 0 then table.concat(v1040, " + ") .. " + " .. v1047 .. " + ..." else v1047 .. " + ..."
                    v903:Display(v1048)
                end

                local v1049 = nil
                local v1050 = false

                local v1051
                local v1052

                v1051 = v8.InputBegan:Connect(function(v1053)
                    if v8:GetFocusedTextBox() ~= nil then
                        return
                    end
                    if v1042(v1053) then
                        v1049 = v1053
                    end
                end)

                v1052 = v8.InputEnded:Connect(function(v1054)
                    if v1054.KeyCode == v1041.KeyCode then
                        v1050 = true
                    end
                end)

                repeat
                    task.wait()
                until v1050 or v1049 or v8:GetFocusedTextBox() ~= nil or v49.Unloaded

                if v1051 then v1051:Disconnect() end
                if v1052 then v1052:Disconnect() end

                if v8:GetFocusedTextBox() ~= nil or v49.Unloaded then
                    v996(false)
                    return
                end

                if v1050 then
                    break -- Use modifier key as bind
                elseif v1049 then
                    -- Add another modifier or continue to normal key
                    local v1055 = v909[v1041.KeyCode]
                    if v1055 and not table.find(v1040, v1055) then
                        v1040[#v1040 + 1] = v1055
                    end

                    v1041 = v1049
                    if v1041.KeyCode == Enum.KeyCode.Escape then
                        break
                    end
                end
            end

            local v1056 = "Unknown"
            if v907[v1041.UserInputType] ~= nil then
                v1056 = v907[v1041.UserInputType]
            elseif v1041.UserInputType == Enum.UserInputType.Keyboard then
                v1056 = v1041.KeyCode == Enum.KeyCode.Escape and "None" or v1041.KeyCode.Name
            end

            v1040 = if v1041.KeyCode == Enum.KeyCode.Escape or v1056 == "Unknown" then {} else v1040

            v903.Toggled = if v901.Type == "Toggle" then v901.Value else false
            v903:SetValue({ v1056, v903.Mode, v1040 })

            repeat
                task.wait()
            until not v922(v1041) or v8:GetFocusedTextBox()

            v996(false)
        end))

        table.insert(v903.Connections, v947.MouseButton2Click:Connect(function()
            if v901.Disabled then
                return
            end

            v975:Toggle()
        end))

        table.insert(v903.Connections, v8.InputBegan:Connect(function(v1057: InputObject)
            if v49.Unloaded then
                return
            end

            local v1058 = v83(v1057)
            if
                v901.Disabled
                or v903.Mode == "Always"
                or v903.Value == "Unknown"
                or v903.Value == "None"
                or v904
                or v49.IsPicking
                or v8:GetFocusedTextBox()
                or (v1058 and v49.Toggled)
            then
                return
            end

            local v1059 = v903.Value
            local v1060 = v916(v903.Modifiers)
            local v1061 = false

            if
                v1059
                and v1060 == true
                and (
                    v907[v1057.UserInputType] == v1059
                    or (v1057.UserInputType == Enum.UserInputType.Keyboard and v1057.KeyCode.Name == v1059)
                )
            then
                v1061 = true
            end

            if v1061 then
                if v903.Mode == "Toggle" then
                    v903.Toggled = not v903.Toggled
                    v903:DoClick()
                elseif v903.Mode == "Press" then
                    v903:DoClick()
                elseif v903.Mode == "Hold" then
                    InputChanged = v1057.Changed:Connect(function()
                        if v903:GetState() then
                            return
                        end

                        v903:Update()
                        if InputChanged and InputChanged.Connected then
                            InputChanged:Disconnect()
                            InputChanged = nil
                        end
                    end)
                end

                v903:Update()
            end
        end))

        v903:Update()

        if not v901.Addons then
            v901.Addons = {}
        end

        table.insert(v901.Addons, v903)

        v903.Default = v903.Value
        v903.DefaultModifiers = table.clone(v903.Modifiers or {})

        function v903:Destroy()
            v903.Destroyed = true

            if v944 then
                v944:Disconnect()
                v944 = nil
            end

            if v945 then
                v945:Disconnect()
                v945 = nil
            end

            if v903.Connections then
                for v1063, v1064 in v903.Connections do
                    v1064:Disconnect()
                end
            end

            if v955 and v955.Loaded then
                if v955.Holder then
                    v955.Holder:Destroy()
                end
                local v1065 = table.find(v49.KeybindToggles, v955)
                if v1065 then
                    table.remove(v49.KeybindToggles, v1065)
                end
            end

            if v975 then
                v975:Destroy()
            end

            if v905 and v934 then
                if v938 then
                    v938:Destroy()
                end

                if v939 then
                    v939:Destroy()
                end
            end

            if v947 then
                v947:Destroy()
            end

            if v901 and v901.Addons then
                local v1066 = table.find(v901.Addons, v903)

                if v1066 then
                    table.remove(v901.Addons, v1066)
                end
            end

            v21[v899] = nil

            local v1067 = v49.KeybindMenu
            if v1067 and v1067.SettingsOpen then
                v1067:RefreshSettings()
            end
        end

        v21[v899] = v903

        local v1068 = v49.KeybindMenu
        if v1068 and v1068.SettingsOpen then
            v1068:RefreshSettings()
        end

        return v898
    end

    local v1069 = {}
    for v1070 = 0, 1, 0.1 do
        table.insert(v1069, ColorSequenceKeypoint.new(v1070, Color3.fromHSV(v1070, 1, 1)))
    end
    function v897:AddColorPicker(v1072, v1073)
        if v1071.Destroyed then return nil end

        v1073 = v49:Validate(v1073, v50.ColorPicker)

        local v1074 = v1071
        local v1075 = v1074.TextLabel

        local v1076 = {
            Connections = {},
            Destroyed = false,

            Value = v1073.Default,

            Transparency = v1073.Transparency or 0,
            Title = v1073.Title,

            Callback = v1073.Callback,
            Changed = v1073.Changed,

            Type = "ColorPicker",
        }
        v1076.Hue, v1076.Sat, v1076.Vib = v1076.Value:ToHSV()

        local v1077 = v354("TextButton", {
            BackgroundColor3 = v1076.Value,
            Size = UDim2.fromOffset(21, 21),
            Text = "",
            Parent = v1075,
        })

        local v1078 = v354("UIStroke", {
            Color = v49:GetDarkerColor(v1076.Value),
            Parent = v1077,
        })

        local v1079 = v354("UICorner", {
            TopLeftRadius = UDim.new(0, v49.CornerRadius / 2),
            TopRightRadius = UDim.new(0, v49.CornerRadius / 2),
            BottomRightRadius = UDim.new(0, v49.CornerRadius / 2),
            BottomLeftRadius = UDim.new(0, v49.CornerRadius / 2),
            Parent = v1077,
        }); table.insert(v49.SpecificCorners, v1079)

        local v1080 = v354("ImageLabel", {
            Image = v24.GetAsset("TransparencyTexture"),
            ImageTransparency = (1 - v1076.Transparency),
            ScaleType = Enum.ScaleType.Tile,
            Position = UDim2.new(0, -1, 0, -1),
            Size = UDim2.new(1, 2, 1, 2),
            TileSize = UDim2.fromOffset(9, 9),
            Parent = v1077,
        })

        table.insert(
            v49.Corners,
            v354("UICorner", {
                CornerRadius = UDim.new(0, v49.CornerRadius / 2),
                Parent = v1080,
            })
        )

        --// Color Menu \\--
        local v1081 = v49.IsMobile and 140 or 200
        local v1082 = 16
        local v1083 = v1081 + v1082 + 6 + 12
        if v1073.Transparency then
            v1083 += v1082 + 6
        end

        local v1084
        local v1085
        v1084 = v49:AddContextMenu(
            v1077,
            UDim2.fromOffset(v1083, 0),
            function()
                return { 0.5, v1077.AbsoluteSize.Y + 1.5 }
            end,
            1, function(v1086: boolean)
                local v1087 = UDim.new(0, v49.CornerRadius / 2)
                local v1088 = UDim.new(0, 0)

                v1079.TopLeftRadius = v1087
                v1079.TopRightRadius = v1087
                v1079.BottomRightRadius = v1086 and v1088 or v1087
                v1079.BottomLeftRadius = v1086 and v1088 or v1087

                local v1089 = v1084 and v1084.Corner
                if v1089 then
                    v1089.TopLeftRadius = v1088
                    v1089.TopRightRadius = v1087
                    v1089.BottomRightRadius = v1087
                    v1089.BottomLeftRadius = v1087
                end

                if v1085 then
                    v1085.TopLeftRadius = v1088
                    v1085.TopRightRadius = v1088
                    v1085.BottomLeftRadius = v1087
                    v1085.BottomRightRadius = v1087
                end
            end, false, "no_top_left")
        v1084.List.Padding = UDim.new(0, 0)
        v1076.ColorMenu = v1084

        --// Content Holder \\--
        local v1090 = v354("Frame", {
            AutomaticSize = Enum.AutomaticSize.Y,
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 0),
            Parent = v1084.Menu,
        })
        v354("UIListLayout", {
            Padding = UDim.new(0, 8),
            Parent = v1090,
        })
        v354("UIPadding", {
            PaddingBottom = UDim.new(0, 6),
            PaddingLeft = UDim.new(0, 6),
            PaddingRight = UDim.new(0, 6),
            PaddingTop = UDim.new(0, 6),
            Parent = v1090,
        })

        --// Footer \\--
        local v1091 = v49.IsMobile and 30 or 22

        local v1092 = v354("Frame", {
            BackgroundColor3 = function()
                return v49:GetBetterColor(v49.Scheme.BackgroundColor, 4)
            end,
            Size = UDim2.new(1, 0, 0, v1091),
            Parent = v1084.Menu,
        })
        v1085 = v354("UICorner", {
            TopLeftRadius = UDim.new(0, 0),
            TopRightRadius = UDim.new(0, 0),
            BottomLeftRadius = UDim.new(0, v49.CornerRadius / 2),
            BottomRightRadius = UDim.new(0, v49.CornerRadius / 2),
            Parent = v1092,
        })
        table.insert(v49.SpecificCorners, v1085)
        v49:MakeLine(v1092, {
            Position = UDim2.fromScale(0, 0),
            Size = UDim2.new(1, 0, 0, 1),
        })

        local v1093 = v354("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            Parent = v1092,
        })
        v354("UIPadding", {
            PaddingLeft = UDim.new(0, 6),
            PaddingRight = UDim.new(0, v1073.Resizable and (v1091 + 4) or 6),
            Parent = v1093,
        })

        local v1094 = v354("TextLabel", {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            Text = "",
            TextSize = 14,
            TextTransparency = 0.5,
            TextTruncate = Enum.TextTruncate.AtEnd,
            TextXAlignment = Enum.TextXAlignment.Center,
            Parent = v1093,
        })

        local function v1095()
            v1094.Text = string.format(
                "#%s • %d, %d, %d",
                v1076.Value:ToHex(),
                math.floor(v1076.Value.R * 255),
                math.floor(v1076.Value.G * 255),
                math.floor(v1076.Value.B * 255)
            )
        end
        v1095()

        if typeof(v1076.Title) == "string" then
            v354("TextLabel", {
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, 8),
                Text = v1076.Title,
                TextSize = 14,
                TextXAlignment = Enum.TextXAlignment.Left,
                Parent = v1090,
            })
        end

        local v1096 = v354("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, v1081),
            Parent = v1090,
        })
        v354("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            Padding = UDim.new(0, 6),
            Parent = v1096,
        })

        --// Sat Map
        local v1097 = v354("ImageButton", {
            BackgroundColor3 = v1076.Value,
            Image = v24.GetAsset("SaturationMap"),
            Size = UDim2.fromOffset(v1081, v1081),
            Parent = v1096,
        })

        local v1098 = v354("Frame", {
            AnchorPoint = Vector2.new(0.5, 0.5),
            BackgroundColor3 = "WhiteColor",
            Size = UDim2.fromOffset(6, 6),
            Parent = v1097,
        })
        v354("UICorner", {
            CornerRadius = UDim.new(1, 0),
            Parent = v1098,
        })
        v354("UIStroke", {
            Color = "DarkColor",
            Parent = v1098,
        })

        --// Hue
        local v1099 = v354("TextButton", {
            Size = UDim2.fromOffset(v1082, v1081),
            Text = "",
            Parent = v1096,
        })
        v354("UIGradient", {
            Color = ColorSequence.new(v1069),
            Rotation = 90,
            Parent = v1099,
        })

        local v1100 = v354("Frame", {
            AnchorPoint = Vector2.new(0.5, 0.5),
            BackgroundColor3 = "WhiteColor",
            BorderColor3 = "DarkColor",
            BorderSizePixel = 1,
            Position = UDim2.fromScale(0.5, v1076.Hue),
            Size = UDim2.new(1, 2, 0, 1),
            Parent = v1099,
        })

        --// Alpha
        local v1101, v1102, v1103
        if v1073.Transparency then
            v1101 = v354("ImageButton", {
                Image = v24.GetAsset("TransparencyTexture"),
                ScaleType = Enum.ScaleType.Tile,
                Size = UDim2.fromOffset(v1082, v1081),
                TileSize = UDim2.fromOffset(8, 8),
                Parent = v1096,
            })

            v1102 = v354("Frame", {
                BackgroundColor3 = v1076.Value,
                Size = UDim2.fromScale(1, 1),
                Parent = v1101,
            })
            v354("UIGradient", {
                Rotation = 90,
                Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 0),
                    NumberSequenceKeypoint.new(1, 1),
                }),
                Parent = v1102,
            })

            v1103 = v354("Frame", {
                AnchorPoint = Vector2.new(0.5, 0.5),
                BackgroundColor3 = "WhiteColor",
                BorderColor3 = "DarkColor",
                BorderSizePixel = 1,
                Position = UDim2.fromScale(0.5, v1076.Transparency),
                Size = UDim2.new(1, 2, 0, 1),
                Parent = v1101,
            })
        end

        --// Resizing \\--
        local v1104
        if v1073.Resizable then
            local v1105 = 200
            local v1106 = v1082
            local v1107 = 6
            local v1108 = 140

            v1076.MapWidth = v1081
            v1076.MapHeight = v1081

            local function v1109(v1110)
                return math.clamp(math.floor((v1110 / v1105) * v1106 + 0.5), 12, 24)
            end

            local function v1111(v1112)
                local v1113 = v1109(v1112)
                local v1114 = v1112 + v1113 + v1107
                if v1073.Transparency then
                    v1114 += (v1113 + v1107)
                end

                return v1114 + 12
            end

            local v1115 = 6 + 6 + 8 + 20 + 8 + 20 + v1091
            if typeof(v1076.Title) == "string" then
                v1115 += 8 + 8
            end

            local function v1116(v1117, v1118)
                local v1119 = workspace.CurrentCamera
                if not v1119 then
                    return v1117, v1118
                end

                local v1120 = v1119.ViewportSize
                local v1121 = 12

                local v1122 = v1120.X - v1084.Menu.AbsolutePosition.X - v1121
                local v1123 = v1120.Y - v1084.Menu.AbsolutePosition.Y - v1121 - v1115

                while v1117 > v1108 and v1111(v1117) > v1122 do
                    v1117 -= 4
                end

                if v1118 > v1123 then
                    v1118 = math.max(v1108, math.floor(v1123))
                end

                return v1117, v1118
            end

            local function v1124(v1125, v1126)
                v1125 = math.max(v1108, math.floor(v1125 + 0.5))
                v1126 = math.max(v1108, math.floor(v1126 + 0.5))
                v1125, v1126 = v1116(v1125, v1126)

                if v1125 == v1076.MapWidth and v1126 == v1076.MapHeight then
                    return
                end

                local v1127 = v1109(v1125)
                local v1128 = math.clamp(math.floor((math.min(v1125, v1126) / v1105) * 6 + 0.5), 4, 10)

                v1096.Size = UDim2.new(1, 0, 0, v1126)
                v1097.Size = UDim2.fromOffset(v1125, v1126)
                v1098.Size = UDim2.fromOffset(v1128, v1128)
                v1099.Size = UDim2.new(0, v1127, 0, v1126)

                if v1101 then
                    v1101.Size = UDim2.new(0, v1127, 0, v1126)
                end

                v1076.MapWidth = v1125
                v1076.MapHeight = v1126
                v1084:SetSize(UDim2.new(0, v1111(v1125), 0, 0))
            end

            v1104 = v354("TextButton", {
                AnchorPoint = Vector2.new(1, 0),
                BackgroundTransparency = 1,
                Position = UDim2.new(1, -v49.CornerRadius / 4, 0, 0),
                Size = UDim2.fromScale(1, 1),
                SizeConstraint = Enum.SizeConstraint.RelativeYY,
                Text = "",
                Parent = v1092,
            })
            v49:CreateIcon(v427, {
                ImageColor3 = "FontColor",
                ImageTransparency = 0.5,
                Position = UDim2.fromOffset(2, 2),
                Size = UDim2.new(1, -4, 1, -4),
                Parent = v1104,
            })

            table.insert(v1076.Connections, v1104.InputBegan:Connect(function(v1129: InputObject)
                v49.CantDragForced = true
                local v1130 = Vector2.new(v17.X, v17.Y)
                local v1131 = v1076.MapWidth
                local v1132 = v1076.MapHeight

                while v80(v1129) and not v1076.Destroyed do
                    local v1133 = Vector2.new(v17.X, v17.Y) - v1130
                    v1124(v1131 + v1133.X, v1132 + v1133.Y)

                    v6.RenderStepped:Wait()
                end

                v49.CantDragForced = false
            end))
        end

        local v1134 = v354("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 20),
            Parent = v1090,
        })
        v354("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalFlex = Enum.UIFlexAlignment.Fill,
            Padding = UDim.new(0, 8),
            Parent = v1134,
        })

        local v1135 = v354("TextBox", {
            BackgroundColor3 = "MainColor",
            ClearTextOnFocus = false,
            Size = UDim2.fromScale(1, 1),
            Text = "#??????",
            TextSize = 14,
            Parent = v1134,
        })

        local v1136 = v354("UIStroke", {
            Color = "OutlineColor",
            Parent = v1135,
        })

        table.insert(
            v49.Corners,
            v354("UICorner", {
                CornerRadius = UDim.new(0, v49.CornerRadius / 2),
                Parent = v1135,
            })
        )

        local v1137 = v354("TextBox", {
            BackgroundColor3 = "MainColor",
            ClearTextOnFocus = false,
            Size = UDim2.fromScale(1, 1),
            Text = "?, ?, ?",
            TextSize = 14,
            Parent = v1134,
        })

        local v1138 = v354("UIStroke", {
            Color = "OutlineColor",
            Parent = v1137,
        })

        table.insert(
            v49.Corners,
            v354("UICorner", {
                CornerRadius = UDim.new(0, v49.CornerRadius / 2),
                Parent = v1137,
            })
        )

        --// Context Menu \\--
        local v1139
        v1139 = v49:AddContextMenu(v1077, UDim2.fromOffset(93, 0), function()
            return { v1077.AbsoluteSize.X + 1.5, 0.5 }
        end, 1, function(v1140: boolean)
            local v1141 = UDim.new(0, v49.CornerRadius / 2)
            local v1142 = UDim.new(0, 0)

            v1079.TopLeftRadius = v1141
            v1079.BottomLeftRadius = v1141
            v1079.TopRightRadius = v1140 and v1142 or v1141
            v1079.BottomRightRadius = v1140 and v1142 or v1141

            local v1143 = v1139 and v1139.Corner
            if v1143 then
                v1143.TopLeftRadius = v1142
                v1143.TopRightRadius = v1141
                v1143.BottomRightRadius = v1141
                v1143.BottomLeftRadius = v1141
            end
        end, false, "no_top_left")
        v1076.ContextMenu = v1139
        v1139.List.Padding = UDim.new(0, 6)
        do
            local function v1144(v1145, v1146)
                local v1147 = v354("TextButton", {
                    BackgroundColor3 = "MainColor",
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 0, 21),
                    Text = v1145,
                    TextSize = 14,
                    Parent = v1139.Menu,
                })

                table.insert(v1076.Connections, v1147.MouseButton1Click:Connect(function()
                    v49:SafeCallback(v1146)
                    v1139:Close()
                end))

                table.insert(v1076.Connections, v1147.MouseEnter:Connect(function()
                    v11:Create(v1147, v49.TweenInfo, {
                        BackgroundTransparency = 0.7,
                    }):Play()
                end))

                table.insert(v1076.Connections, v1147.MouseLeave:Connect(function()
                    v11:Create(v1147, v49.TweenInfo, {
                        BackgroundTransparency = 1,
                    }):Play()
                end))
            end

            v1144("Copy color", function()
                v49.CopiedColor = { v1076.Value, v1076.Transparency }
            end)

            v1076.SetValueRGB = function(...) end --// make luau lsp shut up
            v1144("Paste color", function()
                if not v49.CopiedColor then
                    return
                end

                v1076:SetValueRGB(v49.CopiedColor[1], v49.CopiedColor[2])
            end)

            if v13 then
                v1144("Copy Hex", function()
                    v13(tostring(v1076.Value:ToHex()))
                end)

                v1144("Copy RGB", function()
                    v13(table.concat({
                        math.floor(v1076.Value.R * 255),
                        math.floor(v1076.Value.G * 255),
                        math.floor(v1076.Value.B * 255),
                    }, ", "))
                end)
            end
        end

        --// Copy/Paste Buttons \\--
        local v1148 = v354("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 20),
            Parent = v1090,
        })
        v354("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalFlex = Enum.UIFlexAlignment.Fill,
            Padding = UDim.new(0, 8),
            Parent = v1148,
        })

        local v1149 = v354("TextButton", {
            BackgroundColor3 = "MainColor",
            Size = UDim2.fromScale(1, 1),
            Text = "Copy color",
            TextSize = 14,
            Parent = v1148,
        })
        v354("UIStroke", {
            Color = "OutlineColor",
            Parent = v1149,
        })
        table.insert(
            v49.Corners,
            v354("UICorner", {
                CornerRadius = UDim.new(0, v49.CornerRadius / 2),
                Parent = v1149,
            })
        )

        local v1150 = v354("TextButton", {
            BackgroundColor3 = "MainColor",
            Size = UDim2.fromScale(1, 1),
            Text = "Paste color",
            TextSize = 14,
            Parent = v1148,
        })
        v354("UIStroke", {
            Color = "OutlineColor",
            Parent = v1150,
        })
        table.insert(
            v49.Corners,
            v354("UICorner", {
                CornerRadius = UDim.new(0, v49.CornerRadius / 2),
                Parent = v1150,
            })
        )

        local v1151 = v1149.Text
        local v1152 = v1150.Text
        local v1153 = 0
        local v1154 = 0

        table.insert(v1076.Connections, v1149.MouseEnter:Connect(function()
            v11:Create(v1149, v49.TweenInfo, {
                BackgroundColor3 = v49:GetBetterColor(v49.Scheme.MainColor, 10),
            }):Play()
        end))

        table.insert(v1076.Connections, v1149.MouseLeave:Connect(function()
            v11:Create(v1149, v49.TweenInfo, {
                BackgroundColor3 = v49.Scheme.MainColor,
            }):Play()
        end))

        table.insert(v1076.Connections, v1150.MouseEnter:Connect(function()
            v11:Create(v1150, v49.TweenInfo, {
                BackgroundColor3 = v49:GetBetterColor(v49.Scheme.MainColor, 10),
            }):Play()
        end))

        table.insert(v1076.Connections, v1150.MouseLeave:Connect(function()
            v11:Create(v1150, v49.TweenInfo, {
                BackgroundColor3 = v49.Scheme.MainColor,
            }):Play()
        end))

        table.insert(v1076.Connections, v1149.MouseButton1Click:Connect(function()
            v49.CopiedColor = { v1076.Value, v1076.Transparency }

            v1153 += 1
            local v1155 = v1153
            v1149.Text = "Copied color"

            task.delay(1, function()
                if v1076.Destroyed or v1155 ~= v1153 then
                    return
                end

                v1149.Text = v1151
            end)
        end))

        table.insert(v1076.Connections, v1150.MouseButton1Click:Connect(function()
            v1154 += 1
            local v1156 = v1154

            if not v49.CopiedColor then
                v1150.Text = "Nothing to paste"
            else
                v1076:SetValueRGB(v49.CopiedColor[1], v49.CopiedColor[2])
                v1150.Text = "Pasted color"
            end

            task.delay(1, function()
                if v1076.Destroyed or v1156 ~= v1154 then
                    return
                end

                v1150.Text = v1152
            end)
        end))

        --// End \\--
        function v1076:SetHSVFromRGB(v1158)
            v1076.Hue, v1076.Sat, v1076.Vib = v1158:ToHSV()
        end

        function v1076:Display()
            if v49.Unloaded then
                return
            end

            v1076.Value = Color3.fromHSV(v1076.Hue, v1076.Sat, v1076.Vib)

            v1097.BackgroundColor3 = Color3.fromHSV(v1076.Hue, 1, 1)
            if v1102 then
                v1102.BackgroundColor3 = v1076.Value
            end

            v1098.Position = UDim2.fromScale(v1076.Sat, 1 - v1076.Vib)
            v1100.Position = UDim2.fromScale(0.5, v1076.Hue)
            if v1103 then
                v1103.Position = UDim2.fromScale(0.5, v1076.Transparency)
            end

            v1135.Text = "#" .. v1076.Value:ToHex()
            v1137.Text = table.concat({
                math.floor(v1076.Value.R * 255),
                math.floor(v1076.Value.G * 255),
                math.floor(v1076.Value.B * 255),
            }, ", ")

            v1095()
        end

        local function v1160(v1161: boolean)
            v1077.Active = not v1161
            v1078.Transparency = v1161 and 0.5 or 0
            v1077.BackgroundTransparency = v1161 and 0.5 or 0

            if v1161 then
                v1077.BackgroundColor3 = v1076.Value:Lerp(v49.Scheme.BackgroundColor, 0.5)
                v1080.ImageTransparency = math.clamp((1 - v1076.Transparency) + 0.5, 0, 1)
            else
                v1077.BackgroundColor3 = v1076.Value
                v1078.Color = v49:GetDarkerColor(v1076.Value)
                v1080.ImageTransparency = (1 - v1076.Transparency)
            end
        end

        function v1076:RunChanged()
            if v1074.Disabled then
                return
            end

            v49:SafeCallback(v1076.Callback, v1076.Value)
            v49:SafeCallback(v1076.Changed, v1076.Value)
        end

        function v1076:Update()
            v1076:Display()

            local v1164 = v1074.Disabled == true
            v1160(v1164)

            if v1164 then
                if v1084.Active then
                    v1084:Close()
                end

                if v1139.Active then
                    v1139:Close()
                end
            end

            v1076:RunChanged()
        end

        function v1076:OnChanged(v1166)
            v1076.Changed = v1166
        end

        function v1076:SetValue(v1168, v1169)
            if typeof(v1168) == "Color3" then
                v1076:SetValueRGB(v1168, v1169)
                return
            end

            local v1170 = Color3.fromHSV(v1168[1], v1168[2], v1168[3])
            v1076.Transparency = v1073.Transparency and v1169 or 0
            v1076:SetHSVFromRGB(v1170)
            v1076:Update()
        end

        function v1076:SetValueRGB(v1172, v1173)
            v1076.Transparency = v1073.Transparency and v1173 or 0
            v1076:SetHSVFromRGB(v1172)
            v1076:Update()
        end

        table.insert(v1076.Connections, v1077.MouseButton1Click:Connect(function()
            if v1074.Disabled then
                return
            end

            v1084:Toggle()
        end))

        table.insert(v1076.Connections, v1077.MouseButton2Click:Connect(function()
            if v1074.Disabled then
                return
            end

            v1139:Toggle()
        end))

        table.insert(v1076.Connections, v1097.InputBegan:Connect(function(v1174: InputObject)
            while v80(v1174) and not v1076.Destroyed do
                local v1175 = v1097.AbsolutePosition.X
                local v1176 = v1175 + v1097.AbsoluteSize.X
                local v1177 = math.clamp(v17.X, v1175, v1176)

                local v1178 = v1097.AbsolutePosition.Y
                local v1179 = v1178 + v1097.AbsoluteSize.Y
                local v1180 = math.clamp(v17.Y, v1178, v1179)

                local v1181 = v1076.Sat
                local v1182 = v1076.Vib
                v1076.Sat = (v1177 - v1175) / (v1176 - v1175)
                v1076.Vib = 1 - ((v1180 - v1178) / (v1179 - v1178))

                if v1076.Sat ~= v1181 or v1076.Vib ~= v1182 then
                    v1076:Update()
                end

                v6.RenderStepped:Wait()
            end
        end))

        table.insert(v1076.Connections, v1099.InputBegan:Connect(function(v1183: InputObject)
            while v80(v1183) and not v1076.Destroyed do
                local v1184 = v1099.AbsolutePosition.Y
                local v1185 = v1184 + v1099.AbsoluteSize.Y
                local v1186 = math.clamp(v17.Y, v1184, v1185)

                local v1187 = v1076.Hue
                v1076.Hue = (v1186 - v1184) / (v1185 - v1184)

                if v1076.Hue ~= v1187 then
                    v1076:Update()
                end

                v6.RenderStepped:Wait()
            end
        end))

        if v1101 then
            table.insert(v1076.Connections, v1101.InputBegan:Connect(function(v1188: InputObject)
                while v80(v1188) and not v1076.Destroyed do
                    local v1189 = v1101.AbsolutePosition.Y
                    local v1190 = v1101.AbsolutePosition.Y + v1101.AbsoluteSize.Y
                    local v1191 = math.clamp(v17.Y, v1189, v1190)

                    local v1192 = v1076.Transparency
                    v1076.Transparency = (v1191 - v1189) / (v1190 - v1189)

                    if v1076.Transparency ~= v1192 then
                        v1076:Update()
                    end

                    v6.RenderStepped:Wait()
                end
            end))
        end

        table.insert(v1076.Connections, v1135.FocusLost:Connect(function(v1193)
            if not v1193 then
                return
            end

            local v1194, v1195 = pcall(Color3.fromHex, v1135.Text)
            if v1194 and typeof(v1195) == "Color3" then
                v1076.Hue, v1076.Sat, v1076.Vib = v1195:ToHSV()
            end

            v1076:Update()
        end))

        table.insert(v1076.Connections, v1137.FocusLost:Connect(function(v1196)
            if not v1196 then
                return
            end

            local v1197, v1198, v1199 = v1137.Text:match("(%d+),%s*(%d+),%s*(%d+)")
            if v1197 and v1198 and v1199 then
                v1076:SetHSVFromRGB(Color3.fromRGB(v1197, v1198, v1199))
            end

            v1076:Update()
        end))

        for v1200, v1201 in {
            { v1135, v1136 },
            { v1137, v1138 }
        } do
            local v1202, v1203 = v1201[1], v1201[2]

            table.insert(v1076.Connections, v1202.Focused:Connect(function()
                v49.Registry[v1203].Color = "AccentColor"
                v11:Create(v1203, v49.TweenInfo, {
                    Color = v49.Scheme.AccentColor,
                }):Play()
            end))

            table.insert(v1076.Connections, v1202.FocusLost:Connect(function()
                v49.Registry[v1203].Color = "OutlineColor"
                v11:Create(v1203, v49.TweenInfo, {
                    Color = v49.Scheme.OutlineColor,
                }):Play()
            end))
        end

        v1076:Update()

        if not v1074.Addons then
            v1074.Addons = {}
        end

        table.insert(v1074.Addons, v1076)

        v1076.Default = v1076.Value

        function v1076:Destroy()
            v1076.Destroyed = true

            if v1076.Connections then
                for v1205, v1206 in v1076.Connections do
                    v1206:Disconnect()
                end
            end

            if v1084 then
                v1084:Destroy()
            end

            if v1104 then
                v1104:Destroy()
            end

            if v1139 then
                v1139:Destroy()
            end

            if v1077 then
                v1077:Destroy()
            end

            if v1074 and v1074.Addons then
                local v1207 = table.find(v1074.Addons, v1076)

                if v1207 then
                    table.remove(v1074.Addons, v1207)
                end
            end

            v21[v1072] = nil
        end

        v21[v1072] = v1076

        return v1071
    end

    function v897:AddSettings(v1209)
        if v1208.Destroyed then return nil end

        local v1210 = v1208
        if v1210.Settings and not v1210.Settings.Destroyed then
            return v1210.Settings
        end

        v1209 = v49:Validate(v1209, v50.Settings)

        local v1211 = {
            Connections = {},
            Destroyed = false,

            Elements = {},
            DependencyBoxes = {},

            Width = v1209.Width,

            Type = "Settings",
            Parent = v1210,
        }

        local v1212 = v1210.Type == "Button" or v1210.Type == "SubButton"
        local v1213 = v1210.Type == "Input" or v1210.Type == "Dropdown"
        local v1214 = v1213 and v1210.Container or nil

        local v1215 = v354("TextButton", {
            BackgroundColor3 = "MainColor",
            Size = UDim2.fromOffset(18, 18),
            Text = "",
        })

        v354("UIStroke", {
            Color = "OutlineColor",
            Parent = v1215,
        })

        local v1216 = v354("UICorner", {
            TopLeftRadius = UDim.new(0, v49.CornerRadius / 2),
            TopRightRadius = UDim.new(0, v49.CornerRadius / 2),
            BottomRightRadius = UDim.new(0, v49.CornerRadius / 2),
            BottomLeftRadius = UDim.new(0, v49.CornerRadius / 2),
            Parent = v1215,
        }); table.insert(v49.SpecificCorners, v1216)

        v354("UIPadding", {
            PaddingBottom = UDim.new(0, 3),
            PaddingLeft = UDim.new(0, 3),
            PaddingRight = UDim.new(0, 3),
            PaddingTop = UDim.new(0, 3),
            Parent = v1215,
        })

        local v1217 = v49:CreateIcon(v432, {
            ImageColor3 = "FontColor",
            ImageTransparency = 0.5,
            Size = UDim2.fromScale(1, 1),
            Parent = v1215,
        })

        if v1212 then
            v354("UIFlexItem", {
                FlexMode = Enum.UIFlexMode.None,
                Parent = v1215,
            })

            v1215.LayoutOrder = v1210.Base.LayoutOrder + 1
            v1215.Size = UDim2.new(0, 21, 1, 0)
            v1215.Parent = v1210.Base.Parent
        elseif v1213 then
            local v1218 = v1214.Size.Y.Offset
            v1214.Size = UDim2.new(1, -(v1218 + 6), 0, v1218)

            v1215.AnchorPoint = Vector2.new(1, 1)
            v1215.Position = UDim2.fromScale(1, 1)
            v1215.Size = UDim2.fromOffset(v1218, v1218)
            v1215.Parent = v1210.Holder
        else
            v1215.Size = UDim2.fromOffset(21, 21)
            v1215.Parent = v1210.TextLabel
        end

        local function v1219()
            if typeof(v1211.Width) == "number" then
                return UDim2.fromOffset(v1211.Width, 0)
            end

            if not v49.WindowContainer then
                return UDim2.fromOffset(200, 0)
            end

            local v1220 = (v49.WindowContainer.AbsoluteSize.X / v49.DPIScale - 12) / 2 - 7
            return UDim2.fromOffset(math.floor(v1220), 0)
        end

        local v1221; v1221 = v49:AddContextMenu(v1215, v1219, function()
            return { 0.5, v1215.AbsoluteSize.Y + 1.5 }
        end, 1, function(v1222: boolean)
            local v1223 = UDim.new(0, v49.CornerRadius / 2)
            local v1224 = UDim.new(0, 0)

            v1216.TopLeftRadius = v1223
            v1216.TopRightRadius = v1223
            v1216.BottomRightRadius = v1222 and v1224 or v1223
            v1216.BottomLeftRadius = v1222 and v1224 or v1223

            local v1225 = v1221 and v1221.Corner
            if v1225 then
                v1225.TopLeftRadius = v1224
                v1225.TopRightRadius = v1223
                v1225.BottomRightRadius = v1223
                v1225.BottomLeftRadius = v1223
            end

            if v1210.Disabled then
                return
            end

            v370(v1217, { ImageTransparency = v1222 and 0 or 0.5 })
        end, false, "no_top_left")
        v1211.Menu = v1221

        local v1226 = v354("Frame", {
            AutomaticSize = Enum.AutomaticSize.Y,
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 0),
            Parent = v1221.Menu,
        })
        v354("UIListLayout", {
            Padding = UDim.new(0, 8),
            Parent = v1226,
        })
        v354("UIPadding", {
            PaddingBottom = UDim.new(0, 7),
            PaddingLeft = UDim.new(0, 7),
            PaddingRight = UDim.new(0, 7),
            PaddingTop = UDim.new(0, 7),
            Parent = v1226,
        })

        v1211.Holder = v1226
        v1211.Container = v1226
        v1211.Gear = v1215

        function v1211:Resize() end

        function v1211:SetWidth(v1229: number?)
            if v1229 ~= nil then
                assert(typeof(v1229) == "number", "Width must be a number or nil")
                assert(v1229 >= 0, "Width must be higher than 0")
            end

            v1211.Width = v1229
            v1221:SetSize(v1219)
        end

        function v1211:Open()
            if v1210.Disabled then
                return
            end

            v1221:Open()
        end

        function v1211:Close()
            if not v1221.Active then
                return
            end

            v817(v1221)

            v1221:Close()
        end

        function v1211:Toggle()
            if v1221.Active then
                v1211:Close()
            else
                v1211:Open()
            end
        end

        function v1211:Update()
            local v1234 = v1210.Disabled == true

            v1215.Active = not v1234
            v1215.BackgroundColor3 = v1234 and v49.Scheme.BackgroundColor or v49.Scheme.MainColor
            v49.Registry[v1215].BackgroundColor3 = v1234 and "BackgroundColor" or "MainColor"
            v370(v1217, { ImageTransparency = v1234 and 0.8 or (v1221.Active and 0 or 0.5) })

            if v1234 then
                v1211:Close()
            end
        end

        table.insert(v1211.Connections, v1215.MouseButton1Click:Connect(function()
            v1211:Toggle()
        end))

        table.insert(v1211.Connections, v1215.MouseEnter:Connect(function()
            if v1210.Disabled then
                return
            end

            v373(v1217, { ImageTransparency = 0 })
        end))

        table.insert(v1211.Connections, v1215.MouseLeave:Connect(function()
            if v1210.Disabled then
                return
            end

            v373(v1217, { ImageTransparency = v1221.Active and 0 or 0.5 })
        end))

        setmetatable(v1211, v896)

        function v1211:Destroy()
            v1211.Destroyed = true

            for v1236, v1237 in v1211.Connections do
                v1237:Disconnect()
            end

            for v1238 = #v1211.Elements, 1, -1 do
                local v1239 = v1211.Elements[v1238]
                if v1239 and v1239.Destroy then
                    v1239:Destroy()
                end
            end

            for v1240 = #v1211.DependencyBoxes, 1, -1 do
                local v1241 = v1211.DependencyBoxes[v1240]
                if v1241 and v1241.Destroy then
                    v1241:Destroy()
                end
            end

            v1221:Destroy()

            if v1214 and v1214.Parent then
                v1214.Size = UDim2.new(1, 0, 0, v1214.Size.Y.Offset)
            end

            if v1215 then
                v1215:Destroy()
            end

            if v1210.Addons then
                local v1242 = table.find(v1210.Addons, v1211)
                if v1242 then
                    table.remove(v1210.Addons, v1242)
                end
            end

            if v1210.Settings == v1211 then
                v1210.Settings = nil
            end
        end

        if not v1210.Addons then
            v1210.Addons = {}
        end

        table.insert(v1210.Addons, v1211)
        v1210.Settings = v1211

        v1211:Update()

        return v1211
    end

    v895.__index = v897
    v895.__namecall = function(v1243, v1244, ...)
        return v897[v1244](...)
    end
end

do
    local v1245 = {}

    function v1245:AddDivider(...)
        if v1246.Destroyed then return nil end

        local v1247 = select(1, ...)
        local v1248
        local v1249 = 0
        local v1250 = 0

        if typeof(v1247) == "table" then
            v1248 = v1247.Text
            v1249 = v1247.MarginTop or v1247.Margin or 0
            v1250 = v1247.MarginBottom or v1247.Margin or 0
        elseif typeof(v1247) == "string" then
            v1248 = v1247
        end

        local v1251 = v1246
        local v1252 = v1251.Container

        local v1253 = v354("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 6 + v1249 + v1250),
            Parent = v1252,
        })

        local v1254 = v354("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 1, 0),
            Parent = v1253,
        })

        v354("UIPadding", {
            PaddingTop = UDim.new(0, v1249),
            PaddingBottom = UDim.new(0, v1250),
            Parent = v1253,
        })

        if v1248 then
            local v1255 = v354("TextLabel", {
                AutomaticSize = Enum.AutomaticSize.X,
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(1, 1),
                Text = v1248,
                TextSize = 14,
                TextTransparency = 0.5,
                TextXAlignment = Enum.TextXAlignment.Center,
                Parent = v1254,
            })

            local v1256, v1257 = v49:GetTextBounds(v1248, v1255.FontFace, v1255.TextSize, v1255.AbsoluteSize.X / v49.DPIScale)
            local v1258 = v1256 // 2 + 10

            v354("Frame", {
                AnchorPoint = Vector2.new(0, 0.5),
                BackgroundColor3 = "MainColor",
                BorderColor3 = "OutlineColor",
                BorderSizePixel = 1,
                Position = UDim2.fromScale(0, 0.5),
                Size = UDim2.new(0.5, -v1258, 0, 2),
                Parent = v1254,
            })
            v354("Frame", {
                AnchorPoint = Vector2.new(1, 0.5),
                BackgroundColor3 = "MainColor",
                BorderColor3 = "OutlineColor",
                BorderSizePixel = 1,
                Position = UDim2.fromScale(1, 0.5),
                Size = UDim2.new(0.5, -v1258, 0, 2),
                Parent = v1254,
            })
        else
            v354("Frame", {
                AnchorPoint = Vector2.new(0, 0.5),
                BackgroundColor3 = "MainColor",
                BorderColor3 = "OutlineColor",
                BorderSizePixel = 1,
                Position = UDim2.fromScale(0, 0.5),
                Size = UDim2.new(1, 0, 0, 2),
                Parent = v1254,
            })
        end

        v1251:Resize()

        local v1259 = {
            Connections = {},
            Destroyed = false,

            Holder = v1253,
            Text = v1248,
            MarginTop = v1249,
            MarginBottom = v1250,
            Type = "Divider",

            Parent = v1251,
        }

        function v1259:SetVisible(v1261)
            v1253.Visible = v1261 == true
            v1251:Resize()
        end

        function v1259:Destroy()
            v1259.Destroyed = true

            if v1259.Connections then
                for v1263, v1264 in v1259.Connections do
                    v1264:Disconnect()
                end
            end

            if v1253 then
                v1253:Destroy()
            end

            local v1265 = table.find(v1251.Elements, v1259)
            if v1265 then
                table.remove(v1251.Elements, v1265)
            end

            v1251:Resize()
        end

        table.insert(v1251.Elements, v1259)
        return v1259
    end

    function v1245:AddLabel(...)
        if v1266.Destroyed then return nil end

        local v1267 = {}
        local v1268 = {}

        local v1269 = select(1, ...)
        local v1270 = select(2, ...)

        if typeof(v1269) == "table" or typeof(v1270) == "table" then
            local v1271 = typeof(v1269) == "table" and v1269 or v1270

            v1267.Text = v1271.Text or ""
            v1267.DoesWrap = v1271.DoesWrap or false
            v1267.Size = v1271.Size or 14
            v1267.Visible = if typeof(v1271.Visible) == "boolean" then v1271.Visible else true
            v1267.Idx = typeof(v1270) == "table" and v1269 or nil
        else
            v1267.Text = v1269 or ""
            v1267.DoesWrap = v1270 or false
            v1267.Size = 14
            v1267.Visible = true
            v1267.Idx = select(3, ...) or nil
        end

        local v1272 = v1266
        local v1273 = v1272.Container

        local v1274 = {
            Connections = {},
            Destroyed = false,

            Text = v1267.Text,
            DoesWrap = v1267.DoesWrap,

            Addons = v1268,

            Visible = v1267.Visible,
            Type = "Label",

            Parent = v1272,
        }

        local v1275 = v354("TextLabel", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 18),
            Text = v1274.Text,
            TextSize = v1267.Size,
            TextWrapped = v1274.DoesWrap,
            TextXAlignment = v1272.IsKeyTab and Enum.TextXAlignment.Center or Enum.TextXAlignment.Left,
            Visible = v1274.Visible,
            Parent = v1273,
        })

        function v1274:Display()
            if not v1274.DoesWrap then
                return
            end

            local v1277 = v1275.AbsoluteSize.X / v49.DPIScale
            if v1277 <= 0 then return end

            local v1278, v1279 = v49:GetTextBounds(v1274.Text, v1275.FontFace, v1275.TextSize, v1277)
            v1275.Size = UDim2.new(1, 0, 0, v1279 + 4)
        end

        function v1274:SetVisible(v1281: boolean)
            v1274.Visible = v1281

            v1275.Visible = v1274.Visible
            v1272:Resize()
        end

        function v1274:SetText(v1283: string)
            v1274.Text = v1283
            v1275.Text = v1283

            v1274:Display()
            v1272:Resize()
        end

        if v1274.DoesWrap then
            v1274:Display()

            local v1284 = v1275.AbsoluteSize
            table.insert(v1274.Connections, v1275:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
                if v1275.AbsoluteSize == v1284 then
                    return
                end

                v1274:Display()
                v1284 = v1275.AbsoluteSize

                v1272:Resize()
            end))
        else
            v354("UIListLayout", {
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Right,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                Padding = UDim.new(0, 6),
                Parent = v1275,
            })
        end

        v1272:Resize()

        v1274.TextLabel = v1275
        v1274.Container = v1273
        if not v1267.DoesWrap then
            setmetatable(v1274, v895)
        end

        v1274.Holder = v1275
        table.insert(v1272.Elements, v1274)

        if v1267.Idx then
            v18[v1267.Idx] = v1274
        else
            table.insert(v18, v1274)
        end

        function v1274:Destroy()
            v1274.Destroyed = true

            if v1274.Connections then
                for v1286, v1287 in v1274.Connections do
                    v1287:Disconnect()
                end
            end

            if v1274.Addons then
                for v1288 = #v1274.Addons, 1, -1 do
                    local v1289 = table.remove(v1274.Addons, v1288)
                    if v1289 and v1289.Destroy then
                        v1289:Destroy()
                    end
                end
            end

            if v1275 then
                v1275:Destroy()
            end

            local v1290 = table.find(v1272.Elements, v1274)
            if v1290 then
                table.remove(v1272.Elements, v1290)
            end

            v1272:Resize()

            if v1267.Idx then
                v18[v1267.Idx] = nil
            else
                local v1291 = table.find(v18, v1274)

                if v1291 then
                    table.remove(v18, v1291)
                end
            end
        end

        return v1274
    end

    function v1245:AddButton(...)
        if v1292.Destroyed then return nil end

        local function v1293(...)
            local v1294 = {}

            local v1295 = select(1, ...)
            local v1296 = select(2, ...)

            if typeof(v1295) == "table" or typeof(v1296) == "table" then
                local v1297 = typeof(v1295) == "table" and v1295 or v1296

                v1294.Text = v1297.Text or ""
                v1294.Func = v1297.Func or v1297.Callback or function() end
                v1294.DoubleClick = v1297.DoubleClick
                v1294.Icon = v1297.Icon or v1297.IconName

                v1294.Tooltip = v1297.Tooltip
                v1294.DisabledTooltip = v1297.DisabledTooltip

                v1294.Risky = v1297.Risky or false
                v1294.Disabled = v1297.Disabled or false
                v1294.Visible = if typeof(v1297.Visible) == "boolean" then v1297.Visible else true
                v1294.Idx = typeof(v1296) == "table" and v1295 or nil
            else
                v1294.Text = v1295 or ""
                v1294.Func = v1296 or function() end
                v1294.DoubleClick = false
                v1294.Icon = nil

                v1294.Tooltip = nil
                v1294.DisabledTooltip = nil

                v1294.Risky = false
                v1294.Disabled = false
                v1294.Visible = true
                v1294.Idx = select(3, ...) or nil
            end

            return v1294
        end
        local v1298 = v1293(...)

        local v1299 = v1292
        local v1300 = v1299.Container

        local v1301 = {
            Connections = {},
            Destroyed = false,

            Text = v1298.Text,
            Func = v1298.Func,
            DoubleClick = v1298.DoubleClick,
            Icon = v1298.Icon,

            Tooltip = v1298.Tooltip,
            DisabledTooltip = v1298.DisabledTooltip,
            TooltipTable = nil,

            Risky = v1298.Risky,
            Disabled = v1298.Disabled,
            Visible = v1298.Visible,
            Locked = false,

            Base = nil,
            Stroke = nil,
            Content = nil,
            Label = nil,
            IconImage = nil,

            Addons = {},

            Tween = nil,
            Type = "Button",

            Parent = v1299,
        }

        local v1302 = v354("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 21),
            Parent = v1300,
        })

        v354("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalFlex = Enum.UIFlexAlignment.Fill,
            Padding = UDim.new(0, 6),
            Parent = v1302,
        })

        local function v1303(v1304, v1305)
            local v1306 = v1304.Content
            if not v1306 then
                return
            end

            local v1307 = v49:GetCustomIcon(v1305)
            if v1307 then
                v1304.IconImage = if v1304.IconImage then v49:ApplyIcon(v1304.IconImage, v1307) else v49:CreateIcon(v1307, {
                    LayoutOrder = 0,
                    Size = UDim2.fromOffset(14, 14),
                    Parent = v1306,
                })

                v1304.IconImage.Visible = true
                v370(v1304.IconImage, {
                    ImageColor3 = if v1304.Risky then "RedColor" elseif v1307.Custom then "WhiteColor" else "FontColor",
                    ImageTransparency = v1304.Disabled and 0.8 or 0.4,
                })
            elseif v1304.IconImage then
                v1304.IconImage.Visible = false
            end
        end

        local function v1308(v1309)
            local v1310 = v354("TextButton", {
                Active = not v1309.Disabled,
                BackgroundColor3 = v1309.Disabled and "BackgroundColor" or "MainColor",
                LayoutOrder = v1309.Type == "SubButton" and 2 or 0,
                Size = UDim2.fromScale(1, 1),
                Text = "",
                Visible = v1309.Visible,
                Parent = v1302,
            })

            local v1311 = v354("UIStroke", {
                Color = "OutlineColor",
                Transparency = v1309.Disabled and 0.5 or 0,
                Parent = v1310,
            })

            table.insert(
                v49.Corners,
                v354("UICorner", {
                    CornerRadius = UDim.new(0, v49.CornerRadius / 2),
                    Parent = v1310,
                })
            )

            local v1312 = v354("Frame", {
                AnchorPoint = Vector2.new(0.5, 0.5),
                AutomaticSize = Enum.AutomaticSize.X,
                BackgroundTransparency = 1,
                Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.fromOffset(0, 16),
                Parent = v1310,
            })
            v354("UIListLayout", {
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                Padding = UDim.new(0, 6),
                Parent = v1312,
            })
            v354("UIPadding", {
                PaddingLeft = UDim.new(0, 8),
                PaddingRight = UDim.new(0, 8),
                Parent = v1312,
            })

            v1309.Content = v1312
            v1309.Label = v354("TextLabel", {
                AutomaticSize = Enum.AutomaticSize.X,
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                Size = UDim2.fromOffset(0, 16),
                Text = v1309.Text,
                TextSize = 14,
                TextTransparency = v1309.Disabled and 0.8 or 0.4,
                Visible = v1309.Text ~= "",
                Parent = v1312,
            })

            if v1309.Risky then
                v1309.Label.TextColor3 = v49.Scheme.RedColor
                v49.Registry[v1309.Label].TextColor3 = "RedColor"
            end

            v1303(v1309, v1309.Icon)

            return v1310, v1311
        end

        local function v1313(v1314)
            table.insert(v1314.Connections, v1314.Base.MouseEnter:Connect(function()
                if v1314.Disabled then
                    return
                end

                v1314.Tween = v11:Create(v1314.Label, v49.TweenInfo, {
                    TextTransparency = 0,
                })
                v1314.Tween:Play()

                if v1314.IconImage and v1314.IconImage.Visible then
                    v373(v1314.IconImage, { ImageTransparency = 0 })
                end
            end))
            table.insert(v1314.Connections, v1314.Base.MouseLeave:Connect(function()
                if v1314.Disabled then
                    return
                end

                v1314.Tween = v11:Create(v1314.Label, v49.TweenInfo, {
                    TextTransparency = 0.4,
                })
                v1314.Tween:Play()

                if v1314.IconImage and v1314.IconImage.Visible then
                    v373(v1314.IconImage, { ImageTransparency = 0.4 })
                end
            end))

            table.insert(v1314.Connections, v1314.Base.MouseButton1Click:Connect(function()
                if v1314.Disabled or v1314.Locked then
                    return
                end

                if v1314.DoubleClick then
                    v1314.Locked = true

                    local v1315 = false
                    if v1314.IconImage then
                        v1315 = v1314.IconImage.Visible
                        v1314.IconImage.Visible = false
                    end

                    v1314.Label.Text = "Are you sure?"
                    v1314.Label.Visible = true
                    v1314.Label.TextColor3 = v49.Scheme.AccentColor
                    v49.Registry[v1314.Label].TextColor3 = "AccentColor"

                    local v1316 = v65(v1314.Base.MouseButton1Click, 0.5)

                    v1314.Label.Text = v1314.Text
                    v1314.Label.Visible = v1314.Text ~= ""
                    v1314.Label.TextColor3 = v1314.Risky and v49.Scheme.RedColor or v49.Scheme.FontColor
                    v49.Registry[v1314.Label].TextColor3 = v1314.Risky and "RedColor" or "FontColor"

                    if v1314.IconImage then
                        v1314.IconImage.Visible = v1315
                    end

                    if v1316 then
                        v49:SafeCallback(v1314.Func)
                    end

                    v6.RenderStepped:Wait()
                    v1314.Locked = false
                    return
                end

                v49:SafeCallback(v1314.Func)
            end))
        end

        v1301.Base, v1301.Stroke = v1308(v1301)
        v1313(v1301)

        function v1301:AddButton(...)
            local v1318 = v1293(...)

            local v1319 = {
                Connections = {},
                Destroyed = false,

                Text = v1318.Text,
                Func = v1318.Func,
                DoubleClick = v1318.DoubleClick,
                Icon = v1318.Icon,

                Tooltip = v1318.Tooltip,
                DisabledTooltip = v1318.DisabledTooltip,
                TooltipTable = nil,

                Risky = v1318.Risky,
                Disabled = v1318.Disabled,
                Visible = v1318.Visible,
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

            v1301.SubButton = v1319
            v1319.Base, v1319.Stroke = v1308(v1319)
            v1313(v1319)

            function v1319:UpdateColors()
                if v49.Unloaded then
                    return
                end

                v99(v1319.Tween)

                v1319.Base.BackgroundColor3 = v1319.Disabled and v49.Scheme.BackgroundColor or v49.Scheme.MainColor
                v1319.Label.TextTransparency = v1319.Disabled and 0.8 or 0.4
                v1319.Stroke.Transparency = v1319.Disabled and 0.5 or 0

                if v1319.IconImage and v1319.IconImage.Visible then
                    v370(v1319.IconImage, { ImageTransparency = v1319.Disabled and 0.8 or 0.4 })
                end

                v49.Registry[v1319.Base].BackgroundColor3 = v1319.Disabled and "BackgroundColor"
                    or "MainColor"
            end

            function v1319:SetDisabled(v1322: boolean)
                v1319.Disabled = v1322

                if v1319.TooltipTable then
                    v1319.TooltipTable.Disabled = v1319.Disabled
                end

                v1319.Base.Active = not v1319.Disabled
                v1319:UpdateColors()
                v49:UpdateAddons(v1319)
            end

            function v1319:SetVisible(v1324: boolean)
                v1319.Visible = v1324

                v1319.Base.Visible = v1319.Visible
                v1299:Resize()
            end

            function v1319:SetText(v1326: string)
                v1319.Text = v1326
                v1319.Label.Text = v1326
                v1319.Label.Visible = v1326 ~= ""
            end

            function v1319:SetIcon(v1328: string?)
                v1319.Icon = v1328
                v1303(v1319, v1328)
            end

            if typeof(v1319.Tooltip) == "string" or typeof(v1319.DisabledTooltip) == "string" then
                v1319.TooltipTable =
                    v49:AddTooltip(v1319.Tooltip, v1319.DisabledTooltip, v1319.Base)
                v1319.TooltipTable.Disabled = v1319.Disabled
            end

            v1319:UpdateColors()

            if v1318.Idx then
                v19[v1318.Idx] = v1319
            else
                table.insert(v19, v1319)
            end

            v1319.AddKeyPicker = v895.__index.AddKeyPicker
            v1319.AddSettings = v895.__index.AddSettings

            function v1319:Destroy()
                v1319.Destroyed = true

                if v1319.Connections then
                    for v1330, v1331 in v1319.Connections do
                        v1331:Disconnect()
                    end
                end

                if v1319.Addons then
                    for v1332 = #v1319.Addons, 1, -1 do
                        local v1333 = table.remove(v1319.Addons, v1332)
                        if v1333 and v1333.Destroy then
                            v1333:Destroy()
                        end
                    end
                end

                if v1319.TooltipTable then
                    v1319.TooltipTable:Destroy()
                end

                if v1319.Tween then
                    v1319.Tween:Destroy()
                end

                if v1319.Base then
                    v1319.Base:Destroy()
                end

                if v1318.Idx then
                    v19[v1318.Idx] = nil
                else
                    local v1334 = table.find(v19, v1319)

                    if v1334 then
                        table.remove(v19, v1334)
                    end
                end
            end

            return v1319
        end

        function v1301:UpdateColors()
            if v49.Unloaded then
                return
            end

            v99(v1301.Tween)

            v1301.Base.BackgroundColor3 = v1301.Disabled and v49.Scheme.BackgroundColor or v49.Scheme.MainColor
            v1301.Label.TextTransparency = v1301.Disabled and 0.8 or 0.4
            v1301.Stroke.Transparency = v1301.Disabled and 0.5 or 0

            if v1301.IconImage and v1301.IconImage.Visible then
                v370(v1301.IconImage, { ImageTransparency = v1301.Disabled and 0.8 or 0.4 })
            end

            v49.Registry[v1301.Base].BackgroundColor3 = v1301.Disabled and "BackgroundColor" or "MainColor"
        end

        function v1301:SetDisabled(v1337: boolean)
            v1301.Disabled = v1337

            if v1301.TooltipTable then
                v1301.TooltipTable.Disabled = v1301.Disabled
            end

            v1301.Base.Active = not v1301.Disabled
            v1301:UpdateColors()
            v49:UpdateAddons(v1301)
        end

        function v1301:SetVisible(v1339: boolean)
            v1301.Visible = v1339

            v1302.Visible = v1301.Visible
            v1299:Resize()
        end

        function v1301:SetText(v1341: string)
            v1301.Text = v1341
            v1301.Label.Text = v1341
            v1301.Label.Visible = v1341 ~= ""
        end

        function v1301:SetIcon(v1343: string?)
            v1301.Icon = v1343
            v1303(v1301, v1343)
        end

        if typeof(v1301.Tooltip) == "string" or typeof(v1301.DisabledTooltip) == "string" then
            v1301.TooltipTable = v49:AddTooltip(v1301.Tooltip, v1301.DisabledTooltip, v1301.Base)
            v1301.TooltipTable.Disabled = v1301.Disabled
        end

        v1301:UpdateColors()
        v1299:Resize()

        v1301.Holder = v1302
        table.insert(v1299.Elements, v1301)

        if v1298.Idx then
            v19[v1298.Idx] = v1301
        else
            table.insert(v19, v1301)
        end

        v1301.AddKeyPicker = v895.__index.AddKeyPicker
        v1301.AddSettings = v895.__index.AddSettings

        function v1301:Destroy()
            v1301.Destroyed = true

            if v1301.Connections then
                for v1345, v1346 in v1301.Connections do
                    v1346:Disconnect()
                end
            end

            if v1301.Addons then
                for v1347 = #v1301.Addons, 1, -1 do
                    local v1348 = table.remove(v1301.Addons, v1347)
                    if v1348 and v1348.Destroy then
                        v1348:Destroy()
                    end
                end
            end

            if v1301.TooltipTable then
                v1301.TooltipTable:Destroy()
            end

            if v1301.Tween then
                v1301.Tween:Destroy()
            end

            if v1301.SubButton then
                v1301.SubButton:Destroy()
            end

            if v1302 then
                v1302:Destroy()
            end

            local v1349 = table.find(v1299.Elements, v1301)
            if v1349 then
                table.remove(v1299.Elements, v1349)
            end

            v1299:Resize()

            if v1298.Idx then
                v19[v1298.Idx] = nil
            else
                local v1350 = table.find(v19, v1301)

                if v1350 then
                    table.remove(v19, v1350)
                end
            end
        end

        return v1301
    end

    function v1245:AddCheckbox(v1352, v1353)
        if v1351.Destroyed then return nil end

        v1353 = v49:Validate(v1353, v50.Toggle)

        local v1354 = v1351
        local v1355 = v1354.Container

        local v1356 = {
            Connections = {},
            Destroyed = false,

            Text = v1353.Text,
            Value = v1353.Default,

            Tooltip = v1353.Tooltip,
            DisabledTooltip = v1353.DisabledTooltip,
            TooltipTable = nil,

            Callback = v1353.Callback,
            Changed = v1353.Changed,

            Risky = v1353.Risky,
            Disabled = v1353.Disabled,
            Visible = v1353.Visible,

            Addons = {},
            AnyKeyPickerPicking = false,

            Variant = "Checkbox",
            Type = "Toggle",

            Parent = v1354,
        }

        local v1357 = v354("TextButton", {
            Active = not v1356.Disabled,
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 18),
            Text = "",
            Visible = v1356.Visible,
            Parent = v1355,
        })

        local v1358 = v354("TextLabel", {
            BackgroundTransparency = 1,
            Position = UDim2.fromOffset(26, 0),
            Size = UDim2.new(1, -26, 1, 0),
            Text = v1356.Text,
            TextSize = 14,
            TextTransparency = 0.4,
            TextXAlignment = Enum.TextXAlignment.Left,
            Parent = v1357,
        })

        v354("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Right,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            Padding = UDim.new(0, 6),
            Parent = v1358,
        })

        local v1359 = v354("Frame", {
            BackgroundColor3 = "MainColor",
            Size = UDim2.fromScale(1, 1),
            SizeConstraint = Enum.SizeConstraint.RelativeYY,
            Parent = v1357,
        })
        table.insert(
            v49.Corners,
            v354("UICorner", {
                CornerRadius = UDim.new(0, v49.CornerRadius / 2),
                Parent = v1359,
            })
        )

        local v1360 = v354("UIStroke", {
            Color = "OutlineColor",
            Parent = v1359,
        })

        local v1361 = v49:CreateIcon(v425, {
            ImageColor3 = "FontColor",
            ImageTransparency = 1,
            Position = UDim2.fromOffset(2, 2),
            Size = UDim2.new(1, -4, 1, -4),
            Parent = v1359,
        })

        function v1356:UpdateColors()
            v1356:Display()
        end

        function v1356:Display()
            if v49.Unloaded then
                return
            end

            v1360.Transparency = v1356.Disabled and 0.5 or 0

            if v1356.Disabled then
                v1358.TextTransparency = 0.8
                v370(v1361, { ImageTransparency = v1356.Value and 0.8 or 1 })

                v1359.BackgroundColor3 = v49.Scheme.BackgroundColor
                v49.Registry[v1359].BackgroundColor3 = "BackgroundColor"

                return
            end

            v11:Create(v1358, v49.TweenInfo, {
                TextTransparency = v1356.Value and 0 or 0.4,
            }):Play()
            v373(v1361, { ImageTransparency = v1356.Value and 0 or 1 })

            v1359.BackgroundColor3 = v49.Scheme.MainColor
            v49.Registry[v1359].BackgroundColor3 = "MainColor"
        end

        function v1356:OnChanged(v1365)
            v1356.Changed = v1365
        end

        function v1356:RunChanged()
            if v1356.Disabled then
                return
            end

            v49:SafeCallback(v1356.Callback, v1356.Value)
            v49:SafeCallback(v1356.Changed, v1356.Value)
        end

        function v1356:SetValue(v1368)
            v1356.Value = v1368
            v1356:Display()

            for v1369, v1370 in v1356.Addons do
                if v1370.Type == "KeyPicker" and v1370.SyncToggleState then
                    v1370.Toggled = v1356.Value
                    v1370:Update()
                end
            end

            if not v1356.Disabled then
                v49:UpdateDependencyBoxes()
            end

            if not v1356.AnyKeyPickerPicking then
                v1356:RunChanged()
            end
        end

        function v1356:SetDisabled(v1372: boolean)
            v1356.Disabled = v1372

            if v1356.TooltipTable then
                v1356.TooltipTable.Disabled = v1356.Disabled
            end

            v49:UpdateAddons(v1356)

            v1357.Active = not v1356.Disabled
            v1356:Display()

            v49:UpdateDependencyBoxes()
        end

        function v1356:SetVisible(v1374: boolean)
            v1356.Visible = v1374

            v1357.Visible = v1356.Visible
            v1354:Resize()
        end

        function v1356:SetText(v1376: string)
            v1356.Text = v1376
            v1358.Text = v1376
        end

        table.insert(v1356.Connections, v1357.MouseButton1Click:Connect(function()
            if v1356.Disabled then
                return
            end

            v1356:SetValue(not v1356.Value)
        end))

        if typeof(v1356.Tooltip) == "string" or typeof(v1356.DisabledTooltip) == "string" then
            v1356.TooltipTable = v49:AddTooltip(v1356.Tooltip, v1356.DisabledTooltip, v1357)
            v1356.TooltipTable.Disabled = v1356.Disabled
        end

        if v1356.Risky then
            v1358.TextColor3 = v49.Scheme.RedColor
            v49.Registry[v1358].TextColor3 = "RedColor"
        end

        v1356:Display()
        v1354:Resize()

        v1356.TextLabel = v1358
        v1356.Container = v1355
        setmetatable(v1356, v895)

        v1356.Holder = v1357
        table.insert(v1354.Elements, v1356)

        v1356.Default = v1356.Value

        v20[v1352] = v1356

        function v1356:Destroy()
            v1356.Destroyed = true

            if v1356.Connections then
                for v1378, v1379 in v1356.Connections do
                    v1379:Disconnect()
                end
            end

            if v1356.TooltipTable then
                v1356.TooltipTable:Destroy()
            end

            if v1357 then
                v1357:Destroy()
            end

            if v1356.Addons then
                for v1380 = #v1356.Addons, 1, -1 do
                    local v1381 = table.remove(v1356.Addons, v1380)
                    if v1381 and v1381.Destroy then
                        v1381:Destroy()
                    end
                end
            end

            local v1382 = table.find(v1354.Elements, v1356)
            if v1382 then
                table.remove(v1354.Elements, v1382)
            end

            v1354:Resize()
            v20[v1352] = nil
        end

        return v1356
    end

    function v1245:AddToggle(v1384, v1385)
        if v1383.Destroyed then return nil end

        if v49.ForceCheckbox then
            return v1245.AddCheckbox(v1383, v1384, v1385)
        end

        v1385 = v49:Validate(v1385, v50.Toggle)

        local v1386 = v1383
        local v1387 = v1386.Container

        local v1388 = {
            Connections = {},
            Destroyed = false,

            Text = v1385.Text,
            Value = v1385.Default,

            Tooltip = v1385.Tooltip,
            DisabledTooltip = v1385.DisabledTooltip,
            TooltipTable = nil,

            Callback = v1385.Callback,
            Changed = v1385.Changed,

            Risky = v1385.Risky,
            Disabled = v1385.Disabled,
            Visible = v1385.Visible,

            Addons = {},
            AnyKeyPickerPicking = false,

            Variant = "Switch",
            Type = "Toggle",

            Parent = v1386,
        }

        local v1389 = v354("TextButton", {
            Active = not v1388.Disabled,
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 18),
            Text = "",
            Visible = v1388.Visible,
            Parent = v1387,
        })

        local v1390 = v354("TextLabel", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, -38, 1, 0),
            Text = v1388.Text,
            TextSize = 14,
            TextTransparency = 0.4,
            TextXAlignment = Enum.TextXAlignment.Left,
            Parent = v1389,
        })

        v354("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Right,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            Padding = UDim.new(0, 6),
            Parent = v1390,
        })

        local v1391 = v354("Frame", {
            AnchorPoint = Vector2.new(1, 0),
            BackgroundColor3 = "MainColor",
            Position = UDim2.fromScale(1, 0),
            Size = UDim2.fromOffset(32, 18),
            Parent = v1389,
        })
        v354("UICorner", {
            CornerRadius = UDim.new(1, 0),
            Parent = v1391,
        })
        v354("UIPadding", {
            PaddingBottom = UDim.new(0, 2),
            PaddingLeft = UDim.new(0, 2),
            PaddingRight = UDim.new(0, 2),
            PaddingTop = UDim.new(0, 2),
            Parent = v1391,
        })
        local v1392 = v354("UIStroke", {
            Color = "OutlineColor",
            Parent = v1391,
        })

        local v1393 = v354("Frame", {
            BackgroundColor3 = "FontColor",
            Size = UDim2.fromScale(1, 1),
            SizeConstraint = Enum.SizeConstraint.RelativeYY,
            Parent = v1391,
        })
        v354("UICorner", {
            CornerRadius = UDim.new(1, 0),
            Parent = v1393,
        })

        function v1388:UpdateColors()
            v1388:Display()
        end

        function v1388:Display()
            if v49.Unloaded then
                return
            end

            local v1396 = v1388.Value and 1 or 0

            v1391.BackgroundTransparency = v1388.Disabled and 0.75 or 0
            v1392.Transparency = v1388.Disabled and 0.75 or 0

            v1391.BackgroundColor3 = v1388.Value and v49.Scheme.AccentColor or v49.Scheme.MainColor
            v1392.Color = v1388.Value and v49.Scheme.AccentColor or v49.Scheme.OutlineColor

            v49.Registry[v1391].BackgroundColor3 = v1388.Value and "AccentColor" or "MainColor"
            v49.Registry[v1392].Color = v1388.Value and "AccentColor" or "OutlineColor"

            if v1388.Disabled then
                v1390.TextTransparency = 0.8
                v1393.AnchorPoint = Vector2.new(v1396, 0)
                v1393.Position = UDim2.fromScale(v1396, 0)

                v1393.BackgroundColor3 = v49:GetDarkerColor(v49.Scheme.FontColor)
                v49.Registry[v1393].BackgroundColor3 = function()
                    return v49:GetDarkerColor(v49.Scheme.FontColor)
                end

                return
            end

            v11:Create(v1390, v49.TweenInfo, {
                TextTransparency = v1388.Value and 0 or 0.4,
            }):Play()
            v11:Create(v1393, v49.TweenInfo, {
                AnchorPoint = Vector2.new(v1396, 0),
                Position = UDim2.fromScale(v1396, 0),
            }):Play()

            v1393.BackgroundColor3 = v49.Scheme.FontColor
            v49.Registry[v1393].BackgroundColor3 = "FontColor"
        end

        function v1388:OnChanged(v1398)
            v1388.Changed = v1398
        end

        function v1388:RunChanged()
            if v1388.Disabled then
                return
            end

            v49:SafeCallback(v1388.Callback, v1388.Value)
            v49:SafeCallback(v1388.Changed, v1388.Value)
        end

        function v1388:SetValue(v1401)
            v1388.Value = v1401
            v1388:Display()

            for v1402, v1403 in v1388.Addons do
                if v1403.Type == "KeyPicker" and v1403.SyncToggleState then
                    v1403.Toggled = v1388.Value
                    v1403:Update()
                end
            end

            if not v1388.Disabled then
                v49:UpdateDependencyBoxes()
            end

            if not v1388.AnyKeyPickerPicking then
                v1388:RunChanged()
            end
        end

        function v1388:SetDisabled(v1405: boolean)
            v1388.Disabled = v1405

            if v1388.TooltipTable then
                v1388.TooltipTable.Disabled = v1388.Disabled
            end

            v49:UpdateAddons(v1388)

            v1389.Active = not v1388.Disabled
            v1388:Display()

            v49:UpdateDependencyBoxes()
        end

        function v1388:SetVisible(v1407: boolean)
            v1388.Visible = v1407

            v1389.Visible = v1388.Visible
            v1386:Resize()
        end

        function v1388:SetText(v1409: string)
            v1388.Text = v1409
            v1390.Text = v1409
        end

        table.insert(v1388.Connections, v1389.MouseButton1Click:Connect(function()
            if v1388.Disabled then
                return
            end

            v1388:SetValue(not v1388.Value)
        end))

        if typeof(v1388.Tooltip) == "string" or typeof(v1388.DisabledTooltip) == "string" then
            v1388.TooltipTable = v49:AddTooltip(v1388.Tooltip, v1388.DisabledTooltip, v1389)
            v1388.TooltipTable.Disabled = v1388.Disabled
        end

        if v1388.Risky then
            v1390.TextColor3 = v49.Scheme.RedColor
            v49.Registry[v1390].TextColor3 = "RedColor"
        end

        v1388:Display()
        v1386:Resize()

        v1388.TextLabel = v1390
        v1388.Container = v1387
        setmetatable(v1388, v895)

        v1388.Holder = v1389
        table.insert(v1386.Elements, v1388)

        v1388.Default = v1388.Value

        v20[v1384] = v1388

        function v1388:Destroy()
            v1388.Destroyed = true

            if v1388.Connections then
                for v1411, v1412 in v1388.Connections do
                    v1412:Disconnect()
                end
            end

            if v1388.TooltipTable then
                v1388.TooltipTable:Destroy()
            end

            if v1389 then
                v1389:Destroy()
            end

            if v1388.Addons then
                for v1413 = #v1388.Addons, 1, -1 do
                    local v1414 = table.remove(v1388.Addons, v1413)
                    if v1414 and v1414.Destroy then
                        v1414:Destroy()
                    end
                end
            end

            local v1415 = table.find(v1386.Elements, v1388)
            if v1415 then
                table.remove(v1386.Elements, v1415)
            end

            v1386:Resize()
            v20[v1384] = nil
        end

        return v1388
    end

    function v1245:AddInput(v1417, v1418)
        if v1416.Destroyed then return nil end

        if typeof(v1418) == "table" and (typeof(v1418.VerifyValue) == "function" and v1418.Finished ~= true) then
            v1418.Finished = true
        end

        v1418 = v49:Validate(v1418, v50.Input)

        local v1419 = v1416
        local v1420 = v1419.Container

        local v1421 = {
            Connections = {},
            Destroyed = false,

            Text = v1418.Text,
            Value = v1418.Default,

            Finished = v1418.Finished,
            Numeric = v1418.Numeric,
            ClearTextOnFocus = v1418.ClearTextOnFocus,
            ClearTextOnBlur = v1418.ClearTextOnBlur,
            Placeholder = v1418.Placeholder,
            AllowEmpty = v1418.AllowEmpty,
            EmptyReset = v1418.EmptyReset,

            Tooltip = v1418.Tooltip,
            DisabledTooltip = v1418.DisabledTooltip,
            TooltipTable = nil,

            Callback = v1418.Callback,
            Changed = v1418.Changed,
            VerifyValue = v1418.VerifyValue,

            Disabled = v1418.Disabled,
            Visible = v1418.Visible,

            Addons = {},

            Holder = nil,
            Label = nil,
            Container = nil,

            Type = "Input",
        }

        local v1422 = v354("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 39),
            Visible = v1421.Visible,
            Parent = v1420,
        })

        local v1423 = v354("TextLabel", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 14),
            Text = v1421.Text,
            TextSize = 14,
            TextXAlignment = Enum.TextXAlignment.Left,
            Parent = v1422,
        })

        local v1424 = v354("TextBox", {
            AnchorPoint = Vector2.new(0, 1),
            BackgroundColor3 = "MainColor",
            ClearTextOnFocus = not v1421.Disabled and v1421.ClearTextOnFocus,
            PlaceholderText = v1421.Placeholder,
            Position = UDim2.fromScale(0, 1),
            Size = UDim2.new(1, 0, 0, 21),
            Text = v1421.Value,
            TextEditable = not v1421.Disabled,
            TextScaled = true,
            TextXAlignment = Enum.TextXAlignment.Left,
            Parent = v1422,
        })

        v354("UIPadding", {
            PaddingBottom = UDim.new(0, 3),
            PaddingLeft = UDim.new(0, 8),
            PaddingRight = UDim.new(0, 8),
            PaddingTop = UDim.new(0, 4),
            Parent = v1424,
        })

        local v1425 = v354("UIStroke", {
            Color = "OutlineColor",
            Parent = v1424,
        })

        table.insert(
            v49.Corners,
            v354("UICorner", {
                CornerRadius = UDim.new(0, v49.CornerRadius / 2),
                Parent = v1424,
            })
        )

        function v1421:UpdateColors()
            if v49.Unloaded then
                return
            end

            v1423.TextTransparency = v1421.Disabled and 0.8 or 0
            v1424.TextTransparency = v1421.Disabled and 0.8 or 0
            v1425.Transparency = v1421.Disabled and 0.5 or 0

            v1424.BackgroundColor3 = v1421.Disabled and v49.Scheme.BackgroundColor or v49.Scheme.MainColor
            v49.Registry[v1424].BackgroundColor3 = v1421.Disabled and "BackgroundColor" or "MainColor"
        end

        function v1421:OnChanged(v1428)
            v1421.Changed = v1428
        end

        function v1421:RunChanged()
            if v1421.Disabled then
                return
            end

            v49:SafeCallback(v1421.Callback, v1421.Value)
            v49:SafeCallback(v1421.Changed, v1421.Value)
        end

        function v1421:SetValue(v1431)
            if not v1421.AllowEmpty and v102(v1431) == "" then
                v1431 = v1421.EmptyReset
            end

            if v1418.MaxLength and #v1431 > v1418.MaxLength then
                v1431 = v1431:sub(1, v1418.MaxLength)
            end

            if v1421.Numeric then
                if #tostring(v1431) > 0 and not tonumber(v1431) then
                    v1431 = v1421.Value
                end
            end

            if typeof(v1418.VerifyValue) == "function" and (v1431 ~= v1421.EmptyReset and v1418.VerifyValue(v1431) ~= true) then
                v1431 = v1421.EmptyReset
            end

            v1421.Value = v1431
            v1424.Text = v1431

            v1421:RunChanged()
        end

        function v1421:SetDisabled(v1433: boolean)
            v1421.Disabled = v1433

            if v1421.TooltipTable then
                v1421.TooltipTable.Disabled = v1421.Disabled
            end

            v1424.ClearTextOnFocus = not v1421.Disabled and v1421.ClearTextOnFocus
            v1424.TextEditable = not v1421.Disabled
            v1421:UpdateColors()

            v49:UpdateAddons(v1421)
        end

        function v1421:SetVisible(v1435: boolean)
            v1421.Visible = v1435

            v1422.Visible = v1421.Visible
            v1419:Resize()
        end

        function v1421:SetText(v1437: string)
            v1421.Text = v1437
            v1423.Text = v1437
        end

        if v1421.Finished then
            table.insert(v1421.Connections, v1424.FocusLost:Connect(function(v1438)
                if not v1438 then
                    if v1421.ClearTextOnBlur then
                        v1424.Text = v1421.Value
                    end

                    return
                end

                v1421:SetValue(v1424.Text)
            end))
        else
            table.insert(v1421.Connections, v1424:GetPropertyChangedSignal("Text"):Connect(function()
                if v1424.Text == v1421.Value then return end

                v1421:SetValue(v1424.Text)
            end))
        end

        table.insert(v1421.Connections, v1424.Focused:Connect(function()
            if v1421.Disabled then
                return
            end

            v49.Registry[v1425].Color = "AccentColor"
            v11:Create(v1425, v49.TweenInfo, {
                Color = v49.Scheme.AccentColor,
            }):Play()
        end))

        table.insert(v1421.Connections, v1424.FocusLost:Connect(function()
            if v1421.Disabled then
                return
            end

            v49.Registry[v1425].Color = "OutlineColor"
            v11:Create(v1425, v49.TweenInfo, {
                Color = v49.Scheme.OutlineColor,
            }):Play()
        end))

        if typeof(v1421.Tooltip) == "string" or typeof(v1421.DisabledTooltip) == "string" then
            v1421.TooltipTable = v49:AddTooltip(v1421.Tooltip, v1421.DisabledTooltip, v1424)
            v1421.TooltipTable.Disabled = v1421.Disabled
        end

        v1419:Resize()

        v1421.Holder = v1422
        v1421.Label = v1423
        v1421.Container = v1424

        v1421.AddSettings = v895.__index.AddSettings
        table.insert(v1419.Elements, v1421)

        v1421.Default = v1421.Value
        if typeof(v1418.VerifyValue) == "function" and (v1421.Default ~= v1421.EmptyReset and v1418.VerifyValue(v1421.Default) ~= true) then
            v1421:SetValue(v1421.EmptyReset)
            v1421.Default = v1421.EmptyReset
        end

        v1421:UpdateColors()
        v21[v1417] = v1421

        function v1421:Destroy()
            v1421.Destroyed = true

            if v1421.Connections then
                for v1440, v1441 in v1421.Connections do
                    v1441:Disconnect()
                end
            end

            if v1421.Addons then
                for v1442 = #v1421.Addons, 1, -1 do
                    local v1443 = table.remove(v1421.Addons, v1442)
                    if v1443 and v1443.Destroy then
                        v1443:Destroy()
                    end
                end
            end

            if v1421.TooltipTable then
                v1421.TooltipTable:Destroy()
            end

            if v1422 then
                v1422:Destroy()
            end

            local v1444 = table.find(v1419.Elements, v1421)
            if v1444 then
                table.remove(v1419.Elements, v1444)
            end

            v1419:Resize()
            v21[v1417] = nil
        end

        return v1421
    end

    function v1245:AddSlider(v1446, v1447)
        if v1445.Destroyed then return nil end

        v1447 = v49:Validate(v1447, v50.Slider)

        local v1448 = v1445
        local v1449 = v1448.Container

        local v1450 = {
            Connections = {},
            Destroyed = false,

            Text = v1447.Text,
            Value = v1447.Default,

            Min = v1447.Min,
            Max = v1447.Max,

            Prefix = v1447.Prefix,
            Suffix = v1447.Suffix,
            Compact = v1447.Compact,
            Rounding = v1447.Rounding,
            HideMax = v1447.HideMax,

            Tooltip = v1447.Tooltip,
            DisabledTooltip = v1447.DisabledTooltip,
            TooltipTable = nil,

            Callback = v1447.Callback,
            Changed = v1447.Changed,

            Disabled = v1447.Disabled,
            Visible = v1447.Visible,

            AllowRightClickInput = v1447.AllowRightClickInput,

            Type = "Slider",
        }

        local v1451 = v354("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, v1447.Compact and 15 or 33),
            Visible = v1450.Visible,
            Parent = v1449,
        })

        local v1452
        if not v1447.Compact then
            v1452 = v354("TextLabel", {
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, 14),
                Text = v1450.Text,
                TextSize = 14,
                TextXAlignment = Enum.TextXAlignment.Left,
                Parent = v1451,
            })
        end

        local v1453 = v354("TextButton", {
            Active = not v1450.Disabled,
            AnchorPoint = Vector2.new(0, 1),
            BackgroundColor3 = "MainColor",
            Position = UDim2.fromScale(0, 1),
            Size = UDim2.new(1, 0, 0, 15),
            Text = "",
            Parent = v1451,
        })

        v354("UIStroke", {
            Color = "OutlineColor",
            Parent = v1453,
        })

        local v1454 = v354("TextLabel", {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            Text = "",
            TextSize = 14,
            ZIndex = v1453.ZIndex + 2,
            Parent = v1453,
        })
        v354("UIStroke", {
            ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual,
            Color = v63,
            LineJoinMode = Enum.LineJoinMode.Miter,
            Parent = v1454,
        })

        local v1455
        if v1447.AllowRightClickInput then
            v1455 = v354("TextBox", {
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(1, 1),
                Text = "",
                TextSize = 14,
                ZIndex = v1453.ZIndex + 3,
                Visible = false,
                ClearTextOnFocus = false,
                Parent = v1453,
            })
            v354("UIStroke", {
                ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual,
                Color = v63,
                LineJoinMode = Enum.LineJoinMode.Miter,
                Parent = v1455,
            })
        end

        local v1456 = v354("Frame", {
            BackgroundColor3 = "AccentColor",
            Size = UDim2.fromScale(0.5, 1),
            ZIndex = v1453.ZIndex + 1,
            Parent = v1453,
        })

        table.insert(
            v49.Corners,
            v354("UICorner", {
                CornerRadius = UDim.new(0, v49.CornerRadius / 2),
                Parent = v1453,
            })
        )

        table.insert(
            v49.Corners,
            v354("UICorner", {
                CornerRadius = UDim.new(0, v49.CornerRadius / 2),
                Parent = v1456,
            })
        )

        function v1450:UpdateColors()
            if v49.Unloaded then
                return
            end

            if v1452 then
                v1452.TextTransparency = v1450.Disabled and 0.8 or 0
            end
            v1454.TextTransparency = v1450.Disabled and 0.8 or 0

            if v1447.AllowRightClickInput then
                v1455.TextTransparency = v1450.Disabled and 0.8 or 0
            end

            v1456.BackgroundColor3 = v1450.Disabled and v49.Scheme.OutlineColor or v49.Scheme.AccentColor
            v49.Registry[v1456].BackgroundColor3 = v1450.Disabled and "OutlineColor" or "AccentColor"
        end

        function v1450:Display()
            if v49.Unloaded then
                return
            end

            local v1459 = nil
            if v1447.FormatDisplayValue then
                v1459 = v1447.FormatDisplayValue(v1450, v1450.Value)
            end

            if v1459 then
                v1454.Text = tostring(v1459)
            else
                if v1447.Compact then
                    v1454.Text =
                        string.format("%s: %s%s%s", v1450.Text, v1450.Prefix, v1450.Value, v1450.Suffix)
                elseif v1447.HideMax then
                    v1454.Text = string.format("%s%s%s", v1450.Prefix, v1450.Value, v1450.Suffix)
                else
                    v1454.Text = string.format(
                        "%s%s%s/%s%s%s",
                        v1450.Prefix,
                        v1450.Value,
                        v1450.Suffix,
                        v1450.Prefix,
                        v1450.Max,
                        v1450.Suffix
                    )
                end
            end

            local v1460 = (v1450.Value - v1450.Min) / (v1450.Max - v1450.Min)
            v1456.Size = UDim2.fromScale(v1460, 1)
        end

        function v1450:OnChanged(v1462)
            v1450.Changed = v1462
        end

        function v1450:SetMax(v1464)
            assert(v1464 > v1450.Min, "Max value cannot be less than the current min value.")

            v1450:SetValue(math.clamp(v1450.Value, v1450.Min, v1464))
            v1450.Max = v1464
            v1450:Display()
        end

        function v1450:SetMin(v1466)
            assert(v1466 < v1450.Max, "Min value cannot be greater than the current max value.")

            v1450:SetValue(math.clamp(v1450.Value, v1466, v1450.Max))
            v1450.Min = v1466
            v1450:Display()
        end

        function v1450:RunChanged()
            if v1450.Disabled then
                return
            end

            v49:SafeCallback(v1450.Callback, v1450.Value)
            v49:SafeCallback(v1450.Changed, v1450.Value)
        end

        function v1450:SetValue(v1469)
            local v1470 = tonumber(v1469)
            if not v1470 or v1470 == v1450.Value then
                return
            end

            v1470 = math.clamp(v1470, v1450.Min, v1450.Max)

            v1450.Value = v1470
            v1450:Display()

            v1450:RunChanged()
        end

        function v1450:SetDisabled(v1472: boolean)
            v1450.Disabled = v1472

            if v1450.TooltipTable then
                v1450.TooltipTable.Disabled = v1450.Disabled
            end

            v1453.Active = not v1450.Disabled
            v1450:UpdateColors()
        end

        function v1450:SetVisible(v1474: boolean)
            v1450.Visible = v1474

            v1451.Visible = v1450.Visible
            v1448:Resize()
        end

        function v1450:SetText(v1476: string)
            v1450.Text = v1476
            if v1452 then
                v1452.Text = v1476
                return
            end
            v1450:Display()
        end

        function v1450:SetPrefix(v1478: string)
            v1450.Prefix = v1478
            v1450:Display()
        end

        function v1450:SetSuffix(v1480: string)
            v1450.Suffix = v1480
            v1450:Display()
        end

        if v1447.AllowRightClickInput then
            local v1481 = ""
            table.insert(v1450.Connections, v1455:GetPropertyChangedSignal("Text"):Connect(function()
                local v1482 = v1455.Text
                local v1483 = tonumber(v1482)

                if #tostring(v1482) > 0 and not v1483 and v1482 ~= "-" then
                    v1455.Text = v1481
                else
                    if v1450.Rounding == 0 and v1482:find("%.") then
                        v1455.Text = v1481
                        return
                    end

                    local v1484 = v1482:find("%.")
                    if v1484 and v1450.Rounding > 0 then
                        local v1485 = #v1482 - v1484
                        if v1485 > v1450.Rounding then
                            v1455.Text = v1481
                            return
                        end
                    end

                    v1481 = v1482
                end
            end))

            table.insert(v1450.Connections, v1455.FocusLost:Connect(function()
                v1455.Visible = false
                v1454.Visible = true

                local v1486 = tonumber(v1455.Text)
                if not v1486 then
                    return
                end

                v1486 = v104(v1486, v1450.Rounding)
                v1450:SetValue(v1486)
            end))
        end

        local v1487 = 0
        table.insert(v1450.Connections, v1453.InputBegan:Connect(function(v1488: InputObject)
            local v1489 = v75(v1488) or v1488.UserInputType == Enum.UserInputType.MouseButton2
            if not v1489 or v1450.Disabled then
                return
            end

            if v1447.AllowRightClickInput then
                local v1490 = v1488.UserInputType == Enum.UserInputType.MouseButton2
                local v1491 = false

                if v49.IsMobile and v1488.UserInputType == Enum.UserInputType.Touch then
                    if tick() - v1487 < 0.3 then
                        v1491 = true
                    end

                    v1487 = tick()
                end

                if v1490 or v1491 then
                    v1455.Text = tostring(v1450.Value)
                    v1455.Visible = true
                    v1454.Visible = false

                    task.spawn(v1455.CaptureFocus, v1455)
                    return
                end
            end

            if not v75(v1488) then
                return
            end

            if v49.ActiveTab then
                for v1492, v1493 in v49.ActiveTab.Sides do
                    v1493.ScrollingEnabled = false
                end
            end

            if v49.ActiveLoading and v49.ActiveLoading.Sidebar then
                v49.ActiveLoading.Sidebar.Container.ScrollingEnabled = false
            end

            while v80(v1488) and not v1450.Destroyed do
                local v1494 = v17.X
                local v1495 = math.clamp((v1494 - v1453.AbsolutePosition.X) / v1453.AbsoluteSize.X, 0, 1)

                local v1496 = v1450.Value
                v1450.Value = v104(v1450.Min + ((v1450.Max - v1450.Min) * v1495), v1450.Rounding)

                v1450:Display()
                if v1450.Value ~= v1496 then
                    v1450:RunChanged()
                end

                v6.RenderStepped:Wait()
            end

            if v49.ActiveTab then
                for v1497, v1498 in v49.ActiveTab.Sides do
                    v1498.ScrollingEnabled = true
                end
            end

            if v49.ActiveLoading and v49.ActiveLoading.Sidebar then
                v49.ActiveLoading.Sidebar.Container.ScrollingEnabled = true
            end
        end))

        if typeof(v1450.Tooltip) == "string" or typeof(v1450.DisabledTooltip) == "string" then
            v1450.TooltipTable = v49:AddTooltip(v1450.Tooltip, v1450.DisabledTooltip, v1453)
            v1450.TooltipTable.Disabled = v1450.Disabled
        end

        v1450:UpdateColors()
        v1450:Display()
        v1448:Resize()

        v1450.Holder = v1451
        table.insert(v1448.Elements, v1450)

        v1450.Default = v1450.Value

        v21[v1446] = v1450

        function v1450:Destroy()
            v1450.Destroyed = true

            if v1450.Connections then
                for v1500, v1501 in v1450.Connections do
                    v1501:Disconnect()
                end
            end

            if v1450.TooltipTable then
                v1450.TooltipTable:Destroy()
            end

            if v1451 then
                v1451:Destroy()
            end

            local v1502 = table.find(v1448.Elements, v1450)
            if v1502 then
                table.remove(v1448.Elements, v1502)
            end

            v1448:Resize()
            v21[v1446] = nil
        end

        return v1450
    end

    function v1245:AddDropdown(v1504, v1505)
        if v1503.Destroyed then return nil end

        v1505 = v49:Validate(v1505, v50.Dropdown)

        local v1506 = v1503
        local v1507 = v1506.Container

        if v1505.SpecialType == "Player" then
            v1505.Values = v148(v1505.ExcludeLocalPlayer)
            v1505.AllowNull = true
        elseif v1505.SpecialType == "Team" then
            v1505.Values = v154()
            v1505.AllowNull = true
        end

        local v1508 = {
            Connections = {},
            Destroyed = false,

            Text = typeof(v1505.Text) == "string" and v1505.Text or nil,

            Value = v1505.Multi and {} or nil,
            Values = v1505.Values,
            DisabledValues = v1505.DisabledValues,
            ValueImages = v1505.ValueImages,
            FormatValue = v1505.FormatValue,
            FormatDisplayValue = v1505.FormatDisplayValue,
            FormatListValue = v1505.FormatListValue,

            Multi = v1505.Multi,
            DragSelect = v1505.Multi and not v49.IsMobile and v1505.DragSelect == true,
            KeepDisabledValuePosition = v1505.KeepDisabledValuePosition == true,

            SpecialType = v1505.SpecialType,
            ExcludeLocalPlayer = v1505.ExcludeLocalPlayer,
            EnablePlayerImages = v1505.EnablePlayerImages,

            Tooltip = v1505.Tooltip,
            DisabledTooltip = v1505.DisabledTooltip,
            TooltipTable = nil,

            Callback = v1505.Callback,
            Changed = v1505.Changed,

            Disabled = v1505.Disabled,
            Visible = v1505.Visible,

            Addons = {},

            Holder = nil,
            Label = nil,
            Container = nil,

            Type = "Dropdown",
        }

        local v1509 = v354("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, v1508.Text and 39 or 21),
            Visible = v1508.Visible,
            Parent = v1507,
        })

        local v1510 = v354("TextLabel", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 14),
            Text = v1508.Text,
            TextSize = 14,
            TextXAlignment = Enum.TextXAlignment.Left,
            Visible = not not v1505.Text,
            ZIndex = 3,
            Parent = v1509,
        })

        local v1511 = v354("TextButton", {
            AnchorPoint = Vector2.new(0, 1),
            BackgroundColor3 = "MainColor",
            Position = UDim2.fromScale(0, 1),
            Size = UDim2.new(1, 0, 0, 21),
            Text = "",
            TextTransparency = 1,
            ZIndex = 2,
            Parent = v1509,
        })

        v354("UIPadding", {
            PaddingLeft = UDim.new(0, 8),
            PaddingRight = UDim.new(0, 4),
            Parent = v1511,
        })

        local v1512 = v354("UIStroke", {
            Color = "OutlineColor",
            Parent = v1511,
        })

        local v1513 = v354("UICorner", {
            TopLeftRadius = UDim.new(0, v49.CornerRadius / 2),
            TopRightRadius = UDim.new(0, v49.CornerRadius / 2),
            BottomRightRadius = UDim.new(0, v49.CornerRadius / 2),
            BottomLeftRadius = UDim.new(0, v49.CornerRadius / 2),
            Parent = v1511,
        }); table.insert(v49.SpecificCorners, v1513)

        local v1514 = v49:CreateIcon(nil, {
            Position = UDim2.fromOffset(-4, 3),
            Size = UDim2.fromOffset(16, 16),
            ImageTransparency = 1,
            ZIndex = 2,
            Parent = v1511,
        })

        local v1515 = v354("TextButton", {
            Active = not v1508.Disabled,
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 21),
            Text = "---",
            TextSize = 14,
            TextXAlignment = Enum.TextXAlignment.Left,
            ZIndex = 2,
            Parent = v1511,
        })

        local v1516 = v49:CreateIcon(v426, {
            AnchorPoint = Vector2.new(1, 0.5),
            ImageColor3 = "FontColor",
            ImageTransparency = 0.5,
            Position = UDim2.fromScale(1, 0.5),
            Size = UDim2.fromOffset(16, 16),
            Parent = v1511,
        })

        local v1517
        if v1505.Searchable then
            v1517 = v354("TextBox", {
                BackgroundTransparency = 1,
                PlaceholderText = "Search...",
                Position = UDim2.fromOffset(-8, 0),
                Size = UDim2.new(1, -12, 1, 0),
                TextSize = 14,
                TextXAlignment = Enum.TextXAlignment.Left,
                Visible = false,
                Parent = v1515,
            })
            v354("UIPadding", {
                PaddingLeft = UDim.new(0, 8),
                Parent = v1517,
            })

            table.insert(v1508.Connections, v1517.Focused:Connect(function()
                v49.Registry[v1512].Color = "AccentColor"
                v11:Create(v1512, v49.TweenInfo, {
                    Color = v49.Scheme.AccentColor,
                }):Play()
            end))

            table.insert(v1508.Connections, v1517.FocusLost:Connect(function()
                v49.Registry[v1512].Color = "OutlineColor"
                v11:Create(v1512, v49.TweenInfo, {
                    Color = v49.Scheme.OutlineColor,
                }):Play()
            end))
        end

        local v1518 = function(v1519, v1520)
            if not v1519 then
                return nil
            end

            local v1521 = nil
            if v1508.SpecialType == "Player" and v1508.EnablePlayerImages == true then
                local v1522 = v1519
                if typeof(v1522) ~= "Instance" and v1520 ~= nil then
                    v1522 = v1520
                end

                if typeof(v1522) == "Instance" and v1522:IsA("Player") then
                    v1521 = { Url = string.format("rbxthumb://type=AvatarHeadShot&id=%s&w=48&h=48", tostring(v1522.UserId)) }
                end
            end

            if v1508.ValueImages then
                local v1523 = v1508.ValueImages[v1519]
                if v1523 == nil and v1520 ~= nil then
                    v1523 = v1508.ValueImages[v1520]
                end

                if v1523 then
                    v1521 = v49:GetCustomIcon(v1523)
                end
            end

            return v1521
        end

        local v1524
        v1524 = v49:AddContextMenu(
            v1511,
            function()
                return UDim2.fromOffset((v1511.AbsoluteSize.X / v49.DPIScale), 0)
            end,
            function()
                return { 0.5, v1511.AbsoluteSize.Y + 1.5 }
            end,
            2,
            function(v1525: boolean)
                v1515.TextTransparency = (v1525 and v1517) and 1 or 0

                v370(v1516, { ImageTransparency = v1525 and 0 or 0.5, Rotation = v1525 and 180 or 0 })

                if v1517 then
                    v1517.Text = ""
                    v1517.Visible = v1525
                end

                local v1526 = UDim.new(0, v49.CornerRadius / 2)
                local v1527 = UDim.new(0, 0)

                v1513.TopLeftRadius = v1526
                v1513.TopRightRadius = v1526
                v1513.BottomRightRadius = v1525 and v1527 or v1526
                v1513.BottomLeftRadius = v1525 and v1527 or v1526

                local v1528 = v1524 and v1524.Corner
                if v1528 then
                    v1528.TopLeftRadius = v1527
                    v1528.TopRightRadius = v1527
                    v1528.BottomRightRadius = v1526
                    v1528.BottomLeftRadius = v1526
                end
            end,
            false,
            "bottom",
            "Dropdown"
        )
        v1508.Menu = v1524

        local v1529 = 21
        local v1530 = math.max(1, v1505.MaxVisibleDropdownItems + 2)
        local v1531 = {}
        local v1532 = {}
        local v1533 = {}

        local function v1534()
            local v1535 = v1511.AbsoluteSize.X / v49.DPIScale
            if not v1505.AutoWidth then
                return v1535
            end

            for v1536, v1537 in v1532 do
                local v1538 = v1533[v1537.FormattedValue]
                if not v1538 then
                    v1538 = v49:GetTextBounds(v1537.FormattedValue, v49.Scheme.Font, 14)
                    v1533[v1537.FormattedValue] = v1538
                end

                local v1539 = 16
                if v1537.ValueImage then
                    v1539 += 18
                end

                if v1537.IsDivider and v1537.Title then
                    v1539 += 40
                end

                v1535 = math.max(v1535, v1538 + v1539)
            end

            return math.ceil(v1535)
        end

        function v1508:RecalculateListSize(v1541)
            local v1542 = v1541 or #v1532
            local v1543 = math.clamp(v1542 * v1529, 0, v1505.MaxVisibleDropdownItems * v1529)

            v1524.Menu.CanvasSize = UDim2.fromOffset(0, v1542 * v1529)

            v1524:SetSize(function()
                return UDim2.fromOffset(v1534(), v1543)
            end)
        end

        function v1508:UpdateColors()
            if v49.Unloaded then
                return
            end

            v1510.TextTransparency = v1508.Disabled and 0.8 or 0
            v1515.TextTransparency = v1508.Disabled and 0.8 or 0
            v370(v1514, { ImageTransparency = v1508.Disabled and 0.8 or 0 })
            v370(v1516, { ImageTransparency = v1508.Disabled and 0.8 or v1524.Active and 0 or 0.5 })
        end

        function v1508:Display()
            if v49.Unloaded then
                return
            end

            local v1546 = ""
            local v1547 = nil
            local v1548 = not v92(v1508.Values)
            local v1549 = v1508.FormatDisplayValue or v1508.FormatValue

            if v1505.Multi then
                for v1550, v1551 in v1508.Values do
                    local v1552 = v1548 and v1550 or v1551

                    if not v95(v1551) and v1508.Value[v1552] then
                        if not v1547 then
                            v1547 = v1518(v1552, v1551)
                        end

                        v1546 = v1546
                            .. (v1549 and tostring(v1549(v1551)) or tostring(v1551))
                            .. ", "
                    end
                end

                v1546 = v1546:sub(1, #v1546 - 2)
            else
                local v1553 = v1508.Value
                if v1548 and v1508.Value ~= nil then
                    v1553 = v1508.Values[v1508.Value]
                end

                v1547 = v1518(v1508.Value, v1553)
                v1546 = v1553 and tostring(v1553) or ""

                if v1546 ~= "" and v1549 then
                    v1546 = tostring(v1549(v1546))
                end
            end

            local v1554 = v1546:gsub("<[^>]*>", "")
            if utf8.len(v1554) and utf8.len(v1554) > 25 then
                v1546 = v1554:sub(1, utf8.offset(v1554, 23) - 1) .. "..."
            end

            v1515.Text = (v1546 == "" and "---" or v1546)

            v1514 = v49:ApplyIcon(v1514, v1547)
            v370(v1514, { ImageTransparency = if v1547 then 0 else 1 })

            v1515.Size = v1547 and UDim2.new(1, -8, 0, 21) or UDim2.new(1, 0, 0, 21)
            v1515.Position = v1547 and UDim2.fromOffset(14, 0) or UDim2.fromOffset(0, 0)
        end

        function v1508:OnChanged(v1556)
            v1508.Changed = v1556
        end

        function v1508:GetActiveValues(v1558)
            local v1559 = {}

            if v1505.Multi then
                for v1560, v1561 in v1508.Value do
                    table.insert(v1559, v1560)
                end
            else
                if v1508.Value then
                    table.insert(v1559, v1508.Value)
                end
            end

            return v1558 == true and v87(v1559) or v1559
        end

        local v1562 = false
        local v1563 = nil
        local v1564 = nil
        local v1565 = nil
        local v1566 = nil
        local v1567 = {}
        local v1568 = nil
        local v1569 = nil

        local function v1570()
            local v1571 = v1508.Values
            local v1572 = v1508.DisabledValues
            local v1573 = not v92(v1571)
            local v1574 = v1508.FormatListValue or v1508.FormatValue

            --// Fuzzy-match dropdown values the same way the sidebar search
            --// does, so e.g. "clr" can find "Clear Inventory" in a list \\--
            local v1575 = v1517 and v130(v107(v1517.Text)) or ""
            local v1576 = v1575 ~= ""

            local v1577 = {}
            for v1578 in v1571 do
                table.insert(v1577, v1578)
            end

            if not v1573 then
                table.sort(v1577)
            end

            local v1579 = { { Items = {} } }
            local v1580 = 0

            for v1581, v1582 in v1577 do
                local v1583 = v1571[v1582]

                if v95(v1583) then
                    if not v1573 then
                        local v1584 = v1583.Title and tostring(v1583.Title) or nil

                        table.insert(v1579, {
                            Divider = {
                                IsDivider = true,
                                Title = v1584,
                                FormattedValue = v1584 or "",
                            },
                            Items = {},
                        })
                    end

                    continue
                end

                local v1585 = v1573 and v1582 or v1583
                local v1586 = tostring(v1574 and v1574(v1583) or v1583)

                local v1587 = 0
                if v1576 then
                    local v1588, v1589 = v111(v107((v1586:gsub("<[^>]*>", ""))), v1575)
                    if not v1588 then
                        continue
                    end
                    v1587 = v1589
                end

                local v1590 = table.find(v1572, v1585) ~= nil
                    or (v1583 ~= nil and v1583 ~= v1585 and table.find(v1572, v1583) ~= nil)

                local v1591 = {
                    Value = v1585,
                    RawValue = v1583,
                    FormattedValue = v1586,
                    IsDisabled = v1590,
                    ValueImage = v1518(v1585, v1583),
                    MatchScore = v1587,
                    Order = v1580 + 1,
                }

                v1580 += 1
                table.insert(v1579[#v1579].Items, v1591)
            end

            table.clear(v1532)

            for v1592, v1593 in v1579 do
                local v1594 = v1593.Items
                if v1576 then
                    if #v1594 == 0 then
                        continue
                    end

                    --// Best matches first; ties fall back to original order \\--
                    table.sort(v1594, function(v1595, v1596)
                        if v1595.MatchScore ~= v1596.MatchScore then
                            return v1595.MatchScore > v1596.MatchScore
                        end
                        return v1595.Order < v1596.Order
                    end)
                end

                if v1593.Divider then
                    table.insert(v1532, v1593.Divider)
                end

                if v1508.KeepDisabledValuePosition then
                    for v1597, v1598 in v1594 do
                        table.insert(v1532, v1598)
                    end

                    continue
                end

                for v1599, v1600 in v1594 do
                    if not v1600.IsDisabled then
                        table.insert(v1532, v1600)
                    end
                end

                for v1601, v1602 in v1594 do
                    if v1602.IsDisabled then
                        table.insert(v1532, v1602)
                    end
                end
            end
        end

        local function v1603()
            local v1604 = #v1532
            if v1604 <= v1530 then
                return 1
            end

            local v1605 = v1604 - v1530 + 1
            local v1606 = v1524.Menu.CanvasPosition.Y / v49.DPIScale
            local v1607 = math.floor(v1606 / v1529) + 1
            return math.clamp(v1607, 1, v1605)
        end

        function v1508:RefreshPool()
            local v1609 = #v1532
            local v1610 = v1603()

            for v1611, v1612 in v1531 do
                local v1613 = v1610 + v1611 - 1
                local v1614 = v1532[v1613]

                v1612.Entry = v1614
                v1612.Index = v1614 and v1613 or nil

                if not v1614 then
                    v1612.Container.Visible = false
                    continue
                end

                v1612.Container.Visible = true
                v1612.Container.Position = UDim2.fromOffset(0, (v1613 - 1) * v1529)

                local v1615 = v1613 == v1609
                v1612.Corner.BottomRightRadius = v1615 and UDim.new(0, v49.CornerRadius / 2) or UDim.new(0, 0)
                v1612.Corner.BottomLeftRadius = v1615 and UDim.new(0, v49.CornerRadius / 2) or UDim.new(0, 0)

                v1612.Button.Text = v1614.FormattedValue
                v1612.Button.TextXAlignment = v1614.IsDivider and Enum.TextXAlignment.Center or Enum.TextXAlignment.Left
                v1612.LeftLine.Visible = v1614.IsDivider == true
                v1612.RightLine.Visible = v1614.IsDivider == true and v1614.Title ~= nil

                if v1614.IsDivider then
                    v1612.Image.Visible = false
                    v1612.Button.Size = UDim2.new(1, 0, 0, v1529 - 1)
                    v1612.Button.Position = UDim2.fromOffset(0, 0)

                    if v1614.Title then
                        local v1616 = v49:GetTextBounds(v1614.Title, v49.Scheme.Font, 14)
                        local v1617 = v1616 // 2 + 10

                        v1612.LeftLine.Size = UDim2.new(0.5, -7 - v1617, 0, 2)
                        v1612.RightLine.Size = UDim2.new(0.5, -7 - v1617, 0, 2)
                    else
                        v1612.LeftLine.Size = UDim2.new(1, -14, 0, 2)
                    end

                    v1612:UpdateButton()
                    continue
                end

                if v1614.ValueImage then
                    v1612.Image = v49:ApplyIcon(v1612.Image, v1614.ValueImage)
                    v1612.Image.Visible = true
                    v1612.Button.Size = UDim2.new(1, -18, 0, v1529)
                    v1612.Button.Position = UDim2.fromOffset(18, 0)
                else
                    v1612.Image.Visible = false
                    v1612.Button.Size = UDim2.new(1, 0, 0, v1529)
                    v1612.Button.Position = UDim2.fromOffset(0, 0)
                end

                v1612:UpdateButton()
            end
        end

        function v1508:RunChanged()
            if v1508.Disabled then
                return
            end

            v49:SafeCallback(v1508.Callback, v1508.Value)
            v49:SafeCallback(v1508.Changed, v1508.Value)
        end

        local function v1619()
            v1562 = false
            v1563 = nil
            v1564 = nil
            v1565 = nil
            v1566 = nil
            table.clear(v1567)

            if v1568 then
                v1568:Disconnect()
                v1568 = nil
            end

            if v1569 then
                v1569:Disconnect()
                v1569 = nil
            end
        end

        local v1620 = 0

        local function v1621(v1622, v1623)
            local v1624 = v1532[v1622]
            if not v1624 or v1624.IsDisabled or v1624.IsDivider then
                return
            end

            local v1625 = v1567[v1624.Value]
            if v1623 then
                v1625 = not v1625
            end

            local v1626 = v1625 and true or false
            local v1627 = v1508.Value[v1624.Value] and true or false
            if v1626 == v1627 then
                return
            end

            if not v1626 and v1620 == 1 and not v1505.AllowNull then
                return
            end

            v1508.Value[v1624.Value] = v1626 and true or nil
            v1620 += v1626 and 1 or -1
        end

        local function v1628(v1629, v1630, v1631)
            for v1632 = v1629, v1630 do
                v1621(v1632, v1631)
            end
        end

        local function v1633(v1634)
            if v1634 == nil or v1634 == v1566 then
                return
            end

            v1566 = v1634

            local v1635 = math.min(v1563, v1634)
            local v1636 = math.max(v1563, v1634)
            v1620 = v1508:GetActiveValues(true)

            if v1564 == nil then
                v1628(v1635, v1636, true)
            else
                if v1564 < v1635 then
                    v1628(v1564, v1635 - 1, false)
                end
                if v1565 > v1636 then
                    v1628(v1636 + 1, v1565, false)
                end
                if v1635 < v1564 then
                    v1628(v1635, v1564 - 1, true)
                end
                if v1636 > v1565 then
                    v1628(v1565 + 1, v1636, true)
                end
            end

            v1564 = v1635
            v1565 = v1636

            for v1637, v1638 in v1531 do
                v1638:UpdateButton()
            end
        end

        local function v1639()
            local v1640 = {
                Entry = nil,
                Index = nil
            }

            local v1641 = v354("Frame", {
                BackgroundColor3 = "MainColor",
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, v1529),
                Visible = false,
                Parent = v1524.Menu,
            })

            local v1642 = v354("UICorner", {
                TopLeftRadius = UDim.new(0, 0),
                TopRightRadius = UDim.new(0, 0),
                BottomRightRadius = UDim.new(0, 0),
                BottomLeftRadius = UDim.new(0, 0),
                Parent = v1641,
            }); table.insert(v49.SpecificCorners, v1642)

            local v1643 = v49:CreateIcon(nil, {
                ImageTransparency = 0.5,
                Size = UDim2.fromOffset(16, 16),
                Position = UDim2.fromOffset(4, 3),
                Visible = false,
                Parent = v1641,
            })

            local v1644 = v354("TextButton", {
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, v1529),
                RichText = true,
                Text = "",
                TextSize = 14,
                TextTransparency = 0.5,
                TextXAlignment = Enum.TextXAlignment.Left,
                Parent = v1641,
            })
            v354("UIPadding", {
                PaddingLeft = UDim.new(0, 7),
                PaddingRight = UDim.new(0, 7),
                Parent = v1644,
            })

            local v1645 = v354("Frame", {
                BackgroundColor3 = "MainColor",
                BorderColor3 = "OutlineColor",
                BorderSizePixel = 1,
                Position = UDim2.fromOffset(7, (v1529 - 1) / 2 - 1),
                Visible = false,
                Parent = v1641,
            })

            local v1646 = v354("Frame", {
                AnchorPoint = Vector2.new(1, 0),
                BackgroundColor3 = "MainColor",
                BorderColor3 = "OutlineColor",
                BorderSizePixel = 1,
                Position = UDim2.new(1, -7, 0, (v1529 - 1) / 2 - 1),
                Visible = false,
                Parent = v1641,
            })

            v1640.Container = v1641
            v1640.Corner = v1642
            v1640.Image = v1643
            v1640.Button = v1644
            v1640.LeftLine = v1645
            v1640.RightLine = v1646

            function v1640:UpdateButton()
                local v1648 = v1640.Entry
                if not v1648 then
                    return
                end

                if v1648.IsDivider then
                    v1640.Selected = false
                    v1641.BackgroundTransparency = 1
                    v1644.TextTransparency = 0.5
                    return
                end

                local v1649
                if v1505.Multi then
                    v1649 = v1508.Value[v1648.Value]
                else
                    v1649 = v1508.Value == v1648.Value
                end

                v1640.Selected = v1649 and true or false

                v1641.BackgroundTransparency = v1649 and 0 or 1
                v1644.TextTransparency = v1648.IsDisabled and 0.8 or v1649 and 0 or 0.5

                if v1648.ValueImage then
                    v370(v1640.Image, { ImageTransparency = v1648.IsDisabled and 0.8 or v1649 and 0 or 0.5 })
                end
            end

            table.insert(v1508.Connections, v1644.MouseButton1Click:Connect(function()
                local v1650 = v1640.Entry
                if not v1650 or v1650.IsDisabled or v1650.IsDivider or v1562 then
                    return
                end

                local v1651
                if v1505.Multi then
                    v1651 = v1508.Value[v1650.Value]
                else
                    v1651 = v1508.Value == v1650.Value
                end

                local v1652 = not v1651
                if not (v1508:GetActiveValues(true) == 1 and not v1652 and not v1505.AllowNull) then
                    v1651 = v1652
                    if v1505.Multi then
                        v1508.Value[v1650.Value] = v1651 and true or nil
                    else
                        v1508.Value = v1651 and v1650.Value or nil
                    end

                    for v1653, v1654 in v1531 do
                        v1654:UpdateButton()
                    end
                end

                v1640:UpdateButton()
                v1508:Display()

                v49:UpdateDependencyBoxes()
                v1508:RunChanged()
            end))

            table.insert(v1508.Connections, v1644.MouseEnter:Connect(function()
                local v1655 = v1640.Entry
                if not v1655 or v1655.IsDisabled or v1655.IsDivider then
                    return
                end

                if v1640.Selected then
                    return
                end

                v11:Create(v1641, v49.TweenInfo, {
                    BackgroundTransparency = 0.85,
                }):Play()
                v11:Create(v1644, v49.TweenInfo, {
                    TextTransparency = 0.25,
                }):Play()

                v373(v1640.Image, { ImageTransparency = 0.25 })
            end))

            table.insert(v1508.Connections, v1644.MouseLeave:Connect(function()
                local v1656 = v1640.Entry
                if not v1656 or v1656.IsDisabled or v1656.IsDivider then
                    return
                end

                if v1640.Selected then
                    return
                end

                v11:Create(v1641, v49.TweenInfo, {
                    BackgroundTransparency = 1,
                }):Play()
                v11:Create(v1644, v49.TweenInfo, {
                    TextTransparency = 0.5,
                }):Play()

                v373(v1640.Image, { ImageTransparency = 0.5 })
            end))

            table.insert(v1508.Connections, v1644.InputBegan:Connect(function(v1657)
                if not (v1505.Multi and v1508.DragSelect and not v49.IsMobile) then
                    return
                end

                local v1658 = v1640.Entry
                if not v1658 or v1658.IsDisabled or v1658.IsDivider then
                    return
                end

                if not v72(v1657) then
                    return
                end

                v1562 = true
                v1563 = v1640.Index
                table.clear(v1567)

                for v1659, v1660 in v1532 do
                    if v1660.IsDivider then continue end
                    v1567[v1660.Value] = v1508.Value[v1660.Value]
                end

                v1633(v1640.Index)

                if v1568 then v1568:Disconnect() end
                if v1569 then v1569:Disconnect() end

                v1569 = v49:GiveSignal(v8.InputChanged:Connect(function(v1661)
                    if not v85(v1661) and v1661 ~= v1657 then
                        return
                    end

                    local v1662 = v1661.Position
                    for v1663, v1664 in v1531 do
                        if v1664.Entry and v49:MouseIsOverFrame(v1664.Button, v1662) then
                            v1633(v1664.Index)
                            break
                        end
                    end
                end))

                v1568 = v49:GiveSignal(v8.InputEnded:Connect(function(v1665)
                    if v1665 ~= v1657 and not (v72(v1665) and v1665.UserInputType == v1657.UserInputType) then
                        return
                    end

                    v1508:Display()
                    v49:UpdateDependencyBoxes()
                    v1508:RunChanged()

                    v1619()
                end))

                table.insert(v1508.Connections, v1568)
                table.insert(v1508.Connections, v1569)
            end))

            return v1640
        end

        function v1508:BuildDropdownList()
            v1619()

            v1570()

            v1524.Menu.CanvasPosition = Vector2.new(0, 0)

            v1508:RefreshPool()
            v1508:RecalculateListSize(#v1532)
        end

        for v1667 = 1, v1530 do
            table.insert(v1531, v1639())
        end

        table.insert(v1508.Connections, v1524.Menu:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
            v1508:RefreshPool()
        end))

        local function v1668(v1669)
            if v95(v1669) then
                return false
            end

            if v92(v1508.Values) then
                for v1670, v1671 in v1508.Values do
                    if v1671 == v1669 then
                        return true
                    end
                end

                return false
            end

            return v1508.Values[v1669] ~= nil
        end

        function v1508:SetValue(v1673)
            if v1505.Multi then
                if typeof(v1673) == "string" then
                    v1673 = if v1673 == "" then {} else { [v1673] = true }
                end

                local v1674 = {}

                for v1675, v1676 in v1673 or {} do
                    if typeof(v1676) ~= "boolean" then
                        v1674[v1676] = true
                    elseif v1676 and v1668(v1675) then
                        v1674[v1675] = true
                    end
                end

                v1508.Value = v1674
            else
                if v1668(v1673) then
                    v1508.Value = v1673
                elseif not v1673 then
                    v1508.Value = nil
                end
            end

            v1508:Display()
            for v1677, v1678 in v1531 do
                v1678:UpdateButton()
            end

            if not v1508.Disabled then
                v49:UpdateDependencyBoxes()
            end

            v1508:RunChanged()
        end

        function v1508:SetValues(v1680)
            v1508.Values = v1680

            local v1681 = false
            if v1505.Multi then
                for v1682 in v1508.Value do
                    if not v1668(v1682) then
                        v1508.Value[v1682] = nil
                        v1681 = true
                    end
                end

            elseif v1508.Value ~= nil and not v1668(v1508.Value) then
                v1508.Value = nil
                v1681 = true
            end

            v1508:BuildDropdownList()
            v1508:Display()

            if v1681 and not v1508.Disabled then
                v49:UpdateDependencyBoxes()
            end

            if v1681 then
                v1508:RunChanged()
            end
        end

        function v1508:AddValues(v1684)
            if typeof(v1684) ~= "table" and typeof(v1684) ~= "string" then
                return
            end

            local v1685 = not v92(v1508.Values)
            if v1685 then
                if typeof(v1684) == "string" then
                    v1508.Values[v1684] = v1684

                elseif v92(v1684) then
                    for v1686, v1687 in v1684 do
                        v1508.Values[v1687] = v1687
                    end

                else
                    for v1688, v1689 in v1684 do
                        v1508.Values[v1688] = v1689
                    end
                end
            else
                if typeof(v1684) == "table" then
                    for v1690, v1691 in v1684 do
                        table.insert(v1508.Values, v1691)
                    end
                else
                    table.insert(v1508.Values, v1684)
                end
            end

            v1508:BuildDropdownList()
        end

        function v1508:SetDisabledValues(v1693)
            v1508.DisabledValues = v1693
            v1508:BuildDropdownList()
        end

        function v1508:AddDisabledValues(v1695)
            if typeof(v1695) == "table" then
                for v1696, v1697 in v1695 do
                    table.insert(v1508.DisabledValues, v1697)
                end
            elseif typeof(v1695) == "string" then
                table.insert(v1508.DisabledValues, v1695)
            else
                return
            end

            v1508:BuildDropdownList()
        end

        function v1508:SetValueImages(v1699)
            if typeof(v1699) ~= "table" then
                return
            end

            v1508.ValueImages = v1699
            v1508:BuildDropdownList()
        end

        function v1508:AddValueImages(v1701)
            if typeof(v1701) ~= "table" then
                return
            end

            for v1702, v1703 in v1701 do
                v1508.ValueImages[v1702] = v1703
            end

            v1508:BuildDropdownList()
        end

        function v1508:SetDisabled(v1705: boolean)
            v1508.Disabled = v1705

            if v1508.TooltipTable then
                v1508.TooltipTable.Disabled = v1508.Disabled
            end

            v1524:Close()
            v1515.Active = not v1508.Disabled
            v1508:UpdateColors()
            v49:UpdateAddons(v1508)

            v49:UpdateDependencyBoxes()
        end

        function v1508:SetVisible(v1707: boolean)
            v1508.Visible = v1707

            v1509.Visible = v1508.Visible
            v1506:Resize()
        end

        function v1508:SetText(v1709: string)
            v1508.Text = v1709
            v1509.Size = UDim2.new(1, 0, 0, v1709 and 39 or 21)

            v1510.Text = v1709 and v1709 or ""
            v1510.Visible = not not v1709
        end

        function v1508:SetDragSelect(v1711: boolean)
            if not v1505.Multi or v49.IsMobile then
                v1711 = false
            end

            v1508.DragSelect = v1711 == true
            v1508:BuildDropdownList()
        end

        local v1712 = function()
            if v1508.Disabled then
                return
            end

            v1524:Toggle()
        end

        table.insert(v1508.Connections, v1511.MouseButton1Click:Connect(v1712))
        table.insert(v1508.Connections, v1515.MouseButton1Click:Connect(v1712))

        if v1517 then
            table.insert(v1508.Connections, v1517:GetPropertyChangedSignal("Text"):Connect(v1508.BuildDropdownList))
        end

        local v1713 = (function()
            local v1714 = {}
            local v1715 = v1505.Default
            if v1715 == nil then
                return v1714
            end

            local v1716 = not v92(v1508.Values)
            local function v1717(v1718)
                if v1716 then
                    return v1508.Values[v1718] ~= nil and v1718 or nil
                end

                for v1719, v1720 in v1508.Values do
                    if v1720 == v1718 then
                        return v1720
                    end
                end

                return nil
            end

            local v1721 = typeof(v1715)
            if v1721 == "string" then
                local v1722 = v1717(v1715)
                if v1722 ~= nil then
                    table.insert(v1714, v1722)
                end

            elseif v1721 == "table" then
                for v1723, v1724 in v1715 do
                    local v1725 = v1717(v1724)
                    if v1725 ~= nil then
                        table.insert(v1714, v1725)
                    end
                end

            elseif v1508.Values[v1715] ~= nil and not v95(v1508.Values[v1715]) then
                table.insert(v1714, v1716 and v1715 or v1508.Values[v1715])
            end

            return v1714
        end)()

        for v1726, v1727 in v1713 do
            if v1505.Multi then
                v1508.Value[v1727] = true
            else
                v1508.Value = v1727
                break
            end
        end

        if typeof(v1508.Tooltip) == "string" or typeof(v1508.DisabledTooltip) == "string" then
            v1508.TooltipTable = v49:AddTooltip(v1508.Tooltip, v1508.DisabledTooltip, v1511)
            v1508.TooltipTable.Disabled = v1508.Disabled
        end

        v1508:UpdateColors()
        v1508:Display()
        v1508:BuildDropdownList()
        v1506:Resize()

        v1508.Holder = v1509
        v1508.Label = v1510
        v1508.Container = v1511

        v1508.AddSettings = v895.__index.AddSettings
        table.insert(v1506.Elements, v1508)

        v1508.Default = v1713
        v1508.DefaultValues = v1508.Values

        v21[v1504] = v1508

        function v1508:Destroy()
            v1508.Destroyed = true

            v1619()

            if v1508.Connections then
                for v1729, v1730 in v1508.Connections do
                    v1730:Disconnect()
                end
            end

            if v1508.Addons then
                for v1731 = #v1508.Addons, 1, -1 do
                    local v1732 = table.remove(v1508.Addons, v1731)
                    if v1732 and v1732.Destroy then
                        v1732:Destroy()
                    end
                end
            end

            if v1508.TooltipTable then
                v1508.TooltipTable:Destroy()
            end

            if v1524 then
                v1524:Destroy()
            end

            if v1509 then
                v1509:Destroy()
            end

            local v1733 = table.find(v1506.Elements, v1508)
            if v1733 then
                table.remove(v1506.Elements, v1733)
            end

            v1506:Resize()
            v21[v1504] = nil
        end

        return v1508
    end

    function v1245:AddViewport(v1735, v1736)
        if v1734.Destroyed then return nil end

        v1736 = v49:Validate(v1736, v50.Viewport)

        local v1737 = v1734
        local v1738 = v1737.Container

        local v1739, v1740 = false, false
        local v1741, v1742 = nil, 0

        local v1743 = v1736.Object
        if v1736.Clone and typeof(v1736.Object) == "Instance" then
            if v1736.Object.Archivable then
                v1743 = v1743:Clone()
            else
                v1736.Object.Archivable = true
                v1743 = v1743:Clone()
                v1736.Object.Archivable = false
            end
        end

        local v1744 = {
            Connections = {},
            Destroyed = false,

            Object = v1743 :: PVInstance,
            Camera = if not v1736.Camera then Instance.new("Camera") else v1736.Camera,
            Interactive = v1736.Interactive,
            AutoFocus = v1736.AutoFocus,
            Visible = v1736.Visible,
            Type = "Viewport",
        }

        assert(
            typeof(v1744.Object) == "Instance" and (v1744.Object:IsA("BasePart") or v1744.Object:IsA("Model")),
            "Instance must be a BasePart or Model."
        )

        assert(
            typeof(v1744.Camera) == "Instance" and v1744.Camera:IsA("Camera"),
            "Camera must be a valid Camera instance."
        )

        local function v1745(v1746)
            if v1746:IsA("BasePart") then
                return v1746.Size
            end

            return select(2, v1746:GetBoundingBox())
        end

        local function v1747()
            local v1748 = v1745(v1744.Object)
            local v1749 = math.max(v1748.X, v1748.Y, v1748.Z)
            local v1750 = v1749 * 2
            local v1751 = (v1744.Object :: PVInstance):GetPivot().Position

            v1744.Camera.CFrame = CFrame.new(v1751 + Vector3.new(0, v1749 / 2, v1750), v1751)
        end

        local function v1752()
            return (v1744.Object :: PVInstance):GetPivot().Position
        end

        local function v1753(v1754: number, v1755: number)
            local v1756 = v1752()
            local v1757 = v1744.Camera

            local v1758 = CFrame.fromAxisAngle(Vector3.new(0, 1, 0), v1754)
            v1757.CFrame = CFrame.new(v1756) * v1758 * CFrame.new(-v1756) * v1757.CFrame

            local v1759 = CFrame.fromAxisAngle(v1757.CFrame.RightVector, v1755)
            local v1760 = CFrame.new(v1756) * v1759 * CFrame.new(-v1756) * v1757.CFrame

            if v1760.UpVector.Y > 0.1 then
                v1757.CFrame = v1760
            end
        end

        local function v1761(v1762: number)
            v1744.Camera.CFrame += v1744.Camera.CFrame.LookVector * v1762
        end

        local v1763 = v354("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, v1736.Height),
            Visible = v1744.Visible,
            Parent = v1738,
        })

        local v1764 = v354("Frame", {
            AnchorPoint = Vector2.new(0, 1),
            BackgroundColor3 = "MainColor",
            BorderColor3 = "OutlineColor",
            BorderSizePixel = 1,
            Position = UDim2.fromScale(0, 1),
            Size = UDim2.fromScale(1, 1),
            Parent = v1763,
        })

        v354("UIPadding", {
            PaddingBottom = UDim.new(0, 3),
            PaddingLeft = UDim.new(0, 8),
            PaddingRight = UDim.new(0, 8),
            PaddingTop = UDim.new(0, 4),
            Parent = v1764,
        })

        local v1765 = v354("ViewportFrame", {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            Parent = v1764,
            CurrentCamera = v1744.Camera,
            Active = v1744.Interactive,
        })

        table.insert(v1744.Connections, v1765.MouseEnter:Connect(function()
            if not v1744.Interactive then
                return
            end

            for v1766, v1767 in v1737.Tab.Sides do
                v1767.ScrollingEnabled = false
            end
        end))

        table.insert(v1744.Connections, v1765.MouseLeave:Connect(function()
            if not v1744.Interactive then
                return
            end

            for v1768, v1769 in v1737.Tab.Sides do
                v1769.ScrollingEnabled = true
            end
        end))

        table.insert(v1744.Connections, v1765.InputBegan:Connect(function(v1770)
            if not v1744.Interactive then
                return
            end

            if v1770.UserInputType == Enum.UserInputType.MouseButton2 or (v1770.UserInputType == Enum.UserInputType.Touch and not v1740) then
                v1739 = true
                v1741 = v1770.Position
            end
        end))

        table.insert(v1744.Connections, v8.InputEnded:Connect(function(v1771)
            if v49.Unloaded then
                return
            end

            if not v1744.Interactive then
                return
            end

            if v1771.UserInputType == Enum.UserInputType.MouseButton2 or v1771.UserInputType == Enum.UserInputType.Touch then
                v1739 = false
            end
        end))

        table.insert(v1744.Connections, v8.InputChanged:Connect(function(v1772)
            if v49.Unloaded then
                return
            end

            if not v1744.Interactive or not v1739 or v1740 then
                return
            end

            if
                v1772.UserInputType == Enum.UserInputType.MouseMovement
                or v1772.UserInputType == Enum.UserInputType.Touch
            then
                local v1773 = v1772.Position - v1741
                v1741 = v1772.Position

                v1753(-v1773.X * 0.01, -v1773.Y * 0.01)
            end
        end))

        table.insert(v1744.Connections, v1765.InputChanged:Connect(function(v1774)
            if not v1744.Interactive then
                return
            end

            if v1774.UserInputType == Enum.UserInputType.MouseWheel then
                v1761(v1774.Position.Z * 2)
            end
        end))

        table.insert(v1744.Connections, v8.TouchPinch:Connect(function(v1775, v1776, v1777, v1778)
            if v49.Unloaded then
                return
            end

            if not v1744.Interactive or not v49:MouseIsOverFrame(v1765, v1775[1]) then
                return
            end

            if v1778 == Enum.UserInputState.Begin then
                v1740 = true
                v1739 = false
                v1742 = (v1775[1] - v1775[2]).Magnitude
            elseif v1778 == Enum.UserInputState.Change then
                local v1779 = (v1775[1] - v1775[2]).Magnitude
                local v1780 = (v1779 - v1742) * 0.1
                v1742 = v1779
                v1761(v1780)
            elseif v1778 == Enum.UserInputState.End or v1778 == Enum.UserInputState.Cancel then
                v1740 = false
            end
        end))

        ;(v1744.Object :: PVInstance).Parent = v1765
        if v1744.AutoFocus then
            v1747()
        end

        function v1744:SetObject(v1782: Instance, v1783: boolean?)
            assert(v1782, "Object cannot be nil.")

            if v1783 then
                v1782 = v1782:Clone()
            end

            if v1744.Object then
                v1744.Object:Destroy()
            end

            v1744.Object = v1782
            ;(v1744.Object :: PVInstance).Parent = v1765

            v1737:Resize()
        end

        function v1744:SetHeight(v1785: number)
            assert(v1785 > 0, "Height must be greater than 0.")

            v1763.Size = UDim2.new(1, 0, 0, v1785)
            v1737:Resize()
        end

        function v1744:Focus()
            if not v1744.Object then
                return
            end

            v1747()
        end

        function v1744:SetCamera(v1788: Instance)
            assert(
                v1788 and typeof(v1788) == "Instance" and v1788:IsA("Camera"),
                "Camera must be a valid Camera instance."
            )

            v1744.Camera = v1788
            v1765.CurrentCamera = v1788
        end

        function v1744:SetCameraCFrame(v1790: CFrame)
            assert(typeof(v1790) == "CFrame", "CFrame must be a valid CFrame.")

            v1744.Camera.CFrame = v1790
        end

        function v1744:GetCameraCFrame(): CFrame
            return v1744.Camera.CFrame
        end

        function v1744:Rotate(v1793: number, v1794: number?)
            if not v1744.Object then
                return
            end

            v1753(math.rad(v1793 or 0), math.rad(v1794 or 0))
        end

        function v1744:Zoom(v1796: number)
            assert(typeof(v1796) == "number", "Amount must be a number.")

            v1761(v1796)
        end

        function v1744:LookAt(v1798: Vector3?)
            if not v1798 and not v1744.Object then
                return
            end

            v1744.Camera.CFrame = CFrame.lookAt(v1744.Camera.CFrame.Position, v1798 or v1752())
        end

        function v1744:SetDistance(v1800: number)
            assert(typeof(v1800) == "number" and v1800 > 0, "Distance must be greater than 0.")
            if not v1744.Object then
                return
            end

            local v1801 = v1752()
            local v1802 = v1744.Camera.CFrame.Position - v1801
            local v1803 = v1802.Magnitude > 0 and v1802.Unit or -v1744.Camera.CFrame.LookVector

            v1744.Camera.CFrame = CFrame.lookAt(v1801 + v1803 * v1800, v1801)
        end

        function v1744:GetDistance(): number
            if not v1744.Object then
                return 0
            end

            return (v1744.Camera.CFrame.Position - v1752()).Magnitude
        end

        function v1744:SetFieldOfView(v1806: number)
            assert(typeof(v1806) == "number", "FieldOfView must be a number.")

            v1744.Camera.FieldOfView = math.clamp(v1806, 1, 120)
        end

        function v1744:SetInteractive(v1808: boolean)
            v1744.Interactive = v1808
            v1765.Active = v1808
        end

        function v1744:SetVisible(v1810: boolean)
            v1744.Visible = v1810

            v1763.Visible = v1744.Visible
            v1737:Resize()
        end

        v1737:Resize()

        v1744.Holder = v1763
        table.insert(v1737.Elements, v1744)

        v21[v1735] = v1744

        function v1744:Destroy()
            v1744.Destroyed = true

            if v1744.Connections then
                for v1812, v1813 in v1744.Connections do
                    v1813:Disconnect()
                end
            end

            if v1763 then
                v1763:Destroy()
            end

            local v1814 = table.find(v1737.Elements, v1744)
            if v1814 then
                table.remove(v1737.Elements, v1814)
            end

            v1737:Resize()
            v21[v1735] = nil
        end

        return v1744
    end

    function v1245:AddImage(v1816, v1817)
        if v1815.Destroyed then return nil end

        v1817 = v49:Validate(v1817, v50.Image)

        local v1818 = v1815
        local v1819 = v1818.Container

        local v1820 = {
            Connections = {},
            Destroyed = false,

            Image = v1817.Image,
            Color = v1817.Color,
            RectOffset = v1817.RectOffset,
            RectSize = v1817.RectSize,
            Height = v1817.Height,
            ScaleType = v1817.ScaleType,
            Transparency = v1817.Transparency,
            BackgroundTransparency = v1817.BackgroundTransparency,

            Visible = v1817.Visible,
            Type = "Image",
        }

        local v1821 = v354("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, v1817.Height),
            Visible = v1820.Visible,
            Parent = v1819,
        })

        local v1822 = v354("Frame", {
            AnchorPoint = Vector2.new(0, 1),
            BackgroundColor3 = "MainColor",
            BackgroundTransparency = v1820.BackgroundTransparency,
            ClipsDescendants = true,
            Position = UDim2.fromScale(0, 1),
            Size = UDim2.fromScale(1, 1),
            Parent = v1821,
        })
        table.insert(
            v49.Corners,
            v354("UICorner", {
                CornerRadius = UDim.new(0, v49.CornerRadius / 2),
                Parent = v1822,
            })
        )
        v354("UIStroke", {
            Color = "OutlineColor",
            Parent = v1822,
        })

        v354("UIPadding", {
            PaddingBottom = UDim.new(0, 3),
            PaddingLeft = UDim.new(0, 8),
            PaddingRight = UDim.new(0, 8),
            PaddingTop = UDim.new(0, 4),
            Parent = v1822,
        })

        local v1823 = v49:GetCustomIcon(v1820.Image)
        assert(v1823, "Image must be a valid Roblox asset or a valid URL or a valid lucide icon.")

        local v1824 = v354("ImageLabel", {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            ImageTransparency = v1820.Transparency,
            ImageColor3 = v1820.Color,
            ScaleType = v1820.ScaleType,
            Parent = v1822,
        })
        v347(v368(v1823), v1824)

        function v1820:SetHeight(v1826: number)
            assert(v1826 > 0, "Height must be greater than 0.")

            v1820.Height = v1826
            v1821.Size = UDim2.new(1, 0, 0, v1826)
            v1818:Resize()
        end

        function v1820:SetImage(v1828: string)
            assert(typeof(v1828) == "string", "Image must be a string.")

            local v1829 = v49:GetCustomIcon(v1828)
            assert(v1829, "Image must be a valid Roblox asset or a valid URL or a valid lucide icon.")

            v1820.RectOffset = v1829.ImageRectOffset
            v1820.RectSize = v1829.ImageRectSize

            v347(v368(v1829), v1824)
            v1820.Image = v1829.Url
        end

        function v1820:SetColor(v1831: Color3)
            assert(typeof(v1831) == "Color3", "Color must be a Color3 value.")

            v1824.ImageColor3 = v1831
            v1820.Color = v1831
        end

        function v1820:SetRectOffset(v1833: Vector2)
            assert(typeof(v1833) == "Vector2", "RectOffset must be a Vector2 value.")

            v1824.ImageRectOffset = v1833
            v1820.RectOffset = v1833
        end

        function v1820:SetRectSize(v1835: Vector2)
            assert(typeof(v1835) == "Vector2", "RectSize must be a Vector2 value.")

            v1824.ImageRectSize = v1835
            v1820.RectSize = v1835
        end

        function v1820:SetScaleType(v1837: Enum.ScaleType)
            assert(
                typeof(v1837) == "EnumItem" and v1837:IsA("ScaleType"),
                "ScaleType must be a valid Enum.ScaleType."
            )

            v1824.ScaleType = v1837
            v1820.ScaleType = v1837
        end

        function v1820:SetTransparency(v1839: number)
            assert(typeof(v1839) == "number", "Transparency must be a number between 0 and 1.")
            assert(v1839 >= 0 and v1839 <= 1, "Transparency must be between 0 and 1.")

            v1824.ImageTransparency = v1839
            v1820.Transparency = v1839
        end

        function v1820:SetVisible(v1841: boolean)
            v1820.Visible = v1841

            v1821.Visible = v1820.Visible
            v1818:Resize()
        end

        v1818:Resize()

        v1820.Holder = v1821
        table.insert(v1818.Elements, v1820)

        v21[v1816] = v1820

        function v1820:Destroy()
            v1820.Destroyed = true

            if v1821 then
                v1821:Destroy()
            end

            local v1843 = table.find(v1818.Elements, v1820)
            if v1843 then
                table.remove(v1818.Elements, v1843)
            end

            v1818:Resize()
            v21[v1816] = nil
        end

        return v1820
    end

    function v1245:AddVideo(v1845, v1846)
        if v1844.Destroyed then return nil end

        v1846 = v49:Validate(v1846, v50.Video)

        local v1847 = v1844
        local v1848 = v1847.Container

        local v1849 = {
            Connections = {},
            Destroyed = false,

            Video = v1846.Video,
            Looped = v1846.Looped,
            Playing = v1846.Playing,
            Volume = v1846.Volume,
            Height = v1846.Height,
            Visible = v1846.Visible,

            Type = "Video",
        }

        local v1850 = v354("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, v1846.Height),
            Visible = v1849.Visible,
            Parent = v1848,
        })

        local v1851 = v354("Frame", {
            AnchorPoint = Vector2.new(0, 1),
            BackgroundColor3 = "MainColor",
            BorderColor3 = "OutlineColor",
            BorderSizePixel = 1,
            Position = UDim2.fromScale(0, 1),
            Size = UDim2.fromScale(1, 1),
            Parent = v1850,
        })

        v354("UIPadding", {
            PaddingBottom = UDim.new(0, 3),
            PaddingLeft = UDim.new(0, 8),
            PaddingRight = UDim.new(0, 8),
            PaddingTop = UDim.new(0, 4),
            Parent = v1851,
        })

        local v1852 = v354("VideoFrame", {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            Video = v1849.Video,
            Looped = v1849.Looped,
            Volume = v1849.Volume,
            Parent = v1851,
        })

        v1852.Playing = v1849.Playing

        function v1849:SetHeight(v1854: number)
            assert(v1854 > 0, "Height must be greater than 0.")

            v1849.Height = v1854
            v1850.Size = UDim2.new(1, 0, 0, v1854)
            v1847:Resize()
        end

        function v1849:SetVideo(v1856: string)
            assert(typeof(v1856) == "string", "Video must be a string.")

            v1852.Video = v1856
            v1849.Video = v1856
        end

        function v1849:SetLooped(v1858: boolean)
            assert(typeof(v1858) == "boolean", "Looped must be a boolean.")

            v1852.Looped = v1858
            v1849.Looped = v1858
        end

        function v1849:SetVolume(v1860: number)
            assert(typeof(v1860) == "number", "Volume must be a number between 0 and 10.")

            v1852.Volume = v1860
            v1849.Volume = v1860
        end

        function v1849:SetPlaying(v1862: boolean)
            assert(typeof(v1862) == "boolean", "Playing must be a boolean.")

            v1852.Playing = v1862
            v1849.Playing = v1862
        end

        function v1849:Play()
            v1852.Playing = true
            v1849.Playing = true
        end

        function v1849:Pause()
            v1852.Playing = false
            v1849.Playing = false
        end

        function v1849:SetVisible(v1866: boolean)
            v1849.Visible = v1866

            v1850.Visible = v1849.Visible
            v1847:Resize()
        end

        v1847:Resize()

        v1849.Holder = v1850
        v1849.VideoFrame = v1852
        table.insert(v1847.Elements, v1849)

        v21[v1845] = v1849

        function v1849:Destroy()
            v1849.Destroyed = true

            if v1849.Connections then
                for v1868, v1869 in v1849.Connections do
                    v1869:Disconnect()
                end
            end

            if v1850 then
                v1850:Destroy()
            end

            local v1870 = table.find(v1847.Elements, v1849)
            if v1870 then
                table.remove(v1847.Elements, v1870)
            end

            v1847:Resize()
            v21[v1845] = nil
        end

        return v1849
    end

    function v1245:AddUIPassthrough(v1872, v1873)
        if v1871.Destroyed then return nil end

        v1873 = v49:Validate(v1873, v50.UIPassthrough)

        local v1874 = v1871
        local v1875 = v1874.Container

        assert(v1873.Instance, "Instance must be provided.")
        assert(
            typeof(v1873.Instance) == "Instance" and v1873.Instance:IsA("GuiBase2d"),
            "Instance must inherit from GuiBase2d."
        )
        assert(typeof(v1873.Height) == "number" and v1873.Height > 0, "Height must be a number greater than 0.")

        local v1876 = {
            Connections = {},
            Destroyed = false,

            Instance = v1873.Instance,
            Height = v1873.Height,
            Visible = v1873.Visible,

            Type = "UIPassthrough",
        }

        local v1877 = v354("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, v1873.Height),
            Visible = v1876.Visible,
            Parent = v1875,
        })

        v1876.Instance.Parent = v1877

        v1874:Resize()

        function v1876:SetHeight(v1879: number)
            assert(typeof(v1879) == "number" and v1879 > 0, "Height must be a number greater than 0.")

            v1876.Height = v1879
            v1877.Size = UDim2.new(1, 0, 0, v1879)
            v1874:Resize()
        end

        function v1876:SetInstance(v1881: Instance)
            assert(v1881, "Instance must be provided.")
            assert(
                typeof(v1881) == "Instance" and v1881:IsA("GuiBase2d"),
                "Instance must inherit from GuiBase2d."
            )

            if v1876.Instance then
                v1876.Instance.Parent = nil
            end

            v1876.Instance = v1881
            v1876.Instance.Parent = v1877
        end

        function v1876:SetVisible(v1883: boolean)
            v1876.Visible = v1883

            v1877.Visible = v1876.Visible
            v1874:Resize()
        end

        v1876.Holder = v1877
        table.insert(v1874.Elements, v1876)

        v21[v1872] = v1876

        function v1876:Destroy()
            v1876.Destroyed = true

            if v1876.Connections then
                for v1885, v1886 in v1876.Connections do
                    v1886:Disconnect()
                end
            end

            if v1877 then
                v1877:Destroy()
            end

            local v1887 = table.find(v1874.Elements, v1876)
            if v1887 then
                table.remove(v1874.Elements, v1887)
            end

            v1874:Resize()
            v21[v1872] = nil
        end

        return v1876
    end

    function v1245:AddDependencyBox()
        if v1888.Destroyed then return nil end

        local v1889 = v1888
        local v1890 = v1889.Container

        local v1891
        local v1892

        do
            v1891 = v354("Frame", {
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(1, 1),
                Visible = false,
                Parent = v1890,
            })

            v1892 = v354("UIListLayout", {
                Padding = UDim.new(0, 8),
                Parent = v1891,
            })
        end

        local v1893 = {
            Connections = {},
            Destroyed = false,

            Visible = false,
            Dependencies = {},

            Holder = v1891,
            Container = v1891,

            Elements = {},
            DependencyBoxes = {}
        }

        function v1893:Resize()
            v1891.Size = UDim2.new(1, 0, 0, v1892.AbsoluteContentSize.Y / v49.DPIScale)
            v1889:Resize()
        end

        function v1893:Update(v1896)
            for v1897, v1898 in v1893.Dependencies do
                local v1899 = v1898[1]
                local v1900 = v1898[2]

                if v1899.Disabled then
                    v1891.Visible = false
                    v1893.Visible = false
                    return
                end

                if v1899.Type == "Toggle" and v1899.Value ~= v1900 then
                    v1891.Visible = false
                    v1893.Visible = false
                    return
                elseif v1899.Type == "Dropdown" then
                    if typeof(v1899.Value) == "table" then
                        if not v1899.Value[v1900] then
                            v1891.Visible = false
                            v1893.Visible = false
                            return
                        end
                    else
                        if v1899.Value ~= v1900 then
                            v1891.Visible = false
                            v1893.Visible = false
                            return
                        end
                    end
                end
            end

            v1893.Visible = true
            v1891.Visible = true
            if not v49.Searching then
                task.defer(function()
                    v1893:Resize()
                end)
            elseif not v1896 then
                v49:UpdateSearch(v49.SearchText)
            end
        end

        table.insert(v1893.Connections, v1892:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
            if not v1893.Visible then
                return
            end

            v1893:Resize()
        end))

        function v1893:SetupDependencies(v1902)
            for v1903, v1904 in v1902 do
                assert(typeof(v1904) == "table", "Dependency should be a table.")
                assert(v1904[1] ~= nil, "Dependency is missing element.")
                assert(v1904[2] ~= nil, "Dependency is missing expected value.")
            end

            v1893.Dependencies = v1902
            v1893:Update()
        end

        table.insert(v1893.Connections, v1891:GetPropertyChangedSignal("Visible"):Connect(function()
            v1893:Resize()
        end))

        setmetatable(v1893, v896)

        table.insert(v1889.DependencyBoxes, v1893)
        table.insert(v49.DependencyBoxes, v1893)

        function v1893:Destroy()
            v1893.Destroyed = true

            if v1893.Connections then
                for v1906, v1907 in v1893.Connections do
                    v1907:Disconnect()
                end
            end

            for v1908, v1909 in v1893.Elements do
                if v1909.Destroy then
                    v1909:Destroy()
                end
            end

            for v1910, v1911 in v1893.DependencyBoxes do
                if v1911.Destroy then
                    v1911:Destroy()
                end
            end

            if v1891 then
                v1891:Destroy()
            end

            local v1912 = table.find(v1889.DependencyBoxes, v1893)
            if v1912 then
                table.remove(v1889.DependencyBoxes, v1912)
            end

            local v1913 = table.find(v49.DependencyBoxes, v1893)
            if v1913 then
                table.remove(v49.DependencyBoxes, v1913)
            end
        end

        return v1893
    end

    function v1245:AddDependencyGroupbox()
        if v1914.Destroyed then return nil end

        local v1915 = v1914
        local v1916 = v1915.Tab
        local v1917 = v1915.BoxHolder

        local v1918
        local v1919

        do
            v1918 = v354("Frame", {
                BackgroundColor3 = "BackgroundColor",
                Size = UDim2.fromScale(1, 0),
                Visible = false,
                Parent = v1917,
            })
            table.insert(
                v49.Corners,
                v354("UICorner", {
                    CornerRadius = UDim.new(0, v49.CornerRadius),
                    Parent = v1918,
                })
            )
            v49:AddOutline(v1918)

            v1919 = v354("UIListLayout", {
                Padding = UDim.new(0, 8),
                Parent = v1918,
            })
            v354("UIPadding", {
                PaddingBottom = UDim.new(0, 7),
                PaddingLeft = UDim.new(0, 7),
                PaddingRight = UDim.new(0, 7),
                PaddingTop = UDim.new(0, 7),
                Parent = v1918,
            })
        end

        local v1920 = {
            Connections = {},
            Destroyed = false,

            Visible = false,
            Dependencies = {},

            BoxHolder = v1917,
            Holder = v1918,
            Container = v1918,

            Tab = v1916,
            Elements = {},
            DependencyBoxes = {},
        }

        function v1920:Resize()
            v1918.Size = UDim2.new(1, 0, 0, (v1919.AbsoluteContentSize.Y / v49.DPIScale) + 18)
            if v1915.RefreshBoxHolderLayout then
                v1915.RefreshBoxHolderLayout()
            end
        end

        function v1920:Update(v1923)
            for v1924, v1925 in v1920.Dependencies do
                local v1926 = v1925[1]
                local v1927 = v1925[2]

                if v1926.Disabled then
                    v1918.Visible = false
                    v1920.Visible = false
                    return
                end

                if v1926.Type == "Toggle" and v1926.Value ~= v1927 then
                    v1918.Visible = false
                    v1920.Visible = false
                    return
                elseif v1926.Type == "Dropdown" then
                    if typeof(v1926.Value) == "table" then
                        if not v1926.Value[v1927] then
                            v1918.Visible = false
                            v1920.Visible = false
                            return
                        end
                    else
                        if v1926.Value ~= v1927 then
                            v1918.Visible = false
                            v1920.Visible = false
                            return
                        end
                    end
                end
            end

            v1920.Visible = true
            if not v49.Searching then
                v1918.Visible = true
                v1920:Resize()
            elseif not v1923 then
                v49:UpdateSearch(v49.SearchText)
            end
        end

        function v1920:SetupDependencies(v1929)
            for v1930, v1931 in v1929 do
                assert(typeof(v1931) == "table", "Dependency should be a table.")
                assert(v1931[1] ~= nil, "Dependency is missing element.")
                assert(v1931[2] ~= nil, "Dependency is missing expected value.")
            end

            v1920.Dependencies = v1929
            v1920:Update()
        end

        setmetatable(v1920, v896)

        table.insert(v1916.DependencyGroupboxes, v1920)
        table.insert(v49.DependencyBoxes, v1920 :: any)

        function v1920:Destroy()
            v1920.Destroyed = true

            if v1920.Connections then
                for v1933, v1934 in v1920.Connections do
                    v1934:Disconnect()
                end
            end

            for v1935, v1936 in v1920.Elements do
                if v1936.Destroy then
                    v1936:Destroy()
                end
            end

            for v1937, v1938 in v1920.DependencyBoxes do
                if v1938.Destroy then
                    v1938:Destroy()
                end
            end

            if v1918 then
                v1918:Destroy()
            end

            local v1939 = table.find(v1916.DependencyGroupboxes, v1920)
            if v1939 then
                table.remove(v1916.DependencyGroupboxes, v1939)
            end

            local v1940 = table.find(v49.DependencyBoxes, v1920)
            if v1940 then
                table.remove(v49.DependencyBoxes, v1940)
            end
        end

        return v1920
    end

    v896.__index = v1245
    v896.__namecall = function(v1941, v1942, ...)
        return v1245[v1942](...)
    end
end

function v49:SetFont(v1944)
    if typeof(v1944) == "EnumItem" then
        v1944 = Font.fromEnum(v1944 :: any)
    end

    v49.Scheme.Font = v1944
    v49:UpdateColorsUsingRegistry()

    for v1945, v1946 in v18 do
        if v1946.DoesWrap then
            v1946:Display()
            v1946.Parent:Resize()
        end
    end

    if v49.Window and v49.Window.RefreshTitleSize then
        v49.Window:RefreshTitleSize()
    end
end

function v49:SetBackgroundImage(v1948: string | number)
    assert(typeof(v1948) == "string" or typeof(v1948) == "number", "Expected string/number got " .. typeof(v1948))

    v49.Scheme.BackgroundImage = v1948
    if v49.Window then
        v49.Window:SetBackgroundImage(v1948)
    end

    v49:UpdateColorsUsingRegistry()
end

local function v1949(): (boolean, boolean)
    local v1950 = tostring(v49.NotifySide):lower()
    return v1950:find("left") ~= nil, v1950:find("bottom") ~= nil
end

function v49:UpdateNotificationPositions(v1952: boolean?)
    local v1953, v1954 = v1949()
    local v1955, v1956, v1957 = v1953 and 0 or 1, v1954 and 1 or 0, v1954 and -1 or 1
    local v1958 = 0

    for v1959, v1960 in v424 do
        local v1961 = v49.Notifications[v1960]
        if not (v1961 and v1960.Parent) then continue end

        local v1962 = UDim2.new(v1955, 0, v1956, v1958 * v1957)
        if v1952 or not v1961.PositionInitialized then
            v1960.Position = v1962
            v1961.PositionInitialized = true

        elseif v1960.Position ~= v1962 then
            v11:Create(v1960, v49.NotifyTweenInfo, {
                Position = v1962,
            }):Play()
        end

        v1958 = v1958 + v1960.AbsoluteSize.Y / v49.DPIScale + 8
    end
end

function v49:SetNotifySide(v1964: "Left" | "Right" | "TopLeft" | "TopRight" | "BottomLeft" | "BottomRight" | string)
    v49.NotifySide = v1964

    local v1965, v1966 = v1949()
    local v1967 = Vector2.new(v1965 and 0 or 1, v1966 and 1 or 0)
    v423.AnchorPoint = v1967
    v423.Position = UDim2.new(v1967.X, v1965 and 6 or -6, v1967.Y, v1966 and -6 or 6)

    for v1968 in v49.Notifications do
        if not (v1968 and v1968.Parent) then continue end
        v1968.AnchorPoint = v1967
    end

    if v49.UpdateNotificationPositions then
        v49:UpdateNotificationPositions(true)
    end
end

function v49:Notify(...)
    local v1970 = {}
    local v1971 = select(1, ...)

    if typeof(v1971) == "table" then
        v1970.Title = tostring(v1971.Title)
        v1970.TitleColor = v1971.TitleColor

        v1970.Description = tostring(v1971.Description)
        v1970.DescriptionColor = v1971.DescriptionColor

        v1970.Time = v1971.Time or 5
        v1970.SoundId = v1971.SoundId
        v1970.Steps = v1971.Steps
        v1970.Persist = v1971.Persist

        v1970.Callback = typeof(v1971.Callback) == "function" and v1971.Callback or nil
        v1970.Closable = v1971.Closable == true

        v1970.Icon = v1971.Icon
        v1970.BigIcon = v1971.BigIcon
        v1970.IconColor = v1971.IconColor

        v1970.Volume = tonumber(v1971.Volume) or 3
    else
        v1970.Description = tostring(v1971)
        v1970.Time = select(2, ...) or 5
        v1970.SoundId = select(3, ...)
        v1970.Volume = select(4, ...) or 3
    end
    v1970.Destroyed = false

    local v1972 = false
    local v1973 = nil
    if typeof(v1970.Time) == "Instance" then
        v1973 = v1970.Time.Destroying:Connect(function()
            v1972 = true

            v1973:Disconnect()
            v1973 = nil
        end)
    end

    local v1974, v1975 = v1949()
    local v1976 = v354("Frame", {
        AnchorPoint = Vector2.new(v1974 and 0 or 1, v1975 and 1 or 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1,
        Size = UDim2.fromOffset(0, 0),
        Visible = false,
        Parent = v423,
    })

    local v1977 = v354("Frame", {
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundColor3 = "MainColor",
        Position = v1974 and UDim2.new(-1, -8, 0, 0) or UDim2.new(1, 8, 0, 0),
        Size = UDim2.new(1, 0, 0, 0),
        ZIndex = 5,
        Parent = v1976,
    })
    table.insert(
        v49.Corners,
        v354("UICorner", {
            CornerRadius = UDim.new(0, v49.CornerRadius),
            Parent = v1977,
        })
    )
    v49:AddOutline(v1977)

    local v1978 = v354("Frame", {
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 0),
        Parent = v1977,
    })
    v354("UIListLayout", {
        Padding = UDim.new(0, 4),
        Parent = v1978,
    })
    v354("UIPadding", {
        PaddingBottom = UDim.new(0, 8),
        PaddingLeft = UDim.new(0, 8),
        PaddingRight = UDim.new(0, 8),
        PaddingTop = UDim.new(0, 8),
        Parent = v1978,
    })

    local v1979
    if v1970.Closable then
        v1979 = v49:CreateIcon(v431, {
            AnchorPoint = Vector2.new(1, 0),
            ImageColor3 = "FontColor",
            ImageTransparency = 0.5,
            Position = UDim2.new(1, -8, 0, 8),
            Size = UDim2.fromOffset(14, 14),
            ZIndex = 6,
            Parent = v1977,
        }, true)

        v1979.MouseEnter:Connect(function()
            v373(v1979, { ImageTransparency = 0 })
        end)
        v1979.MouseLeave:Connect(function()
            v373(v1979, { ImageTransparency = 0.5 })
        end)
        v1979.MouseButton1Click:Connect(function()
            v1970:Destroy("user")
        end)
    end

    local v1980 = v354("Frame", {
        BackgroundTransparency = 1,
        AutomaticSize = Enum.AutomaticSize.XY,
        Size = UDim2.fromOffset(0, 0),
        Parent = v1978,
    })

    if v1970.BigIcon then
        v354("UIListLayout", {
            Padding = UDim.new(0, 8),
            FillDirection = Enum.FillDirection.Horizontal,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            Parent = v1980,
        })
    end

    local v1981
    if v1970.BigIcon then
        local v1982 = v49:GetCustomIcon(v1970.BigIcon)
        if v1982 then
            v1981 = v49:CreateIcon(v1982, {
                Size = UDim2.fromOffset(24, 24),
                ImageColor3 = v1970.IconColor or "AccentColor",
                Parent = v1980,
            })
        end
    end

    local v1983 = v354("Frame", {
        BackgroundTransparency = 1,
        AutomaticSize = Enum.AutomaticSize.XY,
        Size = UDim2.fromOffset(0, 0),
        Parent = v1980,
    })
    v354("UIListLayout", {
        Padding = UDim.new(0, 4),
        Parent = v1983,
    })

    local v1984
    if v1970.Title then
        v1984 = v354("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.fromOffset(0, 0),
            Parent = v1983,
        })
    end

    local v1985
    if v1970.Icon and v1984 then
        local v1986 = v49:GetCustomIcon(v1970.Icon)
        if v1986 then
            v1985 = v49:CreateIcon(v1986, {
                AnchorPoint = Vector2.new(0, 0.5),
                Position = UDim2.new(0, 0, 0.5, 1),
                Size = UDim2.fromOffset(15, 15),
                ImageColor3 = v1970.IconColor or "FontColor",
                Parent = v1984,
            })
        end
    end

    local v1987
    local v1988
    local v1989 = 0
    local v1990 = 0

    local v1991

    if v1970.Title then
        v1987 = v354("TextLabel", {
            AutomaticSize = Enum.AutomaticSize.None,
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.new(0, (v1985 and 21 or 0), 0.5, 0),
            Size = UDim2.fromScale(0, 0),
            Text = v1970.Title,
            TextColor3 = v1970.TitleColor or "FontColor",
            TextSize = 15,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Center,
            TextWrapped = true,
            Parent = v1984,
        })
    end

    if v1970.Description then
        v1988 = v354("TextLabel", {
            AutomaticSize = Enum.AutomaticSize.None,
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(0, 0),
            Text = v1970.Description,
            TextColor3 = v1970.DescriptionColor or "FontColor",
            TextSize = 14,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextWrapped = true,
            Parent = v1983,
        })
    end

    function v1970:Resize()
        local v1993 = v1981 and 32 or 0
        local v1994 = v1985 and 21 or 0
        local v1995 = v1970.Closable and 20 or 0
        local v1996 = math.max(
            40,
            (v423.AbsoluteSize.X / v49.DPIScale) - 24 - v1993 - v1995
        )

        if v1987 then
            local v1997, v1998 = v49:GetTextBounds(v1987.Text, v1987.FontFace, v1987.TextSize, v1996 - v1994)
            v1987.Size = UDim2.fromOffset(v1997, v1998)
            v1989 = v1997 + v1994
            v1984.Size = UDim2.fromOffset(v1989, math.max(v1998, v1985 and 16 or 0))
        end

        if v1988 then
            local v1999, v2000 = v49:GetTextBounds(v1988.Text, v1988.FontFace, v1988.TextSize, v1996)
            v1988.Size = UDim2.fromOffset(v1999, v2000)
            v1990 = v1999
        end

        v1976.Size = UDim2.fromOffset(math.max(v1989, v1990) + 24 + v1993 + v1995, 0)

        if v49.Notifications[v1976] then
            task.defer(function()
                if v1970.Destroyed or not v1976.Parent then
                    return
                end

                if v1976.AbsoluteSize.Y <= 0 then
                    task.defer(function()
                        if v1970.Destroyed or not v1976.Parent then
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

    function v1970:ChangeTitle(v2002)
        if v1987 then
            v1970.Title = tostring(v2002)
            v1987.Text = v1970.Title
            v1970:Resize()
        end
    end

    function v1970:ChangeDescription(v2004)
        if v1988 then
            v1970.Description = tostring(v2004)
            v1988.Text = v1970.Description
            v1970:Resize()
        end
    end

    function v1970:ChangeStep(v2006)
        if v1991 and v1970.Steps then
            v2006 = math.clamp(v2006 or 0, 0, v1970.Steps)
            v1991.Size = UDim2.fromScale(v2006 / v1970.Steps, 1)
        end
    end

    function v1970:Destroy(v2008)
        if v1970.Destroyed then
            return
        end

        v2008 = v2008 or "script"
        v1970.Destroyed = true

        if v1970.Callback then
            pcall(v1970.Callback, v2008)
        end

        if typeof(v1970.Time) == "Instance" then
            pcall(v1970.Time.Destroy, v1970.Time)
        end

        if v1973 then
            v1973:Disconnect()
        end

        if v1976 then
            local v2009 = table.find(v424, v1976)
            if v2009 then
                table.remove(v424, v2009)
            end
        end

        v49:UpdateNotificationPositions()

        v11
            :Create(v1977, v49.NotifyTweenInfo, {
                Position = v1949() and UDim2.new(-1, -8, 0, -2) or UDim2.new(1, 8, 0, -2),
            })
            :Play()

        task.delay(v49.NotifyTweenInfo.Time, function()
            v49.Notifications[v1976] = nil
            v1976:Destroy()
        end)
    end

    local v2010 = v354("Frame", {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 7),
        Visible = (v1970.Persist ~= true and typeof(v1970.Time) ~= "Instance") or typeof(v1970.Steps) == "number",
        Parent = v1978,
    })
    local v2011 = v354("Frame", {
        BackgroundColor3 = "BackgroundColor",
        BorderColor3 = "OutlineColor",
        BorderSizePixel = 1,
        Position = UDim2.fromOffset(0, 3),
        Size = UDim2.new(1, 0, 0, 2),
        Parent = v2010,
    })
    v1991 = v354("Frame", {
        BackgroundColor3 = "AccentColor",
        Size = UDim2.fromScale(1, 1),
        Parent = v2011,
    })

    if typeof(v1970.Time) == "Instance" then
        v1991.Size = UDim2.fromScale(0, 1)
    end
    if v1970.SoundId then
        local v2012 = v1970.SoundId
        if typeof(v2012) == "number" then
            v2012 = string.format("rbxassetid://%d", v2012)
        end

        v354("Sound", {
            SoundId = v2012,
            Volume = tonumber(v1970.Volume) or 3,
            PlayOnRemove = true,
            Parent = v7,
        }):Destroy()
    end

    v1970.Holder = v1977

    table.insert(v424, v1976)
    v49.Notifications[v1976] = v1970

    v1970:Resize()

    v1976.Visible = true
    v11:Create(v1977, v49.NotifyTweenInfo, {
        Position = UDim2.fromOffset(0, 0),
    }):Play()

    task.defer(function()
        if not v1970.Destroyed then
            v49:UpdateNotificationPositions(true)
        end
    end)

    task.delay(v49.NotifyTweenInfo.Time, function()
        if v1970.Persist then
            return
        elseif typeof(v1970.Time) == "Instance" then
            repeat
                task.wait()
            until v1972 or v1970.Destroyed
        else
            v11
                :Create(v1991, TweenInfo.new(v1970.Time, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut), {
                    Size = UDim2.fromScale(0, 1),
                })
                :Play()
            task.wait(v1970.Time)
        end

        v1970:Destroy("timer")
    end)

    return v1970
end

function v49:CreateWindow(v2014)
    v2014 = v49:Validate(v2014, v50.Window)
    local v2015: Vector2 = workspace.CurrentCamera.ViewportSize
    if v6:IsStudio() and v2015.X <= 5 and v2015.Y <= 5 then
        repeat
            v2015 = workspace.CurrentCamera.ViewportSize
            task.wait()
        until v2015.X > 5 and v2015.Y > 5
    end

    local v2016 = v2015.X - 64
    local v2017 = v2015.Y - 64

    v49.OriginalMinSize =
        Vector2.new(math.min(v49.OriginalMinSize.X, v2016), math.min(v49.OriginalMinSize.Y, v2017))
    v49.MinSize = Vector2.new(math.min(v2014.MinContainerWidth, v2016), v49.OriginalMinSize.Y)

    v2014.Size = UDim2.fromOffset(
        math.clamp(v2014.Size.X.Offset, v49.MinSize.X, v2016),
        math.clamp(v2014.Size.Y.Offset, v49.MinSize.Y, v2017)
    )
    if typeof(v2014.Font) == "EnumItem" then
        v2014.Font = Font.fromEnum(v2014.Font :: any)
    end
    v2014.CornerRadius = math.min(v2014.CornerRadius, 20)

    local v2018 = v2014.TabButtonsStyle

    --// Old Naming \\--
    if v2014.Compact ~= nil then
        v2014.SidebarCompacted = v2014.Compact
    end
    if v2014.SidebarMinWidth ~= nil then
        v2014.MinSidebarWidth = v2014.SidebarMinWidth
    end
    v2014.MinSidebarWidth = math.max(64 + v2018.Padding * 2, v2014.MinSidebarWidth)
    v2014.SidebarCompactWidth = math.max(40 + v2018.Padding * 2, v2014.SidebarCompactWidth)
    v2014.SidebarCollapseThreshold = math.clamp(v2014.SidebarCollapseThreshold, 0.1, 0.9)
    v2014.CompactWidthActivation = math.max(40 + v2018.Padding * 2, v2014.CompactWidthActivation)
    v2014.SnapDistance = math.max(0, v2014.SnapDistance)
    v2014.SnapMargin = math.max(0, v2014.SnapMargin)

    v49.CornerRadius = v2014.CornerRadius
    v49:SetNotifySide(v2014.NotifySide)
    v49.ShowCustomCursor = v2014.ShowCustomCursor
    v49.Scheme.Font = v2014.Font
    v49.ToggleKeybind = v2014.ToggleKeybind
    v49.GlobalSearch = v2014.GlobalSearch

    v49.Animations = v2014.Animations
    v49.TabTransitionInfo = TweenInfo.new(
        math.max(0, v2014.TabTransitionTime or 0.22),
        Enum.EasingStyle.Quad,
        Enum.EasingDirection.Out
    )
    v49.TabSwipeOffset = math.max(1, v2014.TabSwipeOffset or 26)
    v49.TabSwipeFrom = v2014.TabSwipeFrom or "right"

    local v2019 = v2014.SearchbarSize == UDim2.fromScale(1, 1)
    local v2020
    local v2021
    local v2022
    local v2023
    local v2024
    local v2025
    local v2026
    local v2027
    local v2028
    local v2029
    local v2030
    local v2031
    local v2032
    local v2033
    local v2034 = false
    local v2035
    local v2036
    local v2037
    local v2038
    local v2039 = {
        Enabled = v2014.Snapping,
        Distance = v2014.SnapDistance,
        Margin = v2014.SnapMargin,
        AvoidCoreGui = v2014.SnapAvoidCoreGui,
    }

    local v2040 = math.ceil(v2014.Size.X.Offset * 0.3)
    local v2041 = v2014.SidebarCompacted
    local v2042 = v2040
    local v2043

    do
        local v2044, v2045, v2046, v2047, v2048 = v49:AddDraggableMenu("Keybinds")
        v2044.AnchorPoint = Vector2.new(0, 0.5)
        v2044.Position = UDim2.new(0, 6, 0.5, 0)
        v2044.Visible = false
        v2048.PaddingRight = UDim.new(0, 34)

        local v2049 = v354("Frame", {
            AnchorPoint = Vector2.new(1, 0.5),
            AutomaticSize = Enum.AutomaticSize.X,
            BackgroundTransparency = 1,
            Position = UDim2.new(1, -8, 0, 17),
            Size = UDim2.fromOffset(0, 22),
            ZIndex = 2,
            Parent = v2044,
        })
        v354("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Right,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            Padding = UDim.new(0, 4),
            Parent = v2049,
        })

        local v2050 = v49:CreateIcon(v432, {
            ImageColor3 = "FontColor",
            LayoutOrder = 1,
            Size = UDim2.fromOffset(18, 18),
            Visible = false,
            ZIndex = 2,
            Parent = v2049,
        }, true)

        local v2051 = v49:CreateIcon(v426, {
            ImageColor3 = "FontColor",
            LayoutOrder = 2,
            Rotation = 180,
            Size = UDim2.fromOffset(18, 18),
            ZIndex = 2,
            Parent = v2049,
        }, true)

        local v2052, v2053, v2054, v2055, v2056 = v49:AddDraggableMenu("Visible Keybinds")
        v2052.Visible = false
        v2056.PaddingRight = UDim.new(0, 34)

        local v2057 = v49:CreateIcon(v431, {
            AnchorPoint = Vector2.new(1, 0.5),
            ImageColor3 = "FontColor",
            Position = UDim2.new(1, -8, 0, 17),
            Size = UDim2.fromOffset(18, 18),
            ZIndex = 2,
            Parent = v2052,
        }, true)

        local v2058 = {
            VisibilityControl = false,
            Collapsed = false,
            SettingsOpen = false,
            Frame = v2044,
            Container = v2045,
            SettingsFrame = v2052,
            SettingsContainer = v2053,
        }

        function v2058:RefreshSettings()
            for v2060, v2061 in v2053:GetChildren() do
                if v2061:IsA("GuiObject") and not v2061:IsA("UIListLayout") and not v2061:IsA("UIPadding") then
                    v2061:Destroy()
                end
            end

            for v2062, v2063 in v21 do
                if v2063.Type ~= "KeyPicker" or v2063.NoUI == true then
                    continue
                end

                local v2064 = v354("TextButton", {
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 0, 16),
                    Text = "",
                    Parent = v2053,
                })

                local v2065 = v2063.MenuVisible ~= false
                v354("TextLabel", {
                    AutomaticSize = Enum.AutomaticSize.X,
                    BackgroundTransparency = 1,
                    Position = UDim2.fromOffset(22, 0),
                    Size = UDim2.fromScale(0, 1),
                    Text = ("[%s] %s (%s)"):format(
                        v2063.DisplayValue or v2063.Value or "None",
                        v2063.Text or tostring(v2062),
                        v2063.Mode or "Toggle"
                    ),
                    TextSize = 14,
                    TextTransparency = v2065 and 0 or 0.5,
                    Parent = v2064,
                })

                local v2066 = v354("Frame", {
                    AnchorPoint = Vector2.new(0, 0.5),
                    BackgroundColor3 = "MainColor",
                    Position = UDim2.fromScale(0, 0.5),
                    Size = UDim2.fromOffset(14, 14),
                    Parent = v2064,
                })
                table.insert(
                    v49.Corners,
                    v354("UICorner", {
                        CornerRadius = UDim.new(0, v49.CornerRadius / 2),
                        Parent = v2066,
                    })
                )
                v354("UIStroke", {
                    Color = "OutlineColor",
                    Parent = v2066,
                })

                v49:CreateIcon(v425, {
                    ImageColor3 = "FontColor",
                    ImageTransparency = v2065 and 0 or 1,
                    Position = UDim2.fromOffset(2, 2),
                    Size = UDim2.new(1, -4, 1, -4),
                    Parent = v2066,
                })

                v2064.MouseButton1Click:Connect(function()
                    local v2067 = v21[v2062]
                    if not (v2067 and v2067.Type == "KeyPicker" and v2067.SetMenuVisibility) then
                        return
                    end

                    v2067:SetMenuVisibility(v2067.MenuVisible == false)
                end)
            end
        end

        function v2058:SetCollapsed(v2069: boolean)
            v2069 = v2069 == true
            v2058.Collapsed = v2069

            v2045.Visible = not v2069
            v2047.Visible = not v2069

            if v2069 then
                local v2070 = math.max(160, v2044.AbsoluteSize.X / v49.DPIScale)
                v2044.AutomaticSize = Enum.AutomaticSize.None
                v2044.Size = UDim2.fromOffset(v2070, 34)
                v2051.Rotation = 0
            else
                v2044.AutomaticSize = Enum.AutomaticSize.XY
                v2044.Size = UDim2.fromOffset(0, 0)
                v2051.Rotation = 180
            end
        end

        function v2058:ToggleCollapsed()
            v2058:SetCollapsed(not v2058.Collapsed)
        end

        function v2058:SetSettingsOpen(v2073: boolean)
            v2073 = v2073 == true
            if v2073 and not v2058.VisibilityControl then
                return
            end

            v2058.SettingsOpen = v2073
            v2052.Visible = v2073

            if v2073 then
                v2058:RefreshSettings()

                local v2074 = v416.AbsoluteSize
                local v2075 = v2044.AbsolutePosition - v416.AbsolutePosition
                local v2076 = v2044.AbsoluteSize
                local v2077 = v2052.AbsoluteSize

                local v2078 = v2075.X + v2076.X + 8
                if v2078 + v2077.X > v2074.X then
                    v2078 = v2075.X - v2077.X - 8
                end

                v2052.Position = UDim2.fromOffset(
                    math.clamp(v2078, 0, math.max(0, v2074.X - v2077.X)),
                    math.clamp(v2075.Y, 0, math.max(0, v2074.Y - v2077.Y))
                )
            end
        end

        function v2058:ToggleSettings()
            v2058:SetSettingsOpen(not v2058.SettingsOpen)
        end

        function v2058:SetVisibilityControl(v2081: boolean)
            v2081 = v2081 == true
            v2058.VisibilityControl = v2081
            v2050.Visible = v2081
            v2048.PaddingRight = UDim.new(0, v2081 and 56 or 34)

            if not v2081 then
                v2058:SetSettingsOpen(false)
            end
        end

        function v2058:Destroy()
            local v2083 = table.find(v49.DraggableElements, v2052)
            if v2083 then
                table.remove(v49.DraggableElements, v2083)
            end

            v2052:Destroy()
            v2058.SettingsFrame = nil
            v2058.SettingsContainer = nil
            v2058.SettingsOpen = false
            v49.KeybindMenu = nil
        end

        v2050.MouseButton1Click:Connect(function()
            v2058:ToggleSettings()
        end)
        v2051.MouseButton1Click:Connect(function()
            v2058:ToggleCollapsed()
        end)
        v2057.MouseButton1Click:Connect(function()
            v2058:SetSettingsOpen(false)
        end)

        v49.KeybindFrame = v2044
        v49.KeybindContainer = v2045
        v49.KeybindMenu = v2058

        v2020 = v354("TextButton", {
            BackgroundColor3 = function()
                return v49:GetBetterColor(v49.Scheme.BackgroundColor, -1)
            end,
            Name = "Main",
            Text = "",
            Position = v2014.Position,
            Size = v2014.Size,
            Visible = false,
            Parent = v413,
        })
        table.insert(
            v49.Corners,
            v354("UICorner", {
                CornerRadius = UDim.new(0, v2014.CornerRadius),
                Parent = v2020,
            })
        )
        table.insert(
            v49.Scales,
            v354("UIScale", {
                Parent = v2020,
            })
        )
        v49:AddOutline(v2020)
        v49:MakeLine(v2020, {
            Position = UDim2.fromOffset(0, 48),
            Size = UDim2.new(1, 0, 0, 1),
        })

        v2021 = v354("Frame", {
            BackgroundColor3 = "OutlineColor",
            Position = UDim2.fromOffset(v2040, 0),
            Size = UDim2.new(0, 1, 1, -21),
            Parent = v2020,
            ZIndex = 2
        })

        local v2084 = v49:GetCustomIcon(v2014.BackgroundImage)
        v2034 = v2084 ~= nil
        v2033 = v354("ImageLabel", {
            Active = false,
            Position = UDim2.fromScale(0, 0),
            Size = UDim2.fromScale(1, 1),
            ScaleType = Enum.ScaleType.Stretch,
            ZIndex = v417.ZIndex + 1,
            BackgroundTransparency = 1,
            ImageTransparency = 0.75,
            Visible = false,
            Parent = v413,
        })
        v347(v368(v2084), v2033)

        table.insert(
            v49.Corners,
            v354("UICorner", {
                CornerRadius = UDim.new(0, v2014.CornerRadius),
                Parent = v2033,
            })
        )

        v49:GiveSignal(v6.RenderStepped:Connect(function()
            if not (v2033 and v2020) then
                return
            end

            local v2085 = v2034 and v2020.Visible
            v2033.Visible = v2085

            if not v2085 then
                return
            end

            v2033.Position = UDim2.fromOffset(
                v2020.AbsolutePosition.X,
                v2020.AbsolutePosition.Y
            )
            v2033.Size = UDim2.fromOffset(
                v2020.AbsoluteSize.X,
                v2020.AbsoluteSize.Y
            )
        end))

        if v2014.Center then
            v2020.Position = UDim2.new(0.5, -v2020.Size.X.Offset / 2, 0.5, -v2020.Size.Y.Offset / 2)
        end

        --// Top Bar \\-
        v2038 = v354("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 48),
            Parent = v2020,
        })
        v49:MakeDraggable(v2020, v2038, false, true, v2039)

        --// Title \\--
        v2022 = v354("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.new(0, v2040, 1, 0),
            Parent = v2038,
        })
        v354("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            Padding = UDim.new(0, 6),
            Parent = v2022,
        })

        if v2014.Icon then
            v2024 = v49:CreateIcon(v49:GetCustomIcon(v2014.Icon), {
                Size = v2014.IconSize,
                Parent = v2022,
            })
        else
            v2024 = v354("TextLabel", {
                BackgroundTransparency = 1,
                Size = v2014.IconSize,
                Text = v2014.Title:sub(1, 1),
                TextScaled = true,
                Visible = false,
                Parent = v2022,
            })
        end

        v2023 = v354("TextLabel", {
            BackgroundTransparency = 1,
            Size = UDim2.fromOffset(0, 0),
            Text = v2014.Title,
            TextSize = 20,
            TextTruncate = Enum.TextTruncate.AtEnd,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Center,
            Parent = v2022,
        })

        v2043 = function()
            local v2086 = 0
            if v2024 and v2024.Visible then
                v2086 = v2024.Size.X.Offset + 6
            end

            local v2087 = math.max(0, (v2022.AbsoluteSize.X / v49.DPIScale) - v2086 - 12)
            local v2088 = v49:GetTextBounds(v2023.Text, v49.Scheme.Font, v2023.TextSize)
            v2023.Size = UDim2.new(0, math.min(v2088, v2087), 1, 0)
        end
        v2043()

        --// Top Right Bar \\--
        v2025 = v354("Frame", {
            AnchorPoint = Vector2.new(1, 0.5),
            BackgroundTransparency = 1,
            Position = UDim2.new(1, -49, 0.5, 0),
            Size = UDim2.new(1, -v2040 - 57 - 1, 1, -16),
            Parent = v2038,
        })

        v354("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            Padding = UDim.new(0, 8),
            Parent = v2025,
        })

        v2027 = v354("Frame", {
            Size = UDim2.fromScale(v2014.DisableSearch and 1 or 0.5, 1),
            Visible = false,
            BackgroundTransparency = 1,
            Parent = v2025,
        })

        v354("UIFlexItem", {
            FlexMode = Enum.UIFlexMode.Grow,
            Parent = v2027,
        })

        v354("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            Parent = v2027,
        })

        v354("UIPadding", {
            PaddingBottom = UDim.new(0, 8),
            PaddingLeft = UDim.new(0, 8),
            PaddingRight = UDim.new(0, 8),
            PaddingTop = UDim.new(0, 8),
            Parent = v2027,
        })

        v2028 = v354("TextLabel", {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            Text = "",
            TextSize = 14,
            TextXAlignment = Enum.TextXAlignment.Left,
            Parent = v2027,
        })

        v2029 = v354("TextLabel", {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            Text = "",
            TextWrapped = true,
            TextSize = 14,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextTransparency = 0.5,
            Parent = v2027,
        })

        v2026 = v354("TextBox", {
            BackgroundColor3 = "MainColor",
            PlaceholderText = "Search",
            Size = v2014.SearchbarSize,
            TextScaled = true,
            Visible = not (v2014.DisableSearch or false),
            Parent = v2025,
        })
        v354("UIFlexItem", {
            FlexMode = Enum.UIFlexMode.Shrink,
            Parent = v2026,
        })
        table.insert(
            v49.Corners,
            v354("UICorner", {
                CornerRadius = UDim.new(0, v2014.CornerRadius),
                Parent = v2026,
            })
        )
        v354("UIPadding", {
            PaddingBottom = UDim.new(0, 8),
            PaddingLeft = UDim.new(0, 8),
            PaddingRight = UDim.new(0, 8),
            PaddingTop = UDim.new(0, 8),
            Parent = v2026,
        })
        local v2089 = v354("UIStroke", {
            Color = "OutlineColor",
            Parent = v2026,
        })

        v49:GiveSignal(v2026.Focused:Connect(function()
            v49.Registry[v2089].Color = "AccentColor"
            v11:Create(v2089, v49.TweenInfo, {
                Color = v49.Scheme.AccentColor,
            }):Play()
        end))

        v49:GiveSignal(v2026.FocusLost:Connect(function()
            v49.Registry[v2089].Color = "OutlineColor"
            v11:Create(v2089, v49.TweenInfo, {
                Color = v49.Scheme.OutlineColor,
            }):Play()
        end))

        local v2090 = v49:GetIcon("search")
        if v2090 then
            v49:CreateIcon(v2090, {
                ImageColor3 = "FontColor",
                ImageTransparency = 0.5,
                Size = UDim2.fromScale(1, 1),
                SizeConstraint = Enum.SizeConstraint.RelativeYY,
                Parent = v2026,
            })
        end

        if v429 then
            v49:CreateIcon(v429, {
                AnchorPoint = Vector2.new(1, 0.5),
                ImageColor3 = "OutlineColor",
                Position = UDim2.new(1, -10, 0.5, 0),
                Size = UDim2.fromOffset(28, 28),
                SizeConstraint = Enum.SizeConstraint.RelativeYY,
                Parent = v2038,
            })
        end

        --// Bottom Bar \\--
        local v2091 = v354("Frame", {
            AnchorPoint = Vector2.new(0, 1),
            BackgroundTransparency = 1,
            ClipsDescendants = true,
            Position = UDim2.fromScale(0, 1),
            Size = UDim2.new(1, 0, 0, 20),
            ZIndex = 3,
            Parent = v2020,
        })

        v2035 = v354("Frame", {
            AnchorPoint = Vector2.new(0, 1),
            BackgroundColor3 = function()
                return v49:GetBetterColor(v49.Scheme.BackgroundColor, 4)
            end,
            Position = UDim2.fromScale(0, 1),
            Size = UDim2.new(1, 0, 0, math.max(20, v2014.CornerRadius * 2)),
            ZIndex = 3,
            Parent = v2091,
        })
        v49:MakeLine(v2020, {
            AnchorPoint = Vector2.new(0, 1),
            Position = UDim2.new(0, 0, 1, -20),
            Size = UDim2.new(1, 0, 0, 1),
            ZIndex = 3,
        })

        local v2092 = v354("Frame", {
            AnchorPoint = Vector2.new(0, 1),
            BackgroundTransparency = 1,
            Position = UDim2.fromScale(0, 1),
            Size = UDim2.new(1, 0, 0, 20),
            ZIndex = 4,
            Parent = v2020,
        })
        v2036 = v354("UICorner", {
            TopLeftRadius = UDim.new(0, 0),
            TopRightRadius = UDim.new(0, 0),
            BottomLeftRadius = UDim.new(0, v2014.CornerRadius),
            BottomRightRadius = UDim.new(0, v2014.CornerRadius),
            Parent = v2035,
        })

        --// Footer \\-
        v2037 = v354("TextLabel", {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            Text = v2014.Footer,
            TextSize = 14,
            TextTransparency = 0.5,
            Parent = v2092,
        })

        --// Resize Button \\--
        if v2014.Resizable then
            v2030 = v354("TextButton", {
                AnchorPoint = Vector2.new(1, 0),
                BackgroundTransparency = 1,
                Position = UDim2.new(1, -v2014.CornerRadius / 4, 0, 0),
                Size = UDim2.fromScale(1, 1),
                SizeConstraint = Enum.SizeConstraint.RelativeYY,
                Text = "",
                Parent = v2092,
            })

            v49:MakeResizable(v2020, v2030, function()
                for v2093, v2094 in v49.Tabs do
                    v2094:Resize(true)
                end
            end)
        end

        v49:CreateIcon(v427, {
            ImageColor3 = "FontColor",
            ImageTransparency = 0.5,
            Position = UDim2.fromOffset(2, 2),
            Size = UDim2.new(1, -4, 1, -4),
            Parent = v2030,
        })

        --// Tabs \\--
        v2031 = v354("ScrollingFrame", {
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            BackgroundColor3 = "BackgroundColor",
            CanvasSize = UDim2.fromScale(0, 0),
            Position = UDim2.fromOffset(0, 49),
            ScrollBarImageTransparency = 1,
            ScrollBarThickness = 0,
            Size = UDim2.new(0, v2040, 1, -70),
            Parent = v2020,
        })
        v354("UIListLayout", {
            Padding = UDim.new(0, v2018.Gap),
            Parent = v2031,
        })
        v354("UIPadding", {
            PaddingBottom = UDim.new(0, v2018.Padding),
            PaddingLeft = UDim.new(0, v2018.Padding),
            PaddingRight = UDim.new(0, v2018.Padding),
            PaddingTop = UDim.new(0, v2018.Padding),
            Parent = v2031,
        })

        --// Container \\--
        v2032 = v354("Frame", {
            AnchorPoint = Vector2.new(1, 0),
            BackgroundColor3 = function()
                return v49:GetBetterColor(v49.Scheme.BackgroundColor, 1)
            end,
            ClipsDescendants = true,
            Name = "Container",
            Position = UDim2.new(1, 0, 0, 49),
            Size = UDim2.new(1, -v2040 - 1, 1, -70),
            Parent = v2020,
        })
        v354("UIPadding", {
            PaddingBottom = UDim.new(0, 0),
            PaddingLeft = UDim.new(0, 6),
            PaddingRight = UDim.new(0, 6),
            PaddingTop = UDim.new(0, 0),
            Parent = v2032,
        })

        v49.WindowContainer = v2032
    end

    --// Window Table \\--
    local v2095 = {}
    local v2096 = false

    local function v2097(v2098, v2099, v2100)
        local v2101 = v2098[v2099]
        if v2101.Offset == 0 and v2101.Scale == 0 then
            return
        end

        v2098[v2099] = v2100
    end

    function v2095:ChangeTitle(v2103)
        assert(typeof(v2103) == "string", "Expected string for title got: " .. typeof(v2103))

        v2023.Text = v2103
        v2014.Title = v2103
        v2043()
    end

    function v2095:RefreshTitleSize()
        v2043()
    end

    function v2095:SetBackgroundImage(v2106: string)
        local v2107 = false

        if typeof(v2106) == "string" then
            local v2108 = v49:GetCustomIcon(v2106)

            if v2108 then
                v2107 = true

                v347(v368(v2108), v2033)
            elseif v2106:match("http://") or v2106:match("https://") then
                local v2109 = v2106:match("(.+)%..+$")
                local v2110, v2111 = v2106:match("^(https?://)([^/]+)");

                if v2109 and v2111 then
                    local v2112 = string.sub(v2106, #v2109 + 1, #v2106)
                    local v2113 = v2109:gsub("\\", "/"):find("/[^/]*$")
                    local v2114 = v2113 and v2106:sub(v2113 + 1) or nil

                    if v2114 then
                        v2107 = true

                        local v2115 = v2111 .. v2114
                        if #v2115 > 255 then
                            local v2116 = 255 - #v2111 - #v2112
                            if v2116 < 0 then
                                v2115 = v2111 .. v2112
                            else
                                v2115 = v2111 .. string.sub(v2114:sub(1, #v2114 - #v2112), 1, v2116) .. v2112
                            end
                        end

                        if v25[v2114] == nil then
                            v24.AddAsset(v2114, 0, v2106)
                        else
                            v24.DownloadAsset(v2114, true)
                        end

                        v347(v368({ Url = v24.GetAsset(v2114) }), v2033)
                    end
                end
            end
        end

        if not v2107 then
            v347(v368(nil), v2033)
        end

        v2034 = v2107
        v2014.BackgroundImage = v2106
    end

    function v2095:SetFooter(v2118: string)
        assert(typeof(v2118) == "string", "Expected string for footer got: " .. typeof(v2118))

        v2037.Text = v2118
        v2014.Footer = v2118
    end

    function v2095:SetAlwaysOnTop(v2120: boolean)
        v2014.AlwaysOnTop = v2120 == true
        v410(v49.ScreenGui, v2014.AlwaysOnTop)
    end

    function v2095:SetSnapping(v2122: boolean, v2123: number?, v2124: number?, v2125: boolean?)
        v2014.Snapping = v2122 == true
        v2039.Enabled = v2014.Snapping

        if v2123 then
            v2014.SnapDistance = math.max(0, v2123)
            v2039.Distance = v2014.SnapDistance
        end

        if v2124 then
            v2014.SnapMargin = math.max(0, v2124)
            v2039.Margin = v2014.SnapMargin
        end

        if v2125 ~= nil then
            v2014.SnapAvoidCoreGui = v2125 == true
            v2039.AvoidCoreGui = v2014.SnapAvoidCoreGui
        end
    end

    function v2095:SetCornerRadius(v2127: number)
        assert(typeof(v2127) == "number", "Expected number for Radius got: " .. typeof(v2127))
        v2127 = math.min(v2127, 20)

        local v2128 = UDim.new(0, v2127 / 2)
        local v2129 = UDim.new(0, v2127)
        local v2130 = v49.CornerRadius / 2

        for v2131, v2132 in v49.Corners do
            if math.abs(v2132.CornerRadius.Offset - v2130) < 0.001 then
                v2132.CornerRadius = v2128
            else
                v2132.CornerRadius = v2129
            end
        end

        for v2133, v2134 in v49.SpecificCorners do
            v2097(v2134, "TopRightRadius", v2128)
            v2097(v2134, "TopLeftRadius", v2128)
            v2097(v2134, "BottomRightRadius", v2128)
            v2097(v2134, "BottomLeftRadius", v2128)
        end

        v49.CornerRadius = v2127
        v2014.CornerRadius = v2127

        if v2030 then
            v2030.Position = UDim2.new(1, -v2127 / 4, 0, 0)
        end
        if v2036 then
            v2035.Size = UDim2.new(1, 0, 0, math.max(20, v2127 * 2))
            v2036.BottomLeftRadius = v2129
            v2036.BottomRightRadius = v2129
        end

        for v2135, v2136 in v49.ContextMenus do
            if v2136.Destroyed then
                continue
            end

            if typeof(v2136.ActiveCallback) ~= "function" then
                continue
            end

            if not v2136.Active then
                local v2137 = false
                for v2138, v2139 in v49.ContextMenus do
                    if v2139 == v2136 then 
                        continue
                    end
   
                    if v2139.Active and v2139.Holder == v2136.Holder then
                        v2137 = true
                        break
                    end
                end

                if v2137 then
                    continue
                end

                v2136.ActiveCallback(false)
                continue
            end

            v2136.ActiveCallback(true)
        end

        for v2140, v2141 in v21 do
            if v2141.Type == "Dropdown" and v2141.RefreshPool then
                v2141:RefreshPool()
            end
        end

        for v2142, v2143 in v49.Tabs do
            if v2143.IsKeyTab then
                continue
            end

            for v2144, v2145 in v2143.Tabboxes do
                v2145:UpdateCorners()
            end
        end
    end

    function v2095:SetAnimations(v2147: { [string]: boolean }?, v2148: number?, v2149: number?, v2150: ("left" | "right" | "top" | "bottom" | string)?)
        if typeof(v2147) == "table" then
            v2014.Animations = v2147
            v49.Animations = v2147
        end

        if typeof(v2148) == "number" then
            local v2151 = TweenInfo.new(
                math.max(0, v2148 or 0.22),
                Enum.EasingStyle.Quad,
                Enum.EasingDirection.Out
            )

            v2014.TabTransitionInfo = v2151
            v49.TabTransitionInfo = v2151
        end

        if typeof(v2149) == "number" then
            v2149 = math.max(1, v2149)

            v2014.TabSwipeOffset = v2149
            v49.TabSwipeOffset = v2149
        end

        if typeof(v2150) == "string" then
            v2150 = string.lower(v2150)

            v2014.TabSwipeFrom = v2150
            v49.TabSwipeFrom = v2150
        end
    end

    local function v2152()
        v2041 = v2095:GetSidebarWidth() == v2014.SidebarCompactWidth
        if v2014.DisableCompactingSnap then
            v2041 = v2095:GetSidebarWidth() <= v2014.CompactWidthActivation
        end

        v2023.Visible = not v2041
        if not v2014.Icon then
            v2024.Visible = v2041
        end

        for v2153, v2154 in v49.TabButtons do
            if not v2154.Icon then
                continue
            end

            v2154.Label.Visible = not v2041
            v2154.Padding.PaddingBottom = UDim.new(0, v2041 and 6 or 11)
            v2154.Padding.PaddingLeft = UDim.new(0, v2041 and 6 or 12)
            v2154.Padding.PaddingRight = UDim.new(0, v2041 and 6 or 12)
            v2154.Padding.PaddingTop = UDim.new(0, v2041 and 6 or 11)
            v2154.Icon.SizeConstraint = v2041 and Enum.SizeConstraint.RelativeXY or Enum.SizeConstraint.RelativeYY
        end
    end

    function v2095:IsSidebarCompacted()
        return v2041
    end

    function v2095:SetCompact(v2157)
        v2095:SetSidebarWidth(v2157 and v2014.SidebarCompactWidth or v2042)
    end

    function v2095:GetSidebarWidth()
        return v2031.Size.X.Offset
    end

    function v2095:SetSidebarWidth(v2160)
        v2160 = math.clamp(v2160, 48, v2020.Size.X.Offset - v2014.MinContainerWidth - 1)

        v2021.Position = UDim2.fromOffset(v2160, 0)

        v2022.Size = UDim2.new(0, v2160, 1, 0)
        v2025.Size = UDim2.new(1, -v2160 - 57 - 1, 1, -16)
        v2031.Size = UDim2.new(0, v2160, 1, -70)
        v2032.Size = UDim2.new(1, -v2160 - 1, 1, -70)

        if v2014.EnableCompacting then
            v2152()
        end
    
        v2043()
        if not v2041 then
            v2042 = v2160
        end
    end

    function v2095:ShowTabInfo(v2162, v2163)
        v2028.Text = v2162
        v2029.Text = v2163 or ""
        v2029.Visible = typeof(v2163) == "string" and v2163 ~= ""

        if v2019 then
            v2026.Size = UDim2.fromScale(0.5, 1)
        end
        v2027.Visible = true
    end

    function v2095:HideTabInfo()
        v2027.Visible = false
        if v2019 then
            v2026.Size = UDim2.fromScale(1, 1)
        end
    end

    local function v2165(v2166, ...)
        local v2167 = nil
        local v2168 = nil
        local v2169 = nil
        local v2170 = nil
        local v2171 = nil
        local v2172 = false

        if select("#", ...) == 1 and typeof(...) == "table" then
            local v2173 = select(1, ...)
            v2167 = v2173.Name or "Tab"
            v2168 = v2173.Icon
            v2169 = v2173.Description
            v2170 = v2173.Tooltip
            v2171 = v2173.Order
            v2172 = v2173.SubTabs == true and v2166 == nil
        else
            v2167 = select(1, ...)
            v2168 = select(2, ...)
            v2169 = select(3, ...)
            v2171 = select(4, ...)
        end

        if not tonumber(v2171) then
            v2171 = if v2166 then v2166.SubTabCount + 1 else #v2031:GetChildren()
        end

        local v2174 = if v2166 then v2166.Name .. "/" .. v2167 else v2167

        local v2175: TextButton
        local v2176
        local v2177
        local v2178
        local v2179

        local v2180
        local v2181
        local v2182

        local v2183
        local v2184

        v2168 = v49:GetCustomIcon(v2168)
        if v2166 then
            v2175 = v354("TextButton", {
                AutomaticSize = Enum.AutomaticSize.X,
                BackgroundColor3 = "MainColor",
                LayoutOrder = v2171,
                Size = UDim2.fromScale(0, 1),
                Text = "",
                Parent = v2166.SubTabBar,
            })
            table.insert(
                v49.Corners,
                v354("UICorner", {
                    CornerRadius = UDim.new(0, v49.CornerRadius / 2),
                    Parent = v2175,
                })
            )

            v2177 = v354("UIStroke", {
                Color = "OutlineColor",
                Parent = v2175,
            })
            v49:AddToRegistry(v2177, {
                Color = function()
                    return if v2166.ActiveSubTab and v2166.ActiveSubTab.Button == v2175 then v49.Scheme.AccentColor else v49.Scheme.OutlineColor
                end,
            })

            v354("UIPadding", {
                PaddingLeft = UDim.new(0, 8),
                PaddingRight = UDim.new(0, 8),
                Parent = v2175,
            })
            v354("UIListLayout", {
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                Padding = UDim.new(0, 6),
                SortOrder = Enum.SortOrder.LayoutOrder,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                Parent = v2175,
            })

            if v2168 then
                v2179 = v49:CreateIcon(v2168, {
                    ImageColor3 = v2168.Custom and "WhiteColor" or "AccentColor",
                    ImageTransparency = 0.5,
                    LayoutOrder = 1,
                    Size = UDim2.fromOffset(16, 16),
                    Parent = v2175,
                })
            end

            v2178 = v354("TextLabel", {
                AutomaticSize = Enum.AutomaticSize.X,
                BackgroundTransparency = 1,
                LayoutOrder = 2,
                Size = UDim2.fromOffset(0, 16),
                Text = v2167,
                TextSize = 14,
                TextTransparency = 0.5,
                Parent = v2175,
            })
        else
            v2175 = v354("TextButton", {
                BackgroundColor3 = "MainColor",
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, 40),
                Text = "",
                LayoutOrder = v2171,
                Parent = v2031,
            })
            v354("UICorner", {
                CornerRadius = UDim.new(0, v2018.CornerRadius),
                Parent = v2175,
            })

            if v2018.Indicator then
                v2176 = v354("Frame", {
                    AnchorPoint = Vector2.new(1, 0.5),
                    BackgroundColor3 = "AccentColor",
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0, -2, 0.5, 0),
                    Size = UDim2.fromOffset(v2018.IndicatorWidth, v2018.IndicatorHeight),
                    Parent = v2175,
                })

                v354("UICorner", {
                    CornerRadius = UDim.new(1, 0),
                    Parent = v2176,
                })
            end

            local v2185 = v354("Frame", {
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(1, 1),
                Parent = v2175,
            })
            local v2186 = v354("UIPadding", {
                PaddingBottom = UDim.new(0, v2041 and 6 or 11),
                PaddingLeft = UDim.new(0, v2041 and 6 or 12),
                PaddingRight = UDim.new(0, v2041 and 6 or 12),
                PaddingTop = UDim.new(0, v2041 and 6 or 11),
                Parent = v2185,
            })
            v2178 = v354("TextLabel", {
                BackgroundTransparency = 1,
                Position = UDim2.fromOffset(30, 0),
                Size = UDim2.new(1, -30, 1, 0),
                Text = v2167,
                TextSize = 16,
                TextTransparency = 0.5,
                TextXAlignment = Enum.TextXAlignment.Left,
                Visible = not v2041,
                Parent = v2185,
            })

            if v2168 then
                v2179 = v49:CreateIcon(v2168, {
                    ImageColor3 = v2168.Custom and "WhiteColor" or "AccentColor",
                    ImageTransparency = 0.5,
                    Size = UDim2.fromScale(1, 1),
                    SizeConstraint = v2041 and Enum.SizeConstraint.RelativeXY or Enum.SizeConstraint.RelativeYY,
                    Parent = v2185,
                })
            end

            table.insert(v49.TabButtons, {
                Label = v2178,
                Padding = v2186,
                Icon = v2179,
            })
        end

        --// Tab Container \\--
        v2180 = v354("Frame", {
            BackgroundTransparency = 1,
            Position = UDim2.fromScale(0, 0),
            Size = UDim2.fromScale(1, 1),
            Visible = false,
            Parent = if v2166 then v2166.SubTabHolder else v2032,
        })

        if v2172 then
            v2183 = v354("ScrollingFrame", {
                AutomaticCanvasSize = Enum.AutomaticSize.X,
                BackgroundTransparency = 1,
                CanvasSize = UDim2.fromScale(0, 0),
                Position = UDim2.fromOffset(2, 5),
                ScrollBarThickness = 0,
                ScrollingDirection = Enum.ScrollingDirection.X,
                Size = UDim2.new(1, -4, 0, 30),
                Parent = v2180,
            })
            v354("UIListLayout", {
                FillDirection = Enum.FillDirection.Horizontal,
                Padding = UDim.new(0, 8),
                SortOrder = Enum.SortOrder.LayoutOrder,
                Parent = v2183,
            })
            v354("UIPadding", {
                PaddingBottom = UDim.new(0, 3),
                PaddingLeft = UDim.new(0, 1),
                PaddingRight = UDim.new(0, 1),
                PaddingTop = UDim.new(0, 3),
                Parent = v2183,
            })

            v49:MakeLine(v2180, {
                Position = UDim2.fromOffset(-6, 40),
                Size = UDim2.new(1, 12, 0, 1),
            })

            v2184 = v354("Frame", {
                BackgroundTransparency = 1,
                ClipsDescendants = true,
                Position = UDim2.fromOffset(0, 41),
                Size = UDim2.new(1, 0, 1, -41),
                Parent = v2180,
            })
        else
            v2181 = v354("ScrollingFrame", {
                AutomaticCanvasSize = Enum.AutomaticSize.Y,
                BackgroundTransparency = 1,
                CanvasSize = UDim2.fromScale(0, 0),
                ScrollBarImageTransparency = 1,
                ScrollBarThickness = 0,
                Size = UDim2.new(0.5, -3, 1, 0),
                Parent = v2180,
            })
            v354("UIListLayout", {
                Padding = UDim.new(0, 2),
                Parent = v2181,
            })
            v354("UIPadding", {
                PaddingBottom = UDim.new(0, 2),
                PaddingLeft = UDim.new(0, 2),
                PaddingRight = UDim.new(0, 2),
                PaddingTop = UDim.new(0, 2),
                Parent = v2181,
            })
            do
                v354("Frame", {
                    BackgroundTransparency = 1,
                    LayoutOrder = -1,
                    Parent = v2181,
                })
                v354("Frame", {
                    BackgroundTransparency = 1,
                    LayoutOrder = 1,
                    Parent = v2181,
                })
            end

            v2182 = v354("ScrollingFrame", {
                AnchorPoint = Vector2.new(1, 0),
                AutomaticCanvasSize = Enum.AutomaticSize.Y,
                BackgroundTransparency = 1,
                CanvasSize = UDim2.fromScale(0, 0),
                Position = UDim2.fromScale(1, 0),
                ScrollBarImageTransparency = 1,
                ScrollBarThickness = 0,
                Size = UDim2.new(0.5, -3, 1, 0),
                Parent = v2180,
            })
            v354("UIListLayout", {
                Padding = UDim.new(0, 2),
                Parent = v2182,
            })
            v354("UIPadding", {
                PaddingBottom = UDim.new(0, 2),
                PaddingLeft = UDim.new(0, 2),
                PaddingRight = UDim.new(0, 2),
                PaddingTop = UDim.new(0, 2),
                Parent = v2182,
            })
            do
                v354("Frame", {
                    BackgroundTransparency = 1,
                    LayoutOrder = -1,
                    Parent = v2182,
                })
                v354("Frame", {
                    BackgroundTransparency = 1,
                    LayoutOrder = 1,
                    Parent = v2182,
                })
            end
        end

        --// Tab Table \\--
        local v2187 = {
            Name = v2167,
            Description = v2169,

            Tooltip = v2170,
            TooltipTable = nil,

            Connections = {},
            Destroyed = false,

            Window = v2095,
            ParentTab = v2166,
            IsSubTab = v2166 ~= nil,

            Button = v2175,
            Container = v2180,
            Sides = {
                v2181,
                v2182,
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
            HasSubTabs = v2172,
            SubTabBar = v2183,
            SubTabHolder = v2184,

            SubTabs = {},
            SubTabCount = 0,
            ActiveSubTab = nil,
            PreviousSubTab = nil,
        }

        --// Warning Box \\--
        local v2188 = v354("Frame", {
            AutomaticSize = Enum.AutomaticSize.Y,
            BackgroundTransparency = 1,
            Position = UDim2.fromOffset(0, 7),
            Size = UDim2.fromScale(1, 0),
            Visible = false,
            Parent = v2180,
        })

        local v2189
        local v2190
        local v2191
        local v2192
        local v2193
        local v2194
        local v2195
        do
            v2189 = v354("Frame", {
                BackgroundColor3 = Color3.fromRGB(127, 0, 0),
                Position = UDim2.fromOffset(2, 0),
                Size = UDim2.new(1, -5, 0, 0),
                Parent = v2188,
            })
            v49:AddToRegistry(v2189, {
                BackgroundColor3 = function()
                    return v2187.WarningBox.IsNormal == true and v49.Scheme.BackgroundColor or Color3.fromRGB(127, 0, 0)
                end
            })
            table.insert(
                v49.Corners,
                v354("UICorner", {
                    CornerRadius = UDim.new(0, v2014.CornerRadius),
                    Parent = v2189,
                })
            )
            v2190, v2191 = v49:AddOutline(v2189)
            v49:AddToRegistry(v2190, {
                Color = function()
                    return v2187.WarningBox.IsNormal == true and v49.Scheme.OutlineColor or Color3.fromRGB(255, 50, 50)
                end
            })
            v49:AddToRegistry(v2191, {
                Color = function()
                    return v2187.WarningBox.IsNormal == true and v49.Scheme.DarkColor or Color3.fromRGB(85, 0, 0)
                end
            })

            v2192 = v354("ScrollingFrame", {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Size = UDim2.fromScale(1, 1),
                CanvasSize = UDim2.new(0, 0, 0, 0),
                ScrollBarThickness = 3,
                ScrollingDirection = Enum.ScrollingDirection.Y,
                Parent = v2189,
            })
            v354("UIPadding", {
                PaddingBottom = UDim.new(0, 4),
                PaddingLeft = UDim.new(0, 6),
                PaddingRight = UDim.new(0, 6),
                PaddingTop = UDim.new(0, 4),
                Parent = v2192,
            })

            v2193 = v354("TextLabel", {
                BackgroundTransparency = 1,
                Size = UDim2.new(1, -4, 0, 14),
                Text = "",
                TextColor3 = Color3.fromRGB(255, 50, 50),
                TextSize = 14,
                TextXAlignment = Enum.TextXAlignment.Left,
                Parent = v2192,
            })
            v49:AddToRegistry(v2193, {
                TextColor3 = function()
                    return v2187.WarningBox.IsNormal == true and v49.Scheme.FontColor or Color3.fromRGB(255, 50, 50)
                end
            })

            v2194 = v354("UIStroke", {
                ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual,
                Color = Color3.fromRGB(169, 0, 0),
                LineJoinMode = Enum.LineJoinMode.Miter,
                Parent = v2193,
            })
            v49:AddToRegistry(v2194, {
                Color = function()
                    return v2187.WarningBox.IsNormal == true and v49.Scheme.OutlineColor or Color3.fromRGB(169, 0, 0)
                end
            })

            v2195 = v354("TextLabel", {
                BackgroundTransparency = 1,
                Position = UDim2.fromOffset(0, 16),
                Size = UDim2.new(1, -4, 0, 0),
                Text = "",
                TextSize = 14,
                TextWrapped = true,
                Parent = v2192,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Top,
            })

            v354("UIStroke", {
                ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual,
                Color = v63,
                LineJoinMode = Enum.LineJoinMode.Miter,
                Parent = v2195,
            })
        end

        --// Tab Handlers \\--
        function v2187:UpdateWarningBox(v2197)
            if v2172 then
                error(string.format("Tab '%s' uses SubTabs, update the warning box of a subtab instead", v2167))
            end

            if typeof(v2197.IsNormal) == "boolean" then
                v2187.WarningBox.IsNormal = v2197.IsNormal
            end
            if typeof(v2197.LockSize) == "boolean" then
                v2187.WarningBox.LockSize = v2197.LockSize
            end
            if typeof(v2197.Visible) == "boolean" then
                v2187.WarningBox.Visible = v2197.Visible
            end
            if typeof(v2197.Title) == "string" then
                v2187.WarningBox.Title = v2197.Title
            end
            if typeof(v2197.Text) == "string" then
                v2187.WarningBox.Text = v2197.Text
            end

            v2188.Visible = v2187.WarningBox.Visible
            v2193.Text = v2187.WarningBox.Title
            v2195.Text = v2187.WarningBox.Text
            v2187:Resize(true)

            v2189.BackgroundColor3 = v49.Registry[v2189].BackgroundColor3()
            v2191.Color = v49.Registry[v2191].Color()
            v2190.Color = v49.Registry[v2190].Color()
            v2193.TextColor3 = v49.Registry[v2193].TextColor3()
            v2194.Color = v49.Registry[v2194].Color()
        end

        function v2187:RefreshSides()
            if v2172 then
                if v2187.ActiveSubTab then
                    v2187.ActiveSubTab:RefreshSides()
                end

                return
            end

            local v2199 = v2188.Visible and v2189.Size.Y.Offset + 8 or 0
            local v2200 = v2180.AbsoluteSize.X / v49.DPIScale
            local v2201 = math.floor(v2200 / 2 - 3)

            v2181.Position = UDim2.fromOffset(0, v2199)
            v2181.Size = UDim2.new(0, v2201, 1, -v2199)

            v2182.Position = UDim2.new(1, 0, 0, v2199)
            v2182.Size = UDim2.new(0, v2200 - v2201 - 6, 1, -v2199)
        end
        table.insert(v2187.Connections, v2180:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() v2187:RefreshSides() end))

        function v2187:Resize(v2203: boolean?)
            if v2203 then
                local v2204 = math.floor((v2180.AbsoluteSize.Y / v49.DPIScale) / 3.25)
                local v2205, v2206 = v49:GetTextBounds(
                    v2195.Text,
                    v49.Scheme.Font,
                    v2195.TextSize,
                    v2195.AbsoluteSize.X / v49.DPIScale
                )

                local v2207 = 24 + v2206
                if v2187.WarningBox.LockSize == true and v2207 >= v2204 then
                    v2192.CanvasSize = UDim2.fromOffset(0, v2207)
                    v2207 = v2204
                else
                    v2192.CanvasSize = UDim2.fromOffset(0, 0)
                end

                v2195.Size = UDim2.new(1, -4, 0, v2206)
                v2189.Size = UDim2.new(1, -5, 0, v2207 + 4)
            end

            v2187:RefreshSides()
        end

        local function v2208(v2209, v2210)
            v2210 = v49:Validate(v2210, v50.Tabbox)
            local v2211 = v2209
            local v2212 = v2211.Type == "Groupbox" or v2211.Type == "SubTab"

            if typeof(v2210.Side) == "string" then
                local v2213 = string.lower(v2210.Side)
                if not v56[v2213] then
                    error(string.format("Invalid side: %s", v2210.Side))
                end

                v2210.Side = v56[v2213]
            end

            local v2214 = v354("Frame", {
                AutomaticSize = Enum.AutomaticSize.Y,
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(1, 0),
                Parent = if v2212 then v2211.Container else (v2210.Side == 1 and v2181 or v2182),
            })
            v354("UIListLayout", {
                Padding = UDim.new(0, 6),
                Parent = v2214,
            })
            v354("UIPadding", {
                PaddingBottom = UDim.new(0, 4),
                PaddingTop = UDim.new(0, 4),
                Parent = v2214,
            })

            local v2215
            local v2216

            do
                v2215 = v354("Frame", {
                    BackgroundColor3 = "BackgroundColor",
                    Size = UDim2.fromScale(1, 0),
                    Parent = v2214,
                })
                table.insert(
                    v49.Corners,
                    v354("UICorner", {
                        CornerRadius = UDim.new(0, v2014.CornerRadius),
                        Parent = v2215,
                    })
                )
                v49:AddOutline(v2215)

                v2216 = v354("Frame", {
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 0, 34),
                    Parent = v2215,
                })
                v354("UIListLayout", {
                    FillDirection = Enum.FillDirection.Horizontal,
                    HorizontalFlex = Enum.UIFlexAlignment.Fill,
                    Parent = v2216,
                })
            end

            local v2217 = 0
            local v2218
            local v2219

            local v2220: any = {
                Type = "Tabbox",

                Connections = {},
                Destroyed = false,

                Visible = true,
                ActiveTab = nil,
                MaxHeight = v2210.MaxHeight,

                BoxHolder = v2214,
                Holder = v2215,
                Tabs = {},

                ParentBox = if v2212 then v2211 else nil,
            }

            function v2220:UpdateCorners()
                for v2222, v2223 in v2220.Tabs do
                    v2223:UpdateCorners()
                end
            end

            function v2220:Resize()
                if v2220.ActiveTab then
                    v2220.ActiveTab:Resize()
                end
            end

            function v2220:SetMaxHeight(v2226: number?)
                if v2226 ~= nil then
                    assert(typeof(v2226) == "number", "MaxHeight must be a number or nil")
                    assert(v2226 > 0, "MaxHeight must be higher than 0")
                end

                v2220.MaxHeight = v2226
                v2220:Resize()
            end

            function v2220:AddTab(v2228, v2229, v2230)
                v2217 = v2217 + 1
                local v2231 = v2217

                v2219 = v2231
                if not v2218 then
                    v2218 = v2231
                end

                local v2232 = v2228 == nil or v102(tostring(v2228)) == ""
                local v2233 = v2232 and tostring(v2231) or v2228

                local v2234 = v354("TextButton", {
                    BackgroundColor3 = "MainColor",
                    BackgroundTransparency = 0,
                    Size = UDim2.fromOffset(0, 34),
                    Text = "",
                    Parent = v2216,
                })

                local v2235 = v354("UICorner", {
                    TopLeftRadius = UDim.new(0, v2014.CornerRadius),
                    TopRightRadius = UDim.new(0, v2014.CornerRadius),
                    BottomRightRadius = UDim.new(0, 0),
                    BottomLeftRadius = UDim.new(0, 0),
                    Parent = v2234,
                }); table.insert(v49.SpecificCorners, v2235)

                local v2236 = v354("Frame", {
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    AutomaticSize = Enum.AutomaticSize.X,
                    BackgroundTransparency = 1,
                    Position = UDim2.fromScale(0.5, 0.5),
                    Size = UDim2.fromOffset(0, 16),
                    Parent = v2234,
                })
                v354("UIListLayout", {
                    FillDirection = Enum.FillDirection.Horizontal,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    Padding = UDim.new(0, 8),
                    Parent = v2236,
                })

                local v2237
                local v2238 = v49:GetCustomIcon(v2229)
                if v2238 then
                    v2237 = v49:CreateIcon(v2238, {
                        ImageColor3 = v2238.Custom and "WhiteColor" or "AccentColor",
                        ImageTransparency = 0.5,
                        Size = v2232 and UDim2.fromOffset(16, 16) or UDim2.fromOffset(18, 18),
                        Parent = v2236,
                    })
                end

                local v2239
                if not v2232 then
                    v2239 = v354("TextLabel", {
                        AutomaticSize = Enum.AutomaticSize.X,
                        BackgroundTransparency = 1,
                        Size = UDim2.fromOffset(0, 16),
                        Text = v2228,
                        TextSize = 15,
                        TextTransparency = 0.5,
                        Parent = v2236,
                    })
                end

                local v2240 = v49:MakeLine(v2234, {
                    AnchorPoint = Vector2.new(0, 1),
                    Position = UDim2.new(0, 0, 1, 1),
                    Size = UDim2.new(1, 0, 0, 1),
                })

                local v2241 = v354("ScrollingFrame", {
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
                    Parent = v2215,
                })
                local v2242 = v354("UIListLayout", {
                    Padding = UDim.new(0, 8),
                    Parent = v2241,
                })
                v354("UIPadding", {
                    PaddingBottom = UDim.new(0, 7),
                    PaddingLeft = UDim.new(0, 7),
                    PaddingRight = UDim.new(0, 7),
                    PaddingTop = UDim.new(0, 7),
                    Parent = v2241,
                })

                local v2243 = {
                    Type = "SubTab",
                    Name = v2228,
                    MaxHeight = v2230,

                    Connections = {},
                    Destroyed = false,

                    ButtonHolder = v2234,
                    Container = v2241,
                    ButtonCorner = v2235,

                    Tab = v2187,
                    Tabbox = v2220,

                    Elements = {},
                    DependencyBoxes = {},
                }

                function v2243:Show()
                    if v2220.ActiveTab then
                        v2220.ActiveTab:Hide()
                    end

                    v2234.BackgroundTransparency = 1

                    if v2239 then
                        v2239.TextTransparency = 0
                    end
                    if v2237 then
                        v370(v2237, { ImageTransparency = 0 })
                    end

                    v2240.Visible = false

                    v2241.Visible = true

                    v2220.ActiveTab = v2243
                    v2243:Resize()
                    v2220:RefreshPopOutPlaceholder()
                end

                function v2243:Hide()
                    v2234.BackgroundTransparency = 0

                    if v2239 then
                        v2239.TextTransparency = 0.5
                    end
                    if v2237 then
                        v370(v2237, { ImageTransparency = 0.5 })
                    end
                    v2240.Visible = true
                    v2241.Visible = false

                    v2220.ActiveTab = nil
                end

                function v2243:Resize()
                    if v2220.ActiveTab ~= v2243 then
                        return
                    end

                    local v2247 = (v2242.AbsoluteContentSize.Y / v49.DPIScale) + 14
                    local v2248 = v2247
                    local v2249 = v2243.MaxHeight or v2220.MaxHeight
                    if v2220.PoppedOut then
                        v2248 = math.min(v2247, v215(v2220, 35))
                    elseif typeof(v2249) == "number" then
                        v2248 = math.min(v2247, math.max(v2249 - 35, 0))
                    end

                    local v2250 = v2247 > v2248 + 1
                    v2241.CanvasSize = UDim2.fromOffset(0, if v2250 then v2247 else 0)
                    v2241.ScrollingEnabled = v2250
                    v2215.Size = UDim2.new(1, 0, 0, v2248 + 35)

                    if v2212 then
                        v2211:Resize()
                    end
                end

                function v2243:SetMaxHeight(v2252: number?)
                    if v2252 ~= nil then
                        assert(typeof(v2252) == "number", "MaxHeight must be a number or nil")
                        assert(v2252 > 0, "MaxHeight must be higher than 0")
                    end

                    v2243.MaxHeight = v2252
                    v2243:Resize()
                end

                function v2243:UpdateCorners()
                    local v2254 = v2014.CornerRadius

                    v2235.TopLeftRadius = UDim.new(0, v2231 == v2218 and v2254 or 0)
                    v2235.TopRightRadius = UDim.new(0, v2231 == v2219 and v2254 or 0)
                end

                function v2243:Destroy()
                    v2243.Destroyed = true

                    if v2243.Connections then
                        for v2256, v2257 in v2243.Connections do
                            v2257:Disconnect()
                        end
                    end

                    for v2258, v2259 in v2243.Elements do
                        if v2259.Destroy then
                            v2259:Destroy()
                        end
                    end

                    for v2260, v2261 in v2243.DependencyBoxes do
                        if v2261.Destroy then
                            v2261:Destroy()
                        end
                    end

                    if v2241 then
                        v2241:Destroy()
                    end

                    if v2234 then
                        v2234:Destroy()
                    end
                end

                --// Execution \\--
                if not v2220.ActiveTab then
                    v2243:Show()
                end

                v2234.MouseButton1Click:Connect(v2243.Show)

                v2243.AddTabbox = v2208
                setmetatable(v2243, v896)

                v2220.Tabs[v2233] = v2243
                v2220:UpdateCorners()

                return v2243, v2233
            end

            v49:MakeBoxPopOut(v2220, {
                Enabled = v2210.PopOut ~= false,
                MaxPopOutHeight = v2210.MaxPopOutHeight,
                PopOutWidth = v2210.PopOutWidth,

                Header = v2216,
                Children = function()
                    return { v2215 }
                end,

                After = function()
                    if v2220.ActiveTab then
                        v2220.ActiveTab:Resize()
                    end
                    if v2212 then
                        v2211:Resize()
                    end
                end,
            })

            function v2220:Destroy()
                if v2220.PoppedOut then
                    v2220:SetPoppedOut(false)
                end

                v2220.Destroyed = true

                if v2220.Connections then
                    for v2263, v2264 in v2220.Connections do
                        v2264:Disconnect()
                    end
                end

                for v2265, v2266 in v2220.Tabs do
                    if v2266.Destroy then
                        v2266:Destroy()
                    end
                end

                if v2215 then
                    v2215:Destroy()
                end

                if v2214 then
                    v2214:Destroy()
                end
            end

            if v2210.Name then
                v2187.Tabboxes[v2210.Name] = v2220
            else
                table.insert(v2187.Tabboxes, v2220)
            end

            return v2220
        end

        v2187.AddTabbox = function(v2267, v2268)
            if v2172 then
                error(string.format("Tab '%s' uses SubTabs, add tabboxes to a subtab instead", v2167))
            end

            return v2208(v2267, v2268)
        end

        --// Deprecated - Use Tab:AddTabbox instead.
        function v2187:AddLeftTabbox(v2270)
            return v2187:AddTabbox({ Side = 1, Name = v2270 })
        end

        --// Deprecated - Use Tab:AddTabbox instead.
        function v2187:AddRightTabbox(v2272)
            return v2187:AddTabbox({ Side = 2, Name = v2272 })
        end

        function v2187:AddGroupbox(v2274)
            if v2172 then
                error(string.format("Tab '%s' uses SubTabs, add groupboxes to a subtab instead", v2167))
            end

            v2274 = v49:Validate(v2274, v50.Groupbox)

            if typeof(v2274.Side) == "string" then
                local v2275 = string.lower(v2274.Side)
                if not v56[v2275] then
                    error(string.format("Invalid side: %s", v2274.Side))
                end

                v2274.Side = v56[v2275]
            end

            local v2276 = v354("Frame", {
                AutomaticSize = Enum.AutomaticSize.Y,
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(1, 0),
                Parent = (v2274.Side == 1) and v2181 or v2182,
            })
            local v2277 = v354("UIListLayout", {
                Padding = UDim.new(0, 6),
                Parent = v2276,
            })
            v354("UIPadding", {
                PaddingBottom = UDim.new(0, 4),
                PaddingTop = UDim.new(0, 4),
                Parent = v2276,
            })

            local v2278

            local v2279
            local v2280
            local v2281

            local v2282
            local v2283

            local v2284
            local v2285

            do
                v2278 = v354("Frame", {
                    BackgroundColor3 = "BackgroundColor",
                    Size = UDim2.fromScale(1, 0),
                    Parent = v2276,
                })
                table.insert(
                    v49.Corners,
                    v354("UICorner", {
                        CornerRadius = UDim.new(0, v2014.CornerRadius),
                        Parent = v2278,
                    })
                )
                v354("UIListLayout", {
                    Parent = v2278,
                })
                v49:AddOutline(v2278)

                v2279 = v354("Frame", {
                    AutomaticSize = Enum.AutomaticSize.Y,
                    BackgroundTransparency = 1,
                    Size = UDim2.fromScale(1, 0),
                    Parent = v2278,
                })
                v354("UIPadding", {
                    PaddingBottom = UDim.new(0, 6),
                    PaddingLeft = UDim.new(0, 6),
                    PaddingRight = UDim.new(0, 6),
                    PaddingTop = UDim.new(0, 6),
                    Parent = v2279,
                })

                local v2286 = v49:GetCustomIcon(v2274.IconName)
                if v2286 then
                    v49:CreateIcon(v2286, {
                        AnchorPoint = Vector2.new(0, 0.5),
                        ImageColor3 = v2286.Custom and "WhiteColor" or "AccentColor",
                        Position = UDim2.fromScale(0, 0.5),
                        Size = UDim2.fromOffset(22, 22),
                        Parent = v2279,
                    })
                end

                local v2287 = if v2274.DisableCollapsing ~= true then 22 else 0
                local v2288 = v354("Frame", {
                    AutomaticSize = Enum.AutomaticSize.Y,
                    BackgroundTransparency = 1,
                    Position = UDim2.fromOffset(v2286 and 24 or 0, 0),
                    Size = UDim2.new(1, -v2287 - (v2286 and 24 or 0), 0, 0),
                    Parent = v2279,
                })
                v354("UIListLayout", {
                    Parent = v2288,
                })
                v354("UIPadding", {
                    PaddingBottom = UDim.new(0, 3),
                    PaddingLeft = UDim.new(0, 6),
                    PaddingRight = UDim.new(0, 6),
                    PaddingTop = UDim.new(0, 3),
                    Parent = v2288,
                })

                v2280 = v354("TextLabel", {
                    AutomaticSize = Enum.AutomaticSize.Y,
                    BackgroundTransparency = 1,
                    Size = UDim2.fromScale(1, 0),
                    Text = v2274.Name,
                    TextSize = 15,
                    TextWrapped = true,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Parent = v2288,
                })
                v354("UIPadding", {
                    PaddingBottom = UDim.new(0, 1),
                    Parent = v2280,
                })

                v2281 = v354("TextLabel", {
                    AutomaticSize = Enum.AutomaticSize.Y,
                    BackgroundTransparency = 1,
                    Size = UDim2.fromScale(1, 0),
                    Text = v2274.Description or "",
                    TextSize = 14,
                    TextTransparency = 0.5,
                    TextWrapped = true,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Visible = (v2274.Description ~= nil),
                    Parent = v2288,
                })

                v2284 = v49:CreateIcon(v426, {
                    Visible = v2274.DisableCollapsing ~= true,
                    AnchorPoint = Vector2.new(1, 0.5),
                    ImageColor3 = "WhiteColor",
                    Position = UDim2.fromScale(1, 0.5),
                    Rotation = 180,
                    Size = UDim2.fromOffset(22, 22),
                    Parent = v2279,
                }, true)

                v2285 = v49:MakeLine(v2278, {
                    LayoutOrder = 1,
                    Size = UDim2.new(1, 0, 0, 1),
                })

                v2282 = v354("ScrollingFrame", {
                    AutomaticCanvasSize = Enum.AutomaticSize.None,
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    CanvasSize = UDim2.fromOffset(0, 0),
                    LayoutOrder = 2,
                    ScrollBarImageTransparency = 1,
                    ScrollBarThickness = 0,
                    ScrollingEnabled = false,
                    Size = UDim2.fromScale(1, 0),
                    Parent = v2278,
                })

                v2283 = v354("UIListLayout", {
                    Padding = UDim.new(0, 8),
                    Parent = v2282,
                })
                v354("UIPadding", {
                    PaddingBottom = UDim.new(0, 7),
                    PaddingLeft = UDim.new(0, 7),
                    PaddingRight = UDim.new(0, 7),
                    PaddingTop = UDim.new(0, 7),
                    Parent = v2282,
                })
            end

            local v2289: any = {
                Type = "Groupbox",

                Name = v2274.Name,
                Description = v2274.Description,

                Connections = {},
                Destroyed = false,

                Visible = true,
                Collapsed = false,
                MaxHeight = v2274.MaxHeight,

                BoxHolder = v2276,
                Holder = v2278,
                Container = v2282,

                Tab = v2187,
                DependencyBoxes = {},
                Elements = {}
            }

            local v2290
            local v2291

            local function v2292()
                v2276.AutomaticSize = Enum.AutomaticSize.None
                v2276.Size = UDim2.new(1, 0, 0, v2277.AbsoluteContentSize.Y / v49.DPIScale + 8)
                v2276.AutomaticSize = Enum.AutomaticSize.Y
            end
            v2289.RefreshBoxHolderLayout = v2292

            function v2289:Resize()
                if v2290 then
                    v99(v2290, true)
                    v2290 = nil
                end

                local v2294 = (v2279.AbsoluteSize.Y / v49.DPIScale)
                local v2295 = (v2283.AbsoluteContentSize.Y / v49.DPIScale) + 14
                local v2296 = v2295
                if v2289.PoppedOut then
                    v2296 = math.min(v2296, v215(v2289, v2294 + 1))
                elseif typeof(v2289.MaxHeight) == "number" then
                    v2296 = math.min(v2296, math.max(v2289.MaxHeight - v2294 - 1, 0))
                end

                local v2297 = v2295 > v2296 + 1
                v2282.CanvasSize = UDim2.fromOffset(0, if v2297 then v2295 else 0)
                v2282.ScrollingEnabled = v2297

                local v2298 = UDim2.new(1, 0, 0, if v2289.Collapsed then v2294 else (v2294 + 1 + v2296))
                v2282.Size = UDim2.new(1, 0, 0, v2296)
                v2285.Visible = not v2289.Collapsed

                if v49.Animations and v49.Animations.Groupbox then
                    local v2299 = v49.GroupboxTweenInfo or TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
                    local v2300 = v11:Create(v2278, v2299, { Size = v2298 })
                    v2290 = v2300

                    local v2301; v2301 = v49:GiveSignal(v2300.Completed:Once(function()
                        if v2301 then
                            v2301:Disconnect()
                        end

                        if v2290 == v2300 then
                            v99(v2290, true)
                            v2290 = nil
                        end

                        v2292()
                    end))

                    v2300:Play()
                else
                    v2278.Size = v2298
                    v2292()
                end
            end

            table.insert(v2289.Connections, v2283:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
                if v2289.Visible == false or v2289.Destroyed then
                    return
                end

                v2289:Resize()
            end))

            function v2289:SetDescription(v2303: string | nil)
                v2289.Description = v2303
                v2281.Text = v2303 or ""
                v2281.Visible = (v2303 ~= nil)

                v2289:Resize()
            end

            function v2289:SetCollapsed(v2305: boolean)
                if v2274.DisableCollapsing == true then return end
                v2289.Collapsed = v2305

                if v2291 then
                    v99(v2291, true)
                    v2291 = nil
                end

                local v2306 = if v2305 then 0 else 180

                v2282.Visible = not v2305
                if v49.Animations and v49.Animations.Groupbox then
                    local v2307 = v49.GroupboxTweenInfo or TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
                    local v2308 = v11:Create(v2284, v2307, { Rotation = v2306 })
                    v2291 = v2308

                    local v2309; v2309 = v49:GiveSignal(v2308.Completed:Connect(function()
                        if v2309 then
                            v2309:Disconnect()
                        end

                        if v2291 == v2308 then
                            v99(v2291, true)
                            v2291 = nil
                        end
                    end))

                    v2308:Play()
                else
                    v2284.Rotation = v2306
                end

                v2289:Resize()
            end

            function v2289:ToggleCollapsed()
                if v2274.DisableCollapsing == true then return end
                v2289:SetCollapsed(not v2289.Collapsed)
            end

            function v2289:SetMaxHeight(v2312: number?)
                if v2312 ~= nil then
                    assert(typeof(v2312) == "number", "MaxHeight must be a number or nil")
                    assert(v2312 > 0, "MaxHeight must be higher than 0")
                end

                v2289.MaxHeight = v2312
                v2289:Resize()
            end

            v49:MakeBoxPopOut(v2289, {
                Enabled = v2274.PopOut ~= false,
                MaxPopOutHeight = v2274.MaxPopOutHeight,
                PopOutWidth = v2274.PopOutWidth,

                Header = v2279,
                Children = function()
                    local v2313 = {}
                    for v2314, v2315 in v2276:GetChildren() do
                        if v2315:IsA("GuiObject") and v2315 ~= v2289.PopOutPlaceholder then
                            table.insert(v2313, v2315)
                        end
                    end
                    return v2313
                end,

                Before = function()
                    v2284.Visible = false
                end,
                After = function()
                    v2284.Visible = v2274.DisableCollapsing ~= true
                    v2289:Resize()
                end
            })

            function v2289:Destroy()
                if v2289.PoppedOut then
                    v2289:SetPoppedOut(false)
                end

                v2289.Destroyed = true

                if v2290 then
                    v99(v2290, true)
                    v2290 = nil
                end

                if v2291 then
                    v99(v2291, true)
                    v2291 = nil
                end

                if v2289.Connections then
                    for v2317, v2318 in v2289.Connections do
                        v2318:Disconnect()
                    end
                end

                for v2319, v2320 in v2289.Elements do
                    if v2320.Destroy then
                        v2320:Destroy()
                    end
                end
                table.clear(v2289.Elements)

                for v2321, v2322 in v2289.DependencyBoxes do
                    if v2322.Destroy then
                        v2322:Destroy()
                    end
                end
                table.clear(v2289.DependencyBoxes)

                if v2278 then
                    v2278:Destroy()
                end

                if v2276 then
                    v2276:Destroy()
                end
            end

            function v2289:SetVisible(v2324: boolean)
                v2289.Visible = v2324
                v2276.Visible = v2324
                SyncPopOutVisibility(v2289)

                if v2324 == true and v49.Searching then
                    v49:UpdateSearch(v49.SearchText)
                end
            end

            function v2289:Show()
                v2289:SetVisible(true)
            end

            function v2289:Hide()
                v2289:SetVisible(false)
            end

            if v2274.DisableCollapsing ~= true then
                v2284.MouseButton1Click:Connect(function()
                    v2289:ToggleCollapsed()
                end)
            end

            v2289.AddTabbox = v2208
            setmetatable(v2289, v896)

            v2289:Resize()
            v2187.Groupboxes[v2274.Name] = v2289

            if v2274.Visible == false then
                v2289:Hide()
            end

            if v2274.DisableCollapsing ~= true and v2274.Collapsed == true then
                v2289:SetCollapsed(true)
            end

            return v2289
        end

        --// Deprecated - Use Tab:AddGroupbox instead.
        function v2187:AddLeftGroupbox(v2328, v2329, v2330, v2331, v2332)
            return v2187:AddGroupbox({ Side = 1, Name = v2328, IconName = v2329, Visible = v2330, Collapsed = v2331, DisableCollapsing = v2332 })
        end

        --// Deprecated - Use Tab:AddGroupbox instead.
        function v2187:AddRightGroupbox(v2334, v2335, v2336, v2337, v2338)
            return v2187:AddGroupbox({ Side = 2, Name = v2334, IconName = v2335, Visible = v2336, Collapsed = v2337, DisableCollapsing = v2338 })
        end

        local function v2339()
            if v2166 then
                return v2166.ActiveSubTab == v2187
            end

            return v49.ActiveTab == v2187
        end

        function v2187:Hover(v2341)
            if v2339() then
                return
            end

            v11:Create(v2178, v49.TweenInfo, {
                TextTransparency = v2341 and 0.25 or 0.5,
            }):Play()
            if v2179 then
                v373(v2179, { ImageTransparency = v2341 and 0.25 or 0.5 })
            end
        end

        function v2187:UpdateTabInfo()
            local v2343 = v2187.ActiveSubTab
            if v2343 then
                local v2344 = string.format('<font transparency="0.5">%s /</font> <b>%s</b>', v2167, v2343.Name)
                v2095:ShowTabInfo(v2344, v2343.Description or v2169)
            elseif v2169 then
                v2095:ShowTabInfo(v2167, v2169)
            else
                v2095:HideTabInfo()
            end
        end

        local function v2345(v2346: boolean)
            if v2177 then
                local v2347 = v11:Create(v2177, v49.TweenInfo, {
                    Color = v2346 and v49.Scheme.AccentColor or v49.Scheme.OutlineColor,
                })

                local v2348; v2348 = v2347.Completed:Connect(function(v2349)
                    v2348:Disconnect()
                    if v2349 ~= Enum.PlaybackState.Completed or not v49.Registry[v2177] then
                        return
                    end

                    v2177.Color = v49.Registry[v2177].Color()
                end)

                v2347:Play()
            else
                v11:Create(v2175, v49.TweenInfo, {
                    BackgroundTransparency = v2346 and 0 or 1,
                }):Play()
            end
            if v2176 then
                v11:Create(v2176, v49.TweenInfo, {
                    BackgroundTransparency = v2346 and 0 or 1,
                }):Play()
            end
            v11:Create(v2178, v49.TweenInfo, {
                TextTransparency = v2346 and 0 or 0.5,
            }):Play()
            if v2179 then
                v373(v2179, { ImageTransparency = v2346 and 0 or 0.5 })
            end
        end

        function v2187:Show(v2351: boolean?)
            if v2166 then
                if v2166.ActiveSubTab == v2187 then
                    if not v2351 and v49.ActiveTab ~= v2166 then
                        v2166:Show()
                    end

                    return
                end

                local v2352 = v49.ActiveTab == v2166
                if v2166.ActiveSubTab then
                    v2166.ActiveSubTab:Hide()
                end

                v2166.ActiveSubTab = v2187
                v2166.Sides = v2187.Sides
                v2345(true)

                if v2352 then
                    v49:PlayTabAnimation(v2187, true, nil, v2166.PreviousSubTab)
                    v2187:RefreshSides()
                    v2166:UpdateTabInfo()

                    if v49.Searching then
                        v49:UpdateSearch(v49.SearchText)
                    end
                else
                    v2180.Position = UDim2.fromScale(0, 0)
                    v2180.Visible = true
                    v2187:RefreshSides()

                    if not v2351 then
                        v2166:Show()
                    end
                end

                return
            end

            if v49.ActiveTab == v2187 then
                return
            end

            if v49.ActiveTab then
                v49.ActiveTab:Hide()
            end

            v2345(true)
            v2187:UpdateTabInfo()

            v49:PlayTabAnimation(v2187, true)
            v2187:RefreshSides()

            v49.ActiveTab = v2187

            if v49.Searching then
                v49:UpdateSearch(v49.SearchText)
            end
        end

        function v2187:Hide()
            v2345(false)

            if v2166 then
                v49:PlayTabAnimation(v2187, false)

                v2166.PreviousSubTab = v2187
                if v2166.ActiveSubTab == v2187 then
                    v2166.ActiveSubTab = nil
                    v2166.Sides = {}
                end

                return
            end

            v49:PlayTabAnimation(v2187, false)
            v2095:HideTabInfo()

            v49.PreviousTab = v2187
            v49.ActiveTab = nil
        end

        function v2187:SetVisible(v2355: boolean)
            v2175.Visible = v2355

            if v2355 or not v2339() then
                return
            end

            v2187:Hide()

            if v2166 then
                for v2356, v2357 in v2166.SubTabs do
                    if v2357 ~= v2187 and v2357.Button.Visible then
                        v2357:Show()
                        break
                    end
                end
            end
        end

        function v2187:AddSubTab(...)
            if not v2172 then
                error(string.format("Tab '%s' was not created with SubTabs = true", v2167))
            end

            local v2359 = v2165(v2187, ...)
            v2187.SubTabCount += 1
            table.insert(v2187.SubTabs, v2359)

            if not v2187.ActiveSubTab then
                v2359:Show(true)
            end

            return v2359
        end

        function v2187:SetOrder(v2361: number)
            v2171 = v2361
            v2175.LayoutOrder = v2171
        end

        function v2187:SetTooltip(v2363: string?)
            v2187.Tooltip = v2363

            if v2187.TooltipTable then
                v2187.TooltipTable:Destroy()
                v2187.TooltipTable = nil
            end

            if typeof(v2363) == "string" then
                v2187.TooltipTable = v49:AddTooltip(v2363, nil, v2175)
            end
        end

        function v2187:Destroy()
            v2187.Destroyed = true

            if v2187.Connections then
                for v2365, v2366 in v2187.Connections do
                    v2366:Disconnect()
                end
            end

            if v2187.TooltipTable then
                v2187.TooltipTable:Destroy()
                v2187.TooltipTable = nil
            end

            for v2367, v2368 in v2187.Groupboxes do
                if v2368.Destroy then
                    v2368:Destroy()
                end
            end
            table.clear(v2187.Groupboxes)

            for v2369, v2370 in v2187.Tabboxes do
                if v2370.Destroy then
                    v2370:Destroy()
                end
            end
            table.clear(v2187.Tabboxes)

            for v2371, v2372 in v2187.DependencyGroupboxes do
                if v2372.Destroy then
                    v2372:Destroy()
                end
            end

            for v2373 = #v2187.SubTabs, 1, -1 do
                local v2374 = v2187.SubTabs[v2373]
                if v2374 and not v2374.Destroyed then
                    v2374:Destroy()
                end
            end
            table.clear(v2187.SubTabs)

            if v2166 then
                local v2375 = table.find(v2166.SubTabs, v2187)
                if v2375 then
                    table.remove(v2166.SubTabs, v2375)
                end

                if v2166.ActiveSubTab == v2187 then
                    v2166.ActiveSubTab = nil
                    v2166.Sides = {}

                    local v2376 = v2166.SubTabs[1]
                    if v2376 then
                        v2376:Show(true)
                    end

                    if v49.ActiveTab == v2166 then
                        v2166:UpdateTabInfo()
                    end
                end
            end

            if v2180 then
                v2180:Destroy()
            end

            if v2175 then
                for v2377, v2378 in v49.TabButtons do
                    if typeof(v2378) == "table" and v2378.Button == v2175 then
                        table.remove(v49.TabButtons, v2377)
                        break
                    end
                end

                v2175:Destroy()
            end

            v49.Tabs[v2174] = nil
        end

        --// Execution \\--
        if typeof(v2170) == "string" then
            v2187.TooltipTable = v49:AddTooltip(v2170, nil, v2175)
        end

        if not v2166 and not v49.ActiveTab then
            v2187:Show()
        end

        v2175.MouseEnter:Connect(function()
            v2187:Hover(true)
        end)
        v2175.MouseLeave:Connect(function()
            v2187:Hover(false)
        end)
        v2175.MouseButton1Click:Connect(function()
            v2187:Show()
        end)

        v49.Tabs[v2174] = v2187

        return v2187
    end

    function v2095:AddTab(...)
        return v2165(nil, ...)
    end

    function v2095:AddKeyTab(...)
        local v2381 = nil
        local v2382 = nil
        local v2383 = nil
        local v2384 = nil
        local v2385 = nil

        if select("#", ...) == 1 and typeof(...) == "table" then
            local v2386 = select(1, ...)
            v2381 = v2386.Name or "Tab"
            v2382 = v2386.Icon
            v2383 = v2386.Description
            v2384 = v2386.Tooltip
            v2385 = v2386.Order
        else
            v2381 = select(1, ...) or "Tab"
            v2382 = select(2, ...)
            v2383 = select(3, ...)
            v2385 = select(4, ...)
        end

        if not tonumber(v2385) then
            v2385 = #v2031:GetChildren()
        end

        v2382 = v2382 or "key"

        local v2387: TextButton
        local v2388
        local v2389
        local v2390

        local v2391

        v2382 = if v2382 == "key" then v428 else v49:GetCustomIcon(v2382)
        do
            v2387 = v354("TextButton", {
                BackgroundColor3 = "MainColor",
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, 40),
                Text = "",
                LayoutOrder = v2385,
                Parent = v2031,
            })
            v354("UICorner", {
                CornerRadius = UDim.new(0, v2018.CornerRadius),
                Parent = v2387,
            })

            if v2018.Indicator then
                v2388 = v354("Frame", {
                    AnchorPoint = Vector2.new(1, 0.5),
                    BackgroundColor3 = "AccentColor",
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0, -2, 0.5, 0),
                    Size = UDim2.fromOffset(v2018.IndicatorWidth, v2018.IndicatorHeight),
                    Parent = v2387,
                })

                v354("UICorner", {
                    CornerRadius = UDim.new(1, 0),
                    Parent = v2388,
                })
            end

            local v2392 = v354("Frame", {
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(1, 1),
                Parent = v2387,
            })
            local v2393 = v354("UIPadding", {
                PaddingBottom = UDim.new(0, v2041 and 6 or 11),
                PaddingLeft = UDim.new(0, v2041 and 6 or 12),
                PaddingRight = UDim.new(0, v2041 and 6 or 12),
                PaddingTop = UDim.new(0, v2041 and 6 or 11),
                Parent = v2392,
            })

            v2389 = v354("TextLabel", {
                BackgroundTransparency = 1,
                Position = UDim2.fromOffset(30, 0),
                Size = UDim2.new(1, -30, 1, 0),
                Text = v2381,
                TextSize = 16,
                TextTransparency = 0.5,
                TextXAlignment = Enum.TextXAlignment.Left,
                Visible = not v2041,
                Parent = v2392,
            })

            if v2382 then
                v2390 = v49:CreateIcon(v2382, {
                    ImageColor3 = v2382.Custom and "WhiteColor" or "AccentColor",
                    ImageTransparency = 0.5,
                    Size = UDim2.fromScale(1, 1),
                    SizeConstraint = v2041 and Enum.SizeConstraint.RelativeXY or Enum.SizeConstraint.RelativeYY,
                    Parent = v2392,
                })
            end

            table.insert(v49.TabButtons, {
                Label = v2389,
                Padding = v2393,
                Icon = v2390,
            })

            --// Tab Container \\--
            v2391 = v354("ScrollingFrame", {
                AutomaticCanvasSize = Enum.AutomaticSize.Y,
                BackgroundTransparency = 1,
                CanvasSize = UDim2.fromScale(0, 0),
                ScrollBarThickness = 0,
                Position = UDim2.fromScale(0, 0),
                Size = UDim2.fromScale(1, 1),
                Visible = false,
                Parent = v2032,
            })
            v354("UIListLayout", {
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                Padding = UDim.new(0, 8),
                VerticalAlignment = Enum.VerticalAlignment.Center,
                Parent = v2391,
            })
            v354("UIPadding", {
                PaddingLeft = UDim.new(0, 1),
                PaddingRight = UDim.new(0, 1),
                Parent = v2391,
            })
        end

        --// Tab Table \\--
        local v2394 = {
            Description = v2383,
            IsKeyTab = true,

            Tooltip = v2384,
            TooltipTable = nil,

            Elements = {},

            Window = v2095,
            Button = v2387,
            Container = v2391
        }

        function v2394:AddKeyBox(v2396)
            assert(typeof(v2396) == "function", "Callback must be a function")

            local v2397 = v354("Frame", {
                BackgroundTransparency = 1,
                Size = UDim2.new(0.75, 0, 0, 21),
                Parent = v2391,
            })

            local v2398 = v354("TextBox", {
                BackgroundColor3 = "MainColor",
                PlaceholderText = "Key",
                Size = UDim2.new(1, -71, 1, 0),
                TextSize = 14,
                TextXAlignment = Enum.TextXAlignment.Left,
                Parent = v2397,
            })
            v354("UIPadding", {
                PaddingLeft = UDim.new(0, 8),
                PaddingRight = UDim.new(0, 8),
                Parent = v2398,
            })
            local v2399 = v354("UIStroke", {
                Color = "OutlineColor",
                Parent = v2398,
            })
            table.insert(
                v49.Corners,
                v354("UICorner", {
                    CornerRadius = UDim.new(0, v49.CornerRadius / 2),
                    Parent = v2398,
                })
            )

            v2398.Focused:Connect(function()
                v49.Registry[v2399].Color = "AccentColor"
                v11:Create(v2399, v49.TweenInfo, {
                    Color = v49.Scheme.AccentColor,
                }):Play()
            end)

            v2398.FocusLost:Connect(function()
                v49.Registry[v2399].Color = "OutlineColor"
                v11:Create(v2399, v49.TweenInfo, {
                    Color = v49.Scheme.OutlineColor,
                }):Play()
            end)

            local v2400 = v354("TextButton", {
                AnchorPoint = Vector2.new(1, 0),
                BackgroundColor3 = "MainColor",
                Position = UDim2.fromScale(1, 0),
                Size = UDim2.new(0, 63, 1, 0),
                Text = "Execute",
                TextSize = 14,
                TextTransparency = 0.4,
                Parent = v2397,
            })
            v354("UIStroke", {
                Color = "OutlineColor",
                Parent = v2400,
            })
            table.insert(
                v49.Corners,
                v354("UICorner", {
                    CornerRadius = UDim.new(0, v49.CornerRadius / 2),
                    Parent = v2400,
                })
            )

            v2400.MouseEnter:Connect(function()
                v11:Create(v2400, v49.TweenInfo, {
                    TextTransparency = 0,
                }):Play()
            end)

            v2400.MouseLeave:Connect(function()
                v11:Create(v2400, v49.TweenInfo, {
                    TextTransparency = 0.4,
                }):Play()
            end)

            v2400.InputBegan:Connect(function(v2401)
                if not v75(v2401) then
                    return
                end

                if not v49:MouseIsOverFrame(v2400, v2401.Position) then
                    return
                end

                v2396(v2398.Text)
            end)
        end

        function v2394:Destroy()
            if v2391 then
                v2391:Destroy()
            end

            if v2387 then
                for v2403, v2404 in v49.TabButtons do
                    if typeof(v2404) == "table" and v2404.Button == v2387 then
                        table.remove(v49.TabButtons, v2403)
                        break
                    end
                end

                v2387:Destroy()
            end

            v49.Tabs[v2381] = nil
        end

        function v2394:SetOrder(v2406: number)
            v2385 = v2406
            v2387.LayoutOrder = v2385
        end

        function v2394:RefreshSides() end
        function v2394:Resize() end
        function v2394:UpdateCorners() end

        function v2394:Hover(v2411)
            if v49.ActiveTab == v2394 then
                return
            end

            v11:Create(v2389, v49.TweenInfo, {
                TextTransparency = v2411 and 0.25 or 0.5,
            }):Play()
            if v2390 then
                v373(v2390, { ImageTransparency = v2411 and 0.25 or 0.5 })
            end
        end

        function v2394:Show()
            if v49.ActiveTab == v2394 then
                return
            end

            if v49.ActiveTab then
                v49.ActiveTab:Hide()
            end

            v11:Create(v2387, v49.TweenInfo, {
                BackgroundTransparency = 0,
            }):Play()

            if v2388 then
                v11:Create(v2388, v49.TweenInfo, {
                    BackgroundTransparency = 0,
                }):Play()
            end

            v11:Create(v2389, v49.TweenInfo, {
                TextTransparency = 0,
            }):Play()

            if v2390 then
                v373(v2390, { ImageTransparency = 0 })
            end

            v49:PlayTabAnimation(v2394, true)

            if v2383 then
                v2095:ShowTabInfo(v2381, v2383)
            end

            v2394:RefreshSides()

            v49.ActiveTab = v2394

            if v49.Searching then
                v49:UpdateSearch(v49.SearchText)
            end
        end

        function v2394:Hide()
            v11:Create(v2387, v49.TweenInfo, {
                BackgroundTransparency = 1,
            }):Play()

            if v2388 then
                v11:Create(v2388, v49.TweenInfo, {
                    BackgroundTransparency = 1,
                }):Play()
            end

            v11:Create(v2389, v49.TweenInfo, {
                TextTransparency = 0.5,
            }):Play()

            if v2390 then
                v373(v2390, { ImageTransparency = 0.5 })
            end

            v49:PlayTabAnimation(v2394, false)
            v2095:HideTabInfo()

            v49.PreviousTab = v2394
            v49.ActiveTab = nil
        end

        function v2394:SetVisible(v2415: boolean)
            v2387.Visible = v2415

            if not v2415 and v49.ActiveTab == v2394 then
                v2394:Hide()
            end
        end

        function v2394:SetTooltip(v2417: string?)
            v2394.Tooltip = v2417

            if v2394.TooltipTable then
                v2394.TooltipTable:Destroy()
                v2394.TooltipTable = nil
            end

            if typeof(v2417) == "string" then
                v2394.TooltipTable = v49:AddTooltip(v2417, nil, v2387)
            end
        end

        --// Execution \\--
        if typeof(v2384) == "string" then
            v2394.TooltipTable = v49:AddTooltip(v2384, nil, v2387)
        end

        if not v49.ActiveTab then
            v2394:Show()
        end

        v2387.MouseEnter:Connect(function()
            v2394:Hover(true)
        end)
        v2387.MouseLeave:Connect(function()
            v2394:Hover(false)
        end)
        v2387.MouseButton1Click:Connect(v2394.Show)

        v2394.Container = v2391
        setmetatable(v2394, v896)

        v49.Tabs[v2381] = v2394

        return v2394
    end

    function v2095:AddCustomTab(...)
        local v2419 = nil
        local v2420 = nil
        local v2421 = nil
        local v2422 = nil
        local v2423 = nil

        if select("#", ...) == 1 and typeof(...) == "table" then
            local v2424 = select(1, ...)
            v2419 = v2424.Name or "Tab"
            v2420 = v2424.Icon
            v2421 = v2424.Description
            v2422 = v2424.Tooltip
            v2423 = v2424.Order
        else
            v2419 = select(1, ...) or "Tab"
            v2420 = select(2, ...)
            v2421 = select(3, ...)
            v2423 = select(4, ...)
        end

        if not tonumber(v2423) then
            v2423 = #v2031:GetChildren()
        end

        local v2425: TextButton
        local v2426
        local v2427
        local v2428

        local v2429

        v2420 = v49:GetCustomIcon(v2420)
        do
            v2425 = v354("TextButton", {
                BackgroundColor3 = "MainColor",
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, 40),
                Text = "",
                LayoutOrder = v2423,
                Parent = v2031,
            })
            v354("UICorner", {
                CornerRadius = UDim.new(0, v2018.CornerRadius),
                Parent = v2425,
            })

            if v2018.Indicator then
                v2426 = v354("Frame", {
                    AnchorPoint = Vector2.new(1, 0.5),
                    BackgroundColor3 = "AccentColor",
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0, -2, 0.5, 0),
                    Size = UDim2.fromOffset(v2018.IndicatorWidth, v2018.IndicatorHeight),
                    Parent = v2425,
                })

                v354("UICorner", {
                    CornerRadius = UDim.new(1, 0),
                    Parent = v2426,
                })
            end

            local v2430 = v354("Frame", {
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(1, 1),
                Parent = v2425,
            })
            local v2431 = v354("UIPadding", {
                PaddingBottom = UDim.new(0, v2041 and 6 or 11),
                PaddingLeft = UDim.new(0, v2041 and 6 or 12),
                PaddingRight = UDim.new(0, v2041 and 6 or 12),
                PaddingTop = UDim.new(0, v2041 and 6 or 11),
                Parent = v2430,
            })

            v2427 = v354("TextLabel", {
                BackgroundTransparency = 1,
                Position = UDim2.fromOffset(30, 0),
                Size = UDim2.new(1, -30, 1, 0),
                Text = v2419,
                TextSize = 16,
                TextTransparency = 0.5,
                TextXAlignment = Enum.TextXAlignment.Left,
                Visible = not v2041,
                Parent = v2430,
            })

            if v2420 then
                v2428 = v49:CreateIcon(v2420, {
                    ImageColor3 = v2420.Custom and "WhiteColor" or "AccentColor",
                    ImageTransparency = 0.5,
                    Size = UDim2.fromScale(1, 1),
                    SizeConstraint = v2041 and Enum.SizeConstraint.RelativeXY or Enum.SizeConstraint.RelativeYY,
                    Parent = v2430,
                })
            end

            table.insert(v49.TabButtons, {
                Label = v2427,
                Padding = v2431,
                Icon = v2428,
            })

            --// Tab Container \\--
            v2429 = v354("Frame", {
                BackgroundTransparency = 1,
                Position = UDim2.fromScale(0, 0),
                Size = UDim2.fromScale(1, 1),
                Visible = false,
                Parent = v2032,
            })
        end

        --// Tab Table \\--
        local v2432 = {
            Name = v2419,
            Description = v2421,
            IsCustomTab = true,

            Tooltip = v2422,
            TooltipTable = nil,

            Connections = {},
            Destroyed = false,

            Window = v2095,
            Button = v2425,
            Container = v2429,
            Sides = {},

            Groupboxes = {},
            Tabboxes = {},
            DependencyGroupboxes = {},
        }

        function v2432:RefreshSides() end
        function v2432:Resize() end
        function v2432:UpdateCorners() end

        function v2432:Hover(v2437)
            if v49.ActiveTab == v2432 then
                return
            end

            v11:Create(v2427, v49.TweenInfo, {
                TextTransparency = v2437 and 0.25 or 0.5,
            }):Play()
            if v2428 then
                v373(v2428, { ImageTransparency = v2437 and 0.25 or 0.5 })
            end
        end

        function v2432:Show()
            if v49.ActiveTab == v2432 then
                return
            end

            if v49.ActiveTab then
                v49.ActiveTab:Hide()
            end

            v11:Create(v2425, v49.TweenInfo, {
                BackgroundTransparency = 0,
            }):Play()

            if v2426 then
                v11:Create(v2426, v49.TweenInfo, {
                    BackgroundTransparency = 0,
                }):Play()
            end

            v11:Create(v2427, v49.TweenInfo, {
                TextTransparency = 0,
            }):Play()

            if v2428 then
                v373(v2428, { ImageTransparency = 0 })
            end

            v49:PlayTabAnimation(v2432, true)

            if v2421 then
                v2095:ShowTabInfo(v2419, v2421)
            end

            v49.ActiveTab = v2432

            if v49.Searching then
                v49:UpdateSearch(v49.SearchText)
            end
        end

        function v2432:Hide()
            v11:Create(v2425, v49.TweenInfo, {
                BackgroundTransparency = 1,
            }):Play()

            if v2426 then
                v11:Create(v2426, v49.TweenInfo, {
                    BackgroundTransparency = 1,
                }):Play()
            end

            v11:Create(v2427, v49.TweenInfo, {
                TextTransparency = 0.5,
            }):Play()

            if v2428 then
                v373(v2428, { ImageTransparency = 0.5 })
            end

            v49:PlayTabAnimation(v2432, false)
            v2095:HideTabInfo()

            v49.PreviousTab = v2432
            v49.ActiveTab = nil
        end

        function v2432:SetVisible(v2441: boolean)
            v2425.Visible = v2441

            if not v2441 and v49.ActiveTab == v2432 then
                v2432:Hide()
            end
        end

        function v2432:SetOrder(v2443: number)
            v2423 = v2443
            v2425.LayoutOrder = v2423
        end

        function v2432:SetTooltip(v2445: string?)
            v2432.Tooltip = v2445

            if v2432.TooltipTable then
                v2432.TooltipTable:Destroy()
                v2432.TooltipTable = nil
            end

            if typeof(v2445) == "string" then
                v2432.TooltipTable = v49:AddTooltip(v2445, nil, v2425)
            end
        end

        function v2432:Destroy()
            v2432.Destroyed = true

            if v2432.Connections then
                for v2447, v2448 in v2432.Connections do
                    v2448:Disconnect()
                end
            end

            if v2432.TooltipTable then
                v2432.TooltipTable:Destroy()
                v2432.TooltipTable = nil
            end

            if v49.ActiveTab == v2432 then
                v2432:Hide()
            end

            if v2429 then
                v2429:Destroy()
            end

            if v2425 then
                for v2449, v2450 in v49.TabButtons do
                    if typeof(v2450) == "table" and v2450.Button == v2425 then
                        table.remove(v49.TabButtons, v2449)
                        break
                    end
                end

                v2425:Destroy()
            end

            v49.Tabs[v2419] = nil
        end

        --// Execution \\--
        if typeof(v2422) == "string" then
            v2432.TooltipTable = v49:AddTooltip(v2422, nil, v2425)
        end

        if not v49.ActiveTab then
            v2432:Show()
        end

        table.insert(v2432.Connections, v2425.MouseEnter:Connect(function()
            v2432:Hover(true)
        end))
        table.insert(v2432.Connections, v2425.MouseLeave:Connect(function()
            v2432:Hover(false)
        end))
        table.insert(v2432.Connections, v2425.MouseButton1Click:Connect(v2432.Show))

        v49.Tabs[v2419] = v2432

        return v2429, v2432
    end

    function v2095:AddDialog(v2452, v2453)
        v2453 = v49:Validate(v2453, v50.Dialog)

        local v2454
        local v2455
        local v2456
        local v2457
        local v2458 = {}

        v2455 = v354("TextButton", {
            AutoButtonColor = false,
            BackgroundColor3 = "DarkColor",
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            Text = "",
            Active = false,
            ZIndex = 9000,
            Visible = true,
            Parent = v2020,
        })
        v11:Create(v2455, v49.TweenInfo, {
            BackgroundTransparency = 0.5,
        }):Play()

        v2454 = v354("TextButton", {
            AnchorPoint = Vector2.new(0.5, 0.5),
            BackgroundColor3 = "BackgroundColor",
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromOffset(300, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            Text = "",
            AutoButtonColor = false,
            ZIndex = 1,
            Parent = v2455,
        })
        table.insert(
            v49.Corners,
            v354("UICorner", {
                CornerRadius = UDim.new(0, v2014.CornerRadius),
                Parent = v2454,
            })
        )
        v49:AddOutline(v2454)

        local v2459 = v354("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            ZIndex = 2,
            Parent = v2454,
        })
        local v2460 = v354("UIScale", {
            Scale = 0.95,
            Parent = v2454,
        })
        v11:Create(v2460, v49.TweenInfo, {
            Scale = 1
        }):Play()
        local v2461 = v354("UIPadding", {
            PaddingBottom = UDim.new(0, 15),
            PaddingLeft = UDim.new(0, 15),
            PaddingRight = UDim.new(0, 15),
            PaddingTop = UDim.new(0, 15),
            Parent = v2459,
        })
        local v2462 = v354("UIListLayout", {
            Padding = UDim.new(0, 10),
            SortOrder = Enum.SortOrder.LayoutOrder,
            Parent = v2459,
        })

        local v2463 = v354("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            LayoutOrder = 1,
            ZIndex = 2,
            Parent = v2459,
        })
        v354("UIListLayout", {
            Padding = UDim.new(0, 6),
            SortOrder = Enum.SortOrder.LayoutOrder,
            Parent = v2463,
        })
        v354("UIPadding", {
            PaddingBottom = UDim.new(0, 5),
            Parent = v2463,
        })

        local v2464 = v354("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 20),
            AutomaticSize = Enum.AutomaticSize.Y,
            LayoutOrder = 1,
            ZIndex = 2,
            Parent = v2463,
        })
        v354("UIListLayout", {
            Padding = UDim.new(0, 6),
            FillDirection = Enum.FillDirection.Horizontal,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Parent = v2464,
        })

        if v2453.Icon then
            local v2465 = v49:GetCustomIcon(v2453.Icon)
            if v2465 then
                v49:CreateIcon(v2465, {
                    Size = UDim2.fromOffset(16, 16),
                    ImageColor3 = v2453.TitleColor or "FontColor",
                    LayoutOrder = 1,
                    ZIndex = 2,
                    Parent = v2464,
                })
            end
        end

        local v2466 = v354("TextLabel", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 18),
            AutomaticSize = Enum.AutomaticSize.Y,
            Text = v2453.Title,
            TextSize = 18,
            TextColor3 = v2453.TitleColor or "FontColor",
            TextXAlignment = Enum.TextXAlignment.Left,
            LayoutOrder = 2,
            ZIndex = 2,
            Parent = v2464,
        })

        local v2467 = v354("TextLabel", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 14),
            AutomaticSize = Enum.AutomaticSize.Y,
            Text = v2453.Description,
            TextSize = 14,
            TextTransparency = v2453.DescriptionColor and 0 or 0.2,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextColor3 = v2453.DescriptionColor or "FontColor",
            TextWrapped = true,
            LayoutOrder = 2,
            ZIndex = 2,
            Parent = v2463,
        })

        v2456 = v354("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            LayoutOrder = 4,
            ZIndex = 2,
            Parent = v2459,
        })
        local v2468 = v354("UIListLayout", {
            Padding = UDim.new(0, 8),
            SortOrder = Enum.SortOrder.LayoutOrder,
            Parent = v2456,
        })
        v354("UIPadding", {
            PaddingBottom = UDim.new(0, 5),
            Parent = v2456,
        })

        local v2469 = v354("Frame", {
            BackgroundColor3 = "OutlineColor",
            BackgroundTransparency = 0,
            BorderSizePixel = 0,
            Size = UDim2.new(1, 0, 0, 1),
            LayoutOrder = 5,
            ZIndex = 2,
            Parent = v2459,
        })

        v2457 = v354("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            LayoutOrder = 6,
            ZIndex = 2,
            Parent = v2459,
        })
        v354("UIListLayout", {
            Padding = UDim.new(0, 8),
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Right,
            Wraps = true,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Parent = v2457,
        })
        v354("UIPadding", {
            PaddingTop = UDim.new(0, 5),
            Parent = v2457,
        })

        local v2470 = {
            Destroyed = false,
            Elements = {},
            Container = v2456,
            OutsideClickDismiss = v2453.OutsideClickDismiss,
        }

        function v2470:Resize()
            local v2472 = (v2020.AbsoluteSize.X / v49.DPIScale) * 0.75
            local v2473 = 400

            local v2474 = 0
            local v2475 = 0
            local v2476 = false

            for v2477, v2478 in v2458 do
                v2476 = true
                v2475 = v2475 + 1
                v2474 = v2474 + v2478.Container.Size.X.Offset
            end

            local v2479 = v2473
            if v2476 then
                local v2480 = v2474 + ((v2475 - 1) * 8) + 30
                v2479 = math.max(v2473, math.min(v2480, v2472))
            end

            v2454.Size = UDim2.fromOffset(v2479, 0)

            local v2481, v2482 = v49:GetTextBounds(v2467.Text, v49.Scheme.Font, 14, v2479 - 30)
            v2467.Size = UDim2.new(1, 0, 0, v2482)

            local v2483 = false
            for v2484, v2485 in v2456:GetChildren() do
                if not v2485:IsA("UIListLayout") and not v2485:IsA("UIPadding") then
                    v2483 = true
                    break
                end
            end
            v2456.Visible = v2483

            v2457.Visible = v2476
            v2469.Visible = v2476
        end

        function v2470:SetTitle(v2487)
            v2466.Text = v2487
            v2470:Resize()
        end

        function v2470:SetDescription(v2489)
            v2467.Text = v2489
            v2470:Resize()
        end

        function v2470:Dismiss()
            if v2470.Destroyed then
                return
            end

            v2470.Destroyed = true

            if v49.ActiveDialog == v2470 then
                v49.ActiveDialog = nil
            end

            for v2491 = #v2470.Elements, 1, -1 do
                local v2492 = v2470.Elements[v2491]
                if v2492 and v2492.Destroy then
                    v2492:Destroy()
                end
            end
            table.clear(v2470.Elements)

            local v2493 = v11:Create(v2460, v49.TweenInfo, { Scale = 0.95 })
            v11:Create(v2455, v49.TweenInfo, { BackgroundTransparency = 1 }):Play()
            v2493:Play()

            task.delay(v49.TweenInfo.Time, function()
                v2455:Destroy()
            end)
            v49.Dialogues[v2452] = nil
        end

        v2455.MouseButton1Click:Connect(function()
            if v2453.OutsideClickDismiss then
                v2470:Dismiss()
            end
        end)

        function v2470:RemoveFooterButton(v2495)
            if v2458[v2495] then
                v2458[v2495].Container:Destroy()
                v2458[v2495] = nil
            end
        end

        function v2470:SetButtonDisabled(v2497, v2498)
            if v2458[v2497] and type(v2458[v2497].SetDisabled) == "function" then
                v2458[v2497]:SetDisabled(v2498)
            end
        end

        function v2470:SetButtonOrder(v2500, v2501)
            if v2458[v2500] and v2458[v2500].Container then
                v2458[v2500].Container.LayoutOrder = v2501
            end
        end

        function v2470:AddFooterButton(v2503, v2504)
            v2470:RemoveFooterButton(v2503)

            local v2505 = v2504.WaitTime or 0

            local v2506 = v354("Frame", {
                BackgroundTransparency = 1,
                Size = UDim2.fromOffset(0, 26),
                LayoutOrder = v2504.Order or 0,
                ZIndex = 2,
                Parent = v2457,
            })

            local v2507 = "MainColor"
            local v2508 = "OutlineColor"
            local v2509 = v2504.Variant or "Primary"

            if v2509 == "Primary" then
                v2507 = "FontColor"
                v2508 = "FontColor"
            elseif v2509 == "Secondary" then
                v2507 = "MainColor"
                v2508 = "OutlineColor"
            elseif v2509 == "Destructive" then
                v2507 = "DestructiveColor"
                v2508 = "DestructiveColor"
            elseif v2509 == "Ghost" then
                v2507 = "BackgroundColor"
                v2508 = "BackgroundColor"
            end

            local v2510 = v354("TextButton", {
                BackgroundColor3 = v2507,
                BorderColor3 = v2508,
                BackgroundTransparency = v2505 > 0 and 0.5 or 0,
                Size = UDim2.fromOffset(0, 26),
                Text = "",
                AutoButtonColor = false,
                ZIndex = 2,
                Parent = v2506,
            })
            v49:AddOutline(v2510)
            table.insert(
                v49.Corners,
                v354("UICorner", {
                    CornerRadius = UDim.new(0, v49.CornerRadius),
                    Parent = v2510
                })
            )

            local v2511 = v354("UIPadding", {
                PaddingLeft = UDim.new(0, 15),
                PaddingRight = UDim.new(0, 15),
                Parent = v2510,
            })

            local v2512 = v49.Scheme.FontColor
            if v2509 == "Primary" then
                v2512 = v49.Scheme.BackgroundColor
            elseif v2509 == "Destructive" then
                v2512 = Color3.new(1, 1, 1)
            end

            local v2513 = v354("TextLabel", {
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(1, 1),
                Text = v2504.Title or v2503,
                TextColor3 = v2512,
                TextTransparency = v2505 > 0 and 0.5 or 0,
                TextSize = 14,
                ZIndex = 2,
                Parent = v2510,
            })

            local v2514, v2515 = v49:GetTextBounds(v2513.Text, v49.Scheme.Font, 14, 250)
            v2506.Size = UDim2.fromOffset(v2514 + 30, 26)
            v2510.Size = UDim2.fromOffset(v2514 + 30, 26)

            local v2516
            if v2505 > 0 then
                v2516 = v354("Frame", {
                    BackgroundColor3 = "AccentColor",
                    BorderSizePixel = 0,
                    Position = UDim2.new(0, 0, 1, -2),
                    Size = UDim2.new(0, 0, 0, 2),
                    ZIndex = 2,
                    Parent = v2510,
                })
                table.insert(
                    v49.Corners,
                    v354("UICorner", {
                        CornerRadius = UDim.new(0, v49.CornerRadius),
                        Parent = v2516
                    })
                )
            end

            local v2517 = v2505 <= 0

            local v2518 = {
                Container = v2506,
                SetDisabled = function(v2519, v2520)
                    v2517 = not v2520
                    if v2520 then
                        v11:Create(v2510, v49.TweenInfo, { BackgroundTransparency = 0.5 }):Play()
                        v11:Create(v2513, v49.TweenInfo, { TextTransparency = 0.5 }):Play()
                    else
                        v11:Create(v2510, v49.TweenInfo, { BackgroundTransparency = 0 }):Play()
                        v11:Create(v2513, v49.TweenInfo, { TextTransparency = 0 }):Play()
                    end
                end
            }

            local v2521 = typeof(v2507) == "Color3" and v2507 or v49.Scheme[v2507]
            local v2522 = v2509 == "Ghost" and v49.Scheme.MainColor or v49:GetBetterColor(v2521, 10)

            v2510.MouseEnter:Connect(function()
                if not v2517 then return end
                v11:Create(v2510, v49.TweenInfo, {
                    BackgroundColor3 = v2522
                }):Play()
            end)
            v2510.MouseLeave:Connect(function()
                if not v2517 then return end
                v11:Create(v2510, v49.TweenInfo, {
                    BackgroundColor3 = v2521
                }):Play()
            end)

            v2510.MouseButton1Click:Connect(function()
                if not v2517 then return end
                if v2504.Callback then
                    v2504.Callback(v2470)
                end
                if v2453.AutoDismiss then
                    v2470:Dismiss()
                end
            end)

            if v2505 > 0 then
                v11:Create(v2516, TweenInfo.new(v2505, Enum.EasingStyle.Linear), {
                    Size = UDim2.new(1, 0, 0, 2)
                }):Play()

                task.delay(v2505, function()
                    v2518:SetDisabled(false)
                    if v2516 then
                        v11:Create(v2516, v49.TweenInfo, {
                            BackgroundTransparency = 1
                        }):Play()
                    end
                end)
            end

            v2458[v2503] = v2518
        end

        for v2523, v2524 in v2453.FooterButtons do
            if type(v2523) == "number" and v2524.Id then v2523 = v2524.Id end
            v2470:AddFooterButton(v2523, v2524)
        end

        setmetatable(v2470, v896)
        v49.Dialogues[v2452] = v2470

        v2470:Resize()

        v49.ActiveDialog = v2470
        return v2470
    end

    function v2095:Toggle(v2526: boolean?)
        if v2096 then
            return
        end

        if v49.ActiveLoading then
            if v2526 == true then
                return
            end

            if not v49.Toggled then
                return
            end
        end

        if typeof(v2526) == "boolean" then
            v49.Toggled = v2526
        else
            v49.Toggled = not v49.Toggled
        end

        if v49.Animations and v49.Animations.ToggleWindow == true then
            local v2527 = v49.Toggled
            v2096 = true

            local v2528 = v354("CanvasGroup", {
                BackgroundTransparency = 1,
                GroupTransparency = v2527 and 1 or 0,
                Name = "MainFade",
                Size = UDim2.fromScale(1, 1),
                ZIndex = v2020.ZIndex,
                Parent = v413,
            })

            v2020.Visible = true
            v2020.Parent = v2528

            task.spawn(function()
                v6.Heartbeat:Wait()
                v6.Heartbeat:Wait()

                v11:Create(v2528, v49.WindowAnimationInfo, { GroupTransparency = v2527 and 0 or 1 }):Play()
                task.wait(v49.WindowAnimationInfo.Time)

                v2096 = false
                if v49.Unloaded then
                    return
                end

                v2020.Visible = v49.Toggled
                v2020.Parent = v413
                v2528:Destroy()
            end)
        else
            v2020.Visible = v49.Toggled
        end

        if v2014.UnlockMouseWhileOpen then
            v415.Modal = v49.Toggled
        end

        if v49.Toggled and not v49.IsMobile then
            local v2529 = v49.ShowCursorBinding
            v49.OriginalMouseIconEnabled = v8.MouseIconEnabled

            pcall(function() v6:UnbindFromRenderStep(v2529) end)
            v6:BindToRenderStep(v2529, Enum.RenderPriority.Last.Value, function()
                v8.MouseIconEnabled = not v49.ShowCustomCursor

                v418.Position = UDim2.fromOffset(v17.X, v17.Y)
                v418.Visible = v49.ShowCustomCursor

                if v49.Unloaded == true or not (v49.Toggled and v413 and v413.Parent) then
                    v422()
                end
            end)
        elseif not v49.Toggled then
            v422()
            v868.Visible = false

            v817()
        end
    end

    function v49:Toggle(v2531: boolean?)
        return v2095:Toggle(v2531)
    end

    if v2014.EnableSidebarResize then
        local v2532 = (v2014.MinSidebarWidth + v2014.SidebarCompactWidth) * v2014.SidebarCollapseThreshold
        local v2533, v2534
        local v2535 = false
        local v2536

        local v2537 = v354("TextButton", {
            AnchorPoint = Vector2.new(0.5, 0),
            BackgroundTransparency = 1,
            Position = UDim2.fromScale(0.5, 0),
            Size = UDim2.new(0, 8, 1, 0),
            Text = "",
            Parent = v2021,
        })
        v2537.MouseEnter:Connect(function()
            v11:Create(v2021, v49.TweenInfo, {
                BackgroundColor3 = v49:GetLighterColor(v49.Scheme.OutlineColor),
            }):Play()
        end)
        v2537.MouseLeave:Connect(function()
            if v2535 then
                return
            end
            v11:Create(v2021, v49.TweenInfo, {
                BackgroundColor3 = v49.Scheme.OutlineColor,
            }):Play()
        end)

        v2537.InputBegan:Connect(function(v2538: InputObject)
            if not v75(v2538) then
                return
            end

            v49.CantDragForced = true

            v2533 = v2538.Position
            v2534 = v2095:GetSidebarWidth()
            v2535 = true

            v2536 = v2538.Changed:Connect(function()
                if v2538.UserInputState ~= Enum.UserInputState.End then
                    return
                end

                v49.CantDragForced = false
                v11:Create(v2021, v49.TweenInfo, {
                    BackgroundColor3 = v49.Scheme.OutlineColor,
                }):Play()

                v2535 = false
                if v2536 and v2536.Connected then
                    v2536:Disconnect()
                    v2536 = nil
                end
            end)
        end)

        v49:GiveSignal(v8.InputChanged:Connect(function(v2539: InputObject)
            if not v49.Toggled or not (v413 and v413.Parent) then
                v2535 = false
                if v2536 and v2536.Connected then
                    v2536:Disconnect()
                    v2536 = nil
                end

                return
            end

            if v2535 and v78(v2539) then
                local v2540 = v2539.Position - v2533
                local v2541 = v2534 + v2540.X

                if v2014.DisableCompactingSnap then
                    v2095:SetSidebarWidth(v2541)
                    return
                end

                if v2541 > v2532 then
                    v2095:SetSidebarWidth(math.max(v2541, v2014.MinSidebarWidth))
                else
                    v2095:SetSidebarWidth(v2014.SidebarCompactWidth)
                end
            end
        end))
    end

    v2095:SetAlwaysOnTop(v2014.AlwaysOnTop)
    if v2014.EnableCompacting and v2014.SidebarCompacted then
        v2095:SetSidebarWidth(v2014.SidebarCompactWidth)
    end
    if v2014.AutoShow and not v49.ActiveLoading then
        task.spawn(v49.Toggle)
    end

    if v49.IsMobile then
        local v2542 = v49:AddDraggableButton("Toggle", function()
            v49:Toggle()
        end, true)

        local v2543 = v49:AddDraggableButton("Lock", function(v2544)
            v49.CantDragForced = not v49.CantDragForced
            v2544:SetText(v49.CantDragForced and "Unlock" or "Lock")
        end, true)

        if v2014.MobileButtonsSide == "Right" then
            v2542.Button.AnchorPoint = Vector2.new(1, 0)
            v2542.Button.Position = UDim2.new(1, -6, 0, 6)

            v2543.Button.AnchorPoint = Vector2.new(1, 0)
            v2543.Button.Position = UDim2.new(1, -(v2542.Button.Size.X.Offset + 12), 0, 6)
        else
            v2542.Button.AnchorPoint = Vector2.new(0, 0)
            v2542.Button.Position = UDim2.fromOffset(6, 6)

            v2543.Button.AnchorPoint = Vector2.new(0, 0)
            v2543.Button.Position = UDim2.fromOffset(v2542.Button.Size.X.Offset + 12, 6)
        end

        if v2014.ShowMobileButtons == false then
            v2542.Button.Visible = false
            v2543.Button.Visible = false
        end
    end

    --// Execution \\--
    v49:GiveSignal(v2026:GetPropertyChangedSignal("Text"):Connect(function()
        v49:UpdateSearch(v2026.Text)
    end))

    v49:GiveSignal(v8.InputBegan:Connect(function(v2545: InputObject)
        if v49.Unloaded then
            return
        end

        if v2545.KeyCode == Enum.KeyCode.Escape then
            -- Releasing focus from a text input takes priority and never toggles the window --
            local v2546 = v8:GetFocusedTextBox()
            if v2546 then
                v2546:ReleaseFocus()
                return
            end

            -- Dismiss the topmost dialog before closing any open menu --
            if v49.ActiveDialog and v49.ActiveDialog.OutsideClickDismiss ~= false then
                v49.ActiveDialog:Dismiss()
                return
            end

            if v816 then
                v816:Close()
                return
            end

            return
        end

        if v8:GetFocusedTextBox() then
            return
        end

        if v2545.KeyCode == v49.ToggleKeybind then
            v49:Toggle()
        end
    end))

    v49:GiveSignal(v8.WindowFocused:Connect(function()
        v49.IsRobloxFocused = true
    end))
    v49:GiveSignal(v8.WindowFocusReleased:Connect(function()
        v49.IsRobloxFocused = false
    end))

    v2095.MainFrame = v2020
    v49.Window = v2095

    return v2095
end

function v49:CreateLoading(v2548)
    if v49.ActiveLoading then
        warn("Loading GUI already exists, you cannot create multiple Loading GUIs.")
        return v49.ActiveLoading
    end

    v2548 = v49:Validate(v2548, v50.Loading)

    local v2549 = {
        CurrentStep = v2548.CurrentStep,
        TotalSteps = v2548.TotalSteps,

        ShowSidebar = v2548.ShowSidebar,
        AutoResizeHeight = v2548.AutoResizeHeight,
        AlwaysOnTop = v2548.AlwaysOnTop,

        IsError = false,
        Destroyed = false,

        WindowWidth = v2548.WindowWidth,
        WindowHeight = v2548.WindowHeight,
        BaseWindowHeight = v2548.WindowHeight,
        WindowErrorHeight = v2548.WindowHeight,

        ContentWidth = v2548.ContentWidth,
        SidebarWidth = v2548.SidebarWidth,
    }

    --// ScreenGui \\--
    local v2550 = v354("ScreenGui", {
        Name = "ObsidianLoading",
        DisplayOrder = 999,
        ResetOnSpawn = false
    })
    v407(v2550)
    v2549.ScreenGui = v2550
    v410(v2550, v2548.AlwaysOnTop)

    v2550.DescendantRemoving:Connect(function(v2551)
        task.defer(function()
            if v2551.Parent and v2551:IsDescendantOf(v2550) then
                return
            end

            v49:RemoveFromRegistry(v2551)
        end)
    end)

    --// Main Frame \\--
    local v2552 = v354("TextButton", {
        Name = "Main",
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundColor3 = function()
            return v49:GetBetterColor(v49.Scheme.BackgroundColor, -1)
        end,
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(v2549.ShowSidebar and (v2549.ContentWidth + v2549.SidebarWidth) or v2549.WindowWidth, v2549.WindowHeight),
        ClipsDescendants = true,
        Text = "",
        AutoButtonColor = false,
        Parent = v2550,
    })
    v49:AddOutline(v2552)
    table.insert(v49.Corners, v354("UICorner", { CornerRadius = UDim.new(0, v49.CornerRadius), Parent = v2552 }))

    local v2553 = v354("UIScale", {
        Scale = v49.IsMobile and 0.8 or 1,
        Parent = v2552
    })
    table.insert(v49.Scales, v2553)
    v49.ScalesOffset[v2553] = v49.IsMobile and 0.2 or 0

    --// Layout Containers \\--
    local v2554 = v354("Frame", {
        Name = "Content",
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(0, 0),
        Size = UDim2.new(0, v2549.ContentWidth, 1, 0),
        Parent = v2552,
    })

    local v2555 = v354("Frame", {
        Name = "SideBar",
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(v2549.ContentWidth, 0),
        Size = UDim2.new(0, v2549.ShowSidebar and v2549.SidebarWidth or 0, 1, 0),
        ClipsDescendants = true,
        Visible = v2549.ShowSidebar,
        Parent = v2552,
    })
    local v2556 = v354("UICorner", { CornerRadius = UDim.new(0, v49.CornerRadius), Parent = v2555 })
    table.insert(v49.Corners, v2556)

    v49:AddOutline(v2555)

    local v2557 = v354("Frame", {
        BackgroundColor3 = "OutlineColor",
        BorderSizePixel = 0,
        Position = UDim2.fromOffset(0, 0),
        Size = UDim2.new(0, 1, 1, 0),
        Visible = v2549.ShowSidebar,
        Parent = v2555,
    })

    --// Top Bar \\--
    local v2558 = v354("Frame", {
        Name = "TopBar",
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 48),
        ZIndex = 2,
        Parent = v2554,
    })
    v49:MakeDraggable(v2552, v2558, true, true)

    local v2559 = v354("Frame", {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 1, 0),
        Parent = v2558,
    })
    v354("UIListLayout", {
        FillDirection = Enum.FillDirection.Horizontal,
        HorizontalAlignment = Enum.HorizontalAlignment.Left,
        VerticalAlignment = Enum.VerticalAlignment.Center,
        Padding = UDim.new(0, 6),
        Parent = v2559,
    })
    v354("UIPadding", {
        PaddingLeft = UDim.new(0, 12),
        Parent = v2559,
    })

    if v2548.Icon then
        v49:CreateIcon(v49:GetCustomIcon(v2548.Icon), {
            Size = v2548.IconSize,
            Parent = v2559,
        })
    else
        v354("TextLabel", {
            BackgroundTransparency = 1,
            Size = v2548.IconSize,
            Text = v2548.Title:sub(1, 1),
            TextScaled = true,
            Visible = false,
            Parent = v2559,
        })
    end

    local v2560 = v2548.Icon and (v2548.IconSize.X.Offset + 6) or 0
    local v2561 = math.max(0, (v2559.AbsoluteSize.X / v49.DPIScale) - v2560 - 12)
    local v2562 = math.min(
        v49:GetTextBounds(v2548.Title, v49.Scheme.Font, 20),
        v2561
    )
    local v2563 = v354("TextLabel", {
        BackgroundTransparency = 1,
        Size = UDim2.new(0, v2562, 1, 0),
        Text = v2548.Title,
        TextSize = 20,
        TextTruncate = Enum.TextTruncate.AtEnd,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
        Parent = v2559,
    })

    v49:MakeLine(v2554, {
        Position = UDim2.fromOffset(0, 48),
        Size = UDim2.new(1, 0, 0, 1),
    })

    --// Loading Content Elements \\--
    local v2564 = v354("Frame", {
        Name = "InnerContent",
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(0, 49),
        Size = UDim2.new(1, 0, 1, -49),
        Parent = v2554,
    })

    v354("UIListLayout", {
        FillDirection = Enum.FillDirection.Vertical,
        HorizontalAlignment = Enum.HorizontalAlignment.Center,
        VerticalAlignment = Enum.VerticalAlignment.Center,
        Padding = UDim.new(0, 12),
        Parent = v2564,
    })

    local v2565 = v354("Frame", {
        Name = "IconHolder",
        BackgroundTransparency = 1,
        Size = UDim2.fromOffset(64, 64),
        Parent = v2564,
    })

    local v2566 = v49:CreateIcon(v49:GetCustomIcon(v2548.LoadingIcon), {
        Name = "LoaderIcon",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(1, 1),
        ImageColor3 = v2548.LoadingIconColor or ((v2548.LoadingIcon == v50.Loading.LoadingIcon) and "AccentColor" or "WhiteColor"),
        Parent = v2565,
    })

    local v2567
    if v2548.LoadingIconTweenTime > 0 then
        v2567 = v11:Create(
            v2566,
            TweenInfo.new(v2548.LoadingIconTweenTime, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, -1),
            { Rotation = 360 }
        )
        v2567:Play()
    end

    local v2568 = v354("TextLabel", {
        BackgroundTransparency = 1,
        AutomaticSize = v2549.AutoResizeHeight and Enum.AutomaticSize.Y or Enum.AutomaticSize.XY,
        Size = v2549.AutoResizeHeight and UDim2.new(1, -60, 0, 0) or UDim2.fromOffset(0, 0),
        Text = "",
        TextSize = 18,
        TextWrapped = v2549.AutoResizeHeight,
        Parent = v2564,
    })

    local v2569 = v354("TextLabel", {
        BackgroundTransparency = 1,
        AutomaticSize = v2549.AutoResizeHeight and Enum.AutomaticSize.Y or Enum.AutomaticSize.XY,
        Size = v2549.AutoResizeHeight and UDim2.new(1, -60, 0, 0) or UDim2.fromOffset(0, 0),
        Text = "",
        TextSize = 14,
        TextTransparency = 0.5,
        TextWrapped = v2549.AutoResizeHeight,
        Parent = v2564,
    })

    --// Progress Bar \\--
    local v2570 = v354("Frame", {
        BackgroundColor3 = "MainColor",
        Size = UDim2.new(0.7, 0, 0, 15),
        Parent = v2564,
    })
    v49:AddOutline(v2570)
    table.insert(v49.Corners, v354("UICorner", { CornerRadius = UDim.new(0, v49.CornerRadius / 2), Parent = v2570 }))

    local v2571 = v354("Frame", {
        BackgroundColor3 = "AccentColor",
        BorderSizePixel = 0,
        Size = UDim2.fromScale(0, 1),
        Parent = v2570,
    })
    table.insert(v49.Corners, v354("UICorner", { CornerRadius = UDim.new(0, v49.CornerRadius / 2), Parent = v2571 }))

    local v2572 = v354("TextLabel", {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1),
        Text = "",
        TextSize = 14,
        ZIndex = 2,
        Parent = v2570,
    })
    v354("UIStroke", {
        ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual,
        Color = v63,
        LineJoinMode = Enum.LineJoinMode.Miter,
        Parent = v2572,
    })

    --// Sidebar Object \\--
    local v2573 = v354("ScrollingFrame", {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        CanvasSize = UDim2.new(0, 0, 0, 0),
        Size = UDim2.fromScale(1, 1),
        ScrollBarThickness = 2,
        ScrollBarImageColor3 = "OutlineColor",
        Parent = v2555,
    })
    local v2574 = v354("UIListLayout", {
        Padding = UDim.new(0, 8),
        SortOrder = Enum.SortOrder.LayoutOrder,
        Parent = v2573,
    })
    v354("UIPadding", {
        PaddingBottom = UDim.new(0, 12),
        PaddingLeft = UDim.new(0, 12),
        PaddingRight = UDim.new(0, 12),
        PaddingTop = UDim.new(0, 12),
        Parent = v2573,
    })

    local v2575 = {
        Elements = {},
        DependencyBoxes = {},
        Tabboxes = {},

        BoxHolder = v2573,
        Container = v2573,

        Resize = function(v2576)
            v2573.CanvasSize = UDim2.fromOffset(0, v2574.AbsoluteContentSize.Y + 24)
        end,
        Tab = {
            Elements = {},
            DependencyBoxes = {},
            DependencyGroupboxes = {},
            Tabboxes = {},
        },
    }

    v2574:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        v2575:Resize()
    end)

    setmetatable(v2575, v896)
    v2549.Sidebar = v2575

    --// Error Frame \\--
    local v2577 = v354("Frame", {
        Name = "Error",
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(0, 49),
        Size = UDim2.new(1, 0, 1, -49),
        ClipsDescendants = true,
        Visible = false,
        Parent = v2554,
    })

    local v2578 = v354("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(15, 15),
        Size = UDim2.new(1, -30, 0, 18),
        Text = "Error",
        TextColor3 = "RedColor",
        TextSize = 18,
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = v2577,
    })

    local v2579 = v354("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(15, 39),
        Size = UDim2.new(1, -30, 1, -90),
        Text = "Error Message",
        TextSize = 14,
        TextTransparency = 0.2,
        TextWrapped = true,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Top,
        Parent = v2577,
    })

    local v2580 = v354("Frame", {
        BackgroundColor3 = "OutlineColor",
        BackgroundTransparency = 0,
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.new(0.5, 0, 1, -48),
        Size = UDim2.new(1, -30, 0, 1),
        Visible = false,
        Parent = v2577,
    })

    local v2581 = v354("Frame", {
        AnchorPoint = Vector2.new(0.5, 1),
        BackgroundTransparency = 1,
        Position = UDim2.new(0.5, 0, 1, 0),
        Size = UDim2.new(1, 0, 0, 42),
        Visible = false,
        Parent = v2577,
    })
    v354("UIListLayout", {
        Padding = UDim.new(0, 8),
        FillDirection = Enum.FillDirection.Horizontal,
        HorizontalAlignment = Enum.HorizontalAlignment.Right,
        VerticalAlignment = Enum.VerticalAlignment.Center,
        SortOrder = Enum.SortOrder.LayoutOrder,
        Parent = v2581,
    })
    v354("UIPadding", {
        PaddingTop = UDim.new(0, 5),
        PaddingBottom = UDim.new(0, 15),
        PaddingRight = UDim.new(0, 15),
        Parent = v2581,
    })

    function v2549:UpdateLayout()
        if v2549.IsError then
            v2549:RecalculateErrorHeight()
        end

        local v2583 = v2549.ShowSidebar
        local v2584 = v2583 and (v2549.ContentWidth + v2549.SidebarWidth) or v2549.WindowWidth
        local v2585 = v2549.IsError and v2549.WindowErrorHeight or v2549.WindowHeight

        if v2583 then
            v2555.Visible = true
            v2557.Visible = true
        end

        v11:Create(v2552, v49.TweenInfo, { Size = UDim2.fromOffset(v2584, v2585) }):Play()
        v11:Create(v2555, v49.TweenInfo, { Position = UDim2.fromOffset(v2549.ContentWidth, 0), Size = UDim2.new(0, v2583 and v2549.SidebarWidth or 0, 1, 0) }):Play()
        v11:Create(v2554, v49.TweenInfo, { Size = UDim2.new(0, v2583 and v2549.ContentWidth or v2549.WindowWidth, 1, 0) }):Play()

        if not v2583 then
            task.delay(v49.TweenInfo.Time, function()
                if not v2549.ShowSidebar then
                    v2555.Visible = false
                    v2557.Visible = false
                end
            end)
        end
    end

    --// Content Page \\--
    function v2549:RecalculateLoadingHeight()
        if not v2549.AutoResizeHeight then
            return
        end

        local v2587 =
              49 -- TopBar
            + 48 -- Padding
            + v2564.UIListLayout.AbsoluteContentSize.Y

        v2549.WindowHeight = math.max(v2549.BaseWindowHeight, v2587)
    end

    function v2549:SetMessage(v2589)
        v2568.Text = v2589

        if v2549.AutoResizeHeight then
            v2549:RecalculateLoadingHeight()
            v2549:UpdateLayout()
        end
    end

    function v2549:SetDescription(v2591)
        v2569.Text = v2591

        if v2549.AutoResizeHeight then
            v2549:RecalculateLoadingHeight()
            v2549:UpdateLayout()
        end
    end

    function v2549:SetLoadingIcon(v2593)
        local v2594 = v49:GetCustomIcon(v2593)
        assert(v2594, "Image must be a valid Roblox asset or a valid URL or a valid lucide icon.")

        local v2595 = v49:ApplyIcon(v2566, v2594)
        if v2595 ~= v2566 then
            v2566 = v2595
            v2549:SetLoadingIconTweenTime(v2548.LoadingIconTweenTime)
        end
    end

    function v2549:SetLoadingIconTweenTime(v2597)
        v2548.LoadingIconTweenTime = v2597

        if v2567 then
            v99(v2567, true)
            v2567 = nil
        end

        if v2597 > 0 then
            v2567 = v11:Create(
                v2566,
                TweenInfo.new(v2597, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, -1),
                { Rotation = 360 }
            )
            v2567:Play()
        else
            v2566.Rotation = 0
        end
    end

    function v2549:SetLoadingIconColor(v2599)
        v370(v2566, { ImageColor3 = v2599 })
    end

    function v2549:SetCurrentStep(v2601)
        v2549.CurrentStep = math.clamp(v2601, 0, v2549.TotalSteps)

        local v2602 = v2549.CurrentStep / v2549.TotalSteps
        v11:Create(v2571, v49.TweenInfo, { Size = UDim2.fromScale(v2602, 1) }):Play()

        v2572.Text = string.format("%d/%d", v2549.CurrentStep, v2549.TotalSteps)
    end

    function v2549:SetTotalSteps(v2604)
        v2549.TotalSteps = v2604
        v2549:SetCurrentStep(v2549.CurrentStep)
    end

    --// Size \\--
    function v2549:SetWindowHeight(v2606)
        v2549.WindowHeight = v2606
        v2549:UpdateLayout()
    end

    function v2549:SetWindowWidth(v2608)
        v2549.WindowWidth = v2608
        v2549:UpdateLayout()
    end

    function v2549:SetContentWidth(v2610)
        v2549.ContentWidth = v2610
        v2549:UpdateLayout()
    end

    function v2549:SetSidebarWidth(v2612)
        v2549.SidebarWidth = v2612
        v2549:UpdateLayout()
    end

    --// Sidebar \\--
    function v2549:ShowSidebarPage(v2614)
        v2549.ShowSidebar = v2614
        v2549:UpdateLayout()
    end

    --// Error Page \\--
    function v2549:ShowErrorPage(v2616)
        v2549.IsError = v2616
        v2564.Visible = not v2616
        v2577.Visible = v2616

        if v2549.ShowSidebar then
            v2549:ShowSidebarPage(not v2616)
        else
            v2549:UpdateLayout()
        end
    end

    function v2549:RecalculateErrorHeight()
        local v2618 = (v2549.ShowSidebar and v2549.ContentWidth or v2549.WindowWidth) - 30
        local v2619, v2620 = v49:GetTextBounds(v2579.Text, v49.Scheme.Font, 14, v2618)

        v2579.Size = UDim2.new(1, -30, 0, v2620)

        local v2621 = v2581.Visible
        local v2622 =
              49                        -- TopBar
            + 15                        -- Padding Top
            + 18                        -- Title Height
            + 6                         -- Padding between Title and Label
            + v2620                    -- Label Height
            + 15                        -- Padding between Label and Buttons
            + (v2621 and 48 or 0)  -- Buttons Area

        v2549.WindowErrorHeight = v2622 -- math.max(Loading.WindowHeight, RequiredHeight)
    end

    function v2549:SetErrorMessage(v2624)
        v2579.Text = v2624
        v2549:UpdateLayout()
    end

    function v2549:SetErrorButtons(v2626)
        assert(typeof(v2626) == "table", "Buttons must be a table")

        for v2627, v2628 in v2581:GetChildren() do
            if v2628:IsA("Frame") then
                v2628:Destroy()
            end
        end

        local v2629 = v87(v2626) > 0
        v2581.Visible = v2629
        v2580.Visible = v2629

        for v2630, v2631 in v2626 do
            local v2632 = v354("Frame", {
                BackgroundTransparency = 1,
                Size = UDim2.fromOffset(0, 26),
                Parent = v2581,
            })

            local v2633 = "MainColor"
            local v2634 = "OutlineColor"
            local v2635 = v2631.Variant or "Primary"

            if v2635 == "Primary" then
                v2633 = "FontColor"
                v2634 = "FontColor"
            elseif v2635 == "Secondary" then
                v2633 = "MainColor"
                v2634 = "OutlineColor"
            elseif v2635 == "Destructive" then
                v2633 = "DestructiveColor"
                v2634 = "DestructiveColor"
            elseif v2635 == "Ghost" then
                v2633 = "BackgroundColor"
                v2634 = "BackgroundColor"
            end

            local v2636 = v354("TextButton", {
                BackgroundColor3 = v2633,
                BorderColor3 = v2634,
                Size = UDim2.fromOffset(0, 26),
                Text = "",
                AutoButtonColor = false,
                Parent = v2632,
            })
            v49:AddOutline(v2636)
            table.insert(
                v49.Corners,
                v354("UICorner", {
                    CornerRadius = UDim.new(0, v49.CornerRadius),
                    Parent = v2636
                })
            )

            v354("UIPadding", {
                PaddingLeft = UDim.new(0, 15),
                PaddingRight = UDim.new(0, 15),
                Parent = v2636,
            })

            local v2637 = v49.Scheme.FontColor
            if v2635 == "Primary" then
                v2637 = v49.Scheme.BackgroundColor
            elseif v2635 == "Destructive" then
                v2637 = Color3.new(1, 1, 1)
            end

            local v2638 = v354("TextLabel", {
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(1, 1),
                Text = v2631.Title or v2630,
                TextColor3 = v2637,
                TextSize = 14,
                Parent = v2636,
            })

            local v2639, v2640 = v49:GetTextBounds(v2638.Text, v49.Scheme.Font, 14, 250)
            v2632.Size = UDim2.fromOffset(v2639 + 30, 26)
            v2636.Size = UDim2.fromOffset(v2639 + 30, 26)

            local v2641 = typeof(v2633) == "Color3" and v2633 or v49.Scheme[v2633]
            local v2642 = v2635 == "Ghost" and v49.Scheme.MainColor or v49:GetBetterColor(v2641, 10)

            v2636.MouseEnter:Connect(function()
                v11:Create(v2636, v49.TweenInfo, {
                    BackgroundColor3 = v2642
                }):Play()
            end)
            v2636.MouseLeave:Connect(function()
                v11:Create(v2636, v49.TweenInfo, {
                    BackgroundColor3 = v2641
                }):Play()
            end)

            v2636.MouseButton1Click:Connect(function()
                if v2631.Callback then
                    v2631.Callback(v2549)
                end
            end)
        end

        v2549:UpdateLayout()
    end

    --// Destroy/Continue \\--
    function v2549:Destroy()
        if v2567 then
            v99(v2567, true)
            v2567 = nil
        end

        v2550:Destroy()
        v2549.Destroyed = true
        v49.ActiveLoading = nil

        if v49.Toggle and v49.Toggled == false and v49.Unloaded ~= true then
            v49:Toggle(true)
        end
    end

    v2549.Continue = v2549.Destroy;

    if v49.Toggle and v49.Toggled and v49.Unloaded ~= true then
        v49:Toggle(false)
    end

    v2549:SetCurrentStep(v2549.CurrentStep)

    v49.ActiveLoading = v2549
    return v2549
end

local function v2644()
    if v49.Unloaded then
        return
    end

    local v2645, v2646 = v148(), v148(true)
    for v2647, v2648 in v21 do
        if v2648.Type == "Dropdown" and v2648.SpecialType == "Player" then
            v2648:SetValues(v2648.ExcludeLocalPlayer and v2646 or v2645)
        end
    end
end

local function v2649()
    if v49.Unloaded then
        return
    end

    local v2650 = v154()
    for v2651, v2652 in v21 do
        if v2652.Type == "Dropdown" and v2652.SpecialType == "Team" then
            v2652:SetValues(v2650)
        end
    end
end

v49:GiveSignal(v5.PlayerAdded:Connect(v2644))
v49:GiveSignal(v5.PlayerRemoving:Connect(v2644))

v49:GiveSignal(v10.ChildAdded:Connect(v2649))
v49:GiveSignal(v10.ChildRemoved:Connect(v2649))

function v49:Unload()
    v49.Unloaded = true

    --// Disconnect connections
    for v2654 = #v49.Signals, 1, -1 do
        local v2655 = table.remove(v49.Signals, v2654)

        if v2655 and v2655.Connected then
            v2655:Disconnect()
        end
    end

    --// Run Unload Callbacks
    for v2656 = 1, #v49.UnloadSignals do
        local v2657 = table.remove(v49.UnloadSignals, 1)

        if v2657 then
            v49:SafeCallback(v2657)
        end
    end

    --// Destroy elements
    for v2658 = #v49.Tabs, 1, -1 do
        local v2659 = table.remove(v49.Tabs, v2658)

        if v2659 and v2659.Destroy then
            v49:SafeCallback(v2659.Destroy, v2659)
        end
    end

    for v2660 = #v22, 1, -1 do
        local v2661 = table.remove(v22, v2660)

        if v2661 and v2661.Destroy then
            v49:SafeCallback(v2661.Destroy, v2661)
        end
    end

    if v49.ActiveLoading then
        v49.ActiveLoading:Destroy()
    end

    if v49.KeybindMenu then
        v49.KeybindMenu:Destroy()
    end

    if v413 then
        v413:Destroy()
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

    table.clear(v640)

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
local function v2662()
    local v2663 = (v1 or clonereference or function(v2664: any)
        return v2664
    end)
    local v2665 = (clonefunction or copyfunction or function(v2666) 
        return v2666 
    end)

    local v2667: HttpService = v2663(game:GetService("HttpService"))

    local v2668, v2669, v2670 = isfolder, isfile, listfiles
    local v2671, v2672, v2673 = v2665(v2668), v2665(v2669), v2665(v2670)
    local v2674, v2675 = pcall(function() return v2671("test" .. tostring(math.random(1000000, 9999999))) end)

    if v2674 == false or typeof(v2675) ~= "boolean" then
        v2668 = function(v2676)
            local v2677, v2678 = pcall(v2671, v2676)
            return (if v2677 then v2678 else false)
        end

        v2669 = function(v2679)
            local v2680, v2681 = pcall(v2672, v2679)
            return (if v2680 then v2681 else false)
        end

        v2670 = function(v2682)
            local v2683, v2684 = pcall(v2673, v2682)
            return (if v2683 then v2684 else {})
        end
    end

    local v2685 = 4.5 
    local v2686 = 0.03928 
    local v2687 = 12.92 
    local v2688 = 0.055 
    local v2689 = 1.055 
    local v2690 = 2.4 
    local v2691,
          v2692,
          v2693 = 0.2126, 0.7152, 0.0722 
    local v2694 = 0.05 

    local v2695 = { "FontColor", "MainColor", "AccentColor", "BackgroundColor", "OutlineColor" }

    local v2696 = {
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

    function v2696:SetLibrary(v2698)
        v2696.Library = v2698
    end

    local function v2699(v2700: string)
        return v2700:match("^%s*(.-)%s*$")
    end

    local function v2701(v2702: string): boolean
        return if typeof(v2702) == "string" then v2699(v2702) == "" else true
    end

    local function v2703(v2704: string): boolean
        return typeof(v2704) == "string" and (
            v2699(v2704) ~= "" and 
            not v2704:match("^%s*$") and 
            not v2704:find('[<>:"|%?%*%z]')
        )
    end

    local function v2705(v2706: number): number
        if v2706 <= v2686 then
            return v2706 / v2687
        end

        return ((v2706 + v2688) / v2689) ^ v2690
    end

    local function v2707(v2708: Color3): number
        local v2709 = v2705(v2708.R)
        local v2710 = v2705(v2708.G)
        local v2711 = v2705(v2708.B)

        return v2691 * v2709 + v2692 * v2710 + v2693 * v2711
    end

    local function v2712(v2713: Color3, v2714: Color3): number
        local v2715 = v2707(v2713)
        local v2716 = v2707(v2714)

        local v2717 = math.max(v2715, v2716)
        local v2718 = math.min(v2715, v2716)

        return (v2717 + v2694) / (v2718 + v2694)
    end

    local function v2719(v2720: any): boolean
        if typeof(v2720) ~= "table" then
            return false
        end

        for v2721, v2722 in v2695 do
            if typeof(v2720[v2722]) ~= "string" then
                return false
            end
        end

        return true
    end

    local function v2723(v2724: string): {string}
    	local v2725 = {}
    	local v2726 = ""

    	for v2727 in string.gmatch(v2724, "[^/]+") do
    		v2726 = if v2726 == "" then v2727 else (v2726 .. "/" .. v2727)
    		table.insert(v2725, v2726)
    	end

    	return v2725
    end

    local function v2728(): false | string
        if v2701(v2696.Folder) then
            return false
        end

        return string.format("%s/themes", v2696.Folder)
    end

    local v2729 = v2728

    local function v2730(v2731: string): false | string
        local v2732 = v2729()
        return if v2732 == false then false else string.format("%s/%s.json", v2732, v2731)
    end

    local function v2733(v2734: string, v2735: boolean): boolean
        if v2696.BuiltInThemes[v2734] then
            return true
        end

        local v2736 = v2730(v2734)
        return if v2736 == false then false else v2669(v2736)
    end

    local function v2737(): false | string
        local v2738 = v2729()
        return if v2738 == false then false else string.format("%s/default.txt", v2738)
    end

    function v2696:GetPaths(): {string}
        local v2740 = v2728()
        return if v2740 == false then {} else v2723(v2740)
    end

    function v2696:BuildFolderTree(v2742: boolean?)
        local v2743 = v2696:GetPaths()
        if #v2743 == 0 then
            return false
        end

        if v2742 == true then
            if v2668(v2743[1]) then
                return true
            end
        end

        for v2744, v2745 in v2743 do
            if v2668(v2745) then continue end
            
            makefolder(v2745)
        end

        return true
    end

    function v2696:CheckFolderTree()
        return v2696:BuildFolderTree(true)
    end

    function v2696:SetFolder(v2748: string)
        assert(v2703(v2748), "Invalid path provided")

        v2696.Folder = v2748
        v2696:BuildFolderTree()
    end

    function v2696:ReloadCustomThemes()
        local v2750 = v2729()
        if v2750 == false then
            return {}
        end

        pcall(makefolder, v2750)
        local v2751, v2752 = pcall(v2670, v2750)
        if not (v2751 and typeof(v2752) == "table") then
            v2696.Library:Notify(string.format("Failed to load theme list: %s", tostring(v2752)))
            return {}
        end

        local v2753 = {}
        for v2754, v2755 in v2752 do
            local v2756 = v2755:match("(.+)%..+$")
            if not v2756 then continue end

            local v2757 = v2756:gsub("\\", "/"):find("/[^/]*$")
            local v2758 = v2757 and v2756:sub(v2757 + 1) or v2756
            if not v2758 or v2758 == "default" then continue end

            table.insert(v2753, v2758)
        end

        return v2753
    end

    function v2696:GetCustomTheme(v2760: string): any
        if v2701(v2760) then
            return nil
        end

        local v2761 = v2730(v2760)
        if v2761 == false or not v2669(v2761) then
            return nil
        end

        local v2762, v2763 = pcall(readfile, v2761)
        if not v2762 then
            return nil
        end

        local v2764, v2765 = pcall(v2667.JSONDecode, v2667, v2763)
        if not v2764 or typeof(v2765) ~= "table" then
            return nil
        end

        return v2765
    end

    local function v2766(): {[string]: any}
        local v2767 = v2696.Library
        local v2768 = {
            FontFace = v2767.Options.FontFace.Value,
            BackgroundImage = v2767.Options.BackgroundImage.Value
        }

        for v2769, v2770 in v2695 do
            v2768[v2770] = v2767.Options[v2770].Value:ToHex()
        end

        return v2768
    end

    function v2696:SaveCustomTheme(v2772: string): any
        if v2701(v2772) then
            return false, "Invalid theme name provided"
        end

        if string.lower(v2772) == "default" then
            return false, "Invalid theme name provided"
        end

        local v2773 = v2730(v2772)
        if v2773 == false then
            return false, "Invalid theme name provided"
        end

        v2696:CheckFolderTree()

        local v2774, v2775, v2776 = v2696:SaveJSON()
        if not v2775 then
            return false, v2776
        end

        local v2777, v2778 = pcall(writefile, v2773, v2774)
        if not v2777 then
            return false, "Failed to write theme file: " .. tostring(v2778)
        end

        return true
    end

    function v2696:Delete(v2780: string): (boolean | string?)
        if v2701(v2780) then
            return false, "No theme is selected"
        end

        local v2781 = v2730(v2780)
        if v2781 == false or not v2669(v2781) then
            return false, "Theme file does not exist"
        end

        local v2782, v2783 = pcall(delfile, v2781)
        if not v2782 then
            return false, "Failed to delete theme file: " .. tostring(v2783)
        end

        if v2780 == v2696.DefaultThemeName then
            v2696:DeleteDefaultTheme()
        end

        return true
    end

    function v2696:GetDefaultTheme(): (string, boolean, string?)
        v2696:CheckFolderTree()

        local v2785 = v2737()
        if v2785 == false then
            return "none", false, "Invalid path provided"
        end

        if not v2669(v2785) then
            return "none", false, "Default theme is not set"
        end

        local v2786, v2787 = pcall(readfile, v2785)
        if not (v2786 and typeof(v2787) == "string") then
            return "none", false, v2787
        end

        local v2788 = v2733(v2787, true)
        if not v2788 then
            return "none", false, "Theme file not found"
        end

        v2696.DefaultThemeName = v2787
        return v2787, true
    end

    function v2696:SetDefaultTheme(v2790: any)
        assert(v2696.Library, "Library is not set, call ThemeManager:SetLibrary(Library) first.")
        assert(not v2696.AppliedToTab, "Cannot set default theme after applying ThemeManager to a tab!")

        local v2791 = v2696.Library
        local v2792 = v2696.BuiltInThemes["Default"][2]

        local v2793 = {}
        local v2794 = {}

        for v2795, v2796 in v2695 do
            local v2797 = v2790[v2796]
            local v2798 = typeof(v2797)
            
            if v2798 == "Color3" then
                v2793[v2796] = v2797
                v2794[v2796] = string.format("#%s", v2797:ToHex())

            elseif v2798 == "string" then
                v2793[v2796] = Color3.fromHex(v2797)
                v2794[v2796] = if v2797:sub(1, 1) == "#" then v2797 else string.format("#%s", v2797)
            
            else
                local v2799 = v2792[v2796]
                v2793[v2796] = Color3.fromHex(v2799)
                v2794[v2796] = v2799
            end
        end

        local v2800 = v2790["FontFace"]
        local v2801 = typeof(v2800)
        
        if v2801 == "EnumItem" then
            v2793.Font = Font.fromEnum(v2800)
            v2794.FontFace = v2800.Name

        elseif v2801 == "string" then
            v2793.Font = Font.fromEnum(Enum.Font[v2800] :: Enum.Font)
            v2794.FontFace = v2800
        
        else
            v2793.Font = Font.fromEnum(Enum.Font.Code)
            v2794.FontFace = "Code"
        end

        for v2802, v2803 in { "RedColor", "DestructiveColor", "DarkColor", "WhiteColor" } do
            v2793[v2803] = v2791.Scheme[v2803]
        end

        v2791.Scheme = v2793
        v2696.BuiltInThemes["Default"] = { 1, v2794 }

        v2791:UpdateColorsUsingRegistry()
    end

    function v2696:SaveDefault(v2805: string): (boolean, string?)
        if v2701(v2805) then
            return false, "No theme is selected"
        end

        v2696:CheckFolderTree()

        local v2806 = v2737()
        if v2806 == false then
            return false, "Invalid path provided"
        end

        if not v2733(v2805, true) then
            return false, "Theme does not exist"
        end

        local v2807, v2808 = pcall(writefile, v2806, v2805)
        if not v2807 then
            return false, v2808
        end

        v2696.DefaultThemeName = v2805
        return true
    end

    function v2696:LoadDefault()
        local v2810, v2811, v2812 = v2696:GetDefaultTheme()
        if not v2811 or v2812 then
            if v2812 ~= "Default theme is not set" then
                v2696.Library:Notify(string.format("Failed to apply default theme: %s", v2812))
            end

            return
        end

        if not v2696:GetCustomTheme(v2810) then
            v2696.Library.Options.ThemeManager_ThemeList:SetValue(v2810)
            return
        end

        local v2813, v2814 = v2696:ApplyTheme(v2810)
        if not v2813 then
            v2696.Library:Notify(string.format("Failed to apply default theme: %s", v2814))
            return
        end

        v2696.Library:Notify(string.format("Successfully applied default theme %q", v2810))
    end

    function v2696:DeleteDefaultTheme(): (boolean, string?)
        v2696:CheckFolderTree()

        local v2816 = v2737()
        if v2816 == false then
            return false, "Invalid path provided"
        end

        if not v2669(v2816) then
            return false, "Default theme is not set"
        end

        local v2817, v2818 = pcall(delfile, v2816)
        if not v2817 then
            return false, v2818
        end

        v2696.DefaultThemeName = nil
        return true
    end

    function v2696:GetContrastReport(): { Ratio: number, PairName: string, Passes: boolean }
        local v2820 = v2696.Library
        local v2821 = v2820.Options.FontColor
        local v2822 = v2820.Options.BackgroundColor
        local v2823 = v2820.Options.MainColor

        if not (v2821 and v2822 and v2823) then
            return { Ratio = math.huge, PairName = "", Passes = true }
        end

        local v2824 = v2821.Value
        local v2825 = {
            { Name = "font color vs. background color", Color = v2822.Value },
            { Name = "font color vs. main color", Color = v2823.Value },
        }

        local v2826, v2827 = math.huge, ""
        for v2828, v2829 in v2825 do
            local v2830 = v2712(v2824, v2829.Color)
            if v2830 < v2826 then
                v2826 = v2830
                v2827 = v2829.Name
            end
        end

        return {
            Ratio = v2826,
            PairName = v2827,
            Passes = v2826 >= v2685,
        }
    end

    function v2696:UpdateContrastWarning()
        local v2832 = v2696.ContrastLabel
        if not v2832 or v2832.Destroyed then
            return
        end

        local v2833 = v2696.Library
        local v2834 = v2696:GetContrastReport()
        local v2835 = v2832.TextLabel

        if not v2833.Registry[v2835] then
            v2833:AddToRegistry(v2835, {})
        end

        if v2834.Passes then
            v2832:SetText(string.format("Contrast check: good (%.1f:1)", v2834.Ratio))

            v2835.TextColor3 = v2833.Scheme.FontColor
            v2833.Registry[v2835].TextColor3 = "FontColor"
        else
            v2832:SetText(string.format(
                "Low contrast (%.1f:1) between %s. Aim for at least %.1f:1 so text stays readable.",
                v2834.Ratio, v2834.PairName, v2685
            ))

            v2835.TextColor3 = v2833.Scheme.RedColor
            v2833.Registry[v2835].TextColor3 = "RedColor"

            if not v2696.ContrastWasPoor then
                v2833:Notify({
                    Title = "Low contrast theme",
                    Description = string.format(
                        "Your %s has a contrast ratio of %.1f:1, below the recommended %.1f:1. Text may be hard to read.",
                        v2834.PairName, v2834.Ratio, v2685
                    ),
                    Time = 10,
                })
            end
        end

        v2696.ContrastWasPoor = not v2834.Passes
    end

    function v2696:ThemeUpdate()
        local v2837 = v2696.Library

        for v2838, v2839 in v2695 do
            local v2840 = v2837.Options[v2839]
            if not v2840 then continue end

            v2837.Scheme[v2839] = v2840.Value
        end

        v2837:UpdateColorsUsingRegistry()
        v2696:UpdateContrastWarning()
    end

    function v2696:ApplyThemeData(v2842: any): (boolean, string?)
        if typeof(v2842) ~= "table" then
            return false, "Invalid theme data"
        end

        local v2843 = v2696.Library

        for v2844, v2845 in v2842 do
            if v2844 == "VideoLink" then
                continue
            end

            local v2846 = v2843.Options[v2844]
            local v2847 = v2845

            if v2844 == "FontFace" then
                if typeof(v2845) ~= "string" or not Enum.Font[v2845] then continue end
                v2696.Library:SetFont(Enum.Font[v2845])

            elseif v2844 == "BackgroundImage" then
                if typeof(v2845) ~= "string" then continue end
                v2696.Library:SetBackgroundImage(v2845)

            elseif table.find(v2695, v2844) then
                local v2848, v2849 = pcall(Color3.fromHex, v2845)
                if not v2848 then continue end

                v2847 = v2849
                v2843.Scheme[v2844] = v2847

            else
                continue 
            end

            if v2846 then
                v2846:SetValue(v2847)
            end
        end

        v2696:ThemeUpdate()
        return true
    end

    function v2696:ApplyTheme(v2851: string)
        if v2701(v2851) then
            return false, "No theme is selected"
        end

        local v2852 = v2696:GetCustomTheme(v2851)
        local v2853 = v2852 or v2696.BuiltInThemes[v2851]
        
        if not v2853 then
            return false, "Theme not found"
        end
        
        local v2854 = v2852 or v2853[2]
        return v2696:ApplyThemeData(v2854)
    end

    function v2696:SaveJSON(): (string, boolean, string?)
        local v2856 = v2766()

        local v2857, v2858 = pcall(v2667.JSONEncode, v2667, v2856)
        if not v2857 then
            return "", false, "Failed to encode data"
        end

        return v2858, true
    end

    function v2696:LoadJSON(v2860: string): (boolean, string?)
        if v2701(v2860) then
            return false, "No JSON provided"
        end

        local v2861, v2862 = pcall(v2667.JSONDecode, v2667, v2860)
        if not v2861 or not v2719(v2862) then
            return false, "Failed to decode theme data"
        end

        return v2696:ApplyThemeData(v2862)
    end

    local function v2863(
        v2864: () -> boolean,

        v2865: string, 
        v2866: string, 
        v2867: string,

        v2868: string,
        v2869: () -> nil
    )
        if v2864() == false then
            return v2869()
        end

        return v2696.Library.Window:AddDialog(v2865, {
            Title = v2866,
            Description = v2867,
            AutoDismiss = false,

            FooterButtons = {
                Cancel = {
                    Title = "Cancel",
                    Variant = "Ghost",
                    Order = 1,
                    Callback = function(v2870)
                        v2870:Dismiss()
                    end
                },

                DestructiveAction = {
                    Title = v2868,
                    Variant = "Destructive",
                    Order = 2,
                    Callback = function(v2871)
                        v2871:Dismiss()
                        v2869()
                    end
                }
            }
        })
    end

    function v2696:CreateThemeManager(v2873: any)
        assert(v2696.Library, "Library is not set, call ThemeManager:SetLibrary(Library) first.")

        local v2874 = {}
        for v2875, v2876 in v2696.BuiltInThemes do
            table.insert(v2874, v2875)
        end

        local v2877, v2878, v2879, v2880, v2881, v2882, v2883
        local function v2884()
            v2877:SetValues(v2696:ReloadCustomThemes())
            v2877:SetValue(nil)

            v2879:SetValues(v2874)
        end

        local function v2885()
            local v2886, v2887, v2888 = v2696:GetDefaultTheme()

            v2882:SetText(string.format("Current default theme: %s", v2886))
            if v2877 then v2884() end
        end

        table.sort(v2874, function(v2889, v2890)
            return v2696.BuiltInThemes[v2889][1] < v2696.BuiltInThemes[v2890][1]
        end)

        local function v2891(v2892, v2893)
            v2873:AddLabel(v2892):AddColorPicker(v2893, {
                Default = v2696.Library.Scheme[v2893]
            })

            return v2696.Library.Options[v2893]
        end

        local v2894 = v2891("Background color", "BackgroundColor")
        local v2895 = v2891("Main color", "MainColor")
        local v2896 = v2891("Accent color", "AccentColor")
        local v2897 = v2891("Outline color", "OutlineColor")
        local v2898 = v2891("Font color", "FontColor")

        v2696.ContrastLabel = v2873:AddLabel({
            Text = "Contrast check: n/a",
            DoesWrap = true,
        })

        v2873:AddDropdown("FontFace", {
            Text = "Font Face",
            Default = "Code",
            
            Values = { "BuilderSans", "Code", "Fantasy", "Gotham", "Jura", "Roboto", "RobotoMono", "SourceSans" },
            AllowNull = false,
            Multi = false
        })
        
        v2873:AddInput("BackgroundImage", { 
            Text = "Background Image",

            Default = "",
            Finished = true,
            ClearTextOnFocus = false,
            ClearTextOnBlur = false
        })

        v2873:AddDivider()

        v2873:AddDropdown("ThemeManager_ThemeList", { 
            Text = "Theme list", 

            Values = v2874,
            AllowNull = true,
            Multi = false,

            FormatDisplayValue = function(v2899: any)
                if v2899 ~= "Default" and v2899 == v2696.DefaultThemeName then
                    return string.format("%s (default)", v2899)
                end

                return v2899
            end,
            FormatListValue = function(v2900: any)
                if v2900 ~= "Default" and v2900 == v2696.DefaultThemeName then
                    return string.format("%s (default)", v2900)
                end

                return v2900
            end
        })

        v2873:AddButton("Set as default", function()
            local v2901 = v2879.Value
            v2696:SaveDefault(v2901)

            v2696.Library:Notify(string.format("Successfully set default theme to %q", v2901))
            v2885()
        end)

        v2873:AddDivider()

        v2878 = v2873:AddInput("ThemeManager_CustomThemeName", { 
            Text = "Custom theme name" 
        })

        local function v2902(v2903: string, v2904: string, v2905: (() -> nil)?)
            local function v2906()
                local v2907, v2908 = v2696:SaveCustomTheme(v2903)
                if not v2907 then
                    v2696.Library:Notify(string.format("Failed to save theme %q: %s", v2903, v2908))
                    return
                end

                v2696.Library:Notify(string.format(v2904, v2903))
                if v2905 then v2905() end
            end

            local v2909 = v2696:GetContrastReport()
            if v2909.Passes then
                v2906()
                return
            end

            v2863(
                function(): boolean
                    return true
                end,

                "ThemeManager_LowContrastSave",
                "Low contrast theme",
                string.format(
                    "This theme has a contrast ratio of %.1f:1 between %s, below the recommended %.1f:1. Text may be hard to read. Save anyway?",
                    v2909.Ratio, v2909.PairName, v2685
                ),

                "Save Anyway",
                v2906
            )
        end

        v2873:AddButton("Create theme", function()
            local v2910 = v2878.Value
            if v2701(v2910) then
                v2696.Library:Notify("Theme name cannot be empty.")
                return
            end

            if string.lower(v2910) == "default" then
                v2696.Library:Notify("Invalid theme name provided.")
                return
            end

            v2863(
                function(): boolean
                    return v2696:GetCustomTheme(v2910) ~= nil
                end,

                "ThemeManager_CreateTheme",
                "Theme already exists",
                string.format("A custom theme named %q already exists. Overwriting it will replace it with your current colors.", v2910),

                "Overwrite",
                function()
                    v2902(v2910, "Successfully created theme %q", v2884)
                end
            )
        end)

        v2873:AddDivider()

        v2877 = v2873:AddDropdown("ThemeManager_CustomThemeList", { 
            Text = "Custom themes",

            Values = v2696:ReloadCustomThemes(), 
            AllowNull = true,
            Multi = false,

            FormatDisplayValue = function(v2911: any)
                if v2911 == v2696.DefaultThemeName then
                    return string.format("%s (default)", v2911)
                end

                return v2911
            end,
            FormatListValue = function(v2912: any)
                if v2912 == v2696.DefaultThemeName then
                    return string.format("%s (default)", v2912)
                end

                return v2912
            end
        })

        v2873:AddButton("Load theme", function()
            local v2913 = v2877.Value
            if v2701(v2913) then
                v2696.Library:Notify("Please select a theme first.")
                return
            end

            v2696:ApplyTheme(v2913)
            v2696.Library:Notify(string.format("Successfully loaded theme %q", v2913))
        end)

        v2873:AddButton("Overwrite theme", function()
            local v2914 = v2877.Value
            if v2701(v2914) then
                v2696.Library:Notify("Please select a theme first.")
                return
            end

            v2863(
                function(): boolean
                    return true
                end,

                "ThemeManager_OverwriteTheme",
                "Overwrite theme",
                string.format("Are you sure you want to overwrite %q with your current colors? This cannot be undone.", v2914),

                "Overwrite",
                function()
                    v2902(v2914, "Successfully overwrote theme %q")
                end
            )
        end)

        v2873:AddButton("Delete theme", function()
            local v2915 = v2877.Value
            if v2701(v2915) then
                v2696.Library:Notify("Please select a theme first.")
                return
            end

            v2863(
                function(): boolean
                    return true
                end,

                "ThemeManager_DeleteTheme",
                "Delete theme",
                string.format("Are you sure you want to delete %q? This cannot be undone.", v2915),
                
                "Delete",
                function()
                    local v2916, v2917 = v2696:Delete(v2915)
                    if not v2916 then
                        v2696.Library:Notify(string.format("Failed to delete theme: %s", v2917))
                        return
                    end

                    v2696.Library:Notify(string.format("Successfully deleted theme %q", v2915))
                    v2885()
                end
            )
        end)

        v2873:AddButton("Refresh list", v2884)

        v2873:AddButton("Set as default", function()
            local v2918 = v2877.Value
            if v2701(v2918) then
                v2696.Library:Notify("Please select a theme first.")
                return
            end

            v2696:SaveDefault(v2918)
            v2696.Library:Notify(string.format("Successfully set default theme to %q", v2918))
            v2885()
        end)

        v2873:AddButton("Reset default", function()
            v2863(
                function(): boolean
                    return true
                end,

                "ThemeManager_ResetDefault",
                "Reset default theme",
                "Are you sure you want to clear the default theme? The library will revert to its built-in default on next load.",
                
                "Reset",
                function()
                    local v2919, v2920 = v2696:DeleteDefaultTheme()
                    if not v2919 then
                        v2696.Library:Notify(string.format("Failed to reset default theme: %s", v2920))
                        return
                    end

                    v2696.Library:Notify("Successfully reset default theme.")
                    v2885()
                end
            )
        end)

        v2882 = v2873:AddLabel("Current default theme: ...", true);

        v2873:AddDivider()

        v2873:AddInput("ThemeManager_ThemeJSON", {
            Text = "Theme JSON"
        })

        v2873:AddButton("Import theme", function()
            local v2921 = v2883.Value
            if v2701(v2921) then
                v2696.Library:Notify("Theme JSON cannot be empty")
                return
            end

            v2863(
                function(): boolean
                    return true
                end,

                "ThemeManager_ImportTheme",
                "Import theme",
                "Are you sure you want to import this theme? Your current colors will be overwritten.",

                "Import",
                function()
                    local v2922, v2923 = v2696:LoadJSON(v2921)
                    if not v2922 then
                        v2696.Library:Notify(string.format("Failed to import theme: %s", v2923))
                        return
                    end

                    v2696.Library:Notify("Successfully imported theme")
                end
            )
        end)

        v2873:AddButton("Export current theme", function()
            local v2924, v2925, v2926 = v2696:SaveJSON()
            if not v2925 then
                v2696.Library:Notify(v2926)
                return
            end

            v2883:SetValue(v2924)
            if v13 then
                v13(v2924)
                v2696.Library:Notify("Copied theme to your clipboard")
            end
        end)

        v2877, v2878, v2879, v2880, v2881, v2883 =
            v2696.Library.Options.ThemeManager_CustomThemeList,
            v2696.Library.Options.ThemeManager_CustomThemeName,
            v2696.Library.Options.ThemeManager_ThemeList,
            v2696.Library.Options.FontFace,
            v2696.Library.Options.BackgroundImage,
            v2696.Library.Options.ThemeManager_ThemeJSON;

        v2879:OnChanged(function()
            v2696:ApplyTheme(v2879.Value)
        end)

        local function v2927()
            v2696:ThemeUpdate()
        end

        v2894:OnChanged(v2927)
        v2895:OnChanged(v2927)
        v2896:OnChanged(v2927)
        v2897:OnChanged(v2927)
        v2898:OnChanged(v2927)
        v2880:OnChanged(function(v2928) v2696.Library:SetFont(Enum.Font[v2928]) end)
        v2881:OnChanged(function(v2929) v2696.Library:SetBackgroundImage(v2929) end)

        v2696:LoadDefault()
        v2696:UpdateContrastWarning()
        v2696.AppliedToTab = true
        v2885()

        return v2873
    end

    function v2696:CreateGroupBox(v2931: any, v2932: string)
        return v2931:AddGroupbox({
            Side = "Left",
            Name = "Themes",
            IconName = v2932 or "paintbrush",
        })
    end

    function v2696:ApplyToTab(v2934: any, v2935: string)
        local v2936 = v2696:CreateGroupBox(v2934, v2935)
        return v2696:CreateThemeManager(v2936)
    end

    function v2696:ApplyToGroupbox(v2938: any)
        return v2696:CreateThemeManager(v2938)
    end

    v12().ObsidianThemeManager = v2696
    return v2696
end

local function v2939()
    local v2940 = (v1 or clonereference or function(v2941: any)
        return v2941
    end)
    local v2942 = (clonefunction or copyfunction or function(v2943) 
        return v2943 
    end)

    local v2944: HttpService = v2940(game:GetService("HttpService"))

    local v2945, v2946, v2947 = isfolder, isfile, listfiles
    local v2948, v2949, v2950 = v2942(v2945), v2942(v2946), v2942(v2947)
    local v2951, v2952 = pcall(function() return v2948("test" .. tostring(math.random(1000000, 9999999))) end)

    if v2951 == false or typeof(v2952) ~= "boolean" then
        v2945 = function(v2953)
            local v2954, v2955 = pcall(v2948, v2953)
            return (if v2954 then v2955 else false)
        end

        v2946 = function(v2956)
            local v2957, v2958 = pcall(v2949, v2956)
            return (if v2957 then v2958 else false)
        end

        v2947 = function(v2959)
            local v2960, v2961 = pcall(v2950, v2959)
            return (if v2960 then v2961 else {})
        end
    end

    local v2962 = {
        Library = nil,

        Folder = "ObsidianLibSettings",
        SubFolder = "",

        Ignore = {},
        LoadingOrder = {},
        UseLoadingOrder = false,

        AutoloadConfig = nil
    }

    function v2962:SetLibrary(v2964)
        v2962.Library = v2964
    end

    local v2965 = {
        UDim2 = {
            Encode = function(v2966: UDim2)
                return {
                    X = { Scale = v2966.X.Scale, Offset = v2966.X.Offset },
                    Y = { Scale = v2966.Y.Scale, Offset = v2966.Y.Offset }
                }
            end,

            Decode = function(v2967: any)
                local v2968 = typeof(v2967)
                if v2968 == "table" then
                    return UDim2.new(v2967.X.Scale, v2967.X.Offset, v2967.Y.Scale, v2967.Y.Offset)
                elseif v2968 == "UDim2" then
                    return v2967
                end

                return nil
            end
        }
    }

    local v2969 = {}; do
        local function v2970(
            v2971: string, 
            v2972: string, 
            
            v2973: (string, any, ...any) -> any, 
            v2974: (any?, any) -> any,
            v2975: boolean?
        )
            v2969[v2971] = { 
                Save = function(v2976: string, v2977: any, ...)
                    local v2978 = v2973(v2976, v2977, ...)
                    v2978.type = v2971
                    v2978.idx = v2976

                    return v2978
                end, 

                Load = function(v2979: string?, v2980: any)
                    if v2975 == true then
                        return v2974(nil, v2980)
                    end

                    local v2981 = v2962.Library and v2962.Library[v2972]
                    local v2982 = v2981 and v2981[v2979]
                    return v2974(v2982, v2980)
                end
            }
        end

        v2970(
            "Toggle", "Toggles",
            function(v2983: string, v2984: any)
                return { value = v2984.Value }
            end,
            function(v2985: any?, v2986: any)
                if not v2985 then return end
                if v2985.Value == v2986.value then return end
                
                v2985:SetValue(v2986.value)
            end
        )

        v2970(
            "Slider", "Options",
            function(v2987: string, v2988: any)
                return { value = tostring(v2988.Value) }
            end,
            function(v2989: any?, v2990: any)
                if not v2989 then return end
                if v2989.Value == v2990.value then
                    v2989:RunChanged()
                    return
                end

                v2989:SetValue(v2990.value)
            end
        )

        v2970(
            "Dropdown", "Options",
            function(v2991: string, v2992: any)
                return { value = v2992.Value, multi = v2992.Multi }
            end,
            function(v2993: any?, v2994: any)
                if not v2993 then return end
                if v2993.Value == v2994.value then
                    v2993:RunChanged()
                    return
                end
                
                v2993:SetValue(v2994.value)
            end
        )

        v2970(
            "ColorPicker", "Options",
            function(v2995: string, v2996: any)
                return { value = v2996.Value:ToHex(), transparency = v2996.Transparency }
            end,
            function(v2997: any?, v2998: any)
                if not v2997 then return end
                
                v2997:SetValueRGB(Color3.fromHex(v2998.value), v2998.transparency)
            end
        )

        v2970(
            "KeyPicker", "Options",
            function(v2999: string, v3000: any)
                return { mode = v3000.Mode, key = v3000.Value, modifiers = v3000.Modifiers, toggled = v3000.Toggled }
            end,
            function(v3001: any?, v3002: any)
                if not v3001 then return end
                
                v3001:SetValue({ v3002.key, v3002.mode, v3002.modifiers })
                if v3002.mode == "Toggle" and v3002.toggled ~= nil then
                    v3001.Toggled = v3002.toggled
                    v3001:Update()
                end
            end
        )

        v2970(
            "Input", "Options",
            function(v3003: string, v3004: any)
                return { text = v3004.Value }
            end,
            function(v3005: any?, v3006: any)
                if not v3005 then return end
                if typeof(v3006.text) ~= "string" then return end

                if v3005.Value == v3006.text then
                    v3005:RunChanged()
                    return
                end

                v3005:SetValue(v3006.text)
            end
        )

        v2970(
            "Groupbox", "Tabs",
            function(v3007: string, v3008: any, v3009: string)
                return {
                    tabIdx = v3009,
                    collapsed = v3008.Collapsed,
                    poppedOut = v3008.PoppedOut == true,
                    popoutPos = if v3008.PoppedOut and v3008.PopOutFloat then v2965.UDim2.Encode(v3008.PopOutFloat.Position) else nil,
                }
            end,
            function(v3010, v3011: any)
                local v3012, v3013 = v3011.tabIdx, v3011.idx
                if typeof(v3012) ~= "string" or typeof(v3013) ~= "string" then return end

                local v3014 = v2962.Library and v2962.Library.Tabs
                local v3015 = v3014 and v3014[v3012]
                if not v3015 then return end

                local v3016 = v3015.Groupboxes[v3013]
                if not v3016 then return end

                if v3016.Collapsed ~= v3011.collapsed then
                    v3016:SetCollapsed(v3011.collapsed == true)
                end

                if v3016.PopOutEnabled then
                    if v3011.poppedOut == true then
                        local v3017 = v2965.UDim2.Decode(v3011.popoutPos)
                        v3016:SetPoppedOut(true, v3017)
                    elseif v3016.PoppedOut then
                        v3016:SetPoppedOut(false)
                    end
                end
            end,
            true
        )

        v2970(
            "Tabbox", "Tabs",
            function(v3018: string, v3019: any, v3020: string)
                return {
                    tabIdx = v3020,
                    poppedOut = v3019.PoppedOut == true,
                    popoutPos = if v3019.PoppedOut and v3019.PopOutFloat then v2965.UDim2.Encode(v3019.PopOutFloat.Position) else nil,
                }
            end,
            function(v3021, v3022: any)
                local v3023, v3024 = v3022.tabIdx, v3022.idx
                if typeof(v3023) ~= "string" or typeof(v3024) ~= "string" then return end

                local v3025 = v2962.Library and v2962.Library.Tabs
                local v3026 = v3025 and v3025[v3023]
                if not v3026 then return end

                local v3027 = v3026.Tabboxes and v3026.Tabboxes[v3024]
                if not v3027 then return end

                if v3027.PopOutEnabled then
                    if v3022.poppedOut == true then
                        local v3028 = v2965.UDim2.Decode(v3022.popoutPos)
                        v3027:SetPoppedOut(true, v3028)
                    elseif v3027.PoppedOut then
                        v3027:SetPoppedOut(false)
                    end
                end
            end,
            true
        )
    end

    local function v3029(v3030: string)
        return v3030:match("^%s*(.-)%s*$")
    end

    local function v3031(v3032: string): boolean
        return if typeof(v3032) == "string" then v3029(v3032) == "" else true
    end

    local function v3033(v3034: string): boolean
        return typeof(v3034) == "string" and (
            v3029(v3034) ~= "" and 
            not v3034:match("^%s*$") and 
            not v3034:find('[<>:"|%?%*%z]')
        )
    end

    local function v3035(v3036: string): {string}
        local v3037 = {}
        local v3038 = ""

        for v3039 in string.gmatch(v3036, "[^/]+") do
            v3038 = if v3038 == "" then v3039 else (v3038 .. "/" .. v3039)
            table.insert(v3037, v3038)
        end

        return v3037
    end

    local function v3040(): false | string
        if v3031(v2962.Folder) then
            return false
        end

        return string.format("%s/settings", v2962.Folder)
    end

    local function v3041(): false | string
        if v3031(v2962.Folder) or v3031(v2962.SubFolder) then
            return false
        end

        return string.format("%s/settings/%s", v2962.Folder, v2962.SubFolder)
    end

    local function v3042(): false | string
        local v3043 = v3041()
        return if v3043 == false then v3040() else v3043
    end

    local function v3044(v3045: string): false | string
        local v3046 = v3042()
        return if v3046 == false then false else string.format("%s/%s.json", v3046, v3045)
    end

    local function v3047(v3048: string): boolean
        local v3049 = v3044(v3048)
        return if v3049 == false then false else v2946(v3049)
    end

    local function v3050(): false | string
        local v3051 = v3042()
        return if v3051 == false then false else string.format("%s/autoload.txt", v3051)
    end

    function v2962:SetLoadingOrder(v3053: boolean, v3054: {string}?)
        v2962.UseLoadingOrder = v3053 == true
        v2962.LoadingOrder = typeof(v3054) == "table" and v3054 or v2962.LoadingOrder
    end

    function v2962:SetIgnoreIndexes(v3056: {string}?)
        assert(typeof(v3056) == "table", "Expected table, got " .. typeof(v3056))

        for v3057, v3058 in v3056 do
            v2962.Ignore[v3058] = true
        end
    end

    function v2962:IgnoreThemeSettings()
        v2962:SetIgnoreIndexes({
            "BackgroundColor", "MainColor", "AccentColor", "OutlineColor", "FontColor", "FontFace", "BackgroundImage",
            "ThemeManager_ThemeList", "ThemeManager_CustomThemeList", "ThemeManager_CustomThemeName", "ThemeManager_ThemeJSON"
        })
    end

    function v2962:GetPaths(): {string}
        local v3061 = v3041()
        if v3061 == false then
            local v3062 = v3040()
            return if v3062 == false then {} else v3035(v3062)
        end

        return v3035(v3061)
    end

    function v2962:BuildFolderTree(v3064: boolean?)
        local v3065 = v2962:GetPaths()
        if #v3065 == 0 then
            return false
        end

        if v3064 == true then
            if v2945(v3065[1]) then
                return true
            end
        end

        for v3066, v3067 in v3065 do
            if v2945(v3067) then continue end
            
            makefolder(v3067)
        end

        return true
    end

    function v2962:CheckFolderTree()
        return v2962:BuildFolderTree(true)
    end

    function v2962:CheckSubFolder(v3070: boolean)
        local v3071 = v3041()
        if v3071 == false then
            return false
        end

        local v3072 = v2945(v3071)
        if not v3070 then
            return v3072
        end

        makefolder(v3071)
        return true
    end

    function v2962:SetFolder(v3074: string)
        assert(v3033(v3074), "Invalid path provided")

        v2962.Folder = v3074
        v2962:BuildFolderTree()
    end

    function v2962:SetSubFolder(v3076: string)
        assert(v3033(v3076), "Invalid path provided")

        v2962.SubFolder = v3076
        v2962:BuildFolderTree()
    end

    function v2962:RefreshConfigList()
        local v3078 = v3042()
        if v3078 == false then
            return {}
        end

        pcall(makefolder, v3078)
        local v3079, v3080 = pcall(v2947, v3078)
        if not (v3079 and typeof(v3080) == "table") then
            v2962.Library:Notify(string.format("Failed to load config list: %s", tostring(v3080)))
            return {}
        end

        local v3081 = {}
        for v3082, v3083 in v3080 do
            local v3084 = v3083:match("(.+)%..+$")
            if not v3084 then continue end

            local v3085 = v3084:gsub("\\", "/"):find("/[^/]*$")
            local v3086 = v3085 and v3084:sub(v3085 + 1) or v3084
            if not v3086 or v3086 == "autoload" then continue end

            table.insert(v3081, v3086)
        end

        return v3081
    end

    function v2962:SaveJSON(v3088)
        local v3089 = v2962.Library
        local v3090 = v2962.Ignore
        local v3091 = {
            timestamp = os.date("%d.%m.%Y %H:%M:%S"),
            name = v3088 or "",

            objects = {},
            keybindMenu = if v3089.KeybindFrame then {
                visible = v3089.KeybindFrame.Visible,
                position = v2965.UDim2.Encode(v3089.KeybindFrame.Position)
            } else nil
        }

        for v3092, v3093 in v3089.Toggles do
            if not v3093.Type then continue end
            if v3090[v3092] then continue end

            local v3094 = v2969[v3093.Type]
            if not v3094 then continue end

            table.insert(v3091.objects, v3094.Save(v3092, v3093))
        end

        for v3095, v3096 in v3089.Options do
            if not v3096.Type then continue end
            if v3090[v3095] then continue end

            local v3097 = v2969[v3096.Type]
            if not v3097 then continue end

            table.insert(v3091.objects, v3097.Save(v3095, v3096))
        end

        for v3098, v3099 in v3089.Tabs do
            if v3099.Groupboxes then
                for v3100, v3101 in v3099.Groupboxes do
                    if typeof(v3100) ~= "string" or v3090[v3100] then continue end

                    local v3102 = v2969.Groupbox
                    if not v3102 then continue end

                    table.insert(v3091.objects, v3102.Save(v3100, v3101, v3098))
                end
            end

            if v3099.Tabboxes then
                for v3103, v3104 in v3099.Tabboxes do
                    if typeof(v3103) ~= "string" or v3090[v3103] then continue end

                    local v3105 = v2969.Tabbox
                    if not v3105 then continue end

                    table.insert(v3091.objects, v3105.Save(v3103, v3104, v3098))
                end
            end
        end

        local v3106, v3107 = pcall(v2944.JSONEncode, v2944, v3091)
        if not v3106 then
            return "", false, "Failed to encode data"
        end

        return v3107, true
    end

    function v2962:Save(v3109: string): (boolean, string?)
        if v3031(v3109) then
            return false, "Invalid config name provided"
        end

        if string.lower(v3109) == "autoload" then
            return false, "Invalid config name provided"
        end

        local v3110 = v3044(v3109)
        if v3110 == false then
            return false, "Invalid config name provided"
        end

        v2962:CheckFolderTree()

        local v3111, v3112, v3113 = v2962:SaveJSON(v3109)
        if not v3112 then
            return false, v3113
        end

        local v3114, v3115 = pcall(writefile, v3110, v3111)
        if not v3114 then
            return false, "Failed to write config file: " .. tostring(v3115)
        end

        return true
    end

    function v2962:LoadJSON(v3117: string)
        if v3031(v3117) then
            return false, "No JSON provided"
        end

        local v3118, v3119 = pcall(v2944.JSONDecode, v2944, v3117)
        if not v3118 or typeof(v3119) ~= "table" or typeof(v3119.objects) ~= "table" then
            return false, "Failed to decode config data"
        end

        local v3120 = v2962.Library
        local v3121 = v2962.LoadingOrder
        local v3122 = v2962.Ignore

        if v2962.UseLoadingOrder == true and typeof(v3121) == "table" then
            table.sort(v3119.objects, function(v3123, v3124)
                local v3125 = table.find(v3121, v3123.type) or math.huge
                local v3126 = table.find(v3121, v3124.type) or math.huge
                return v3125 < v3126
            end)
        end

        if v3120.KeybindFrame and typeof(v3119.keybindMenu) == "table" then
            local v3127 = v3119.keybindMenu
            local v3128 = v3127.visible == true
            local v3129 = v2965.UDim2.Decode(v3127.position)

            v3120.KeybindFrame.Visible = v3128
            v3120.KeybindFrame.Position = v3129 or v3120.KeybindFrame.Position
            
            local v3130 = v3120.Options and v3120.Options.KeybindMenuOpen
            if v3130 then
                v3130:SetValue(v3128)
            end
        end

        for v3131, v3132 in v3119.objects do
            if not v3132.type then continue end
            if v3122[v3132.idx] then continue end

            local v3133 = v2969[v3132.type]
            if not v3133 then continue end

            task.defer(v3133.Load, v3132.idx, v3132)
        end

        return true
    end

    function v2962:Load(v3135: string): (boolean, string?)
        if v3031(v3135) then
            return false, "No config is selected"
        end

        local v3136 = v3044(v3135)
        if v3136 == false or not v2946(v3136) then
            return false, "Config file does not exist"
        end

        local v3137, v3138 = pcall(readfile, v3136)
        if not v3137 then
            return false, "Failed to read config file"
        end

        return v2962:LoadJSON(v3138)
    end

    function v2962:Delete(v3140: string): (boolean | string?)
        if v3031(v3140) then
            return false, "No config is selected"
        end

        local v3141 = v3044(v3140)
        if v3141 == false or not v2946(v3141) then
            return false, "Config file does not exist"
        end

        local v3142, v3143 = pcall(delfile, v3141)
        if not v3142 then
            return false, "Failed to delete config file: " .. tostring(v3143)
        end

        if v3140 == v2962.AutoloadConfig then
            v2962:DeleteAutoLoadConfig()
        end

        return true
    end

    function v2962:GetAutoloadConfig(): (string, boolean, string?)
        v2962:CheckFolderTree()

        local v3145 = v3050()
        if v3145 == false then
            return "none", false, "Invalid path provided"
        end

        if not v2946(v3145) then
            return "none", false, "Autoload config is not set"
        end

        local v3146, v3147 = pcall(readfile, v3145)
        if not (v3146 and typeof(v3147) == "string") then
            return "none", false, v3147
        end

        local v3148 = v3047(v3147)
        if not v3148 then
            return "none", false, "Config file not found"
        end

        v2962.AutoloadConfig = v3147
        return v3147, true
    end

    function v2962:SaveAutoloadConfig(v3150: string): (boolean, string?)
        if v3031(v3150) then
            return false, "No config is selected"
        end

        v2962:CheckFolderTree()

        local v3151 = v3050()
        if v3151 == false then
            return false, "Invalid path provided"
        end

        if not v3047(v3150) then
            return false, "Config does not exist"
        end

        local v3152, v3153 = pcall(writefile, v3151, v3150)
        if not v3152 then
            return false, v3153
        end

        v2962.AutoloadConfig = v3150
        return true
    end

    function v2962:LoadAutoloadConfig()
        local v3155, v3156, v3157 = v2962:GetAutoloadConfig()
        if not v3156 or v3157 then
            if v3157 ~= "Autoload config is not set" then
                v2962.Library:Notify(string.format("Failed to load autoload config: %s", v3157))
            end

            return
        end

        local v3158, v3159 = v2962:Load(v3155)
        if not v3158 then
            v2962.Library:Notify(string.format("Failed to load autoload config: %s", v3159))
            return
        end

        v2962.Library:Notify(string.format("Successfully loaded autoload config %q", v3155))
    end

    function v2962:DeleteAutoLoadConfig(): (boolean, string?)
        v2962:CheckFolderTree()

        local v3161 = v3050()
        if v3161 == false then
            return false, "Invalid path provided"
        end

        if not v2946(v3161) then
            return false, "Autoload config is not set"
        end

        local v3162, v3163 = pcall(delfile, v3161)
        if not v3162 then
            return false, v3163
        end

        v2962.AutoloadConfig = nil
        return true
    end

    local function v3164(
        v3165: () -> boolean,

        v3166: string, 
        v3167: string, 
        v3168: string,

        v3169: string,
        v3170: () -> nil
    )
        if v3165() == false then
            return v3170()
        end

        return v2962.Library.Window:AddDialog(v3166, {
            Title = v3167,
            Description = v3168,
            AutoDismiss = false,

            FooterButtons = {
                Cancel = {
                    Title = "Cancel",
                    Variant = "Ghost",
                    Order = 1,
                    Callback = function(v3171)
                        v3171:Dismiss()
                    end
                },

                DestructiveAction = {
                    Title = v3169,
                    Variant = "Destructive",
                    Order = 2,
                    Callback = function(v3172)
                        v3172:Dismiss()
                        v3170()
                    end
                }
            }
        })
    end

    function v2962:BuildConfigSection(v3174: any, v3175: string)
        assert(v2962.Library, "Library is not set, call SaveManager:SetLibrary(Library) first.")
        local v3176 = v3174:AddGroupbox({
            Side = "Right",
            Name = "Configuration",
            IconName = v3175 or "folder-cog",
        })

        local v3177, v3178, v3179, v3180
        local function v3181()
            v3178:SetValues(v2962:RefreshConfigList())
            v3178:SetValue(nil)
        end

        local function v3182()
            local v3183, v3184, v3185 = v2962:GetAutoloadConfig()

            v3180:SetText(string.format("Current autoload config: %s", v3183))
            if v3178 then v3181() end
        end

        v3176:AddInput("SaveManager_ConfigName", {
            Text = "Config name"
        })

        v3176:AddButton("Create config", function()
            local v3186 = v3177.Value
            if v3031(v3186) then
                v2962.Library:Notify("Configuration name cannot be empty.")
                return
            end

            if string.lower(v3186) == "autoload" then
                v2962.Library:Notify("Invalid config name provided.")
                return
            end
            
            v3164(
                function(): boolean
                    return v3047(v3186)
                end,

                "SaveManager_CreateConfig",
                "Config already exists",
                string.format("A config named %q already exists. Overwriting will replace it with your current settings.", v3186),

                "Overwrite",
                function()
                    local v3187, v3188 = v2962:Save(v3186)
                    if not v3187 then
                        v2962.Library:Notify(string.format("Failed to create config %q: %s", v3186, v3188))
                        return
                    end

                    v2962.Library:Notify(string.format("Successfully created config %q", v3186))
                    v3181()
                end
            )
        end)

        v3176:AddDivider()

        v3176:AddDropdown("SaveManager_ConfigList", {
            Text = "Config list",

            Values = v2962:RefreshConfigList(),
            AllowNull = true,
            Multi = false,

            FormatDisplayValue = function(v3189: any)
                if v3189 == v2962.AutoloadConfig then
                    return string.format("%s (autoload)", v3189)
                end

                return v3189
            end,
            FormatListValue = function(v3190: any)
                if v3190 == v2962.AutoloadConfig then
                    return string.format("%s (autoload)", v3190)
                end

                return v3190
            end
        })

        v3176:AddButton({
            Text = "Load config",
            DoubleClick = false,

            Func = function()
                local v3191 = v3178.Value
                if v3031(v3191) then
                    v2962.Library:Notify("Please select a config first.")
                    return
                end

                v3164(
                    function(): boolean
                        return true 
                    end,

                    "SaveManager_LoadConfig",
                    "Load config",
                    string.format("Are you sure you want to load %q? Your current settings will be overwritten.", v3191),

                    "Load",
                    function()
                        local v3192, v3193 = v2962:Load(v3191)
                        if not v3192 then
                            v2962.Library:Notify(string.format("Failed to load config %q: %s", v3191, v3193))
                            return
                        end

                        v2962.Library:Notify(string.format("Successfully loaded config %q", v3191))
                    end
                )
            end
        })
        
        v3176:AddButton({
            Text = "Overwrite config",
            DoubleClick = false,

            Func = function()
                local v3194 = v3178.Value
                if v3031(v3194) then
                    v2962.Library:Notify("Please select a config first.")
                    return
                end

                v3164(
                    function(): boolean
                        return true 
                    end,

                    "SaveManager_OverwriteConfig",
                    "Overwrite config",
                    string.format("Are you sure you want to overwrite %q with your current settings? This cannot be undone.", v3194),

                    "Overwrite",
                    function()
                        local v3195, v3196 = v2962:Save(v3194)
                        if not v3195 then
                            v2962.Library:Notify(string.format("Failed to overwrite config %q: %s", v3194, v3196))
                            return
                        end

                        v2962.Library:Notify(string.format("Successfully overwrote config %q", v3194))
                    end
                )
            end
        })

        v3176:AddButton({
            Text = "Delete config",
            DoubleClick = false,

            Func = function()
                local v3197 = v3178.Value
                if v3031(v3197) then
                    v2962.Library:Notify("Please select a config first.")
                    return
                end

                v3164(
                    function(): boolean
                        return true 
                    end,

                    "SaveManager_DeleteConfig",
                    "Delete config",
                    string.format("Are you sure you want to delete %q? This cannot be undone.", v3197),
                    
                    "Delete",
                    function()
                        local v3198, v3199 = v2962:Delete(v3197)
                        if not v3198 then
                            v2962.Library:Notify(string.format("Failed to delete config %q: %s", v3197, v3199))
                            return
                        end

                        v2962.Library:Notify(string.format("Successfully deleted config %q", v3197))
                        v3182()
                    end
                )
            end
        })

        v3176:AddButton("Refresh list", v3181)

        v3176:AddButton({
            Text = "Set as autoload",
            DoubleClick = false,

            Func = function()
                local v3200 = v3178.Value
                if v3031(v3200) then
                    v2962.Library:Notify("Please select a config first.")
                    return
                end

                local v3201, v3202 = v2962:SaveAutoloadConfig(v3200)
                if not v3201 then
                    v2962.Library:Notify(string.format("Failed to set autoload config %q: %s", v3200, v3202))
                    return
                end

                v2962.Library:Notify(string.format("Successfully set autoload config to %q", v3200))
                v3182()
            end
        })

        v3176:AddButton({
            Text = "Reset autoload",
            DoubleClick = false,

            Func = function()
                v3164(
                    function(): boolean
                        return true 
                    end,

                    "SaveManager_ResetAutoload",
                    "Reset autoload config",
                    "Are you sure you want to clear the autoload config? No config will be loaded automatically on next launch.",
                    
                    "Reset",
                    function()
                        local v3203, v3204 = v2962:DeleteAutoLoadConfig()
                        if not v3203 then
                            v2962.Library:Notify(string.format("Failed to reset autoload config: %s", v3204))
                            return
                        end

                        v2962.Library:Notify("Successfully reset autoload config.")
                        v3182()
                    end
                )
            end
        })

        v3180 = v3176:AddLabel("Current autoload config: ...", true);

        v3176:AddDivider()

        v3176:AddInput("SaveManager_JSON", {
            Text = "Config JSON"
        })

        v3176:AddButton("Import config", function()
            local v3205 = v3179.Value
            if v3031(v3205) then
                v2962.Library:Notify("Configuration JSON cannot be empty")
                return
            end

            v3164(
                function(): boolean
                    return true 
                end,

                "SaveManager_ImportConfig",
                "Import config",
                "Are you sure you want to import this configuration? Your current settings will be overwritten.",

                "Import",
                function()
                    local v3206, v3207 = v2962:LoadJSON(v3205)
                    if not v3206 then
                        v2962.Library:Notify(string.format("Failed to import config: %s", v3207))
                        return
                    end

                    v2962.Library:Notify("Successfully imported config")
                end
            )
        end)

        v3176:AddButton("Export current config", function()
            local v3208, v3209, v3210 = v2962:SaveJSON()
            if not v3209  then
                v2962.Library:Notify(v3210)
                return
            end

            v3179:SetValue(v3208)
            if v13 then
                v13(v3208)
                v2962.Library:Notify("Copied config to your clipboard")
            end
        end)

        v3177, v3178, v3179 =
            v2962.Library.Options.SaveManager_ConfigName, 
            v2962.Library.Options.SaveManager_ConfigList,
            v2962.Library.Options.SaveManager_JSON;

        v3182()
        v2962:SetIgnoreIndexes({ "SaveManager_ConfigList", "SaveManager_ConfigName", "SaveManager_JSON" })

        return v3176
    end

    if makefolder then
        pcall(v2962.BuildFolderTree, v2962)
    end
    return v2962
end

local v3211 = v2662()
v3211:SetLibrary(v49)
v49.ThemeManager = v3211

local v3212 = v2939()
v3212:SetLibrary(v49)
v49.SaveManager = v3212

v12().Library = v49
return v49
