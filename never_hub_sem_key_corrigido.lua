-- NEVER HUB — inicialização sem sistema de Key
-- Removidos: tela de login, validação remota, registro/expiração de Keys e telemetria de Key.
-- O menu principal foi preservado; nenhum webhook/token da versão anterior foi incluído.
-- Teste no ambiente-alvo: sem executar no jogo, não é possível garantir compatibilidade.

local function startNeverHub()
local Players          = game:GetService("Players")
local RunService       = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService     = game:GetService("TweenService")
local Workspace        = game:GetService("Workspace")
local CoreGui          = game:GetService("CoreGui")

local LocalPlayer = Players.LocalPlayer
while not LocalPlayer do task.wait(0.1); LocalPlayer = Players.LocalPlayer end
local Camera = Workspace.CurrentCamera
while not Camera do task.wait(0.1); Camera = Workspace.CurrentCamera end

local ENV = (getgenv and getgenv()) or _G
if ENV.YoshzzkRedUnload then pcall(ENV.YoshzzkRedUnload) end


local LOGO_IDS = {120931571546328}

local S = {
	
	Box = false, BoxFill = false, BoxCorner = false, BoxColor = 1, TeamColor = false,
	Box3D = false, BoxOutline = true, BoxThick = 2, HpColorBox = false,
	
	Skeleton = false, SkelColor = 2, SkelThick = 2, SkelOutline = true, SkelJoints = true, SkelHead = true,
	
	Name = false, Weapon = false, Dist = false, UserId = false, HpText = false, TextSize = 12,
	
	Lines = false, TracerFrom = "Bottom", HeadDot = false, HealthBar = false, LookLine = false,
	
	Chams = false, ChamsFill = 1, ChamsOut = 2, ChamsT = 55, ChamsThrough = true,
	
	Radar = false, RadarSize = 130, RadarRange = 200, RadarSide = "Left",
	Arrows = false, ArrowRadius = 170, Count = false,
	
	VisColor = false, VisCol = 3, HidCol = 9,
	
	MaxDist = 1500, Npcs = false, ShowTeam = true, OnlyVisible = false,
	
	Aim = false, Mode = "Auto", Sticky = false, WallCheck = false, TeamCheck = false,
	Bone = "Head", AimNpcs = false, ShowTarget = false,
	ShowFov = false, FovFill = false, FovSize = 150, FovColor = 1,
	Smooth = 30, Predict = 0, AimDist = 1500,
	
	MenuKey = "RightShift", UiScale = 90, ShowFps = false,
	LogoSize = 100, LogoCrop = false, IconMode = "Draw", TintIcons = true,
	
	IgnoreDead = true, Spin = false, SpinSpeed = 720, NoRecoil = false,
	
	Silent = false, SilentFov = 180, SilentBone = "Head", SilentVisible = false, SilentLead = false, ShowSilentFov = false,
	
	SaMark = true, SaLine = true, SaHl = true, SaHud = true, SaFlash = true, SaColor = 9,
	
	FarmMarket = false, FarmDelay = 2, FarmAntiAfk = false,
	
	BankAlert = false,
	
	SkinSec = "Skins", SkinOn = true, SkinCool = 1.5, CrossOn = true, CrossSize = 48,
}


local X = {
	tabIds = {}, logoId = nil, saT = nil, hlCount = 0,
	lock = true, 
	cfgFile = "fxhub_red_rio2.json",
	emoji = {upd = "ð", esp = "👁️", aim = "ð¯", misc = "ð§°", skin = "ð§", farm = "ð°", set = "⚙️"},
	boneLabel = {Head = "Cabeça", Chest = "Peito", Pelvis = "Barriga"},
}



function X.logicalBones(mode)
	if mode == "Head" then return {"Head"}
	elseif mode == "Torso" then return {"Chest"}
	elseif mode == "Pelvis" then return {"Pelvis"} end
	return {"Head", "Chest", "Pelvis"}
end


function X.cleanId(v)
	if type(v) ~= "string" then return nil end
	local d = v:match("%d+")
	if d and #d >= 5 and #d <= 19 then return d end
	return nil
end



function X.radarPoint(dx, dz, lx, lz, range, radius)
	local len = math.sqrt(lx * lx + lz * lz)
	local fx, fz = 0, -1
	if len > 1e-4 then fx, fz = lx / len, lz / len end
	local f = dx * fx + dz * fz
	local r = -dx * fz + dz * fx
	local k = radius / math.max(range, 1e-6)
	local px, py = r * k, -f * k
	local m = math.sqrt(px * px + py * py)
	if m <= radius then return px, py, true end
	return px * radius / m, py * radius / m, false
end



function X.arrowDir(rx, ry)
	local dx, dy = rx, -ry
	local m = math.sqrt(dx * dx + dy * dy)
	if m < 1e-6 then dx, dy, m = 0, 1, 1 end
	dx, dy = dx / m, dy / m
	return dx, dy, math.deg(math.atan2(dx, -dy))
end


function X.cornerRects(x, y, w, h, L, th)
	return {
		{x, y, L, th}, {x, y, th, L},
		{x + w - L, y, L, th}, {x + w - th, y, th, L},
		{x, y + h - th, L, th}, {x, y + h - L, th, L},
		{x + w - L, y + h - th, L, th}, {x + w - th, y + h - L, th, L},
	}
end

function X.normLabel(v)
	return (v:gsub("<[^>]*>", ""):lower():match("^%s*(.-)%s*$"))
end


function X.pickByLabel(wants, candidates)
	local set, found = {}, nil
	for _, w in ipairs(wants) do
		local n = X.normLabel(w)
		if n ~= "" then set[n] = true end
	end
	for i, c in ipairs(candidates) do
		for _, label in pairs(c.labels) do
			if set[X.normLabel(label)] then
				if found then return nil, "ambiguous" end
				found = i
				break
			end
		end
	end
	if found then return found end
	return nil, "missing"
end


function X.assetId(url)
	if type(url) ~= "string" then return nil end
	return url:match("[?&]id=(%d+)") or url:match("^rbxassetid://(%d+)$")
end



function X.load()
	pcall(function()
		if typeof(isfile) == "function" and typeof(readfile) == "function" and isfile(X.cfgFile) then
			local d = game:GetService("HttpService"):JSONDecode(readfile(X.cfgFile))
			if type(d) ~= "table" then return end
			if not X.lock and type(d.tabIds) == "table" then
				for k, v in pairs(d.tabIds) do
					local id = X.cleanId(v)
					if id and X.emoji[k] then X.tabIds[k] = id end
				end
			end
			X.logoId = (not X.lock) and X.cleanId(d.logoId) or nil
			local keys = {"TintIcons"}
			if d.v == 2 then keys = {"LogoSize", "LogoCrop", "IconMode", "TintIcons"} end
			for _, k in ipairs(keys) do
				if d[k] ~= nil and type(d[k]) == type(S[k]) then S[k] = d[k] end
			end
		end
	end)
	if X.logoId then LOGO_IDS[1] = X.logoId end
end
function X.save()
	pcall(function()
		if typeof(writefile) ~= "function" then return end
		writefile(X.cfgFile, game:GetService("HttpService"):JSONEncode({
			v = 2, tabIds = X.tabIds, logoId = X.logoId,
			LogoSize = S.LogoSize, LogoCrop = S.LogoCrop, IconMode = S.IconMode, TintIcons = S.TintIcons,
		}))
	end)
end
X.load()
if type(LOGO_IDS[1]) == "number" then LOGO_IDS[1] = ("%d"):format(LOGO_IDS[1]) end




local T = {
	bar    = Color3.fromRGB(244, 248, 253), 
	rail   = Color3.fromRGB(255, 255, 255), 
	bg     = Color3.fromRGB(244, 248, 253),
	panel  = Color3.fromRGB(255, 255, 255), 
	active = Color3.fromRGB(226, 239, 255),
	line   = Color3.fromRGB(223, 231, 242),
	off    = Color3.fromRGB(221, 230, 242),
	text   = Color3.fromRGB(28, 36, 50),
	dim    = Color3.fromRGB(112, 128, 150),
	accent = Color3.fromRGB(0, 150, 255),
	brand  = Enum.Font.Michroma, 
}

local P = {
	Color3.fromRGB(0, 150, 255), Color3.fromRGB(255, 255, 255), Color3.fromRGB(80, 230, 120), Color3.fromRGB(70, 160, 255),
	Color3.fromRGB(255, 210, 60), Color3.fromRGB(255, 100, 200), Color3.fromRGB(0, 230, 255), Color3.fromRGB(255, 140, 40),
	Color3.fromRGB(255, 70, 70),
}

local conns = {}
local function connect(sig, fn) local c = sig:Connect(fn); conns[#conns + 1] = c; return c end

local function new(class, props, parent)
	local o = Instance.new(class)
	for k, v in pairs(props) do o[k] = v end
	if parent then o.Parent = parent end
	return o
end
local function round(o, r) return new("UICorner", {CornerRadius = UDim.new(0, r or 6)}, o) end
local function circle(o) return new("UICorner", {CornerRadius = UDim.new(1, 0)}, o) end

local function squircle(o, r) return new("UICorner", {CornerRadius = UDim.new(r or 0.3, 0)}, o) end
local function stroke(o, col, th, tr) return new("UIStroke", {Color = col, Thickness = th or 1, Transparency = tr or 0}, o) end
local function tween(o, t, props)
	pcall(function() TweenService:Create(o, TweenInfo.new(t), props):Play() end)
end

local orders = {}
local function nextOrder(p) orders[p] = (orders[p] or 0) + 1; return orders[p] end

local function guiParent()
	if typeof(gethui) == "function" then
		local ok, h = pcall(gethui)
		if ok and h then return h end
	end
	local ok = pcall(function() local f = Instance.new("Folder"); f.Parent = CoreGui; f:Destroy() end)
	if ok then return CoreGui end
	return LocalPlayer:WaitForChild("PlayerGui")
end

local function randName()
	local t = {}
	for i = 1, 12 do t[i] = string.char(math.random(97, 122)) end
	return table.concat(t)
end

local parentGui = guiParent()
local gui    = new("ScreenGui", {Name = randName(), ResetOnSpawn = false, IgnoreGuiInset = true, ZIndexBehavior = Enum.ZIndexBehavior.Sibling, DisplayOrder = 1000}, parentGui)
local espGui = new("ScreenGui", {Name = randName(), ResetOnSpawn = false, IgnoreGuiInset = true, ZIndexBehavior = Enum.ZIndexBehavior.Sibling, DisplayOrder = 900}, parentGui)

local warned = {}
local function safe(name, fn, ...)
	local ok, err = pcall(fn, ...)
	if not ok and not warned[name] then warned[name] = true; warn("[NEVER HUB] " .. name .. ": " .. tostring(err)) end
end





local function iconHolder(parent)
	return new("Frame", {Size = UDim2.fromOffset(28, 28), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), BackgroundTransparency = 1}, parent)
end
local function dotAt(parent, w, h, x, y)
	return new("Frame", {Size = UDim2.fromOffset(w, h), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, x or 0, 0.5, y or 0), BorderSizePixel = 0}, parent)
end


local function seg(parent, x1, y1, x2, y2, th, list)
	local dx, dy = x2 - x1, y2 - y1
	local f = new("Frame", {
		Size = UDim2.fromOffset(math.sqrt(dx * dx + dy * dy) + th * 0.6, th), AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromOffset((x1 + x2) / 2, (y1 + y2) / 2), Rotation = math.deg(math.atan2(dy, dx)), BorderSizePixel = 0,
	}, parent)
	circle(f)
	list[#list + 1] = f
	return f
end


local function iconEye(parent)
	local f = iconHolder(parent)
	local parts = {}
	local function lid(cy)
		local px, py = 2, 14
		for i = 1, 12 do
			local t = i / 12
			local x = (1 - t) ^ 2 * 2 + 2 * (1 - t) * t * 14 + t ^ 2 * 26
			local y = (1 - t) ^ 2 * 14 + 2 * (1 - t) * t * cy + t ^ 2 * 14
			seg(f, px, py, x, y, 2, parts)
			px, py = x, y
		end
	end
	lid(1)
	lid(27)
	local iris = dotAt(f, 10, 10)
	iris.BackgroundTransparency = 1
	circle(iris)
	local irisSt = stroke(iris, T.dim, 2)
	local pupil = dotAt(f, 4, 4)
	circle(pupil)
	return {color = function(c)
		for _, p in ipairs(parts) do p.BackgroundColor3 = c end
		irisSt.Color = c
		pupil.BackgroundColor3 = c
	end}
end


local function iconAim(parent)
	local f = iconHolder(parent)
	local parts = {}
	local ring = dotAt(f, 16, 16)
	ring.BackgroundTransparency = 1
	circle(ring)
	local ringSt = stroke(ring, T.dim, 2)
	seg(f, 14, 1.5, 14, 9, 2, parts)
	seg(f, 14, 19, 14, 26.5, 2, parts)
	seg(f, 1.5, 14, 9, 14, 2, parts)
	seg(f, 19, 14, 26.5, 14, 2, parts)
	local dot = dotAt(f, 4, 4)
	circle(dot)
	parts[#parts + 1] = dot
	return {color = function(c)
		ringSt.Color = c
		for _, p in ipairs(parts) do p.BackgroundColor3 = c end
	end}
end

local function iconGear(parent)
	local f = iconHolder(parent)
	local bars = {}
	for i, rot in ipairs({0, 45, 90, 135}) do
		local b = dotAt(f, 24, 5)
		b.Rotation = rot
		round(b, 1)
		bars[i] = b
	end
	local disc = dotAt(f, 17, 17)
	circle(disc)
	local hole = dotAt(f, 8, 8)
	circle(hole)
	return {color = function(c, bg)
		for _, b in ipairs(bars) do b.BackgroundColor3 = c end
		disc.BackgroundColor3 = c
		hole.BackgroundColor3 = bg or T.bar
	end}
end


local function iconUpdate(parent)
	local f = iconHolder(parent)
	local parts = {}
	local ring = dotAt(f, 24, 24)
	ring.BackgroundTransparency = 1
	circle(ring)
	local ringSt = stroke(ring, T.dim, 2)
	seg(f, 14, 20, 14, 8, 2.4, parts)
	seg(f, 14, 8, 9, 13, 2.4, parts)
	seg(f, 14, 8, 19, 13, 2.4, parts)
	return {color = function(c)
		ringSt.Color = c
		for _, p in ipairs(parts) do p.BackgroundColor3 = c end
	end}
end




local DW, DH = 720, 464
local tabs, tabList = {}, {}
local selectTab, setOpen, toggleMenu
local refit
local content, strip, stripLabel, title, crumb


local anchor = new("Frame", {Size = UDim2.fromOffset(0, 0), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), BackgroundTransparency = 1, Visible = false}, gui)
local fit = new("Frame", {Size = UDim2.fromOffset(DW, DH), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(0, 0), BackgroundTransparency = 1}, anchor)
local fitScale = new("UIScale", {Scale = 1}, fit)
local root = new("Frame", {Size = UDim2.fromScale(1, 1), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), BackgroundTransparency = 1}, fit)
local popScale = new("UIScale", {Scale = 1}, root)

refit = function()
	local cam = Workspace.CurrentCamera or Camera
	local vp = cam.ViewportSize
	local s = math.min(vp.X * 0.94 / DW, vp.Y * 0.92 / DH, 1.25) * (S.UiScale / 100)
	fitScale.Scale = math.max(s, 0.35)
end
refit()
connect(Camera:GetPropertyChangedSignal("ViewportSize"), refit)


local SIDE_W = 52
X.topH, X.gap = 58, 10
local side, top
do
	local shell = new("Frame", {Size = UDim2.fromScale(1, 1), BackgroundColor3 = T.bar, BorderSizePixel = 0, Active = true}, root)
	round(shell, 22)
	stroke(shell, T.accent, 1.5, 0.35)
	top = new("Frame", {Size = UDim2.new(1, 0, 0, X.topH), BackgroundTransparency = 1, BorderSizePixel = 0, Active = true}, root)
	side = new("Frame", {Size = UDim2.new(0, SIDE_W, 1, -(X.topH + X.gap)), Position = UDim2.fromOffset(X.gap, X.topH), BackgroundColor3 = T.rail, BorderSizePixel = 0, Active = true}, root)
	round(side, 16)
	stroke(side, T.line)

	
	new("TextLabel", {
		Size = UDim2.fromOffset(220, 24), Position = UDim2.fromOffset(68, 8), BackgroundTransparency = 1, Text = "NEVER HUB",
		Font = T.brand, TextSize = 18, TextColor3 = T.accent, TextXAlignment = Enum.TextXAlignment.Left,
	}, top)
	title = new("TextLabel", {
		Size = UDim2.fromOffset(220, 16), Position = UDim2.fromOffset(68, 32), BackgroundTransparency = 1, Text = "ESP",
		Font = Enum.Font.Gotham, TextSize = 12, TextColor3 = T.dim, TextXAlignment = Enum.TextXAlignment.Left,
	}, top)
	crumb = new("TextLabel", {
		Size = UDim2.fromOffset(110, 14), Position = UDim2.fromOffset(76, 33), BackgroundTransparency = 1, RichText = true, Visible = false,
		Text = "", Font = Enum.Font.Gotham, TextSize = 10, TextColor3 = T.text, TextXAlignment = Enum.TextXAlignment.Left,
	}, top)

	
	local minBtn = new("TextButton", {
		Size = UDim2.fromOffset(40, 34), AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -14, 0.5, 0),
		BackgroundColor3 = T.accent, BorderSizePixel = 0, Text = "", AutoButtonColor = false,
	}, top)
	round(minBtn, 10)
	local dash = new("Frame", {Size = UDim2.fromOffset(14, 3), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0}, minBtn)
	circle(dash)
	connect(minBtn.Activated, function() setOpen(false) end)
end

local tabHolder = new("ScrollingFrame", {
	Size = UDim2.new(1, 0, 1, -66), Position = UDim2.fromOffset(0, 10), BackgroundTransparency = 1, BorderSizePixel = 0,
	ScrollBarThickness = 0, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollingDirection = Enum.ScrollingDirection.Y,
}, side)
new("UIListLayout", {
	FillDirection = Enum.FillDirection.Vertical, Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder,
	HorizontalAlignment = Enum.HorizontalAlignment.Center, VerticalAlignment = Enum.VerticalAlignment.Top,
}, tabHolder)
local tabBottom = new("Frame", {Size = UDim2.fromOffset(40, 40), AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -8), BackgroundTransparency = 1}, side)

local function headshot()
	local ok, img = pcall(function()
		return Players:GetUserThumbnailAsync(LocalPlayer.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100)
	end)
	return ok and img or nil
end




local function loadImage(img, ids, fallback)
	task.spawn(function()
		local function waitLoaded(label, t)
			
			local status
			task.spawn(function()
				pcall(function()
					game:GetService("ContentProvider"):PreloadAsync({label}, function(_, st) status = st end)
				end)
			end)
			local t0 = os.clock()
			while label.Parent and os.clock() - t0 < t do
				if status == Enum.AssetFetchStatus.Success then return true end
				if status ~= nil and status ~= Enum.AssetFetchStatus.Success then return false end
				task.wait(0.1)
			end
			return label.Parent ~= nil and status == nil and label.IsLoaded
		end
		local tries = {}
		
		if ids[1] == LOGO_IDS[1] and typeof(isfile) == "function" and typeof(getcustomasset) == "function" then
			tries[#tries + 1] = function()
				local ok, has = pcall(isfile, "never_hub_logo.png")
				if not (ok and has) then return nil end
				local ok2, url = pcall(getcustomasset, "never_hub_logo.png")
				return ok2 and type(url) == "string" and url ~= "" and url or nil
			end
		end
		for _, id in ipairs(ids) do
			tries[#tries + 1] = function() return "rbxassetid://" .. id end
			tries[#tries + 1] = function() return "rbxthumb://type=Asset&id=" .. id .. "&w=420&h=420" end
			tries[#tries + 1] = function()
				local ok, url = pcall(function()
					local objs = game:GetObjects("rbxassetid://" .. id)
					local o = objs and objs[1]
					local d = o and ((o:IsA("Decal") or o:IsA("Texture")) and o or o:FindFirstChildWhichIsA("Decal", true))
					return d and d.Texture
				end)
				if ok and type(url) == "string" and url ~= "" then return url end
			end
		end
		
		for _, id in ipairs(ids) do
			tries[#tries + 1] = function()
				local req = (typeof(request) == "function" and request) or (typeof(http_request) == "function" and http_request)
					or (typeof(syn) == "table" and typeof(syn.request) == "function" and syn.request)
				local fn = (typeof(getcustomasset) == "function" and getcustomasset) or (typeof(getsynasset) == "function" and getsynasset)
				if not (req and fn and typeof(writefile) == "function") then return nil end
				local ok, res = pcall(req, {Url = "https://thumbnails.roblox.com/v1/assets?assetIds=" .. id .. "&size=420x420&format=Png&isCircular=false", Method = "GET"})
				if not ok or type(res) ~= "table" or res.StatusCode ~= 200 then return nil end
				local okj, d = pcall(function() return game:GetService("HttpService"):JSONDecode(res.Body) end)
				local e = okj and type(d) == "table" and type(d.data) == "table" and d.data[1]
				if type(e) ~= "table" or e.state ~= "Completed" or type(e.imageUrl) ~= "string" then
					X.imgLog = (X.imgLog or "") .. " thumb:" .. tostring(type(e) == "table" and e.state or "sem dados")
					return nil
				end
				local ok2, img = pcall(req, {Url = e.imageUrl, Method = "GET"})
				if not ok2 or type(img) ~= "table" or img.StatusCode ~= 200 or type(img.Body) ~= "string" then return nil end
				local file = "nh_logo_thumb_" .. id .. ".png"
				if not pcall(writefile, file, img.Body) then return nil end
				local ok3, url = pcall(fn, file)
				return ok3 and url or nil
			end
		end
		
		for _, id in ipairs(ids) do
			tries[#tries + 1] = function()
				local req = (typeof(request) == "function" and request) or (typeof(http_request) == "function" and http_request)
					or (typeof(syn) == "table" and typeof(syn.request) == "function" and syn.request)
				local fn = (typeof(getcustomasset) == "function" and getcustomasset) or (typeof(getsynasset) == "function" and getsynasset)
				if not (req and fn and typeof(writefile) == "function") then return nil end
				local cur = id
				for _ = 1, 2 do
					local ok, res = pcall(req, {Url = "https://assetdelivery.roblox.com/v1/asset/?id=" .. cur, Method = "GET"})
					if not ok or type(res) ~= "table" or res.StatusCode ~= 200 or type(res.Body) ~= "string" then return nil end
					local b = res.Body
					local ext = (b:sub(1, 8) == "PNG
\n\n" and "png") or (b:sub(1, 3) == "ÿØÿ" and "jpg") or nil
					if ext then
						local file = "nh_logo_" .. cur .. "." .. ext
						if not pcall(writefile, file, b) then return nil end
						local ok2, url = pcall(fn, file)
						return ok2 and url or nil
					end
					local nxt = b:match("id=(%d+)") or b:match("rbxassetid://(%d+)")
					if not nxt or nxt == cur then return nil end
					cur = nxt
				end
			end
		end
		
		local function pass(label, t)
			for _, try in ipairs(tries) do
				if not label.Parent or img:GetAttribute("NHEmbedded") then return true end
				local url = try()
				if url then
					label.Image = url
					if waitLoaded(label, t) then return true end
					X.imgLog = (X.imgLog or "") .. " [" .. tostring(url):sub(1, 40) .. " falhou]"
				else
					X.imgLog = (X.imgLog or "") .. " [sem url]"
				end
			end
			return false
		end
		if pass(img, 5) then return end
		if not (fallback and img.Parent) then return end
		if not img:GetAttribute("NHEmbedded") then img.Image = "" end 
		local f = fallback()
		if f and not img:GetAttribute("NHEmbedded") then img.Image = f end
		if img == X.logoImg then X.logoFallback = true end
		if X.imgNote then X.imgNote("Logo", "imagem " .. tostring(ids[1]) .. " não carregou:" .. (X.imgLog or "") .. " | mostrando sua foto") end
		for _ = 1, 4 do
			task.wait(8)
			if not img.Parent then return end
			local probe = new("ImageLabel", {Size = UDim2.fromOffset(2, 2), BackgroundTransparency = 1, ImageTransparency = 0.99}, img)
			local ok = pass(probe, 6)
			local url = probe.Image
			probe:Destroy()
			if ok and img.Parent and not img:GetAttribute("NHEmbedded") then
				img.Image = url
				if img == X.logoImg then X.logoFallback = false end
				if X.imgNote then X.imgNote("Logo", "carregou") end
				return
			end
		end
	end)
end


local logo = new("ImageLabel", {
	Size = UDim2.fromOffset(44, 44), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(36, X.topH / 2),
	BackgroundTransparency = 1, BorderSizePixel = 0, Image = "",
	ScaleType = S.LogoCrop and Enum.ScaleType.Crop or Enum.ScaleType.Fit,
}, top)
local logoCorner = round(logo, 12)
X.logoImg = logo

loadImage(logo, LOGO_IDS, headshot)


function X.layoutSide()
	local px = math.floor(44 * S.LogoSize / 100)
	logo.Size = UDim2.fromOffset(px, px)
	local sideH = DH - X.topH - X.gap
	tabHolder.Position = UDim2.fromOffset(0, 10)
	tabHolder.Size = UDim2.new(1, 0, 1, -66)
	local n = 0
	for _, t in ipairs(tabList) do if t.id ~= "set" then n += 1 end end
	if n > 0 then
		local tp = math.clamp(math.floor((sideH - 66) / n) - 4, 28, 36)
		for _, t in ipairs(tabList) do if t.id ~= "set" then t.btn.Size = UDim2.fromOffset(tp, tp) end end
	end
end
function X.applyLogo()
	logo.ScaleType = S.LogoCrop and Enum.ScaleType.Crop or Enum.ScaleType.Fit
end
X.layoutSide()


content = new("Frame", {Size = UDim2.new(1, -(X.gap * 3 + SIDE_W), 1, -(X.topH + X.gap)), Position = UDim2.fromOffset(X.gap * 2 + SIDE_W, X.topH), BackgroundTransparency = 1, BorderSizePixel = 0, Active = true}, root)


strip = new("Frame", {Size = UDim2.fromOffset(0, 0), BackgroundTransparency = 1, Visible = false}, content)
stripLabel = new("TextLabel", {Visible = false}, strip)


do
	local dragging, startIn, startPos = false, nil, nil
	for _, dragHandle in ipairs({top, side}) do connect(dragHandle.InputBegan, function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			dragging, startIn, startPos = true, i.Position, anchor.Position
			local c
			c = i.Changed:Connect(function()
				if i.UserInputState == Enum.UserInputState.End then dragging = false; c:Disconnect() end
			end)
		end
	end) end
	connect(UserInputService.InputChanged, function(i)
		if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
			local d = i.Position - startIn
			anchor.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
		end
	end)
end


local function newPage()
	local sf = new("ScrollingFrame", {
		Size = UDim2.new(1, 0, 1, 0), Position = UDim2.fromOffset(0, 0), BackgroundTransparency = 1, BorderSizePixel = 0,
		ScrollBarThickness = 2, ScrollBarImageColor3 = T.accent, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ScrollingDirection = Enum.ScrollingDirection.Y, ElasticBehavior = Enum.ElasticBehavior.Never, Visible = false,
	}, content)
	local cols = {}
	for i = 1, 2 do
		local c = new("Frame", {
			Size = UDim2.new(0.5, -4, 0, 0), Position = UDim2.new(i == 1 and 0 or 0.5, i == 1 and 0 or 4, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1,
		}, sf)
		new("UIListLayout", {Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder}, c)
		cols[i] = c
	end
	new("UIPadding", {PaddingBottom = UDim.new(0, 10), PaddingRight = UDim.new(0, 4)}, sf)
	return {sf = sf, L = cols[1], R = cols[2]}
end


function X.smartIcon(btn, id, drawnFn)
	local before = {}
	for _, c in ipairs(btn:GetChildren()) do before[c] = true end
	local drawn = drawnFn(btn)
	local holders = {}
	for _, c in ipairs(btn:GetChildren()) do
		if not before[c] then holders[#holders + 1] = c end
	end
	local emoji = new("TextLabel", {
		Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = X.emoji[id] or "?", Font = Enum.Font.GothamBold,
		TextSize = 22, TextColor3 = Color3.new(1, 1, 1), Visible = false,
	}, btn)
	local img = new("ImageLabel", {
		Size = UDim2.fromOffset(30, 30), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
		BackgroundTransparency = 1, Image = "", ScaleType = Enum.ScaleType.Fit, Visible = false,
	}, btn)
	local ic = {on = false}
	local function refresh()
		local has = X.tabIds[id] ~= nil
		for _, h in ipairs(holders) do h.Visible = (not has) and S.IconMode == "Draw" end
		emoji.Visible = (not has) and S.IconMode ~= "Draw"
		img.Visible = has
		emoji.TextTransparency = ic.on and 0 or 0.4
		img.ImageTransparency = ic.on and 0 or 0.4
		img.ImageColor3 = S.TintIcons and (ic.on and T.accent or T.dim) or Color3.new(1, 1, 1)
	end
	ic.refresh = refresh
	function ic.color(c, bg) drawn.color(c, bg) end
	function ic.setActive(v) ic.on = v; refresh() end
	function ic.setImage(v)
		X.tabIds[id] = v
		if v then loadImage(img, {v}) else img.Image = "" end
		refresh()
	end
	return ic
end
function X.refreshIcons()
	for _, t in ipairs(tabList) do t.icon.refresh() end
end
local function addTab(id, name, iconFn)
	local btn = new("TextButton", {
		Size = UDim2.fromOffset(36, 36), BackgroundColor3 = T.active, BackgroundTransparency = 1, Text = "", AutoButtonColor = false,
		LayoutOrder = #tabList + 1,
	}, id == "set" and tabBottom or tabHolder)
	round(btn, 14)
	local t = {id = id, name = name, btn = btn, icon = X.smartIcon(btn, id, iconFn), page = newPage()}
	t.mark = new("Frame", {Size = UDim2.fromOffset(3, 22), AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 7, 0.5, 0), BackgroundColor3 = T.accent, BorderSizePixel = 0, Visible = false}, btn)
	circle(t.mark)
	t.icon.color(T.dim, T.rail)
	t.icon.setActive(false)
	tabs[id] = t
	tabList[#tabList + 1] = t
	if X.tabIds[id] then t.icon.setImage(X.tabIds[id]) end
	connect(btn.Activated, function() selectTab(id) end)
	return t
end

selectTab = function(id)
	for _, t in ipairs(tabList) do
		local on = t.id == id
		t.btn.BackgroundTransparency = on and 0 or 1
		t.icon.color(on and T.accent or T.dim, on and T.active or T.rail)
		t.icon.setActive(on)
		t.page.sf.Visible = on
		t.mark.Visible = on
		if on then
			title.Text = t.name
			stripLabel.Text = t.name
			crumb.Text = "<font color=\"#0096FF\">Menu</font> > " .. t.name
		end
	end
end


do
	local b = new("TextButton", {
		Size = UDim2.fromOffset(56, 56), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.28, 0.2),
		BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, Text = "", AutoButtonColor = false, Visible = false,
	}, gui)
	squircle(b)
	stroke(b, T.accent, 2.5)
	local bImg = new("ImageLabel", {
		Size = UDim2.new(1, -14, 1, -14), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
		BackgroundTransparency = 1, Image = logo.Image, ScaleType = Enum.ScaleType.Fit,
	}, b)
	squircle(bImg, 0.25)
	connect(logo:GetPropertyChangedSignal("Image"), function() bImg.Image = logo.Image end)
	X.bubble = b

	local dragging, moved, startIn, startPos, cur = false, false, nil, nil, nil
	connect(b.InputBegan, function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			dragging, moved, startIn, startPos, cur = true, false, i.Position, b.Position, i
		end
	end)
	connect(UserInputService.InputChanged, function(i)
		if not dragging then return end
		local t = i.UserInputType
		if t ~= Enum.UserInputType.MouseMovement and t ~= Enum.UserInputType.Touch then return end
		if t == Enum.UserInputType.Touch and i ~= cur then return end
		local d = i.Position - startIn
		if not moved and d.Magnitude < 6 then return end
		moved = true
		b.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
	end)
	connect(UserInputService.InputEnded, function(i)
		if not dragging then return end
		local t = i.UserInputType
		if t == Enum.UserInputType.MouseButton1 or (t == Enum.UserInputType.Touch and i == cur) then
			dragging = false
			if not moved then setOpen(true) end
		end
	end)
end


local opened = false
setOpen = function(v)
	if v == opened then return end
	opened = v
	X.bubble.Visible = not v
	if v then
		anchor.Visible = true
		popScale.Scale = 0.88
		tween(popScale, 0.18, {Scale = 1})
	else
		tween(popScale, 0.12, {Scale = 0.88})
		task.delay(0.13, function() if not opened then anchor.Visible = false end end)
	end
end
toggleMenu = function() setOpen(not opened) end


local notifHolder = new("Frame", {
	Size = UDim2.fromOffset(210, 400), AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, -14, 1, -50),
	BackgroundTransparency = 1,
}, gui)
new("UIListLayout", {
	Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder,
	VerticalAlignment = Enum.VerticalAlignment.Bottom, HorizontalAlignment = Enum.HorizontalAlignment.Right,
}, notifHolder)
local notifN = 0
local function notify(titleText, subText)
	notifN += 1
	local kids = {}
	for _, c in ipairs(notifHolder:GetChildren()) do if c:IsA("Frame") then kids[#kids + 1] = c end end
	if #kids >= 4 then kids[1]:Destroy() end

	local wrap = new("Frame", {Size = UDim2.fromOffset(200, 54), BackgroundTransparency = 1, LayoutOrder = notifN}, notifHolder)
	local card = new("Frame", {
		Size = UDim2.fromScale(1, 1), Position = UDim2.fromOffset(230, 0), BackgroundColor3 = Color3.fromRGB(255, 255, 255), BorderSizePixel = 0,
	}, wrap)
	round(card, 16)
	local st = stroke(card, T.accent, 1.5)
	local barL = new("Frame", {Size = UDim2.new(0, 4, 1, -20), Position = UDim2.fromOffset(9, 10), BackgroundColor3 = T.accent, BorderSizePixel = 0}, card)
	circle(barL)
	new("TextLabel", {
		Size = UDim2.new(1, -34, 0, 18), Position = UDim2.fromOffset(24, 9), BackgroundTransparency = 1, Text = titleText,
		Font = Enum.Font.GothamBold, TextSize = 13, TextColor3 = T.text, TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
	}, card)
	new("TextLabel", {
		Size = UDim2.new(1, -34, 0, 14), Position = UDim2.fromOffset(24, 28), BackgroundTransparency = 1, Text = subText or "Ativado",
		Font = Enum.Font.Gotham, TextSize = 10, TextColor3 = T.accent, TextXAlignment = Enum.TextXAlignment.Left,
	}, card)
	
	local timer = new("Frame", {Size = UDim2.new(1, -24, 0, 2), Position = UDim2.new(0, 12, 1, -5), BackgroundColor3 = T.accent, BorderSizePixel = 0}, card)
	circle(timer)

	tween(card, 0.22, {Position = UDim2.fromOffset(0, 0)})
	pcall(function() TweenService:Create(timer, TweenInfo.new(3, Enum.EasingStyle.Linear), {Size = UDim2.new(0, 0, 0, 2)}):Play() end)
	task.delay(3, function()
		if not card.Parent then return end
		tween(card, 0.22, {Position = UDim2.fromOffset(230, 0)})
		task.wait(0.25)
		wrap:Destroy()
	end)
end

X.imgNote = notify




local function label(parent, text, size, pos, align, fs)
	return new("TextLabel", {
		Text = text, Size = size, Position = pos or UDim2.new(), BackgroundTransparency = 1, Font = Enum.Font.Gotham,
		TextSize = fs or 12, TextColor3 = T.text, TextXAlignment = align or Enum.TextXAlignment.Left,
	}, parent)
end


local function panel(col, name)
	local p = new("Frame", {Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundColor3 = T.panel, BorderSizePixel = 0, LayoutOrder = nextOrder(col)}, col)
	round(p, 16)
	stroke(p, T.line)
	new("UIListLayout", {Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder, HorizontalAlignment = Enum.HorizontalAlignment.Center}, p)
	new("UIPadding", {PaddingLeft = UDim.new(0, 14), PaddingRight = UDim.new(0, 14), PaddingBottom = UDim.new(0, 12)}, p)
	local head = new("Frame", {Size = UDim2.new(1, 0, 0, 36), BackgroundTransparency = 1, LayoutOrder = 0}, p)
	new("TextLabel", {
		Position = UDim2.fromOffset(0, 10), Size = UDim2.new(1, 0, 0, 18), BackgroundTransparency = 1, Text = name,
		Font = Enum.Font.GothamMedium, TextSize = 13, TextColor3 = T.text, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
	}, head)
	new("Frame", {Size = UDim2.new(1, 0, 0, 1), Position = UDim2.new(0, 0, 1, -4), BackgroundColor3 = T.accent, BorderSizePixel = 0}, head)
	return p
end


local function toggle(p, text, key, cb)
	local row = new("TextButton", {Size = UDim2.new(1, 0, 0, 30), BackgroundTransparency = 1, Text = "", AutoButtonColor = false, LayoutOrder = nextOrder(p)}, p)
	local track = new("Frame", {Size = UDim2.fromOffset(40, 22), AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0), BackgroundColor3 = T.off, BorderSizePixel = 0}, row)
	circle(track)
	local knob = new("Frame", {Size = UDim2.fromOffset(16, 16), AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 3, 0.5, 0), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0}, track)
	circle(knob)
	local lbl = label(row, text, UDim2.new(1, -50, 1, 0), UDim2.fromOffset(0, 0))
	lbl.TextWrapped = true
	local function paint(anim)
		local on = S[key] and true or false
		local col, pos = on and T.accent or T.off, UDim2.new(0, on and 21 or 3, 0.5, 0)
		if anim then
			tween(track, 0.12, {BackgroundColor3 = col})
			tween(knob, 0.12, {Position = pos})
		else
			track.BackgroundColor3, knob.Position = col, pos
		end
	end
	paint(false)
	connect(row.Activated, function()
		S[key] = not S[key]
		paint(true)
		if S[key] then notify(text, "Ativado") end
		if cb then cb(S[key]) end
	end)
end


local function slider(p, text, key, min, max, suffix, cb)
	local row = new("Frame", {Size = UDim2.new(1, 0, 0, 40), BackgroundTransparency = 1, LayoutOrder = nextOrder(p)}, p)
	label(row, text, UDim2.new(0.6, 0, 0, 16), UDim2.fromOffset(0, 3))
	local val = label(row, "", UDim2.new(0.4, 0, 0, 16), UDim2.new(0.6, 0, 0, 3), Enum.TextXAlignment.Right, 10)
	val.TextColor3 = T.accent
	local track = new("TextButton", {Text = "", AutoButtonColor = false, Size = UDim2.new(1, 0, 0, 20), Position = UDim2.fromOffset(0, 19), BackgroundTransparency = 1}, row)
	local bar = new("Frame", {Size = UDim2.new(1, 0, 0, 4), AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.fromScale(0, 0.5), BackgroundColor3 = T.off, BorderSizePixel = 0}, track)
	circle(bar)
	local fill = new("Frame", {Size = UDim2.fromScale(0, 1), BackgroundColor3 = T.accent, BorderSizePixel = 0}, bar)
	circle(fill)
	local knob = new("Frame", {Size = UDim2.fromOffset(14, 14), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0, 0.5), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0}, bar)
	circle(knob)
	stroke(knob, T.accent, 2, 0)

	local function render()
		local a = math.clamp((S[key] - min) / (max - min), 0, 1)
		fill.Size = UDim2.fromScale(a, 1)
		knob.Position = UDim2.fromScale(a, 0.5)
		val.Text = S[key] .. (suffix ~= "" and (" " .. suffix) or "")
	end
	render()
	local function update(x)
		local a = math.clamp((x - bar.AbsolutePosition.X) / math.max(bar.AbsoluteSize.X, 1), 0, 1)
		S[key] = math.floor(min + (max - min) * a + 0.5)
		render()
		if cb then cb(S[key]) end
	end
	local function lock(v)
		local sf = row:FindFirstAncestorOfClass("ScrollingFrame")
		if sf then sf.ScrollingEnabled = v end
	end
	
	local active, intent, startPos, cur = false, false, nil, nil
	local function release() active, intent, cur = false, false, nil; lock(true) end
	connect(track.InputBegan, function(i)
		local t = i.UserInputType
		if t == Enum.UserInputType.MouseButton1 then
			active, intent, cur = true, true, i
			lock(false)
			update(i.Position.X)
		elseif t == Enum.UserInputType.Touch then
			active, intent, startPos, cur = true, false, i.Position, i
		end
	end)
	connect(UserInputService.InputChanged, function(i)
		if not active then return end
		local t = i.UserInputType
		if t == Enum.UserInputType.Touch then
			if i ~= cur then return end
			if intent then
				update(i.Position.X)
			else
				local dx, dy = math.abs(i.Position.X - startPos.X), math.abs(i.Position.Y - startPos.Y)
				if dx > 8 and dx > dy then intent = true; lock(false); update(i.Position.X)
				elseif dy > 8 then release() end
			end
		elseif t == Enum.UserInputType.MouseMovement and intent then
			update(i.Position.X)
		end
	end)
	connect(UserInputService.InputEnded, function(i)
		if not active then return end
		local t = i.UserInputType
		if t == Enum.UserInputType.Touch and i == cur then
			if not intent then update(i.Position.X) end
			release()
		elseif t == Enum.UserInputType.MouseButton1 then
			release()
		end
	end)
end


local function cycle(p, text, key, options, cb)
	local row = new("TextButton", {Size = UDim2.new(1, 0, 0, 26), BackgroundTransparency = 1, Text = "", AutoButtonColor = false, LayoutOrder = nextOrder(p)}, p)
	label(row, text, UDim2.new(0.5, 0, 1, 0))
	local val = label(row, "", UDim2.new(0.5, -16, 1, 0), UDim2.new(0.5, 0, 0, 0), Enum.TextXAlignment.Right, 11)
	val.TextColor3, val.Font = T.text, Enum.Font.GothamMedium
	new("TextLabel", {
		Size = UDim2.fromOffset(12, 26), AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 0, 0, 0), BackgroundTransparency = 1,
		Text = "â¼", Font = Enum.Font.Gotham, TextSize = 8, TextColor3 = T.accent,
	}, row)
	local function show()
		for _, o in ipairs(options) do
			if o[2] == S[key] then val.Text = o[1] end
		end
	end
	show()
	connect(row.Activated, function()
		local idx = 1
		for n, o in ipairs(options) do if o[2] == S[key] then idx = n end end
		S[key] = options[idx % #options + 1][2]
		show()
		if cb then cb(S[key]) end
	end)
end


local function colorRow(p, text, key)
	local row = new("TextButton", {Size = UDim2.new(1, 0, 0, 24), BackgroundTransparency = 1, Text = "", AutoButtonColor = false, LayoutOrder = nextOrder(p)}, p)
	label(row, text, UDim2.new(1, -30, 1, 0))
	local sw = new("Frame", {Size = UDim2.fromOffset(14, 14), AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0), BackgroundColor3 = P[S[key]], BorderSizePixel = 0}, row)
	circle(sw)
	stroke(sw, T.line, 1)
	connect(row.Activated, function()
		S[key] = S[key] % #P + 1
		sw.BackgroundColor3 = P[S[key]]
	end)
end


local function button(p, text, fn)
	local base, hover, press = T.accent, Color3.fromRGB(64, 176, 255), Color3.fromRGB(0, 120, 214)
	local mouseHover = UserInputService.MouseEnabled
	local b = new("TextButton", {
		Size = UDim2.new(1, 0, 0, 32), BackgroundColor3 = base, BorderSizePixel = 0, Text = text,
		Font = Enum.Font.GothamBold, TextSize = 12, TextColor3 = Color3.new(1, 1, 1), AutoButtonColor = false, LayoutOrder = nextOrder(p),
	}, p)
	round(b, 8)
	stroke(b, Color3.fromRGB(170, 215, 255), 1, 0.7)
	local sc = new("UIScale", {Scale = 1}, b)
	local over = false
	local function rest() tween(b, 0.12, {BackgroundColor3 = (mouseHover and over) and hover or base}); tween(sc, 0.12, {Scale = 1}) end
	connect(b.MouseEnter, function() over = true; if mouseHover then tween(b, 0.12, {BackgroundColor3 = hover}) end end)
	connect(b.MouseLeave, function() over = false; rest() end)
	connect(b.MouseButton1Down, function() tween(b, 0.07, {BackgroundColor3 = press}); tween(sc, 0.07, {Scale = 0.97}) end)
	connect(b.MouseButton1Up, rest)
	connect(b.Activated, function() fn(b) end)
	return b
end


local function choice(p, text, key, options, cb)
	local box = new("Frame", {Size = UDim2.new(1, 0, 0, 50), BackgroundTransparency = 1, LayoutOrder = nextOrder(p)}, p)
	label(box, text, UDim2.new(1, 0, 0, 16), UDim2.fromOffset(0, 2))
	local holder = new("Frame", {Size = UDim2.new(1, 0, 0, 26), Position = UDim2.fromOffset(0, 21), BackgroundTransparency = 1}, box)
	new("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder}, holder)
	local n, btns = #options, {}
	local function paint()
		for _, b in ipairs(btns) do
			local on = S[key] == b.value
			b.btn.BackgroundColor3 = on and T.accent or T.off
			b.btn.TextColor3 = on and Color3.new(1, 1, 1) or T.dim
		end
	end
	for i, o in ipairs(options) do
		local btn = new("TextButton", {
			Size = UDim2.new(1 / n, -4 * (n - 1) / n, 1, 0), BackgroundColor3 = T.off, BorderSizePixel = 0, Text = o[1],
			Font = Enum.Font.GothamMedium, TextSize = 11, AutoButtonColor = false, LayoutOrder = i,
		}, holder)
		round(btn, 8)
		btns[i] = {btn = btn, value = o[2]}
		connect(btn.Activated, function()
			S[key] = o[2]
			paint()
			notify(text, o[1])
			if cb then cb(S[key]) end
		end)
	end
	paint()
end


local function input(p, text, initial, cb)
	local row = new("Frame", {Size = UDim2.new(1, 0, 0, 28), BackgroundTransparency = 1, LayoutOrder = nextOrder(p)}, p)
	label(row, text, UDim2.new(0.45, 0, 1, 0))
	local box = new("TextBox", {
		Size = UDim2.new(0.55, 0, 0, 24), AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0),
		BackgroundColor3 = T.off, BorderSizePixel = 0, Text = initial or "", PlaceholderText = "ID da imagem", PlaceholderColor3 = T.dim,
		TextColor3 = T.text, Font = Enum.Font.Gotham, TextSize = 11, ClearTextOnFocus = false, TextTruncate = Enum.TextTruncate.AtEnd,
	}, row)
	round(box, 6)
	stroke(box, T.line)
	connect(box.FocusLost, function() cb(box.Text, box) end)
end




local targets, npcCache, lastNpc = {}, {}, 0

local function resolve(model)
	local hum = model:FindFirstChildOfClass("Humanoid")
	if not hum then return end
	local root = model:FindFirstChild("HumanoidRootPart") or model.PrimaryPart or model:FindFirstChild("UpperTorso") or model:FindFirstChild("Torso")
	if not root then return end
	local head = model:FindFirstChild("Head") or root
	return hum, root, head
end

local function sameTeam(plr)
	return plr ~= nil and LocalPlayer.Team ~= nil and plr.Team == LocalPlayer.Team
end

local function scanTargets()
	local list, n = {}, 0
	for _, plr in ipairs(Players:GetPlayers()) do
		local ch = plr.Character
		if plr ~= LocalPlayer and ch then
			local hum, root, head = resolve(ch)
			if hum then n += 1; list[n] = {model = ch, hum = hum, root = root, head = head, plr = plr} end
		end
	end
	if S.Npcs or S.AimNpcs then
		if os.clock() - lastNpc > 3 then
			lastNpc = os.clock()
			npcCache = {}
			for _, d in ipairs(Workspace:GetDescendants()) do
				if d:IsA("Humanoid") then
					local m = d.Parent
					if m and m:IsA("Model") and m ~= LocalPlayer.Character and not Players:GetPlayerFromCharacter(m) then
						local hum, root, head = resolve(m)
						if hum then npcCache[#npcCache + 1] = {model = m, hum = hum, root = root, head = head, npc = true} end
					end
				end
			end
		end
		for _, t in ipairs(npcCache) do
			if t.model.Parent and t.root.Parent then n += 1; list[n] = t end
		end
	end
	targets = list
end

local rayParams = RaycastParams.new()
rayParams.FilterType = Enum.RaycastFilterType.Exclude
local function clearLOS(cam, part, model)
	local ignore = {model}
	if LocalPlayer.Character then ignore[2] = LocalPlayer.Character end
	rayParams.FilterDescendantsInstances = ignore
	local origin = cam.CFrame.Position
	return Workspace:Raycast(origin, part.Position - origin, rayParams) == nil
end




local btnOn = false
local aimBtn = new("TextButton", {
	Size = UDim2.fromOffset(58, 58), AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -24, 0.5, 40), BackgroundColor3 = Color3.new(0, 0, 0),
	Text = "AIM", Font = Enum.Font.GothamBold, TextSize = 14, TextColor3 = Color3.new(1, 1, 1), AutoButtonColor = false, Visible = false,
}, gui)
round(aimBtn, 16)
local aimBtnStroke = stroke(aimBtn, T.accent, 2)
connect(aimBtn.Activated, function()
	btnOn = not btnOn
	aimBtn.BackgroundColor3 = btnOn and T.accent or Color3.new(0, 0, 0)
end)

local fovFrame = new("Frame", {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), BackgroundColor3 = T.accent, BackgroundTransparency = 1, BorderSizePixel = 0, Visible = false}, espGui)
circle(fovFrame)
local fovStroke = stroke(fovFrame, T.accent, 1.5)
local targetDot = new("Frame", {Size = UDim2.fromOffset(10, 10), AnchorPoint = Vector2.new(0.5, 0.5), BackgroundColor3 = T.accent, BorderSizePixel = 0, Visible = false}, espGui)
circle(targetDot)
stroke(targetDot, Color3.new(0, 0, 0), 1)


local function bonePart(t, name)
	local m = t.model
	if name == "Head" then return t.head
	elseif name == "Chest" then return m:FindFirstChild("UpperTorso") or m:FindFirstChild("Torso") or t.root
	elseif name == "Pelvis" then return m:FindFirstChild("LowerTorso") or m:FindFirstChild("Torso") or t.root end
	return t.root
end

local function bonePartsFor(t, mode)
	local out = {}
	for _, n in ipairs(X.logicalBones(mode)) do out[#out + 1] = {part = bonePart(t, n), name = n} end
	return out
end
local function partsFor(t)
	local out = {}
	for _, bp in ipairs(bonePartsFor(t, S.Bone)) do out[#out + 1] = bp.part end
	return out
end

local lockT, lockPart = nil, nil

local function validLock(cam)
	if not (lockT and lockPart and lockPart.Parent and (not S.IgnoreDead or lockT.hum.Health > 0)) then return false end
	if lockT.plr and S.TeamCheck and sameTeam(lockT.plr) then return false end
	local _, on = cam:WorldToViewportPoint(lockPart.Position)
	if not on then return false end
	if (lockT.root.Position - cam.CFrame.Position).Magnitude > S.AimDist then return false end
	if S.WallCheck and not clearLOS(cam, lockPart, lockT.model) then return false end
	return true
end

local function pickTarget(cam, center)
	local best, bestPart, bestD
	local origin = cam.CFrame.Position
	for _, t in ipairs(targets) do
		if t.root.Parent and (not S.IgnoreDead or t.hum.Health > 0) and (not t.npc or S.AimNpcs) and not (t.plr and S.TeamCheck and sameTeam(t.plr)) then
			if (t.root.Position - origin).Magnitude <= S.AimDist then
				for _, part in ipairs(partsFor(t)) do
					local sp, on = cam:WorldToViewportPoint(part.Position)
					if on then
						local d = (Vector2.new(sp.X, sp.Y) - center).Magnitude
						if d <= S.FovSize and (not bestD or d < bestD) then
							if not S.WallCheck or clearLOS(cam, part, t.model) then
								best, bestPart, bestD = t, part, d
							end
						end
					end
				end
			end
		end
	end
	return best, bestPart
end

local function aimActive()
	if not S.Aim then return false end
	if S.Mode == "Auto" then return true end
	if S.Mode == "RMB" then return UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) end
	return btnOn
end

local function aimStep(dt)
	local cam = Workspace.CurrentCamera
	if not cam then return end
	Camera = cam
	local vp = cam.ViewportSize
	local center = Vector2.new(vp.X / 2, vp.Y / 2)

	
	fovFrame.Visible = S.Aim and S.ShowFov
	fovFrame.Size = UDim2.fromOffset(S.FovSize * 2, S.FovSize * 2)
	fovFrame.BackgroundTransparency = S.FovFill and 0.85 or 1
	fovFrame.BackgroundColor3 = P[S.FovColor]
	fovStroke.Color = P[S.FovColor]
	aimBtn.Visible = S.Aim and S.Mode == "Button"

	if not aimActive() then
		lockT, lockPart = nil, nil
		targetDot.Visible = false
		return
	end

	if not (S.Sticky and validLock(cam)) then
		lockT, lockPart = pickTarget(cam, center)
	end
	if not (lockT and lockPart) then targetDot.Visible = false return end

	local pos = lockPart.Position + lockT.root.AssemblyLinearVelocity * (S.Predict / 1000)
	local cf = cam.CFrame
	local goal = CFrame.lookAt(cf.Position, pos)
	local k = math.clamp(S.Smooth, 0, 95) / 100
	local a = 1 - k ^ (dt * 60)
	cam.CFrame = cf:Lerp(goal, math.clamp(a, 0, 1))

	if S.ShowTarget then
		local sp, on = cam:WorldToViewportPoint(pos)
		targetDot.Visible = on
		targetDot.Position = UDim2.fromOffset(sp.X, sp.Y)
	else
		targetDot.Visible = false
	end
end




local R15 = {
	{"Head", "UpperTorso"}, {"UpperTorso", "LowerTorso"},
	{"UpperTorso", "LeftUpperArm"}, {"LeftUpperArm", "LeftLowerArm"}, {"LeftLowerArm", "LeftHand"},
	{"UpperTorso", "RightUpperArm"}, {"RightUpperArm", "RightLowerArm"}, {"RightLowerArm", "RightHand"},
	{"LowerTorso", "LeftUpperLeg"}, {"LeftUpperLeg", "LeftLowerLeg"}, {"LeftLowerLeg", "LeftFoot"},
	{"LowerTorso", "RightUpperLeg"}, {"RightUpperLeg", "RightLowerLeg"}, {"RightLowerLeg", "RightFoot"},
}
local R6 = {{"Head", "Torso"}, {"Torso", "Left Arm"}, {"Torso", "Right Arm"}, {"Torso", "Left Leg"}, {"Torso", "Right Leg"}}

local EDGES3D = {{1, 2}, {3, 4}, {5, 6}, {7, 8}, {1, 3}, {2, 4}, {5, 7}, {6, 8}, {1, 5}, {2, 6}, {3, 7}, {4, 8}}

local espObjs = {}
local frameId = 0

local function mk(class, props) return new(class, props, espGui) end


function X.line(z)
	local f = mk("Frame", {AnchorPoint = Vector2.new(0.5, 0.5), BorderSizePixel = 0, Visible = false, ZIndex = z or 3})
	circle(f)
	return f
end
function X.dot(z)
	local f = mk("Frame", {AnchorPoint = Vector2.new(0.5, 0.5), BorderSizePixel = 0, Visible = false, ZIndex = z or 4})
	circle(f)
	return f
end

local function newObj()
	local o = {all = {}, bones = {}, bonesO = {}, joints = {}, e3 = {}, e3O = {}, corner = {}, cornerO = {}, visT = 0, vis = true, pairsT = 0}
	local function add(f) o.all[#o.all + 1] = f; return f end
	o.fill = add(mk("Frame", {BorderSizePixel = 0, Visible = false, ZIndex = 1}))
	o.boxO = add(mk("Frame", {BackgroundTransparency = 1, BorderSizePixel = 0, Visible = false, ZIndex = 2}))
	o.boxOStroke = new("UIStroke", {Thickness = 3.5, Color = Color3.new(0, 0, 0), Transparency = 0.3}, o.boxO)
	o.box = add(mk("Frame", {BackgroundTransparency = 1, BorderSizePixel = 0, Visible = false, ZIndex = 3}))
	o.boxStroke = new("UIStroke", {Thickness = 1.5}, o.box)
	for i = 1, 8 do
		o.cornerO[i] = add(mk("Frame", {BackgroundColor3 = Color3.new(0, 0, 0), BorderSizePixel = 0, Visible = false, ZIndex = 2}))
		o.corner[i] = add(mk("Frame", {BorderSizePixel = 0, Visible = false, ZIndex = 3}))
	end
	local function txt(anchorY)
		return add(mk("TextLabel", {
			BackgroundTransparency = 1, Size = UDim2.fromOffset(200, 14), AnchorPoint = Vector2.new(0.5, anchorY), Font = Enum.Font.GothamBold,
			TextSize = 12, TextColor3 = Color3.new(1, 1, 1), TextStrokeTransparency = 0.4, TextYAlignment = anchorY == 0 and Enum.TextYAlignment.Top or Enum.TextYAlignment.Bottom,
			Visible = false, ZIndex = 5,
		}))
	end
	o.name = txt(1)
	o.info = txt(0)
	o.hpBg = add(mk("Frame", {BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 0.3, BorderSizePixel = 0, Visible = false, ZIndex = 3}))
	o.hp = new("Frame", {AnchorPoint = Vector2.new(0, 1), Position = UDim2.fromScale(0, 1), Size = UDim2.fromScale(1, 1), BorderSizePixel = 0}, o.hpBg)
	o.line = add(X.line(2))
	o.look = add(X.line(3))
	o.dot = add(mk("Frame", {AnchorPoint = Vector2.new(0.5, 0.5), BackgroundTransparency = 1, BorderSizePixel = 0, Visible = false, ZIndex = 4}))
	circle(o.dot)
	o.dotStroke = new("UIStroke", {Thickness = 1.5}, o.dot)
	o.headC = add(mk("Frame", {AnchorPoint = Vector2.new(0.5, 0.5), BackgroundTransparency = 1, BorderSizePixel = 0, Visible = false, ZIndex = 4}))
	circle(o.headC)
	o.headCStroke = new("UIStroke", {Thickness = 2}, o.headC)
	function o.destroy()
		for _, l in ipairs({o.all, o.bones, o.bonesO, o.joints}) do
			for _, f in ipairs(l) do f:Destroy() end
		end
		if o.hl then o.hl:Destroy() end
	end
	return o
end

local function hideObj(o)
	if not o.shown then return end
	o.shown = false
	for _, l in ipairs({o.all, o.bones, o.bonesO, o.joints}) do
		for i = 1, #l do l[i].Visible = false end
	end
	if o.hl then o.hl.Adornee = nil end
end

local function place(f, x, y, w, h, col)
	f.Position = UDim2.fromOffset(x, y)
	f.Size = UDim2.fromOffset(w, h)
	f.BackgroundColor3 = col
	f.Visible = true
end

local function setLine(f, a, b, th, col)
	local d = b - a
	f.Size = UDim2.fromOffset(d.Magnitude, th)
	f.Position = UDim2.fromOffset((a.X + b.X) / 2, (a.Y + b.Y) / 2)
	f.Rotation = math.deg(math.atan2(d.Y, d.X))
	f.BackgroundColor3 = col
	f.Visible = true
end

local function hpColor(v)
	local lo, mid, hi = Color3.fromRGB(255, 60, 60), Color3.fromRGB(255, 205, 60), Color3.fromRGB(70, 255, 100)
	if v > 0.5 then return mid:Lerp(hi, (v - 0.5) * 2) end
	return lo:Lerp(mid, v * 2)
end

local function anyEsp()
	return S.Box or S.Box3D or S.Name or S.Weapon or S.Dist or S.UserId or S.HpText or S.Lines or S.Skeleton
		or S.HeadDot or S.HealthBar or S.LookLine or S.Chams
end

local function drawTarget(t, cam, vp, now)
	local o = espObjs[t.model]
	if not o then o = newObj(); espObjs[t.model] = o end
	local hum, root, head = t.hum, t.root, t.head

	if (S.IgnoreDead and hum.Health <= 0) or not root.Parent then hideObj(o) return end
	if not S.ShowTeam and t.plr and sameTeam(t.plr) then hideObj(o) return end
	local camPos = cam.CFrame.Position
	local dist = (root.Position - camPos).Magnitude
	if dist > S.MaxDist then hideObj(o) return end

	local topP = cam:WorldToViewportPoint(head.Position + Vector3.new(0, head.Size.Y / 2 + 0.15, 0))
	local botP = cam:WorldToViewportPoint(root.Position - Vector3.new(0, 3, 0))
	if topP.Z <= 0 or botP.Z <= 0 then hideObj(o) return end

	if S.OnlyVisible or S.VisColor then
		if now - o.visT > 0.12 then o.visT = now; o.vis = clearLOS(cam, head, t.model) end
		if S.OnlyVisible and not o.vis then hideObj(o) return end
	end

	o.shown = true
	o.seen = frameId
	local h = math.max(math.abs(botP.Y - topP.Y), 8)
	local w = h * 0.55
	local cx = (topP.X + botP.X) / 2
	local x, y = cx - w / 2, topP.Y
	local pct = math.clamp(hum.Health / math.max(hum.MaxHealth, 1), 0, 1)
	local black = Color3.new(0, 0, 0)

	
	local isSa = S.Silent and S.SaMark and X.saT == t
	local col
	if isSa then col = P[S.SaColor]
	elseif S.HpColorBox then col = hpColor(pct)
	elseif S.VisColor then col = o.vis and P[S.VisCol] or P[S.HidCol]
	elseif S.TeamColor and t.plr and t.plr.Team then col = t.plr.TeamColor.Color
	else col = P[S.BoxColor] end
	local scol = (isSa or S.VisColor) and col or P[S.SkelColor]

	
	o.fill.Visible = S.Box and S.BoxFill
	if o.fill.Visible then
		place(o.fill, x, y, w, h, col)
		o.fill.BackgroundTransparency = 0.82
	end
	local full = S.Box and not S.BoxCorner
	o.box.Visible = full
	o.boxO.Visible = full and S.BoxOutline
	if full then
		o.box.Position, o.box.Size = UDim2.fromOffset(x, y), UDim2.fromOffset(w, h)
		o.boxStroke.Color = col
		o.boxStroke.Thickness = S.BoxThick
		if o.boxO.Visible then
			o.boxO.Position, o.boxO.Size = o.box.Position, o.box.Size
			o.boxOStroke.Thickness = S.BoxThick + 2
		end
	end
	if S.Box and S.BoxCorner then
		local L, th = math.max(math.min(w, h) * 0.28, 5), math.max(S.BoxThick, 2)
		for i, r in ipairs(X.cornerRects(x, y, w, h, L, th)) do
			place(o.corner[i], r[1], r[2], r[3], r[4], col)
			if S.BoxOutline then
				place(o.cornerO[i], r[1] - 1, r[2] - 1, r[3] + 2, r[4] + 2, black)
				o.cornerO[i].BackgroundTransparency = 0.3
			else
				o.cornerO[i].Visible = false
			end
		end
	else
		for i = 1, 8 do o.corner[i].Visible = false; o.cornerO[i].Visible = false end
	end

	
	if S.Box3D then
		if #o.e3 == 0 then
			for i = 1, 12 do
				local fo, f = X.line(2), X.line(3)
				o.e3O[i], o.e3[i] = fo, f
				o.all[#o.all + 1] = fo
				o.all[#o.all + 1] = f
			end
		end
		local topY = head.Position.Y + head.Size.Y / 2 + 0.15
		local botY = root.Position.Y - 3
		local _, yaw = root.CFrame:ToOrientation()
		local base = CFrame.new(root.Position.X, (topY + botY) / 2, root.Position.Z) * CFrame.Angles(0, yaw, 0)
		local hh = (topY - botY) / 2
		local pts = {}
		for i = 0, 7 do
			local sx = (i % 2 == 0) and -2 or 2
			local sy = (math.floor(i / 2) % 2 == 0) and -hh or hh
			local sz = (math.floor(i / 4) % 2 == 0) and -1.1 or 1.1
			pts[i + 1] = cam:WorldToViewportPoint(base:PointToWorldSpace(Vector3.new(sx, sy, sz)))
		end
		for i, e in ipairs(EDGES3D) do
			local a, b = pts[e[1]], pts[e[2]]
			if a.Z > 0 and b.Z > 0 then
				local A, B = Vector2.new(a.X, a.Y), Vector2.new(b.X, b.Y)
				if S.BoxOutline then
					setLine(o.e3O[i], A, B, S.BoxThick + 2, black)
					o.e3O[i].BackgroundTransparency = 0.35
				else
					o.e3O[i].Visible = false
				end
				setLine(o.e3[i], A, B, S.BoxThick, col)
			else
				o.e3O[i].Visible = false
				o.e3[i].Visible = false
			end
		end
	else
		for i = 1, #o.e3 do o.e3[i].Visible = false; o.e3O[i].Visible = false end
	end

	
	o.name.Visible = S.Name
	if S.Name then
		o.name.TextSize = S.TextSize
		o.name.Size = UDim2.fromOffset(200, S.TextSize + 2)
		o.name.Text = t.plr and t.plr.DisplayName or t.model.Name
		o.name.TextColor3 = col
		o.name.Position = UDim2.fromOffset(cx, y - 2)
	end
	local lines = {}
	if S.Weapon then
		local tool = t.model:FindFirstChildOfClass("Tool")
		if tool then lines[#lines + 1] = tool.Name end
	end
	if S.Dist then lines[#lines + 1] = math.floor(dist) .. " m" end
	if S.UserId and t.plr then lines[#lines + 1] = "ID: " .. t.plr.UserId end
	if S.HpText then lines[#lines + 1] = "Vida: " .. math.floor(hum.Health + 0.5) .. "/" .. math.floor(hum.MaxHealth + 0.5) end
	o.info.Visible = #lines > 0
	if #lines > 0 then
		o.info.TextSize = S.TextSize
		o.info.Text = table.concat(lines, "\n")
		o.info.Size = UDim2.fromOffset(200, (S.TextSize + 1) * #lines)
		o.info.Position = UDim2.fromOffset(cx, y + h + 2)
	end

	
	o.hpBg.Visible = S.HealthBar
	if S.HealthBar then
		o.hpBg.Position, o.hpBg.Size = UDim2.fromOffset(x - 6, y), UDim2.fromOffset(3, h)
		o.hp.Size = UDim2.fromScale(1, pct)
		o.hp.BackgroundColor3 = hpColor(pct)
	end

	
	if S.Lines then
		local from = (S.TracerFrom == "Center" and Vector2.new(vp.X / 2, vp.Y / 2))
			or (S.TracerFrom == "Top" and Vector2.new(vp.X / 2, 0)) or Vector2.new(vp.X / 2, vp.Y)
		setLine(o.line, from, Vector2.new(cx, y + h), 1.5, col)
	else
		o.line.Visible = false
	end

	
	if S.LookLine then
		local p1 = cam:WorldToViewportPoint(head.Position)
		local p2 = cam:WorldToViewportPoint(head.Position + head.CFrame.LookVector * 5)
		if p1.Z > 0 and p2.Z > 0 then
			setLine(o.look, Vector2.new(p1.X, p1.Y), Vector2.new(p2.X, p2.Y), 2, col)
		else
			o.look.Visible = false
		end
	else
		o.look.Visible = false
	end

	
	o.dot.Visible = S.HeadDot
	if S.HeadDot then
		local hp2 = cam:WorldToViewportPoint(head.Position)
		if hp2.Z > 0 then
			local s = math.clamp(h / 6, 4, 40)
			o.dot.Size = UDim2.fromOffset(s, s)
			o.dot.Position = UDim2.fromOffset(hp2.X, hp2.Y)
			o.dotStroke.Color = col
		else
			o.dot.Visible = false
		end
	end

	
	local used = 0
	local th = S.SkelThick
	if S.Skeleton then
		if not o.pairs or now - o.pairsT > 1 then
			o.pairsT = now
			o.pairs = {}
			local list = t.model:FindFirstChild("UpperTorso") and R15 or R6
			for _, pair in ipairs(list) do
				local a, b = t.model:FindFirstChild(pair[1]), t.model:FindFirstChild(pair[2])
				if a and b then o.pairs[#o.pairs + 1] = {a, b} end
			end
		end
		for _, pr in ipairs(o.pairs) do
			local a, b = pr[1], pr[2]
			if a.Parent and b.Parent then
				local pa, pb = cam:WorldToViewportPoint(a.Position), cam:WorldToViewportPoint(b.Position)
				if pa.Z > 0 and pb.Z > 0 then
					used += 1
					if not o.bones[used] then
						o.bonesO[used], o.bones[used], o.joints[used] = X.line(2), X.line(3), X.dot(4)
					end
					local A, B = Vector2.new(pa.X, pa.Y), Vector2.new(pb.X, pb.Y)
					if S.SkelOutline then
						setLine(o.bonesO[used], A, B, th + 2, black)
						o.bonesO[used].BackgroundTransparency = 0.35
					else
						o.bonesO[used].Visible = false
					end
					setLine(o.bones[used], A, B, th, scol)
					local j = o.joints[used]
					j.Visible = S.SkelJoints
					if S.SkelJoints then
						j.Size = UDim2.fromOffset(th + 3, th + 3)
						j.Position = UDim2.fromOffset(B.X, B.Y)
						j.BackgroundColor3 = scol
					end
				end
			end
		end
	end
	for i = used + 1, #o.bones do
		o.bones[i].Visible = false
		o.bonesO[i].Visible = false
		o.joints[i].Visible = false
	end
	o.headC.Visible = false
	if S.Skeleton and S.SkelHead then
		local hs = head.Size.Y / 2
		local c0 = cam:WorldToViewportPoint(head.Position)
		local p1 = cam:WorldToViewportPoint(head.Position + Vector3.new(0, hs, 0))
		local p2 = cam:WorldToViewportPoint(head.Position - Vector3.new(0, hs, 0))
		if c0.Z > 0 and p1.Z > 0 and p2.Z > 0 then
			local d = math.max(math.abs(p1.Y - p2.Y), 6)
			o.headC.Size = UDim2.fromOffset(d, d)
			o.headC.Position = UDim2.fromOffset(c0.X, c0.Y)
			o.headCStroke.Color = scol
			o.headCStroke.Thickness = th
			o.headC.Visible = true
		end
	end

	
	if S.Chams and X.hlCount < 28 then
		X.hlCount += 1
		local hl = o.hl
		if not hl then
			hl = Instance.new("Highlight")
			hl.Parent = espGui
			o.hl = hl
		end
		hl.Adornee = t.model
		hl.Enabled = true
		hl.FillColor = P[S.ChamsFill]
		hl.OutlineColor = P[S.ChamsOut]
		hl.FillTransparency = S.ChamsT / 100
		hl.OutlineTransparency = 0
		hl.DepthMode = S.ChamsThrough and Enum.HighlightDepthMode.AlwaysOnTop or Enum.HighlightDepthMode.Occluded
	elseif o.hl then
		o.hl.Adornee = nil
	end
end


X.rdots, X.arrows = {}, {}
do
	X.radar = new("Frame", {
		Size = UDim2.fromOffset(130, 130), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0, 90, 0.4, 0),
		BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 0.4, BorderSizePixel = 0, Visible = false, ZIndex = 1,
	}, espGui)
	circle(X.radar)
	stroke(X.radar, T.accent, 1.5, 0.2)
	new("Frame", {Size = UDim2.new(1, 0, 0, 1), AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.fromScale(0, 0.5), BackgroundColor3 = T.dim, BackgroundTransparency = 0.6, BorderSizePixel = 0}, X.radar)
	new("Frame", {Size = UDim2.new(0, 1, 1, 0), AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.fromScale(0.5, 0), BackgroundColor3 = T.dim, BackgroundTransparency = 0.6, BorderSizePixel = 0}, X.radar)
	local me = new("Frame", {Size = UDim2.fromOffset(7, 7), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), BackgroundColor3 = T.accent, BorderSizePixel = 0, ZIndex = 4}, X.radar)
	circle(me)
	X.countLbl = new("TextLabel", {
		Size = UDim2.fromOffset(240, 16), AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 22), BackgroundTransparency = 1,
		Font = Enum.Font.GothamBold, TextSize = 12, TextColor3 = Color3.new(1, 1, 1), TextStrokeTransparency = 0.5, Visible = false, Text = "", ZIndex = 5,
	}, espGui)
end

function X.extraStep(cam)
	local vp = cam.ViewportSize
	local cf = cam.CFrame
	local pos, look = cf.Position, cf.LookVector
	local rad = S.RadarSize / 2
	X.radar.Visible = S.Radar
	if S.Radar then
		X.radar.Size = UDim2.fromOffset(S.RadarSize, S.RadarSize)
		X.radar.Position = S.RadarSide == "Right" and UDim2.new(1, -(rad + 16), 0.4, 0) or UDim2.new(0, rad + 16, 0.4, 0)
	end
	X.frame = (X.frame or 0) + 1
	local count = 0
	for _, t in ipairs(targets) do
		if (not t.npc or S.Npcs) and t.root.Parent and not (S.IgnoreDead and t.hum.Health <= 0)
			and not (not S.ShowTeam and t.plr and sameTeam(t.plr)) then
			local rp = t.root.Position
			local d = (rp - pos).Magnitude
			if d <= S.MaxDist then count += 1 end
			local isSa = S.Silent and S.SaMark and X.saT == t
			local col = isSa and P[S.SaColor] or ((S.TeamColor and t.plr and t.plr.Team) and t.plr.TeamColor.Color or P[S.BoxColor])

			if S.Radar then
				local it = X.rdots[t.model]
				if not it then
					local f = new("Frame", {AnchorPoint = Vector2.new(0.5, 0.5), BorderSizePixel = 0, ZIndex = 3}, X.radar)
					circle(f)
					it = {f = f}
					X.rdots[t.model] = it
				end
				local px, py = X.radarPoint(rp.X - pos.X, rp.Z - pos.Z, look.X, look.Z, S.RadarRange, rad - 4)
				local sz = isSa and 9 or 6
				it.f.Size = UDim2.fromOffset(sz, sz)
				it.f.Position = UDim2.new(0.5, px, 0.5, py)
				it.f.BackgroundColor3 = col
				it.f.Visible = true
				it.seen = X.frame
			end

			if S.Arrows and d <= S.MaxDist then
				local sp = cam:WorldToViewportPoint(rp)
				local on = sp.Z > 0 and sp.X >= 0 and sp.X <= vp.X and sp.Y >= 0 and sp.Y <= vp.Y
				if not on then
					local it = X.arrows[t.model]
					if not it then
						it = {
							a = new("TextLabel", {Size = UDim2.fromOffset(24, 24), AnchorPoint = Vector2.new(0.5, 0.5), BackgroundTransparency = 1, Text = "â²", Font = Enum.Font.GothamBold, TextSize = 20, TextStrokeTransparency = 0.3, ZIndex = 5}, espGui),
							d = new("TextLabel", {Size = UDim2.fromOffset(60, 12), AnchorPoint = Vector2.new(0.5, 0), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, TextSize = 10, TextColor3 = Color3.new(1, 1, 1), TextStrokeTransparency = 0.4, ZIndex = 5}, espGui),
						}
						X.arrows[t.model] = it
					end
					local rel = cf:PointToObjectSpace(rp)
					local dx, dy, ang = X.arrowDir(rel.X, rel.Y)
					local ax, ay = vp.X / 2 + dx * S.ArrowRadius, vp.Y / 2 + dy * S.ArrowRadius
					it.a.Position = UDim2.fromOffset(ax, ay)
					it.a.Rotation = ang
					it.a.TextColor3 = col
					it.d.Position = UDim2.fromOffset(ax, ay + 12)
					it.d.Text = math.floor(d) .. " m"
					it.a.Visible, it.d.Visible = true, true
					it.seen = X.frame
				end
			end
		end
	end
	for model, it in pairs(X.rdots) do
		if it.seen ~= X.frame then it.f.Visible = false end
	end
	for model, it in pairs(X.arrows) do
		if it.seen ~= X.frame then it.a.Visible, it.d.Visible = false, false end
	end
	X.countLbl.Visible = S.Count
	if S.Count then X.countLbl.Text = "Inimigos por perto: " .. count end
end

local function espStep(now)
	local cam = Workspace.CurrentCamera
	if not cam then return end
	frameId += 1
	X.hlCount = 0
	safe("esp-extras", X.extraStep, cam)
	if not anyEsp() then
		for _, o in pairs(espObjs) do hideObj(o) end
		return
	end
	local vp = cam.ViewportSize
	for _, t in ipairs(targets) do
		if (not t.npc or S.Npcs) then
			safe("esp", drawTarget, t, cam, vp, now)
		end
	end
	for model, o in pairs(espObjs) do
		if o.seen ~= frameId then hideObj(o) end
	end
end

local function cleanEsp()
	for model, o in pairs(espObjs) do
		if not model.Parent then o.destroy(); espObjs[model] = nil end
	end
	for model, it in pairs(X.rdots) do
		if not model.Parent then it.f:Destroy(); X.rdots[model] = nil end
	end
	for model, it in pairs(X.arrows) do
		if not model.Parent then it.a:Destroy(); it.d:Destroy(); X.arrows[model] = nil end
	end
end




local M = {
	origAuto = nil, recoilAcc = 0,
	fc = nil, fireAcc = 0,
	saShots = 0, saLastT = 0, saLastName = "",
	saAcc = 0, saLastBone = "",
}


M.saFov = new("Frame", {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), BackgroundTransparency = 1, BorderSizePixel = 0, Visible = false}, espGui)
circle(M.saFov)
stroke(M.saFov, Color3.fromRGB(255, 255, 255), 1.5, 0.3)

function M.iconMisc(parent)
	local f = iconHolder(parent)
	local parts = {}
	for _, dx in ipairs({0, 9}) do
		seg(f, 5 + dx, 6, 12 + dx, 14, 2.4, parts)
		seg(f, 12 + dx, 14, 5 + dx, 22, 2.4, parts)
	end
	return {color = function(c) for _, p in ipairs(parts) do p.BackgroundColor3 = c end end}
end

function M.myParts()
	local ch = LocalPlayer.Character
	if not ch then return end
	local hum = ch:FindFirstChildOfClass("Humanoid")
	local root = ch:FindFirstChild("HumanoidRootPart")
	if hum and root and hum.Health > 0 then return hum, root end
end






M.cam = nil

function M.recoilPatch()
	if M.cam then return true, "ja ativo" end
	local ok, mod = pcall(function()
		local m = game:GetService("ReplicatedStorage"):FindFirstChild("weapon_engine")
		m = m and m:FindFirstChild("Modules")
		m = m and m:FindFirstChild("Weapon")
		m = m and m:FindFirstChild("Managers")
		m = m and m:FindFirstChild("Camera")
		if not (m and m:IsA("ModuleScript")) then error("modulo Camera nao encontrado") end
		return require(m)
	end)
	if not ok then return false, tostring(mod) end
	if type(mod) ~= "table" or type(mod.Update) ~= "function" or type(mod.Shake) ~= "function" then
		return false, "modulo Camera com formato diferente do dump"
	end
	local origUpdate, origShake = mod.Update, mod.Shake
	mod.Update = function(self, dt)
		local cam = Workspace.CurrentCamera
		local cf = cam and cam.CFrame
		origUpdate(self, dt) 
		if cam and cf then cam.CFrame = cf end 
	end
	mod.Shake = function() end
	M.cam = {mod = mod, update = origUpdate, shake = origShake}
	return true, "Camera.Update e Camera.Shake trocados"
end

function M.recoilRestore()
	local c = M.cam
	if not c then return end
	pcall(function() c.mod.Update, c.mod.Shake = c.update, c.shake end)
	M.cam = nil
end







function M.boneParts(t)
	return bonePartsFor(t, S.SilentBone)
end



function M.saPick(cam)
	local vp = cam.ViewportSize
	local center = Vector2.new(vp.X / 2, vp.Y / 2)
	local origin = cam.CFrame.Position
	local best, bestPart, bestD, bestName
	for _, t in ipairs(targets) do
		if t.root.Parent and (not S.IgnoreDead or t.hum.Health > 0) and (not t.npc or S.AimNpcs)
			and not (t.plr and S.TeamCheck and sameTeam(t.plr)) and (t.root.Position - origin).Magnitude <= S.AimDist then
			for _, bp in ipairs(M.boneParts(t)) do
				local part = bp.part
				if part and part.Parent then
					local sp, on = cam:WorldToViewportPoint(part.Position)
					if on then
						local d = (Vector2.new(sp.X, sp.Y) - center).Magnitude
						if d <= S.SilentFov and (not bestD or d < bestD) then
							if not S.SilentVisible or clearLOS(cam, part, t.model) then
								best, bestPart, bestD, bestName = t, part, d, bp.name
							end
						end
					end
				end
			end
		end
	end
	return best, bestPart, bestName
end

function M.shapeShot(origin, direction, velocity)
	if typeof(origin) ~= "Vector3" or typeof(direction) ~= "Vector3" or direction.Magnitude <= 0 then return end
	local _, root = M.myParts()
	if not root or (origin - root.Position).Magnitude > 25 then return end 
	local cam = Workspace.CurrentCamera
	if not cam then return end
	local t, part, bname = M.saPick(cam)
	if not (t and part) then return end
	local pos = part.Position
	if S.SilentLead and type(velocity) == "number" and velocity > 0 then
		pos = pos + t.root.AssemblyLinearVelocity * ((pos - origin).Magnitude / velocity)
	end
	local v = pos - origin
	if v.Magnitude <= 0.01 then return end
	M.saShots += 1
	M.saLastT = os.clock()
	M.saLastName = t.plr and t.plr.DisplayName or t.model.Name
	M.saLastBone = bname
	return v.Unit * direction.Magnitude
end



do
	M.saRing = new("Frame", {AnchorPoint = Vector2.new(0.5, 0.5), BackgroundTransparency = 1, BorderSizePixel = 0, Visible = false, ZIndex = 6}, espGui)
	circle(M.saRing)
	M.saRingStroke = stroke(M.saRing, P[S.SaColor], 2.5, 0)
	M.saLine = new("Frame", {AnchorPoint = Vector2.new(0.5, 0.5), BorderSizePixel = 0, Visible = false, ZIndex = 5}, espGui)
	circle(M.saLine)
	M.saTag = new("TextLabel", {
		BackgroundTransparency = 1, Size = UDim2.fromOffset(240, 30), AnchorPoint = Vector2.new(0.5, 1), Font = Enum.Font.GothamBold,
		TextSize = 11, TextColor3 = Color3.new(1, 1, 1), TextStrokeTransparency = 0.3, Visible = false, ZIndex = 7,
	}, espGui)
	M.saHud = new("TextLabel", {
		BackgroundTransparency = 1, Size = UDim2.fromOffset(440, 16), AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 40),
		Font = Enum.Font.GothamBold, TextSize = 12, TextStrokeTransparency = 0.4, Visible = false, ZIndex = 7,
	}, espGui)
	M.saHl = new("Highlight", {FillTransparency = 0.55, OutlineColor = Color3.new(1, 1, 1), DepthMode = Enum.HighlightDepthMode.AlwaysOnTop}, espGui)
end

function M.saHide()
	M.saRing.Visible, M.saLine.Visible, M.saTag.Visible, M.saHud.Visible = false, false, false, false
	M.saHl.Adornee = nil
end

function M.saIndicator(dt)
	local cam = Workspace.CurrentCamera
	if not (S.Silent and cam) then X.saT = nil; M.saHide() return end
	M.saAcc += dt
	if M.saAcc > 0.05 then
		M.saAcc = 0
		X.saT, M.saCurPart, M.saCurBone = M.saPick(cam)
	end
	local t, part = X.saT, M.saCurPart
	local alive = t and part and part.Parent
	local age = os.clock() - M.saLastT
	local flashing = S.SaFlash and M.saShots > 0 and age < 0.45
	local green = Color3.fromRGB(80, 230, 120)

	M.saHud.Visible = S.SaHud
	if S.SaHud then
		if flashing then
			M.saHud.TextColor3 = green
			M.saHud.Text = "TIRO REDIRECIONADO  >  " .. M.saLastName .. "  [" .. (X.boneLabel[M.saLastBone] or "?") .. "]"
		elseif alive then
			local d = math.floor((part.Position - cam.CFrame.Position).Magnitude)
			local pct = math.floor(math.clamp(t.hum.Health / math.max(t.hum.MaxHealth, 1), 0, 1) * 100 + 0.5)
			M.saHud.TextColor3 = P[S.SaColor]
			M.saHud.Text = ("SILENT AIM  >  %s  [%s]  %d m  |  Vida %d%%"):format(t.plr and t.plr.DisplayName or t.model.Name, X.boneLabel[M.saCurBone] or "?", d, pct)
		else
			M.saHud.TextColor3 = T.dim
			M.saHud.Text = "SILENT AIM  >  sem alvo dentro do FOV"
		end
	end

	if not alive then
		M.saRing.Visible, M.saLine.Visible, M.saTag.Visible = false, false, false
		M.saHl.Adornee = nil
		return
	end
	local sp = cam:WorldToViewportPoint(part.Position)
	local pos = Vector2.new(sp.X, sp.Y)
	local col = flashing and green or P[S.SaColor]

	M.saRing.Visible = S.SaMark
	M.saTag.Visible = S.SaMark
	if S.SaMark then
		local sz = 26
		if flashing then sz = sz + 18 * (1 - age / 0.45) end
		M.saRing.Size = UDim2.fromOffset(sz, sz)
		M.saRing.Position = UDim2.fromOffset(pos.X, pos.Y)
		M.saRingStroke.Color = col
		local d = math.floor((part.Position - cam.CFrame.Position).Magnitude)
		M.saTag.Text = (t.plr and t.plr.DisplayName or t.model.Name) .. "\n" .. (X.boneLabel[M.saCurBone] or "?") .. "  ·  " .. d .. " m"
		M.saTag.TextColor3 = col
		M.saTag.Position = UDim2.fromOffset(pos.X, pos.Y - 20)
	end
	if S.SaLine then
		local vp = cam.ViewportSize
		setLine(M.saLine, Vector2.new(vp.X / 2, vp.Y / 2), pos, 1.5, col)
		M.saLine.BackgroundTransparency = 0.25
	else
		M.saLine.Visible = false
	end
	if S.SaHl then
		M.saHl.Adornee = t.model
		M.saHl.FillColor = col
	else
		M.saHl.Adornee = nil
	end
end
function M.fireInstall()
	if M.fc then return true, "hook ja ativo" end
	local ok, mod = pcall(function()
		local m = game:GetService("ReplicatedStorage"):FindFirstChild("weapon_engine")
		m = m and m:FindFirstChild("Modules")
		m = m and m:FindFirstChild("FastCastRedux")
		if not (m and m:IsA("ModuleScript")) then error("modulo FastCastRedux nao encontrado") end
		return require(m)
	end)
	if not ok then return false, tostring(mod) end
	if type(mod) ~= "table" or type(mod.Fire) ~= "function" or type(mod.newBehavior) ~= "function" then
		return false, "FastCastRedux com formato diferente do dump"
	end
	local orig = mod.Fire
	local function hook(self, origin, direction, velocity, behavior)
		if M.fc and S.Silent then
			local ok3, d2 = pcall(M.shapeShot, origin, direction, velocity)
			if ok3 and d2 then direction = d2 end
		end
		return orig(self, origin, direction, velocity, behavior)
	end
	mod.Fire = hook
	M.fc = {mod = mod, orig = orig, hook = hook}
	return true, "FastCastRedux.Fire trocado"
end

function M.fireRestore()
	local c = M.fc
	if not c then return end
	M.fc = nil 
	pcall(function() if c.mod.Fire == c.hook then c.mod.Fire = c.orig end end)
end

function M.fireToggle(name, v)
	if v then
		local ok, msg = M.fireInstall()
		notify(ok and name or (name .. " falhou"), msg)
	elseif not S.Silent then
		M.fireRestore()
	end
end

function M.restoreAll()
	local hum = M.myParts()
	if hum and M.origAuto ~= nil then hum.AutoRotate = M.origAuto end
	M.origAuto = nil
	M.recoilRestore()
	M.fireRestore()
	pcall(function() M.saFov:Destroy() end)
end

function M.step(dt)
	local hum, root = M.myParts()
	if hum then
		if S.Spin then
			if M.origAuto == nil then M.origAuto = hum.AutoRotate end
			hum.AutoRotate = false
			root.CFrame = root.CFrame * CFrame.Angles(0, math.rad(S.SpinSpeed) * dt, 0)
		elseif M.origAuto ~= nil then
			hum.AutoRotate = M.origAuto
			M.origAuto = nil
		end
	end
	if S.NoRecoil and not M.cam then
		M.recoilAcc += dt
		if M.recoilAcc > 2 then M.recoilAcc = 0; M.recoilPatch() end 
	end
	if S.Silent and not M.fc then
		M.fireAcc += dt
		if M.fireAcc > 2 then M.fireAcc = 0; M.fireInstall() end 
	end
	local showFov = S.Silent and S.ShowSilentFov
	M.saFov.Visible = showFov
	if showFov then M.saFov.Size = UDim2.fromOffset(S.SilentFov * 2, S.SilentFov * 2) end
	M.saIndicator(dt)
end





function X.iconSkin(parent)
	local f = iconHolder(parent)
	local parts = {}
	local head = dotAt(f, 10, 10, 0, -6)
	head.BackgroundTransparency = 1
	circle(head)
	local headSt = stroke(head, T.dim, 2)
	seg(f, 5, 25, 7, 17, 2.2, parts)
	seg(f, 23, 25, 21, 17, 2.2, parts)
	seg(f, 7, 17, 21, 17, 2.2, parts)
	seg(f, 5, 25, 23, 25, 2.2, parts)
	return {color = function(c)
		headSt.Color = c
		for _, p in ipairs(parts) do p.BackgroundColor3 = c end
	end}
end


function X.iconFarm(parent)
	local f = iconHolder(parent)
	local coin = dotAt(f, 26, 26, 0, 0)
	coin.BackgroundTransparency = 1
	circle(coin)
	local ring = stroke(coin, T.dim, 2)
	local sign = new("TextLabel", {
		Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "$", Font = Enum.Font.GothamBold, TextSize = 17, TextColor3 = T.dim,
	}, coin)
	return {color = function(c)
		ring.Color = c
		sign.TextColor3 = c
	end}
end

local tUpd = addTab("upd", "NOVIDADES", iconUpdate)
local tEsp = addTab("esp", "ESP", iconEye)
local tAim = addTab("aim", "AIMBOT", iconAim)
local tSkin = addTab("skin", "SKINS & MIRAS", X.iconSkin)
local tFarm = addTab("farm", "AUTO FARM", X.iconFarm)
local tMisc = addTab("misc", "EXTRAS", M.iconMisc)
local tSet = addTab("set", "CONFIGURAÇÕES", iconGear)
X.layoutSide()


X.skinTabImage = nil
if X.skinTabImage and X.cleanId(tostring(X.skinTabImage)) then tSkin.icon.setImage(X.cleanId(tostring(X.skinTabImage))) end


do
	local baseSelect = selectTab
	selectTab = function(id)
		baseSelect(id)
		if id == "skin" and X.sk and X.sk.onShow then safe("skin-show", X.sk.onShow) end
	end
end


local DISCORD_CODE = "x8XbUC7Cm"
local DISCORD_LINK = "https://discord.gg/" .. DISCORD_CODE
local DISCORD_IDS  = {119526411313788}

local function copyText(str)
	local fn = (typeof(setclipboard) == "function" and setclipboard) or (typeof(toclipboard) == "function" and toclipboard)
		or (typeof(set_clipboard) == "function" and set_clipboard)
	if not fn then return false end
	return (pcall(fn, str))
end



function M.openLink(url)
	local attempts = {
		function() if typeof(openurl) ~= "function" then error("sem openurl") end openurl(url) end,
		function() game:GetService("GuiService"):OpenBrowserWindow(url) end,
	}
	for _, f in ipairs(attempts) do
		if pcall(f) then return true end
	end
	return false
end



local function httpGet(url)
	local req = (typeof(request) == "function" and request) or (typeof(http_request) == "function" and http_request)
		or (typeof(syn) == "table" and typeof(syn.request) == "function" and syn.request)
	if not req then return nil, "executor sem request" end
	local ok, res = pcall(req, {Url = url, Method = "GET"})
	if not ok or type(res) ~= "table" then return nil, "falha na requisição" end
	if res.StatusCode ~= 200 then return nil, "HTTP " .. tostring(res.StatusCode) end
	return res.Body
end
local function discordCounts()
	local body, err = httpGet("https://discord.com/api/v9/invites/" .. DISCORD_CODE .. "?with_counts=true")
	if not body then return nil, err end
	local ok, d = pcall(function() return game:GetService("HttpService"):JSONDecode(body) end)
	if not ok or type(d) ~= "table" then return nil, "resposta inválida" end
	if type(d.approximate_member_count) ~= "number" then return nil, "convite inválido ou expirado" end
	return d.approximate_member_count, d.approximate_presence_count
end

local function imageRow(p, ids, h, scale, fallback)
	local row = new("Frame", {Size = UDim2.new(1, 0, 0, h), BackgroundTransparency = 1, LayoutOrder = nextOrder(p)}, p)
	local img = new("ImageLabel", {
		Size = UDim2.fromScale(1, 1), BackgroundColor3 = T.bar, BorderSizePixel = 0, Image = "", ScaleType = scale or Enum.ScaleType.Stretch,
	}, row)
	round(img, 12)
	stroke(img, T.line)
	loadImage(img, ids, fallback)
	return img
end

local function note(p, text)
	local l = new("TextLabel", {
		Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, RichText = true,
		Text = text, Font = Enum.Font.Gotham, TextSize = 11, TextColor3 = T.text, TextXAlignment = Enum.TextXAlignment.Left,
		TextWrapped = true, LayoutOrder = nextOrder(p),
	}, p)
	new("UIPadding", {PaddingTop = UDim.new(0, 2), PaddingBottom = UDim.new(0, 2)}, l)
	return l
end






X.dIcon = {
	imgs = {}, nameLbls = {}, url = nil, name = "Never hub", PNG = "PNG
\n\n",
	embedFile = "fxhub_discord_embed.png", liveFile = "fxhub_discord_live.png",
	B64 = "iVBORw0KGgoAAAANSUhEUgAAAIAAAACACAMAAAD04JH5AAAAkFBMVEVdF6E0ElkiEjFHH2xvbHGYl5pyGcjk4+Px8fGHJNqgoKB1X4mpqalpaWlkZGSJdJssLCxaWlrBwL6zoMUzMzNBPT7Avr49B4W8wL5/gH6Afn6+wsHHx8c9QEWBL7yBgHvAv8ABAAEAAAATAyoVFRY1NTXJyMkoJynX19cpBU9IR0m3trdXVleop6hoZ2iIh4hfDzMTAAAAMHRSTlP/////+/7//wf/Wv8WDZf/enn//wv/////////QP/////+AP///v/+///+//7//v1nfRxmAAALl0lEQVR42sVbi5ajqhJVhMROMt3zOHPe955rA6L44P//7u4CNJqXmcnpyJrV050QalO1a1dpJHm/NPJP7zvXW/0vDdu73fun/KKp5JL1HdfFvz40313CcAbg8MvrB1gPw77+clgAkOevpvjAYV5PvZDMnf9xux8j8XrIrwHId7Z4wrC7/BKAT3n+RRdPGfpLjjQ780D+2RRPGuZzfuaBPP+siqcN9TnPTwG8Fk8dr6cAPhdPHp/nAL6YZwMwXyYA8p0unj50yEYP4GCLFYY9jABei1XGawSwSgDGIJAHeLHS4MEDB7UWAHUgAPlqDoALcvKAWg+AggfyXbHi2OXJoV0TQHtI3otVx3uyWxfALnGP8uixj7ukf1TRH/t4nzwqww+qiE7uawSU+iAAJrnDuNbXUZrrAJS5hx9LAJSxN9dp25sfNko9AkCZtl3YBl8godHW/DQA2/eLFOWLWaDbm6tcBaBa0bUL/mMAsKzkqm2E/WEAxjXlEsElAFhMkulSspeNMz8EQLVdWXbmNBnmjGKMSNjhJ0vlbSKIqhRX3Jlc1FRjXVm2c0i9na0gU7Kv9oJeXULQYjutuSjgyRWtcU2jZx6Z+5ClGfNvOKHD36mU10CY1nWNUMUCgGImN30z8YAWYzwkuT7NeLAP5/7VR4dkaS1pMHZivuei60Q7i+ZlANN0gc1GDSuUVenNSJjJMv729m0vB5y/R6rKOkuSFIPJ0Z0KSsS7Bvuvpg4w02gkM1nlAzTNwUKuPFrebCvBPOuwujRZmu15IL7qy79CbCTLkn0CL9QMLjC2tbrlDqkUR9er0Tw317JAi0b0rQXdFDxQeQRYSGybNvLebxw/AYUxxTgsgF2KmWxP5pmMTGDa9l1ZbauqbJqmpP+5hi5r0MHp62moOMyWTdcTUPjAkUeM2IrZZ1AevJuZdQ0McGsYhSbLZrmgtCurqnJa677ZbjGxE67bVieKcKoDugPgsukxSzvROHjOdiWff8g6Zz3VGLJVmJAVfH8qXFpUTeehmw5QMLXvmnZJiBAiUX5taM/aeB23DT6lshax4RY/s9ZYAWHx3nGUrSrjruwsQ+RbTED9Uuq7BpGqJmqwBo+aXtlzNbqghAbRK5uoXMbqvkQOaNoDHElBLZsW7u0cbabde/Z2ZcdZ7+mGCcI58SsvWtfE7ANZKwD4bu6TYuO+kp3AW+26quHEjq/YhPhTwH4plC0rv7jxP0QDe0X7DQibjmi03UJGeqRyH4vBdruda+HNWpB1RJoy0MVSOuA/gWSG15W2GQc2uMDnNs1xoXBkDdLFoAP4Dq9hCvziAWiHdGi4uaMYsZRzmxolyN3b0jOI/nA+F8qhqFKTAmpWkVCm2pJQKV5VIw8pgLyhgqLa/223vwbzkpRqLtnJtLwgmd+EhZD4bES8OzLZBwDYnp0IuUGSRX3GBgkqiDYvYH1TNRp8rbph9zJNElIreQGApETyIiexODjgBDA00KLer99itY63bd8GtbTEyj4y3CsVLynRMCPUTWPhAcER/aZnajSSQjLSiWAko32Scc/oPjMkg60B/bZQQzBYaPI4CRu8oaJu411ygfqTtqgpBxriGlDYIESEaEuObHyVkSiZvmAxGvIEAJPTqojtYncGW0AZ4hQC4mDnMPqRS8BErIiep8mN48IJMcyA6ypBarlt/tGxZh+7KTkDcFLL21D/FOl5iQWQhqjPjhTmSEOa1RnVbYMYwm1hhhmYQoE0hbKC2HSaA3IG4FSfenKbF5CO0mELEtoKZWfcvI+ywpuOY3+hUjikrj22MEbBjaVnA1i6FepHesK37SAhnmv0aeN3SiKLxiEWJ4sy11RD8wrBQBqqWC2Qf+WQJ6DRtuLqfgAwJiIA+h3u0EGQ0NqgWKE4xf7NETHD3nAhBuo2IEmPFqjqVMGa0fOQiG3F7weAHnLf8REN1tGoMagniAYVhLKPV2TUNcT61nJibswUL0xEisGRKJujjNxRC7ABEeqo9BUamdwLatSFoERwoHoXPIpM8w4A0+AcEQZakN+FtaTEIuq/StGZd/o+AAoURKkL7TZlC/YpsFwfLlMpkVPLuVc3ZGcbGk/eUseDAQH4jm4MzUfX9UODynyP5+6ohibTJOGkNsry/T4iwIb0oFi1T2GGzo2CS1E2bnIJHfKLemEvSAhe67sb3oS2bAFA34nma9d8bX5tnOUstnh2FBcv57H3alHxWj4kZTAu5VBujONDa4bKiU11aBqc6G8DwI4wtwGCGL2oF5PbAFRPqP/0194F3KCHtjgjOU+GcpOmkyYSegIG4fKkc+omADRt4JLr+dBFS+p/EXU+BbBJspoN7VPMfOgsXRlsNpsIoWbzNhIhgUx3ZX8LQA8CO5CNqVF0qd+Ey1P/j/6uycCxoP5noq51mgT7fmTZUeCJnVpTYpQnCKYA1B+/40o+VHtwZyg7EhvL6rrOjgBOmgofe7zkyz0ujzDXIxkadUWdKpVkpUgsZlFI5vG3k9Z0LGuEgBauwzYRgZRSsa5jRWOEEIN5AGQTkwhBVnsApptcm6O5LKeqPLk6bt28aTYiukPWAYCMWbDxv7I0UjEgSHC56gH46KQ0K/wKjZpfC6GT6C8B4H+Ys+4YvfZgdBPjDmObcZdJPbjohV47emC0r9K3TpwubCfJmBxpei5T+2/ijZgQAHgPUAQ2m0zG/i6kmkwAAOZkAOcvlKP9fi86fkHs21MA+rxrlgzX4W/k5bAhTzSs/fICK4j3EIsjAIp88luaBSp6ouKKer8/v3VhRnPJ6QuR1czT3vepUvrUT+o6LP3y8uKpTjwLAJgHwOjtF5pBGeD7P79UTWlRn9xAMUOOJed3R7C3sAffQOJnOkvvjfcA0MDaZsjMF+KA9C8dZ3ovAEAAno1ZE+9gTgEYM7k2gfAkIYYUaUaWYDVJ/huX9QCkJ0OSFQMA8IIQvNDmvcUNOSrzWw9pRFI9gRBtJqGbGc1jzz7Fh8t9uivjvb6JPhlIGIgZAbzQxomE9JIMXvRAw00Lfy1QkwekPEIIhdEDMKc3r/zNpqhjJLA+7MEjYeOSasLEA1QCagB4iQAw77eNz0TyS5bKS/fQjgCuNKxsVH9yZ5T/esjI8ZcwYfTAUa82JE7hDt7P3q4PFzCBg3GRcwAUJOKIPKpkFM+sJhIx+cD3BdIMNoNn48qkesHvIR18EU5HAF6JohTeNr/8hQVjgw7Wcry+9UuH6j/JuUEv0gAplgL24DcmhS9xBCAdS8EmZnjcJ5mEH2TwRRSLSMBF+8sAvMB7m+G+WBSJgCA0YCHV6/jOYJ88UcuHvzMaSnsyuACkCnbrGBBvBd6gjrD2Ix2B/JbKxwFkYZdYl40qQTbqKDhsuL0gx0GTo5w/DEAGGZfxC5LJ/ZSsLsYXZTqz5O/YxvjIxwCEflCe30SAz9NoK3xhMTUUM5bVd/jgNgCZntwAniHA5tN9lnkHXJuTLfkgWbCfXhUSSS7g4o3f+sbGk/PnlTDNbuUR47LIhACAW5skCPInAaQL8cPbbP/NBr2+jkDe9MENAGwxh1ih3gQr5MK8axRZAMDYYg7TF5cAsCi3Z19k3QNALqto6ObveoZD/jAAVtw39vc+wsF+DMDdj6a4Rx9FTB78fHv/c1DqQwAovrIHCrc2gH5tAGuTsHj0geRkxccZPYkTvS4AnbTrAmgTvi4Avv4Djas/0rnOg+2jihySXKwJQOTJ+2FNAAd6snrFRGz9s+Ur5sHOP1v+vhoN7XDAYUUHhCMe7WoMCABWOuMRjtmEc0Zf1gDwZXrQaYWSxKcHnfL86Zlg8zyfnjXbPRmB3c3OmuXPRkD28ykHnozgaP943vD9/e+nMZH/PdqfHXo9POfQp/l8uHrs9xlhmB+6nR/7fcLBY00nn/MbR78B4QO9YM8OXl84/J5/2vUfcrmk+kun35NLR/IPv+xc+68S0rRud37wncb/AU+1uiwM/dSSAAAAAElFTkSuQmCC",
}

function X.dIcon.decode(s)
	local A = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
	local map = {}
	for i = 1, 64 do map[A:byte(i)] = i - 1 end
	local out, n, acc, bits = {}, 0, 0, 0
	for i = 1, #s do
		local v = map[s:byte(i)]
		if v then
			acc = acc * 64 + v
			bits += 6
			if bits >= 8 then
				bits -= 8
				local p = 2 ^ bits
				local b = math.floor(acc / p)
				acc = acc - b * p
				n += 1
				out[n] = string.char(b)
			end
		end
	end
	return table.concat(out)
end

function X.dIcon.asset(file)
	local fn = (typeof(getcustomasset) == "function" and getcustomasset) or (typeof(getsynasset) == "function" and getsynasset)
	if not fn then return nil end
	local ok, url = pcall(fn, file)
	if ok and type(url) == "string" and url ~= "" then return url end
end

function X.dIcon.show(url)
	X.dIcon.url = url
	for _, img in ipairs(X.dIcon.imgs) do
		if img.Parent then img:SetAttribute("NHEmbedded", true); img.Image = url end
	end
end

function X.dIcon.bind(img)
	table.insert(X.dIcon.imgs, img)
	if X.dIcon.url then img.Image = X.dIcon.url end
end

function X.dIcon.row(p)
	local row = new("Frame", {Size = UDim2.new(1, 0, 0, 84), BackgroundTransparency = 1, LayoutOrder = nextOrder(p)}, p)
	local img = new("ImageLabel", {
		Size = UDim2.fromOffset(76, 76), Position = UDim2.fromOffset(0, 4), BackgroundColor3 = T.bar, BorderSizePixel = 0,
		Image = "", ScaleType = Enum.ScaleType.Fit,
	}, row)
	round(img, 16)
	stroke(img, T.accent, 1.5, 0.2)
	local nm = new("TextLabel", {
		Size = UDim2.new(1, -90, 0, 24), Position = UDim2.fromOffset(88, 16), BackgroundTransparency = 1, Text = X.dIcon.name,
		Font = Enum.Font.GothamBold, TextSize = 16, TextColor3 = T.text, TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
	}, row)
	table.insert(X.dIcon.nameLbls, nm)
	new("TextLabel", {
		Size = UDim2.new(1, -90, 0, 16), Position = UDim2.fromOffset(88, 44), BackgroundTransparency = 1, Text = "discord.gg/" .. DISCORD_CODE,
		Font = Enum.Font.Gotham, TextSize = 11, TextColor3 = T.accent, TextXAlignment = Enum.TextXAlignment.Left,
	}, row)
	X.dIcon.bind(img)
	return img
end

function X.dIcon.start()
	task.spawn(function()
		local D = X.dIcon
		local canFile = typeof(writefile) == "function"
		local shown = false
		if canFile then
			local png = D.decode(D.B64)
			if png:sub(1, 8) == D.PNG and pcall(writefile, D.embedFile, png) then
				local url = D.asset(D.embedFile)
				if url then D.show(url); shown = true end
			end
		end
		if not shown then
			for _, img in ipairs(D.imgs) do loadImage(img, DISCORD_IDS) end
		end
		local body = httpGet("https://discord.com/api/v9/invites/" .. DISCORD_CODE)
		if not body then return end
		local ok, d = pcall(function() return game:GetService("HttpService"):JSONDecode(body) end)
		local g = ok and type(d) == "table" and d.guild
		if type(g) ~= "table" then return end
		if type(g.name) == "string" and g.name ~= "" then
			D.name = g.name
			for _, l in ipairs(D.nameLbls) do if l.Parent then l.Text = g.name end end
		end
		if canFile and type(g.id) == "string" and type(g.icon) == "string" then
			local live = httpGet(("https://cdn.discordapp.com/icons/%s/%s.png?size=256"):format(g.id, g.icon))
			if live and live:sub(1, 8) == D.PNG and pcall(writefile, D.liveFile, live) then
				local url = D.asset(D.liveFile)
				if url then D.show(url) end
			end
		end
	end)
end

do
	local pg = tUpd.page
	local pN = panel(pg.L, "Novidades")
	imageRow(pN, LOGO_IDS, 84, Enum.ScaleType.Fit, headshot)
	note(pN, "<font color=\"#A863FF\">+</font> <b>Silent aim</b> ganhou aba própria, com botões <b>Cabeça / Peito / Barriga / Auto</b>")
	note(pN, "<font color=\"#A863FF\">+</font> <b>Indicador do alvo</b> do silent: círculo, nome, linha, Highlight e texto no topo")
	note(pN, "<font color=\"#A863FF\">+</font> <b>Esqueleto</b> novo: contorno, juntas, círculo da cabeça, cor e espessura")
	note(pN, "<font color=\"#A863FF\">+</font> ESP com <b>caixa 3D, chams, radar, setas, linha de visão</b> e mais")
	note(pN, "<font color=\"#A863FF\">+</font> <b>Logo maior</b> e tamanho ajustável (CONFIGURAÇÕES)")

	local pD = panel(pg.R, "Discord")
	X.dIcon.row(pD)
	note(pD, "Entra na comunidade pra ver novidades, suporte e atualizações.")
	local cntLabel = note(pD, "<b>Membros:</b> carregando...")
	task.spawn(function()
		while gui and gui.Parent do
			local members, online = discordCounts()
			if gui and gui.Parent then
				if members then
					cntLabel.Text = ("<font color=\"#3DDC84\">â</font> <b>%s</b> online   <font color=\"#A863FF\">â</font> <b>%d</b> membros"):format(type(online) == "number" and tostring(online) or "?", members)
				else
					cntLabel.Text = "<b>Membros:</b> indisponível (" .. tostring(online) .. ")"
				end
			end
			task.wait(60)
		end
	end)

	local b = new("TextButton", {
		Size = UDim2.new(1, 0, 0, 40), BackgroundColor3 = T.active, BorderSizePixel = 0, Text = "", AutoButtonColor = false, LayoutOrder = nextOrder(pD),
	}, pD)
	round(b, 12)
	stroke(b, T.accent, 1.2, 0.2)
	local ic = new("ImageLabel", {
		Size = UDim2.fromOffset(28, 28), AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 8, 0.5, 0),
		BackgroundTransparency = 1, Image = "", ScaleType = Enum.ScaleType.Fit,
	}, b)
	round(ic, 6)
	X.dIcon.bind(ic)
	new("TextLabel", {
		Size = UDim2.new(1, -48, 1, 0), Position = UDim2.fromOffset(44, 0), BackgroundTransparency = 1, Text = "Copiar link do Discord",
		Font = Enum.Font.GothamBold, TextSize = 12, TextColor3 = T.text, TextXAlignment = Enum.TextXAlignment.Left,
	}, b)
	connect(b.Activated, function()
		b.BackgroundColor3 = T.accent
		tween(b, 0.25, {BackgroundColor3 = T.active})
		local copied = copyText(DISCORD_LINK)
		local opened = M.openLink(DISCORD_LINK)
		if copied and opened then
			notify("Link copiado e aberto", "discord.gg/" .. DISCORD_CODE)
		elseif copied then
			notify("Link copiado!", "discord.gg/" .. DISCORD_CODE .. " (o executor não abriu o navegador, cole lá)")
		elseif opened then
			notify("Link aberto", "discord.gg/" .. DISCORD_CODE)
		else
			notify("Sem área de transferência", "discord.gg/" .. DISCORD_CODE)
		end
	end)
	X.dIcon.start()
end








X.sk = {
	
	names = {
		"luan_luis11", "OFBR_043", "alezinn_ntj7", "luffydozoro209", "miguelzinhoxs7010", "pedro8jb", "gmzzzk999",
		"GUSTO_14455", "Mendigozx_777", "MLKVT6", "xandetrem7", "paizinho_132", "MIGUEL903516", "asdrall", "chiplota",
		"MIkhonos", "Wqarthurkk", "zorro132o", "vulgo_dono15", "falida_85", "zlbypass", "gagafera_gamer",
		"kaiquerusafa4", "tubers44477", "dybalaLps1313", "panico0011", "farofacompudim2",
	},
	cross = {
		"11987651842", "117965789087452", "11767037107", "11717060295", "110312595891409", "1827745860",
		"137751581015148", "137715581015148", "426730675", "81769289932616", "113513504514314", "11840420335",
		"12645685399", "71368356813356", "11754042869", "12957531495",
	},
	idCache = {}, idQueue = {}, idWorker = false,
	imgCache = {}, imgToken = setmetatable({}, {__mode = "k"}),
	lastSent = 0, pendingName = nil, pendingTask = nil,
	sel = nil, current = nil, via = nil, orig = nil, origFor = nil, descCache = {}, back = nil, backFor = nil, backFace = nil,
	crossItem = nil, crossUrl = nil, skinLoaded = false, crossLoaded = false, shown = false,
}

do
	local SK = X.sk

	function SK.esc(s)
		return (tostring(s):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"))
	end

	
	
	
	function SK.avatarUrl(userId, px)
		return ("rbxthumb://type=Avatar&id=%d&w=%d&h=%d"):format(userId, px, px)
	end

	
	
	function SK.loadInto(img, id, cb)
		SK.imgToken[img] = (SK.imgToken[img] or 0) + 1
		local token = SK.imgToken[img]
		img.Image = ""
		local cached = SK.imgCache[id]
		if cached then
			img.Image = cached
			if cb then cb(true) end
			return
		end
		task.spawn(function()
			local function alive() return img.Parent ~= nil and SK.imgToken[img] == token end
			local function waitLoaded(t)
				local t0 = os.clock()
				while alive() and os.clock() - t0 < t do
					if img.IsLoaded then return true end
					task.wait(0.1)
				end
				return alive() and img.IsLoaded
			end
			local tries = {
				function() return "rbxassetid://" .. id end,
				function() return "rbxthumb://type=Asset&id=" .. id .. "&w=420&h=420" end,
				function()
					local ok, url = pcall(function()
						local objs = game:GetObjects("rbxassetid://" .. id)
						local o = objs and objs[1]
						local d = o and ((o:IsA("Decal") or o:IsA("Texture")) and o or o:FindFirstChildWhichIsA("Decal", true))
						return d and d.Texture
					end)
					if ok and type(url) == "string" and url ~= "" then return url end
				end,
			}
			for _, try in ipairs(tries) do
				if not alive() then return end
				local url = try()
				if url then
					img.Image = url
					if waitLoaded(2.5) then
						SK.imgCache[id] = url
						if alive() and cb then cb(true) end
						return
					end
				end
			end
			if alive() then
				img.Image = "rbxthumb://type=Asset&id=" .. id .. "&w=420&h=420"
				if cb then cb(false) end
			end
		end)
	end

	
	function SK.requestUserId(name, cb, urgent)
		local key = string.lower(name)
		if SK.idCache[key] ~= nil then cb(SK.idCache[key] or nil) return end
		local job = {name = name, cb = cb}
		if urgent then table.insert(SK.idQueue, 1, job) else SK.idQueue[#SK.idQueue + 1] = job end
		if SK.idWorker then return end
		SK.idWorker = true
		task.spawn(function()
			while #SK.idQueue > 0 and gui.Parent do
				local j = table.remove(SK.idQueue, 1)
				local k = string.lower(j.name)
				if SK.idCache[k] == nil then
					local ok, id = pcall(Players.GetUserIdFromNameAsync, Players, j.name)
					SK.idCache[k] = (ok and type(id) == "number") and id or false
					task.wait(0.25)
				end
				safe("skin-userid-cb", j.cb, SK.idCache[k] or nil)
			end
			SK.idWorker = false
		end)
	end

	
	function SK.userIdNow(name)
		local k = string.lower(name)
		if SK.idCache[k] == nil then
			local ok, id = pcall(Players.GetUserIdFromNameAsync, Players, name)
			SK.idCache[k] = (ok and type(id) == "number") and id or false
		end
		return SK.idCache[k] or nil
	end

	
	
	
	function SK.humanoid()
		local ch = LocalPlayer.Character
		local hum = ch and ch:FindFirstChildOfClass("Humanoid")
		if hum and hum.Parent then return hum end
		return nil
	end

	
	function SK.snapshot(hum)
		if SK.origFor == hum then return end
		local ok, d = pcall(function() return hum:GetAppliedDescription() end)
		if ok and d then
			SK.orig, SK.origFor = d, hum
		end
	end

	
	
	function SK.sameLook(a, b)
		local any = false
		for _, k in ipairs({"Shirt", "Pants", "GraphicTShirt"}) do
			local want = b[k] or 0
			if want ~= 0 then
				any = true
				if (a[k] or 0) ~= want then return false end
			end
		end
		if not any then return nil end
		return true
	end
	

	
	function SK.lookParts(ch)
		local list = {}
		for _, c in ipairs(ch:GetChildren()) do
			if c:IsA("Accessory") or c:IsA("Shirt") or c:IsA("Pants") or c:IsA("ShirtGraphic") or c:IsA("BodyColors") or c:IsA("CharacterMesh") then
				list[#list + 1] = c
			end
		end
		return list
	end

	
	function SK.backupLook(hum)
		if SK.backFor == hum then return end
		local ch = hum.Parent
		local list = {}
		for _, c in ipairs(SK.lookParts(ch)) do
			local ok, cl = pcall(function() return c:Clone() end)
			if ok and cl then list[#list + 1] = cl end
		end
		local head = ch:FindFirstChild("Head")
		local face = head and head:FindFirstChildOfClass("Decal")
		local okf, fcl = pcall(function() return face and face:Clone() end)
		SK.backFace = (okf and fcl) or nil
		SK.back, SK.backFor = list, hum
	end

	
	function SK.putLook(hum, items, face)
		local ch = hum.Parent
		for _, c in ipairs(SK.lookParts(ch)) do c:Destroy() end
		local head = ch:FindFirstChild("Head")
		if head and face then
			local old = head:FindFirstChildOfClass("Decal")
			if old then old:Destroy() end
			face.Parent = head
		end
		for _, o in ipairs(items) do
			if o:IsA("Accessory") then
				local ok = pcall(function() hum:AddAccessory(o) end)
				if not ok then o.Parent = ch end
			else
				o.Parent = ch
			end
		end
	end

	
	function SK.manualApply(uid, hum)
		local ok, model = pcall(Players.GetCharacterAppearanceAsync, Players, uid)
		if not ok or typeof(model) ~= "Instance" then return false, "GetCharacterAppearanceAsync: " .. tostring(model) end
		local items, face = {}, nil
		for _, o in ipairs(model:GetChildren()) do
			if o:IsA("Accessory") or o:IsA("Shirt") or o:IsA("Pants") or o:IsA("ShirtGraphic") or o:IsA("BodyColors") or o:IsA("CharacterMesh") then
				items[#items + 1] = o
			elseif o.Name == "Head" then
				face = o:FindFirstChildOfClass("Decal")
			end
		end
		if #items == 0 and not face then
			pcall(function() model:Destroy() end)
			return false, "aparência vazia"
		end
		SK.putLook(hum, items, face)
		pcall(function() model:Destroy() end)
		return true
	end

	
	function SK.applySkin(name)
		local uid = SK.userIdNow(name)
		if not uid then return false, "jogador não encontrado" end
		local hum = SK.humanoid()
		if not hum then return false, "seu personagem não está carregado" end
		local desc = SK.descCache[uid]
		if not desc then
			local ok, d = pcall(Players.GetHumanoidDescriptionFromUserId, Players, uid)
			if not ok or not d then return false, "não carregou a aparência de " .. name .. ": " .. tostring(d) end
			desc = d
			SK.descCache[uid] = d
		end
		SK.snapshot(hum)
		SK.backupLook(hum)
		local ok2, err = pcall(function() hum:ApplyDescription(desc) end)
		local why
		if ok2 then
			task.wait(0.4)
			local okA, applied = pcall(function() return hum:GetAppliedDescription() end)
			if okA and applied and SK.sameLook(applied, desc) == false then
				why = "ApplyDescription sem efeito (a roupa não mudou)"
			end
		else
			why = "ApplyDescription: " .. tostring(err)
		end
		local via = "descrição"
		if why then
			local okM, errM = SK.manualApply(uid, hum)
			if not okM then return false, why .. " | manual: " .. tostring(errM) end
			via = "manual"
		end
		SK.current, SK.via = name, via
		return true, via
	end

	function SK.restore()
		local hum = SK.humanoid()
		if not hum then return false, "seu personagem não está carregado" end
		if not SK.current then return true end 
		if SK.via == "manual" and SK.backFor == hum and SK.back then
			local items = {}
			for _, c in ipairs(SK.back) do items[#items + 1] = c:Clone() end
			SK.putLook(hum, items, SK.backFace and SK.backFace:Clone() or nil)
			SK.current, SK.via = nil, nil
			return true
		end
		local d = (SK.origFor == hum) and SK.orig or nil
		if not d then
			local ok, r = pcall(Players.GetHumanoidDescriptionFromUserId, Players, LocalPlayer.UserId)
			if not ok or not r then return false, "não carregou a sua aparência: " .. tostring(r) end
			d = r
		end
		local ok2, err = pcall(function() hum:ApplyDescription(d) end)
		if not ok2 then return false, "ApplyDescription falhou: " .. tostring(err) end
		SK.current, SK.via = nil, nil
		return true
	end

	
	connect(LocalPlayer.CharacterAdded, function(ch)
		local name = SK.current
		if not name or not S.SkinOn then return end
		task.spawn(function()
			local hum = ch:WaitForChild("Humanoid", 10)
			if not hum or not gui.Parent then return end
			task.wait(1.5)
			if SK.current ~= name then return end
			local ok, err = SK.applySkin(name)
			if gui.Parent then
				SK.setStatus(ok and ("Reaplicada depois do respawn: " .. name) or ("Não reaplicou: " .. tostring(err)), ok and "#A863FF" or "#FF5F5F")
			end
		end)
	end)

	
	
	
	function SK.fire(name, reset)
		SK.lastSent = os.clock()
		task.spawn(function()
			local ok, err
			if reset then ok, err = SK.restore() else ok, err = SK.applySkin(name) end
			if not gui.Parent then return end
			if ok then
				if reset then
					SK.cat.applied = nil
					SK.setStatus("Aparência original restaurada.", "#A863FF")
				else
					SK.cat.applied = name
					SK.setStatus(("Skin aplicada no seu personagem (%s): %s"):format(tostring(err), name), "#A863FF")
				end
			else
				SK.setStatus("Não aplicou: " .. tostring(err), "#FF5F5F")
				notify("Skin não aplicada", "veja o status na aba")
			end
			SK.cat.repaint()
		end)
	end
	function SK.queue(name, reset)
		local wait = SK.lastSent + S.SkinCool - os.clock()
		if wait <= 0 then SK.fire(name, reset) return end
		SK.pendingName, SK.pendingReset = name, reset
		if SK.pendingTask then return end
		SK.pendingTask = task.delay(wait, function()
			SK.pendingTask = nil
			local n, rs = SK.pendingName, SK.pendingReset
			SK.pendingName, SK.pendingReset = nil, nil
			if (n or rs) and gui.Parent then SK.fire(n, rs) end
		end)
	end

	
	
	
	function SK.catalogue(p, placeholder, items, onPick, onShow)
		local cat = {slots = {}, selected = nil, applied = nil}
		local sbox = new("Frame", {Size = UDim2.new(1, 0, 0, 28), BackgroundColor3 = T.off, BorderSizePixel = 0, LayoutOrder = nextOrder(p)}, p)
		round(sbox, 8)
		stroke(sbox, T.line)
		local tb = new("TextBox", {
			Size = UDim2.new(1, -16, 1, 0), Position = UDim2.fromOffset(8, 0), BackgroundTransparency = 1, Text = "", PlaceholderText = placeholder,
			PlaceholderColor3 = T.dim, TextColor3 = T.text, Font = Enum.Font.Gotham, TextSize = 11, ClearTextOnFocus = false,
			TextXAlignment = Enum.TextXAlignment.Left,
		}, sbox)
		local cnt = new("TextLabel", {
			Size = UDim2.new(1, 0, 0, 14), BackgroundTransparency = 1, Text = "", Font = Enum.Font.Gotham, TextSize = 10, TextColor3 = T.dim,
			TextXAlignment = Enum.TextXAlignment.Left, LayoutOrder = nextOrder(p),
		}, p)
		local sc = new("ScrollingFrame", {
			Size = UDim2.new(1, 0, 0, 252), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 2, ScrollBarImageColor3 = T.accent,
			CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollingDirection = Enum.ScrollingDirection.Y,
			ElasticBehavior = Enum.ElasticBehavior.Never, LayoutOrder = nextOrder(p),
		}, p)
		new("UIGridLayout", {CellSize = UDim2.new(0.5, -5, 0, 128), CellPadding = UDim2.fromOffset(8, 8), SortOrder = Enum.SortOrder.LayoutOrder}, sc)
		new("UIPadding", {PaddingBottom = UDim.new(0, 6)}, sc)

		function cat.paint(slot)
			local sel = slot.item.key == cat.selected
			slot.btn.BackgroundColor3 = sel and T.active or T.off
			slot.st.Color = sel and T.accent or T.line
			slot.st.Thickness = sel and 2 or 1
			slot.badge.Visible = slot.item.key == cat.applied
		end
		function cat.repaint()
			for _, s in ipairs(cat.slots) do cat.paint(s) end
		end

		for i, item in ipairs(items) do
			local btn = new("TextButton", {BackgroundColor3 = T.off, BorderSizePixel = 0, Text = "", AutoButtonColor = false, LayoutOrder = i}, sc)
			round(btn, 10)
			local st = stroke(btn, T.line, 1)
			local imgBox = new("Frame", {Size = UDim2.new(1, -10, 0, 82), Position = UDim2.fromOffset(5, 5), BackgroundColor3 = T.bar, BorderSizePixel = 0}, btn)
			round(imgBox, 8)
			local img = new("ImageLabel", {Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Image = "", ScaleType = Enum.ScaleType.Fit}, imgBox)
			new("TextLabel", {
				Size = UDim2.new(1, -14, 0, 16), Position = UDim2.fromOffset(8, 90), BackgroundTransparency = 1, Text = item.title,
				Font = Enum.Font.GothamBold, TextSize = 11, TextColor3 = T.text, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
			}, btn)
			local sub = new("TextLabel", {
				Size = UDim2.new(1, -14, 0, 14), Position = UDim2.fromOffset(8, 106), BackgroundTransparency = 1, Text = "",
				Font = Enum.Font.Gotham, TextSize = 10, TextColor3 = T.dim, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
			}, btn)
			local badge = new("TextLabel", {
				Size = UDim2.fromOffset(16, 16), AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -8, 0, 8), BackgroundColor3 = T.accent,
				BorderSizePixel = 0, Text = "â", Font = Enum.Font.GothamBold, TextSize = 10, TextColor3 = Color3.new(1, 1, 1), Visible = false, ZIndex = 3,
			}, btn)
			circle(badge)
			cat.slots[i] = {btn = btn, st = st, img = img, sub = sub, badge = badge, item = item}
			connect(btn.Activated, function() onPick(item) end)
		end

		function cat.load()
			task.spawn(function()
				for _, slot in ipairs(cat.slots) do
					if not gui.Parent then return end
					safe("skin-card", onShow, slot, slot.item)
					task.wait(0.05)
				end
			end)
		end

		local function applyFilter()
			local q = string.lower(tb.Text)
			local n = 0
			for _, slot in ipairs(cat.slots) do
				local it = slot.item
				local vis = q == "" or string.find(string.lower(it.title), q, 1, true) ~= nil or string.find(string.lower(it.key), q, 1, true) ~= nil
				slot.btn.Visible = vis
				if vis then n = n + 1 end
			end
			cnt.Text = ("%d itens"):format(n)
		end
		connect(tb:GetPropertyChangedSignal("Text"), applyFilter)
		applyFilter()
		cat.repaint()
		return cat
	end

	
	
	
	SK.overlay = new("ImageLabel", {
		AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), BackgroundTransparency = 1, Image = "",
		ScaleType = Enum.ScaleType.Fit, Active = false, Visible = false, ZIndex = 50, Size = UDim2.fromOffset(S.CrossSize, S.CrossSize),
	}, espGui)
	function SK.refreshOverlay()
		SK.overlay.Size = UDim2.fromOffset(S.CrossSize, S.CrossSize)
		SK.overlay.Visible = S.CrossOn and SK.crossUrl ~= nil
	end

	
	
	
	local pg = tSkin.page
	local skinItems, crossItems = {}, {}
	for _, n in ipairs(SK.names) do skinItems[#skinItems + 1] = {key = n, title = n} end
	for i, id in ipairs(SK.cross) do crossItems[#crossItems + 1] = {key = id, title = ("Mira %02d"):format(i)} end

	local pSec = panel(pg.L, "Seção")
	choice(pSec, "Mostrar", "SkinSec", {{"Skins", "Skins"}, {"Miras", "Miras"}}, function(v) SK.showSec(v) end)

	
	local pPv = panel(pg.R, "Prévia da skin")
	local prevBox = new("Frame", {Size = UDim2.new(1, 0, 0, 190), BackgroundColor3 = T.bar, BorderSizePixel = 0, LayoutOrder = nextOrder(pPv)}, pPv)
	round(prevBox, 10)
	stroke(prevBox, T.line)
	local prevImg = new("ImageLabel", {Size = UDim2.new(1, -8, 1, -8), Position = UDim2.fromOffset(4, 4), BackgroundTransparency = 1, Image = "", ScaleType = Enum.ScaleType.Fit, ZIndex = 2}, prevBox)
	local prevHint = new("TextLabel", {
		Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "Selecione uma skin", Font = Enum.Font.Gotham, TextSize = 11, TextColor3 = T.dim,
	}, prevBox)
	local skName = note(pPv, "<b>Nenhuma skin</b>")
	local skStatus = note(pPv, "Selecione um card na lista.")
	function SK.setStatus(msg, col)
		skStatus.Text = ("<font color=\"%s\">%s</font>"):format(col or "#A0A0A0", SK.esc(msg))
	end

	local pAp = panel(pg.R, "Troca de skin")
	toggle(pAp, "Trocar ao clicar no card", "SkinOn")
	cycle(pAp, "Intervalo entre trocas", "SkinCool", {{"1.0 s", 1}, {"1.5 s", 1.5}, {"2.0 s", 2}, {"3.0 s", 3}})
	button(pAp, "Voltar ao meu personagem", function()
		SK.sel = nil
		SK.cat.selected = nil
		skName.Text = "<b>Nenhuma skin</b>"
		prevImg.Image = ""
		prevHint.Visible, prevHint.Text = true, "Selecione uma skin"
		SK.cat.repaint()
		SK.setStatus("Restaurando a sua aparência...", "#A0A0A0")
		SK.queue(nil, true)
	end)
	note(pAp, "A skin é aplicada direto no seu personagem, sem chat. Pode aparecer só na sua tela.")

	local function showSkinPreview(name, id)
		if SK.sel ~= name then return end
		if not id then
			prevImg.Image = ""
			prevHint.Visible, prevHint.Text = true, "Jogador não encontrado"
			return
		end
		prevHint.Visible, prevHint.Text = true, "Carregando..."
		prevImg.Image = SK.avatarUrl(id, 420)
		task.spawn(function()
			local t0 = os.clock()
			while gui.Parent and SK.sel == name and os.clock() - t0 < 6 do
				if prevImg.IsLoaded then prevHint.Visible = false return end
				task.wait(0.1)
			end
			if SK.sel == name and not prevImg.IsLoaded then prevHint.Text = "Prévia indisponível" end
		end)
	end

	local function pickSkin(item)
		local name = item.key
		SK.sel = name
		SK.cat.selected = name
		skName.Text = "<b>" .. SK.esc(name) .. "</b>"
		prevImg.Image = ""
		prevHint.Visible, prevHint.Text = true, "Carregando..."
		SK.cat.repaint()
		if S.SkinOn then
			SK.setStatus("Aplicando " .. name .. " ...", "#A863FF")
			SK.queue(name)
		else
			SK.setStatus("Troca desligada: só prévia.", "#A0A0A0")
		end
		SK.requestUserId(name, function(id) showSkinPreview(name, id) end, true)
	end

	
	local pSk = panel(pg.L, "Skins de jogador")
	SK.cat = SK.catalogue(pSk, "Buscar jogador...", skinItems, pickSkin, function(slot, item)
		slot.sub.Text = "Skin"
		SK.requestUserId(item.key, function(id)
			slot.sub.Text = id and ("ID " .. id) or "não encontrado"
			if id then slot.img.Image = SK.avatarUrl(id, 180) end
		end)
	end)

	
	local pCv = panel(pg.R, "Prévia da mira")
	local crBox = new("Frame", {Size = UDim2.new(1, 0, 0, 120), BackgroundColor3 = T.bar, BorderSizePixel = 0, LayoutOrder = nextOrder(pCv)}, pCv)
	round(crBox, 10)
	stroke(crBox, T.line)
	local crPrev = new("ImageLabel", {Size = UDim2.new(1, -16, 1, -16), Position = UDim2.fromOffset(8, 8), BackgroundTransparency = 1, Image = "", ScaleType = Enum.ScaleType.Fit, ZIndex = 2}, crBox)
	local crHint = new("TextLabel", {
		Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "Selecione uma mira", Font = Enum.Font.Gotham, TextSize = 11, TextColor3 = T.dim,
	}, crBox)
	local crStatus = note(pCv, "Selecione um card na lista.")
	local function crossSay(msg, col)
		crStatus.Text = ("<font color=\"%s\">%s</font>"):format(col or "#A0A0A0", SK.esc(msg))
	end

	local pCt = panel(pg.R, "Controle da mira")
	toggle(pCt, "Mira ativada (desligue pra esconder)", "CrossOn", function(v)
		SK.refreshOverlay()
		if not SK.crossUrl then
			crossSay(v and "Mira ligada, mas nenhuma mira escolhida." or "Mira desativada.", "#A0A0A0")
		else
			crossSay(v and "Mira visível no centro da tela." or "Mira escondida (a escolha fica guardada).", "#A863FF")
		end
		if SK.ccat then
			SK.ccat.applied = (v and SK.crossItem and SK.crossUrl) and SK.crossItem.key or nil
			SK.ccat.repaint()
		end
	end)
	slider(pCt, "Tamanho da mira", "CrossSize", 16, 160, "px", function() SK.refreshOverlay() end)
	button(pCt, "Remover mira", function()
		SK.crossItem, SK.crossUrl = nil, nil
		SK.overlay.Image = ""
		crPrev.Image = ""
		crHint.Visible, crHint.Text = true, "Selecione uma mira"
		if SK.ccat then
			SK.ccat.selected, SK.ccat.applied = nil, nil
			SK.ccat.repaint()
		end
		crossSay("Mira removida.", "#A0A0A0")
		SK.refreshOverlay()
	end)
	note(pCt, "A mira é desenhada no centro da tela, por cima da mira do jogo.")

	local function pickCross(item)
		SK.crossItem = item
		SK.ccat.selected = item.key
		SK.ccat.repaint()
		crHint.Visible, crHint.Text = true, "Carregando..."
		crossSay(S.CrossOn and "Aplicando mira..." or "Mira desativada: só prévia.", "#A0A0A0")
		SK.loadInto(crPrev, item.key, function(ok)
			if SK.crossItem ~= item then return end
			crHint.Visible = false
			SK.crossUrl = crPrev.Image
			SK.overlay.Image = SK.crossUrl
			if S.CrossOn then
				SK.ccat.applied = item.key
				crossSay(ok and ("Aplicada: " .. item.title) or "Aplicada (imagem não confirmada)", ok and "#A863FF" or "#FF5F5F")
			end
			SK.refreshOverlay()
			SK.ccat.repaint()
		end)
	end

	
	local pCr = panel(pg.L, "Miras")
	SK.ccat = SK.catalogue(pCr, "Buscar mira...", crossItems, pickCross, function(slot, item)
		slot.sub.Text = item.key
		SK.loadInto(slot.img, item.key)
	end)

	
	local groups = {Skins = {pSk, pPv, pAp}, Miras = {pCr, pCv, pCt}}
	function SK.showSec(sec)
		if not groups[sec] then sec = "Skins" end
		for k, list in pairs(groups) do
			for _, f in ipairs(list) do f.Visible = (k == sec) end
		end
		if sec == "Skins" and not SK.skinLoaded then
			SK.skinLoaded = true
			SK.cat.load()
		elseif sec == "Miras" and not SK.crossLoaded then
			SK.crossLoaded = true
			SK.ccat.load()
		end
	end
	function SK.onShow()
		if SK.shown then return end
		SK.shown = true
		SK.showSec(S.SkinSec)
	end
	
	for _, list in pairs(groups) do
		for _, f in ipairs(list) do f.Visible = false end
	end

	SK.setStatus("Selecione um card pra virar essa skin.", "#A0A0A0")

	X.skinUnload = function()
		pcall(function() SK.overlay:Destroy() end)
	end
end


do
	local pg = tEsp.page
	local pBox = panel(pg.L, "Caixas")
	toggle(pBox, "Caixa 2D", "Box")
	toggle(pBox, "Caixa 3D", "Box3D")
	toggle(pBox, "Preenchida (2D)", "BoxFill")
	toggle(pBox, "Só os cantos (2D)", "BoxCorner")
	toggle(pBox, "Contorno preto", "BoxOutline")
	slider(pBox, "Espessura", "BoxThick", 1, 4, "px")
	colorRow(pBox, "Cor da caixa", "BoxColor")
	toggle(pBox, "Cor do time", "TeamColor")
	toggle(pBox, "Cor pela vida", "HpColorBox")

	local pSk = panel(pg.L, "Esqueleto")
	toggle(pSk, "Esqueleto", "Skeleton")
	colorRow(pSk, "Cor do esqueleto", "SkelColor")
	slider(pSk, "Espessura", "SkelThick", 1, 4, "px")
	toggle(pSk, "Contorno preto", "SkelOutline")
	toggle(pSk, "Juntas (bolinhas)", "SkelJoints")
	toggle(pSk, "Círculo da cabeça", "SkelHead")

	local pOth = panel(pg.L, "Linhas e extras")
	toggle(pOth, "Linhas até os inimigos", "Lines")
	choice(pOth, "Origem da linha", "TracerFrom", {{"Baixo", "Bottom"}, {"Centro", "Center"}, {"Topo", "Top"}})
	toggle(pOth, "Ponto na cabeça", "HeadDot")
	toggle(pOth, "Linha de visão (pra onde olha)", "LookLine")
	toggle(pOth, "Barra de vida", "HealthBar")

	local pTxt = panel(pg.R, "Textos")
	toggle(pTxt, "Nome", "Name")
	toggle(pTxt, "Arma", "Weapon")
	toggle(pTxt, "ID", "UserId")
	toggle(pTxt, "Distância", "Dist")
	toggle(pTxt, "Vida (número)", "HpText")
	slider(pTxt, "Tamanho do texto", "TextSize", 9, 18, "px")

	local pCh = panel(pg.R, "Chams (brilho no corpo)")
	toggle(pCh, "Chams", "Chams")
	colorRow(pCh, "Cor do preenchimento", "ChamsFill")
	colorRow(pCh, "Cor do contorno", "ChamsOut")
	slider(pCh, "Transparência", "ChamsT", 0, 95, "%")
	toggle(pCh, "Ver através da parede", "ChamsThrough")

	local pRd = panel(pg.R, "Radar")
	toggle(pRd, "Radar", "Radar")
	slider(pRd, "Tamanho", "RadarSize", 90, 220, "px")
	slider(pRd, "Alcance", "RadarRange", 50, 600, "m")
	choice(pRd, "Posição", "RadarSide", {{"Esquerda", "Left"}, {"Direita", "Right"}})

	local pAr = panel(pg.R, "Setas fora da tela")
	toggle(pAr, "Setas apontando pros inimigos", "Arrows")
	slider(pAr, "Distância do centro", "ArrowRadius", 80, 400, "px")

	local pVs = panel(pg.R, "Visível / escondido")
	toggle(pVs, "Cor por visibilidade", "VisColor")
	colorRow(pVs, "Cor quando visível", "VisCol")
	colorRow(pVs, "Cor atrás da parede", "HidCol")

	local pFil = panel(pg.R, "Filtros")
	slider(pFil, "Distância máxima", "MaxDist", 100, 5000, "m")
	toggle(pFil, "Mostrar NPCs", "Npcs", function(v) if v then lastNpc = 0 end end)
	toggle(pFil, "Mostrar o meu time", "ShowTeam")
	toggle(pFil, "Só os visíveis", "OnlyVisible")
	toggle(pFil, "Contar inimigos (topo da tela)", "Count")
end


do
	local pg = tAim.page
	local pA = panel(pg.L, "Aimbot")
	toggle(pA, "Aimbot", "Aim", function() lockT, lockPart, btnOn = nil, nil, false end)
	cycle(pA, "Ativação", "Mode", {{"Automática", "Auto"}, {"Botão direito (PC)", "RMB"}, {"Botão AIM", "Button"}}, function()
		lockT, lockPart, btnOn = nil, nil, false
		aimBtn.BackgroundColor3 = Color3.new(0, 0, 0)
	end)
	toggle(pA, "Travar no alvo", "Sticky")
	toggle(pA, "Checar parede", "WallCheck")
	toggle(pA, "Checar time", "TeamCheck")

	local pF = panel(pg.L, "FOV")
	toggle(pF, "Mostrar FOV", "ShowFov")
	toggle(pF, "FOV preenchido", "FovFill")
	colorRow(pF, "Cor do FOV", "FovColor")
	slider(pF, "Tamanho do FOV", "FovSize", 20, 500, "px")

	local pT = panel(pg.R, "Alvo")
	choice(pT, "Mirar em", "Bone", {{"Cabeça", "Head"}, {"Peito", "Torso"}, {"Barriga", "Pelvis"}, {"Auto", "Closest"}})
	toggle(pT, "Mirar em NPCs", "AimNpcs", function(v) if v then lastNpc = 0 end end)
	toggle(pT, "Mostrar o alvo", "ShowTarget")

	local pU = panel(pg.R, "Ajustes")
	slider(pU, "Suavização", "Smooth", 0, 95, "%")
	slider(pU, "Previsão de movimento", "Predict", 0, 300, "ms")
	slider(pU, "Distância da mira", "AimDist", 50, 3000, "m")

	

	local pSa = panel(pg.L, "Silent aim")
	toggle(pSa, "Silent aim", "Silent", function(v) M.fireToggle("Silent aim", v) end)
	choice(pSa, "Onde acertar (osso alvo)", "SilentBone", {{"Cabeça", "Head"}, {"Peito", "Torso"}, {"Barriga", "Pelvis"}, {"Auto", "Closest"}})
	slider(pSa, "FOV do silent", "SilentFov", 30, 600, "px")
	toggle(pSa, "Mostrar FOV do silent", "ShowSilentFov")
	toggle(pSa, "Só alvos visíveis", "SilentVisible")
	toggle(pSa, "Prever movimento do alvo", "SilentLead")
	button(pSa, "Status do silent aim", function()
		if not M.fc then notify("Silent aim", "hook inativo") return end
		if M.saShots == 0 then notify("Silent aim", "hook ativo, nenhum tiro redirecionado ainda") return end
		notify("Silent aim", ("%d tiros redirecionados | último: %s há %.0fs"):format(M.saShots, M.saLastName, os.clock() - M.saLastT))
	end)

	local pIn = panel(pg.R, "Indicador do alvo")
	toggle(pIn, "Círculo e nome no alvo", "SaMark")
	toggle(pIn, "Linha da mira até o alvo", "SaLine")
	toggle(pIn, "Brilho (Highlight) no alvo", "SaHl")
	toggle(pIn, "Texto no topo da tela", "SaHud")
	toggle(pIn, "Piscar verde ao disparar", "SaFlash")
	colorRow(pIn, "Cor do alvo", "SaColor")

	local pR = panel(pg.R, "Recuo")
	toggle(pR, "Sem recuo", "NoRecoil", function(v)
		if v then
			local ok, msg = M.recoilPatch()
			notify(ok and "Sem recuo" or "Sem recuo falhou", msg)
		else
			M.recoilRestore()
		end
	end)
	button(pR, "Status do recuo", function()
		notify("Recuo", M.cam and "patch ativo" or "patch inativo")
	end)


end


do
	local pg = tMisc.page
	local pF = panel(pg.L, "Filtros")
	toggle(pF, "Ignorar mortos", "IgnoreDead")

	local pSp = panel(pg.R, "Spinbot")
	toggle(pSp, "Spinbot", "Spin")
	slider(pSp, "Velocidade do giro", "SpinSpeed", 100, 1440, "°/s")

end















do
	local F = {
		workCFrame = CFrame.new(1541.82556, 494.088104, -8657.83496, 0.653257728, -5.45058776e-10, -0.75713563,
			-1.44509527e-09, 1, -1.96672612e-09, 0.75713563, 2.37891218e-09, 0.653257728),
		freeze = 1, areaLift = 5, seatClear = 0, holdPad = 0.25, promptWait = 8, sitWindow = 5,
		maxRounds = 20, retryGap = 2, reseatAfter = 4,
		buttonWait = 30, poll = 0.1, settle = 0.2, confirmTimeout = 8,
		dumpFile = "fxhub_mercado_tv.txt",
		foodImages = {
			BURGER = "16726030", PIZZA = "22596452", REFRIGERANTE = "10472779", BLOXIADE = "17237662",
			SANDUICHE = "12547976", BOLO = "16214845", FRANGO = "13745494", TORTA = "16986805",
		},
		alive = true, round = 0, going = false, joinedOnce = false,
		bound = {},
	}
	X.farm = F

	
	local baseNotify = notify
	local function notify(titleText, subText)
		local msg = (os.date("%H:%M:%S") .. "  " .. tostring(titleText) .. ": " .. tostring(subText)):gsub("[<>&]", " ")
		F.last = msg
		if F.statusLbl and F.statusLbl.Parent then F.statusLbl.Text = "<b>Último aviso do farm</b>\n" .. msg end
		baseNotify(titleText, subText)
	end

	local function child(root, ...)
		for _, name in ipairs({...}) do
			root = root and root:FindFirstChild(name)
		end
		return root
	end

	local function myParts()
		local char = LocalPlayer.Character
		local root = char and char:FindFirstChild("HumanoidRootPart")
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		if root and hum and hum.Health > 0 then return root, hum end
		return nil
	end

	
	local function labelsOf(button)
		local labels = {button.Name}
		local list = button:GetDescendants()
		list[#list + 1] = button
		for _, o in ipairs(list) do
			if o ~= button then labels[#labels + 1] = o.Name ~= "Image" and o.Name or nil end
			if o:IsA("TextLabel") or o:IsA("TextButton") then labels[#labels + 1] = o.Text end
			if o:IsA("ImageLabel") or o:IsA("ImageButton") then
				local id = X.assetId(o.Image)
				if id then labels[#labels + 1] = "asset:" .. id end
			end
		end
		return labels
	end

	local function findButton(station, food)
		local screen = child(station, "Screen", "ui")
		local list = child(screen, "list")
		if not list or not screen.Enabled then return nil, "TV do caixa não carregada" end
		local candidates = {}
		for _, o in ipairs(list:GetChildren()) do
			if o:IsA("GuiButton") and o.Visible then
				candidates[#candidates + 1] = {obj = o, labels = labelsOf(o)}
			end
		end
		if #candidates == 0 then return nil, "os botões não apareceram na TV" end
		local wants = {food}
		local image = F.foodImages[food:upper()]
		if image then wants[2] = "asset:" .. image end
		local index, why = X.pickByLabel(wants, candidates)
		if index then return candidates[index].obj end
		if why == "ambiguous" then return nil, "mais de um botão para " .. food end
		return nil, "não achei o botão de " .. food
	end

	local SIGNALS = {"Activated", "MouseButton1Click", "MouseButton1Down", "MouseButton1Up"}
	
	
	local function press(button)
		local hasGc = typeof(getconnections) == "function"
		local chosen
		if hasGc then
			for _, name in ipairs(SIGNALS) do
				local ok, list = pcall(getconnections, button[name])
				if ok and type(list) == "table" and #list > 0 then chosen = {name = name, list = list} break end
			end
		end
		if typeof(firesignal) == "function" then
			local ok, err = pcall(firesignal, chosen and button[chosen.name] or button.MouseButton1Click)
			if ok then return true end
			if not chosen then return false, "firesignal falhou: " .. tostring(err) end
		end
		if not chosen then return false, "executor sem firesignal e sem getconnections com conexões nesse botão" end
		local fired = 0
		for _, c in ipairs(chosen.list) do
			local ok = false
			if type(c) == "table" or typeof(c) == "userdata" then
				if typeof(c.Fire) == "function" then ok = pcall(function() c:Fire() end) end
				if not ok and typeof(c.Function) == "function" then ok = pcall(c.Function) end
			end
			if ok then fired += 1 end
		end
		if fired > 0 then return true end
		return false, "nenhuma conexão de " .. chosen.name .. " respondeu"
	end

	
	local function dumpTV(station, reason)
		local out = {"fx hub · TV do mercado | " .. reason}
		local list = child(station, "Screen", "ui", "list")
		if list then
			for _, o in ipairs(list:GetDescendants()) do
				if #out >= 200 then break end
				local extra = ""
				if o:IsA("ImageLabel") or o:IsA("ImageButton") then extra = " image=" .. tostring(o.Image) end
				if o:IsA("TextLabel") or o:IsA("TextButton") then extra ..= " text=" .. tostring(o.Text) end
				if o:IsA("GuiButton") and typeof(getconnections) == "function" then
					for _, name in ipairs({"Activated", "MouseButton1Click", "MouseButton1Down", "MouseButton1Up"}) do
						local ok, c = pcall(getconnections, o[name])
						extra ..= " " .. name .. "=" .. (ok and type(c) == "table" and #c or "?")
					end
				end
				out[#out + 1] = o.ClassName .. " " .. o:GetFullName() .. extra
			end
		end
		local text = table.concat(out, "\n")
		local copied = copyText(text)
		local saved = typeof(writefile) == "function" and (pcall(writefile, F.dumpFile, text))
		return copied or saved
	end

	local function fail(station, title, reason)
		local kept = dumpTV(station, reason)
		notify(title, reason)
		if kept then notify("Dados da TV", "copiados; mande pro Aero") end
	end

	local function answer(round, station, foods)
		local function current() return F.alive and S.FarmMarket and F.round == round end
		for _, food in ipairs(foods) do
			local button, why
			local t0 = os.clock()
			
			while current() do
				button, why = findButton(station, food)
				if button then
					task.wait(F.settle)
					button, why = findButton(station, food)
				end
				if button or os.clock() - t0 > F.buttonWait then break end
				task.wait(F.poll)
			end
			if not current() then return end
			local ok, err = false, why
			if button then ok, err = press(button) end
			if not ok then
				fail(station, "Auto farm parou", tostring(err))
				return
			end
			task.wait(S.FarmDelay / 10)
		end
		
		local sent = os.clock()
		while current() and os.clock() - sent < F.confirmTimeout do
			task.wait(0.5)
		end
		if current() then
			fail(station, "Toques não validaram", "toques enviados, mas a rodada não mudou")
		end
	end

	function F.onMarket(kind, station, foods)
		if kind == "clear" then
			F.round += 1
			return
		end
		if kind ~= "init" then return end
		F.round += 1
		if not S.FarmMarket then return end
		if typeof(station) ~= "Instance" or type(foods) ~= "table" or #foods < 1 or #foods > 20 then
			notify("Auto farm", "rodada com formato inesperado")
			return
		end
		local list = {}
		for i, food in ipairs(foods) do
			if type(food) ~= "string" then
				notify("Auto farm", "rodada com formato inesperado")
				return
			end
			list[i] = food
		end
		task.spawn(answer, F.round, station, list)
	end

	
	
	local function currentJob()
		return pcall(function()
			local RS = game:GetService("ReplicatedStorage")
			local cd = require(RS.shared.Modules.ClientData)
			if cd:IsReady() then return cd:GetJob() end
			return RS.shared.Eventos.Data:InvokeServer("Emprego")
		end)
	end

	
	
	function F.join()
		local ok, job = currentJob()
		if not ok then notify("Emprego", "não consegui ler o emprego atual; não vou chamar o remote") return end
		if job == "Mercado" then return end
		if F.joinedOnce then return end
		local remote = child(game:GetService("ReplicatedStorage"), "shared", "Eventos", "Emprego")
		if not remote or not remote:IsA("RemoteFunction") then
			notify("Emprego", "remote Emprego não encontrado")
			return
		end
		F.joinedOnce = true
		local ok2, reply = pcall(remote.InvokeServer, remote, "Mercado")
		if not ok2 then notify("Emprego falhou", tostring(reply))
		elseif type(reply) == "string" then notify("Emprego", reply) end
		task.wait(1)
	end

	
	local function loadedStations()
		local list = {}
		local folder = child(Workspace, "world", "Sistemas", "Empregos", "Opcoes", "Mercado")
		if not folder then return list end
		for _, station in ipairs(folder:GetChildren()) do
			local seat = station:FindFirstChild("Seat", true)
			local prompt = seat and seat:IsA("BasePart") and seat:FindFirstChildOfClass("ProximityPrompt")
			if prompt then list[#list + 1] = {prompt = prompt, seat = seat} end
		end
		return list
	end

	
	local function pickStation(origin, tried)
		local best, bestScore
		for _, st in ipairs(loadedStations()) do
			if not (tried and tried[st.seat]) and not st.seat.Occupant then
				
				local score = (st.seat.Position - origin).Magnitude + (st.prompt.Enabled and 0 or 1e6)
				if not bestScore or score < bestScore then best, bestScore = st, score end
			end
		end
		return best
	end

	
	local function areaCFrame()
		local wp = child(Workspace, "world", "WAYPOINTS", "Mercado")
		if wp and wp:IsA("BasePart") then return wp.CFrame end
		if wp and wp:IsA("Model") then return wp:GetPivot() end
		return F.workCFrame
	end

	local function teleport(root, cf)
		root.AssemblyLinearVelocity = Vector3.zero
		root.CFrame = cf
		
		local frozen = os.clock()
		while os.clock() - frozen < F.freeze do end
	end

	local function seatedAtMarket(hum)
		for _, st in ipairs(loadedStations()) do
			if hum.SeatPart == st.seat then return true end
		end
		return false
	end

	
	local function sitCFrame(seat, hum, root)
		local up = seat.Size.Y / 2 + hum.HipHeight + root.Size.Y / 2 + F.seatClear
		return seat.CFrame * CFrame.new(0, up, 0)
	end

	
	
	local function holdPrompt(prompt, hum, root, pose, keep)
		local need = prompt.HoldDuration
		if not pcall(prompt.InputHoldBegin, prompt) then return false end
		local t0 = os.clock()
		repeat
			root.AssemblyLinearVelocity = Vector3.zero
			root.CFrame = pose
			task.wait()
		until hum.SeatPart ~= nil or not keep() or os.clock() - t0 >= need + F.holdPad
		pcall(prompt.InputHoldEnd, prompt)
		return true
	end

	
	
	local function trySeat(st, hum, root, pose, keep)
		local prompt, seat = st.prompt, st.seat
		pcall(function() 
			prompt.RequiresLineOfSight = false
			prompt.MaxActivationDistance = math.max(prompt.MaxActivationDistance, 20)
		end)
		local t0, n = os.clock(), 0
		while os.clock() - t0 < F.sitWindow do
			if not keep() then return false, "parado" end
			if hum.SeatPart == seat then return true end
			if seat.Occupant and seat.Occupant ~= hum then return false, "ocupado" end
			n += 1
			if n % 2 == 1 or typeof(fireproximityprompt) ~= "function" then
				holdPrompt(prompt, hum, root, pose, keep)
			else
				pcall(fireproximityprompt, prompt)
			end
			task.wait(0.1)
		end
		if hum.SeatPart == seat then return true end
		return false, "não sentou"
	end

	
	local function goToWork(wanted)
		local function keep() return F.alive and (not wanted or wanted()) end
		for round = 1, F.maxRounds do
			if not keep() then return end
			F.join()
			local root, hum = myParts()
			if root then
				if seatedAtMarket(hum) then return end
				hum.Sit = false
				task.wait(0.1)
				
				if #loadedStations() == 0 then
					teleport(root, areaCFrame() + Vector3.new(0, F.areaLift, 0))
					local t0 = os.clock()
					repeat task.wait(0.25) until #loadedStations() > 0 or not keep() or os.clock() - t0 > F.promptWait
				end
				local tried = {}
				while keep() do
					local st = pickStation(root.Position, tried)
					if not st then break end
					tried[st.seat] = true
					local pose = sitCFrame(st.seat, hum, root)
					teleport(root, pose)
					local ok, why = trySeat(st, hum, root, pose, keep)
					if ok then return end
					if keep() then
						notify("Caixa", ("%s; prompt Enabled=%s Hold=%s; próximo caixa"):format(tostring(why), tostring(st.prompt.Enabled), tostring(st.prompt.HoldDuration)))
					end
					root, hum = myParts()
					if not root then break end
					hum.Sit = false
				end
			end
			if not keep() then return end
			local total, busy, off = 0, 0, 0
			for _, st in ipairs(loadedStations()) do
				total += 1
				if st.seat.Occupant then busy += 1 end
				if not st.prompt.Enabled then off += 1 end
			end
			notify("Caixa", ("não sentei: %d caixas, %d ocupados, %d prompt off (%d/%d)"):format(total, busy, off, round, F.maxRounds))
			task.wait(F.retryGap)
		end
		notify("Caixa", "desisti depois de " .. F.maxRounds .. " rodadas")
	end

	function F.go(wanted)
		if F.going then return end
		F.going = true
		task.spawn(function()
			local ok, err = pcall(goToWork, wanted)
			F.going = false
			if not ok then notify("Auto farm erro", tostring(err)) end
		end)
	end

	local function farming() return S.FarmMarket end

	
	local function bindRemote(key, remote, handler)
		local b = F.bound[key]
		if b and b.remote == remote then return end
		if b and b.conn then b.conn:Disconnect() end
		F.bound[key] = {remote = remote, conn = remote and remote:IsA("RemoteEvent") and connect(remote.OnClientEvent, handler) or nil}
	end

	function F.step()
		bindRemote("market", child(Workspace, "world", "Eventos", "mercado_novo"), F.onMarket)
		local now = os.clock()
		if S.FarmMarket and not F.going then
			local _, hum = myParts()
			if hum and seatedAtMarket(hum) then
				F.unseatedSince = nil
			elseif hum then
				F.unseatedSince = F.unseatedSince or now
				if now - F.unseatedSince >= F.reseatAfter then
					F.unseatedSince = nil
					F.go(farming)
				end
			end
		end
	end

	
	connect(LocalPlayer.Idled, function()
		if not S.FarmAntiAfk then return end
		pcall(function()
			local vu = game:GetService("VirtualUser")
			vu:CaptureController()
			vu:ClickButton2(Vector2.new())
		end)
	end)

	connect(LocalPlayer.CharacterAdded, function()
		if not S.FarmMarket then return end
		task.wait(3)
		if F.alive and S.FarmMarket then F.go(farming) end
	end)

	function F.unload()
		F.alive = false
		F.round += 1
	end

	safe("farm-step", F.step)
	task.spawn(function()
		while F.alive do
			task.wait(1)
			if F.alive then safe("farm-step", F.step) end
		end
	end)

	local pg = tFarm.page
	local pFarm = panel(pg.L, "Supermercado")
	toggle(pFarm, "Auto farm mercado", "FarmMarket", function(v)
		if v then
			F.joinedOnce = false
			safe("farm-step", F.step)
			F.go(farming)
		else
			F.round += 1
		end
	end)
	toggle(pFarm, "Anti-AFK", "FarmAntiAfk")
	slider(pFarm, "Pausa entre toques", "FarmDelay", 1, 20, "décimos de s")

	local pHow = panel(pg.R, "Como usar")
	note(pHow, "Ligue <b>Auto farm mercado</b>: entra no emprego uma vez só (se ainda não estiver nele), vai pro caixa livre mais perto e, se estiver ocupado, tenta o próximo. Se sair da cadeira, volta.")
	F.statusLbl = note(pHow, "<b>Último aviso do farm</b>\n" .. (F.last or "nenhum ainda"))
end


local unload
do
	local pg = tSet.page
	local pM = panel(pg.L, "Menu")
	cycle(pM, "Tecla do menu", "MenuKey", {
		{"RightShift", "RightShift"}, {"Insert", "Insert"}, {"RightControl", "RightControl"},
		{"F4", "F4"}, {"End", "End"}, {"Delete", "Delete"},
	})
	slider(pM, "Escala da interface", "UiScale", 60, 140, "%", function() refit() end)
	toggle(pM, "Mostrar FPS", "ShowFps")

	local pS = panel(pg.L, "Script")
	button(pS, "Descarregar script", function() unload() end)

	local pL = panel(pg.R, "Logo")
	slider(pL, "Tamanho do logo", "LogoSize", 50, 100, "%", function() X.layoutSide() end)
	toggle(pL, "Preencher o quadro (corta bordas)", "LogoCrop", function() X.applyLogo() end)
	if not X.lock then
	input(pL, "ID da imagem do logo", LOGO_IDS[1] and tostring(LOGO_IDS[1]) or "", function(txt)
		local id = X.cleanId(txt)
		if not id then notify("ID inválido", "use só números (5 a 19 dígitos)") return end
		LOGO_IDS[1], X.logoId = id, id
		loadImage(logo, LOGO_IDS, headshot)
		notify("Logo", "carregando a nova imagem")
	end)
	end

	local pI = panel(pg.R, "Ícones das abas")
	cycle(pI, "Estilo", "IconMode", {{"Emoji", "Emoji"}, {"Desenhado", "Draw"}}, function() X.refreshIcons() end)
	toggle(pI, "Tingir imagens (ícones de 1 cor)", "TintIcons", function() X.refreshIcons() end)
	if not X.lock then
	local short = {upd = "Novidades", esp = "ESP", aim = "Aimbot", skin = "Skins", farm = "Farm", misc = "Extras", set = "Config."}
	for _, t in ipairs(tabList) do
		input(pI, "Ícone: " .. short[t.id], X.tabIds[t.id] or "", function(txt)
			if txt == "" then
				t.icon.setImage(nil)
				notify("Ícone", short[t.id] .. ": padrão")
				return
			end
			local id = X.cleanId(txt)
			if not id then notify("ID inválido", "use só números (5 a 19 dígitos)") return end
			t.icon.setImage(id)
			notify("Ícone", short[t.id] .. ": carregando")
		end)
	end
	end
	button(pI, "Salvar preferências", function()
		X.save()
		notify("Salvo", typeof(writefile) == "function" and X.cfgFile or "executor sem writefile")
	end)
	if not X.lock then
	note(pI, "Cole o ID (só números) de uma imagem ou decal pra trocar o ícone da aba. Campo vazio volta pro padrão. Imagens de uma cor só ficam melhores com <b>Tingir</b> ligado.")
	end
end

selectTab("upd")




local fpsLbl = new("TextLabel", {
	Size = UDim2.fromOffset(160, 16), AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 4), BackgroundTransparency = 1,
	Font = Enum.Font.GothamBold, TextSize = 12, TextColor3 = Color3.new(1, 1, 1), TextStrokeTransparency = 0.5, Visible = false, Text = "",
}, gui)

local acc, scanAcc, cleanAcc, fpsAcc, fpsN = 0, 0, 0, 0, 0

connect(RunService.RenderStepped, function(dt)
	local now = os.clock()
	scanAcc += dt
	if scanAcc > 0.5 then scanAcc = 0; safe("scan", scanTargets) end
	cleanAcc += dt
	if cleanAcc > 4 then cleanAcc = 0; safe("clean", cleanEsp) end
	safe("esp-step", espStep, now)
	safe("misc", M.step, dt)

	fpsAcc += dt
	fpsN += 1
	if fpsAcc > 0.5 then
		fpsLbl.Visible = S.ShowFps
		fpsLbl.Text = ("NEVER HUB  ·  %d fps"):format(math.floor(fpsN / fpsAcc + 0.5))
		fpsAcc, fpsN = 0, 0
	end
end)

RunService:BindToRenderStep("YoshzzkRedAim", Enum.RenderPriority.Camera.Value + 1, function(dt)
	safe("aim", aimStep, dt)
end)

connect(UserInputService.InputBegan, function(i, gp)
	if gp then return end
	if i.UserInputType == Enum.UserInputType.Keyboard and i.KeyCode.Name == S.MenuKey then toggleMenu() end
end)

unload = function()
	pcall(X.save)
	pcall(X.skinUnload)
	pcall(function() X.farm.unload() end)
	pcall(M.restoreAll)
	pcall(function() RunService:UnbindFromRenderStep("YoshzzkRedAim") end)
	for _, c in ipairs(conns) do pcall(function() c:Disconnect() end) end
	for _, o in pairs(espObjs) do pcall(o.destroy) end
	pcall(function() gui:Destroy() end)
	pcall(function() espGui:Destroy() end)
	ENV.YoshzzkRedUnload = nil
end
ENV.YoshzzkRedUnload = unload

scanTargets()
setOpen(true)

end

local ok, err = pcall(startNeverHub)
if not ok then
    warn("[Never Hub] erro ao iniciar: " .. tostring(err))
end
