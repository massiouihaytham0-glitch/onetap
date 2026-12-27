local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local VirtualUser = game:GetService("VirtualUser")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TeleportService = game:GetService("TeleportService")
local VIM; pcall(function() VIM = game:GetService("VirtualInputManager") end)
local player = Players.LocalPlayer

local cfg = {
    farm = false,
    slash = true,
    noclip = true,
    mTool = true,    -- tool:Activate()
    mClick = true,   -- click the screen (VIM + VirtualUser)
    mTouch = true,   -- firetouchinterest blade -> nape
    napeNames = { "nape", "weakspot", "weakpoint" },
    back = 3,
    up = 0,
    slashDelay = 0.12,
    hitRange = 15,           -- only swing when this close to the nape
    range = 5000,
    -- Movement: constant-speed tween only
    tweenSpeed = 80, -- studs/second
    fx = false,      -- glow, particles, animated borders (off = much smoother)
    boost = false,   -- FPS boost
    antiAfk = true,  -- stop Roblox from kicking you for being idle
    autoKick = false,   -- leave the server when it has more than autoKickLimit players
    autoKickLimit = 3,  -- kick yourself once OTHER players exceed this (you don't count)
    autoHop = false,    -- teleport to a small server instead of kicking when full
    autoHopLimit = 3,   -- hop when OTHER players exceed this (you don't count)
    autoExecute = false,-- re-run this script on the new server after hop
    -- Auto Reload
    reload = false,
    reloadInterval = 5,          -- seconds
    reloadRemoteName = "Reload", -- name of the reload RemoteEvent
    -- PvP aimlock
    aim = false,
    aimHold = false,       -- false = always locked while Aimlock is on; true = only while RMB / AIM button is held
    aimMode = "nearest",   -- "nearest" | "user"
    aimUser = "",          -- username or display name, "user" mode
    aimPart = "Head",      -- "Head" | "Torso" | "HumanoidRootPart"
    aimFov = 150,          -- px radius from screen center, "nearest" mode only
    aimSmooth = 0.35,      -- 0.05..1, 1 = snap
    aimRange = 600,        -- studs
    aimTeamCheck = true,
    aimWallCheck = true,
    aimShowFov = true,     -- draw the FOV circle on screen
    -- Player ESP
    esp = false,
    espChams = true,       -- Highlight outline + fill through walls
    espName = true,
    espHealth = true,
    espDist = true,
    espTeamCheck = true,   -- hide teammates
    espRange = 6000,       -- studs
    espFill = 0.75,        -- chams fill transparency, 1 = outline only
}

local AUTO_EXECUTE_URL = "https://api.jnkie.com/api/v1/luascripts/public/cd5cba799e76c4370869f0acdd257b2a59bd80fbbfcab96f5faf8a9e5fe40820/download"

local conns = {}
local function track(c) conns[#conns + 1] = c return c end

-- ========== CONFIG (auto save / auto load) ==========
-- Everything in cfg is saved automatically (every toggle, stepper and setting, including
-- Auto TP Nape), plus the window position and the open tab. Needs readfile/writefile/isfile.
local HttpService = game:GetService("HttpService")
local CONFIG_FILE = "lwizz_hub_config.json"
local canFile = (isfile and readfile and writefile) and true or false
local uiState = {}   -- uiState.get is filled in once the window exists
local loadedUI = nil -- window position / tab read from the saved file

local function saveConfig()
    if not canFile then return false end
    local data = {}
    for k, v in pairs(cfg) do
        local tv = type(v)
        if tv == "boolean" or tv == "number" or tv == "string" or tv == "table" then data[k] = v end
    end
    if uiState.get then
        local okU, ui = pcall(uiState.get)
        if okU then data.ui = ui end
    end
    local ok = pcall(function() writefile(CONFIG_FILE, HttpService:JSONEncode(data)) end)
    return ok
end

local function isStringList(t)
    if type(t) ~= "table" then return false end
    for _, v in ipairs(t) do
        if type(v) ~= "string" then return false end
    end
    return true
end

local function loadConfig()
    if not canFile then return false end
    local okE, exists = pcall(isfile, CONFIG_FILE)
    if not (okE and exists) then return false end
    local okR, raw = pcall(readfile, CONFIG_FILE)
    if not okR then return false end
    local okD, data = pcall(function() return HttpService:JSONDecode(raw) end)
    if not okD or type(data) ~= "table" then return false end
    for k, default in pairs(cfg) do
        local v = data[k]
        if v ~= nil and type(v) == type(default) then
            if type(v) ~= "table" or isStringList(v) then cfg[k] = v end
        end
    end
    if type(data.ui) == "table" then loadedUI = data.ui end
    -- sanity checks so a bad file can never break the script
    cfg.tweenSpeed = math.clamp(cfg.tweenSpeed, 10, 200)
    cfg.slashDelay = math.clamp(cfg.slashDelay, 0.03, 1)
    cfg.hitRange = math.clamp(cfg.hitRange, 5, 60)
    cfg.reloadInterval = math.clamp(cfg.reloadInterval, 1, 30)
    cfg.back = math.clamp(cfg.back, -15, 15)
    cfg.up = math.clamp(cfg.up, -15, 15)
    cfg.range = math.clamp(cfg.range, 10, 100000)
    cfg.aimFov = math.clamp(cfg.aimFov, 20, 1000)
    cfg.aimSmooth = math.clamp(cfg.aimSmooth, 0.05, 1)
    cfg.aimRange = math.clamp(cfg.aimRange, 20, 5000)
    if cfg.aimMode ~= "nearest" and cfg.aimMode ~= "user" then cfg.aimMode = "nearest" end
    if cfg.aimPart ~= "Head" and cfg.aimPart ~= "Torso" and cfg.aimPart ~= "HumanoidRootPart" then cfg.aimPart = "Head" end
    cfg.aimUser = cfg.aimUser:sub(1, 40)
    cfg.espRange = math.clamp(cfg.espRange, 50, 10000)
    cfg.espFill = math.clamp(cfg.espFill, 0, 1)
    cfg.autoKickLimit = math.clamp(cfg.autoKickLimit, 1, 50)
    cfg.autoHopLimit = math.clamp(cfg.autoHopLimit, 1, 50)
    return true
end

local saveTok = 0
local function requestSave() -- debounced: saves 1s after the last change
    if not canFile then return end
    saveTok += 1
    local my = saveTok
    task.delay(1, function() if my == saveTok then saveConfig() end end)
end

local configLoaded = loadConfig()

-- ========== THEME ==========
local C = {
    bg = Color3.fromRGB(4, 4, 7),
    panel = Color3.fromRGB(11, 9, 17),
    card = Color3.fromRGB(18, 14, 27),
    cardHover = Color3.fromRGB(28, 20, 44),
    deep = Color3.fromRGB(100, 10, 205),     -- dark purple from the banner
    accent = Color3.fromRGB(145, 35, 248),   -- LWIZZ purple (from the logo)
    accent2 = Color3.fromRGB(196, 132, 255), -- light violet highlight
    on = Color3.fromRGB(190, 120, 255),
    off = Color3.fromRGB(44, 38, 60),
    text = Color3.fromRGB(255, 255, 255),
    sub = Color3.fromRGB(150, 140, 175),
    danger = Color3.fromRGB(225, 70, 95),
}
local GRAD_ACCENT = ColorSequence.new({
    ColorSequenceKeypoint.new(0, C.deep),
    ColorSequenceKeypoint.new(0.6, C.accent),
    ColorSequenceKeypoint.new(1, C.accent2),
})
local GRAD_DANGER = ColorSequence.new(Color3.fromRGB(225, 70, 95), Color3.fromRGB(150, 40, 75))
local GRAD_RING = ColorSequence.new({
    ColorSequenceKeypoint.new(0, C.accent),
    ColorSequenceKeypoint.new(0.5, C.accent2),
    ColorSequenceKeypoint.new(1, C.accent),
})
local WHITE = Color3.new(1, 1, 1)

-- ========== BRAND ==========
-- Images: either a Roblox image asset ("rbxassetid://123" or just "123"),
-- or a PNG file name placed in your executor's workspace folder
-- (needs isfile + getcustomasset). If neither works, a text logo is used.
local BRAND = {
    name = "LWIZZ HUB",
    tagline = "THE WORLD OF SCRIPTS",
    logo = "lwizz_logo.png",
    banner = "lwizz_banner.png",
    -- remote logo: downloaded once, cached to a file, then shown like a local image
    logoUrl = "https://yt3.googleusercontent.com/GL7osEKSDtP9B31tJg4P76D7B6eFmcxnMiQvqugT3vUadRAzMrTMQxUlDFYBAiSx61xnXH2Osg=s160-c-k-c0x00ffffff-no-rj",
}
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
-- Downloads an image URL (JPEG or PNG only), checks the file header so an error page
-- never gets used, caches it to a file and returns a custom asset. nil on any failure.
local function fetchBody(url)
    if request then
        local ok, res = pcall(request, { Url = url, Method = "GET" })
        if ok and type(res) == "table" and type(res.Body) == "string" then return res.Body end
    end
    if game.HttpGet then
        local ok, body = pcall(function() return game:HttpGet(url) end)
        if ok and type(body) == "string" then return body end
    end
    return nil
end

local function resolveLogoUrl(url)
    if type(url) ~= "string" or url == "" then return nil end
    if not (writefile and getcustomasset) then return nil end
    local fileName, ext = "lwizz_logo_remote.jpg", nil
    if isfile then
        local okE, exists = pcall(isfile, fileName)
        if okE and exists then
            local okA, asset = pcall(getcustomasset, fileName)
            if okA and asset then return asset end
        end
    end
    local body = fetchBody(url)
    if not body or #body < 100 then return nil end
    if body:sub(1, 2) == "\255\216" then ext = "jpg"
    elseif body:sub(1, 4) == "\137PNG" then ext = "png"
    else return nil end -- not JPEG/PNG (error page, or webp which Roblox can't show)
    fileName = "lwizz_logo_remote." .. ext
    if not pcall(writefile, fileName, body) then return nil end
    local okA, asset = pcall(getcustomasset, fileName)
    return (okA and asset) or nil
end

local LOGO_IMG = resolveLogoUrl(BRAND.logoUrl) or resolveImage(BRAND.logo)
local BANNER_IMG = resolveImage(BRAND.banner)
local TITLE_FONT = Enum.Font.GothamBlack
pcall(function() TITLE_FONT = Enum.Font.Bodoni end)
local TITLE_RICH = 'LWIZZ <font color="rgb(145,35,248)">HUB</font>'

local EASE = Enum.EasingStyle.Quint
local function animate(obj, t, props, style, dir)
    local tw = TweenService:Create(obj, TweenInfo.new(t, style or EASE, dir or Enum.EasingDirection.Out), props)
    tw:Play()
    return tw
end
local function corner(i, r) local c = Instance.new("UICorner") c.CornerRadius = UDim.new(0, r) c.Parent = i return c end
local function lbl(parent, text, size, color, xalign)
    local l = Instance.new("TextLabel")
    l.BackgroundTransparency = 1
    l.Text = text
    l.TextColor3 = color or C.text
    l.Font = Enum.Font.GothamMedium
    l.TextSize = size or 12
    l.TextXAlignment = xalign or Enum.TextXAlignment.Left
    l.Parent = parent
    return l
end
local function softStroke(parent)
    local s = Instance.new("UIStroke")
    s.Color = WHITE
    s.Transparency = 0.93
    s.Thickness = 1
    s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    s.Parent = parent
    return s
end
local function ripple(host, color)
    if not host or not host.Parent then return end
    local r = Instance.new("Frame")
    r.AnchorPoint = Vector2.new(0.5, 0.5)
    r.Position = UDim2.new(0.5, 0, 0.5, 0)
    r.Size = UDim2.new(0, 0, 0, 0)
    r.BackgroundColor3 = color or WHITE
    r.BackgroundTransparency = 0.78
    r.BorderSizePixel = 0
    r.Parent = host
    local rc = Instance.new("UICorner") rc.CornerRadius = UDim.new(1, 0) rc.Parent = r
    local sz = math.max(host.AbsoluteSize.X, host.AbsoluteSize.Y) * 1.7
    animate(r, 0.55, { Size = UDim2.new(0, sz, 0, sz), BackgroundTransparency = 1 })
    task.delay(0.6, function() if r then r:Destroy() end end)
end

-- ========== GUI ROOT ==========
local parent = (gethui and gethui()) or player:WaitForChild("PlayerGui")
for _, n in ipairs({ "LwizzHub", "Nameless", "BlackcoreTitan" }) do
    local o = parent:FindFirstChild(n)
    if o then o:Destroy() end
end
local gui = Instance.new("ScreenGui")
gui.Name = "LwizzHub"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true -- GUI coordinates match viewport coordinates, so the FOV circle is exactly centered
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = parent

local FULL_W, FULL_H = 430, 350
local HEADER, SIDE_W, BAR = 42, 104, 30

-- mobile: no keyboard, so the window is scaled to fit the screen and hotkeys get touch equivalents
local isMobile = UIS.TouchEnabled and not UIS.KeyboardEnabled
local function computeFit()
    local cam = workspace.CurrentCamera
    if not cam then return 1 end
    local vp = cam.ViewportSize
    if vp.X < 50 or vp.Y < 50 then return 1 end
    return math.clamp(math.min((vp.X - 24) / FULL_W, (vp.Y - 24) / FULL_H), 0.5, 1)
end
local fit = computeFit()

local PAGE_POS = UDim2.new(0, SIDE_W + 8, 0, HEADER + 8)

-- window holder (drag target, scales for pop animation)
local win = Instance.new("Frame")
win.AnchorPoint = Vector2.new(0.5, 0.5)
win.Size = UDim2.new(0, FULL_W, 0, FULL_H)
win.Position = UDim2.new(0.5, 0, 0.5, 0)
win.BackgroundTransparency = 1
win.Parent = gui
local winScale = Instance.new("UIScale")
winScale.Scale = 0.6 * fit
winScale.Parent = win

-- soft glow layers behind the window
local glow = Instance.new("Frame")
glow.AnchorPoint = Vector2.new(0.5, 0.5)
glow.Position = UDim2.new(0.5, 0, 0.5, 0)
glow.Size = UDim2.new(1, 22, 1, 22)
glow.BackgroundColor3 = WHITE
glow.BackgroundTransparency = 1
glow.BorderSizePixel = 0
glow.ZIndex = 0
glow.Parent = win
corner(glow, 26)
local gg = Instance.new("UIGradient") gg.Color = GRAD_RING gg.Parent = glow
local glow2 = Instance.new("Frame")
glow2.AnchorPoint = Vector2.new(0.5, 0.5)
glow2.Position = UDim2.new(0.5, 0, 0.5, 0)
glow2.Size = UDim2.new(1, 46, 1, 46)
glow2.BackgroundColor3 = WHITE
glow2.BackgroundTransparency = 1
glow2.BorderSizePixel = 0
glow2.ZIndex = 0
glow2.Parent = win
corner(glow2, 36)
local gg2 = Instance.new("UIGradient") gg2.Color = GRAD_RING gg2.Parent = glow2

-- window body
local body = Instance.new("Frame")
body.Size = UDim2.new(1, 0, 1, 0)
body.BackgroundColor3 = C.bg
body.BorderSizePixel = 0
body.ClipsDescendants = true
body.ZIndex = 1
body.Parent = win
corner(body, 14)
local ws = Instance.new("UIStroke")
ws.Color = WHITE
ws.Thickness = 1.6
ws.Parent = body
local wg = Instance.new("UIGradient")
wg.Color = GRAD_RING
wg.Parent = ws

-- floating particles (behind everything)
local fx = Instance.new("Frame")
fx.Size = UDim2.new(1, 0, 1, 0)
fx.BackgroundTransparency = 1
fx.ClipsDescendants = true
fx.ZIndex = 0
fx.Parent = body
local particles = {}
for i = 1, 18 do
    local sz = math.random(2, 4)
    local p = Instance.new("Frame")
    p.Size = UDim2.new(0, sz, 0, sz)
    p.BackgroundColor3 = (i % 2 == 0) and C.accent or C.accent2
    p.BackgroundTransparency = 0.55 + math.random() * 0.35
    p.BorderSizePixel = 0
    p.Parent = fx
    corner(p, 2)
    particles[i] = { f = p, x = math.random(), y = math.random(), v = 0.02 + math.random() * 0.05, ph = math.random() * 6.28 }
end

local function setFX(v)
    cfg.fx = v
    glow.Visible = v
    glow2.Visible = v
    fx.Visible = v
end

-- header
local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, HEADER)
header.BackgroundColor3 = WHITE
header.BorderSizePixel = 0
header.Parent = body
corner(header, 14)
local hg = Instance.new("UIGradient")
hg.Color = ColorSequence.new(C.panel, Color3.fromRGB(32, 23, 56))
hg.Parent = header
local hline = Instance.new("Frame")
hline.Size = UDim2.new(1, 0, 0, 1)
hline.Position = UDim2.new(0, 0, 1, -1)
hline.BackgroundColor3 = WHITE
hline.BackgroundTransparency = 0.9
hline.BorderSizePixel = 0
hline.Parent = header

local logoBox = Instance.new("Frame")
logoBox.Size = UDim2.new(0, 30, 0, 30)
logoBox.Position = UDim2.new(0, 10, 0.5, -15)
logoBox.BackgroundColor3 = Color3.new(0, 0, 0)
logoBox.BorderSizePixel = 0
logoBox.ClipsDescendants = true
logoBox.Parent = header
corner(logoBox, 8)
local logoStroke = Instance.new("UIStroke")
logoStroke.Color = C.accent
logoStroke.Thickness = 1
logoStroke.Transparency = 0.35
logoStroke.Parent = logoBox
if LOGO_IMG then
    local li = Instance.new("ImageLabel")
    li.BackgroundTransparency = 1
    li.Size = UDim2.new(1, 0, 1, 0)
    li.Image = LOGO_IMG
    li.ScaleType = Enum.ScaleType.Crop
    li.Parent = logoBox
    corner(li, 8)
else
    local lm = lbl(logoBox, "LH", 13, C.accent2, Enum.TextXAlignment.Center)
    lm.Font = TITLE_FONT
    lm.Size = UDim2.new(1, 0, 1, 0)
end

local title = lbl(header, TITLE_RICH, 17, WHITE)
title.RichText = true
title.Font = TITLE_FONT
title.Position = UDim2.new(0, 48, 0, 3)
title.Size = UDim2.new(0, 170, 0, 22)
local tagLine = lbl(header, BRAND.tagline, 8, C.sub)
tagLine.Position = UDim2.new(0, 49, 0, 26)
tagLine.Size = UDim2.new(0, 170, 0, 12)

local function headBtn(txt, xoff, col, hoverCol)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0, 26, 0, 26)
    b.Position = UDim2.new(1, xoff, 0.5, -13)
    b.BackgroundColor3 = col
    b.Text = txt
    b.TextColor3 = WHITE
    b.Font = Enum.Font.GothamBold
    b.TextSize = 14
    b.AutoButtonColor = false
    b.ClipsDescendants = true
    b.Parent = header
    corner(b, 8)
    b.MouseEnter:Connect(function() animate(b, 0.15, { BackgroundColor3 = hoverCol }) end)
    b.MouseLeave:Connect(function() animate(b, 0.15, { BackgroundColor3 = col }) end)
    b.MouseButton1Click:Connect(function() ripple(b) end)
    return b
end
local minBtn = headBtn("-", -64, C.off, C.accent)
local closeBtn = headBtn("x", -34, Color3.fromRGB(150, 50, 65), C.danger)

-- sidebar
local side = Instance.new("Frame")
side.Position = UDim2.new(0, 0, 0, HEADER)
side.Size = UDim2.new(0, SIDE_W, 1, -(HEADER + BAR))
side.BackgroundColor3 = C.panel
side.BackgroundTransparency = 0.12
side.BorderSizePixel = 0
side.Parent = body
local sline = Instance.new("Frame")
sline.Size = UDim2.new(0, 1, 1, 0)
sline.Position = UDim2.new(1, -1, 0, 0)
sline.BackgroundColor3 = WHITE
sline.BackgroundTransparency = 0.94
sline.BorderSizePixel = 0
sline.Parent = side
local indicator = Instance.new("Frame")
indicator.Size = UDim2.new(0, 3, 0, 22)
indicator.Position = UDim2.new(0, 0, 0, 11)
indicator.BackgroundColor3 = WHITE
indicator.BorderSizePixel = 0
indicator.Parent = side
corner(indicator, 2)
local ig = Instance.new("UIGradient")
ig.Rotation = 90
ig.Color = GRAD_ACCENT
ig.Parent = indicator

-- status bar
local bar = Instance.new("Frame")
bar.Size = UDim2.new(1, 0, 0, BAR)
bar.Position = UDim2.new(0, 0, 1, -BAR)
bar.BackgroundColor3 = C.panel
bar.BackgroundTransparency = 0.05
bar.BorderSizePixel = 0
bar.Parent = body
corner(bar, 14)
local bline = Instance.new("Frame")
bline.Size = UDim2.new(1, 0, 0, 1)
bline.BackgroundColor3 = WHITE
bline.BackgroundTransparency = 0.94
bline.BorderSizePixel = 0
bline.Parent = bar
local dot = Instance.new("Frame")
dot.Size = UDim2.new(0, 8, 0, 8)
dot.Position = UDim2.new(0, 12, 0.5, -4)
dot.BackgroundColor3 = C.off
dot.BorderSizePixel = 0
dot.Parent = bar
corner(dot, 4)
local status = lbl(bar, "idle", 11, C.sub)
status.Position = UDim2.new(0, 28, 0, 0)
status.Size = UDim2.new(1, -250, 1, 0)
status.TextTruncate = Enum.TextTruncate.AtEnd
local fpsLabel = lbl(bar, "", 10, C.sub, Enum.TextXAlignment.Right)
fpsLabel.Position = UDim2.new(1, -225, 0, 0)
fpsLabel.Size = UDim2.new(0, 115, 1, 0)
local hint = lbl(bar, isMobile and "tap -  hide" or "RShift  hide", 10, C.sub, Enum.TextXAlignment.Right)
hint.Position = UDim2.new(1, -105, 0, 0)
hint.Size = UDim2.new(0, 95, 1, 0)

local lastActive
local function setStatus(t)
    local active = (cfg.farm or cfg.reload or cfg.aim) and true or false
    if status.Text == t and lastActive == active then return end
    status.Text = t
    if lastActive ~= active then
        lastActive = active
        animate(dot, 0.25, { BackgroundColor3 = active and C.on or C.off })
    end
end

-- toast
local toastF = Instance.new("Frame")
toastF.Size = UDim2.new(0, 184, 0, 28)
toastF.Position = UDim2.new(1, 12, 1, -70)
toastF.BackgroundColor3 = C.panel
toastF.BorderSizePixel = 0
toastF.ZIndex = 20
toastF.Parent = body
corner(toastF, 8)
local toastStroke = Instance.new("UIStroke")
toastStroke.Color = C.accent
toastStroke.Thickness = 1
toastStroke.Transparency = 0.25
toastStroke.Parent = toastF
local toastBar = Instance.new("Frame")
toastBar.Size = UDim2.new(0, 3, 1, -10)
toastBar.Position = UDim2.new(0, 6, 0, 5)
toastBar.BackgroundColor3 = WHITE
toastBar.BorderSizePixel = 0
toastBar.ZIndex = 21
toastBar.Parent = toastF
corner(toastBar, 2)
local tbg = Instance.new("UIGradient") tbg.Rotation = 90 tbg.Color = GRAD_ACCENT tbg.Parent = toastBar
local toastL = lbl(toastF, "", 11, C.text, Enum.TextXAlignment.Left)
toastL.Position = UDim2.new(0, 18, 0, 0)
toastL.Size = UDim2.new(1, -24, 1, 0)
toastL.ZIndex = 21
toastL.TextTruncate = Enum.TextTruncate.AtEnd
local toastTok = 0
local function toast(text)
    toastTok += 1
    local my = toastTok
    toastL.Text = text
    animate(toastF, 0.35, { Position = UDim2.new(1, -194, 1, -70) }, Enum.EasingStyle.Back)
    task.delay(1.7, function()
        if my == toastTok and toastF.Parent then
            animate(toastF, 0.3, { Position = UDim2.new(1, 12, 1, -70) })
        end
    end)
end

-- Orb (closed mode)
local orbH = Instance.new("Frame")
orbH.AnchorPoint = Vector2.new(0.5, 0.5)
orbH.Size = UDim2.new(0, 54, 0, 54)
orbH.Position = win.Position
orbH.BackgroundTransparency = 1
orbH.Visible = false
orbH.Parent = gui
local orbScale = Instance.new("UIScale") orbScale.Scale = 1 orbScale.Parent = orbH
local orbGlow = Instance.new("Frame")
orbGlow.AnchorPoint = Vector2.new(0.5, 0.5)
orbGlow.Position = UDim2.new(0.5, 0, 0.5, 0)
orbGlow.Size = UDim2.new(1, 20, 1, 20)
orbGlow.BackgroundColor3 = WHITE
orbGlow.BackgroundTransparency = 0.86
orbGlow.BorderSizePixel = 0
orbGlow.Parent = orbH
local ogc = Instance.new("UICorner") ogc.CornerRadius = UDim.new(1, 0) ogc.Parent = orbGlow
local ogg = Instance.new("UIGradient") ogg.Color = GRAD_RING ogg.Parent = orbGlow
local orb = Instance.new("TextButton")
orb.Size = UDim2.new(1, 0, 1, 0)
orb.BackgroundColor3 = C.panel
orb.Text = LOGO_IMG and "" or "LH"
orb.TextColor3 = C.text
orb.Font = Enum.Font.GothamBlack
orb.TextSize = 22
orb.AutoButtonColor = false
orb.Parent = orbH
local oc = Instance.new("UICorner") oc.CornerRadius = UDim.new(1, 0) oc.Parent = orb
if LOGO_IMG then
    local oi = Instance.new("ImageLabel")
    oi.BackgroundTransparency = 1
    oi.Size = UDim2.new(1, 0, 1, 0)
    oi.Image = LOGO_IMG
    oi.ScaleType = Enum.ScaleType.Crop
    oi.Parent = orb
    local oic = Instance.new("UICorner") oic.CornerRadius = UDim.new(1, 0) oic.Parent = oi
end
local orbStroke = Instance.new("UIStroke")
orbStroke.Color = WHITE
orbStroke.Thickness = 2
orbStroke.Parent = orb
local orbGrad = Instance.new("UIGradient")
orbGrad.Color = GRAD_RING
orbGrad.Parent = orbStroke
orb.MouseEnter:Connect(function() animate(orbScale, 0.2, { Scale = 1.12 }, Enum.EasingStyle.Back) end)
orb.MouseLeave:Connect(function() animate(orbScale, 0.2, { Scale = 1 }, Enum.EasingStyle.Back) end)

-- ========== DRAG (smooth lerp) ==========
local smoothers = {}
-- sharedSt: pass another handle's state to make this handle move the same target
local function makeDraggable(handle, target, sharedSt)
    local st = sharedSt or { dragged = false, goal = target.Position }
    local dragging, startIn, startPos
    track(handle.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            dragging, st.dragged = true, false
            startIn, startPos = i.Position, st.goal
            i.Changed:Connect(function()
                if i.UserInputState == Enum.UserInputState.End then
                    dragging = false
                    if st.dragged then requestSave() end
                end
            end)
        end
    end))
    track(UIS.InputChanged:Connect(function(i)
        if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
            local d = i.Position - startIn
            if d.Magnitude > 6 then st.dragged = true end
            st.goal = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
        end
    end))
    if not sharedSt then smoothers[#smoothers + 1] = { st = st, target = target } end
    return st
end
local winDrag = makeDraggable(header, win)
makeDraggable(bar, win, winDrag) -- bottom status bar moves the window too
local orbDrag = makeDraggable(orb, orbH)

-- ========== OPEN / CLOSE ==========
local busy = false
local function openWin()
    if busy then return end
    busy = true
    win.Position = orbH.Position
    winDrag.goal = orbDrag.goal
    orbH.Visible = false
    winScale.Scale = 0.7 * fit
    win.Visible = true
    animate(winScale, 0.45, { Scale = fit }, Enum.EasingStyle.Back)
    busy = false
end
local function closeWin()
    if busy or not win.Visible then return end
    busy = true
    orbH.Position = win.Position
    orbDrag.goal = winDrag.goal
    local t = animate(winScale, 0.22, { Scale = 0.55 * fit }, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
    t.Completed:Wait()
    win.Visible = false
    orbScale.Scale = 0.3
    orbH.Visible = true
    animate(orbScale, 0.4, { Scale = 1 }, Enum.EasingStyle.Back)
    busy = false
end
minBtn.MouseButton1Click:Connect(function() task.spawn(closeWin) end)
orb.MouseButton1Click:Connect(function() if not orbDrag.dragged then openWin() end end)
track(UIS.InputBegan:Connect(function(i, gp)
    if gp then return end
    if i.KeyCode == Enum.KeyCode.RightShift then
        task.spawn(function()
            if win.Visible then closeWin() else openWin() end
        end)
    end
end))

-- keep the window fitted when the screen rotates or resizes
do
    local cam = workspace.CurrentCamera
    if cam then
        track(cam:GetPropertyChangedSignal("ViewportSize"):Connect(function()
            fit = computeFit()
            if win.Visible and not busy then winScale.Scale = fit end
        end))
    end
end

-- ========== TABS / PAGES ==========
local pages, tabBtns, tabOrder = {}, {}, {}
local currentPage
local activeTab

local function selectTab(name)
    activeTab = name
    requestSave()
    for n, p in pairs(pages) do p.Visible = (n == name) end
    for n, b in pairs(tabBtns) do
        local on = (n == name)
        animate(b, 0.2, { TextColor3 = on and C.text or C.sub, BackgroundTransparency = on and 0.35 or 1 })
    end
    local idx = table.find(tabOrder, name) or 1
    animate(indicator, 0.35, { Position = UDim2.new(0, 0, 0, 11 + (idx - 1) * 33) }, Enum.EasingStyle.Back)
    local p = pages[name]
    p.Position = UDim2.new(0, SIDE_W + 24, 0, HEADER + 8)
    animate(p, 0.35, { Position = PAGE_POS })
end

local function newTab(name)
    local idx = #tabOrder + 1
    tabOrder[idx] = name

    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, -16, 0, 28)
    b.Position = UDim2.new(0, 8, 0, 8 + (idx - 1) * 33)
    b.BackgroundColor3 = C.card
    b.BackgroundTransparency = 1
    b.Text = name
    b.TextColor3 = C.sub
    b.Font = Enum.Font.GothamBold
    b.TextSize = 12
    b.TextXAlignment = Enum.TextXAlignment.Left
    b.AutoButtonColor = false
    b.ClipsDescendants = true
    b.Parent = side
    corner(b, 8)
    local bp = Instance.new("UIPadding")
    bp.PaddingLeft = UDim.new(0, 14)
    bp.Parent = b
    b.MouseEnter:Connect(function()
        if activeTab ~= name then animate(b, 0.15, { TextColor3 = C.text, BackgroundTransparency = 0.7 }) end
    end)
    b.MouseLeave:Connect(function()
        if activeTab ~= name then animate(b, 0.15, { TextColor3 = C.sub, BackgroundTransparency = 1 }) end
    end)
    b.MouseButton1Click:Connect(function()
        if activeTab ~= name then ripple(b, C.accent) selectTab(name) end
    end)
    tabBtns[name] = b

    local page = Instance.new("ScrollingFrame")
    page.Position = PAGE_POS
    page.Size = UDim2.new(1, -(SIDE_W + 16), 1, -(HEADER + BAR + 16))
    page.BackgroundTransparency = 1
    page.BorderSizePixel = 0
    page.ScrollBarThickness = 3
    page.ScrollBarImageColor3 = C.accent
    page.CanvasSize = UDim2.new()
    page.AutomaticCanvasSize = Enum.AutomaticSize.Y
    page.ScrollingDirection = Enum.ScrollingDirection.Y
    page.Visible = false
    page.Parent = body
    local pl = Instance.new("UIListLayout") pl.Padding = UDim.new(0, 6) pl.Parent = page
    local pp = Instance.new("UIPadding") pp.PaddingRight = UDim.new(0, 6) pp.PaddingBottom = UDim.new(0, 6) pp.Parent = page
    pages[name] = page
    currentPage = page
end

-- ========== UI COMPONENTS ==========
local function card(h)
    local f = Instance.new("Frame")
    f.Size = UDim2.new(1, 0, 0, h or 38)
    f.BackgroundColor3 = C.card
    f.BorderSizePixel = 0
    f.ClipsDescendants = true
    f.Parent = currentPage
    corner(f, 9)
    local s = softStroke(f)
    return f, s
end

local function section(text)
    local f = Instance.new("Frame")
    f.Size = UDim2.new(1, 0, 0, 18)
    f.BackgroundTransparency = 1
    f.Parent = currentPage
    local barL = Instance.new("Frame")
    barL.Size = UDim2.new(0, 3, 0, 10)
    barL.Position = UDim2.new(0, 2, 0.5, -5)
    barL.BackgroundColor3 = WHITE
    barL.BorderSizePixel = 0
    barL.Parent = f
    corner(barL, 2)
    local bg2 = Instance.new("UIGradient") bg2.Rotation = 90 bg2.Color = GRAD_ACCENT bg2.Parent = barL
    local l = lbl(f, string.upper(text), 10, C.accent)
    l.Position = UDim2.new(0, 12, 0, 0)
    l.Size = UDim2.new(1, -12, 1, 0)
    l.Font = Enum.Font.GothamBold
end

local function hoverRow(row, stroke, host)
    host.MouseEnter:Connect(function()
        animate(row, 0.18, { BackgroundColor3 = C.cardHover })
        animate(stroke, 0.18, { Color = C.accent, Transparency = 0.55 })
    end)
    host.MouseLeave:Connect(function()
        animate(row, 0.18, { BackgroundColor3 = C.card })
        animate(stroke, 0.18, { Color = WHITE, Transparency = 0.93 })
    end)
end

local function addToggle(text, init, cb)
    local row, rs = card(38)
    local l = lbl(row, text, 12)
    l.Position = UDim2.new(0, 12, 0, 0)
    l.Size = UDim2.new(1, -70, 1, 0)
    local sw = Instance.new("Frame")
    sw.Size = UDim2.new(0, 42, 0, 22)
    sw.Position = UDim2.new(1, -54, 0.5, -11)
    sw.BorderSizePixel = 0
    sw.Parent = row
    corner(sw, 11)
    local knob = Instance.new("Frame")
    knob.Size = UDim2.new(0, 18, 0, 18)
    knob.BackgroundColor3 = WHITE
    knob.BorderSizePixel = 0
    knob.Parent = sw
    corner(knob, 9)
    local state = init
    local function render(anim)
        local t = anim and 0.28 or 0
        TweenService:Create(sw, TweenInfo.new(t, EASE), { BackgroundColor3 = state and C.on or C.off }):Play()
        TweenService:Create(knob, TweenInfo.new(t, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
            { Position = state and UDim2.new(1, -20, 0, 2) or UDim2.new(0, 2, 0, 2) }):Play()
    end
    render(false)
    local btn = Instance.new("TextButton")
    btn.BackgroundTransparency = 1
    btn.Size = UDim2.new(1, 0, 1, 0)
    btn.Text = ""
    btn.Parent = row
    hoverRow(row, rs, btn)
    btn.MouseButton1Click:Connect(function()
        state = not state
        render(true)
        ripple(row, state and C.on or C.accent)
        toast(text .. (state and "  ON" or "  OFF"))
        cb(state)
        requestSave()
    end)
    return function(v) state = v render(true) end
end

local function addStepper(text, value, minV, maxV, step, fmt, cb)
    local row, rs = card(38)
    local l = lbl(row, text, 12)
    l.Position = UDim2.new(0, 12, 0, 0)
    l.Size = UDim2.new(0.4, 0, 1, 0)
    hoverRow(row, rs, row)
    local function sb(t, x)
        local b = Instance.new("TextButton")
        b.Size = UDim2.new(0, 26, 0, 26)
        b.Position = UDim2.new(1, x, 0.5, -13)
        b.BackgroundColor3 = C.off
        b.Text = t
        b.TextColor3 = WHITE
        b.Font = Enum.Font.GothamBold
        b.TextSize = 14
        b.AutoButtonColor = false
        b.ClipsDescendants = true
        b.Parent = row
        corner(b, 7)
        b.MouseEnter:Connect(function() animate(b, 0.15, { BackgroundColor3 = C.accent }) end)
        b.MouseLeave:Connect(function() animate(b, 0.15, { BackgroundColor3 = C.off }) end)
        return b
    end
    local minus, plus = sb("-", -108), sb("+", -36)
    local val = lbl(row, "", 12, C.text, Enum.TextXAlignment.Center)
    val.Position = UDim2.new(1, -80, 0, 0)
    val.Size = UDim2.new(0, 42, 1, 0)
    local function render() val.Text = string.format(fmt, value) end
    render()
    local function change(d, btn)
        value = math.clamp(math.floor((value + d) * 100 + 0.5) / 100, minV, maxV)
        render()
        ripple(btn)
        val.TextColor3 = C.accent2
        animate(val, 0.35, { TextColor3 = C.text })
        cb(value)
        requestSave()
    end
    minus.MouseButton1Click:Connect(function() change(-step, minus) end)
    plus.MouseButton1Click:Connect(function() change(step, plus) end)
end

local function addTextBox(text, init, placeholder, cb)
    local row, rs = card(38)
    local l = lbl(row, text, 12)
    l.Position = UDim2.new(0, 12, 0, 0)
    l.Size = UDim2.new(0.4, 0, 1, 0)
    hoverRow(row, rs, row)
    local box = Instance.new("TextBox")
    box.Size = UDim2.new(0, 124, 0, 26)
    box.Position = UDim2.new(1, -136, 0.5, -13)
    box.BackgroundColor3 = C.off
    box.Text = init or ""
    box.PlaceholderText = placeholder or ""
    box.PlaceholderColor3 = C.sub
    box.TextColor3 = WHITE
    box.Font = Enum.Font.GothamMedium
    box.TextSize = 12
    box.ClearTextOnFocus = false
    box.TextTruncate = Enum.TextTruncate.AtEnd
    box.Parent = row
    corner(box, 7)
    box.FocusLost:Connect(function(enter)
        local v = box.Text:match("^%s*(.-)%s*$")
        box.Text = v
        cb(v, enter)
        requestSave()
    end)
    return box
end

-- returns the text button and its gradient (swap colors via g.Color)
local function addButton(text, cb)
    local holder = Instance.new("Frame")
    holder.Size = UDim2.new(1, 0, 0, 36)
    holder.BackgroundTransparency = 1
    holder.ClipsDescendants = true
    holder.Parent = currentPage
    corner(holder, 9)
    local fill = Instance.new("Frame")
    fill.Size = UDim2.new(1, 0, 1, 0)
    fill.BackgroundColor3 = WHITE
    fill.BorderSizePixel = 0
    fill.ZIndex = 1
    fill.Parent = holder
    local g = Instance.new("UIGradient")
    g.Color = GRAD_ACCENT
    g.Parent = fill
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, 0, 1, 0)
    b.BackgroundTransparency = 1
    b.Text = text
    b.TextColor3 = WHITE
    b.Font = Enum.Font.GothamBold
    b.TextSize = 12
    b.AutoButtonColor = false
    b.ZIndex = 3
    b.Parent = holder
    b.MouseEnter:Connect(function()
        animate(g, 0.4, { Rotation = 25 })
        animate(fill, 0.15, { BackgroundTransparency = 0.15 })
    end)
    b.MouseLeave:Connect(function()
        animate(g, 0.4, { Rotation = 0 })
        animate(fill, 0.15, { BackgroundTransparency = 0 })
    end)
    b.MouseButton1Click:Connect(function()
        ripple(holder)
        cb(b, g)
    end)
    return b, g
end

-- ========== TITAN LOGIC ==========
local currentNape, currentModel
local lastScan = 0
local savedCollide = {}

local function isNape(inst)
    if not inst:IsA("BasePart") then return false end
    local n = inst.Name:lower()
    for _, k in ipairs(cfg.napeNames) do
        if n == k or n:find(k, 1, true) then return true end
    end
    return false
end

local function titanAlive(model)
    if not model or not model.Parent then return false end
    local hum = model:FindFirstChildOfClass("Humanoid")
    return not (hum and hum.Health <= 0)
end

-- cache of nape parts, so finding the next titan never scans the whole workspace
local napeCache = {}
track(workspace.DescendantAdded:Connect(function(d)
    if isNape(d) then napeCache[d] = true end
end))
track(workspace.DescendantRemoving:Connect(function(d)
    napeCache[d] = nil
end))
task.spawn(function()
    local n = 0
    for _, d in ipairs(workspace:GetDescendants()) do
        if isNape(d) then napeCache[d] = true end
        n += 1
        if n % 2000 == 0 then task.wait() end -- spread the first scan over several frames
    end
end)

local function findNearestNape(hrp)
    local best, bestDist = nil, cfg.range
    local origin = hrp.Position
    for d in pairs(napeCache) do
        if d.Parent then
            local model = d:FindFirstAncestorOfClass("Model")
            if model and not Players:GetPlayerFromCharacter(model) and titanAlive(model) then
                local dist = (d.Position - origin).Magnitude
                if dist < bestDist then best, bestDist = d, dist end
            end
        else
            napeCache[d] = nil
        end
    end
    return best
end

local partCache, partCacheChar, partCacheT = {}, nil, 0
local function getCharParts(char)
    if partCacheChar ~= char or tick() - partCacheT > 1 then
        partCacheChar, partCacheT = char, tick()
        partCache = {}
        for _, p in ipairs(char:GetDescendants()) do
            if p:IsA("BasePart") then partCache[#partCache + 1] = p end
        end
    end
    return partCache
end

local function setNoclip(char, on)
    if on then
        local parts = getCharParts(char)
        for i = 1, #parts do
            local p = parts[i]
            if p.Parent then
                if savedCollide[p] == nil then savedCollide[p] = p.CanCollide end
                if p.CanCollide then p.CanCollide = false end
            end
        end
    else
        for p, v in pairs(savedCollide) do
            if p.Parent then p.CanCollide = v end
            savedCollide[p] = nil
        end
    end
end

local lastFollowT = tick()
local function follow()
    local nowT = tick()
    local fdt = math.min(nowT - lastFollowT, 0.1)
    lastFollowT = nowT
    if not cfg.farm then return end
    local char = player.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not (hrp and hum) or hum.Health <= 0 then return end

    if not (currentNape and currentNape.Parent and titanAlive(currentModel)) then
        currentNape, currentModel = nil, nil
        if tick() - lastScan > 0.25 then
            lastScan = tick()
            currentNape = findNearestNape(hrp)
            currentModel = currentNape and currentNape:FindFirstAncestorOfClass("Model")
            setStatus(currentNape and ("target: " .. currentModel.Name) or "finding titan...")
        end
    end

    if currentNape then
        if not hum.PlatformStand then hum.PlatformStand = true end
        local goal = (currentNape.CFrame * CFrame.new(0, cfg.up, cfg.back)).Position
        local cur = hrp.Position
        local delta = goal - cur
        local dist = delta.Magnitude
        local stepLen = cfg.tweenSpeed * fdt
        local pos = goal
        if dist > stepLen then
            pos = cur + delta.Unit * stepLen
        end
        hrp.CFrame = CFrame.lookAt(pos, currentNape.Position)
        hrp.AssemblyLinearVelocity = Vector3.zero
        hrp.AssemblyAngularVelocity = Vector3.zero
    end
end
track(RunService.Heartbeat:Connect(follow))
track(RunService.RenderStepped:Connect(follow)) -- sync visuals so it does not flicker

track(RunService.Stepped:Connect(function()
    local char = player.Character
    if char and cfg.farm and cfg.noclip then setNoclip(char, true) end
end))

local function stopFarmPhysics()
    local char = player.Character
    if not char then return end
    setNoclip(char, false)
    local hum = char:FindFirstChildOfClass("Humanoid")
    if hum then hum.PlatformStand = false end
end

-- ========== SLASH ==========
local toolParts, toolPartsFor = {}, nil

-- only swing when you are actually close enough to the nape
local function inHitRange()
    local char = player.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not (hrp and currentNape and currentNape.Parent) then return false end
    return (hrp.Position - currentNape.Position).Magnitude <= cfg.hitRange
end

local function doSlash()
    if not inHitRange() then return end
    local char = player.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not hum then return end
    local tool = char:FindFirstChildOfClass("Tool")
    if not tool and cfg.mTool then
        local bp = player:FindFirstChildOfClass("Backpack")
        tool = bp and bp:FindFirstChildOfClass("Tool")
        if tool then hum:EquipTool(tool) end
    end
    if cfg.mTool and tool then pcall(function() tool:Activate() end) end

    if cfg.mClick then
        local v = workspace.CurrentCamera.ViewportSize
        if VIM then
            pcall(function()
                VIM:SendMouseButtonEvent(v.X / 2, v.Y / 2, 0, true, game, 0)
                VIM:SendMouseButtonEvent(v.X / 2, v.Y / 2, 0, false, game, 0)
            end)
        end
        pcall(function()
            VirtualUser:Button1Down(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
            VirtualUser:Button1Up(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
        end)
    end

    if cfg.mTouch and firetouchinterest and tool and currentNape then
        if toolPartsFor ~= tool then
            toolPartsFor, toolParts = tool, {}
            for _, p in ipairs(tool:GetDescendants()) do
                if p:IsA("BasePart") then toolParts[#toolParts + 1] = p end
            end
        end
        for i = 1, #toolParts do
            local p = toolParts[i]
            pcall(firetouchinterest, p, currentNape, 0)
            pcall(firetouchinterest, p, currentNape, 1)
        end
    end

end

task.spawn(function()
    while gui.Parent do
        task.wait(cfg.slashDelay)
        if cfg.farm and cfg.slash and currentNape and currentNape.Parent then
            pcall(doSlash)
        end
    end
end)

track(player.CharacterAdded:Connect(function() currentNape, currentModel = nil, nil end))

-- ========== AUTO RELOAD ==========
-- Fires the game's own Reload remote. No input simulation.
-- Single task handle = only one loop can ever exist.
local reloadThread = nil
local reloadCount = 0
local setReloadToggle -- filled in when the menu is built

local function reloadRoots()
    return { ReplicatedStorage, player.Character, player:FindFirstChildOfClass("Backpack") }
end

local function findRemoteIn(root, exact)
    if not root then return nil end
    for _, d in ipairs(root:GetDescendants()) do
        if d:IsA("RemoteEvent") or d:IsA("RemoteFunction") then
            if exact then
                if d.Name == cfg.reloadRemoteName then return d end
            elseif d.Name:lower():find("reload", 1, true) then
                return d
            end
        end
    end
    return nil
end

-- exact name first, then any remote whose name contains "reload"
local function getReloadRemote()
    for _, exact in ipairs({ true, false }) do
        for _, root in ipairs(reloadRoots()) do
            local found = findRemoteIn(root, exact)
            if found then return found end
        end
    end
    return nil
end

local function listRemotes()
    print("=== REMOTES ===")
    for _, root in ipairs(reloadRoots()) do
        if root then
            for _, d in ipairs(root:GetDescendants()) do
                if d:IsA("RemoteEvent") or d:IsA("RemoteFunction") then
                    print(d.ClassName, d:GetFullName())
                end
            end
        end
    end
end

local function stopReload()
    if reloadThread then
        pcall(task.cancel, reloadThread)
        reloadThread = nil
    end
end

local function startReload()
    if reloadThread then return end -- prevent a double loop
    reloadCount = 0
    reloadThread = task.spawn(function()
        while cfg.reload and gui.Parent do
            -- wait in 0.1s steps so interval changes apply right away
            local waited = 0
            while waited < cfg.reloadInterval do
                task.wait(0.1)
                waited += 0.1
                if not cfg.reload or not gui.Parent then break end
            end
            if not cfg.reload or not gui.Parent then break end

            local remote = getReloadRemote()
            if not remote then
                setStatus("reload: remote '" .. cfg.reloadRemoteName .. "' not found")
                warn("[LWIZZ HUB] Reload remote not found:", cfg.reloadRemoteName, "- listing remotes:")
                listRemotes()
                cfg.reload = false
                if setReloadToggle then setReloadToggle(false) end
                requestSave()
                break
            end

            local ok, err = pcall(function()
                if remote:IsA("RemoteFunction") then
                    task.spawn(function() pcall(function() remote:InvokeServer() end) end)
                else
                    remote:FireServer()
                end
            end)
            if not ok then warn("[LWIZZ HUB] Reload fire failed:", err) end
            if ok then
                reloadCount += 1
                setStatus(string.format("reload #%d via %s (%.1fs)", reloadCount, remote.Name, cfg.reloadInterval))
                print(string.format("[LWIZZ HUB] Reload #%d via %s @ %.2f", reloadCount, remote:GetFullName(), os.clock()))
            end
        end
        reloadThread = nil
    end)
end

-- ========== FPS BOOST ==========
-- Client-side only. Deletes particle effects and textures (also anything new that
-- spawns while it is ON, e.g. kill/blood effects), flattens materials, turns off
-- shadows and post effects. Deleted things come back after you rejoin.
local Lighting = game:GetService("Lighting")
local boostOn, boostConn, boostCount, boostGen, boostSaved = false, nil, 0, 0, nil
local KILL = {
    ParticleEmitter = true, Trail = true, Smoke = true, Fire = true, Sparkles = true, Explosion = true,
    Decal = true, Texture = true, SurfaceAppearance = true,
}

local function boostInstance(d)
    local cn = d.ClassName
    if KILL[cn] then
        d:Destroy()
        boostCount += 1
    elseif cn == "SpecialMesh" then
        if d.TextureId ~= "" then d.TextureId = "" end
    elseif cn ~= "Terrain" and d:IsA("BasePart") then
        if d.Material ~= Enum.Material.SmoothPlastic then d.Material = Enum.Material.SmoothPlastic end
        if d.CastShadow then d.CastShadow = false end
        if cn == "MeshPart" and d.TextureID ~= "" then d.TextureID = "" end
    end
end

local function setBoost(v)
    if v == boostOn then return end
    boostOn = v
    boostGen += 1
    local gen = boostGen
    if v then
        boostCount = 0
        boostSaved = { effects = {} }
        pcall(function()
            boostSaved.shadows = Lighting.GlobalShadows
            Lighting.GlobalShadows = false
        end)
        for _, e in ipairs(Lighting:GetChildren()) do
            if e:IsA("PostEffect") and e.Enabled then
                e.Enabled = false
                boostSaved.effects[#boostSaved.effects + 1] = e
            end
        end
        pcall(function()
            boostSaved.quality = settings().Rendering.QualityLevel
            settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
        end)
        pcall(function()
            local t = workspace.Terrain
            boostSaved.deco = t.Decoration
            t.Decoration = false
            t.WaterWaveSize = 0
            t.WaterWaveSpeed = 0
        end)

        -- clean anything that spawns from now on
        boostConn = workspace.DescendantAdded:Connect(function(d) pcall(boostInstance, d) end)

        -- clean what already exists, spread over many frames (no big hitch)
        setStatus("fps boost: cleaning...")
        task.spawn(function()
            local stack, n = { workspace }, 0
            while #stack > 0 and boostOn and gen == boostGen do
                local inst = table.remove(stack)
                for _, c in ipairs(inst:GetChildren()) do
                    pcall(boostInstance, c)
                    if c.Parent then stack[#stack + 1] = c end
                    n += 1
                    if n % 300 == 0 then task.wait() end
                end
            end
            if boostOn and gen == boostGen then
                setStatus("fps boost: removed " .. boostCount)
                print("[LWIZZ HUB] FPS boost removed", boostCount, "effects/textures")
            end
        end)
    else
        if boostConn then boostConn:Disconnect() boostConn = nil end
        if boostSaved then
            pcall(function() if boostSaved.shadows ~= nil then Lighting.GlobalShadows = boostSaved.shadows end end)
            for _, e in ipairs(boostSaved.effects) do pcall(function() e.Enabled = true end) end
            pcall(function() if boostSaved.quality then settings().Rendering.QualityLevel = boostSaved.quality end end)
            pcall(function() if boostSaved.deco ~= nil then workspace.Terrain.Decoration = boostSaved.deco end end)
            boostSaved = nil
        end
        setStatus("fps boost: off")
    end
end

-- ========== ANTI AFK ==========
-- Roblox kicks idle players after ~20 minutes. When it reports you as idle,
-- this sends a tiny virtual input so the idle timer resets.
local afkConn
local function setAntiAfk(v)
    if afkConn then
        afkConn:Disconnect()
        afkConn = nil
    end
    if v then
        afkConn = player.Idled:Connect(function()
            pcall(function()
                VirtualUser:CaptureController()
                VirtualUser:ClickButton2(Vector2.new(0, 0))
            end)
        end)
    end
end
-- ========== AUTO HOP ==========
-- Teleports to a small public server when the current one is full.
-- Reads the Roblox public servers list via HttpService (request / game.HttpGet) and
-- picks the least-populated server under the limit that isn't the one we're on.
-- A client can't force other players anywhere; this only moves the local player.
local hopping = false
local lastHopT = 0
local HOP_COOLDOWN = 15
local function hopToSmallServer()
    if hopping then return false end
    if tick() - lastHopT < HOP_COOLDOWN then return false end
    local placeId = game.PlaceId
    local url = string.format("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&limit=100", placeId)
    local body = fetchBody(url)
    if not body then return false end
    local ok, data = pcall(function() return HttpService:JSONDecode(body) end)
    if not ok or type(data) ~= "table" or type(data.data) ~= "table" then return false end
    local limit = cfg.autoHopLimit
    local best, bestPlayers = nil, math.huge
    for _, s in ipairs(data.data) do
        local p = s.playing or s.playerCount or 0
        local id = s.id
        if type(id) == "string" and id ~= game.JobId and p <= limit and p < bestPlayers then
            best, bestPlayers = id, p
        end
    end
    if not best then return false end
    hopping = true
    lastHopT = tick()
    setStatus("auto hop: " .. bestPlayers .. " players")
    toast("auto hop: to " .. bestPlayers .. "-player server")

    -- queue a re-execute of this script on the new server, if a raw URL is set
    if cfg.autoExecute and AUTO_EXECUTE_URL ~= "" then
        local queue = _G.queue_on_teleport or rawget(_G, "queue_on_teleport")
            or (syn and syn.queue_on_teleport)
            or (fluxus and fluxus.queue_on_teleport)
            or (scriptware and scriptware.queue_on_teleport)
        local url = AUTO_EXECUTE_URL:gsub('"', '\\"')
        local code = ([[
            local url = "%s"
            local body = nil
            if request then
                local ok, res = pcall(function() return request({Url = url, Method = "GET"}) end)
                if ok and type(res) == "table" and type(res.Body) == "string" then body = res.Body end
            end
            if not body and game.HttpGet then
                local ok, b = pcall(function() return game:HttpGet(url) end)
                if ok and type(b) == "string" then body = b end
            end
            if body then loadstring(body)() end
        ]]):format(url)
        if queue then
            local ok, err = pcall(function() queue(code) end)
            if ok then
                setStatus("auto hop: re-execute queued")
            else
                setStatus("auto hop: queue failed: " .. tostring(err))
            end
        else
            setStatus("auto hop: queue_on_teleport not supported")
        end
    end

    pcall(function()
        TeleportService:TeleportToPlaceInstance(placeId, best, player)
    end)
    hopping = false
    return true
end

local function setAutoHop(v)
    cfg.autoHop = v
    requestSave()
end


-- ========== AUTO KICK ==========
-- Leaves the server (self-kick) once the player count exceeds the limit.
-- A client can only kick itself; other players can only be kicked by the server.
local function checkAutoKick()
    -- count other players only; you don't count toward the limit
    local n = 0
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= player then n += 1 end
    end
    -- hop first (works even if auto kick is off)
    if cfg.autoHop and n > cfg.autoHopLimit then
        if hopToSmallServer() then
            setStatus("auto hop: " .. n .. " others")
            return
        end
        setStatus("auto hop: no server found")
    end
    -- fall back to kick
    if cfg.autoKick and n > cfg.autoKickLimit then
        setStatus("auto kick: " .. n .. " others (limit " .. cfg.autoKickLimit .. ")")
        toast("auto kick: " .. n .. " others")
        task.delay(0.5, function()
            pcall(function() player:Kick("Auto-kick: " .. n .. " others (limit " .. cfg.autoKickLimit .. ")") end)
        end)
    end
end

local function setAutoKick(v)
    cfg.autoKick = v
    requestSave()
    checkAutoKick()
end

track(Players.PlayerAdded:Connect(function() if cfg.autoKick then checkAutoKick() end end))
track(Players.PlayerRemoving:Connect(function() if cfg.autoKick then checkAutoKick() end end))

-- ========== PVP AIMLOCK ==========
-- Camera-only: rotates the local camera toward another player after the default
-- camera update each frame. Nothing is sent to the server.
local AIM_PARTS = { "Head", "Torso", "HumanoidRootPart" }
local AIM_BIND = "LwizzAimlock"
local aimBound, aimName = false, nil
local userTarget, userTargetFor, userResolveT = nil, nil, 0
local rayParams = RaycastParams.new()
rayParams.FilterType = Enum.RaycastFilterType.Exclude

-- Hold-to-lock input (only used when "Hold RMB to lock" is on): RMB on PC; touch has no hold input, so it stays locked
local function aimHeld()
    if isMobile then return true end
    return UIS:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)
end

local function findPlayerByQuery(q)
    q = q:lower()
    if q == "" then return nil end
    local list = Players:GetPlayers()
    for pass = 1, 3 do
        for _, p in ipairs(list) do
            if p ~= player then
                local n, dn = p.Name:lower(), p.DisplayName:lower()
                if pass == 1 then
                    if n == q or dn == q then return p end
                elseif pass == 2 then
                    if n:sub(1, #q) == q or dn:sub(1, #q) == q then return p end
                else
                    if n:find(q, 1, true) or dn:find(q, 1, true) then return p end
                end
            end
        end
    end
    return nil
end

local function resolveUserTarget()
    local q = cfg.aimUser
    if q == "" then
        userTarget, userTargetFor = nil, nil
        return nil
    end
    if userTargetFor == q and userTarget and userTarget.Parent then return userTarget end
    if userTargetFor == q and tick() - userResolveT < 0.5 then return nil end
    userTargetFor, userResolveT = q, tick()
    userTarget = findPlayerByQuery(q)
    return userTarget
end

local function getAimPart(char)
    local p
    if cfg.aimPart == "Torso" then
        p = char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso")
    else
        p = char:FindFirstChild(cfg.aimPart)
    end
    if not (p and p:IsA("BasePart")) then p = char:FindFirstChild("HumanoidRootPart") end
    if p and p:IsA("BasePart") then return p end
    return nil
end

-- returns the aim part and its distance, or nil when the player is not a valid target
local function evalTarget(p, cam, camPos, center, useFov, limit)
    local char = p.Character
    if not char then return nil end
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not hum or hum.Health <= 0 then return nil end
    if cfg.aimTeamCheck and p.Team ~= nil and p.Team == player.Team then return nil end
    local part = getAimPart(char)
    if not part then return nil end
    local pos = part.Position
    local dist = (pos - camPos).Magnitude
    if dist > limit then return nil end
    if useFov then
        local sp, onScreen = cam:WorldToViewportPoint(pos)
        if not onScreen then return nil end
        if (Vector2.new(sp.X, sp.Y) - center).Magnitude > cfg.aimFov then return nil end
    end
    if cfg.aimWallCheck then
        rayParams.FilterDescendantsInstances = { player.Character, char }
        if workspace:Raycast(camPos, pos - camPos, rayParams) then return nil end
    end
    return part, dist
end

local function pickTarget(cam)
    local camPos = cam.CFrame.Position
    local center = cam.ViewportSize / 2
    if cfg.aimMode == "user" then
        local p = resolveUserTarget()
        if not p then return nil end
        local part = evalTarget(p, cam, camPos, center, false, cfg.aimRange)
        return part, p
    end
    local bestPart, bestPlayer, bestDist = nil, nil, cfg.aimRange
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= player then
            local part, dist = evalTarget(p, cam, camPos, center, true, bestDist)
            if part then bestPart, bestPlayer, bestDist = part, p, dist end
        end
    end
    return bestPart, bestPlayer
end

local function aimStep(dt)
    if not cfg.aim then return end
    local cam = workspace.CurrentCamera
    local char = player.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not (cam and hum) or hum.Health <= 0 then return end
    if UIS:GetFocusedTextBox() then return end
    if cfg.aimHold and not aimHeld() then
        if aimName then
            aimName = nil
            setStatus("aim: idle")
        end
        return
    end
    local part, plr = pickTarget(cam)
    local name = (part and plr) and plr.Name or nil
    if name ~= aimName then
        aimName = name
        setStatus(name and ("aim: " .. name) or "aim: no target")
    end
    if not part then return end
    local camPos = cam.CFrame.Position
    if (part.Position - camPos).Magnitude < 0.5 then return end
    -- frame-rate independent smoothing, uncalibrated: tune aimSmooth per game
    local alpha = 1 - (1 - cfg.aimSmooth) ^ (math.min(dt, 0.1) * 60)
    cam.CFrame = cam.CFrame:Lerp(CFrame.lookAt(camPos, part.Position), alpha)
end

local function setAim(v)
    cfg.aim = v
    aimName = nil
    if v and not aimBound then
        aimBound = true
        pcall(function() RunService:UnbindFromRenderStep(AIM_BIND) end) -- stale bind from a previous execute
        RunService:BindToRenderStep(AIM_BIND, Enum.RenderPriority.Camera.Value + 1, aimStep)
        setStatus("aim: on")
    elseif not v and aimBound then
        aimBound = false
        pcall(function() RunService:UnbindFromRenderStep(AIM_BIND) end)
        setStatus("aim: off")
    end
end

-- FOV circle: radius = cfg.aimFov px around screen center. Only shown while Aimlock is on
-- in "nearest" mode, since "user" mode ignores the FOV.
local fovRing = Instance.new("Frame")
fovRing.Name = "AimFovRing"
fovRing.AnchorPoint = Vector2.new(0.5, 0.5)
fovRing.Position = UDim2.new(0.5, 0, 0.5, 0)
fovRing.BackgroundTransparency = 1
fovRing.BorderSizePixel = 0
fovRing.ZIndex = 0
fovRing.Visible = false
fovRing.Parent = gui
corner(fovRing, 0).CornerRadius = UDim.new(1, 0)
local fovStroke = Instance.new("UIStroke")
fovStroke.Color = C.accent2
fovStroke.Thickness = 1.5
fovStroke.Transparency = 0.2
fovStroke.Parent = fovRing
track(RunService.RenderStepped:Connect(function()
    local show = cfg.aim and cfg.aimShowFov and cfg.aimMode == "nearest"
    if fovRing.Visible ~= show then fovRing.Visible = show end
    if show then
        local d = cfg.aimFov * 2
        fovRing.Size = UDim2.new(0, d, 0, d)
    end
end))

-- ========== PLAYER ESP ==========
-- Highlight (outline / chams) + BillboardGui (name, health, distance). Instances only,
-- no Drawing library, so it also runs on mobile executors. Everything lives under the
-- hub's ScreenGui and is removed on close. Roblox renders at most 31 Highlights at once.
local espFolder = Instance.new("Folder")
espFolder.Name = "LwizzEsp"
espFolder.Parent = gui
local espEntries = {}
local espAcc = 0

local function espDestroy(p)
    local e = espEntries[p]
    if not e then return end
    espEntries[p] = nil
    pcall(function() e.hl:Destroy() end)
    pcall(function() e.bb:Destroy() end)
end

local function espCreate(p)
    local hl = Instance.new("Highlight")
    hl.Name = p.Name
    hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    hl.Enabled = false
    hl.Parent = espFolder

    local bb = Instance.new("BillboardGui")
    bb.Name = p.Name
    bb.AlwaysOnTop = true
    bb.Size = UDim2.new(0, 170, 0, 34)
    bb.StudsOffset = Vector3.new(0, 3.4, 0)
    bb.Enabled = false
    bb.Parent = espFolder

    local tl = Instance.new("TextLabel")
    tl.BackgroundTransparency = 1
    tl.Size = UDim2.new(1, 0, 1, 0)
    tl.Font = Enum.Font.GothamBold
    tl.TextSize = 12
    tl.RichText = true
    tl.TextStrokeTransparency = 0.4
    tl.TextYAlignment = Enum.TextYAlignment.Bottom
    tl.Text = ""
    tl.Parent = bb

    local e = { hl = hl, bb = bb, tl = tl }
    espEntries[p] = e
    return e
end

local function espUpdate()
    local cam = workspace.CurrentCamera
    if not cam then return end
    local camPos = cam.CFrame.Position
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= player then
            local e = espEntries[p] or espCreate(p)
            local char = p.Character
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            local root = char and char:FindFirstChild("HumanoidRootPart")
            local head = char and char:FindFirstChild("Head")
            local show = hum and root and hum.Health > 0
            local dist = show and (root.Position - camPos).Magnitude or math.huge
            if show and cfg.espTeamCheck and p.Team ~= nil and p.Team == player.Team then show = false end
            if not show or dist > cfg.espRange then
                e.hl.Enabled = false
                e.bb.Enabled = false
                continue
            end

            local col = (p.Team ~= nil) and p.TeamColor.Color or C.accent2

            e.hl.Adornee = char
            e.hl.FillColor = col
            e.hl.OutlineColor = col
            e.hl.FillTransparency = cfg.espFill
            e.hl.OutlineTransparency = 0
            e.hl.Enabled = cfg.espChams

            local lines = {}
            if cfg.espName then
                lines[#lines + 1] = p.DisplayName
            end
            local info = {}
            if cfg.espHealth then
                local maxHp = math.max(hum.MaxHealth, 1)
                local f = math.clamp(hum.Health / maxHp, 0, 1)
                info[#info + 1] = string.format('<font color="rgb(%d,%d,60)">%d/%d</font>',
                    math.floor(255 * (1 - f)), math.floor(255 * f), math.floor(hum.Health + 0.5), math.floor(maxHp + 0.5))
            end
            if cfg.espDist then
                info[#info + 1] = string.format("%d st", math.floor(dist + 0.5))
            end
            if #info > 0 then lines[#lines + 1] = table.concat(info, "  ") end

            if #lines > 0 then
                e.bb.Adornee = head or root
                e.bb.MaxDistance = cfg.espRange
                e.tl.TextColor3 = col
                e.tl.Text = table.concat(lines, "\n")
                e.bb.Enabled = true
            else
                e.bb.Enabled = false
            end
        end
    end
end

track(Players.PlayerRemoving:Connect(espDestroy))
track(RunService.RenderStepped:Connect(function(dt)
    if not cfg.esp then return end
    espAcc += dt
    if espAcc < 0.1 then return end
    espAcc = 0
    pcall(espUpdate)
end))

local function setEsp(v)
    cfg.esp = v
    if not v then
        for p in pairs(espEntries) do espDestroy(p) end
    end
end

-- ========== BUILD MENU ==========
newTab("Home")
do
    local bc = card(124)
    bc.BackgroundColor3 = Color3.new(0, 0, 0)
    if BANNER_IMG then
        local bi = Instance.new("ImageLabel")
        bi.BackgroundTransparency = 1
        bi.Size = UDim2.new(1, 0, 1, 0)
        bi.Image = BANNER_IMG
        bi.ScaleType = Enum.ScaleType.Fit
        bi.Parent = bc
        corner(bi, 9)
    else
        local t1 = lbl(bc, TITLE_RICH, 30, WHITE, Enum.TextXAlignment.Center)
        t1.RichText = true
        t1.Font = TITLE_FONT
        t1.Position = UDim2.new(0, 0, 0, 30)
        t1.Size = UDim2.new(1, 0, 0, 40)
        local t2 = lbl(bc, "The World of Scripts", 12, C.sub, Enum.TextXAlignment.Center)
        t2.Position = UDim2.new(0, 0, 0, 72)
        t2.Size = UDim2.new(1, 0, 0, 18)
    end
    local info = card(38)
    local il = lbl(info, isMobile and "Tap -  to hide, tap the orb to open" or "RightShift  =  hide / show menu", 12, C.sub)
    il.Position = UDim2.new(0, 12, 0, 0)
    il.Size = UDim2.new(1, -24, 1, 0)
    local info2 = card(38)
    local il2 = lbl(info2, "Tabs on the left to open features", 12, C.sub)
    il2.Position = UDim2.new(0, 12, 0, 0)
    il2.Size = UDim2.new(1, -24, 1, 0)
end

newTab("Main")
section("Main")
local setFarm
setFarm = addToggle("Auto TP Nape", cfg.farm, function(v)
    cfg.farm = v
    if v then setStatus("finding titan...") else stopFarmPhysics() currentNape = nil setStatus("idle") end
end)
addToggle("Auto Slash", cfg.slash, function(v) cfg.slash = v end)
addToggle("Noclip (anti-stuck)", cfg.noclip, function(v)
    cfg.noclip = v
    if not v and player.Character then setNoclip(player.Character, false) end
end)

newTab("Position")
section("Position")
addStepper("Gap", cfg.back, -15, 15, 0.5, "%.1f", function(v) cfg.back = v end)
addStepper("Height", cfg.up, -15, 15, 0.5, "%.1f", function(v) cfg.up = v end)
addStepper("Tween speed", cfg.tweenSpeed, 10, 200, 10, "%.0f", function(v) cfg.tweenSpeed = v end)

newTab("Slash")
section("Slash method")
addToggle("Tool Activate", cfg.mTool, function(v) cfg.mTool = v end)
addToggle("Auto Click", cfg.mClick, function(v) cfg.mClick = v end)
addToggle("Touch Hit (blade)", cfg.mTouch, function(v) cfg.mTouch = v end)
addStepper("Hit range", cfg.hitRange, 5, 60, 1, "%.0f", function(v) cfg.hitRange = v end)
addStepper("Delay slash", cfg.slashDelay, 0.03, 1, 0.03, "%.2f", function(v) cfg.slashDelay = v end)

newTab("PvP")
section("Aimlock")
addToggle("Aimlock", cfg.aim, function(v) setAim(v) end)
addToggle("Hold RMB to lock (PC)", cfg.aimHold, function(v) cfg.aimHold = v end)
addButton("Target mode: " .. cfg.aimMode, function(b)
    cfg.aimMode = (cfg.aimMode == "nearest") and "user" or "nearest"
    b.Text = "Target mode: " .. cfg.aimMode
    toast("aim mode: " .. cfg.aimMode)
    requestSave()
end)
addTextBox("Target user", cfg.aimUser, "username / display", function(v)
    cfg.aimUser = v
    if v == "" then
        toast("target cleared")
        return
    end
    local p = findPlayerByQuery(v)
    toast(p and ("target: " .. p.Name) or "player not found")
end)
addButton("Aim part: " .. cfg.aimPart, function(b)
    local idx = table.find(AIM_PARTS, cfg.aimPart) or 1
    cfg.aimPart = AIM_PARTS[(idx % #AIM_PARTS) + 1]
    b.Text = "Aim part: " .. cfg.aimPart
    toast("aim part: " .. cfg.aimPart)
    requestSave()
end)
addToggle("Show FOV circle", cfg.aimShowFov, function(v) cfg.aimShowFov = v end)
section("Limits")
addStepper("FOV (px)", cfg.aimFov, 20, 1000, 10, "%.0f", function(v) cfg.aimFov = v end)
addStepper("Smoothing", cfg.aimSmooth, 0.05, 1, 0.05, "%.2f", function(v) cfg.aimSmooth = v end)
addStepper("Range", cfg.aimRange, 20, 5000, 20, "%.0f", function(v) cfg.aimRange = v end)
section("Filters")
addToggle("Team check", cfg.aimTeamCheck, function(v) cfg.aimTeamCheck = v end)
addToggle("Wall check", cfg.aimWallCheck, function(v) cfg.aimWallCheck = v end)

newTab("ESP")
section("Player ESP")
addToggle("ESP", cfg.esp, function(v) setEsp(v) end)
addToggle("Chams / outline", cfg.espChams, function(v) cfg.espChams = v end)
addToggle("Name", cfg.espName, function(v) cfg.espName = v end)
addToggle("Health", cfg.espHealth, function(v) cfg.espHealth = v end)
addToggle("Distance", cfg.espDist, function(v) cfg.espDist = v end)
section("Limits")
addStepper("Range", cfg.espRange, 50, 10000, 50, "%.0f", function(v) cfg.espRange = v end)
addStepper("Fill transp.", cfg.espFill, 0, 1, 0.05, "%.2f", function(v) cfg.espFill = v end)
section("Filters")
addToggle("Team check", cfg.espTeamCheck, function(v) cfg.espTeamCheck = v end)

newTab("Auto")
section("Automation")
setReloadToggle = addToggle("Auto Reload (R)", cfg.reload, function(v)
    cfg.reload = v
    if v then
        setStatus("reload: on")
        startReload()
    else
        stopReload()
        setStatus("reload: off")
    end
end)
addStepper("Reload interval", cfg.reloadInterval, 1, 30, 0.5, "%.1f", function(v) cfg.reloadInterval = v end)

addToggle("Auto Kick (>3 players)", cfg.autoKick, function(v) setAutoKick(v) end)
addStepper("Kick limit", cfg.autoKickLimit, 1, 20, 1, "%d", function(v) cfg.autoKickLimit = v end)
addToggle("Auto Hop (small server)", cfg.autoHop, function(v) setAutoHop(v) end)
addStepper("Hop limit", cfg.autoHopLimit, 1, 20, 1, "%d", function(v) cfg.autoHopLimit = v end)
addButton("HOP NOW", function()
    if hopToSmallServer() then toast("hopping...") else toast("no small server found") end
end)
addToggle("Auto Execute after hop", cfg.autoExecute, function(v) cfg.autoExecute = v end)

section("FPS Boost")
addToggle("FPS Boost (del FX + textures)", cfg.boost, function(v) cfg.boost = v setBoost(v) end)

section("Anti AFK")
addToggle("Anti-AFK (no idle kick)", cfg.antiAfk, function(v)
    cfg.antiAfk = v
    setAntiAfk(v)
end)

newTab("Tools")
section("Tools")
addButton("SCAN titan terdekat (console)", function()
    local hrp = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    local bestModel, bestDist = nil, math.huge
    for _, m in ipairs(workspace:GetDescendants()) do
        if m:IsA("Model") and not Players:GetPlayerFromCharacter(m) then
            local p = m.PrimaryPart or m:FindFirstChildWhichIsA("BasePart")
            if p then
                local d = (p.Position - hrp.Position).Magnitude
                if d < bestDist and d > 5 then bestModel, bestDist = m, d end
            end
        end
    end
    if bestModel then
        print("=== SCAN:", bestModel:GetFullName(), "===")
        for _, c in ipairs(bestModel:GetDescendants()) do print(c.ClassName, c.Name) end
        setStatus("scan: check console")
    end
end)
addButton("LIST remotes (console)", function()
    listRemotes()
    setStatus("remotes: check console")
end)
addToggle("Visual FX (glow, particles)", cfg.fx, function(v) setFX(v) end)

section("Config")
addButton("SAVE CONFIG NOW", function()
    if not canFile then toast("no file access in this executor") return end
    toast(saveConfig() and "Config saved" or "Save failed")
end)
addButton("RESET CONFIG (delete file)", function()
    if canFile and delfile then
        pcall(delfile, CONFIG_FILE)
        toast("Config deleted - re-execute")
    else
        toast("delfile not supported")
    end
end)

closeBtn.MouseButton1Click:Connect(function()
    saveConfig()
    cfg.farm = false
    cfg.reload = false
    setAim(false)
    setEsp(false)
    setBoost(false)
    setAntiAfk(false)
    stopReload()
    stopFarmPhysics()
    for _, c in ipairs(conns) do pcall(function() c:Disconnect() end) end
    gui:Destroy()
end)

-- ========== ANIMATION LOOP ==========
local gradRot = 0
local t0 = os.clock()
local fpsAcc, fpsN = 0, 0
local pingItem
pcall(function() pingItem = game:GetService("Stats").Network.ServerStatsItem["Data Ping"] end)

track(RunService.RenderStepped:Connect(function(dt)
    -- smooth drag (only does work while something is still moving)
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

    -- fps / ping readout, twice a second
    if win.Visible then
        fpsAcc += dt
        fpsN += 1
        if fpsAcc >= 0.5 then
            local fps = math.floor(fpsN / fpsAcc + 0.5)
            local ping = 0
            if pingItem then pcall(function() ping = math.floor(pingItem:GetValue()) end) end
            fpsLabel.Text = fps .. " fps  |  " .. ping .. " ms"
            fpsAcc, fpsN = 0, 0
        end
    end

    -- heavy eye candy only when Visual FX is on
    if cfg.fx then
        local t = os.clock() - t0
        gradRot = (gradRot + dt * 50) % 360
        wg.Rotation = gradRot
        gg.Rotation = gradRot
        gg2.Rotation = gradRot
        orbGrad.Rotation = gradRot
        ogg.Rotation = gradRot
        local breathe = 0.5 + 0.5 * math.sin(t * 2)
        if win.Visible then
            glow.BackgroundTransparency = 0.9 - 0.05 * breathe
            glow2.BackgroundTransparency = 0.95 - 0.03 * breathe
            dot.BackgroundTransparency = (cfg.farm or cfg.reload or cfg.aim) and (0.45 * (0.5 + 0.5 * math.sin(t * 6))) or 0
            for _, p in ipairs(particles) do
                p.y -= p.v * dt
                if p.y < -0.05 then p.y = 1.05 p.x = math.random() end
                p.f.Position = UDim2.new(p.x + 0.012 * math.sin(t + p.ph), 0, p.y, 0)
            end
        end
        if orbH.Visible then
            orbStroke.Transparency = 0.1 + 0.3 * breathe
            orbGlow.BackgroundTransparency = 0.88 - 0.06 * breathe
        end
    elseif dot.BackgroundTransparency ~= 0 then
        dot.BackgroundTransparency = 0
    end
end))

-- ========== STARTUP ==========
if cfg.reload then startReload() end
if cfg.aim then setAim(true) end
if cfg.boost then setBoost(true) end
setAntiAfk(cfg.antiAfk)
setFX(cfg.fx)
checkAutoKick()
uiState.get = function()
    local g = win.Visible and winDrag.goal or orbDrag.goal
    return { pos = { g.X.Scale, g.X.Offset, g.Y.Scale, g.Y.Offset }, tab = activeTab }
end
if loadedUI and type(loadedUI.pos) == "table" then
    local ps = loadedUI.pos
    local okNums = type(ps[1]) == "number" and type(ps[2]) == "number" and type(ps[3]) == "number" and type(ps[4]) == "number"
    local cam = workspace.CurrentCamera
    if okNums and cam then
        local vp = cam.ViewportSize
        local ax, ay = ps[1] * vp.X + ps[2], ps[3] * vp.Y + ps[4]
        if ax > 40 and ax < vp.X - 40 and ay > 40 and ay < vp.Y - 40 then -- keep it on screen
            local pos = UDim2.new(ps[1], ps[2], ps[3], ps[4])
            win.Position, winDrag.goal = pos, pos
            orbH.Position, orbDrag.goal = pos, pos
        end
    end
end
selectTab((loadedUI and type(loadedUI.tab) == "string" and pages[loadedUI.tab]) and loadedUI.tab or "Home")
setStatus(cfg.farm and "finding titan..." or "idle")
animate(winScale, 0.6, { Scale = fit }, Enum.EasingStyle.Back)
animate(glow, 0.8, { BackgroundTransparency = 0.9 })
animate(glow2, 0.8, { BackgroundTransparency = 0.95 })
task.delay(0.7, function() if gui.Parent then toast(configLoaded and "LWIZZ HUB - config loaded" or "LWIZZ HUB loaded") end end)
