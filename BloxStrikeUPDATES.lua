local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/Law-XW/Ze5ezd5d55d5d/refs/heads/main/Source.lua"))()

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local function Clean(Env, Fn)
	pcall(setfenv, Fn, Env)
	return Fn
end

local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

local Bullet = nil
local InventoryController = nil
local OriginalRaycast = nil
local OriginalPredicted = nil
local Ready = false

local Settings = {
	Enabled = false,
	WallCheck = false,
	WallbangCheck = false,
	WallbangIndicator = false,
	RageStatus = false,
	AutoScope = false,
	AntiScopeSlowDown = false,
	AntiScopeZoom = false,
	CustomViewmodel = false,
	ViewmodelX = 0,
	ViewmodelY = 0,
	ViewmodelZ = 0,
	ViewmodelPitch = 0,
	ViewmodelYaw = 0,
	ViewmodelRoll = 0,
	AntiGloves = false,
	VmArms = { Enabled = false, Color = Color3.fromRGB(170, 80, 255), Transparency = 0, Material = "Plastic" },
	VmWeapon = { Enabled = false, Color = Color3.fromRGB(170, 80, 255), Transparency = 0, Material = "Plastic" },
	VmGlow = { Enabled = false, Fill = Color3.fromRGB(170, 80, 255), FillTransparency = 0.8, Outline = Color3.fromRGB(255, 255, 255), OutlineTransparency = 0 },
	ShowFov = false,
	TargetMode = "Nearest",
	FovFill = false,
	FovSize = 150,
	FovColor = Color3.fromRGB(255, 255, 255),
	FovGradient = false,
	Snapline = false,
	FovColor2 = Color3.fromRGB(170, 80, 255),
	SilentEnabled = false,
	SilentWallCheck = false,
	SilentTargetMode = "Nearest",
	SilentShowFov = false,
	SilentFovFill = false,
	SilentFovSize = 150,
	SilentFovColor = Color3.fromRGB(255, 255, 255),
	SilentFovGradient = false,
	SilentSnapline = false,
	SilentFovColor2 = Color3.fromRGB(170, 80, 255),
	AimbotEnabled = false,
	AimbotWallCheck = false,
	AimbotTargetMode = "Nearest",
	AimbotSmoothness = 30,
	AimbotShowFov = false,
	AimbotFovFill = false,
	AimbotFovSize = 150,
	AimbotFovColor = Color3.fromRGB(255, 255, 255),
	AimbotFovGradient = false,
	AimbotSnapline = false,
	AimbotFovColor2 = Color3.fromRGB(170, 80, 255),
	AimbotSticky = false,
	AimbotMobileButton = false,
	Hitsound = false,
	HitsoundName = "Neverlose",
	HitsoundVolume = 50,
	HitNotify = false,
	DamageIndicator = false,
	DamageColor = Color3.fromRGB(255, 255, 255),
	DamageHeadColor = Color3.fromRGB(255, 70, 70),
	DamageKillColor = Color3.fromRGB(255, 200, 60),
	DamageDuration = 1,
	DamageSize = 14,
	AirStrafe = false,
	AirStrafeTurn = 3,
	ThirdPerson = false,
	ThirdPersonMobileButton = false,
	ThirdPersonDistance = 8,
	ThirdPersonHeight = 1,
	ThirdPersonSide = 0,
	AntiAim = false,
	AntiAimMode = "Jitter",
	AntiAimYawOffset = 180,
	AntiAimJitterRange = 45,
	AntiAimSpinSpeed = 540,
	AntiAimPitch = "Up",
	AntiAimPitchAmount = 100,
	AntiAimPauseShoot = true,
	Bhop = false,
	AutoJump = false,
	AutoStrafe = false,
	AutoPeek = false,
	AutoPeekDelay = 0.05,
	AutoPeekMaxDistance = 30,
	NoRecoil = false,
	NoSpread = false,
	Tracer = false,
	TracerColor = Color3.fromRGB(170, 80, 255),
	TracerColor2 = Color3.fromRGB(80, 160, 255),
	TracerGradient = true,
	TracerWidth = 0.12,
	TracerLifetime = 1.2,
	TracerFade = true,
	TracerTaper = true,
	TracerGlow = 1,
	TracerTransparency = 0,
	TracerMaxDistance = 500,
	ShootSound = false,
	ShootSoundName = "Neverlose",
	ShootSoundVolume = 50,
	ShootSoundPitch = 1,
	CameraFov = false,
	CameraFovValue = 90,
	SpectatorList = false,
	SpectatorHideEmpty = true,
	SpectatorColor = Color3.fromRGB(170, 80, 255),
	SpectatorX = 98,
	SpectatorY = 35,
	GrenadeTrajectory = false,
	GrenadeThrowType = "Far",
	GrenadeDuration = 3,
	GrenadeColor = Color3.fromRGB(170, 80, 255),
	GrenadeLandingColor = Color3.fromRGB(255, 90, 90),
	GrenadeThickness = 0.08,
	GrenadeRate = 30,
	StopShootAnimation = false,
	StopReloadAnimation = false,
	StopEquipAnimation = false,
	SkyChanger = false,
	SkyName = "Sky 1",
	SkyCelestial = false,
	SkyStars = 3000,
	SkyRotation = 0,
	Hitmarker = false,
	HitmarkerPosition = "Enemy",
	HitmarkerAnimate = true,
	HitmarkerColor = Color3.fromRGB(255, 255, 255),
	HitmarkerHeadColor = Color3.fromRGB(255, 70, 70),
	HitmarkerKillColor = Color3.fromRGB(255, 200, 60),
	HitmarkerSize = 12,
	HitmarkerGap = 5,
	HitmarkerThickness = 2,
	HitmarkerDuration = 0.35,
	InstantReload = false,
	ReloadTime = 0.001,
	FireRate = false,
	FireRateMultiplier = 2,
	AutoReload = false,
	AutoReloadPercent = 0,
	TargetHud = false,
	TargetHudX = 50,
	TargetHudY = 60,
	BombTimer = false,
	BombTimerX = 50,
	BombTimerY = 8,
	WorldColor = false,
	WorldTint = Color3.fromRGB(255, 255, 255),
	WorldSaturation = 0,
	WorldBrightness = 0,
	WorldContrast = 0,
	WorldAmbient = false,
	WorldAmbientColor = Color3.fromRGB(120, 120, 150),
	FogEnabled = false,
	NoFog = false,
	FogTint = Color3.fromRGB(180, 180, 200),
	FogNear = 0,
	FogFar = 300,
	CustomScope = false,
	ScopeRemoveOverlay = false,
	ScopeColor = Color3.fromRGB(255, 255, 255),
	ScopeLength = 120,
	ScopeGap = 8,
	ScopeThickness = 1,
	ScopeFade = true,
	ScopeDot = false,
	ScopeDotSize = 2,
	WeatherEnabled = false,
	WeatherType = "Rain",
	WeatherAmount = 250,
	WeatherSpeed = 1,
	WeatherSize = 1,
	WeatherWind = 10,
	WeatherWindAngle = 45,
	WeatherRange = 70,
	WeatherTransparency = 0,
	WeatherUseColor = false,
	WeatherColor = Color3.fromRGB(190, 210, 255),
	WeatherLightning = true,
}

local State = {
	Part = nil,
	SilentPart = nil,
	AimbotPart = nil,
	AimbotLocked = nil,
	AimbotGate = true,
	AimbotMobileActive = false,
	MobileGui = nil,
	Candidates = {},
	Bots = {},
	Ignore = {},
	Scoped = false,
	Target = nil,
	Wallbang = false,
	WallbangState = "None",
	RageStatus = "Off",
	ShotAim = nil,
	ShotSeq = nil,
	HooksOff = false,
	LastScan = 0,
	Connections = {},
}

local WallParams = RaycastParams.new()
WallParams.FilterType = Enum.RaycastFilterType.Exclude
WallParams.RespectCanCollide = true
WallParams.IgnoreWater = true

local FovGui = Instance.new("ScreenGui")
FovGui.Name = "FovGui"
FovGui.IgnoreGuiInset = true
FovGui.ResetOnSpawn = false
FovGui.DisplayOrder = 10
if not pcall(function()
	FovGui.Parent = (gethui and gethui()) or game:GetService("CoreGui")
end) then
	FovGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
end

local FovFrame = Instance.new("Frame")
FovFrame.AnchorPoint = Vector2.new(0.5, 0.5)
FovFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
FovFrame.BackgroundTransparency = 1
FovFrame.BorderSizePixel = 0
FovFrame.Visible = false
FovFrame.Parent = FovGui

local FovCorner = Instance.new("UICorner")
FovCorner.CornerRadius = UDim.new(1, 0)
FovCorner.Parent = FovFrame

local FovStroke = Instance.new("UIStroke")
FovStroke.Thickness = 1
FovStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
FovStroke.Color = Color3.fromRGB(255, 255, 255)
FovStroke.Parent = FovFrame

local FovFillGradient = Instance.new("UIGradient")
FovFillGradient.Parent = FovFrame

local FovStrokeGradient = Instance.new("UIGradient")
FovStrokeGradient.Parent = FovStroke

local SnapFrame = Instance.new("Frame")
SnapFrame.AnchorPoint = Vector2.new(0.5, 0.5)
SnapFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
SnapFrame.BorderSizePixel = 0
SnapFrame.Visible = false
SnapFrame.Parent = FovGui

local SnapGradient = Instance.new("UIGradient")
SnapGradient.Parent = SnapFrame

local ProggyUrl = "https://raw.githubusercontent.com/ocornut/imgui/master/misc/fonts/ProggyClean.ttf"
local ProggyFont = Font.fromEnum(Enum.Font.Code)
local CrosshairLabels = {}

local function CreateCrosshairLabel(Offset)
	local Text = Instance.new("TextLabel")
	Text.AnchorPoint = Vector2.new(0.5, 0)
	Text.BackgroundTransparency = 1
	Text.BorderSizePixel = 0
	Text.Size = UDim2.fromOffset(240, 16)
	Text.Position = UDim2.new(0.5, 0, 0.5, Offset)
	Text.FontFace = ProggyFont
	Text.TextSize = 13
	Text.TextColor3 = Color3.fromRGB(255, 255, 255)
	Text.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
	Text.TextStrokeTransparency = 0.35
	Text.Text = ""
	Text.Visible = false
	Text.Parent = FovGui
	table.insert(CrosshairLabels, Text)
	return Text
end

local StatusLabel = CreateCrosshairLabel(26)
local WallbangLabel = CreateCrosshairLabel(42)

task.spawn(function()
	local Success, Face = pcall(function()
		local Http = game:GetService("HttpService")
		local Folder = "ProggyFont"
		if not isfolder(Folder) then
			makefolder(Folder)
		end
		local FontPath = Folder .. "/ProggyClean.ttf"
		if not isfile(FontPath) then
			writefile(FontPath, game:HttpGet(ProggyUrl))
		end
		local FamilyPath = Folder .. "/ProggyClean.json"
		writefile(FamilyPath, Http:JSONEncode({
			name = "ProggyClean",
			faces = {
				{ name = "Regular", weight = 400, style = "normal", assetId = getcustomasset(FontPath) },
			},
		}))
		return Font.new(getcustomasset(FamilyPath), Enum.FontWeight.Regular, Enum.FontStyle.Normal)
	end)
	if Success and Face then
		ProggyFont = Face
		for _, Text in ipairs(CrosshairLabels) do
			Text.FontFace = Face
		end
	end
end)

local CrosshairActive = false
local StatusColors = {
	["Off"] = Color3.fromRGB(255, 70, 70),
	["Idle"] = Color3.fromRGB(200, 200, 200),
	["No Weapon"] = Color3.fromRGB(255, 70, 70),
	["Target"] = Color3.fromRGB(255, 200, 70),
	["Shooting"] = Color3.fromRGB(90, 255, 90),
	["Reloading"] = Color3.fromRGB(255, 160, 60),
	["No Ammo"] = Color3.fromRGB(255, 70, 70),
}
local WallbangColors = {
	["Wallbang"] = Color3.fromRGB(90, 255, 90),
	["Visible"] = Color3.fromRGB(255, 255, 255),
	["Blocked"] = Color3.fromRGB(255, 70, 70),
	["None"] = Color3.fromRGB(150, 150, 150),
}
local WallbangTexts = {
	["Wallbang"] = "Yes",
	["Visible"] = "Visible",
	["Blocked"] = "No",
	["None"] = "-",
}

table.insert(State.Connections, RunService.RenderStepped:Connect(function()
	local ShowStatus = Settings.RageStatus
	local ShowWallbang = Settings.WallbangIndicator
	if not ShowStatus and not ShowWallbang then
		if CrosshairActive then
			CrosshairActive = false
			StatusLabel.Visible = false
			WallbangLabel.Visible = false
		end
		return
	end
	CrosshairActive = true

	StatusLabel.Visible = ShowStatus
	if ShowStatus then
		StatusLabel.Text = "Ragebot: " .. State.RageStatus
		StatusLabel.TextColor3 = StatusColors[State.RageStatus] or StatusColors.Idle
	end

	WallbangLabel.Visible = ShowWallbang
	if ShowWallbang then
		local WallState = State.WallbangState
		WallbangLabel.Position = UDim2.new(0.5, 0, 0.5, ShowStatus and 42 or 26)
		WallbangLabel.Text = "Wallbang: " .. (WallbangTexts[WallState] or "-")
		WallbangLabel.TextColor3 = WallbangColors[WallState] or WallbangColors.None
	end
end))

local function CreateFovSet()
	local Frame = Instance.new("Frame")
	Frame.AnchorPoint = Vector2.new(0.5, 0.5)
	Frame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Frame.BackgroundTransparency = 1
	Frame.BorderSizePixel = 0
	Frame.Visible = false
	Frame.Parent = FovGui

	local Corner = Instance.new("UICorner")
	Corner.CornerRadius = UDim.new(1, 0)
	Corner.Parent = Frame

	local Stroke = Instance.new("UIStroke")
	Stroke.Thickness = 1
	Stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	Stroke.Color = Color3.fromRGB(255, 255, 255)
	Stroke.Parent = Frame

	local FillGradient = Instance.new("UIGradient")
	FillGradient.Parent = Frame

	local StrokeGradient = Instance.new("UIGradient")
	StrokeGradient.Parent = Stroke

	local Snap = Instance.new("Frame")
	Snap.AnchorPoint = Vector2.new(0.5, 0.5)
	Snap.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Snap.BorderSizePixel = 0
	Snap.Visible = false
	Snap.Parent = FovGui

	local SnapLineGradient = Instance.new("UIGradient")
	SnapLineGradient.Parent = Snap

	return {
		Frame = Frame,
		FillGradient = FillGradient,
		StrokeGradient = StrokeGradient,
		Snap = Snap,
		SnapGradient = SnapLineGradient,
	}
end

local SilentFov = CreateFovSet()
State.AimbotFov = CreateFovSet()

local function WaitForModule(Path)
	local Module = ReplicatedStorage
	for _, Name in ipairs(Path) do
		Module = Module:WaitForChild(Name)
	end
	if getloadedmodules then
		local Waited = 0
		while Waited < 120 do
			local Loaded = false
			for _, Item in ipairs(getloadedmodules()) do
				if Item == Module then
					Loaded = true
					break
				end
			end
			if Loaded then
				break
			end
			Waited = Waited + 0.25
			task.wait(0.25)
		end
	end
	return require(Module)
end

local ShootSounds = {
	Neverlose = "rbxassetid://8726881116",
	Gamesense = "rbxassetid://4817809188",
	Rust = "rbxassetid://1255040462",
	COD = "rbxassetid://160432334",
	Bameware = "rbxassetid://3124331820",
	Bell = "rbxassetid://6534947240",
	Pop = "rbxassetid://198598793",
}

local ShootSoundNames = { "Neverlose", "Gamesense", "Rust", "COD", "Bameware", "Bell", "Pop" }
local LastShootSound = 0

local function PlayShootSound(Force)
	if not Force and not Settings.ShootSound then
		return
	end
	local Now = os.clock()
	if not Force and Now - LastShootSound < 0.03 then
		return
	end
	LastShootSound = Now

	local Sound = Instance.new("Sound")
	Sound.SoundId = ShootSounds[Settings.ShootSoundName] or ShootSounds.Neverlose
	Sound.Volume = Settings.ShootSoundVolume / 50
	Sound.PlaybackSpeed = Settings.ShootSoundPitch
	Sound.Parent = game:GetService("SoundService")
	Sound:Play()
	game:GetService("Debris"):AddItem(Sound, 3)
end

local TweenService = game:GetService("TweenService")
local TracerCount = 0

local function GetMuzzlePosition(Fallback)
	if InventoryController then
		local Success, Weapon = pcall(InventoryController.peekCurrentEquippedForMovement)
		if Success and type(Weapon) == "table" then
			local Viewmodel = Weapon.Viewmodel
			local Muzzle = type(Viewmodel) == "table" and Viewmodel.MuzzlePart or nil
			if typeof(Muzzle) == "Instance" and Muzzle:IsA("BasePart") and Muzzle.Parent then
				return Muzzle.Position
			end
		end
	end
	local Current = workspace.CurrentCamera
	if Current then
		return (Current.CFrame * CFrame.new(0.6, -0.5, -1.5)).Position
	end
	return Fallback
end

local function SpawnTracer(Result)
	if not Settings.Tracer or type(Result) ~= "table" then
		return
	end

	local Origin = Result.Origin
	local Direction = Result.Direction
	local Distance = Result.Distance
	if typeof(Origin) ~= "Vector3" or typeof(Direction) ~= "Vector3" or type(Distance) ~= "number" then
		return
	end

	local End = Origin + Direction * math.min(Distance, Settings.TracerMaxDistance)
	local Start = GetMuzzlePosition(Origin)
	if (End - Start).Magnitude < 0.5 or TracerCount >= 40 then
		return
	end

	TracerCount = TracerCount + 1

	local Terrain = workspace.Terrain
	local First = Instance.new("Attachment")
	First.Parent = Terrain
	First.WorldPosition = Start
	local Second = Instance.new("Attachment")
	Second.Parent = Terrain
	Second.WorldPosition = End

	local Width = Settings.TracerWidth
	local Beam = Instance.new("Beam")
	Beam.Attachment0 = First
	Beam.Attachment1 = Second
	Beam.FaceCamera = true
	Beam.Segments = 1
	Beam.LightInfluence = 0
	Beam.LightEmission = Settings.TracerGlow
	Beam.Width0 = Width
	Beam.Width1 = Settings.TracerTaper and Width * 0.25 or Width
	Beam.Transparency = NumberSequence.new(Settings.TracerTransparency)
	if Settings.TracerGradient then
		Beam.Color = ColorSequence.new(Settings.TracerColor, Settings.TracerColor2)
	else
		Beam.Color = ColorSequence.new(Settings.TracerColor)
	end
	Beam.Parent = Terrain

	local Lifetime = Settings.TracerLifetime
	if Settings.TracerFade then
		TweenService:Create(Beam, TweenInfo.new(Lifetime, Enum.EasingStyle.Quad, Enum.EasingDirection.In), { Width0 = 0, Width1 = 0 }):Play()
	end

	task.delay(Lifetime, function()
		TracerCount = TracerCount - 1
		Beam:Destroy()
		First:Destroy()
		Second:Destroy()
	end)
end

task.spawn(function()
	if not game:IsLoaded() then
		game.Loaded:Wait()
	end
	LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("MainGui", 60)
	task.wait(3)

	local ok, BulletModule = pcall(WaitForModule, { "Components", "Weapon", "Classes", "Bullet" })
	local ok2, InventoryModule = pcall(WaitForModule, { "Controllers", "InventoryController" })
	if not ok or not ok2 then
		Library:Notify("Ragebot failed to load", 3)
		return
	end

	Bullet = BulletModule
	InventoryController = InventoryModule
	OriginalRaycast = Bullet._performRaycast
	OriginalPredicted = Bullet.castPredictedRay

	local function EmitEffects(Result)
		if Settings.Tracer then
			pcall(SpawnTracer, Result)
		end
		if Settings.ShootSound then
			pcall(PlayShootSound, false)
		end
	end

	Bullet._performRaycast = function(self, Spread)
		local Result = OriginalRaycast(self, Spread)
		EmitEffects(Result)
		return Result
	end

	if type(OriginalPredicted) == "function" then
		Bullet.castPredictedRay = function(self, Ray)
			local Result = OriginalPredicted(self, Ray)
			EmitEffects(Result)
			return Result
		end
	end

	local OkBallistics, Ballistics = pcall(WaitForModule, { "MovementV2", "ShotBallistics" })
	local OkRemotes, Remotes = pcall(WaitForModule, { "Database", "Security", "Remotes" })
	if not OkBallistics or not OkRemotes or type(Ballistics) ~= "table" or type(Remotes) ~= "table" then
		Library:Notify("Silent aim hook failed to load", 3)
	else
		local Origin = Vector3.new(0, 0, 0)

		local function FrameOf(Direction)
			local Up = math.abs(Direction.Y) > 0.9999 and Vector3.new(1, 0, 0) or Vector3.new(0, 1, 0)
			return CFrame.lookAlong(Origin, Direction, Up)
		end

		local function SolveAim(Wanted, LocalSpread)
			local Aim = Wanted
			for _ = 1, 16 do
				local Got = FrameOf(Aim):VectorToWorldSpace(LocalSpread)
				local Axis = Got:Cross(Wanted)
				local Size = Axis.Magnitude
				if Size < 1e-7 then
					break
				end
				local Angle = math.atan2(Size, Got:Dot(Wanted))
				Aim = CFrame.fromAxisAngle(Axis / Size, Angle):VectorToWorldSpace(Aim).Unit
			end
			local Final = FrameOf(Aim):VectorToWorldSpace(LocalSpread)
			if (Final - Wanted).Magnitude > 0.001 then
				return Wanted
			end
			return Aim
		end

		local function BuildInner(Original, ...)
			State.ShotAim = nil
			State.ShotSeq = nil
			if State.HooksOff then
				return Original(...)
			end

			local Args = table.pack(...)
			local CameraAim = Args[6]
			if typeof(CameraAim) ~= "Vector3" or CameraAim.Magnitude < 0.0001 then
				return Original(...)
			end

			local Part = State.Part or State.SilentPart
			if not Part and State.ShootPart and os.clock() < (State.ShootUntil or 0) then
				Part = State.ShootPart
			end
			if Part and not Part.Parent then
				Part = nil
			end
			if not Part and not Settings.NoSpread then
				return Original(...)
			end

			local Eye = Args[11]
			if typeof(Eye) ~= "Vector3" then
				Eye = Camera.CFrame.Position
			end

			local FirstAim = CameraAim.Unit
			if Part then
				local Delta = Part.Position - Eye
				if Delta.Magnitude > 0.001 then
					FirstAim = Delta.Unit
				end
			end

			Args[6] = FirstAim
			local Rays = Original(table.unpack(Args, 1, Args.n))
			if type(Rays) ~= "table" or not Rays[1] or typeof(Rays[1].Direction) ~= "Vector3" then
				return Rays
			end

			local Wanted = FirstAim
			if Part and typeof(Rays[1].Origin) == "Vector3" then
				local Delta = Part.Position - Rays[1].Origin
				if Delta.Magnitude > 0.001 then
					Wanted = Delta.Unit
				end
			end

			local FirstFrame = FrameOf(FirstAim)
			local Locals = {}
			for Index, Ray in ipairs(Rays) do
				Locals[Index] = FirstFrame:VectorToObjectSpace(Ray.Direction)
			end

			local Aim = SolveAim(Wanted, Locals[1])
			local AimFrame = FrameOf(Aim)
			for Index, Ray in ipairs(Rays) do
				Ray.Direction = AimFrame:VectorToWorldSpace(Locals[Index]).Unit
			end

			State.ShotAim = Aim
			State.ShotSeq = Args[4]
			return Rays
		end

		local function BuildHook(Original, ...)
			local Packed = table.pack(pcall(BuildInner, Original, ...))
			if Packed[1] then
				return table.unpack(Packed, 2, Packed.n)
			end
			State.ShotAim = nil
			State.ShotSeq = nil
			return Original(...)
		end

		local Hooked = false
		local OriginalBuild = Ballistics.BuildShotRays
		if type(OriginalBuild) == "function" then
			if setreadonly then
				pcall(setreadonly, Ballistics, false)
			end
			Hooked = pcall(function()
				Ballistics.BuildShotRays = function(...)
					return BuildHook(OriginalBuild, ...)
				end
			end) and Ballistics.BuildShotRays ~= OriginalBuild
			if not Hooked and type(hookfunction) == "function" then
				local Old = nil
				local Success, Result = pcall(hookfunction, OriginalBuild, function(...)
					return BuildHook(Old, ...)
				end)
				if Success and type(Result) == "function" then
					Old = Result
					Hooked = true
				end
			end
		end

		local Packet = Remotes.Inventory and Remotes.Inventory.ShootWeapon
		local SentHooked = false
		if Packet and type(Packet.Send) == "function" then
			local OriginalSend = Packet.Send
			local function SendHook(Original, Data, ...)
				if not State.HooksOff and State.ShotAim and type(Data) == "table" and Data.Seq == State.ShotSeq then
					pcall(function()
						Data.AimDirection = State.ShotAim
					end)
				end
				State.ShotAim = nil
				State.ShotSeq = nil
				return Original(Data, ...)
			end
			SentHooked = pcall(function()
				Packet.Send = function(Data, ...)
					return SendHook(OriginalSend, Data, ...)
				end
			end)
			if not SentHooked and type(hookfunction) == "function" then
				local Old = nil
				local Success, Result = pcall(hookfunction, OriginalSend, function(Data, ...)
					return SendHook(Old, Data, ...)
				end)
				if Success and type(Result) == "function" then
					Old = Result
					SentHooked = true
				end
			end
		end

		if not Hooked or not SentHooked then
			Library:Notify("Silent aim hook incomplete", 3)
		end
	end

	local OriginalPeek = InventoryModule.peekCurrentEquippedForMovement
	if type(OriginalPeek) == "function" and checkcaller then
		InventoryModule.peekCurrentEquippedForMovement = function(...)
			local Weapon = OriginalPeek(...)
			if Settings.AntiScopeSlowDown and Weapon and not checkcaller() then
				return setmetatable({}, {
					__index = function(_, Key)
						if Key == "IsAiming" or Key == "IsChargeFiring" then
							return false
						end
						return Weapon[Key]
					end,
				})
			end
			return Weapon
		end
	end

	local OkCamera, CameraModule = pcall(WaitForModule, { "Controllers", "CameraController" })
	local OkConstants, ConstantsModule = pcall(WaitForModule, { "Database", "Custom", "Constants" })
	if OkCamera and type(CameraModule.updateCameraFOV) == "function" and type(OriginalPeek) == "function" and checkcaller then
		local OriginalUpdateFov = CameraModule.updateCameraFOV
		CameraModule.updateCameraFOV = function(Value, ...)
			if Settings.AntiScopeZoom and type(Value) == "number" and not checkcaller() then
				local Default = (OkConstants and ConstantsModule.DEFAULT_CAMERA_FOV) or 70
				if Value < Default then
					local Success, Weapon = pcall(OriginalPeek)
					if Success and type(Weapon) == "table" and Weapon.IsAiming then
						return OriginalUpdateFov(Default, ...)
					end
				end
			end
			return OriginalUpdateFov(Value, ...)
		end
	end

	Ready = true
end)

local VM = {
	Offsets = {
		["X Offset"] = 0,
		["Y Offset"] = 0,
		["Z Offset"] = 0,
	},
	Model = nil,
	Rotation = nil,
	RotationBase = nil,
	Parts = {},
	Highlight = nil,
}

function VM.Classify(Part)
	local Name = Part.Name
	if Name == "HumanoidRootPart" or Name == "ViewmodelLight" then
		return nil
	end
	if Name == "Right Arm" or Name == "Left Arm" or Name == "Sleeve" or Name == "Glove" then
		return "VmArms"
	end
	if Part:FindFirstAncestor("Interactables") then
		return nil
	end
	return "VmWeapon"
end

function VM.Index()
	local List = {}
	local Model = VM.Model
	if typeof(Model) == "Instance" then
		for _, Part in ipairs(Model:GetDescendants()) do
			if Part:IsA("BasePart") and Part.Transparency < 0.95 then
				local Key = VM.Classify(Part)
				if Key then
					table.insert(List, {
						Part = Part,
						Key = Key,
						Color = Part.Color,
						Material = Part.Material,
						Transparency = Part.Transparency,
					})
				end
			end
		end
	end
	VM.Parts = List
end

function VM.Restyle()
	for _, Entry in ipairs(VM.Parts) do
		local Part = Entry.Part
		if Part.Parent then
			local Config = Settings[Entry.Key]
			if Config.Enabled then
				Part.Color = Config.Color
				Part.Material = Enum.Material[Config.Material]
				Part.Transparency = Config.Transparency
			else
				Part.Color = Entry.Color
				Part.Material = Entry.Material
				Part.Transparency = Entry.Transparency
			end
		end
	end

	local Glow = Settings.VmGlow
	local Model = VM.Model
	if not Glow.Enabled or typeof(Model) ~= "Instance" or not Model.Parent then
		if VM.Highlight then
			VM.Highlight:Destroy()
			VM.Highlight = nil
		end
		return
	end
	local Highlight = VM.Highlight
	if not Highlight or Highlight.Parent ~= Model then
		if Highlight then
			Highlight:Destroy()
		end
		Highlight = Instance.new("Highlight")
		Highlight.Name = "ViewmodelGlow"
		Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
		Highlight.Adornee = Model
		Highlight.Parent = Model
		VM.Highlight = Highlight
	end
	Highlight.FillColor = Glow.Fill
	Highlight.FillTransparency = Glow.FillTransparency
	Highlight.OutlineColor = Glow.Outline
	Highlight.OutlineTransparency = Glow.OutlineTransparency
end

function VM.RemoveGloves(Model)
	if typeof(Model) ~= "Instance" then
		return
	end
	for _, Item in ipairs(Model:GetDescendants()) do
		if Item.Name == "Glove" and Item:IsA("BasePart") then
			Item:Destroy()
		end
	end
end

function VM.Refresh()
	VM.Offsets["X Offset"] = Settings.ViewmodelX
	VM.Offsets["Y Offset"] = Settings.ViewmodelY
	VM.Offsets["Z Offset"] = Settings.ViewmodelZ
	if Settings.AntiGloves and VM.Model then
		VM.RemoveGloves(VM.Model)
	end
end

task.spawn(function()
	if not game:IsLoaded() then
		game.Loaded:Wait()
	end
	LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("MainGui", 60)
	task.wait(3)

	local OkData, DataModule = pcall(WaitForModule, { "Controllers", "DataController" })
	if OkData and type(DataModule) == "table" and type(DataModule.Get) == "function" and checkcaller then
		local OriginalGet = DataModule.Get
		DataModule.Get = function(Player, ...)
			if Settings.CustomViewmodel and Player == LocalPlayer and (...) == "Settings.Game.Viewmodel" and not checkcaller() then
				return VM.Offsets
			end
			return OriginalGet(Player, ...)
		end
	end

	local OkView, ViewmodelModule = pcall(WaitForModule, { "Classes", "WeaponComponent", "Classes", "Viewmodel" })
	if OkView and type(ViewmodelModule) == "table" and type(ViewmodelModule.addAttachments) == "function" and checkcaller then
		local OriginalAttach = ViewmodelModule.addAttachments
		ViewmodelModule.addAttachments = function(Self, ...)
			if Settings.AntiGloves and not checkcaller() then
				return
			end
			return OriginalAttach(Self, ...)
		end
	end

	table.insert(State.Connections, RunService.RenderStepped:Connect(function()
		if not InventoryController then
			return
		end
		local Success, Weapon = pcall(InventoryController.peekCurrentEquippedForMovement)
		local Viewmodel = Success and Weapon and Weapon.Viewmodel or nil
		local Model = type(Viewmodel) == "table" and Viewmodel.Model or nil
		local Stats = typeof(Model) == "Instance" and Model:FindFirstChild("Stats") or nil
		local Rotation = Stats and Stats:FindFirstChild("Rotation") or nil
		if Rotation ~= VM.Rotation then
			VM.Rotation = Rotation
			VM.RotationBase = Rotation and Rotation.Value or nil
			VM.Model = Rotation and Model or nil
			if Rotation and Settings.AntiGloves then
				VM.RemoveGloves(Model)
			end
			VM.Index()
			VM.Restyle()
		end
		if Rotation and VM.RotationBase then
			local Target = VM.RotationBase
			if Settings.CustomViewmodel then
				Target = Target + Vector3.new(math.rad(Settings.ViewmodelPitch), math.rad(Settings.ViewmodelYaw), math.rad(Settings.ViewmodelRoll))
			end
			if Rotation.Value ~= Target then
				Rotation.Value = Target
			end
		end
	end))
end)

local function IsAlive(Model)
	if Model:GetAttribute("Dead") == true then
		return false
	end
	local Humanoid = Model:FindFirstChildOfClass("Humanoid")
	if Humanoid and Humanoid.Health <= 0 then
		return false
	end
	return true
end

local function ValidTeam(Team)
	return type(Team) == "string" and Team ~= "" and Team ~= "Spectators"
end

local function IsEnemyParticipant(Participant)
	local Team = Participant:GetAttribute("Team")
	if not ValidTeam(Team) or Participant:GetAttribute("Dead") == true then
		return false
	end
	if workspace:GetAttribute("Gamemode") == "Deathmatch" then
		return true
	end
	return Team ~= LocalPlayer:GetAttribute("Team")
end

local function GetZombiePart(Model)
	local Id = Model:GetAttribute("HordeId")
	if typeof(Id) == "number" then
		local Folder = workspace:FindFirstChild("Horde")
		local Hitbox = Folder and Folder:FindFirstChild("Zombie" .. Id)
		if Hitbox then
			local Head = Hitbox:FindFirstChild("Head")
			if Head and Head:IsA("BasePart") then
				return Head
			end
		end
	end
	local Head = Model:FindFirstChild("Head")
	if Head and Head:IsA("BasePart") then
		return Head
	end
	return nil
end

local function Scan()
	local List = {}
	local Ignore = { Camera }

	if LocalPlayer.Character then
		table.insert(Ignore, LocalPlayer.Character)
	end

	local Horde = workspace:FindFirstChild("Horde")
	if Horde then
		table.insert(Ignore, Horde)
	end

	for _, Player in ipairs(Players:GetPlayers()) do
		if Player.Character then
			table.insert(Ignore, Player.Character)
		end
		if Player ~= LocalPlayer then
			table.insert(List, { Participant = Player })
		end
	end

	table.clear(State.Bots)

	local function Index(Folder, Track)
		if not Folder then
			return
		end
		for _, Model in ipairs(Folder:GetChildren()) do
			if Model:IsA("Model") and Model:GetAttribute("Bot") == true then
				local Id = Model:GetAttribute("CombatantId")
				if Id ~= nil and State.Bots[Id] == nil then
					State.Bots[Id] = Model
				end
				if Track then
					table.insert(Ignore, Model)
				end
			end
		end
	end

	Index(workspace:FindFirstChild("Characters"), true)
	Index(ReplicatedStorage:FindFirstChild("_PVS_CulledCharacters"), false)

	local Combatants = ReplicatedStorage:FindFirstChild("Combatants")
	if Combatants then
		for _, Folder in ipairs(Combatants:GetChildren()) do
			if Folder:IsA("Folder") then
				table.insert(List, { Participant = Folder })
			end
		end
	end

	local function Check(Model)
		if not Model:IsA("Model") or Model == LocalPlayer.Character then
			return
		end
		if Players:GetPlayerFromCharacter(Model) then
			return
		end
		if Model:GetAttribute("HordeId") ~= nil or Model:GetAttribute("Bot") == true then
			table.insert(Ignore, Model)
		end
		if Model:GetAttribute("HordeId") ~= nil then
			table.insert(List, { Model = Model })
		end
	end

	for _, Child in ipairs(workspace:GetChildren()) do
		if Child:IsA("Model") then
			Check(Child)
		elseif Child:IsA("Folder") and Child.Name ~= "Map" and Child.Name ~= "Horde" then
			for _, Inner in ipairs(Child:GetChildren()) do
				Check(Inner)
			end
		end
	end

	State.Candidates = List
	State.Ignore = Ignore
end

function State.ReadHealth(Participant, Character)
	local Health = Character:GetAttribute("Health")
	if type(Health) ~= "number" then
		Health = Participant:GetAttribute("Health")
	end
	if type(Health) ~= "number" then
		return nil
	end
	return Health
end

function State.GetCharacter(Participant)
	if Participant:IsA("Player") then
		return Participant.Character
	end
	local Id = Participant:GetAttribute("CombatantId")
	if Id == nil then
		return nil
	end
	return State.Bots[Id]
end

function State.Resolve(Entry)
	local Participant = Entry.Participant
	if Participant then
		if not Participant.Parent or not IsEnemyParticipant(Participant) then
			return nil
		end
		local Character = State.GetCharacter(Participant)
		if not Character or not Character:IsDescendantOf(workspace) then
			return nil
		end
		if Character:GetAttribute("Dead") == true then
			return nil
		end
		local Health = State.ReadHealth(Participant, Character)
		if Health ~= nil and Health <= 0 then
			return nil
		end
		local Part = Character:FindFirstChild("Head")
		if not Part or not Part:IsA("BasePart") then
			Part = Character:FindFirstChild("HumanoidRootPart")
		end
		if not Part or not Part:IsA("BasePart") then
			return nil
		end
		Entry.Part = Part
		Entry.Model = Character
		return Part, Character
	end

	local Model = Entry.Model
	if Model and Model.Parent and IsAlive(Model) then
		local Part = GetZombiePart(Model)
		if Part and Part.Parent then
			Entry.Part = Part
			return Part, Model
		end
	end
	return nil
end

local function IsVisible(Part, Origin, Model)
	local List = State.Ignore
	local Count = #List
	if Model then
		List[Count + 1] = Model
	end
	WallParams.FilterDescendantsInstances = List
	List[Count + 1] = nil
	return workspace:Raycast(Origin, Part.Position - Origin, WallParams) == nil
end

local WallbangParams = RaycastParams.new()
WallbangParams.FilterType = Enum.RaycastFilterType.Exclude
WallbangParams.IgnoreWater = true
pcall(function()
	WallbangParams.CollisionGroup = "Bullet"
end)

local WallbangExit = RaycastParams.new()
WallbangExit.FilterType = Enum.RaycastFilterType.Include
pcall(function()
	WallbangExit.CollisionGroup = "Bullet"
end)

local WallbangLimits = {
	[Enum.Material.Plastic] = 10,
	[Enum.Material.SmoothPlastic] = 10,
	[Enum.Material.Wood] = 10,
	[Enum.Material.WoodPlanks] = 10,
	[Enum.Material.Cardboard] = 10,
	[Enum.Material.Glass] = 25,
	[Enum.Material.Fabric] = 25,
}

local WallbangVariants = {
	["Sandy Brick"] = 0,
	["IndoorWall"] = 0,
}

local WallbangMapMinimum = {
	["Reactor"] = -1,
}

local WallbangCache = setmetatable({}, { __mode = "k" })

local function IsBulletIgnored(Surface)
	return Surface:FindFirstAncestorWhichIsA("Accessory") ~= nil
		or Surface:HasTag("CharacterAccessory")
		or Surface.Name == "CollisionCapsule"
		or Surface.Name == "HumanoidRootPart"
end

local function SimulateWallbang(Part, Origin, Model, Penetration)
	local Delta = Part.Position - Origin
	local Distance = Delta.Magnitude
	if Distance < 0.01 then
		return true
	end
	local Unit = Delta.Unit
	local Filter = table.clone(State.Ignore)
	if Model then
		table.insert(Filter, Model)
	end
	local Character = LocalPlayer.Character
	if Character then
		table.insert(Filter, Character)
	end
	WallbangParams.FilterDescendantsInstances = Filter

	local MapName = workspace:GetAttribute("Map")
	local MapLimit = type(MapName) == "string" and WallbangMapMinimum[MapName] or nil
	local Used = {}
	local Position = Origin

	for _ = 1, 40 do
		local Remaining = Distance - (Position - Origin):Dot(Unit)
		if Remaining <= 0.05 then
			return true
		end
		local Hit = workspace:Raycast(Position, Unit * Remaining, WallbangParams)
		if not Hit then
			return true
		end
		local Surface = Hit.Instance
		table.insert(Filter, Surface)
		WallbangParams.FilterDescendantsInstances = Filter

		if IsBulletIgnored(Surface) then
			Position = Hit.Position
		else
			WallbangExit.FilterDescendantsInstances = { Surface }
			local Far = Hit.Position + Unit * 1000
			local Exit = workspace:Raycast(Far, Hit.Position - Far, WallbangExit)
			if not Exit then
				return false
			end
			local Thickness = (Hit.Position - Exit.Position).Magnitude
			local Variant = Surface.MaterialVariant
			local Key
			local Limit
			if Variant ~= "" and WallbangVariants[Variant] ~= nil then
				Key = Variant
				Limit = WallbangVariants[Variant]
			else
				local Parent = Surface.Parent
				Key = (Parent and Parent:HasTag("BreakableDoor")) and Enum.Material.Metal or Surface.Material
				Limit = WallbangLimits[Key] or 0
			end
			if Limit == 0 and MapLimit then
				Limit = MapLimit
			end
			Used[Key] = (Used[Key] or 0) + Thickness
			if Used[Key] > Limit + Penetration then
				return false
			end
			Position = Exit.Position
		end
	end
	return false
end

local function CanWallbang(Part, Origin, Model, Penetration)
	local Now = os.clock()
	local Entry = WallbangCache[Part]
	if Entry and Entry.Penetration == Penetration and Now - Entry.Time < 0.1 and (Origin - Entry.Origin).Magnitude < 1 then
		return Entry.Result
	end
	local Result = SimulateWallbang(Part, Origin, Model, Penetration)
	WallbangCache[Part] = { Time = Now, Origin = Origin, Penetration = Penetration, Result = Result }
	return Result
end

local function FindTarget(Range, WallCheck, Mode, FovSize, Penetration)
	local Origin = Camera.CFrame.Position
	local Center = Camera.ViewportSize * 0.5
	local Best = nil
	local BestScore = math.huge

	for _, Entry in ipairs(State.Candidates) do
		local Part, Model = State.Resolve(Entry)
		if Part then
			local Distance = (Part.Position - Origin).Magnitude
			if Distance <= Range and (not WallCheck or IsVisible(Part, Origin, Model) or (Penetration ~= nil and CanWallbang(Part, Origin, Model, Penetration))) then
				if Mode == "FOV" then
					local Point, OnScreen = Camera:WorldToViewportPoint(Part.Position)
					if OnScreen then
						local Offset = (Vector2.new(Point.X, Point.Y) - Center).Magnitude
						if Offset <= FovSize and Offset < BestScore then
							BestScore = Offset
							Best = Part
						end
					end
				elseif Distance < BestScore then
					BestScore = Distance
					Best = Part
				end
			end
		end
	end

	return Best
end

local FovIdle = false
local FovRotated = false
local FovColorA = nil
local FovColorB = nil
local FovColors = nil
local FovLastSize = nil
local FovLastViewport = nil

table.insert(State.Connections, RunService.RenderStepped:Connect(function()
	Camera = workspace.CurrentCamera
	if not Settings.ShowFov and not (Settings.Snapline and Settings.Enabled) then
		if not FovIdle then
			FovIdle = true
			FovFrame.Visible = false
			SnapFrame.Visible = false
		end
		return
	end
	FovIdle = false

	FovFrame.Visible = Settings.ShowFov
	local Viewport = Camera.ViewportSize
	if Settings.FovSize ~= FovLastSize then
		FovLastSize = Settings.FovSize
		FovFrame.Size = UDim2.fromOffset(Settings.FovSize * 2, Settings.FovSize * 2)
	end
	if Viewport ~= FovLastViewport then
		FovLastViewport = Viewport
		FovFrame.Position = UDim2.fromOffset(Viewport.X * 0.5, Viewport.Y * 0.5)
	end
	FovFrame.BackgroundTransparency = Settings.FovFill and 0.75 or 1

	local SecondColor = Settings.FovGradient and Settings.FovColor2 or Settings.FovColor
	if Settings.FovColor ~= FovColorA or SecondColor ~= FovColorB then
		FovColorA = Settings.FovColor
		FovColorB = SecondColor
		FovColors = ColorSequence.new(FovColorA, FovColorB)
		FovFillGradient.Color = FovColors
		FovStrokeGradient.Color = FovColors
	end
	local Colors = FovColors
	if Settings.FovGradient then
		local Rotation = (os.clock() * 90) % 360
		FovFillGradient.Rotation = Rotation
		FovStrokeGradient.Rotation = Rotation
		FovRotated = true
	elseif FovRotated then
		FovRotated = false
		FovFillGradient.Rotation = 0
		FovStrokeGradient.Rotation = 0
	end

	local SnapTarget = State.Target
	local ShowSnap = false
	if Settings.Snapline and Settings.Enabled and SnapTarget and SnapTarget.Parent then
		local Point, OnScreen = Camera:WorldToViewportPoint(SnapTarget.Position)
		if OnScreen then
			local Center = Camera.ViewportSize * 0.5
			local Delta = Vector2.new(Point.X, Point.Y) - Center
			local Length = Delta.Magnitude
			if Length > 1 then
				ShowSnap = true
				SnapFrame.Size = UDim2.fromOffset(Length, 1)
				SnapFrame.Position = UDim2.fromOffset(Center.X + Delta.X * 0.5, Center.Y + Delta.Y * 0.5)
				SnapFrame.Rotation = math.deg(math.atan2(Delta.Y, Delta.X))
				SnapGradient.Color = Colors
			end
		end
	end
	SnapFrame.Visible = ShowSnap
end))

table.insert(State.Connections, RunService.Heartbeat:Connect(Clean({ os = os, pcall = pcall }, function()
	State.Part = nil
	State.Target = nil
	State.Wallbang = false
	State.WallbangState = "None"
	State.RageStatus = "Off"

	if not Settings.Enabled or not Ready then
		return
	end
	State.RageStatus = "Idle"

	if os.clock() - State.LastScan > 0.25 then
		State.LastScan = os.clock()
		Scan()
	end

	local Success, Weapon = pcall(InventoryController.peekCurrentEquippedForMovement)
	if not Success or not Weapon or Weapon.IsDestroyed or not Weapon.Bullet or not Weapon.Properties then
		State.RageStatus = "No Weapon"
		return
	end
	local Penetration = nil
	if Settings.WallbangCheck then
		Penetration = Weapon.Properties.Penetration or 0
	end
	State.Target = FindTarget(Weapon.Properties.Range or 500, Settings.WallCheck or Settings.WallbangCheck, Settings.TargetMode, Settings.FovSize, Penetration)

	local Found = State.Target
	if Found and Found.Parent then
		local Model = Found:FindFirstAncestorOfClass("Model")
		if IsVisible(Found, Camera.CFrame.Position, Model) then
			State.WallbangState = "Visible"
		elseif CanWallbang(Found, Camera.CFrame.Position, Model, Weapon.Properties.Penetration or 0) then
			State.WallbangState = "Wallbang"
			State.Wallbang = true
		else
			State.WallbangState = "Blocked"
		end
		State.RageStatus = "Target"
	end

	if Weapon.IsReloading then
		State.RageStatus = "Reloading"
		return
	end
	if (Weapon.Rounds or 0) <= 0 then
		State.RageStatus = "No Ammo"
		return
	end
	if Weapon.IsShooting then
		return
	end

	local Target = State.Target
	if not Target then
		if State.Scoped and Weapon.IsAiming then
			pcall(Weapon.unscope, Weapon)
		end
		State.Scoped = false
		return
	end

	if Settings.AutoScope and Weapon.Properties.HasScope and not Weapon.IsAiming then
		pcall(Weapon.scope, Weapon)
		if Weapon.IsAiming then
			State.Scoped = true
			return
		end
	end

	State.Part = Target
	State.ShootPart = Target
	State.ShootUntil = os.clock() + 0.3
	pcall(Weapon.shoot, Weapon)
	State.RageStatus = "Shooting"
	State.Part = nil
end)))

local SilentIdle = false
local SilentRotated = false
local SilentColorA = nil
local SilentColorB = nil
local SilentColors = nil
local SilentLastSize = nil
local SilentLastViewport = nil

table.insert(State.Connections, RunService.RenderStepped:Connect(function()
	if not Settings.SilentShowFov and not (Settings.SilentSnapline and Settings.SilentEnabled) then
		if not SilentIdle then
			SilentIdle = true
			SilentFov.Frame.Visible = false
			SilentFov.Snap.Visible = false
		end
		return
	end
	SilentIdle = false

	local Current = workspace.CurrentCamera
	local Viewport = Current.ViewportSize
	local Center = Viewport * 0.5

	SilentFov.Frame.Visible = Settings.SilentShowFov
	if Settings.SilentFovSize ~= SilentLastSize then
		SilentLastSize = Settings.SilentFovSize
		SilentFov.Frame.Size = UDim2.fromOffset(Settings.SilentFovSize * 2, Settings.SilentFovSize * 2)
	end
	if Viewport ~= SilentLastViewport then
		SilentLastViewport = Viewport
		SilentFov.Frame.Position = UDim2.fromOffset(Center.X, Center.Y)
	end
	SilentFov.Frame.BackgroundTransparency = Settings.SilentFovFill and 0.75 or 1

	local SecondColor = Settings.SilentFovGradient and Settings.SilentFovColor2 or Settings.SilentFovColor
	if Settings.SilentFovColor ~= SilentColorA or SecondColor ~= SilentColorB then
		SilentColorA = Settings.SilentFovColor
		SilentColorB = SecondColor
		SilentColors = ColorSequence.new(SilentColorA, SilentColorB)
		SilentFov.FillGradient.Color = SilentColors
		SilentFov.StrokeGradient.Color = SilentColors
	end
	local Colors = SilentColors
	if Settings.SilentFovGradient then
		local Rotation = (os.clock() * 90) % 360
		SilentFov.FillGradient.Rotation = Rotation
		SilentFov.StrokeGradient.Rotation = Rotation
		SilentRotated = true
	elseif SilentRotated then
		SilentRotated = false
		SilentFov.FillGradient.Rotation = 0
		SilentFov.StrokeGradient.Rotation = 0
	end

	local SnapTarget = State.SilentPart
	local ShowSnap = false
	if Settings.SilentSnapline and Settings.SilentEnabled and SnapTarget and SnapTarget.Parent then
		local Point, OnScreen = Current:WorldToViewportPoint(SnapTarget.Position)
		if OnScreen then
			local Delta = Vector2.new(Point.X, Point.Y) - Center
			local Length = Delta.Magnitude
			if Length > 1 then
				ShowSnap = true
				SilentFov.Snap.Size = UDim2.fromOffset(Length, 1)
				SilentFov.Snap.Position = UDim2.fromOffset(Center.X + Delta.X * 0.5, Center.Y + Delta.Y * 0.5)
				SilentFov.Snap.Rotation = math.deg(math.atan2(Delta.Y, Delta.X))
				SilentFov.SnapGradient.Color = Colors
			end
		end
	end
	SilentFov.Snap.Visible = ShowSnap
end))

table.insert(State.Connections, RunService.Heartbeat:Connect(Clean({ os = os, pcall = pcall }, function()
	State.SilentPart = nil

	if not Settings.SilentEnabled or not Ready then
		return
	end

	if os.clock() - State.LastScan > 0.25 then
		State.LastScan = os.clock()
		Scan()
	end

	local Success, Weapon = pcall(InventoryController.peekCurrentEquippedForMovement)
	if not Success or not Weapon or Weapon.IsDestroyed or not Weapon.Bullet or not Weapon.Properties then
		return
	end

	State.SilentPart = FindTarget(Weapon.Properties.Range or 500, Settings.SilentWallCheck, Settings.SilentTargetMode, Settings.SilentFovSize)
end)))

do
local AimbotFov = State.AimbotFov
local AimbotIdle = false
local AimbotRotated = false
local AimbotColorA = nil
local AimbotColorB = nil
local AimbotColors = nil
local AimbotLastSize = nil
local AimbotLastViewport = nil
local AimbotBindName = "BloxStrikeAimbot"

table.insert(State.Connections, RunService.RenderStepped:Connect(function()
	if not Settings.AimbotShowFov and not (Settings.AimbotSnapline and Settings.AimbotEnabled) then
		if not AimbotIdle then
			AimbotIdle = true
			AimbotFov.Frame.Visible = false
			AimbotFov.Snap.Visible = false
		end
		return
	end
	AimbotIdle = false

	local Current = workspace.CurrentCamera
	local Viewport = Current.ViewportSize
	local Center = Viewport * 0.5

	AimbotFov.Frame.Visible = Settings.AimbotShowFov
	if Settings.AimbotFovSize ~= AimbotLastSize then
		AimbotLastSize = Settings.AimbotFovSize
		AimbotFov.Frame.Size = UDim2.fromOffset(Settings.AimbotFovSize * 2, Settings.AimbotFovSize * 2)
	end
	if Viewport ~= AimbotLastViewport then
		AimbotLastViewport = Viewport
		AimbotFov.Frame.Position = UDim2.fromOffset(Center.X, Center.Y)
	end
	AimbotFov.Frame.BackgroundTransparency = Settings.AimbotFovFill and 0.75 or 1

	local SecondColor = Settings.AimbotFovGradient and Settings.AimbotFovColor2 or Settings.AimbotFovColor
	if Settings.AimbotFovColor ~= AimbotColorA or SecondColor ~= AimbotColorB then
		AimbotColorA = Settings.AimbotFovColor
		AimbotColorB = SecondColor
		AimbotColors = ColorSequence.new(AimbotColorA, AimbotColorB)
		AimbotFov.FillGradient.Color = AimbotColors
		AimbotFov.StrokeGradient.Color = AimbotColors
	end
	local Colors = AimbotColors
	if Settings.AimbotFovGradient then
		local Rotation = (os.clock() * 90) % 360
		AimbotFov.FillGradient.Rotation = Rotation
		AimbotFov.StrokeGradient.Rotation = Rotation
		AimbotRotated = true
	elseif AimbotRotated then
		AimbotRotated = false
		AimbotFov.FillGradient.Rotation = 0
		AimbotFov.StrokeGradient.Rotation = 0
	end

	local SnapTarget = State.AimbotPart
	local ShowSnap = false
	if Settings.AimbotSnapline and Settings.AimbotEnabled and SnapTarget and SnapTarget.Parent then
		local Point, OnScreen = Current:WorldToViewportPoint(SnapTarget.Position)
		if OnScreen then
			local Delta = Vector2.new(Point.X, Point.Y) - Center
			local Length = Delta.Magnitude
			if Length > 1 then
				ShowSnap = true
				AimbotFov.Snap.Size = UDim2.fromOffset(Length, 1)
				AimbotFov.Snap.Position = UDim2.fromOffset(Center.X + Delta.X * 0.5, Center.Y + Delta.Y * 0.5)
				AimbotFov.Snap.Rotation = math.deg(math.atan2(Delta.Y, Delta.X))
				AimbotFov.SnapGradient.Color = Colors
			end
		end
	end
	AimbotFov.Snap.Visible = ShowSnap
end))

local function StickyValid(Part, Range, WallCheck)
	local Origin = workspace.CurrentCamera.CFrame.Position
	for _, Entry in ipairs(State.Candidates) do
		if Entry.Part == Part then
			local Live, Model = State.Resolve(Entry)
			if Live ~= Part then
				return false
			end
			if (Part.Position - Origin).Magnitude > Range then
				return false
			end
			if WallCheck and not IsVisible(Part, Origin, Model) then
				return false
			end
			return true
		end
	end
	return false
end

table.insert(State.Connections, RunService.Heartbeat:Connect(Clean({ os = os, pcall = pcall }, function()
	State.AimbotPart = nil

	if not Settings.AimbotEnabled or not Ready or not State.AimbotGate then
		State.AimbotLocked = nil
		return
	end

	if os.clock() - State.LastScan > 0.25 then
		State.LastScan = os.clock()
		Scan()
	end

	local Success, Weapon = pcall(InventoryController.peekCurrentEquippedForMovement)
	if not Success or not Weapon or Weapon.IsDestroyed or not Weapon.Properties then
		return
	end

	local Range = Weapon.Properties.Range or 500
	local Locked = State.AimbotLocked
	if Settings.AimbotSticky and Locked and Locked.Parent and StickyValid(Locked, Range, Settings.AimbotWallCheck) then
		State.AimbotPart = Locked
		return
	end

	State.AimbotPart = FindTarget(Range, Settings.AimbotWallCheck, Settings.AimbotTargetMode, Settings.AimbotFovSize)
	State.AimbotLocked = State.AimbotPart
end)))

pcall(RunService.UnbindFromRenderStep, RunService, AimbotBindName)
RunService:BindToRenderStep(AimbotBindName, Enum.RenderPriority.Camera.Value + 1, function(Delta)
	local Part = State.AimbotPart
	if not Settings.AimbotEnabled or not Part or not Part.Parent then
		return
	end

	local Current = workspace.CurrentCamera
	if not Current then
		return
	end

	local Origin = Current.CFrame.Position
	local Offset = Part.Position - Origin
	if Offset.Magnitude < 0.1 then
		return
	end

	local Goal = CFrame.lookAt(Origin, Part.Position)
	local Alpha = math.clamp(Delta * (101 - Settings.AimbotSmoothness) * 0.6, 0.01, 1)
	Current.CFrame = Current.CFrame:Lerp(Goal, Alpha)
end)
end

local HudKit = {}
local TargetHud = { Destroy = function() end }
local BombTimer = { Destroy = function() end }

do
	local Palette = Library.Theme or {
		Accent = Color3.fromRGB(96, 112, 190),
		Background = Color3.fromRGB(8, 9, 14),
		Field = Color3.fromRGB(17, 18, 27),
		Inline = Color3.fromRGB(36, 39, 56),
		Glow = Color3.fromRGB(60, 65, 92),
		Outline = Color3.fromRGB(2, 2, 4),
		Text = Color3.fromRGB(212, 216, 230),
		DimText = Color3.fromRGB(122, 128, 152),
	}
	local HudFont = Library.Font or Font.fromEnum(Enum.Font.Code)
	local HudParent = Library.Gui or FovGui
	local LowColor = Color3.fromRGB(255, 50, 50)
	local HighColor = Color3.fromRGB(90, 255, 90)

	local function Themed(Object, Property, Key)
		Object[Property] = Palette[Key]
		if type(Library.Themed) == "table" then
			table.insert(Library.Themed, { Object, Property, Key })
		end
	end

	local function Make(Class, Props, Themes)
		local Object = Instance.new(Class)
		if Object:IsA("GuiObject") then
			Object.BorderSizePixel = 0
		end
		local Parent = nil
		for Key, Value in pairs(Props) do
			if Key == "Parent" then
				Parent = Value
			else
				Object[Key] = Value
			end
		end
		for Key, Value in pairs(Themes or {}) do
			Themed(Object, Key, Value)
		end
		Object.Parent = Parent
		return Object
	end

	local function Label(Props, Key)
		Props.BackgroundTransparency = 1
		Props.FontFace = HudFont
		Props.TextSize = 13
		Props.Text = Props.Text or ""
		Props.TextXAlignment = Props.TextXAlignment or Enum.TextXAlignment.Left
		return Make("TextLabel", Props, { TextColor3 = Key or "Text" })
	end

	local function Padding(Parent, Amount)
		return Make("UIPadding", {
			PaddingLeft = UDim.new(0, Amount),
			PaddingTop = UDim.new(0, Amount),
			PaddingRight = UDim.new(0, Amount),
			PaddingBottom = UDim.new(0, Amount),
			Parent = Parent,
		})
	end

	local function Outlined(Parent, Props, Key)
		Props.Parent = Parent
		local Object = Make("Frame", Props, { BackgroundColor3 = Key })
		Make("UIStroke", {
			Thickness = 1,
			ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
			Parent = Object,
		}, { Color = "Inline" })
		return Object
	end

	local Root = Make("CanvasGroup", {
		Name = "TargetHud",
		Size = UDim2.fromOffset(200, 58),
		GroupTransparency = 1,
		Visible = false,
		ZIndex = 60,
		Parent = HudParent,
	}, { BackgroundColor3 = "Outline" })
	Padding(Root, 1)

	local Mid = Make("Frame", { Size = UDim2.fromScale(1, 1), Parent = Root }, { BackgroundColor3 = "Inline" })
	Padding(Mid, 1)

	local Inner = Make("Frame", {
		Size = UDim2.fromScale(1, 1),
		ClipsDescendants = true,
		Parent = Mid,
	}, { BackgroundColor3 = "Background" })

	local Overlay = Make("Frame", { Size = UDim2.fromScale(1, 1), Parent = Inner }, { BackgroundColor3 = "Glow" })
	Make("UIGradient", {
		Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.new(0, 0, 0)),
		Transparency = NumberSequence.new(0.35, 0.55),
		Rotation = 90,
		Parent = Overlay,
	})

	local TopLine = Make("Frame", { Size = UDim2.new(1, 0, 0, 1), Parent = Inner }, { BackgroundColor3 = "Accent" })
	Make("UIGradient", {
		Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.new(0.18, 0.18, 0.18)),
		Parent = TopLine,
	})

	local AvatarBox = Outlined(Inner, {
		Position = UDim2.fromOffset(7, 8),
		Size = UDim2.fromOffset(38, 38),
	}, "Field")

	local AvatarImage = Make("ImageLabel", {
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		ScaleType = Enum.ScaleType.Crop,
		Visible = false,
		Parent = AvatarBox,
	})

	local AvatarLetter = Label({
		Size = UDim2.fromScale(1, 1),
		TextXAlignment = Enum.TextXAlignment.Center,
		Parent = AvatarBox,
	}, "DimText")

	local NameLabel = Label({
		Position = UDim2.fromOffset(52, 8),
		Size = UDim2.new(1, -60, 0, 14),
		TextTruncate = Enum.TextTruncate.AtEnd,
		Parent = Inner,
	}, "Text")

	local BarBack = Outlined(Inner, {
		Position = UDim2.fromOffset(52, 25),
		Size = UDim2.new(1, -60, 0, 8),
	}, "Field")

	local BarFill = Make("Frame", {
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = HighColor,
		Parent = BarBack,
	})
	Make("UIGradient", {
		Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.fromRGB(150, 152, 172)),
		Rotation = 90,
		Parent = BarFill,
	})

	local HealthLabel = Label({
		Position = UDim2.fromOffset(52, 37),
		Size = UDim2.new(0.5, -30, 0, 12),
		Parent = Inner,
	}, "DimText")

	local DistanceLabel = Label({
		Position = UDim2.new(0.5, -8, 0, 37),
		Size = UDim2.new(0.5, 0, 0, 12),
		TextXAlignment = Enum.TextXAlignment.Right,
		Parent = Inner,
	}, "DimText")
	Make("UIPadding", { PaddingRight = UDim.new(0, 8), Parent = DistanceLabel })

	local Thumbnails = {}
	local CurrentPart = nil
	local CurrentModel = nil
	local CurrentPlayer = nil
	local LastSeen = 0
	local Alpha = 0
	local Display = 1
	local Snap = true

	local function FindModel(Part)
		for _, Entry in ipairs(State.Candidates) do
			if Entry.Part == Part then
				return Entry.Model
			end
		end
		return Part:FindFirstAncestorOfClass("Model")
	end

	local function ReadHealth(Model)
		local Humanoid = Model:FindFirstChildOfClass("Humanoid")
		if Humanoid and Humanoid.MaxHealth > 0 then
			return Humanoid.Health, Humanoid.MaxHealth
		end
		local Health = Model:GetAttribute("Health")
		local MaxHealth = Model:GetAttribute("MaxHealth")
		if type(Health) == "number" then
			if type(MaxHealth) ~= "number" or MaxHealth <= 0 then
				MaxHealth = math.max(Health, 100)
			end
			return Health, MaxHealth
		end
		return nil, nil
	end

	local function SetAvatar(PlayerObject, Name)
		AvatarLetter.Text = string.upper(string.sub(Name, 1, 1))
		if not PlayerObject then
			AvatarImage.Visible = false
			AvatarLetter.Visible = true
			return
		end
		local Cached = Thumbnails[PlayerObject.UserId]
		if Cached then
			AvatarImage.Image = Cached
			AvatarImage.Visible = true
			AvatarLetter.Visible = false
			return
		end
		AvatarImage.Visible = false
		AvatarLetter.Visible = true
		task.spawn(function()
			local Ok, Image = pcall(Players.GetUserThumbnailAsync, Players, PlayerObject.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100)
			if Ok and Image then
				Thumbnails[PlayerObject.UserId] = Image
				if CurrentPlayer == PlayerObject then
					AvatarImage.Image = Image
					AvatarImage.Visible = true
					AvatarLetter.Visible = false
				end
			end
		end)
	end

	local function SetTarget(Part)
		CurrentPart = Part
		CurrentModel = FindModel(Part)
		CurrentPlayer = CurrentModel and Players:GetPlayerFromCharacter(CurrentModel) or nil
		Snap = true
		if CurrentModel then
			local Name = CurrentPlayer and CurrentPlayer.DisplayName or CurrentModel.Name
			NameLabel.Text = Name
			SetAvatar(CurrentPlayer, Name)
		end
	end

	local Connection = RunService.RenderStepped:Connect(function(Delta)
		local Part = nil
		if Settings.TargetHud then
			Part = State.Target or State.SilentPart
			if Part and not Part.Parent then
				Part = nil
			end
		end

		if Part then
			LastSeen = os.clock()
			if Part ~= CurrentPart then
				SetTarget(Part)
			end
		end

		local Wanted = Settings.TargetHud and CurrentModel ~= nil and (Part ~= nil or os.clock() - LastSeen < 0.6)
		Alpha = Alpha + ((Wanted and 1 or 0) - Alpha) * math.min(1, Delta * 14)
		Root.GroupTransparency = 1 - Alpha
		Root.Visible = Alpha > 0.01

		local X = Settings.TargetHudX / 100
		Root.AnchorPoint = Vector2.new(X, 0)
		Root.Position = UDim2.fromScale(X, Settings.TargetHudY / 100)

		if not Root.Visible or not CurrentModel then
			return
		end

		local Health, MaxHealth = ReadHealth(CurrentModel)
		local Fraction = 0
		if Health then
			Fraction = math.clamp(Health / MaxHealth, 0, 1)
			HealthLabel.Text = string.format("%d HP", math.ceil(Health))
		else
			HealthLabel.Text = "N/A"
		end

		if Snap then
			Display = Fraction
			Snap = false
		else
			Display = Display + (Fraction - Display) * math.min(1, Delta * 12)
		end
		BarFill.Size = UDim2.fromScale(Display, 1)
		BarFill.BackgroundColor3 = LowColor:Lerp(HighColor, Display)

		if CurrentPart and CurrentPart.Parent then
			local Origin = workspace.CurrentCamera.CFrame.Position
			DistanceLabel.Text = string.format("%d studs", math.floor((CurrentPart.Position - Origin).Magnitude))
		end
	end)
	table.insert(State.Connections, Connection)

	TargetHud.Destroy = function()
		Connection:Disconnect()
		Root:Destroy()
	end

	local Collection = game:GetService("CollectionService")
	local Http = game:GetService("HttpService")

	local BombRoot = Make("CanvasGroup", {
		Name = "BombTimer",
		Size = UDim2.fromOffset(170, 46),
		GroupTransparency = 1,
		Visible = false,
		ZIndex = 60,
		Parent = HudParent,
	}, { BackgroundColor3 = "Outline" })
	Padding(BombRoot, 1)

	local BombMid = Make("Frame", { Size = UDim2.fromScale(1, 1), Parent = BombRoot }, { BackgroundColor3 = "Inline" })
	Padding(BombMid, 1)

	local BombInner = Make("Frame", {
		Size = UDim2.fromScale(1, 1),
		ClipsDescendants = true,
		Parent = BombMid,
	}, { BackgroundColor3 = "Background" })

	local BombOverlay = Make("Frame", { Size = UDim2.fromScale(1, 1), Parent = BombInner }, { BackgroundColor3 = "Glow" })
	Make("UIGradient", {
		Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.new(0, 0, 0)),
		Transparency = NumberSequence.new(0.35, 0.55),
		Rotation = 90,
		Parent = BombOverlay,
	})

	local BombLine = Make("Frame", { Size = UDim2.new(1, 0, 0, 1), Parent = BombInner }, { BackgroundColor3 = "Accent" })
	Make("UIGradient", {
		Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.new(0.18, 0.18, 0.18)),
		Parent = BombLine,
	})

	Label({
		Text = "BOMB",
		Position = UDim2.fromOffset(8, 5),
		Size = UDim2.new(0.5, -8, 0, 12),
		Parent = BombInner,
	}, "DimText")

	local BombStatus = Label({
		Position = UDim2.new(0.5, 0, 0, 5),
		Size = UDim2.new(0.5, -8, 0, 12),
		TextXAlignment = Enum.TextXAlignment.Right,
		Parent = BombInner,
	}, "Text")

	local BombTime = Label({
		Position = UDim2.fromOffset(8, 19),
		Size = UDim2.new(0.5, -8, 0, 12),
		Parent = BombInner,
	}, "Text")

	local BombInfo = Label({
		Position = UDim2.new(0.5, 0, 0, 19),
		Size = UDim2.new(0.5, -8, 0, 12),
		TextXAlignment = Enum.TextXAlignment.Right,
		Parent = BombInner,
	}, "DimText")

	local BombBarBack = Outlined(BombInner, {
		Position = UDim2.fromOffset(8, 34),
		Size = UDim2.new(1, -16, 0, 6),
	}, "Field")

	local BombFill = Make("Frame", {
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = HighColor,
		Parent = BombBarBack,
	})
	Make("UIGradient", {
		Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.fromRGB(150, 152, 172)),
		Rotation = 90,
		Parent = BombFill,
	})

	local BombModel = nil
	local BombLookup = 0
	local BombRaw = nil
	local ExplodeAt = nil
	local BombTotal = 40
	local BombAlpha = 0
	local EndedAt = nil

	local function ReadBombData(Model)
		local Raw = Model:GetAttribute("BombPlanted")
		if type(Raw) ~= "string" then
			BombRaw = nil
			ExplodeAt = nil
			return
		end
		if Raw == BombRaw then
			return
		end
		BombRaw = Raw
		ExplodeAt = nil
		local Ok, Data = pcall(Http.JSONDecode, Http, Raw)
		if not Ok or type(Data) ~= "table" then
			return
		end
		local Planted = type(Data.Time) == "number" and Data.Time or workspace:GetServerTimeNow()
		local Duration = type(Data.TimeUntilExplode) == "number" and Data.TimeUntilExplode or 40
		BombTotal = math.max(Duration, 0.1)
		ExplodeAt = Planted + BombTotal
	end

	local function FindDefuser()
		local Now = workspace:GetServerTimeNow()
		for _, Other in ipairs(Players:GetPlayers()) do
			if Other:GetAttribute("IsDefusingBomb") == true then
				local Kit = Other:GetAttribute("HasDefuseKit") == true
				local Duration = Kit and 5 or 10
				local Left = Duration
				local Start = Other:GetAttribute("DefuseStartTime")
				if type(Start) == "number" then
					local Elapsed = Now - Start
					if Elapsed >= 0 and Elapsed <= math.max(Duration, 12) then
						Left = math.max(Duration - Elapsed, 0)
					end
				end
				return Left, Kit
			end
		end
		return nil, false
	end

	local BombConnection = RunService.RenderStepped:Connect(function(Delta)
		local Now = os.clock()

		if Settings.BombTimer and (not BombModel or not BombModel.Parent or Now - BombLookup > 0.5) then
			BombLookup = Now
			local Found = Collection:GetTagged("Bomb")[1]
			if Found ~= BombModel then
				BombModel = Found
				BombRaw = nil
				ExplodeAt = nil
				EndedAt = nil
			end
		end

		local Present = Settings.BombTimer and BombModel ~= nil and BombModel.Parent ~= nil
		local Defused = false
		local Exploded = false
		local Remaining = 0
		if Present then
			ReadBombData(BombModel)
			local DefusedValue = BombModel:GetAttribute("Defused")
			Defused = DefusedValue ~= nil and DefusedValue ~= false
			Exploded = BombModel:GetAttribute("Exploding") == true or BombModel:GetAttribute("Exploded") == true
			if ExplodeAt then
				Remaining = math.max(ExplodeAt - workspace:GetServerTimeNow(), 0)
			end
		end

		local Active = Present and ExplodeAt ~= nil
		local Ended = Defused or Exploded or (Active and Remaining <= 0)
		if Active and Ended then
			EndedAt = EndedAt or Now
		else
			EndedAt = nil
		end

		local Wanted = Active and (EndedAt == nil or Now - EndedAt < 3)
		BombAlpha = BombAlpha + ((Wanted and 1 or 0) - BombAlpha) * math.min(1, Delta * 14)
		BombRoot.GroupTransparency = 1 - BombAlpha
		BombRoot.Visible = BombAlpha > 0.01

		local X = Settings.BombTimerX / 100
		BombRoot.AnchorPoint = Vector2.new(X, 0)
		BombRoot.Position = UDim2.fromScale(X, Settings.BombTimerY / 100)

		if not BombRoot.Visible or not Active then
			return
		end

		local DefuseLeft = nil
		local Kit = false
		if not Ended then
			DefuseLeft, Kit = FindDefuser()
		end

		local Fraction = 0
		if Defused then
			Fraction = 1
		elseif not Ended then
			Fraction = math.clamp(Remaining / BombTotal, 0, 1)
		end
		BombFill.Size = UDim2.fromScale(Fraction, 1)
		BombFill.BackgroundColor3 = LowColor:Lerp(HighColor, Fraction)

		if Defused then
			BombStatus.Text = "Defused"
			BombStatus.TextColor3 = HighColor
			BombTime.Text = "--"
		elseif Ended then
			BombStatus.Text = "Exploded"
			BombStatus.TextColor3 = LowColor
			BombTime.Text = "0.0 s"
		else
			BombTime.Text = string.format("%.1f s", Remaining)
			if DefuseLeft then
				BombStatus.Text = Kit and "Defusing (kit)" or "Defusing"
				BombStatus.TextColor3 = DefuseLeft < Remaining and HighColor or LowColor
			else
				BombStatus.Text = "Planted"
				BombStatus.TextColor3 = Palette.Text
			end
		end
		BombTime.TextColor3 = (not Ended and Remaining <= 10) and LowColor or Palette.Text

		if DefuseLeft then
			BombInfo.Text = string.format("Defuse %.1f s", DefuseLeft)
		else
			local Origin = workspace.CurrentCamera.CFrame.Position
			BombInfo.Text = string.format("%d studs", math.floor((BombModel:GetPivot().Position - Origin).Magnitude))
		end
	end)
	table.insert(State.Connections, BombConnection)

	BombTimer.Destroy = function()
		BombConnection:Disconnect()
		BombRoot:Destroy()
	end

	HudKit.Make = Make
	HudKit.Label = Label
	HudKit.Padding = Padding
	HudKit.Outlined = Outlined
	HudKit.Parent = HudParent
end

local function ZeroRecoil()
	return Vector2.zero
end

local function RestoreRecoil()
	if not InventoryController then
		return
	end
	local Success, Weapon = pcall(InventoryController.peekCurrentEquippedForMovement)
	if not Success or type(Weapon) ~= "table" then
		return
	end
	local Recoil = Weapon.Recoil
	if type(Recoil) == "table" and Recoil.Function == ZeroRecoil and type(Recoil.Functions) == "table" and Recoil.Functions.Default then
		Recoil.Function = Recoil.Functions.Default
	end
end

table.insert(State.Connections, RunService.Heartbeat:Connect(function()
	if not Ready or not InventoryController then
		return
	end
	if not Settings.NoRecoil then
		return
	end

	local Success, Weapon = pcall(InventoryController.peekCurrentEquippedForMovement)
	if not Success or type(Weapon) ~= "table" or Weapon.IsDestroyed then
		return
	end

	local Recoil = Weapon.Recoil
	if type(Recoil) == "table" and Recoil.Function ~= ZeroRecoil then
		Recoil.Function = ZeroRecoil
	end
end))

local SoundService = game:GetService("SoundService")
local Debris = game:GetService("Debris")

local HitSounds = {
	Neverlose = "rbxassetid://8726881116",
	Gamesense = "rbxassetid://4817809188",
	Rust = "rbxassetid://1255040462",
	COD = "rbxassetid://160432334",
	Bameware = "rbxassetid://3124331820",
	Bell = "rbxassetid://6534947240",
	Pop = "rbxassetid://198598793",
}

local HitSoundNames = { "Neverlose", "Gamesense", "Rust", "COD", "Bameware", "Bell", "Pop" }
local LastHitSound = 0

local function PlayHitSound(Force)
	if not Force and not Settings.Hitsound then
		return
	end
	local Now = os.clock()
	if not Force and Now - LastHitSound < 0.04 then
		return
	end
	LastHitSound = Now

	local Sound = Instance.new("Sound")
	Sound.SoundId = HitSounds[Settings.HitsoundName] or HitSounds.Neverlose
	Sound.Volume = Settings.HitsoundVolume / 50
	Sound.Parent = SoundService
	Sound:Play()
	Debris:AddItem(Sound, 3)
end

local HitGui = Instance.new("ScreenGui")
HitGui.Name = "HitmarkerGui"
HitGui.IgnoreGuiInset = true
HitGui.ResetOnSpawn = false
HitGui.DisplayOrder = 11
if not pcall(function()
	HitGui.Parent = (gethui and gethui()) or game:GetService("CoreGui")
end) then
	HitGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
end

local function SpawnHitmarker(Position, Headshot, Killed, Force)
	if not Force and not Settings.Hitmarker then
		return
	end

	local Current = workspace.CurrentCamera
	if not Current then
		return
	end

	local Point = Current.ViewportSize / 2
	if Settings.HitmarkerPosition == "Enemy" and typeof(Position) == "Vector3" then
		local Screen, OnScreen = Current:WorldToViewportPoint(Position)
		if OnScreen and Screen.Z > 0 then
			Point = Vector2.new(Screen.X, Screen.Y)
		end
	end

	local Color = Settings.HitmarkerColor
	if Killed then
		Color = Settings.HitmarkerKillColor
	elseif Headshot then
		Color = Settings.HitmarkerHeadColor
	end

	local Length = Settings.HitmarkerSize
	local Gap = Settings.HitmarkerGap
	local Duration = Settings.HitmarkerDuration

	local Holder = Instance.new("Frame")
	Holder.BackgroundTransparency = 1
	Holder.Size = UDim2.fromOffset(0, 0)
	Holder.Position = UDim2.fromOffset(Point.X, Point.Y)
	Holder.Parent = HitGui

	local Directions = { Vector2.new(1, -1), Vector2.new(1, 1), Vector2.new(-1, 1), Vector2.new(-1, -1) }
	for _, Direction in ipairs(Directions) do
		local Line = Instance.new("Frame")
		Line.AnchorPoint = Vector2.new(0.5, 0.5)
		Line.Size = UDim2.fromOffset(Length, Settings.HitmarkerThickness)
		Line.BackgroundColor3 = Color
		Line.BorderSizePixel = 0
		Line.Rotation = Direction.X * Direction.Y > 0 and 45 or -45

		local Offset = (Gap + Length / 2) * 0.7071
		Line.Position = UDim2.fromOffset(Direction.X * Offset, Direction.Y * Offset)

		local Stroke = Instance.new("UIStroke")
		Stroke.Thickness = 1
		Stroke.Color = Color3.fromRGB(0, 0, 0)
		Stroke.Transparency = 0.4
		Stroke.Parent = Line
		Line.Parent = Holder

		local Info = TweenInfo.new(Duration, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
		local Goal = { BackgroundTransparency = 1 }
		if Settings.HitmarkerAnimate then
			local Far = (Gap + Length / 2 + Length * 0.5) * 0.7071
			Goal.Position = UDim2.fromOffset(Direction.X * Far, Direction.Y * Far)
		end
		TweenService:Create(Line, Info, Goal):Play()
		TweenService:Create(Stroke, Info, { Transparency = 1 }):Play()
	end

	task.delay(Duration + 0.1, function()
		Holder:Destroy()
	end)
end

local HitQueue = {}
local DamageHits = {}
local DamageDrops = {}
local DamageActive = {}
local DamageTracked = {}
local DamageLastScan = 0

local function OnHit(Name, Headshot, Killed, Position, Model)
	if Settings.DamageIndicator then
		if #DamageHits >= 16 then
			table.remove(DamageHits, 1)
		end
		table.insert(DamageHits, { Time = os.clock(), Headshot = Headshot, Killed = Killed, Position = Position, Model = Model })
	end
	if #HitQueue >= 8 then
		return
	end
	local Text = (Killed and "Killed " or "Hit ") .. Name
	if Headshot then
		Text = Text .. " | Headshot"
	end
	table.insert(HitQueue, { Text = Text, Headshot = Headshot, Killed = Killed, Position = Position })
end

table.insert(State.Connections, RunService.Heartbeat:Connect(function()
	local Entry = table.remove(HitQueue, 1)
	if not Entry then
		return
	end
	PlayHitSound()
	if Settings.HitNotify then
		Library:Notify(Entry.Text, 1.5)
	end
	SpawnHitmarker(Entry.Position, Entry.Headshot, Entry.Killed)
end))

local function CollectDamageTargets()
	local Found = {}
	for _, Player in ipairs(Players:GetPlayers()) do
		if Player ~= LocalPlayer then
			local Character = State.GetCharacter(Player)
			if Character and Character:IsDescendantOf(workspace) then
				Found[Character] = Player
			end
		end
	end
	for _, Child in ipairs(workspace:GetChildren()) do
		if Child:IsA("Model") then
			if Child ~= LocalPlayer.Character and Child:GetAttribute("HordeId") ~= nil then
				Found[Child] = Child
			end
		elseif Child:IsA("Folder") and Child.Name ~= "Map" then
			for _, Inner in ipairs(Child:GetChildren()) do
				if Inner:IsA("Model") and Inner ~= LocalPlayer.Character and (Inner:GetAttribute("HordeId") ~= nil or Inner:GetAttribute("Bot") == true) then
					Found[Inner] = Inner
				end
			end
		end
	end
	return Found
end

local function SpawnDamage(Model, Hit, Amount)
	local Position = Hit.Position
	if typeof(Position) ~= "Vector3" then
		local Part = Model:FindFirstChild("Head") or Model:FindFirstChild("HumanoidRootPart") or Model.PrimaryPart
		Position = Part and Part.Position or nil
	end
	if not Position then
		return
	end
	if #DamageActive >= 12 then
		local Oldest = table.remove(DamageActive, 1)
		Oldest.Label:Destroy()
	end
	local Color = Settings.DamageColor
	if Hit.Killed then
		Color = Settings.DamageKillColor
	elseif Hit.Headshot then
		Color = Settings.DamageHeadColor
	end
	local Label = Instance.new("TextLabel")
	Label.AnchorPoint = Vector2.new(0.5, 0.5)
	Label.BackgroundTransparency = 1
	Label.BorderSizePixel = 0
	Label.Size = UDim2.fromOffset(80, 20)
	Label.FontFace = ProggyFont
	Label.TextSize = Settings.DamageSize
	Label.Text = tostring(math.floor(Amount + 0.5))
	Label.TextColor3 = Color
	Label.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
	Label.TextStrokeTransparency = 0.3
	Label.Visible = false
	Label.Parent = HitGui
	table.insert(DamageActive, { Label = Label, Position = Position, Born = os.clock(), Drift = math.random(-20, 20) })
end

table.insert(State.Connections, RunService.Heartbeat:Connect(function()
	if not Settings.DamageIndicator then
		if next(DamageTracked) ~= nil or #DamageHits > 0 or #DamageDrops > 0 then
			table.clear(DamageTracked)
			table.clear(DamageHits)
			table.clear(DamageDrops)
		end
		return
	end

	local Now = os.clock()
	if Now - DamageLastScan > 0.5 then
		DamageLastScan = Now
		local Found = CollectDamageTargets()
		for Model in pairs(DamageTracked) do
			if not Found[Model] then
				DamageTracked[Model] = nil
			end
		end
		for Model, Participant in pairs(Found) do
			if not DamageTracked[Model] then
				DamageTracked[Model] = { Participant = Participant, Health = State.ReadHealth(Participant, Model) }
			end
		end
	end

	for Model, Entry in pairs(DamageTracked) do
		local Health = State.ReadHealth(Entry.Participant, Model)
		if Health ~= nil then
			if Entry.Health ~= nil and Health < Entry.Health then
				table.insert(DamageDrops, { Time = Now, Amount = Entry.Health - Health, Model = Model })
			end
			Entry.Health = Health
		end
	end

	for HitIndex = #DamageHits, 1, -1 do
		local Hit = DamageHits[HitIndex]
		local Matched = nil
		for DropIndex, Drop in ipairs(DamageDrops) do
			if math.abs(Drop.Time - Hit.Time) < 0.45 and (Hit.Model == nil or Hit.Model == Drop.Model) then
				Matched = DropIndex
				break
			end
		end
		if Matched then
			local Drop = table.remove(DamageDrops, Matched)
			table.remove(DamageHits, HitIndex)
			SpawnDamage(Drop.Model, Hit, Drop.Amount)
		elseif Now - Hit.Time > 0.45 then
			table.remove(DamageHits, HitIndex)
		end
	end

	for DropIndex = #DamageDrops, 1, -1 do
		if Now - DamageDrops[DropIndex].Time > 0.45 then
			table.remove(DamageDrops, DropIndex)
		end
	end
end))

table.insert(State.Connections, RunService.RenderStepped:Connect(function()
	if #DamageActive == 0 then
		return
	end
	local Current = workspace.CurrentCamera
	local Now = os.clock()
	local Duration = Settings.DamageDuration
	for Index = #DamageActive, 1, -1 do
		local Item = DamageActive[Index]
		local Age = Now - Item.Born
		if Age >= Duration then
			Item.Label:Destroy()
			table.remove(DamageActive, Index)
		else
			local Screen, OnScreen = Current:WorldToViewportPoint(Item.Position)
			if OnScreen and Screen.Z > 0 then
				local Progress = Age / Duration
				local Alpha = Progress > 0.6 and (Progress - 0.6) / 0.4 or 0
				Item.Label.Position = UDim2.fromOffset(Screen.X + Item.Drift * Progress, Screen.Y - 10 - 30 * Progress)
				Item.Label.TextTransparency = Alpha
				Item.Label.TextStrokeTransparency = 0.3 + 0.7 * Alpha
				Item.Label.Visible = true
			else
				Item.Label.Visible = false
			end
		end
	end
end))

task.spawn(function()
	if not game:IsLoaded() then
		game.Loaded:Wait()
	end
	LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("MainGui", 60)
	task.wait(3)

	local ok, Remotes = pcall(WaitForModule, { "Database", "Security", "Remotes" })
	if ok and Remotes and Remotes.VFX and Remotes.VFX.CreateImpact then
		local okListen, Disconnect = pcall(Remotes.VFX.CreateImpact.Listen, function(Packet)
			if type(Packet) ~= "table" then
				return
			end
			if Packet.AttackerUserId ~= nil and tostring(Packet.AttackerUserId) == tostring(LocalPlayer.UserId) and Packet.VictimUserId ~= nil then
				local Victim = Players:GetPlayerByUserId(tonumber(Packet.VictimUserId) or 0)
				local HitPosition = nil
				local HitModel = nil
				if Victim then
					local Character = Victim.Character
					if not Character then
						local Folder = workspace:FindFirstChild("Characters")
						Character = Folder and Folder:FindFirstChild(Victim.Name)
					end
					HitModel = Character
					local HitPart = Character and (Character:FindFirstChild(tostring(Packet.HitPartName)) or Character:FindFirstChild("Head") or Character:FindFirstChild("HumanoidRootPart"))
					if HitPart then
						HitPosition = HitPart.Position
					end
				end
				OnHit(Victim and Victim.DisplayName or "Enemy", Packet.HitPartName == "Head", false, HitPosition, HitModel)
			end
		end)
		if okListen and type(Disconnect) == "function" then
			table.insert(State.Connections, { Disconnect = Disconnect })
		end
	end

	local okHorde, Horde = pcall(WaitForModule, { "Controllers", "HordeController" })
	if okHorde and Horde and Horde.HitConfirmed then
		local okConnect, Connection = pcall(function()
			return Horde.HitConfirmed:Connect(function(Headshot, Killed)
				OnHit("Zombie", Headshot == true, Killed == true)
			end)
		end)
		if okConnect and Connection then
			table.insert(State.Connections, Connection)
		end
	end
end)

local ThirdParams = RaycastParams.new()
ThirdParams.FilterType = Enum.RaycastFilterType.Exclude
ThirdParams.IgnoreWater = true
ThirdParams.RespectCanCollide = true

local ThirdCache = { Parts = {}, Model = {}, Last = 0, Character = nil, Original = setmetatable({}, { __mode = "k" }) }
local ThirdBase = nil
local ThirdOut = nil
local ThirdBindName = "BloxStrikeThirdPerson"

local function GetLocalCharacter()
	local Character = LocalPlayer.Character
	if Character and Character.Parent then
		return Character
	end
	local Folder = workspace:FindFirstChild("Characters")
	if Folder then
		local Found = Folder:FindFirstChild(LocalPlayer.Name)
		if Found then
			return Found
		end
	end
	return Character
end

local function GetThirdRoot(Character)
	if not Character then
		return nil
	end
	return Character:FindFirstChild("Head")
		or Character:FindFirstChild("HumanoidRootPart")
		or Character.PrimaryPart
		or Character:FindFirstChildWhichIsA("BasePart", true)
end

local function RefreshThirdCache()
	local Character = GetLocalCharacter()
	local Parts = {}
	local Model = {}
	local Ignore = { Camera }

	if Character then
		table.insert(Ignore, Character)
		for _, Item in ipairs(Character:GetDescendants()) do
			if (Item:IsA("BasePart") and Item.Name ~= "HumanoidRootPart") or Item:IsA("Decal") then
				table.insert(Parts, Item)
			end
		end
	end

	for _, Item in ipairs(Camera:GetDescendants()) do
		if Item:IsA("BasePart") then
			table.insert(Model, Item)
		end
	end

	for _, Name in ipairs({ "Characters", "Horde" }) do
		local Folder = workspace:FindFirstChild(Name)
		if Folder then
			table.insert(Ignore, Folder)
		end
	end

	for _, Other in ipairs(Players:GetPlayers()) do
		if Other.Character then
			table.insert(Ignore, Other.Character)
		end
	end

	ThirdCache.Parts = Parts
	ThirdCache.Model = Model
	ThirdCache.Character = Character
	ThirdCache.Last = os.clock()
	ThirdParams.FilterDescendantsInstances = Ignore
end

local ThirdHiddenModel = {
	["Right Arm"] = true,
	["Left Arm"] = true,
	["Sleeve"] = true,
	["Glove"] = true,
	["HumanoidRootPart"] = true,
	["ViewmodelLight"] = true,
}

local function SetThirdVisibility(On)
	local Original = ThirdCache.Original
	for _, Part in ipairs(ThirdCache.Parts) do
		if Part.Parent then
			local IsPart = Part:IsA("BasePart")
			if On then
				local Saved = Original[Part]
				if Saved == nil then
					Saved = Part.Transparency
					Original[Part] = Saved
				end
				Part.Transparency = Saved >= 0.99 and 0 or Saved
				if IsPart then
					Part.LocalTransparencyModifier = 0
				end
			else
				local Saved = Original[Part]
				if Saved ~= nil then
					Part.Transparency = Saved
					Original[Part] = nil
				end
				if IsPart then
					Part.LocalTransparencyModifier = 1
				end
			end
		end
	end
	for _, Part in ipairs(ThirdCache.Model) do
		if Part.Parent then
			if On then
				Part.LocalTransparencyModifier = ThirdHiddenModel[Part.Name] and 1 or 0
			else
				Part.LocalTransparencyModifier = 0
			end
		end
	end
end

local function SameCFrame(A, B)
	return (A.Position - B.Position).Magnitude < 0.001 and A.LookVector:Dot(B.LookVector) > 0.99999
end

if Camera then
	table.insert(State.Connections, Camera.DescendantAdded:Connect(function()
		ThirdCache.Last = 0
	end))
end

pcall(RunService.UnbindFromRenderStep, RunService, ThirdBindName)
RunService:BindToRenderStep(ThirdBindName, Enum.RenderPriority.Last.Value, function()
	if not Settings.ThirdPerson then
		return
	end

	Camera = workspace.CurrentCamera
	if not Camera then
		return
	end

	local Character = GetLocalCharacter()
	local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
	local Root = GetThirdRoot(Character)
	if not Root or (Humanoid and Humanoid.Health <= 0) then
		ThirdBase = nil
		ThirdOut = nil
		return
	end

	local Base = Camera.CFrame
	if ThirdOut and ThirdBase and SameCFrame(Base, ThirdOut) then
		Base = ThirdBase
	end
	if (Base.Position - Root.Position).Magnitude > 12 then
		ThirdBase = nil
		ThirdOut = nil
		return
	end

	if ThirdCache.Character ~= Character or os.clock() - ThirdCache.Last > 0.25 then
		RefreshThirdCache()
	end

	local Goal = Base * CFrame.new(Settings.ThirdPersonSide, Settings.ThirdPersonHeight, Settings.ThirdPersonDistance)
	local Direction = Goal.Position - Base.Position
	local Final = Goal
	if Direction.Magnitude > 0.01 then
		local Hit = workspace:Raycast(Base.Position, Direction, ThirdParams)
		if Hit then
			local Distance = math.max(Hit.Distance - 0.4, 0.5)
			Final = CFrame.new(Base.Position + Direction.Unit * Distance) * Base.Rotation
		end
	end

	ThirdBase = Base
	ThirdOut = Final
	Camera.CFrame = Final
	SetThirdVisibility(true)
end)

local FovBindName = "BloxStrikeCameraFov"
local FovOriginal = nil

local function RestoreCameraFov()
	local Current = workspace.CurrentCamera
	if Current and FovOriginal then
		Current.FieldOfView = FovOriginal
	end
	FovOriginal = nil
end

pcall(RunService.UnbindFromRenderStep, RunService, FovBindName)
RunService:BindToRenderStep(FovBindName, Enum.RenderPriority.Last.Value, function()
	if not Settings.CameraFov then
		return
	end

	local Current = workspace.CurrentCamera
	if not Current then
		return
	end

	if InventoryController then
		local Success, Weapon = pcall(InventoryController.peekCurrentEquippedForMovement)
		if Success and type(Weapon) == "table" and Weapon.IsAiming then
			return
		end
	end

	if FovOriginal == nil then
		FovOriginal = Current.FieldOfView
	end
	Current.FieldOfView = Settings.CameraFovValue
end)

local GrenadeSimulator = nil
local GetCharacterVelocity = nil
local GrenadeElapsed = 0
local GrenadeSegments = {}

local GrenadeFolder = Instance.new("Folder")
GrenadeFolder.Name = "GrenadePath"
GrenadeFolder.Parent = workspace

local GrenadeMarker = Instance.new("Part")
GrenadeMarker.Shape = Enum.PartType.Ball
GrenadeMarker.Size = Vector3.new(1.2, 1.2, 1.2)
GrenadeMarker.Material = Enum.Material.Neon
GrenadeMarker.Transparency = 0.3
GrenadeMarker.Anchored = true
GrenadeMarker.CanCollide = false
GrenadeMarker.CanQuery = false
GrenadeMarker.CanTouch = false
GrenadeMarker.CastShadow = false

task.spawn(function()
	if not game:IsLoaded() then
		game.Loaded:Wait()
	end
	LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("MainGui", 60)
	task.wait(3)

	local ok, Module = pcall(WaitForModule, { "Shared", "GrenadeSimulator" })
	if ok and type(Module) == "table" then
		GrenadeSimulator = Module
	end

	local ok2, VelocityFunction = pcall(WaitForModule, { "Components", "Common", "GetCharacterVelocity" })
	if ok2 and type(VelocityFunction) == "function" then
		GetCharacterVelocity = VelocityFunction
	end
end)

local function HideGrenade()
	for _, Segment in ipairs(GrenadeSegments) do
		Segment.Parent = nil
	end
	GrenadeMarker.Parent = nil
end

local function GetGrenadeSegment(Index)
	local Segment = GrenadeSegments[Index]
	if not Segment then
		Segment = Instance.new("Part")
		Segment.Material = Enum.Material.Neon
		Segment.Anchored = true
		Segment.CanCollide = false
		Segment.CanQuery = false
		Segment.CanTouch = false
		Segment.CastShadow = false
		GrenadeSegments[Index] = Segment
	end
	return Segment
end

local function SimulateGrenade(Weapon)
	local Current = workspace.CurrentCamera
	if not Current then
		return nil
	end

	local Character = GetLocalCharacter()
	local View = Current.CFrame
	if Settings.ThirdPerson and ThirdBase then
		View = ThirdBase
	end

	local Velocity = Vector3.zero
	if GetCharacterVelocity and Character then
		local Success, Value = pcall(GetCharacterVelocity, Character)
		if Success and typeof(Value) == "Vector3" then
			Velocity = Value
		end
	end

	local Name = ""
	local Success, Value = pcall(function()
		return tostring(Weapon.Name or Weapon.WeaponName or "")
	end)
	if Success then
		Name = Value:lower()
	end
	local Fire = Name:find("molotov", 1, true) ~= nil or Name:find("incendiary", 1, true) ~= nil

	local Near = Settings.GrenadeThrowType == "Near"
	local Origin = View.Position + View.LookVector * 1.35
	local State = GrenadeSimulator.createInitialState(Origin, View.LookVector, Near and "Near" or "Far", Velocity, 1, os.clock())
	local Config = GrenadeSimulator.createConfig(0.5, 1, Near, nil, Fire and 0.1 or nil, Fire and true or nil)

	local Ignore = { Current, GrenadeFolder }
	if Character then
		table.insert(Ignore, Character)
	end
	local Params = RaycastParams.new()
	Params.FilterType = Enum.RaycastFilterType.Exclude
	Params.FilterDescendantsInstances = Ignore
	Params.RespectCanCollide = false
	Params.IgnoreWater = true

	local Points = { State.position }
	local Step = 0
	local Delta = 0.03125
	while Step < 400 do
		Step = Step + 1
		local Event
		State, Event = GrenadeSimulator.step(State, Config, Params, Delta)
		table.insert(Points, State.position)
		if State.isAtRest or (Event and Event.type ~= "bounce") or State.simulationTime >= Settings.GrenadeDuration then
			break
		end
	end

	return Points, State.position
end

local function DrawGrenade(Points, Landing)
	local Thickness = Settings.GrenadeThickness
	local Used = 0
	for Index = 1, #Points - 1 do
		local From = Points[Index]
		local To = Points[Index + 1]
		local Distance = (To - From).Magnitude
		if Distance > 0.001 then
			Used = Used + 1
			local Segment = GetGrenadeSegment(Used)
			Segment.Size = Vector3.new(Thickness, Thickness, Distance)
			Segment.CFrame = CFrame.lookAt(From, To) * CFrame.new(0, 0, -Distance / 2)
			Segment.Color = Settings.GrenadeColor
			Segment.Parent = GrenadeFolder
		end
	end
	for Index = Used + 1, #GrenadeSegments do
		GrenadeSegments[Index].Parent = nil
	end

	GrenadeMarker.Color = Settings.GrenadeLandingColor
	GrenadeMarker.Position = Landing
	GrenadeMarker.Parent = GrenadeFolder
end

table.insert(State.Connections, RunService.Heartbeat:Connect(function(Delta)
	GrenadeElapsed = GrenadeElapsed + Delta
	if GrenadeElapsed < 1 / Settings.GrenadeRate then
		return
	end
	GrenadeElapsed = 0

	if not Settings.GrenadeTrajectory or not GrenadeSimulator or not InventoryController then
		HideGrenade()
		return
	end

	local Success, Weapon = pcall(InventoryController.peekCurrentEquippedForMovement)
	if not Success or type(Weapon) ~= "table" or Weapon.IsDestroyed or Weapon.ThrowStarted == nil then
		HideGrenade()
		return
	end

	local Ok, Points, Landing = pcall(SimulateGrenade, Weapon)
	if Ok and Points and Landing then
		DrawGrenade(Points, Landing)
	else
		HideGrenade()
	end
end))

local function ShouldStopAnimation(Name)
	if type(Name) ~= "string" then
		return false
	end
	local Base = Name:gsub("%d+$", "")
	if Base == "Shoot" then
		return Settings.StopShootAnimation
	end
	if Base == "Equip" then
		return Settings.StopEquipAnimation
	end
	if Base:sub(1, 6) == "Reload" then
		return Settings.StopReloadAnimation
	end
	return false
end

local function IsReloadAnimation(Name)
	return type(Name) == "string" and Name:sub(1, 6) == "Reload"
end

function State.WrapReloadTrack(Track)
	return setmetatable({}, {
		__index = function(_, Key)
			if Key == "Length" then
				return Settings.ReloadTime
			end
			local Value = Track[Key]
			if type(Value) == "function" then
				return function(_, ...)
					return Value(Track, ...)
				end
			end
			return Value
		end,
		__newindex = function(_, Key, Value)
			Track[Key] = Value
		end,
	})
end

function State.InstantReloadTrack(Track, Name)
	local Time = math.max(Settings.ReloadTime, 0.001)
	local Length = Track.Length
	pcall(Track.AdjustSpeed, Track, Length > 0 and Length / Time or 1000)

	local Base = Name:gsub("%d+$", "")
	local Hit = {}
	local Markers = {}
	if Base == "Reload" or Base == "ReloadAction" then
		Markers = { "MagOut", "MagIn" }
	end
	for _, Marker in ipairs(Markers) do
		pcall(function()
			Track:GetMarkerReachedSignal(Marker):Once(function()
				Hit[Marker] = true
			end)
		end)
	end

	task.delay(Time + 0.03, function()
		if firesignal then
			for _, Marker in ipairs(Markers) do
				if not Hit[Marker] then
					pcall(function()
						firesignal(Track:GetMarkerReachedSignal(Marker))
					end)
				end
			end
		end
		if Track.IsPlaying then
			pcall(Track.Stop, Track, 0)
		end
	end)

	return State.WrapReloadTrack(Track)
end

local AnimationClass = nil
local AnimationOriginalPlay = nil
local AnimBindName = "BloxStrikeAnimationStop"

task.spawn(function()
	if not game:IsLoaded() then
		game.Loaded:Wait()
	end
	LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("MainGui", 60)
	task.wait(3)

	local ok, Module = pcall(WaitForModule, { "Classes", "WeaponComponent", "Classes", "Viewmodel", "Classes", "Animation" })
	if not ok or type(Module) ~= "table" or type(Module.play) ~= "function" then
		return
	end

	AnimationClass = Module
	AnimationOriginalPlay = Module.play
	local Original = AnimationOriginalPlay
	Module.play = Clean({ pcall = pcall, type = type }, function(self, Name, ...)
		local Track = Original(self, Name, ...)
		if Track and ShouldStopAnimation(Name) then
			pcall(Track.AdjustWeight, Track, 0.001, 0)
		end
		if Track and Settings.InstantReload and IsReloadAnimation(Name) then
			return State.InstantReloadTrack(Track, Name)
		end
		return Track
	end)
end)

function State.AccelerateShot(Weapon, InputModule)
	local Properties = Weapon.Properties
	local Thread = Weapon.ShootDelayThread
	if type(Properties) ~= "table" or not Thread or not Weapon.IsShooting then
		return
	end
	local Option = Properties.ShootingOptions
	if Option == "Revolver" or Option == "Burst" or Weapon.AlternativeShootingOption == "Burst" then
		return
	end
	local Base = Properties.FireRate
	if type(Base) ~= "number" or Base <= 0 then
		return
	end
	pcall(task.cancel, Thread)
	Weapon.NextShotDue = nil
	Weapon.ShootDelayThread = task.delay(Base / math.max(Settings.FireRateMultiplier, 1), function()
		if Weapon.IsDestroyed then
			return
		end
		Weapon.IsShooting = false
		Weapon.ShootDelayThread = nil
		if Weapon.IsEquipped ~= true then
			return
		end
		local Binding = Weapon.FireInputBinding
		if Weapon.IsFireHeld == true and Binding and InputModule and not InputModule.isBindingPressed(Binding) then
			Weapon.IsFireHeld = false
			Weapon.FireInputBinding = nil
		end
		if Weapon.IsFireHeld == true and Properties.Automatic then
			if Weapon.Rounds > 0 then
				Weapon:shoot()
			else
				Weapon:reload()
			end
		end
	end)
end

task.spawn(function()
	if not game:IsLoaded() then
		game.Loaded:Wait()
	end
	LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("MainGui", 60)
	task.wait(3)

	local ok, Module = pcall(WaitForModule, { "Components", "Weapon" })
	if not ok or type(Module) ~= "table" or type(Module.shoot) ~= "function" then
		return
	end
	local OkInput, InputModule = pcall(WaitForModule, { "Controllers", "InputController" })

	State.WeaponClass = Module
	State.WeaponOriginalShoot = Module.shoot
	local Original = State.WeaponOriginalShoot
	Module.shoot = function(self, ...)
		local Result = Original(self, ...)
		if Settings.FireRate and type(self) == "table" and not self.IsDestroyed then
			pcall(State.AccelerateShot, self, OkInput and InputModule or nil)
		end
		return Result
	end
end)

State.LastAutoReload = 0

table.insert(State.Connections, RunService.Heartbeat:Connect(function()
	if not Ready or not InventoryController or not Settings.AutoReload then
		return
	end

	local Now = os.clock()
	if Now - State.LastAutoReload < 0.5 then
		return
	end

	local Success, Weapon = pcall(InventoryController.peekCurrentEquippedForMovement)
	if not Success or type(Weapon) ~= "table" or Weapon.IsDestroyed or Weapon.IsEquipped ~= true then
		return
	end
	if Weapon.IsReloading or Weapon.IsShooting or Weapon.IsAdjustingSuppressor or Weapon.IsChargeFiring then
		return
	end

	local Properties = Weapon.Properties
	if type(Properties) ~= "table" or type(Properties.Rounds) ~= "number" or Properties.RechargeTime then
		return
	end
	if type(Weapon.Rounds) ~= "number" or Weapon.Rounds >= Properties.Rounds then
		return
	end
	if (Weapon.Capacity or 0) <= 0 then
		return
	end

	local Threshold = math.max(Properties.Rounds * Settings.AutoReloadPercent / 100, 0)
	if Weapon.Rounds <= Threshold then
		State.LastAutoReload = Now
		pcall(Weapon.reload, Weapon)
	end
end))

pcall(RunService.UnbindFromRenderStep, RunService, AnimBindName)
RunService:BindToRenderStep(AnimBindName, Enum.RenderPriority.Last.Value, function()
	if not Settings.StopShootAnimation and not Settings.StopReloadAnimation and not Settings.StopEquipAnimation then
		return
	end
	if not InventoryController then
		return
	end

	local Success, Weapon = pcall(InventoryController.peekCurrentEquippedForMovement)
	if not Success or type(Weapon) ~= "table" then
		return
	end

	local Viewmodel = Weapon.Viewmodel
	local Animation = type(Viewmodel) == "table" and Viewmodel.Animation or nil
	local Tracks = type(Animation) == "table" and Animation.Animations or nil
	if type(Tracks) ~= "table" then
		return
	end

	for Name, Track in pairs(Tracks) do
		if ShouldStopAnimation(Name) and typeof(Track) == "Instance" and Track.IsPlaying and Track.WeightTarget > 0.002 then
			Track:AdjustWeight(0.001, 0)
		end
	end
end)

local AntiAimClass = nil
local AntiAimOriginal = nil
local AntiAimState = { Spin = 0, Flip = 1, LastFlip = 0, Last = 0, Pitch = nil }

local function WrapAngle(Angle)
	return math.atan2(math.sin(Angle), math.cos(Angle))
end

local function BuildAntiAim(Real)
	local Now = os.clock()
	local Dt = math.clamp(Now - AntiAimState.Last, 0, 0.1)
	AntiAimState.Last = Now

	if Now - AntiAimState.LastFlip >= 0.07 then
		AntiAimState.LastFlip = Now
		AntiAimState.Flip = -AntiAimState.Flip
	end

	local Offset = math.rad(Settings.AntiAimYawOffset)
	local Range = math.rad(Settings.AntiAimJitterRange)
	local Fake

	if Settings.AntiAimMode == "Static" then
		Fake = Real + Offset
	elseif Settings.AntiAimMode == "Spin" then
		AntiAimState.Spin = WrapAngle(AntiAimState.Spin + math.rad(Settings.AntiAimSpinSpeed) * Dt)
		Fake = Real + AntiAimState.Spin
	elseif Settings.AntiAimMode == "Random" then
		Fake = Real + Offset + (math.random() * 2 - 1) * Range
	else
		Fake = Real + Offset + AntiAimState.Flip * Range
	end

	return WrapAngle(Fake)
end

local function BuildPitch(Real)
	local Amount = math.clamp(Settings.AntiAimPitchAmount / 100, 0, 1) * 0.984
	local Mode = Settings.AntiAimPitch
	if Mode == "Up" then
		return Amount
	elseif Mode == "Down" then
		return -Amount
	elseif Mode == "Zero" then
		return 0
	elseif Mode == "Jitter" then
		return AntiAimState.Flip * Amount
	elseif Mode == "Random" then
		return (math.random() * 2 - 1) * Amount
	elseif Mode == "Sway" then
		return math.sin(os.clock() * 6) * Amount
	end
	return Real
end

do
	State.PoseBindName = "BloxStrikeAntiAimPose"

	local PoseBindName = State.PoseBindName
	local PoseCharacter = nil
	local PoseEntries = {}
	local PoseSpecs = {
		{ "RightShoulder", 0.5235987755982988 },
		{ "LeftShoulder", 0.5235987755982988 },
		{ "Waist", 0.6283185307179585 },
		{ "Neck", 1.0471975511965976 },
	}

	local function RestorePose()
		for _, Entry in ipairs(PoseEntries) do
			if Entry.Motor.Parent then
				Entry.Motor.C0 = Entry.Base
			end
		end
		PoseEntries = {}
		PoseCharacter = nil
	end

	local function CollectPose(Character)
		PoseEntries = {}
		PoseCharacter = Character
		for _, Spec in ipairs(PoseSpecs) do
			local Motor = Character:FindFirstChild(Spec[1], true)
			if Motor and Motor:IsA("Motor6D") then
				table.insert(PoseEntries, { Motor = Motor, Base = Motor.C0, Scale = Spec[2] })
			end
		end
	end

	pcall(RunService.UnbindFromRenderStep, RunService, PoseBindName)
	RunService:BindToRenderStep(PoseBindName, Enum.RenderPriority.Last.Value + 2, function()
		local Pitch = AntiAimState.Pitch
		local Character = GetLocalCharacter()

		if not Settings.AntiAim or Pitch == nil or not Character or not Character.Parent then
			if PoseCharacter then
				RestorePose()
			end
			return
		end

		if PoseCharacter ~= Character then
			RestorePose()
			CollectPose(Character)
		end

		local Clamped = math.clamp(Pitch, -1, 1)
		for _, Entry in ipairs(PoseEntries) do
			if Entry.Motor.Parent then
				Entry.Motor.C0 = Entry.Base * CFrame.Angles(Clamped * Entry.Scale, 0, 0)
			end
		end
	end)
	State.RestorePose = RestorePose
end

State.PeekAnchor = nil
State.PeekMarker = nil
State.PeekCharacter = nil
State.PeekReturning = false
State.PeekWasShooting = false
State.PeekPending = false
State.PeekShotAt = 0
State.PeekStart = 0
State.PeekBest = 0
State.PeekProgressAt = 0
State.PeekLastPosition = nil

State.PeekIdleColor = Color3.fromRGB(170, 80, 255)
State.PeekActiveColor = Color3.fromRGB(80, 255, 140)

function State.ClearPeek()
	State.PeekAnchor = nil
	State.PeekCharacter = nil
	State.PeekReturning = false
	State.PeekWasShooting = false
	State.PeekPending = false
	State.PeekLastPosition = nil
	if State.PeekMarker then
		State.PeekMarker:Destroy()
		State.PeekMarker = nil
	end
end

function State.SetPeekAnchor()
	local Character = GetLocalCharacter()
	local Root = Character and Character:FindFirstChild("HumanoidRootPart")
	if not Root then
		return
	end
	State.PeekCharacter = Character
	State.PeekAnchor = Root.Position
	State.PeekReturning = false
	State.PeekPending = false
	if State.PeekMarker then
		State.PeekMarker:Destroy()
		State.PeekMarker = nil
	end
end

function State.StepAutoPeek(Result, Velocity)
	local Character = GetLocalCharacter()
	local Root = Character and Character:FindFirstChild("HumanoidRootPart")
	if not Root then
		return
	end

	if State.PeekCharacter ~= Character then
		State.ClearPeek()
	end

	local Position = Root.Position
	if State.PeekLastPosition and (Position - State.PeekLastPosition).Magnitude > 25 then
		State.ClearPeek()
	end
	State.PeekLastPosition = Position

	if not State.PeekAnchor then
		State.SetPeekAnchor()
	end
	if not State.PeekAnchor then
		return
	end

	if not State.PeekMarker or not State.PeekMarker.Parent then
		local Marker = Instance.new("Part")
		Marker.Name = "AutoPeekMarker"
		Marker.Shape = Enum.PartType.Cylinder
		Marker.Size = Vector3.new(0.12, 2.4, 2.4)
		Marker.Anchored = true
		Marker.CanCollide = false
		Marker.CanQuery = false
		Marker.CanTouch = false
		Marker.CastShadow = false
		Marker.Material = Enum.Material.Neon
		Marker.Color = State.PeekIdleColor
		Marker.CFrame = CFrame.new(State.PeekAnchor - Vector3.new(0, 2.9, 0)) * CFrame.Angles(0, 0, math.rad(90))
		Marker.Parent = workspace
		State.PeekMarker = Marker
	end

	local Delta = State.PeekAnchor - Position
	local Flat = Vector3.new(Delta.X, 0, Delta.Z)
	local Distance = Flat.Magnitude

	if Distance > Settings.AutoPeekMaxDistance or math.abs(Delta.Y) > 10 then
		State.SetPeekAnchor()
		return
	end

	local Now = os.clock()
	local Shooting = false
	if InventoryController then
		local Success, Weapon = pcall(InventoryController.peekCurrentEquippedForMovement)
		Shooting = Success and type(Weapon) == "table" and Weapon.IsShooting == true
	end
	if Shooting and not State.PeekWasShooting then
		State.PeekPending = true
		State.PeekShotAt = Now
	end
	State.PeekWasShooting = Shooting

	if State.PeekPending and Now - State.PeekShotAt >= Settings.AutoPeekDelay then
		State.PeekPending = false
		State.PeekReturning = true
		State.PeekStart = Now
		State.PeekBest = Distance
		State.PeekProgressAt = Now
	end

	local Color = State.PeekReturning and State.PeekActiveColor or State.PeekIdleColor
	if State.PeekMarker.Color ~= Color then
		State.PeekMarker.Color = Color
	end

	if not State.PeekReturning then
		return
	end

	local Speed = 0
	if typeof(Velocity) == "Vector3" then
		Speed = Vector3.new(Velocity.X, 0, Velocity.Z).Magnitude
	end
	local StopDistance = math.clamp(Speed * 0.09, 0.35, 2.5)

	if Distance <= StopDistance or Now - State.PeekStart > 2.5 then
		State.PeekReturning = false
		return
	end

	if Distance < State.PeekBest - 0.15 then
		State.PeekBest = Distance
		State.PeekProgressAt = Now
	elseif Now - State.PeekProgressAt > 0.45 then
		State.PeekReturning = false
		return
	end

	local Direction = Flat.Unit
	local Sin = math.sin(Result.LookYaw)
	local Cos = math.cos(Result.LookYaw)
	Result.Move = Vector2.new(Cos * Direction.X - Sin * Direction.Z, -(Sin * Direction.X + Cos * Direction.Z))
end

task.spawn(function()
	if not game:IsLoaded() then
		game.Loaded:Wait()
	end
	LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("MainGui", 60)
	task.wait(3)

	local ok, CharacterClass = pcall(WaitForModule, { "Classes", "Character" })
	if not ok or type(CharacterClass) ~= "table" or type(CharacterClass.SampleInput) ~= "function" then
		Library:Notify("Character hook failed to load", 3)
		return
	end

	AntiAimClass = CharacterClass
	AntiAimOriginal = CharacterClass.SampleInput

	local JumpBit = 1
	local StrafeSide = 1
	local AirStrafeSide = 1

	local function ReadVelocity(Sim)
		local Velocity = type(Sim) == "table" and Sim.Velocity or nil
		if typeof(Velocity) ~= "Vector3" and GetCharacterVelocity then
			local Character = GetLocalCharacter()
			if Character then
				local Success, Value = pcall(GetCharacterVelocity, Character)
				if Success then
					Velocity = Value
				end
			end
		end
		if typeof(Velocity) ~= "Vector3" then
			return nil
		end
		return Velocity
	end

	CharacterClass.SampleInput = function(self, Context)
		local PreviousYaw = self.LastSampledLookYaw
		local Result = AntiAimOriginal(self, Context)
		if type(Result) ~= "table" then
			return Result
		end

		local Sim = type(Context) == "table" and Context.State or nil
		local OnGround = nil
		local Walking = false
		local Climbing = false
		if type(Sim) == "table" then
			OnGround = Sim.OnGround
			Walking = Sim.MovementMode == "Walking"
			Climbing = Sim.MovementMode == "Ladder"
		end

		if Settings.AirStrafe and not Settings.AutoStrafe and OnGround == false and Walking and typeof(Result.Move) == "Vector2" and type(Result.LookYaw) == "number" and type(PreviousYaw) == "number" then
			local Move = Result.Move
			if math.abs(Move.Y) > 0.1 then
				local Turn = WrapAngle(Result.LookYaw - PreviousYaw)
				if math.abs(Turn) > Settings.AirStrafeTurn * 0.00005 then
					AirStrafeSide = Turn < 0 and 1 or -1
				end
				Result.Move = Vector2.new(AirStrafeSide, Move.Y)
			end
		end

		if Settings.AutoStrafe and OnGround == false and Walking and typeof(Result.Move) == "Vector2" and type(Result.LookYaw) == "number" then
			local Move = Result.Move
			if math.abs(Move.X) <= 0.2 and Move.Magnitude > 0.1 then
				local Velocity = ReadVelocity(Sim)
				local Side = nil
				if Velocity and Vector3.new(Velocity.X, 0, Velocity.Z).Magnitude > 1 then
					local VelocityYaw = math.atan2(-Velocity.X, -Velocity.Z)
					local Difference = WrapAngle(VelocityYaw - Result.LookYaw)
					if math.abs(Difference) > 0.002 then
						Side = Difference > 0 and 1 or -1
					else
						Side = StrafeSide
					end
				elseif type(PreviousYaw) == "number" then
					local Delta = WrapAngle(Result.LookYaw - PreviousYaw)
					if math.abs(Delta) > 0.00017 then
						Side = Delta < 0 and 1 or -1
					end
				end
				if Side then
					StrafeSide = Side
					Result.Move = Vector2.new(Side, Move.Y)
				end
			end
		end

		if (Settings.Bhop or Settings.AutoJump) and not Climbing and type(Result.Buttons) == "number" then
			local Held = Settings.AutoJump or bit32.band(Result.Buttons, JumpBit) ~= 0
			if Held then
				local Grounded = OnGround
				if Grounded == nil then
					local Velocity = ReadVelocity(Sim)
					Grounded = Velocity ~= nil and math.abs(Velocity.Y) < 0.05
				end
				if Grounded then
					Result.Buttons = bit32.bor(Result.Buttons, JumpBit)
				else
					Result.Buttons = bit32.band(Result.Buttons, bit32.bnot(JumpBit))
				end
			end
		end

		if Settings.AutoPeek and not Climbing and type(Result.LookYaw) == "number" and typeof(Result.Move) == "Vector2" then
			pcall(State.StepAutoPeek, Result, ReadVelocity(Sim))
		end

		if not Settings.AntiAim or type(Result.LookYaw) ~= "number" then
			AntiAimState.Pitch = nil
			return Result
		end

		if Settings.AntiAimPauseShoot and InventoryController then
			local Success, Weapon = pcall(InventoryController.peekCurrentEquippedForMovement)
			if Success and Weapon and Weapon.IsShooting then
				AntiAimState.Pitch = nil
				return Result
			end
		end

		local Real = Result.LookYaw
		local Fake = BuildAntiAim(Real)

		local Move = Result.Move
		if typeof(Move) == "Vector2" then
			local Delta = Fake - Real
			local Cos = math.cos(Delta)
			local Sin = math.sin(Delta)
			local X = Move.X
			local Z = -Move.Y
			Result.Move = Vector2.new(Cos * X + Sin * Z, -(-Sin * X + Cos * Z))
		end

		local Pitch = BuildPitch(Result.VerticalLook)
		Result.LookYaw = Fake
		Result.VerticalLook = Pitch
		AntiAimState.Pitch = Pitch
		return Result
	end
end)

local SpecLine
local ApplySpectatorPosition
local RenderSpectators
local DestroySpectators

do
	local Make = HudKit.Make
	local Label = HudKit.Label
	local Padding = HudKit.Padding
	local Outlined = HudKit.Outlined
	local RowHeight = 32
	local HeaderHeight = 22
	local MaxRows = 10

	local Root = Make("CanvasGroup", {
		Name = "SpectatorList",
		Size = UDim2.fromOffset(190, HeaderHeight + 4),
		GroupTransparency = 1,
		Visible = false,
		ZIndex = 60,
		Parent = HudKit.Parent,
	}, { BackgroundColor3 = "Outline" })
	Padding(Root, 1)

	local Mid = Make("Frame", { Size = UDim2.fromScale(1, 1), Parent = Root }, { BackgroundColor3 = "Inline" })
	Padding(Mid, 1)

	local Inner = Make("Frame", {
		Size = UDim2.fromScale(1, 1),
		ClipsDescendants = true,
		Parent = Mid,
	}, { BackgroundColor3 = "Background" })

	local Overlay = Make("Frame", { Size = UDim2.fromScale(1, 1), Parent = Inner }, { BackgroundColor3 = "Glow" })
	Make("UIGradient", {
		Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.new(0, 0, 0)),
		Transparency = NumberSequence.new(0.35, 0.55),
		Rotation = 90,
		Parent = Overlay,
	})

	SpecLine = Make("Frame", {
		Size = UDim2.new(1, 0, 0, 1),
		BackgroundColor3 = Settings.SpectatorColor,
		Parent = Inner,
	})
	Make("UIGradient", {
		Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.new(0.18, 0.18, 0.18)),
		Parent = SpecLine,
	})

	Label({
		Text = "SPECTATORS",
		Position = UDim2.fromOffset(8, 5),
		Size = UDim2.new(0.5, -8, 0, 12),
		Parent = Inner,
	}, "DimText")

	local CountLabel = Label({
		Text = "0",
		Position = UDim2.new(0.5, 0, 0, 5),
		Size = UDim2.new(0.5, -8, 0, 12),
		TextXAlignment = Enum.TextXAlignment.Right,
		Parent = Inner,
	}, "Text")

	local List = Make("Frame", {
		Position = UDim2.fromOffset(0, HeaderHeight),
		Size = UDim2.new(1, 0, 1, -HeaderHeight),
		BackgroundTransparency = 1,
		Parent = Inner,
	})
	Make("UIListLayout", {
		SortOrder = Enum.SortOrder.LayoutOrder,
		Parent = List,
	})

	local Thumbnails = {}
	local Rows = {}
	local Key = ""
	local Wanted = false
	local Alpha = 0

	local function LoadThumbnail(PlayerObject, Image, Letter)
		local Cached = Thumbnails[PlayerObject.UserId]
		if Cached then
			Image.Image = Cached
			Image.Visible = true
			Letter.Visible = false
			return
		end
		task.spawn(function()
			local Ok, Result = pcall(Players.GetUserThumbnailAsync, Players, PlayerObject.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100)
			if Ok and Result then
				Thumbnails[PlayerObject.UserId] = Result
				if Image.Parent then
					Image.Image = Result
					Image.Visible = true
					Letter.Visible = false
				end
			end
		end)
	end

	local function BuildRow(Index, PlayerObject)
		local Row = Make("Frame", {
			Size = UDim2.new(1, 0, 0, RowHeight),
			BackgroundTransparency = 1,
			LayoutOrder = Index,
			Parent = List,
		})

		local Box = Outlined(Row, {
			Position = UDim2.fromOffset(6, 3),
			Size = UDim2.fromOffset(26, 26),
		}, "Field")

		local Image = Make("ImageLabel", {
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			ScaleType = Enum.ScaleType.Crop,
			Visible = false,
			Parent = Box,
		})

		local DisplayName = PlayerObject and PlayerObject.DisplayName or "Unknown"
		local Letter = Label({
			Text = string.upper(string.sub(DisplayName, 1, 1)),
			Size = UDim2.fromScale(1, 1),
			TextXAlignment = Enum.TextXAlignment.Center,
			Parent = Box,
		}, "DimText")

		local NameLabel = Label({
			Text = DisplayName,
			Position = UDim2.fromOffset(38, PlayerObject and 3 or 9),
			Size = UDim2.new(1, -44, 0, 13),
			TextTruncate = Enum.TextTruncate.AtEnd,
			Parent = Row,
		}, "Text")

		if PlayerObject then
			local UserLabel = Label({
				Text = "@" .. PlayerObject.Name,
				Position = UDim2.fromOffset(38, 17),
				Size = UDim2.new(1, -44, 0, 12),
				TextTruncate = Enum.TextTruncate.AtEnd,
				Parent = Row,
			}, "DimText")
			UserLabel.TextSize = 11
			LoadThumbnail(PlayerObject, Image, Letter)
		else
			Letter.Text = "?"
		end

		table.insert(Rows, Row)
	end

	local function GetSpectators()
		local Count = LocalPlayer:GetAttribute("Spectators")
		if type(Count) ~= "number" then
			Count = 0
		end

		local Found = {}
		if Count > 0 then
			local MyTeam = LocalPlayer:GetAttribute("Team")
			local Deathmatch = workspace:GetAttribute("Gamemode") == "Deathmatch"
			for _, Other in ipairs(Players:GetPlayers()) do
				if Other ~= LocalPlayer and Other:GetAttribute("IsSpectating") == true then
					local Team = Other:GetAttribute("Team")
					if Deathmatch or Team == MyTeam or Team == "Spectators" then
						table.insert(Found, Other)
					end
				end
			end
			table.sort(Found, function(A, B)
				return A.DisplayName < B.DisplayName
			end)
		end

		return Count, Found
	end

	ApplySpectatorPosition = function()
		local X = Settings.SpectatorX / 100
		Root.AnchorPoint = Vector2.new(X, 0)
		Root.Position = UDim2.fromScale(X, Settings.SpectatorY / 100)
	end

	ApplySpectatorPosition()

	RenderSpectators = function()
		if not Settings.SpectatorList then
			Wanted = false
			return
		end

		local Count, Found = GetSpectators()
		if Settings.SpectatorHideEmpty and Count == 0 then
			Wanted = false
			return
		end
		Wanted = true

		local Ids = {}
		for _, Other in ipairs(Found) do
			table.insert(Ids, Other.UserId)
		end
		local NewKey = Count .. "|" .. table.concat(Ids, ",")
		if NewKey == Key then
			return
		end
		Key = NewKey

		CountLabel.Text = tostring(Count)
		for _, Row in ipairs(Rows) do
			Row:Destroy()
		end
		Rows = {}

		local Shown = math.min(math.max(Count, #Found), MaxRows)
		for Index = 1, Shown do
			BuildRow(Index, Found[Index])
		end

		local Height = HeaderHeight + Shown * RowHeight + (Shown > 0 and 3 or 0)
		Root.Size = UDim2.fromOffset(190, Height + 4)
	end

	local FadeConnection = RunService.RenderStepped:Connect(function(Delta)
		Alpha = Alpha + ((Wanted and 1 or 0) - Alpha) * math.min(1, Delta * 14)
		Root.GroupTransparency = 1 - Alpha
		Root.Visible = Alpha > 0.01
	end)
	table.insert(State.Connections, FadeConnection)

	local Elapsed = 0
	table.insert(State.Connections, RunService.Heartbeat:Connect(function(Delta)
		Elapsed = Elapsed + Delta
		if Elapsed < 0.2 then
			return
		end
		Elapsed = 0
		RenderSpectators()
	end))

	DestroySpectators = function()
		FadeConnection:Disconnect()
		Root:Destroy()
	end
end

local SkyLighting = game:GetService("Lighting")

local SkyNames = { "Sky 1", "Sky 2", "Sky 3", "Night", "Stars" }
local SkyPresets = {
	["Sky 1"] = {
		"rbxassetid://144933338",
		"rbxassetid://144931530",
		"rbxassetid://144933262",
		"rbxassetid://144933244",
		"rbxassetid://144933299",
		"rbxassetid://144931564",
	},
	["Sky 2"] = {
		"rbxassetid://2570432999",
		"rbxassetid://2570433005",
		"rbxassetid://2570432998",
		"rbxassetid://2570433000",
		"rbxassetid://2570432997",
		"rbxassetid://2570432996",
	},
	["Sky 3"] = {
		"rbxassetid://92464172",
		"rbxassetid://92464250",
		"rbxassetid://92464217",
		"rbxassetid://92464234",
		"rbxassetid://92464189",
		"rbxassetid://92464157",
	},
	["Night"] = {
		"rbxassetid://147590803",
		"rbxassetid://147590803",
		"rbxassetid://147590803",
		"rbxassetid://147590803",
		"rbxassetid://147590803",
		"rbxassetid://147590803",
	},
	["Stars"] = {
		"rbxassetid://2013298",
		"rbxassetid://2013298",
		"rbxassetid://2013298",
		"rbxassetid://2013298",
		"rbxassetid://2013298",
		"rbxassetid://2013298",
	},
}

local SkyTarget = nil
local SkyOwned = nil
local SkyOriginal = nil
local SkyElapsed = 0
local SkyProps = {
	"SkyboxBk",
	"SkyboxDn",
	"SkyboxFt",
	"SkyboxLf",
	"SkyboxRt",
	"SkyboxUp",
	"CelestialBodiesShown",
	"StarCount",
	"SkyboxOrientation",
}

local function GetSkyTarget()
	local Found = SkyLighting:FindFirstChildOfClass("Sky")
	if Found then
		return Found
	end

	local Created = Instance.new("Sky")
	Created.Name = "SkyChanger"
	local Success = pcall(function()
		Created.Parent = SkyLighting
	end)
	if Success then
		SkyOwned = Created
		return Created
	end
	return nil
end

local function SkySet(Object, Prop, Value)
	if Object[Prop] ~= Value then
		Object[Prop] = Value
	end
end

local function ApplySky()
	if not Settings.SkyChanger then
		return
	end

	local Target = GetSkyTarget()
	if not Target then
		return
	end

	if Target ~= SkyTarget then
		SkyTarget = Target
		SkyOriginal = nil
		if Target ~= SkyOwned then
			SkyOriginal = {}
			for _, Prop in ipairs(SkyProps) do
				SkyOriginal[Prop] = Target[Prop]
			end
		end
	end

	local Preset = SkyPresets[Settings.SkyName] or SkyPresets[SkyNames[1]]
	pcall(function()
		SkySet(Target, "SkyboxBk", Preset[1])
		SkySet(Target, "SkyboxDn", Preset[2])
		SkySet(Target, "SkyboxFt", Preset[3])
		SkySet(Target, "SkyboxLf", Preset[4])
		SkySet(Target, "SkyboxRt", Preset[5])
		SkySet(Target, "SkyboxUp", Preset[6])
		SkySet(Target, "CelestialBodiesShown", Settings.SkyCelestial)
		SkySet(Target, "StarCount", Settings.SkyStars)
		SkySet(Target, "SkyboxOrientation", Vector3.new(0, Settings.SkyRotation, 0))
	end)
end

local function RestoreSky()
	if SkyTarget and SkyOriginal and SkyTarget ~= SkyOwned then
		for Prop, Value in pairs(SkyOriginal) do
			pcall(function()
				SkyTarget[Prop] = Value
			end)
		end
	end
	if SkyOwned then
		pcall(function()
			SkyOwned:Destroy()
		end)
	end
	SkyOwned = nil
	SkyTarget = nil
	SkyOriginal = nil
end

table.insert(State.Connections, RunService.Heartbeat:Connect(function(Delta)
	SkyElapsed = SkyElapsed + Delta
	if SkyElapsed < 1 then
		return
	end
	SkyElapsed = 0
	ApplySky()
end))

local WorldVisuals = { Destroy = function() end }

do
	local Lighting = SkyLighting
	local Records = {}
	local Effect = nil
	local AmbientOn = false
	local FogOn = false
	local AmbientProps = { Ambient = true, OutdoorAmbient = true }
	local FogProps = { FogStart = true, FogEnd = true, FogColor = true, Density = true, Haze = true }

	local function Same(A, B)
		if type(A) == "number" and type(B) == "number" then
			return math.abs(A - B) < 0.001
		end
		return A == B
	end

	local function Assign(Object, Prop, Value)
		if Object[Prop] ~= Value then
			Object[Prop] = Value
		end
	end

	local Atmospheres = {}
	local AtmosphereAt = 0

	local function RefreshAtmospheres()
		local Now = os.clock()
		if Now - AtmosphereAt < 1 then
			return
		end
		AtmosphereAt = Now
		table.clear(Atmospheres)
		for _, Child in ipairs(Lighting:GetChildren()) do
			if Child:IsA("Atmosphere") then
				table.insert(Atmospheres, Child)
			end
		end
	end

	local function Write(Object, Prop, Value)
		local Record = Records[Object]
		if not Record then
			Record = {}
			Records[Object] = Record
		end
		local Current = Object[Prop]
		local Entry = Record[Prop]
		if not Entry then
			Entry = { Original = Current, Applied = Value }
			Record[Prop] = Entry
		elseif not Same(Current, Entry.Applied) then
			Entry.Original = Current
		end
		Entry.Applied = Value
		if not Same(Current, Value) then
			Object[Prop] = Value
		end
	end

	local function Restore(Props)
		for Object, Record in pairs(Records) do
			for Prop, Entry in pairs(Record) do
				if Props[Prop] then
					if Object.Parent then
						pcall(function()
							Object[Prop] = Entry.Original
						end)
					end
					Record[Prop] = nil
				end
			end
		end
	end

	local function ApplyColor()
		if not Settings.WorldColor then
			if Effect then
				Effect:Destroy()
				Effect = nil
			end
			return
		end
		if not Effect then
			Effect = Instance.new("ColorCorrectionEffect")
			Effect.Name = "WorldColor"
		end
		local Camera = workspace.CurrentCamera
		if Camera and Effect.Parent ~= Camera then
			Effect.Parent = Camera
		end
		Assign(Effect, "TintColor", Settings.WorldTint)
		Assign(Effect, "Saturation", Settings.WorldSaturation)
		Assign(Effect, "Brightness", Settings.WorldBrightness)
		Assign(Effect, "Contrast", Settings.WorldContrast)
		Assign(Effect, "Enabled", true)
	end

	local function ApplyAmbient()
		if Settings.WorldAmbient then
			AmbientOn = true
			Write(Lighting, "Ambient", Settings.WorldAmbientColor)
			Write(Lighting, "OutdoorAmbient", Settings.WorldAmbientColor)
		elseif AmbientOn then
			AmbientOn = false
			Restore(AmbientProps)
		end
	end

	local function ApplyFog()
		if Settings.FogEnabled or Settings.NoFog then
			FogOn = true
			if Settings.NoFog then
				Write(Lighting, "FogStart", 100000)
				Write(Lighting, "FogEnd", 100000)
			else
				Write(Lighting, "FogStart", Settings.FogNear)
				Write(Lighting, "FogEnd", math.max(Settings.FogFar, Settings.FogNear + 1))
				Write(Lighting, "FogColor", Settings.FogTint)
			end
			RefreshAtmospheres()
			for _, Child in ipairs(Atmospheres) do
				if Child.Parent then
					Write(Child, "Density", 0)
					Write(Child, "Haze", 0)
				end
			end
		elseif FogOn then
			FogOn = false
			Restore(FogProps)
		end
	end

	local Connection = RunService.Heartbeat:Connect(function()
		ApplyColor()
		ApplyAmbient()
		ApplyFog()
	end)
	table.insert(State.Connections, Connection)

	WorldVisuals.Destroy = function()
		Connection:Disconnect()
		if Effect then
			Effect:Destroy()
			Effect = nil
		end
		Restore(AmbientProps)
		Restore(FogProps)
	end
end

local WeatherVisuals = { Destroy = function() end, Dirty = true }

do
	local Types = {
		Rain = {
			Shape = "Streak",
			Color = Color3.fromRGB(185, 205, 255),
			Size = 0.04,
			Length = 1.8,
			Transparency = 0.45,
			Speed = 95,
			Wind = 0.5,
			Drift = 0,
			Count = 1,
			Material = Enum.Material.Neon,
		},
		Storm = {
			Shape = "Streak",
			Color = Color3.fromRGB(170, 190, 240),
			Size = 0.05,
			Length = 2.6,
			Transparency = 0.35,
			Speed = 130,
			Wind = 1,
			Drift = 0,
			Count = 1.6,
			Material = Enum.Material.Neon,
			Lightning = true,
		},
		Snow = {
			Shape = "Flake",
			Color = Color3.fromRGB(255, 255, 255),
			Size = 0.22,
			Transparency = 0.1,
			Speed = 9,
			Wind = 0.5,
			Drift = 2.2,
			Count = 1,
			Material = Enum.Material.Neon,
		},
		Blizzard = {
			Shape = "Flake",
			Color = Color3.fromRGB(240, 245, 255),
			Size = 0.2,
			Transparency = 0.15,
			Speed = 22,
			Wind = 1.2,
			Drift = 3,
			Count = 1.7,
			Material = Enum.Material.Neon,
		},
		Ash = {
			Shape = "Flake",
			Color = Color3.fromRGB(150, 150, 150),
			Size = 0.18,
			Transparency = 0.2,
			Speed = 5,
			Wind = 0.5,
			Drift = 3,
			Count = 0.8,
			Material = Enum.Material.SmoothPlastic,
		},
		Sakura = {
			Shape = "Petal",
			Color = Color3.fromRGB(255, 183, 197),
			Color2 = Color3.fromRGB(255, 225, 232),
			Size = 0.34,
			Transparency = 0.05,
			Speed = 6,
			Wind = 0.8,
			Drift = 3.5,
			Count = 0.9,
			Material = Enum.Material.Neon,
		},
	}

	local MaxParticles = 400
	local Down = Vector3.new(0, -140, 0)
	local Folder = Instance.new("Folder")
	Folder.Name = "WeatherFx"
	Folder.Parent = workspace

	local Pool = {}
	local Active = 0
	local IgnoreAt = 0
	local LastType = nil
	local Flash = nil
	local NextFlash = 0
	local BulkParts = {}
	local BulkFrames = {}

	local Params = RaycastParams.new()
	Params.FilterType = Enum.RaycastFilterType.Exclude
	Params.RespectCanCollide = true
	Params.IgnoreWater = true

	local function RefreshIgnore(Now)
		if Now - IgnoreAt < 1 then
			return
		end
		IgnoreAt = Now
		local List = { Folder, GrenadeFolder }
		local Current = workspace.CurrentCamera
		if Current then
			table.insert(List, Current)
		end
		for _, Player in ipairs(Players:GetPlayers()) do
			if Player.Character then
				table.insert(List, Player.Character)
			end
		end
		for _, Name in ipairs({ "Debris", "Characters", "Horde" }) do
			local Found = workspace:FindFirstChild(Name)
			if Found then
				table.insert(List, Found)
			end
		end
		Params.FilterDescendantsInstances = List
	end

	local function StyleItem(Item, Definition)
		local Part = Item.Part
		local Scale = Settings.WeatherSize
		Part.Material = Definition.Material
		if Settings.WeatherUseColor then
			Part.Color = Settings.WeatherColor
		elseif Definition.Color2 then
			Part.Color = Definition.Color:Lerp(Definition.Color2, Item.Mix)
		else
			Part.Color = Definition.Color
		end
		Part.Transparency = math.clamp(Definition.Transparency + Settings.WeatherTransparency, 0, 0.95)
		if Definition.Shape == "Streak" then
			Part.Shape = Enum.PartType.Block
			Part.Size = Vector3.new(Definition.Size * Scale, Definition.Size * Scale, Definition.Length * Scale)
		elseif Definition.Shape == "Petal" then
			Part.Shape = Enum.PartType.Block
			local Diameter = Definition.Size * Scale * Item.Scale
			Part.Size = Vector3.new(Diameter, 0.03, Diameter * 0.65)
		else
			Part.Shape = Enum.PartType.Ball
			local Diameter = Definition.Size * Scale * Item.Scale
			Part.Size = Vector3.new(Diameter, Diameter, Diameter)
		end
	end

	local function NewItem(Definition)
		local Part = Instance.new("Part")
		Part.Name = "Drop"
		Part.Anchored = true
		Part.CanCollide = false
		Part.CanQuery = false
		Part.CanTouch = false
		Part.CastShadow = false
		Part.Massless = true
		local Item = {
			Part = Part,
			X = 0,
			Y = 0,
			Z = 0,
			Floor = -1e9,
			Phase = math.random() * math.pi * 2,
			Scale = 0.6 + math.random() * 0.8,
			Mix = math.random(),
			Spin = 1.5 + math.random() * 2.5,
		}
		StyleItem(Item, Definition)
		return Item
	end

	local function Respawn(Item, OriginX, OriginY, OriginZ, Initial)
		local Angle = math.random() * math.pi * 2
		local Distance = Settings.WeatherRange * math.sqrt(math.random())
		local Top = OriginY + 40 + math.random() * 8
		local SpawnX = OriginX + math.cos(Angle) * Distance
		local SpawnZ = OriginZ + math.sin(Angle) * Distance
		local Hit = workspace:Raycast(Vector3.new(SpawnX, Top, SpawnZ), Down, Params)
		local Floor = Hit and Hit.Position.Y or OriginY - 40
		Item.Floor = Floor
		local Height = Top
		if Initial then
			Height = Floor + (Top - Floor) * math.random()
		end
		Item.X = SpawnX
		Item.Y = math.max(Height, Floor)
		Item.Z = SpawnZ
	end

	local function Strike(Current)
		if not Flash then
			Flash = Instance.new("ColorCorrectionEffect")
			Flash.Name = "WeatherFlash"
			Flash.Enabled = false
		end
		if Flash.Parent ~= Current then
			Flash.Parent = Current
		end
		local function Pulse(Strength)
			if not Flash or not Flash.Parent then
				return
			end
			Flash.Enabled = true
			Flash.Brightness = Strength
			TweenService:Create(Flash, TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Brightness = 0 }):Play()
		end
		Pulse(0.35 + math.random() * 0.25)
		task.delay(0.22, function()
			Pulse(0.2 + math.random() * 0.2)
		end)
	end

	local function HideAll()
		for Index = 1, Active do
			Pool[Index].Part.Parent = nil
		end
		Active = 0
	end

	local Connection = RunService.Heartbeat:Connect(function(Delta)
		local Current = workspace.CurrentCamera
		if not Settings.WeatherEnabled or not Current then
			if Active > 0 then
				HideAll()
			end
			NextFlash = 0
			return
		end

		local Now = os.clock()
		Delta = math.min(Delta, 0.05)
		local Definition = Types[Settings.WeatherType] or Types.Rain
		local Origin = Current.CFrame.Position
		local OriginX = Origin.X
		local OriginY = Origin.Y
		local OriginZ = Origin.Z
		RefreshIgnore(Now)

		if WeatherVisuals.Dirty or LastType ~= Settings.WeatherType then
			WeatherVisuals.Dirty = false
			LastType = Settings.WeatherType
			for _, Item in ipairs(Pool) do
				StyleItem(Item, Definition)
			end
		end

		local Target = math.clamp(math.floor(Settings.WeatherAmount * Definition.Count), 0, MaxParticles)
		local Created = 0
		while #Pool < Target and Created < 80 do
			table.insert(Pool, NewItem(Definition))
			Created = Created + 1
		end
		Target = math.min(Target, #Pool)

		if Target > Active then
			for Index = Active + 1, Target do
				local Item = Pool[Index]
				Respawn(Item, OriginX, OriginY, OriginZ, true)
				Item.Part.Parent = Folder
			end
		elseif Target < Active then
			for Index = Target + 1, Active do
				Pool[Index].Part.Parent = nil
			end
		end
		Active = Target

		local Angle = math.rad(Settings.WeatherWindAngle)
		local WindSpeed = Settings.WeatherWind * Definition.Wind
		local WindX = math.cos(Angle) * WindSpeed
		local WindZ = math.sin(Angle) * WindSpeed
		local Fall = Definition.Speed * Settings.WeatherSpeed
		local Range = Settings.WeatherRange
		local RangeSquared = Range * Range * 1.3225
		local Drift = Definition.Drift
		local Shape = Definition.Shape
		local FallStep = Fall * Delta
		local R00, R01, R02, R10, R11, R12, R20, R21, R22
		if Shape == "Streak" then
			local _, _, _, A, B, C, D, E, F, G, H, I = CFrame.lookAt(Vector3.zero, Vector3.new(WindX, -Fall, WindZ)):GetComponents()
			R00, R01, R02, R10, R11, R12, R20, R21, R22 = A, B, C, D, E, F, G, H, I
		end

		table.clear(BulkParts)
		table.clear(BulkFrames)
		for Index = 1, Active do
			local Item = Pool[Index]
			local VelocityX = WindX
			local VelocityZ = WindZ
			if Drift > 0 then
				VelocityX = VelocityX + math.sin(Now * 1.7 + Item.Phase) * Drift
				VelocityZ = VelocityZ + math.cos(Now * 1.3 + Item.Phase * 1.7) * Drift
			end
			local X = Item.X + VelocityX * Delta
			local Y = Item.Y - FallStep
			local Z = Item.Z + VelocityZ * Delta
			local OffsetX = X - OriginX
			local OffsetZ = Z - OriginZ
			if Y <= Item.Floor or OffsetX * OffsetX + OffsetZ * OffsetZ > RangeSquared then
				Respawn(Item, OriginX, OriginY, OriginZ, false)
				X = Item.X
				Y = Item.Y
				Z = Item.Z
			else
				Item.X = X
				Item.Y = Y
				Item.Z = Z
			end
			BulkParts[Index] = Item.Part
			if Shape == "Streak" then
				BulkFrames[Index] = CFrame.new(X, Y, Z, R00, R01, R02, R10, R11, R12, R20, R21, R22)
			elseif Shape == "Petal" then
				BulkFrames[Index] = CFrame.new(X, Y, Z) * CFrame.Angles(Now * Item.Spin + Item.Phase, Item.Phase * 2 + Now * 0.7, Now * Item.Spin * 0.6)
			else
				BulkFrames[Index] = CFrame.new(X, Y, Z)
			end
		end
		if Active > 0 then
			workspace:BulkMoveTo(BulkParts, BulkFrames, Enum.BulkMoveMode.FireCFrameChanged)
		end

		if Definition.Lightning and Settings.WeatherLightning then
			if NextFlash == 0 then
				NextFlash = Now + 3 + math.random() * 4
			elseif Now >= NextFlash then
				NextFlash = Now + 5 + math.random() * 9
				Strike(Current)
			end
		else
			NextFlash = 0
		end
	end)
	table.insert(State.Connections, Connection)

	WeatherVisuals.Destroy = function()
		Connection:Disconnect()
		Settings.WeatherEnabled = false
		Active = 0
		Pool = {}
		Folder:Destroy()
		if Flash then
			Flash:Destroy()
			Flash = nil
		end
	end
end

local ScopeGui = Instance.new("ScreenGui")
ScopeGui.Name = "CustomScopeGui"
ScopeGui.IgnoreGuiInset = true
ScopeGui.ResetOnSpawn = false
ScopeGui.DisplayOrder = 9
if not pcall(function()
	ScopeGui.Parent = (gethui and gethui()) or game:GetService("CoreGui")
end) then
	ScopeGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
end

local ScopeContainer = Instance.new("Frame")
ScopeContainer.Name = "Container"
ScopeContainer.BackgroundTransparency = 1
ScopeContainer.BorderSizePixel = 0
ScopeContainer.Size = UDim2.fromScale(1, 1)
ScopeContainer.Visible = false
ScopeContainer.Parent = ScopeGui

local ScopeParts = {}

local function NewScopePart(Name, Anchor, Rotation, Outer)
	local Part = Instance.new("Frame")
	Part.Name = Name
	Part.AnchorPoint = Anchor
	Part.BorderSizePixel = 0
	Part.BackgroundColor3 = Color3.new(1, 1, 1)
	Part.Parent = ScopeContainer
	local Gradient = Instance.new("UIGradient")
	Gradient.Rotation = Rotation
	Gradient.Parent = Part
	ScopeParts[Name] = { Frame = Part, Gradient = Gradient, Outer = Outer }
	return Part
end

NewScopePart("Left", Vector2.new(1, 0.5), 0, 0)
NewScopePart("Right", Vector2.new(0, 0.5), 0, 1)
NewScopePart("Top", Vector2.new(0.5, 1), 90, 0)
NewScopePart("Bottom", Vector2.new(0.5, 0), 90, 1)

local ScopeDotFrame = Instance.new("Frame")
ScopeDotFrame.Name = "Dot"
ScopeDotFrame.AnchorPoint = Vector2.new(0.5, 0.5)
ScopeDotFrame.Position = UDim2.fromScale(0.5, 0.5)
ScopeDotFrame.BorderSizePixel = 0
ScopeDotFrame.Parent = ScopeContainer
local ScopeDotCorner = Instance.new("UICorner")
ScopeDotCorner.CornerRadius = UDim.new(1, 0)
ScopeDotCorner.Parent = ScopeDotFrame

local function ApplyScopeStyle()
	local Length = Settings.ScopeLength
	local Gap = Settings.ScopeGap
	local Thick = Settings.ScopeThickness
	local Color = Settings.ScopeColor
	local Fade = Settings.ScopeFade

	ScopeParts.Left.Frame.Position = UDim2.new(0.5, -Gap, 0.5, 0)
	ScopeParts.Left.Frame.Size = UDim2.fromOffset(Length, Thick)
	ScopeParts.Right.Frame.Position = UDim2.new(0.5, Gap, 0.5, 0)
	ScopeParts.Right.Frame.Size = UDim2.fromOffset(Length, Thick)
	ScopeParts.Top.Frame.Position = UDim2.new(0.5, 0, 0.5, -Gap)
	ScopeParts.Top.Frame.Size = UDim2.fromOffset(Thick, Length)
	ScopeParts.Bottom.Frame.Position = UDim2.new(0.5, 0, 0.5, Gap)
	ScopeParts.Bottom.Frame.Size = UDim2.fromOffset(Thick, Length)

	for _, Part in pairs(ScopeParts) do
		Part.Frame.BackgroundColor3 = Color
		if Fade then
			Part.Gradient.Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, Part.Outer == 0 and 1 or 0),
				NumberSequenceKeypoint.new(1, Part.Outer == 0 and 0 or 1),
			})
		else
			Part.Gradient.Transparency = NumberSequence.new(0)
		end
	end

	ScopeDotFrame.BackgroundColor3 = Color
	ScopeDotFrame.Size = UDim2.fromOffset(Settings.ScopeDotSize, Settings.ScopeDotSize)
	ScopeDotFrame.Visible = Settings.ScopeDot
end

ApplyScopeStyle()

local ScopeFrame = nil
local ScopeObjects = {}
local ScopeSaved = {}
local ScopeGuards = {}
local ScopeHidden = false
local ScopeLastFind = 0
local ScopeBindName = "CustomScopeUpdate"

local function ScopeProperties(Object)
	local List = {}
	if Object:IsA("GuiObject") then
		table.insert(List, "BackgroundTransparency")
		if Object:IsA("ImageLabel") or Object:IsA("ImageButton") then
			table.insert(List, "ImageTransparency")
		end
		if Object:IsA("TextLabel") or Object:IsA("TextButton") or Object:IsA("TextBox") then
			table.insert(List, "TextTransparency")
			table.insert(List, "TextStrokeTransparency")
		end
		if Object:IsA("CanvasGroup") then
			table.insert(List, "GroupTransparency")
		end
	elseif Object:IsA("UIStroke") then
		table.insert(List, "Transparency")
	end
	return List
end

local function ClearScopeGuards()
	for _, Guard in ipairs(ScopeGuards) do
		Guard:Disconnect()
	end
	ScopeGuards = {}
end

local function WatchScopeObject(Object, Properties)
	for _, Property in ipairs(Properties) do
		table.insert(ScopeGuards, Object:GetPropertyChangedSignal(Property):Connect(function()
			if ScopeHidden and Object[Property] ~= 1 then
				Object[Property] = 1
			end
		end))
	end
end

local function FindScopeFrame()
	if ScopeFrame and ScopeFrame.Parent then
		return ScopeFrame
	end
	if ScopeFrame then
		ClearScopeGuards()
		ScopeFrame = nil
		ScopeObjects = {}
		ScopeSaved = {}
		ScopeHidden = false
	end
	if tick() - ScopeLastFind < 1 then
		return nil
	end
	ScopeLastFind = tick()
	local PlayerGui = LocalPlayer:FindFirstChild("PlayerGui")
	local MainGui = PlayerGui and PlayerGui:FindFirstChild("MainGui")
	if not MainGui then
		return nil
	end
	for _, Object in ipairs(MainGui:GetDescendants()) do
		if Object.Name == "Blur" and Object.Parent and Object.Parent:FindFirstChild("Sharp") then
			ScopeFrame = Object.Parent
			local Root = Object:FindFirstAncestor("SniperScope") or ScopeFrame
			local Items = Root:GetDescendants()
			table.insert(Items, Root)
			ScopeObjects = {}
			for _, Item in ipairs(Items) do
				local Properties = ScopeProperties(Item)
				if #Properties > 0 then
					table.insert(ScopeObjects, { Object = Item, Properties = Properties })
					WatchScopeObject(Item, Properties)
				end
			end
			return ScopeFrame
		end
	end
	return nil
end

local function HideScopeOverlay()
	ScopeHidden = true
	for _, Entry in ipairs(ScopeObjects) do
		local Object = Entry.Object
		if Object.Parent then
			local Saved = ScopeSaved[Object]
			if not Saved then
				Saved = {}
				ScopeSaved[Object] = Saved
			end
			for _, Property in ipairs(Entry.Properties) do
				if Saved[Property] == nil then
					Saved[Property] = Object[Property]
				end
				if Object[Property] ~= 1 then
					Object[Property] = 1
				end
			end
		end
	end
end

local function RestoreScopeOverlay()
	ScopeHidden = false
	for Object, Saved in pairs(ScopeSaved) do
		if Object.Parent then
			for Property, Value in pairs(Saved) do
				Object[Property] = Value
			end
		end
	end
	ScopeSaved = {}
end

pcall(RunService.UnbindFromRenderStep, RunService, ScopeBindName)
RunService:BindToRenderStep(ScopeBindName, 1000000, function()
	if not Settings.CustomScope and not Settings.ScopeRemoveOverlay then
		if ScopeHidden then
			RestoreScopeOverlay()
		end
		if ScopeContainer.Visible then
			ScopeContainer.Visible = false
		end
		return
	end
	local Frame = FindScopeFrame()
	local Active = Frame ~= nil and Frame.Visible
	if Active then
		HideScopeOverlay()
	elseif ScopeHidden then
		RestoreScopeOverlay()
	end
	local Show = Active and Settings.CustomScope
	if ScopeContainer.Visible ~= Show then
		ScopeContainer.Visible = Show
	end
end)

local function DestroyScope()
	Settings.CustomScope = false
	Settings.ScopeRemoveOverlay = false
	pcall(RunService.UnbindFromRenderStep, RunService, ScopeBindName)
	pcall(RestoreScopeOverlay)
	ClearScopeGuards()
	ScopeGui:Destroy()
end

local MorphApi = {}

do
	local AssetService = game:GetService("AssetService")

	local MorphList = {
		{ Name = "Tung Tung Sahur", Id = 144713363604198 },
	}

	local MorphNames = {}
	for _, Entry in ipairs(MorphList) do
		table.insert(MorphNames, Entry.Name)
	end

	Settings.Morph = false
	Settings.MorphName = MorphNames[1]

	local MorphBodyFields = { "Torso", "LeftArm", "RightArm", "LeftLeg", "RightLeg" }
	local MorphBindName = "BloxStrikeMorph"
	local MorphDescriptions = {}
	local MorphRig = nil
	local MorphRigParts = {}
	local MorphMotors = {}
	local MorphHidden = {}
	local MorphTarget = nil
	local MorphRoot = nil
	local MorphKey = nil
	local MorphBusy = false
	local MorphLast = 0
	local MorphRetryAt = 0

	local function MorphFindEntry(Name)
		for _, Entry in ipairs(MorphList) do
			if Entry.Name == Name then
				return Entry
			end
		end
		return MorphList[1]
	end

	local function MorphGetDescription(Entry)
		if MorphDescriptions[Entry.Id] then
			return MorphDescriptions[Entry.Id]
		end
		local Details = AssetService:GetBundleDetailsAsync(Entry.Id)
		local Fallback = nil
		local Chosen = nil
		local Assets = {}
		for _, Item in ipairs(Details.Items) do
			if Item.Type == "UserOutfit" and not Chosen then
				local Ok, Description = pcall(function()
					return Players:GetHumanoidDescriptionFromOutfitId(Item.Id)
				end)
				if Ok and Description then
					Fallback = Fallback or Description
					if Description.Torso ~= 0 then
						Chosen = Description
					end
				end
			elseif Item.Type == "Asset" then
				table.insert(Assets, Item.Id)
			end
		end
		local Result = { Description = Chosen or Fallback or Instance.new("HumanoidDescription"), Assets = Assets }
		MorphDescriptions[Entry.Id] = Result
		return Result
	end

	local function MorphCollectMeshParts(Id, Parts)
		local Ok, Objects = pcall(function()
			return game:GetObjects("rbxassetid://" .. Id)
		end)
		if Ok and Objects then
			for _, Object in ipairs(Objects) do
				if Object:IsA("MeshPart") then
					Parts[Object.Name] = Parts[Object.Name] or Object
				end
				for _, Descendant in ipairs(Object:GetDescendants()) do
					if Descendant:IsA("MeshPart") then
						Parts[Descendant.Name] = Parts[Descendant.Name] or Descendant
					end
				end
			end
		end
	end

	local function MorphLoadParts(Info)
		local Parts = {}
		for _, Field in ipairs(MorphBodyFields) do
			local Id = Info.Description[Field]
			if Id and Id ~= 0 then
				MorphCollectMeshParts(Id, Parts)
			end
		end
		for _, Id in ipairs(Info.Assets) do
			MorphCollectMeshParts(Id, Parts)
		end
		return Parts
	end

	local function MorphRestCFrames(Model, Root)
		local ByPart = { [Root] = CFrame.new() }
		local Motors = {}
		for _, Motor in ipairs(Model:GetDescendants()) do
			if Motor:IsA("Motor6D") and Motor.Part0 and Motor.Part1 then
				table.insert(Motors, Motor)
			end
		end
		local Progress = true
		while Progress do
			Progress = false
			for _, Motor in ipairs(Motors) do
				if ByPart[Motor.Part0] and not ByPart[Motor.Part1] then
					ByPart[Motor.Part1] = ByPart[Motor.Part0] * Motor.C0 * Motor.C1:Inverse()
					Progress = true
				end
			end
		end
		return ByPart
	end

	local function MorphRestBottom(ByPart, Root)
		local Bottom = math.huge
		for Part, Relative in pairs(ByPart) do
			if Part ~= Root and Part:IsA("BasePart") then
				local Size = Part.Size
				local HalfY = (math.abs(Relative.UpVector.Y) * Size.Y
					+ math.abs(Relative.RightVector.Y) * Size.X
					+ math.abs(Relative.LookVector.Y) * Size.Z) / 2
				Bottom = math.min(Bottom, Relative.Position.Y - HalfY)
			end
		end
		return Bottom
	end

	local function MorphReplacePart(Model, Name, Source)
		local Old = Model:FindFirstChild(Name)
		if not Old then
			return
		end
		local New = Source:Clone()
		New.Name = Name
		for _, Descendant in ipairs(Model:GetDescendants()) do
			if Descendant:IsA("Motor6D") or Descendant:IsA("Weld") then
				if Descendant.Part0 == Old then
					Descendant.Part0 = New
				end
				if Descendant.Part1 == Old then
					Descendant.Part1 = New
				end
			end
		end
		for _, Child in ipairs(Old:GetChildren()) do
			if Child:IsA("Motor6D") then
				Child.Parent = New
			end
		end
		New.Parent = Model
		Old:Destroy()
	end

	local function MorphFixJoints(Model)
		for _, Motor in ipairs(Model:GetDescendants()) do
			if Motor:IsA("Motor6D") and Motor.Part0 and Motor.Part1 then
				local AttachmentName = Motor.Name .. "RigAttachment"
				local A0 = Motor.Part0:FindFirstChild(AttachmentName)
				local A1 = Motor.Part1:FindFirstChild(AttachmentName)
				if A0 and A1 and A0:IsA("Attachment") and A1:IsA("Attachment") then
					Motor.C0 = A0.CFrame
					Motor.C1 = A1.CFrame
				end
			end
		end
	end

	local function MorphBuildRig(Entry)
		local DescOk, Info = pcall(MorphGetDescription, Entry)
		if not DescOk or not Info then
			return nil, "bundle details: " .. tostring(Info)
		end
		local Description = Info.Description
		local Parts = MorphLoadParts(Info)
		if not Parts.UpperTorso or not Parts.LowerTorso then
			local Names = {}
			for Name in pairs(Parts) do
				table.insert(Names, Name)
			end
			return nil, "body parts missing, found: " .. table.concat(Names, ",")
		end
		local Ok, Model = pcall(function()
			return Players:CreateHumanoidModelFromDescription(Description, Enum.HumanoidRigType.R15)
		end)
		if not Ok or not Model then
			return nil, "CreateHumanoidModelFromDescription: " .. tostring(Model)
		end
		for Name, Source in pairs(Parts) do
			MorphReplacePart(Model, Name, Source)
		end
		MorphFixJoints(Model)
		for _, Child in ipairs(Model:GetChildren()) do
			if Child:IsA("LocalScript") or Child:IsA("Script") or Child:IsA("BodyColors") then
				Child:Destroy()
			end
		end
		for _, Descendant in ipairs(Model:GetDescendants()) do
			if Descendant:IsA("BasePart") then
				Descendant.Anchored = false
				Descendant.CanCollide = false
				Descendant.CanTouch = false
				Descendant.CanQuery = false
				Descendant.Massless = true
			end
		end
		local Humanoid = Model:FindFirstChildOfClass("Humanoid")
		if Humanoid then
			Humanoid:Destroy()
		end
		return Model
	end

	local function MorphUnhide()
		for Item, Saved in pairs(MorphHidden) do
			if Item.Parent then
				pcall(function()
					Item.Transparency = Saved
				end)
			end
		end
		MorphHidden = {}
	end

	local function MorphDetach()
		if MorphRig then
			MorphRig:Destroy()
		end
		MorphRig = nil
		MorphRigParts = {}
		MorphMotors = {}
		MorphTarget = nil
		MorphRoot = nil
		MorphKey = nil
		MorphUnhide()
	end

	local function MorphSync()
		if not MorphRig then
			return
		end
		if not MorphRig.Parent or not MorphTarget or not MorphTarget.Parent then
			return
		end
		for _, Pair in ipairs(MorphMotors) do
			if Pair.Real.Parent and Pair.Rig.Parent then
				Pair.Rig.Transform = Pair.Real.Transform
			end
		end
	end

	local function MorphRender()
		if not MorphRig then
			return
		end
		MorphSync()
		local Modifier = 1
		local Current = workspace.CurrentCamera
		if Settings.ThirdPerson or (Current and MorphRoot and (Current.CFrame.Position - MorphRoot.Position).Magnitude > 4) then
			Modifier = 0
		end
		for _, Part in ipairs(MorphRigParts) do
			if Part.Parent then
				Part.LocalTransparencyModifier = Modifier
			end
		end
		for Item in pairs(MorphHidden) do
			if Item.Parent then
				Item.Transparency = 1
				if Item:IsA("BasePart") then
					Item.LocalTransparencyModifier = 1
				end
			end
		end
	end

	local MorphKeep = { "weapon", "gun", "knife", "grenade", "bomb", "c4", "rifle", "pistol", "viewmodel", "tool", "smoke", "flash", "molotov" }

	local function MorphIsKept(Item, Character)
		local Current = Item
		while Current and Current ~= Character do
			if Current:IsA("Tool") then
				return true
			end
			local Lower = string.lower(Current.Name)
			for _, Word in ipairs(MorphKeep) do
				if string.find(Lower, Word, 1, true) then
					return true
				end
			end
			Current = Current.Parent
		end
		if Item:IsA("BasePart") then
			local Ok, Joints = pcall(function()
				return Item:GetJoints()
			end)
			if Ok then
				for _, Joint in ipairs(Joints) do
					local Other = Joint.Part0 == Item and Joint.Part1 or Joint.Part0
					if Other and string.find(string.lower(Other.Name), "hand", 1, true) then
						return true
					end
				end
			end
		end
		return false
	end

	local function MorphScan(Character, Root)
		for _, Item in ipairs(Character:GetDescendants()) do
			if not MorphHidden[Item] and Item ~= Root then
				local IsPart = Item:IsA("BasePart")
				if (IsPart or Item:IsA("Decal") or Item:IsA("Texture")) and not (MorphRig and Item:IsDescendantOf(MorphRig)) then
					local Target = IsPart and Item or Item.Parent
					if not MorphIsKept(Target or Item, Character) then
						MorphHidden[Item] = Item.Transparency
					end
				end
			end
		end
	end

	local function MorphAttach(Character, Root, Key)
		local Entry = MorphFindEntry(Key)
		local Model, Reason = MorphBuildRig(Entry)
		if not Model then
			Library:Notify("Morph: " .. tostring(Reason), 5)
			MorphRetryAt = os.clock() + 8
			return false
		end
		if not Settings.Morph or GetLocalCharacter() ~= Character or not Root.Parent then
			Model:Destroy()
			return false
		end

		local RigRoot = Model:FindFirstChild("HumanoidRootPart")
		if not RigRoot then
			Model:Destroy()
			return false
		end

		local Offset = CFrame.new()
		local Ok, Delta = pcall(function()
			local OldRest = MorphRestCFrames(Character, Root)
			local NewRest = MorphRestCFrames(Model, RigRoot)
			return MorphRestBottom(OldRest, Root) - MorphRestBottom(NewRest, RigRoot)
		end)
		if Ok and type(Delta) == "number" and Delta == Delta and math.abs(Delta) < 6 then
			Offset = CFrame.new(0, Delta, 0)
		end

		local Pairs = {}
		local RealMotors = {}
		for _, Motor in ipairs(Character:GetDescendants()) do
			if Motor:IsA("Motor6D") and not RealMotors[Motor.Name] then
				RealMotors[Motor.Name] = Motor
			end
		end
		for _, Motor in ipairs(Model:GetDescendants()) do
			if Motor:IsA("Motor6D") and RealMotors[Motor.Name] then
				table.insert(Pairs, { Real = RealMotors[Motor.Name], Rig = Motor })
			end
		end

		RigRoot.Transparency = 1
		RigRoot.CFrame = Root.CFrame * Offset
		local Weld = Instance.new("Weld")
		Weld.Part0 = Root
		Weld.Part1 = RigRoot
		Weld.C0 = Offset
		Weld.Parent = RigRoot

		Model.Name = "VisualRig"
		Model.Parent = workspace.Terrain

		local RigParts = {}
		for _, Descendant in ipairs(Model:GetDescendants()) do
			if Descendant:IsA("BasePart") then
				table.insert(RigParts, Descendant)
			end
		end

		MorphUnhide()
		MorphRig = Model
		MorphScan(Character, Root)
		MorphRigParts = RigParts
		MorphMotors = Pairs
		MorphTarget = Character
		MorphRoot = Root
		MorphKey = Key
		local Fixed = {}
		for _, Part in ipairs(RigParts) do
			if Part ~= RigRoot and Part.Transparency > 0.01 then
				table.insert(Fixed, Part.Name)
				Part.Transparency = 0
			end
		end
		local Summary = "Morph loaded: " .. Key .. " (" .. #RigParts .. " parts"
		if #Fixed > 0 then
			Summary = Summary .. ", unhid " .. table.concat(Fixed, ",")
		end
		Library:Notify(Summary .. ")", 5)
		return true
	end

	local function MorphStep()
		if not Settings.Morph then
			if MorphRig then
				MorphDetach()
			end
			return
		end
		if MorphBusy then
			return
		end
		local Character = GetLocalCharacter()
		local Root = Character and Character:FindFirstChild("HumanoidRootPart")
		if not Root then
			if MorphRig then
				MorphDetach()
			end
			return
		end
		local Key = Settings.MorphName
		if MorphRig and MorphRig.Parent and MorphTarget == Character and MorphRoot == Root and MorphKey == Key and Root.Parent then
			MorphScan(Character, Root)
			return
		end
		if MorphRig then
			MorphDetach()
		end
		if os.clock() < MorphRetryAt then
			return
		end
		MorphBusy = true
		task.spawn(function()
			local Ok, Err = pcall(MorphAttach, Character, Root, Key)
			if not Ok then
				MorphDetach()
				MorphRetryAt = os.clock() + 8
				Library:Notify("Morph error: " .. tostring(Err), 6)
			end
			MorphBusy = false
		end)
	end

	pcall(RunService.UnbindFromRenderStep, RunService, MorphBindName)
	RunService:BindToRenderStep(MorphBindName, Enum.RenderPriority.Last.Value + 1, MorphRender)

	table.insert(State.Connections, RunService.Heartbeat:Connect(function()
		MorphSync()
		local Now = os.clock()
		if Now - MorphLast >= 0.3 then
			MorphLast = Now
			MorphStep()
		end
	end))

	local function MorphShutdown()
		Settings.Morph = false
		pcall(RunService.UnbindFromRenderStep, RunService, MorphBindName)
		MorphDetach()
	end

	MorphApi.Names = MorphNames
	MorphApi.Detach = MorphDetach
	MorphApi.Shutdown = MorphShutdown
end

local function Cleanup()
	MorphApi.Shutdown()
	Settings.Enabled = false
	Settings.WallbangCheck = false
	Settings.WallbangIndicator = false
	Settings.RageStatus = false
	Settings.SilentEnabled = false
	Settings.AimbotEnabled = false
	Settings.TargetHud = false
	TargetHud.Destroy()
	Settings.BombTimer = false
	BombTimer.Destroy()
	WorldVisuals.Destroy()
	Settings.WeatherEnabled = false
	WeatherVisuals.Destroy()
	State.Part = nil
	State.SilentPart = nil
	State.AimbotPart = nil
	State.AimbotFov.Frame.Visible = false
	State.AimbotFov.Snap.Visible = false
	if State.MobileGui then
		State.MobileGui:Destroy()
	end
	State.HooksOff = true
	State.ShotAim = nil
	State.ShotSeq = nil
	if Ready and Bullet and OriginalRaycast then
		Bullet._performRaycast = OriginalRaycast
	end
	if Ready and Bullet and OriginalPredicted then
		Bullet.castPredictedRay = OriginalPredicted
	end
	Ready = false
	for _, Connection in ipairs(State.Connections) do
		Connection:Disconnect()
	end
	pcall(RunService.UnbindFromRenderStep, RunService, State.PoseBindName)
	if State.RestorePose then
		State.RestorePose()
	end
	pcall(RunService.UnbindFromRenderStep, RunService, ThirdBindName)
	pcall(RunService.UnbindFromRenderStep, RunService, FovBindName)
	pcall(RunService.UnbindFromRenderStep, RunService, "BloxStrikeAimbot")
	Settings.CameraFov = false
	RestoreCameraFov()
	Settings.SpectatorList = false
	DestroySpectators()
	Settings.GrenadeTrajectory = false
	GrenadeFolder:Destroy()
	Settings.StopShootAnimation = false
	Settings.StopReloadAnimation = false
	Settings.StopEquipAnimation = false
	Settings.SkyChanger = false
	RestoreSky()
	Settings.Hitmarker = false
	HitGui:Destroy()
	Settings.InstantReload = false
	Settings.FireRate = false
	Settings.AutoReload = false
	if State.WeaponClass and State.WeaponOriginalShoot then
		State.WeaponClass.shoot = State.WeaponOriginalShoot
	end
	pcall(RunService.UnbindFromRenderStep, RunService, AnimBindName)
	if AnimationClass and AnimationOriginalPlay then
		AnimationClass.play = AnimationOriginalPlay
	end
	Settings.AntiAim = false
	Settings.Bhop = false
	Settings.AutoJump = false
	Settings.AutoStrafe = false
	Settings.AirStrafe = false
	Settings.DamageIndicator = false
	Settings.AutoPeek = false
	State.ClearPeek()
	Settings.NoSpread = false
	Settings.Tracer = false
	Settings.ShootSound = false
	if Settings.NoRecoil then
		Settings.NoRecoil = false
		RestoreRecoil()
	end
	if AntiAimClass and AntiAimOriginal then
		AntiAimClass.SampleInput = AntiAimOriginal
	end
	RefreshThirdCache()
	SetThirdVisibility(false)
	FovGui:Destroy()
	DestroyScope()
end

local function BuildMenu()
local Window = Library:Window({
	Title = "Zero.gg",
	Footer = "BloxStrike | Zero.gg",
	Anonymous = false,
	ConfigFolder = "ZeroggBloxStrike",
})

local function NewTab(Name, Icon, Fallback)
	local Ok, Tab = pcall(Window.Tab, Window, Name, Icon)
	if Ok and Tab then
		return Tab
	end
	return Window:Tab(Name, Fallback)
end

local function NewSubTabs(Tab, Names)
	local Result = {}
	for _, Name in ipairs(Names) do
		local Sub = nil
		for _, Method in ipairs({ "SubTab", "Subtab" }) do
			local Ok, Value = pcall(function()
				local Created = Tab[Method](Tab, Name)
				if Created and type(Created.Section) == "function" then
					return Created
				end
				return nil
			end)
			if Ok and Value then
				Sub = Value
				break
			end
		end
		Result[Name] = Sub or Tab
	end
	return Result
end

local Rage = NewTab("Rage", "rbxassetid://114754373397661", "zap")
local Legit = NewTab("Legit", "rbxassetid://70713954642233", "crosshair")
local Player = Window:Tab("Player", "user")

local Third = Player:Section("Third Person", "Left")
Third:Toggle("Enable", {
	Flag = "player_thirdperson",
	Callback = function(Value)
		Settings.ThirdPerson = Value
		if not Value then
			ThirdBase = nil
			ThirdOut = nil
			RefreshThirdCache()
			SetThirdVisibility(false)
		end
	end,
})
Third:Toggle("Mobile Button", {
	Flag = "player_thirdperson_mobile_button",
	Callback = function(Value)
		Settings.ThirdPersonMobileButton = Value
	end,
})
Third:Slider("Distance", {
	Min = 3,
	Max = 25,
	Default = 8,
	Suffix = " studs",
	Flag = "player_thirdperson_distance",
	Callback = function(Value)
		Settings.ThirdPersonDistance = Value
	end,
})
Third:Slider("Height", {
	Min = -3,
	Max = 6,
	Default = 1,
	Increment = 0.5,
	Flag = "player_thirdperson_height",
	Callback = function(Value)
		Settings.ThirdPersonHeight = Value
	end,
})
Third:Slider("Side", {
	Min = -6,
	Max = 6,
	Default = 0,
	Increment = 0.5,
	Flag = "player_thirdperson_side",
	Callback = function(Value)
		Settings.ThirdPersonSide = Value
	end,
})

local Accuracy = Legit:Section("Accuracy", "Left")
Accuracy:Toggle("No Recoil", {
	Flag = "gun_norecoil",
	Callback = function(Value)
		Settings.NoRecoil = Value
		if not Value then
			RestoreRecoil()
		end
	end,
})

local ReloadSection = Legit:Section("Reload", "Left")
ReloadSection:Toggle("Instant Reload", {
	Flag = "gun_instantreload",
	Callback = function(Value)
		Settings.InstantReload = Value
	end,
})
ReloadSection:Slider("Reload Time", {
	Min = 1,
	Max = 1000,
	Default = 1,
	Suffix = " ms",
	Flag = "gun_reloadtime",
	Callback = function(Value)
		Settings.ReloadTime = Value / 1000
	end,
})
ReloadSection:Toggle("Auto Reload", {
	Flag = "gun_autoreload",
	Callback = function(Value)
		Settings.AutoReload = Value
	end,
})
ReloadSection:Slider("Reload Below", {
	Min = 0,
	Max = 50,
	Default = 0,
	Suffix = "%",
	Flag = "gun_autoreload_percent",
	Callback = function(Value)
		Settings.AutoReloadPercent = Value
	end,
})

local Spread = Legit:Section("Spread", "Right")
Spread:Toggle("No Spread", {
	Flag = "gun_nospread",
	Callback = function(Value)
		Settings.NoSpread = Value
	end,
})

do
	local FireRateSection = Legit:Section("Fire Rate", "Right")
	FireRateSection:Toggle("Fire Rate", {
		Flag = "gun_firerate",
		Callback = function(Value)
			Settings.FireRate = Value
		end,
	})
	FireRateSection:Slider("Multiplier", {
		Min = 1,
		Max = 10,
		Default = 2,
		Increment = 0.5,
		Suffix = "x",
		Flag = "gun_firerate_multiplier",
		Callback = function(Value)
			Settings.FireRateMultiplier = Value
		end,
	})
end

local SilentAim = Legit:Section("Silent Aim", "Left")
State.SilentToggle = SilentAim:Toggle("Enable", {
	Flag = "silentaim_enabled",
	Callback = function(Value)
		Settings.SilentEnabled = Value
	end,
})
State.SilentToggle:Keybind({
	Name = "Silent Aim",
	Flag = "silentaim_key",
	Mode = "Toggle",
	Callback = function(Active)
		local Bind = Library.Options.silentaim_key
		local Mode = Bind and Bind:Get().Mode or "Toggle"
		local Target = Active
		if Mode == "Toggle" then
			Target = not Settings.SilentEnabled
		end
		State.SilentToggle:Set(Target)
		Library:Notify("Silent Aim " .. (Target and "enabled" or "disabled"), 1.5)
	end,
})
SilentAim:Toggle("Wall Check", {
	Flag = "silentaim_wallcheck",
	Callback = function(Value)
		Settings.SilentWallCheck = Value
	end,
})
SilentAim:Dropdown("Target Mode", {
	Options = { "Nearest", "FOV" },
	Default = "Nearest",
	Flag = "silentaim_target_mode",
	Callback = function(Value)
		Settings.SilentTargetMode = Value
	end,
})

local SilentFovSection = Legit:Section("Silent Aim FOV", "Right")
SilentFovSection:Toggle("Show FOV", {
	Flag = "silentaim_show_fov",
	Callback = function(Value)
		Settings.SilentShowFov = Value
	end,
})
SilentFovSection:Toggle("Fill FOV", {
	Flag = "silentaim_fov_fill",
	Callback = function(Value)
		Settings.SilentFovFill = Value
	end,
})
SilentFovSection:Slider("FOV Size", {
	Min = 10,
	Max = 800,
	Default = 150,
	Suffix = "px",
	Flag = "silentaim_fov_size",
	Callback = function(Value)
		Settings.SilentFovSize = Value
	end,
})
SilentFovSection:Colorpicker("FOV Color", Color3.fromRGB(255, 255, 255), {
	Flag = "silentaim_fov_color",
	Callback = function(Value)
		Settings.SilentFovColor = Value
	end,
})
SilentFovSection:Toggle("FOV Snapline", {
	Flag = "silentaim_fov_snapline",
	Callback = function(Value)
		Settings.SilentSnapline = Value
	end,
})
SilentFovSection:Toggle("FOV Gradient", {
	Flag = "silentaim_fov_gradient",
	Callback = function(Value)
		Settings.SilentFovGradient = Value
	end,
})
SilentFovSection:Colorpicker("Gradient Color", Color3.fromRGB(170, 80, 255), {
	Flag = "silentaim_fov_color2",
	Callback = function(Value)
		Settings.SilentFovColor2 = Value
	end,
})

do
local Aimbot = Legit:Section("Aimbot", "Left")
local AimbotEnable = Aimbot:Toggle("Enable", {
	Flag = "aimbot_enabled",
	Callback = function(Value)
		Settings.AimbotEnabled = Value
	end,
})
AimbotEnable:Keybind({ Name = "Aimbot", Flag = "aimbot_key", Mode = "Always" })
Aimbot:Toggle("Wall Check", {
	Flag = "aimbot_wallcheck",
	Callback = function(Value)
		Settings.AimbotWallCheck = Value
	end,
})
Aimbot:Dropdown("Target Mode", {
	Options = { "Nearest", "FOV" },
	Default = "Nearest",
	Flag = "aimbot_target_mode",
	Callback = function(Value)
		Settings.AimbotTargetMode = Value
	end,
})
Aimbot:Slider("Smoothness", {
	Min = 1,
	Max = 100,
	Default = 30,
	Flag = "aimbot_smoothness",
	Callback = function(Value)
		Settings.AimbotSmoothness = Value
	end,
})
Aimbot:Toggle("Sticky Aim", {
	Flag = "aimbot_sticky",
	Callback = function(Value)
		Settings.AimbotSticky = Value
	end,
})
Aimbot:Toggle("Mobile Button", {
	Flag = "aimbot_mobile_button",
	Callback = function(Value)
		Settings.AimbotMobileButton = Value
		State.AimbotMobileActive = false
	end,
})

local AimbotFovSection = Legit:Section("Aimbot FOV", "Right")
AimbotFovSection:Toggle("Show FOV", {
	Flag = "aimbot_show_fov",
	Callback = function(Value)
		Settings.AimbotShowFov = Value
	end,
})
AimbotFovSection:Toggle("Fill FOV", {
	Flag = "aimbot_fov_fill",
	Callback = function(Value)
		Settings.AimbotFovFill = Value
	end,
})
AimbotFovSection:Slider("FOV Size", {
	Min = 10,
	Max = 800,
	Default = 150,
	Suffix = "px",
	Flag = "aimbot_fov_size",
	Callback = function(Value)
		Settings.AimbotFovSize = Value
	end,
})
AimbotFovSection:Colorpicker("FOV Color", Color3.fromRGB(255, 255, 255), {
	Flag = "aimbot_fov_color",
	Callback = function(Value)
		Settings.AimbotFovColor = Value
	end,
})
AimbotFovSection:Toggle("FOV Snapline", {
	Flag = "aimbot_fov_snapline",
	Callback = function(Value)
		Settings.AimbotSnapline = Value
	end,
})
AimbotFovSection:Toggle("FOV Gradient", {
	Flag = "aimbot_fov_gradient",
	Callback = function(Value)
		Settings.AimbotFovGradient = Value
	end,
})
AimbotFovSection:Colorpicker("Gradient Color", Color3.fromRGB(170, 80, 255), {
	Flag = "aimbot_fov_color2",
	Callback = function(Value)
		Settings.AimbotFovColor2 = Value
	end,
})
end

do
	local UserInputService = game:GetService("UserInputService")

	local Gui = Instance.new("ScreenGui")
	Gui.Name = "MobileGui"
	Gui.IgnoreGuiInset = true
	Gui.ResetOnSpawn = false
	Gui.DisplayOrder = 11
	if not pcall(function()
		Gui.Parent = (gethui and gethui()) or game:GetService("CoreGui")
	end) then
		Gui.Parent = LocalPlayer:WaitForChild("PlayerGui")
	end
	State.MobileGui = Gui

	local Fallback = {
		Accent = Color3.fromRGB(96, 112, 190),
		Background = Color3.fromRGB(8, 9, 14),
		Inline = Color3.fromRGB(36, 39, 56),
		Glow = Color3.fromRGB(60, 65, 92),
		Outline = Color3.fromRGB(2, 2, 4),
		Text = Color3.fromRGB(212, 216, 230),
		DimText = Color3.fromRGB(122, 128, 152),
	}

	local function Pick(Key)
		local Theme = Library.Theme
		return type(Theme) == "table" and Theme[Key] or Fallback[Key]
	end

	local function Layer(Parent, Color)
		local Frame = Instance.new("Frame")
		Frame.Size = UDim2.fromScale(1, 1)
		Frame.BorderSizePixel = 0
		Frame.BackgroundColor3 = Color
		Frame.Parent = Parent
		local Padding = Instance.new("UIPadding")
		Padding.PaddingTop = UDim.new(0, 1)
		Padding.PaddingBottom = UDim.new(0, 1)
		Padding.PaddingLeft = UDim.new(0, 1)
		Padding.PaddingRight = UDim.new(0, 1)
		Padding.Parent = Frame
		return Frame
	end

	local function MakeButton(Text, Position, OnTap)
		local Outer = Instance.new("Frame")
		Outer.AnchorPoint = Vector2.new(0.5, 0.5)
		Outer.Position = Position
		Outer.Size = UDim2.fromOffset(92, 30)
		Outer.BorderSizePixel = 0
		Outer.BackgroundColor3 = Pick("Outline")
		Outer.Visible = false
		Outer.Parent = Gui

		local OuterPadding = Instance.new("UIPadding")
		OuterPadding.PaddingTop = UDim.new(0, 1)
		OuterPadding.PaddingBottom = UDim.new(0, 1)
		OuterPadding.PaddingLeft = UDim.new(0, 1)
		OuterPadding.PaddingRight = UDim.new(0, 1)
		OuterPadding.Parent = Outer

		local Mid = Layer(Outer, Pick("Inline"))
		local Inner = Instance.new("Frame")
		Inner.Size = UDim2.fromScale(1, 1)
		Inner.BorderSizePixel = 0
		Inner.BackgroundColor3 = Pick("Background")
		Inner.Parent = Mid

		local Sheen = Instance.new("Frame")
		Sheen.Size = UDim2.fromScale(1, 1)
		Sheen.BorderSizePixel = 0
		Sheen.BackgroundColor3 = Pick("Glow")
		Sheen.Parent = Inner

		local SheenGradient = Instance.new("UIGradient")
		SheenGradient.Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.new(0, 0, 0))
		SheenGradient.Transparency = NumberSequence.new(0.35, 0.55)
		SheenGradient.Rotation = 90
		SheenGradient.Parent = Sheen

		local Line = Instance.new("Frame")
		Line.Size = UDim2.new(1, 0, 0, 1)
		Line.BorderSizePixel = 0
		Line.BackgroundColor3 = Pick("Accent")
		Line.Parent = Inner

		local LineGradient = Instance.new("UIGradient")
		LineGradient.Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.new(0.18, 0.18, 0.18))
		LineGradient.Parent = Line

		local Label = Instance.new("TextLabel")
		Label.Size = UDim2.fromScale(1, 1)
		Label.BackgroundTransparency = 1
		Label.BorderSizePixel = 0
		Label.FontFace = Library.Font or Font.fromEnum(Enum.Font.Code)
		Label.TextSize = 13
		Label.Text = Text
		Label.TextColor3 = Pick("DimText")
		Label.Parent = Inner

		local Hit = Instance.new("TextButton")
		Hit.Size = UDim2.fromScale(1, 1)
		Hit.BackgroundTransparency = 1
		Hit.BorderSizePixel = 0
		Hit.Text = ""
		Hit.AutoButtonColor = false
		Hit.Active = true
		Hit.ZIndex = 5
		Hit.Parent = Outer

		local Dragging = nil
		local Moved = false
		local StartPoint = Vector2.zero
		local StartPosition = Outer.Position

		Hit.InputBegan:Connect(function(Input)
			if Input.UserInputType == Enum.UserInputType.Touch or Input.UserInputType == Enum.UserInputType.MouseButton1 then
				Dragging = Input
				Moved = false
				StartPoint = Vector2.new(Input.Position.X, Input.Position.Y)
				StartPosition = Outer.Position
			end
		end)

		table.insert(State.Connections, UserInputService.InputChanged:Connect(function(Input)
			if not Dragging then
				return
			end
			local Same = Dragging.UserInputType == Enum.UserInputType.Touch and Input == Dragging
				or Dragging.UserInputType == Enum.UserInputType.MouseButton1 and Input.UserInputType == Enum.UserInputType.MouseMovement
			if not Same then
				return
			end
			local Delta = Vector2.new(Input.Position.X, Input.Position.Y) - StartPoint
			if Delta.Magnitude > 8 then
				Moved = true
			end
			if Moved then
				Outer.Position = UDim2.new(StartPosition.X.Scale, StartPosition.X.Offset + Delta.X, StartPosition.Y.Scale, StartPosition.Y.Offset + Delta.Y)
			end
		end))

		table.insert(State.Connections, UserInputService.InputEnded:Connect(function(Input)
			if not Dragging then
				return
			end
			local Same = Dragging.UserInputType == Enum.UserInputType.Touch and Input == Dragging
				or Dragging.UserInputType == Enum.UserInputType.MouseButton1 and Input.UserInputType == Enum.UserInputType.MouseButton1
			if not Same then
				return
			end
			if not Moved then
				OnTap()
			end
			Dragging = nil
		end))

		local function Refresh(Shown, On)
			if Outer.Visible ~= Shown then
				Outer.Visible = Shown
			end
			if not Shown then
				return
			end
			Outer.BackgroundColor3 = Pick("Outline")
			Mid.BackgroundColor3 = Pick("Inline")
			Inner.BackgroundColor3 = Pick("Background")
			Sheen.BackgroundColor3 = Pick("Glow")
			Line.BackgroundColor3 = Pick("Accent")
			Line.BackgroundTransparency = On and 0 or 1
			Label.TextColor3 = On and Pick("Accent") or Pick("DimText")
		end

		return Refresh
	end

	local RefreshAimbot = MakeButton("Aimbot", UDim2.new(1, -70, 0.5, 0), function()
		State.AimbotMobileActive = not State.AimbotMobileActive
	end)

	local RefreshThird = MakeButton("Third", UDim2.new(1, -70, 0.5, 40), function()
		local Element = type(Library.Options) == "table" and Library.Options.player_thirdperson or nil
		if type(Element) == "table" then
			Element:Set(not Settings.ThirdPerson)
		end
	end)

	table.insert(State.Connections, RunService.RenderStepped:Connect(function()
		local KeyActive = true
		local Flags = Library.Flags
		if type(Flags) == "table" and Flags.aimbot_key ~= nil then
			KeyActive = Flags.aimbot_key and true or false
		end

		if Settings.AimbotMobileButton then
			State.AimbotGate = State.AimbotMobileActive
		else
			State.AimbotGate = KeyActive
		end

		RefreshAimbot(Settings.AimbotMobileButton, State.AimbotMobileActive)
		RefreshThird(Settings.ThirdPersonMobileButton, Settings.ThirdPerson)
	end))
end

local Movement = Player:Section("Movement", "Right")
Movement:Toggle("Bhop", {
	Flag = "player_bhop",
	Callback = function(Value)
		Settings.Bhop = Value
	end,
})
Movement:Toggle("Auto Jump", {
	Flag = "player_autojump",
	Callback = function(Value)
		Settings.AutoJump = Value
	end,
})
Movement:Toggle("Auto Strafe", {
	Flag = "player_autostrafe",
	Callback = function(Value)
		Settings.AutoStrafe = Value
	end,
})
Movement:Toggle("Air Strafe", {
	Flag = "player_airstrafe",
	Callback = function(Value)
		Settings.AirStrafe = Value
	end,
})
Movement:Slider("Air Strafe Turn", {
	Min = 1,
	Max = 20,
	Default = 3,
	Flag = "player_airstrafe_turn",
	Callback = function(Value)
		Settings.AirStrafeTurn = Value
	end,
})
Movement:Toggle("Auto Peek", {
	Flag = "player_autopeek",
	Callback = function(Value)
		Settings.AutoPeek = Value
		State.ClearPeek()
	end,
})
Movement:Slider("Peek Return Delay", {
	Min = 0,
	Max = 0.5,
	Default = 0.05,
	Increment = 0.01,
	Suffix = "s",
	Flag = "player_autopeek_delay",
	Callback = function(Value)
		Settings.AutoPeekDelay = Value
	end,
})
Movement:Slider("Peek Max Distance", {
	Min = 5,
	Max = 60,
	Default = 30,
	Increment = 1,
	Flag = "player_autopeek_distance",
	Callback = function(Value)
		Settings.AutoPeekMaxDistance = Value
	end,
})
Movement:Button("Set Peek Position", function()
	State.SetPeekAnchor()
end)
Movement:Toggle("Anti Scope SlowDown", {
	Flag = "player_antiscopeslowdown",
	Callback = function(Value)
		Settings.AntiScopeSlowDown = Value
	end,
})
Movement:Toggle("Anti Scope Zoom", {
	Flag = "player_antiscopezoom",
	Callback = function(Value)
		Settings.AntiScopeZoom = Value
	end,
})

local Ragebot = Rage:Section("Ragebot", "Left")
State.RageToggle = Ragebot:Toggle("Enable", {
	Flag = "ragebot_enabled",
	Callback = function(Value)
		Settings.Enabled = Value
	end,
})
State.RageToggle:Keybind({
	Name = "Ragebot",
	Flag = "ragebot_key",
	Mode = "Toggle",
	Callback = function(Active)
		local Bind = Library.Options.ragebot_key
		local Mode = Bind and Bind:Get().Mode or "Toggle"
		local Target = Active
		if Mode == "Toggle" then
			Target = not Settings.Enabled
		end
		State.RageToggle:Set(Target)
		Library:Notify("Ragebot " .. (Target and "enabled" or "disabled"), 1.5)
	end,
})
Ragebot:Toggle("Auto Scope", {
	Flag = "ragebot_autoscope",
	Callback = function(Value)
		Settings.AutoScope = Value
	end,
})
Ragebot:Toggle("Wall Check", {
	Flag = "ragebot_wallcheck",
	Callback = function(Value)
		Settings.WallCheck = Value
	end,
})
Ragebot:Toggle("Wallbang Check", {
	Flag = "ragebot_wallbang_check",
	Callback = function(Value)
		Settings.WallbangCheck = Value
	end,
})
Ragebot:Toggle("Wallbang Indicator", {
	Flag = "ragebot_wallbang_indicator",
	Callback = function(Value)
		Settings.WallbangIndicator = Value
	end,
})
Ragebot:Toggle("Ragebot Status", {
	Flag = "ragebot_status",
	Callback = function(Value)
		Settings.RageStatus = Value
	end,
})
Ragebot:Dropdown("Target Mode", {
	Options = { "Nearest", "FOV" },
	Default = "Nearest",
	Flag = "ragebot_target_mode",
	Callback = function(Value)
		Settings.TargetMode = Value
	end,
})

local Fov = Rage:Section("FOV", "Right")
Fov:Toggle("Show FOV", {
	Flag = "ragebot_show_fov",
	Callback = function(Value)
		Settings.ShowFov = Value
	end,
})
Fov:Toggle("Fill FOV", {
	Flag = "ragebot_fov_fill",
	Callback = function(Value)
		Settings.FovFill = Value
	end,
})
Fov:Slider("FOV Size", {
	Min = 10,
	Max = 800,
	Default = 150,
	Suffix = "px",
	Flag = "ragebot_fov_size",
	Callback = function(Value)
		Settings.FovSize = Value
	end,
})
Fov:Colorpicker("FOV Color", Color3.fromRGB(255, 255, 255), {
	Flag = "ragebot_fov_color",
	Callback = function(Value)
		Settings.FovColor = Value
	end,
})
Fov:Toggle("FOV Snapline", {
	Flag = "ragebot_fov_snapline",
	Callback = function(Value)
		Settings.Snapline = Value
	end,
})
Fov:Toggle("FOV Gradient", {
	Flag = "ragebot_fov_gradient",
	Callback = function(Value)
		Settings.FovGradient = Value
	end,
})
Fov:Colorpicker("Gradient Color", Color3.fromRGB(170, 80, 255), {
	Flag = "ragebot_fov_color2",
	Callback = function(Value)
		Settings.FovColor2 = Value
	end,
})

local AntiAim = Rage:Section("Anti Aim", "Left")
AntiAim:Toggle("Enable", {
	Flag = "antiaim_enabled",
	Callback = function(Value)
		Settings.AntiAim = Value
	end,
})
AntiAim:Dropdown("Yaw Mode", {
	Options = { "Jitter", "Static", "Spin", "Random" },
	Default = "Jitter",
	Flag = "antiaim_mode",
	Callback = function(Value)
		Settings.AntiAimMode = Value
	end,
})
AntiAim:Slider("Yaw Offset", {
	Min = -180,
	Max = 180,
	Default = 180,
	Suffix = " deg",
	Flag = "antiaim_yaw_offset",
	Callback = function(Value)
		Settings.AntiAimYawOffset = Value
	end,
})
AntiAim:Slider("Jitter Range", {
	Min = 5,
	Max = 120,
	Default = 45,
	Suffix = " deg",
	Flag = "antiaim_jitter_range",
	Callback = function(Value)
		Settings.AntiAimJitterRange = Value
	end,
})
AntiAim:Slider("Spin Speed", {
	Min = 30,
	Max = 5000,
	Default = 540,
	Suffix = " deg/s",
	Flag = "antiaim_spin_speed",
	Callback = function(Value)
		Settings.AntiAimSpinSpeed = Value
	end,
})
AntiAim:Dropdown("Pitch", {
	Options = { "Up", "Down", "Zero", "Jitter", "Random", "Sway", "Camera" },
	Default = "Up",
	Flag = "antiaim_pitch",
	Callback = function(Value)
		Settings.AntiAimPitch = Value
	end,
})
AntiAim:Slider("Pitch Amount", {
	Min = 0,
	Max = 100,
	Default = 100,
	Suffix = "%",
	Flag = "antiaim_pitch_amount",
	Callback = function(Value)
		Settings.AntiAimPitchAmount = Value
	end,
})
AntiAim:Toggle("Pause While Shooting", {
	Default = true,
	Flag = "antiaim_pause_shoot",
	Callback = function(Value)
		Settings.AntiAimPauseShoot = Value
	end,
})

local Esp = Window:Tab("ESP", "eye")
Esp:EspManager()

local Visual = Window:Tab("Visual", "sparkles")
local VisualTabs = NewSubTabs(Visual, { "Hits", "Tracers", "Local", "World", "HUD" })
local PresetTargets = {}
PresetTargets.Exzra = {}

local Hitsound = VisualTabs.Hits:Section("Hitsound", "Left")
Hitsound:Toggle("Enable", {
	Flag = "visual_hitsound",
	Callback = function(Value)
		Settings.Hitsound = Value
	end,
})
Hitsound:Dropdown("Sound", {
	Options = HitSoundNames,
	Default = "Neverlose",
	Flag = "visual_hitsound_sound",
	Callback = function(Value)
		Settings.HitsoundName = Value
	end,
})
Hitsound:Slider("Volume", {
	Min = 0,
	Max = 100,
	Default = 50,
	Suffix = "%",
	Flag = "visual_hitsound_volume",
	Callback = function(Value)
		Settings.HitsoundVolume = Value
	end,
})
Hitsound:Button("Test sound", function()
	PlayHitSound(true)
end)

local HitNotify = VisualTabs.Hits:Section("Hit Notify", "Right")
HitNotify:Toggle("Enable", {
	Flag = "visual_hitnotify",
	Callback = function(Value)
		Settings.HitNotify = Value
	end,
})
HitNotify:Button("Test notify", function()
	Library:Notify("Hit Test | Headshot", 1.5)
end)

local DamageSection = VisualTabs.Hits:Section("Damage Indicator", "Right")
DamageSection:Toggle("Enable", {
	Flag = "visual_damage_indicator",
	Callback = function(Value)
		Settings.DamageIndicator = Value
	end,
})
DamageSection:Colorpicker("Color", Color3.fromRGB(255, 255, 255), {
	Flag = "damage_color",
	Callback = function(Value)
		Settings.DamageColor = Value
	end,
})
DamageSection:Colorpicker("Headshot Color", Color3.fromRGB(255, 70, 70), {
	Flag = "damage_head_color",
	Callback = function(Value)
		Settings.DamageHeadColor = Value
	end,
})
DamageSection:Colorpicker("Kill Color", Color3.fromRGB(255, 200, 60), {
	Flag = "damage_kill_color",
	Callback = function(Value)
		Settings.DamageKillColor = Value
	end,
})
DamageSection:Slider("Size", {
	Min = 10,
	Max = 28,
	Default = 14,
	Suffix = " px",
	Flag = "damage_size",
	Callback = function(Value)
		Settings.DamageSize = Value
	end,
})
DamageSection:Slider("Duration", {
	Min = 0.4,
	Max = 3,
	Default = 1,
	Increment = 0.1,
	Suffix = " s",
	Flag = "damage_duration",
	Callback = function(Value)
		Settings.DamageDuration = Value
	end,
})

local Hitmarker = VisualTabs.Hits:Section("Hitmarker", "Left")
Hitmarker:Toggle("Enable", {
	Flag = "hitmarker_enabled",
	Callback = function(Value)
		Settings.Hitmarker = Value
	end,
})
Hitmarker:Dropdown("Position", {
	Options = { "Enemy", "Center" },
	Default = "Enemy",
	Flag = "hitmarker_position",
	Callback = function(Value)
		Settings.HitmarkerPosition = Value
	end,
})
Hitmarker:Toggle("Animation", {
	Default = true,
	Flag = "hitmarker_animate",
	Callback = function(Value)
		Settings.HitmarkerAnimate = Value
	end,
})
PresetTargets.HitmarkerColor = Hitmarker:Colorpicker("Color", Color3.fromRGB(255, 255, 255), {
	Flag = "hitmarker_color",
	Callback = function(Value)
		Settings.HitmarkerColor = Value
	end,
})
Hitmarker:Colorpicker("Headshot Color", Color3.fromRGB(255, 70, 70), {
	Flag = "hitmarker_head_color",
	Callback = function(Value)
		Settings.HitmarkerHeadColor = Value
	end,
})
Hitmarker:Colorpicker("Kill Color", Color3.fromRGB(255, 200, 60), {
	Flag = "hitmarker_kill_color",
	Callback = function(Value)
		Settings.HitmarkerKillColor = Value
	end,
})
Hitmarker:Button("Test hitmarker", function()
	SpawnHitmarker(nil, false, false, true)
end)

local HitmarkerStyle = VisualTabs.Hits:Section("Hitmarker Style", "Right")
HitmarkerStyle:Slider("Size", {
	Min = 6,
	Max = 40,
	Default = 12,
	Suffix = " px",
	Flag = "hitmarker_size",
	Callback = function(Value)
		Settings.HitmarkerSize = Value
	end,
})
HitmarkerStyle:Slider("Gap", {
	Min = 0,
	Max = 20,
	Default = 5,
	Suffix = " px",
	Flag = "hitmarker_gap",
	Callback = function(Value)
		Settings.HitmarkerGap = Value
	end,
})
HitmarkerStyle:Slider("Thickness", {
	Min = 1,
	Max = 5,
	Default = 2,
	Suffix = " px",
	Flag = "hitmarker_thickness",
	Callback = function(Value)
		Settings.HitmarkerThickness = Value
	end,
})
HitmarkerStyle:Slider("Duration", {
	Min = 0.1,
	Max = 1,
	Default = 0.35,
	Increment = 0.05,
	Suffix = " s",
	Flag = "hitmarker_duration",
	Callback = function(Value)
		Settings.HitmarkerDuration = Value
	end,
})

local Tracer = VisualTabs.Tracers:Section("Bullet Tracer", "Left")
Tracer:Toggle("Enable", {
	Flag = "tracer_enabled",
	Callback = function(Value)
		Settings.Tracer = Value
	end,
})
PresetTargets.TracerColor = Tracer:Colorpicker("Color", Color3.fromRGB(170, 80, 255), {
	Flag = "tracer_color",
	Callback = function(Value)
		Settings.TracerColor = Value
	end,
})
Tracer:Toggle("Gradient", {
	Default = true,
	Flag = "tracer_gradient",
	Callback = function(Value)
		Settings.TracerGradient = Value
	end,
})
PresetTargets.TracerColor2 = Tracer:Colorpicker("Gradient Color", Color3.fromRGB(80, 160, 255), {
	Flag = "tracer_color2",
	Callback = function(Value)
		Settings.TracerColor2 = Value
	end,
})
Tracer:Toggle("Fade Out", {
	Default = true,
	Flag = "tracer_fade",
	Callback = function(Value)
		Settings.TracerFade = Value
	end,
})
Tracer:Toggle("Taper", {
	Default = true,
	Flag = "tracer_taper",
	Callback = function(Value)
		Settings.TracerTaper = Value
	end,
})

local TracerStyle = VisualTabs.Tracers:Section("Tracer Style", "Right")
TracerStyle:Slider("Width", {
	Min = 0.02,
	Max = 0.6,
	Default = 0.12,
	Increment = 0.01,
	Flag = "tracer_width",
	Callback = function(Value)
		Settings.TracerWidth = Value
	end,
})
TracerStyle:Slider("Lifetime", {
	Min = 0.2,
	Max = 5,
	Default = 1.2,
	Increment = 0.1,
	Suffix = " s",
	Flag = "tracer_lifetime",
	Callback = function(Value)
		Settings.TracerLifetime = Value
	end,
})
TracerStyle:Slider("Glow", {
	Min = 0,
	Max = 1,
	Default = 1,
	Increment = 0.05,
	Flag = "tracer_glow",
	Callback = function(Value)
		Settings.TracerGlow = Value
	end,
})
TracerStyle:Slider("Transparency", {
	Min = 0,
	Max = 0.9,
	Default = 0,
	Increment = 0.05,
	Flag = "tracer_transparency",
	Callback = function(Value)
		Settings.TracerTransparency = Value
	end,
})
TracerStyle:Slider("Max Distance", {
	Min = 50,
	Max = 1000,
	Default = 500,
	Increment = 25,
	Suffix = " studs",
	Flag = "tracer_distance",
	Callback = function(Value)
		Settings.TracerMaxDistance = Value
	end,
})

local ShootSound = VisualTabs.Hits:Section("Shoot Sound", "Right")
ShootSound:Toggle("Enable", {
	Flag = "visual_shootsound",
	Callback = function(Value)
		Settings.ShootSound = Value
	end,
})
ShootSound:Dropdown("Sound", {
	Options = ShootSoundNames,
	Default = "Neverlose",
	Flag = "visual_shootsound_sound",
	Callback = function(Value)
		Settings.ShootSoundName = Value
	end,
})
ShootSound:Slider("Volume", {
	Min = 0,
	Max = 100,
	Default = 50,
	Suffix = "%",
	Flag = "visual_shootsound_volume",
	Callback = function(Value)
		Settings.ShootSoundVolume = Value
	end,
})
ShootSound:Slider("Pitch", {
	Min = 0.5,
	Max = 2,
	Default = 1,
	Increment = 0.05,
	Flag = "visual_shootsound_pitch",
	Callback = function(Value)
		Settings.ShootSoundPitch = Value
	end,
})
ShootSound:Button("Test sound", function()
	PlayShootSound(true)
end)

local CameraSection = VisualTabs.Local:Section("Camera", "Left")
CameraSection:Toggle("FOV Changer", {
	Flag = "camera_fov_enabled",
	Callback = function(Value)
		Settings.CameraFov = Value
		if not Value then
			RestoreCameraFov()
		end
	end,
})
CameraSection:Slider("FOV", {
	Min = 40,
	Max = 120,
	Default = 90,
	Suffix = " deg",
	Flag = "camera_fov_value",
	Callback = function(Value)
		Settings.CameraFovValue = Value
	end,
})

do
	local ViewmodelSection = VisualTabs.Local:Section("Viewmodel", "Right")
	local Presets = {
		{ "Default", 0, 0, 0, 0, 0, 0 },
		{ "Comfy", 6, -3, -2, 0, 0, 0 },
		{ "Low Profile", 10, -6, -5, 0, 0, 0 },
		{ "Clear View", 14, -8, -7, 0, 0, 0 },
		{ "Classic", 8, -4, -3, 0, 3, -5 },
	}
	local PresetNames = {}
	local PresetMap = {}
	for _, Entry in ipairs(Presets) do
		table.insert(PresetNames, Entry[1])
		PresetMap[Entry[1]] = Entry
	end
	local Selected = "Comfy"

	local function SetFlag(Flag, Value)
		local Registry = Library.Options
		local Element = type(Registry) == "table" and Registry[Flag] or nil
		if type(Element) ~= "table" then
			return
		end
		for _, Method in ipairs({ "Set", "SetValue", "SetColor" }) do
			local Function = Element[Method]
			if type(Function) == "function" and pcall(Function, Element, Value) then
				return
			end
		end
	end

	ViewmodelSection:Toggle("Custom Viewmodel", {
		Flag = "viewmodel_enabled",
		Callback = function(Value)
			Settings.CustomViewmodel = Value
			VM.Refresh()
		end,
	})
	ViewmodelSection:Slider("X (left / right)", {
		Min = -50,
		Max = 50,
		Default = 0,
		Increment = 0.5,
		Flag = "viewmodel_x",
		Callback = function(Value)
			Settings.ViewmodelX = Value
			VM.Refresh()
		end,
	})
	ViewmodelSection:Slider("Y (down / up)", {
		Min = -50,
		Max = 50,
		Default = 0,
		Increment = 0.5,
		Flag = "viewmodel_y",
		Callback = function(Value)
			Settings.ViewmodelY = Value
			VM.Refresh()
		end,
	})
	ViewmodelSection:Slider("Z (far / near)", {
		Min = -50,
		Max = 50,
		Default = 0,
		Increment = 0.5,
		Flag = "viewmodel_z",
		Callback = function(Value)
			Settings.ViewmodelZ = Value
			VM.Refresh()
		end,
	})
	ViewmodelSection:Slider("Pitch", {
		Min = -180,
		Max = 180,
		Default = 0,
		Suffix = " deg",
		Flag = "viewmodel_pitch",
		Callback = function(Value)
			Settings.ViewmodelPitch = Value
		end,
	})
	ViewmodelSection:Slider("Yaw", {
		Min = -180,
		Max = 180,
		Default = 0,
		Suffix = " deg",
		Flag = "viewmodel_yaw",
		Callback = function(Value)
			Settings.ViewmodelYaw = Value
		end,
	})
	ViewmodelSection:Slider("Roll", {
		Min = -180,
		Max = 180,
		Default = 0,
		Suffix = " deg",
		Flag = "viewmodel_roll",
		Callback = function(Value)
			Settings.ViewmodelRoll = Value
		end,
	})
	ViewmodelSection:Dropdown("Preset", {
		Options = PresetNames,
		Default = Selected,
		Flag = "viewmodel_preset",
		Callback = function(Value)
			Selected = Value
		end,
	})
	local function ApplyViewmodelPreset(Name)
		local Entry = PresetMap[Name]
		if not Entry then
			return
		end
		Settings.CustomViewmodel = true
		Settings.ViewmodelX = Entry[2]
		Settings.ViewmodelY = Entry[3]
		Settings.ViewmodelZ = Entry[4]
		Settings.ViewmodelPitch = Entry[5]
		Settings.ViewmodelYaw = Entry[6]
		Settings.ViewmodelRoll = Entry[7]
		VM.Refresh()
		SetFlag("viewmodel_enabled", true)
		SetFlag("viewmodel_x", Entry[2])
		SetFlag("viewmodel_y", Entry[3])
		SetFlag("viewmodel_z", Entry[4])
		SetFlag("viewmodel_pitch", Entry[5])
		SetFlag("viewmodel_yaw", Entry[6])
		SetFlag("viewmodel_roll", Entry[7])
	end
	PresetTargets.Exzra.ViewmodelNames = PresetNames
	PresetTargets.Exzra.ApplyViewmodel = ApplyViewmodelPreset
	ViewmodelSection:Button("Apply preset", function()
		ApplyViewmodelPreset(Selected)
	end)

	local GlovesSection = VisualTabs.Local:Section("Gloves", "Right")
	GlovesSection:Toggle("Anti Gloves", {
		Flag = "viewmodel_antigloves",
		Callback = function(Value)
			Settings.AntiGloves = Value
			VM.Refresh()
		end,
	})

	local MaterialNames = { "Plastic", "SmoothPlastic", "Neon", "ForceField", "Glass", "Metal", "Foil", "DiamondPlate" }

	local function BuildGroup(Section, Key, Prefix, DefaultColor)
		Section:Toggle("Enable", {
			Flag = Prefix .. "_enabled",
			Callback = function(Value)
				Settings[Key].Enabled = Value
				VM.Restyle()
			end,
		})
		Section:Colorpicker("Color", DefaultColor, {
			Flag = Prefix .. "_color",
			Callback = function(Value)
				Settings[Key].Color = Value
				VM.Restyle()
			end,
		})
		Section:Slider("Transparency", {
			Min = 0,
			Max = 1,
			Default = 0,
			Increment = 0.05,
			Flag = Prefix .. "_transparency",
			Callback = function(Value)
				Settings[Key].Transparency = Value
				VM.Restyle()
			end,
		})
		Section:Dropdown("Material", {
			Options = MaterialNames,
			Default = "Plastic",
			Flag = Prefix .. "_material",
			Callback = function(Value)
				Settings[Key].Material = Value
				VM.Restyle()
			end,
		})
	end

	BuildGroup(VisualTabs.Local:Section("Viewmodel Arms", "Left"), "VmArms", "viewmodel_arms", Color3.fromRGB(170, 80, 255))
	BuildGroup(VisualTabs.Local:Section("Viewmodel Weapon", "Left"), "VmWeapon", "viewmodel_weapon", Color3.fromRGB(170, 80, 255))

	local GlowSection = VisualTabs.Local:Section("Viewmodel Glow", "Right")
	GlowSection:Toggle("Enable", {
		Flag = "viewmodel_glow_enabled",
		Callback = function(Value)
			Settings.VmGlow.Enabled = Value
			VM.Restyle()
		end,
	})
	GlowSection:Colorpicker("Fill Color", Color3.fromRGB(170, 80, 255), {
		Flag = "viewmodel_glow_fill",
		Callback = function(Value)
			Settings.VmGlow.Fill = Value
			VM.Restyle()
		end,
	})
	GlowSection:Slider("Fill Transparency", {
		Min = 0,
		Max = 1,
		Default = 0.8,
		Increment = 0.05,
		Flag = "viewmodel_glow_fill_transparency",
		Callback = function(Value)
			Settings.VmGlow.FillTransparency = Value
			VM.Restyle()
		end,
	})
	GlowSection:Colorpicker("Outline Color", Color3.fromRGB(255, 255, 255), {
		Flag = "viewmodel_glow_outline",
		Callback = function(Value)
			Settings.VmGlow.Outline = Value
			VM.Restyle()
		end,
	})
	GlowSection:Slider("Outline Transparency", {
		Min = 0,
		Max = 1,
		Default = 0,
		Increment = 0.05,
		Flag = "viewmodel_glow_outline_transparency",
		Callback = function(Value)
			Settings.VmGlow.OutlineTransparency = Value
			VM.Restyle()
		end,
	})

	local function Rgb(R, G, B)
		return Color3.fromRGB(R, G, B)
	end

	local Looks = {
		{ "Default", { false, Rgb(170, 80, 255), 0, "Plastic" }, { false, Rgb(170, 80, 255), 0, "Plastic" }, { false, Rgb(170, 80, 255), 0.8, Rgb(255, 255, 255), 0 } },
		{ "Purple Neon", { true, Rgb(170, 80, 255), 0, "Neon" }, { false, Rgb(170, 80, 255), 0, "Plastic" }, { true, Rgb(170, 80, 255), 0.85, Rgb(200, 140, 255), 0 } },
		{ "Ghost", { true, Rgb(230, 240, 255), 0.6, "Glass" }, { true, Rgb(200, 225, 255), 0.5, "Glass" }, { false, Rgb(170, 80, 255), 0.8, Rgb(255, 255, 255), 0 } },
		{ "Black Out", { true, Rgb(18, 18, 20), 0, "SmoothPlastic" }, { false, Rgb(170, 80, 255), 0, "Plastic" }, { true, Rgb(0, 0, 0), 1, Rgb(255, 255, 255), 0.3 } },
		{ "Forcefield", { true, Rgb(80, 160, 255), 0, "ForceField" }, { true, Rgb(80, 160, 255), 0, "ForceField" }, { false, Rgb(170, 80, 255), 0.8, Rgb(255, 255, 255), 0 } },
		{ "Gold", { true, Rgb(255, 200, 60), 0, "Metal" }, { false, Rgb(170, 80, 255), 0, "Plastic" }, { true, Rgb(255, 200, 60), 0.9, Rgb(255, 225, 140), 0.2 } },
	}
	local LookNames = {}
	local LookMap = {}
	for _, Entry in ipairs(Looks) do
		table.insert(LookNames, Entry[1])
		LookMap[Entry[1]] = Entry
	end
	local SelectedLook = "Purple Neon"

	local function ApplyGroup(Key, Prefix, Data)
		local Config = Settings[Key]
		Config.Enabled = Data[1]
		Config.Color = Data[2]
		Config.Transparency = Data[3]
		Config.Material = Data[4]
		SetFlag(Prefix .. "_enabled", Data[1])
		SetFlag(Prefix .. "_color", Data[2])
		SetFlag(Prefix .. "_transparency", Data[3])
		SetFlag(Prefix .. "_material", Data[4])
	end

	local LookSection = VisualTabs.Local:Section("Viewmodel Look Presets", "Right")
	LookSection:Dropdown("Look", {
		Options = LookNames,
		Default = SelectedLook,
		Flag = "viewmodel_look_preset",
		Callback = function(Value)
			SelectedLook = Value
		end,
	})
	local function ApplyLook(Name)
		local Entry = LookMap[Name]
		if not Entry then
			return
		end
		ApplyGroup("VmArms", "viewmodel_arms", Entry[2])
		ApplyGroup("VmWeapon", "viewmodel_weapon", Entry[3])
		local Glow = Settings.VmGlow
		local Data = Entry[4]
		Glow.Enabled = Data[1]
		Glow.Fill = Data[2]
		Glow.FillTransparency = Data[3]
		Glow.Outline = Data[4]
		Glow.OutlineTransparency = Data[5]
		SetFlag("viewmodel_glow_enabled", Data[1])
		SetFlag("viewmodel_glow_fill", Data[2])
		SetFlag("viewmodel_glow_fill_transparency", Data[3])
		SetFlag("viewmodel_glow_outline", Data[4])
		SetFlag("viewmodel_glow_outline_transparency", Data[5])
		VM.Restyle()
	end
	PresetTargets.Exzra.LookNames = LookNames
	PresetTargets.Exzra.ApplyLook = ApplyLook
	LookSection:Button("Apply look", function()
		ApplyLook(SelectedLook)
	end)
end

local GrenadeSection = VisualTabs.Tracers:Section("Grenade Trajectory", "Left")
GrenadeSection:Toggle("Enable", {
	Flag = "grenade_enabled",
	Callback = function(Value)
		Settings.GrenadeTrajectory = Value
		if not Value then
			HideGrenade()
		end
	end,
})
GrenadeSection:Dropdown("Throw Type", {
	Options = { "Far", "Near" },
	Default = "Far",
	Flag = "grenade_throwtype",
	Callback = function(Value)
		Settings.GrenadeThrowType = Value
	end,
})
GrenadeSection:Slider("Duration", {
	Min = 1,
	Max = 6,
	Default = 3,
	Increment = 0.5,
	Suffix = " s",
	Flag = "grenade_duration",
	Callback = function(Value)
		Settings.GrenadeDuration = Value
	end,
})

local GrenadeStyle = VisualTabs.Tracers:Section("Grenade Style", "Right")
PresetTargets.GrenadeColor = GrenadeStyle:Colorpicker("Line Color", Color3.fromRGB(170, 80, 255), {
	Flag = "grenade_color",
	Callback = function(Value)
		Settings.GrenadeColor = Value
	end,
})
PresetTargets.GrenadeLandingColor = GrenadeStyle:Colorpicker("Landing Color", Color3.fromRGB(255, 90, 90), {
	Flag = "grenade_landing_color",
	Callback = function(Value)
		Settings.GrenadeLandingColor = Value
	end,
})
GrenadeStyle:Slider("Thickness", {
	Min = 0.03,
	Max = 0.3,
	Default = 0.08,
	Increment = 0.01,
	Flag = "grenade_thickness",
	Callback = function(Value)
		Settings.GrenadeThickness = Value
	end,
})
GrenadeStyle:Slider("Update Rate", {
	Min = 10,
	Max = 60,
	Default = 30,
	Increment = 5,
	Suffix = " hz",
	Flag = "grenade_rate",
	Callback = function(Value)
		Settings.GrenadeRate = Value
	end,
})

local Animations = VisualTabs.Local:Section("Animations", "Left")
Animations:Toggle("Stop Shoot Animation", {
	Flag = "anim_stop_shoot",
	Callback = function(Value)
		Settings.StopShootAnimation = Value
	end,
})
Animations:Toggle("Stop Reload Animation", {
	Flag = "anim_stop_reload",
	Callback = function(Value)
		Settings.StopReloadAnimation = Value
	end,
})
Animations:Toggle("Stop Equip Animation", {
	Flag = "anim_stop_equip",
	Callback = function(Value)
		Settings.StopEquipAnimation = Value
	end,
})

local SkySection = VisualTabs.World:Section("Sky Changer", "Right")
SkySection:Toggle("Enable", {
	Flag = "sky_enabled",
	Callback = function(Value)
		Settings.SkyChanger = Value
		if Value then
			ApplySky()
		else
			RestoreSky()
		end
	end,
})
SkySection:Dropdown("Sky", {
	Options = SkyNames,
	Default = "Sky 1",
	Flag = "sky_preset",
	Callback = function(Value)
		Settings.SkyName = Value
		ApplySky()
	end,
})
SkySection:Toggle("Sun and Moon", {
	Flag = "sky_celestial",
	Callback = function(Value)
		Settings.SkyCelestial = Value
		ApplySky()
	end,
})
SkySection:Slider("Star Count", {
	Min = 0,
	Max = 5000,
	Default = 3000,
	Increment = 100,
	Flag = "sky_stars",
	Callback = function(Value)
		Settings.SkyStars = Value
		ApplySky()
	end,
})
SkySection:Slider("Rotation", {
	Min = 0,
	Max = 360,
	Default = 0,
	Suffix = " deg",
	Flag = "sky_rotation",
	Callback = function(Value)
		Settings.SkyRotation = Value
		ApplySky()
	end,
})

local PresetNames = { "Red", "Blue", "Purple", "Green", "Pink", "Cyan", "Orange", "White", "Sakura" }
local PresetColors = {
	Red = { Color3.fromRGB(255, 60, 60), Color3.fromRGB(255, 150, 60) },
	Blue = { Color3.fromRGB(60, 120, 255), Color3.fromRGB(60, 220, 255) },
	Purple = { Color3.fromRGB(170, 80, 255), Color3.fromRGB(80, 160, 255) },
	Green = { Color3.fromRGB(60, 255, 120), Color3.fromRGB(180, 255, 60) },
	Pink = { Color3.fromRGB(255, 90, 200), Color3.fromRGB(170, 80, 255) },
	Cyan = { Color3.fromRGB(0, 230, 255), Color3.fromRGB(80, 120, 255) },
	Orange = { Color3.fromRGB(255, 150, 40), Color3.fromRGB(255, 220, 60) },
	White = { Color3.fromRGB(255, 255, 255), Color3.fromRGB(180, 180, 190) },
	Sakura = { Color3.fromRGB(255, 170, 190), Color3.fromRGB(255, 220, 228) },
}
local SelectedPreset = "Purple"

local function SetElementValue(Element, Value)
	if type(Element) ~= "table" then
		return
	end
	for _, Method in ipairs({ "Set", "SetValue", "SetColor" }) do
		local Function = Element[Method]
		if type(Function) == "function" and pcall(Function, Element, Value) then
			return
		end
	end
end

local function ApplyVisualPreset(Name)
	local Colors = PresetColors[Name]
	if not Colors then
		return
	end
	local Main = Colors[1]
	local Second = Colors[2]

	Settings.TracerColor = Main
	Settings.TracerColor2 = Second
	Settings.HitmarkerColor = Main
	Settings.GrenadeColor = Main
	Settings.GrenadeLandingColor = Second
	Settings.SpectatorColor = Main
	SpecLine.BackgroundColor3 = Main

	SetElementValue(PresetTargets.TracerColor, Main)
	SetElementValue(PresetTargets.TracerColor2, Second)
	SetElementValue(PresetTargets.HitmarkerColor, Main)
	SetElementValue(PresetTargets.GrenadeColor, Main)
	SetElementValue(PresetTargets.GrenadeLandingColor, Second)
	SetElementValue(PresetTargets.SpectatorColor, Main)
end

local PresetSection = VisualTabs.HUD:Section("Presets", "Right")
PresetSection:Dropdown("Color Preset", {
	Options = PresetNames,
	Default = "Purple",
	Flag = "visual_preset",
	Callback = function(Value)
		SelectedPreset = Value
	end,
})
PresetSection:Button("Apply preset", function()
	ApplyVisualPreset(SelectedPreset)
	Library:Notify("Preset applied: " .. SelectedPreset, 1.5)
end)
PresetTargets.Exzra.ColorNames = PresetNames
PresetTargets.Exzra.ApplyColor = ApplyVisualPreset

do
	local WorldOrder = {
		"visual_worldcolor_tint",
		"visual_worldcolor_saturation",
		"visual_worldcolor_brightness",
		"visual_worldcolor_contrast",
		"visual_worldcolor_ambient_color",
		"visual_worldcolor_ambient",
		"visual_worldcolor",
		"visual_fog_color",
		"visual_fog_start",
		"visual_fog_end",
		"visual_nofog",
		"visual_fog",
		"sky_preset",
		"sky_celestial",
		"sky_stars",
		"sky_rotation",
		"sky_enabled",
		"weather_type",
		"weather_amount",
		"weather_wind",
		"weather_lightning",
		"weather_enabled",
	}

	local WorldDefaults = {
		visual_worldcolor = false,
		visual_worldcolor_tint = Color3.fromRGB(255, 255, 255),
		visual_worldcolor_saturation = 0,
		visual_worldcolor_brightness = 0,
		visual_worldcolor_contrast = 0,
		visual_worldcolor_ambient = false,
		visual_worldcolor_ambient_color = Color3.fromRGB(120, 120, 150),
		visual_fog = false,
		visual_nofog = false,
		visual_fog_color = Color3.fromRGB(180, 180, 200),
		visual_fog_start = 0,
		visual_fog_end = 300,
		sky_enabled = false,
		sky_preset = "Sky 1",
		sky_celestial = false,
		sky_stars = 3000,
		sky_rotation = 0,
		weather_enabled = false,
		weather_type = "Rain",
		weather_amount = 250,
		weather_wind = 10,
		weather_lightning = true,
	}

	local WorldPresets = {
		Default = {},
		Night = {
			visual_worldcolor = true,
			visual_worldcolor_tint = Color3.fromRGB(110, 130, 210),
			visual_worldcolor_saturation = -0.2,
			visual_worldcolor_brightness = -0.15,
			visual_worldcolor_contrast = 0.1,
			visual_worldcolor_ambient = true,
			visual_worldcolor_ambient_color = Color3.fromRGB(40, 50, 90),
			visual_fog = true,
			visual_fog_color = Color3.fromRGB(15, 20, 40),
			visual_fog_start = 0,
			visual_fog_end = 700,
			sky_enabled = true,
			sky_preset = "Night",
			sky_celestial = true,
			sky_stars = 3000,
		},
		Sunset = {
			visual_worldcolor = true,
			visual_worldcolor_tint = Color3.fromRGB(255, 170, 120),
			visual_worldcolor_saturation = 0.3,
			visual_worldcolor_brightness = 0.05,
			visual_worldcolor_contrast = 0.1,
			visual_worldcolor_ambient = true,
			visual_worldcolor_ambient_color = Color3.fromRGB(150, 90, 70),
			visual_fog = true,
			visual_fog_color = Color3.fromRGB(255, 150, 100),
			visual_fog_start = 50,
			visual_fog_end = 1200,
			sky_enabled = true,
			sky_preset = "Sky 2",
			sky_celestial = true,
		},
		Cyber = {
			visual_worldcolor = true,
			visual_worldcolor_tint = Color3.fromRGB(150, 120, 255),
			visual_worldcolor_saturation = 0.5,
			visual_worldcolor_brightness = -0.05,
			visual_worldcolor_contrast = 0.2,
			visual_worldcolor_ambient = true,
			visual_worldcolor_ambient_color = Color3.fromRGB(80, 40, 160),
			visual_fog = true,
			visual_fog_color = Color3.fromRGB(60, 20, 120),
			visual_fog_start = 0,
			visual_fog_end = 800,
			sky_enabled = true,
			sky_preset = "Stars",
			sky_celestial = false,
			sky_stars = 5000,
		},
		Foggy = {
			visual_worldcolor = true,
			visual_worldcolor_tint = Color3.fromRGB(200, 205, 215),
			visual_worldcolor_saturation = -0.3,
			visual_worldcolor_contrast = -0.1,
			visual_worldcolor_ambient = true,
			visual_worldcolor_ambient_color = Color3.fromRGB(150, 155, 165),
			visual_fog = true,
			visual_fog_color = Color3.fromRGB(190, 195, 205),
			visual_fog_start = 0,
			visual_fog_end = 200,
			sky_enabled = true,
			sky_preset = "Sky 1",
		},
		Bright = {
			visual_worldcolor = true,
			visual_worldcolor_saturation = 0.2,
			visual_worldcolor_brightness = 0.15,
			visual_worldcolor_contrast = 0.1,
			visual_worldcolor_ambient = true,
			visual_worldcolor_ambient_color = Color3.fromRGB(190, 190, 200),
			visual_nofog = true,
			sky_enabled = true,
			sky_preset = "Sky 1",
		},
		Noir = {
			visual_worldcolor = true,
			visual_worldcolor_saturation = -1,
			visual_worldcolor_brightness = -0.05,
			visual_worldcolor_contrast = 0.3,
		},
		Rainy = {
			visual_worldcolor = true,
			visual_worldcolor_tint = Color3.fromRGB(170, 185, 205),
			visual_worldcolor_saturation = -0.25,
			visual_worldcolor_brightness = -0.08,
			visual_worldcolor_contrast = 0.05,
			visual_worldcolor_ambient = true,
			visual_worldcolor_ambient_color = Color3.fromRGB(95, 105, 125),
			visual_fog = true,
			visual_fog_color = Color3.fromRGB(120, 130, 145),
			visual_fog_start = 0,
			visual_fog_end = 500,
			weather_enabled = true,
			weather_type = "Rain",
			weather_amount = 300,
			weather_wind = 10,
		},
		Storm = {
			visual_worldcolor = true,
			visual_worldcolor_tint = Color3.fromRGB(120, 135, 165),
			visual_worldcolor_saturation = -0.35,
			visual_worldcolor_brightness = -0.18,
			visual_worldcolor_contrast = 0.15,
			visual_worldcolor_ambient = true,
			visual_worldcolor_ambient_color = Color3.fromRGB(55, 62, 80),
			visual_fog = true,
			visual_fog_color = Color3.fromRGB(60, 68, 85),
			visual_fog_start = 0,
			visual_fog_end = 350,
			weather_enabled = true,
			weather_type = "Storm",
			weather_amount = 250,
			weather_wind = 25,
			weather_lightning = true,
		},
		Snowy = {
			visual_worldcolor = true,
			visual_worldcolor_tint = Color3.fromRGB(225, 235, 255),
			visual_worldcolor_saturation = -0.15,
			visual_worldcolor_brightness = 0.08,
			visual_worldcolor_ambient = true,
			visual_worldcolor_ambient_color = Color3.fromRGB(170, 180, 200),
			visual_fog = true,
			visual_fog_color = Color3.fromRGB(210, 220, 235),
			visual_fog_start = 0,
			visual_fog_end = 600,
			weather_enabled = true,
			weather_type = "Snow",
			weather_amount = 280,
			weather_wind = 6,
		},
		Blizzard = {
			visual_worldcolor = true,
			visual_worldcolor_tint = Color3.fromRGB(215, 225, 245),
			visual_worldcolor_saturation = -0.3,
			visual_worldcolor_brightness = 0.05,
			visual_worldcolor_contrast = -0.05,
			visual_worldcolor_ambient = true,
			visual_worldcolor_ambient_color = Color3.fromRGB(175, 185, 205),
			visual_fog = true,
			visual_fog_color = Color3.fromRGB(200, 210, 225),
			visual_fog_start = 0,
			visual_fog_end = 120,
			weather_enabled = true,
			weather_type = "Blizzard",
			weather_amount = 240,
			weather_wind = 25,
		},
		Sakura = {
			visual_worldcolor = true,
			visual_worldcolor_tint = Color3.fromRGB(255, 215, 225),
			visual_worldcolor_saturation = 0.15,
			visual_worldcolor_brightness = 0.05,
			visual_worldcolor_ambient = true,
			visual_worldcolor_ambient_color = Color3.fromRGB(200, 160, 170),
			visual_fog = true,
			visual_fog_color = Color3.fromRGB(255, 215, 225),
			visual_fog_start = 0,
			visual_fog_end = 700,
			weather_enabled = true,
			weather_type = "Sakura",
			weather_amount = 220,
			weather_wind = 8,
		},
		Ashfall = {
			visual_worldcolor = true,
			visual_worldcolor_tint = Color3.fromRGB(200, 150, 130),
			visual_worldcolor_saturation = -0.2,
			visual_worldcolor_brightness = -0.1,
			visual_worldcolor_contrast = 0.05,
			visual_worldcolor_ambient = true,
			visual_worldcolor_ambient_color = Color3.fromRGB(110, 80, 75),
			visual_fog = true,
			visual_fog_color = Color3.fromRGB(90, 70, 65),
			visual_fog_start = 0,
			visual_fog_end = 260,
			weather_enabled = true,
			weather_type = "Ash",
			weather_amount = 260,
			weather_wind = 10,
		},
	}

	local WorldNames = { "Default", "Night", "Sunset", "Cyber", "Foggy", "Bright", "Noir", "Rainy", "Storm", "Snowy", "Blizzard", "Ashfall", "Sakura" }
	local SelectedWorld = "Night"

	local function ApplyWorldPreset(Name)
		local Preset = WorldPresets[Name]
		local Registry = Library.Options
		if not Preset or type(Registry) ~= "table" then
			return
		end
		for _, Flag in ipairs(WorldOrder) do
			local Value = Preset[Flag]
			if Value == nil then
				Value = WorldDefaults[Flag]
			end
			SetElementValue(Registry[Flag], Value)
		end
	end

	PresetTargets.Exzra.WorldNames = WorldNames
	PresetTargets.Exzra.ApplyWorld = ApplyWorldPreset

	PresetSection:Dropdown("World Preset", {
		Options = WorldNames,
		Default = "Night",
		Flag = "visual_world_preset",
		Callback = function(Value)
			SelectedWorld = Value
		end,
	})
	PresetSection:Button("Apply world preset", function()
		ApplyWorldPreset(SelectedWorld)
		Library:Notify("World preset applied: " .. SelectedWorld, 1.5)
	end)
end

local TargetHudSection = VisualTabs.HUD:Section("Target HUD", "Left")
TargetHudSection:Toggle("Enable", {
	Flag = "visual_targethud",
	Callback = function(Value)
		Settings.TargetHud = Value
	end,
})
TargetHudSection:Slider("Horizontal", {
	Min = 0,
	Max = 100,
	Default = 50,
	Suffix = "%",
	Flag = "visual_targethud_x",
	Callback = function(Value)
		Settings.TargetHudX = Value
	end,
})
TargetHudSection:Slider("Vertical", {
	Min = 0,
	Max = 95,
	Default = 60,
	Suffix = "%",
	Flag = "visual_targethud_y",
	Callback = function(Value)
		Settings.TargetHudY = Value
	end,
})

local BombTimerSection = VisualTabs.HUD:Section("Bomb Timer", "Right")
BombTimerSection:Toggle("Enable", {
	Flag = "visual_bombtimer",
	Callback = function(Value)
		Settings.BombTimer = Value
	end,
})
BombTimerSection:Slider("Horizontal", {
	Min = 0,
	Max = 100,
	Default = 50,
	Suffix = "%",
	Flag = "visual_bombtimer_x",
	Callback = function(Value)
		Settings.BombTimerX = Value
	end,
})
BombTimerSection:Slider("Vertical", {
	Min = 0,
	Max = 95,
	Default = 8,
	Suffix = "%",
	Flag = "visual_bombtimer_y",
	Callback = function(Value)
		Settings.BombTimerY = Value
	end,
})

local WorldColorSection = VisualTabs.World:Section("World Color", "Left")
WorldColorSection:Toggle("Enable", {
	Flag = "visual_worldcolor",
	Callback = function(Value)
		Settings.WorldColor = Value
	end,
})
WorldColorSection:Colorpicker("Tint", Color3.fromRGB(255, 255, 255), {
	Flag = "visual_worldcolor_tint",
	Callback = function(Value)
		Settings.WorldTint = Value
	end,
})
WorldColorSection:Slider("Saturation", {
	Min = -1,
	Max = 1,
	Default = 0,
	Increment = 0.05,
	Flag = "visual_worldcolor_saturation",
	Callback = function(Value)
		Settings.WorldSaturation = Value
	end,
})
WorldColorSection:Slider("Brightness", {
	Min = -0.5,
	Max = 0.5,
	Default = 0,
	Increment = 0.05,
	Flag = "visual_worldcolor_brightness",
	Callback = function(Value)
		Settings.WorldBrightness = Value
	end,
})
WorldColorSection:Slider("Contrast", {
	Min = -0.5,
	Max = 0.5,
	Default = 0,
	Increment = 0.05,
	Flag = "visual_worldcolor_contrast",
	Callback = function(Value)
		Settings.WorldContrast = Value
	end,
})
WorldColorSection:Toggle("Ambient", {
	Flag = "visual_worldcolor_ambient",
	Callback = function(Value)
		Settings.WorldAmbient = Value
	end,
})
WorldColorSection:Colorpicker("Ambient Color", Color3.fromRGB(120, 120, 150), {
	Flag = "visual_worldcolor_ambient_color",
	Callback = function(Value)
		Settings.WorldAmbientColor = Value
	end,
})

local FogSection = VisualTabs.World:Section("Fog", "Right")
FogSection:Toggle("Enable", {
	Flag = "visual_fog",
	Callback = function(Value)
		Settings.FogEnabled = Value
	end,
})
FogSection:Toggle("Remove Fog", {
	Flag = "visual_nofog",
	Callback = function(Value)
		Settings.NoFog = Value
	end,
})
FogSection:Colorpicker("Fog Color", Color3.fromRGB(180, 180, 200), {
	Flag = "visual_fog_color",
	Callback = function(Value)
		Settings.FogTint = Value
	end,
})
FogSection:Slider("Start", {
	Min = 0,
	Max = 2000,
	Default = 0,
	Suffix = " studs",
	Flag = "visual_fog_start",
	Callback = function(Value)
		Settings.FogNear = Value
	end,
})
FogSection:Slider("End", {
	Min = 50,
	Max = 5000,
	Default = 300,
	Suffix = " studs",
	Flag = "visual_fog_end",
	Callback = function(Value)
		Settings.FogFar = Value
	end,
})

local WeatherSection = VisualTabs.World:Section("Weather", "Left")
WeatherSection:Toggle("Enable", {
	Flag = "weather_enabled",
	Callback = function(Value)
		Settings.WeatherEnabled = Value
	end,
})
WeatherSection:Dropdown("Type", {
	Options = { "Rain", "Storm", "Snow", "Blizzard", "Ash", "Sakura" },
	Default = "Rain",
	Flag = "weather_type",
	Callback = function(Value)
		Settings.WeatherType = Value
		WeatherVisuals.Dirty = true
	end,
})
WeatherSection:Slider("Amount", {
	Min = 50,
	Max = 400,
	Default = 250,
	Increment = 10,
	Flag = "weather_amount",
	Callback = function(Value)
		Settings.WeatherAmount = Value
	end,
})
WeatherSection:Slider("Wind Speed", {
	Min = 0,
	Max = 60,
	Default = 10,
	Increment = 1,
	Flag = "weather_wind",
	Callback = function(Value)
		Settings.WeatherWind = Value
	end,
})
WeatherSection:Slider("Wind Direction", {
	Min = 0,
	Max = 360,
	Default = 45,
	Increment = 15,
	Suffix = " deg",
	Flag = "weather_wind_angle",
	Callback = function(Value)
		Settings.WeatherWindAngle = Value
	end,
})
WeatherSection:Toggle("Lightning (Storm)", {
	Default = true,
	Flag = "weather_lightning",
	Callback = function(Value)
		Settings.WeatherLightning = Value
	end,
})

local WeatherStyle = VisualTabs.World:Section("Weather Style", "Right")
WeatherStyle:Slider("Fall Speed", {
	Min = 0.5,
	Max = 2.5,
	Default = 1,
	Increment = 0.1,
	Suffix = "x",
	Flag = "weather_speed",
	Callback = function(Value)
		Settings.WeatherSpeed = Value
	end,
})
WeatherStyle:Slider("Size", {
	Min = 0.5,
	Max = 3,
	Default = 1,
	Increment = 0.1,
	Suffix = "x",
	Flag = "weather_size",
	Callback = function(Value)
		Settings.WeatherSize = Value
		WeatherVisuals.Dirty = true
	end,
})
WeatherStyle:Slider("Transparency", {
	Min = 0,
	Max = 0.8,
	Default = 0,
	Increment = 0.05,
	Flag = "weather_transparency",
	Callback = function(Value)
		Settings.WeatherTransparency = Value
		WeatherVisuals.Dirty = true
	end,
})
WeatherStyle:Slider("Range", {
	Min = 30,
	Max = 120,
	Default = 70,
	Increment = 5,
	Suffix = " studs",
	Flag = "weather_range",
	Callback = function(Value)
		Settings.WeatherRange = Value
	end,
})
WeatherStyle:Toggle("Custom Color", {
	Flag = "weather_use_color",
	Callback = function(Value)
		Settings.WeatherUseColor = Value
		WeatherVisuals.Dirty = true
	end,
})
WeatherStyle:Colorpicker("Color", Color3.fromRGB(190, 210, 255), {
	Flag = "weather_color",
	Callback = function(Value)
		Settings.WeatherColor = Value
		WeatherVisuals.Dirty = true
	end,
})

local ScopeSection = VisualTabs.Local:Section("Custom Scope", "Left")
ScopeSection:Toggle("Remove Scope Overlay", {
	Flag = "scope_remove_overlay",
	Callback = function(Value)
		Settings.ScopeRemoveOverlay = Value
	end,
})
ScopeSection:Toggle("Custom Scope", {
	Flag = "scope_custom",
	Callback = function(Value)
		Settings.CustomScope = Value
	end,
})
ScopeSection:Colorpicker("Color", Color3.fromRGB(255, 255, 255), {
	Flag = "scope_color",
	Callback = function(Value)
		Settings.ScopeColor = Value
		ApplyScopeStyle()
	end,
})
ScopeSection:Slider("Length", {
	Min = 10,
	Max = 600,
	Default = 120,
	Suffix = " px",
	Flag = "scope_length",
	Callback = function(Value)
		Settings.ScopeLength = Value
		ApplyScopeStyle()
	end,
})
ScopeSection:Slider("Gap", {
	Min = 0,
	Max = 100,
	Default = 8,
	Suffix = " px",
	Flag = "scope_gap",
	Callback = function(Value)
		Settings.ScopeGap = Value
		ApplyScopeStyle()
	end,
})
ScopeSection:Slider("Thickness", {
	Min = 1,
	Max = 6,
	Default = 1,
	Suffix = " px",
	Flag = "scope_thickness",
	Callback = function(Value)
		Settings.ScopeThickness = Value
		ApplyScopeStyle()
	end,
})
ScopeSection:Toggle("Fade", {
	Default = true,
	Flag = "scope_fade",
	Callback = function(Value)
		Settings.ScopeFade = Value
		ApplyScopeStyle()
	end,
})
ScopeSection:Toggle("Center Dot", {
	Flag = "scope_dot",
	Callback = function(Value)
		Settings.ScopeDot = Value
		ApplyScopeStyle()
	end,
})
ScopeSection:Slider("Dot Size", {
	Min = 1,
	Max = 8,
	Default = 2,
	Suffix = " px",
	Flag = "scope_dot_size",
	Callback = function(Value)
		Settings.ScopeDotSize = Value
		ApplyScopeStyle()
	end,
})

local Skin = Window:Tab("Skin", "shirt")
pcall(function()
	Skin:BloxStrikeChanger()
end)

local Misc = Window:Tab("Misc", "users")
local Spectator = Misc:Section("Spectator List", "Left")
Spectator:Toggle("Enable", {
	Flag = "misc_spectator_list",
	Callback = function(Value)
		Settings.SpectatorList = Value
		RenderSpectators()
	end,
})
Spectator:Toggle("Hide When Empty", {
	Default = true,
	Flag = "misc_spectator_hide_empty",
	Callback = function(Value)
		Settings.SpectatorHideEmpty = Value
		RenderSpectators()
	end,
})
PresetTargets.SpectatorColor = Spectator:Colorpicker("Accent", Color3.fromRGB(170, 80, 255), {
	Flag = "misc_spectator_color",
	Callback = function(Value)
		Settings.SpectatorColor = Value
		SpecLine.BackgroundColor3 = Value
	end,
})

local SpectatorPosition = Misc:Section("Position", "Right")
SpectatorPosition:Slider("Horizontal", {
	Min = 0,
	Max = 100,
	Default = 98,
	Suffix = "%",
	Flag = "misc_spectator_x",
	Callback = function(Value)
		Settings.SpectatorX = Value
		ApplySpectatorPosition()
	end,
})
SpectatorPosition:Slider("Vertical", {
	Min = 0,
	Max = 95,
	Default = 35,
	Suffix = "%",
	Flag = "misc_spectator_y",
	Callback = function(Value)
		Settings.SpectatorY = Value
		ApplySpectatorPosition()
	end,
})

do
	local MorphSection = Misc:Section("Morph", "Left")
	MorphSection:Toggle("Enable", {
		Flag = "misc_morph",
		Callback = function(Value)
			Settings.Morph = Value
			if not Value then
				MorphApi.Detach()
			end
		end,
	})
	MorphSection:Dropdown("Character", {
		Options = MorphApi.Names,
		Default = MorphApi.Names[1],
		Flag = "misc_morph_character",
		Callback = function(Value)
			Settings.MorphName = Value
		end,
	})
end

PresetTargets.ExzraTab = Window:Tab("Exzra", "palette")
local Setting = Window:Tab("Setting", "settings")
local Menu = Setting:Section("Menu", "Left")
Menu:Dropdown("Notification position", {
	Options = Library.NotifyPositions,
	Default = "Top Center",
	Flag = "notify_position",
	Callback = function(Value)
		Library:SetNotifyPosition(Value)
	end,
})
Menu:Button("Test notification", function()
	Library:Notify("Zero.gg loaded", 2)
end)
Menu:Button("Unload menu", function()
	Cleanup()
	Library:Unload()
end)
do
	local Defaults = {
		ragebot_enabled = false,
		ragebot_autoscope = false,
		ragebot_wallcheck = false,
		ragebot_wallbang_check = false,
		ragebot_wallbang_indicator = false,
		ragebot_status = false,
		ragebot_target_mode = "Nearest",
		ragebot_show_fov = false,
		silentaim_enabled = false,
		silentaim_wallcheck = false,
		silentaim_target_mode = "Nearest",
		silentaim_show_fov = false,
		silentaim_fov_size = 150,
		silentaim_fov_snapline = false,
		antiaim_enabled = false,
		antiaim_mode = "Jitter",
		antiaim_yaw_offset = 180,
		misc_morph = false,
		misc_morph_character = "Tung Tung Sahur",
		antiaim_jitter_range = 45,
		gun_norecoil = false,
		gun_nospread = false,
		gun_instantreload = false,
		gun_firerate = false,
		gun_firerate_multiplier = 2,
		gun_autoreload = false,
		gun_autoreload_percent = 0,
		player_bhop = false,
		player_autojump = false,
		player_autostrafe = false,
		player_autopeek = false,
		player_autopeek_delay = 0.05,
		player_autopeek_distance = 30,
		visual_hitsound = false,
		hitmarker_enabled = false,
		visual_hitnotify = false,
		tracer_enabled = false,
		visual_targethud = false,
		visual_bombtimer = false,
	}

	local ConfigPresets = {
		Legit = {
			silentaim_enabled = true,
			silentaim_wallcheck = true,
			silentaim_target_mode = "FOV",
			silentaim_show_fov = true,
			silentaim_fov_size = 90,
			gun_norecoil = true,
			visual_hitsound = true,
			hitmarker_enabled = true,
			visual_targethud = true,
			visual_bombtimer = true,
		},
		Rage = {
			ragebot_enabled = true,
			ragebot_autoscope = true,
			ragebot_target_mode = "Nearest",
			antiaim_enabled = true,
			antiaim_mode = "Jitter",
			gun_norecoil = true,
			gun_nospread = true,
			gun_instantreload = true,
			player_bhop = true,
			player_autostrafe = true,
			visual_hitsound = true,
			hitmarker_enabled = true,
			visual_hitnotify = true,
			tracer_enabled = true,
			visual_targethud = true,
			visual_bombtimer = true,
		},
		Reset = {},
	}

	local function ApplyConfigPreset(Name)
		local Preset = ConfigPresets[Name]
		local Registry = Library.Options
		if not Preset or type(Registry) ~= "table" then
			return
		end
		for Flag, Value in pairs(Defaults) do
			if Preset[Flag] ~= nil then
				Value = Preset[Flag]
			end
			SetElementValue(Registry[Flag], Value)
		end
		Library:Notify("Preset applied: " .. Name, 1.5)
	end

	PresetTargets.Exzra.ConfigNames = { "Legit", "Rage", "Reset" }
	PresetTargets.Exzra.ApplyConfig = ApplyConfigPreset

	local PresetsSection = Setting:Section("Config Presets", "Left")
	PresetsSection:Button("Legit", function()
		ApplyConfigPreset("Legit")
	end)
	PresetsSection:Button("Rage", function()
		ApplyConfigPreset("Rage")
	end)
	PresetsSection:Button("Reset", function()
		ApplyConfigPreset("Reset")
	end)
end

do
	local Api = PresetTargets.Exzra
	local Exzra = PresetTargets.ExzraTab

	local function BuildList(Section, Names, Apply, Label)
		for _, Name in ipairs(Names) do
			Section:Button(Name, function()
				Apply(Name)
				Library:Notify(Label .. ": " .. Name, 1.5)
			end)
		end
	end

	BuildList(Exzra:Section("Config Presets", "Left"), Api.ConfigNames, Api.ApplyConfig, "Config preset applied")
	BuildList(Exzra:Section("Color Presets", "Left"), Api.ColorNames, Api.ApplyColor, "Color preset applied")
	BuildList(Exzra:Section("Viewmodel Presets", "Left"), Api.ViewmodelNames, Api.ApplyViewmodel, "Viewmodel preset applied")
	BuildList(Exzra:Section("Viewmodel Look Presets", "Right"), Api.LookNames, Api.ApplyLook, "Look applied")
	BuildList(Exzra:Section("World Presets", "Right"), Api.WorldNames, Api.ApplyWorld, "World preset applied")

	local function ApplySkyPreset(Name)
		Settings.SkyChanger = true
		Settings.SkyName = Name
		local Registry = Library.Options
		if type(Registry) == "table" then
			SetElementValue(Registry.sky_enabled, true)
			SetElementValue(Registry.sky_preset, Name)
		end
		ApplySky()
	end

	BuildList(Exzra:Section("Sky Presets", "Right"), SkyNames, ApplySkyPreset, "Sky preset applied")
end

Setting:ConfigManager("Right")

Library:SetNotifyPosition("Top Center")
Library:Watermark("Zero.gg | BloxStrike")
Library:Autoload()
end

BuildMenu()
