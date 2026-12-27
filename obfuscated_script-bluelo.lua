-- Luau | LwizzHub.lua | Roblox executor (Blue Lock ball control) | rebrand of @grbphat base
-- Visual layer restyled to match the Arsenal/LWIZZ HUB JayWare port: gradient-ring glow window,
-- sidebar tab nav, animated toast, draggable minimize-to-orb, ripple/hover on every control.
-- Gameplay logic (ball magnet, auto pass, TP, drive pad) is unchanged from the original.

local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local TweenService = game:GetService("TweenService")
local HttpService = game:GetService("HttpService")

local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

local GUI_NAME = "LwizzHub"

-- per-map constants (from the original script)
local HOME_CFRAME = CFrame.new(-234.62793, 7.59349489, 0.00855016708)
local AWAY_CFRAME = CFrame.new(235.237091, 7.59349489, 0.00855016708)

----------------------------------------------------------------------
-- theme (same brand colors as the original, Arsenal-style gradients added)
----------------------------------------------------------------------
local C = {
    bg        = Color3.fromRGB(10, 9, 16),
    panel     = Color3.fromRGB(20, 17, 32),
    card      = Color3.fromRGB(26, 22, 42),
    cardHover = Color3.fromRGB(36, 30, 56),
    deep      = Color3.fromRGB(90, 40, 200),
    accent    = Color3.fromRGB(150, 90, 255),
    accent2   = Color3.fromRGB(95, 140, 255),
    on        = Color3.fromRGB(90, 220, 150),
    off       = Color3.fromRGB(60, 54, 84),
    text      = Color3.fromRGB(240, 236, 255),
    sub       = Color3.fromRGB(150, 142, 185),
    danger    = Color3.fromRGB(235, 87, 87),
}
local WHITE = Color3.new(1, 1, 1)
local GRAD_ACCENT = ColorSequence.new({
    ColorSequenceKeypoint.new(0, C.deep),
    ColorSequenceKeypoint.new(0.6, C.accent),
    ColorSequenceKeypoint.new(1, C.accent2),
})
local GRAD_RING = ColorSequence.new({
    ColorSequenceKeypoint.new(0, C.accent),
    ColorSequenceKeypoint.new(0.5, C.accent2),
    ColorSequenceKeypoint.new(1, C.accent),
})
local TITLE_FONT = Enum.Font.GothamBlack
local TITLE_RICH = 'LWIZZ <font color="rgb(150,90,255)">HUB</font>'

-- Logo: pinned asset id (rbxassetid:// passes straight through resolveImage).
local BRAND = { logo = "rbxassetid://120353524020038" }
local function resolveImage(v)
    if type(v) ~= "string" or v == "" then return nil end
    if v:find("rbxassetid://", 1, true) or v:find("rbxasset://", 1, true) then return v end
    if tonumber(v) then return "rbxassetid://" .. v end
    if isfile and getcustomasset then
        local okF, exists = pcall(isfile, v)
        if okF and exists then
            local okA, asset = pcall(getcustomasset, v)
            if okA and asset then return asset end
        end
    end
    return nil
end
local LOGO_IMG = resolveImage(BRAND.logo)
local EASE = Enum.EasingStyle.Quint

----------------------------------------------------------------------
-- kill any previous instance (re-exec safe)
----------------------------------------------------------------------
if _G.LwizzHubUnload then pcall(_G.LwizzHubUnload) end
do
    local parents = { PlayerGui, CoreGui }
    local ok, hui = pcall(function() return gethui and gethui() end)
    if ok and hui then table.insert(parents, hui) end
    for _, parent in ipairs(parents) do
        pcall(function()
            local old = parent:FindFirstChild(GUI_NAME)
            if old then old:Destroy() end
        end)
    end
end

local function gui_parent()
    local ok, hui = pcall(function() return gethui and gethui() end)
    if ok and hui then return hui end
    return PlayerGui
end

----------------------------------------------------------------------
-- config (window position + active tab only -- gameplay toggles stay session-only)
----------------------------------------------------------------------
local CONFIG_FILE = "lwizz_hub_config.json"
local canFile = (isfile and readfile and writefile) and true or false
local uiState = {}
local loadedUI = nil

local function saveUiState()
    if not canFile then return false end
    local data = {}
    if uiState.get then
        local ok, s = pcall(uiState.get)
        if ok then data = s end
    end
    return pcall(function() writefile(CONFIG_FILE, HttpService:JSONEncode(data)) end)
end

local function loadUiState()
    if not canFile then return false end
    local okE, exists = pcall(isfile, CONFIG_FILE)
    if not (okE and exists) then return false end
    local okR, raw = pcall(readfile, CONFIG_FILE)
    if not okR then return false end
    local okD, data = pcall(function() return HttpService:JSONDecode(raw) end)
    if not okD or type(data) ~= "table" then return false end
    loadedUI = data
    return true
end
local configLoaded = loadUiState()

local saveTok = 0
local function requestSave()
    if not canFile then return end
    saveTok += 1
    local my = saveTok
    task.delay(1, function() if my == saveTok then saveUiState() end end)
end

----------------------------------------------------------------------
-- state + helpers
----------------------------------------------------------------------
local state = {
    speed = 1.5,
    magnet = false,
    pass = false,
    camlock = false,
    lock_drag = false,
    target = nil, -- Player or nil = nearest to me
    held = {},    -- [button] = Vector3 (drive pad)
    joy_dir = Vector3.new(0, 0, 0),
}

local conns = {}
local function bind(signal, fn)
    local c = signal:Connect(fn)
    table.insert(conns, c)
    return c
end

local function make(class, props, parent)
    local inst = Instance.new(class)
    for k, v in pairs(props) do inst[k] = v end
    if parent then inst.Parent = parent end
    return inst
end

local function round(inst, r)
    return make("UICorner", { CornerRadius = UDim.new(0, r) }, inst)
end

local function new_label(parent, text, size, color, xalign)
    local l = make("TextLabel", {
        BackgroundTransparency = 1,
        Text = text,
        TextColor3 = color or C.text,
        Font = Enum.Font.GothamMedium,
        TextSize = size or 12,
        TextXAlignment = xalign or Enum.TextXAlignment.Left,
        Size = UDim2.new(1, 0, 1, 0),
    }, parent)
    return l
end

local function soft_stroke(parent)
    return make("UIStroke", {
        Color = WHITE, Transparency = 0.93, Thickness = 1,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
    }, parent)
end

local function animate(obj, t, props, style, dir)
    local tw = TweenService:Create(obj, TweenInfo.new(t, style or EASE, dir or Enum.EasingDirection.Out), props)
    tw:Play()
    return tw
end

local function ripple(host, color)
    if not host or not host.Parent then return end
    local r = make("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 0.5, 0),
        Size = UDim2.new(0, 0, 0, 0),
        BackgroundColor3 = color or WHITE,
        BackgroundTransparency = 0.78,
        BorderSizePixel = 0,
    }, host)
    round(r, 1000)
    local sz = math.max(host.AbsoluteSize.X, host.AbsoluteSize.Y) * 1.7
    animate(r, 0.55, { Size = UDim2.new(0, sz, 0, sz), BackgroundTransparency = 1 })
    task.delay(0.6, function() if r then r:Destroy() end end)
end

local function hover_row(row, stroke, host)
    host.MouseEnter:Connect(function()
        animate(row, 0.18, { BackgroundColor3 = C.cardHover })
        animate(stroke, 0.18, { Color = C.accent, Transparency = 0.55 })
    end)
    host.MouseLeave:Connect(function()
        animate(row, 0.18, { BackgroundColor3 = C.card })
        animate(stroke, 0.18, { Color = WHITE, Transparency = 0.93 })
    end)
end

local function is_press(input)
    return input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch
end

local function is_move(input)
    return input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch
end

----------------------------------------------------------------------
-- root gui, camera restore, unload
----------------------------------------------------------------------
local gui = make("ScreenGui", {
    Name = GUI_NAME,
    ResetOnSpawn = false,
    IgnoreGuiInset = true,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    DisplayOrder = 50,
})
gui.Parent = gui_parent()

local function restore_camera()
    local cam = Workspace.CurrentCamera
    local char = LocalPlayer.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if cam and hum then cam.CameraSubject = hum end
end

local unloaded = false
local function unload()
    if unloaded then return end
    unloaded = true
    saveUiState()
    for _, c in ipairs(conns) do pcall(function() c:Disconnect() end) end
    table.clear(conns)
    if state.camlock then pcall(restore_camera) end
    gui:Destroy()
    _G.LwizzHubUnload = nil
end
_G.LwizzHubUnload = unload

-- forward declarations (toggles reference each other / are set from keybinds)
local magnet_set, pass_set, camlock_set
local refresh_target_label
local openWin, closeWin

----------------------------------------------------------------------
-- window shell (header + glow ring + sidebar + status bar, Arsenal layout)
----------------------------------------------------------------------
local FULL_W, FULL_H = 380, 300
local HEADER, SIDE_W, BAR = 40, 92, 26
local isMobile = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled

local function computeFit()
    local cam = Workspace.CurrentCamera
    if not cam then return 1 end
    local vp = cam.ViewportSize
    if vp.X < 50 or vp.Y < 50 then return 1 end
    return math.clamp(math.min((vp.X - 24) / FULL_W, (vp.Y - 24) / FULL_H), 0.5, 1)
end
local fit = computeFit()
local PAGE_POS = UDim2.new(0, SIDE_W + 16, 0, HEADER + 8)

local win = make("Frame", {
    AnchorPoint = Vector2.new(0.5, 0.5),
    Size = UDim2.new(0, FULL_W, 0, FULL_H),
    Position = UDim2.new(0.5, 0, 0.5, 0),
    BackgroundTransparency = 1,
}, gui)
local winScale = make("UIScale", { Scale = 0.6 * fit }, win)

local glow = make("Frame", {
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.new(0.5, 0, 0.5, 0),
    Size = UDim2.new(1, 22, 1, 22),
    BackgroundColor3 = WHITE,
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ZIndex = 0,
}, win)
round(glow, 26)
local gg = make("UIGradient", { Color = GRAD_RING }, glow)

local body = make("Frame", {
    Size = UDim2.new(1, 0, 1, 0),
    BackgroundColor3 = C.bg,
    BorderSizePixel = 0,
    ClipsDescendants = true,
    ZIndex = 1,
}, win)
round(body, 14)
local ws = make("UIStroke", { Color = WHITE, Thickness = 1.6 }, body)
local wg = make("UIGradient", { Color = GRAD_RING }, ws)

-- header
local header = make("Frame", {
    Size = UDim2.new(1, 0, 0, HEADER),
    BackgroundColor3 = WHITE,
    BorderSizePixel = 0,
}, body)
round(header, 14)
local hg = make("UIGradient", { Color = ColorSequence.new(C.panel, Color3.fromRGB(32, 23, 56)) }, header)
make("Frame", {
    Size = UDim2.new(1, 0, 0, 1), Position = UDim2.new(0, 0, 1, -1),
    BackgroundColor3 = WHITE, BackgroundTransparency = 0.9, BorderSizePixel = 0,
}, header)

local logoBox = make("Frame", {
    Size = UDim2.new(0, 28, 0, 28), Position = UDim2.new(0, 8, 0.5, -14),
    BackgroundColor3 = Color3.new(0, 0, 0), BorderSizePixel = 0, ClipsDescendants = true,
}, header)
round(logoBox, 8)
make("UIStroke", { Color = C.accent, Thickness = 1, Transparency = 0.35 }, logoBox)
if LOGO_IMG then
    make("ImageLabel", {
        BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0),
        Image = LOGO_IMG, ScaleType = Enum.ScaleType.Crop,
    }, logoBox)
else
    local logoLetter = new_label(logoBox, "LH", 13, C.accent2, Enum.TextXAlignment.Center)
    logoLetter.Font = TITLE_FONT
end

local title = new_label(header, TITLE_RICH, 16, WHITE)
title.RichText = true
title.Font = TITLE_FONT
title.Position = UDim2.new(0, 44, 0, 3)
title.Size = UDim2.new(0, 170, 0, 20)
local tagLine = new_label(header, "BLUE LOCK ASSIST", 8, C.sub)
tagLine.Position = UDim2.new(0, 45, 0, 24)
tagLine.Size = UDim2.new(0, 190, 0, 12)

local function head_btn(text, xoff, color, hover_color)
    local b = make("TextButton", {
        Size = UDim2.new(0, 24, 0, 24), Position = UDim2.new(1, xoff, 0.5, -12),
        BackgroundColor3 = color, Text = text, TextColor3 = WHITE,
        Font = Enum.Font.GothamBold, TextSize = 13, AutoButtonColor = false,
        ClipsDescendants = true,
    }, header)
    round(b, 8)
    b.MouseEnter:Connect(function() animate(b, 0.15, { BackgroundColor3 = hover_color }) end)
    b.MouseLeave:Connect(function() animate(b, 0.15, { BackgroundColor3 = color }) end)
    return b
end
local min_btn = head_btn("-", -58, C.off, C.accent)
local close_btn = head_btn("x", -30, Color3.fromRGB(150, 50, 65), C.danger)
bind(close_btn.Activated, function() ripple(close_btn) unload() end)

-- sidebar
local side = make("Frame", {
    Position = UDim2.new(0, 0, 0, HEADER),
    Size = UDim2.new(0, SIDE_W, 1, -(HEADER + BAR)),
    BackgroundColor3 = C.panel, BackgroundTransparency = 0.12, BorderSizePixel = 0,
}, body)
make("Frame", {
    Size = UDim2.new(0, 1, 1, 0), Position = UDim2.new(1, -1, 0, 0),
    BackgroundColor3 = WHITE, BackgroundTransparency = 0.94, BorderSizePixel = 0,
}, side)
local indicator = make("Frame", {
    Size = UDim2.new(0, 3, 0, 22), Position = UDim2.new(0, 0, 0, 11),
    BackgroundColor3 = WHITE, BorderSizePixel = 0,
}, side)
round(indicator, 2)
make("UIGradient", { Rotation = 90, Color = GRAD_ACCENT }, indicator)

-- status bar
local bar = make("Frame", {
    Size = UDim2.new(1, 0, 0, BAR), Position = UDim2.new(0, 0, 1, -BAR),
    BackgroundColor3 = C.panel, BackgroundTransparency = 0.05, BorderSizePixel = 0,
}, body)
round(bar, 14)
make("Frame", {
    Size = UDim2.new(1, 0, 0, 1), BackgroundColor3 = WHITE,
    BackgroundTransparency = 0.94, BorderSizePixel = 0,
}, bar)
local dot = make("Frame", {
    Size = UDim2.new(0, 7, 0, 7), Position = UDim2.new(0, 10, 0.5, -3.5),
    BackgroundColor3 = C.off, BorderSizePixel = 0,
}, bar)
round(dot, 4)
local status = new_label(bar, "● searching for ball...", 10, C.sub)
status.Position = UDim2.new(0, 24, 0, 0)
status.Size = UDim2.new(1, -140, 1, 0)
status.TextTruncate = Enum.TextTruncate.AtEnd
local hint = new_label(bar, isMobile and "tap orb to hide" or "RShift  hide", 9, C.sub, Enum.TextXAlignment.Right)
hint.Position = UDim2.new(1, -96, 0, 0)
hint.Size = UDim2.new(0, 88, 1, 0)

local last_active = nil
local function refresh_status_dot()
    local active = (state.magnet or state.pass or state.camlock) and true or false
    if last_active ~= active then
        last_active = active
        animate(dot, 0.25, { BackgroundColor3 = active and C.on or C.off })
    end
end

-- toast
local toastF = make("Frame", {
    Size = UDim2.new(0, 184, 0, 28), Position = UDim2.new(1, 12, 1, -66),
    BackgroundColor3 = C.panel, BorderSizePixel = 0, ZIndex = 20,
}, body)
round(toastF, 8)
local toastStroke = make("UIStroke", { Color = C.accent, Thickness = 1, Transparency = 0.25 }, toastF)
local toastBar = make("Frame", {
    Size = UDim2.new(0, 3, 1, -10), Position = UDim2.new(0, 6, 0, 5),
    BackgroundColor3 = WHITE, BorderSizePixel = 0, ZIndex = 21,
}, toastF)
round(toastBar, 2)
make("UIGradient", { Rotation = 90, Color = GRAD_ACCENT }, toastBar)
local toastL = new_label(toastF, "", 11, C.text)
toastL.Position = UDim2.new(0, 18, 0, 0)
toastL.Size = UDim2.new(1, -24, 1, 0)
toastL.ZIndex = 21
toastL.TextTruncate = Enum.TextTruncate.AtEnd

local toast_tok = 0
local function toast(text)
    toast_tok += 1
    local my = toast_tok
    toastL.Text = text
    animate(toastF, 0.35, { Position = UDim2.new(1, -194, 1, -66) }, Enum.EasingStyle.Back)
    task.delay(1.7, function()
        if my == toast_tok and toastF.Parent then
            animate(toastF, 0.3, { Position = UDim2.new(1, 12, 1, -66) })
        end
    end)
end

-- orb (minimized)
local orbH = make("Frame", {
    AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.new(0, 50, 0, 50),
    Position = win.Position, BackgroundTransparency = 1, Visible = false,
}, gui)
local orbScale = make("UIScale", { Scale = 1 }, orbH)
local orbGlow = make("Frame", {
    AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 0),
    Size = UDim2.new(1, 18, 1, 18), BackgroundColor3 = WHITE,
    BackgroundTransparency = 0.86, BorderSizePixel = 0,
}, orbH)
round(orbGlow, 1000)
local ogg = make("UIGradient", { Color = GRAD_RING }, orbGlow)
local orb = make("TextButton", {
    Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = C.panel,
    Text = LOGO_IMG and "" or "LH", TextColor3 = C.text, Font = Enum.Font.GothamBlack,
    TextSize = 20, AutoButtonColor = false,
}, orbH)
round(orb, 1000)
if LOGO_IMG then
    local oi = make("ImageLabel", {
        BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0),
        Image = LOGO_IMG, ScaleType = Enum.ScaleType.Crop,
    }, orb)
    round(oi, 1000)
end
local orbStroke = make("UIStroke", { Color = WHITE, Thickness = 2 }, orb)
local orbGrad = make("UIGradient", { Color = GRAD_RING }, orbStroke)
orb.MouseEnter:Connect(function() animate(orbScale, 0.2, { Scale = 1.1 }, Enum.EasingStyle.Back) end)
orb.MouseLeave:Connect(function() animate(orbScale, 0.2, { Scale = 1 }, Enum.EasingStyle.Back) end)

----------------------------------------------------------------------
-- smooth drag (goal + lerp, matches the Arsenal port's feel)
----------------------------------------------------------------------
local smoothers = {}
local function make_draggable(handle, target, shared_st)
    local st = shared_st or { dragged = false, goal = target.Position }
    local dragging, start_in, start_pos
    bind(handle.InputBegan, function(input)
        if not is_press(input) then return end
        if state.lock_drag then return end
        dragging, st.dragged = true, false
        start_in, start_pos = input.Position, st.goal
        local c
        c = input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
                if st.dragged then requestSave() end
                c:Disconnect()
            end
        end)
    end)
    bind(UserInputService.InputChanged, function(input)
        if dragging and is_move(input) then
            local d = input.Position - start_in
            if d.Magnitude > 6 then st.dragged = true end
            st.goal = UDim2.new(start_pos.X.Scale, start_pos.X.Offset + d.X, start_pos.Y.Scale, start_pos.Y.Offset + d.Y)
        end
    end)
    if not shared_st then smoothers[#smoothers + 1] = { st = st, target = target } end
    return st
end
local win_drag = make_draggable(header, win)
make_draggable(bar, win, win_drag)
local orb_drag = make_draggable(orb, orbH)

----------------------------------------------------------------------
-- open / close (window <-> orb)
----------------------------------------------------------------------
local busy = false
openWin = function()
    if busy then return end
    busy = true
    win.Position = orbH.Position
    win_drag.goal = orb_drag.goal
    orbH.Visible = false
    winScale.Scale = 0.7 * fit
    win.Visible = true
    animate(winScale, 0.45, { Scale = fit }, Enum.EasingStyle.Back)
    busy = false
end
closeWin = function()
    if busy or not win.Visible then return end
    busy = true
    orbH.Position = win.Position
    orb_drag.goal = win_drag.goal
    local t = animate(winScale, 0.22, { Scale = 0.55 * fit }, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
    t.Completed:Wait()
    win.Visible = false
    orbScale.Scale = 0.3
    orbH.Visible = true
    animate(orbScale, 0.4, { Scale = 1 }, Enum.EasingStyle.Back)
    busy = false
end
bind(min_btn.Activated, function() ripple(min_btn) task.spawn(closeWin) end)
bind(orb.Activated, function() if not orb_drag.dragged then openWin() end end)
do
    local cam = Workspace.CurrentCamera
    if cam then
        bind(cam:GetPropertyChangedSignal("ViewportSize"), function()
            fit = computeFit()
            if win.Visible and not busy then winScale.Scale = fit end
        end)
    end
end

----------------------------------------------------------------------
-- tabs / pages
----------------------------------------------------------------------
local pages, tab_buttons, tab_order = {}, {}, {}
local active_tab, current_page

local function select_tab(name)
    active_tab = name
    requestSave()
    for n, p in pairs(pages) do p.Visible = (n == name) end
    for n, b in pairs(tab_buttons) do
        local on = (n == name)
        animate(b, 0.2, { TextColor3 = on and C.text or C.sub, BackgroundTransparency = on and 0.35 or 1 })
    end
    local idx = table.find(tab_order, name) or 1
    animate(indicator, 0.35, { Position = UDim2.new(0, 0, 0, 11 + (idx - 1) * 33) }, Enum.EasingStyle.Back)
    local p = pages[name]
    p.Position = UDim2.new(0, SIDE_W + 32, 0, HEADER + 8)
    animate(p, 0.35, { Position = PAGE_POS })
end

local function new_tab(name)
    local idx = #tab_order + 1
    tab_order[idx] = name
    local b = make("TextButton", {
        Size = UDim2.new(1, -16, 0, 28), Position = UDim2.new(0, 8, 0, 8 + (idx - 1) * 33),
        BackgroundColor3 = C.card, BackgroundTransparency = 1, Text = name,
        TextColor3 = C.sub, Font = Enum.Font.GothamBold, TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Left, AutoButtonColor = false, ClipsDescendants = true,
    }, side)
    round(b, 8)
    make("UIPadding", { PaddingLeft = UDim.new(0, 14) }, b)
    b.MouseEnter:Connect(function()
        if active_tab ~= name then animate(b, 0.15, { TextColor3 = C.text, BackgroundTransparency = 0.7 }) end
    end)
    b.MouseLeave:Connect(function()
        if active_tab ~= name then animate(b, 0.15, { TextColor3 = C.sub, BackgroundTransparency = 1 }) end
    end)
    bind(b.Activated, function()
        if active_tab ~= name then ripple(b, C.accent) select_tab(name) end
    end)
    tab_buttons[name] = b

    local page = make("ScrollingFrame", {
        Position = PAGE_POS, Size = UDim2.new(1, -(SIDE_W + 24), 1, -(HEADER + BAR + 16)),
        BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 3,
        ScrollBarImageColor3 = C.accent, CanvasSize = UDim2.new(),
        AutomaticCanvasSize = Enum.AutomaticSize.Y, Visible = false,
    }, body)
    make("UIListLayout", { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }, page)
    make("UIPadding", { PaddingRight = UDim.new(0, 6), PaddingBottom = UDim.new(0, 6) }, page)
    pages[name] = page
    current_page = page
end

----------------------------------------------------------------------
-- components (card rows, toggle, button, slider -- Arsenal-style)
----------------------------------------------------------------------
local function card(h)
    local f = make("Frame", {
        Size = UDim2.new(1, 0, 0, h or 38), BackgroundColor3 = C.card,
        BorderSizePixel = 0, ClipsDescendants = true,
    }, current_page)
    round(f, 9)
    return f, soft_stroke(f)
end

local function add_toggle(text, default, on_change)
    local row, rs = card(34)
    local l = new_label(row, text, 12)
    l.Position = UDim2.new(0, 12, 0, 0)
    l.Size = UDim2.new(1, -70, 1, 0)
    local sw = make("Frame", {
        Size = UDim2.new(0, 40, 0, 20), Position = UDim2.new(1, -52, 0.5, -10),
        BorderSizePixel = 0,
    }, row)
    round(sw, 10)
    local knob = make("Frame", {
        Size = UDim2.new(0, 16, 0, 16), BackgroundColor3 = WHITE, BorderSizePixel = 0,
    }, sw)
    round(knob, 8)

    local value = default
    local function render(anim)
        local t = anim and 0.25 or 0
        TweenService:Create(sw, TweenInfo.new(t, EASE), { BackgroundColor3 = value and C.on or C.off }):Play()
        TweenService:Create(knob, TweenInfo.new(t, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
            { Position = value and UDim2.new(1, -18, 0, 2) or UDim2.new(0, 2, 0, 2) }):Play()
    end
    local function set(v, silent)
        value = v and true or false
        render(not silent)
        if not silent then on_change(value) end
    end
    render(false)

    local hit = make("TextButton", { Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Text = "" }, row)
    hover_row(row, rs, hit)
    bind(hit.Activated, function()
        set(not value)
        ripple(row, value and C.on or C.accent)
        refresh_status_dot()
    end)
    return set
end

local function add_button(text, color, on_click)
    local holder = make("Frame", { Size = UDim2.new(1, -6, 0, 32), BackgroundTransparency = 1, ClipsDescendants = true }, current_page)
    round(holder, 8)
    local fill = make("Frame", { Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = WHITE, BorderSizePixel = 0 }, holder)
    local g = make("UIGradient", { Color = ColorSequence.new(C.deep, color) }, fill)
    local b = make("TextButton", {
        Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Text = text,
        TextColor3 = WHITE, Font = Enum.Font.GothamBold, TextSize = 12, AutoButtonColor = false, ZIndex = 3,
    }, holder)
    b.MouseEnter:Connect(function()
        animate(g, 0.4, { Rotation = 25 })
        animate(fill, 0.15, { BackgroundTransparency = 0.15 })
    end)
    b.MouseLeave:Connect(function()
        animate(g, 0.4, { Rotation = 0 })
        animate(fill, 0.15, { BackgroundTransparency = 0 })
    end)
    bind(b.Activated, function() ripple(holder) on_click() end)
    return b
end

local function add_slider(text, min, max, default, fmt, on_change)
    local row, rs = card(46)
    hover_row(row, rs, row)
    local l = new_label(row, text, 12)
    l.Position = UDim2.new(0, 12, 0, 4)
    l.Size = UDim2.new(0.6, 0, 0, 20)
    local value_lbl = new_label(row, "", 12, C.on, Enum.TextXAlignment.Right)
    value_lbl.Position = UDim2.new(0.5, 0, 0, 4)
    value_lbl.Size = UDim2.new(0.5, -12, 0, 20)
    value_lbl.Font = Enum.Font.GothamBold
    local bar_bg = make("Frame", {
        Size = UDim2.new(1, -24, 0, 6), Position = UDim2.new(0, 12, 0, 32),
        BackgroundColor3 = C.off, BorderSizePixel = 0,
    }, row)
    round(bar_bg, 3)
    local fill = make("Frame", { Size = UDim2.new(0, 0, 1, 0), BackgroundColor3 = WHITE, BorderSizePixel = 0 }, bar_bg)
    round(fill, 3)
    make("UIGradient", { Color = GRAD_ACCENT }, fill)
    local knob = make("Frame", {
        Size = UDim2.new(0, 12, 0, 12), AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0, 0, 0.5, 0), BackgroundColor3 = WHITE, BorderSizePixel = 0, ZIndex = 2,
    }, bar_bg)
    round(knob, 6)
    local hit = make("TextButton", {
        Size = UDim2.new(1, 0, 0, 24), Position = UDim2.new(0, 0, 0, 22),
        BackgroundTransparency = 1, Text = "", ZIndex = 5,
    }, row)

    local function apply(v)
        v = math.clamp(v, min, max)
        local rel = (v - min) / (max - min)
        fill.Size = UDim2.new(rel, 0, 1, 0)
        knob.Position = UDim2.new(rel, 0, 0.5, 0)
        value_lbl.Text = fmt(v)
        on_change(v)
    end
    local function from_x(x)
        local rel = math.clamp((x - bar_bg.AbsolutePosition.X) / math.max(bar_bg.AbsoluteSize.X, 1), 0, 1)
        apply(math.floor((min + (max - min) * rel) * 10 + 0.5) / 10)
    end

    local dragging = false
    bind(hit.InputBegan, function(input)
        if not is_press(input) then return end
        dragging = true
        current_page.ScrollingEnabled = false
        from_x(input.Position.X)
        local c
        c = input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
                current_page.ScrollingEnabled = true
                c:Disconnect()
            end
        end)
    end)
    bind(UserInputService.InputChanged, function(input)
        if dragging and is_move(input) then from_x(input.Position.X) end
    end)
    apply(default)
end

----------------------------------------------------------------------
-- ball + player logic (unchanged from the original)
----------------------------------------------------------------------
local cached_ball, last_scan = nil, 0
local function get_ball()
    if cached_ball and cached_ball.Parent then return cached_ball end
    local now = os.clock()
    if now - last_scan < 0.5 then return nil end
    last_scan = now
    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj:IsA("BasePart") then
            local n = obj.Name:lower()
            if n == "ball" or n:find("football", 1, true) or n:find("soccer", 1, true) then
                cached_ball = obj
                return obj
            end
        end
    end
    cached_ball = nil
    return nil
end

local function local_root()
    local char = LocalPlayer.Character
    return char and char:FindFirstChild("HumanoidRootPart")
end

local function is_ball_held(ball)
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character then
            local root = p.Character:FindFirstChild("HumanoidRootPart")
            if root and (ball.Position - root.Position).Magnitude < 3.5 then return true end
        end
    end
    return ball:FindFirstChildOfClass("Weld")
        or ball:FindFirstChildOfClass("WeldConstraint")
        or ball:FindFirstChildOfClass("Motor6D")
        or false
end

local function player_list()
    local list = {}
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer then table.insert(list, p) end
    end
    table.sort(list, function(a, b) return a.DisplayName:lower() < b.DisplayName:lower() end)
    return list
end

local function pick_target_root(my_root)
    local t = state.target
    if t then
        local tr = t.Character and t.Character:FindFirstChild("HumanoidRootPart")
        return tr -- chosen player with no character -> no pass, no fallback
    end
    local best, best_d = nil, math.huge
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character then
            local pr = p.Character:FindFirstChild("HumanoidRootPart")
            if pr then
                local d = (pr.Position - my_root.Position).Magnitude
                if d < best_d then best, best_d = pr, d end
            end
        end
    end
    return best
end

local function push_ball_to_target(ball, my_root)
    local target_root = pick_target_root(my_root)
    if not target_root then return false end
    local delta = target_root.Position - ball.Position
    if delta.Magnitude < 1 then return false end
    pcall(function() ball.AssemblyLinearVelocity = delta.Unit * (state.speed * 35) end)
    return true
end

local function tp_ball(cf_fn, label)
    local ball = get_ball()
    if not ball then toast("ball not found") return end
    if is_ball_held(ball) then toast("ball is held") return end
    local cf = cf_fn()
    if not cf then return end
    ball.CFrame = cf
    toast(label)
end

----------------------------------------------------------------------
-- build tabs
----------------------------------------------------------------------
new_tab("Ball")
new_tab("Pass")
new_tab("TP")
new_tab("Misc")

----------------------------------------------------------------------
-- BALL tab
----------------------------------------------------------------------
current_page = pages.Ball

magnet_set = add_toggle("Loop magnet  [M]", false, function(v)
    state.magnet = v
    if v and state.pass then
        state.pass = false
        pass_set(false, true)
    end
    if not v and cached_ball then pcall(function() cached_ball.CanCollide = true end) end
    toast(v and "magnet on" or "magnet off")
end)

add_slider("Ball speed", 0.5, 15, state.speed,
    function(v) return tostring(math.floor(v * 10 + 0.5)) end,
    function(v) state.speed = v end)

do -- joystick drive pad (replaces directional buttons)
    local row, rs = card(104)
    hover_row(row, rs, row)
    local lbl = new_label(row, "JOYSTICK", 10, C.sub, Enum.TextXAlignment.Center)
    lbl.Position = UDim2.new(0, 66, 0, 34)
    lbl.Size = UDim2.new(0, 66, 0, 32)
    lbl.Font = Enum.Font.GothamBold

    local base = make("Frame", {
        Size = UDim2.new(0, 92, 0, 92), Position = UDim2.new(0, 94, 0, 22),
        BackgroundColor3 = C.off, BorderSizePixel = 0,
    }, row)
    round(base, 46)
    local base_dot = make("Frame", {
        Size = UDim2.new(0, 6, 0, 6), Position = UDim2.new(0.5, -3, 0.5, -3),
        BackgroundColor3 = C.sub, BorderSizePixel = 0, BackgroundTransparency = 0.5,
    }, base)
    round(base_dot, 1000)
    local knob = make("Frame", {
        Size = UDim2.new(0, 26, 0, 26), Position = UDim2.new(0.5, -13, 0.5, -13),
        BackgroundColor3 = C.accent, BorderSizePixel = 0,
    }, base)
    round(knob, 1000)
    make("UIStroke", { Color = WHITE, Thickness = 1, Transparency = 0.2 }, knob)

    state.joy_dir = Vector3.new(0, 0, 0)
    local joy_active = false

    local function update_joy(pos)
        local center = base.AbsolutePosition + base.AbsoluteSize / 2
        local radius = base.AbsoluteSize.X / 2
        local d = pos - center
        local mag = d.Magnitude
        local clamped
        if mag > 0 then
            clamped = d.Unit * math.min(mag, radius)
        else
            clamped = Vector3.new(0, 0, 0)
        end
        local rel = clamped / radius
        knob.Position = UDim2.new(0.5, clamped.X, 0.5, clamped.Y)
        state.joy_dir = Vector3.new(rel.X, 0, -rel.Y)
    end

    local function reset_joy()
        knob.Position = UDim2.new(0.5, -13, 0.5, -13)
        state.joy_dir = Vector3.new(0, 0, 0)
        joy_active = false
    end

    base.InputBegan:Connect(function(input)
        if state.magnet or state.pass then
            toast("turn off magnet / pass to drive")
            return
        end
        if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
            joy_active = true
            update_joy(input.Position)
        end
    end)

    bind(UserInputService.InputChanged, function(input)
        if not joy_active then return end
        if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseMovement then
            update_joy(input.Position)
        end
    end)

    bind(UserInputService.InputEnded, function(input)
        if not joy_active then return end
        if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
            reset_joy()
        end
    end)

    local function hold_btn(text, x, y, vec)
        local b = make("TextButton", {
            Size = UDim2.new(0, 52, 0, 32), Position = UDim2.new(0, x, 0, y),
            BackgroundColor3 = C.off, BorderSizePixel = 0, Text = text,
            TextColor3 = C.text, Font = Enum.Font.GothamBold, TextSize = 11,
            AutoButtonColor = false,
        }, row)
        round(b, 7)
        bind(b.InputBegan, function(input)
            if not is_press(input) then return end
            if state.magnet or state.pass then
                toast("turn off magnet / pass to drive")
                return
            end
            state.held[b] = vec
            animate(b, 0.15, { BackgroundColor3 = C.accent })
            local c
            c = input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    state.held[b] = nil
                    animate(b, 0.15, { BackgroundColor3 = C.off })
                    c:Disconnect()
                end
            end)
        end)
    end
    hold_btn("UP",  196, 32,  Vector3.new(0, 1, 0))
    hold_btn("DOWN", 196, 70,  Vector3.new(0, -1, 0))
end

camlock_set = add_toggle("Camera follows ball", false, function(v)
    state.camlock = v
    if not v then restore_camera() end
    toast(v and "camera locked on ball" or "camera released")
    refresh_status_dot()
end)

----------------------------------------------------------------------
-- PASS tab
----------------------------------------------------------------------
current_page = pages.Pass

pass_set = add_toggle("Auto pass  [P]", false, function(v)
    state.pass = v
    if v and state.magnet then
        state.magnet = false
        magnet_set(false, true)
    end
    toast(v and "auto pass on" or "auto pass off")
end)

do -- target picker
    local row, rs = card(34)
    hover_row(row, rs, row)
    local function arrow(text, x, step)
        local b = make("TextButton", {
            Size = UDim2.new(0, 26, 0, 24), Position = x,
            BackgroundColor3 = C.off, BorderSizePixel = 0, Text = text,
            TextColor3 = C.text, Font = Enum.Font.GothamBold, TextSize = 13,
            AutoButtonColor = false,
        }, row)
        round(b, 7)
        b.MouseEnter:Connect(function() animate(b, 0.15, { BackgroundColor3 = C.accent }) end)
        b.MouseLeave:Connect(function() animate(b, 0.15, { BackgroundColor3 = C.off }) end)
        bind(b.Activated, function()
            ripple(b)
            local list = player_list()
            local idx = 0
            for i, p in ipairs(list) do
                if p == state.target then idx = i break end
            end
            idx = (idx + step) % (#list + 1)
            state.target = (idx == 0) and nil or list[idx]
            refresh_target_label()
        end)
    end
    arrow("<", UDim2.new(0, 6, 0.5, -12), -1)
    arrow(">", UDim2.new(1, -32, 0.5, -12), 1)
    local target_lbl = new_label(row, "", 12, C.text, Enum.TextXAlignment.Center)
    target_lbl.Position = UDim2.new(0, 38, 0, 0)
    target_lbl.Size = UDim2.new(1, -76, 1, 0)
    target_lbl.TextTruncate = Enum.TextTruncate.AtEnd
    refresh_target_label = function()
        local t = state.target
        target_lbl.Text = t and (t.DisplayName .. " (@" .. t.Name .. ")") or "Nearest to me"
    end
    refresh_target_label()
end

add_button("Pass once", C.accent, function()
    local ball, root = get_ball(), local_root()
    if not ball or not root then toast("ball not found") return end
    if is_ball_held(ball) then toast("ball is held") return end
    toast(push_ball_to_target(ball, root) and "passed" or "no target")
end)

do
    local row = card(44)
    local l = new_label(row, "Pick a teammate with < >, or leave on \"Nearest\". Pass power follows Ball speed.", 10, C.sub)
    l.Position = UDim2.new(0, 10, 0, 0)
    l.Size = UDim2.new(1, -20, 1, 0)
    l.TextWrapped = true
end

----------------------------------------------------------------------
-- TP tab
----------------------------------------------------------------------
current_page = pages.TP

local function tp_to_feet()
    tp_ball(function()
        local root = local_root()
        return root and root.CFrame * CFrame.new(0, 0, -3)
    end, "ball → your feet")
end

add_button("Ball → my feet  [T]", C.accent2, tp_to_feet)
add_button("Ball → home goal", Color3.fromRGB(155, 89, 182), function()
    tp_ball(function() return HOME_CFRAME end, "ball → home")
end)
add_button("Ball → away goal", Color3.fromRGB(230, 126, 34), function()
    tp_ball(function() return AWAY_CFRAME end, "ball → away")
end)

----------------------------------------------------------------------
-- MISC tab
----------------------------------------------------------------------
current_page = pages.Misc

add_toggle("Lock window position", false, function(v)
    state.lock_drag = v
    toast(v and "window locked" or "window unlocked")
end)

do
    local row = card(78)
    local l = new_label(row, "RightShift  hide / show\nM  loop magnet\nP  auto pass\nT  ball to my feet", 11, C.sub)
    l.Position = UDim2.new(0, 10, 0, 0)
    l.Size = UDim2.new(1, -20, 1, 0)
    l.TextYAlignment = Enum.TextYAlignment.Center
end

add_button("Unload Lwizz Hub", C.danger, unload)

----------------------------------------------------------------------
-- keybinds
----------------------------------------------------------------------
bind(UserInputService.InputBegan, function(input, processed)
    if processed then return end
    local k = input.KeyCode
    if k == Enum.KeyCode.RightShift then
        task.spawn(function()
            if win.Visible then closeWin() else openWin() end
        end)
    elseif k == Enum.KeyCode.M then
        magnet_set(not state.magnet)
    elseif k == Enum.KeyCode.P then
        pass_set(not state.pass)
    elseif k == Enum.KeyCode.T then
        tp_to_feet()
    end
end)

bind(Players.PlayerRemoving, function(p)
    if p == state.target then
        state.target = nil
        refresh_target_label()
    end
end)

----------------------------------------------------------------------
-- main loop (game logic, same cadence as the original)
----------------------------------------------------------------------
local last_action, last_status = 0, 0

bind(RunService.Heartbeat, function()
    local now = os.clock()
    local ball = get_ball()
    local root = local_root()

    if now - last_status > 0.4 then
        last_status = now
        status.Text = ball and "● ball found" or "● ball not found"
        status.TextColor3 = ball and C.on or C.danger
    end

    if not (ball and root) then
        if state.camlock and not ball then camlock_set(false) end
        return
    end

    if state.camlock then
        local cam = Workspace.CurrentCamera
        if cam then
            cam.CameraType = Enum.CameraType.Custom
            if cam.CameraSubject ~= ball then cam.CameraSubject = ball end
        end
    end

    if is_ball_held(ball) then return end
    local ready = (now - last_action) >= 0.05

    if state.magnet then
        if not ready then return end
        last_action = now
        pcall(function()
            ball.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
            ball.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
            ball.CFrame = root.CFrame * CFrame.new(0, 0, -3)
        end)
        if firetouchinterest then
            local char = LocalPlayer.Character
            local leg = char:FindFirstChild("Left Leg") or char:FindFirstChild("Right Leg")
                or char:FindFirstChild("LeftLowerLeg") or char:FindFirstChild("RightLowerLeg") or root
            firetouchinterest(leg, ball, 0)
            firetouchinterest(leg, ball, 1)
        end
    elseif state.pass then
        if not ready then return end
        last_action = now
        push_ball_to_target(ball, root)
    elseif next(state.held) or state.joy_dir.Magnitude > 0 then
        local dir = Vector3.new(0, 0, 0)
        for _, v in pairs(state.held) do dir += v end
        dir += state.joy_dir
        local cam = Workspace.CurrentCamera
        if cam then
            local cf = cam.CFrame
            local mv = cf.LookVector * -dir.Z + cf.RightVector * dir.X + Vector3.new(0, dir.Y, 0)
            if mv.Magnitude > 0 then
                pcall(function() ball.AssemblyLinearVelocity = mv.Unit * (state.speed * 25) end)
            end
        end
    end
end)

----------------------------------------------------------------------
-- UI animation loop (window glow breathing, gradient ring rotation, drag smoothing)
----------------------------------------------------------------------
local t0 = os.clock()
bind(RunService.RenderStepped, function(dt)
    local a = 1 - math.exp(-dt * 18)
    for _, sm in ipairs(smoothers) do
        local tgt = sm.target
        if tgt.Visible then
            local cur, goal = tgt.Position, sm.st.goal
            if cur ~= goal then
                local dx = goal.X.Offset - cur.X.Offset
                local dy = goal.Y.Offset - cur.Y.Offset
                if cur.X.Scale == goal.X.Scale and cur.Y.Scale == goal.Y.Scale and math.abs(dx) + math.abs(dy) < 0.5 then
                    tgt.Position = goal
                else
                    tgt.Position = cur:Lerp(goal, a)
                end
            end
        end
    end

    local t = os.clock() - t0
    local rot = (t * 50) % 360
    wg.Rotation = rot
    gg.Rotation = rot
    ogg.Rotation = rot
    orbGrad.Rotation = rot
    local breathe = 0.5 + 0.5 * math.sin(t * 2)
    if win.Visible then
        glow.BackgroundTransparency = 0.9 - 0.05 * breathe
    end
    if orbH.Visible then
        orbStroke.Transparency = 0.1 + 0.3 * breathe
        orbGlow.BackgroundTransparency = 0.88 - 0.06 * breathe
    end
end)

----------------------------------------------------------------------
-- startup
----------------------------------------------------------------------
uiState.get = function()
    local g = win.Visible and win_drag.goal or orb_drag.goal
    return { pos = { g.X.Scale, g.X.Offset, g.Y.Scale, g.Y.Offset }, tab = active_tab }
end
if loadedUI and type(loadedUI.pos) == "table" then
    local ps = loadedUI.pos
    local ok_nums = type(ps[1]) == "number" and type(ps[2]) == "number" and type(ps[3]) == "number" and type(ps[4]) == "number"
    if ok_nums then
        local cam = Workspace.CurrentCamera
        if cam then
            local vp = cam.ViewportSize
            local ax, ay = ps[1] * vp.X + ps[2], ps[3] * vp.Y + ps[4]
            if ax > 40 and ax < vp.X - 40 and ay > 40 and ay < vp.Y - 40 then
                local pos = UDim2.new(ps[1], ps[2], ps[3], ps[4])
                win.Position, win_drag.goal = pos, pos
                orbH.Position, orb_drag.goal = pos, pos
            end
        end
    end
end
select_tab((loadedUI and type(loadedUI.tab) == "string" and pages[loadedUI.tab]) and loadedUI.tab or "Ball")
win.Visible = true
animate(winScale, 0.6, { Scale = fit }, Enum.EasingStyle.Back)
animate(glow, 0.8, { BackgroundTransparency = 0.9 })
task.delay(0.7, function()
    if gui.Parent then toast(configLoaded and "Lwizz Hub - position restored" or "Lwizz Hub loaded") end
end)
