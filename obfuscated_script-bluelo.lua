local _0x4789 = game:GetService("UserInputService")
local _0x71D2 = game:GetService("RunService")
local _0xE2AB = game:GetService("Workspace")
local _0xD990 = game:GetService("Players")
local _0x8286 = game:GetService("CoreGui")
local _0x8B31 = game:GetService("TweenService")
local _0x9319 = game:GetService("HttpService")
local _0x549F = _0xD990.LocalPlayer
local _0x4470 = _0x549F:WaitForChild("PlayerGui")
local _0x0332 ="LwizzHub"local _0xED00 = CFrame.new(-234.62793, 7.59349489, 0.00855016708)
local _0x76DA = CFrame.new(235.237091, 7.59349489, 0.00855016708)local _0x8488 = {
bg = Color3.fromRGB(10, 9, 16),
panel = Color3.fromRGB(20, 17, 32),
_0x3529 = Color3.fromRGB(26, 22, 42),
cardHover = Color3.fromRGB(36, 30, 56),
deep = Color3.fromRGB(90, 40, 200),
accent = Color3.fromRGB(150, 90, 255),
accent2 = Color3.fromRGB(95, 140, 255),
_0xA4CC = Color3.fromRGB(90, 220, 150),
off = Color3.fromRGB(60, 54, 84),
text = Color3.fromRGB(240, 236, 255),
sub = Color3.fromRGB(150, 142, 185),
danger = Color3.fromRGB(235, 87, 87),
}
local _0x4954 = Color3.new(1, 1, 1)
local _0xDC48 = ColorSequence.new({
ColorSequenceKeypoint.new(0, _0x8488.deep),
ColorSequenceKeypoint.new(0.6, _0x8488.accent),
ColorSequenceKeypoint.new(1, _0x8488.accent2),
})
local _0xF3E1 = ColorSequence.new({
ColorSequenceKeypoint.new(0, _0x8488.accent),
ColorSequenceKeypoint.new(0.5, _0x8488.accent2),
ColorSequenceKeypoint.new(1, _0x8488.accent),
})
local _0x33EC = Enum.Font.GothamBlack
local _0x10D8 ='LWIZZ <font color="rgb(150,90,255)">HUB</font>'local _0x75CE = { logo ="rbxassetid://120353524020038"}
local function _0xEAEC(v)
if type(v) ~="string"or v ==""then return nil end
if v:find("rbxassetid://", 1, true) or v:find("rbxasset://", 1, true) then return v end
if tonumber(v) then return"rbxassetid://".. v end
if isfile and getcustomasset then
local _0xD424, _0xBBE4 = pcall(isfile, v)
if _0xD424 and _0xBBE4 then
local _0xA201, _0xEB5C = pcall(getcustomasset, v)
if _0xA201 and _0xEB5C then return _0xEB5C end
end
end
return nil
end
local _0x357F = _0xEAEC(_0x75CE.logo)
local _0x582C = Enum.EasingStyle.Quintif _G.LwizzHubUnload then pcall(_G.LwizzHubUnload) end
do
local _0x3920 = { _0x4470, _0x8286 }
local _0x4B2D, _0xEBE6 = pcall(function() return gethui and gethui() end)
if _0x4B2D and _0xEBE6 then table.insert(_0x3920, _0xEBE6) end
for _, parent in ipairs(_0x3920) do
pcall(function()
local _0x7967 = parent:FindFirstChild(_0x0332)
if _0x7967 then _0x7967:Destroy() end
end)
end
end
local function _0xAA0F()
local _0x4B2D, _0xEBE6 = pcall(function() return gethui and gethui() end)
if _0x4B2D and _0xEBE6 then return _0xEBE6 end
return _0x4470
endlocal _0x61AA ="lwizz_hub_config.json"local _0xF5D5 = (isfile and readfile and writefile) and true or false
local _0x6325 = {}
local _0xCD60 = nil
local function _0x1967()
if not _0xF5D5 then return false end
local _0xDF71 = {}
if _0x6325.get then
local _0x4B2D, _0x794B = pcall(_0x6325.get)
if _0x4B2D then _0xDF71 = _0x794B end
end
return pcall(function() writefile(_0x61AA, _0x9319:JSONEncode(_0xDF71)) end)
end
local function _0x0311()
if not _0xF5D5 then return false end
local _0x45A0, _0xBBE4 = pcall(isfile, _0x61AA)
if not (_0x45A0 and _0xBBE4) then return false end
local _0x367F, _0x2AAC = pcall(readfile, _0x61AA)
if not _0x367F then return false end
local _0x17AB, _0xDF71 = pcall(function() return _0x9319:JSONDecode(_0x2AAC) end)
if not _0x17AB or type(_0xDF71) ~="table"then return false end
_0xCD60 = _0xDF71
return true
end
local _0x1FD7 = _0x0311()
local _0x5814 = 0
local function _0x3C22()
if not _0xF5D5 then return end
_0x5814 += 1
local _0x0A66 = _0x5814
task.delay(1, function() if _0x0A66 == _0x5814 then _0x1967() end end)
endlocal _0xB63D = {
speed = 1.5,
magnet = false,
pass = false,
camlock = false,
lock_drag = false,
target = nil,held = {},}
local _0x5102 = {}
local function _0x2BE8(signal, fn)
local _0xA014 = signal:Connect(fn)
table.insert(_0x5102, _0xA014)
return _0xA014
end
local function _0xF4AD(class, props, parent)
local _0x435F = Instance.new(class)
for _0x1E3F, v in pairs(props) do _0x435F[_0x1E3F] = v end
if parent then _0x435F.Parent = parent end
return _0x435F
end
local function _0x5F5B(_0x435F, _0xF30F)
return _0xF4AD("UICorner", { CornerRadius = UDim.new(0, _0xF30F) }, _0x435F)
end
local function _0x0AFF(parent, text, size, color, xalign)
local _0x58E2 = _0xF4AD("TextLabel", {
BackgroundTransparency = 1,
Text = text,
TextColor3 = color or _0x8488.text,
Font = Enum.Font.GothamMedium,
TextSize = size or 12,
TextXAlignment = xalign or Enum.TextXAlignment.Left,
Size = UDim2.new(1, 0, 1, 0),
}, parent)
return _0x58E2
end
local function _0x3711(parent)
return _0xF4AD("UIStroke", {
Color = _0x4954, Transparency = 0.93, Thickness = 1,
ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
}, parent)
end
local function _0xECCF(obj, _0x68C8, props, style, _0xBF3E)
local _0x2BC9 = _0x8B31:Create(obj, TweenInfo.new(_0x68C8, style or _0x582C, _0xBF3E or Enum.EasingDirection.Out), props)
_0x2BC9:Play()
return _0x2BC9
end
local function _0xA07D(host, color)
if not host or not host.Parent then return end
local _0xF30F = _0xF4AD("Frame", {
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.new(0.5, 0, 0.5, 0),
Size = UDim2.new(0, 0, 0, 0),
BackgroundColor3 = color or _0x4954,
BackgroundTransparency = 0.78,
BorderSizePixel = 0,
}, host)
_0x5F5B(_0xF30F, 1000)
local _0xF239 = math.max(host.AbsoluteSize.X, host.AbsoluteSize.Y) * 1.7
_0xECCF(_0xF30F, 0.55, { Size = UDim2.new(0, _0xF239, 0, _0xF239), BackgroundTransparency = 1 })
task.delay(0.6, function() if _0xF30F then _0xF30F:Destroy() end end)
end
local function _0xFE61(_0xDA00, stroke, host)
host.MouseEnter:Connect(function()
_0xECCF(_0xDA00, 0.18, { BackgroundColor3 = _0x8488.cardHover })
_0xECCF(stroke, 0.18, { Color = _0x8488.accent, Transparency = 0.55 })
end)
host.MouseLeave:Connect(function()
_0xECCF(_0xDA00, 0.18, { BackgroundColor3 = _0x8488.card })
_0xECCF(stroke, 0.18, { Color = _0x4954, Transparency = 0.93 })
end)
end
local function _0x0FE5(input)
return input.UserInputType == Enum.UserInputType.MouseButton1
or input.UserInputType == Enum.UserInputType.Touch
end
local function _0x0422(input)
return input.UserInputType == Enum.UserInputType.MouseMovement
or input.UserInputType == Enum.UserInputType.Touch
endlocal _0x38DE = _0xF4AD("ScreenGui", {
Name = _0x0332,
ResetOnSpawn = false,
IgnoreGuiInset = true,
ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
DisplayOrder = 50,
})
_0x38DE.Parent = _0xAA0F()
local function _0x444A()
local _0xCEBA = _0xE2AB.CurrentCamera
local _0xD9B7 = _0x549F.Character
local _0x436F = _0xD9B7 and _0xD9B7:FindFirstChildOfClass("Humanoid")
if _0xCEBA and _0x436F then _0xCEBA.CameraSubject = _0x436F end
end
local _0x0540 = false
local function _0xFB9B()
if _0x0540 then return end
_0x0540 = true
_0x1967()
for _, _0xA014 in ipairs(_0x5102) do pcall(function() _0xA014:Disconnect() end) end
table.clear(_0x5102)
if _0xB63D.camlock then pcall(_0x444A) end
_0x38DE:Destroy()
_G.LwizzHubUnload = nil
end
_G.LwizzHubUnload = _0xFB9Blocal _0xDE32, _0x4C51, _0x64F8
local _0xDF8A
local _0x75BD, _0x6D88local _0xB198, _0x0C49 = 380, 300
local _0xBAD0, _0xE7CB, _0x624E = 40, 92, 26
local _0x149C = _0x4789.TouchEnabled and not _0x4789.KeyboardEnabled
local function _0x2593()
local _0xCEBA = _0xE2AB.CurrentCamera
if not _0xCEBA then return 1 end
local _0x55D3 = _0xCEBA.ViewportSize
if _0x55D3.X < 50 or _0x55D3.Y < 50 then return 1 end
return math.clamp(math.min((_0x55D3.X - 24) / _0xB198, (_0x55D3.Y - 24) / _0x0C49), 0.5, 1)
end
local _0x7766 = _0x2593()
local _0x58B9 = UDim2.new(0, _0xE7CB + 16, 0, _0xBAD0 + 8)
local _0xDD20 = _0xF4AD("Frame", {
AnchorPoint = Vector2.new(0.5, 0.5),
Size = UDim2.new(0, _0xB198, 0, _0x0C49),
Position = UDim2.new(0.5, 0, 0.5, 0),
BackgroundTransparency = 1,
}, _0x38DE)
local _0x5023 = _0xF4AD("UIScale", { Scale = 0.6 * _0x7766 }, _0xDD20)
local _0x7A19 = _0xF4AD("Frame", {
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.new(0.5, 0, 0.5, 0),
Size = UDim2.new(1, 22, 1, 22),
BackgroundColor3 = _0x4954,
BackgroundTransparency = 1,
BorderSizePixel = 0,
ZIndex = 0,
}, _0xDD20)
_0x5F5B(_0x7A19, 26)
local _0x8FC4 = _0xF4AD("UIGradient", { Color = _0xF3E1 }, _0x7A19)
local _0x1776 = _0xF4AD("Frame", {
Size = UDim2.new(1, 0, 1, 0),
BackgroundColor3 = _0x8488.bg,
BorderSizePixel = 0,
ClipsDescendants = true,
ZIndex = 1,
}, _0xDD20)
_0x5F5B(_0x1776, 14)
local _0xA952 = _0xF4AD("UIStroke", { Color = _0x4954, Thickness = 1.6 }, _0x1776)
local _0xD199 = _0xF4AD("UIGradient", { Color = _0xF3E1 }, _0xA952)local _0x0A60 = _0xF4AD("Frame", {
Size = UDim2.new(1, 0, 0, _0xBAD0),
BackgroundColor3 = _0x4954,
BorderSizePixel = 0,
}, _0x1776)
_0x5F5B(_0x0A60, 14)
local _0xA1E4 = _0xF4AD("UIGradient", { Color = ColorSequence.new(_0x8488.panel, Color3.fromRGB(32, 23, 56)) }, _0x0A60)
_0xF4AD("Frame", {
Size = UDim2.new(1, 0, 0, 1), Position = UDim2.new(0, 0, 1, -1),
BackgroundColor3 = _0x4954, BackgroundTransparency = 0.9, BorderSizePixel = 0,
}, _0x0A60)
local _0xDCAE = _0xF4AD("Frame", {
Size = UDim2.new(0, 28, 0, 28), Position = UDim2.new(0, 8, 0.5, -14),
BackgroundColor3 = Color3.new(0, 0, 0), BorderSizePixel = 0, ClipsDescendants = true,
}, _0x0A60)
_0x5F5B(_0xDCAE, 8)
_0xF4AD("UIStroke", { Color = _0x8488.accent, Thickness = 1, Transparency = 0.35 }, _0xDCAE)
if _0x357F then
_0xF4AD("ImageLabel", {
BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0),
Image = _0x357F, ScaleType = Enum.ScaleType.Crop,
}, _0xDCAE)
else
local _0x287F = _0x0AFF(_0xDCAE,"LH", 13, _0x8488.accent2, Enum.TextXAlignment.Center)
_0x287F.Font = _0x33EC
end
local _0xBFA6 = _0x0AFF(_0x0A60, _0x10D8, 16, _0x4954)
_0xBFA6.RichText = true
_0xBFA6.Font = _0x33EC
_0xBFA6.Position = UDim2.new(0, 44, 0, 3)
_0xBFA6.Size = UDim2.new(0, 170, 0, 20)
local _0x5058 = _0x0AFF(_0x0A60,"BLUE LOCK ASSIST", 8, _0x8488.sub)
_0x5058.Position = UDim2.new(0, 45, 0, 24)
_0x5058.Size = UDim2.new(0, 190, 0, 12)
local function _0xF92B(text, xoff, color, hover_color)
local _0x8EAF = _0xF4AD("TextButton", {
Size = UDim2.new(0, 24, 0, 24), Position = UDim2.new(1, xoff, 0.5, -12),
BackgroundColor3 = color, Text = text, TextColor3 = _0x4954,
Font = Enum.Font.GothamBold, TextSize = 13, AutoButtonColor = false,
ClipsDescendants = true,
}, _0x0A60)
_0x5F5B(_0x8EAF, 8)
_0x8EAF.MouseEnter:Connect(function() _0xECCF(_0x8EAF, 0.15, { BackgroundColor3 = hover_color }) end)
_0x8EAF.MouseLeave:Connect(function() _0xECCF(_0x8EAF, 0.15, { BackgroundColor3 = color }) end)
return _0x8EAF
end
local _0x5474 = _0xF92B("-", -58, _0x8488.off, _0x8488.accent)
local _0xF64F = _0xF92B("x", -30, Color3.fromRGB(150, 50, 65), _0x8488.danger)
_0x2BE8(_0xF64F.Activated, function() _0xA07D(_0xF64F) _0xFB9B() end)local _0xD98F = _0xF4AD("Frame", {
Position = UDim2.new(0, 0, 0, _0xBAD0),
Size = UDim2.new(0, _0xE7CB, 1, -(_0xBAD0 + _0x624E)),
BackgroundColor3 = _0x8488.panel, BackgroundTransparency = 0.12, BorderSizePixel = 0,
}, _0x1776)
_0xF4AD("Frame", {
Size = UDim2.new(0, 1, 1, 0), Position = UDim2.new(1, -1, 0, 0),
BackgroundColor3 = _0x4954, BackgroundTransparency = 0.94, BorderSizePixel = 0,
}, _0xD98F)
local _0x6E68 = _0xF4AD("Frame", {
Size = UDim2.new(0, 3, 0, 22), Position = UDim2.new(0, 0, 0, 11),
BackgroundColor3 = _0x4954, BorderSizePixel = 0,
}, _0xD98F)
_0x5F5B(_0x6E68, 2)
_0xF4AD("UIGradient", { Rotation = 90, Color = _0xDC48 }, _0x6E68)local _0x3FE8 = _0xF4AD("Frame", {
Size = UDim2.new(1, 0, 0, _0x624E), Position = UDim2.new(0, 0, 1, -_0x624E),
BackgroundColor3 = _0x8488.panel, BackgroundTransparency = 0.05, BorderSizePixel = 0,
}, _0x1776)
_0x5F5B(_0x3FE8, 14)
_0xF4AD("Frame", {
Size = UDim2.new(1, 0, 0, 1), BackgroundColor3 = _0x4954,
BackgroundTransparency = 0.94, BorderSizePixel = 0,
}, _0x3FE8)
local _0x2744 = _0xF4AD("Frame", {
Size = UDim2.new(0, 7, 0, 7), Position = UDim2.new(0, 10, 0.5, -3.5),
BackgroundColor3 = _0x8488.off, BorderSizePixel = 0,
}, _0x3FE8)
_0x5F5B(_0x2744, 4)
local _0xF0C6 = _0x0AFF(_0x3FE8,"● searching for ball...", 10, _0x8488.sub)
_0xF0C6.Position = UDim2.new(0, 24, 0, 0)
_0xF0C6.Size = UDim2.new(1, -140, 1, 0)
_0xF0C6.TextTruncate = Enum.TextTruncate.AtEnd
local _0x3817 = _0x0AFF(_0x3FE8, _0x149C and"tap orb to hide"or"RShift  hide", 9, _0x8488.sub, Enum.TextXAlignment.Right)
_0x3817.Position = UDim2.new(1, -96, 0, 0)
_0x3817.Size = UDim2.new(0, 88, 1, 0)
local _0x918A = nil
local function _0x9B2A()
local _0xAFE1 = (_0xB63D.magnet or _0xB63D.pass or _0xB63D.camlock) and true or false
if _0x918A ~= _0xAFE1 then
_0x918A = _0xAFE1
_0xECCF(_0x2744, 0.25, { BackgroundColor3 = _0xAFE1 and _0x8488.on or _0x8488.off })
end
endlocal _0xE75C = _0xF4AD("Frame", {
Size = UDim2.new(0, 184, 0, 28), Position = UDim2.new(1, 12, 1, -66),
BackgroundColor3 = _0x8488.panel, BorderSizePixel = 0, ZIndex = 20,
}, _0x1776)
_0x5F5B(_0xE75C, 8)
local _0x5F00 = _0xF4AD("UIStroke", { Color = _0x8488.accent, Thickness = 1, Transparency = 0.25 }, _0xE75C)
local _0xFC2B = _0xF4AD("Frame", {
Size = UDim2.new(0, 3, 1, -10), Position = UDim2.new(0, 6, 0, 5),
BackgroundColor3 = _0x4954, BorderSizePixel = 0, ZIndex = 21,
}, _0xE75C)
_0x5F5B(_0xFC2B, 2)
_0xF4AD("UIGradient", { Rotation = 90, Color = _0xDC48 }, _0xFC2B)
local _0xC313 = _0x0AFF(_0xE75C,"", 11, _0x8488.text)
_0xC313.Position = UDim2.new(0, 18, 0, 0)
_0xC313.Size = UDim2.new(1, -24, 1, 0)
_0xC313.ZIndex = 21
_0xC313.TextTruncate = Enum.TextTruncate.AtEnd
local _0x3B81 = 0
local function _0x6F1F(text)
_0x3B81 += 1
local _0x0A66 = _0x3B81
_0xC313.Text = text
_0xECCF(_0xE75C, 0.35, { Position = UDim2.new(1, -194, 1, -66) }, Enum.EasingStyle.Back)
task.delay(1.7, function()
if _0x0A66 == _0x3B81 and _0xE75C.Parent then
_0xECCF(_0xE75C, 0.3, { Position = UDim2.new(1, 12, 1, -66) })
end
end)
endlocal _0x168F = _0xF4AD("Frame", {
AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.new(0, 50, 0, 50),
Position = _0xDD20.Position, BackgroundTransparency = 1, Visible = false,
}, _0x38DE)
local _0x9C87 = _0xF4AD("UIScale", { Scale = 1 }, _0x168F)
local _0x6580 = _0xF4AD("Frame", {
AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 0),
Size = UDim2.new(1, 18, 1, 18), BackgroundColor3 = _0x4954,
BackgroundTransparency = 0.86, BorderSizePixel = 0,
}, _0x168F)
_0x5F5B(_0x6580, 1000)
local _0x3AAE = _0xF4AD("UIGradient", { Color = _0xF3E1 }, _0x6580)
local _0x2BF6 = _0xF4AD("TextButton", {
Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = _0x8488.panel,
Text = _0x357F and""or"LH", TextColor3 = _0x8488.text, Font = Enum.Font.GothamBlack,
TextSize = 20, AutoButtonColor = false,
}, _0x168F)
_0x5F5B(_0x2BF6, 1000)
if _0x357F then
local _0x95EC = _0xF4AD("ImageLabel", {
BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0),
Image = _0x357F, ScaleType = Enum.ScaleType.Crop,
}, _0x2BF6)
_0x5F5B(_0x95EC, 1000)
end
local _0xB8A4 = _0xF4AD("UIStroke", { Color = _0x4954, Thickness = 2 }, _0x2BF6)
local _0x8E25 = _0xF4AD("UIGradient", { Color = _0xF3E1 }, _0xB8A4)
_0x2BF6.MouseEnter:Connect(function() _0xECCF(_0x9C87, 0.2, { Scale = 1.1 }, Enum.EasingStyle.Back) end)
_0x2BF6.MouseLeave:Connect(function() _0xECCF(_0x9C87, 0.2, { Scale = 1 }, Enum.EasingStyle.Back) end)local _0x7A3E = {}
local function _0x53FA(handle, target, shared_st)
local _0x842C = shared_st or { dragged = false, _0x645B = target.Position }
local _0x2832, _0x44F9, _0x68AD
_0x2BE8(handle.InputBegan, function(input)
if not _0x0FE5(input) then return end
if _0xB63D.lock_drag then return end
_0x2832, _0x842C.dragged = true, false
_0x44F9, _0x68AD = input.Position, _0x842C.goal
local _0xA014
_0xA014 = input.Changed:Connect(function()
if input.UserInputState == Enum.UserInputState.End then
_0x2832 = false
if _0x842C.dragged then _0x3C22() end
_0xA014:Disconnect()
end
end)
end)
_0x2BE8(_0x4789.InputChanged, function(input)
if _0x2832 and _0x0422(input) then
local _0x0DA4 = input.Position - _0x44F9
if _0x0DA4.Magnitude > 6 then _0x842C.dragged = true end
_0x842C.goal = UDim2.new(_0x68AD.X.Scale, _0x68AD.X.Offset + _0x0DA4.X, _0x68AD.Y.Scale, _0x68AD.Y.Offset + _0x0DA4.Y)
end
end)
if not shared_st then _0x7A3E[#_0x7A3E + 1] = { _0x842C = _0x842C, target = target } end
return _0x842C
end
local _0x5812 = _0x53FA(_0x0A60, _0xDD20)
_0x53FA(_0x3FE8, _0xDD20, _0x5812)
local _0x8877 = _0x53FA(_0x2BF6, _0x168F)local _0xB20B = false
_0x75BD = function()
if _0xB20B then return end
_0xB20B = true
_0xDD20.Position = _0x168F.Position
_0x5812.goal = _0x8877.goal
_0x168F.Visible = false
_0x5023.Scale = 0.7 * _0x7766
_0xDD20.Visible = true
_0xECCF(_0x5023, 0.45, { Scale = _0x7766 }, Enum.EasingStyle.Back)
_0xB20B = false
end
_0x6D88 = function()
if _0xB20B or not _0xDD20.Visible then return end
_0xB20B = true
_0x168F.Position = _0xDD20.Position
_0x8877.goal = _0x5812.goal
local _0x68C8 = _0xECCF(_0x5023, 0.22, { Scale = 0.55 * _0x7766 }, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
_0x68C8.Completed:Wait()
_0xDD20.Visible = false
_0x9C87.Scale = 0.3
_0x168F.Visible = true
_0xECCF(_0x9C87, 0.4, { Scale = 1 }, Enum.EasingStyle.Back)
_0xB20B = false
end
_0x2BE8(_0x5474.Activated, function() _0xA07D(_0x5474) task.spawn(_0x6D88) end)
_0x2BE8(_0x2BF6.Activated, function() if not _0x8877.dragged then _0x75BD() end end)
do
local _0xCEBA = _0xE2AB.CurrentCamera
if _0xCEBA then
_0x2BE8(_0xCEBA:GetPropertyChangedSignal("ViewportSize"), function()
_0x7766 = _0x2593()
if _0xDD20.Visible and not _0xB20B then _0x5023.Scale = _0x7766 end
end)
end
endlocal _0x5B80, _0x6A44, _0x9A26 = {}, {}, {}
local _0xEE6D, _0x5E83
local function _0xDD41(name)
_0xEE6D = name
_0x3C22()
for _0x39DA, _0x14C4 in pairs(_0x5B80) do _0x14C4.Visible = (_0x39DA == name) end
for _0x39DA, _0x8EAF in pairs(_0x6A44) do
local _0xA4CC = (_0x39DA == name)
_0xECCF(_0x8EAF, 0.2, { TextColor3 = _0xA4CC and _0x8488.text or _0x8488.sub, BackgroundTransparency = _0xA4CC and 0.35 or 1 })
end
local _0x5C50 = table.find(_0x9A26, name) or 1
_0xECCF(_0x6E68, 0.35, { Position = UDim2.new(0, 0, 0, 11 + (_0x5C50 - 1) * 33) }, Enum.EasingStyle.Back)
local _0x14C4 = _0x5B80[name]
_0x14C4.Position = UDim2.new(0, _0xE7CB + 32, 0, _0xBAD0 + 8)
_0xECCF(_0x14C4, 0.35, { Position = _0x58B9 })
end
local function _0x41FF(name)
local _0x5C50 = #_0x9A26 + 1
_0x9A26[_0x5C50] = name
local _0x8EAF = _0xF4AD("TextButton", {
Size = UDim2.new(1, -16, 0, 28), Position = UDim2.new(0, 8, 0, 8 + (_0x5C50 - 1) * 33),
BackgroundColor3 = _0x8488.card, BackgroundTransparency = 1, Text = name,
TextColor3 = _0x8488.sub, Font = Enum.Font.GothamBold, TextSize = 12,
TextXAlignment = Enum.TextXAlignment.Left, AutoButtonColor = false, ClipsDescendants = true,
}, _0xD98F)
_0x5F5B(_0x8EAF, 8)
_0xF4AD("UIPadding", { PaddingLeft = UDim.new(0, 14) }, _0x8EAF)
_0x8EAF.MouseEnter:Connect(function()
if _0xEE6D ~= name then _0xECCF(_0x8EAF, 0.15, { TextColor3 = _0x8488.text, BackgroundTransparency = 0.7 }) end
end)
_0x8EAF.MouseLeave:Connect(function()
if _0xEE6D ~= name then _0xECCF(_0x8EAF, 0.15, { TextColor3 = _0x8488.sub, BackgroundTransparency = 1 }) end
end)
_0x2BE8(_0x8EAF.Activated, function()
if _0xEE6D ~= name then _0xA07D(_0x8EAF, _0x8488.accent) _0xDD41(name) end
end)
_0x6A44[name] = _0x8EAF
local _0x8EFC = _0xF4AD("ScrollingFrame", {
Position = _0x58B9, Size = UDim2.new(1, -(_0xE7CB + 24), 1, -(_0xBAD0 + _0x624E + 16)),
BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 3,
ScrollBarImageColor3 = _0x8488.accent, CanvasSize = UDim2.new(),
AutomaticCanvasSize = Enum.AutomaticSize.Y, Visible = false,
}, _0x1776)
_0xF4AD("UIListLayout", { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }, _0x8EFC)
_0xF4AD("UIPadding", { PaddingRight = UDim.new(0, 6), PaddingBottom = UDim.new(0, 6) }, _0x8EFC)
_0x5B80[name] = _0x8EFC
_0x5E83 = _0x8EFC
endlocal function _0x3529(h)
local _0x059D = _0xF4AD("Frame", {
Size = UDim2.new(1, 0, 0, h or 38), BackgroundColor3 = _0x8488.card,
BorderSizePixel = 0, ClipsDescendants = true,
}, _0x5E83)
_0x5F5B(_0x059D, 9)
return _0x059D, _0x3711(_0x059D)
end
local function _0xE8F2(text, default, on_change)
local _0xDA00, _0xC675 = _0x3529(34)
local _0x58E2 = _0x0AFF(_0xDA00, text, 12)
_0x58E2.Position = UDim2.new(0, 12, 0, 0)
_0x58E2.Size = UDim2.new(1, -70, 1, 0)
local _0x707A = _0xF4AD("Frame", {
Size = UDim2.new(0, 40, 0, 20), Position = UDim2.new(1, -52, 0.5, -10),
BorderSizePixel = 0,
}, _0xDA00)
_0x5F5B(_0x707A, 10)
local _0xB356 = _0xF4AD("Frame", {
Size = UDim2.new(0, 16, 0, 16), BackgroundColor3 = _0x4954, BorderSizePixel = 0,
}, _0x707A)
_0x5F5B(_0xB356, 8)
local _0x8340 = default
local function _0xD881(anim)
local _0x68C8 = anim and 0.25 or 0
_0x8B31:Create(_0x707A, TweenInfo.new(_0x68C8, _0x582C), { BackgroundColor3 = _0x8340 and _0x8488.on or _0x8488.off }):Play()
_0x8B31:Create(_0xB356, TweenInfo.new(_0x68C8, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
{ Position = _0x8340 and UDim2.new(1, -18, 0, 2) or UDim2.new(0, 2, 0, 2) }):Play()
end
local function _0xEAAE(v, silent)
_0x8340 = v and true or false
_0xD881(not silent)
if not silent then on_change(_0x8340) end
end
_0xD881(false)
local _0x41C1 = _0xF4AD("TextButton", { Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Text =""}, _0xDA00)
_0xFE61(_0xDA00, _0xC675, _0x41C1)
_0x2BE8(_0x41C1.Activated, function()
_0xEAAE(not _0x8340)
_0xA07D(_0xDA00, _0x8340 and _0x8488.on or _0x8488.accent)
_0x9B2A()
end)
return _0xEAAE
end
local function _0x9D3E(text, color, on_click)
local _0xD7EE = _0xF4AD("Frame", { Size = UDim2.new(1, -6, 0, 32), BackgroundTransparency = 1, ClipsDescendants = true }, _0x5E83)
_0x5F5B(_0xD7EE, 8)
local _0xB51C = _0xF4AD("Frame", { Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = _0x4954, BorderSizePixel = 0 }, _0xD7EE)
local _0x8C1F = _0xF4AD("UIGradient", { Color = ColorSequence.new(_0x8488.deep, color) }, _0xB51C)
local _0x8EAF = _0xF4AD("TextButton", {
Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Text = text,
TextColor3 = _0x4954, Font = Enum.Font.GothamBold, TextSize = 12, AutoButtonColor = false, ZIndex = 3,
}, _0xD7EE)
_0x8EAF.MouseEnter:Connect(function()
_0xECCF(_0x8C1F, 0.4, { Rotation = 25 })
_0xECCF(_0xB51C, 0.15, { BackgroundTransparency = 0.15 })
end)
_0x8EAF.MouseLeave:Connect(function()
_0xECCF(_0x8C1F, 0.4, { Rotation = 0 })
_0xECCF(_0xB51C, 0.15, { BackgroundTransparency = 0 })
end)
_0x2BE8(_0x8EAF.Activated, function() _0xA07D(_0xD7EE) on_click() end)
return _0x8EAF
end
local function _0xEF04(text, min, max, default, fmt, on_change)
local _0xDA00, _0xC675 = _0x3529(46)
_0xFE61(_0xDA00, _0xC675, _0xDA00)
local _0x58E2 = _0x0AFF(_0xDA00, text, 12)
_0x58E2.Position = UDim2.new(0, 12, 0, 4)
_0x58E2.Size = UDim2.new(0.6, 0, 0, 20)
local _0x70B3 = _0x0AFF(_0xDA00,"", 12, _0x8488.on, Enum.TextXAlignment.Right)
_0x70B3.Position = UDim2.new(0.5, 0, 0, 4)
_0x70B3.Size = UDim2.new(0.5, -12, 0, 20)
_0x70B3.Font = Enum.Font.GothamBold
local _0xC64F = _0xF4AD("Frame", {
Size = UDim2.new(1, -24, 0, 6), Position = UDim2.new(0, 12, 0, 32),
BackgroundColor3 = _0x8488.off, BorderSizePixel = 0,
}, _0xDA00)
_0x5F5B(_0xC64F, 3)
local _0xB51C = _0xF4AD("Frame", { Size = UDim2.new(0, 0, 1, 0), BackgroundColor3 = _0x4954, BorderSizePixel = 0 }, _0xC64F)
_0x5F5B(_0xB51C, 3)
_0xF4AD("UIGradient", { Color = _0xDC48 }, _0xB51C)
local _0xB356 = _0xF4AD("Frame", {
Size = UDim2.new(0, 12, 0, 12), AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.new(0, 0, 0.5, 0), BackgroundColor3 = _0x4954, BorderSizePixel = 0, ZIndex = 2,
}, _0xC64F)
_0x5F5B(_0xB356, 6)
local _0x41C1 = _0xF4AD("TextButton", {
Size = UDim2.new(1, 0, 0, 24), Position = UDim2.new(0, 0, 0, 22),
BackgroundTransparency = 1, Text ="", ZIndex = 5,
}, _0xDA00)
local function _0x0AF6(v)
v = math.clamp(v, min, max)
local _0xD076 = (v - min) / (max - min)
_0xB51C.Size = UDim2.new(_0xD076, 0, 1, 0)
_0xB356.Position = UDim2.new(_0xD076, 0, 0.5, 0)
_0x70B3.Text = fmt(v)
on_change(v)
end
local function _0xC703(x)
local _0xD076 = math.clamp((x - _0xC64F.AbsolutePosition.X) / math.max(_0xC64F.AbsoluteSize.X, 1), 0, 1)
_0x0AF6(math.floor((min + (max - min) * _0xD076) * 10 + 0.5) / 10)
end
local _0x2832 = false
_0x2BE8(_0x41C1.InputBegan, function(input)
if not _0x0FE5(input) then return end
_0x2832 = true
_0x5E83.ScrollingEnabled = false
_0xC703(input.Position.X)
local _0xA014
_0xA014 = input.Changed:Connect(function()
if input.UserInputState == Enum.UserInputState.End then
_0x2832 = false
_0x5E83.ScrollingEnabled = true
_0xA014:Disconnect()
end
end)
end)
_0x2BE8(_0x4789.InputChanged, function(input)
if _0x2832 and _0x0422(input) then _0xC703(input.Position.X) end
end)
_0x0AF6(default)
endlocal _0xD114, _0x320B = nil, 0
local function _0x87D4()
if _0xD114 and _0xD114.Parent then return _0xD114 end
local _0x3D95 = os.clock()
if _0x3D95 - _0x320B < 0.5 then return nil end
_0x320B = _0x3D95
for _, obj in ipairs(_0xE2AB:GetDescendants()) do
if obj:IsA("BasePart") then
local _0x39DA = obj.Name:lower()
if _0x39DA =="ball"or _0x39DA:find("football", 1, true) or _0x39DA:find("soccer", 1, true) then
_0xD114 = obj
return obj
end
end
end
_0xD114 = nil
return nil
end
local function _0x9C01()
local _0xD9B7 = _0x549F.Character
return _0xD9B7 and _0xD9B7:FindFirstChild("HumanoidRootPart")
end
local function _0xF73A(_0x9CAE)
for _, _0x14C4 in ipairs(_0xD990:GetPlayers()) do
if _0x14C4 ~= _0x549F and _0x14C4.Character then
local _0xBE3A = _0x14C4.Character:FindFirstChild("HumanoidRootPart")
if _0xBE3A and (_0x9CAE.Position - _0xBE3A.Position).Magnitude < 3.5 then return true end
end
end
return _0x9CAE:FindFirstChildOfClass("Weld")
or _0x9CAE:FindFirstChildOfClass("WeldConstraint")
or _0x9CAE:FindFirstChildOfClass("Motor6D")
or false
end
local function _0x046C()
local _0x661E = {}
for _, _0x14C4 in ipairs(_0xD990:GetPlayers()) do
if _0x14C4 ~= _0x549F then table.insert(_0x661E, _0x14C4) end
end
table.sort(_0x661E, function(_0x5A09, _0x8EAF) return _0x5A09.DisplayName:lower() < _0x8EAF.DisplayName:lower() end)
return _0x661E
end
local function _0x988E(my_root)
local _0x68C8 = _0xB63D.target
if _0x68C8 then
local _0xAA86 = _0x68C8.Character and _0x68C8.Character:FindFirstChild("HumanoidRootPart")
return _0xAA86end
local _0x1AFD, _0x4796 = nil, math.huge
for _, _0x14C4 in ipairs(_0xD990:GetPlayers()) do
if _0x14C4 ~= _0x549F and _0x14C4.Character then
local _0x710F = _0x14C4.Character:FindFirstChild("HumanoidRootPart")
if _0x710F then
local _0x0DA4 = (_0x710F.Position - my_root.Position).Magnitude
if _0x0DA4 < _0x4796 then _0x1AFD, _0x4796 = _0x710F, _0x0DA4 end
end
end
end
return _0x1AFD
end
local function _0x0C21(_0x9CAE, my_root)
local _0x39E9 = _0x988E(my_root)
if not _0x39E9 then return false end
local _0xCCDE = _0x39E9.Position - _0x9CAE.Position
if _0xCCDE.Magnitude < 1 then return false end
pcall(function() _0x9CAE.AssemblyLinearVelocity = _0xCCDE.Unit * (_0xB63D.speed * 35) end)
return true
end
local function _0xC51C(cf_fn, label)
local _0x9CAE = _0x87D4()
if not _0x9CAE then _0x6F1F("ball not found") return end
if _0xF73A(_0x9CAE) then _0x6F1F("ball is held") return end
local _0x5FFA = cf_fn()
if not _0x5FFA then return end
_0x9CAE.CFrame = _0x5FFA
_0x6F1F(label)
end_0x41FF("Ball")
_0x41FF("Pass")
_0x41FF("TP")
_0x41FF("Misc")_0x5E83 = _0x5B80.Ball
_0xDE32 = _0xE8F2("Loop magnet  [M]", false, function(v)
_0xB63D.magnet = v
if v and _0xB63D.pass then
_0xB63D.pass = false
_0x4C51(false, true)
end
if not v and _0xD114 then pcall(function() _0xD114.CanCollide = true end) end
_0x6F1F(v and"magnet on"or"magnet off")
end)
_0xEF04("Ball speed", 0.5, 15, _0xB63D.speed,
function(v) return tostring(math.floor(v * 10 + 0.5)) end,
function(v) _0xB63D.speed = v end)
dolocal _0xDA00, _0xC675 = _0x3529(104)
_0xFE61(_0xDA00, _0xC675, _0xDA00)
local _0xA3D1 = _0x0AFF(_0xDA00,"BALL", 10, _0x8488.sub, Enum.TextXAlignment.Center)
_0xA3D1.Position = UDim2.new(0, 66, 0, 36)
_0xA3D1.Size = UDim2.new(0, 66, 0, 32)
_0xA3D1.Font = Enum.Font.GothamBold
local function _0x1A76(text, x, y, w, vec)
local _0x8EAF = _0xF4AD("TextButton", {
Size = UDim2.new(0, w, 0, 32), Position = UDim2.new(0, x, 0, y),
BackgroundColor3 = _0x8488.off, BorderSizePixel = 0, Text = text,
TextColor3 = _0x8488.text, Font = Enum.Font.GothamBold, TextSize = 11,
AutoButtonColor = false,
}, _0xDA00)
_0x5F5B(_0x8EAF, 7)
_0x2BE8(_0x8EAF.InputBegan, function(input)
if not _0x0FE5(input) then return end
if _0xB63D.magnet or _0xB63D.pass then
_0x6F1F("turn off magnet / pass to drive")
return
end
_0xB63D.held[_0x8EAF] = vec
_0xECCF(_0x8EAF, 0.15, { BackgroundColor3 = _0x8488.accent })
local _0xA014
_0xA014 = input.Changed:Connect(function()
if input.UserInputState == Enum.UserInputState.End then
_0xB63D.held[_0x8EAF] = nil
_0xECCF(_0x8EAF, 0.15, { BackgroundColor3 = _0x8488.off })
_0xA014:Disconnect()
end
end)
end)
end
_0x1A76("FWD", 66, 2, 66, Vector3.new(0, 0, -1))
_0x1A76("LEFT", 4, 36, 52, Vector3.new(-1, 0, 0))
_0x1A76("RIGHT", 138, 36, 52, Vector3.new(1, 0, 0))
_0x1A76("BACK", 66, 70, 66, Vector3.new(0, 0, 1))
_0x1A76("UP", 196, 2, 52, Vector3.new(0, 1, 0))
_0x1A76("DOWN", 196, 70, 52, Vector3.new(0, -1, 0))
end
_0x64F8 = _0xE8F2("Camera follows ball", false, function(v)
_0xB63D.camlock = v
if not v then _0x444A() end
_0x6F1F(v and"camera locked on ball"or"camera released")
_0x9B2A()
end)_0x5E83 = _0x5B80.Pass
_0x4C51 = _0xE8F2("Auto pass  [P]", false, function(v)
_0xB63D.pass = v
if v and _0xB63D.magnet then
_0xB63D.magnet = false
_0xDE32(false, true)
end
_0x6F1F(v and"auto pass on"or"auto pass off")
end)
dolocal _0xDA00, _0xC675 = _0x3529(34)
_0xFE61(_0xDA00, _0xC675, _0xDA00)
local function _0xAF38(text, x, step)
local _0x8EAF = _0xF4AD("TextButton", {
Size = UDim2.new(0, 26, 0, 24), Position = x,
BackgroundColor3 = _0x8488.off, BorderSizePixel = 0, Text = text,
TextColor3 = _0x8488.text, Font = Enum.Font.GothamBold, TextSize = 13,
AutoButtonColor = false,
}, _0xDA00)
_0x5F5B(_0x8EAF, 7)
_0x8EAF.MouseEnter:Connect(function() _0xECCF(_0x8EAF, 0.15, { BackgroundColor3 = _0x8488.accent }) end)
_0x8EAF.MouseLeave:Connect(function() _0xECCF(_0x8EAF, 0.15, { BackgroundColor3 = _0x8488.off }) end)
_0x2BE8(_0x8EAF.Activated, function()
_0xA07D(_0x8EAF)
local _0x661E = _0x046C()
local _0x5C50 = 0
for i, _0x14C4 in ipairs(_0x661E) do
if _0x14C4 == _0xB63D.target then _0x5C50 = i break end
end
_0x5C50 = (_0x5C50 + step) % (#_0x661E + 1)
_0xB63D.target = (_0x5C50 == 0) and nil or _0x661E[_0x5C50]
_0xDF8A()
end)
end
_0xAF38("<", UDim2.new(0, 6, 0.5, -12), -1)
_0xAF38(">", UDim2.new(1, -32, 0.5, -12), 1)
local _0xC823 = _0x0AFF(_0xDA00,"", 12, _0x8488.text, Enum.TextXAlignment.Center)
_0xC823.Position = UDim2.new(0, 38, 0, 0)
_0xC823.Size = UDim2.new(1, -76, 1, 0)
_0xC823.TextTruncate = Enum.TextTruncate.AtEnd
_0xDF8A = function()
local _0x68C8 = _0xB63D.target
_0xC823.Text = _0x68C8 and (_0x68C8.DisplayName .." (@".. _0x68C8.Name ..")") or"Nearest to me"end
_0xDF8A()
end
_0x9D3E("Pass once", _0x8488.accent, function()
local _0x9CAE, _0xBE3A = _0x87D4(), _0x9C01()
if not _0x9CAE or not _0xBE3A then _0x6F1F("ball not found") return end
if _0xF73A(_0x9CAE) then _0x6F1F("ball is held") return end
_0x6F1F(_0x0C21(_0x9CAE, _0xBE3A) and"passed"or"no target")
end)
do
local _0xDA00 = _0x3529(44)
local _0x58E2 = _0x0AFF(_0xDA00,"Pick a teammate with < >, or leave on \"Nearest\". Pass power follows Ball speed.", 10, _0x8488.sub)
_0x58E2.Position = UDim2.new(0, 10, 0, 0)
_0x58E2.Size = UDim2.new(1, -20, 1, 0)
_0x58E2.TextWrapped = true
end_0x5E83 = _0x5B80.TP
local function _0xF044()
_0xC51C(function()
local _0xBE3A = _0x9C01()
return _0xBE3A and _0xBE3A.CFrame * CFrame.new(0, 0, -3)
end,"ball → your feet")
end
_0x9D3E("Ball → my feet  [T]", _0x8488.accent2, _0xF044)
_0x9D3E("Ball → home goal", Color3.fromRGB(155, 89, 182), function()
_0xC51C(function() return _0xED00 end,"ball → home")
end)
_0x9D3E("Ball → away goal", Color3.fromRGB(230, 126, 34), function()
_0xC51C(function() return _0x76DA end,"ball → away")
end)_0x5E83 = _0x5B80.Misc
_0xE8F2("Lock window position", false, function(v)
_0xB63D.lock_drag = v
_0x6F1F(v and"window locked"or"window unlocked")
end)
do
local _0xDA00 = _0x3529(78)
local _0x58E2 = _0x0AFF(_0xDA00,"RightShift  hide / show\nM  loop magnet\nP  auto pass\nT  ball to my feet", 11, _0x8488.sub)
_0x58E2.Position = UDim2.new(0, 10, 0, 0)
_0x58E2.Size = UDim2.new(1, -20, 1, 0)
_0x58E2.TextYAlignment = Enum.TextYAlignment.Center
end
_0x9D3E("Unload Lwizz Hub", _0x8488.danger, _0xFB9B)_0x2BE8(_0x4789.InputBegan, function(input, processed)
if processed then return end
local _0x1E3F = input.KeyCode
if _0x1E3F == Enum.KeyCode.RightShift then
task.spawn(function()
if _0xDD20.Visible then _0x6D88() else _0x75BD() end
end)
elseif _0x1E3F == Enum.KeyCode.M then
_0xDE32(not _0xB63D.magnet)
elseif _0x1E3F == Enum.KeyCode.P then
_0x4C51(not _0xB63D.pass)
elseif _0x1E3F == Enum.KeyCode.T then
_0xF044()
end
end)
_0x2BE8(_0xD990.PlayerRemoving, function(_0x14C4)
if _0x14C4 == _0xB63D.target then
_0xB63D.target = nil
_0xDF8A()
end
end)local _0xF0B8, _0x8864 = 0, 0
_0x2BE8(_0x71D2.Heartbeat, function()
local _0x3D95 = os.clock()
local _0x9CAE = _0x87D4()
local _0xBE3A = _0x9C01()
if _0x3D95 - _0x8864 > 0.4 then
_0x8864 = _0x3D95
_0xF0C6.Text = _0x9CAE and"● ball found"or"● ball not found"_0xF0C6.TextColor3 = _0x9CAE and _0x8488.on or _0x8488.danger
end
if not (_0x9CAE and _0xBE3A) then
if _0xB63D.camlock and not _0x9CAE then _0x64F8(false) end
return
end
if _0xB63D.camlock then
local _0xCEBA = _0xE2AB.CurrentCamera
if _0xCEBA then
_0xCEBA.CameraType = Enum.CameraType.Custom
if _0xCEBA.CameraSubject ~= _0x9CAE then _0xCEBA.CameraSubject = _0x9CAE end
end
end
if _0xF73A(_0x9CAE) then return end
local _0x9BA3 = (_0x3D95 - _0xF0B8) >= 0.05
if _0xB63D.magnet then
if not _0x9BA3 then return end
_0xF0B8 = _0x3D95
pcall(function()
_0x9CAE.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
_0x9CAE.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
_0x9CAE.CFrame = _0xBE3A.CFrame * CFrame.new(0, 0, -3)
end)
if firetouchinterest then
local _0xD9B7 = _0x549F.Character
local _0x6A2C = _0xD9B7:FindFirstChild("Left Leg") or _0xD9B7:FindFirstChild("Right Leg")
or _0xD9B7:FindFirstChild("LeftLowerLeg") or _0xD9B7:FindFirstChild("RightLowerLeg") or _0xBE3A
firetouchinterest(_0x6A2C, _0x9CAE, 0)
firetouchinterest(_0x6A2C, _0x9CAE, 1)
end
elseif _0xB63D.pass then
if not _0x9BA3 then return end
_0xF0B8 = _0x3D95
_0x0C21(_0x9CAE, _0xBE3A)
elseif next(_0xB63D.held) then
local _0xBF3E = Vector3.new(0, 0, 0)
for _, v in pairs(_0xB63D.held) do _0xBF3E += v end
local _0xCEBA = _0xE2AB.CurrentCamera
if _0xCEBA then
local _0x5FFA = _0xCEBA.CFrame
local _0x1270 = _0x5FFA.LookVector * -_0xBF3E.Z + _0x5FFA.RightVector * _0xBF3E.X + Vector3.new(0, _0xBF3E.Y, 0)
if _0x1270.Magnitude > 0 then
pcall(function() _0x9CAE.AssemblyLinearVelocity = _0x1270.Unit * (_0xB63D.speed * 25) end)
end
end
end
end)local _0x081F = os.clock()
_0x2BE8(_0x71D2.RenderStepped, function(dt)
local _0x5A09 = 1 - math.exp(-dt * 18)
for _, sm in ipairs(_0x7A3E) do
local _0xAFE7 = sm.target
if _0xAFE7.Visible then
local _0xCBEB, _0x645B = _0xAFE7.Position, sm.st.goal
if _0xCBEB ~= _0x645B then
local _0xBBE5 = _0x645B.X.Offset - _0xCBEB.X.Offset
local _0x9DD3 = _0x645B.Y.Offset - _0xCBEB.Y.Offset
if _0xCBEB.X.Scale == _0x645B.X.Scale and _0xCBEB.Y.Scale == _0x645B.Y.Scale and math.abs(_0xBBE5) + math.abs(_0x9DD3) < 0.5 then
_0xAFE7.Position = _0x645B
else
_0xAFE7.Position = _0xCBEB:Lerp(_0x645B, _0x5A09)
end
end
end
end
local _0x68C8 = os.clock() - _0x081F
local _0xED65 = (_0x68C8 * 50) % 360
_0xD199.Rotation = _0xED65
_0x8FC4.Rotation = _0xED65
_0x3AAE.Rotation = _0xED65
_0x8E25.Rotation = _0xED65
local _0x6575 = 0.5 + 0.5 * math.sin(_0x68C8 * 2)
if _0xDD20.Visible then
_0x7A19.BackgroundTransparency = 0.9 - 0.05 * _0x6575
end
if _0x168F.Visible then
_0xB8A4.Transparency = 0.1 + 0.3 * _0x6575
_0x6580.BackgroundTransparency = 0.88 - 0.06 * _0x6575
end
end)_0x6325.get = function()
local _0x8C1F = _0xDD20.Visible and _0x5812.goal or _0x8877.goal
return { _0x6206 = { _0x8C1F.X.Scale, _0x8C1F.X.Offset, _0x8C1F.Y.Scale, _0x8C1F.Y.Offset }, tab = _0xEE6D }
end
if _0xCD60 and type(_0xCD60.pos) =="table"then
local _0xCA23 = _0xCD60.pos
local _0x7A2E = type(_0xCA23[1]) =="number"and type(_0xCA23[2]) =="number"and type(_0xCA23[3]) =="number"and type(_0xCA23[4]) =="number"if _0x7A2E then
local _0xCEBA = _0xE2AB.CurrentCamera
if _0xCEBA then
local _0x55D3 = _0xCEBA.ViewportSize
local _0xBC9D, _0x07C4 = _0xCA23[1] * _0x55D3.X + _0xCA23[2], _0xCA23[3] * _0x55D3.Y + _0xCA23[4]
if _0xBC9D > 40 and _0xBC9D < _0x55D3.X - 40 and _0x07C4 > 40 and _0x07C4 < _0x55D3.Y - 40 then
local _0x6206 = UDim2.new(_0xCA23[1], _0xCA23[2], _0xCA23[3], _0xCA23[4])
_0xDD20.Position, _0x5812.goal = _0x6206, _0x6206
_0x168F.Position, _0x8877.goal = _0x6206, _0x6206
end
end
end
end
_0xDD41((_0xCD60 and type(_0xCD60.tab) =="string"and _0x5B80[_0xCD60.tab]) and _0xCD60.tab or"Ball")
_0xDD20.Visible = true
_0xECCF(_0x5023, 0.6, { Scale = _0x7766 }, Enum.EasingStyle.Back)
_0xECCF(_0x7A19, 0.8, { BackgroundTransparency = 0.9 })
task.delay(0.7, function()
if _0x38DE.Parent then _0x6F1F(_0x1FD7 and"Lwizz Hub - position restored"or"Lwizz Hub loaded") end
end)
