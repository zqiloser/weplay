--!nonstrict
-- ModuleScript | Đặt tại: ReplicatedStorage > Sea2System > Config
-- Cấu hình chung cho Server và Client. Chỉ cần sửa các giá trị trong mục "CẤU HÌNH" bên dưới.

local Config = {}

-- ===== CẤU HÌNH =====
Config.SEA_1_PLACE_ID = 0          -- Place ID của Sea 1 (ĐIỀN ID thật, 0 = chưa cấu hình)
Config.SEA_2_PLACE_ID = 0          -- Place ID của Sea 2 (ĐIỀN ID thật, 0 = chưa cấu hình)
Config.STUDIO_SEA = 1              -- Khi test trong Studio (PlaceId không khớp) thì coi như đang ở Sea này

Config.REQUIRED_LEVEL = 2250       -- Level tối thiểu để nhận nhiệm vụ
Config.BOSS_NAME = "Seasoned Fishman" -- Tên Boss (so khớp phần đầu tên Model, vd "Seasoned Fishman [Lv. 2200]")
Config.BOSS_ZONE_RADIUS = 700      -- Boss phải bị hạ trong bán kính này quanh NPC Traveler (War Island)
Config.MAP_ITEM_NAME = "Map"       -- Tên vật phẩm nhiệm vụ
Config.MAP_TEMPLATE_NAME = "Sea2Map" -- (tuỳ chọn) Tool mẫu trong ServerStorage; không có thì Server tự tạo Tool "Map"

Config.NPC_TAG = "Sea2NPC"         -- Tag (CollectionService) gắn lên Model/Part của NPC
Config.NPC_ATTRIBUTE = "NpcId"     -- Attribute trên NPC, giá trị = khoá trong Config.NPCS bên dưới
Config.INTERACT_DISTANCE = 20      -- Khoảng cách tối đa (studs) từ người chơi tới NPC (Server kiểm tra lại)

Config.SPAWN_PART_SEA2 = "JapanIslandSpawn" -- Part/SpawnLocation trong Sea 2: nơi xuất hiện khi tới từ Sea 1
Config.SPAWN_PART_SEA1 = "WarIslandSpawn"   -- Part/SpawnLocation trong Sea 1: nơi xuất hiện khi quay về

Config.ACTION_COOLDOWN = 0.5       -- Giây giữa 2 lần tương tác của 1 người chơi
Config.TRANSITION_TIME = 1         -- Giây hiệu ứng tối màn hình trước khi dịch chuyển
Config.TELEPORT_RETRIES = 3        -- Số lần thử TeleportAsync
Config.TRAVEL_LOCK_TIMEOUT = 30    -- Giây tối đa khoá người chơi khi đang dịch chuyển

Config.DATASTORE_NAME = "Sea2Progress_v1"
Config.DATASTORE_RETRIES = 3
Config.STUDIO_MEMORY_FALLBACK = true -- Trong Studio, DataStore lỗi thì dùng bộ nhớ tạm (không lưu)

Config.USE_CREATOR_TAG_FALLBACK = true -- Tự theo dõi Boss chết qua Humanoid.creator (nếu hệ thống Boss của bạn dùng tag này)

-- Lấy Level người chơi. Sửa hàm này để nối với hệ thống Level của game.
function Config.GetLevel(player: Player): number
	local stats = player:FindFirstChild("PlayerStats")
	local lvl = stats and stats:FindFirstChild("lvl")
	if lvl and lvl:IsA("ValueBase") then
		return tonumber((lvl :: any).Value) or 0
	end
	return 0
end
-- ===== HẾT CẤU HÌNH =====

Config.Stage = { None = 0, Accepted = 1, HasMap = 2, Done = 3 }

-- Mỗi NPC: Sea = nằm ở Sea nào, Name = tên hiển thị, Actions = các hành động Server cho phép
Config.NPCS = {
	Traveler = { Sea = 1, Name = "Traveler", Actions = { Open = true, AcceptQuest = true, TurnIn = true, Travel = true } },
	ElitePirate = { Sea = 2, Name = "Elite Pirate", Actions = { Open = true, Travel = true } },
}

Config.Messages = {
	Invalid = "Yêu cầu không hợp lệ.",
	InternalError = "Có lỗi hệ thống, hãy thử lại sau.",
	DataNotReady = "Dữ liệu của bạn chưa tải xong, hãy chờ vài giây.",
	Busy = "Bạn đang dịch chuyển, vui lòng chờ.",
	TooFast = "Bạn thao tác quá nhanh.",
	WrongSea = "NPC này không ở khu vực này.",
	TooFar = "Bạn đứng quá xa NPC.",
	Dead = "Bạn không thể tương tác lúc này.",
	NeedLevel = "Bạn cần đạt Lv. %d để nhận nhiệm vụ (hiện tại Lv. %d).",
	QuestAccepted = "Đã nhận nhiệm vụ: hạ Boss %s và mang %s về cho Traveler.",
	QuestAlready = "Bạn đã nhận nhiệm vụ này rồi.",
	QuestNotAccepted = "Bạn chưa nhận nhiệm vụ từ Traveler.",
	NeedMap = "Bạn chưa có %s. Hãy hạ Boss %s trước.",
	QuestDone = "Hoàn thành nhiệm vụ! Bạn đã mở khoá Sea 2.",
	NotUnlocked = "Bạn chưa mở khoá Sea 2.",
	MapDropped = "Boss đã rơi %s! Hãy mang về cho Traveler.",
	TeleportFail = "Dịch chuyển thất bại (lỗi mạng), hãy thử lại.",
	NotConfigured = "Hệ thống dịch chuyển chưa được cấu hình Place ID.",
	Traveling = "Đang dịch chuyển...",
}

return Config
