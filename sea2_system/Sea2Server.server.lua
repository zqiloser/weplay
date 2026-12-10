--!nonstrict
-- Script | Đặt tại: ServerScriptService > Sea2Server
-- Cùng một Script này đặt trong CẢ Sea 1 và Sea 2 (khác Place nhưng cùng Universe để dùng chung DataStore).
-- Server kiểm tra mọi điều kiện: Level, tiến trình nhiệm vụ, Map, khoảng cách NPC, đúng Sea, cooldown.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerStorage = game:GetService("ServerStorage")
local CollectionService = game:GetService("CollectionService")
local TeleportService = game:GetService("TeleportService")
local DataStoreService = game:GetService("DataStoreService")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

local sea2Folder = ReplicatedStorage:WaitForChild("Sea2System")
local Config = require(sea2Folder:WaitForChild("Config"))
local M = Config.Messages
local Stage = Config.Stage

type Progress = { UnlockedSea2: boolean, Stage: number }
type DialogButton = { id: string, label: string }
type Dialog = { title: string, text: string, buttons: { DialogButton } }
type Response = { ok: boolean, message: string?, dialog: Dialog?, kind: string? }

-- ===== Remote (Server tự tạo, Client WaitForChild) =====
local remotes = sea2Folder:FindFirstChild("Remotes") or Instance.new("Folder")
remotes.Name = "Remotes"
remotes.Parent = sea2Folder

local function ensure(className: string, name: string): Instance
	local obj = remotes:FindFirstChild(name)
	if not obj then
		obj = Instance.new(className)
		obj.Name = name
		obj.Parent = remotes
	end
	return obj
end

local InteractFn = ensure("RemoteFunction", "Interact") :: RemoteFunction      -- Client -> Server: (npcId, action)
local NotifyEvent = ensure("RemoteEvent", "Notify") :: RemoteEvent             -- Server -> Client: (message, kind)
local TransitionEvent = ensure("RemoteEvent", "Transition") :: RemoteEvent     -- Server -> Client: ("Start" | "Cancel")

-- BindableEvent cho hệ thống Boss sẵn có: BossKilled:Fire(player, bossName, bossPosition?)
local BossKilled = ServerStorage:FindFirstChild("Sea2BossKilled") or Instance.new("BindableEvent")
BossKilled.Name = "Sea2BossKilled"
BossKilled.Parent = ServerStorage

-- ===== Trạng thái =====
local store = DataStoreService:GetDataStore(Config.DATASTORE_NAME)
local cache: { [Player]: Progress } = {}
local persistent: { [Player]: boolean } = {} -- true nếu dữ liệu thật đã tải từ DataStore (được phép lưu)
local lastAction: { [Player]: number } = {}
local traveling: { [Player]: boolean } = {}
local arrivalDone: { [Player]: boolean } = {}

local function currentSea(): number
	if game.PlaceId == Config.SEA_1_PLACE_ID then
		return 1
	elseif game.PlaceId == Config.SEA_2_PLACE_ID then
		return 2
	end
	return Config.STUDIO_SEA
end

local function notify(player: Player, message: string, kind: string?)
	NotifyEvent:FireClient(player, message, kind or "info")
end

-- ===== DataStore (pcall + retry) =====
local function loadProgress(player: Player): (Progress?, boolean)
	local key = "Player_" .. player.UserId
	for attempt = 1, Config.DATASTORE_RETRIES do
		local ok, result = pcall(function()
			return store:GetAsync(key)
		end)
		if ok then
			local data = if type(result) == "table" then result else {}
			local stage = math.clamp(math.floor(tonumber(data.Stage) or 0), Stage.None, Stage.Done)
			local unlocked = data.UnlockedSea2 == true
			if unlocked then
				stage = Stage.Done
			end
			return { UnlockedSea2 = unlocked, Stage = stage }, true
		end
		warn(("[Sea2] Tải dữ liệu %s lần %d lỗi: %s"):format(player.Name, attempt, tostring(result)))
		task.wait(attempt * 2)
	end
	if RunService:IsStudio() and Config.STUDIO_MEMORY_FALLBACK then
		return { UnlockedSea2 = false, Stage = Stage.None }, false
	end
	return nil, false
end

local function saveProgress(player: Player): boolean
	local progress = cache[player]
	if not progress or not persistent[player] then
		return true -- không có dữ liệu thật thì không ghi đè
	end
	local key = "Player_" .. player.UserId
	for attempt = 1, Config.DATASTORE_RETRIES do
		local ok, err = pcall(function()
			store:UpdateAsync(key, function(old)
				local data = if type(old) == "table" then old else {}
				data.UnlockedSea2 = (data.UnlockedSea2 == true) or progress.UnlockedSea2 -- không bao giờ khoá lại
				data.Stage = math.max(tonumber(data.Stage) or 0, progress.Stage)
				return data
			end)
		end)
		if ok then
			return true
		end
		warn(("[Sea2] Lưu dữ liệu %s lần %d lỗi: %s"):format(player.Name, attempt, tostring(err)))
		task.wait(attempt * 2)
	end
	return false
end

-- ===== Vật phẩm Map =====
local function findMap(player: Player): Tool?
	local containers = { player:FindFirstChildOfClass("Backpack"), player.Character }
	for _, container in containers do
		if container then
			for _, child in container:GetChildren() do
				if child:IsA("Tool") and child:GetAttribute("Sea2QuestItem") == true then
					return child
				end
			end
		end
	end
	return nil
end

local function giveMap(player: Player)
	if findMap(player) then
		return
	end
	local backpack = player:FindFirstChildOfClass("Backpack") or player:WaitForChild("Backpack", 5)
	if not backpack then
		return
	end
	local template = ServerStorage:FindFirstChild(Config.MAP_TEMPLATE_NAME)
	local tool: Tool
	if template and template:IsA("Tool") then
		tool = template:Clone()
	else
		tool = Instance.new("Tool")
		tool.RequiresHandle = false
		tool.ToolTip = "Bản đồ mở khoá Sea 2"
	end
	tool.Name = Config.MAP_ITEM_NAME
	tool.CanBeDropped = false
	tool:SetAttribute("Sea2QuestItem", true)
	tool.Parent = backpack
end

local function removeMap(player: Player)
	local tool = findMap(player)
	while tool do
		tool:Destroy()
		tool = findMap(player)
	end
end

-- ===== NPC / kiểm tra khoảng cách =====
local function getNpc(npcId: string): Instance?
	for _, inst in CollectionService:GetTagged(Config.NPC_TAG) do
		if inst:GetAttribute(Config.NPC_ATTRIBUTE) == npcId and inst:IsDescendantOf(Workspace) then
			return inst
		end
	end
	return nil
end

local function instancePosition(inst: Instance): Vector3?
	if inst:IsA("Model") then
		return inst:GetPivot().Position
	elseif inst:IsA("BasePart") then
		return inst.Position
	end
	return nil
end

local function isNearNpc(player: Player, npcId: string): (boolean, string?)
	local character = player.Character
	local root = character and character:FindFirstChild("HumanoidRootPart")
	local humanoid = character and character:FindFirstChildOfClass("Humanoid")
	if not root or not humanoid or humanoid.Health <= 0 then
		return false, M.Dead
	end
	local npc = getNpc(npcId)
	local npcPos = npc and instancePosition(npc)
	if not npcPos then
		return false, M.TooFar
	end
	if ((root :: BasePart).Position - npcPos).Magnitude > Config.INTERACT_DISTANCE then
		return false, M.TooFar
	end
	return true, nil
end

-- ===== Dịch chuyển =====
local function travel(player: Player, targetPlaceId: number, spawnPart: string): Response
	if targetPlaceId == 0 then
		return { ok = false, message = M.NotConfigured, kind = "error" }
	end
	traveling[player] = true
	TransitionEvent:FireClient(player, "Start")
	notify(player, M.Traveling, "info")

	local saved = saveProgress(player) -- lưu trước khi rời server
	if not saved then
		warn("[Sea2] Lưu thất bại trước khi dịch chuyển: " .. player.Name)
	end
	task.wait(Config.TRANSITION_TIME)

	local started = false
	for attempt = 1, Config.TELEPORT_RETRIES do
		if not player.Parent then
			return { ok = true }
		end
		local ok, err = pcall(function()
			local options = Instance.new("TeleportOptions")
			options:SetTeleportData({ SpawnPart = spawnPart })
			TeleportService:TeleportAsync(targetPlaceId, { player }, options)
		end)
		if ok then
			started = true
			break
		end
		warn(("[Sea2] TeleportAsync %s lần %d lỗi: %s"):format(player.Name, attempt, tostring(err)))
		task.wait(2)
	end

	if not started then
		traveling[player] = nil
		TransitionEvent:FireClient(player, "Cancel")
		return { ok = false, message = M.TeleportFail, kind = "error" }
	end

	-- Nếu sau một lúc vẫn còn ở đây (TeleportInitFailed chưa bắn) thì mở khoá để thử lại
	task.delay(Config.TRAVEL_LOCK_TIMEOUT, function()
		if traveling[player] and player.Parent then
			traveling[player] = nil
			TransitionEvent:FireClient(player, "Cancel")
		end
	end)
	return { ok = true, kind = "success" }
end

TeleportService.TeleportInitFailed:Connect(function(player: Player, _result, errorMessage: string)
	warn(("[Sea2] TeleportInitFailed %s: %s"):format(player.Name, tostring(errorMessage)))
	if traveling[player] then
		traveling[player] = nil
		TransitionEvent:FireClient(player, "Cancel")
		notify(player, M.TeleportFail, "error")
	end
end)

-- ===== Hộp thoại theo trạng thái =====
local function buildDialog(npcId: string, progress: Progress, player: Player): Dialog
	local displayName = Config.NPCS[npcId].Name
	if npcId == "ElitePirate" then
		return {
			title = displayName,
			text = "Muốn quay về Sea 1 (War Island) chứ?",
			buttons = { { id = "Travel", label = "Về Sea 1" } },
		}
	end
	if progress.Stage == Stage.None then
		local level = Config.GetLevel(player)
		if level < Config.REQUIRED_LEVEL then
			return { title = displayName, text = M.NeedLevel:format(Config.REQUIRED_LEVEL, level), buttons = {} }
		end
		return {
			title = displayName,
			text = ("Hạ Boss %s ở đảo này và mang %s về cho ta, ta sẽ đưa ngươi tới Sea 2."):format(Config.BOSS_NAME, Config.MAP_ITEM_NAME),
			buttons = { { id = "AcceptQuest", label = "Nhận nhiệm vụ" } },
		}
	elseif progress.Stage == Stage.Accepted then
		return {
			title = displayName,
			text = ("Hãy hạ Boss %s để lấy %s."):format(Config.BOSS_NAME, Config.MAP_ITEM_NAME),
			buttons = {},
		}
	elseif progress.Stage == Stage.HasMap then
		return {
			title = displayName,
			text = ("Ngươi đã có %s rồi sao? Đưa ta xem."):format(Config.MAP_ITEM_NAME),
			buttons = { { id = "TurnIn", label = "Trả " .. Config.MAP_ITEM_NAME } },
		}
	end
	return {
		title = displayName,
		text = "Sẵn sàng tới Sea 2 (Japan Island) chưa?",
		buttons = { { id = "Travel", label = "Đi Sea 2" } },
	}
end

local function fail(message: string): Response
	return { ok = false, message = message, kind = "error" }
end

-- ===== Xử lý tương tác (mọi kiểm tra đều ở Server) =====
local function handleInteract(player: Player, npcId: any, action: any): Response
	if typeof(npcId) ~= "string" or typeof(action) ~= "string" then
		return fail(M.Invalid)
	end
	local npcInfo = Config.NPCS[npcId]
	if not npcInfo or npcInfo.Actions[action] ~= true then
		return fail(M.Invalid)
	end
	local progress = cache[player]
	if not progress then
		return fail(M.DataNotReady)
	end
	if traveling[player] then
		return fail(M.Busy)
	end
	local now = os.clock()
	if now - (lastAction[player] or 0) < Config.ACTION_COOLDOWN then
		return fail(M.TooFast)
	end
	lastAction[player] = now
	if npcInfo.Sea ~= currentSea() then
		return fail(M.WrongSea)
	end
	local near, reason = isNearNpc(player, npcId)
	if not near then
		return fail(reason or M.TooFar)
	end

	if action == "Open" then
		return { ok = true, dialog = buildDialog(npcId, progress, player) }
	end

	if action == "AcceptQuest" then
		if progress.Stage ~= Stage.None then
			return fail(M.QuestAlready)
		end
		local level = Config.GetLevel(player)
		if level < Config.REQUIRED_LEVEL then
			return fail(M.NeedLevel:format(Config.REQUIRED_LEVEL, level))
		end
		progress.Stage = Stage.Accepted
		task.spawn(saveProgress, player)
		return { ok = true, kind = "success", message = M.QuestAccepted:format(Config.BOSS_NAME, Config.MAP_ITEM_NAME) }

	elseif action == "TurnIn" then
		if progress.Stage == Stage.None or progress.Stage == Stage.Accepted then
			return fail(progress.Stage == Stage.None and M.QuestNotAccepted or M.NeedMap:format(Config.MAP_ITEM_NAME, Config.BOSS_NAME))
		end
		if progress.Stage == Stage.Done then
			return fail(M.QuestAlready)
		end
		if not findMap(player) then
			return fail(M.NeedMap:format(Config.MAP_ITEM_NAME, Config.BOSS_NAME))
		end
		removeMap(player)
		progress.Stage = Stage.Done
		progress.UnlockedSea2 = true
		if not saveProgress(player) then
			warn("[Sea2] Chưa lưu được trạng thái mở khoá của " .. player.Name .. ", sẽ lưu lại khi rời game.")
		end
		return { ok = true, kind = "success", message = M.QuestDone, dialog = buildDialog(npcId, progress, player) }

	elseif action == "Travel" then
		if npcId == "Traveler" then
			if not (progress.UnlockedSea2 and progress.Stage == Stage.Done) then
				return fail(M.NotUnlocked)
			end
			return travel(player, Config.SEA_2_PLACE_ID, Config.SPAWN_PART_SEA2)
		end
		return travel(player, Config.SEA_1_PLACE_ID, Config.SPAWN_PART_SEA1)
	end

	return fail(M.Invalid)
end

InteractFn.OnServerInvoke = function(player: Player, npcId: any, action: any)
	local ok, result = pcall(handleInteract, player, npcId, action)
	if ok then
		return result
	end
	warn("[Sea2] Lỗi xử lý tương tác: " .. tostring(result))
	return { ok = false, message = M.InternalError, kind = "error" }
end

-- ===== Boss rơi Map =====
local function isBossName(name: string): boolean
	return string.sub(name, 1, #Config.BOSS_NAME) == Config.BOSS_NAME
end

local function onBossKilled(player: Player, bossName: string, bossPosition: Vector3?)
	local progress = cache[player]
	if not progress or progress.Stage ~= Stage.Accepted or not isBossName(bossName) then
		return -- chưa nhận nhiệm vụ từ Traveler thì không rơi Map
	end
	if bossPosition then
		local npc = getNpc("Traveler")
		local npcPos = npc and instancePosition(npc)
		if not npcPos or (bossPosition - npcPos).Magnitude > Config.BOSS_ZONE_RADIUS then
			return -- Boss không ở War Island
		end
	end
	progress.Stage = Stage.HasMap
	giveMap(player)
	notify(player, M.MapDropped:format(Config.MAP_ITEM_NAME), "success")
	task.spawn(saveProgress, player)
end

BossKilled.Event:Connect(function(player: any, bossName: any, bossPosition: any)
	if typeof(player) == "Instance" and player:IsA("Player") and typeof(bossName) == "string" then
		onBossKilled(player, bossName, if typeof(bossPosition) == "Vector3" then bossPosition else nil)
	end
end)

if Config.USE_CREATOR_TAG_FALLBACK then
	local watched: { [Humanoid]: boolean } = {}
	local function watchBoss(model: Instance)
		if not model:IsA("Model") or not isBossName(model.Name) then
			return
		end
		local humanoid = model:FindFirstChildOfClass("Humanoid") or model:WaitForChild("Humanoid", 5)
		if not humanoid or watched[humanoid] then
			return
		end
		watched[humanoid] = true
		humanoid.Died:Once(function()
			local creator = humanoid:FindFirstChild("creator")
			local killer = creator and creator:IsA("ObjectValue") and creator.Value
			if killer and killer:IsA("Player") then
				onBossKilled(killer, model.Name, model:GetPivot().Position)
			end
		end)
	end
	Workspace.DescendantAdded:Connect(function(inst)
		if inst:IsA("Model") and isBossName(inst.Name) then
			task.spawn(watchBoss, inst)
		end
	end)
	for _, inst in Workspace:GetDescendants() do
		task.spawn(watchBoss, inst)
	end
end

-- ===== Người chơi vào / ra =====
local function applyArrival(player: Player, character: Model)
	if arrivalDone[player] then
		return
	end
	arrivalDone[player] = true
	local ok, joinData = pcall(function()
		return player:GetJoinData()
	end)
	local data = ok and joinData.TeleportData
	if typeof(data) ~= "table" then
		return
	end
	local name = data.SpawnPart
	if name ~= Config.SPAWN_PART_SEA1 and name ~= Config.SPAWN_PART_SEA2 then
		return -- chỉ chấp nhận tên Part nằm trong cấu hình
	end
	local part = Workspace:FindFirstChild(name, true)
	if part and part:IsA("BasePart") then
		task.wait()
		character:PivotTo(part.CFrame + Vector3.new(0, 4, 0))
	end
end

local function onCharacterAdded(player: Player, character: Model)
	applyArrival(player, character)
	-- Backpack bị reset khi hồi sinh: cấp lại Map nếu người chơi đang giữ nhiệm vụ ở bước có Map
	local progress = cache[player]
	if progress and progress.Stage == Stage.HasMap then
		giveMap(player)
	end
end

local function onPlayerAdded(player: Player)
	player.CharacterAdded:Connect(function(character)
		onCharacterAdded(player, character)
	end)
	local progress, isPersistent = loadProgress(player)
	if not progress then
		warn("[Sea2] Không tải được dữ liệu của " .. player.Name)
		return
	end
	cache[player] = progress
	persistent[player] = isPersistent
	if player.Character then
		onCharacterAdded(player, player.Character)
	end
end

local function release(player: Player)
	saveProgress(player)
	cache[player] = nil
	persistent[player] = nil
	lastAction[player] = nil
	traveling[player] = nil
	arrivalDone[player] = nil
end

Players.PlayerAdded:Connect(onPlayerAdded)
Players.PlayerRemoving:Connect(release)
for _, player in Players:GetPlayers() do
	task.spawn(onPlayerAdded, player)
end

game:BindToClose(function()
	local pending = 0
	for player in cache do
		pending += 1
		task.spawn(function()
			saveProgress(player)
			pending -= 1
		end)
	end
	local deadline = os.clock() + 25
	while pending > 0 and os.clock() < deadline do
		task.wait(0.2)
	end
end)
