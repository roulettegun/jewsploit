-- roblox-tokyo-utility/ScorchedEarthUtility.lua
-- lua / ScorchedEarthUtility.lua / Roblox Client (Luau) / 64-bit / Windows & macOS / Tokyo Lib (FIXED) + Scorched Earth

local function getServiceSafe(name)
	local ok, svc = pcall(function()
		local raw = game:GetService(name)
		if type(cloneref) == "function" then
			return cloneref(raw)
		end
		return raw
	end)
	if ok and svc then
		return svc
	end
	return game:GetService(name)
end

local CoreGui = getServiceSafe("CoreGui")
local Players = getServiceSafe("Players")
local ReplicatedStorage = getServiceSafe("ReplicatedStorage")
local RunService = getServiceSafe("RunService")
local StarterGui = getServiceSafe("StarterGui")
local StarterPlayer = getServiceSafe("StarterPlayer")
local TextService = getServiceSafe("TextService")
local UserInputService = getServiceSafe("UserInputService")
local VirtualUser = getServiceSafe("VirtualUser")
local Workspace = getServiceSafe("Workspace")

local TOKYO_LIB_URL = "https://raw.githubusercontent.com/ro0ti/Roblox-Scripting-UI/main/1%20Tokyo%20Lib%20(FIXED)/Tokyo%20Lib%20Source.lua"
local DEAD_SIGNAL_EXPR = "loadstring(game:HttpGet('https://raw.githubusercontent.com/drillygzzly/Other/main/1414'))()"
local DEAD_SCREENGUI_PARENT = "screenGui.Parent = game:GetService('CoreGui');"
local EXPECTED_PLACE_VERSION = nil -- Optional pin; when set to a number, Init warns if game.PlaceVersion differs.

local ScorchedEarthUtility = {}
ScorchedEarthUtility.__index = ScorchedEarthUtility

local THEMES = {
	["Scorched Earth"] = {
		["Accent"] = Color3.fromRGB(235, 92, 36),
		["Background"] = Color3.fromRGB(16, 14, 14),
		["Border"] = Color3.fromRGB(0, 0, 0),
		["Border 1"] = Color3.fromRGB(58, 42, 38),
		["Border 2"] = Color3.fromRGB(20, 17, 17),
		["Border 3"] = Color3.fromRGB(10, 8, 8),
		["Primary Text"] = Color3.fromRGB(240, 232, 228),
		["Group Background"] = Color3.fromRGB(18, 15, 15),
		["Selected Tab Background"] = Color3.fromRGB(24, 19, 18),
		["Unselected Tab Background"] = Color3.fromRGB(16, 14, 14),
		["Selected Tab Text"] = Color3.fromRGB(255, 240, 234),
		["Unselected Tab Text"] = Color3.fromRGB(150, 136, 132),
		["Section Background"] = Color3.fromRGB(18, 15, 15),
		["Option Text 1"] = Color3.fromRGB(248, 240, 236),
		["Option Text 2"] = Color3.fromRGB(202, 188, 182),
		["Option Text 3"] = Color3.fromRGB(148, 136, 130),
		["Option Border 1"] = Color3.fromRGB(58, 42, 38),
		["Option Border 2"] = Color3.fromRGB(0, 0, 0),
		["Option Background"] = Color3.fromRGB(34, 28, 26),
		["Risky Text"] = Color3.fromRGB(185, 36, 36),
		["Risky Text Enabled"] = Color3.fromRGB(255, 64, 52),
	},
	["Dark Charcoal"] = {
		["Accent"] = Color3.fromRGB(124, 97, 196),
		["Background"] = Color3.fromRGB(17, 17, 17),
		["Border"] = Color3.fromRGB(0, 0, 0),
		["Border 1"] = Color3.fromRGB(47, 47, 47),
		["Border 2"] = Color3.fromRGB(17, 17, 17),
		["Border 3"] = Color3.fromRGB(10, 10, 10),
		["Primary Text"] = Color3.fromRGB(235, 235, 235),
		["Group Background"] = Color3.fromRGB(17, 17, 17),
		["Selected Tab Background"] = Color3.fromRGB(17, 17, 17),
		["Unselected Tab Background"] = Color3.fromRGB(17, 17, 17),
		["Selected Tab Text"] = Color3.fromRGB(245, 245, 245),
		["Unselected Tab Text"] = Color3.fromRGB(145, 145, 145),
		["Section Background"] = Color3.fromRGB(17, 17, 17),
		["Option Text 1"] = Color3.fromRGB(245, 245, 245),
		["Option Text 2"] = Color3.fromRGB(195, 195, 195),
		["Option Text 3"] = Color3.fromRGB(145, 145, 145),
		["Option Border 1"] = Color3.fromRGB(47, 47, 47),
		["Option Border 2"] = Color3.fromRGB(0, 0, 0),
		["Option Background"] = Color3.fromRGB(35, 35, 35),
		["Risky Text"] = Color3.fromRGB(175, 21, 21),
		["Risky Text Enabled"] = Color3.fromRGB(255, 41, 41),
	},
	["Light Ember"] = {
		["Accent"] = Color3.fromRGB(214, 72, 24),
		["Background"] = Color3.fromRGB(236, 233, 228),
		["Border"] = Color3.fromRGB(165, 158, 150),
		["Border 1"] = Color3.fromRGB(196, 189, 181),
		["Border 2"] = Color3.fromRGB(224, 220, 214),
		["Border 3"] = Color3.fromRGB(182, 176, 168),
		["Primary Text"] = Color3.fromRGB(28, 26, 24),
		["Group Background"] = Color3.fromRGB(228, 224, 218),
		["Selected Tab Background"] = Color3.fromRGB(244, 241, 236),
		["Unselected Tab Background"] = Color3.fromRGB(222, 218, 212),
		["Selected Tab Text"] = Color3.fromRGB(24, 22, 20),
		["Unselected Tab Text"] = Color3.fromRGB(108, 102, 96),
		["Section Background"] = Color3.fromRGB(232, 228, 222),
		["Option Text 1"] = Color3.fromRGB(22, 20, 18),
		["Option Text 2"] = Color3.fromRGB(58, 54, 50),
		["Option Text 3"] = Color3.fromRGB(96, 90, 84),
		["Option Border 1"] = Color3.fromRGB(188, 180, 172),
		["Option Border 2"] = Color3.fromRGB(150, 144, 136),
		["Option Background"] = Color3.fromRGB(216, 211, 204),
		["Risky Text"] = Color3.fromRGB(170, 28, 28),
		["Risky Text Enabled"] = Color3.fromRGB(215, 36, 36),
	},
}

local R15_BONE_PAIRS = {
	{ "Head", "UpperTorso" },
	{ "UpperTorso", "LowerTorso" },
	{ "UpperTorso", "LeftUpperArm" },
	{ "LeftUpperArm", "LeftLowerArm" },
	{ "LeftLowerArm", "LeftHand" },
	{ "UpperTorso", "RightUpperArm" },
	{ "RightUpperArm", "RightLowerArm" },
	{ "RightLowerArm", "RightHand" },
	{ "LowerTorso", "LeftUpperLeg" },
	{ "LeftUpperLeg", "LeftLowerLeg" },
	{ "LeftLowerLeg", "LeftFoot" },
	{ "LowerTorso", "RightUpperLeg" },
	{ "RightUpperLeg", "RightLowerLeg" },
	{ "RightLowerLeg", "RightFoot" },
}

local R6_BONE_PAIRS = {
	{ "Head", "Torso" },
	{ "Torso", "Left Arm" },
	{ "Torso", "Right Arm" },
	{ "Torso", "Left Leg" },
	{ "Torso", "Right Leg" },
}

local SCORCHED_BONE_PAIRS = {
	{ "head", "torso" },
	{ "torso", "stomach" },
	{ "torso", "lArmUpper" },
	{ "lArmUpper", "lArmLower" },
	{ "torso", "rArmUpper" },
	{ "rArmUpper", "rArmLower" },
	{ "stomach", "lLegUpper" },
	{ "lLegUpper", "lLegLower" },
	{ "lLegLower", "lFoot" },
	{ "stomach", "rLegUpper" },
	{ "rLegUpper", "rLegLower" },
	{ "rLegLower", "rFoot" },
}

local state = {
	initialized = false,
	destroyed = false,
	unloadingFromLibrary = false,
	library = nil,
	window = nil,
	localPlayer = nil,
	mouse = nil,
	character = nil,
	humanoid = nil,
	rootPart = nil,
	colliderPart = nil,

	connections = {},
	characterConnections = {},
	humanoidConnections = {},
	ui = {},
	drawingProvider = nil,
	drawingGui = nil,
	drawingAssetCounter = 0,

	-- Combat
	instantReloadEnabled = false,
	noRecoilEnabled = false,
	weaponScanInterval = 0.25,
	lastWeaponScan = 0,
	lastCameraCFrame = nil,
	originalWeaponValues = {}, -- [instance] = { prop = val }
	originalWeaponAttributes = {}, -- [instance] = { attr = val }
	originalGcTables = setmetatable({}, { __mode = "k" }), -- [tbl] = { key = val }

	-- Aimbot
	aimbotEnabled = false,
	aimbotMode = "Hold",
	aimbotKeyDown = false,
	aimbotRenderBound = false,
	aimbotTargetPart = "Head",
	aimbotSmoothing = 4,
	aimbotFov = 140,
	aimbotShowFov = false,
	aimbotTeamCheck = true,
	aimbotWallCheck = true,
	aimbotPrediction = 0.0,
	aimbotFovCircle = nil,

	-- Silent Aim
	silentAimEnabled = false,
	silentAimTargetPart = "Head",
	silentAimFov = 160,
	silentAimShowFov = false,
	silentAimHitChance = 100,
	silentAimTeamCheck = true,
	silentAimWallCheck = true,
	silentAimFovCircle = nil,
	cachedSilentTarget = nil,

	-- Movement
	speedHackEnabled = false,
	speedMode = "CFrame", -- "CFrame" avoids WalkSpeed overrides/watchers; "Humanoid" writes WalkSpeed directly.
	walkSpeed = StarterPlayer.CharacterWalkSpeed or 16,
	sprintEnabled = false,
	sprintMultiplier = 1.75,
	superJumpEnabled = false,
	jumpPower = StarterPlayer.CharacterJumpPower or 50,
	doubleJumpEnabled = false,
	maxAirJumps = 1,
	airJumpsUsed = 0,
	fallDamageImmunity = false,
	flyEnabled = false,
	flyMode = "CFrame", -- "CFrame" avoids adding LinearVelocity/AlignOrientation children to HumanoidRootPart.
	flySpeed = 65,
	flyAttachment = nil,
	flyLinearVelocity = nil,
	flyAlignOrientation = nil,
	applyingMovement = false,
	originalStats = {
		captured = false,
		walkSpeed = StarterPlayer.CharacterWalkSpeed or 16,
		jumpPower = StarterPlayer.CharacterJumpPower or 50,
		jumpHeight = 7.2,
		useJumpPower = true,
	},
	namecallHooked = false,
	originalNamecall = nil,
	indexHooked = false,
	originalIndex = nil,

	-- Visuals
	performanceMode = false,
	espEnabled = false,
	espBoxes = true,
	espSkeletons = false,
	espHealthBar = true,
	espNames = true,
	espDistance = true,
	espIgnoreTeammates = true,
	espMaxDistance = 1200,
	espEnemyColor = Color3.fromRGB(255, 72, 64),
	espAllyColor = Color3.fromRGB(64, 165, 255),
	espBoxShift = CFrame.new(0, -1.5, 0),
	espBoxSize = Vector3.new(4, 6, 0),
	espMaxRendered = 20,
	espEntries = {}, -- [Model] = { drawings... }
	trackedRigs = {}, -- [Model] = { hum, root, player, ally }
	charBodyFolders = {},
	folderConnections = {},
	lastFolderScan = 0,
	lastChamsTick = 0,
	lastStaminaTick = 0,
	lastStaminaGcScan = 0,

	chamsEnabled = false,
	chamsIgnoreTeammates = false,
	chamsEnemyColor = Color3.fromRGB(255, 55, 45),
	chamsAllyColor = Color3.fromRGB(65, 160, 255),
	chamsFillTransparency = 0.5,
	chamsOutlineTransparency = 0.0,
	chamsFolder = nil,
	chamEntries = {}, -- [Model] = Highlight

	hudEnabled = true,
	hudDrawing = nil,
	lastHudUpdate = 0,
	fpsSmoothed = 60,

	-- Utility
	antiAfkEnabled = true,
	antiAfkConnection = nil,
	noclipEnabled = false,
	characterParts = {},
	noclipOriginalCollide = {}, -- [BasePart] = boolean
	infiniteStaminaEnabled = false,
	lootMagnetEnabled = false,
	lootRadius = 35,
	lastLootTick = 0,
	fastBuildEnabled = false,
	originalPromptDurations = {}, -- [ProximityPrompt] = number
	lastBuildTick = 0,
	accentColor = THEMES["Scorched Earth"]["Accent"],
}

local function disconnectList(list)
	for index = #list, 1, -1 do
		local conn = list[index]
		if conn and conn.Connected then
			conn:Disconnect()
		end
		list[index] = nil
	end
end

local function trackConnection(list, connection)
	if connection then
		table.insert(list, connection)
	end
	return connection
end

local function getUiRoot()
	if type(gethui) == "function" then
		local ok, hui = pcall(gethui)
		if ok and hui then
			return hui
		end
	end
	return CoreGui
end

local DRAWING_FONT_MAP = {
	[0] = Enum.Font.Gotham,
	[1] = Enum.Font.SourceSans,
	[2] = Enum.Font.Code,
	[3] = Enum.Font.RobotoMono,
}

local function destroyDrawingLayer()
	if state.drawingGui then
		pcall(function()
			state.drawingGui:Destroy()
		end)
		state.drawingGui = nil
	end
	state.drawingProvider = nil
end

local function ensureDrawingLayer()
	if state.drawingGui and state.drawingGui.Parent then
		return state.drawingGui
	end
	local root = getUiRoot()
	local existing = root:FindFirstChild("JewsploitDrawingLayer")
	if existing then
		existing:Destroy()
	end
	local gui = Instance.new("ScreenGui")
	gui.Name = "JewsploitDrawingLayer"
	gui.IgnoreGuiInset = true
	gui.ResetOnSpawn = false
	gui.DisplayOrder = 2147483647
	gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	local okParent = pcall(function()
		gui.Parent = root
	end)
	if not okParent or not gui.Parent then
		local pg = state.localPlayer and state.localPlayer:FindFirstChildOfClass("PlayerGui")
		if pg then
			gui.Parent = pg
		end
	end
	state.drawingGui = gui
	return gui
end

local function createScreenGuiDrawingProvider()
	local layer = ensureDrawingLayer()
	local provider = {}
	local imageAssetCache = {}

	local function resolveFont(fontVal)
		if typeof(fontVal) == "EnumItem" then
			return fontVal
		end
		return DRAWING_FONT_MAP[tonumber(fontVal) or 2] or Enum.Font.Code
	end

	local function positionLineFrame(frame, pA, pB, thickness, color, transparency, visible, zindex)
		local delta = pB - pA
		local length = delta.Magnitude
		local mid = (pA + pB) * 0.5
		frame.Position = UDim2.fromOffset(mid.X, mid.Y)
		frame.Size = UDim2.fromOffset(math.max(1, length), math.max(1, thickness))
		frame.Rotation = math.deg(math.atan2(delta.Y, delta.X))
		frame.BackgroundColor3 = color
		frame.BackgroundTransparency = 1 - math.clamp(transparency, 0, 1)
		frame.Visible = visible and length > 0.25
		frame.ZIndex = zindex
	end

	function provider.new(class)
		local props = {
			Visible = false,
			ZIndex = 0,
			Transparency = 1,
			Color = Color3.new(1, 1, 1),
			Position = Vector2.zero,
			Size = class == "Text" and 13 or Vector2.zero,
			Filled = false,
			Thickness = 1,
			Text = "",
			Font = 2,
			Center = false,
			Outline = false,
			OutlineColor = Color3.new(0, 0, 0),
			From = Vector2.zero,
			To = Vector2.zero,
			Radius = 0,
			NumSides = 24,
			PointA = Vector2.zero,
			PointB = Vector2.zero,
			PointC = Vector2.zero,
			PointD = Vector2.zero,
			Data = "",
			Rounding = 0,
		}

		local mainObj = nil
		local stroke = nil
		local corner = nil
		local triEdges = nil
		local quadEdges = nil
		local removed = false

		if class == "Square" then
			local frame = Instance.new("Frame")
			frame.BorderSizePixel = 0
			frame.Active = false
			frame.Visible = false
			frame.Parent = layer
			stroke = Instance.new("UIStroke")
			stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
			stroke.Enabled = false
			stroke.Parent = frame
			mainObj = frame
		elseif class == "Text" then
			local label = Instance.new("TextLabel")
			label.BackgroundTransparency = 1
			label.BorderSizePixel = 0
			label.Active = false
			label.Visible = false
			label.TextYAlignment = Enum.TextYAlignment.Top
			label.Parent = layer
			mainObj = label
		elseif class == "Image" then
			local img = Instance.new("ImageLabel")
			img.BackgroundTransparency = 1
			img.BorderSizePixel = 0
			img.Active = false
			img.Visible = false
			img.ImageTransparency = 1
			img.ScaleType = Enum.ScaleType.Stretch
			img.Parent = layer
			mainObj = img
		elseif class == "Line" then
			local lineFrame = Instance.new("Frame")
			lineFrame.AnchorPoint = Vector2.new(0.5, 0.5)
			lineFrame.BorderSizePixel = 0
			lineFrame.Active = false
			lineFrame.Visible = false
			lineFrame.Parent = layer
			mainObj = lineFrame
		elseif class == "Circle" then
			local circleFrame = Instance.new("Frame")
			circleFrame.AnchorPoint = Vector2.new(0.5, 0.5)
			circleFrame.BorderSizePixel = 0
			circleFrame.Active = false
			circleFrame.Visible = false
			circleFrame.Parent = layer
			corner = Instance.new("UICorner")
			corner.CornerRadius = UDim.new(1, 0)
			corner.Parent = circleFrame
			stroke = Instance.new("UIStroke")
			stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
			stroke.Enabled = false
			stroke.Parent = circleFrame
			mainObj = circleFrame
		elseif class == "Triangle" then
			triEdges = {}
			for idx = 1, 3 do
				local edge = Instance.new("Frame")
				edge.AnchorPoint = Vector2.new(0.5, 0.5)
				edge.BorderSizePixel = 0
				edge.Active = false
				edge.Visible = false
				edge.Parent = layer
				triEdges[idx] = edge
			end
		elseif class == "Quad" then
			quadEdges = {}
			for idx = 1, 4 do
				local edge = Instance.new("Frame")
				edge.AnchorPoint = Vector2.new(0.5, 0.5)
				edge.BorderSizePixel = 0
				edge.Active = false
				edge.Visible = false
				edge.Parent = layer
				quadEdges[idx] = edge
			end
		end

		local cachedTextKey = nil
		local cachedBounds = Vector2.zero
		local lastRenderedVisible = nil

		local function computeTextBounds()
			local fontEnum = resolveFont(props.Font)
			local sizeNum = math.max(1, tonumber(props.Size) or 13)
			local textStr = tostring(props.Text or "")
			local key = textStr .. "\0" .. tostring(sizeNum) .. "\0" .. tostring(fontEnum.Value)
			if key == cachedTextKey then
				return cachedBounds
			end
			cachedTextKey = key
			local ok, bounds = pcall(function()
				return TextService:GetTextSize(textStr, sizeNum, fontEnum, Vector2.new(10000, 10000))
			end)
			if ok and typeof(bounds) == "Vector2" then
				cachedBounds = bounds
				return cachedBounds
			end
			cachedBounds = Vector2.new(#textStr * (sizeNum * 0.55), sizeNum)
			return cachedBounds
		end

		local function sync()
			if removed then
				return
			end
			local alpha = 1 - math.clamp(tonumber(props.Transparency) or 1, 0, 1)
			local z = math.floor(tonumber(props.ZIndex) or 0)
			local vis = props.Visible == true and alpha < 1

			if not vis and lastRenderedVisible == false then
				return
			end
			lastRenderedVisible = vis

			if class == "Square" and mainObj then
				if not vis then
					mainObj.Visible = false
					stroke.Enabled = false
					return
				end
				local pos = typeof(props.Position) == "Vector2" and props.Position or Vector2.zero
				local sz = typeof(props.Size) == "Vector2" and props.Size or Vector2.zero
				mainObj.Position = UDim2.fromOffset(pos.X, pos.Y)
				mainObj.Size = UDim2.fromOffset(math.max(0, sz.X), math.max(0, sz.Y))
				mainObj.ZIndex = z
				mainObj.Visible = true
				if props.Filled then
					mainObj.BackgroundColor3 = props.Color
					mainObj.BackgroundTransparency = alpha
					stroke.Enabled = false
				else
					mainObj.BackgroundTransparency = 1
					stroke.Color = props.Color
					stroke.Thickness = math.max(1, tonumber(props.Thickness) or 1)
					stroke.Transparency = alpha
					stroke.Enabled = true
				end
			elseif class == "Text" and mainObj then
				if not vis then
					mainObj.Visible = false
					return
				end
				local pos = typeof(props.Position) == "Vector2" and props.Position or Vector2.zero
				local fontEnum = resolveFont(props.Font)
				local sizeNum = math.max(1, tonumber(props.Size) or 13)
				local bounds = computeTextBounds()
				mainObj.Text = tostring(props.Text or "")
				mainObj.TextSize = sizeNum
				mainObj.Font = fontEnum
				mainObj.TextColor3 = props.Color
				mainObj.TextTransparency = alpha
				mainObj.TextStrokeColor3 = props.OutlineColor or Color3.new(0, 0, 0)
				mainObj.TextStrokeTransparency = props.Outline and alpha or 1
				mainObj.AnchorPoint = props.Center and Vector2.new(0.5, 0) or Vector2.new(0, 0)
				mainObj.TextXAlignment = props.Center and Enum.TextXAlignment.Center or Enum.TextXAlignment.Left
				mainObj.Position = UDim2.fromOffset(pos.X, pos.Y)
				mainObj.Size = UDim2.fromOffset(math.ceil(bounds.X) + 4, math.ceil(bounds.Y) + 2)
				mainObj.ZIndex = z
				mainObj.Visible = true
			elseif class == "Image" and mainObj then
				if not vis then
					mainObj.Visible = false
					return
				end
				local pos = typeof(props.Position) == "Vector2" and props.Position or Vector2.zero
				local sz = typeof(props.Size) == "Vector2" and props.Size or Vector2.zero
				mainObj.Position = UDim2.fromOffset(pos.X, pos.Y)
				mainObj.Size = UDim2.fromOffset(math.max(0, sz.X), math.max(0, sz.Y))
				mainObj.ZIndex = z
				mainObj.Visible = true
				mainObj.ImageTransparency = mainObj.Image ~= "" and alpha or 1
			elseif class == "Line" and mainObj then
				if not vis then
					mainObj.Visible = false
					return
				end
				local pA = typeof(props.From) == "Vector2" and props.From or Vector2.zero
				local pB = typeof(props.To) == "Vector2" and props.To or Vector2.zero
				positionLineFrame(mainObj, pA, pB, tonumber(props.Thickness) or 1, props.Color, tonumber(props.Transparency) or 1, true, z)
			elseif class == "Circle" and mainObj then
				if not vis then
					mainObj.Visible = false
					stroke.Enabled = false
					return
				end
				local pos = typeof(props.Position) == "Vector2" and props.Position or Vector2.zero
				local r = math.max(0, tonumber(props.Radius) or 0)
				mainObj.Position = UDim2.fromOffset(pos.X, pos.Y)
				mainObj.Size = UDim2.fromOffset(r * 2, r * 2)
				mainObj.ZIndex = z
				mainObj.Visible = true
				if props.Filled then
					mainObj.BackgroundColor3 = props.Color
					mainObj.BackgroundTransparency = alpha
					stroke.Enabled = false
				else
					mainObj.BackgroundTransparency = 1
					stroke.Color = props.Color
					stroke.Thickness = math.max(1, tonumber(props.Thickness) or 1)
					stroke.Transparency = alpha
					stroke.Enabled = true
				end
			elseif class == "Triangle" and triEdges then
				if not vis then
					for idx = 1, 3 do
						triEdges[idx].Visible = false
					end
					return
				end
				local pA = typeof(props.PointA) == "Vector2" and props.PointA or Vector2.zero
				local pB = typeof(props.PointB) == "Vector2" and props.PointB or Vector2.zero
				local pC = typeof(props.PointC) == "Vector2" and props.PointC or Vector2.zero
				local th = tonumber(props.Thickness) or 1.5
				local tr = tonumber(props.Transparency) or 1
				positionLineFrame(triEdges[1], pA, pB, th, props.Color, tr, true, z)
				positionLineFrame(triEdges[2], pB, pC, th, props.Color, tr, true, z)
				positionLineFrame(triEdges[3], pC, pA, th, props.Color, tr, true, z)
			elseif class == "Quad" and quadEdges then
				if not vis then
					for idx = 1, 4 do
						quadEdges[idx].Visible = false
					end
					return
				end
				local pA = typeof(props.PointA) == "Vector2" and props.PointA or Vector2.zero
				local pB = typeof(props.PointB) == "Vector2" and props.PointB or Vector2.zero
				local pC = typeof(props.PointC) == "Vector2" and props.PointC or Vector2.zero
				local pD = typeof(props.PointD) == "Vector2" and props.PointD or Vector2.zero
				local th = tonumber(props.Thickness) or 2
				local tr = tonumber(props.Transparency) or 1
				positionLineFrame(quadEdges[1], pA, pB, th, props.Color, tr, true, z)
				positionLineFrame(quadEdges[2], pB, pC, th, props.Color, tr, true, z)
				positionLineFrame(quadEdges[3], pC, pD, th, props.Color, tr, true, z)
				positionLineFrame(quadEdges[4], pD, pA, th, props.Color, tr, true, z)
			end
		end

		local function applyImageData(dataStr)
			if class ~= "Image" or not mainObj or type(dataStr) ~= "string" or #dataStr == 0 then
				return
			end
			if string.sub(dataStr, 1, 13) == "rbxassetid://" or string.sub(dataStr, 1, 10) == "rbxasset://" then
				mainObj.Image = dataStr
				return
			end
			if type(getcustomasset) == "function" and type(writefile) == "function" then
				local cacheKey = tostring(#dataStr) .. ":" .. string.sub(dataStr, 1, 32)
				local cachedUrl = imageAssetCache[cacheKey]
				if not cachedUrl then
					state.drawingAssetCounter = state.drawingAssetCounter + 1
					local fileName = string.format("Jewsploit/assets/shim_%d.png", state.drawingAssetCounter)
					local okWrite = pcall(writefile, fileName, dataStr)
					if okWrite then
						local okAsset, assetUrl = pcall(getcustomasset, fileName)
						if okAsset and type(assetUrl) == "string" and #assetUrl > 0 then
							cachedUrl = assetUrl
							imageAssetCache[cacheKey] = cachedUrl
						end
					end
				end
				if cachedUrl then
					mainObj.Image = cachedUrl
				end
			end
		end

		local obj = {}
		function obj:BatchSet(updates)
			if removed or type(updates) ~= "table" then
				return
			end
			for k, v in pairs(updates) do
				props[k] = v
			end
			sync()
		end
		function obj:Remove()
			if removed then
				return
			end
			removed = true
			if mainObj then
				pcall(function()
					mainObj:Destroy()
				end)
				mainObj = nil
			end
			if triEdges then
				for _, edge in ipairs(triEdges) do
					pcall(function()
						edge:Destroy()
					end)
				end
				triEdges = nil
			end
			if quadEdges then
				for _, edge in ipairs(quadEdges) do
					pcall(function()
						edge:Destroy()
					end)
				end
				quadEdges = nil
			end
		end
		obj.Destroy = obj.Remove

		setmetatable(obj, {
			__index = function(_, key)
				if key == "TextBounds" and class == "Text" then
					return computeTextBounds()
				end
				return props[key]
			end,
			__newindex = function(_, key, val)
				if removed then
					return
				end
				props[key] = val
				if key == "Data" and class == "Image" then
					applyImageData(val)
				end
				sync()
			end,
		})

		sync()
		return obj
	end

	return provider
end

local function hasDrawingAPI()
	if state.drawingProvider then
		return true
	end
	return type(Drawing) == "table" and type(Drawing.new) == "function"
end

local function safeDrawingNew(kind, props)
	local provider = state.drawingProvider or Drawing
	if type(provider) ~= "table" or type(provider.new) ~= "function" then
		return nil
	end
	local ok, obj = pcall(provider.new, kind)
	if not ok or not obj then
		return nil
	end
	if type(props) == "table" then
		for k, v in pairs(props) do
			pcall(function()
				obj[k] = v
			end)
		end
	end
	return obj
end

local function safeDrawingRemove(obj)
	if not obj then
		return
	end
	pcall(function()
		obj.Visible = false
		obj:Remove()
	end)
end

local function notify(message, duration, color)
	local lib = state.library
	if not lib or state.destroyed or type(lib.SendNotification) ~= "function" then
		return
	end
	pcall(function()
		lib:SendNotification(tostring(message), duration or 3.5, color)
	end)
end

local function setToggleUI(toggle, value, skipCallback)
	if type(toggle) ~= "table" or type(toggle.SetState) ~= "function" then
		return
	end
	pcall(function()
		toggle:SetState(value == true, skipCallback == true)
	end)
end

local function waitForLocalPlayer()
	local player = Players.LocalPlayer
	while not player do
		Players:GetPropertyChangedSignal("LocalPlayer"):Wait()
		player = Players.LocalPlayer
	end
	return player
end

local function isTeammate(player)
	local localPlayer = state.localPlayer
	if not localPlayer or not player or player == localPlayer then
		return false
	end
	if localPlayer.Team ~= nil and player.Team ~= nil then
		return localPlayer.Team == player.Team
	end
	if localPlayer.TeamColor ~= nil and player.TeamColor ~= nil and not localPlayer.Neutral and not player.Neutral then
		return localPlayer.TeamColor == player.TeamColor
	end
	return false
end

local function systemNotify(title, text, duration)
	pcall(function()
		StarterGui:SetCore("SendNotification", {
			Title = tostring(title or "Jewsploit"),
			Text = tostring(text or ""),
			Duration = duration or 6,
		})
	end)
end

local function replaceLiteral(haystack, needle, replacement)
	local startIdx, endIdx = string.find(haystack, needle, 1, true)
	if not startIdx then
		return haystack, false
	end
	return string.sub(haystack, 1, startIdx - 1) .. replacement .. string.sub(haystack, endIdx + 1), true
end

local INLINE_SIGNAL_EXPR = [[(function()
	local Signal = {}
	Signal.__index = Signal

	function Signal.new()
		return setmetatable({ _connections = {} }, Signal)
	end

	function Signal:Connect(fn)
		local conn = {
			Connected = true,
			_fn = fn,
			_signal = self,
		}
		function conn:Disconnect()
			if not self.Connected then
				return
			end
			self.Connected = false
			local list = self._signal._connections
			for idx = #list, 1, -1 do
				if list[idx] == self then
					table.remove(list, idx)
					break
				end
			end
		end
		conn.Destroy = conn.Disconnect
		table.insert(self._connections, conn)
		return conn
	end

	function Signal:Fire(...)
		local snapshot = table.clone(self._connections)
		for _, conn in ipairs(snapshot) do
			if conn.Connected and type(conn._fn) == "function" then
				task.spawn(conn._fn, ...)
			end
		end
	end

	function Signal:Wait()
		local running = coroutine.running()
		local conn
		conn = self:Connect(function(...)
			conn:Disconnect()
			task.spawn(running, ...)
		end)
		return coroutine.yield()
	end

	function Signal:Destroy()
		for idx = #self._connections, 1, -1 do
			self._connections[idx].Connected = false
			self._connections[idx] = nil
		end
	end

	return Signal
end)()]]

local SAFE_SCREENGUI_PARENT = [[(function()
	local okCore = pcall(function()
		screenGui.Parent = game:GetService('CoreGui')
	end)
	if not okCore then
		local okHui, hui = pcall(function()
			return gethui and gethui()
		end)
		if okHui and hui then
			screenGui.Parent = hui
		else
			local pg = game:GetService('Players').LocalPlayer and game:GetService('Players').LocalPlayer:FindFirstChildOfClass('PlayerGui')
			if pg then
				screenGui.Parent = pg
			end
		end
	end
end)();]]

local function buildTokyoLibEnv(chunk, drawingProvider)
	local vfsFiles = {}
	local vfsFolders = {}

	local chunkEnv = (type(getfenv) == "function" and getfenv(chunk)) or _G
	local genv = (type(getgenv) == "function" and getgenv()) or nil
	local env = {}

	if type(drawingProvider) == "table" then
		env.Drawing = drawingProvider
	end
	if type(printconsole) ~= "function" then
		env.printconsole = function(msg)
			warn("[TokyoLib] " .. tostring(msg))
		end
	end
	if type(setclipboard) ~= "function" then
		env.setclipboard = function() end
	end
	if type(makefolder) ~= "function" then
		env.makefolder = function(path)
			vfsFolders[tostring(path)] = true
		end
	end
	if type(isfolder) ~= "function" then
		env.isfolder = function(path)
			return vfsFolders[tostring(path)] == true
		end
	end
	if type(isfile) ~= "function" then
		env.isfile = function(path)
			return vfsFiles[tostring(path)] ~= nil
		end
	end
	if type(writefile) ~= "function" then
		env.writefile = function(path, content)
			vfsFiles[tostring(path)] = tostring(content or "")
		end
	end
	if type(readfile) ~= "function" then
		env.readfile = function(path)
			return vfsFiles[tostring(path)] or ""
		end
	end
	if type(listfiles) ~= "function" then
		env.listfiles = function(dir)
			local prefix = tostring(dir) .. "/"
			local results = {}
			for k in pairs(vfsFiles) do
				if string.sub(k, 1, #prefix) == prefix then
					table.insert(results, k)
				end
			end
			return results
		end
	end
	if type(delfile) ~= "function" then
		env.delfile = function(path)
			vfsFiles[tostring(path)] = nil
		end
	end

	return setmetatable(env, {
		__index = function(_, key)
			if genv ~= nil then
				local val = genv[key]
				if val ~= nil then
					return val
				end
			end
			return chunkEnv[key]
		end,
		__newindex = function(_, key, val)
			chunkEnv[key] = val
		end,
	})
end

local function loadTokyoLib(startupArgs, drawingProvider)
	local okFetch, sourceOrErr = pcall(function()
		return game:HttpGet(TOKYO_LIB_URL)
	end)
	if not okFetch or type(sourceOrErr) ~= "string" or #sourceOrErr == 0 then
		return nil, string.format("failed to fetch Tokyo Lib: %s", tostring(sourceOrErr))
	end

	-- Patch the dead drillygzzly/Other/main/1414 URL (returns HTTP 404) with an inline Signal class.
	local patchedSource, replacedSignal = replaceLiteral(sourceOrErr, DEAD_SIGNAL_EXPR, INLINE_SIGNAL_EXPR)
	if not replacedSignal then
		warn("[Jewsploit] Tokyo Lib signal pattern not found; proceeding with upstream source")
	end
	patchedSource = replaceLiteral(patchedSource, DEAD_SCREENGUI_PARENT, SAFE_SCREENGUI_PARENT)

	local chunk, loadErr = loadstring(patchedSource)
	if type(chunk) ~= "function" then
		return nil, string.format("failed to compile Tokyo Lib: %s", tostring(loadErr))
	end

	if type(setfenv) == "function" then
		pcall(setfenv, chunk, buildTokyoLibEnv(chunk, drawingProvider))
	end

	local okRun, libOrErr = pcall(chunk, startupArgs)
	if not okRun then
		return nil, string.format("failed to run Tokyo Lib: %s", tostring(libOrErr))
	end

	local lib = libOrErr
	if type(lib) ~= "table" and type(getgenv) == "function" then
		local env = getgenv()
		if type(env) == "table" and type(env.library) == "table" then
			lib = env.library
		end
	end
	if type(lib) ~= "table" then
		return nil, "Tokyo Lib did not return a library table"
	end

	return lib, nil
end

-- ============================================================================
-- Weapon / Combat Instrumentation (Instant Reload & No Recoil)
-- ============================================================================

local RELOAD_KEYS = {
	ReloadTime = 0,
	ReloadSpeed = 0,
	ReloadDuration = 0,
	EquipTime = 0,
}

local RECOIL_KEYS = {
	Recoil = 0,
	RecoilX = 0,
	RecoilY = 0,
	RecoilZ = 0,
	CameraRecoil = 0,
	HorizontalRecoil = 0,
	VerticalRecoil = 0,
	Kick = 0,
	KickBack = 0,
	Sway = 0,
	WeaponSway = 0,
	Spread = 0,
	MinSpread = 0,
	MaxSpread = 0,
	Bloom = 0,
}

local function cacheInstanceValue(inst)
	if not state.originalWeaponValues[inst] then
		state.originalWeaponValues[inst] = inst.Value
	end
end

local function cacheInstanceAttribute(inst, attrName, attrVal)
	local bucket = state.originalWeaponAttributes[inst]
	if not bucket then
		bucket = {}
		state.originalWeaponAttributes[inst] = bucket
	end
	if bucket[attrName] == nil then
		bucket[attrName] = attrVal
	end
end

local function restoreWeaponOverrides()
	for inst, origValue in pairs(state.originalWeaponValues) do
		if inst and inst.Parent then
			pcall(function()
				inst.Value = origValue
			end)
		end
		state.originalWeaponValues[inst] = nil
	end

	for inst, attrs in pairs(state.originalWeaponAttributes) do
		if inst and inst.Parent then
			for attrName, origVal in pairs(attrs) do
				pcall(function()
					inst:SetAttribute(attrName, origVal)
				end)
			end
		end
		state.originalWeaponAttributes[inst] = nil
	end

	for tbl, origFields in pairs(state.originalGcTables) do
		if type(tbl) == "table" then
			for key, origVal in pairs(origFields) do
				pcall(function()
					tbl[key] = origVal
				end)
			end
		end
		state.originalGcTables[tbl] = nil
	end
end

local function applyWeaponConfigToContainer(container)
	if not container or not container.Parent then
		return 0
	end

	local patched = 0

	if state.instantReloadEnabled or state.noRecoilEnabled then
		for attrName, attrVal in pairs(container:GetAttributes()) do
			if type(attrVal) == "number" then
				if state.instantReloadEnabled and RELOAD_KEYS[attrName] ~= nil then
					cacheInstanceAttribute(container, attrName, attrVal)
					container:SetAttribute(attrName, RELOAD_KEYS[attrName])
					patched = patched + 1
				elseif state.noRecoilEnabled and RECOIL_KEYS[attrName] ~= nil then
					cacheInstanceAttribute(container, attrName, attrVal)
					container:SetAttribute(attrName, RECOIL_KEYS[attrName])
					patched = patched + 1
				end
			elseif state.instantReloadEnabled and attrName == "Reloading" and attrVal == true then
				container:SetAttribute("Reloading", false)
			end
		end
	end

	for _, desc in ipairs(container:GetDescendants()) do
		if desc:IsA("NumberValue") or desc:IsA("IntValue") then
			if state.instantReloadEnabled and RELOAD_KEYS[desc.Name] ~= nil then
				cacheInstanceValue(desc)
				desc.Value = RELOAD_KEYS[desc.Name]
				patched = patched + 1
			elseif state.noRecoilEnabled and RECOIL_KEYS[desc.Name] ~= nil then
				cacheInstanceValue(desc)
				desc.Value = RECOIL_KEYS[desc.Name]
				patched = patched + 1
			end
		elseif state.instantReloadEnabled and desc:IsA("BoolValue") and desc.Name == "Reloading" and desc.Value then
			desc.Value = false
		end

		for attrName, attrVal in pairs(desc:GetAttributes()) do
			if type(attrVal) == "number" then
				if state.instantReloadEnabled and RELOAD_KEYS[attrName] ~= nil then
					cacheInstanceAttribute(desc, attrName, attrVal)
					desc:SetAttribute(attrName, RELOAD_KEYS[attrName])
					patched = patched + 1
				elseif state.noRecoilEnabled and RECOIL_KEYS[attrName] ~= nil then
					cacheInstanceAttribute(desc, attrName, attrVal)
					desc:SetAttribute(attrName, RECOIL_KEYS[attrName])
					patched = patched + 1
				end
			end
		end
	end

	return patched
end

local function applyWeaponConfigToGc()
	if type(getgc) ~= "function" then
		return 0
	end

	local ok, gcObjects = pcall(getgc, true)
	if not ok or type(gcObjects) ~= "table" then
		return 0
	end

	local patched = 0
	for _, obj in ipairs(gcObjects) do
		if type(obj) == "table" then
			local looksLikeWeapon = rawget(obj, "ReloadTime") ~= nil
				or rawget(obj, "Recoil") ~= nil
				or rawget(obj, "Spread") ~= nil
				or rawget(obj, "Ammo") ~= nil
				or rawget(obj, "FireRate") ~= nil

			if looksLikeWeapon then
				local backup = state.originalGcTables[obj]
				if not backup then
					backup = {}
					state.originalGcTables[obj] = backup
				end

				if state.instantReloadEnabled then
					for key, target in pairs(RELOAD_KEYS) do
						local current = rawget(obj, key)
						if type(current) == "number" then
							if backup[key] == nil then
								backup[key] = current
							end
							rawset(obj, key, target)
							patched = patched + 1
						end
					end
				end

				if state.noRecoilEnabled then
					for key, target in pairs(RECOIL_KEYS) do
						local current = rawget(obj, key)
						if type(current) == "number" then
							if backup[key] == nil then
								backup[key] = current
							end
							rawset(obj, key, target)
							patched = patched + 1
						elseif typeof(current) == "Vector2" then
							if backup[key] == nil then
								backup[key] = current
							end
							rawset(obj, key, Vector2.zero)
							patched = patched + 1
						elseif typeof(current) == "Vector3" then
							if backup[key] == nil then
								backup[key] = current
							end
							rawset(obj, key, Vector3.zero)
							patched = patched + 1
						end
					end
				end
			end
		end
	end

	return patched
end

local function scanAndPatchWeapons()
	local total = 0
	if state.character then
		total = total + applyWeaponConfigToContainer(state.character)
	end
	if state.localPlayer then
		local backpack = state.localPlayer:FindFirstChildOfClass("Backpack")
		if backpack then
			total = total + applyWeaponConfigToContainer(backpack)
		end
	end
	if Workspace.CurrentCamera then
		total = total + applyWeaponConfigToContainer(Workspace.CurrentCamera)
	end
	total = total + applyWeaponConfigToGc()
	return total
end

local function dumpDataModelScan()
	local lines = {}
	local function addLine(fmt, ...)
		table.insert(lines, string.format(fmt, ...))
	end

	addLine("PlaceId=%d PlaceVersion=%d", game.PlaceId, game.PlaceVersion)
	addLine("LocalPlayer=%s Team=%s", state.localPlayer and state.localPlayer.Name or "nil", state.localPlayer and state.localPlayer.Team and state.localPlayer.Team.Name or "nil")

	if state.localPlayer then
		local attrList = {}
		for k, v in pairs(state.localPlayer:GetAttributes()) do
			table.insert(attrList, string.format("%s=%s", k, tostring(v)))
		end
		addLine("PlayerAttributes: %s", table.concat(attrList, ", "))
	end

	if state.character then
		local charChildren = {}
		for _, c in ipairs(state.character:GetChildren()) do
			table.insert(charChildren, string.format("%s(%s)", c.Name, c.ClassName))
		end
		addLine("Character=%s Children: %s", state.character:GetFullName(), table.concat(charChildren, ", "))
	else
		addLine("Character=nil")
	end

	if Workspace.CurrentCamera then
		local subj = Workspace.CurrentCamera.CameraSubject
		addLine("CameraSubject: %s", subj and (subj:GetFullName() .. "(" .. subj.ClassName .. ")") or "nil")
		local camChildren = {}
		for _, c in ipairs(Workspace.CurrentCamera:GetChildren()) do
			table.insert(camChildren, string.format("%s(%s)", c.Name, c.ClassName))
		end
		addLine("CameraChildren: %s", table.concat(camChildren, ", "))
	end

	local wsChildren = {}
	local sampledRig = false
	local sampledNamed = false
	for _, c in ipairs(Workspace:GetChildren()) do
		if c:IsA("Folder") then
			local kids = c:GetChildren()
			if #kids > 0 then
				local hasHum = false
				local sample = {}
				for idx, k in ipairs(kids) do
					if k:IsA("Model") and k:FindFirstChildOfClass("Humanoid") then
						hasHum = true
						if not sampledRig and (k:FindFirstChild("head") or k:FindFirstChild("Head") or k:FindFirstChild("HumanoidRootPart")) then
							sampledRig = true
							local parts = {}
							for _, p in ipairs(k:GetChildren()) do
								table.insert(parts, string.format("%s(%s)", p.Name, p.ClassName))
							end
							addLine("SampleCharacterRig(%s): %s", k:GetFullName(), table.concat(parts, ", "))
						end
					elseif not sampledNamed and k:IsA("Model") and k.Name ~= "Model" and string.match(k.Name, "%d+$") then
						sampledNamed = true
						local sub = {}
						for _, p in ipairs(k:GetChildren()) do
							if p.Name == "apparel" then
								local appKids = {}
								for _, ak in ipairs(p:GetChildren()) do
									if #appKids < 8 then
										table.insert(appKids, string.format("%s(%s)", ak.Name, ak.ClassName))
									end
								end
								table.insert(sub, string.format("apparel(Folder:[%s])", table.concat(appKids, ",")))
							else
								table.insert(sub, string.format("%s(%s)", p.Name, p.ClassName))
							end
						end
						local rigAttrs = {}
						for ak, av in pairs(k:GetAttributes()) do
							table.insert(rigAttrs, string.format("%s=%s", ak, tostring(av)))
						end
						addLine("SampleNamedModel(%s) attrs=[%s]: %s", k:GetFullName(), table.concat(rigAttrs, ","), table.concat(sub, ", "))
					end
					if idx <= 5 then
						table.insert(sample, string.format("%s(%s)", k.Name, k.ClassName))
					end
				end
				table.insert(wsChildren, string.format("%s[#%d hum=%s: %s]", c.Name, #kids, tostring(hasHum), table.concat(sample, ",")))
			end
		elseif c:IsA("Model") then
			table.insert(wsChildren, string.format("%s(Model)", c.Name))
		end
	end
	addLine("WorkspaceNonEmpty(%d): %s", #wsChildren, table.concat(wsChildren, " | "))

	if type(getgc) == "function" then
		local okGc, gcList = pcall(getgc, true)
		if okGc and type(gcList) == "table" then
			local gcSamples = {}
			for _, obj in ipairs(gcList) do
				if type(obj) == "table" and obj ~= RELOAD_KEYS and obj ~= RECOIL_KEYS and #gcSamples < 20 then
					if rawget(obj, "ReloadTime") ~= nil or rawget(obj, "Recoil") ~= nil or rawget(obj, "Stamina") ~= nil or rawget(obj, "stamina") ~= nil or rawget(obj, "Spread") ~= nil or rawget(obj, "FireRate") ~= nil or rawget(obj, "Ammo") ~= nil or rawget(obj, "ammo") ~= nil or rawget(obj, "reloadTime") ~= nil or rawget(obj, "recoil") ~= nil or rawget(obj, "spread") ~= nil then
						local keys = {}
						for k in pairs(obj) do
							if #keys < 12 then
								table.insert(keys, tostring(k))
							end
						end
						table.insert(gcSamples, "{" .. table.concat(keys, ",") .. "}")
					end
				end
			end
			addLine("GcWeaponStaminaSamples(%d): %s", #gcSamples, table.concat(gcSamples, " ; "))
		end
	end

	local rsTop = {}
	for _, d in ipairs(ReplicatedStorage:GetChildren()) do
		if #rsTop < 40 then
			table.insert(rsTop, string.format("%s(%s)", d.Name, d.ClassName))
		end
	end
	addLine("ReplicatedStorageTop(%d): %s", #rsTop, table.concat(rsTop, ", "))

	local remotes = {}
	for _, desc in ipairs(ReplicatedStorage:GetDescendants()) do
		if (desc:IsA("RemoteEvent") or desc:IsA("RemoteFunction") or desc:IsA("UnreliableRemoteEvent")) and #remotes < 60 then
			table.insert(remotes, string.format("%s(%s)", desc:GetFullName(), desc.ClassName))
		end
	end
	addLine("ReplicatedStorageRemotes(%d): %s", #remotes, table.concat(remotes, "; "))

	if state.localPlayer then
		local ps = state.localPlayer:FindFirstChildOfClass("PlayerScripts")
		if ps then
			local scripts = {}
			for _, d in ipairs(ps:GetDescendants()) do
				if (d:IsA("LocalScript") or d:IsA("ModuleScript")) and #scripts < 40 then
					table.insert(scripts, d.Name)
				end
			end
			addLine("PlayerScripts: %s", table.concat(scripts, ", "))
		end
		local pg = state.localPlayer:FindFirstChildOfClass("PlayerGui")
		if pg then
			local guis = {}
			for _, g in ipairs(pg:GetChildren()) do
				if #guis < 30 then
					table.insert(guis, string.format("%s(%s)", g.Name, g.ClassName))
				end
			end
			addLine("PlayerGui: %s", table.concat(guis, ", "))
		end
	end

	local report = table.concat(lines, "\n")
	if type(writefile) == "function" then
		pcall(function()
			if type(makefolder) == "function" then
				makefolder("Jewsploit")
			end
			writefile("Jewsploit/scan.txt", report)
		end)
	end
	return report
end

-- ============================================================================
-- Movement (Speed, Sprint, Super/Double Jump, Fall Immunity, Fly)
-- ============================================================================

local function captureOriginalMovement(humanoid)
	if not humanoid or state.originalStats.captured then
		return
	end
	state.originalStats.walkSpeed = humanoid.WalkSpeed
	state.originalStats.jumpPower = humanoid.JumpPower
	state.originalStats.jumpHeight = humanoid.JumpHeight
	state.originalStats.useJumpPower = humanoid.UseJumpPower
	state.originalStats.captured = true
end

local function computeEffectiveWalkSpeed()
	local base = state.speedHackEnabled and state.walkSpeed or state.originalStats.walkSpeed
	if state.sprintEnabled and UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then
		return math.clamp(base * state.sprintMultiplier, 0, 500)
	end
	return base
end

local function applyMovementStats(humanoid)
	if not humanoid or not humanoid.Parent or state.applyingMovement then
		return
	end
	captureOriginalMovement(humanoid)
	state.applyingMovement = true

	if state.speedMode == "Humanoid" and (state.speedHackEnabled or (state.sprintEnabled and UserInputService:IsKeyDown(Enum.KeyCode.LeftShift))) then
		humanoid.WalkSpeed = computeEffectiveWalkSpeed()
	else
		humanoid.WalkSpeed = state.originalStats.walkSpeed
	end

	if state.superJumpEnabled then
		humanoid.UseJumpPower = true
		humanoid.JumpPower = state.jumpPower
	else
		humanoid.UseJumpPower = state.originalStats.useJumpPower
		humanoid.JumpPower = state.originalStats.jumpPower
	end

	state.applyingMovement = false
end

local function getLocalMoveRoot()
	if state.colliderPart and state.colliderPart.Parent then
		return state.colliderPart
	end
	if state.rootPart and state.rootPart.Parent then
		return state.rootPart
	end
	return nil
end

local function buildLocalRayParams()
	local filter = {}
	if state.character and state.character.Parent then
		table.insert(filter, state.character)
	end
	if state.colliderPart and state.colliderPart.Parent then
		table.insert(filter, state.colliderPart)
	end
	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Exclude
	params.FilterDescendantsInstances = filter
	return params
end

local function updateCFrameSpeedStep(dt)
	if state.speedMode ~= "CFrame" then
		return
	end
	if not state.speedHackEnabled and not (state.sprintEnabled and UserInputService:IsKeyDown(Enum.KeyCode.LeftShift)) then
		return
	end
	local humanoid = state.humanoid
	local root = getLocalMoveRoot()
	if not root then
		return
	end
	local moveDir = (humanoid and humanoid.Parent) and humanoid.MoveDirection or Vector3.zero
	if moveDir.Magnitude < 0.05 then
		local cam = Workspace.CurrentCamera
		if cam then
			local look = Vector3.new(cam.CFrame.LookVector.X, 0, cam.CFrame.LookVector.Z)
			local right = Vector3.new(cam.CFrame.RightVector.X, 0, cam.CFrame.RightVector.Z)
			local dir = Vector3.zero
			if UserInputService:IsKeyDown(Enum.KeyCode.W) then dir = dir + look end
			if UserInputService:IsKeyDown(Enum.KeyCode.S) then dir = dir - look end
			if UserInputService:IsKeyDown(Enum.KeyCode.D) then dir = dir + right end
			if UserInputService:IsKeyDown(Enum.KeyCode.A) then dir = dir - right end
			if dir.Magnitude > 0.05 then
				moveDir = dir.Unit
			end
		end
	end
	if moveDir.Magnitude < 0.05 then
		return
	end
	local targetSpeed = computeEffectiveWalkSpeed()
	local extraSpeed = math.max(0, targetSpeed - state.originalStats.walkSpeed)
	if extraSpeed <= 0 then
		return
	end
	local stepVec = moveDir.Unit * (extraSpeed * math.clamp(dt, 0, 0.05))
	if not state.noclipEnabled then
		local hit = Workspace:Raycast(root.Position, stepVec + stepVec.Unit * 1.5, buildLocalRayParams())
		if hit then
			return
		end
	end
	root.CFrame = root.CFrame + stepVec
end

local function restoreOriginalMovement()
	local humanoid = state.humanoid
	if not humanoid or not humanoid.Parent or not state.originalStats.captured then
		return
	end
	state.applyingMovement = true
	humanoid.WalkSpeed = state.originalStats.walkSpeed
	humanoid.JumpPower = state.originalStats.jumpPower
	humanoid.UseJumpPower = state.originalStats.useJumpPower
	state.applyingMovement = false
end

local function cleanupFlyObjects()
	if state.flyLinearVelocity then
		pcall(function()
			state.flyLinearVelocity:Destroy()
		end)
		state.flyLinearVelocity = nil
	end
	if state.flyAlignOrientation then
		pcall(function()
			state.flyAlignOrientation:Destroy()
		end)
		state.flyAlignOrientation = nil
	end
	if state.flyAttachment then
		pcall(function()
			state.flyAttachment:Destroy()
		end)
		state.flyAttachment = nil
	end
	if state.humanoid and state.humanoid.Parent then
		pcall(function()
			state.humanoid.PlatformStand = false
		end)
	end
end

local function ensureFlyObjects()
	local root = getLocalMoveRoot()
	local humanoid = state.humanoid
	if not root then
		return false
	end

	if not state.flyAttachment or state.flyAttachment.Parent ~= root then
		cleanupFlyObjects()
		local att = Instance.new("Attachment")
		att.Name = "JewsploitFlyAttachment"
		att.Parent = root

		local lv = Instance.new("LinearVelocity")
		lv.Name = "JewsploitFlyVelocity"
		lv.Attachment0 = att
		lv.MaxForce = math.huge
		lv.RelativeTo = Enum.ActuatorRelativeTo.World
		lv.VectorVelocity = Vector3.zero
		lv.Parent = root

		local ao = Instance.new("AlignOrientation")
		ao.Name = "JewsploitFlyOrientation"
		ao.Attachment0 = att
		ao.Mode = Enum.OrientationAlignmentMode.OneAttachment
		ao.Responsiveness = 50
		ao.MaxTorque = math.huge
		ao.CFrame = root.CFrame
		ao.Parent = root

		state.flyAttachment = att
		state.flyLinearVelocity = lv
		state.flyAlignOrientation = ao
	end

	if humanoid and humanoid.Parent then
		humanoid.PlatformStand = true
	end
	return true
end

local function updateFlyStep(dt)
	if not state.flyEnabled or state.destroyed then
		return
	end

	local root = getLocalMoveRoot()
	local camera = Workspace.CurrentCamera
	if not root or not camera then
		return
	end

	local moveDir = Vector3.zero
	local camCF = camera.CFrame
	if UserInputService:IsKeyDown(Enum.KeyCode.W) then
		moveDir = moveDir + camCF.LookVector
	end
	if UserInputService:IsKeyDown(Enum.KeyCode.S) then
		moveDir = moveDir - camCF.LookVector
	end
	if UserInputService:IsKeyDown(Enum.KeyCode.D) then
		moveDir = moveDir + camCF.RightVector
	end
	if UserInputService:IsKeyDown(Enum.KeyCode.A) then
		moveDir = moveDir - camCF.RightVector
	end
	if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
		moveDir = moveDir + Vector3.new(0, 1, 0)
	end
	if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
		moveDir = moveDir - Vector3.new(0, 1, 0)
	end

	if state.flyMode == "CFrame" then
		cleanupFlyObjects()
		root.AssemblyLinearVelocity = Vector3.new(0, 0.25, 0)
		root.AssemblyAngularVelocity = Vector3.zero
		local pos = root.Position
		if moveDir.Magnitude > 0 then
			pos = pos + moveDir.Unit * (state.flySpeed * math.clamp(dt or 0.016, 0, 0.05))
		end
		root.CFrame = CFrame.lookAt(pos, pos + camCF.LookVector)
		return
	end

	if not ensureFlyObjects() then
		return
	end

	if moveDir.Magnitude > 0 then
		moveDir = moveDir.Unit * state.flySpeed
	end

	state.flyLinearVelocity.VectorVelocity = moveDir
	state.flyAlignOrientation.CFrame = CFrame.lookAt(root.Position, root.Position + camCF.LookVector)
end

local function installPropertyIndexHook()
	if state.indexHooked then
		return
	end
	if type(hookmetamethod) ~= "function" or type(checkcaller) ~= "function" then
		return
	end

	local ok, oldIndex = pcall(function()
		local hooked
		hooked = hookmetamethod(game, "__index", function(self, key)
			if not state.destroyed and not checkcaller() and typeof(self) == "Instance" then
				if self == state.humanoid and state.originalStats.captured then
					if key == "WalkSpeed" then
						return state.originalStats.walkSpeed
					elseif key == "JumpPower" then
						return state.originalStats.jumpPower
					elseif key == "UseJumpPower" then
						return state.originalStats.useJumpPower
					end
				elseif state.noclipEnabled and state.noclipOriginalCollide[self] ~= nil and key == "CanCollide" then
					return state.noclipOriginalCollide[self]
				elseif state.silentAimEnabled and state.mouse and self == state.mouse then
					local targetPart = state.cachedSilentTarget
					if targetPart and targetPart.Parent then
						if key == "Target" then
							return targetPart
						elseif key == "Hit" then
							return targetPart.CFrame
						end
					end
				end
			end
			return hooked(self, key)
		end)
		return hooked
	end)

	if ok and type(oldIndex) == "function" then
		state.originalIndex = oldIndex
		state.indexHooked = true
	end
end

local function restorePropertyIndexHook()
	if not state.indexHooked or type(state.originalIndex) ~= "function" then
		return
	end
	if type(hookmetamethod) == "function" then
		pcall(hookmetamethod, game, "__index", state.originalIndex)
	end
	state.originalIndex = nil
	state.indexHooked = false
end

local function batchDrawSet(drawObj, updates)
	if not drawObj then
		return
	end
	if type(drawObj.BatchSet) == "function" then
		drawObj:BatchSet(updates)
		return
	end
	for k, v in pairs(updates) do
		drawObj[k] = v
	end
end

local function isNameMatchingPlayer(instanceName, playerName)
	if not instanceName or not playerName or playerName == "" then
		return false
	end
	if instanceName == playerName then
		return true
	end
	local prefixLen = #playerName
	if #instanceName <= prefixLen or string.sub(instanceName, 1, prefixLen) ~= playerName then
		return false
	end
	local suffix = string.sub(instanceName, prefixLen + 1)
	return string.match(suffix, "^_?%d+$") ~= nil
end

local function isLocalNameMatch(instanceName)
	return state.localPlayer ~= nil and isNameMatchingPlayer(instanceName, state.localPlayer.Name)
end

local function resolvePlayerForRig(model)
	if not model then
		return nil
	end
	local plr = Players:GetPlayerFromCharacter(model)
	if plr then
		return plr
	end
	for _, p in ipairs(Players:GetPlayers()) do
		if isNameMatchingPlayer(model.Name, p.Name) then
			return p
		end
	end
	return nil
end

local function isRigAlly(model, player)
	local resolvedPlayer = player or resolvePlayerForRig(model)
	if resolvedPlayer then
		return isTeammate(resolvedPlayer)
	end
	local lp = state.localPlayer
	if not lp or not model then
		return false
	end
	local myTeam = lp.Team and lp.Team.Name or lp:GetAttribute("Team")
	local rigTeam = model:GetAttribute("Team")
	if myTeam ~= nil and rigTeam ~= nil then
		return tostring(myTeam) == tostring(rigTeam)
	end
	return false
end

local function resolveAimPart(model, targetPartName)
	if not model then
		return nil
	end
	if targetPartName == "Head" then
		return model:FindFirstChild("Head") or model:FindFirstChild("head")
	elseif targetPartName == "UpperTorso" then
		return model:FindFirstChild("UpperTorso") or model:FindFirstChild("Torso") or model:FindFirstChild("torso") or model:FindFirstChild("stomach")
	elseif targetPartName == "HumanoidRootPart" then
		return model:FindFirstChild("HumanoidRootPart")
			or model:FindFirstChild("Torso")
			or model:FindFirstChild("torso")
			or model:FindFirstChild("stomach")
			or model.PrimaryPart
	end
	return model:FindFirstChild("Head") or model:FindFirstChild("head") or model:FindFirstChild("HumanoidRootPart") or model:FindFirstChild("torso")
end

local function isPartVisibleFromCamera(camera, targetModel, targetPart)
	local origin = camera.CFrame.Position
	local delta = targetPart.Position - origin
	if delta.Magnitude < 1 then
		return true
	end
	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Exclude
	local ignore = { camera }
	if state.character and state.character.Parent then
		table.insert(ignore, state.character)
	end
	if state.colliderPart and state.colliderPart.Parent then
		table.insert(ignore, state.colliderPart)
	end
	params.FilterDescendantsInstances = ignore
	local hit = Workspace:Raycast(origin, delta, params)
	if not hit then
		return true
	end
	return hit.Instance and hit.Instance:IsDescendantOf(targetModel)
end

local function getAimOrigin(camera)
	if UserInputService.MouseBehavior == Enum.MouseBehavior.LockCenter and camera then
		local vp = camera.ViewportSize
		return Vector2.new(vp.X * 0.5, vp.Y * 0.5)
	end
	return UserInputService:GetMouseLocation()
end

local function findBestTargetInFov(fovRadius, targetPartName, teamCheck, wallCheck)
	local camera = Workspace.CurrentCamera
	if not camera then
		return nil, nil, nil
	end

	local mousePos = getAimOrigin(camera)
	local bestDist = fovRadius
	local bestModel = nil
	local bestPart = nil
	local bestWorldDist = math.huge

	for model, info in pairs(state.trackedRigs) do
		if model ~= state.character and not isLocalNameMatch(model.Name) and model.Parent then
			local hum = info.hum
			local alive = hum and hum.Health > 0 or (not hum and info.root ~= nil)
			if alive and not (teamCheck and isRigAlly(model, info.player)) then
				local part = resolveAimPart(model, targetPartName)
				if part and part:IsA("BasePart") then
					local screenPos, onScreen = camera:WorldToViewportPoint(part.Position)
					if onScreen and screenPos.Z > 0 then
						local screenDist = (Vector2.new(screenPos.X, screenPos.Y) - mousePos).Magnitude
						if screenDist <= bestDist then
							if not wallCheck or isPartVisibleFromCamera(camera, model, part) then
								bestDist = screenDist
								bestModel = model
								bestPart = part
								bestWorldDist = (camera.CFrame.Position - part.Position).Magnitude
							end
						end
					end
				end
			end
		end
	end

	return bestModel, bestPart, bestWorldDist
end

local function updateAimbotStep()
	if not state.aimbotEnabled or state.destroyed then
		return
	end
	if state.aimbotMode ~= "Always" and not state.aimbotKeyDown then
		return
	end
	local camera = Workspace.CurrentCamera
	if not camera then
		return
	end
	local _, part, worldDist = findBestTargetInFov(
		state.aimbotFov,
		state.aimbotTargetPart,
		state.aimbotTeamCheck,
		state.aimbotWallCheck
	)
	if not part then
		return
	end

	local targetPos = part.Position
	if state.aimbotPrediction > 0 then
		local vel = part.AssemblyLinearVelocity
		targetPos = targetPos + vel * ((worldDist / 1000) * state.aimbotPrediction)
	end

	local desired = CFrame.lookAt(camera.CFrame.Position, targetPos)
	local alpha = math.clamp(1 / math.max(1, state.aimbotSmoothing), 0.04, 1)
	camera.CFrame = camera.CFrame:Lerp(desired, alpha)
end

local function updateFovCircles()
	local mousePos = getAimOrigin(Workspace.CurrentCamera)
	if state.aimbotShowFov and state.aimbotEnabled and not state.performanceMode then
		if not state.aimbotFovCircle then
			state.aimbotFovCircle = safeDrawingNew("Circle", {
				Thickness = 1.5,
				Filled = false,
				Transparency = 0.85,
				Color = state.accentColor,
				Visible = false,
			})
		end
		batchDrawSet(state.aimbotFovCircle, {
			Position = mousePos,
			Radius = state.aimbotFov,
			Color = state.accentColor,
			Visible = true,
		})
	elseif state.aimbotFovCircle then
		state.aimbotFovCircle.Visible = false
	end

	if state.silentAimShowFov and state.silentAimEnabled and not state.performanceMode then
		if not state.silentAimFovCircle then
			state.silentAimFovCircle = safeDrawingNew("Circle", {
				Thickness = 1.5,
				Filled = false,
				Transparency = 0.85,
				Color = Color3.fromRGB(255, 195, 64),
				Visible = false,
			})
		end
		batchDrawSet(state.silentAimFovCircle, {
			Position = mousePos,
			Radius = state.silentAimFov,
			Visible = true,
		})
	elseif state.silentAimFovCircle then
		state.silentAimFovCircle.Visible = false
	end
end

local function installNamecallHook()
	if state.namecallHooked then
		return
	end
	if type(hookmetamethod) ~= "function" or type(getnamecallmethod) ~= "function" then
		return
	end

	local ok, oldNamecall = pcall(function()
		local hooked
		hooked = hookmetamethod(game, "__namecall", function(self, ...)
			if not state.destroyed then
				local method = getnamecallmethod()
				local isExternal = type(checkcaller) == "function" and not checkcaller()

				if state.fallDamageImmunity and method == "FireServer" and typeof(self) == "Instance" and self:IsA("RemoteEvent") then
					local lowered = string.lower(self.Name)
					if string.find(lowered, "fall", 1, true) then
						return nil
					end
				end

				if state.silentAimEnabled and isExternal and self == Workspace then
					if method == "Raycast" then
						local origin, direction, rayParams = ...
						if typeof(origin) == "Vector3" and typeof(direction) == "Vector3" then
							if state.silentAimHitChance >= 100 or math.random(1, 100) <= state.silentAimHitChance then
								local _, targetPart = findBestTargetInFov(
									state.silentAimFov,
									state.silentAimTargetPart,
									state.silentAimTeamCheck,
									state.silentAimWallCheck
								)
								if targetPart then
									local delta = targetPart.Position - origin
									if delta.Magnitude > 0.01 then
										local newDir = delta.Unit * direction.Magnitude
										return hooked(self, origin, newDir, rayParams)
									end
								end
							end
						end
					elseif method == "FindPartOnRay" or method == "FindPartOnRayWithIgnoreList" or method == "FindPartOnRayWithWhitelist" then
						local ray, arg2, arg3, arg4 = ...
						if typeof(ray) == "Ray" then
							if state.silentAimHitChance >= 100 or math.random(1, 100) <= state.silentAimHitChance then
								local _, targetPart = findBestTargetInFov(
									state.silentAimFov,
									state.silentAimTargetPart,
									state.silentAimTeamCheck,
									state.silentAimWallCheck
								)
								if targetPart then
									local delta = targetPart.Position - ray.Origin
									if delta.Magnitude > 0.01 then
										local mag = ray.Direction.Magnitude
										local newRay = Ray.new(ray.Origin, delta.Unit * mag)
										return hooked(self, newRay, arg2, arg3, arg4)
									end
								end
							end
						end
					end
				end
			end
			return hooked(self, ...)
		end)
		return hooked
	end)

	if ok and type(oldNamecall) == "function" then
		state.originalNamecall = oldNamecall
		state.namecallHooked = true
	end
end

local function restoreNamecallHook()
	if not state.namecallHooked or type(state.originalNamecall) ~= "function" then
		return
	end
	if type(hookmetamethod) == "function" then
		pcall(hookmetamethod, game, "__namecall", state.originalNamecall)
	end
	state.originalNamecall = nil
	state.namecallHooked = false
end

local function maybeReleaseNamecallHook()
	if not state.fallDamageImmunity and not state.silentAimEnabled then
		restoreNamecallHook()
	end
end

-- ============================================================================
-- Visuals (Drawing ESP, Highlight Chams, Coordinates & FPS HUD)
-- ============================================================================

local function destroyEspEntry(model)
	local entry = state.espEntries[model]
	if not entry then
		return
	end
	safeDrawingRemove(entry.quad)
	safeDrawingRemove(entry.healthBg)
	safeDrawingRemove(entry.healthFill)
	safeDrawingRemove(entry.nameText)
	for _, line in ipairs(entry.bones) do
		safeDrawingRemove(line)
	end
	state.espEntries[model] = nil
end

local function clearAllEsp()
	for model in pairs(state.espEntries) do
		destroyEspEntry(model)
	end
	table.clear(state.trackedRigs)
	disconnectList(state.folderConnections)
end

local function getOrCreateEspEntry(model)
	local existing = state.espEntries[model]
	if existing then
		return existing
	end

	local entry = {
		isHidden = true,
		quad = safeDrawingNew("Quad", { Thickness = 2, Filled = false, Transparency = 1, Visible = false }),
		healthBg = safeDrawingNew("Square", { Thickness = 1, Filled = true, Color = Color3.new(0, 0, 0), Visible = false }),
		healthFill = safeDrawingNew("Square", { Thickness = 1, Filled = true, Visible = false }),
		nameText = safeDrawingNew("Text", { Size = 13, Center = true, Outline = true, Visible = false }),
		bones = {},
	}

	state.espEntries[model] = entry
	return entry
end

local function hideEspEntry(entry)
	if not entry or entry.isHidden then
		return
	end
	entry.isHidden = true
	if entry.quad then entry.quad.Visible = false end
	if entry.healthBg then entry.healthBg.Visible = false end
	if entry.healthFill then entry.healthFill.Visible = false end
	if entry.nameText then entry.nameText.Visible = false end
	for _, line in ipairs(entry.bones) do
		if line then
			line.Visible = false
		end
	end
end

local function resolveRigParts(char)
	if not char then
		return nil, nil, nil
	end
	local hum = char:FindFirstChildOfClass("Humanoid")
	local root = char:FindFirstChild("HumanoidRootPart")
		or char:FindFirstChild("Torso")
		or char:FindFirstChild("UpperTorso")
		or char:FindFirstChild("torso")
		or char.PrimaryPart
		or char:FindFirstChildWhichIsA("BasePart")
	local head = char:FindFirstChild("Head") or char:FindFirstChild("head")
	return hum, root, head
end

local function isCharacterRig(model)
	if not model or not model.Parent or not model:IsA("Model") then
		return false
	end
	if model == state.character or isLocalNameMatch(model.Name) then
		return false
	end
	local plr = Players:GetPlayerFromCharacter(model)
	if plr then
		return plr ~= state.localPlayer
	end
	local hum = model:FindFirstChildOfClass("Humanoid")
	local hasHead = model:FindFirstChild("Head") ~= nil or model:FindFirstChild("head") ~= nil
	local hasRoot = model:FindFirstChild("HumanoidRootPart") ~= nil
		or model:FindFirstChild("Torso") ~= nil
		or model:FindFirstChild("UpperTorso") ~= nil
		or model:FindFirstChild("torso") ~= nil
	if not hasHead or not hasRoot then
		return false
	end
	if hum then
		return true
	end
	return model:FindFirstChild("stomach") ~= nil
		or model:FindFirstChild("lArmUpper") ~= nil
		or model:FindFirstChild("apparel") ~= nil
end

local function registerTrackedRig(model, explicitPlayer)
	if not isCharacterRig(model) then
		return
	end
	local hum, root = resolveRigParts(model)
	if not root then
		return
	end
	local plr = explicitPlayer or resolvePlayerForRig(model)
	state.trackedRigs[model] = {
		hum = hum,
		root = root,
		player = plr,
	}
end

local function unregisterTrackedRig(model)
	state.trackedRigs[model] = nil
	destroyEspEntry(model)
	if state.chamEntries[model] then
		pcall(function()
			state.chamEntries[model]:Destroy()
		end)
		state.chamEntries[model] = nil
	end
end

local function watchFolderForRigs(folder)
	if not folder or not folder.Parent then
		return
	end
	trackConnection(state.folderConnections, folder.ChildAdded:Connect(function(child)
		if child:IsA("Model") then
			task.defer(registerTrackedRig, child, nil)
		end
	end))
	trackConnection(state.folderConnections, folder.ChildRemoved:Connect(function(child)
		if state.trackedRigs[child] or state.espEntries[child] or state.chamEntries[child] then
			unregisterTrackedRig(child)
		end
	end))
end

local function refreshCharacterBodyFolders()
	disconnectList(state.folderConnections)
	local found = {}
	local activeModels = {}

	for _, player in ipairs(Players:GetPlayers()) do
		if player ~= state.localPlayer and player.Character then
			registerTrackedRig(player.Character, player)
			activeModels[player.Character] = true
		end
	end

	for _, child in ipairs(Workspace:GetChildren()) do
		if child:IsA("Folder") then
			local folderHasCharacterRig = false
			for _, sub in ipairs(child:GetChildren()) do
				if sub:IsA("Model") and isCharacterRig(sub) then
					folderHasCharacterRig = true
					registerTrackedRig(sub, nil)
					activeModels[sub] = true
				end
			end
			if folderHasCharacterRig then
				table.insert(found, child)
				watchFolderForRigs(child)
			end
		end
	end

	for model in pairs(state.trackedRigs) do
		if not model.Parent or not activeModels[model] then
			unregisterTrackedRig(model)
		end
	end

	state.charBodyFolders = found
end

local function updateEspVisuals()
	if state.performanceMode or not state.espEnabled or not hasDrawingAPI() then
		for _, entry in pairs(state.espEntries) do
			hideEspEntry(entry)
		end
		return
	end

	local camera = Workspace.CurrentCamera
	if not camera then
		return
	end

	local camPos = camera.CFrame.Position
	local candidates = {}

	for model, info in pairs(state.trackedRigs) do
		if not model.Parent or model == state.character or isLocalNameMatch(model.Name) then
			unregisterTrackedRig(model)
		else
			local hum = info.hum
			local root = info.root
			if not root or not root.Parent then
				hum, root = resolveRigParts(model)
				info.hum = hum
				info.root = root
			end
			local entry = state.espEntries[model]
			local alive = hum and hum.Health > 0 or (not hum and root ~= nil)
			local ally = isRigAlly(model, info.player)

			if not alive or not root or (state.espIgnoreTeammates and ally) then
				if entry then
					hideEspEntry(entry)
				end
			else
				local dist = (camPos - root.Position).Magnitude
				if dist <= state.espMaxDistance then
					table.insert(candidates, {
						model = model,
						info = info,
						hum = hum,
						root = root,
						ally = ally,
						dist = dist,
					})
				elseif entry then
					hideEspEntry(entry)
				end
			end
		end
	end

	if #candidates > state.espMaxRendered then
		table.sort(candidates, function(a, b)
			return a.dist < b.dist
		end)
		for idx = state.espMaxRendered + 1, #candidates do
			local entry = state.espEntries[candidates[idx].model]
			if entry then
				hideEspEntry(entry)
			end
		end
	end

	local renderLimit = math.min(#candidates, state.espMaxRendered)
	local shift = state.espBoxShift
	local size = state.espBoxSize

	for idx = 1, renderLimit do
		local item = candidates[idx]
		local model = item.model
		local entry = getOrCreateEspEntry(model)
		local hum = item.hum
		local root = item.root
		local cf = root.CFrame

		local topLeft = camera:WorldToViewportPoint((cf * shift * CFrame.new(size.X / 2, size.Y / 2, 0)).Position)
		local topRight = camera:WorldToViewportPoint((cf * shift * CFrame.new(-size.X / 2, size.Y / 2, 0)).Position)
		local bottomLeft = camera:WorldToViewportPoint((cf * shift * CFrame.new(size.X / 2, -size.Y / 2, 0)).Position)
		local bottomRight = camera:WorldToViewportPoint((cf * shift * CFrame.new(-size.X / 2, -size.Y / 2, 0)).Position)

		if topRight.Z <= 0 or topLeft.Z <= 0 or bottomLeft.Z <= 0 or bottomRight.Z <= 0 then
			hideEspEntry(entry)
		else
			entry.isHidden = false
			local color = item.ally and state.espAllyColor or state.espEnemyColor

			if entry.quad then
				if state.espBoxes then
					batchDrawSet(entry.quad, {
						PointA = Vector2.new(topRight.X, topRight.Y),
						PointB = Vector2.new(topLeft.X, topLeft.Y),
						PointC = Vector2.new(bottomLeft.X, bottomLeft.Y),
						PointD = Vector2.new(bottomRight.X, bottomRight.Y),
						Color = color,
						Visible = true,
					})
				else
					entry.quad.Visible = false
				end
			end

			local minX = math.min(topLeft.X, topRight.X, bottomLeft.X, bottomRight.X)
			local maxX = math.max(topLeft.X, topRight.X, bottomLeft.X, bottomRight.X)
			local minY = math.min(topLeft.Y, topRight.Y, bottomLeft.Y, bottomRight.Y)
			local maxY = math.max(topLeft.Y, topRight.Y, bottomLeft.Y, bottomRight.Y)
			local boxHeight = math.max(12, maxY - minY)

			if state.espHealthBar and entry.healthBg and entry.healthFill then
				local hp, maxHp = nil, nil
				if hum then
					hp, maxHp = hum.Health, hum.MaxHealth
				else
					local attrHp = model:GetAttribute("Health") or model:GetAttribute("health") or model:GetAttribute("HP")
					local attrMax = model:GetAttribute("MaxHealth") or model:GetAttribute("maxHealth") or model:GetAttribute("MaxHP") or 100
					if type(attrHp) == "number" then
						hp, maxHp = attrHp, (type(attrMax) == "number" and attrMax or 100)
					else
						local hpObj = model:FindFirstChild("Health") or model:FindFirstChild("HP")
						if hpObj and (hpObj:IsA("NumberValue") or hpObj:IsA("IntValue")) then
							hp, maxHp = hpObj.Value, 100
						end
					end
				end
				if hp and maxHp and maxHp > 0 then
					local ratio = math.clamp(hp / maxHp, 0, 1)
					local barX = minX - 5
					local fillH = math.max(1, boxHeight * ratio)
					batchDrawSet(entry.healthBg, {
						Position = Vector2.new(barX - 1, minY - 1),
						Size = Vector2.new(4, boxHeight + 2),
						Visible = true,
					})
					batchDrawSet(entry.healthFill, {
						Position = Vector2.new(barX, minY + (boxHeight - fillH)),
						Size = Vector2.new(2, fillH),
						Color = Color3.fromRGB(math.floor(255 * (1 - ratio)), math.floor(255 * ratio), 40),
						Visible = true,
					})
				else
					entry.healthBg.Visible = false
					entry.healthFill.Visible = false
				end
			else
				if entry.healthBg then entry.healthBg.Visible = false end
				if entry.healthFill then entry.healthFill.Visible = false end
			end

			if (state.espNames or state.espDistance) and entry.nameText then
				local player = item.info.player
				local label = ""
				if state.espNames then
					label = (player and (player.DisplayName ~= "" and player.DisplayName or player.Name)) or model.Name
				end
				if state.espDistance then
					local distStr = string.format("[%dm]", math.floor(item.dist))
					label = label ~= "" and (label .. " " .. distStr) or distStr
				end
				batchDrawSet(entry.nameText, {
					Text = label,
					Position = Vector2.new((minX + maxX) * 0.5, minY - 15),
					Color = color,
					Visible = true,
				})
			elseif entry.nameText then
				entry.nameText.Visible = false
			end

			local isScorchedRig = model:FindFirstChild("stomach") ~= nil or model:FindFirstChild("lArmUpper") ~= nil
			if state.espSkeletons and (hum or isScorchedRig) then
				if #entry.bones == 0 then
					local boneCount = math.max(#R15_BONE_PAIRS, #SCORCHED_BONE_PAIRS)
					for i = 1, boneCount do
						entry.bones[i] = safeDrawingNew("Line", { Thickness = 1.5, Visible = false })
					end
				end
				local pairsList = isScorchedRig and SCORCHED_BONE_PAIRS or ((hum and hum.RigType == Enum.HumanoidRigType.R15) and R15_BONE_PAIRS or R6_BONE_PAIRS)
				for boneIdx, line in ipairs(entry.bones) do
					local pair = pairsList[boneIdx]
					if pair and line then
						local pA = model:FindFirstChild(pair[1]) or model:FindFirstChild(string.lower(pair[1]))
						local pB = model:FindFirstChild(pair[2]) or model:FindFirstChild(string.lower(pair[2]))
						if pA and pB then
							local vA, onA = camera:WorldToViewportPoint(pA.Position)
							local vB, onB = camera:WorldToViewportPoint(pB.Position)
							if (onA or onB) and vA.Z > 0 and vB.Z > 0 then
								batchDrawSet(line, {
									From = Vector2.new(vA.X, vA.Y),
									To = Vector2.new(vB.X, vB.Y),
									Color = color,
									Visible = true,
								})
							else
								line.Visible = false
							end
						else
							line.Visible = false
						end
					elseif line then
						line.Visible = false
					end
				end
			elseif #entry.bones > 0 then
				for _, line in ipairs(entry.bones) do
					if line then
						line.Visible = false
					end
				end
			end
		end
	end
end

local function ensureChamsFolder()
	if state.chamsFolder and state.chamsFolder.Parent then
		return state.chamsFolder
	end
	local uiRoot = getUiRoot()
	local existing = uiRoot:FindFirstChild("JewsploitHighlights")
	if existing then
		existing:Destroy()
	end
	local folder = Instance.new("Folder")
	folder.Name = "JewsploitHighlights"
	folder.Parent = uiRoot
	state.chamsFolder = folder
	return folder
end

local function destroyChamEntry(player)
	local hl = state.chamEntries[player]
	if hl then
		pcall(function()
			hl:Destroy()
		end)
		state.chamEntries[player] = nil
	end
end

local function clearAllChams()
	for player in pairs(state.chamEntries) do
		destroyChamEntry(player)
	end
	if state.chamsFolder then
		pcall(function()
			state.chamsFolder:Destroy()
		end)
		state.chamsFolder = nil
	end
end

local function updateChamsVisuals()
	if state.performanceMode or not state.chamsEnabled then
		for _, hl in pairs(state.chamEntries) do
			if hl then
				hl.Enabled = false
			end
		end
		return
	end

	local folder = ensureChamsFolder()

	for model in pairs(state.chamEntries) do
		if not state.trackedRigs[model] or not model.Parent then
			destroyChamEntry(model)
		end
	end

	for model, info in pairs(state.trackedRigs) do
		if model ~= state.character and not isLocalNameMatch(model.Name) and model.Parent then
			local hum = info.hum
			local root = info.root
			local alive = hum and hum.Health > 0 or (not hum and root ~= nil)
			local ally = isRigAlly(model, info.player)

			local hl = state.chamEntries[model]
			if not alive or (state.chamsIgnoreTeammates and ally) then
				if hl then
					hl.Enabled = false
				end
			else
				if not hl or not hl.Parent then
					hl = Instance.new("Highlight")
					hl.Name = "Cham_" .. model.Name
					hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
					hl.Parent = folder
					state.chamEntries[model] = hl
				end
				local color = ally and state.chamsAllyColor or state.chamsEnemyColor
				hl.Adornee = model
				hl.FillColor = color
				hl.OutlineColor = color
				hl.FillTransparency = state.chamsFillTransparency
				hl.OutlineTransparency = state.chamsOutlineTransparency
				hl.Enabled = true
			end
		end
	end
end

local function updateHudVisual(dt)
	if not hasDrawingAPI() then
		return
	end
	if not state.hudDrawing then
		state.hudDrawing = safeDrawingNew("Text", {
			Size = 14,
			Outline = true,
			Color = state.accentColor,
			Position = Vector2.new(16, 48),
			Visible = false,
		})
	end

	if state.performanceMode or not state.hudEnabled then
		if state.hudDrawing then
			state.hudDrawing.Visible = false
		end
		return
	end

	if dt > 0 then
		local instantFps = 1 / dt
		state.fpsSmoothed = state.fpsSmoothed * 0.9 + instantFps * 0.1
	end

	local now = os.clock()
	if (now - state.lastHudUpdate) < 0.1 then
		return
	end
	state.lastHudUpdate = now

	local posText = "X: 0.0  Y: 0.0  Z: 0.0"
	local hudRoot = getLocalMoveRoot()
	if hudRoot then
		local pos = hudRoot.Position
		posText = string.format("X: %.1f  Y: %.1f  Z: %.1f", pos.X, pos.Y, pos.Z)
	elseif Workspace.CurrentCamera then
		local pos = Workspace.CurrentCamera.CFrame.Position
		posText = string.format("X: %.1f  Y: %.1f  Z: %.1f", pos.X, pos.Y, pos.Z)
	end

	batchDrawSet(state.hudDrawing, {
		Color = state.accentColor,
		Text = string.format("Jewsploit | FPS: %d | %s", math.floor(state.fpsSmoothed + 0.5), posText),
		Visible = true,
	})
end

-- ============================================================================
-- Utility (NoClip, Infinite Stamina, Loot Magnet, Fast Build)
-- ============================================================================

local function restoreNoclipParts()
	for part, origCanCollide in pairs(state.noclipOriginalCollide) do
		if part and part.Parent and part:IsA("BasePart") then
			pcall(function()
				part.CanCollide = origCanCollide
			end)
		end
		state.noclipOriginalCollide[part] = nil
	end
end

local function stepNoclip()
	if not state.noclipEnabled then
		return
	end
	if state.character then
		for _, part in ipairs(state.characterParts) do
			if part and part.Parent and part.CanCollide then
				if state.noclipOriginalCollide[part] == nil then
					state.noclipOriginalCollide[part] = true
				end
				part.CanCollide = false
			end
		end
	end
	local col = state.colliderPart
	if col and col.Parent and col:IsA("BasePart") and col.CanCollide then
		if state.noclipOriginalCollide[col] == nil then
			state.noclipOriginalCollide[col] = true
		end
		col.CanCollide = false
	end
end

local function replenishStaminaContainer(container)
	if not container then
		return
	end
	for attrName, attrVal in pairs(container:GetAttributes()) do
		if type(attrVal) == "number" and string.find(string.lower(attrName), "stamina", 1, true) then
			local maxVal = container:GetAttribute("MaxStamina")
			local target = type(maxVal) == "number" and maxVal or math.max(attrVal, 100)
			if attrVal < target then
				container:SetAttribute(attrName, target)
			end
		end
	end
	for _, desc in ipairs(container:GetDescendants()) do
		if (desc:IsA("NumberValue") or desc:IsA("IntValue")) and string.find(string.lower(desc.Name), "stamina", 1, true) then
			local parent = desc.Parent
			local maxObj = parent and (parent:FindFirstChild("MaxStamina") or parent:FindFirstChild("Max" .. desc.Name))
			local target = (maxObj and (maxObj:IsA("NumberValue") or maxObj:IsA("IntValue"))) and maxObj.Value or math.max(desc.Value, 100)
			if desc.Value < target then
				desc.Value = target
			end
		end
	end
end

local function stepInfiniteStamina()
	if not state.infiniteStaminaEnabled then
		return
	end
	local now = os.clock()
	if (now - state.lastStaminaTick) < 0.12 then
		return
	end
	state.lastStaminaTick = now
	replenishStaminaContainer(state.localPlayer)
	replenishStaminaContainer(state.character)
	if state.localPlayer then
		local playerGui = state.localPlayer:FindFirstChildOfClass("PlayerGui")
		if playerGui then
			replenishStaminaContainer(playerGui)
		end
	end
	if (now - state.lastStaminaGcScan) >= 0.35 and type(getgc) == "function" then
		state.lastStaminaGcScan = now
		local ok, gcList = pcall(getgc, true)
		if ok and type(gcList) == "table" then
			for _, obj in ipairs(gcList) do
				if type(obj) == "table" then
					local maxStam = rawget(obj, "MaxStamina") or rawget(obj, "maxStamina") or 100
					for _, key in ipairs({ "Stamina", "stamina", "CurrentStamina", "currentStamina" }) do
						local cur = rawget(obj, key)
						if type(cur) == "number" and type(maxStam) == "number" and cur < maxStam then
							rawset(obj, key, maxStam)
						end
					end
				end
			end
		end
	end
end

local LOOT_KEYWORDS = { "ammo", "health", "med", "kit", "bandage", "supply", "crate", "drop", "weapon", "gun", "pickup" }

local function matchesKeyword(name, keywords)
	local lowered = string.lower(name)
	for _, kw in ipairs(keywords) do
		if string.find(lowered, kw, 1, true) then
			return true
		end
	end
	return false
end

local function stepLootMagnet()
	local originRoot = getLocalMoveRoot()
	if not state.lootMagnetEnabled or not originRoot then
		return
	end
	local origin = originRoot.Position
	local radius = state.lootRadius

	for _, desc in ipairs(Workspace:GetDescendants()) do
		if desc:IsA("ProximityPrompt") and desc.Enabled then
			local parent = desc.Parent
			local pos = parent and (parent:IsA("BasePart") and parent.Position or (parent:IsA("Attachment") and parent.WorldPosition))
			if pos and (pos - origin).Magnitude <= radius then
				local label = (desc.ObjectText or "") .. " " .. (desc.ActionText or "") .. " " .. (parent.Parent and parent.Parent.Name or parent.Name)
				if matchesKeyword(label, LOOT_KEYWORDS) then
					if type(fireproximityprompt) == "function" then
						pcall(fireproximityprompt, desc)
					else
						pcall(function()
							desc:InputHoldBegin()
							desc:InputHoldEnd()
						end)
					end
				end
			end
		elseif desc:IsA("TouchTransmitter") and type(firetouchinterest) == "function" then
			local part = desc.Parent
			if part and part:IsA("BasePart") and (part.Position - origin).Magnitude <= radius then
				local modelName = part.Parent and part.Parent.Name or part.Name
				if matchesKeyword(modelName, LOOT_KEYWORDS) then
					pcall(firetouchinterest, originRoot, part, 0)
					pcall(firetouchinterest, originRoot, part, 1)
				end
			end
		end
	end
end

local BUILD_KEYWORDS = { "build", "fort", "wall", "sandbag", "shelter", "barricade", "construct", "repair", "destroy", "demolish" }

local function restoreBuildPrompts()
	for prompt, origDuration in pairs(state.originalPromptDurations) do
		if prompt and prompt.Parent then
			pcall(function()
				prompt.HoldDuration = origDuration
			end)
		end
		state.originalPromptDurations[prompt] = nil
	end
end

local function stepFastBuild()
	if not state.fastBuildEnabled then
		return
	end

	for _, desc in ipairs(Workspace:GetDescendants()) do
		if desc:IsA("ProximityPrompt") and desc.HoldDuration > 0 then
			local parentName = desc.Parent and desc.Parent.Name or ""
			local label = (desc.ObjectText or "") .. " " .. (desc.ActionText or "") .. " " .. parentName
			if matchesKeyword(label, BUILD_KEYWORDS) then
				if state.originalPromptDurations[desc] == nil then
					state.originalPromptDurations[desc] = desc.HoldDuration
				end
				desc.HoldDuration = 0
			end
		end
	end

	if state.character then
		for _, desc in ipairs(state.character:GetDescendants()) do
			if (desc:IsA("NumberValue") or desc:IsA("IntValue")) and matchesKeyword(desc.Name, { "buildcooldown", "placecooldown", "constructtime", "repaircooldown" }) then
				cacheInstanceValue(desc)
				desc.Value = 0
			end
		end
	end
end

-- ============================================================================
-- Character Binding & Main Loops
-- ============================================================================

local function attachHumanoidLocks(humanoid)
	disconnectList(state.humanoidConnections)
	if not humanoid or not humanoid.Parent then
		return
	end

	local function enforce()
		if state.destroyed or state.applyingMovement then
			return
		end
		if humanoid.Parent and (state.speedHackEnabled or state.sprintEnabled or state.superJumpEnabled) then
			applyMovementStats(humanoid)
		end
	end

	trackConnection(state.humanoidConnections, humanoid:GetPropertyChangedSignal("WalkSpeed"):Connect(enforce))
	trackConnection(state.humanoidConnections, humanoid:GetPropertyChangedSignal("JumpPower"):Connect(enforce))
	trackConnection(state.humanoidConnections, humanoid:GetPropertyChangedSignal("UseJumpPower"):Connect(enforce))

	trackConnection(state.humanoidConnections, humanoid.StateChanged:Connect(function(_, newState)
		if newState == Enum.HumanoidStateType.Landed or newState == Enum.HumanoidStateType.Running then
			state.airJumpsUsed = 0
		elseif state.fallDamageImmunity and newState == Enum.HumanoidStateType.Freefall and state.rootPart then
			local vel = state.rootPart.AssemblyLinearVelocity
			if vel.Y < -55 then
				state.rootPart.AssemblyLinearVelocity = Vector3.new(vel.X, -45, vel.Z)
			end
		end
	end))
end

local function bindCharacter(character)
	if not character or state.destroyed then
		return
	end

	disconnectList(state.characterConnections)
	state.character = character
	state.airJumpsUsed = 0
	table.clear(state.characterParts)

	for _, desc in ipairs(character:GetDescendants()) do
		if desc:IsA("BasePart") then
			table.insert(state.characterParts, desc)
		end
	end

	local humanoid = character:FindFirstChildOfClass("Humanoid")
	local _, rootPart = resolveRigParts(character)
	state.humanoid = humanoid
	state.rootPart = rootPart or state.colliderPart

	if humanoid and not state.destroyed then
		captureOriginalMovement(humanoid)
		applyMovementStats(humanoid)
		attachHumanoidLocks(humanoid)
	end

	if state.flyEnabled and state.flyMode == "Velocity" then
		ensureFlyObjects()
	end

	trackConnection(state.characterConnections, character.DescendantAdded:Connect(function(desc)
		if desc:IsA("BasePart") then
			table.insert(state.characterParts, desc)
			if desc.Name == "HumanoidRootPart" or desc.Name == "Torso" or desc.Name == "UpperTorso" or desc.Name == "torso" then
				state.rootPart = desc
			end
		end
	end))

	trackConnection(state.characterConnections, character.ChildAdded:Connect(function(child)
		if (state.instantReloadEnabled or state.noRecoilEnabled) and child:IsA("Tool") then
			task.defer(function()
				applyWeaponConfigToContainer(child)
			end)
		end
	end))
end

-- ============================================================================
-- Public API Setters
-- ============================================================================

function ScorchedEarthUtility.SetTheme(themeName)
	local themeTable = THEMES[themeName]
	if not themeTable or not state.library then
		return
	end
	state.accentColor = themeTable["Accent"]
	state.library:SetTheme(themeTable)
end

function ScorchedEarthUtility.SetFly(enabled)
	state.flyEnabled = enabled == true
	if state.flyEnabled then
		if state.flyMode == "Velocity" then
			ensureFlyObjects()
		end
		notify("Fly Enabled (" .. state.flyMode .. ")", 2.5)
	else
		cleanupFlyObjects()
		notify("Fly Disabled", 2.5)
	end
end

function ScorchedEarthUtility.SetNoClip(enabled)
	state.noclipEnabled = enabled == true
	if not state.noclipEnabled then
		restoreNoclipParts()
		notify("NoClip Disabled", 2.5)
	else
		notify("NoClip Enabled", 2.5)
	end
end

function ScorchedEarthUtility.SetESP(enabled)
	state.espEnabled = enabled == true
	if not state.espEnabled then
		for _, entry in pairs(state.espEntries) do
			hideEspEntry(entry)
		end
		notify("ESP Disabled", 2.5)
	else
		notify("ESP Enabled", 2.5)
	end
end

function ScorchedEarthUtility.SetChams(enabled)
	state.chamsEnabled = enabled == true
	if not state.chamsEnabled then
		for _, hl in pairs(state.chamEntries) do
			if hl then
				hl.Enabled = false
			end
		end
		notify("Chams Disabled", 2.5)
	else
		notify("Chams Enabled", 2.5)
	end
end

function ScorchedEarthUtility.Shutdown()
	if state.destroyed then
		return
	end
	state.destroyed = true
	state.initialized = false

	disconnectList(state.humanoidConnections)
	disconnectList(state.characterConnections)
	disconnectList(state.connections)

	if state.aimbotRenderBound then
		pcall(function()
			RunService:UnbindFromRenderStep("JewsploitAimbot")
		end)
		state.aimbotRenderBound = false
	end

	if state.antiAfkConnection then
		state.antiAfkConnection:Disconnect()
		state.antiAfkConnection = nil
	end

	cleanupFlyObjects()
	restoreNoclipParts()
	restoreOriginalMovement()
	restoreWeaponOverrides()
	restoreBuildPrompts()
	restoreNamecallHook()
	restorePropertyIndexHook()

	clearAllEsp()
	clearAllChams()
	if state.hudDrawing then
		safeDrawingRemove(state.hudDrawing)
		state.hudDrawing = nil
	end
	if state.aimbotFovCircle then
		safeDrawingRemove(state.aimbotFovCircle)
		state.aimbotFovCircle = nil
	end
	if state.silentAimFovCircle then
		safeDrawingRemove(state.silentAimFovCircle)
		state.silentAimFovCircle = nil
	end

	local lib = state.library
	if not state.unloadingFromLibrary and lib and type(lib.Unload) == "function" then
		pcall(function()
			lib:Unload()
		end)
	end
	destroyDrawingLayer()

	state.library = nil
	state.window = nil
	state.mouse = nil
	state.character = nil
	state.humanoid = nil
	state.rootPart = nil
	state.colliderPart = nil
	state.cachedSilentTarget = nil
end

function ScorchedEarthUtility.Init(config)
	if state.initialized and not state.destroyed then
		return ScorchedEarthUtility
	end
	state.destroyed = false
	state.unloadingFromLibrary = false

	if not game:IsLoaded() then
		game.Loaded:Wait()
	end

	local startClock = os.clock()
	local opts = type(config) == "table" and config or {}

	while not Workspace.CurrentCamera do
		Workspace:GetPropertyChangedSignal("CurrentCamera"):Wait()
	end

	local localPlayer = waitForLocalPlayer()
	state.localPlayer = localPlayer
	pcall(function()
		state.mouse = localPlayer:GetMouse()
	end)

	if opts.useNativeDrawing == true then
		if not hasDrawingAPI() then
			local msg = "Native Drawing API is unavailable in this executor"
			warn("[Jewsploit] " .. msg)
			systemNotify("Jewsploit Error", msg, 8)
			return nil, msg
		end
		state.drawingProvider = Drawing
	else
		state.drawingProvider = createScreenGuiDrawingProvider()
	end

	local lib, libErr = loadTokyoLib({
		cheatname = opts.cheatName or "Jewsploit",
		gamename = opts.gameName or "Scorched Earth",
	}, state.drawingProvider)
	if not lib then
		warn("[Jewsploit] " .. tostring(libErr))
		systemNotify("Jewsploit Load Error", tostring(libErr), 8)
		return nil, libErr
	end
	state.library = lib
	lib.toggleKey = opts.toggleKey or Enum.KeyCode.RightShift

	lib:init()

	if lib.unloaded and type(lib.unloaded.Connect) == "function" then
		trackConnection(state.connections, lib.unloaded:Connect(function()
			if not state.destroyed then
				state.unloadingFromLibrary = true
				ScorchedEarthUtility.Shutdown()
			end
		end))
	end

	local window = lib.NewWindow({
		title = opts.windowTitle or "Jewsploit – Scorched Earth",
		size = opts.size or UDim2.new(0, 560, 0.65, 0),
	})
	state.window = window

	local combatTab = window:AddTab("  Combat  ")
	local movementTab = window:AddTab("  Movement  ")
	local visualTab = window:AddTab("  Visual  ")
	local utilityTab = window:AddTab("  Utility  ")
	lib:CreateSettingsTab(window)
	-- Apply custom theme after CreateSettingsTab, which resets Presets to Default.
	ScorchedEarthUtility.SetTheme(opts.themeName or "Scorched Earth")

	-- Combat Tab
	local weaponSection = combatTab:AddSection("Weapon Handling", 1)
	local aimbotSection = combatTab:AddSection("Aimbot", 1)
	local silentAimSection = combatTab:AddSection("Silent Aim", 2)
	local diagnosticsSection = combatTab:AddSection("Client Discovery", 2)

	weaponSection:AddToggle({
		text = "Instant Reload",
		tooltip = "Zeros reload/equip durations on equipped tools and weapon config tables.",
		state = false,
		flag = "InstantReload",
		callback = function(val)
			state.instantReloadEnabled = val
			if val then
				local patched = scanAndPatchWeapons()
				notify("Instant Reload Enabled (" .. tostring(patched) .. " fields)", 3)
			else
				if not state.noRecoilEnabled then
					restoreWeaponOverrides()
				end
				notify("Instant Reload Disabled", 2.5)
			end
		end,
	})

	weaponSection:AddToggle({
		text = "No Recoil / No Spread",
		tooltip = "Zeros recoil, kick, sway, and spread fields and stabilizes camera recoil.",
		state = false,
		flag = "NoRecoil",
		callback = function(val)
			state.noRecoilEnabled = val
			if val then
				local patched = scanAndPatchWeapons()
				notify("No Recoil Enabled (" .. tostring(patched) .. " fields)", 3)
			else
				if not state.instantReloadEnabled then
					restoreWeaponOverrides()
				end
				notify("No Recoil Disabled", 2.5)
			end
		end,
	})

	diagnosticsSection:AddButton({
		text = "Rescan Weapon Configs",
		tooltip = "Scans character, backpack, camera viewmodels, and client GC tables.",
		confirm = false,
		callback = function()
			local patched = scanAndPatchWeapons()
			notify("Weapon scan complete: " .. tostring(patched) .. " matching fields", 3.5)
		end,
	})

	diagnosticsSection:AddButton({
		text = "Dump Game Structure (scan.txt)",
		tooltip = "Writes live Workspace, Camera, Remote, and PlayerScripts layout to Jewsploit/scan.txt.",
		confirm = false,
		callback = function()
			dumpDataModelScan()
			notify("Saved live structure to Jewsploit/scan.txt", 4)
		end,
	})

	aimbotSection:AddToggle({
		text = "Aimbot",
		tooltip = "Smoothly locks camera onto the closest target inside FOV.",
		state = false,
		flag = "AimbotEnabled",
		callback = function(val)
			state.aimbotEnabled = val
			notify(val and "Aimbot Enabled" or "Aimbot Disabled", 2.5)
		end,
	}):AddBind({
		text = "Aimbot Key",
		flag = "AimbotKeybind",
		mode = "hold",
		nomouse = false,
		bind = Enum.UserInputType.MouseButton2,
		callback = function(active)
			state.aimbotKeyDown = active == true
		end,
	})

	aimbotSection:AddList({
		text = "Aimbot Mode",
		flag = "AimbotMode",
		values = { "Hold", "Always" },
		selected = state.aimbotMode,
		callback = function(choice) state.aimbotMode = choice end,
	})

	aimbotSection:AddList({
		text = "Target Part",
		flag = "AimbotTargetPart",
		values = { "Head", "UpperTorso", "HumanoidRootPart" },
		selected = state.aimbotTargetPart,
		callback = function(choice) state.aimbotTargetPart = choice end,
	})

	aimbotSection:AddSlider({
		text = "Smoothing",
		flag = "AimbotSmoothing",
		suffix = "",
		min = 1,
		max = 20,
		increment = 1,
		value = state.aimbotSmoothing,
		callback = function(val) state.aimbotSmoothing = val end,
	})

	aimbotSection:AddSlider({
		text = "Aimbot FOV",
		flag = "AimbotFOV",
		suffix = " px",
		min = 30,
		max = 500,
		increment = 5,
		value = state.aimbotFov,
		callback = function(val) state.aimbotFov = val end,
	})

	aimbotSection:AddSlider({
		text = "Velocity Prediction",
		flag = "AimbotPrediction",
		suffix = "s",
		min = 0,
		max = 0.25,
		increment = 0.01,
		value = state.aimbotPrediction,
		callback = function(val) state.aimbotPrediction = val end,
	})

	aimbotSection:AddToggle({
		text = "Show Aimbot FOV",
		state = false,
		flag = "AimbotShowFOV",
		callback = function(val) state.aimbotShowFov = val end,
	})

	aimbotSection:AddToggle({
		text = "Aimbot Wall Check",
		state = state.aimbotWallCheck,
		flag = "AimbotWallCheck",
		callback = function(val) state.aimbotWallCheck = val end,
	})

	aimbotSection:AddToggle({
		text = "Aimbot Team Check",
		state = state.aimbotTeamCheck,
		flag = "AimbotTeamCheck",
		callback = function(val) state.aimbotTeamCheck = val end,
	})

	silentAimSection:AddToggle({
		text = "Silent Aim",
		tooltip = "Redirects client Workspace raycasts toward targets inside Silent FOV.",
		state = false,
		flag = "SilentAimEnabled",
		callback = function(val)
			state.silentAimEnabled = val
			if val then
				installNamecallHook()
				notify("Silent Aim Enabled", 2.5)
			else
				maybeReleaseNamecallHook()
				notify("Silent Aim Disabled", 2.5)
			end
		end,
	})

	silentAimSection:AddList({
		text = "Silent Target Part",
		flag = "SilentAimTargetPart",
		values = { "Head", "UpperTorso", "HumanoidRootPart" },
		selected = state.silentAimTargetPart,
		callback = function(choice) state.silentAimTargetPart = choice end,
	})

	silentAimSection:AddSlider({
		text = "Silent FOV",
		flag = "SilentAimFOV",
		suffix = " px",
		min = 30,
		max = 500,
		increment = 5,
		value = state.silentAimFov,
		callback = function(val) state.silentAimFov = val end,
	})

	silentAimSection:AddSlider({
		text = "Hit Chance",
		flag = "SilentAimHitChance",
		suffix = "%",
		min = 10,
		max = 100,
		increment = 5,
		value = state.silentAimHitChance,
		callback = function(val) state.silentAimHitChance = val end,
	})

	silentAimSection:AddToggle({
		text = "Show Silent FOV",
		state = false,
		flag = "SilentAimShowFOV",
		callback = function(val) state.silentAimShowFov = val end,
	})

	silentAimSection:AddToggle({
		text = "Silent Wall Check",
		state = state.silentAimWallCheck,
		flag = "SilentAimWallCheck",
		callback = function(val) state.silentAimWallCheck = val end,
	})

	silentAimSection:AddToggle({
		text = "Silent Team Check",
		state = state.silentAimTeamCheck,
		flag = "SilentAimTeamCheck",
		callback = function(val) state.silentAimTeamCheck = val end,
	})

	-- Movement Tab
	local speedSection = movementTab:AddSection("Speed & Jump", 1)
	local flightSection = movementTab:AddSection("Flight & Fall", 2)

	speedSection:AddList({
		text = "Speed Method",
		flag = "SpeedMethod",
		values = { "CFrame", "Humanoid" },
		selected = state.speedMode,
		callback = function(choice)
			state.speedMode = choice
			if state.humanoid then
				applyMovementStats(state.humanoid)
			end
		end,
	})

	speedSection:AddToggle({
		text = "Speed Hack",
		tooltip = "CFrame mode translates position directly; Humanoid mode sets WalkSpeed.",
		state = false,
		flag = "SpeedHack",
		callback = function(val)
			state.speedHackEnabled = val
			if state.humanoid then
				applyMovementStats(state.humanoid)
			end
			notify(val and "Speed Hack Enabled" or "Speed Hack Disabled", 2.5)
		end,
	})

	speedSection:AddSlider({
		text = "WalkSpeed",
		tooltip = "Base movement speed in studs/s.",
		flag = "WalkSpeedValue",
		suffix = " studs/s",
		min = 16,
		max = 128,
		increment = 1,
		value = state.walkSpeed,
		callback = function(val)
			state.walkSpeed = val
			if state.humanoid then
				applyMovementStats(state.humanoid)
			end
		end,
	})

	speedSection:AddToggle({
		text = "Sprint Boost (Hold LShift)",
		tooltip = "Applies sprint multiplier while holding LeftShift.",
		state = false,
		flag = "SprintBoost",
		callback = function(val)
			state.sprintEnabled = val
			if state.humanoid then
				applyMovementStats(state.humanoid)
			end
		end,
	})

	speedSection:AddSlider({
		text = "Sprint Multiplier",
		tooltip = "Speed multiplier while holding LeftShift.",
		flag = "SprintMultiplier",
		suffix = "x",
		min = 1.1,
		max = 4.0,
		increment = 0.05,
		value = state.sprintMultiplier,
		callback = function(val)
			state.sprintMultiplier = val
		end,
	})

	speedSection:AddToggle({
		text = "Super Jump",
		tooltip = "Overrides Humanoid.JumpPower.",
		state = false,
		flag = "SuperJump",
		callback = function(val)
			state.superJumpEnabled = val
			if state.humanoid then
				applyMovementStats(state.humanoid)
			end
		end,
	})

	speedSection:AddSlider({
		text = "JumpPower",
		tooltip = "Jump impulse power when Super Jump is enabled.",
		flag = "JumpPowerValue",
		suffix = "",
		min = 50,
		max = 220,
		increment = 2,
		value = state.jumpPower,
		callback = function(val)
			state.jumpPower = val
			if state.humanoid then
				applyMovementStats(state.humanoid)
			end
		end,
	})

	speedSection:AddToggle({
		text = "Double Jump",
		tooltip = "Allows jumping again while airborne.",
		state = false,
		flag = "DoubleJump",
		callback = function(val)
			state.doubleJumpEnabled = val
			state.airJumpsUsed = 0
		end,
	})

	local syncingFly = false
	state.ui.flyToggle = flightSection:AddToggle({
		text = "Fly Mode",
		tooltip = "WASD + Space/LCtrl flight.",
		state = false,
		flag = "FlyMode",
		callback = function(val)
			if not syncingFly then
				ScorchedEarthUtility.SetFly(val)
			end
		end,
	})

	state.ui.flyToggle:AddBind({
		text = "Fly Key",
		flag = "FlyKeybind",
		mode = "toggle",
		bind = Enum.KeyCode.F,
		callback = function(val)
			if state.flyEnabled ~= val then
				syncingFly = true
				setToggleUI(state.ui.flyToggle, val, true)
				syncingFly = false
				ScorchedEarthUtility.SetFly(val)
			end
		end,
	})

	flightSection:AddButton({
		text = "Toggle Fly",
		tooltip = "Quick on/off switch for Fly Mode.",
		confirm = false,
		callback = function()
			local nextState = not state.flyEnabled
			syncingFly = true
			setToggleUI(state.ui.flyToggle, nextState, true)
			syncingFly = false
			ScorchedEarthUtility.SetFly(nextState)
		end,
	})

	flightSection:AddSlider({
		text = "Fly Speed",
		tooltip = "Flight velocity in studs/s.",
		flag = "FlySpeed",
		suffix = " studs/s",
		min = 20,
		max = 220,
		increment = 2,
		value = state.flySpeed,
		callback = function(val)
			state.flySpeed = val
		end,
	})

	flightSection:AddList({
		text = "Fly Method",
		flag = "FlyMethod",
		values = { "CFrame", "Velocity" },
		selected = state.flyMode,
		callback = function(choice)
			state.flyMode = choice
			if choice == "CFrame" then
				cleanupFlyObjects()
			elseif state.flyEnabled then
				ensureFlyObjects()
			end
		end,
	})

	flightSection:AddToggle({
		text = "Fall Damage Immunity",
		tooltip = "Clamps terminal freefall velocity and blocks client fall remotes when supported.",
		state = false,
		flag = "FallImmunity",
		callback = function(val)
			state.fallDamageImmunity = val
			if val then
				installNamecallHook()
				notify("Fall Damage Immunity Enabled", 2.5)
			else
				maybeReleaseNamecallHook()
				notify("Fall Damage Immunity Disabled", 2.5)
			end
		end,
	})

	-- Visual Tab
	local espSection = visualTab:AddSection("ESP & Skeletons", 1)
	local chamsSection = visualTab:AddSection("Chams & HUD", 2)

	local syncingEsp = false
	state.ui.espToggle = espSection:AddToggle({
		text = "Enable ESP",
		tooltip = "Renders 2D boxes, health, names, and distance via Drawing.",
		state = false,
		flag = "EnableESP",
		callback = function(val)
			if not syncingEsp then
				ScorchedEarthUtility.SetESP(val)
			end
		end,
	})

	state.ui.espToggle:AddColor({
		text = "Enemy ESP Color",
		color = state.espEnemyColor,
		flag = "EnemyESPColor",
		callback = function(c3)
			state.espEnemyColor = c3
		end,
	})

	state.ui.espToggle:AddBind({
		text = "ESP Key",
		flag = "ESPKeybind",
		mode = "toggle",
		bind = Enum.KeyCode.V,
		callback = function(val)
			if state.espEnabled ~= val then
				syncingEsp = true
				setToggleUI(state.ui.espToggle, val, true)
				syncingEsp = false
				ScorchedEarthUtility.SetESP(val)
			end
		end,
	})

	espSection:AddColor({
		text = "Ally ESP Color",
		color = state.espAllyColor,
		flag = "AllyESPColor",
		callback = function(c3)
			state.espAllyColor = c3
		end,
	})

	espSection:AddToggle({
		text = "Boxes",
		state = state.espBoxes,
		flag = "ESPBoxes",
		callback = function(val) state.espBoxes = val end,
	})

	espSection:AddToggle({
		text = "Skeletons",
		state = state.espSkeletons,
		flag = "ESPSkeletons",
		callback = function(val) state.espSkeletons = val end,
	})

	espSection:AddToggle({
		text = "Health Bars",
		state = state.espHealthBar,
		flag = "ESPHealthBars",
		callback = function(val) state.espHealthBar = val end,
	})

	espSection:AddToggle({
		text = "Names",
		state = state.espNames,
		flag = "ESPNames",
		callback = function(val) state.espNames = val end,
	})

	espSection:AddToggle({
		text = "Distance",
		state = state.espDistance,
		flag = "ESPDistance",
		callback = function(val) state.espDistance = val end,
	})

	espSection:AddToggle({
		text = "Ignore Teammates",
		state = state.espIgnoreTeammates,
		flag = "ESPIgnoreTeammates",
		callback = function(val) state.espIgnoreTeammates = val end,
	})

	espSection:AddSlider({
		text = "Max ESP Distance",
		flag = "ESPMaxDistance",
		suffix = "m",
		min = 100,
		max = 2500,
		increment = 50,
		value = state.espMaxDistance,
		callback = function(val) state.espMaxDistance = val end,
	})

	chamsSection:AddToggle({
		text = "Enable Chams",
		tooltip = "Applies AlwaysOnTop Highlight instances to enemy/ally characters.",
		state = false,
		flag = "EnableChams",
		callback = function(val)
			ScorchedEarthUtility.SetChams(val)
		end,
	}):AddColor({
		text = "Enemy Chams Color",
		color = state.chamsEnemyColor,
		flag = "EnemyChamsColor",
		callback = function(c3)
			state.chamsEnemyColor = c3
		end,
	})

	chamsSection:AddColor({
		text = "Ally Chams Color",
		color = state.chamsAllyColor,
		flag = "AllyChamsColor",
		callback = function(c3)
			state.chamsAllyColor = c3
		end,
	})

	chamsSection:AddToggle({
		text = "Ignore Teammate Chams",
		state = state.chamsIgnoreTeammates,
		flag = "ChamsIgnoreTeammates",
		callback = function(val) state.chamsIgnoreTeammates = val end,
	})

	chamsSection:AddToggle({
		text = "Coordinates & FPS HUD",
		tooltip = "Displays live X/Y/Z position and FPS in the top-left corner.",
		state = state.hudEnabled,
		flag = "HudEnabled",
		callback = function(val) state.hudEnabled = val end,
	})

	chamsSection:AddToggle({
		text = "Performance Mode (Disable Visuals)",
		tooltip = "Suspends ESP, Chams, and HUD rendering to preserve FPS.",
		state = false,
		flag = "PerformanceMode",
		callback = function(val)
			state.performanceMode = val
			notify(val and "Performance Mode Enabled" or "Performance Mode Disabled", 2.5)
		end,
	})

	-- Utility Tab
	local qolSection = utilityTab:AddSection("Player & World", 1)
	local appearanceSection = utilityTab:AddSection("Theme & Session", 2)

	local syncingNoclip = false
	state.ui.noclipToggle = qolSection:AddToggle({
		text = "NoClip",
		tooltip = "Disables local character collisions so you can pass through walls.",
		state = false,
		flag = "NoClip",
		callback = function(val)
			if not syncingNoclip then
				ScorchedEarthUtility.SetNoClip(val)
			end
		end,
	})

	state.ui.noclipToggle:AddBind({
		text = "NoClip Key",
		flag = "NoClipKeybind",
		mode = "toggle",
		bind = Enum.KeyCode.N,
		callback = function(val)
			if state.noclipEnabled ~= val then
				syncingNoclip = true
				setToggleUI(state.ui.noclipToggle, val, true)
				syncingNoclip = false
				ScorchedEarthUtility.SetNoClip(val)
			end
		end,
	})

	qolSection:AddToggle({
		text = "Infinite Stamina",
		tooltip = "Locks detected Stamina attributes and values at max.",
		state = false,
		flag = "InfiniteStamina",
		callback = function(val)
			state.infiniteStaminaEnabled = val
			notify(val and "Infinite Stamina Enabled" or "Infinite Stamina Disabled", 2.5)
		end,
	})

	qolSection:AddToggle({
		text = "Auto-Pickup / Loot Magnet",
		tooltip = "Fires nearby ammo/med/supply prompts and touch pickups within radius.",
		state = false,
		flag = "LootMagnet",
		callback = function(val)
			state.lootMagnetEnabled = val
			notify(val and "Loot Magnet Enabled" or "Loot Magnet Disabled", 2.5)
		end,
	})

	qolSection:AddSlider({
		text = "Loot Magnet Radius",
		flag = "LootRadius",
		suffix = " studs",
		min = 10,
		max = 120,
		increment = 5,
		value = state.lootRadius,
		callback = function(val) state.lootRadius = val end,
	})

	qolSection:AddToggle({
		text = "Anti-AFK",
		tooltip = "Prevents 20-minute idle kicks via VirtualUser on LocalPlayer.Idled.",
		state = state.antiAfkEnabled,
		flag = "AntiAFK",
		callback = function(val)
			state.antiAfkEnabled = val
			notify(val and "Anti-AFK Enabled" or "Anti-AFK Disabled", 2.5)
		end,
	})

	qolSection:AddToggle({
		text = "Fast Build / Instant Prompts",
		tooltip = "Zeros hold duration on build/repair/demolish prompts and build cooldowns.",
		state = false,
		flag = "FastBuild",
		callback = function(val)
			state.fastBuildEnabled = val
			if not val then
				restoreBuildPrompts()
			end
			notify(val and "Fast Build Enabled" or "Fast Build Disabled", 2.5)
		end,
	})

	appearanceSection:AddList({
		text = "Jewsploit Theme",
		flag = "JewsploitTheme",
		values = { "Scorched Earth", "Dark Charcoal", "Light Ember" },
		selected = "Scorched Earth",
		callback = function(choice)
			ScorchedEarthUtility.SetTheme(choice)
		end,
	})

	appearanceSection:AddButton({
		text = "Check Place Version",
		tooltip = "Reports live PlaceId/PlaceVersion for patch-drift checks.",
		confirm = false,
		callback = function()
			notify(string.format("PlaceId %d | PlaceVersion %d", game.PlaceId, game.PlaceVersion), 4)
		end,
	})

	appearanceSection:AddButton({
		text = "Unload Jewsploit",
		tooltip = "Restores character, drawings, highlights, prompts, and unloads UI.",
		confirm = true,
		callback = function()
			ScorchedEarthUtility.Shutdown()
		end,
	})

	-- Runtime loops & character hooks
	local function resolveAndBindLocalRig()
		local cam = Workspace.CurrentCamera
		local char = localPlayer.Character
		local collider = nil

		if cam and cam.CameraSubject then
			local subj = cam.CameraSubject
			if subj:IsA("Humanoid") and subj.Parent then
				char = char or subj.Parent
			elseif subj:IsA("BasePart") then
				if subj.Parent and subj.Parent:IsA("Model") then
					char = char or subj.Parent
				elseif isLocalNameMatch(subj.Name) then
					collider = subj
				end
			end
		end

		for _, child in ipairs(Workspace:GetChildren()) do
			if child:IsA("Folder") then
				for _, item in ipairs(child:GetChildren()) do
					if item:IsA("Model") and isLocalNameMatch(item.Name) then
						char = char or item
					elseif item:IsA("BasePart") and isLocalNameMatch(item.Name) then
						collider = collider or item
					end
				end
			elseif child:IsA("Model") and isLocalNameMatch(child.Name) then
				char = char or child
			elseif child:IsA("BasePart") and isLocalNameMatch(child.Name) then
				collider = collider or child
			end
		end

		if collider and collider ~= state.colliderPart then
			state.colliderPart = collider
		end
		if char and char ~= state.character then
			if state.trackedRigs[char] then
				unregisterTrackedRig(char)
			end
			task.spawn(bindCharacter, char)
		elseif not char and collider and not state.rootPart then
			state.rootPart = collider
		end
	end

	refreshCharacterBodyFolders()

	trackConnection(state.connections, Workspace.ChildAdded:Connect(function(child)
		if child:IsA("Folder") then
			task.defer(refreshCharacterBodyFolders)
			task.defer(resolveAndBindLocalRig)
		end
	end))

	trackConnection(state.connections, Workspace.DescendantAdded:Connect(function(desc)
		if state.destroyed then
			return
		end
		if desc:IsA("Model") and desc.Parent and desc.Parent:IsA("Folder") and desc.Parent.Parent == Workspace then
			if isLocalNameMatch(desc.Name) then
				task.defer(resolveAndBindLocalRig)
			else
				task.defer(registerTrackedRig, desc, nil)
			end
		elseif desc:IsA("BasePart") and desc.Parent and desc.Parent:IsA("Folder") and desc.Parent.Parent == Workspace then
			if isLocalNameMatch(desc.Name) then
				task.defer(resolveAndBindLocalRig)
			end
		end
	end))

	if Workspace.CurrentCamera then
		trackConnection(state.connections, Workspace.CurrentCamera:GetPropertyChangedSignal("CameraSubject"):Connect(function()
			task.defer(resolveAndBindLocalRig)
		end))
	end

	local function watchPlayer(player)
		if player == localPlayer then
			return
		end
		trackConnection(state.connections, player.CharacterAdded:Connect(function(char)
			task.defer(registerTrackedRig, char, player)
		end))
		if player.Character then
			task.defer(registerTrackedRig, player.Character, player)
		end
	end

	for _, player in ipairs(Players:GetPlayers()) do
		watchPlayer(player)
	end
	trackConnection(state.connections, Players.PlayerAdded:Connect(watchPlayer))

	trackConnection(state.connections, Players.PlayerRemoving:Connect(function(player)
		if player.Character then
			unregisterTrackedRig(player.Character)
		end
		for model, info in pairs(state.trackedRigs) do
			if info.player == player or isNameMatchingPlayer(model.Name, player.Name) then
				unregisterTrackedRig(model)
			end
		end
	end))

	trackConnection(state.connections, UserInputService.JumpRequest:Connect(function()
		if state.destroyed or not state.doubleJumpEnabled or not state.humanoid then
			return
		end
		local currentState = state.humanoid:GetState()
		if currentState == Enum.HumanoidStateType.Freefall or currentState == Enum.HumanoidStateType.FallingDown then
			if state.airJumpsUsed < state.maxAirJumps then
				state.airJumpsUsed = state.airJumpsUsed + 1
				if state.superJumpEnabled and state.rootPart then
					local vel = state.rootPart.AssemblyLinearVelocity
					state.rootPart.AssemblyLinearVelocity = Vector3.new(vel.X, state.jumpPower, vel.Z)
				else
					state.humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
				end
			end
		end
	end))

	trackConnection(state.connections, UserInputService.InputBegan:Connect(function(input, gpe)
		if gpe or state.destroyed then
			return
		end
		if input.KeyCode == Enum.KeyCode.LeftShift and state.sprintEnabled and state.humanoid then
			applyMovementStats(state.humanoid)
		elseif input.KeyCode == Enum.KeyCode.Space and (not state.humanoid or not state.humanoid.Parent) then
			local moveRoot = getLocalMoveRoot()
			if not moveRoot then
				return
			end
			local groundHit = Workspace:Raycast(moveRoot.Position, Vector3.new(0, -4.5, 0), buildLocalRayParams())
			if groundHit then
				state.airJumpsUsed = 0
				if state.superJumpEnabled then
					task.defer(function()
						if moveRoot and moveRoot.Parent then
							local vel = moveRoot.AssemblyLinearVelocity
							if vel.Y < state.jumpPower * 0.85 then
								moveRoot.AssemblyLinearVelocity = Vector3.new(vel.X, state.jumpPower, vel.Z)
							end
						end
					end)
				end
			elseif state.doubleJumpEnabled and state.airJumpsUsed < state.maxAirJumps then
				state.airJumpsUsed = state.airJumpsUsed + 1
				local vel = moveRoot.AssemblyLinearVelocity
				moveRoot.AssemblyLinearVelocity = Vector3.new(vel.X, state.jumpPower, vel.Z)
			end
		end
	end))

	trackConnection(state.connections, UserInputService.InputEnded:Connect(function(input)
		if input.KeyCode == Enum.KeyCode.LeftShift and state.sprintEnabled and state.humanoid then
			applyMovementStats(state.humanoid)
		end
	end))

	trackConnection(state.connections, RunService.Stepped:Connect(function()
		if state.destroyed then
			return
		end
		stepNoclip()
		stepInfiniteStamina()
		local moveRoot = getLocalMoveRoot()
		if moveRoot then
			if (not state.humanoid or not state.humanoid.Parent) and state.airJumpsUsed > 0 then
				if Workspace:Raycast(moveRoot.Position, Vector3.new(0, -4.2, 0), buildLocalRayParams()) then
					state.airJumpsUsed = 0
				end
			end
			if state.fallDamageImmunity then
				local vel = moveRoot.AssemblyLinearVelocity
				if vel.Y < -48 then
					local groundHit = Workspace:Raycast(moveRoot.Position, Vector3.new(0, -12, 0), buildLocalRayParams())
					if groundHit then
						moveRoot.AssemblyLinearVelocity = Vector3.new(vel.X, -20, vel.Z)
					end
				end
			end
		end
	end))

	pcall(function()
		RunService:UnbindFromRenderStep("JewsploitAimbot")
	end)
	RunService:BindToRenderStep("JewsploitAimbot", Enum.RenderPriority.Last.Value, updateAimbotStep)
	state.aimbotRenderBound = true

	trackConnection(state.connections, RunService.RenderStepped:Connect(function(dt)
		if state.destroyed then
			return
		end

		local now = os.clock()
		if (now - state.lastFolderScan) >= 2.0 then
			state.lastFolderScan = now
			refreshCharacterBodyFolders()
			if not state.character or not state.character.Parent or not state.colliderPart or not state.colliderPart.Parent then
				resolveAndBindLocalRig()
			end
		end

		updateFlyStep(dt)
		updateCFrameSpeedStep(dt)
		if state.silentAimEnabled then
			local _, targetPart = findBestTargetInFov(
				state.silentAimFov,
				state.silentAimTargetPart,
				state.silentAimTeamCheck,
				state.silentAimWallCheck
			)
			state.cachedSilentTarget = targetPart
		else
			state.cachedSilentTarget = nil
		end
		updateFovCircles()
		updateEspVisuals()
		if (now - state.lastChamsTick) >= 0.25 then
			state.lastChamsTick = now
			updateChamsVisuals()
		end
		updateHudVisual(dt)

		if (state.instantReloadEnabled or state.noRecoilEnabled) and (now - state.lastWeaponScan) >= state.weaponScanInterval then
			state.lastWeaponScan = now
			scanAndPatchWeapons()
		end

		if state.lootMagnetEnabled and (now - state.lastLootTick) >= 0.1 then
			state.lastLootTick = now
			stepLootMagnet()
		end

		if state.fastBuildEnabled and (now - state.lastBuildTick) >= 0.25 then
			state.lastBuildTick = now
			stepFastBuild()
		end

		if state.noRecoilEnabled and Workspace.CurrentCamera then
			local cam = Workspace.CurrentCamera
			if UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) and state.lastCameraCFrame then
				local _, yaw = cam.CFrame:ToOrientation()
				local lastPitch = select(1, state.lastCameraCFrame:ToOrientation())
				local curPitch = select(1, cam.CFrame:ToOrientation())
				if curPitch > lastPitch and (curPitch - lastPitch) < 0.12 then
					cam.CFrame = CFrame.new(cam.CFrame.Position) * CFrame.fromOrientation(lastPitch, yaw, 0)
				end
			end
			state.lastCameraCFrame = cam.CFrame
		else
			state.lastCameraCFrame = nil
		end
	end))

	installPropertyIndexHook()

	state.antiAfkConnection = trackConnection(state.connections, localPlayer.Idled:Connect(function()
		if state.destroyed or not state.antiAfkEnabled then
			return
		end
		pcall(function()
			VirtualUser:CaptureController()
			VirtualUser:ClickButton2(Vector2.zero)
		end)
	end))

	trackConnection(state.connections, localPlayer.CharacterAdded:Connect(bindCharacter))
	resolveAndBindLocalRig()

	task.defer(dumpDataModelScan)
	state.initialized = true

	if type(EXPECTED_PLACE_VERSION) == "number" and game.PlaceVersion ~= EXPECTED_PLACE_VERSION then
		notify(
			string.format("Version drift: expected %d, live %d", EXPECTED_PLACE_VERSION, game.PlaceVersion),
			6,
			Color3.fromRGB(255, 165, 45)
		)
	else
		local msg = string.format("Jewsploit – Scorched Earth loaded in %.2fs (RightShift)", os.clock() - startClock)
		notify(msg, 4)
		systemNotify("Jewsploit – Scorched Earth", "Loaded! Press RightShift to toggle UI", 4)
	end

	return ScorchedEarthUtility
end

local okInit, initErr = xpcall(function()
	return ScorchedEarthUtility.Init()
end, function(err)
	return debug and debug.traceback and debug.traceback(tostring(err), 2) or tostring(err)
end)

if not okInit then
	warn("[Jewsploit] Init crashed:\n" .. tostring(initErr))
	systemNotify("Jewsploit Init Crash", tostring(initErr), 8)
end

return ScorchedEarthUtility
