getgenv().beanzDebug = function(...)
	local parts = table.pack(...)

	for i = 1, parts.n do
		parts[i] = tostring(parts[i])
	end

	print("[Debug] " .. table.concat(parts, " "))
end

if getgenv().BeanzAutorobLoaded then
	warn("Beanzz Autorob already running.")
	return
end

getgenv().BeanzAutorobLoaded = true
getgenv().BeanzWindowCreated = nil
getgenv().BeanzWaitLogged = nil
beanzDebug("script started")
local request_ = request or http_request or syn and syn.request
local request_2

if request_ then
	request_2 = request_
else
	request_2 = fluxus and fluxus.request
end

local str = gethwid and gethwid()

if not str then
	str = tostring(game:GetService("RbxAnalyticsService"):GetClientId())
end

local str2 = str or "unknown"
local localPlayer = game:GetService("Players").LocalPlayer
local v = request_2 and script_key
beanzDebug("request function:", request_2 ~= nil, "| script_key set:", script_key ~= nil)
local flag = false
local str3 = "Key verification failed. Make sure your loadstring is up to date."

if v then
	local ok, result = pcall(function()
		return request_2({
			Url = "https://api.beanzz.wtf/api/vip/verify",
			Method = "POST",
			Headers = { ["Content-Type"] = "application/json" },
			Body = game:GetService("HttpService"):JSONEncode({ key = script_key, hwid = tostring(str2), robloxUserId = localPlayer and localPlayer.UserId or nil }),
		})
	end)

	if ok and result and result.StatusCode == 200 then
		flag = true
	elseif ok and result and result.Body then
		local ok2, result2 = pcall(function()
			return game:GetService("HttpService"):JSONDecode(result.Body)
		end)

		local error = ok2 and result2 and result2.error or nil

		if error == "blacklisted" then
			ok2 = ok2 and result2 and result2.reason
			str3 = "You have been blacklisted." .. (ok2 and "\nReason: " .. ok2 or "")
		elseif error == "revoked" then
			str3 = "Your key has been revoked."
		elseif error == "expired" then
			str3 = "Your VIP has expired. Redeem a new key to continue."
		elseif error == "hwid_mismatch" then
			str3 = "This key is locked to another device.\nUse Reset HWID in the VIP panel, then run the script again."
		elseif error == "rate_limited" then
			str3 = "Too many attempts. Wait a minute and try again."
		end
	end
end

beanzDebug("key check passed:", flag, flag and "" or str3)

if not flag then
	getgenv().BeanzAutorobLoaded = nil

	if localPlayer then
		localPlayer:Kick(str3)
	end

	return
end

repeat
	task.wait(0.5)
until game:IsLoaded()

local Players = game:GetService("Players")

repeat
	task.wait(0.5)
until Players.LocalPlayer

repeat
	task.wait(0.5)
until Players.LocalPlayer.Character

task.wait(2)
beanzDebug("game loaded, character ready")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")
local Players2 = game:GetService("Players")
local TeleportService = game:GetService("TeleportService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
game:GetService("UserInputService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local HttpService = game:GetService("HttpService")
local localPlayer2 = Players2.LocalPlayer
local v2 = localPlayer2

local function findRemoteFolder()
	local n = 0
	local v3 = nil

	for _, child in pairs(ReplicatedStorage:GetChildren()) do
		if child:IsA("Folder") and #child:GetChildren() > 0 and child:GetChildren()[1]:IsA("RemoteEvent") then
			local n2 = #child:GetChildren()

			if n < n2 then
				n = n2
				v3 = child
			end
		end
	end

	return v3
end

local function getConstants(s11)
	if not s11 or type(s11) ~= "function" and type(s11) ~= "proto" then
		return {}
	end
	local ok, result = pcall(debug.getconstants, s11)
	return ok and result or {}
end

local function getProtos(s15)
	if not s15 or type(s15) ~= "function" then
		return {}
	end
	local ok, result = pcall(debug.getprotos, s15)
	return ok and result or {}
end

local function scanRemotes()
	local tbl = {
		VehicleLock = nil,
		Interactable = nil,
		BuyItem = nil,
		SellItem = nil,
		EquipItem = nil,
		Detonate = nil,
		PlaceBomb = nil,
		MoneyCode = nil,
		ItemCode = nil,
		RemoteFolder = nil,
	}

	local v3 = findRemoteFolder()
	tbl.RemoteFolder = v3 and v3.Name or nil
	local v4 = next
	local v5, v6 = getgc(true)

	for _, v7 in v4, v5, v6 do
		if type(v7) == "table" then
			if not tbl.VehicleLock and rawget(v7, "onLockInput") and rawget(v7, "onLockEventServer") then
				for _, v8 in pairs(getConstants(v7.onLockInput)) do
					if type(v8) == "string" and v8:match("^%w+-%w+-%w+-%w+-%w+$") then
						tbl.VehicleLock = v8
						break
					end
				end
			end

			if not tbl.Interactable and rawget(v7, "Interactable") and type(rawget(v7, "Interactable")) == "table" then
				for _, v8 in pairs(getConstants(v7.Interactable.interact)) do
					if type(v8) == "string" and v8:match("^%w+-%w+-%w+-%w+-%w+$") then
						tbl.Interactable = v8
						break
					end
				end
			end

			if not tbl.EquipItem and rawget(v7, "equipTool") and rawget(v7, "unequipTool") then
				for _, v8 in pairs(getConstants(v7.equipTool)) do
					if type(v8) == "string" and v8:match("^%w+-%w+-%w+-%w+-%w+$") then
						tbl.EquipItem = v8
						break
					end
				end
			end

			if not tbl.Detonate and rawget(v7, "detonateBombs") and rawget(v7, "onInventoryOpenInput") then
				for _, v8 in pairs(getConstants(v7.detonateBombs)) do
					if type(v8) == "string" and v8:match("^%w+-%w+-%w+-%w+-%w+$") then
						tbl.Detonate = v8
						break
					end
				end
			end

			if not tbl.PlaceBomb and rawget(v7, "onThrowInput") and rawget(v7, "onThrowServer") then
				for _, v8 in pairs(getConstants(v7.onStart)) do
					if type(v8) == "string" and v8:match("^%w+-%w+-%w+-%w+-%w+$") then
						tbl.PlaceBomb = v8
						break
					end
				end
			end
		end

		if type(v7) == "function" and islclosure(v7) then
			local v8 = getConstants(v7)
			local flag2 = false

			for _, v9 in pairs(v8) do
				if type(v9) == "string" and v9 == "crimeBossBuyMultiplier" then
					flag2 = true
					break
				end
			end

			if flag2 then
				local v9 = getProtos(v7)
				local flag3 = false

				for _, v10 in pairs(v9) do
					local v11 = getConstants(v10)
					local flag4 = false
					local flag5 = false
					local flag6 = false
					local v12 = nil

					for _, v13 in pairs(v11) do
						if type(v13) == "string" then
							if v13 == "name" then
								flag4 = true
							end

							if v13 == "showItemStoreMenu" then
								flag5 = true
							end

							if v13 == "gamepassRequired" then
								flag6 = true
							end

							if v13:match("^%w+-%w+-%w+-%w+-%w+$") then
								v12 = v13
							end
						end
					end

					if flag4 and flag5 and v12 then
						if flag6 then
							tbl.BuyItem = v12
						elseif not flag3 then
							tbl.SellItem = v12
							flag3 = true
						end
					end
				end
			end
		end
	end

	pcall(function()
		local reflect = require(ReplicatedStorage.Code.rbxts_include.node_modules["@flamework"].core.out).Reflect

		local function hasAllRemotes(n)
			local v7 = next
			local v8, v9 = getgc(true)

			for _, v10 in v7, v8, v9 do
				if type(v10) == "table" then
					local v11 = nil

					pcall(function()
						local v12 = getmetatable(v10)
						if not v12 then
							return
						end
						local value = rawget(v12, "__tostring")
						if not value then
							return
						end

						if value(v10) == n then
							v11 = reflect.getMetadata(v10, "identifier")
						end
					end)

					if v11 then
						return v11
					end
				end
			end

			return nil
		end

		tbl.MoneyCode = hasAllRemotes("MoneyCollectInteractable")
		tbl.ItemCode = hasAllRemotes("ItemCollectInteractable")
	end)

	return tbl
end

local v3 = nil

local function hasAllRemotes(tbl)
	return tbl and tbl.Interactable and tbl.SellItem and tbl.BuyItem and tbl.EquipItem and tbl.Detonate and tbl.PlaceBomb and tbl.VehicleLock and tbl.MoneyCode and tbl.ItemCode
end

local function fetchRemoteFallback()
	local v4

	pcall(function()
		local request_3 = request or http_request or syn and syn.request or fluxus and fluxus.request
		if not request_3 then
			return
		end

		local v5 = request_3({
			Url = "https://api.beanzz.wtf/AutorobEvents.lua",
			Method = "GET",
			Headers = { ["x-api-key"] = "beanzz-secret-key-2024" },
		})

		if v5 and v5.StatusCode == 200 and v5.Body then
			local chunk = loadstring(v5.Body)

			if chunk then
				local ok, result = pcall(chunk)

				if ok and type(result) == "table" then
					v4 = result
				end
			end
		end
	end)

	return v4
end

v3 = scanRemotes()

v3 = v3 or scanRemotes()

if not hasAllRemotes(v3) then
	local v4 = fetchRemoteFallback()

	if v4 then
		for k, v5 in pairs(v4) do
			if v3[k] ~= nil then
				continue
			end
			v3[k] = v5
		end
	end
end

for key, value in pairs(v3) do
	beanzDebug("remote data:", key, "=", value)
end

for _, key in ipairs({ "Interactable", "SellItem", "BuyItem", "EquipItem", "Detonate", "PlaceBomb", "VehicleLock", "MoneyCode", "ItemCode" }) do
	if v3[key] == nil then
		warn("[Debug] missing remote data: " .. key)
	end
end

if not v3.RemoteFolder then
	local v4 = findRemoteFolder()
	v3.RemoteFolder = v4 and v4.Name or "shared/modules/globalNetworking@GlobalEvents"
end

local v4 = ReplicatedStorage:FindFirstChild(v3.RemoteFolder) or ReplicatedStorage:WaitForChild(v3.RemoteFolder, 10)
local tbl = {}
tbl.rob = v3.Interactable and (v4:FindFirstChild(v3.Interactable) or v4:WaitForChild(v3.Interactable, 5))
tbl.sell = v3.SellItem and (v4:FindFirstChild(v3.SellItem) or v4:WaitForChild(v3.SellItem, 5))
tbl.equip = v3.EquipItem and (v4:FindFirstChild(v3.EquipItem) or v4:WaitForChild(v3.EquipItem, 5))
tbl.buy = v3.BuyItem and (v4:FindFirstChild(v3.BuyItem) or v4:WaitForChild(v3.BuyItem, 5))
tbl.bomb = v3.Detonate and (v4:FindFirstChild(v3.Detonate) or v4:WaitForChild(v3.Detonate, 5))
local tbl2 = {}

for _, v5 in ipairs({ "rob", "sell", "equip", "buy", "bomb" }) do
	if not tbl[v5] then
		table.insert(tbl2, v5)
	end
end

if #tbl2 > 0 then
	warn("[Beanzz] Missing remotes: " .. table.concat(tbl2, ", ") .. " - your executor is probably missing getgc/debug.getprotos. Use a supported executor.")
end

for key, value in pairs(tbl) do
	beanzDebug("remote instance:", key, "=", value:GetFullName())
end

local tbl3 = { money = v3.MoneyCode, items = v3.ItemCode }

local function fireRob(s33, s34, s35)
	local rob = tbl.rob
	if not rob or not s33 or not s34 then
		return
	end

	pcall(function()
		rob:FireServer(s33, s34, s35)
	end)
end

Config = {
	range = 200,
	proximityPromptTime = 2.5,
	vehicleSpeed = 175,
	playerSpeed = 100,
	policeCheckRange = 30,
	lowHealthThreshold = 35,
	healthThresholdEnabled = true,
	healthThresholdValue = 50,
	fastPlayerTeleport = true,
	fastCarTeleport = false,
	detectModerator = false,
	webhookUrl = "",
	invisWhileRobbing = false,
	smartAutorob = true,
	smartRobCheck = true,
	detonateItem = "Bomb",
}

local n = 0.35
local n2 = 0.05

local function smartWait(s37)
	if Config.smartAutorob then
		local n3 = s37 * n

		if n3 < n2 then
			n3 = 0.05
		end

		return task.wait(n3)
	end

	return task.wait(s37)
end

local State = {
	autorobToggle = true,
	autoSellToggle = true,
	collected = {},
	teleportActive = false,
	isSpecialTeleport = false,
	isRobbing = false,
	emergencyHealthCheck = false,
	moderatorDetected = false,
	robbedBank = false,
	robbedClub = false,
	robbedJeweler = false,
	desyncFailed = false,
	cuffHandling = false,
	lastExpectedPos = nil,
	escapeRoute = nil,
}

local InvisState = { currentTrack = nil, sinkConnection = nil, updateSinkPos = nil, isActive = false }
local character = localPlayer2.Character or localPlayer2.CharacterAdded:Wait()
local humanoidRootPart = character:WaitForChild("HumanoidRootPart")

local Locations = {
	start = Vector3.new(-1370.9724, 5.499999, 3127.1545),
	club = {
		carDrop = Vector3.new(-1854.8877, 5.1775613, 3030.0676),
		walkStand = Vector3.new(-1842.3079, 5.427547, 3011.9165),
		walkA = Vector3.new(-1842.6078, 5.4275475, 3011.9995),
		walkB = Vector3.new(-1816.3771, 7.6156063, 3011.9775),
		walkC = Vector3.new(-1791.7294, 11.115605, 3011.924),
		backA = Vector3.new(-1793.5382, 11.115605, 3011.659),
		backB = Vector3.new(-1814.6373, 7.615606, 3011.719),
		bombSpot = Vector3.new(-1744.1, 11.05, 3012.53),
		safe = Vector3.new(-1743.43, 11.124999, 3049.9663),
		tresor = Vector3.new(-1744.0951, 11.0985, 3013.8733),
	},
	bank = {
		carDrop = Vector3.new(-1165.4564, 5.427608, 3197.7249),
		walk1 = Vector3.new(-1168.2601, 7.677606, 3178.27),
		walk1b = Vector3.new(-1168.2358, 7.677606, 3146.8755),
		walk2 = Vector3.new(-1186.6599, 7.6904063, 3115.9314),
		walk3 = Vector3.new(-1199.8257, 7.6776066, 3117.956),
		walk4 = Vector3.new(-1199.8738, 7.805601, 3163.657),
		walk5 = Vector3.new(-1242.903, 7.8056016, 3161.6785),
		bombSpot = Vector3.new(-1243.1135, 7.677606, 3143.3013),
		detonatePos = Vector3.new(-1243.0905, 7.805602, 3164.1963),
		collectStart = Vector3.new(-1243.7062, 7.6776066, 3130.854),
		collect1 = Vector3.new(-1250.0215, 7.7235003, 3120.6714),
		doorStand1 = Vector3.new(-1237.203, 7.677606, 3123.9153),
		collect2 = Vector3.new(-1231.2031, 7.8573527, 3123.9934),
		midA = Vector3.new(-1241.5427, 7.677606, 3123.5366),
		doorStand2 = Vector3.new(-1247.3851, 7.677606, 3113.338),
		collect3 = Vector3.new(-1246.5016, 7.677606, 3102.9045),
		midB = Vector3.new(-1245.8584, 7.677606, 3099.2676),
		collect4 = Vector3.new(-1234.2511, 7.677606, 3100.664),
		exit1 = Vector3.new(-1247.1478, 7.677606, 3099.783),
		exit2 = Vector3.new(-1247.6418, 7.677606, 3120.7917),
		exit3 = Vector3.new(-1252.7174, 7.677606, 3128.314),
		exit4 = Vector3.new(-1241.879, 7.677606, 3135.7163),
		exit5 = Vector3.new(-1243.121, 7.805601, 3163.5623),
		exit6 = Vector3.new(-1199.9521, 7.805601, 3163.5186),
		exit7 = Vector3.new(-1200.242, 7.6776056, 3114.7087),
		exit8 = Vector3.new(-1168.6237, 7.805601, 3115.7075),
		exit9 = Vector3.new(-1168.0725, 7.677606, 3143.6172),
		exit10 = Vector3.new(-1168.3634, 7.728807, 3173.7668),
		exit11 = Vector3.new(-1168.4198, 5.427608, 3190.5405),
	},
	jeweler = {
		carDrop = Vector3.new(-397, 5, 3675),
		storageWalk = Vector3.new(-397, 5, 3587),
		toOffice = {
			Vector3.new(-398, 5, 3630),
			Vector3.new(-456, 6, 3630),
			Vector3.new(-449, 5, 3605),
			Vector3.new(-407, 5, 3600),
			Vector3.new(-408, 13, 3616),
			Vector3.new(-442, 13, 3616),
			Vector3.new(-441, 21, 3600),
			Vector3.new(-403, 21, 3584),
			Vector3.new(-401, 21, 3572),
			Vector3.new(-395, 21, 3573),
			Vector3.new(-396, 21, 3554),
			Vector3.new(-439, 21, 3554),
		},
	},
	serverhopPos = Vector3.new(-1461.2367, 5.5730286, 3813.0796),
}

localPlayer2.CharacterAdded:Connect(function(character2)
	character = character2
	humanoidRootPart = character2:WaitForChild("HumanoidRootPart")
end)

local function waitForPlayerData()
	pcall(function()
		repeat
			task.wait()
		until game:IsLoaded()

		local producer = require(game.Players.LocalPlayer.PlayerScripts.Code.producer).producer

		repeat
			task.wait()
		until producer:getState().playerData.isLoaded
	end)
end

local function isStartScreenVisible()
	local flag2 = false

	pcall(function()
		local startScreen = require(game.Players.LocalPlayer.PlayerScripts.Code.producer).producer:getState().startScreen

		if startScreen then
			startScreen = startScreen.showStartScreen == true or startScreen.showTeleportScreen == true
		end

		if startScreen then
			flag2 = true
		end
	end)

	return flag2
end

local function hideStartScreens()
	if not isStartScreenVisible() then
		return true
	end

	for i = 1, 10 do
		pcall(function()
			local producer = require(game.Players.LocalPlayer.PlayerScripts.Code.producer).producer
			producer.hideStartScreen()
			producer.hideTeleportScreen()
		end)

		task.wait(0.2)
		if not isStartScreenVisible() then
			return true
		end
	end

	return not isStartScreenVisible()
end

local LoadingTips = {
	"Did you know? Beanzz is the only keyless script that got all of the VIP features from other scripts for free.",
	"Did you know? Main.lua is completly free.",
	"Did you know? Beanzz got a discord server at discord.gg/beanzhub.",
	"Did you know? When using Beanzz you are completly anonymous as Beanzz doesnt log anything.",
	"Did you know? The bank vault only opens with a bomb or a grenade.",
	"Did you know? The jeweler safes have their code on a sticky note.",
	"Did you know? You can punch the doors inside the bank vault open.",
	"Did you know? Diamonds have to be sold to the smuggler, not the dealer.",
	"Did you know? Autorob sells everything at the dealer automatically.",
	"Did you know? A robbery has a cooldown before it can be robbed again.",
	"Did you know? You keep your stolen money only after you store it.",
	"Did you know? discord.gg/beanzhub has every update first.",
}

local LoadingState = { active = false, conn = nil }
local name = nil

local function findLoadingGui()
	local playerGui = localPlayer2:FindFirstChild("PlayerGui")
	if not playerGui then
		return nil
	end

	if name then
		local v5 = playerGui:FindFirstChild(name)
		if v5 and v5.Enabled then
			return v5
		end
	end

	for _, child in ipairs(playerGui:GetChildren()) do
		if child:IsA("ScreenGui") and child.Enabled then
			local tbl9 = {}
			local flag2 = false

			for _, descendant in ipairs(child:GetDescendants()) do
				if descendant:IsA("TextLabel") then
					table.insert(tbl9, descendant)
				end

				if descendant:IsA("ImageButton") then
					flag2 = true
				end
			end

			if flag2 and #tbl9 == 2 then
				name = child.Name
				return child
			end
		end
	end

	return nil
end

local function setLoadingGuiText(tbl9, text, text2)
	if not tbl9 then
		return
	end
	local tbl10 = {}

	for _, descendant in ipairs(tbl9:GetDescendants()) do
		if descendant:IsA("TextLabel") then
			table.insert(tbl10, descendant)
		end
	end

	for i, v5 in ipairs(tbl10) do
		pcall(function()
			if i == #tbl10 then
				v5.Text = text
			else
				v5.Text = text2
			end
		end)
	end
end

local function getWantedSeconds()
	local n3 = nil

	pcall(function()
		local wantedData = require(localPlayer2.PlayerScripts.Code.producer).producer:getState().wantedData

		if wantedData and wantedData.data and wantedData.data.removeTime then
			n3 = wantedData.data.removeTime - os.time()
		end
	end)

	return n3
end

local function formatWantedTime(s28)
	if not s28 or s28 < 0 then
		s28 = 0
	end

	local n3 = math.floor(s28)
	local n4 = math.floor(n3 / 60)
	local n5 = n3 % 60
	if n4 > 0 then
		return string.format("Wanted for %d:%02d", n4, n5)
	end
	return string.format("Wanted for %ds", n5)
end

local function showLoadingScreen(s35)
	if LoadingState.active then
		return
	end
	LoadingState.active = true

	pcall(function()
		require(localPlayer2.PlayerScripts.Code.producer).producer.showStartScreen()
	end)

	task.spawn(function()
		task.wait(0.8)
		local v5 = LoadingTips[1]
		local state = 0
		local n3 = 0

		while LoadingState.active do
			local v6 = findLoadingGui()

			if v6 then
				if state <= 0 then
					n3 = n3 % #LoadingTips + 1
					v5 = LoadingTips[n3]
					state = 10
				end

				local v7 = getWantedSeconds()
				setLoadingGuiText(v6, v7 and formatWantedTime(v7) or s35, v5)
			end

			state -= 1
			task.wait(1)
		end
	end)
end

local function hideLoadingScreen()
	if not LoadingState.active then
		return
	end
	LoadingState.active = false

	pcall(function()
		require(localPlayer2.PlayerScripts.Code.producer).producer.hideStartScreen()
	end)
end

local str4 = "https://api.beanzz.wtf/api/vip/script"
local flag2 = false
local queueOnTeleport = queue_on_teleport or syn and syn.queue_on_teleport
local queueOnTeleport2

if queueOnTeleport then
	queueOnTeleport2 = queueOnTeleport
else
	queueOnTeleport2 = fluxus and fluxus.queue_on_teleport
end

local beanzAutoExecuteEnabled = getgenv().BeanzAutoExecuteEnabled or false

game.Players.LocalPlayer.OnTeleport:Connect(function()
	if beanzAutoExecuteEnabled and not flag2 and queueOnTeleport2 and script_key then
		flag2 = true
		queueOnTeleport2("script_key = \"" .. script_key .. "\"; loadstring(game:HttpGet(\"" .. str4 .. "\"))()")
	end
end)

local function loadNotificationLibrary()
	local WindUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/Footagesus/WindUI/main/dist/main.lua"))()
	local Library = {}
	local tabIcons = { AutoRob = "zap", Webhook = "webhook", Settings = "settings", Info = "info" }

	local function wrapTab(tab)
		local wrapper = {}

		function wrapper:AddSection(options)
			tab:Section({ Title = options.Name, TextSize = 16, FontWeight = Enum.FontWeight.SemiBold })
		end

		function wrapper:AddParagraph(title, content)
			tab:Paragraph({ Title = title, Desc = content })
		end

		function wrapper:AddToggle(options)
			local silent = true
			local callback = options.Callback or function() end
			local initial = options.Default and true or false

			local element = tab:Toggle({
				Title = options.Name,
				Value = initial,
				Callback = function(value)
					if silent then
						return
					end

					callback(value)
				end,
			})

			silent = false
			callback(initial)

			local toggle = {}

			function toggle:Set(value)
				silent = true
				pcall(function()
					element:Set(value)
				end)
				silent = false
				callback(value)
			end

			return toggle
		end

		function wrapper:AddSlider(options)
			tab:Slider({
				Title = options.Name,
				Step = options.Increment or 1,
				Value = {
					Min = options.Min,
					Max = options.Max,
					Default = math.clamp(options.Default or options.Min, options.Min, options.Max),
				},
				Callback = options.Callback,
			})
		end

		function wrapper:AddButton(options)
			tab:Button({ Title = options.Name, Callback = options.Callback })
		end

		function wrapper:AddTextbox(options)
			tab:Input({
				Title = options.Name,
				Value = options.Default or "",
				Placeholder = options.Name,
				Callback = options.Callback,
			})
		end

		function wrapper:AddBParagraph(options)
			for _, entry in ipairs(options.Entries or {}) do
				local extra = entry[3]
				local paragraph = { Title = tostring(entry[2] or entry[1] or "") }

				if type(extra) == "table" and extra.onClick then
					paragraph.Buttons = { { Title = "Copy", Icon = "link", Callback = extra.onClick } }
				end

				tab:Paragraph(paragraph)
			end
		end

		return wrapper
	end

	function Library:MakeNotification(options)
		WindUI:Notify({ Title = options.Name, Content = options.Content, Duration = options.Time or 5 })
	end

	function Library:Init() end

	function Library:MakeWindow(options)
		local window = WindUI:CreateWindow({
			Title = options.Name,
			Folder = options.ConfigFolder or "Autorob",
			Icon = "bot",
			NewElements = true,
			OpenButton = {
				Title = "Open Autorob",
				Enabled = true,
				Draggable = true,
				OnlyMobile = false,
				Scale = 0.5,
				CornerRadius = UDim.new(1, 0),
				StrokeThickness = 3,
				Color = ColorSequence.new(Color3.fromHex("#30FF6A"), Color3.fromHex("#e7ff2f")),
			},
		})

		local section
		local api = {}

		function api:MakeTabSection(name)
			section = window:Section({ Title = name })
		end

		function api:MakeTab(tabOptions)
			local tab = (section or window):Tab({
				Title = tabOptions.Name,
				Icon = tabIcons[tabOptions.Name] or "circle",
			})

			return wrapTab(tab)
		end

		return api
	end

	return Library
end

local libraryOk, v5 = pcall(loadNotificationLibrary)
beanzDebug("notification library loaded:", libraryOk, typeof(v5))

if not libraryOk or not v5 then
	warn("[Debug] library load failed: " .. tostring(v5))
	getgenv().BeanzAutorobLoaded = nil
	return
end

local function notify(arg1, arg2, arg3)
	v5:MakeNotification({ Name = arg1, Content = arg2, Image = arg3 or "rbxassetid://4384403532", Time = 5 })
end

local function readHudStats()
	local localPlayer3 = game.Players.LocalPlayer
	if not localPlayer3 then
		return "Not available yet", "Not available yet"
	end
	local playerGui = localPlayer3:FindFirstChild("PlayerGui")
	if not playerGui then
		return "Not available yet", "Not available yet"
	end
	local str5 = "Not available yet"

	for _, child in pairs(playerGui:GetChildren()) do
		for _, descendant in pairs(child:GetDescendants()) do
			if (descendant:IsA("TextLabel") or descendant:IsA("TextButton") or descendant:IsA("TextBox")) and descendant.Text then
				if string.match(descendant.Text, "%d%d:%d%d") then
					for _, descendant2 in pairs(child:GetDescendants()) do
						if (descendant2:IsA("TextLabel") or descendant2:IsA("TextButton") or descendant2:IsA("TextBox")) and descendant2.Text then
							if string.find(descendant2.Text, "€") then
								local v6 = string.match(descendant2.Text, "([%d%.]+[kKmM]?)%s*€")
								if v6 then
									str5 = v6 .. " €"
									break
								end
							end
						end
					end
				end
			end
		end
	end

	local str6 = "Not available yet"

	pcall(function()
		local stolenMoney = require(game.Players.LocalPlayer.PlayerScripts.Code.producer).producer:getState().playerData.stolenMoney

		if stolenMoney then
			str6 = tostring(stolenMoney) .. " €"
		end
	end)

	return str5, str6
end

local function getMoney()
	local money = nil

	pcall(function()
		money = require(localPlayer2.PlayerScripts.Code.producer).producer:getState().playerData.money
	end)

	return money
end

local function sendWebhook()
	if Config.webhookUrl == "" or Config.webhookUrl == nil then
		return
	end
	local v6, v7 = readHudStats()
	local str5 = State.robbedBank and "Yes" or "No"
	local str6 = State.robbedClub and "Yes" or "No"
	local str7 = State.robbedJeweler and "Yes" or "No"

	local function fn23(tbl9)
		if tbl9 == "Not available yet" then
			return 0
		end
		local v8 = string.match(tbl9, "([%d%.]+)")
		if not v8 then
			return 0
		end
		local n3 = tonumber(v8) or 0

		if string.find(tbl9:lower(), "k") then
			n3 *= 1000
		elseif string.find(tbl9:lower(), "m") then
			n3 *= 1000000
		end

		return n3
	end

	local function fn24(t20)
		if t20 >= 1000000 then
			return string.format("%.1fM €", t20 / 1000000)
		end

		if t20 >= 1000 then
			return string.format("%.1fk €", t20 / 1000)
		end
		return string.format("%.0f €", t20)
	end

	local json = HttpService:JSONEncode({
		components = {},
		embeds = {
			{
				description = string.format([[# Beanzz Autorob

## Statistics:
> **Robbed Bank:** %s
> **Robbed Club:** %s
> **Robbed Jeweler:** %s

## Current Money:
> **Money:** %s
> **Stolen Money:** %s
> **Total:** %s

## Player Info:
> **User:** %s
> **UserID:** %s
> **Game:** Emergency Hamburg
> **Server ID:** %s
]], str5, str6, str7, v6, v7, fn24(fn23(v6) + fn23(v7)), localPlayer2.Name, localPlayer2.UserId, game.JobId),
				color = 9709609,
				footer = {
					text = "discord.gg/beanzhub",
					icon_url = "https://cdn.discordapp.com/attachments/1433878831495909426/1433878932578500859/Beanzz.png?ex=69673191&is=6965e011&hm=d6a5ac1a6182e735b7abd946b2fd27a7a0380eae89035e81ff925b66fe93661d&",
				},
				image = { url = "" },
				thumbnail = {
					url = "https://cdn.discordapp.com/attachments/1433878831495909426/1433878932578500859/Beanzz.png?ex=69673191&is=6965e011&hm=d6a5ac1a6182e735b7abd946b2fd27a7a0380eae89035e81ff925b66fe93661d&",
				},
			},
		},
		username = "Beanzz",
		avatar_url = "https://cdn.discordapp.com/attachments/1433878831495909426/1433878932578500859/Beanzz.png?ex=69673191&is=6965e011&hm=d6a5ac1a6182e735b7abd946b2fd27a7a0380eae89035e81ff925b66fe93661d&",
	})

	pcall(function()
		request({
			Url = Config.webhookUrl,
			Method = "POST",
			Headers = { ["Content-Type"] = "application/json" },
			Body = json,
		})
	end)
end

local connection = nil
local connection2 = nil

local function hideCharacter(tbl9)
	if not tbl9 then
		return
	end

	for _, descendant in pairs(tbl9:GetDescendants()) do
		if descendant:IsA("BasePart") or descendant:IsA("MeshPart") then
			pcall(function()
				descendant.LocalTransparencyModifier = 1
				descendant.Transparency = 1
			end)
		end

		if descendant:IsA("Decal") or descendant:IsA("Texture") or descendant:IsA("SpecialMesh") then
			pcall(function()
				descendant.Transparency = 1
			end)
		end
	end
end

local function showCharacter(tbl9)
	if not tbl9 then
		return
	end

	for _, descendant in pairs(tbl9:GetDescendants()) do
		if descendant:IsA("BasePart") or descendant:IsA("MeshPart") then
			pcall(function()
				descendant.LocalTransparencyModifier = 0

				if descendant.Name ~= "HumanoidRootPart" then
					descendant.Transparency = 0
				end
			end)
		end

		if descendant:IsA("Decal") or descendant:IsA("Texture") or descendant:IsA("SpecialMesh") then
			pcall(function()
				descendant.Transparency = 0
			end)
		end
	end
end

local function fn25()
	local character2 = localPlayer2.Character
	if not character2 then
		return false
	end
	local humanoid = character2:FindFirstChildOfClass("Humanoid")
	if not humanoid then
		return false
	end
	local seatPart = humanoid.SeatPart
	if not seatPart or seatPart.Name ~= "DriveSeat" then
		return false
	end
	local primaryPart = character2.PrimaryPart or character2:FindFirstChild("HumanoidRootPart")
	if primaryPart and (primaryPart.Position - seatPart.Position).Magnitude > 25 then
		return false
	end
	return true
end

local function fn26()
	if connection2 then
		connection2:Disconnect()
		connection2 = nil
	end

	connection2 = RunService.Heartbeat:Connect(function()
		local character2 = localPlayer2.Character
		if not character2 then
			return
		end

		if fn25() then
			hideCharacter(character2)
		elseif not Config.invisWhileRobbing then
			showCharacter(character2)
		end
	end)
end

local function enableInvisibility()
	if not Config.invisWhileRobbing then
		return
	end

	if InvisState.isActive then
		return
	end
	InvisState.isActive = true

	if connection then
		connection:Disconnect()
		connection = nil
	end

	connection = RunService.Heartbeat:Connect(function()
		local character2 = localPlayer2.Character

		if character2 then
			hideCharacter(character2)
		end
	end)
end

local function disableInvisibility()
	if not InvisState.isActive then
		return
	end
	InvisState.isActive = false

	if connection then
		connection:Disconnect()
		connection = nil
	end

	if InvisState.sinkConnection then
		InvisState.sinkConnection:Disconnect()
		InvisState.sinkConnection = nil
	end

	InvisState.updateSinkPos = nil

	if InvisState.currentTrack then
		pcall(function()
			InvisState.currentTrack:Stop()
		end)

		InvisState.currentTrack = nil
	end

	local character2 = localPlayer2.Character

	if character2 then
		local humanoidRootPart2 = character2:FindFirstChild("HumanoidRootPart")

		if humanoidRootPart2 then
			pcall(function()
				humanoidRootPart2.CFrame = CFrame.new(humanoidRootPart2.Position.X, humanoidRootPart2.Position.Y + 2, humanoidRootPart2.Position.Z)
			end)
		end
	end

	if not fn25() then
		showCharacter(localPlayer2.Character)
	end
end

local function startInvisSink()
	if not Config.invisWhileRobbing then
		return
	end
	local character2 = localPlayer2.Character
	if not character2 then
		return
	end
	local humanoid = character2:FindFirstChildOfClass("Humanoid")
	local humanoidRootPart2 = character2:FindFirstChild("HumanoidRootPart")
	if not humanoid or not humanoidRootPart2 then
		return
	end

	if InvisState.currentTrack then
		pcall(function()
			InvisState.currentTrack:Stop()
		end)

		InvisState.currentTrack = nil
	end

	if InvisState.sinkConnection then
		InvisState.sinkConnection:Disconnect()
		InvisState.sinkConnection = nil
	end

	local animation = Instance.new("Animation")
	animation.AnimationId = "rbxassetid://74782865680445"

	local ok, currentTrack = pcall(function()
		return humanoid:LoadAnimation(animation)
	end)

	if ok and currentTrack then
		currentTrack.Looped = true
		currentTrack:Play()
		InvisState.currentTrack = currentTrack
	end

	task.wait(0.3)
	local n3 = humanoidRootPart2.Position + Vector3.new(0, -2, 0)

	pcall(function()
		humanoidRootPart2.CFrame = CFrame.new(n3)
	end)

	InvisState.sinkConnection = RunService.Heartbeat:Connect(function()
		if humanoidRootPart2 and humanoidRootPart2.Parent then
			humanoidRootPart2.CFrame = CFrame.new(n3)
		end
	end)

	InvisState.updateSinkPos = function()
		if humanoidRootPart2 and humanoidRootPart2.Parent then
			n3 = humanoidRootPart2.Position
		end
	end
end

local function stopInvisSink()
	if not Config.invisWhileRobbing then
		return
	end

	if InvisState.sinkConnection then
		InvisState.sinkConnection:Disconnect()
		InvisState.sinkConnection = nil
	end

	InvisState.updateSinkPos = nil

	if InvisState.currentTrack then
		pcall(function()
			InvisState.currentTrack:Stop()
		end)

		InvisState.currentTrack = nil
	end

	local character2 = localPlayer2.Character

	if character2 then
		local humanoidRootPart2 = character2:FindFirstChild("HumanoidRootPart")

		if humanoidRootPart2 then
			local position = humanoidRootPart2.Position

			pcall(function()
				humanoidRootPart2.CFrame = CFrame.new(position.X, position.Y + 2, position.Z)
			end)
		end
	end

	task.wait(0.2)
end

local function noop()
end

local function tapScreenBottom()
	local currentCamera = Workspace.CurrentCamera
	if not currentCamera then
		return
	end
	local n3 = currentCamera.ViewportSize.X * 0.5
	local n4 = currentCamera.ViewportSize.Y * 0.9
	VirtualInputManager:SendMouseButtonEvent(n3, n4, 0, true, game, 0)
	task.wait(0.05)
	VirtualInputManager:SendMouseButtonEvent(n3, n4, 0, false, game, 0)
end

v5:MakeNotification({
	Name = "Starting Autorob",
	Content = "discord.gg/beanzhub",
	Image = "rbxassetid://4384403532",
	Time = 5,
})

tapScreenBottom()
task.wait(1)
waitForPlayerData()
wait(2)
tapScreenBottom()
fn26()

local function fn33()
	if not v2 or not v2.Parent then
		return false
	end
	local vehicles = workspace:FindFirstChild("Vehicles")
	if not vehicles then
		return false
	end
	local v6 = vehicles:FindFirstChild(v2.Name)
	if not v6 then
		return false
	end

	return (pcall(function()
		ReplicatedStorage:FindFirstChild(v3.RemoteFolder):FindFirstChild(v3.VehicleLock):FireServer(v6, true)
	end))
end

local function isPoliceNearby()
	local police = game:GetService("Teams"):FindFirstChild("Police")
	if not police then
		return false
	end

	for _, player in ipairs(Players2:GetPlayers()) do
		if player ~= localPlayer2 and player.Team == police and player.Character then
			local humanoidRootPart2 = player.Character:FindFirstChild("HumanoidRootPart")

			if humanoidRootPart2 and humanoidRootPart then
				if Vector3.new(humanoidRootPart2.Position.X - humanoidRootPart.Position.X, 0, humanoidRootPart2.Position.Z - humanoidRootPart.Position.Z).Magnitude <= Config.policeCheckRange then
					return true
				end
			end
		end
	end

	return false
end

local function isHealthLow()
	if State.emergencyHealthCheck then
		return false
	end

	if not Config.healthThresholdEnabled then
		return false
	end
	local character2 = localPlayer2.Character
	if not character2 then
		return false
	end
	local humanoid = character2:FindFirstChildOfClass("Humanoid")
	if not humanoid then
		return false
	end

	if humanoid.SeatPart then
		return false
	end
	return humanoid.Health <= Config.healthThresholdValue
end

local function waitWhile2()
	if not Config.healthThresholdEnabled then
		return true
	end

	if State.emergencyHealthCheck then
		return false
	end
	local character2 = localPlayer2.Character
	if not character2 then
		return false
	end
	local humanoid = character2:FindFirstChildOfClass("Humanoid")
	if not humanoid then
		return false
	end

	if Config.healthThresholdValue < humanoid.Health then
		return true
	end
	local n3 = math.min(Config.healthThresholdValue + 15, humanoid.MaxHealth)
	local n4 = tick() + 180

	while tick() < n4 do
		if State.emergencyHealthCheck or not State.autorobToggle then
			return false
		end
		humanoid = localPlayer2.Character
		humanoid = humanoid and humanoid:FindFirstChildOfClass("Humanoid")
		if not humanoid then
			return false
		end

		if humanoid.Health >= n3 then
			return true
		end
		task.wait(1)
	end

	return humanoid and humanoid.Health > Config.healthThresholdValue
end

local function collectMeshParts(tbl9)
	if not tbl9 then
		return
	end

	if isHealthLow() then
		notify("Player is hurt", "Looting aborted")
		State.isRobbing = false
		return
	end

	local tbl10 = {}

	for _, descendant in ipairs(tbl9:GetDescendants()) do
		if descendant:IsA("MeshPart") and descendant.Transparency == 0 and not State.collected[descendant] then
			table.insert(tbl10, descendant)
		end
	end

	table.sort(tbl10, function(tbl11, tbl12)
		return (tbl11.Position - humanoidRootPart.Position).Magnitude < (tbl12.Position - humanoidRootPart.Position).Magnitude
	end)

	for _, v6 in ipairs(tbl10) do
		if not character or not humanoidRootPart then
			break
		end

		if isPoliceNearby() and State.isRobbing then
			notify("Police is nearby", "Looting aborted")
			State.isRobbing = false
			return
		end

		if isHealthLow() then
			notify("Player is hurt", "Looting aborted")
			State.isRobbing = false
			return
		end

		if v6.Transparency == 0 and (v6.Position - humanoidRootPart.Position).Magnitude <= Config.range then
			State.collected[v6] = true

			task.spawn(function()
				local money = v6.Parent and v6.Parent.Name == "Money" and tbl3.money or tbl3.items
				fireRob(v6, money, "start")
				task.wait(Config.proximityPromptTime)
				fireRob(v6, money, "stop")

				if v6 and v6.Parent then
					State.collected[v6] = nil
				end
			end)

			task.wait(0.05)
		end
	end
end

game:GetService("CoreGui").DescendantAdded:Connect(function(descendant)
	if descendant.Name == "ErrorPrompt" or descendant.Name == "ErrorTitle" then
		if beanzAutoExecuteEnabled and queueOnTeleport2 and script_key then
			flag2 = false
			queueOnTeleport2("script_key = \"" .. script_key .. "\"; loadstring(game:HttpGet(\"" .. str4 .. "\"))()")
		end

		task.wait(0.5)
		getgenv().BeanzAutorobLoaded = nil
		TeleportService:Teleport(game.PlaceId, v2)
	end
end)

beanzDebug("entering main loop")

while true do
	local team = localPlayer2.Team

	if (team and team.Name or "None") == "Prisoner" then
		notify("Arrested", "You are arrested, proceeding automatically when player is unarrested.")
		wait(5)
	elseif State.emergencyHealthCheck or State.moderatorDetected then
		task.wait(5)
	elseif getgenv().BeanzWindowCreated then
		if not getgenv().BeanzWaitLogged then
			getgenv().BeanzWaitLogged = true
			beanzDebug("window flag already set, waiting")
		end

		task.wait(1)
	else
		getgenv().BeanzWindowCreated = true
		beanzDebug("creating window")
		local v6, v7, v8, fn37, fn38, fn39, fn40

		do
			local v9 = v5:MakeWindow({
				Name = "Beanzz | discord.gg/beanzhub",
				HidePremium = false,
				SaveConfig = true,
				ConfigFolder = "BeanzzRob",
				IntroEnabled = true,
				IntroText = "BeanzHub",
				IntroIcon = "rbxassetid://114924858399533",
				Icon = "rbxassetid://114924858399533",
				ShowIcon = true,
			})

			v9:MakeTabSection("Autorob")
			v6 = v9:MakeTab({ Name = "AutoRob", Icon = "rbxassetid://16338529233", PremiumOnly = false })
			local v10 = v9:MakeTab({ Name = "Webhook", Icon = "rbxassetid://112923634253188", PremiumOnly = false })
			v9:MakeTabSection("Settings")
			v7 = v9:MakeTab({ Name = "Settings", Icon = "rbxassetid://10734950309", PremiumOnly = false })
			v8 = v9:MakeTab({ Name = "Info", Icon = "rbxassetid://77860784119644", PremiumOnly = false })
			v6:AddSection({ Name = "Instruction" })
			v6:AddParagraph("Autorob: How It Works?", "It robs the Bank, Club and Jeweler automatically. Containers will be added soon. Please be patient while we improve our Autorob to give you the best experience.")
			v6:AddSection({ Name = "AutoRob" })

			local function fn41()
				if isfile("BeanzzRob.json") then
					local json = readfile("BeanzzRob.json")

					local ok, result = pcall(function()
						return HttpService:JSONDecode(json)
					end)

					if ok and result then
						State.autorobToggle = result.autorobToggle or false
						State.autoSellToggle = result.autoSellToggle or false
						Config.vehicleSpeed = result.vehicleSpeed or 175
						Config.playerSpeed = result.playerSpeed or 100
						Config.healthThresholdEnabled = result.healthThresholdEnabled ~= nil and result.healthThresholdEnabled or true
						Config.healthThresholdValue = result.healthThresholdValue or 50

						if result.fastPlayerTeleport ~= nil then
							Config.fastPlayerTeleport = result.fastPlayerTeleport
						else
							Config.fastPlayerTeleport = true
						end

						Config.fastCarTeleport = result.fastCarTeleport or false
						Config.detectModerator = result.detectModerator or false
						Config.webhookUrl = result.webhookUrl or ""
						Config.invisWhileRobbing = result.invisWhileRobbing or false

						if result.smartRobCheck ~= nil then
							Config.smartRobCheck = result.smartRobCheck
						else
							Config.smartRobCheck = true
						end

						if result.smartAutorob ~= nil then
							Config.smartAutorob = result.smartAutorob
						else
							Config.smartAutorob = true
						end

						Config.detonateItem = "Bomb"
						beanzAutoExecuteEnabled = result.autoExecuteEnabled or false
						getgenv().BeanzAutoExecuteEnabled = beanzAutoExecuteEnabled
					end
				end
			end

			fn37 = function()
				writefile("BeanzzRob.json", HttpService:JSONEncode({
					autorobToggle = State.autorobToggle,
					autoSellToggle = State.autoSellToggle,
					vehicleSpeed = Config.vehicleSpeed,
					playerSpeed = Config.playerSpeed,
					healthThresholdEnabled = Config.healthThresholdEnabled,
					healthThresholdValue = Config.healthThresholdValue,
					fastPlayerTeleport = Config.fastPlayerTeleport,
					fastCarTeleport = Config.fastCarTeleport,
					detectModerator = Config.detectModerator,
					webhookUrl = Config.webhookUrl,
					invisWhileRobbing = Config.invisWhileRobbing,
					smartRobCheck = Config.smartRobCheck,
					smartAutorob = Config.smartAutorob,
					detonateItem = Config.detonateItem,
					autoExecuteEnabled = beanzAutoExecuteEnabled,
				}))
			end

			fn41()

			fn38 = function()
				local robberies = Workspace:FindFirstChild("Robberies")
				if not robberies then
					return false
				end
				local bankRobbery = robberies:FindFirstChild("BankRobbery")
				if not bankRobbery then
					return false
				end
				local vaultDoor = bankRobbery:FindFirstChild("VaultDoor")
				if not vaultDoor then
					return false
				end
				return vaultDoor:GetAttribute("Enabled") == true and vaultDoor:GetAttribute("Opened") == false
			end

			fn39 = function()
				local robberies = Workspace:FindFirstChild("Robberies")
				if not robberies then
					return false
				end
				local clubRobbery = robberies:FindFirstChild("Club Robbery")
				if not clubRobbery then
					return false
				end
				local club = clubRobbery:FindFirstChild("Club")
				if not club then
					return false
				end
				local door = club:FindFirstChild("Door")
				if not door then
					return false
				end
				local accessory = door:FindFirstChild("Accessory")
				if not accessory then
					return false
				end
				local black = accessory:FindFirstChild("Black")
				if not black then
					return false
				end
				return black.Rotation == Vector3.new(180, 0, 180)
			end

			fn40 = function()
				local robberies = Workspace:FindFirstChild("Robberies")
				if not robberies then
					return false
				end
				local jewelleryStore = robberies:FindFirstChild("JewelleryStore")
				if not jewelleryStore then
					return false
				end
				local safes = jewelleryStore:FindFirstChild("Safes")
				if not safes then
					return false
				end

				for _, child in ipairs(safes:GetChildren()) do
					if child:GetAttribute("Opened") == false then
						return true
					end
				end

				return false
			end

			v10:AddSection({ Name = "Discord Webhook" })
			v10:AddParagraph("How to use?", "Enter your Discord webhook URL below. Statistics will be sent before each server hop.")

			v10:AddTextbox({
				Name = "Webhook URL",
				Default = Config.webhookUrl,
				TextDisappear = false,
				Callback = function(webhookUrl)
					Config.webhookUrl = webhookUrl
					fn37()
					notify("Webhook", "Webhook URL saved")
				end,
			})

			v10:AddButton({
				Name = "Test Webhook",
				Callback = function()
					if Config.webhookUrl == "" then
						notify("Error", "Please enter a webhook URL first")
					else
						sendWebhook()
					end
				end,
			})

			v10:AddButton({
				Name = "Clear Webhook",
				Callback = function()
					Config.webhookUrl = ""
					fn37()
					notify("Webhook", "Webhook URL cleared")
				end,
			})

			v10:AddSection({ Name = "About Webhooks" })
			v10:AddParagraph("What does this do?", "The webhook feature sends detailed statistics to your Discord server automatically.")
			v10:AddSection({ Name = "Instruction" })

			v10:AddParagraph("How to get a Webhook URL?", [[1. Open Discord and go to your server
2. Right-click on a text channel and select 'Edit Channel'
3. Go to 'Integrations' → 'Webhooks'
4. Click 'New Webhook' or 'Create Webhook'
5. Give it a name (e.g., 'Autorob Stats')
6. Copy the Webhook URL
7. Paste the URL into the field above]])

			fn41()
		end

		v7:AddSection({ Name = "Auto Execute" })
		local v9
		local flag3 = true

		v9 = v7:AddToggle({
			Name = "Auto Execute on Teleport",
			Default = beanzAutoExecuteEnabled,
			Callback = function(beanzAutoExecuteEnabled2)
				beanzAutoExecuteEnabled = beanzAutoExecuteEnabled2
				getgenv().BeanzAutoExecuteEnabled = beanzAutoExecuteEnabled2
				flag2 = false
				fn37()

				if not flag3 then
					if beanzAutoExecuteEnabled2 then
						notify("Auto Execute", "Enabled. Autorob will start automatically after each server hop.", "rbxassetid://10734950309")
					else
						notify("Auto Execute", "Disabled. Autorob will not start after a server hop.", "rbxassetid://10734950309")
					end
				end

				flag3 = false
			end,
		})

		v7:AddSection({ Name = "Player Speed Settings" })

		v7:AddSlider({
			Name = "Player Speed",
			Min = 20,
			Max = 150,
			Default = Config.playerSpeed,
			Color = Color3.fromRGB(1, 99, 225),
			Increment = 5,
			ValueName = "speed",
			Callback = function(playerSpeed)
				Config.playerSpeed = playerSpeed
				fn37()
			end,
		})

		v7:AddSection({ Name = "Vehicle Speed Settings" })

		v7:AddSlider({
			Name = "Vehicle Speed",
			Min = 100,
			Max = 250,
			Default = Config.vehicleSpeed,
			Color = Color3.fromRGB(1, 99, 225),
			Increment = 5,
			ValueName = "speed",
			Callback = function(vehicleSpeed)
				Config.vehicleSpeed = vehicleSpeed
				fn37()
			end,
		})

		v7:AddSection({ Name = "Reset Settings" })

		v7:AddButton({
			Name = "Reset Config",
			Callback = function()
				if isfile("BeanzzRob.json") then
					delfile("BeanzzRob.json")
				end

				State.autorobToggle = false
				State.autoSellToggle = false
				Config.vehicleSpeed = 175
				Config.playerSpeed = 100
				Config.healthThresholdEnabled = true
				Config.healthThresholdValue = 50
				Config.fastPlayerTeleport = true
				Config.fastCarTeleport = false
				Config.detectModerator = false
				Config.webhookUrl = ""
				Config.invisWhileRobbing = false
				Config.smartAutorob = true
				Config.smartRobCheck = true
				Config.detonateItem = "Bomb"
				fn37()
				notify("Settings Reset", "All settings have been resetted to default.")
			end,
		})

		v8:AddSection({ Name = "Bugs & Support" })

		do
			local addBParagraph = v8.AddBParagraph
			local tbl9 = { Title = "Bugs & Support", Style = "Log" }
			local entries = {}
			local tbl10 = {}

			local tbl11 = {
				size = 15,
				bold = true,
				color = Color3.fromRGB(88, 155, 255),
				onClick = function()
					if setclipboard then
						setclipboard("https://discord.gg/beanzhub")
					end

					notify("Discord", "Invite link copied to clipboard: discord.gg/beanzhub", "rbxassetid://112923634253188")
				end,
			}

			tbl10[1] = ""
			tbl10[2] = "discord.gg/beanzhub"
			tbl10[3] = tbl11

			entries[1] = {
				"",
				"Found a bug or ran into an error? Report it in our Discord and we'll look into it as fast as possible.",
				{ size = 13 },
			}

			entries[2] = tbl10
			tbl9.Entries = entries
			addBParagraph(v8, tbl9)
		end

		v8:AddSection({ Name = "Unsupported Executors" })

		v8:AddBParagraph({
			Title = "Unsupported Executors",
			Style = "Log",
			Entries = {
				{ "", "Xeno & Solara are NOT officially supported.", { size = 13 } },
				{
					"",
					"If something doesn't work on these executors, we will not provide support or assistance for it.",
					{ size = 13 },
				},
				{ "", "For the best experience, please use a supported executor.", { size = 13 } },
			},
		})

		do
			local v10 = v6:AddToggle({
				Name = "Autorob",
				Default = true,
				Callback = function(autorobToggle)
					State.autorobToggle = autorobToggle
					fn37()

					if not autorobToggle then
						disableInvisibility()
					end
				end,
			})

			local v11 = v6:AddToggle({
				Name = "Auto-Sell",
				Default = true,
				Callback = function(autoSellToggle)
					State.autoSellToggle = autoSellToggle
					fn37()
				end,
			})

			v6:AddSection({ Name = "Customization" })

			local v12 = v6:AddToggle({
				Name = "Smart Autorob",
				Default = Config.smartRobCheck,
				Callback = function(smartRobCheck)
					Config.smartRobCheck = smartRobCheck
					fn37()
				end,
			})

			local v13 = v6:AddToggle({
				Name = "Fast Autorob",
				Default = Config.smartAutorob,
				Callback = function(smartAutorob)
					Config.smartAutorob = smartAutorob
					fn37()
				end,
			})

			local v14 = v6:AddToggle({
				Name = "Fast Player Teleports",
				Default = Config.fastPlayerTeleport,
				Callback = function(fastPlayerTeleport)
					Config.fastPlayerTeleport = fastPlayerTeleport
					fn37()
				end,
			})

			v6:AddSection({ Name = "Invisibility" })

			local v15 = v6:AddToggle({
				Name = "Invisibility",
				Default = Config.invisWhileRobbing,
				Callback = function(invisWhileRobbing)
					Config.invisWhileRobbing = invisWhileRobbing
					fn37()

					if invisWhileRobbing then
						if State.autorobToggle then
							enableInvisibility()
						end
					else
						task.spawn(function()
							if InvisState.sinkConnection then
								InvisState.sinkConnection:Disconnect()
								InvisState.sinkConnection = nil
							end

							InvisState.updateSinkPos = nil

							if InvisState.currentTrack then
								pcall(function()
									InvisState.currentTrack:Stop()
								end)

								InvisState.currentTrack = nil
							end

							task.wait(0.8)
							local character2 = localPlayer2.Character

							if character2 then
								local humanoidRootPart2 = character2:FindFirstChild("HumanoidRootPart")

								if humanoidRootPart2 then
									humanoidRootPart2.CFrame = CFrame.new(humanoidRootPart2.Position.X, humanoidRootPart2.Position.Y + 2, humanoidRootPart2.Position.Z)
								end
							end

							task.wait(0.7)
							InvisState.isActive = false

							if connection then
								connection:Disconnect()
								connection = nil
							end

							if not fn25() then
								showCharacter(localPlayer2.Character)
							end
						end)
					end
				end,
			})

			v6:AddSection({ Name = "Player Threshold" })

			local v16 = v6:AddToggle({
				Name = "Health Threshold",
				Default = Config.healthThresholdEnabled,
				Callback = function(healthThresholdEnabled)
					Config.healthThresholdEnabled = healthThresholdEnabled
					fn37()
				end,
			})

			v6:AddSlider({
				Name = "Health Threshold Value",
				Min = 30,
				Max = 60,
				Default = Config.healthThresholdValue,
				Color = Color3.fromRGB(255, 85, 85),
				Increment = 1,
				ValueName = "health",
				Callback = function(healthThresholdValue)
					Config.healthThresholdValue = healthThresholdValue
					fn37()
				end,
			})

			v6:AddSection({ Name = "Admin Detection" })

			local v17 = v6:AddToggle({
				Name = "Detect Moderator",
				Default = Config.detectModerator,
				Callback = function(detectModerator)
					Config.detectModerator = detectModerator
					fn37()
				end,
			})

			v10:Set(State.autorobToggle)
			v11:Set(State.autoSellToggle)
			v14:Set(Config.fastPlayerTeleport)
			v16:Set(Config.healthThresholdEnabled)
			v17:Set(Config.detectModerator)
			v15:Set(Config.invisWhileRobbing)
			v13:Set(Config.smartAutorob)
			v12:Set(Config.smartRobCheck)
		end

		v9:Set(beanzAutoExecuteEnabled)
		local connection3
		connection3 = nil
		local waitWhile3

		do
			local tbl9 = { "FL", "FR", "RL", "RR" }
			local n3 = 1
			local n4 = 8

			local function fn41()
				local vehicles = workspace:FindFirstChild("Vehicles") and workspace.Vehicles:FindFirstChild(localPlayer2.Name)
				if not vehicles then
					return false
				end
				local primaryPart = vehicles.PrimaryPart or vehicles:FindFirstChildWhichIsA("BasePart", true)
				if not primaryPart then
					return false
				end
				local raycastParams = RaycastParams.new()
				raycastParams.FilterType = Enum.RaycastFilterType.Exclude
				raycastParams.FilterDescendantsInstances = { vehicles, localPlayer2.Character }
				raycastParams.IgnoreWater = true
				if n4 <= math.abs(primaryPart.AssemblyLinearVelocity.Y) then
					return false
				end
				local n5 = 0

				for _, v10 in ipairs(tbl9) do
					local v11 = vehicles:FindFirstChild(v10, true)

					if v11 and v11:IsA("BasePart") then
						n5 += 1
						if workspace:Raycast(v11.Position, Vector3.new(0, -(v11.Size.Y / 2 + n3), 0), raycastParams) then
							return true
						end
					end
				end

				if n5 > 0 then
					return false
				end
				return workspace:Raycast(primaryPart.Position, Vector3.new(0, -6, 0), raycastParams) ~= nil
			end

			waitWhile3 = function(s13, s14)
				if s14 and Config.smartAutorob then
					s14 = 0.2
				end

				local n5 = tick() + (s13 or 8)

				while tick() < n5 do
					if fn41() then
						if s14 and s14 > 0 then
							task.wait(s14)
						end

						return true
					end

					task.wait(0.02)
				end

				return false
			end
		end

		local heartbeat

		heartbeat = function()
			State.lastExpectedPos = nil

			local connection4 = RunService.Heartbeat:Connect(function()
				local v10 = workspace.Vehicles:FindFirstChild(localPlayer2.Name)
				local character2 = localPlayer2.Character
				character2 = character2 and character2:FindFirstChildOfClass("Humanoid")

				if v10 and character2 and not character2.SeatPart then
					local driveSeat = v10:FindFirstChild("DriveSeat")

					if driveSeat then
						driveSeat:Sit(character2)
					end
				end
			end)

			waitWhile3(4, 0.5)
			connection4:Disconnect()

			if connection3 then
				connection3:Disconnect()
				connection3 = nil
			end

			local character2 = localPlayer2.Character or localPlayer2.CharacterAdded:Wait()

			if character2 then
				local humanoid = character2:FindFirstChild("Humanoid")

				if humanoid and humanoid.SeatPart then
					humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
				end
			end

			if Config.smartAutorob then
				local n3 = tick() + 1

				while true do
					task.wait(0.03)
					local character3 = localPlayer2.Character
					character3 = character3 and character3:FindFirstChildOfClass("Humanoid")
					if not (character3 and not character3.SeatPart or tick() > n3) then
						continue
					end
					break
				end

				task.wait(0.1)
			else
				task.wait(1)
			end
		end

		local fn41

		fn41 = function()
			State.lastExpectedPos = nil
			local vehicles = workspace:FindFirstChild("Vehicles") and workspace.Vehicles:FindFirstChild(localPlayer2.Name)
			local character2 = localPlayer2.Character or localPlayer2.CharacterAdded:Wait()

			if vehicles and character2 then
				local humanoid = character2:FindFirstChildWhichIsA("Humanoid")
				local driveSeat = vehicles:FindFirstChild("DriveSeat")

				if humanoid and driveSeat then
					local primaryPart = character2.PrimaryPart or character2:FindFirstChild("HumanoidRootPart")
					local flag4 = primaryPart and (primaryPart.Position - driveSeat.Position).Magnitude > 25

					if humanoid.SeatPart ~= driveSeat or flag4 then
						if flag4 and humanoid.SeatPart then
							pcall(function()
								humanoid.SeatPart:Sit(nil)
							end)

							humanoid.Sit = false
							task.wait(0.1)
						end

						if driveSeat.Disabled then
							driveSeat.Disabled = false
						end

						if flag4 and primaryPart then
							character2:PivotTo(CFrame.new(driveSeat.Position + Vector3.new(0, 3, 0)))
							task.wait(0.15)
						end

						driveSeat:Sit(humanoid)
					end
				end
			end
		end

		local fn42

		fn42 = function(n3, n4, s28)
			local currentCamera = Workspace.CurrentCamera
			local n5 = currentCamera.ViewportSize.X * n3
			local n6 = currentCamera.ViewportSize.Y * n4
			VirtualInputManager:SendMouseButtonEvent(n5, n6, 0, true, game, 0)

			if s28 and s28 > 0 then
				task.wait(s28)
			end

			VirtualInputManager:SendMouseButtonEvent(n5, n6, 0, false, game, 0)
		end

		local waitWhile4

		waitWhile4 = function()
			local character2 = localPlayer2.Character
			character2 = character2 and character2:FindFirstChildOfClass("Humanoid")
			if not character2 or not character2.SeatPart then
				return false
			end
			local seatPart = character2.SeatPart
			character2.Jump = true
			character2:ChangeState(Enum.HumanoidStateType.Jumping)
			local n3 = tick() + 1.5

			while character2.SeatPart == seatPart and tick() < n3 do
				task.wait(0.05)
			end

			if character2.SeatPart == seatPart and seatPart:IsA("Seat") then
				pcall(function()
					seatPart:Sit(nil)
				end)

				task.wait(0.1)
			end

			return true
		end

		local fn43

		fn43 = function(s23, n3)
			local character2 = localPlayer2.Character
			if not character2 or not character2.PrimaryPart then
				return
			end
			waitWhile4()
			local flag4 = InvisState.sinkConnection ~= nil

			if flag4 then
				InvisState.sinkConnection:Disconnect()
				InvisState.sinkConnection = nil
			end

			local cFrame = character2.PrimaryPart.CFrame
			local cframe = CFrame.new(s23)
			local n4 = math.max((s23 - cFrame.Position).Magnitude / n3, 0.05)
			local cFrameValue = Instance.new("CFrameValue")
			cFrameValue.Value = cFrame

			local connection4 = cFrameValue:GetPropertyChangedSignal("Value"):Connect(function()
				if character2 and character2.PrimaryPart then
					character2:PivotTo(cFrameValue.Value)
				end
			end)

			local tween = TweenService:Create(cFrameValue, TweenInfo.new(n4, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), { Value = cframe })
			tween:Play()
			tween.Completed:Wait()
			connection4:Disconnect()
			cFrameValue:Destroy()

			if flag4 and InvisState.updateSinkPos then
				InvisState.updateSinkPos()
				local humanoidRootPart2 = character2:FindFirstChild("HumanoidRootPart")

				if humanoidRootPart2 then
					local position = humanoidRootPart2.Position

					InvisState.sinkConnection = RunService.Heartbeat:Connect(function()
						if humanoidRootPart2 and humanoidRootPart2.Parent then
							humanoidRootPart2.CFrame = CFrame.new(position)
						end
					end)
				end
			end
		end

		local fn44, fn45, fn46, fn47, waitWhile5, fn48, fn49, heartbeat2, waitWhile6

		do
			local function fn50(n3, n4)
				local character2 = localPlayer2.Character
				if not character2 or not character2.PrimaryPart then
					return false
				end
				return (character2.PrimaryPart.Position - n3).Magnitude <= n4
			end

			local fn51 = nil
			local flag4 = false
			local n3 = 120

			fn44 = function(lastExpectedPos)
				local character2 = localPlayer2.Character
				local position = character2 and character2.PrimaryPart and character2.PrimaryPart.Position

				if not flag4 and fn51 and position and State.lastExpectedPos then
					if (position - State.lastExpectedPos).Magnitude > 25 or (lastExpectedPos - position).Magnitude > n3 then
						State.lastExpectedPos = nil
						flag4 = true
						pcall(fn51, lastExpectedPos)
						flag4 = false
						if State.desyncFailed then
							return
						end
					end
				end

				fn43(lastExpectedPos, Config.playerSpeed)
				State.lastExpectedPos = lastExpectedPos
				if flag4 or not fn51 then
					return
				end

				if fn50(lastExpectedPos, 8) then
					return
				end
				task.wait(0.25)
				if fn50(lastExpectedPos, 8) then
					return
				end
				State.lastExpectedPos = nil
				flag4 = true
				pcall(fn51, lastExpectedPos)
				flag4 = false
			end

			local function waitWhile7(s13, s14, s15)
				local n4 = tick() + (s15 or 0.5)

				while tick() < n4 do
					if not fn50(s13, s14) then
						return false
					end
					task.wait(0.05)
				end

				return fn50(s13, s14)
			end

			local function fn52(s13)
				for _, v10 in ipairs(s13) do
					fn44(v10)
				end
			end

			fn45 = function(tbl9)
				local character2 = localPlayer2.Character
				if not character2 or not character2.PrimaryPart then
					return
				end
				local position = character2.PrimaryPart.Position
				local vector = Vector3.new(tbl9.X, position.Y, tbl9.Z)
				if (vector - position).Magnitude < 0.1 then
					return
				end
				character2:PivotTo(CFrame.lookAt(position, vector))
			end

			fn46 = function(n4)
				local character2 = localPlayer2.Character
				if not character2 or not character2.PrimaryPart then
					return
				end
				local humanoid = character2:FindFirstChildOfClass("Humanoid")
				if not humanoid then
					return
				end
				local cFrame = character2.PrimaryPart.CFrame
				humanoid:MoveTo(cFrame.Position + cFrame.LookVector * n4)
				humanoid.MoveToFinished:Wait()
				task.wait(0.5)
			end

			local function fn53(tbl9)
				local seatPart = tbl9 and tbl9.SeatPart
				if not seatPart then
					return
				end
				local character2 = localPlayer2.Character

				if character2 then
					character2 = character2.PrimaryPart or character2:FindFirstChild("HumanoidRootPart")
				end

				if not character2 then
					return
				end

				if (character2.Position - seatPart.Position).Magnitude <= 25 then
					return
				end

				pcall(function()
					seatPart:Sit(nil)
				end)

				tbl9.Sit = false
				tbl9:ChangeState(Enum.HumanoidStateType.GettingUp)
				task.wait(0.1)
			end

			fn47 = function()
				local v10 = workspace.Vehicles:FindFirstChild(localPlayer2.Name)
				local humanoid = localPlayer2.Character and localPlayer2.Character:FindFirstChildOfClass("Humanoid")
				if not v10 or not humanoid then
					return
				end
				fn53(humanoid)

				if not humanoid.SeatPart then
					local driveSeat = v10:FindFirstChild("DriveSeat")

					if driveSeat then
						if driveSeat.Disabled then
							driveSeat.Disabled = false
						end

						local character2 = localPlayer2.Character
						local primaryPart = character2 and (character2.PrimaryPart or character2:FindFirstChild("HumanoidRootPart"))

						if primaryPart and (primaryPart.Position - driveSeat.Position).Magnitude > 25 then
							character2:PivotTo(CFrame.new(driveSeat.Position + Vector3.new(0, 3, 0)))
							task.wait(0.15)
						end

						driveSeat:Sit(humanoid)
						smartWait(0.3)
					end
				end
			end

			waitWhile5 = function()
				local escapeRoute = State.escapeRoute
				State.escapeRoute = nil

				if State.desyncFailed then
					State.desyncFailed = false
					fn41()
					local n4 = tick() + 5

					while not fn25() and tick() < n4 do
						fn47()
						task.wait(0.1)
					end

					return
				end

				if escapeRoute then
					for _, v10 in ipairs(escapeRoute) do
						fn44(v10)
					end

					task.wait(0.2)
				end

				fn41()
				local n4 = tick() + 5

				while not fn25() and tick() < n4 do
					fn47()
					task.wait(0.1)
				end
			end

			local function fn54()
				if connection3 then
					connection3:Disconnect()
				end

				connection3 = RunService.Heartbeat:Connect(function()
					local v10 = workspace.Vehicles:FindFirstChild(localPlayer2.Name)
					local humanoid = localPlayer2.Character and localPlayer2.Character:FindFirstChildOfClass("Humanoid")

					if v10 and humanoid and not humanoid.SeatPart then
						local driveSeat = v10:FindFirstChild("DriveSeat")

						if driveSeat then
							driveSeat:Sit(humanoid)
						end
					end
				end)
			end

			local function fn55()
				if connection3 then
					connection3:Disconnect()
					connection3 = nil
				end
			end

			local function fn56(tbl9, s31)
				if not tbl9.PrimaryPart then
					return
				end
				tbl9:SetPrimaryPartCFrame(s31)

				for _, descendant in pairs(tbl9:GetDescendants()) do
					if descendant:IsA("BasePart") then
						descendant.AssemblyLinearVelocity = Vector3.zero
						descendant.AssemblyAngularVelocity = Vector3.zero
						descendant.Velocity = Vector3.zero
						descendant.RotVelocity = Vector3.zero
					end
				end
			end

			local n4 = 2
			local connection4 = nil

			local function fn57(arg1)
				if arg1 then
					if connection4 then
						return
					end

					connection4 = RunService.RenderStepped:Connect(function()
						local v10 = workspace.Vehicles:FindFirstChild(localPlayer2.Name)
						if not v10 or not v10.PrimaryPart then
							return
						end

						if v10.PrimaryPart.Velocity.Y < -30 then
							if workspace:Raycast(v10.PrimaryPart.Position, Vector3.new(0, -n4, 0)) then
								v10.PrimaryPart.Velocity = Vector3.zero
							end
						end
					end)
				elseif connection4 then
					connection4:Disconnect()
					connection4 = nil
				end
			end

			local function waitWhile8()
				local character2 = localPlayer2.Character
				if not character2 or not character2.PrimaryPart then
					return false
				end
				local vehicles = workspace:FindFirstChild("Vehicles") and workspace.Vehicles:FindFirstChild(localPlayer2.Name)
				if not vehicles or not vehicles.PrimaryPart then
					return false
				end
				local n5 = tick() + 10
				local now = nil
				local flag5

				while true do
					flag5 = false

					if tick() < n5 then
						local character3 = localPlayer2.Character
						if not character3 or not character3.PrimaryPart then
							return false
						end

						if not vehicles.Parent or not vehicles.PrimaryPart then
							return false
						end
						local cFrame = character3.PrimaryPart.CFrame
						fn56(vehicles, CFrame.new(cFrame.Position + cFrame.LookVector * 8 + Vector3.new(0, 3, 0)))
						task.wait(0.1)
						if not vehicles.Parent or not vehicles.PrimaryPart then
							return false
						end
						local character4 = localPlayer2.Character
						if not character4 or not character4.PrimaryPart then
							return false
						end

						if (vehicles.PrimaryPart.Position - character4.PrimaryPart.Position).Magnitude <= 20 then
							now = now or tick()
							if not (tick() - now >= 2) then
								continue
							end
							flag5 = true
							break
						end

						now = nil
					else
						break
					end
				end

				if not flag5 then
					return false
				end
				fn41()
				local n6 = tick() + 3

				while not fn25() and tick() < n6 do
					fn47()
					task.wait(0.1)
				end

				smartWait(0.3)
				waitWhile4()
				smartWait(1)
				fn41()
				local n7 = tick() + 3

				while not fn25() and tick() < n7 do
					fn47()
					task.wait(0.1)
				end

				smartWait(0.3)
				return true
			end

			fn51 = function(s23)
				for i = 1, 2 do
					fn43(s23, Config.playerSpeed)
					smartWait(0.3)
					if waitWhile7(s23, 8, 0.5) then
						return true
					end
				end

				waitWhile8()
				State.desyncFailed = true
				return false
			end

			fn48 = function(list, s9, arg3)
				local n5 = arg3 or 6
				if waitWhile7(s9, n5, 0.5) then
					return true
				end

				for i = 1, 2 do
					if list and #list > 0 then
						fn52(list)
					else
						fn44(s9)
					end

					smartWait(0.3)
					if waitWhile7(s9, n5, 0.5) then
						return true
					end
				end

				waitWhile8()
				State.desyncFailed = true
				return false
			end

			local function fn58(tbl9, s3, s4, fn59)
				if not tbl9.PrimaryPart then
					return
				end
				local cFrameValue = Instance.new("CFrameValue")
				cFrameValue.Value = tbl9:GetPrimaryPartCFrame()

				local connection5 = cFrameValue:GetPropertyChangedSignal("Value"):Connect(function()
					if tbl9 and tbl9.PrimaryPart then
						tbl9:SetPrimaryPartCFrame(cFrameValue.Value)

						for _, descendant in pairs(tbl9:GetDescendants()) do
							if descendant:IsA("BasePart") then
								descendant.AssemblyLinearVelocity = Vector3.zero
								descendant.AssemblyAngularVelocity = Vector3.zero
								descendant.Velocity = Vector3.zero
								descendant.RotVelocity = Vector3.zero
							end
						end
					end
				end)

				local tween = TweenService:Create(cFrameValue, TweenInfo.new(s4, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut), { Value = s3 })
				tween:Play()

				tween.Completed:Connect(function()
					connection5:Disconnect()
					cFrameValue:Destroy()

					if fn59 then
						fn59()
					end
				end)
			end

			local function waitWhile9(tbl9, s16)
				local n5 = tick() + (s16 or 5)
				local y = tbl9.PrimaryPart.Position.Y
				local state = 0

				while tick() < n5 do
					task.wait(0.1)
					if not tbl9 or not tbl9.Parent or not tbl9.PrimaryPart then
						return
					end
					local y2 = tbl9.PrimaryPart.Position.Y

					if math.abs(y2 - y) < 0.05 then
						state += 1
						if state >= 3 then
							return
						end
						y = y2
						continue
					end

					state = 0
					y = y2
				end
			end

			local function fn59(tbl9, fn60)
				local function fn61()
					fn55()
					State.teleportActive = false

					if fn60 then
						fn60()
					end
				end

				local v10 = workspace.Vehicles:FindFirstChild(localPlayer2.Name)
				if not v10 then
					fn61()
					return
				end

				if not v10.PrimaryPart then
					v10.PrimaryPart = v10:FindFirstChildWhichIsA("BasePart", true)
				end

				if not v10.PrimaryPart then
					fn61()
					return
				end
				local position = v10.PrimaryPart.Position
				local position2 = tbl9.Position
				local vector = Vector3.new(position.X, position.Y + 2, position.Z)
				local n5 = v10.PrimaryPart.CFrame - v10.PrimaryPart.CFrame.Position
				fn56(v10, CFrame.new(vector) * n5)

				task.spawn(function()
					waitWhile9(v10, 5)
					if not v10 or not v10.Parent or not v10.PrimaryPart then
						fn61()
						return
					end
					smartWait(0.5)
					if not v10 or not v10.Parent or not v10.PrimaryPart then
						fn61()
						return
					end
					local position3 = v10.PrimaryPart.Position
					local vector2 = Vector3.new(position3.X, position3.Y + 5000, position3.Z)
					local n6 = v10.PrimaryPart.CFrame - v10.PrimaryPart.CFrame.Position

					fn58(v10, CFrame.new(vector2) * n6, 0.5, function()
						if not v10 or not v10.Parent or not v10.PrimaryPart then
							fn61()
							return
						end
						smartWait(0.3)
						if not v10 or not v10.Parent or not v10.PrimaryPart then
							fn61()
							return
						end
						local y = v10.PrimaryPart.Position.Y
						local n7 = tick() + 3
						local exitTo = nil

						while true do
							if not (tick() < n7) then
								exitTo = 1
								break
							else
								if not (not v10 or not v10.Parent or not v10.PrimaryPart) then
									if y - v10.PrimaryPart.Position.Y >= 1 then
										exitTo = 1
										break
									else
										task.wait()
										continue
									end
								end

								break
							end
						end

						if exitTo == 1 then
							if not v10 or not v10.Parent or not v10.PrimaryPart then
								fn61()
								return
							end
							local vector3 = Vector3.new(position2.X, position2.Y + 49, position2.Z)
							local n8 = tbl9 - tbl9.Position
							fn56(v10, CFrame.new(vector3) * n8)
							fn57(true)
							local n9 = tick() + 8

							while tick() < n9 do
								if not (not v10 or not v10.Parent or not v10.PrimaryPart) then
									if not workspace:Raycast(v10.PrimaryPart.Position, Vector3.new(0, -n4, 0)) then
										task.wait(0.03)
										continue
									end
								end

								break
							end

							fn57(false)
							waitWhile3(6, 0.5)
							fn61()
							return
						end

						fn61()
					end)
				end)
			end

			local function fn60(s15)
				local v10 = workspace.Vehicles:FindFirstChild(localPlayer2.Name)
				if not v10 then
					return
				end

				pcall(function()
					v10:SetAttribute("ParkingBrake", s15)
				end)
			end

			local n5 = 90

			fn49 = function(tbl9)
				local v10 = workspace.Vehicles:FindFirstChild(localPlayer2.Name)
				if not v10 or not v10.PrimaryPart then
					return
				end
				waitWhile3(6, 0.5)
				local v11 = workspace.Vehicles:FindFirstChild(localPlayer2.Name)
				if not v11 or not v11.PrimaryPart then
					return
				end
				fn60(false)
				local cFrame = v11.PrimaryPart.CFrame
				tbl9 = typeof(tbl9) == "CFrame" and tbl9.Position or tbl9
				local n6 = math.max((tbl9 - cFrame.Position).Magnitude / n5, 0.1)
				local n7 = cFrame - cFrame.Position
				local n8 = CFrame.new(tbl9) * n7
				local cFrameValue = Instance.new("CFrameValue")
				cFrameValue.Value = cFrame

				local connection5 = cFrameValue:GetPropertyChangedSignal("Value"):Connect(function()
					if v11 and v11.PrimaryPart then
						v11:SetPrimaryPartCFrame(cFrameValue.Value)

						for _, descendant in pairs(v11:GetDescendants()) do
							if descendant:IsA("BasePart") then
								descendant.AssemblyLinearVelocity = Vector3.zero
								descendant.AssemblyAngularVelocity = Vector3.zero
								descendant.Velocity = Vector3.zero
								descendant.RotVelocity = Vector3.zero
							end
						end
					end
				end)

				local tween = TweenService:Create(cFrameValue, TweenInfo.new(n6, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), { Value = n8 })
				tween:Play()
				tween.Completed:Wait()
				connection5:Disconnect()
				cFrameValue:Destroy()
				fn60(true)
			end

			heartbeat2 = function(s22)
				local cframe = typeof(s22) == "CFrame" and s22 or CFrame.new(s22)
				local v10 = workspace.Vehicles:FindFirstChild(localPlayer2.Name)
				if not v10 or not v10.PrimaryPart then
					return
				end
				State.teleportActive = true

				if not fn25() then
					while not fn25() do
						fn47()
						task.wait(0.1)
					end
				end

				fn60(true)
				fn54()
				local n6 = v10.PrimaryPart.CFrame - v10.PrimaryPart.CFrame.Position
				local n7 = CFrame.new(cframe.Position) * n6
				local n8 = tick() + 2

				while true do
					fn56(v10, n7)
					task.wait(0.05)
					v10 = workspace.Vehicles:FindFirstChild(localPlayer2.Name)
					if not (not v10 or not v10.PrimaryPart or (v10.PrimaryPart.Position - cframe.Position).Magnitude < 5 or tick() > n8) then
						continue
					end
					break
				end

				fn55()
				State.teleportActive = false
			end

			waitWhile6 = function(s12)
				local cframe = typeof(s12) == "CFrame" and s12 or CFrame.new(s12)
				local v10 = workspace.Vehicles:FindFirstChild(localPlayer2.Name)
				if not v10 or not v10.PrimaryPart then
					return
				end
				State.teleportActive = true

				if not fn25() then
					State.teleportActive = false
					State.isRobbing = false

					while not fn25() do
						fn47()
						task.wait(0.1)
					end

					State.teleportActive = true
				end

				fn60(true)
				fn54()
				local flag5 = false

				fn59(cframe, function()
					flag5 = true
				end)

				while not flag5 do
					task.wait(0.03)
				end
			end
		end

		local fn50

		fn50 = function(n3, n4)
			local character2 = localPlayer2.Character
			if not character2 or not character2.PrimaryPart then
				return false
			end

			if (character2.PrimaryPart.Position - n3).Magnitude > n4 then
				return false
			end
			return true
		end

		local fn51

		do
			local ok = pcall(function()
				local placeBomb = v3.PlaceBomb
				assert(require(ReplicatedStorage.Code.modules.networking).ClientEvents[placeBomb])
			end)

			local function fn52(tbl9)
				local character2 = localPlayer2.Character
				if not character2 then
					return false
				end
				tbl9 = tbl9 or character2:FindFirstChildWhichIsA("Tool")
				if not tbl9 then
					return false
				end
				local humanoidRootPart2 = character2:FindFirstChild("HumanoidRootPart")
				if not humanoidRootPart2 then
					return false
				end

				if ok then
					local n3 = humanoidRootPart2.CFrame.LookVector * 4
					local n4 = tbl9:GetPivot().Position + n3

					pcall(function()
						local placeBomb = v3.PlaceBomb
						require(ReplicatedStorage.Code.modules.networking).ClientEvents[placeBomb]:fire(tbl9, n4)
					end)
				else
					VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Q, false, game)
					task.wait(0.1)
					VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Q, false, game)
					smartWait(0.5)
					VirtualInputManager:SendMouseButtonEvent(0, 0, 0, true, game, 0)
					task.wait(0.1)
					VirtualInputManager:SendMouseButtonEvent(0, 0, 0, false, game, 0)
				end

				smartWait(0.3)
			end

			fn51 = function(s31)
				local character2 = localPlayer2.Character
				if not character2 then
					return false
				end
				local tool = character2:FindFirstChildWhichIsA("Tool")

				if not tool then
					if tbl.equip then
						tbl.equip:FireServer(s31)
					end

					for i = 1, 20 do
						task.wait(0.05)
						tool = character2:FindFirstChildWhichIsA("Tool")
						if not tool then
							continue
						end
						break
					end
				end

				if not tool then
					return false
				end
				smartWait(0.5)
				fn52(tool)
				return true
			end
		end

		local tbl9
		tbl9 = { Vector3.new(-1397.5172, -23.68423, 3770.4617) }
		local fn52

		do
			local function fn53()
				local tbl10 = {}

				local function fn54(tbl11)
					if tbl11 and tbl11:IsA("Model") then
						table.insert(tbl10, tbl11)
					end
				end

				local dealers = workspace:FindFirstChild("Dealers")

				if dealers then
					for _, child in pairs(dealers:GetChildren()) do
						fn54(child)
					end
				end

				local spawned = workspace:FindFirstChild("Spawned")

				if spawned then
					for _, child in pairs(spawned:GetChildren()) do
						if child.Name:lower():find("dealer") then
							if child:IsA("Model") then
								fn54(child)
							else
								for _, child2 in pairs(child:GetChildren()) do
									fn54(child2)
								end
							end
						end
					end
				end

				return tbl10
			end

			local function fn54(tbl10)
				local ok, result = pcall(function()
					return tbl10:GetPivot()
				end)

				if ok and result then
					return result
				end
				local head = tbl10:FindFirstChild("Head")
				if head then
					return head.CFrame
				end
				return nil
			end

			fn52 = function(s5, n3, s7)
				local n4 = tick() + (s7 or 0)

				while true do
					local huge = math.huge
					local v10 = nil

					for _, v11 in pairs(fn53()) do
						local v12 = fn54(v11)

						if v12 then
							local v13 = s5 and n3
							local flag4 = false

							if v13 then
								for _, v14 in ipairs(s5) do
									if (v14 - v12.Position).Magnitude <= n3 then
										flag4 = true
										break
									end
								end
							end

							if not flag4 then
								local magnitude = (character.HumanoidRootPart.Position - v12.Position).Magnitude

								if magnitude < huge then
									huge = magnitude
									v10 = v12
								end
							end
						end
					end

					if v10 then
						return v10
					end

					if tick() < n4 then
						smartWait(0.5)
					end

					if not (n4 <= tick()) then
						continue
					end
					break
				end

				return nil
			end
		end

		local waitWhile7, fn53, fn54, waitWhile8

		do
			local tbl10 = {}

			local tbl11 = {
				pos = Vector3.new(-1412.05, 5.43, 3364.87),
				radius = 15,
				carDrop = CFrame.new(-1406.1714, 5.4276, 3357.1152) * CFrame.Angles(0, 1.557706357404939, 0),
				stayInCar = true,
			}

			local tbl12 = {
				pos = Vector3.new(-505.28, 5.43, 3816.66),
				radius = 15,
				carDrop = CFrame.new(-510.839, 5.4276, 3814.6697) * CFrame.Angles(0, -3.1379274621606048, 0),
				stayInCar = true,
			}

			tbl10[1] = {
				pos = Vector3.new(-1501.3336, 4.927606, 3674.4993),
				radius = 15,
				carDrop = Vector3.new(-1477.1533, 5.427606, 3663.8713),
			}

			tbl10[2] = {
				pos = Vector3.new(-1408.9014, 4.927606, 3190.8384),
				radius = 15,
				carDrop = Vector3.new(-1393.2366, 5.427608, 3208.6497),
				walkPos = Vector3.new(-1407.1351, 5.427608, 3199.0652),
			}

			tbl10[3] = {
				pos = Vector3.new(-1643.4, 4.93, 2669.63),
				radius = 15,
				carDrop = Vector3.new(-1640.08, 5.72, 2682.12),
				stayInCar = true,
			}

			tbl10[4] = tbl11
			tbl10[5] = tbl12

			local function fn55(n3)
				for _, v10 in ipairs(tbl10) do
					if (n3 - v10.pos).Magnitude <= v10.radius then
						return v10
					end
				end

				return nil
			end

			local function waitWhile9()
				if not workspace.Vehicles:FindFirstChild(localPlayer2.Name) then
					notify("Error", "No vehicle found")
					return false
				end
				local v10 = fn52(tbl9, 15, 5)
				if not v10 then
					notify("Error", "No dealer found.")
					return false
				end
				local v11 = fn55(v10.Position)

				if v11 then
					waitWhile6(v11.carDrop)

					if not fn25() then
						while not fn25() do
							fn47()
							task.wait(0.1)
						end
					end

					waitWhile3(6, 0.5)
					if v11.stayInCar then
						return true, nil, true
					end
					local v12 = workspace.Vehicles:FindFirstChild(localPlayer2.Name)
					local cFrame = v12 and v12.PrimaryPart and v12.PrimaryPart.CFrame
					fn49(v11.walkPos or v10.Position - v10.RightVector * 5)
					return true, cFrame
				end

				waitWhile6(v10.Position - v10.RightVector * 5 + Vector3.new(0, 5, 0))

				if not fn25() then
					while not fn25() do
						fn47()
						task.wait(0.1)
					end
				end

				return true
			end

			local tbl13 = {}

			local function fn56(n3)
				if tbl13[n3] then
					return true
				end

				for _, child in ipairs(localPlayer2.Backpack:GetChildren()) do
					if child:IsA("Tool") and child.Name == n3 then
						return true
					end
				end

				if localPlayer2.Character then
					for _, child in ipairs(localPlayer2.Character:GetChildren()) do
						if child:IsA("Tool") and child.Name == n3 then
							return true
						end
					end
				end

				return false
			end

			local function fn57(arg1)
				local detonateItem = arg1 or Config.detonateItem
				if fn56(detonateItem) then
					return true
				end
				local v10 = getMoney()
				if not tbl.buy then
					notify("Error", "Buy remote not found, cannot buy items.")
					return false
				end
				tbl.buy:FireServer(detonateItem, "Dealer")

				for i = 1, 24 do
					task.wait(0.05)
					local v11 = getMoney()
					if v10 and v11 and v11 < v10 then
						tbl13[detonateItem] = true
						return true
					end

					if fn56(detonateItem) then
						tbl13[detonateItem] = true
						return true
					end
				end

				return false
			end

			local function fn58(list)
				if not list or #list == 0 then
					return true
				end
				local v10 = getMoney()

				for _, v11 in ipairs(list) do
					if tbl.sell then
						tbl.sell:FireServer(v11, "Dealer")
					end

					task.wait(0.05)
				end

				for i = 1, 24 do
					task.wait(0.05)
					local v11 = getMoney()
					if v10 and v11 and v11 > v10 then
						return true
					end
				end

				return false
			end

			waitWhile7 = function(list, s32)
				if type(s32) ~= "string" then
					s32 = nil
				end

				local flag4 = s32 ~= nil and not fn56(s32)
				local flag5 = list and #list > 0
				if not flag4 and not flag5 then
					return true
				end
				local v10, v11, v12 = waitWhile9()
				if not v10 then
					return false
				end
				local flag6 = true

				if flag5 then
					flag6 = fn58(list)
				end

				local flag7 = true

				if flag4 then
					flag7 = fn57(s32)
				end

				smartWait(1)

				if not fn25() then
					while not fn25() do
						fn47()
						task.wait(0.1)
					end
				end

				if v11 then
					fn49(v11.Position - v11.LookVector * 10)
				end

				if not v12 and (flag5 and not flag6 or flag4 and not flag7) then
					local v13 = workspace.Vehicles:FindFirstChild(localPlayer2.Name)
					local cFrame = v13 and v13.PrimaryPart and v13.PrimaryPart.CFrame
					local v14 = fn52(tbl9, 15, 2)

					if v14 then
						fn49(v14.Position - v14.RightVector * 5)
						task.wait(0.1)

						if flag5 and not flag6 then
							flag6 = fn58(list)
						end

						if flag4 and not flag7 then
							flag7 = fn57(s32)
						end

						smartWait(1)
					end

					if cFrame then
						fn49(cFrame.Position - cFrame.LookVector * 10)
					end
				end

				if not fn25() then
					while not fn25() do
						fn47()
						task.wait(0.1)
					end
				end

				return flag6 and flag7
			end

			local function fn59(arg1)
				local detonateItem = arg1 or Config.detonateItem
				if fn56(detonateItem) then
					return true
				end
				return waitWhile7(nil, detonateItem)
			end

			fn53 = function()
				task.spawn(function()
					sendWebhook()
				end)

				if getgenv().BeanzLockCamConn then
					getgenv().BeanzLockCamConn:Disconnect()
					getgenv().BeanzLockCamConn = nil
				end

				disableInvisibility()
				waitForPlayerData()
				smartWait(0.5)
				local jobId = game.JobId
				local placeId = game.PlaceId

				v5:MakeNotification({
					Name = "Server Hop",
					Content = "Changing server...",
					Image = "rbxassetid://10734950309",
					Time = 5,
				})

				fn41()
				smartWait(0.5)
				fn41()
				smartWait(0.5)

				local function fn60()
					local character2 = localPlayer2.Character
					if not character2 then
						return false
					end
					local humanoidRootPart2 = character2:FindFirstChild("HumanoidRootPart")
					if not humanoidRootPart2 then
						return false
					end
					return humanoidRootPart2:GetAttribute("IsWanted") == true
				end

				if fn60() then
					notify("You are wanted", "Waiting until unwanted at safe location...")
					local v10 = workspace.Vehicles:FindFirstChild(localPlayer2.Name)

					if v10 and v10.PrimaryPart then
						local position = v10.PrimaryPart.Position
						local n3 = position.Y + 4000
						local part = Instance.new("Part")
						part.Size = Vector3.new(90, 1, 90)
						part.Position = Vector3.new(position.X, n3, position.Z)
						part.Anchored = true
						part.CanCollide = true
						part.Material = Enum.Material.SmoothPlastic
						part.Transparency = 0
						part.BrickColor = BrickColor.new("Medium stone grey")
						local texture = Instance.new("Texture")
						texture.Texture = "rbxassetid://114924858399533"
						texture.Face = Enum.NormalId.Top
						texture.StudsPerTileU = 40
						texture.StudsPerTileV = 40
						texture.Parent = part
						part.Parent = workspace
						smartWait(0.2)
						heartbeat2(Vector3.new(position.X, n3 + 10, position.Z))
						smartWait(0.3)
					end

					if getgenv().BeanzPlatformSeatConn then
						pcall(task.cancel, getgenv().BeanzPlatformSeatConn)
						getgenv().BeanzPlatformSeatConn = nil
					end

					getgenv().BeanzPlatformSeatConn = task.spawn(function()
						while true do
							if not fn25() then
								fn47()
							end

							smartWait(0.5)
						end
					end)

					showLoadingScreen("Waiting until the wanted level is gone...")

					repeat
						task.wait(10)
					until not fn60()

					if getgenv().BeanzPlatformSeatConn then
						task.cancel(getgenv().BeanzPlatformSeatConn)
						getgenv().BeanzPlatformSeatConn = nil
					end

					notify("Not Wanted", "Changing server...", "rbxassetid://4814047006")
					task.wait(1)

					local ok, result = pcall(function()
						return HttpService:JSONDecode(game:HttpGet(string.format("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&limit=100", placeId)))
					end)

					if not ok or not result or not result.data then
						TeleportService:Teleport(placeId, v2)
						return
					end
					local tbl14 = {}

					for _, v11 in pairs(result.data) do
						if v11.id ~= jobId and v11.playing > 0 and v11.playing < v11.maxPlayers then
							table.insert(tbl14, v11)
						end
					end

					if #tbl14 == 0 then
						TeleportService:Teleport(placeId, v2)
						return
					end

					if not pcall(function()
						TeleportService:TeleportToPlaceInstance(placeId, tbl14[math.random(1, #tbl14)].id, v2)
					end) then
						TeleportService:Teleport(placeId, v2)
					end

					return
				end

				if not fn60() then
					local v10 = workspace.Vehicles:FindFirstChild(localPlayer2.Name)

					if v10 and v10.PrimaryPart then
						local position = v10.PrimaryPart.Position
						local n3 = position.Y + 4000
						local part = Instance.new("Part")
						part.Size = Vector3.new(40, 1, 40)
						part.Position = Vector3.new(position.X, n3, position.Z)
						part.Anchored = true
						part.CanCollide = true
						part.Material = Enum.Material.SmoothPlastic
						part.Transparency = 0.5
						part.BrickColor = BrickColor.new("Medium stone grey")
						part.Parent = workspace
						smartWait(0.2)
						heartbeat2(Vector3.new(position.X, n3 + 10, position.Z))
						smartWait(0.3)
					end
				end

				local ok, result = pcall(function()
					return HttpService:JSONDecode(game:HttpGet(string.format("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&limit=100", placeId)))
				end)

				if not ok or not result or not result.data then
					TeleportService:Teleport(placeId, v2)
					return
				end
				local tbl14 = {}

				for _, v10 in pairs(result.data) do
					if v10.id ~= jobId and v10.playing > 0 and v10.playing < v10.maxPlayers then
						table.insert(tbl14, v10)
					end
				end

				if #tbl14 == 0 then
					TeleportService:Teleport(placeId, v2)
					return
				end

				if not pcall(function()
					TeleportService:TeleportToPlaceInstance(placeId, tbl14[math.random(1, #tbl14)].id, v2)
				end) then
					TeleportService:Teleport(placeId, v2)
				end
			end

			fn54 = function(s27)
				if State.desyncFailed and fn25() then
					State.desyncFailed = false
					State.isRobbing = false
					State.escapeRoute = nil
					return
				end

				if s27 then
					notify("Robbery aborted", s27)
				end

				State.isRobbing = false
				waitWhile5()
				fn53()
			end

			task.spawn(function()
				local position = humanoidRootPart.Position
				local now = tick()

				RunService.Heartbeat:Connect(function()
					local team2 = localPlayer2.Team

					if (team2 and team2.Name or "None") == "Prisoner" or not State.autorobToggle then
						now = tick()
						position = humanoidRootPart.Position
						return
					end

					local position2 = humanoidRootPart.Position

					if (position2 - position).Magnitude > 0.1 then
						position = position2
						now = tick()
					end

					if tick() - now >= 180 then
						now = tick()
						local v10 = workspace.Vehicles:FindFirstChild(localPlayer2.Name)

						if not (v10 and v10.PrimaryPart and v10.PrimaryPart.Position.Y > 1000) then
							notify("Inactivity detected", "Server hopping...")
							fn53()
						end
					end
				end)
			end)

			waitWhile8 = function(s9)
				if not State.autorobToggle then
					return
				end
				State.robbedClub = false
				fn42(0.5, 0.9)
				notify("Safe is open", "Starting Club Robbery...")

				if not fn56("Bomb") then
					fn41()
					if not fn59("Bomb") then
						notify("No Bomb", "Could not get a bomb, skipping club.")
						return false
					end
				end

				if not State.autorobToggle then
					return
				end
				fn41()
				waitWhile6(Locations.club.carDrop)
				smartWait(0.5)
				if not State.autorobToggle then
					return
				end

				if not fn50(Locations.club.carDrop, 60) then
					return
				end
				heartbeat()
				State.escapeRoute = { Locations.club.backA, Locations.club.backB, Locations.club.walkStand }
				if isHealthLow() then
					return
				end
				fn44(Locations.club.walkA)
				fn44(Locations.club.walkB)
				fn44(Locations.club.walkC)
				smartWait(0.3)
				if not State.autorobToggle or isHealthLow() then
					return
				end
				fn44(Locations.club.bombSpot)
				smartWait(0.3)
				if not fn48({ Locations.club.walkA, Locations.club.walkB, Locations.club.walkC, Locations.club.bombSpot }, Locations.club.bombSpot, 6) then
					fn54("Could not reach the club vault.")
					return false
				end

				if not fn51("Bomb") then
					notify("Club", "Could not place the bomb, aborting.")
					return false
				end
				tbl13.Bomb = nil

				if tbl.bomb then
					tbl.bomb:FireServer()
				end

				startInvisSink()
				fn44(Locations.club.safe)
				task.wait(2.8)
				if not State.autorobToggle then
					noop()
					return
				end
				fn44(Locations.club.tresor)
				local clubRobbery = Workspace.Robberies and Workspace.Robberies:FindFirstChild("Club Robbery")
				clubRobbery = clubRobbery and clubRobbery:FindFirstChild("Club")
				local items = clubRobbery and clubRobbery:FindFirstChild("Items")
				clubRobbery = clubRobbery and clubRobbery:FindFirstChild("Money")

				local function fn60(tbl14, n3)
					if not tbl14 or not character or not character.PrimaryPart then
						return false
					end

					for _, descendant in ipairs(tbl14:GetDescendants()) do
						if descendant:IsA("MeshPart") and descendant.Transparency == 0 then
							if (descendant.Position - character.PrimaryPart.Position).Magnitude <= n3 then
								return true
							end
						end
					end

					return false
				end

				local now = tick()
				State.isRobbing = true

				while tick() - now < 25 do
					if State.emergencyHealthCheck or State.moderatorDetected or not State.autorobToggle then
						State.isRobbing = false
						break
					elseif isPoliceNearby() then
						notify("Police detected", "Aborting Club robbery")
						State.isRobbing = false
						break
					elseif isHealthLow() then
						notify("Player is hurt", "Aborting Club robbery")
						State.isRobbing = false
						break
					else
						collectMeshParts(items)
						collectMeshParts(clubRobbery)
						task.wait(0.1)

						if not fn60(items, 15) and not fn60(clubRobbery, 15) then
							State.robbedClub = true
							notify("Club Robbery Complete", "Heading back...")
							break
						end
					end
				end

				State.isRobbing = false
				stopInvisSink()
				task.wait(0.2)
				fn44(Locations.club.backA)
				fn44(Locations.club.backB)
				fn44(Locations.club.walkStand)
				task.wait(0.2)
				State.escapeRoute = nil
				fn41()

				if not fn25() then
					while not fn25() do
						fn47()
						task.wait(0.1)
					end
				end

				if not State.autorobToggle then
					return
				end
				local tbl14 = State.autoSellToggle and { "MP5", "Glock 17", "Machete", "Gold" } or nil
				s9 = s9 and Config.detonateItem or nil

				if tbl14 or s9 then
					if tbl14 and not s9 then
						notify("Selling Loot", "Heading to dealer to sell...")
					end

					waitWhile7(tbl14, s9)
				end
			end

			local function fn60()
				local bankRobbery = Workspace.Robberies and Workspace.Robberies:FindFirstChild("BankRobbery")
				return bankRobbery and bankRobbery:FindFirstChild("Doors")
			end

			local function fn61(n3)
				local v10 = fn60()
				if not v10 then
					return nil
				end
				local huge = math.huge
				local v11 = nil

				for _, child in ipairs(v10:GetChildren()) do
					local magnitude = (child:GetPivot().Position - n3).Magnitude

					if magnitude < huge then
						huge = magnitude
						v11 = child
					end
				end

				return v11
			end

			local function fn62(tbl14)
				if not tbl14 then
					return true
				end

				if tbl14:GetAttribute("Opened") == true then
					return true
				end

				if tbl14:GetAttribute("Destroyed") == true then
					return true
				end
				local attribute = tbl14:GetAttribute("Health")
				if attribute ~= nil and attribute <= 0 then
					return true
				end
				return false
			end

			local function fn63()
				pcall(function()
					local n62ab8b0524574698AfebDeb3feeb812 = ReplicatedStorage:FindFirstChild(v3.RemoteFolder)
					n62ab8b0524574698AfebDeb3feeb812 = n62ab8b0524574698AfebDeb3feeb812 and n62ab8b0524574698AfebDeb3feeb812:FindFirstChild("62ab8b05-2457-4698-afeb-deb3feeb812f")

					if n62ab8b0524574698AfebDeb3feeb812 then
						n62ab8b0524574698AfebDeb3feeb812:FireServer()
					end
				end)
			end

			local function waitWhile10(s11)
				if not s11 then
					return
				end
				fn63()
				smartWait(0.5)
				local n3 = tick() + 20

				while not fn62(s11) and tick() < n3 do
					if isPoliceNearby() then
						notify("Police detected", "Aborting Bank robbery")
						State.isRobbing = false
						return
					end

					if isHealthLow() then
						notify("Player is hurt", "Aborting Bank robbery")
						State.isRobbing = false
						return
					end

					VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.F, false, game)
					task.wait(0.05)
					VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.F, false, game)
					smartWait(0.55)
				end
			end

			local function waitWhile11()
				if not State.autorobToggle then
					return
				end
				State.robbedBank = false
				fn42(0.5, 0.9)
				notify("Bank is open", "Starting Bank Robbery...")

				if not fn56(Config.detonateItem) then
					fn41()
					if not fn59(Config.detonateItem) then
						notify("No " .. Config.detonateItem, "Could not get one, skipping bank.")
						return false
					end
				end

				if not State.autorobToggle then
					return
				end
				fn41()
				waitWhile6(Locations.bank.carDrop)
				smartWait(0.5)
				if not State.autorobToggle then
					return
				end

				if not fn50(Locations.bank.carDrop, 60) then
					return
				end
				heartbeat()

				State.escapeRoute = {
					Locations.bank.exit5,
					Locations.bank.exit6,
					Locations.bank.exit7,
					Locations.bank.exit8,
					Locations.bank.exit9,
					Locations.bank.exit10,
					Locations.bank.exit11,
				}

				if isHealthLow() then
					return
				end
				fn44(Locations.bank.walk1)
				smartWait(0.5)
				fn44(Locations.bank.walk1b)
				smartWait(0.5)
				fn44(Locations.bank.walk2)
				fn44(Locations.bank.walk3)
				fn44(Locations.bank.walk4)
				fn44(Locations.bank.walk5)
				fn44(Locations.bank.bombSpot)
				smartWait(0.3)
				if not State.autorobToggle or isHealthLow() then
					return
				end

				if not fn48({
					Locations.bank.walk1,
					Locations.bank.walk1b,
					Locations.bank.walk2,
					Locations.bank.walk3,
					Locations.bank.walk4,
					Locations.bank.walk5,
					Locations.bank.bombSpot,
				}, Locations.bank.bombSpot, 6) then
					fn54("Could not reach the bank vault.")
					return false
				end

				if not fn51(Config.detonateItem) then
					notify("Bank", "Could not place the " .. Config.detonateItem .. ", aborting.")
					return false
				end
				tbl13[Config.detonateItem] = nil
				fn44(Locations.bank.detonatePos)
				smartWait(1)

				if tbl.bomb then
					tbl.bomb:FireServer()
				end

				task.wait(4)
				if not State.autorobToggle then
					return
				end
				local n3 = tick() + 6
				local flag4

				while true do
					flag4 = false

					if not (tick() < n3) then
						break
					else
						local bankRobbery = Workspace.Robberies and Workspace.Robberies:FindFirstChild("BankRobbery")
						bankRobbery = bankRobbery and bankRobbery:FindFirstChild("VaultDoor")

						if not bankRobbery or bankRobbery:GetAttribute("Opened") == true then
							flag4 = true
							break
						else
							task.wait(0.25)
						end
					end
				end

				if not flag4 then
					notify("Bank", "The vault did not open, heading back to the car.")
					State.isRobbing = false
					waitWhile5()
					return false
				end

				fn44(Locations.bank.collectStart)
				task.wait(0.2)
				local bankRobbery = Workspace.Robberies and Workspace.Robberies:FindFirstChild("BankRobbery")

				local function fn64(arg1, n4, n5)
					if not State.isRobbing then
						return
					end

					if State.emergencyHealthCheck or State.moderatorDetected or not State.autorobToggle then
						State.isRobbing = false
						return
					end

					if isPoliceNearby() then
						notify("Police detected", "Aborting Bank robbery")
						State.isRobbing = false
						return
					end

					if isHealthLow() then
						notify("Player is hurt", "Aborting Bank robbery")
						State.isRobbing = false
						return
					end

					local now = tick()

					while tick() - now < n5 do
						if State.isRobbing then
							if isPoliceNearby() then
								notify("Police detected", "Aborting Bank robbery")
								State.isRobbing = false
								break
							elseif isHealthLow() then
								notify("Player is hurt", "Aborting Bank robbery")
								State.isRobbing = false
								break
							else
								local flag5 = false

								if bankRobbery then
									for _, descendant in ipairs(bankRobbery:GetDescendants()) do
										if descendant:IsA("MeshPart") and descendant.Transparency == 0 then
											if (descendant.Position - character.PrimaryPart.Position).Magnitude <= n4 then
												flag5 = true
												break
											end
										end
									end
								end

								if flag5 then
									collectMeshParts(bankRobbery)
									task.wait(0.1)
									continue
								end
							end
						end

						break
					end
				end

				State.isRobbing = true
				fn44(Locations.bank.collect1)
				fn64(Locations.bank.collect1, 20, 5.5)

				if State.isRobbing then
					fn44(Locations.bank.doorStand1)
					local v10 = fn61(Locations.bank.doorStand1)

					if v10 then
						fn45(v10:GetPivot().Position)
						task.wait(0.1)
						waitWhile10(v10)
					else
						notify("Bank", "First door not found")
					end

					if State.isRobbing then
						fn46(5)
					end
				end

				if State.isRobbing then
					fn44(Locations.bank.collect2)
					fn64(Locations.bank.collect2, 20, 5.5)
				end

				if State.isRobbing then
					fn44(Locations.bank.midA)
					fn44(Locations.bank.doorStand2)
					local v10 = fn61(Locations.bank.doorStand2)

					if v10 then
						fn45(v10:GetPivot().Position)
						task.wait(0.1)
						waitWhile10(v10)
					else
						notify("Bank", "Second door not found")
					end

					if State.isRobbing then
						fn46(5)
					end
				end

				if State.isRobbing then
					fn44(Locations.bank.collect3)
					fn64(Locations.bank.collect3, 20, 5.5)
				end

				if State.isRobbing then
					fn44(Locations.bank.midB)
					fn44(Locations.bank.collect4)
					fn64(Locations.bank.collect4, 20, 5.5)
				end

				State.robbedBank = true
				State.isRobbing = false
				fn44(Locations.bank.exit1)
				fn44(Locations.bank.exit2)
				fn44(Locations.bank.exit3)
				fn44(Locations.bank.exit4)
				fn44(Locations.bank.exit5)
				fn44(Locations.bank.exit6)
				fn44(Locations.bank.exit7)
				fn44(Locations.bank.exit8)
				fn44(Locations.bank.exit9)
				smartWait(0.5)
				fn44(Locations.bank.exit10)
				smartWait(0.5)
				fn44(Locations.bank.exit11)
				State.escapeRoute = nil
				fn41()

				if not fn25() then
					while not fn25() do
						fn47()
						task.wait(0.1)
					end
				end

				if State.autoSellToggle and State.autorobToggle then
					notify("Selling Loot", "Heading to dealer to sell...")
					waitWhile7({ "Gold", "Gold", "Gold" }, nil)
				end
			end

			local function fn64()
				local buildings = Workspace:FindFirstChild("Buildings")
				if not buildings then
					return nil
				end
				local jeweler = buildings:FindFirstChild("Jeweler")
				if not jeweler then
					return nil
				end
				return jeweler:FindFirstChild("Doors")
			end

			local function fn65(tbl14)
				local tbl15 = {}
				local door = tbl14:FindFirstChild("Door")

				if door then
					local mainPart = door:FindFirstChild("MainPart")

					if mainPart and mainPart:IsA("BasePart") then
						table.insert(tbl15, mainPart)
					end
				end

				if #tbl15 == 0 then
					for _, descendant in ipairs(tbl14:GetDescendants()) do
						if descendant:IsA("BasePart") and descendant.Name == "MainPart" then
							table.insert(tbl15, descendant)
						end
					end
				end

				return tbl15
			end

			local function fn66()
				if getgenv().JewelerDoorsConn then
					getgenv().JewelerDoorsConn:Disconnect()
				end

				local heartbeat3 = RunService.Heartbeat

				getgenv().JewelerDoorsConn = heartbeat3:Connect(function()
					local v10 = fn64()
					if not v10 then
						return
					end

					for _, child in ipairs(v10:GetChildren()) do
						for _, v11 in ipairs(fn65(child)) do
							if v11.CanCollide then
								v11.CanCollide = false
							end
						end
					end
				end)
			end

			local n73a87cbc467c4f7d91160bcf8426ce3 = nil

			pcall(function()
				n73a87cbc467c4f7d91160bcf8426ce3 = require(ReplicatedStorage.Code.modules.networking).ClientEvents["73a87cbc-467c-4f7d-9116-0bcf8426ce3c"]
			end)

			local function fn67(s11, s12)
				if not n73a87cbc467c4f7d91160bcf8426ce3 then
					return false
				end

				return pcall(function()
					n73a87cbc467c4f7d91160bcf8426ce3:fire(s11, s12)
				end)
			end

			local connection4 = nil

			local function fn68(arg1)
				if arg1 then
					if connection4 then
						return
					end

					connection4 = RunService.Stepped:Connect(function()
						local character2 = localPlayer2.Character
						if not character2 then
							return
						end

						for _, descendant in pairs(character2:GetDescendants()) do
							if descendant:IsA("BasePart") then
								descendant.CanCollide = false
							end
						end
					end)
				elseif connection4 then
					connection4:Disconnect()
					connection4 = nil
				end
			end

			local function fn69(tbl14)
				local stickyNotes = tbl14:FindFirstChild("StickyNotes")
				if not stickyNotes then
					return nil
				end
				local huge = math.huge
				local text = nil

				for _, child in ipairs(stickyNotes:GetChildren()) do
					for _, descendant in ipairs(child:GetDescendants()) do
						if descendant:IsA("TextLabel") and descendant.Text and descendant.Text:match("^%d%d%d%d$") then
							local basePart = descendant:FindFirstAncestorWhichIsA("BasePart")
							local magnitude = basePart and humanoidRootPart and (basePart.Position - humanoidRootPart.Position).Magnitude or 0

							if magnitude < huge then
								text = descendant.Text
								huge = magnitude
							end
						end
					end
				end

				return text
			end

			local function fn70(tbl14, tbl15)
				local door = tbl14:FindFirstChild("Door")
				door = door and door:FindFirstChild("SafeKeypad")
				if not door or not tbl15 or #tbl15 ~= 4 then
					return false
				end
				local interact = door:FindFirstChild("Interact") or door
				fireRob(interact, "z04", "start")
				smartWait(0.4)
				fireRob(interact, "z04", "stop")
				smartWait(0.4)
				local str5 = ""

				for i = 1, 4 do
					str5 ..= tbl15:sub(i, i)
					fn67(door, str5)
					smartWait(0.25)
				end

				for i = 1, 20 do
					task.wait(0.1)
					if tbl14:GetAttribute("Opened") == true then
						return true
					end
				end

				return tbl14:GetAttribute("Opened") == true
			end

			local function fn71(tbl14)
				return tbl14:GetAttribute("Opened") ~= true
			end

			local function fn72(tbl14)
				for _, v10 in ipairs({ "Money", "Items" }) do
					local v11 = tbl14:FindFirstChild(v10)

					if v11 then
						for _, descendant in ipairs(v11:GetDescendants()) do
							if descendant:IsA("MeshPart") and descendant.Transparency == 0 then
								if humanoidRootPart and not State.collected[descendant] then
									State.collected[descendant] = true

									task.spawn(function()
										local money = v10 == "Money" and tbl3.money or tbl3.items
										fireRob(descendant, money, "start")
										task.wait(Config.proximityPromptTime)
										fireRob(descendant, money, "stop")

										if descendant and descendant.Parent and descendant.Transparency == 0 then
											State.collected[descendant] = nil
										end
									end)
								end
							end
						end
					end
				end
			end

			local function fn73(s24)
				local jewelleryStore = Workspace.Robberies and Workspace.Robberies:FindFirstChild("JewelleryStore")
				if not jewelleryStore then
					return nil
				end
				local safes = jewelleryStore:FindFirstChild("Safes")
				if not safes then
					return nil
				end
				return safes:FindFirstChild(s24)
			end

			local function fn74(str5)
				local v10 = fn73(str5)
				if not v10 then
					notify("Jeweler", str5 .. " not found")
					return false
				end

				if isHealthLow() then
					notify("Player is hurt", "Aborting Jeweler robbery")
					return false
				end

				if fn71(v10) then
					local v11 = fn69(v10)
					if not v11 then
						notify("Jeweler", str5 .. ": code not found")
						return false
					end
					fn70(v10, v11)
					fn68(true)
					task.wait(3)
					fn72(v10)
					task.wait(Config.proximityPromptTime + 0.5)
					fn68(false)
				else
					fn72(v10)
					task.wait(Config.proximityPromptTime + 0.5)
				end

				return true
			end

			local function fn75()
				local OfficeSafe = fn73("OfficeSafe")
				local StorageSafe = fn73("StorageSafe")
				return OfficeSafe and fn71(OfficeSafe) or false, StorageSafe and fn71(StorageSafe) or false
			end

			local function waitWhile12()
				if not State.autorobToggle then
					return
				end
				State.robbedJeweler = false
				fn42(0.5, 0.9)
				notify("Store is open", "Starting Jeweler Robbery...")
				fn66()
				local autorobToggle, v10 = fn75()
				fn41()
				waitWhile6(Locations.jeweler.carDrop)
				smartWait(0.5)
				if not State.autorobToggle then
					return
				end

				if not fn50(Locations.jeweler.carDrop, 60) then
					return
				end
				heartbeat()
				State.escapeRoute = { Locations.jeweler.storageWalk, Locations.jeweler.carDrop }
				if isHealthLow() then
					return
				end
				State.isRobbing = true
				fn44(Locations.jeweler.storageWalk)
				smartWait(0.3)

				if v10 and not isHealthLow() then
					if not fn48({ Locations.jeweler.storageWalk }, Locations.jeweler.storageWalk, 6) then
						fn54("Could not reach the storage safe.")
						return false
					end
					fn74("StorageSafe")
					smartWait(0.3)
				end

				autorobToggle = autorobToggle and not isHealthLow() and State.autorobToggle
				local flag4 = false

				if autorobToggle then
					local escapeRoute = {}

					for i = #Locations.jeweler.toOffice, 1, -1 do
						table.insert(escapeRoute, Locations.jeweler.toOffice[i])
					end

					table.insert(escapeRoute, Locations.jeweler.storageWalk)
					table.insert(escapeRoute, Locations.jeweler.carDrop)
					State.escapeRoute = escapeRoute

					for _, v11 in ipairs(Locations.jeweler.toOffice) do
						if not (isHealthLow() or not State.autorobToggle) then
							fn44(v11)
							continue
						end
						break
					end

					smartWait(0.3)
					local autorobToggle2 = not isHealthLow() and State.autorobToggle
					flag4 = true

					if autorobToggle2 then
						if not fn48(Locations.jeweler.toOffice, Locations.jeweler.toOffice[#Locations.jeweler.toOffice], 6) then
							fn54("Could not reach the office safe.")
							return false
						end
						fn74("OfficeSafe")
					end
				end

				State.robbedJeweler = true
				State.isRobbing = false
				notify("Jeweler", "Heading back to the car...")

				if flag4 then
					for i = #Locations.jeweler.toOffice, 1, -1 do
						fn44(Locations.jeweler.toOffice[i])
					end
				end

				fn44(Locations.jeweler.storageWalk)
				smartWait(0.2)
				fn44(Locations.jeweler.carDrop)
				smartWait(0.2)
				State.escapeRoute = nil
				fn41()

				if not fn25() then
					while not fn25() do
						fn47()
						task.wait(0.1)
					end
				end

				if State.autoSellToggle and State.autorobToggle then
					notify("Selling Loot", "Heading to dealer to sell...")
					waitWhile7({ "Gold", "Gold", "Gold" }, nil)
				end
			end

			local exitTo = nil

			while true do
				if task.wait() then
					if State.autorobToggle ~= true then
						continue
					end
					break
				else
					exitTo = 1
					break
				end
			end

			if exitTo == 1 then
				v5:Init()
			else
				State.robbedBank = false
				State.robbedClub = false
				State.robbedJeweler = false
				fn42(0.5, 0.9)
				task.wait(0.3)

				if not waitWhile2() then
					if State.emergencyHealthCheck or not State.autorobToggle then
						v5:Init()
					else
						fn41()
						fn53()
						v5:Init()
					end
				else
					local character2, humanoid, currentCamera, connection5, fn76, fn77, heartbeat3, autorobToggle, autorobToggle2, autorobToggle3

					if Config.smartRobCheck then
						local function fn78()
							local state = 0

							if fn39() then
								state = 1
							end

							if fn38() then
								state += 1
							end

							if fn40() then
								state += 1
							end

							return state
						end

						local function fn79()
							local robberies = Workspace:FindFirstChild("Robberies")
							if not robberies then
								return false
							end
							local bankRobbery = robberies:FindFirstChild("BankRobbery")
							if not bankRobbery or not bankRobbery:FindFirstChild("VaultDoor") then
								return false
							end
							local clubRobbery = robberies:FindFirstChild("Club Robbery")
							if not clubRobbery or #clubRobbery:GetChildren() == 0 then
								return false
							end
							local jewelleryStore = robberies:FindFirstChild("JewelleryStore")
							if not jewelleryStore then
								return false
							end
							local safes = jewelleryStore:FindFirstChild("Safes")
							if not safes or #safes:GetChildren() == 0 then
								return false
							end
							return true
						end

						if not fn79() then
							fn41()
							waitWhile6(Locations.serverhopPos)
							local n3 = tick() + 15

							while not fn79() and tick() < n3 do
								task.wait(0.5)
							end
						end

						if fn78() < 2 then
							notify("Smart Autorob", "Skipping this server...")
							fn41()
							fn53()
							v5:Init()
						else
							character2 = localPlayer2.Character or localPlayer2.CharacterAdded:Wait()
							humanoid = character2:WaitForChild("Humanoid")
							currentCamera = Workspace.CurrentCamera
							connection5 = nil

							connection5 = humanoid:GetPropertyChangedSignal("Health"):Connect(function()
								if humanoid.Health < 25 and not State.emergencyHealthCheck then
									State.emergencyHealthCheck = true
									State.isRobbing = false
									State.autorobToggle = false
									notify("Health is Critical", "Automated ServerHop activated.")
									disableInvisibility()

									humanoid:GetPropertyChangedSignal("Health"):Connect(function()
										if humanoid.Health < 100 then
											humanoid.Health = 100
										end
									end)

									humanoid.Health = 100

									if connection5 then
										connection5:Disconnect()
									end

									waitWhile5()
									fn53()
								end
							end)

							if getgenv().BeanzCuffWatch then
								pcall(task.cancel, getgenv().BeanzCuffWatch)
								getgenv().BeanzCuffWatch = nil
							end

							getgenv().BeanzCuffWatch = task.spawn(function()
								while State.autorobToggle do
									local character3 = localPlayer2.Character

									if character3 and not State.cuffHandling then
										local flag4 = character3:GetAttribute("IsCuffed") == true
										local flag5 = character3:GetAttribute("IsHeld") == true

										if flag4 or flag5 then
											State.cuffHandling = true
											State.isRobbing = false
											State.autorobToggle = false
											notify("Arrested", "Resetting character and server hopping...")
											disableInvisibility()

											if flag5 then
												local n3 = tick() + 30

												while localPlayer2.Character and localPlayer2.Character:GetAttribute("IsHeld") == true and tick() < n3 do
													task.wait(0.5)
												end

												task.wait(1)
											end

											if localPlayer2.Character then
												pcall(function()
													localPlayer2.Character:BreakJoints()
												end)
											end

											localPlayer2.CharacterAdded:Wait()
											task.wait(3)
											State.cuffHandling = false
											fn53()
											return
										end
									end

									task.wait(0.5)
								end
							end)

							fn76 = function()
								if not Config.detectModerator then
									return false
								end

								for _, player in ipairs(Players2:GetPlayers()) do
									if player == localPlayer2 then
										continue
									end

									local ok, result = pcall(function()
										return player.HasVerifiedBadge
									end)

									if ok and result == true then
										return true
									end
								end

								return false
							end

							task.spawn(function()
								while State.autorobToggle do
									if fn76() and not State.moderatorDetected then
										State.moderatorDetected = true
										State.isRobbing = false
										State.autorobToggle = false
										notify("Moderator Detected", "Automated ServerHop activated.")
										disableInvisibility()
										waitWhile5()
										fn53()
									end

									task.wait(1)
								end
							end)

							fn77 = function()
								local character3 = localPlayer2.Character
								if not character3 then
									return
								end
								local humanoidRootPart2 = character3:FindFirstChild("HumanoidRootPart")
								if not humanoidRootPart2 then
									return
								end
								currentCamera.CFrame = CFrame.new(humanoidRootPart2.Position + humanoidRootPart2.CFrame.LookVector * -6 + Vector3.new(0, 5, 0), humanoidRootPart2.Position + Vector3.new(0, 2, 0))
							end

							if getgenv().BeanzLockCamConn then
								getgenv().BeanzLockCamConn:Disconnect()
							end

							heartbeat3 = RunService.Heartbeat
							getgenv().BeanzLockCamConn = heartbeat3:Connect(fn77)
							hideLoadingScreen()

							if isStartScreenVisible() then
								if not hideStartScreens() then
									repeat
										task.wait(1)
									until not isStartScreenVisible()
								end

								task.wait(0.5)
							end

							fn41()

							while not fn25() do
								fn47()
								task.wait(0.1)
							end

							task.wait(1)

							for i = 1, 3 do
								fn33()
								task.wait(0.1)
							end

							VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.P, false, game)
							task.wait(0.05)
							VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.P, false, game)
							fn42(0.5, 0.9)
							task.wait(0.5)

							if not State.autorobToggle then
								v5:Init()
							else
								enableInvisibility()
								autorobToggle = fn39()
								autorobToggle2 = fn38()
								autorobToggle3 = fn40()
								autorobToggle = autorobToggle and State.autorobToggle

								if autorobToggle then
									waitWhile8(autorobToggle2)
								end

								if not State.autorobToggle then
									v5:Init()
								else
									autorobToggle2 = autorobToggle2 and State.autorobToggle and fn38()

									if autorobToggle2 then
										waitWhile11()
									end

									if not State.autorobToggle then
										v5:Init()
									else
										autorobToggle3 = autorobToggle3 and State.autorobToggle and fn40()

										if autorobToggle3 then
											waitWhile12()
										end

										if not State.autorobToggle then
											v5:Init()
										else
											notify("Robbery Complete", "Changing Server...")
											fn41()
											waitWhile6(Locations.serverhopPos)
											task.wait(10)
											fn41()
											fn53()
											v5:Init()
										end
									end
								end
							end
						end
					else
						character2 = localPlayer2.Character or localPlayer2.CharacterAdded:Wait()
						humanoid = character2:WaitForChild("Humanoid")
						currentCamera = Workspace.CurrentCamera
						connection5 = nil

						connection5 = humanoid:GetPropertyChangedSignal("Health"):Connect(function()
							if humanoid.Health < 25 and not State.emergencyHealthCheck then
								State.emergencyHealthCheck = true
								State.isRobbing = false
								State.autorobToggle = false
								notify("Health is Critical", "Automated ServerHop activated.")
								disableInvisibility()

								humanoid:GetPropertyChangedSignal("Health"):Connect(function()
									if humanoid.Health < 100 then
										humanoid.Health = 100
									end
								end)

								humanoid.Health = 100

								if connection5 then
									connection5:Disconnect()
								end

								waitWhile5()
								fn53()
							end
						end)

						if getgenv().BeanzCuffWatch then
							pcall(task.cancel, getgenv().BeanzCuffWatch)
							getgenv().BeanzCuffWatch = nil
						end

						getgenv().BeanzCuffWatch = task.spawn(function()
							while State.autorobToggle do
								local character3 = localPlayer2.Character

								if character3 and not State.cuffHandling then
									local flag4 = character3:GetAttribute("IsCuffed") == true
									local flag5 = character3:GetAttribute("IsHeld") == true

									if flag4 or flag5 then
										State.cuffHandling = true
										State.isRobbing = false
										State.autorobToggle = false
										notify("Arrested", "Resetting character and server hopping...")
										disableInvisibility()

										if flag5 then
											local n3 = tick() + 30

											while localPlayer2.Character and localPlayer2.Character:GetAttribute("IsHeld") == true and tick() < n3 do
												task.wait(0.5)
											end

											task.wait(1)
										end

										if localPlayer2.Character then
											pcall(function()
												localPlayer2.Character:BreakJoints()
											end)
										end

										localPlayer2.CharacterAdded:Wait()
										task.wait(3)
										State.cuffHandling = false
										fn53()
										return
									end
								end

								task.wait(0.5)
							end
						end)

						fn76 = function()
							if not Config.detectModerator then
								return false
							end

							for _, player in ipairs(Players2:GetPlayers()) do
								if player == localPlayer2 then
									continue
								end

								local ok, result = pcall(function()
									return player.HasVerifiedBadge
								end)

								if ok and result == true then
									return true
								end
							end

							return false
						end

						task.spawn(function()
							while State.autorobToggle do
								if fn76() and not State.moderatorDetected then
									State.moderatorDetected = true
									State.isRobbing = false
									State.autorobToggle = false
									notify("Moderator Detected", "Automated ServerHop activated.")
									disableInvisibility()
									waitWhile5()
									fn53()
								end

								task.wait(1)
							end
						end)

						fn77 = function()
							local character3 = localPlayer2.Character
							if not character3 then
								return
							end
							local humanoidRootPart2 = character3:FindFirstChild("HumanoidRootPart")
							if not humanoidRootPart2 then
								return
							end
							currentCamera.CFrame = CFrame.new(humanoidRootPart2.Position + humanoidRootPart2.CFrame.LookVector * -6 + Vector3.new(0, 5, 0), humanoidRootPart2.Position + Vector3.new(0, 2, 0))
						end

						if getgenv().BeanzLockCamConn then
							getgenv().BeanzLockCamConn:Disconnect()
						end

						heartbeat3 = RunService.Heartbeat
						getgenv().BeanzLockCamConn = heartbeat3:Connect(fn77)
						hideLoadingScreen()

						if isStartScreenVisible() then
							if not hideStartScreens() then
								repeat
									task.wait(1)
								until not isStartScreenVisible()
							end

							task.wait(0.5)
						end

						fn41()

						while not fn25() do
							fn47()
							task.wait(0.1)
						end

						task.wait(1)

						for i = 1, 3 do
							fn33()
							task.wait(0.1)
						end

						VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.P, false, game)
						task.wait(0.05)
						VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.P, false, game)
						fn42(0.5, 0.9)
						task.wait(0.5)

						if not State.autorobToggle then
							v5:Init()
						else
							enableInvisibility()
							autorobToggle = fn39()
							autorobToggle2 = fn38()
							autorobToggle3 = fn40()
							autorobToggle = autorobToggle and State.autorobToggle

							if autorobToggle then
								waitWhile8(autorobToggle2)
							end

							if not State.autorobToggle then
								v5:Init()
							else
								autorobToggle2 = autorobToggle2 and State.autorobToggle and fn38()

								if autorobToggle2 then
									waitWhile11()
								end

								if not State.autorobToggle then
									v5:Init()
								else
									autorobToggle3 = autorobToggle3 and State.autorobToggle and fn40()

									if autorobToggle3 then
										waitWhile12()
									end

									if not State.autorobToggle then
										v5:Init()
									else
										notify("Robbery Complete", "Changing Server...")
										fn41()
										waitWhile6(Locations.serverhopPos)
										task.wait(10)
										fn41()
										fn53()
										v5:Init()
									end
								end
							end
						end
					end
				end
			end
		end
	end

	wait(1)
end
