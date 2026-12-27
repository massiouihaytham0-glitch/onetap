local _0x9785 = game:GetService("Players")
local _0x14B3 = game:GetService("RunService")
local _0x83CF = game:GetService("UserInputService")
local _0xF691 = game:GetService("TweenService")
local _0xE055 = game:GetService("VirtualUser")
local _0x9C8E = game:GetService("ReplicatedStorage")
local _0x41CC; pcall(function() _0x41CC = game:GetService("VirtualInputManager") end)
local _0x257D = _0x9785.LocalPlayer
local _0x152E = {
farm = false,
slash = true,
noclip = true,
mTool = true,mClick = true,mTouch = true,napeNames = {"nape","weakspot","weakpoint"},
back = 3,
up = 0,
slashDelay = 0.12,
hitRange = 15,range = 5000,tweenSpeed = 80,_0x140D = false,boost = false,antiAfk = true,reload = false,
reloadInterval = 5,reloadRemoteName ="Reload",aim = false,
aimHold = false,aimMode ="nearest",aimUser ="",aimPart ="Head",aimFov = 150,aimSmooth = 0.35,aimRange = 600,aimTeamCheck = true,
aimWallCheck = true,
aimShowFov = true,esp = false,
espChams = true,espName = true,
espHealth = true,
espDist = true,
espTeamCheck = true,espRange = 6000,espFill = 0.75,}
local _0x59E4 = {}
local function _0x5889(_0xEA52) _0x59E4[#_0x59E4 + 1] = _0xEA52 return _0xEA52 endlocal _0xE8BC = game:GetService("HttpService")
local _0xA6A0 ="lwizz_hub_config.json"local _0xCC55 = (isfile and readfile and writefile) and true or false
local _0x2F85 = {}local _0xF005 = nillocal function _0x9070()
if not _0xCC55 then return false end
local _0xBFBC = {}
for k, _0x44CD in pairs(_0x152E) do
local _0x9147 = type(_0x44CD)
if _0x9147 =="boolean"or _0x9147 =="number"or _0x9147 =="string"or _0x9147 =="table"then _0xBFBC[k] = _0x44CD end
end
if _0x2F85.get then
local _0xC470, _0x0D98 = pcall(_0x2F85.get)
if _0xC470 then _0xBFBC.ui = _0x0D98 end
end
local _0xA22B = pcall(function() writefile(_0xA6A0, _0xE8BC:JSONEncode(_0xBFBC)) end)
return _0xA22B
end
local function _0x2F46(_0xE48C)
if type(_0xE48C) ~="table"then return false end
for _, _0x44CD in ipairs(_0xE48C) do
if type(_0x44CD) ~="string"then return false end
end
return true
end
local function _0x0011()
if not _0xCC55 then return false end
local _0xF7D5, _0x8763 = pcall(isfile, _0xA6A0)
if not (_0xF7D5 and _0x8763) then return false end
local _0xDE8C, _0xD298 = pcall(readfile, _0xA6A0)
if not _0xDE8C then return false end
local _0x4E41, _0xBFBC = pcall(function() return _0xE8BC:JSONDecode(_0xD298) end)
if not _0x4E41 or type(_0xBFBC) ~="table"then return false end
for k, default in pairs(_0x152E) do
local _0x44CD = _0xBFBC[k]
if _0x44CD ~= nil and type(_0x44CD) == type(default) then
if type(_0x44CD) ~="table"or _0x2F46(_0x44CD) then _0x152E[k] = _0x44CD end
end
end
if type(_0xBFBC.ui) =="table"then _0xF005 = _0xBFBC.ui end_0x152E.tweenSpeed = math.clamp(_0x152E.tweenSpeed, 10, 200)
_0x152E.slashDelay = math.clamp(_0x152E.slashDelay, 0.03, 1)
_0x152E.hitRange = math.clamp(_0x152E.hitRange, 5, 60)
_0x152E.reloadInterval = math.clamp(_0x152E.reloadInterval, 1, 30)
_0x152E.back = math.clamp(_0x152E.back, -15, 15)
_0x152E.up = math.clamp(_0x152E.up, -15, 15)
_0x152E.range = math.clamp(_0x152E.range, 10, 100000)
_0x152E.aimFov = math.clamp(_0x152E.aimFov, 20, 1000)
_0x152E.aimSmooth = math.clamp(_0x152E.aimSmooth, 0.05, 1)
_0x152E.aimRange = math.clamp(_0x152E.aimRange, 20, 5000)
if _0x152E.aimMode ~="nearest"and _0x152E.aimMode ~="user"then _0x152E.aimMode ="nearest"end
if _0x152E.aimPart ~="Head"and _0x152E.aimPart ~="Torso"and _0x152E.aimPart ~="HumanoidRootPart"then _0x152E.aimPart ="Head"end
_0x152E.aimUser = _0x152E.aimUser:sub(1, 40)
_0x152E.espRange = math.clamp(_0x152E.espRange, 50, 10000)
_0x152E.espFill = math.clamp(_0x152E.espFill, 0, 1)
return true
end
local _0x9936 = 0
local function _0x1301()if not _0xCC55 then return end
_0x9936 += 1
local _0x2EFB = _0x9936
task.delay(1, function() if _0x2EFB == _0x9936 then _0x9070() end end)
end
local _0xC7E0 = _0x0011()local _0x99D7 = {
bg = Color3.fromRGB(4, 4, 7),
panel = Color3.fromRGB(11, 9, 17),
_0xDFFE = Color3.fromRGB(18, 14, 27),
cardHover = Color3.fromRGB(28, 20, 44),
deep = Color3.fromRGB(100, 10, 205),accent = Color3.fromRGB(145, 35, 248),accent2 = Color3.fromRGB(196, 132, 255),_0x4E3B = Color3.fromRGB(190, 120, 255),
off = Color3.fromRGB(44, 38, 60),
text = Color3.fromRGB(255, 255, 255),
sub = Color3.fromRGB(150, 140, 175),
danger = Color3.fromRGB(225, 70, 95),
}
local _0x0AF3 = ColorSequence.new({
ColorSequenceKeypoint.new(0, _0x99D7.deep),
ColorSequenceKeypoint.new(0.6, _0x99D7.accent),
ColorSequenceKeypoint.new(1, _0x99D7.accent2),
})
local _0xA09C = ColorSequence.new(Color3.fromRGB(225, 70, 95), Color3.fromRGB(150, 40, 75))
local _0xFBD1 = ColorSequence.new({
ColorSequenceKeypoint.new(0, _0x99D7.accent),
ColorSequenceKeypoint.new(0.5, _0x99D7.accent2),
ColorSequenceKeypoint.new(1, _0x99D7.accent),
})
local _0xE172 = Color3.new(1, 1, 1)local _0x3F5D = {
_0xE2BE ="LWIZZ HUB",
tagline ="THE WORLD OF SCRIPTS",
logo ="lwizz_logo.png",
banner ="lwizz_banner.png",logoUrl ="https://yt3.googleusercontent.com/GL7osEKSDtP9B31tJg4P76D7B6eFmcxnMiQvqugT3vUadRAzMrTMQxUlDFYBAiSx61xnXH2Osg=s160-c-k-c0x00ffffff-no-rj",
}
local function _0x3AD3(_0x44CD)
if type(_0x44CD) ~="string"or _0x44CD ==""then return nil end
if _0x44CD:find("rbxassetid://", 1, true) or _0x44CD:find("rbxasset://", 1, true) then return _0x44CD end
if tonumber(_0x44CD) then return"rbxassetid://".. _0x44CD end
if isfile and getcustomasset then
local _0xBDAD, _0x8763 = pcall(isfile, _0x44CD)
if _0xBDAD and _0x8763 then
local _0x503E, _0x591B = pcall(getcustomasset, _0x44CD)
if _0x503E and _0x591B then return _0x591B end
end
end
return nil
endlocal function _0x690B(url)
if request then
local _0xA22B, _0x04C0 = pcall(request, { Url = url, Method ="GET"})
if _0xA22B and type(_0x04C0) =="table"and type(_0x04C0.Body) =="string"then return _0x04C0.Body end
end
if game.HttpGet then
local _0xA22B, _0xC583 = pcall(function() return game:HttpGet(url) end)
if _0xA22B and type(_0xC583) =="string"then return _0xC583 end
end
return nil
end
local function _0x0E7D(url)
if type(url) ~="string"or url ==""then return nil end
if not (writefile and getcustomasset) then return nil end
local _0x46A9, _0x6FAA ="lwizz_logo_remote.jpg", nil
if isfile then
local _0xF7D5, _0x8763 = pcall(isfile, _0x46A9)
if _0xF7D5 and _0x8763 then
local _0x503E, _0x591B = pcall(getcustomasset, _0x46A9)
if _0x503E and _0x591B then return _0x591B end
end
end
local _0xC583 = _0x690B(url)
if not _0xC583 or #_0xC583 < 100 then return nil end
if _0xC583:sub(1, 2) =="\255\216"then _0x6FAA ="jpg"elseif _0xC583:sub(1, 4) =="\137PNG"then _0x6FAA ="png"else return nil end_0x46A9 ="lwizz_logo_remote.".. _0x6FAA
if not pcall(writefile, _0x46A9, _0xC583) then return nil end
local _0x503E, _0x591B = pcall(getcustomasset, _0x46A9)
return (_0x503E and _0x591B) or nil
end
local _0x7769 = _0x0E7D(_0x3F5D.logoUrl) or _0x3AD3(_0x3F5D.logo)
local _0xAE49 = _0x3AD3(_0x3F5D.banner)
local _0xE594 = Enum.Font.GothamBlack
pcall(function() _0xE594 = Enum.Font.Bodoni end)
local _0x3863 ='LWIZZ <font color="rgb(145,35,248)">HUB</font>'local _0xCC29 = Enum.EasingStyle.Quint
local function _0x4D11(obj, _0xE48C, props, style, dir)
local _0xCE76 = _0xF691:Create(obj, TweenInfo.new(_0xE48C, style or _0xCC29, dir or Enum.EasingDirection.Out), props)
_0xCE76:Play()
return _0xCE76
end
local function _0x5C6F(i, _0x5740) local _0xEA52 = Instance.new("UICorner") _0xEA52.CornerRadius = UDim.new(0, _0x5740) _0xEA52.Parent = i return _0xEA52 end
local function _0xF524(_0xD7E3, text, size, color, xalign)
local _0xF205 = Instance.new("TextLabel")
_0xF205.BackgroundTransparency = 1
_0xF205.Text = text
_0xF205.TextColor3 = color or _0x99D7.text
_0xF205.Font = Enum.Font.GothamMedium
_0xF205.TextSize = size or 12
_0xF205.TextXAlignment = xalign or Enum.TextXAlignment.Left
_0xF205.Parent = _0xD7E3
return _0xF205
end
local function _0x55C1(_0xD7E3)
local _0x378C = Instance.new("UIStroke")
_0x378C.Color = _0xE172
_0x378C.Transparency = 0.93
_0x378C.Thickness = 1
_0x378C.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
_0x378C.Parent = _0xD7E3
return _0x378C
end
local function _0x371D(host, color)
if not host or not host.Parent then return end
local _0x5740 = Instance.new("Frame")
_0x5740.AnchorPoint = Vector2.new(0.5, 0.5)
_0x5740.Position = UDim2.new(0.5, 0, 0.5, 0)
_0x5740.Size = UDim2.new(0, 0, 0, 0)
_0x5740.BackgroundColor3 = color or _0xE172
_0x5740.BackgroundTransparency = 0.78
_0x5740.BorderSizePixel = 0
_0x5740.Parent = host
local _0x1348 = Instance.new("UICorner") _0x1348.CornerRadius = UDim.new(1, 0) _0x1348.Parent = _0x5740
local _0xD892 = math.max(host.AbsoluteSize.X, host.AbsoluteSize.Y) * 1.7
_0x4D11(_0x5740, 0.55, { Size = UDim2.new(0, _0xD892, 0, _0xD892), BackgroundTransparency = 1 })
task.delay(0.6, function() if _0x5740 then _0x5740:Destroy() end end)
endlocal _0xD7E3 = (gethui and gethui()) or _0x257D:WaitForChild("PlayerGui")
for _, _0x539F in ipairs({"LwizzHub","Nameless","BlackcoreTitan"}) do
local _0xB768 = _0xD7E3:FindFirstChild(_0x539F)
if _0xB768 then _0xB768:Destroy() end
end
local _0x5F9F = Instance.new("ScreenGui")
_0x5F9F.Name ="LwizzHub"_0x5F9F.ResetOnSpawn = false
_0x5F9F.IgnoreGuiInset = true_0x5F9F.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
_0x5F9F.Parent = _0xD7E3
local _0xEA58, _0xC9E1 = 430, 350
local _0x85AF, _0xF09C, _0x14E1 = 42, 104, 30local _0x059B = _0x83CF.TouchEnabled and not _0x83CF.KeyboardEnabled
local function _0x21BF()
local _0x275B = workspace.CurrentCamera
if not _0x275B then return 1 end
local _0xA841 = _0x275B.ViewportSize
if _0xA841.X < 50 or _0xA841.Y < 50 then return 1 end
return math.clamp(math.min((_0xA841.X - 24) / _0xEA58, (_0xA841.Y - 24) / _0xC9E1), 0.5, 1)
end
local _0x407A = _0x21BF()
local _0x3D0F = UDim2.new(0, _0xF09C + 8, 0, _0x85AF + 8)local _0xFD80 = Instance.new("Frame")
_0xFD80.AnchorPoint = Vector2.new(0.5, 0.5)
_0xFD80.Size = UDim2.new(0, _0xEA58, 0, _0xC9E1)
_0xFD80.Position = UDim2.new(0.5, 0, 0.5, 0)
_0xFD80.BackgroundTransparency = 1
_0xFD80.Parent = _0x5F9F
local _0xB75B = Instance.new("UIScale")
_0xB75B.Scale = 0.6 * _0x407A
_0xB75B.Parent = _0xFD80local _0x03E6 = Instance.new("Frame")
_0x03E6.AnchorPoint = Vector2.new(0.5, 0.5)
_0x03E6.Position = UDim2.new(0.5, 0, 0.5, 0)
_0x03E6.Size = UDim2.new(1, 22, 1, 22)
_0x03E6.BackgroundColor3 = _0xE172
_0x03E6.BackgroundTransparency = 1
_0x03E6.BorderSizePixel = 0
_0x03E6.ZIndex = 0
_0x03E6.Parent = _0xFD80
_0x5C6F(_0x03E6, 26)
local _0xFC00 = Instance.new("UIGradient") _0xFC00.Color = _0xFBD1 _0xFC00.Parent = _0x03E6
local _0x0432 = Instance.new("Frame")
_0x0432.AnchorPoint = Vector2.new(0.5, 0.5)
_0x0432.Position = UDim2.new(0.5, 0, 0.5, 0)
_0x0432.Size = UDim2.new(1, 46, 1, 46)
_0x0432.BackgroundColor3 = _0xE172
_0x0432.BackgroundTransparency = 1
_0x0432.BorderSizePixel = 0
_0x0432.ZIndex = 0
_0x0432.Parent = _0xFD80
_0x5C6F(_0x0432, 36)
local _0x3746 = Instance.new("UIGradient") _0x3746.Color = _0xFBD1 _0x3746.Parent = _0x0432local _0xC583 = Instance.new("Frame")
_0xC583.Size = UDim2.new(1, 0, 1, 0)
_0xC583.BackgroundColor3 = _0x99D7.bg
_0xC583.BorderSizePixel = 0
_0xC583.ClipsDescendants = true
_0xC583.ZIndex = 1
_0xC583.Parent = _0xFD80
_0x5C6F(_0xC583, 14)
local _0x86AA = Instance.new("UIStroke")
_0x86AA.Color = _0xE172
_0x86AA.Thickness = 1.6
_0x86AA.Parent = _0xC583
local _0x2BCC = Instance.new("UIGradient")
_0x2BCC.Color = _0xFBD1
_0x2BCC.Parent = _0x86AAlocal _0x140D = Instance.new("Frame")
_0x140D.Size = UDim2.new(1, 0, 1, 0)
_0x140D.BackgroundTransparency = 1
_0x140D.ClipsDescendants = true
_0x140D.ZIndex = 0
_0x140D.Parent = _0xC583
local _0x4032 = {}
for i = 1, 18 do
local _0xD892 = math.random(2, 4)
local _0x55AD = Instance.new("Frame")
_0x55AD.Size = UDim2.new(0, _0xD892, 0, _0xD892)
_0x55AD.BackgroundColor3 = (i % 2 == 0) and _0x99D7.accent or _0x99D7.accent2
_0x55AD.BackgroundTransparency = 0.55 + math.random() * 0.35
_0x55AD.BorderSizePixel = 0
_0x55AD.Parent = _0x140D
_0x5C6F(_0x55AD, 2)
_0x4032[i] = { _0x3E89 = _0x55AD, x = math.random(), y = math.random(), _0x44CD = 0.02 + math.random() * 0.05, ph = math.random() * 6.28 }
end
local function _0x4521(_0x44CD)
_0x152E.fx = _0x44CD
_0x03E6.Visible = _0x44CD
_0x0432.Visible = _0x44CD
_0x140D.Visible = _0x44CD
endlocal _0x9F31 = Instance.new("Frame")
_0x9F31.Size = UDim2.new(1, 0, 0, _0x85AF)
_0x9F31.BackgroundColor3 = _0xE172
_0x9F31.BorderSizePixel = 0
_0x9F31.Parent = _0xC583
_0x5C6F(_0x9F31, 14)
local _0x9B3E = Instance.new("UIGradient")
_0x9B3E.Color = ColorSequence.new(_0x99D7.panel, Color3.fromRGB(32, 23, 56))
_0x9B3E.Parent = _0x9F31
local _0x4503 = Instance.new("Frame")
_0x4503.Size = UDim2.new(1, 0, 0, 1)
_0x4503.Position = UDim2.new(0, 0, 1, -1)
_0x4503.BackgroundColor3 = _0xE172
_0x4503.BackgroundTransparency = 0.9
_0x4503.BorderSizePixel = 0
_0x4503.Parent = _0x9F31
local _0x05F0 = Instance.new("Frame")
_0x05F0.Size = UDim2.new(0, 30, 0, 30)
_0x05F0.Position = UDim2.new(0, 10, 0.5, -15)
_0x05F0.BackgroundColor3 = Color3.new(0, 0, 0)
_0x05F0.BorderSizePixel = 0
_0x05F0.ClipsDescendants = true
_0x05F0.Parent = _0x9F31
_0x5C6F(_0x05F0, 8)
local _0xB630 = Instance.new("UIStroke")
_0xB630.Color = _0x99D7.accent
_0xB630.Thickness = 1
_0xB630.Transparency = 0.35
_0xB630.Parent = _0x05F0
if _0x7769 then
local _0x5948 = Instance.new("ImageLabel")
_0x5948.BackgroundTransparency = 1
_0x5948.Size = UDim2.new(1, 0, 1, 0)
_0x5948.Image = _0x7769
_0x5948.ScaleType = Enum.ScaleType.Crop
_0x5948.Parent = _0x05F0
_0x5C6F(_0x5948, 8)
else
local _0xB0F5 = _0xF524(_0x05F0,"LH", 13, _0x99D7.accent2, Enum.TextXAlignment.Center)
_0xB0F5.Font = _0xE594
_0xB0F5.Size = UDim2.new(1, 0, 1, 0)
end
local _0x4B9B = _0xF524(_0x9F31, _0x3863, 17, _0xE172)
_0x4B9B.RichText = true
_0x4B9B.Font = _0xE594
_0x4B9B.Position = UDim2.new(0, 48, 0, 3)
_0x4B9B.Size = UDim2.new(0, 170, 0, 22)
local _0xC05C = _0xF524(_0x9F31, _0x3F5D.tagline, 8, _0x99D7.sub)
_0xC05C.Position = UDim2.new(0, 49, 0, 26)
_0xC05C.Size = UDim2.new(0, 170, 0, 12)
local function _0x7BD7(txt, xoff, _0xB6A0, hoverCol)
local _0x6C2E = Instance.new("TextButton")
_0x6C2E.Size = UDim2.new(0, 26, 0, 26)
_0x6C2E.Position = UDim2.new(1, xoff, 0.5, -13)
_0x6C2E.BackgroundColor3 = _0xB6A0
_0x6C2E.Text = txt
_0x6C2E.TextColor3 = _0xE172
_0x6C2E.Font = Enum.Font.GothamBold
_0x6C2E.TextSize = 14
_0x6C2E.AutoButtonColor = false
_0x6C2E.ClipsDescendants = true
_0x6C2E.Parent = _0x9F31
_0x5C6F(_0x6C2E, 8)
_0x6C2E.MouseEnter:Connect(function() _0x4D11(_0x6C2E, 0.15, { BackgroundColor3 = hoverCol }) end)
_0x6C2E.MouseLeave:Connect(function() _0x4D11(_0x6C2E, 0.15, { BackgroundColor3 = _0xB6A0 }) end)
_0x6C2E.MouseButton1Click:Connect(function() _0x371D(_0x6C2E) end)
return _0x6C2E
end
local _0x6495 = _0x7BD7("-", -64, _0x99D7.off, _0x99D7.accent)
local _0x34A2 = _0x7BD7("x", -34, Color3.fromRGB(150, 50, 65), _0x99D7.danger)local _0x747A = Instance.new("Frame")
_0x747A.Position = UDim2.new(0, 0, 0, _0x85AF)
_0x747A.Size = UDim2.new(0, _0xF09C, 1, -(_0x85AF + _0x14E1))
_0x747A.BackgroundColor3 = _0x99D7.panel
_0x747A.BackgroundTransparency = 0.12
_0x747A.BorderSizePixel = 0
_0x747A.Parent = _0xC583
local _0x7021 = Instance.new("Frame")
_0x7021.Size = UDim2.new(0, 1, 1, 0)
_0x7021.Position = UDim2.new(1, -1, 0, 0)
_0x7021.BackgroundColor3 = _0xE172
_0x7021.BackgroundTransparency = 0.94
_0x7021.BorderSizePixel = 0
_0x7021.Parent = _0x747A
local _0x8927 = Instance.new("Frame")
_0x8927.Size = UDim2.new(0, 3, 0, 22)
_0x8927.Position = UDim2.new(0, 0, 0, 11)
_0x8927.BackgroundColor3 = _0xE172
_0x8927.BorderSizePixel = 0
_0x8927.Parent = _0x747A
_0x5C6F(_0x8927, 2)
local _0xB362 = Instance.new("UIGradient")
_0xB362.Rotation = 90
_0xB362.Color = _0x0AF3
_0xB362.Parent = _0x8927local _0xB825 = Instance.new("Frame")
_0xB825.Size = UDim2.new(1, 0, 0, _0x14E1)
_0xB825.Position = UDim2.new(0, 0, 1, -_0x14E1)
_0xB825.BackgroundColor3 = _0x99D7.panel
_0xB825.BackgroundTransparency = 0.05
_0xB825.BorderSizePixel = 0
_0xB825.Parent = _0xC583
_0x5C6F(_0xB825, 14)
local _0x622B = Instance.new("Frame")
_0x622B.Size = UDim2.new(1, 0, 0, 1)
_0x622B.BackgroundColor3 = _0xE172
_0x622B.BackgroundTransparency = 0.94
_0x622B.BorderSizePixel = 0
_0x622B.Parent = _0xB825
local _0xECEF = Instance.new("Frame")
_0xECEF.Size = UDim2.new(0, 8, 0, 8)
_0xECEF.Position = UDim2.new(0, 12, 0.5, -4)
_0xECEF.BackgroundColor3 = _0x99D7.off
_0xECEF.BorderSizePixel = 0
_0xECEF.Parent = _0xB825
_0x5C6F(_0xECEF, 4)
local _0xB351 = _0xF524(_0xB825,"idle", 11, _0x99D7.sub)
_0xB351.Position = UDim2.new(0, 28, 0, 0)
_0xB351.Size = UDim2.new(1, -250, 1, 0)
_0xB351.TextTruncate = Enum.TextTruncate.AtEnd
local _0x301D = _0xF524(_0xB825,"", 10, _0x99D7.sub, Enum.TextXAlignment.Right)
_0x301D.Position = UDim2.new(1, -225, 0, 0)
_0x301D.Size = UDim2.new(0, 115, 1, 0)
local _0x4D00 = _0xF524(_0xB825, _0x059B and"tap -  hide"or"RShift  hide", 10, _0x99D7.sub, Enum.TextXAlignment.Right)
_0x4D00.Position = UDim2.new(1, -105, 0, 0)
_0x4D00.Size = UDim2.new(0, 95, 1, 0)
local _0x927B
local function _0x080B(_0xE48C)
local _0x033E = (_0x152E.farm or _0x152E.reload or _0x152E.aim) and true or false
if _0xB351.Text == _0xE48C and _0x927B == _0x033E then return end
_0xB351.Text = _0xE48C
if _0x927B ~= _0x033E then
_0x927B = _0x033E
_0x4D11(_0xECEF, 0.25, { BackgroundColor3 = _0x033E and _0x99D7.on or _0x99D7.off })
end
endlocal _0x03A4 = Instance.new("Frame")
_0x03A4.Size = UDim2.new(0, 184, 0, 28)
_0x03A4.Position = UDim2.new(1, 12, 1, -70)
_0x03A4.BackgroundColor3 = _0x99D7.panel
_0x03A4.BorderSizePixel = 0
_0x03A4.ZIndex = 20
_0x03A4.Parent = _0xC583
_0x5C6F(_0x03A4, 8)
local _0xBEDC = Instance.new("UIStroke")
_0xBEDC.Color = _0x99D7.accent
_0xBEDC.Thickness = 1
_0xBEDC.Transparency = 0.25
_0xBEDC.Parent = _0x03A4
local _0xA2AC = Instance.new("Frame")
_0xA2AC.Size = UDim2.new(0, 3, 1, -10)
_0xA2AC.Position = UDim2.new(0, 6, 0, 5)
_0xA2AC.BackgroundColor3 = _0xE172
_0xA2AC.BorderSizePixel = 0
_0xA2AC.ZIndex = 21
_0xA2AC.Parent = _0x03A4
_0x5C6F(_0xA2AC, 2)
local _0xC8A9 = Instance.new("UIGradient") _0xC8A9.Rotation = 90 _0xC8A9.Color = _0x0AF3 _0xC8A9.Parent = _0xA2AC
local _0x2210 = _0xF524(_0x03A4,"", 11, _0x99D7.text, Enum.TextXAlignment.Left)
_0x2210.Position = UDim2.new(0, 18, 0, 0)
_0x2210.Size = UDim2.new(1, -24, 1, 0)
_0x2210.ZIndex = 21
_0x2210.TextTruncate = Enum.TextTruncate.AtEnd
local _0x1E91 = 0
local function _0xF331(text)
_0x1E91 += 1
local _0x2EFB = _0x1E91
_0x2210.Text = text
_0x4D11(_0x03A4, 0.35, { Position = UDim2.new(1, -194, 1, -70) }, Enum.EasingStyle.Back)
task.delay(1.7, function()
if _0x2EFB == _0x1E91 and _0x03A4.Parent then
_0x4D11(_0x03A4, 0.3, { Position = UDim2.new(1, 12, 1, -70) })
end
end)
endlocal _0x0CDE = Instance.new("Frame")
_0x0CDE.AnchorPoint = Vector2.new(0.5, 0.5)
_0x0CDE.Size = UDim2.new(0, 54, 0, 54)
_0x0CDE.Position = _0xFD80.Position
_0x0CDE.BackgroundTransparency = 1
_0x0CDE.Visible = false
_0x0CDE.Parent = _0x5F9F
local _0x204E = Instance.new("UIScale") _0x204E.Scale = 1 _0x204E.Parent = _0x0CDE
local _0x994C = Instance.new("Frame")
_0x994C.AnchorPoint = Vector2.new(0.5, 0.5)
_0x994C.Position = UDim2.new(0.5, 0, 0.5, 0)
_0x994C.Size = UDim2.new(1, 20, 1, 20)
_0x994C.BackgroundColor3 = _0xE172
_0x994C.BackgroundTransparency = 0.86
_0x994C.BorderSizePixel = 0
_0x994C.Parent = _0x0CDE
local _0x7377 = Instance.new("UICorner") _0x7377.CornerRadius = UDim.new(1, 0) _0x7377.Parent = _0x994C
local _0x17DB = Instance.new("UIGradient") _0x17DB.Color = _0xFBD1 _0x17DB.Parent = _0x994C
local _0x62DB = Instance.new("TextButton")
_0x62DB.Size = UDim2.new(1, 0, 1, 0)
_0x62DB.BackgroundColor3 = _0x99D7.panel
_0x62DB.Text = _0x7769 and""or"LH"_0x62DB.TextColor3 = _0x99D7.text
_0x62DB.Font = Enum.Font.GothamBlack
_0x62DB.TextSize = 22
_0x62DB.AutoButtonColor = false
_0x62DB.Parent = _0x0CDE
local _0x6E6A = Instance.new("UICorner") _0x6E6A.CornerRadius = UDim.new(1, 0) _0x6E6A.Parent = _0x62DB
if _0x7769 then
local _0x592F = Instance.new("ImageLabel")
_0x592F.BackgroundTransparency = 1
_0x592F.Size = UDim2.new(1, 0, 1, 0)
_0x592F.Image = _0x7769
_0x592F.ScaleType = Enum.ScaleType.Crop
_0x592F.Parent = _0x62DB
local _0x4FC7 = Instance.new("UICorner") _0x4FC7.CornerRadius = UDim.new(1, 0) _0x4FC7.Parent = _0x592F
end
local _0x12C8 = Instance.new("UIStroke")
_0x12C8.Color = _0xE172
_0x12C8.Thickness = 2
_0x12C8.Parent = _0x62DB
local _0x9D55 = Instance.new("UIGradient")
_0x9D55.Color = _0xFBD1
_0x9D55.Parent = _0x12C8
_0x62DB.MouseEnter:Connect(function() _0x4D11(_0x204E, 0.2, { Scale = 1.12 }, Enum.EasingStyle.Back) end)
_0x62DB.MouseLeave:Connect(function() _0x4D11(_0x204E, 0.2, { Scale = 1 }, Enum.EasingStyle.Back) end)local _0x3099 = {}local function _0x4DFE(handle, target, sharedSt)
local _0xB2BB = sharedSt or { dragged = false, _0xB8CE = target.Position }
local _0x0C01, _0x0A8C, _0xE5D4
_0x5889(handle.InputBegan:Connect(function(i)
if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
_0x0C01, _0xB2BB.dragged = true, false
_0x0A8C, _0xE5D4 = i.Position, _0xB2BB.goal
i.Changed:Connect(function()
if i.UserInputState == Enum.UserInputState.End then
_0x0C01 = false
if _0xB2BB.dragged then _0x1301() end
end
end)
end
end))
_0x5889(_0x83CF.InputChanged:Connect(function(i)
if _0x0C01 and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
local _0xC2C6 = i.Position - _0x0A8C
if _0xC2C6.Magnitude > 6 then _0xB2BB.dragged = true end
_0xB2BB.goal = UDim2.new(_0xE5D4.X.Scale, _0xE5D4.X.Offset + _0xC2C6.X, _0xE5D4.Y.Scale, _0xE5D4.Y.Offset + _0xC2C6.Y)
end
end))
if not sharedSt then _0x3099[#_0x3099 + 1] = { _0xB2BB = _0xB2BB, target = target } end
return _0xB2BB
end
local _0x08C6 = _0x4DFE(_0x9F31, _0xFD80)
_0x4DFE(_0xB825, _0xFD80, _0x08C6)local _0x3F5C = _0x4DFE(_0x62DB, _0x0CDE)local _0x1918 = false
local function _0x9CDF()
if _0x1918 then return end
_0x1918 = true
_0xFD80.Position = _0x0CDE.Position
_0x08C6.goal = _0x3F5C.goal
_0x0CDE.Visible = false
_0xB75B.Scale = 0.7 * _0x407A
_0xFD80.Visible = true
_0x4D11(_0xB75B, 0.45, { Scale = _0x407A }, Enum.EasingStyle.Back)
_0x1918 = false
end
local function _0xCB3B()
if _0x1918 or not _0xFD80.Visible then return end
_0x1918 = true
_0x0CDE.Position = _0xFD80.Position
_0x3F5C.goal = _0x08C6.goal
local _0xE48C = _0x4D11(_0xB75B, 0.22, { Scale = 0.55 * _0x407A }, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
_0xE48C.Completed:Wait()
_0xFD80.Visible = false
_0x204E.Scale = 0.3
_0x0CDE.Visible = true
_0x4D11(_0x204E, 0.4, { Scale = 1 }, Enum.EasingStyle.Back)
_0x1918 = false
end
_0x6495.MouseButton1Click:Connect(function() task.spawn(_0xCB3B) end)
_0x62DB.MouseButton1Click:Connect(function() if not _0x3F5C.dragged then _0x9CDF() end end)
_0x5889(_0x83CF.InputBegan:Connect(function(i, gp)
if gp then return end
if i.KeyCode == Enum.KeyCode.RightShift then
task.spawn(function()
if _0xFD80.Visible then _0xCB3B() else _0x9CDF() end
end)
end
end))do
local _0x275B = workspace.CurrentCamera
if _0x275B then
_0x5889(_0x275B:GetPropertyChangedSignal("ViewportSize"):Connect(function()
_0x407A = _0x21BF()
if _0xFD80.Visible and not _0x1918 then _0xB75B.Scale = _0x407A end
end))
end
endlocal _0x573A, _0xD4B9, _0xC41F = {}, {}, {}
local _0x0C3E
local _0xE53A
local function _0x4AB9(_0xE2BE)
_0xE53A = _0xE2BE
_0x1301()
for _0x539F, _0x55AD in pairs(_0x573A) do _0x55AD.Visible = (_0x539F == _0xE2BE) end
for _0x539F, _0x6C2E in pairs(_0xD4B9) do
local _0x4E3B = (_0x539F == _0xE2BE)
_0x4D11(_0x6C2E, 0.2, { TextColor3 = _0x4E3B and _0x99D7.text or _0x99D7.sub, BackgroundTransparency = _0x4E3B and 0.35 or 1 })
end
local _0x1579 = table.find(_0xC41F, _0xE2BE) or 1
_0x4D11(_0x8927, 0.35, { Position = UDim2.new(0, 0, 0, 11 + (_0x1579 - 1) * 33) }, Enum.EasingStyle.Back)
local _0x55AD = _0x573A[_0xE2BE]
_0x55AD.Position = UDim2.new(0, _0xF09C + 24, 0, _0x85AF + 8)
_0x4D11(_0x55AD, 0.35, { Position = _0x3D0F })
end
local function _0x08CE(_0xE2BE)
local _0x1579 = #_0xC41F + 1
_0xC41F[_0x1579] = _0xE2BE
local _0x6C2E = Instance.new("TextButton")
_0x6C2E.Size = UDim2.new(1, -16, 0, 28)
_0x6C2E.Position = UDim2.new(0, 8, 0, 8 + (_0x1579 - 1) * 33)
_0x6C2E.BackgroundColor3 = _0x99D7.card
_0x6C2E.BackgroundTransparency = 1
_0x6C2E.Text = _0xE2BE
_0x6C2E.TextColor3 = _0x99D7.sub
_0x6C2E.Font = Enum.Font.GothamBold
_0x6C2E.TextSize = 12
_0x6C2E.TextXAlignment = Enum.TextXAlignment.Left
_0x6C2E.AutoButtonColor = false
_0x6C2E.ClipsDescendants = true
_0x6C2E.Parent = _0x747A
_0x5C6F(_0x6C2E, 8)
local _0x6894 = Instance.new("UIPadding")
_0x6894.PaddingLeft = UDim.new(0, 14)
_0x6894.Parent = _0x6C2E
_0x6C2E.MouseEnter:Connect(function()
if _0xE53A ~= _0xE2BE then _0x4D11(_0x6C2E, 0.15, { TextColor3 = _0x99D7.text, BackgroundTransparency = 0.7 }) end
end)
_0x6C2E.MouseLeave:Connect(function()
if _0xE53A ~= _0xE2BE then _0x4D11(_0x6C2E, 0.15, { TextColor3 = _0x99D7.sub, BackgroundTransparency = 1 }) end
end)
_0x6C2E.MouseButton1Click:Connect(function()
if _0xE53A ~= _0xE2BE then _0x371D(_0x6C2E, _0x99D7.accent) _0x4AB9(_0xE2BE) end
end)
_0xD4B9[_0xE2BE] = _0x6C2E
local _0x343C = Instance.new("ScrollingFrame")
_0x343C.Position = _0x3D0F
_0x343C.Size = UDim2.new(1, -(_0xF09C + 16), 1, -(_0x85AF + _0x14E1 + 16))
_0x343C.BackgroundTransparency = 1
_0x343C.BorderSizePixel = 0
_0x343C.ScrollBarThickness = 3
_0x343C.ScrollBarImageColor3 = _0x99D7.accent
_0x343C.CanvasSize = UDim2.new()
_0x343C.AutomaticCanvasSize = Enum.AutomaticSize.Y
_0x343C.ScrollingDirection = Enum.ScrollingDirection.Y
_0x343C.Visible = false
_0x343C.Parent = _0xC583
local _0x1644 = Instance.new("UIListLayout") _0x1644.Padding = UDim.new(0, 6) _0x1644.Parent = _0x343C
local _0x8EBC = Instance.new("UIPadding") _0x8EBC.PaddingRight = UDim.new(0, 6) _0x8EBC.PaddingBottom = UDim.new(0, 6) _0x8EBC.Parent = _0x343C
_0x573A[_0xE2BE] = _0x343C
_0x0C3E = _0x343C
endlocal function _0xDFFE(h)
local _0x3E89 = Instance.new("Frame")
_0x3E89.Size = UDim2.new(1, 0, 0, h or 38)
_0x3E89.BackgroundColor3 = _0x99D7.card
_0x3E89.BorderSizePixel = 0
_0x3E89.ClipsDescendants = true
_0x3E89.Parent = _0x0C3E
_0x5C6F(_0x3E89, 9)
local _0x378C = _0x55C1(_0x3E89)
return _0x3E89, _0x378C
end
local function _0xD40F(text)
local _0x3E89 = Instance.new("Frame")
_0x3E89.Size = UDim2.new(1, 0, 0, 18)
_0x3E89.BackgroundTransparency = 1
_0x3E89.Parent = _0x0C3E
local _0x06D2 = Instance.new("Frame")
_0x06D2.Size = UDim2.new(0, 3, 0, 10)
_0x06D2.Position = UDim2.new(0, 2, 0.5, -5)
_0x06D2.BackgroundColor3 = _0xE172
_0x06D2.BorderSizePixel = 0
_0x06D2.Parent = _0x3E89
_0x5C6F(_0x06D2, 2)
local _0x4485 = Instance.new("UIGradient") _0x4485.Rotation = 90 _0x4485.Color = _0x0AF3 _0x4485.Parent = _0x06D2
local _0xF205 = _0xF524(_0x3E89, string.upper(text), 10, _0x99D7.accent)
_0xF205.Position = UDim2.new(0, 12, 0, 0)
_0xF205.Size = UDim2.new(1, -12, 1, 0)
_0xF205.Font = Enum.Font.GothamBold
end
local function _0xC968(_0x8A0A, stroke, host)
host.MouseEnter:Connect(function()
_0x4D11(_0x8A0A, 0.18, { BackgroundColor3 = _0x99D7.cardHover })
_0x4D11(stroke, 0.18, { Color = _0x99D7.accent, Transparency = 0.55 })
end)
host.MouseLeave:Connect(function()
_0x4D11(_0x8A0A, 0.18, { BackgroundColor3 = _0x99D7.card })
_0x4D11(stroke, 0.18, { Color = _0xE172, Transparency = 0.93 })
end)
end
local function _0x54D9(text, init, cb)
local _0x8A0A, _0x70D3 = _0xDFFE(38)
local _0xF205 = _0xF524(_0x8A0A, text, 12)
_0xF205.Position = UDim2.new(0, 12, 0, 0)
_0xF205.Size = UDim2.new(1, -70, 1, 0)
local _0x857C = Instance.new("Frame")
_0x857C.Size = UDim2.new(0, 42, 0, 22)
_0x857C.Position = UDim2.new(1, -54, 0.5, -11)
_0x857C.BorderSizePixel = 0
_0x857C.Parent = _0x8A0A
_0x5C6F(_0x857C, 11)
local _0xCE46 = Instance.new("Frame")
_0xCE46.Size = UDim2.new(0, 18, 0, 18)
_0xCE46.BackgroundColor3 = _0xE172
_0xCE46.BorderSizePixel = 0
_0xCE46.Parent = _0x857C
_0x5C6F(_0xCE46, 9)
local _0xABCE = init
local function _0x90F5(anim)
local _0xE48C = anim and 0.28 or 0
_0xF691:Create(_0x857C, TweenInfo.new(_0xE48C, _0xCC29), { BackgroundColor3 = _0xABCE and _0x99D7.on or _0x99D7.off }):Play()
_0xF691:Create(_0xCE46, TweenInfo.new(_0xE48C, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
{ Position = _0xABCE and UDim2.new(1, -20, 0, 2) or UDim2.new(0, 2, 0, 2) }):Play()
end
_0x90F5(false)
local _0x57C8 = Instance.new("TextButton")
_0x57C8.BackgroundTransparency = 1
_0x57C8.Size = UDim2.new(1, 0, 1, 0)
_0x57C8.Text =""_0x57C8.Parent = _0x8A0A
_0xC968(_0x8A0A, _0x70D3, _0x57C8)
_0x57C8.MouseButton1Click:Connect(function()
_0xABCE = not _0xABCE
_0x90F5(true)
_0x371D(_0x8A0A, _0xABCE and _0x99D7.on or _0x99D7.accent)
_0xF331(text .. (_0xABCE and"  ON"or"  OFF"))
cb(_0xABCE)
_0x1301()
end)
return function(_0x44CD) _0xABCE = _0x44CD _0x90F5(true) end
end
local function _0x4291(text, value, minV, maxV, step, fmt, cb)
local _0x8A0A, _0x70D3 = _0xDFFE(38)
local _0xF205 = _0xF524(_0x8A0A, text, 12)
_0xF205.Position = UDim2.new(0, 12, 0, 0)
_0xF205.Size = UDim2.new(0.4, 0, 1, 0)
_0xC968(_0x8A0A, _0x70D3, _0x8A0A)
local function _0x0275(_0xE48C, x)
local _0x6C2E = Instance.new("TextButton")
_0x6C2E.Size = UDim2.new(0, 26, 0, 26)
_0x6C2E.Position = UDim2.new(1, x, 0.5, -13)
_0x6C2E.BackgroundColor3 = _0x99D7.off
_0x6C2E.Text = _0xE48C
_0x6C2E.TextColor3 = _0xE172
_0x6C2E.Font = Enum.Font.GothamBold
_0x6C2E.TextSize = 14
_0x6C2E.AutoButtonColor = false
_0x6C2E.ClipsDescendants = true
_0x6C2E.Parent = _0x8A0A
_0x5C6F(_0x6C2E, 7)
_0x6C2E.MouseEnter:Connect(function() _0x4D11(_0x6C2E, 0.15, { BackgroundColor3 = _0x99D7.accent }) end)
_0x6C2E.MouseLeave:Connect(function() _0x4D11(_0x6C2E, 0.15, { BackgroundColor3 = _0x99D7.off }) end)
return _0x6C2E
end
local _0xA459, _0x069D = _0x0275("-", -108), _0x0275("+", -36)
local _0x38D9 = _0xF524(_0x8A0A,"", 12, _0x99D7.text, Enum.TextXAlignment.Center)
_0x38D9.Position = UDim2.new(1, -80, 0, 0)
_0x38D9.Size = UDim2.new(0, 42, 1, 0)
local function _0x90F5() _0x38D9.Text = string.format(fmt, value) end
_0x90F5()
local function _0x4F77(_0xC2C6, _0x57C8)
value = math.clamp(math.floor((value + _0xC2C6) * 100 + 0.5) / 100, minV, maxV)
_0x90F5()
_0x371D(_0x57C8)
_0x38D9.TextColor3 = _0x99D7.accent2
_0x4D11(_0x38D9, 0.35, { TextColor3 = _0x99D7.text })
cb(value)
_0x1301()
end
_0xA459.MouseButton1Click:Connect(function() _0x4F77(-step, _0xA459) end)
_0x069D.MouseButton1Click:Connect(function() _0x4F77(step, _0x069D) end)
end
local function _0x78DE(text, init, placeholder, cb)
local _0x8A0A, _0x70D3 = _0xDFFE(38)
local _0xF205 = _0xF524(_0x8A0A, text, 12)
_0xF205.Position = UDim2.new(0, 12, 0, 0)
_0xF205.Size = UDim2.new(0.4, 0, 1, 0)
_0xC968(_0x8A0A, _0x70D3, _0x8A0A)
local _0x3170 = Instance.new("TextBox")
_0x3170.Size = UDim2.new(0, 124, 0, 26)
_0x3170.Position = UDim2.new(1, -136, 0.5, -13)
_0x3170.BackgroundColor3 = _0x99D7.off
_0x3170.Text = init or""_0x3170.PlaceholderText = placeholder or""_0x3170.PlaceholderColor3 = _0x99D7.sub
_0x3170.TextColor3 = _0xE172
_0x3170.Font = Enum.Font.GothamMedium
_0x3170.TextSize = 12
_0x3170.ClearTextOnFocus = false
_0x3170.TextTruncate = Enum.TextTruncate.AtEnd
_0x3170.Parent = _0x8A0A
_0x5C6F(_0x3170, 7)
_0x3170.FocusLost:Connect(function(enter)
local _0x44CD = _0x3170.Text:match("^%s*(.-)%s*$")
_0x3170.Text = _0x44CD
cb(_0x44CD, enter)
_0x1301()
end)
return _0x3170
endlocal function _0x7744(text, cb)
local _0x43AC = Instance.new("Frame")
_0x43AC.Size = UDim2.new(1, 0, 0, 36)
_0x43AC.BackgroundTransparency = 1
_0x43AC.ClipsDescendants = true
_0x43AC.Parent = _0x0C3E
_0x5C6F(_0x43AC, 9)
local _0x835C = Instance.new("Frame")
_0x835C.Size = UDim2.new(1, 0, 1, 0)
_0x835C.BackgroundColor3 = _0xE172
_0x835C.BorderSizePixel = 0
_0x835C.ZIndex = 1
_0x835C.Parent = _0x43AC
local _0x0EF7 = Instance.new("UIGradient")
_0x0EF7.Color = _0x0AF3
_0x0EF7.Parent = _0x835C
local _0x6C2E = Instance.new("TextButton")
_0x6C2E.Size = UDim2.new(1, 0, 1, 0)
_0x6C2E.BackgroundTransparency = 1
_0x6C2E.Text = text
_0x6C2E.TextColor3 = _0xE172
_0x6C2E.Font = Enum.Font.GothamBold
_0x6C2E.TextSize = 12
_0x6C2E.AutoButtonColor = false
_0x6C2E.ZIndex = 3
_0x6C2E.Parent = _0x43AC
_0x6C2E.MouseEnter:Connect(function()
_0x4D11(_0x0EF7, 0.4, { Rotation = 25 })
_0x4D11(_0x835C, 0.15, { BackgroundTransparency = 0.15 })
end)
_0x6C2E.MouseLeave:Connect(function()
_0x4D11(_0x0EF7, 0.4, { Rotation = 0 })
_0x4D11(_0x835C, 0.15, { BackgroundTransparency = 0 })
end)
_0x6C2E.MouseButton1Click:Connect(function()
_0x371D(_0x43AC)
cb(_0x6C2E, _0x0EF7)
end)
return _0x6C2E, _0x0EF7
endlocal _0x38D8, _0x563D
local _0xD6DC = 0
local _0xD291 = {}
local function _0x8A83(_0x5098)
if not _0x5098:IsA("BasePart") then return false end
local _0x539F = _0x5098.Name:lower()
for _, k in ipairs(_0x152E.napeNames) do
if _0x539F == k or _0x539F:find(k, 1, true) then return true end
end
return false
end
local function _0xE643(_0xCF1A)
if not _0xCF1A or not _0xCF1A.Parent then return false end
local _0x42EE = _0xCF1A:FindFirstChildOfClass("Humanoid")
return not (_0x42EE and _0x42EE.Health <= 0)
endlocal _0xB52D = {}
_0x5889(workspace.DescendantAdded:Connect(function(_0xC2C6)
if _0x8A83(_0xC2C6) then _0xB52D[_0xC2C6] = true end
end))
_0x5889(workspace.DescendantRemoving:Connect(function(_0xC2C6)
_0xB52D[_0xC2C6] = nil
end))
task.spawn(function()
local _0x539F = 0
for _, _0xC2C6 in ipairs(workspace:GetDescendants()) do
if _0x8A83(_0xC2C6) then _0xB52D[_0xC2C6] = true end
_0x539F += 1
if _0x539F % 2000 == 0 then task.wait() endend
end)
local function _0x6C81(_0x6646)
local _0x996C, _0x3742 = nil, _0x152E.range
local _0x7462 = _0x6646.Position
for _0xC2C6 in pairs(_0xB52D) do
if _0xC2C6.Parent then
local _0xCF1A = _0xC2C6:FindFirstAncestorOfClass("Model")
if _0xCF1A and not _0x9785:GetPlayerFromCharacter(_0xCF1A) and _0xE643(_0xCF1A) then
local _0x008F = (_0xC2C6.Position - _0x7462).Magnitude
if _0x008F < _0x3742 then _0x996C, _0x3742 = _0xC2C6, _0x008F end
end
else
_0xB52D[_0xC2C6] = nil
end
end
return _0x996C
end
local _0xCD19, _0x6B64, _0xBEB4 = {}, nil, 0
local function _0x683F(_0x3C37)
if _0x6B64 ~= _0x3C37 or tick() - _0xBEB4 > 1 then
_0x6B64, _0xBEB4 = _0x3C37, tick()
_0xCD19 = {}
for _, _0x55AD in ipairs(_0x3C37:GetDescendants()) do
if _0x55AD:IsA("BasePart") then _0xCD19[#_0xCD19 + 1] = _0x55AD end
end
end
return _0xCD19
end
local function _0xE9CF(_0x3C37, _0x4E3B)
if _0x4E3B then
local _0x78FA = _0x683F(_0x3C37)
for i = 1, #_0x78FA do
local _0x55AD = _0x78FA[i]
if _0x55AD.Parent then
if _0xD291[_0x55AD] == nil then _0xD291[_0x55AD] = _0x55AD.CanCollide end
if _0x55AD.CanCollide then _0x55AD.CanCollide = false end
end
end
else
for _0x55AD, _0x44CD in pairs(_0xD291) do
if _0x55AD.Parent then _0x55AD.CanCollide = _0x44CD end
_0xD291[_0x55AD] = nil
end
end
end
local _0xCEF4 = tick()
local function _0xF894()
local _0x6E3D = tick()
local _0x4BC1 = math.min(_0x6E3D - _0xCEF4, 0.1)
_0xCEF4 = _0x6E3D
if not _0x152E.farm then return end
local _0x3C37 = _0x257D.Character
local _0x6646 = _0x3C37 and _0x3C37:FindFirstChild("HumanoidRootPart")
local _0x42EE = _0x3C37 and _0x3C37:FindFirstChildOfClass("Humanoid")
if not (_0x6646 and _0x42EE) or _0x42EE.Health <= 0 then return end
if not (_0x38D8 and _0x38D8.Parent and _0xE643(_0x563D)) then
_0x38D8, _0x563D = nil, nil
if tick() - _0xD6DC > 0.25 then
_0xD6DC = tick()
_0x38D8 = _0x6C81(_0x6646)
_0x563D = _0x38D8 and _0x38D8:FindFirstAncestorOfClass("Model")
_0x080B(_0x38D8 and ("target: ".. _0x563D.Name) or"finding titan...")
end
end
if _0x38D8 then
if not _0x42EE.PlatformStand then _0x42EE.PlatformStand = true end
local _0xB8CE = (_0x38D8.CFrame * CFrame.new(0, _0x152E.up, _0x152E.back)).Position
local _0x5916 = _0x6646.Position
local _0xCFA1 = _0xB8CE - _0x5916
local _0x008F = _0xCFA1.Magnitude
local _0xFB5F = _0x152E.tweenSpeed * _0x4BC1
local _0x668D = _0xB8CE
if _0x008F > _0xFB5F then
_0x668D = _0x5916 + _0xCFA1.Unit * _0xFB5F
end
_0x6646.CFrame = CFrame.lookAt(_0x668D, _0x38D8.Position)
_0x6646.AssemblyLinearVelocity = Vector3.zero
_0x6646.AssemblyAngularVelocity = Vector3.zero
end
end
_0x5889(_0x14B3.Heartbeat:Connect(_0xF894))
_0x5889(_0x14B3.RenderStepped:Connect(_0xF894))_0x5889(_0x14B3.Stepped:Connect(function()
local _0x3C37 = _0x257D.Character
if _0x3C37 and _0x152E.farm and _0x152E.noclip then _0xE9CF(_0x3C37, true) end
end))
local function _0x1AC2()
local _0x3C37 = _0x257D.Character
if not _0x3C37 then return end
_0xE9CF(_0x3C37, false)
local _0x42EE = _0x3C37:FindFirstChildOfClass("Humanoid")
if _0x42EE then _0x42EE.PlatformStand = false end
endlocal _0x2B6A, _0x1B92 = {}, nillocal function _0x08AB()
local _0x3C37 = _0x257D.Character
local _0x6646 = _0x3C37 and _0x3C37:FindFirstChild("HumanoidRootPart")
if not (_0x6646 and _0x38D8 and _0x38D8.Parent) then return false end
return (_0x6646.Position - _0x38D8.Position).Magnitude <= _0x152E.hitRange
end
local function _0x584B()
if not _0x08AB() then return end
local _0x3C37 = _0x257D.Character
local _0x42EE = _0x3C37 and _0x3C37:FindFirstChildOfClass("Humanoid")
if not _0x42EE then return end
local _0x7925 = _0x3C37:FindFirstChildOfClass("Tool")
if not _0x7925 and _0x152E.mTool then
local _0x6894 = _0x257D:FindFirstChildOfClass("Backpack")
_0x7925 = _0x6894 and _0x6894:FindFirstChildOfClass("Tool")
if _0x7925 then _0x42EE:EquipTool(_0x7925) end
end
if _0x152E.mTool and _0x7925 then pcall(function() _0x7925:Activate() end) end
if _0x152E.mClick then
local _0x44CD = workspace.CurrentCamera.ViewportSize
if _0x41CC then
pcall(function()
_0x41CC:SendMouseButtonEvent(_0x44CD.X / 2, _0x44CD.Y / 2, 0, true, game, 0)
_0x41CC:SendMouseButtonEvent(_0x44CD.X / 2, _0x44CD.Y / 2, 0, false, game, 0)
end)
end
pcall(function()
_0xE055:Button1Down(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
_0xE055:Button1Up(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
end)
end
if _0x152E.mTouch and firetouchinterest and _0x7925 and _0x38D8 then
if _0x1B92 ~= _0x7925 then
_0x1B92, _0x2B6A = _0x7925, {}
for _, _0x55AD in ipairs(_0x7925:GetDescendants()) do
if _0x55AD:IsA("BasePart") then _0x2B6A[#_0x2B6A + 1] = _0x55AD end
end
end
for i = 1, #_0x2B6A do
local _0x55AD = _0x2B6A[i]
pcall(firetouchinterest, _0x55AD, _0x38D8, 0)
pcall(firetouchinterest, _0x55AD, _0x38D8, 1)
end
end
end
task.spawn(function()
while _0x5F9F.Parent do
task.wait(_0x152E.slashDelay)
if _0x152E.farm and _0x152E.slash and _0x38D8 and _0x38D8.Parent then
pcall(_0x584B)
end
end
end)
_0x5889(_0x257D.CharacterAdded:Connect(function() _0x38D8, _0x563D = nil, nil end))local _0x717B = nil
local _0xF12A = 0
local _0x606Blocal function _0x07C5()
return { _0x9C8E, _0x257D.Character, _0x257D:FindFirstChildOfClass("Backpack") }
end
local function _0x177F(_0xDAFC, exact)
if not _0xDAFC then return nil end
for _, _0xC2C6 in ipairs(_0xDAFC:GetDescendants()) do
if _0xC2C6:IsA("RemoteEvent") or _0xC2C6:IsA("RemoteFunction") then
if exact then
if _0xC2C6.Name == _0x152E.reloadRemoteName then return _0xC2C6 end
elseif _0xC2C6.Name:lower():find("reload", 1, true) then
return _0xC2C6
end
end
end
return nil
endlocal function _0x5EDE()
for _, exact in ipairs({ true, false }) do
for _, _0xDAFC in ipairs(_0x07C5()) do
local _0xB8CA = _0x177F(_0xDAFC, exact)
if _0xB8CA then return _0xB8CA end
end
end
return nil
end
local function _0xC413()
print("=== REMOTES ===")
for _, _0xDAFC in ipairs(_0x07C5()) do
if _0xDAFC then
for _, _0xC2C6 in ipairs(_0xDAFC:GetDescendants()) do
if _0xC2C6:IsA("RemoteEvent") or _0xC2C6:IsA("RemoteFunction") then
print(_0xC2C6.ClassName, _0xC2C6:GetFullName())
end
end
end
end
end
local function _0x1C56()
if _0x717B then
pcall(task.cancel, _0x717B)
_0x717B = nil
end
end
local function _0xF1C1()
if _0x717B then return end_0xF12A = 0
_0x717B = task.spawn(function()
while _0x152E.reload and _0x5F9F.Parent dolocal _0x9C39 = 0
while _0x9C39 < _0x152E.reloadInterval do
task.wait(0.1)
_0x9C39 += 0.1
if not _0x152E.reload or not _0x5F9F.Parent then break end
end
if not _0x152E.reload or not _0x5F9F.Parent then break end
local _0xA4FD = _0x5EDE()
if not _0xA4FD then
_0x080B("reload: remote '".. _0x152E.reloadRemoteName .."' not found")
warn("[LWIZZ HUB] Reload remote not found:", _0x152E.reloadRemoteName,"- listing remotes:")
_0xC413()
_0x152E.reload = false
if _0x606B then _0x606B(false) end
_0x1301()
break
end
local _0xA22B, _0x4333 = pcall(function()
if _0xA4FD:IsA("RemoteFunction") then
task.spawn(function() pcall(function() _0xA4FD:InvokeServer() end) end)
else
_0xA4FD:FireServer()
end
end)
if not _0xA22B then warn("[LWIZZ HUB] Reload fire failed:", _0x4333) end
if _0xA22B then
_0xF12A += 1
_0x080B(string.format("reload #%d via %s (%.1fs)", _0xF12A, _0xA4FD.Name, _0x152E.reloadInterval))
print(string.format("[LWIZZ HUB] Reload #%d via %s @ %.2f", _0xF12A, _0xA4FD:GetFullName(), os.clock()))
end
end
_0x717B = nil
end)
endlocal _0xA564 = game:GetService("Lighting")
local _0x9071, _0x4FA5, _0xB7A5, _0x5EDB, _0x2312 = false, nil, 0, 0, nil
local _0x2DB2 = {
ParticleEmitter = true, Trail = true, Smoke = true, Fire = true, Sparkles = true, Explosion = true,
Decal = true, Texture = true, SurfaceAppearance = true,
}
local function _0xCDEA(_0xC2C6)
local _0xF115 = _0xC2C6.ClassName
if _0x2DB2[_0xF115] then
_0xC2C6:Destroy()
_0xB7A5 += 1
elseif _0xF115 =="SpecialMesh"then
if _0xC2C6.TextureId ~=""then _0xC2C6.TextureId =""end
elseif _0xF115 ~="Terrain"and _0xC2C6:IsA("BasePart") then
if _0xC2C6.Material ~= Enum.Material.SmoothPlastic then _0xC2C6.Material = Enum.Material.SmoothPlastic end
if _0xC2C6.CastShadow then _0xC2C6.CastShadow = false end
if _0xF115 =="MeshPart"and _0xC2C6.TextureID ~=""then _0xC2C6.TextureID =""end
end
end
local function _0x1189(_0x44CD)
if _0x44CD == _0x9071 then return end
_0x9071 = _0x44CD
_0x5EDB += 1
local _0xEC9F = _0x5EDB
if _0x44CD then
_0xB7A5 = 0
_0x2312 = { effects = {} }
pcall(function()
_0x2312.shadows = _0xA564.GlobalShadows
_0xA564.GlobalShadows = false
end)
for _, _0x8AA2 in ipairs(_0xA564:GetChildren()) do
if _0x8AA2:IsA("PostEffect") and _0x8AA2.Enabled then
_0x8AA2.Enabled = false
_0x2312.effects[#_0x2312.effects + 1] = _0x8AA2
end
end
pcall(function()
_0x2312.quality = settings().Rendering.QualityLevel
settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
end)
pcall(function()
local _0xE48C = workspace.Terrain
_0x2312.deco = _0xE48C.Decoration
_0xE48C.Decoration = false
_0xE48C.WaterWaveSize = 0
_0xE48C.WaterWaveSpeed = 0
end)_0x4FA5 = workspace.DescendantAdded:Connect(function(_0xC2C6) pcall(_0xCDEA, _0xC2C6) end)_0x080B("fps boost: cleaning...")
task.spawn(function()
local _0x23C5, _0x539F = { workspace }, 0
while #_0x23C5 > 0 and _0x9071 and _0xEC9F == _0x5EDB do
local _0x5098 = table.remove(_0x23C5)
for _, _0xEA52 in ipairs(_0x5098:GetChildren()) do
pcall(_0xCDEA, _0xEA52)
if _0xEA52.Parent then _0x23C5[#_0x23C5 + 1] = _0xEA52 end
_0x539F += 1
if _0x539F % 300 == 0 then task.wait() end
end
end
if _0x9071 and _0xEC9F == _0x5EDB then
_0x080B("fps boost: removed ".. _0xB7A5)
print("[LWIZZ HUB] FPS boost removed", _0xB7A5,"effects/textures")
end
end)
else
if _0x4FA5 then _0x4FA5:Disconnect() _0x4FA5 = nil end
if _0x2312 then
pcall(function() if _0x2312.shadows ~= nil then _0xA564.GlobalShadows = _0x2312.shadows end end)
for _, _0x8AA2 in ipairs(_0x2312.effects) do pcall(function() _0x8AA2.Enabled = true end) end
pcall(function() if _0x2312.quality then settings().Rendering.QualityLevel = _0x2312.quality end end)
pcall(function() if _0x2312.deco ~= nil then workspace.Terrain.Decoration = _0x2312.deco end end)
_0x2312 = nil
end
_0x080B("fps boost: off")
end
endlocal _0x1700
local function _0x20EE(_0x44CD)
if _0x1700 then
_0x1700:Disconnect()
_0x1700 = nil
end
if _0x44CD then
_0x1700 = _0x257D.Idled:Connect(function()
pcall(function()
_0xE055:CaptureController()
_0xE055:ClickButton2(Vector2.new(0, 0))
end)
end)
end
endlocal _0xEC06 = {"Head","Torso","HumanoidRootPart"}
local _0x65B1 ="LwizzAimlock"local _0xF80C, _0xA821 = false, nil
local _0x6058, _0xC17E, _0x819A = nil, nil, 0
local _0xD5A5 = RaycastParams.new()
_0xD5A5.FilterType = Enum.RaycastFilterType.Excludelocal function _0x7289()
if _0x059B then return true end
return _0x83CF:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)
end
local function _0xC984(_0xFD07)
_0xFD07 = _0xFD07:lower()
if _0xFD07 ==""then return nil end
local _0x9F70 = _0x9785:GetPlayers()
for pass = 1, 3 do
for _, _0x55AD in ipairs(_0x9F70) do
if _0x55AD ~= _0x257D then
local _0x539F, _0x1267 = _0x55AD.Name:lower(), _0x55AD.DisplayName:lower()
if pass == 1 then
if _0x539F == _0xFD07 or _0x1267 == _0xFD07 then return _0x55AD end
elseif pass == 2 then
if _0x539F:sub(1, #_0xFD07) == _0xFD07 or _0x1267:sub(1, #_0xFD07) == _0xFD07 then return _0x55AD end
else
if _0x539F:find(_0xFD07, 1, true) or _0x1267:find(_0xFD07, 1, true) then return _0x55AD end
end
end
end
end
return nil
end
local function _0x92EA()
local _0xFD07 = _0x152E.aimUser
if _0xFD07 ==""then
_0x6058, _0xC17E = nil, nil
return nil
end
if _0xC17E == _0xFD07 and _0x6058 and _0x6058.Parent then return _0x6058 end
if _0xC17E == _0xFD07 and tick() - _0x819A < 0.5 then return nil end
_0xC17E, _0x819A = _0xFD07, tick()
_0x6058 = _0xC984(_0xFD07)
return _0x6058
end
local function _0x14A1(_0x3C37)
local _0x55AD
if _0x152E.aimPart =="Torso"then
_0x55AD = _0x3C37:FindFirstChild("UpperTorso") or _0x3C37:FindFirstChild("Torso")
else
_0x55AD = _0x3C37:FindFirstChild(_0x152E.aimPart)
end
if not (_0x55AD and _0x55AD:IsA("BasePart")) then _0x55AD = _0x3C37:FindFirstChild("HumanoidRootPart") end
if _0x55AD and _0x55AD:IsA("BasePart") then return _0x55AD end
return nil
endlocal function _0x99D3(_0x55AD, _0x275B, _0xE5AC, _0xE6E4, useFov, limit)
local _0x3C37 = _0x55AD.Character
if not _0x3C37 then return nil end
local _0x42EE = _0x3C37:FindFirstChildOfClass("Humanoid")
if not _0x42EE or _0x42EE.Health <= 0 then return nil end
if _0x152E.aimTeamCheck and _0x55AD.Team ~= nil and _0x55AD.Team == _0x257D.Team then return nil end
local _0x06EE = _0x14A1(_0x3C37)
if not _0x06EE then return nil end
local _0x668D = _0x06EE.Position
local _0x008F = (_0x668D - _0xE5AC).Magnitude
if _0x008F > limit then return nil end
if useFov then
local _0xACF9, _0xFC71 = _0x275B:WorldToViewportPoint(_0x668D)
if not _0xFC71 then return nil end
if (Vector2.new(_0xACF9.X, _0xACF9.Y) - _0xE6E4).Magnitude > _0x152E.aimFov then return nil end
end
if _0x152E.aimWallCheck then
_0xD5A5.FilterDescendantsInstances = { _0x257D.Character, _0x3C37 }
if workspace:Raycast(_0xE5AC, _0x668D - _0xE5AC, _0xD5A5) then return nil end
end
return _0x06EE, _0x008F
end
local function _0x1269(_0x275B)
local _0xE5AC = _0x275B.CFrame.Position
local _0xE6E4 = _0x275B.ViewportSize / 2
if _0x152E.aimMode =="user"then
local _0x55AD = _0x92EA()
if not _0x55AD then return nil end
local _0x06EE = _0x99D3(_0x55AD, _0x275B, _0xE5AC, _0xE6E4, false, _0x152E.aimRange)
return _0x06EE, _0x55AD
end
local _0x8E78, _0xBCB6, _0x3742 = nil, nil, _0x152E.aimRange
for _, _0x55AD in ipairs(_0x9785:GetPlayers()) do
if _0x55AD ~= _0x257D then
local _0x06EE, _0x008F = _0x99D3(_0x55AD, _0x275B, _0xE5AC, _0xE6E4, true, _0x3742)
if _0x06EE then _0x8E78, _0xBCB6, _0x3742 = _0x06EE, _0x55AD, _0x008F end
end
end
return _0x8E78, _0xBCB6
end
local function _0x1E9C(dt)
if not _0x152E.aim then return end
local _0x275B = workspace.CurrentCamera
local _0x3C37 = _0x257D.Character
local _0x42EE = _0x3C37 and _0x3C37:FindFirstChildOfClass("Humanoid")
if not (_0x275B and _0x42EE) or _0x42EE.Health <= 0 then return end
if _0x83CF:GetFocusedTextBox() then return end
if _0x152E.aimHold and not _0x7289() then
if _0xA821 then
_0xA821 = nil
_0x080B("aim: idle")
end
return
end
local _0x06EE, _0xECBF = _0x1269(_0x275B)
local _0xE2BE = (_0x06EE and _0xECBF) and _0xECBF.Name or nil
if _0xE2BE ~= _0xA821 then
_0xA821 = _0xE2BE
_0x080B(_0xE2BE and ("aim: ".. _0xE2BE) or"aim: no target")
end
if not _0x06EE then return end
local _0xE5AC = _0x275B.CFrame.Position
if (_0x06EE.Position - _0xE5AC).Magnitude < 0.5 then return endlocal _0xA76D = 1 - (1 - _0x152E.aimSmooth) ^ (math.min(dt, 0.1) * 60)
_0x275B.CFrame = _0x275B.CFrame:Lerp(CFrame.lookAt(_0xE5AC, _0x06EE.Position), _0xA76D)
end
local function _0xE36E(_0x44CD)
_0x152E.aim = _0x44CD
_0xA821 = nil
if _0x44CD and not _0xF80C then
_0xF80C = true
pcall(function() _0x14B3:UnbindFromRenderStep(_0x65B1) end)_0x14B3:BindToRenderStep(_0x65B1, Enum.RenderPriority.Camera.Value + 1, _0x1E9C)
_0x080B("aim: on")
elseif not _0x44CD and _0xF80C then
_0xF80C = false
pcall(function() _0x14B3:UnbindFromRenderStep(_0x65B1) end)
_0x080B("aim: off")
end
endlocal _0x8447 = Instance.new("Frame")
_0x8447.Name ="AimFovRing"_0x8447.AnchorPoint = Vector2.new(0.5, 0.5)
_0x8447.Position = UDim2.new(0.5, 0, 0.5, 0)
_0x8447.BackgroundTransparency = 1
_0x8447.BorderSizePixel = 0
_0x8447.ZIndex = 0
_0x8447.Visible = false
_0x8447.Parent = _0x5F9F
_0x5C6F(_0x8447, 0).CornerRadius = UDim.new(1, 0)
local _0x1544 = Instance.new("UIStroke")
_0x1544.Color = _0x99D7.accent2
_0x1544.Thickness = 1.5
_0x1544.Transparency = 0.2
_0x1544.Parent = _0x8447
_0x5889(_0x14B3.RenderStepped:Connect(function()
local _0x71A1 = _0x152E.aim and _0x152E.aimShowFov and _0x152E.aimMode =="nearest"if _0x8447.Visible ~= _0x71A1 then _0x8447.Visible = _0x71A1 end
if _0x71A1 then
local _0xC2C6 = _0x152E.aimFov * 2
_0x8447.Size = UDim2.new(0, _0xC2C6, 0, _0xC2C6)
end
end))local _0xC1C8 = Instance.new("Folder")
_0xC1C8.Name ="LwizzEsp"_0xC1C8.Parent = _0x5F9F
local _0xAF35 = {}
local _0xBFFE = 0
local function _0xB411(_0x55AD)
local _0x8AA2 = _0xAF35[_0x55AD]
if not _0x8AA2 then return end
_0xAF35[_0x55AD] = nil
pcall(function() _0x8AA2.hl:Destroy() end)
pcall(function() _0x8AA2.bb:Destroy() end)
end
local function _0xD8E2(_0x55AD)
local _0xC7A8 = Instance.new("Highlight")
_0xC7A8.Name = _0x55AD.Name
_0xC7A8.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
_0xC7A8.Enabled = false
_0xC7A8.Parent = _0xC1C8
local _0xC9EB = Instance.new("BillboardGui")
_0xC9EB.Name = _0x55AD.Name
_0xC9EB.AlwaysOnTop = true
_0xC9EB.Size = UDim2.new(0, 170, 0, 34)
_0xC9EB.StudsOffset = Vector3.new(0, 3.4, 0)
_0xC9EB.Enabled = false
_0xC9EB.Parent = _0xC1C8
local _0x7D14 = Instance.new("TextLabel")
_0x7D14.BackgroundTransparency = 1
_0x7D14.Size = UDim2.new(1, 0, 1, 0)
_0x7D14.Font = Enum.Font.GothamBold
_0x7D14.TextSize = 12
_0x7D14.RichText = true
_0x7D14.TextStrokeTransparency = 0.4
_0x7D14.TextYAlignment = Enum.TextYAlignment.Bottom
_0x7D14.Text =""_0x7D14.Parent = _0xC9EB
local _0x8AA2 = { _0xC7A8 = _0xC7A8, _0xC9EB = _0xC9EB, _0x7D14 = _0x7D14 }
_0xAF35[_0x55AD] = _0x8AA2
return _0x8AA2
end
local function _0x0D4E()
local _0x275B = workspace.CurrentCamera
if not _0x275B then return end
local _0xE5AC = _0x275B.CFrame.Position
for _, _0x55AD in ipairs(_0x9785:GetPlayers()) do
if _0x55AD ~= _0x257D then
local _0x8AA2 = _0xAF35[_0x55AD] or _0xD8E2(_0x55AD)
local _0x3C37 = _0x55AD.Character
local _0x42EE = _0x3C37 and _0x3C37:FindFirstChildOfClass("Humanoid")
local _0xDAFC = _0x3C37 and _0x3C37:FindFirstChild("HumanoidRootPart")
local _0xD059 = _0x3C37 and _0x3C37:FindFirstChild("Head")
local _0x71A1 = _0x42EE and _0xDAFC and _0x42EE.Health > 0
local _0x008F = _0x71A1 and (_0xDAFC.Position - _0xE5AC).Magnitude or math.huge
if _0x71A1 and _0x152E.espTeamCheck and _0x55AD.Team ~= nil and _0x55AD.Team == _0x257D.Team then _0x71A1 = false end
if not _0x71A1 or _0x008F > _0x152E.espRange then
_0x8AA2.hl.Enabled = false
_0x8AA2.bb.Enabled = false
continue
end
local _0xB6A0 = (_0x55AD.Team ~= nil) and _0x55AD.TeamColor.Color or _0x99D7.accent2
_0x8AA2.hl.Adornee = _0x3C37
_0x8AA2.hl.FillColor = _0xB6A0
_0x8AA2.hl.OutlineColor = _0xB6A0
_0x8AA2.hl.FillTransparency = _0x152E.espFill
_0x8AA2.hl.OutlineTransparency = 0
_0x8AA2.hl.Enabled = _0x152E.espChams
local _0xCF3D = {}
if _0x152E.espName then
_0xCF3D[#_0xCF3D + 1] = _0x55AD.DisplayName
end
local _0xF522 = {}
if _0x152E.espHealth then
local _0x1A96 = math.max(_0x42EE.MaxHealth, 1)
local _0x3E89 = math.clamp(_0x42EE.Health / _0x1A96, 0, 1)
_0xF522[#_0xF522 + 1] = string.format('<font color="rgb(%d,%d,60)">%d/%d</font>',
math.floor(255 * (1 - _0x3E89)), math.floor(255 * _0x3E89), math.floor(_0x42EE.Health + 0.5), math.floor(_0x1A96 + 0.5))
end
if _0x152E.espDist then
_0xF522[#_0xF522 + 1] = string.format("%d st", math.floor(_0x008F + 0.5))
end
if #_0xF522 > 0 then _0xCF3D[#_0xCF3D + 1] = table.concat(_0xF522,"  ") end
if #_0xCF3D > 0 then
_0x8AA2.bb.Adornee = _0xD059 or _0xDAFC
_0x8AA2.bb.MaxDistance = _0x152E.espRange
_0x8AA2.tl.TextColor3 = _0xB6A0
_0x8AA2.tl.Text = table.concat(_0xCF3D,"\n")
_0x8AA2.bb.Enabled = true
else
_0x8AA2.bb.Enabled = false
end
end
end
end
_0x5889(_0x9785.PlayerRemoving:Connect(_0xB411))
_0x5889(_0x14B3.RenderStepped:Connect(function(dt)
if not _0x152E.esp then return end
_0xBFFE += dt
if _0xBFFE < 0.1 then return end
_0xBFFE = 0
pcall(_0x0D4E)
end))
local function _0x5CFA(_0x44CD)
_0x152E.esp = _0x44CD
if not _0x44CD then
for _0x55AD in pairs(_0xAF35) do _0xB411(_0x55AD) end
end
end_0x08CE("Home")
do
local _0x23AC = _0xDFFE(124)
_0x23AC.BackgroundColor3 = Color3.new(0, 0, 0)
if _0xAE49 then
local _0xDC29 = Instance.new("ImageLabel")
_0xDC29.BackgroundTransparency = 1
_0xDC29.Size = UDim2.new(1, 0, 1, 0)
_0xDC29.Image = _0xAE49
_0xDC29.ScaleType = Enum.ScaleType.Fit
_0xDC29.Parent = _0x23AC
_0x5C6F(_0xDC29, 9)
else
local _0xB121 = _0xF524(_0x23AC, _0x3863, 30, _0xE172, Enum.TextXAlignment.Center)
_0xB121.RichText = true
_0xB121.Font = _0xE594
_0xB121.Position = UDim2.new(0, 0, 0, 30)
_0xB121.Size = UDim2.new(1, 0, 0, 40)
local _0xBA1E = _0xF524(_0x23AC,"The World of Scripts", 12, _0x99D7.sub, Enum.TextXAlignment.Center)
_0xBA1E.Position = UDim2.new(0, 0, 0, 72)
_0xBA1E.Size = UDim2.new(1, 0, 0, 18)
end
local _0xF522 = _0xDFFE(38)
local _0x3559 = _0xF524(_0xF522, _0x059B and"Tap -  to hide, tap the orb to open"or"RightShift  =  hide / show menu", 12, _0x99D7.sub)
_0x3559.Position = UDim2.new(0, 12, 0, 0)
_0x3559.Size = UDim2.new(1, -24, 1, 0)
local _0x2C0F = _0xDFFE(38)
local _0x01BB = _0xF524(_0x2C0F,"Tabs on the left to open features", 12, _0x99D7.sub)
_0x01BB.Position = UDim2.new(0, 12, 0, 0)
_0x01BB.Size = UDim2.new(1, -24, 1, 0)
end
_0x08CE("Main")
_0xD40F("Main")
local _0x9475
_0x9475 = _0x54D9("Auto TP Nape", _0x152E.farm, function(_0x44CD)
_0x152E.farm = _0x44CD
if _0x44CD then _0x080B("finding titan...") else _0x1AC2() _0x38D8 = nil _0x080B("idle") end
end)
_0x54D9("Auto Slash", _0x152E.slash, function(_0x44CD) _0x152E.slash = _0x44CD end)
_0x54D9("Noclip (anti-stuck)", _0x152E.noclip, function(_0x44CD)
_0x152E.noclip = _0x44CD
if not _0x44CD and _0x257D.Character then _0xE9CF(_0x257D.Character, false) end
end)
_0x08CE("Position")
_0xD40F("Position")
_0x4291("Gap", _0x152E.back, -15, 15, 0.5,"%.1f", function(_0x44CD) _0x152E.back = _0x44CD end)
_0x4291("Height", _0x152E.up, -15, 15, 0.5,"%.1f", function(_0x44CD) _0x152E.up = _0x44CD end)
_0x4291("Tween speed", _0x152E.tweenSpeed, 10, 200, 10,"%.0f", function(_0x44CD) _0x152E.tweenSpeed = _0x44CD end)
_0x08CE("Slash")
_0xD40F("Slash method")
_0x54D9("Tool Activate", _0x152E.mTool, function(_0x44CD) _0x152E.mTool = _0x44CD end)
_0x54D9("Auto Click", _0x152E.mClick, function(_0x44CD) _0x152E.mClick = _0x44CD end)
_0x54D9("Touch Hit (blade)", _0x152E.mTouch, function(_0x44CD) _0x152E.mTouch = _0x44CD end)
_0x4291("Hit range", _0x152E.hitRange, 5, 60, 1,"%.0f", function(_0x44CD) _0x152E.hitRange = _0x44CD end)
_0x4291("Delay slash", _0x152E.slashDelay, 0.03, 1, 0.03,"%.2f", function(_0x44CD) _0x152E.slashDelay = _0x44CD end)
_0x08CE("PvP")
_0xD40F("Aimlock")
_0x54D9("Aimlock", _0x152E.aim, function(_0x44CD) _0xE36E(_0x44CD) end)
_0x54D9("Hold RMB to lock (PC)", _0x152E.aimHold, function(_0x44CD) _0x152E.aimHold = _0x44CD end)
_0x7744("Target mode: ".. _0x152E.aimMode, function(_0x6C2E)
_0x152E.aimMode = (_0x152E.aimMode =="nearest") and"user"or"nearest"_0x6C2E.Text ="Target mode: ".. _0x152E.aimMode
_0xF331("aim mode: ".. _0x152E.aimMode)
_0x1301()
end)
_0x78DE("Target user", _0x152E.aimUser,"username / display", function(_0x44CD)
_0x152E.aimUser = _0x44CD
if _0x44CD ==""then
_0xF331("target cleared")
return
end
local _0x55AD = _0xC984(_0x44CD)
_0xF331(_0x55AD and ("target: ".. _0x55AD.Name) or"player not found")
end)
_0x7744("Aim part: ".. _0x152E.aimPart, function(_0x6C2E)
local _0x1579 = table.find(_0xEC06, _0x152E.aimPart) or 1
_0x152E.aimPart = _0xEC06[(_0x1579 % #_0xEC06) + 1]
_0x6C2E.Text ="Aim part: ".. _0x152E.aimPart
_0xF331("aim part: ".. _0x152E.aimPart)
_0x1301()
end)
_0x54D9("Show FOV circle", _0x152E.aimShowFov, function(_0x44CD) _0x152E.aimShowFov = _0x44CD end)
_0xD40F("Limits")
_0x4291("FOV (px)", _0x152E.aimFov, 20, 1000, 10,"%.0f", function(_0x44CD) _0x152E.aimFov = _0x44CD end)
_0x4291("Smoothing", _0x152E.aimSmooth, 0.05, 1, 0.05,"%.2f", function(_0x44CD) _0x152E.aimSmooth = _0x44CD end)
_0x4291("Range", _0x152E.aimRange, 20, 5000, 20,"%.0f", function(_0x44CD) _0x152E.aimRange = _0x44CD end)
_0xD40F("Filters")
_0x54D9("Team check", _0x152E.aimTeamCheck, function(_0x44CD) _0x152E.aimTeamCheck = _0x44CD end)
_0x54D9("Wall check", _0x152E.aimWallCheck, function(_0x44CD) _0x152E.aimWallCheck = _0x44CD end)
_0x08CE("ESP")
_0xD40F("Player ESP")
_0x54D9("ESP", _0x152E.esp, function(_0x44CD) _0x5CFA(_0x44CD) end)
_0x54D9("Chams / outline", _0x152E.espChams, function(_0x44CD) _0x152E.espChams = _0x44CD end)
_0x54D9("Name", _0x152E.espName, function(_0x44CD) _0x152E.espName = _0x44CD end)
_0x54D9("Health", _0x152E.espHealth, function(_0x44CD) _0x152E.espHealth = _0x44CD end)
_0x54D9("Distance", _0x152E.espDist, function(_0x44CD) _0x152E.espDist = _0x44CD end)
_0xD40F("Limits")
_0x4291("Range", _0x152E.espRange, 50, 10000, 50,"%.0f", function(_0x44CD) _0x152E.espRange = _0x44CD end)
_0x4291("Fill transp.", _0x152E.espFill, 0, 1, 0.05,"%.2f", function(_0x44CD) _0x152E.espFill = _0x44CD end)
_0xD40F("Filters")
_0x54D9("Team check", _0x152E.espTeamCheck, function(_0x44CD) _0x152E.espTeamCheck = _0x44CD end)
_0x08CE("Auto")
_0xD40F("Automation")
_0x606B = _0x54D9("Auto Reload (R)", _0x152E.reload, function(_0x44CD)
_0x152E.reload = _0x44CD
if _0x44CD then
_0x080B("reload: on")
_0xF1C1()
else
_0x1C56()
_0x080B("reload: off")
end
end)
_0x4291("Reload interval", _0x152E.reloadInterval, 1, 30, 0.5,"%.1f", function(_0x44CD) _0x152E.reloadInterval = _0x44CD end)
_0xD40F("FPS Boost")
_0x54D9("FPS Boost (del FX + textures)", _0x152E.boost, function(_0x44CD) _0x152E.boost = _0x44CD _0x1189(_0x44CD) end)
_0xD40F("Anti AFK")
_0x54D9("Anti-AFK (no idle kick)", _0x152E.antiAfk, function(_0x44CD)
_0x152E.antiAfk = _0x44CD
_0x20EE(_0x44CD)
end)
_0x08CE("Tools")
_0xD40F("Tools")
_0x7744("SCAN titan terdekat (console)", function()
local _0x6646 = _0x257D.Character and _0x257D.Character:FindFirstChild("HumanoidRootPart")
if not _0x6646 then return end
local _0x030A, _0x3742 = nil, math.huge
for _, m in ipairs(workspace:GetDescendants()) do
if m:IsA("Model") and not _0x9785:GetPlayerFromCharacter(m) then
local _0x55AD = m.PrimaryPart or m:FindFirstChildWhichIsA("BasePart")
if _0x55AD then
local _0xC2C6 = (_0x55AD.Position - _0x6646.Position).Magnitude
if _0xC2C6 < _0x3742 and _0xC2C6 > 5 then _0x030A, _0x3742 = m, _0xC2C6 end
end
end
end
if _0x030A then
print("=== SCAN:", _0x030A:GetFullName(),"===")
for _, _0xEA52 in ipairs(_0x030A:GetDescendants()) do print(_0xEA52.ClassName, _0xEA52.Name) end
_0x080B("scan: check console")
end
end)
_0x7744("LIST remotes (console)", function()
_0xC413()
_0x080B("remotes: check console")
end)
_0x54D9("Visual FX (glow, particles)", _0x152E.fx, function(_0x44CD) _0x4521(_0x44CD) end)
_0xD40F("Config")
_0x7744("SAVE CONFIG NOW", function()
if not _0xCC55 then _0xF331("no file access in this executor") return end
_0xF331(_0x9070() and"Config saved"or"Save failed")
end)
_0x7744("RESET CONFIG (delete file)", function()
if _0xCC55 and delfile then
pcall(delfile, _0xA6A0)
_0xF331("Config deleted - re-execute")
else
_0xF331("delfile not supported")
end
end)
_0x34A2.MouseButton1Click:Connect(function()
_0x9070()
_0x152E.farm = false
_0x152E.reload = false
_0xE36E(false)
_0x5CFA(false)
_0x1189(false)
_0x20EE(false)
_0x1C56()
_0x1AC2()
for _, _0xEA52 in ipairs(_0x59E4) do pcall(function() _0xEA52:Disconnect() end) end
_0x5F9F:Destroy()
end)local _0x78F1 = 0
local _0x0998 = os.clock()
local _0x061A, _0x9DCD = 0, 0
local _0x0B3D
pcall(function() _0x0B3D = game:GetService("Stats").Network.ServerStatsItem["Data Ping"] end)
_0x5889(_0x14B3.RenderStepped:Connect(function(dt)local _0xF960 = 1 - math.exp(-dt * 18)
for _, sm in ipairs(_0x3099) do
local _0xF3A0 = sm.target
if _0xF3A0.Visible then
local _0x5916, _0xB8CE = _0xF3A0.Position, sm.st.goal
if _0x5916 ~= _0xB8CE then
local _0x5D3C = _0xB8CE.X.Offset - _0x5916.X.Offset
local _0xE64E = _0xB8CE.Y.Offset - _0x5916.Y.Offset
if _0x5916.X.Scale == _0xB8CE.X.Scale and _0x5916.Y.Scale == _0xB8CE.Y.Scale and math.abs(_0x5D3C) + math.abs(_0xE64E) < 0.5 then
_0xF3A0.Position = _0xB8CE
else
_0xF3A0.Position = _0x5916:Lerp(_0xB8CE, _0xF960)
end
end
end
endif _0xFD80.Visible then
_0x061A += dt
_0x9DCD += 1
if _0x061A >= 0.5 then
local _0x14B1 = math.floor(_0x9DCD / _0x061A + 0.5)
local _0xDDC7 = 0
if _0x0B3D then pcall(function() _0xDDC7 = math.floor(_0x0B3D:GetValue()) end) end
_0x301D.Text = _0x14B1 .." fps  |  ".. _0xDDC7 .." ms"_0x061A, _0x9DCD = 0, 0
end
endif _0x152E.fx then
local _0xE48C = os.clock() - _0x0998
_0x78F1 = (_0x78F1 + dt * 50) % 360
_0x2BCC.Rotation = _0x78F1
_0xFC00.Rotation = _0x78F1
_0x3746.Rotation = _0x78F1
_0x9D55.Rotation = _0x78F1
_0x17DB.Rotation = _0x78F1
local _0x3B8F = 0.5 + 0.5 * math.sin(_0xE48C * 2)
if _0xFD80.Visible then
_0x03E6.BackgroundTransparency = 0.9 - 0.05 * _0x3B8F
_0x0432.BackgroundTransparency = 0.95 - 0.03 * _0x3B8F
_0xECEF.BackgroundTransparency = (_0x152E.farm or _0x152E.reload or _0x152E.aim) and (0.45 * (0.5 + 0.5 * math.sin(_0xE48C * 6))) or 0
for _, _0x55AD in ipairs(_0x4032) do
_0x55AD.y -= _0x55AD.v * dt
if _0x55AD.y < -0.05 then _0x55AD.y = 1.05 _0x55AD.x = math.random() end
_0x55AD.f.Position = UDim2.new(_0x55AD.x + 0.012 * math.sin(_0xE48C + _0x55AD.ph), 0, _0x55AD.y, 0)
end
end
if _0x0CDE.Visible then
_0x12C8.Transparency = 0.1 + 0.3 * _0x3B8F
_0x994C.BackgroundTransparency = 0.88 - 0.06 * _0x3B8F
end
elseif _0xECEF.BackgroundTransparency ~= 0 then
_0xECEF.BackgroundTransparency = 0
end
end))if _0x152E.reload then _0xF1C1() end
if _0x152E.aim then _0xE36E(true) end
if _0x152E.boost then _0x1189(true) end
_0x20EE(_0x152E.antiAfk)
_0x4521(_0x152E.fx)
_0x2F85.get = function()
local _0x0EF7 = _0xFD80.Visible and _0x08C6.goal or _0x3F5C.goal
return { _0x668D = { _0x0EF7.X.Scale, _0x0EF7.X.Offset, _0x0EF7.Y.Scale, _0x0EF7.Y.Offset }, tab = _0xE53A }
end
if _0xF005 and type(_0xF005.pos) =="table"then
local _0x291A = _0xF005.pos
local _0x0794 = type(_0x291A[1]) =="number"and type(_0x291A[2]) =="number"and type(_0x291A[3]) =="number"and type(_0x291A[4]) =="number"local _0x275B = workspace.CurrentCamera
if _0x0794 and _0x275B then
local _0xA841 = _0x275B.ViewportSize
local _0xE444, _0x01CE = _0x291A[1] * _0xA841.X + _0x291A[2], _0x291A[3] * _0xA841.Y + _0x291A[4]
if _0xE444 > 40 and _0xE444 < _0xA841.X - 40 and _0x01CE > 40 and _0x01CE < _0xA841.Y - 40 thenlocal _0x668D = UDim2.new(_0x291A[1], _0x291A[2], _0x291A[3], _0x291A[4])
_0xFD80.Position, _0x08C6.goal = _0x668D, _0x668D
_0x0CDE.Position, _0x3F5C.goal = _0x668D, _0x668D
end
end
end
_0x4AB9((_0xF005 and type(_0xF005.tab) =="string"and _0x573A[_0xF005.tab]) and _0xF005.tab or"Home")
_0x080B(_0x152E.farm and"finding titan..."or"idle")
_0x4D11(_0xB75B, 0.6, { Scale = _0x407A }, Enum.EasingStyle.Back)
_0x4D11(_0x03E6, 0.8, { BackgroundTransparency = 0.9 })
_0x4D11(_0x0432, 0.8, { BackgroundTransparency = 0.95 })
task.delay(0.7, function() if _0x5F9F.Parent then _0xF331(_0xC7E0 and"LWIZZ HUB - config loaded"or"LWIZZ HUB loaded") end end)
