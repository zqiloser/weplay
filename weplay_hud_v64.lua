-- WePlay HUD: 1 file cho mọi executor. Lỗi thì hiện chữ đỏ trên màn hình + tự copy (dán gửi lại là xong)
local NAME = "WePlay HUD"
local Players = game:GetService("Players")
local player = Players.LocalPlayer
local box
local function show(msg, bad)
    msg = NAME .. ": " .. tostring(msg)
    if bad then warn(msg) else print(msg) end
    pcall(function()
        if not box then
            local gui = Instance.new("ScreenGui")
            gui.Name = "WePlayBoot"
            gui.ResetOnSpawn = false
            gui.DisplayOrder = 999
            box = Instance.new("TextLabel")
            box.Size = UDim2.new(0.9, 0, 0, 120)
            box.Position = UDim2.new(0.05, 0, 0, 40)
            box.BackgroundColor3 = Color3.new(0, 0, 0)
            box.BackgroundTransparency = 0.2
            box.TextWrapped = true
            box.TextScaled = true
            box.Font = Enum.Font.SourceSansBold
            box.Parent = gui
            gui.Parent = player:WaitForChild("PlayerGui")
        end
        box.TextColor3 = bad and Color3.new(1, 0.3, 0.3) or Color3.new(0.4, 1, 0.4)
        box.Size = bad and UDim2.new(0.9, 0, 0, 120) or UDim2.new(0, 260, 0, 28)
        box.Position = bad and UDim2.new(0.05, 0, 0, 40) or UDim2.new(0.5, -130, 0, 4)
        box.Text = msg
    end)
    if bad and setclipboard then pcall(setclipboard, msg) end
end
setclipboard = setclipboard or toclipboard or set_clipboard or (Clipboard and Clipboard.set) or nil
show("đang nạp...")
local started = os.clock()
local loaded = false
task.spawn(function()
local ok, e = xpcall(function(...)


local CONFIG = {
AutoFarm = false,
AutoDungeon = true, -- tự đặt theo mục đang chạy (Dungeon / Farm Lv), script mở lên không mục nào chạy
DungeonDifficulty = "Normal",











SmartDifficulty = true,
SmartLevels = {"Easy", "Normal", "Hard"},
SmartByPlayers = {"Easy", "Easy", "Normal", "Hard", "Hard", "Hard"},
SmartSlow = 240,
SmartGap = 60,
SmartStay = 180,
SmartClearGap = 3,
SmartPadRadius = nil,
DungeonMinY = 5000,
SelectEvery = 3,
FarmRange = 5000,
AutoLevel = true,
AutoQuest = true,
AutoSea2 = true,
M1Fruit = true, -- Farm Lv: spam đánh thường + chiêu của trái / kiếm / melee (mục Dungeon luôn spam cả ba)
M1Sword = true,
M1Melee = true,
StatMelee = false,
StatSword = false,
StatFruit = false,
StatDefense = false,
LevelAhead = 5,
LevelSpread = 3,
HoverHeight = 8,
AutoDodge = true,





DungeonStyle = 1,
Style2 = {HealSword = true, HealSelfBelow = 0.8, HealMateAlso = 1, HealTeamBelow = 0.8, MobLowHpFly = true, BossLowHpRetreat = true},
RaceBelow = 0.9,
RaceMode = "on",
RaceKey = "RC",
RaceCooldown = 58,
RaceRetry = 4,
BossFlyUp = false,
DodgeFlyUp = true,




MobDodgeHp = 0.5,




MobDodge = false,
DodgeHeight = 120,
DodgeTime = 1,
DodgeRange = 60,
TeleDetect = 30,
TeleDangerTime = 2,
PrintDodgeAnims = true,
LowHpPercent = 0.3,
RecoverPercent = 0.3,



MobLowHpFly = false,
LowHpHeight = 120,



BigAttacks = {["5662991217"] = 2.5, ["138126660188153"] = 2.5},




LearnBigAttacks = true,
LearnPercent = 0.08,
LearnPullPercent = 0.03,
LearnMax = 20,
ForgetLearned = false,
BigDodgeHeight = 250,
BigDodgeRange = 400,


BigDodgeMethods = {"near", "mid"},









GrabNear = true,





BigDodgeMidRange = 170,
BigDodgeMidUp = 60,



NearSwitch = true,




BigDodgeNearBoss = {["Veyzor"] = true},














BigDodgeKeep = {far = 0.3, high = 0.4, near = 1, stay = 1, mid = 0.5},




BigDodgeHpSec = 150,
BigDodgeHpFloor = 0.3,



BigDodgeReserve = 0.1,
BigDodgePrior = {far = 0.018, high = 0.032, near = 0.016, stay = 0.035, mid = 0.013},
BigDodgePriorN = 1,
BigDodgeNearHit = 0.5,



BigDodgePerBoss = true,




BigDodgeTryHp = 0.6,
BigDodgeTrySec = 0.5,
BigDodgeTryRisk = 0.2,
BigDodgeTryMax = 3,



BigDodgeLowNearN = 1,
BigDodgeUnknownRisk = 0.15,



BigDodgeCut = true,
BigDodgeCutStep = 0.1,
BigDodgeCutMin = 0.5,
BigDodgeCutBack = 0.25,
BigDodgeCutHp = 0.6,



Rhythm = true,
DodgeLead = 0.35,
DodgeTail = 0.4,
RhythmMinDmg = 0.01,


PredictNoSignal = true,
PredictPercent = 0.05,
PredictLead = 1,
PredictTail = 1.5,
PredictMinGap = 8,
PredictMax = 6,
HighRadius = 40,
BossOrbit = true,







BossHpRanges = {},
BossHpBack = 0.05,
BossKite = false,
BossRange = 80,
BossArc = 100,
BossLowHpRange = 400,



NoRetreat = {["Veyzor"] = true},


BossLowHpRetreat = false,
RetreatCheck = 8,
PullDetect = 10,


AntiGrab = true,
HostileMovers = {"StunBV", "FreezeBV", "TornadoBV"},
GrabDodgeTime = 1.3,
HopTargets = 3,
HopDelay = 0.05,
HopRange = 500,


GatherMobs = true,
GatherRange = 300,
GatherMax = 10,
GatherRadius = 4,
GatherBossRatio = 5,
GatherGiveUp = 200,









StanceLearn = true,
Stances = {
sau = {back = 10, up = 8},
yen = {back = 10, up = 8, orbit = false},
sat = {back = 4, up = 2},
duoi = {back = 3, up = -5},
tren = {back = 2, up = 16},


truoc = {back = -8, up = 6, orbit = false},
},
StanceOrder = {"truoc", "sau", "yen", "sat", "duoi"},


StanceSlice = 4,
StanceMinTry = 8,
StanceExploreHp = 0.6,
StanceReserve = 0.15,
StanceExplore = 0.1,




ChainBreak = true,
ChainBreakPercent = 0.035,
ChainBreakWindow = 1.5,
ChainBreakHits = 3,
ChainBreakTime = 1.5,




ResetAfterClear = true,
FinalBoss = {Normal = "Veyzor"},


ResetDelay = 1,




WaveGapReset = true,
WaveGap = 3,
WaveEndDelay = 2,
StuckReset = 45,
AimDistance = 10,
SilentAim = true,





SmartAim = true,
SmartAimKinds = {"Power", "Sword"},
SmartAimSweep = 45,
SmartAimStep = 5,
SmartAimRange = 60,
SmartAimWidth = 10,
SmartAimSplash = 20,
M1Delay = 0.067,


WeaponRefresh = 0.3,
M1Kinds = {"Sword", "Combat", "Power"},
SkillDelay = 0.05,
HoldTime = 0.05,




SkillRotate = true,
CycleDelay = 0.035,
ToggleKey = Enum.KeyCode.RightControl,
MainWeapon = "Sword",









HealSword = false,
HealNames = {"scepter"},



HealFromInventory = true,
HealSwordName = "Scepters of Flame",
HealInvWait = 1.5,
HealKey = "Z",
HealSelfBelow = 0.8,

HealTeamBelow = 0.5,
HealMateAlso = 0.8,
HealTeamRange = 300,
HealEquip = 0.1,
HealHold = 1,


HealPresses = 2,
HealSafeUp = 150,
HealStay = 0,
HealDone = 0.9,
HealCheck = 4,
HealCooldown = 62,


HealRetry = 5,
HealMinGain = 0.03,
SkillKeys = {
Sword = {"Z", "X"},
Combat = {"Z", "X", "C", "V", "E"},
Power = {"Z", "X", "C", "E"},
},
}

local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")
local player = Players.LocalPlayer
local mouse = player:GetMouse()

-- Chống văng AFK 20 phút: Roblox bắn Idled trước khi kick, giả lập 1 cú click để reset bộ đếm
pcall(function()
local VirtualUser = game:GetService("VirtualUser")
player.Idled:Connect(function()
pcall(function()
VirtualUser:CaptureController()
VirtualUser:ClickButton2(Vector2.new())
end)
end)
end)

local Remotes = ReplicatedStorage:WaitForChild("Chest"):WaitForChild("Remotes")
local Functions = Remotes:WaitForChild("Functions")
local Events = Remotes:WaitForChild("Events")
local SkillAction = Functions:WaitForChild("SkillAction")
local SelectDungeon = Functions:WaitForChild("SelectDungeon")
local KenEvent = Functions:WaitForChild("KenEvent")
local ArmamentEvent = Events:WaitForChild("Armament")


local env = (getgenv and getgenv()) or _G
local RUN_ID = os.clock()
env.WePlayRunId = RUN_ID
env.WePlayConfig = CONFIG
env.WePlayVersion = 64
local function running() return env.WePlayRunId == RUN_ID end

local currentTarget = nil
local hopGroup = {}
local bossOnly = false
local dodgeUntil = 0
local bigUntil = 0
local bigFrom = 0
local lowHp = false

local style = {}
function style.set(s)
CONFIG.DungeonStyle, env.WePlayStyle = s, s
if s == 2 and not style.saved then
style.saved = {}
for k, v in pairs(CONFIG.Style2 or {}) do style.saved[k] = CONFIG[k]; CONFIG[k] = v end
elseif s ~= 2 and style.saved then
for k, v in pairs(style.saved) do CONFIG[k] = v end
style.saved = nil
end
end
style.set(env.WePlayStyle or CONFIG.DungeonStyle)


function style.dodge() return CONFIG.AutoDodge and lowHp and CONFIG.Mode ~= "level" end -- Farm Lv chỉ dồn damage, không né

local healApi = {busy = false, skip = function() return false end, isTool = function() return false end}
local orbitStep = 0
local highAngle = 0
local kiteAngle = 0
local bossTier = nil
local lastStance = nil
local bigMethod = "high"
local lastSetPos, lastSetRoot = nil, nil
local displacedAt, pulledAt = -math.huge, -math.huge
local returnPos = nil
local kills, farmTime = 0, 0
local dodgeStats = {anim = 0, tele = 0, flyUp = 0, big = 0,
aimCasts = 0, aimSwitch = 0, aimExtra = 0,
displaced = 0, pulls = 0,
grabs = 0, grabNames = {},
bigSrc = {}, timed = 0,
bossTele = 0, predicted = 0, rhythmRec = 0,
gatherOwned = 0, gatherNotOwned = 0, gatherHeld = 0}
env.WePlayStats = dodgeStats




local RHYTHM_FILE = "WePlayHUD_nhip_chieu.json"
local rhythm = env.WePlayRhythm
if CONFIG.ForgetLearned then
rhythm = {}
if writefile then pcall(writefile, RHYTHM_FILE, "{}") end
elseif not rhythm then
local ok, data = pcall(function() return HttpService:JSONDecode(readfile(RHYTHM_FILE)) end)
rhythm = (ok and type(data) == "table") and data or {}
end
for _, k in ipairs({"sig", "cycle", "noRetreat"}) do
if type(rhythm[k]) ~= "table" then rhythm[k] = {} end
end
env.WePlayRhythm = rhythm
dodgeStats.rhythm = rhythm

local function saveRhythm()
if writefile then pcall(writefile, RHYTHM_FILE, HttpService:JSONEncode(rhythm)) end
end

do
local nSig, nCycle, noBack = 0, 0, {}
for _ in pairs(rhythm.sig) do nSig = nSig + 1 end
for _ in pairs(rhythm.cycle) do nCycle = nCycle + 1 end
for name, v in pairs(CONFIG.NoRetreat or {}) do if v then table.insert(noBack, name) end end
for name in pairs(rhythm.noRetreat) do
if not (CONFIG.NoRetreat and CONFIG.NoRetreat[name]) then table.insert(noBack, name) end
end
table.sort(noBack)
print(string.format("[WePlay HUD] Nhịp chiêu đã học: %d dấu hiệu | đòn không dấu hiệu: %d boss | máu thấp không lùi: %s",
nSig, nCycle, #noBack > 0 and table.concat(noBack, ", ") or "(không)"))
end



local STANCE_FILE = "WePlayHUD_kieu_dung.json"
local STANCE_NAMES = {sau = "sau lưng", yen = "sau lưng, đứng yên", sat = "sát lưng", duoi = "dưới thấp", tren = "trên đầu",
truoc = "trước mặt, đứng yên (như Wukong)"}
local stanceData = env.WePlayStance
if CONFIG.ForgetLearned then
stanceData = {}
if writefile then pcall(writefile, STANCE_FILE, "{}") end
elseif not stanceData then
local ok, data = pcall(function() return HttpService:JSONDecode(readfile(STANCE_FILE)) end)
stanceData = (ok and type(data) == "table") and data or {}
end
env.WePlayStance = stanceData
dodgeStats.stanceData = stanceData
dodgeStats.stanceSlices, dodgeStats.chainBreaks = 0, 0
dodgeStats.resets = 0

dodgeStats.bigLog, dodgeStats.nearTries, dodgeStats.cutLess, dodgeStats.cutMore = {}, 0, 0, 0
local stance = nil
local stanceRun = nil
local stanceBossHp, stanceMyHp, stanceLastAt = nil, nil, nil

local function saveStance()
if writefile then pcall(writefile, STANCE_FILE, HttpService:JSONEncode(stanceData)) end
end

local function stanceRow(boss, key)
local b = stanceData[boss]
local r = type(b) == "table" and b[key]
return (type(r) == "table" and (tonumber(r.t) or 0) > 0) and r or nil
end



local function stanceScore(r, hp, bossLeft)
if not r then return nil end
local dps, loss = (r.dmg or 0) / r.t, (r.loss or 0) / r.t
if dps <= 0 then return 0 end
local budget = math.max((hp or 1) - CONFIG.StanceReserve, 0.05)
local lose = loss / dps * math.max(bossLeft or 1, 0.05)
return dps * math.max(0.05, 1 - lose / budget)
end

local function stanceKeys()
local keys = {}
for _, k in ipairs(CONFIG.StanceOrder or {}) do
if type(CONFIG.Stances) == "table" and type(CONFIG.Stances[k]) == "table" then table.insert(keys, k) end
end
return keys
end



local function chooseStance(boss, hp, bossLeft)
local keys = stanceKeys()
if #keys == 0 then return nil, false end
local explore = (hp or 1) >= CONFIG.StanceExploreHp
if explore then
for _, k in ipairs(keys) do
local r = stanceRow(boss, k)
if not r or r.t < CONFIG.StanceMinTry then return k, true end
end
end
local best, bestScore = nil, -1
for _, k in ipairs(keys) do
local sc = stanceScore(stanceRow(boss, k), hp, bossLeft)
if sc and sc > bestScore then best, bestScore = k, sc end
end
if not best then return keys[1], false end
if explore and math.random() < CONFIG.StanceExplore then
local pick, pickT = nil, math.huge
for _, k in ipairs(keys) do
local r = stanceRow(boss, k)
local sc = stanceScore(r, hp, bossLeft)

if k ~= best and sc and (sc >= bestScore * 0.5 or r.t < CONFIG.StanceMinTry * 3) and r.t < pickT then pick, pickT = k, r.t end
end
if pick then return pick, true end
end
return best, false
end


local function bestStance(boss)
local best, bestScore = nil, -1
for _, k in ipairs(stanceKeys()) do
local sc = stanceScore(stanceRow(boss, k), 1, 1)
if sc and sc > bestScore then best, bestScore = k, sc end
end
return best
end


local function finishStance()
local r0 = stanceRun
stanceRun = nil
if not (r0 and r0.t >= 1) then return end
if type(stanceData[r0.boss]) ~= "table" then stanceData[r0.boss] = {} end
local r = stanceData[r0.boss][r0.key]
if type(r) ~= "table" then
r = {t = 0, dmg = 0, loss = 0, n = 0}
stanceData[r0.boss][r0.key] = r
end
r.t, r.dmg, r.loss, r.n = (r.t or 0) + r0.t, (r.dmg or 0) + r0.dmg, (r.loss or 0) + r0.loss, (r.n or 0) + 1
dodgeStats.stanceSlices = dodgeStats.stanceSlices + 1
saveStance()
end

do
local parts = {}
for boss, b in pairs(stanceData) do
local best = type(b) == "table" and bestStance(boss)
if best then table.insert(parts, boss .. ": " .. (STANCE_NAMES[best] or best)) end
end
table.sort(parts)
print("[WePlay HUD] Kiểu đứng đánh boss đã nghiên cứu: " .. (#parts > 0 and table.concat(parts, ", ") or "(chưa có, sẽ tự thử)"))
end

local function getCharacter()
local char = player.Character
if not char then return nil, nil, nil end
return char, char:FindFirstChildOfClass("Humanoid"), char:FindFirstChild("HumanoidRootPart")
end

local function getRoot(model)
return model:FindFirstChild("HumanoidRootPart") or model.PrimaryPart or model:FindFirstChildWhichIsA("BasePart")
end

local function isAlive(model)
local hum = model and model.Parent and model:FindFirstChildOfClass("Humanoid")
return hum ~= nil and hum.Health > 0
end

local function farming()
return CONFIG.AutoFarm and isAlive(currentTarget)
end


local function allowHigh()
return CONFIG.BossFlyUp or not bossOnly
end


local function guessFly()
return CONFIG.DodgeFlyUp and allowHigh() and (bossOnly or (dodgeStats.hpRatio or 1) < (CONFIG.MobDodgeHp or 1.01))
end


local function bigOn(now)
now = now or os.clock()
return now >= bigFrom and now < bigUntil
end

local function hpTiers()
local tiers = CONFIG.BossHpRanges
return type(tiers) == "table" and #tiers > 0 and tiers or nil
end


local function bossRange()
local tiers = hpTiers()
if tiers then
local t = tiers[math.min(bossTier or 1, #tiers)]
return t and t[2] or 0
end
return CONFIG.BossKite and CONFIG.BossRange or 0
end


local function updateTier(ratio)
local tiers = hpTiers()
if not (tiers and ratio) then bossTier = nil return end
local want = #tiers
for i, t in ipairs(tiers) do
if ratio >= t[1] then want = i break end
end
if not bossTier or bossTier > #tiers or want >= bossTier then
bossTier = want
else
local back = CONFIG.BossHpBack or 0
while bossTier > want and ratio >= tiers[bossTier - 1][1] + back do bossTier = bossTier - 1 end
end
end


local function retreatOk()
if CONFIG.BossLowHpRetreat == false then return false end
if CONFIG.DungeonStyle == 2 then return true end
local name = dodgeStats.bossName
if not name then return true end
if type(CONFIG.NoRetreat) == "table" and CONFIG.NoRetreat[name] then return false end
return not rhythm.noRetreat[name]
end


local function kiteRange()
if not bossOnly or CONFIG.BossFlyUp then return nil end
if bigOn() then
if bigMethod == "far" then return CONFIG.BigDodgeRange end
if bigMethod == "mid" then return CONFIG.BigDodgeMidRange end
if bigMethod == "near" then return nil end

end
if lowHp and retreatOk() then return CONFIG.BossLowHpRange end
local r = bossRange()
if r and r > 0 then return r end
end

local function kiting()
return kiteRange() ~= nil
end


local function highMode()
local now = os.clock()
if bigOn(now) and bigMethod == "high" then return CONFIG.BigDodgeHeight end
if lowHp and allowHigh() and (bossOnly or CONFIG.MobLowHpFly ~= false) then return CONFIG.LowHpHeight end
if now < dodgeUntil and allowHigh() then return CONFIG.DodgeHeight end
end


local function nextKiteAngle(prev)
local arc = math.rad(CONFIG.BossArc)
local a = prev
for _ = 1, 6 do
a = (math.random() * 2 - 1) * arc
if math.abs(a - prev) >= math.rad(30) then break end
end
return a
end


local ORBIT_ANGLES = {0, math.pi / 2, -math.pi / 2}

local function mobName(m)
return (m.Name:gsub("%s*%[.-%]", ""))
end

local function cleanName(name)
return (tostring(name or ""):gsub("%s*%[.-%]", ""))
end


local function bossKey(id, boss)
if not (CONFIG.BigDodgePerBoss and type(id) == "string" and type(boss) == "string" and boss ~= "") then return nil end
if id:find(boss, 1, true) then return nil end
return boss .. "|" .. id
end


local function sigOf(id, bk)
local r = bk and rhythm.sig[bk]
if type(r) == "table" and (r.n or 0) >= 1 then return r end
r = id and rhythm.sig[id]
return type(r) == "table" and r or nil
end


local lastBoss = nil
local fight = nil
local function updateBoss()
local m = bossOnly and isAlive(currentTarget) and currentTarget
if not m then
dodgeStats.bossName, dodgeStats.bossRange = nil, nil
return
end
local name = mobName(m)
dodgeStats.bossName = name
local r = bossRange()
if m ~= lastBoss then
lastBoss = m
fight = {model = m, name = name, start = os.clock(), preds = 0}
print("[WePlay HUD] Còn 1 con:", name, r > 0 and ("| đứng cách " .. r .. " studs") or "| đánh gần",
dodgeStats.hpRatio and string.format("| máu %d%%", math.floor(dodgeStats.hpRatio * 100 + 0.5)) or "",
retreatOk() and "" or "| máu thấp vẫn đánh gần (lùi xa vô ích)")
end
fight.seen = os.clock()

dodgeStats.bossRange = (lowHp and not CONFIG.BossFlyUp and retreatOk()) and CONFIG.BossLowHpRange or r
end




local function stanceStop()
finishStance()
stance, stanceBossHp, stanceMyHp, stanceLastAt = nil, nil, nil, nil
dodgeStats.stance, dodgeStats.stanceExplore = nil, false
end

local function stanceStep(now, hum, active)
local f = fight
if not (CONFIG.StanceLearn and bossOnly and f and f.model == currentTarget and isAlive(currentTarget)) then
if stance or stanceRun then stanceStop() end
return
end
local dt = stanceLastAt and math.clamp(now - stanceLastAt, 0, 0.25) or 0
stanceLastAt = now
local bossHum = currentTarget:FindFirstChildOfClass("Humanoid")
local bhp, bmax = bossHum and bossHum.Health, bossHum and math.max(bossHum.MaxHealth, 1) or 1
local mhp, mmax = hum and hum.Health, hum and math.max(hum.MaxHealth, 1) or 1
local dmg = (bhp and stanceBossHp and bhp < stanceBossHp) and (stanceBossHp - bhp) / bmax or 0
local loss = (mhp and stanceMyHp and mhp < stanceMyHp) and (stanceMyHp - mhp) / mmax or 0
stanceBossHp, stanceMyHp = bhp, mhp
local run = stanceRun
if run and run.boss ~= f.name then
finishStance()
run = nil
end
if run then
run.age = run.age + dt
if active then run.t, run.dmg, run.loss = run.t + dt, run.dmg + dmg, run.loss + loss end
local hp = dodgeStats.hpRatio or 1
if run.age >= CONFIG.StanceSlice or (run.explore and (hp < CONFIG.StanceExploreHp or run.loss >= 0.1)) then
finishStance()
run = nil
end
end
if not run then
local key, explore = chooseStance(f.name, dodgeStats.hpRatio, bhp and bhp / bmax)
if key and key ~= stance then
local r = stanceRow(f.name, key)
print(string.format("[WePlay HUD] Kiểu đứng đánh %s: %s%s", f.name, STANCE_NAMES[key] or key,
explore and string.format(" (đang thử, đã đo %.0f/%s giây)", r and r.t or 0, tostring(CONFIG.StanceMinTry))
or r and string.format(" (boss mất %.2f%%/giây, mình mất %.2f%%/giây)", r.dmg / r.t * 100, r.loss / r.t * 100) or ""))
end
stance = key
stanceRun = key and {boss = f.name, key = key, age = 0, t = 0, dmg = 0, loss = 0, explore = explore} or nil
end
dodgeStats.stance, dodgeStats.stanceExplore = stance, stanceRun and stanceRun.explore or false
end


local function stanceLabel()
if not stance then return "" end
return " [" .. (STANCE_NAMES[stance] or stance) .. ((stanceRun and stanceRun.explore) and ", đang thử" or "") .. "]"
end


local function inDungeon()
local _, _, myRoot = getCharacter()
return myRoot ~= nil and myRoot.Position.Y > CONFIG.DungeonMinY
end



local function levelOf(inst, byName)
for _, k in ipairs({"Level", "Lvl", "lvl", "Lv", "Cấp"}) do
local v = inst:GetAttribute(k)
local c = inst:FindFirstChild(k)
v = tonumber(v) or (c and c:IsA("ValueBase") and tonumber(c.Value))
if v then return v end
end
if byName then return tonumber(inst.Name:match("[Ll][Vv]%.?%s*(%d+)") or inst.Name:match("[Cc]ấp%s*(%d+)") or inst.Name:match("%[(%d+)%]")) end
end
local function myLevel()
local lv = levelOf(player)
for _, f in ipairs({"PlayerStats", "leaderstats", "Data", "PlayerData", "Stats"}) do
if lv then break end
local c = player:FindFirstChild(f)
lv = c and levelOf(c)
end
return lv
end
local function mobBase(name) return (name:gsub("%s*%[.-%]%s*$", "")) end
-- quái của quest đang làm: CurrentQuest có dạng "Kill 4 Sand Bandit"
local function questTarget()
local cq = player:FindFirstChild("CurrentQuest")
local v = cq and cq.Value
return type(v) == "string" and v:match("^Kill%s+%d+%s+(.+)$") or nil
end
local lastLvLog
local function scanEnemies(fromPos, maxDist)
local char = player.Character
local folder = Workspace:FindFirstChild(CONFIG.AutoDungeon and "MOB" or "Monster")
if not folder then return {} end

local list = {}
for _, obj in ipairs(folder:GetDescendants()) do
if obj:IsA("Humanoid") and obj.Health > 0 then
local model = obj.Parent
local enemyRoot = model and model ~= char and getRoot(model)
if enemyRoot then
local dist = (fromPos - enemyRoot.Position).Magnitude
if dist < maxDist then table.insert(list, {model = model, pos = enemyRoot.Position, dist = dist, lv = levelOf(model, true) or levelOf(obj)}) end
end
end
end
local on = CONFIG.AutoLevel and CONFIG.Mode == "level"
local me = on and myLevel()
if on and not me and lastLvLog ~= "nome" then lastLvLog = "nome"; warn("[WePlay HUD] AutoLevel: không đọc được level của mình, farm quái gần nhất") end
if on and CONFIG.AutoQuest then
local qt, q = questTarget(), {}
if qt then
for _, e in ipairs(list) do
local b = mobBase(e.model.Name)
if b ~= "" and (qt:find(b, 1, true) == 1 or b:find(qt, 1, true) == 1) then q[#q + 1] = e end
end
if #q > 0 then return q end -- shortcut: quest đang làm mà không thấy quái đó thì rơi về lọc theo level
if lastLvLog ~= "noq|" .. qt then lastLvLog = "noq|" .. qt; warn("[WePlay HUD] Quest '" .. qt .. "': không có quái này trong Workspace.Monster (chưa tải hoặc ở đảo khác), tạm đánh quái khác") end
end
end
if not me then return list end
-- AutoLevel: đánh quái cao nhất mà mình còn đánh nổi (<= level mình + LevelAhead); lên max thì tự ở lại quái cao nhất
local cap, best, low = me + CONFIG.LevelAhead, nil, nil
for _, e in ipairs(list) do
if e.lv then
low = math.min(low or e.lv, e.lv)
if e.lv <= cap then best = math.max(best or e.lv, e.lv) end
end
end
if not low then
if lastLvLog ~= "nomob" then lastLvLog = "nomob"; warn("[WePlay HUD] AutoLevel: không đọc được level quái, farm quái gần nhất") end
return list
end -- shortcut: không đọc được level quái thì đánh như cũ
best = best or low
if lastLvLog ~= me .. "|" .. best then
lastLvLog = me .. "|" .. best
print(string.format("[WePlay HUD] AutoLevel: level mình %d -> đánh quái level %d", me, best))
end
local out = {}
for _, e in ipairs(list) do
if e.lv and e.lv >= best - CONFIG.LevelSpread and e.lv <= math.max(cap, best) then table.insert(out, e) end
end
return out
end


local function getNearestEnemies(n, fromPos, maxDist)
local list = scanEnemies(fromPos, maxDist)
table.sort(list, function(a, b) return a.dist < b.dist end)
local out = {}
for k = 1, math.min(n, #list) do out[k] = list[k].model end
return out
end


local function getNearestEnemy()
local _, _, rootPart = getCharacter()
if not rootPart then return nil end
return getNearestEnemies(1, rootPart.Position, (CONFIG.AutoDungeon or CONFIG.Mode == "level") and math.huge or CONFIG.FarmRange)[1]
end


local function aimAt(target)
local _, _, myRoot = getCharacter()
local from = myRoot and myRoot.Position or Workspace.CurrentCamera.CFrame.Position
if (target - from).Magnitude < 0.01 then return CFrame.new(target) end
return CFrame.lookAt(target, target + (target - from).Unit)
end


local function aimCFrame()
local root = currentTarget and getRoot(currentTarget)
if not root then return nil end
return aimAt(root.Position)
end


local smartMobs = {}

local smartAngle, smartExtra, smartAt, smartFor = 0, 0, -math.huge, nil


local function yawRotate(v, a)
local c, s = math.cos(a), math.sin(a)
return Vector3.new(v.X * c - v.Z * s, v.Y, v.X * s + v.Z * c)
end



local function smartHits(from, aim, mobs, target)
local offset = aim - from
local len = offset.Magnitude
if len < 0.01 then return 0, false end
local dir = offset / len
local pathLen = math.max(CONFIG.SmartAimRange, len)
local count, targetOnPath = 0, false
for _, q in ipairs(mobs) do
local rel = q.pos - from
local along = rel:Dot(dir)
local onPath = along > 0 and along <= pathLen and (rel - dir * along).Magnitude <= CONFIG.SmartAimWidth
if onPath or (q.pos - aim).Magnitude <= CONFIG.SmartAimSplash then count = count + 1 end
if onPath and q.model == target then targetOnPath = true end
end
return count, targetOnPath
end






local function bestAngle(from, targetPos, mobs, target)
local base = targetPos - from
local reach = math.max(CONFIG.SmartAimRange, base.Magnitude) + CONFIG.SmartAimSplash
local near = {}
for _, q in ipairs(mobs) do
if (q.pos - from).Magnitude <= reach then table.insert(near, q) end
end
if #near < 2 then return 0, 0 end
local straight = smartHits(from, targetPos, near, target)
local best, bestCount = 0, straight
local step = math.max(CONFIG.SmartAimStep, 1)
for deg = step, CONFIG.SmartAimSweep, step do
for _, a in ipairs({math.rad(deg), -math.rad(deg)}) do
local count, onPath = smartHits(from, from + yawRotate(base, a), near, target)
if onPath and count > bestCount then best, bestCount = a, count end
end
end
return best, bestCount - straight
end

local function smartKind(kind)
return CONFIG.SmartAim and table.find(CONFIG.SmartAimKinds or {}, kind) ~= nil
end


local function smartAimCFrame(count)
local root = currentTarget and getRoot(currentTarget)
if not root then return nil end
local _, _, myRoot = getCharacter()
local angle, extra = 0, 0
if CONFIG.SmartAim and myRoot and #smartMobs > 1 then
angle, extra = bestAngle(myRoot.Position, root.Position, smartMobs, currentTarget)
end
smartAngle, smartExtra, smartAt, smartFor = angle, extra, os.clock(), currentTarget
if count then
dodgeStats.aimCasts = dodgeStats.aimCasts + 1
if angle ~= 0 then
dodgeStats.aimSwitch = dodgeStats.aimSwitch + 1
dodgeStats.aimExtra = dodgeStats.aimExtra + extra
end
end
if angle == 0 then return aimAt(root.Position) end
return aimAt(myRoot.Position + yawRotate(root.Position - myRoot.Position, angle))
end


local function smartAimPoint(root)
local _, _, myRoot = getCharacter()
if smartAngle ~= 0 and smartFor == currentTarget and myRoot and os.clock() - smartAt < 0.5 then
return myRoot.Position + yawRotate(root.Position - myRoot.Position, smartAngle)
end
return root.Position
end

task.spawn(function()
while running() do
task.wait(0.15)
local _, _, myRoot = getCharacter()
if CONFIG.SmartAim and farming() and myRoot then
smartMobs = scanEnemies(myRoot.Position, math.huge)
else
smartMobs, smartAngle = {}, 0
end
end
end)



local retreatRec = nil
local function checkRetreat(on, now)
local name, hp = dodgeStats.bossName, dodgeStats.hpRatio
if not (on and name and hp) then retreatRec = nil return end
if not retreatRec or retreatRec.name ~= name then
retreatRec = {name = name, start = now, hp = hp}
return
end
if now - retreatRec.start < (CONFIG.RetreatCheck or 8) then return end
if hp <= retreatRec.hp then
rhythm.noRetreat[name] = true
saveRhythm()
print(string.format("[WePlay HUD] Lùi xa %s vô ích (máu %d%% -> %d%% sau %s giây): từ giờ máu thấp vẫn đánh gần",
name, math.floor(retreatRec.hp * 100 + 0.5), math.floor(hp * 100 + 0.5), tostring(CONFIG.RetreatCheck or 8)))
retreatRec = nil
else
retreatRec = {name = name, start = now, hp = hp}
end
end


local hoverConn
hoverConn = RunService.Heartbeat:Connect(function()
if not running() then hoverConn:Disconnect() return end
if healApi.busy then lastSetPos = nil return end
if not farming() then
dodgeStats.retreat, dodgeStats.mode, lastSetPos = false, nil, nil
if stance or stanceRun then stanceStop() end


if returnPos and CONFIG.AutoFarm then
local _, _, myRoot = getCharacter()

if myRoot and inDungeon() and ((myRoot.Position - returnPos).Magnitude > 60 or myRoot.Position.Y < returnPos.Y - 1) then
myRoot.CFrame = CFrame.new(returnPos + Vector3.new(0, 5, 0))
myRoot.AssemblyLinearVelocity = Vector3.zero
end
returnPos = nil
end
return
end
local enemyRoot = getRoot(currentTarget)
local _, hum, myRoot = getCharacter()
if not (enemyRoot and myRoot) then lastSetPos = nil return end
if myRoot ~= lastSetRoot then lastSetPos, lastSetRoot = nil, myRoot end
local now = os.clock()
local target = enemyRoot.Position
returnPos = target


if lastSetPos then
local moved = (myRoot.Position - lastSetPos).Magnitude
if moved > CONFIG.PullDetect then
if now - displacedAt > 1 then dodgeStats.displaced = dodgeStats.displaced + 1 end
displacedAt = now
local toward = (lastSetPos - target).Magnitude - (myRoot.Position - target).Magnitude > 20
if toward then
if now - pulledAt > 1 then dodgeStats.pulls = dodgeStats.pulls + 1 end
pulledAt = now
end
dodgeStats.displacedAt, dodgeStats.displaceMoved, dodgeStats.displaceToward = now, moved, toward
end
end



if hum and hum.MaxHealth > 0 then
local ratio = hum.Health / hum.MaxHealth
if CONFIG.Mode == "level" then lowHp = false -- Farm Lv: không lùi/bay lên khi máu thấp
elseif ratio < math.min(CONFIG.LowHpPercent, 0.3) then lowHp = true
elseif ratio >= CONFIG.RecoverPercent then lowHp = false end
updateTier(ratio)
dodgeStats.hpRatio = ratio

if bossOnly and not CONFIG.BossFlyUp then
local r = bossRange()
local stance = lowHp and (retreatOk() and ("máu thấp: lùi xa " .. tostring(CONFIG.BossLowHpRange) .. " chờ hồi máu")
or "máu thấp: vẫn đánh gần (lùi xa boss này vô ích)")
or r > 0 and ("đánh boss cách " .. r .. " studs") or "đánh boss gần"
if lastStance and stance ~= lastStance then
print(string.format("[WePlay HUD] Máu %d%% -> %s", math.floor(ratio * 100 + 0.5), stance))
end
lastStance = stance
else
lastStance = nil
end
end

dodgeStats.lowHp = lowHp
local retreating = lowHp and bossOnly and not CONFIG.BossFlyUp and retreatOk()
dodgeStats.retreat = retreating
checkRetreat(retreating, now)

local highH = highMode()
local range = not highH and kiteRange()
local height = highH or (range and bigMethod == "mid" and bigOn(now) and CONFIG.BigDodgeMidUp) or CONFIG.HoverHeight


stanceStep(now, hum, not highH and not range and not lowHp and (not bigOn(now) or bigMethod == "near" or bigMethod == "stay"))
local pos
if highH and CONFIG.HighRadius > 0 then

pos = target + Vector3.new(math.cos(highAngle), 0, math.sin(highAngle)) * CONFIG.HighRadius
+ Vector3.new(0, height, 0)
elseif range then

local look = (CFrame.Angles(0, kiteAngle, 0) * enemyRoot.CFrame).LookVector
pos = target - look * range + Vector3.new(0, height, 0)
else

local st = bossOnly and stance and CONFIG.Stances[stance]

local angle = (st and st.orbit == false) and 0 or ORBIT_ANGLES[orbitStep % #ORBIT_ANGLES + 1]
local look = (CFrame.Angles(0, angle, 0) * enemyRoot.CFrame).LookVector
if st then
pos = target - look * (st.back or CONFIG.AimDistance) + Vector3.new(0, st.up or height, 0)
else
pos = target - look * CONFIG.AimDistance + Vector3.new(0, height, 0)
end
end

local dodging = bigOn(now)
dodgeStats.mode = highH and (dodging and "né chiêu lớn: bay cao" or lowHp and "máu thấp: trên cao" or "né đòn: trên cao")
or range and (dodging and bigMethod == "far" and "né chiêu lớn: lùi xa"
or dodging and bigMethod == "mid" and "né chiêu lớn: lùi vừa + lên cao" or lowHp and "máu thấp: lùi xa" or ("xa " .. range))
or bossOnly and (dodging and bigMethod == "near" and "né chiêu lớn: áp sát" or lowHp and "máu thấp: đánh gần"
or stance and ("gần: " .. (STANCE_NAMES[stance] or stance)) or "gần")
or "đánh quái"
myRoot.AssemblyLinearVelocity = Vector3.zero
myRoot.AssemblyAngularVelocity = Vector3.zero
myRoot.CFrame = CFrame.lookAt(pos, target)
lastSetPos = pos
end)



local aimPart, aimHit, aimScreen, aimViewport, aimCamPos
local aimConn
aimConn = RunService.RenderStepped:Connect(function()
if not running() then aimConn:Disconnect() aimPart, aimViewport = nil, nil return end

local root = CONFIG.SilentAim and farming() and getRoot(currentTarget)
if root then
local point = smartAimPoint(root)
local cam = Workspace.CurrentCamera
local v = cam:WorldToViewportPoint(point)
local s = cam:WorldToScreenPoint(point)
aimHit = aimAt(point)
aimCamPos = cam.CFrame.Position
aimViewport, aimScreen = Vector2.new(v.X, v.Y), Vector2.new(s.X, s.Y)
aimPart = root
else
aimPart, aimViewport = nil, nil
end
end)

if hookmetamethod and getnamecallmethod and newcclosure then pcall(function()
local isOurs = function() return checkcaller and checkcaller() end

local oldIndex
oldIndex = hookmetamethod(game, "__index", newcclosure(function(self, key)
if aimPart and self == mouse and not isOurs() then
if key == "Hit" then return aimHit
elseif key == "Target" then return aimPart
elseif key == "X" then return aimScreen.X
elseif key == "Y" then return aimScreen.Y
elseif key == "UnitRay" then return Ray.new(aimCamPos, (aimHit.Position - aimCamPos).Unit)
end
end
return oldIndex(self, key)
end))

local oldNamecall
oldNamecall = hookmetamethod(game, "__namecall", newcclosure(function(self, ...)
if aimViewport and not isOurs() and self == UserInputService and getnamecallmethod() == "GetMouseLocation" then
return aimViewport
end
return oldNamecall(self, ...)
end))
end) end


local PREFIX = {Sword = "SW", Combat = "FS", Power = "DF"}

local function weaponKind(tool)
local tip = tool.ToolTip
if tip:find("Sword") then return "Sword" end
if tip:find("Combat") then return "Combat" end
if tip:find("Power") or tip:find("Fruit") then return "Power" end
end

local function getWeapons()
local list = {}
for _, container in ipairs({player.Character, player:FindFirstChildOfClass("Backpack")}) do
if container then
for _, tool in ipairs(container:GetChildren()) do
local kind = tool:IsA("Tool") and weaponKind(tool)
if kind then
local name = (tool.Name:gsub("%s*Fruit$", ""))
table.insert(list, {tool = tool, kind = kind, id = PREFIX[kind] .. "_" .. name})
end
end
end
end
return list
end



dodgeStats.atk = {t = 0, m1 = 0, m1Off = 0, rounds = 0, down = 0, rtt = 0, rttN = 0, rttMax = 0, pending = 0, pendMax = 0, err = 0, equips = 0}


local function invoke(skill, actionType, hit)
hit = hit or aimCFrame()
if not hit then return end
local a = dodgeStats.atk
task.spawn(function()
local t0 = os.clock()
a.pending = a.pending + 1
if a.pending > a.pendMax then a.pendMax = a.pending end
local ok = pcall(SkillAction.InvokeServer, SkillAction, skill, {
Type = actionType,
MouseHit = hit,
})
a.pending = a.pending - 1
if ok then
local dt = os.clock() - t0
a.rtt, a.rttN = a.rtt + dt, a.rttN + 1
if dt > a.rttMax then a.rttMax = dt end
else
a.err = a.err + 1
end
end)
end

for _, w in ipairs(getWeapons()) do
print("[WePlay HUD] Vũ khí:", w.id, "| chiêu:", table.concat(CONFIG.SkillKeys[w.kind], ","))
if table.find(CONFIG.M1Kinds, w.kind) then print("[WePlay HUD] Spam đánh thường:", w.id .. "_M1") end
end


task.spawn(function()
local lastArm, lastKen = -math.huge, -math.huge

local spawnConn = player.CharacterAdded:Connect(function()
lastArm, lastKen = os.clock(), os.clock()
end)
while running() do
task.wait(1)
local char = player.Character
if char then -- haki vũ trang + quan sát luôn tự bật khi script chạy, không có nút tắt
local now = os.clock()
local workshop = Workspace:FindFirstChild("CharacterWorkshop")
local armOn = workshop and workshop:FindFirstChild(player.Name .. "ArmamentGroup")
if not armOn and now - lastArm > 3 then
lastArm = now
pcall(ArmamentEvent.FireServer, ArmamentEvent)
print("[WePlay HUD] Bật haki vũ trang")
end

local kenOn = char:FindFirstChild("ObservationHighlightUsed")
if not kenOn and now - lastKen > 3 then
lastKen = now
task.spawn(pcall, KenEvent.InvokeServer, KenEvent)
print("[WePlay HUD] Bật haki quan sát")
end
end
end
spawnConn:Disconnect()
end)
local sea2Eligible
do
-- Auto Sea 2: tự nhận quest Kill 1 Seasoned Fishman, lấy Map, trả Traveler và dịch chuyển sang Sea 2 (chỉ chạy khi Farm Lv bật)
local SEA1_ID, SEA2_ID, SEA3_ID = 4520749081, 6381829480, nil
local sea2Pause = 0 -- sau mỗi lần thất bại nghỉ một lúc, trong lúc nghỉ Auto Quest chạy lại bình thường
local sea2Travel = false -- đã trả Map xong, chỉ còn việc dịch chuyển
pcall(function()
for _, d in ipairs(ReplicatedStorage:GetDescendants()) do
if d:IsA("ModuleScript") then
local ok, m = pcall(require, d)
if ok and type(m) == "table" then
local w = m.WorldsId or m
if type(w) == "table" and type(w.KingLegacy) == "table" then
SEA1_ID = tonumber(w.KingLegacy.FirstSea) or SEA1_ID
SEA2_ID = tonumber(w.KingLegacy.SecondSea) or SEA2_ID
SEA3_ID = tonumber(w.KingLegacy.ThirdSea)
break
end
end
end
end
end)

local sea2State = "IDLE"
local sea2BossQuest = "Kill 1 Seasoned Fishman"
local sea2MapQuest = "Second Sea Map"

function sea2Eligible()
if not (CONFIG.AutoFarm and CONFIG.Mode == "level" and CONFIG.AutoSea2) then return false end
if game.PlaceId ~= SEA1_ID then return false end
local me = myLevel()
local ps = player:FindFirstChild("PlayerStats")
local prog = ps and ps:FindFirstChild("SecondSeaProgression")
if not (me and prog and prog:IsA("ValueBase")) then return false end
return me >= 2250 and os.clock() >= sea2Pause
end

local function hasSea2Map()
local cq = player:FindFirstChild("CurrentQuest")
if cq and tostring(cq.Value) == sea2MapQuest then return true end
for _, container in ipairs({player.Character, player:FindFirstChildOfClass("Backpack")}) do
if container then
for _, item in ipairs(container:GetChildren()) do
if item:IsA("Tool") and item.Name:lower():find("map", 1, true) then return true end
end
end
end
local ps = player:FindFirstChild("PlayerStats")
if ps then
for _, d in ipairs(ps:GetDescendants()) do
if d:IsA("ValueBase") and d.Name:lower():find("map", 1, true) then
local v = tonumber(d.Value)
if v and v > 0 then return true end
if tostring(d.Value) == "true" or tostring(d.Value) == "Yes" then return true end
end
end
end
return false
end

local function setSea2State(st, msg)
if sea2State ~= st then
sea2State = st
warn("[WePlay HUD] Auto Sea 2: " .. st .. (msg and (" - " .. msg) or ""))
end
end

local function fireGuiButton(btn)
if not (btn and btn:IsA("GuiButton") and btn.Visible) then return false end
if firesignal then
pcall(firesignal, btn.Activated)
pcall(firesignal, btn.MouseButton1Click)
return true
end
if getconnections then
for _, sig in ipairs({btn.Activated, btn.MouseButton1Click}) do
for _, conn in ipairs(getconnections(sig)) do
pcall(function() conn:Fire() end)
end
end
return true
end
return false
end

local function interactTraveler(keywords, npcName)
local allNpc = Workspace:FindFirstChild("AllNPC")
local npc = allNpc and allNpc:FindFirstChild(npcName or "Traveler")
if not npc and npcName then
for _, d in ipairs(allNpc and allNpc:GetChildren() or {}) do
if d.Name:lower():find(npcName:lower(), 1, true) then npc = d break end
end
end
local _, hum, myRoot = getCharacter()
if not (npc and hum and myRoot and hum.Health > 0) then return false, "không thấy NPC Traveler hoặc nhân vật chết" end
local targetPos = npc:IsA("Model") and npc:GetPivot().Position or (npc:IsA("BasePart") and npc.Position)
if not targetPos then return false, "không đọc được vị trí Traveler" end

myRoot.AssemblyLinearVelocity = Vector3.zero
myRoot.AssemblyAngularVelocity = Vector3.zero
myRoot.CFrame = CFrame.new(targetPos + Vector3.new(0, 3, 4), targetPos)
task.wait(0.35)

local pp = npc:FindFirstChildWhichIsA("ProximityPrompt", true)
local cd = npc:FindFirstChildWhichIsA("ClickDetector", true)
if pp and fireproximityprompt then pcall(fireproximityprompt, pp) end
if cd and fireclickdetector then pcall(fireclickdetector, cd) end
task.wait(0.4)

local pg = player:FindFirstChild("PlayerGui")
local mainGui = pg and pg:FindFirstChild("MainGui")
local dlg = mainGui and mainGui:FindFirstChild("Dialogue")
if not (dlg and dlg.Visible) then
-- game hiện nút "Tương tác" khi đứng gần NPC (phím E trên PC): thử bấm E trước
pcall(function()
local vim = game:GetService("VirtualInputManager")
vim:SendKeyEvent(true, Enum.KeyCode.E, false, game)
task.wait(0.15)
vim:SendKeyEvent(false, Enum.KeyCode.E, false, game)
end)
task.wait(0.8)
end
if not (dlg and dlg.Visible) then
-- NPC là Part trơn (không có ProximityPrompt); thử require(DialogueModule).Init(tên NPC)
local dm = dlg and dlg:FindFirstChild("DialogueModule")
if dm then
pcall(function() require(dm).Init(npc.Name) end)
task.wait(0.8)
end
end
if not (dlg and dlg.Visible) then
return false, "hộp thoại Traveler chưa mở (NPC=" .. npc.ClassName .. " ProximityPrompt=" .. tostring(pp ~= nil) .. " ClickDetector=" .. tostring(cd ~= nil)
.. " fireproximityprompt=" .. tostring(fireproximityprompt ~= nil) .. " fireclickdetector=" .. tostring(fireclickdetector ~= nil) .. " dlg=" .. tostring(dlg ~= nil) .. ")"
end

for _, d in ipairs(dlg:GetDescendants()) do
if d:IsA("GuiButton") and d.Visible then
local txt = d:IsA("TextButton") and d.Text or ""
for _, lbl in ipairs(d:GetDescendants()) do
if lbl:IsA("TextLabel") and lbl.Text ~= "" then txt = txt .. " " .. lbl.Text end
end
local low = txt:lower()
for _, kw in ipairs(keywords) do
if low:find(kw, 1, true) then
fireGuiButton(d)
return true
end
end
end
end
local seen = {}
for _, d in ipairs(dlg:GetDescendants()) do
if d:IsA("GuiButton") and d.Visible then
local t = d:IsA("TextButton") and d.Text or ""
for _, lbl in ipairs(d:GetDescendants()) do if lbl:IsA("TextLabel") and lbl.Text ~= "" then t = t .. " " .. lbl.Text end end
if #seen < 8 then seen[#seen + 1] = d.Name .. "='" .. t:sub(1, 40) .. "'" end
end
end
return false, "không tìm thấy nút phù hợp trong hộp thoại Traveler; các nút đang hiện: " .. table.concat(seen, " | ")
end

task.spawn(function()
local tries = 0
while running() do
task.wait(1.5)
if os.clock() < sea2Pause then continue end
if not sea2Eligible() then
if sea2State ~= "IDLE" then setSea2State("IDLE", "không còn điều kiện hoặc đã qua Sea 2") end
tries = 0
continue
end

local cq = player:FindFirstChild("CurrentQuest")
local qf = Functions:FindFirstChild("Quest")
if not (cq and qf) then
warn("[WePlay HUD] Auto Sea 2: không đọc được CurrentQuest hoặc Functions.Quest")
sea2Pause = os.clock() + 15
continue
end

if hasSea2Map() then
setSea2State("TURN_IN", "đã có Map, bay tới Traveler trả quest")
currentTarget = nil
local okTurn, whyTurn = interactTraveler({"second sea", "map", "yes", "accept", "ok", "confirm", "tiếp", "đồng ý"})
task.wait(1)
local ps = player:FindFirstChild("PlayerStats")
local prog = ps and ps:FindFirstChild("SecondSeaProgression")
if (prog and tostring(prog.Value) == "Yes") or (not hasSea2Map() and tostring(cq.Value) ~= sea2BossQuest) then
setSea2State("TRAVEL", "đã trả Map, chuẩn bị dịch chuyển sang Sea 2")
sea2Travel = true
tries = 0
else
tries = tries + 1
warn("[WePlay HUD] Auto Sea 2: trả Map chưa xong (" .. tostring(whyTurn or "thử lại") .. ") [" .. tries .. "/5]")
if tries >= 5 then
tries = 0
sea2Pause = os.clock() + 60
end
end
else
local ps = player:FindFirstChild("PlayerStats")
local prog = ps and ps:FindFirstChild("SecondSeaProgression")
if sea2Travel or (prog and tostring(prog.Value) == "Yes") then
setSea2State("TRAVEL", "đã mở khoá Sea 2, đang dịch chuyển")
if writefile then pcall(writefile, "WePlayHUD_resume.txt", os.time() .. "|level") end
local q = queue_on_teleport or (syn and syn.queue_on_teleport)
if q then pcall(q, 'loadstring(game:HttpGet("https://raw.githubusercontent.com/zqiloser/weplay/main/weplay_hud_v64.lua"))()') end
local okTp, whyTp = interactTraveler({"second sea", "sea 2", "travel", "yes", "teleport", "ok", "đồng ý"})
if okTp then
task.wait(35)
if game.PlaceId == SEA1_ID then
tries = tries + 1
warn("[WePlay HUD] Auto Sea 2: quá 35s chưa sang Sea 2, thử lại [" .. tries .. "/3]")
if tries >= 3 then tries = 0 sea2Pause = os.clock() + 60 end
end
else
tries = tries + 1
warn("[WePlay HUD] Auto Sea 2: lỗi tương tác chuyển Sea 2 (" .. tostring(whyTp) .. ")")
if tries >= 5 then tries = 0 sea2Pause = os.clock() + 60 end
end
continue
end

setSea2State("KILL_BOSS", "nhận và giữ quest " .. sea2BossQuest)
if tostring(cq.Value) ~= sea2BossQuest then
if tostring(cq.Value) ~= "" then
task.spawn(pcall, function() Functions.EtcFunction:InvokeServer("CancelQuest", {}) end)
task.wait(0.5)
end
task.spawn(pcall, function() qf:InvokeServer("take", sea2BossQuest) end)
task.wait(0.8)
end
end
end
end)

-- Auto Sea 3: ở Sea 2, đủ Lv 4000 thì bay tới NPC The Squid (bến Viridans, Japan Island) và bấm nút đi Sea 3.
-- Chỉ lo phần dịch chuyển (tài khoản đã mở khoá Sea 3). Chưa có phần làm quest mở khoá (Heart of the Sea + boss Kraken) vì chưa có dữ liệu game;
-- nếu chưa mở khoá thì log sẽ liệt kê các nút trong hộp thoại để biết quest cần gì.
task.spawn(function()
local tries, pause = 0, 0
while running() do
task.wait(2)
local me = myLevel()
local on = CONFIG.AutoFarm and CONFIG.Mode == "level" and CONFIG.AutoSea2 and game.PlaceId == SEA2_ID and me and me >= 4000 and os.clock() >= pause
CONFIG.Sea3Busy = on and true or false
if not on then continue end
currentTarget = nil
if writefile then pcall(writefile, "WePlayHUD_resume.txt", os.time() .. "|level") end
local q = queue_on_teleport or (syn and syn.queue_on_teleport)
if q then pcall(q, 'loadstring(game:HttpGet("https://raw.githubusercontent.com/zqiloser/weplay/main/weplay_hud_v64.lua"))()') end
local ok, why = interactTraveler({"third sea", "sea 3", "travel", "teleport", "yes"}, "squid")
if ok then
warn("[WePlay HUD] Auto Sea 3: đã bấm nút dịch chuyển, chờ sang Sea 3")
task.wait(35)
if game.PlaceId == SEA2_ID then
tries = tries + 1
warn("[WePlay HUD] Auto Sea 3: quá 35s chưa sang Sea 3 [" .. tries .. "/3]")
if tries >= 3 then tries, pause = 0, os.clock() + 120 end
end
else
tries = tries + 1
warn("[WePlay HUD] Auto Sea 3: " .. tostring(why) .. " [" .. tries .. "/3]")
if tries >= 3 then tries, pause = 0, os.clock() + 120 end
end
end
end)
end
-- Auto Quest: Wukong gọi Functions.Quest:InvokeServer("take", tên quest), tên quest = chuỗi CurrentQuest ("Kill 4 Sand Bandit").
-- Danh sách quest lấy từ module QuestManager của game (require được thì dùng), không thì đoán "Kill N <tên quái>" rồi thử từng cái.
-- Quay lại quest cũ: quest cao nhất mà quái chưa hồi sinh thì nhận quest thấp hơn có quái đang sống để khỏi đứng chờ;
-- làm xong quest cũ thì quay lại quest mới. Quest cũ hoàn thành mà gần như không còn exp thì bỏ hẳn (deadLv), chỉ làm quest mới và chờ.
task.spawn(function()
local QM, bad, deadLv, doneTopLv = nil, {}, 0, -1
local function questMobAlive(target)
local folder = Workspace:FindFirstChild("Monster")
for _, h in ipairs(folder and folder:GetDescendants() or {}) do
if h:IsA("Humanoid") and h.Health > 0 and h.Parent then
local b = mobBase(h.Parent.Name)
if b ~= "" and (target:find(b, 1, true) == 1 or b:find(target, 1, true) == 1) then return true end
end
end
return false
end
local function candidates(me)
local mobs, out, n = {}, {}, 0
local folder = Workspace:FindFirstChild("Monster")
for _, h in ipairs(folder and folder:GetDescendants() or {}) do
if h:IsA("Humanoid") and h.Parent then
local m = h.Parent
local b, lv = mobBase(m.Name), levelOf(m, true)
if b ~= "" and lv then
local info = mobs[b]
if not info then info = {lv = lv, boss = m.Parent and m.Parent.Name == "Boss"} mobs[b] = info end
if h.Health > 0 then info.alive = true end
end
end
end
if QM == nil then
QM = false
for _, d in ipairs(ReplicatedStorage:GetDescendants()) do
if d:IsA("ModuleScript") and d.Name == "QuestManager" then
local ok, m = pcall(require, d)
if ok and type(m) == "table" then QM = m break end
end
end
end
local fromQM = {}
if QM then
for key, v in pairs(QM) do
local b = type(key) == "string" and type(v) == "table" and v.Mob and mobBase(tostring(v.Mob))
if b and mobs[b] then
fromQM[b] = true
n = n + 1
out[n] = {key = key, lv = tonumber(v.Level) or tonumber(v.LevelNeed) or mobs[b].lv, ord = n, exact = true, alive = mobs[b].alive}
end
end
end
for b, info in pairs(mobs) do
if not fromQM[b] then
for _, c in ipairs(info.boss and {1} or {4, 5, 6, 3, 2, 1}) do
n = n + 1
out[n] = {key = "Kill " .. c .. " " .. b, lv = info.lv, ord = n, alive = info.alive}
end
end
end
local ok, top = {}, 0
for _, c in ipairs(out) do if c.lv <= me and c.lv > top then top = c.lv end end
for _, c in ipairs(out) do
if c.lv <= me then
ok[#ok + 1] = c
c.pref = c.alive and c.lv > deadLv and 1 or 0 -- quest có quái đang sống luôn được ưu tiên: quest mới chưa có quái thì làm quest cũ, quái mới hồi thì quay lại
end
end
table.sort(ok, function(a, b)
if a.pref ~= b.pref then return a.pref > b.pref end
if a.lv ~= b.lv then return a.lv > b.lv end
return a.ord < b.ord
end)
return ok, top
end
local lastKey, lastProg, lastChange = nil, nil, os.clock()
local heldKey, cancelledKey, curTake, snap, deadSince = nil, nil, nil, nil, 0
while running() do
task.wait(1)
local cq, qf = player:FindFirstChild("CurrentQuest"), Functions:FindFirstChild("Quest")
local active = CONFIG.AutoFarm and CONFIG.Mode == "level" and CONFIG.AutoLevel and CONFIG.AutoQuest and cq and qf and not sea2Eligible() and not CONFIG.Sea3Busy
local ps = player:FindFirstChild("PlayerStats")
local function stat(nm) local c = ps and ps:FindFirstChild(nm) return c and tonumber(c.Value) end
local exp1, lvl1, need1 = stat("exp"), stat("lvl"), stat("expneed")
if active and cq.Value == "" and heldKey then
if curTake and curTake.key == heldKey and cancelledKey ~= heldKey and curTake.lv >= curTake.top then doneTopLv = curTake.lv end
-- vừa xong quest: quest thấp hơn quest mới nhất mà exp thưởng gần như 0 thì không quay lại nữa
if curTake and curTake.key == heldKey and cancelledKey ~= heldKey and curTake.lv < curTake.top and snap and exp1 and lvl1 and need1 then
local k = lvl1 - snap.lvl
local gain = (exp1 - snap.exp) + (k > 0 and k * (snap.need + need1) / 2 or 0)
if gain < 0.05 * need1 then
deadLv = math.max(deadLv, curTake.lv)
print("[WePlay HUD] Auto Quest: quest cũ '" .. heldKey .. "' hết exp, bỏ các quest từ level " .. deadLv .. " trở xuống")
end
end
heldKey = nil
end
if cq and cq.Value ~= "" then heldKey = cq.Value end
snap = exp1 and lvl1 and need1 and {exp = exp1, lvl = lvl1, need = need1} or nil
if active and cq.Value ~= "" then
local tgt0, p0 = questTarget(), player:FindFirstChild("QuestProgress")
if tgt0 and not questMobAlive(tgt0) and (not p0 or p0.Value == 0) then
if os.clock() > deadSince then
deadSince = os.clock() + 3 -- đổi ngay khi quái chưa hồi (không chờ), nghỉ 3s giữa các lần thử
local me0 = myLevel()
local alt = me0 and candidates(me0)
for _, c in ipairs(alt or {}) do
if c.pref == 1 and c.key ~= cq.Value and os.clock() > (bad[c.key] or 0) then
bad[cq.Value], cancelledKey = os.clock() + 20, cq.Value
print("[WePlay HUD] Auto Quest: quái '" .. tgt0 .. "' chưa hồi, đổi sang quest '" .. c.key .. "' có quái sống")
task.spawn(pcall, function() Functions.EtcFunction:InvokeServer("CancelQuest", {}) end)
break
end
end
end
end
-- chống kẹt: quest không tiến triển (có quái sống mà vẫn 90s đứng yên) thì huỷ, 5 phút sau mới nhận lại quest đó.
-- Nếu chưa có quái nào sống (đang chờ hồi sinh) thì chờ tối đa 10 phút.
local qp = player:FindFirstChild("QuestProgress")
local prog = qp and qp.Value
if cq.Value ~= lastKey or prog ~= lastProg then
lastKey, lastProg, lastChange = cq.Value, prog, os.clock()
elseif os.clock() - lastChange > 90 then
local tgt = questTarget()
if os.clock() - lastChange > 600 or (tgt and questMobAlive(tgt)) then
bad[cq.Value], cancelledKey = os.clock() + 300, cq.Value
lastChange = os.clock()
warn("[WePlay HUD] Auto Quest: '" .. cq.Value .. "' không tiến triển, huỷ để nhận quest khác")
task.spawn(pcall, function() Functions.EtcFunction:InvokeServer("CancelQuest", {}) end)
end
end
elseif active then
local me, tries = myLevel(), 0
local list, top = {}, 0
if me then list, top = candidates(me) end
for _, c in ipairs(list) do
if tries >= 3 then break end
if os.clock() > (bad[c.key] or 0) then
tries = tries + 1
task.spawn(pcall, function() qf:InvokeServer("take", c.key) end)
task.wait(0.6)
if cq.Value ~= "" then
curTake = {key = c.key, lv = c.lv, top = top}
print("[WePlay HUD] Auto Quest: nhận '" .. c.key .. "'" .. (c.lv < top and " (quest cũ, quái mới chưa hồi)" or ""))
break
end
bad[c.key] = os.clock() + (c.exact and 30 or 300)
end
end
end
end
end)
-- Cộng điểm: nút trong StatsFrame gọi <RemoteEvent trong StatsFrame>:FireServer(tên stat, số điểm); điểm nằm ở PlayerStats.Points.
-- Tên stat lấy theo tên khung ("Melee", "Sword", "Fruit", "Defense") nhưng chưa kiểm chứng, nên vẫn thử từng tên và nhớ tên làm Points giảm.
-- Thử vài dạng gọi, dạng nào làm Points giảm thì nhớ và dùng tiếp; không dạng nào được thì báo 1 lần rồi nghỉ 60 giây.
task.spawn(function()
-- phần tử 3 = tên giá trị trong PlayerStats để so xem stat nào đang cao nhất
local STATS = {{"StatMelee", {"Melee"}, "Melee"}, {"StatSword", {"Sword", "sword"}, "sword"}, {"StatFruit", {"Fruit", "DF", "Devil Fruit"}, "DF"}, {"StatDefense", {"Defense"}, "Defense"}}
local FORMS = {
function(r, s, n) return r:InvokeServer(s, n) end,
function(r, s) return r:InvokeServer(s) end,
function(r, s, n) return r:InvokeServer({Type = s, Amount = n}) end,
}
local good, nextTry, nameOk, rr = nil, nil, {}, 0
local function call(r, form, stat, n)
if r:IsA("RemoteFunction") then pcall(FORMS[form], r, stat, n) else pcall(function() r:FireServer(stat, n) end) end
end
while running() do
task.wait(1.5)
local ps = CONFIG.AutoFarm and CONFIG.Mode == "level" and player:FindFirstChild("PlayerStats")
local pts = ps and ps:FindFirstChild("Points")
local gui = ps and player:FindFirstChild("PlayerGui")
local sf = gui and gui:FindFirstChild("StatsFrame", true)
local remote = sf and sf:FindFirstChild("RemoteEvent", true) or Functions:FindFirstChild("Upgrade") or Events:FindFirstChild("Upgrade")
if pts and pts.Value > 0 and remote and (not nextTry or os.clock() > nextTry) then
local targets = {}
-- stat đã chạm mức tối đa (game ghi "(Tối đa)", ngưỡng _G.LevelMaxClient của game) thì không cộng thêm được nữa
local okc, cap = pcall(function() return getrenv()._G.LevelMaxClient end)
cap = tonumber(okc and cap) or tonumber(_G.LevelMaxClient) or 5450
local function value(st) local c = ps:FindFirstChild(st[3]) or ps:FindFirstChild(st[3]:lower()) return c and tonumber(c.Value) or 0 end
for _, st in ipairs(STATS) do if CONFIG[st[1]] and value(st) < cap then targets[#targets + 1] = st end end
local n = #targets
if n > 0 then
-- nhiều stat được bật thì chia đều điểm; phần dư chia lần lượt, xoay vòng để các lần sau vẫn đều
local total = pts.Value
local base, extra = math.floor(total / n), total % n
for i, s in ipairs(targets) do
local amt = base + (((i - 1 - rr) % n) < extra and 1 or 0)
if amt > 0 then
if not nameOk[s[1]] then
-- chưa biết tên đúng: thử từng tên với 1 điểm; chỉ nhận khi CHÍNH stat đó tăng (server có thể nhét tên lạ vào Melee làm Points vẫn giảm)
local names = {}
for _, d in ipairs(sf:GetDescendants()) do
if d:FindFirstChild("ValueFrame") and d.Name:lower():find(s[3]:lower(), 1, true) then names[#names + 1] = d.Name end
end
for _, nm in ipairs(s[2]) do names[#names + 1] = nm end
local function val() local c = ps:FindFirstChild(s[3]) or ps:FindFirstChild(s[3]:lower()) return c and tonumber(c.Value) or 0 end
for _, name in ipairs(names) do
for form = good or 1, good or #FORMS do
local b1, b2 = pts.Value, val()
call(remote, form, name, 1)
task.wait(0.5)
if pts.Value < b1 and val() > b2 then good, nameOk[s[1]] = form, name amt = amt - 1 print("[WePlay HUD] Cộng điểm: " .. s[1] .. " dạng gọi " .. form .. " tên '" .. name .. "' chạy được") break end
end
if nameOk[s[1]] then break end
end
if not nameOk[s[1]] then nextTry = os.clock() + 60 warn("[WePlay HUD] Cộng điểm: " .. s[1] .. " không tìm được tên đúng (stat không tăng), nghỉ 60 giây") break end
end
if amt > 0 then
call(remote, good, nameOk[s[1]], amt)
task.wait(0.2)
end
end
end
rr = (rr + extra) % n
end
end
end
end)




local hopIndex = 0
local danger = setmetatable({}, {__mode = "k"})


local function nextSafeTarget(awayFrom)
local now = os.clock()
for _ = 1, #hopGroup do
hopIndex = hopIndex % #hopGroup + 1
local m = hopGroup[hopIndex]
local root = isAlive(m) and (danger[m] or 0) < now and getRoot(m)
if root and not (awayFrom and (root.Position - awayFrom).Magnitude <= CONFIG.DodgeRange) then
return m
end
end
end




local IGNORE_ANIMS = {"idle", "walk", "run", "jump", "fall", "climb", "swim", "sit", "pose",
"hit", "hurt", "damage", "stun", "knock", "ragdoll", "death", "die", "dead", "spawn"}
local watched = {}
local printedAnims = {}
local recentAnims = {}

local function rememberAnim(model, animId)
if not (animId and bossOnly) then return end
table.insert(recentAnims, {at = os.clock(), id = animId, name = model.Name})
if #recentAnims > 30 then table.remove(recentAnims, 1) end
end





local METHOD_FILE = "WePlayHUD_cach_ne.json"
local METHOD_NAMES = {far = "lùi xa", high = "bay cao", near = "áp sát", stay = "đứng yên", mid = "lùi vừa + lên cao (như Wukong)"}
local dodgeLearn = env.WePlayDodgeLearn
if CONFIG.ForgetLearned then
dodgeLearn = {}
if writefile then pcall(writefile, METHOD_FILE, "{}") end
elseif not dodgeLearn then
local ok, data = pcall(function() return HttpService:JSONDecode(readfile(METHOD_FILE)) end)
dodgeLearn = (ok and type(data) == "table") and data or {}
end
env.WePlayDodgeLearn = dodgeLearn
dodgeStats.dodgeLearn = dodgeLearn
do
local nAll, nBoss = 0, 0
for k in pairs(dodgeLearn) do
if tostring(k):find("|", 1, true) then nBoss = nBoss + 1 else nAll = nAll + 1 end
end
print(string.format("[WePlay HUD] Cách né chiêu lớn đã học: %d chiêu (chung), %d chiêu riêng từng boss", nAll, nBoss))
end
local bigRec = nil
local lastCut = nil

local function methodRow(id, m)
local rec = dodgeLearn[id]
local r = type(rec) == "table" and rec[m]
return type(r) == "table" and r or nil
end



local function hpValue(hp, boss)
local floor = CONFIG.BigDodgeHpFloor or 0.3
local final = type(CONFIG.FinalBoss) == "table" and CONFIG.FinalBoss[CONFIG.DungeonDifficulty]
if boss == nil or boss ~= final then floor = floor + (CONFIG.BigDodgeReserve or 0) end
floor = math.min(floor, 0.95)
local x = math.max((hp or 1) - floor, 0.02) / math.max(1 - floor, 0.02)
return (CONFIG.BigDodgeHpSec or 50) / (x * x)
end




local function methodEst(id, bk, m)
local pn = CONFIG.BigDodgePriorN or 1
local prior = type(CONFIG.BigDodgePrior) == "table" and CONFIG.BigDodgePrior[m] or 0.03
local worst = 0
if m == "near" or m == "stay" then
local sg = sigOf(id, bk)
if sg and (sg.n or 0) > 0 and sg.dmg then
local avg = sg.dmg / sg.n
prior = math.max(prior, avg * (CONFIG.BigDodgeNearHit or 0.5))
worst = math.max(avg, tonumber(sg.mx) or 0)
end
end
local g = methodRow(id, m)
local own = g
if bk then
if g and (g.n or 0) > 0 then prior = ((g.dmg or 0) + prior * pn) / (g.n + pn) end
own = methodRow(bk, m)
end
for _, r in ipairs({g or false, own or false}) do
if r then worst = math.max(worst, tonumber(r.max) or (((r.hits or 0) > 0) and (r.dmg or 0) / r.hits) or 0) end
end
if own and (own.n or 0) > 0 then return ((own.dmg or 0) + prior * pn) / (own.n + pn), worst, own.n end
return prior, worst, 0
end




local function methodPlan(id, boss, hp, win, noNear)
local methods = CONFIG.BigDodgeMethods
if type(methods) ~= "table" or #methods == 0 then return "far", {} end
hp = hp or 1
local bk = bossKey(id, boss)
local lam, floor = hpValue(hp, boss), CONFIG.BigDodgeHpFloor or 0.3
local plan, best, bestCost, safest, safestW = {}, nil, math.huge, nil, math.huge
for _, m in ipairs(methods) do
if not (noNear and (m == "near" or m == "stay")) then
local est, worst, n = methodEst(id, bk, m)
local keep = type(CONFIG.BigDodgeKeep) == "table" and CONFIG.BigDodgeKeep[m] or 0.5
local lost = math.max(1 - keep, 0) * math.max(win or 1, 0)
local p = {est = est, worst = worst, n = n, lost = lost, cost = lost + lam * est}
plan[m] = p

local measured = n > 0 or ((methodRow(id, m) or {}).n or 0) > 0
local risk = measured and worst or math.max(worst, est * 2, CONFIG.BigDodgeUnknownRisk or 0)
if risk < safestW then safest, safestW = m, risk end
if hp - worst >= floor and p.cost < bestCost then best, bestCost = m, p.cost end
end
end



if type(CONFIG.BigDodgeNearBoss) == "table" and boss and CONFIG.BigDodgeNearBoss[boss] and bossRange() == 0
and table.find(methods, "near") and not (noNear and id:find("^cycle:")) then return "near", plan end

if not (best or safest) and noNear then return methodPlan(id, boss, hp, win, false) end
return best or safest or "far", plan
end





local function chooseMethod(id, noNear, win, boss)
local nearOk = (not noNear or (CONFIG.GrabNear and not id:find("^cycle:"))) and bossRange() == 0
if nearOk and lowHp then

local bk = bossKey(id, boss)
local r = (bk and methodRow(bk, "near")) or methodRow(id, "near")
nearOk = ((r and r.n) or 0) >= (CONFIG.BigDodgeLowNearN or math.huge)
end
local hp = dodgeStats.hpRatio or 1
local best, plan = methodPlan(id, boss, hp, win, not nearOk)
local pn, pb, f = plan.near, plan[best], fight
if pn and best ~= "near" and pn.n == 0 and pb and hp >= (CONFIG.BigDodgeTryHp or math.huge)
and pb.lost >= (CONFIG.BigDodgeTrySec or 0) and pn.worst <= (CONFIG.BigDodgeTryRisk or 0)
and f and (f.tries or 0) < (CONFIG.BigDodgeTryMax or 0) then
f.tries = (f.tries or 0) + 1
dodgeStats.nearTries = (dodgeStats.nearTries or 0) + 1
return "near", true
end
return best, false
end

local function saveMethods()
if writefile then pcall(writefile, METHOD_FILE, HttpService:JSONEncode(dodgeLearn)) end
end

local function addMethodRow(key, m, dmg, secs)
if type(dodgeLearn[key]) ~= "table" then dodgeLearn[key] = {} end
local row = methodRow(key, m) or {n = 0, dmg = 0, hits = 0}
dodgeLearn[key][m] = row
row.n, row.dmg = (row.n or 0) + 1, (row.dmg or 0) + dmg
if dmg >= 0.01 then row.hits = (row.hits or 0) + 1 end
row.max = math.max(tonumber(row.max) or 0, dmg)
row.t = (tonumber(row.t) or 0) + secs
end


local function cutOf(key)
local rec = key and dodgeLearn[key]
local c = type(rec) == "table" and tonumber(rec.cut)
return c and math.clamp(c, math.min(CONFIG.BigDodgeCutMin or 0.5, 1), 1) or 1
end

local function setCut(key, c, why, noSave)
if not key then return end
local old = cutOf(key)
c = math.floor(math.clamp(c, math.min(CONFIG.BigDodgeCutMin or 0.5, 1), 1) * 100 + 0.5) / 100
if math.abs(c - old) < 1e-6 then return end
if type(dodgeLearn[key]) ~= "table" then dodgeLearn[key] = {} end
dodgeLearn[key].cut = c
if c < old then dodgeStats.cutLess = (dodgeStats.cutLess or 0) + 1 else dodgeStats.cutMore = (dodgeStats.cutMore or 0) + 1 end
print(string.format("[WePlay HUD] Né chiêu %s: %s -> lần sau né %d%% thời gian", key, why, math.floor(c * 100 + 0.5)))
if not noSave then saveMethods() end
end

local function finishBigRec()
local r = bigRec
bigRec = nil
if not r then return end
local secs = math.max((r.to or 0) - (r.from or 0), 0)
addMethodRow(r.id, r.method, r.dmg, secs)
if r.bk then addMethodRow(r.bk, r.method, r.dmg, secs) end
local log = dodgeStats.bigLog
if type(log) == "table" then
table.insert(log, {at = r.at or r.from, id = r.id, boss = r.boss, m = r.method, secs = secs, dmg = r.dmg, trial = r.trial or nil})
if #log > 400 then table.remove(log, 1) end
end
print(string.format("[WePlay HUD] Né chiêu %s%s kiểu %s%s: %.1f giây, mất %.1f%% máu", r.id, r.boss and (" (" .. r.boss .. ")") or "",
METHOD_NAMES[r.method] or r.method, r.trial and " (thử)" or "", secs, r.dmg * 100))

if r.cutKey and not r.merged and r.dmg < 0.005 then
setCut(r.cutKey, cutOf(r.cutKey) - (CONFIG.BigDodgeCutStep or 0.1), "né xong không dính gì", true)
end
saveMethods()
end


local function startBigDodge(id, now, from, to, noNear, boss, bk)
finishBigRec()
local trial = false
if bossOnly and not CONFIG.BossFlyUp then
bigMethod, trial = chooseMethod(id, noNear, to - from, boss)
bigRec = {id = id, bk = bk, boss = boss, method = bigMethod, from = from, to = to, dmg = 0, trial = trial, at = now}
else

bigMethod = table.find(CONFIG.BigDodgeMethods or {}, "high") and "high" or "near"
end
dodgeStats.bigMethod, dodgeStats.bigId, dodgeStats.bigTrial = bigMethod, id, trial
end



local function rhythmWindow(id, bk)
local r = CONFIG.Rhythm and sigOf(id, bk)
if type(r) ~= "table" or (r.n or 0) < 1 or not (r.dmin and r.dmax) then return nil end
local from = r.dmin - CONFIG.DodgeLead
if from < 0.15 then from = 0 end
local to = math.max(r.dmax + (r.lmax or 0) + CONFIG.DodgeTail, from + 0.6)
return from, math.min(to, 6)
end



local function dodgeWindow(id, bk, secs, hp)
local from, to, timed = 0, secs, false
local a, b = rhythmWindow(id, bk)
if a then from, to, timed = a, b, true end
local full = to
local cutOk = (CONFIG.BigDodgeCut and (hp or 1) >= (CONFIG.BigDodgeCutHp or 0.6) and to - from > 0.6) and true or false
if cutOk then to = from + math.max((to - from) * cutOf(bk or id), 0.6) end
return from, to, timed, cutOk, full
end




local function bigSignal(id, secs, label, opts)
opts = opts or {}
local now = os.clock()
local boss = bossOnly and (dodgeStats.bossName or (label and cleanName(label))) or nil
local bk = bossKey(id, boss)
local from, to, timed, cutOk, full = now, now + secs, false, false, nil
if not opts.instant and bossOnly and not CONFIG.BossFlyUp then
local a, b, tm, c, fl = dodgeWindow(id, bk, secs, dodgeStats.hpRatio)
from, to, timed, cutOk, full = now + a, now + b, tm, c, now + fl
end
local src = id:match("^(%a+):") or "anim"

local switch = false
if CONFIG.NearSwitch and now < bigUntil and (bigMethod == "near" or bigMethod == "stay") and bossOnly and not CONFIG.BossFlyUp then
local m = methodPlan(id, boss, dodgeStats.hpRatio or 1, to - from, opts.noNear and (not CONFIG.GrabNear or id:find("^cycle:") ~= nil))
switch = m ~= "near" and m ~= "stay"
if switch then dodgeStats.nearSwitch = (dodgeStats.nearSwitch or 0) + 1 end
end
if now >= bigUntil or switch or (opts.noNear and bigMethod == "near" and not CONFIG.GrabNear) then

local keepTo = (now < bigUntil and not switch) and bigUntil or to
if bigRec and (bigRec.from or 0) > now then bigRec = nil end
startBigDodge(id, now, from, to, opts.noNear, boss, bk)
bigFrom, bigUntil = from, math.max(to, keepTo)
if bigRec then
bigRec.to = bigUntil

if cutOk and bigMethod ~= "near" and bigMethod ~= "stay" and bigUntil <= to + 1e-6 then
bigRec.cutKey = bk or id
lastCut = {key = bk or id, endAt = bigUntil, fullEnd = math.max(full or bigUntil, bigUntil)}
end
end
dodgeStats.big = dodgeStats.big + 1
dodgeStats.bigSrc[src] = (dodgeStats.bigSrc[src] or 0) + 1
if timed then dodgeStats.timed = dodgeStats.timed + 1 end
print("[WePlay HUD] Né chiêu lớn:", label or "?", id, "| kiểu:", (METHOD_NAMES[bigMethod] or bigMethod) .. (dodgeStats.bigTrial and " (thử)" or ""),
timed and string.format("| theo nhịp: đánh tiếp %.1fs rồi né tới %.1fs", from - now, to - now) or "",
(full and to < full - 1e-6) and string.format("| rút ngắn: né %.1fs thay vì %.1fs", to - from, full - from) or "")
else

bigFrom = math.min(bigFrom, from)
bigUntil = math.max(bigUntil, to)
if bigRec then
bigRec.from = math.min(bigRec.from or from, from)
if to > bigRec.to + 1e-6 then bigRec.merged = true end
bigRec.to = math.max(bigRec.to, to)
end
if lastCut and bigUntil > lastCut.endAt then lastCut.endAt = bigUntil end
end
dodgeStats.bigFrom, dodgeStats.bigUntil = bigFrom, bigUntil
end


dodgeStats.planMethod = function(id, boss, hp)
local bk = bossKey(id, boss)
local from, to, _, _, full = dodgeWindow(id, bk, tonumber(CONFIG.BigAttacks[id]) or CONFIG.GrabDodgeTime or 1.5, hp)
local best, plan = methodPlan(id, boss, hp, to - from, false)
return best, plan, from, to, full
end
dodgeStats.cutOf = cutOf

local function onEnemyAnim(model, track)
if not (style.dodge() and farming()) then return end

local animId = track.Animation and track.Animation.AnimationId:match("%d+")
local bigTime = animId and CONFIG.BigAttacks[animId]
if bigTime then
rememberAnim(model, animId)
bigSignal(animId, bigTime, model.Name)
return
end
if track.Looped then return end
local name = ((track.Animation and track.Animation.Name or "") .. " " .. track.Name):lower()
for _, ignore in ipairs(IGNORE_ANIMS) do
if name:find(ignore) then return end
end
rememberAnim(model, animId)
if CONFIG.MobDodge == false and not bossOnly then return end
local enemyRoot = getRoot(model)
local _, _, myRoot = getCharacter()
if not (enemyRoot and myRoot) then return end

danger[model] = os.clock() + CONFIG.DodgeTime
if (enemyRoot.Position - myRoot.Position).Magnitude > CONFIG.DodgeRange + CONFIG.HoverHeight then return end

if CONFIG.PrintDodgeAnims and not printedAnims[name] then
printedAnims[name] = true
print("[WePlay HUD] Né đòn:", model.Name, "| hoạt ảnh:", name, track.Animation and track.Animation.AnimationId)
end
dodgeStats.anim = dodgeStats.anim + 1
local safe = nextSafeTarget(enemyRoot.Position)
if safe then
currentTarget = safe
elseif guessFly() then
dodgeStats.flyUp = dodgeStats.flyUp + 1
dodgeUntil = os.clock() + CONFIG.DodgeTime
end
end






local LEARN_FILE = "WePlayHUD_chieu_lon.json"
local learned = env.WePlayLearned
if CONFIG.ForgetLearned then
learned = {}
if writefile then pcall(writefile, LEARN_FILE, "{}") end
elseif not learned then
local ok, data = pcall(function() return HttpService:JSONDecode(readfile(LEARN_FILE)) end)
learned = (ok and type(data) == "table") and data or {}
end
env.WePlayLearned = learned
dodgeStats.learned = learned
for id, secs in pairs(learned) do
if CONFIG.BigAttacks[id] == nil and type(secs) == "number" then CONFIG.BigAttacks[id] = secs end
print("[WePlay HUD] Chiêu lớn đã học:", id, tostring(secs) .. " giây")
end



local function findSignal(t)
for i = #recentAnims, 1, -1 do
local a = recentAnims[i]
local ago = t - a.at
if ago > 6 then return nil end
if ago >= -0.05 then
if ago <= 1.5 then return a end
local secs = CONFIG.BigAttacks[a.id]
local r = sigOf(a.id, bossKey(a.id, cleanName(a.name)))
if secs and ago <= math.max(secs, type(r) == "table" and r.dmax and r.dmax + 0.5 or 0) then return a end
end
end
end

local function learnFrom(chainStart, now)
if not (CONFIG.LearnBigAttacks and bossOnly) then return end
local count = 0
for _ in pairs(learned) do count = count + 1 end
if count >= CONFIG.LearnMax then return end
local a = findSignal(chainStart)
if not a or CONFIG.BigAttacks[a.id] then return end

local secs = math.floor(math.clamp(now - a.at + 1, 1.5, 4) * 10 + 0.5) / 10
learned[a.id] = secs
CONFIG.BigAttacks[a.id] = secs
if writefile then pcall(writefile, LEARN_FILE, HttpService:JSONEncode(learned)) end
print("[WePlay HUD] Học chiêu lớn:", a.name, a.id, secs .. " giây")
end



local hpChain = {closed = true, last = -math.huge}

local function recordCycle(t)
local f = fight
local c = rhythm.cycle[f.name]
if type(c) ~= "table" then
c = {fn = 0, first = 0, gn = 0, gap = 0, hits = 0}
rhythm.cycle[f.name] = c
end
c.hits = (c.hits or 0) + 1
if not f.lastNo then
c.fn, c.first = (c.fn or 0) + 1, (c.first or 0) + (t - f.start)
elseif t - f.lastNo >= CONFIG.PredictMinGap then
c.gn, c.gap = (c.gn or 0) + 1, (c.gap or 0) + (t - f.lastNo)
end
f.lastNo = t
saveRhythm()
print(string.format("[WePlay HUD] Đòn không dấu hiệu: %s, giây thứ %.1f của trận", f.name, t - f.start))
end

local function closeHpChain()
local c = hpChain
if c.closed then return end
c.closed = true
if not c.boss or c.dmg < CONFIG.RhythmMinDmg then return end
local a = c.sig
if a then
local delay, len = math.max(c.start - a.at, 0), c.last - c.start
local boss = cleanName(a.name)

for _, key in ipairs({a.id, bossKey(a.id, boss) or false}) do
if key then
local r = rhythm.sig[key]
if type(r) ~= "table" then
r = {n = 0, d = 0, l = 0, dmg = 0}
rhythm.sig[key] = r
end
r.n, r.d, r.l, r.dmg = (r.n or 0) + 1, (r.d or 0) + delay, (r.l or 0) + len, (r.dmg or 0) + c.dmg
r.dmin = math.min(r.dmin or delay, delay)
r.dmax = math.max(r.dmax or delay, delay)
r.lmax = math.max(r.lmax or len, len)
r.mx = math.max(tonumber(r.mx) or 0, c.dmg)
r.name = boss
end
end
dodgeStats.rhythmRec = dodgeStats.rhythmRec + 1
saveRhythm()
elseif CONFIG.PredictNoSignal and c.dmg >= CONFIG.PredictPercent and fight and fight.name == c.boss then
recordCycle(c.start)
end
end




local recentHits = {}
local function chainBreak(now, pct)
if not (CONFIG.ChainBreak and style.dodge() and farming()) then recentHits = {} return end
table.insert(recentHits, {at = now, pct = pct})
while recentHits[1] and now - recentHits[1].at > CONFIG.ChainBreakWindow do table.remove(recentHits, 1) end
local sum = 0
for _, h in ipairs(recentHits) do sum = sum + h.pct end
if sum < CONFIG.ChainBreakPercent or #recentHits < CONFIG.ChainBreakHits then return end
if bossOnly and not CONFIG.BossFlyUp then
if bigOn(now) and bigMethod ~= "near" then return end
recentHits = {}
dodgeStats.chainBreaks = dodgeStats.chainBreaks + 1
local name = dodgeStats.bossName or mobName(currentTarget)
bigSignal("chain:" .. name, CONFIG.ChainBreakTime, name, {instant = true, noNear = true})
elseif CONFIG.DodgeFlyUp and allowHigh() then
recentHits = {}
dodgeStats.chainBreaks = dodgeStats.chainBreaks + 1
if now >= dodgeUntil then dodgeStats.flyUp = dodgeStats.flyUp + 1 end
dodgeUntil = math.max(dodgeUntil, now + CONFIG.ChainBreakTime)
end
end

local function watchHealth(char)
local hum = char:WaitForChild("Humanoid", 10)
if not hum then return end
local last = hum.Health
hum.HealthChanged:Connect(function(hp)
if not running() then return end

if hp < last and os.clock() - (dodgeStats.resetAt or -math.huge) > 3 then
local now = os.clock()
local pct = (last - hp) / math.max(hum.MaxHealth, 1)

local lc = lastCut
if lc and pct >= 0.005 and now > lc.endAt and not bigOn(now) then
lastCut = nil
if now <= lc.fullEnd + 0.5 then setCut(lc.key, cutOf(lc.key) + (CONFIG.BigDodgeCutBack or 0.25), "quay lại sớm bị dính đòn") end
end

if bigRec and now >= (bigRec.from or 0) - 0.1 and now <= bigRec.to + 0.3 then bigRec.dmg = bigRec.dmg + pct end
chainBreak(now, pct)
if hpChain.closed or now - hpChain.last > 1 then
closeHpChain()
hpChain = {start = now, last = now, dmg = 0, moved = false, done = false, closed = false,
boss = bossOnly and dodgeStats.bossName or nil, sig = bossOnly and findSignal(now) or nil}
end
local c = hpChain
c.last = now
c.dmg = c.dmg + pct
if now - displacedAt < 1 then c.moved = true end
if not c.done and (c.dmg >= CONFIG.LearnPercent or (c.moved and c.dmg >= CONFIG.LearnPullPercent)) then
c.done = true
learnFrom(c.start, now)
end
end
last = hp
end)
end




local HOSTILE = {}
for _, n in ipairs(CONFIG.HostileMovers or {}) do HOSTILE[n] = true end
local lastGrabAt = -math.huge

local function hostileName(inst)
if HOSTILE[inst.Name] then return inst.Name end
if inst:IsA("JointInstance") or inst:IsA("WeldConstraint") then
local folder = Workspace:FindFirstChild(CONFIG.AutoDungeon and "MOB" or "Monster")
for _, p in ipairs({inst.Part0, inst.Part1}) do
if p and folder and p:IsDescendantOf(folder) then return inst.ClassName .. " nối quái" end
end
end
end

local function onGrab(inst, name)
task.defer(function() pcall(function() inst:Destroy() end) end)
local now = os.clock()
dodgeStats.grabs = dodgeStats.grabs + 1
dodgeStats.grabNames[name] = (dodgeStats.grabNames[name] or 0) + 1
if now - lastGrabAt > 1 then print("[WePlay HUD] Bị gắn", name, "-> gỡ + né") end
lastGrabAt = now
if not (style.dodge() and farming()) then return end
if bossOnly and not CONFIG.BossFlyUp then
bigSignal("grab:" .. name, CONFIG.GrabDodgeTime, mobName(currentTarget), {instant = true, noNear = true})
elseif CONFIG.DodgeFlyUp and allowHigh() then
if now >= dodgeUntil then dodgeStats.flyUp = dodgeStats.flyUp + 1 end
dodgeUntil = math.max(dodgeUntil, now + CONFIG.GrabDodgeTime)
end
end

local function watchGrab(char)
if not CONFIG.AntiGrab then return end
local function check(d)
if not running() then return true end
local name = hostileName(d)
if name then onGrab(d, name) return true end
end
for _, d in ipairs(char:GetDescendants()) do check(d) end
char.DescendantAdded:Connect(function(d)
if check(d) then return end
if d:IsA("JointInstance") or d:IsA("WeldConstraint") then
task.delay(0.05, function()
if d.Parent then check(d) end
end)
end
end)
end

if player.Character then
task.spawn(watchGrab, player.Character)
task.spawn(watchHealth, player.Character)
end
local healthConn
healthConn = player.CharacterAdded:Connect(function(char)
if not running() then healthConn:Disconnect() return end
task.spawn(watchGrab, char)
watchHealth(char)
end)

task.spawn(function()
while running() do
for inst, conn in pairs(watched) do
if not inst.Parent then conn:Disconnect() watched[inst] = nil end
end
local folder = Workspace:FindFirstChild(CONFIG.AutoDungeon and "MOB" or "Monster")
if folder then
for _, animator in ipairs(folder:GetDescendants()) do

if animator:IsA("Humanoid") and not watched[animator] then
watched[animator] = animator.Died:Connect(function()
if running() then kills = kills + 1 end
end)
end
if animator:IsA("Animator") and not watched[animator] then
local model = animator:FindFirstAncestorOfClass("Model")
watched[animator] = animator.AnimationPlayed:Connect(function(track)
if running() and model then onEnemyAnim(model, track) end
end)
end
end
end
task.wait(1)
end
for _, conn in pairs(watched) do conn:Disconnect() end
end)



local function predictStep(now)
local f = fight
if not (CONFIG.PredictNoSignal and style.dodge() and bossOnly and not CONFIG.BossFlyUp
and f and f.model == currentTarget and f.preds < CONFIG.PredictMax) then return end
local c = rhythm.cycle[f.name]
if type(c) ~= "table" then return end
local base = math.max(f.lastNo or -math.huge, f.lastPred or -math.huge)
local at
if base == -math.huge then
if (c.fn or 0) < 1 then return end
at = f.start + c.first / c.fn
else
if (c.gn or 0) < 1 then return end
local gap = c.gap / c.gn
if gap < CONFIG.PredictMinGap then return end
at = base + gap
end
if now >= at + CONFIG.PredictTail then f.lastPred = at return end
if now < at - CONFIG.PredictLead then return end
f.lastPred, f.preds = at, f.preds + 1
dodgeStats.predicted = dodgeStats.predicted + 1
bigSignal("cycle:" .. f.name, at + CONFIG.PredictTail - now, f.name, {instant = true, noNear = true})
end



local gatherList, gatherAnchor = {}, nil
local gatherOff = false
local heldAt = {}

local function ownsPart(part)
if isnetworkowner then
local ok, res = pcall(isnetworkowner, part)
if ok and type(res) == "boolean" then return res end
end
local ok, age = pcall(function() return part.ReceiveAge end)
return ok and age == 0 and not part.Anchored
end

local function updateGather(anchor, anchorRoot)
local now = os.clock()
for m, at in pairs(heldAt) do
if now - at > 5 then heldAt[m] = nil end
end
gatherList, gatherAnchor = {}, nil
dodgeStats.gatherHeld = 0
if not (CONFIG.GatherMobs and anchorRoot) or bossOnly or gatherOff then return end
local list = scanEnemies(anchorRoot.Position, CONFIG.GatherRange)
if #list < 3 then return end
local weakest = math.huge
for _, e in ipairs(list) do
local h = e.model:FindFirstChildOfClass("Humanoid")
e.maxHp = h and h.MaxHealth or 0
if e.maxHp > 0 then weakest = math.min(weakest, e.maxHp) end
end
table.sort(list, function(a, b) return a.dist < b.dist end)
if sethiddenproperty then pcall(sethiddenproperty, player, "SimulationRadius", 1e9) end
local owned, notOwned = 0, 0
for _, e in ipairs(list) do
if #gatherList >= CONFIG.GatherMax then break end
if e.model ~= anchor and e.maxHp <= weakest * CONFIG.GatherBossRatio then
local root = getRoot(e.model)
if root and ownsPart(root) then
table.insert(gatherList, e.model)
owned = owned + 1
else
notOwned = notOwned + 1
end
end
end
gatherAnchor = #gatherList > 0 and anchor or nil
dodgeStats.gatherOwned = dodgeStats.gatherOwned + owned
dodgeStats.gatherNotOwned = dodgeStats.gatherNotOwned + notOwned
dodgeStats.gatherHeld = #gatherList
if dodgeStats.gatherOwned == 0 and dodgeStats.gatherNotOwned >= (CONFIG.GatherGiveUp or math.huge) then
gatherOff, dodgeStats.gatherOff = true, true
gatherList, gatherAnchor, dodgeStats.gatherHeld = {}, nil, 0
print(string.format("[WePlay HUD] Gom quái: server giữ hết quái (thử %d lượt-con, kéo được 0) -> tự tắt gom quái lần chạy này",
dodgeStats.gatherNotOwned))
end
end


local gatherConn
gatherConn = RunService.Heartbeat:Connect(function()
if not running() then gatherConn:Disconnect() return end
if #gatherList == 0 or bossOnly or not farming() then return end
local center = isAlive(gatherAnchor) and getRoot(gatherAnchor)
local _, _, myRoot = getCharacter()
if not (center and myRoot) then return end
local now, n = os.clock(), #gatherList
for i, m in ipairs(gatherList) do
local root = isAlive(m) and getRoot(m)
if root then
local a = i / n * 2 * math.pi
local pos = center.Position + Vector3.new(math.cos(a), 0, math.sin(a)) * CONFIG.GatherRadius
local away = pos - myRoot.Position
away = Vector3.new(away.X, 0, away.Z)
pcall(function()
root.CFrame = away.Magnitude > 0.1 and CFrame.lookAt(pos, pos + away.Unit) or CFrame.new(pos)
root.AssemblyLinearVelocity = Vector3.zero
root.CanCollide = false
end)
heldAt[m] = now
end
end
end)


task.spawn(function()
local anchor, lastScan = nil, -math.huge
while running() do
task.wait(CONFIG.HopDelay)
if bigRec and os.clock() > bigRec.to + 0.3 then finishBigRec() end
if not hpChain.closed and os.clock() - hpChain.last > 1 then closeHpChain() end
if farming() then
if not isAlive(anchor) then anchor, lastScan = currentTarget, -math.huge end
local anchorRoot = getRoot(anchor)
if anchorRoot and os.clock() - lastScan > 0.5 then
lastScan = os.clock()
hopGroup = getNearestEnemies(math.max(CONFIG.HopTargets, 1), anchorRoot.Position, CONFIG.HopRange)
bossOnly = CONFIG.Mode ~= "level" and #getNearestEnemies(2, anchorRoot.Position, math.huge) <= 1 -- Farm Lv: không dùng chế độ đánh boss (kite/né)
updateGather(anchor, anchorRoot)
end
updateBoss()
predictStep(os.clock())
orbitStep = (CONFIG.BossOrbit and bossOnly) and orbitStep + 1 or 0
highAngle = math.random() * 2 * math.pi
kiteAngle = nextKiteAngle(kiteAngle)
if CONFIG.HopTargets > 1 then
local safe = nextSafeTarget()
if safe then
currentTarget = safe
elseif style.dodge() and guessFly() and (danger[currentTarget] or 0) > os.clock() then
dodgeUntil = os.clock() + CONFIG.HopDelay * 2
end
end
end
end
end)



task.spawn(function()
local lastPos = {}
while running() do
task.wait(0.1)
local nowPos = {}
local folder = Workspace:FindFirstChild(CONFIG.AutoDungeon and "MOB" or "Monster")
local _, _, myRoot = getCharacter()
if style.dodge() and farming() and folder and myRoot then
local now = os.clock()
for _, hum in ipairs(folder:GetDescendants()) do
local root = hum:IsA("Humanoid") and hum.Health > 0 and getRoot(hum.Parent)
if root then
local model, pos = hum.Parent, root.Position
local prev = lastPos[model]
nowPos[model] = pos
local held = heldAt[model] and now - heldAt[model] < 0.5
if prev and not held and (pos - prev).Magnitude > CONFIG.TeleDetect then
if bossOnly then

local id = "tele:" .. mobName(model)
rememberAnim(model, id)
dodgeStats.bossTele = dodgeStats.bossTele + 1
local secs = CONFIG.BigAttacks[id]
if secs then bigSignal(id, secs, model.Name) end
elseif CONFIG.MobDodge ~= false and (pos - myRoot.Position).Magnitude <= CONFIG.DodgeRange then
danger[model] = now + CONFIG.TeleDangerTime
dodgeStats.tele = dodgeStats.tele + 1
local safe = nextSafeTarget(pos)
if safe then
currentTarget = safe
elseif guessFly() then
dodgeStats.flyUp = dodgeStats.flyUp + 1
dodgeUntil = now + CONFIG.TeleDangerTime
end
end
end
end
end
end
lastPos = nowPos
end
end)


do
local wList, wAt = {}, -math.huge
local function weaponsNow(now)
if now - wAt >= (CONFIG.WeaponRefresh or 0.3) or now < wAt then wList, wAt = getWeapons(), now end
return wList
end
local A = dodgeStats.atk
local M1KEY = {Power = "M1Fruit", Sword = "M1Sword", Combat = "M1Melee"}
local function m1Allowed(kind) return CONFIG.Mode ~= "level" or CONFIG[M1KEY[kind]] ~= false end
-- chiêu đi cùng nút spam của loại đó (chỉ lọc ở Farm Lv, Dungeon dùng nguyên danh sách)
local function skillList(now)
local all = weaponsNow(now)
if CONFIG.Mode ~= "level" then return all end
local out = {}
for _, w in ipairs(all) do if m1Allowed(w.kind) then out[#out + 1] = w end end
return out
end



task.spawn(function()
local nextAt, last = 0, os.clock()
while running() do
local now = os.clock()
local dt = math.clamp(now - last, 0, 0.5)
last = now
if farming() and not healApi.busy then
A.t = A.t + dt

if highMode() or kiting() then
A.m1Off = A.m1Off + dt
elseif now >= nextAt then
for _, w in ipairs(weaponsNow(now)) do
if table.find(CONFIG.M1Kinds, w.kind) and m1Allowed(w.kind) then invoke(w.id .. "_M1", "M1") end
end
A.m1 = A.m1 + 1

nextAt = (now - nextAt < CONFIG.M1Delay) and (nextAt + CONFIG.M1Delay) or (now + CONFIG.M1Delay)
end
end
task.wait()
end
end)







if CONFIG.SkillRotate then
task.spawn(function()
local rot = {}
while running() do
local now = os.clock()
local upSmart, upNormal, upDone
for _, st in pairs(rot) do
if st.held and (now - st.downAt >= CONFIG.HoldTime - 0.004 or now < st.downAt) then
if not upDone then
upDone = true
if farming() then upSmart, upNormal = smartAimCFrame(false), aimCFrame() end
end
local h = st.held
invoke(h.id, "Up", (h.smart and upSmart or upNormal) or h.hit)
st.held = nil
st.nextAt = st.downAt + CONFIG.HoldTime + (st.wrap and (CONFIG.CycleDelay or 0) or 0)
if st.nextAt < now - 0.05 then st.nextAt = now end
end
end
if farming() and not healApi.busy then
local smartHit, normalHit, aimed
for n, w in ipairs(skillList(now)) do
local st = rot[w.id]
if not st then st = {i = 0, nextAt = 0} rot[w.id] = st end
if not st.held and now >= st.nextAt - 0.004 then
local keys = {}
for _, key in ipairs(CONFIG.SkillKeys[w.kind] or {}) do
if not healApi.skip(w, key) then table.insert(keys, key) end
end
if not aimed then aimed, smartHit, normalHit = true, smartAimCFrame(true), aimCFrame() end
local smart = smartKind(w.kind)
local hit = smart and smartHit or normalHit
if #keys > 0 and hit then
st.i = st.i % #keys + 1
local id = w.id .. "_" .. keys[st.i]
invoke(id, "Down", hit)
st.held = {id = id, hit = hit, smart = smart}
st.downAt = (now - st.nextAt < 0.05) and math.min(st.nextAt, now) or now
st.wrap = st.i >= #keys
A.down = A.down + 1
if n == 1 and st.i == 1 then A.rounds = A.rounds + 1 end
end
end
end
end
task.wait()
end
end)
else
task.spawn(function()
local held, downAt, nextDown = nil, 0, 0
while running() do
local now = os.clock()
if held then
if now - downAt >= CONFIG.HoldTime - 0.004 or now < downAt then

local smartHit, normalHit
if farming() then smartHit, normalHit = smartAimCFrame(false), aimCFrame() end
for _, h in ipairs(held) do
invoke(h.id, "Up", (h.smart and smartHit or normalHit) or h.hit)
end
held, nextDown = nil, downAt + CONFIG.HoldTime + CONFIG.SkillDelay
if nextDown < now - CONFIG.SkillDelay then nextDown = now end
end
elseif farming() and not healApi.busy and now >= nextDown - 0.004 then
local smartHit, normalHit = smartAimCFrame(true), aimCFrame()
held, downAt = {}, (now - nextDown < CONFIG.SkillDelay) and math.min(nextDown, now) or now
for _, w in ipairs(skillList(now)) do
local smart = smartKind(w.kind)
local hit = smart and smartHit or normalHit
if hit then
for _, key in ipairs(CONFIG.SkillKeys[w.kind] or {}) do
if not healApi.skip(w, key) then
local id = w.id .. "_" .. key
invoke(id, "Down", hit)
table.insert(held, {id = id, hit = hit, smart = smart})
A.down = A.down + 1
end
end
end
end
A.rounds = A.rounds + 1
end
task.wait()
end
end)
end
end


local function healSetup()
local stats = {casts = 0, ok = 0, fail = 0, selfCasts = 0, teamCasts = 0, withMate = 0, noSword = 0, err = 0,
gainSum = 0, last = nil}
dodgeStats.heal = stats
local nextAt, fails, warnedNo = 0, 0, false
local lastPress


local cd = rhythm.healCd
if type(cd) ~= "table" or type(cd.lo) ~= "number" or type(cd.hi) ~= "number" then
cd = {lo = 0, hi = CONFIG.HealCooldown or 62}
rhythm.healCd = cd
end
stats.cd = cd
local lastOk, okChar, overMax
local overPrev = false

local function cdTarget() return (cd.hi - cd.lo > 3) and (cd.lo + cd.hi) / 2 or cd.hi end
local function cdLearn(ok, d)
local lo0, hi0 = cd.lo, cd.hi
if ok then
if overMax and overMax >= cd.hi and overPrev then cd.lo, cd.hi = overMax, d
else
cd.hi = math.min(cd.hi, d)
if cd.lo >= cd.hi then cd.lo = 0 end
end
else
cd.lo = math.max(cd.lo, d)
end
if cd.lo == lo0 and cd.hi == hi0 then return end
saveRhythm()
print(string.format("[WePlay HUD] Kiếm hồi máu: hồi chiêu %s %.0f giây (tự học, bấm lại sau %.0f giây)",
cd.hi - cd.lo > 3 and string.format("trong khoảng %.0f -", cd.lo) or "khoảng", cd.hi, cdTarget()))
end

local function nameHas(tool)
local n = tool.Name:lower()
for _, k in ipairs(CONFIG.HealNames or {}) do
if n:find(tostring(k):lower(), 1, true) then return true end
end
return false
end
healApi.isTool = function(tool) return CONFIG.HealSword == true and nameHas(tool) end
healApi.skip = function(w, key)
return CONFIG.HealSword == true and w.kind == "Sword" and key == CONFIG.HealKey and nameHas(w.tool)
end



local function findSword()
for _, container in ipairs({player.Character, player:FindFirstChildOfClass("Backpack")}) do
if container then
for _, tool in ipairs(container:GetChildren()) do
if tool:IsA("Tool") and nameHas(tool) then
return {tool = tool, kind = "Sword", id = "SW_" .. (tool.Name:gsub("%s*Fruit$", ""))}
end
end
end
end
end

local function ratioOf(model)
local h = model and model:FindFirstChildOfClass("Humanoid")
if h and h.Health > 0 and h.MaxHealth > 0 then return h.Health / h.MaxHealth end
end


local function hurtMate(myPos, below)
local best, bestR
for _, p in ipairs(Players:GetPlayers()) do
local char = p ~= player and p.Character
local r = char and ratioOf(char)
local root = r and char:FindFirstChild("HumanoidRootPart")
if root and r < below and (root.Position - myPos).Magnitude <= (CONFIG.HealTeamRange or 300) then
if not bestR or r < bestR then best, bestR = p, r end
end
end
return best, bestR
end



local InventoryEq
local function inventoryEq()
if not (InventoryEq and InventoryEq.Parent) then

local ok, r = pcall(function()
local f = Functions:FindFirstChild("InventoryEq")
if f and f:IsA("RemoteFunction") then return f end
for _, x in ipairs(ReplicatedStorage:GetDescendants()) do
if x.Name == "InventoryEq" and x:IsA("RemoteFunction") then return x end
end
end)
InventoryEq = ok and r or nil
end
return InventoryEq
end
healApi.inventoryEq = inventoryEq

local function toolNamed(name)
for _, container in ipairs({player.Character, player:FindFirstChildOfClass("Backpack")}) do
local t = container and container:FindFirstChild(name)
if t and t:IsA("Tool") then return t end
end
end
local function waitFor(f)
local untilAt = os.clock() + (CONFIG.HealInvWait or 1.5)
local r = f()
while not r and running() and os.clock() < untilAt do
task.wait(0.05)
r = f()
end
return r
end


local function cast(why, mate, w)
local char, hum, root = getCharacter()
if not (char and hum and root and hum.Health > 0) then return end
lastPress = nil
local backName
local startAt = os.clock()
local mine0 = hum.Health / math.max(hum.MaxHealth, 1)
local mate0 = mate and ratioOf(mate.Character)
local peakMine, peakMate = mine0, mate0 or 0
local prev
for _, t in ipairs(char:GetChildren()) do
if t:IsA("Tool") and not healApi.isTool(t) then prev = t break end
end
healApi.busy = true


local fired = false
local sigOk, healConn = pcall(function()
return char:GetAttributeChangedSignal("HealStack"):Connect(function()
if char:GetAttribute("HealStack") then fired = true end
end)
end)
local ok, err = pcall(function()
local function mateRoot()
local mc = mate and mate.Character
return mc and mc:FindFirstChild("HumanoidRootPart")
end
local function goToMate()
local mr = mateRoot()
if mr and root.Parent then
root.AssemblyLinearVelocity = Vector3.zero
root.CFrame = CFrame.new(mr.Position + Vector3.new(0, 3, 0))
end
end

local safe = not mate and (CONFIG.HealSafeUp or 0) > 0 and (root.Position + Vector3.new(0, CONFIG.HealSafeUp, 0)) or nil
local function hold()
if mate then goToMate()
elseif safe and root.Parent then
root.AssemblyLinearVelocity = Vector3.zero
root.CFrame = CFrame.new(safe)
end
end
local function waitHold(s)
local untilAt = os.clock() + s
repeat hold() task.wait(0.03) until os.clock() >= untilAt or not running()
end
hold()
local viaInv = not w
if not w then
local rf = inventoryEq()
if not rf then error("không thấy InventoryEq") end
for _, x in ipairs(getWeapons()) do
if x.kind == "Sword" and not healApi.isTool(x.tool) then backName = x.tool.Name break end
end
stats.inv = (stats.inv or 0) + 1
pcall(rf.InvokeServer, rf, CONFIG.HealSwordName)
hold()
w = waitFor(findSword)
if not w then error("kho đồ không đưa ra kiếm " .. tostring(CONFIG.HealSwordName)) end
end

local equipUntil, equipped = os.clock() + 1.5, false
while w.tool.Parent ~= char and os.clock() < equipUntil and running() do
if not equipped and (not viaInv or os.clock() > equipUntil - 1.1) then equipped = true pcall(hum.EquipTool, hum, w.tool) end
waitHold(0.03)
end
if w.tool.Parent ~= char then pcall(hum.EquipTool, hum, w.tool) end
waitHold(CONFIG.HealEquip or 0.1)

local stunUntil = os.clock() + 1
while char:FindFirstChild("Stun") and os.clock() < stunUntil and running() do waitHold(0.03) end
if char:FindFirstChild("Stun") then stats.stunned = (stats.stunned or 0) + 1 end

local healed = false
for press = 1, math.max(CONFIG.HealPresses or 1, 1) do
hold()
local hit = CFrame.new(root.Position)
lastPress = os.clock()
invoke(w.id .. "_" .. CONFIG.HealKey, "Down", hit)
waitHold(CONFIG.HoldTime)
invoke(w.id .. "_" .. CONFIG.HealKey, "Up", hit)

local holdUntil = os.clock() + math.max((CONFIG.HealHold or 1) - CONFIG.HoldTime, 0)
while running() and os.clock() < holdUntil and hum.Health > 0 do
waitHold(0.1)
peakMine = math.max(peakMine, hum.Health / math.max(hum.MaxHealth, 1))
local r = mate and ratioOf(mate.Character)
if r then peakMate = math.max(peakMate, r) end
if fired or math.max(peakMine - mine0, (mate0 and r) and (peakMate - mate0) or 0) >= (CONFIG.HealMinGain or 0.03) then healed = true break end
end
if healed or not running() or hum.Health <= 0 then break end
end

if backName and not toolNamed(backName) then
local rf = inventoryEq()
for _ = 1, 2 do
if rf then pcall(rf.InvokeServer, rf, backName) end
if waitFor(function() return toolNamed(backName) end) then break end
end
local t = toolNamed(backName)
if t then hum:EquipTool(t) else stats.lostMain = (stats.lostMain or 0) + 1 end

elseif prev and prev.Parent then
hum:EquipTool(prev)
else
for _, x in ipairs(getWeapons()) do
if x.kind == CONFIG.MainWeapon and not healApi.isTool(x.tool) then hum:EquipTool(x.tool) break end
end
end

local stayUntil = startAt + (CONFIG.HealStay or 0)
while running() and os.clock() < stayUntil and hum.Health > 0 and root.Parent do
task.wait(0.1)
if mate then goToMate() end
local m = hum.Health / math.max(hum.MaxHealth, 1)
peakMine = math.max(peakMine, m)
local r = mate and ratioOf(mate.Character)
if r then peakMate = math.max(peakMate, r) end
if m >= (CONFIG.HealDone or 0.9) and (not mate or not r or r >= (CONFIG.HealMateAlso or 0.8)) then break end
end
end)
healApi.busy = false
if ok then
pcall(function()
local checkUntil = os.clock() + (CONFIG.HealCheck or 1.5)
while running() and os.clock() < checkUntil and hum.Health > 0 do
task.wait(0.1)
peakMine = math.max(peakMine, hum.Health / math.max(hum.MaxHealth, 1))
local r = mate and ratioOf(mate.Character)
if r then peakMate = math.max(peakMate, r) end
end
end)
end
if sigOk and healConn then healConn:Disconnect() end
if fired then stats.fired = (stats.fired or 0) + 1 end
local now = os.clock()
stats.casts = stats.casts + 1
if not ok then
stats.err = stats.err + 1
stats.lastErr = tostring(err):sub(1, 160)
warn("[WePlay HUD] Lỗi lúc hồi máu (vẫn chạy tiếp): " .. tostring(err))
end
local gain = math.max(peakMine - mine0, mate0 and (peakMate - mate0) or 0)
local success = ok and (fired or gain >= (CONFIG.HealMinGain or 0.03))
if why == "mình" then stats.selfCasts = stats.selfCasts + 1 else stats.teamCasts = stats.teamCasts + 1 end
if mate then stats.withMate = stats.withMate + 1 end

local d = lastPress and lastOk and okChar == char and (lastPress - lastOk) or nil
if success then
stats.ok, fails = stats.ok + 1, 0
stats.gainSum = stats.gainSum + gain
if d then cdLearn(true, d) end
overPrev = overMax ~= nil and overMax >= cd.hi
lastOk, okChar, overMax = lastPress or now, char, nil
nextAt = lastOk + cdTarget()
elseif d and d < cd.hi then
stats.fail = stats.fail + 1
if why == "mình" then cdLearn(false, d) end
nextAt = math.max(now + (CONFIG.HealRetry or 5), lastOk + cdTarget())
else
stats.fail, fails = stats.fail + 1, fails + 1
if d then overMax = math.max(overMax or 0, d) end
nextAt = now + (fails >= 3 and cd.hi or (CONFIG.HealRetry or 5))
if fails >= 3 then fails = 0 end
end
stats.last = {at = now, why = why, mate = mate ~= nil, mine0 = mine0, mate0 = mate0, gain = gain, ok = success,
secs = now - startAt}
print(string.format("[WePlay HUD] Hồi máu (%s%s): máu mình %d%% -> %d%%%s | %s",
why, mate and ", tele tới đồng đội" or "", math.floor(mine0 * 100 + 0.5), math.floor(peakMine * 100 + 0.5),
mate0 and string.format(", đồng đội %d%% -> %d%%", math.floor(mate0 * 100 + 0.5), math.floor(peakMate * 100 + 0.5)) or "",
success and (gain >= (CONFIG.HealMinGain or 0.03) and "hồi được" or "chiêu hồi ra (HealStack) nhưng máu không tăng (đang bị đánh)")
or "máu không tăng (chiêu đang hồi?)"))
end

task.spawn(function()
local warned = false
while running() do
task.wait(0.1)
local ok, err = pcall(function()
if CONFIG.HealSword ~= true or healApi.busy then return end
local dungeon = inDungeon()
if not (CONFIG.AutoFarm and (dungeon or farming())) then return end
local now = os.clock()
if now < nextAt then return end
local _, hum, root = getCharacter()
if not (hum and root and hum.Health > 0 and hum.MaxHealth > 0) then return end

local selfLow = hum.Health / hum.MaxHealth < math.min(CONFIG.HealSelfBelow or 0.5, 0.85)
local mate
if dungeon then
mate = hurtMate(root.Position, selfLow and (CONFIG.HealMateAlso or 0.8) or (CONFIG.HealTeamBelow or 0.5))
end
if not (selfLow or mate) then return end
local w = findSword()
if not w and CONFIG.HealFromInventory and CONFIG.HealSwordName and inventoryEq() then
cast(selfLow and "mình" or "đồng đội", mate, nil)
if stats.last and not stats.last.ok and stats.err > (stats.invErr0 or 0) then
stats.invErr0 = stats.err
nextAt = os.clock() + 30
end
return
end
if not w then
stats.noSword = stats.noSword + 1
nextAt = now + 10
if not warnedNo then
warnedNo = true
print("[WePlay HUD] Không thấy kiếm hồi máu trong túi (tên chứa: " .. table.concat(CONFIG.HealNames or {}, ", ")
.. "): chưa hồi được, thử lại mỗi 10 giây")
end
return
end
cast(selfLow and "mình" or "đồng đội", mate, w)
end)
if not ok and not warned then
warned = true
warn("[WePlay HUD] Lỗi vòng hồi máu (vẫn chạy tiếp): " .. tostring(err))
end
end
end)
end
healSetup()



local function raceActive(char)
local ok, attrs = pcall(function() return char:GetAttributes() end)
if not ok or type(attrs) ~= "table" then return false end
for k, v in pairs(attrs) do
if v == true and tostring(k):find("AwakenV%d") then return true end
end
return false
end
task.spawn(function()
local nextAt, tries, warned = 0, 0, false
while running() do
task.wait(0.2)
local ok, err = pcall(function()
local mode = CONFIG.RaceMode or "on"
if mode == "off" or (mode == "v2" and CONFIG.DungeonStyle ~= 2) or not CONFIG.AutoFarm then return end
local char, hum = getCharacter()
if not (char and hum and hum.Health > 0 and hum.MaxHealth > 0) then return end
if raceActive(char) then
if tries > 0 then dodgeStats.raceOn = (dodgeStats.raceOn or 0) + 1 end
tries = 0
nextAt = os.clock() + (CONFIG.RaceCooldown or 58)
return
end
if os.clock() < nextAt or hum.Health / hum.MaxHealth >= (CONFIG.RaceBelow or 0.9) then return end
if not (inDungeon() or farming()) then return end
tries = tries + 1
nextAt = os.clock() + (tries >= 3 and 30 or (CONFIG.RaceRetry or 4))
if tries >= 3 then tries = 0 end
task.spawn(function() pcall(SkillAction.InvokeServer, SkillAction, CONFIG.RaceKey or "RC") end)
dodgeStats.race = (dodgeStats.race or 0) + 1
print(string.format("[WePlay HUD] Máu %d%%: bật tộc (gửi %s)", math.floor(hum.Health / hum.MaxHealth * 100 + 0.5), tostring(CONFIG.RaceKey or "RC")))
end)
if not ok and not warned then
warned = true
warn("[WePlay HUD] Không bật được tộc (vẫn chạy tiếp): " .. tostring(err))
end
end
end)


local oldGui = player:WaitForChild("PlayerGui"):FindFirstChild("WePlayHUD")
if oldGui then oldGui:Destroy() end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "WePlayHUD"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = player.PlayerGui









local Frame, Title, StatusLabel, KillLabel, ToggleBtn, farmCol
local sel, paintToggle = "dungeon", function() end
local SECTION_NAMES = {dungeon = "Dungeon", level = "Farm Lv"}
-- 2 mục lớn: dungeon / level. Không mục nào chạy cho tới khi bấm nút của mục đang chọn; bật mục này thì mục kia dừng.
local function toggleFarm()
local stop = CONFIG.AutoFarm and CONFIG.Mode == sel
CONFIG.AutoFarm, CONFIG.Mode = not stop, (not stop) and sel or nil
if not stop then CONFIG.AutoDungeon = sel == "dungeon" end
paintToggle()
end
do local buildMenu = function()
local C3 = Color3.fromRGB
local BG, TOPC, ROWC, ROWH, PILL, LINE, WELL, OFFT = C3(12, 13, 22), C3(28, 22, 50), C3(21, 23, 37), C3(31, 33, 54), C3(33, 35, 56), C3(42, 44, 68),
C3(16, 17, 29), C3(48, 51, 76)
local TXT, SUB, MUTED, A1, A2, A3, WHITE = C3(242, 243, 255), C3(150, 155, 188), C3(98, 102, 136), C3(0, 229, 255), C3(132, 92, 255),
C3(255, 72, 180), C3(255, 255, 255)
local FB, FM, FR, FX = Enum.Font.GothamBold, Enum.Font.GothamMedium, Enum.Font.Gotham, Enum.Font.Michroma
farmCol = {C3(255, 84, 128), C3(0, 214, 255), WHITE, WHITE}

local W, TOP, PY, CX, CW, CH, SUBH = 620, 56, 66, 126, 484, 132, 34
local H = PY + SUBH + CH + 10
local vw, vh = 1000, 600
pcall(function() local v = workspace.CurrentCamera.ViewportSize vw, vh = v.X, v.Y end)
local levels = (type(CONFIG.SmartLevels) == "table" and #CONFIG.SmartLevels > 0) and CONFIG.SmartLevels or {"Easy", "Normal", "Hard"}
local saved = type(env.WePlayMenu) == "table" and env.WePlayMenu or {}
env.WePlayMenu = saved
for k, v in pairs(saved) do CONFIG[k] = v end
local function set(k, v) CONFIG[k], saved[k] = v, v end
local function pct(x) return math.floor((tonumber(x) or 0) * 100 + 0.5) .. "%" end
local rows, pages, tabBtns, cur = {}, {}, {}, 1
local open = saved.MenuOpen ~= false
local refreshAll
pcall(function() ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling end)

local function new(class, parent, props)
local o = Instance.new(class)
for k, v in pairs(props) do o[k] = v end
o.Parent = parent
return o
end
local function round(o, r) new("UICorner", o, {CornerRadius = UDim.new(0, r or 10)}) return o end
local function border(o, color, th, tr)
return new("UIStroke", o, {Color = color, Thickness = th or 1, Transparency = tr or 0, ApplyStrokeMode = Enum.ApplyStrokeMode.Border})
end
local function text(parent, props)
local o = Instance.new(props.class or "TextLabel")
props.class = nil
o.BackgroundTransparency, o.BorderSizePixel, o.TextColor3, o.Font, o.TextSize = 1, 0, TXT, FM, 13
o.TextXAlignment = Enum.TextXAlignment.Left
for k, v in pairs(props) do o[k] = v end
o.Parent = parent
return o
end
local function button(parent, props)
props.class, props.BackgroundTransparency, props.AutoButtonColor = "TextButton", props.BackgroundTransparency or 0, false
props.TextXAlignment = props.TextXAlignment or Enum.TextXAlignment.Center
return text(parent, props)
end
local TS, TI
pcall(function() TS = game:GetService("TweenService") TI = TweenInfo.new(0.22, Enum.EasingStyle.Quint, Enum.EasingDirection.Out) end)
local function tween(o, props)
local ok = TS and pcall(function() TS:Create(o, TI, props):Play() end)
if not ok then for k, v in pairs(props) do o[k] = v end end
end


local function dragify(handle, target)
local dragging, sx, sy, sp, moveInput, downInput, moved = false, 0, 0, nil, nil, nil, false
handle.InputBegan:Connect(function(input)
local t = input.UserInputType
if t == Enum.UserInputType.MouseButton1 or t == Enum.UserInputType.Touch then
dragging, downInput, moved, sx, sy, sp = true, input, false, input.Position.X, input.Position.Y, target.Position
if t == Enum.UserInputType.Touch then moveInput = input end
end
end)
handle.InputChanged:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then moveInput = input end
end)
local c1, c2
c1 = UserInputService.InputChanged:Connect(function(input)
if not running() then c1:Disconnect() c2:Disconnect() return end
if dragging and input == moveInput then
local dx, dy = input.Position.X - sx, input.Position.Y - sy
if math.abs(dx) + math.abs(dy) > 6 then moved = true end
target.Position = UDim2.new(sp.X.Scale, sp.X.Offset + dx, sp.Y.Scale, sp.Y.Offset + dy)
end
end)
c2 = UserInputService.InputEnded:Connect(function(input)
if input == downInput or input.UserInputType == Enum.UserInputType.MouseButton1 then dragging = false end
end)
return function() return moved end
end


local anims = {}
local function seq(...)
local l, k = {...}, {}
for i, c in ipairs(l) do k[i] = ColorSequenceKeypoint.new((i - 1) / (#l - 1), c) end
return ColorSequence.new(k)
end
local AUR, AURLOOP = seq(A1, A2, A3), seq(A1, A2, A3, A1)
local function grad(o, colors, rot) return new("UIGradient", o, {Color = colors, Rotation = rot or 0}) end

local function makeLogo(box, S)
local ring = round(new("Frame", box, {Size = UDim2.new(0, S * 0.72, 0, S * 0.72), AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.new(0.5, 0, 0.5, 0), Rotation = 45, BackgroundColor3 = WHITE, BorderSizePixel = 0}), math.floor(S / 6))
local rg = grad(ring, AURLOOP)
round(new("Frame", ring, {Size = UDim2.new(1, -4, 1, -4), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 0),
BackgroundColor3 = BG, BorderSizePixel = 0}), math.floor(S / 7))
local pts, bw, bh, th, bars = {{0, 0}, {0.25, 1}, {0.5, 0.38}, {0.75, 1}, {1, 0}}, S * 0.44, S * 0.28, math.max(2, math.floor(S / 12)), {}
for i = 1, 4 do
local x1, y1 = (S - bw) / 2 + pts[i][1] * bw, (S - bh) / 2 + pts[i][2] * bh
local x2, y2 = (S - bw) / 2 + pts[i + 1][1] * bw, (S - bh) / 2 + pts[i + 1][2] * bh
bars[i] = round(new("Frame", box, {Size = UDim2.new(0, math.sqrt((x2 - x1) ^ 2 + (y2 - y1) ^ 2) + th * 0.6, 0, th),
AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0, (x1 + x2) / 2, 0, (y1 + y2) / 2),
Rotation = math.deg((math.atan2 or math.atan)(y2 - y1, x2 - x1)), BackgroundColor3 = WHITE, BorderSizePixel = 0}), th)
grad(bars[i], AUR)
end
local spark = round(new("Frame", box, {Size = UDim2.new(0, 4, 0, 4), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0, 0),
BackgroundColor3 = WHITE, BorderSizePixel = 0}), 2)
table.insert(anims, function(t)
rg.Rotation = (t * 140) % 360
spark.Position = UDim2.new(0.5, math.cos(t * 2.6) * S * 0.5, 0.5, math.sin(t * 2.6) * S * 0.5)
spark.BackgroundTransparency = 0.15 + 0.35 * (0.5 + 0.5 * math.sin(t * 7))
for i, b in ipairs(bars) do b.BackgroundTransparency = 0.28 * (0.5 + 0.5 * math.sin(t * 4 - i * 0.9)) end
end)
end


Frame = round(new("Frame", ScreenGui, {Size = UDim2.new(0, W, 0, open and H or TOP), AnchorPoint = Vector2.new(0.5, 0),
Position = UDim2.new(0.5, 0, 0, 8), BackgroundColor3 = WHITE, BorderSizePixel = 0, Active = true, ClipsDescendants = true}), 14)
grad(Frame, ColorSequence.new({ColorSequenceKeypoint.new(0, TOPC), ColorSequenceKeypoint.new(0.27, BG), ColorSequenceKeypoint.new(1, BG)}), 90)
local sc = math.min(1, (vw - 16) / W, (vh - 70) / H)
if sc < 1 then new("UIScale", Frame, {Scale = sc}) end
local edge = grad(new("UIStroke", Frame, {Color = WHITE, Thickness = 1.5}), AURLOOP)

local head = new("Frame", Frame, {Size = UDim2.new(1, 0, 0, TOP), BackgroundTransparency = 1, ClipsDescendants = true})
local motes = {}
for i = 1, 7 do
motes[i] = round(new("Frame", head, {Size = UDim2.new(0, 2 + i % 2, 0, 2 + i % 2), BackgroundColor3 = i % 3 == 0 and A3 or (i % 3 == 1 and A1 or A2),
BorderSizePixel = 0}), 2)
end
table.insert(anims, function(t)
for i, m in ipairs(motes) do
local ph = (t * (0.18 + i * 0.025) + i * 0.37) % 1
m.Position = UDim2.new(0, 60 + i * 52 + 6 * math.sin(t * 1.3 + i), 0, TOP * (1 - ph))
m.BackgroundTransparency = 0.25 + 0.75 * ph
end
end)
local grip = new("Frame", Frame, {Size = UDim2.new(1, 0, 0, TOP), BackgroundTransparency = 1, Active = true})
if not pcall(dragify, grip, Frame) then Frame.Draggable = true end

local logo = button(Frame, {Size = UDim2.new(0, 40, 0, 40), Position = UDim2.new(0, 10, 0, 8), BackgroundTransparency = 1, Text = ""})
makeLogo(logo, 40)
local word = text(Frame, {Size = UDim2.new(0, 132, 0, 20), Position = UDim2.new(0, 58, 0, 8), Text = "WEPLAY", Font = FX, TextSize = 16,
TextColor3 = WHITE})
local shine = grad(word, ColorSequence.new({ColorSequenceKeypoint.new(0, TXT), ColorSequenceKeypoint.new(0.42, TXT),
ColorSequenceKeypoint.new(0.5, A1), ColorSequenceKeypoint.new(0.58, TXT), ColorSequenceKeypoint.new(1, TXT)}))
table.insert(anims, function(t) shine.Offset = Vector2.new((t * 0.55) % 2.6 - 1.3, 0) end)
Title = text(Frame, {Size = UDim2.new(0, 132, 0, 14), Position = UDim2.new(0, 58, 0, 30), Text = "HUD v64", Font = FR, TextSize = 10,
TextColor3 = SUB, TextTruncate = Enum.TextTruncate.AtEnd})
new("Frame", Frame, {Size = UDim2.new(0, 1, 0, 32), Position = UDim2.new(0, 196, 0, 12), BackgroundColor3 = LINE, BorderSizePixel = 0})

local halo = round(new("Frame", Frame, {Size = UDim2.new(0, 8, 0, 8), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0, 212, 0, 18),
BackgroundColor3 = A1, BackgroundTransparency = 0.6, BorderSizePixel = 0}), 8)
local dot = round(new("Frame", Frame, {Size = UDim2.new(0, 8, 0, 8), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0, 212, 0, 18),
BackgroundColor3 = A1, BorderSizePixel = 0}), 4)
StatusLabel = text(Frame, {Size = UDim2.new(0, W - 196 - 8 - 222, 0, 18), Position = UDim2.new(0, 222, 0, 9), Text = "Đang chờ...", TextSize = 12,
TextTruncate = Enum.TextTruncate.AtEnd})
KillLabel = text(Frame, {Size = UDim2.new(0, W - 196 - 8 - 206, 0, 16), Position = UDim2.new(0, 206, 0, 30), Text = "Quái hạ: 0 | 0.0/phút",
Font = FR, TextSize = 11, TextColor3 = SUB, TextTruncate = Enum.TextTruncate.AtEnd})

ToggleBtn = round(button(Frame, {Size = UDim2.new(0, 104, 0, 38), Position = UDim2.new(1, -196, 0, 9), Font = FB, TextSize = 13,
Text = "", BackgroundColor3 = farmCol[2], TextColor3 = farmCol[4]}), 10)
grad(ToggleBtn, seq(WHITE, C3(176, 140, 255)))
local farmGlow = border(ToggleBtn, WHITE, 1.5, 0.5)
ToggleBtn.MouseButton1Click:Connect(toggleFarm)
paintToggle = function()
local on = CONFIG.AutoFarm and CONFIG.Mode == sel
ToggleBtn.Text = (on and "Dừng " or "Chạy ") .. SECTION_NAMES[sel]
ToggleBtn.BackgroundColor3 = farmCol[on and 1 or 2]
ToggleBtn.TextColor3 = farmCol[on and 3 or 4]
end
local moreBtn = round(button(Frame, {Size = UDim2.new(0, 76, 0, 38), Position = UDim2.new(1, -84, 0, 9), BackgroundColor3 = PILL,
Text = "", Font = FB, TextSize = 12, TextColor3 = TXT}), 10)
border(moreBtn, LINE, 1)

local beam = new("Frame", Frame, {Size = UDim2.new(1, 0, 0, 2), Position = UDim2.new(0, 0, 0, TOP), BackgroundColor3 = WHITE, BorderSizePixel = 0})
local beamG = grad(beam, AURLOOP)
table.insert(anims, function(t) beamG.Offset = Vector2.new(0.5 * math.sin(t * 0.9), 0) end)
local function setOpen(v)
open = v
saved.MenuOpen = v
moreBtn.Text = v and "Thu gọn" or "Cài đặt"
tween(Frame, {Size = UDim2.new(0, W, 0, v and H or TOP)})
end
moreBtn.MouseButton1Click:Connect(function() setOpen(not open) end)
logo.MouseButton1Click:Connect(function() setOpen(not open) end)

local openBtn = round(button(ScreenGui, {Name = "WePlayOpen", Size = UDim2.new(0, 48, 0, 48), Position = UDim2.new(0, 8, 0.4, 0),
BackgroundColor3 = BG, Text = "", Visible = false, Active = true}), 14)
local openEdge = grad(new("UIStroke", openBtn, {Color = WHITE, Thickness = 1.5}), AURLOOP)
local logoBox = new("Frame", openBtn, {Size = UDim2.new(0, 40, 0, 40), Position = UDim2.new(0, 4, 0, 4), BackgroundTransparency = 1})
makeLogo(logoBox, 40)
local okD, dragged = pcall(dragify, openBtn, openBtn)
if not okD then openBtn.Draggable = true dragged = function() return false end end
openBtn.MouseButton1Click:Connect(function()
if dragged() then return end
Frame.Visible, openBtn.Visible = true, false
end)


local TABS, TH = {"Dungeon", "Farm Lv"}, (SUBH + CH) / 2
local DPAGES, lastDungeon = {{1, "Chính"}, {2, "Máu & né"}, {3, "Tộc"}, {5, "Server"}}, 1 -- trang con của mục Dungeon
new("Frame", Frame, {Size = UDim2.new(0, 1, 0, SUBH + CH + 10), Position = UDim2.new(0, 119, 0, TOP + 2), BackgroundColor3 = LINE, BorderSizePixel = 0})
local ind = round(new("Frame", Frame, {Size = UDim2.new(0, 104, 0, TH - 6), Position = UDim2.new(0, 8, 0, PY + 3), BackgroundColor3 = WHITE,
BackgroundTransparency = 0.8, BorderSizePixel = 0}), 10)
grad(ind, AUR)
grad(round(new("Frame", ind, {Size = UDim2.new(0, 3, 0, 18), Position = UDim2.new(0, 0, 0.5, -9), BackgroundColor3 = WHITE, BorderSizePixel = 0}), 2),
AUR, 90)
for i, name in ipairs(TABS) do
tabBtns[i] = button(Frame, {Size = UDim2.new(0, 104, 0, TH), Position = UDim2.new(0, 8, 0, PY + (i - 1) * TH), BackgroundTransparency = 1,
Text = name, Font = FB, TextSize = 14, TextXAlignment = Enum.TextXAlignment.Left})
new("UIPadding", tabBtns[i], {PaddingLeft = UDim.new(0, 16)})
tabBtns[i].MouseButton1Click:Connect(function()
sel = i == 1 and "dungeon" or "level"
cur = i == 1 and lastDungeon or 4
refreshAll()
end)
end
for i = 1, 5 do
pages[i] = new("Frame", Frame, {Name = "Page" .. i, Size = UDim2.new(0, CW, 0, CH), Position = UDim2.new(0, CX, 0, PY + SUBH),
BackgroundTransparency = 1, BorderSizePixel = 0})
end
local subBtns, subW = {}, CW / #DPAGES
for k, d in ipairs(DPAGES) do
subBtns[k] = round(button(Frame, {Size = UDim2.new(0, subW - 6, 0, 28), Position = UDim2.new(0, CX + (k - 1) * subW, 0, PY), BackgroundColor3 = PILL,
Text = d[2], Font = FB, TextSize = 12, TextColor3 = SUB}), 8)
subBtns[k].MouseButton1Click:Connect(function() lastDungeon, cur = d[1], d[1] refreshAll() end)
end
local lvHead = text(Frame, {Size = UDim2.new(0, CW, 0, 28), Position = UDim2.new(0, CX + 4, 0, PY), Text = "FARM THEO LEVEL · lv1 → max", Font = FB,
TextSize = 12, TextColor3 = A2, Visible = false})
local function label(p, x, y, w, h, s)
return text(p, {Size = UDim2.new(0, w, 0, h), Position = UDim2.new(0, x, 0, y), Text = s, Font = FB, TextSize = 11, TextColor3 = A2,
TextWrapped = true})
end

local function tile(p, x, y, w, h, name, key, onClick)
local t = round(button(p, {Size = UDim2.new(0, w, 0, h), Position = UDim2.new(0, x, 0, y), BackgroundColor3 = ROWC, Text = ""}), 10)
local st = border(t, LINE, 1)
local lab = text(t, {Size = UDim2.new(1, -56, 1, 0), Position = UDim2.new(0, 10, 0, 0), Text = name, TextSize = 12, TextWrapped = true})
local function on() return key and (CONFIG[key] == true or (key == "DungeonStyle" and CONFIG.DungeonStyle == 2)) end
if key then
local track = round(new("Frame", t, {Size = UDim2.new(0, 36, 0, 20), Position = UDim2.new(1, -44, 0.5, -10), BackgroundColor3 = OFFT,
BorderSizePixel = 0}), 10)
local tg = grad(track, AUR)
local knob = round(new("Frame", track, {Size = UDim2.new(0, 16, 0, 16), Position = UDim2.new(0, 2, 0, 2), BackgroundColor3 = SUB,
BorderSizePixel = 0}), 8)
local last
table.insert(rows, function()
local v = on() and true or false
t.BackgroundColor3 = v and ROWH or ROWC
st.Color, st.Transparency = v and A2 or LINE, v and 0.45 or 0
lab.TextColor3 = v and TXT or SUB
tg.Enabled = v
track.BackgroundColor3, knob.BackgroundColor3 = v and WHITE or OFFT, v and WHITE or SUB
if v ~= last then last = v tween(knob, {Position = UDim2.new(0, v and 18 or 2, 0, 2)}) end
end)
else
lab.TextColor3 = SUB
local mini = round(new("Frame", t, {Size = UDim2.new(0, 26, 0, 26), Position = UDim2.new(1, -38, 0.5, -13), BackgroundColor3 = BG,
BorderSizePixel = 0}), 8)
grad(new("UIStroke", mini, {Color = WHITE, Thickness = 1}), AURLOOP)
text(mini, {Size = UDim2.new(1, 0, 1, 0), Text = "W", Font = FX, TextSize = 10, TextColor3 = A1, TextXAlignment = Enum.TextXAlignment.Center})
end
t.MouseButton1Click:Connect(function()
if onClick then onClick() else set(key, not CONFIG[key]) end
if key then print("[WePlay HUD] Menu: " .. name .. " " .. (on() and "BẬT" or "TẮT")) end
refreshAll()
end)
end

local function segmented(p, x, y, w, h, opts, get, pick)
local box = round(new("Frame", p, {Size = UDim2.new(0, w, 0, h), Position = UDim2.new(0, x, 0, y), BackgroundColor3 = WELL,
BorderSizePixel = 0}), 10)
border(box, LINE, 1)
local bw, bs, fs, ss = w / #opts, {}, {}, {}
for i, o in ipairs(opts) do

fs[i] = round(new("Frame", box, {Size = UDim2.new(0, bw - 6, 1, -6), Position = UDim2.new(0, (i - 1) * bw + 3, 0, 3), BackgroundColor3 = WHITE,
BackgroundTransparency = 1, BorderSizePixel = 0}), 8)
grad(fs[i], AUR)
ss[i] = border(fs[i], A2, 1, 1)
local b = button(box, {Size = UDim2.new(0, bw - 6, 1, -6), Position = UDim2.new(0, (i - 1) * bw + 3, 0, 3), BackgroundTransparency = 1,
Text = o[2], Font = FB, TextSize = 12, TextColor3 = SUB})
b.MouseButton1Click:Connect(function() pick(o[1]) refreshAll() end)
bs[i] = b
end
table.insert(rows, function()
local v = get()
for i, o in ipairs(opts) do
local sel = o[1] == v
fs[i].BackgroundTransparency, ss[i].Transparency, bs[i].TextColor3 = sel and 0.72 or 1, sel and 0.35 or 1, sel and WHITE or SUB
end
end)
end

local function stepper(p, x, y, w, h, name, key, step, lo, hi, fmt)
local r = round(new("Frame", p, {Size = UDim2.new(0, w, 0, h), Position = UDim2.new(0, x, 0, y), BackgroundColor3 = ROWC, BorderSizePixel = 0}), 10)
border(r, LINE, 1)
local bsz = h - 8
text(r, {Size = UDim2.new(1, -(bsz * 2 + 64), 1, 0), Position = UDim2.new(0, 12, 0, 0), Text = name, TextSize = 12, TextWrapped = true})
local function b(t, x)
local o = round(button(r, {Size = UDim2.new(0, bsz, 0, bsz), Position = UDim2.new(1, x, 0, 4), BackgroundColor3 = PILL,
Text = t, Font = FB, TextSize = 18, TextColor3 = A1}), 8)
border(o, LINE, 1)
return o
end
local minus, plus = b("−", -(bsz * 2 + 48)), b("+", -(bsz + 4))
local val = text(r, {Size = UDim2.new(0, 44, 1, 0), Position = UDim2.new(1, -(bsz + 48), 0, 0), Font = FB, TextSize = 13,
TextXAlignment = Enum.TextXAlignment.Center})
local function bump(d)
local v = math.clamp((tonumber(CONFIG[key]) or lo) + d, lo, hi)
set(key, math.floor(v / step + 0.5) * step)
print("[WePlay HUD] Menu: " .. name .. " = " .. fmt(CONFIG[key]))
refreshAll()
end
minus.MouseButton1Click:Connect(function() bump(-step) end)
plus.MouseButton1Click:Connect(function() bump(step) end)
table.insert(rows, function() val.Text = fmt(CONFIG[key]) end)
end

local tiles = {
{"Hầm v2", "DungeonStyle", function() style.set(CONFIG.DungeonStyle == 2 and 1 or 2) end},
{"Kiếm hồi máu", "HealSword"}, {"Né đòn", "AutoDodge"}, {"Tự chọn độ khó", "SmartDifficulty"},
{"Ẩn menu", false, function() Frame.Visible, openBtn.Visible = false, true end},
}
local tw = (CW - 16) / 3
for i, s in ipairs(tiles) do
tile(pages[1], ((i - 1) % 3) * (tw + 8), math.floor((i - 1) / 3) * 46, tw, 40, s[1], s[2] or nil, s[3])
end
local diffHead = label(pages[1], 0, 92, 70, 40, "ĐỘ KHÓ")
local dopts = {}
for i, l in ipairs(levels) do dopts[i] = {l, l} end
segmented(pages[1], 74, 92, CW - 74, 40, dopts, function() return CONFIG.DungeonDifficulty end, function(v)
set("SmartDifficulty", false)
set("DungeonDifficulty", v)
print("[WePlay HUD] Menu: độ khó " .. tostring(v) .. " (tự chọn độ khó TẮT)")
end)

local sw = (CW - 8) / 2
stepper(pages[2], 0, 0, sw, 44, "Tự hồi khi máu dưới", "HealSelfBelow", 0.05, 0.3, 0.85, pct)
stepper(pages[2], sw + 8, 0, sw, 44, "Hồi đồng đội khi máu dưới", "HealTeamBelow", 0.05, 0.2, 0.95, pct)
stepper(pages[2], 0, 52, sw, 44, "Tầm tìm đồng đội (studs)", "HealTeamRange", 100, 100, 2000, tostring)
stepper(pages[2], sw + 8, 52, sw, 44, "Né xa khi máu dưới", "LowHpPercent", 0.05, 0.1, 0.3, pct)
text(pages[2], {Size = UDim2.new(1, 0, 0, 20), Position = UDim2.new(0, 2, 0, 106), Text = "Bật / tắt Kiếm hồi máu và Né đòn ở thẻ Chính",
Font = FR, TextSize = 11, TextColor3 = MUTED})

local RACE = {v2 = "Chỉ Hầm v2", on = "Luôn bật", off = "Tắt"}
label(pages[3], 0, 0, 70, 40, "TỰ BẬT")
segmented(pages[3], 74, 0, CW - 74, 40, {{"v2", RACE.v2}, {"on", RACE.on}, {"off", RACE.off}}, function() return CONFIG.RaceMode or "v2" end,
function(v)
set("RaceMode", v)
print("[WePlay HUD] Menu: tự bật tộc " .. RACE[v])
end)
label(pages[3], 0, 46, 70, 40, "CÁCH BẬT")
text(pages[3], {Size = UDim2.new(0, CW - 74, 0, 40), Position = UDim2.new(0, 74, 0, 46), Font = FR, TextSize = 11, TextColor3 = SUB, TextWrapped = true,
Text = "Tự gửi lệnh tộc như Wukong (không cần phím). Tộc đang bật thì chờ hết hiệu ứng + 58 giây mới bật lại."})
stepper(pages[3], 0, 92, CW, 40, "Bật tộc khi máu dưới", "RaceBelow", 0.05, 0.2, 0.95, pct)

local rj = round(button(pages[5], {Size = UDim2.new(0, CW, 0, 48), Position = UDim2.new(0, 0, 0, 0), BackgroundColor3 = ROWH,
Text = "Rejoin server", Font = FB, TextSize = 15, TextColor3 = TXT}), 10)
border(rj, A2, 1, 0.35)
local rjInfo = text(pages[5], {Size = UDim2.new(0, CW - 4, 0, 72), Position = UDim2.new(0, 2, 0, 56), Font = FR, TextSize = 12, TextColor3 = SUB,
TextWrapped = true, TextYAlignment = Enum.TextYAlignment.Top,
Text = "Vào lại đúng server đang chơi (ở 1 mình thì vào server mới).\nVào xong chạy lại script (hoặc để file vào thư mục autoexec của executor để tự chạy)."})
rj.MouseButton1Click:Connect(function()
rjInfo.Text, rjInfo.TextColor3 = "Đang vào lại server...", A1
local ok, err = pcall(function()
local TP = game:GetService("TeleportService")
if #Players:GetPlayers() <= 1 then TP:Teleport(game.PlaceId, player)
else TP:TeleportToPlaceInstance(game.PlaceId, game.JobId, player) end
end)
print("[WePlay HUD] Menu: Rejoin server" .. (ok and "" or (" lỗi: " .. tostring(err))))
if not ok then rjInfo.Text, rjInfo.TextColor3 = "Không vào lại được: " .. tostring(err), A3 end
end)

local t3, t4 = (CW - 16) / 3, (CW - 24) / 4
for i, s in ipairs({{"Auto Level", "AutoLevel"}, {"Auto Quest", "AutoQuest"}, {"Auto Sea", "AutoSea2"}}) do
tile(pages[4], (i - 1) * (t3 + 8), 0, t3, 40, s[1], s[2])
end
for i, s in ipairs({{"Trái: M1 + chiêu", "M1Fruit"}, {"Kiếm: M1 + chiêu", "M1Sword"}, {"Melee: M1 + chiêu", "M1Melee"}}) do
tile(pages[4], (i - 1) * (t3 + 8), 46, t3, 40, s[1], s[2])
end
for i, s in ipairs({{"Cộng Melee", "StatMelee"}, {"Cộng Sword", "StatSword"}, {"Cộng Fruit", "StatFruit"}, {"Cộng Defense", "StatDefense"}}) do
tile(pages[4], (i - 1) * (t4 + 8), 92, t4, 40, s[1], s[2])
end
refreshAll = function()
local runTab = CONFIG.AutoFarm and (CONFIG.Mode == "dungeon" and 1 or CONFIG.Mode == "level" and 2)
local inLevel = cur == 4
for i, pg in ipairs(pages) do pg.Visible = i == cur end
for i, b in ipairs(tabBtns) do b.TextColor3 = i == runTab and A1 or ((i == 2) == inLevel and TXT or SUB) end
for k, d in ipairs(DPAGES) do
subBtns[k].Visible = not inLevel
subBtns[k].BackgroundColor3, subBtns[k].TextColor3 = (cur == d[1]) and ROWH or PILL, (cur == d[1]) and TXT or SUB
end
lvHead.Visible = inLevel
tween(ind, {Position = UDim2.new(0, 8, 0, PY + 3 + (inLevel and TH or 0))})
for _, r in ipairs(rows) do r() end
diffHead.Text = CONFIG.SmartDifficulty and "ĐỘ KHÓ\ntự chọn" or "ĐỘ KHÓ"
diffHead.TextColor3 = CONFIG.SmartDifficulty and A1 or A2
moreBtn.Text = open and "Thu gọn" or "Cài đặt"
Title.Text = "HUD v64 · " .. (CONFIG.Mode == "level" and "Farm Lv" or CONFIG.Mode == "dungeon" and ("Hầm " .. tostring(CONFIG.DungeonDifficulty)) or "Chờ chọn mục")
.. (CONFIG.DungeonStyle == 2 and " · v2" or "")
paintToggle()
end
refreshAll()

local function animate(t)
edge.Rotation = (t * 70) % 360
openEdge.Rotation = edge.Rotation
for _, f in ipairs(anims) do f(t) end
local farming, ph = CONFIG.AutoFarm, (t * 1.2) % 1
dot.BackgroundColor3 = farming and A1 or MUTED
halo.Visible = farming
halo.Size = UDim2.new(0, 8 + 12 * ph, 0, 8 + 12 * ph)
halo.BackgroundTransparency = 0.45 + 0.55 * ph
farmGlow.Transparency = farming and (0.25 + 0.6 * (0.5 + 0.5 * math.sin(t * 3))) or 1
end
local t0, warned = os.clock(), false
animate(0)
task.spawn(function()
while running() do
if Frame.Visible or openBtn.Visible then
local ok, e = pcall(animate, os.clock() - t0)
if not ok and not warned then warned = true warn("[WePlay HUD] menu hiệu ứng lỗi: " .. tostring(e)) end
end
task.wait(0.05)
end
end)
task.spawn(function()
while running() do
task.wait(0.5)
pcall(refreshAll)
end
end)

-- Tự rejoin khi bị Disconnect (cả Dungeon lẫn Farm Lv, khi đang chạy): ghi cờ + mục đang chạy, queue_on_teleport nạp lại script từ GitHub, vào lại game; bản mới thấy cờ (trong 10 phút) thì tự bật lại đúng mục đó.
local RESUME = "WePlayHUD_resume.txt"
if isfile and readfile and delfile and select(2, pcall(isfile, RESUME)) == true then
local okr, txt = pcall(readfile, RESUME)
pcall(delfile, RESUME)
local ts, mode = tostring(okr and txt or ""):match("^(%d+)|(%a+)$")
if ts and (mode == "level" or mode == "dungeon") and os.time() - tonumber(ts) < 600 then
task.spawn(function()
task.wait(4)
if running() and not CONFIG.AutoFarm then sel = mode toggleFarm() end
end)
end
end
local rejoining = false
local function rejoin()
if rejoining or not (CONFIG.AutoFarm and CONFIG.Mode) then return end
rejoining = true
warn("[WePlay HUD] Bị ngắt kết nối, tự vào lại game để chạy tiếp")
if writefile then pcall(writefile, RESUME, os.time() .. "|" .. CONFIG.Mode) end
local q = queue_on_teleport or (syn and syn.queue_on_teleport)
if q then pcall(q, 'loadstring(game:HttpGet("https://raw.githubusercontent.com/zqiloser/weplay/main/weplay_hud_v64.lua"))()') end
for _ = 1, 20 do
if not running() then return end
pcall(function() game:GetService("TeleportService"):Teleport(game.PlaceId, player) end)
task.wait(15)
end
end
pcall(function()
game:GetService("GuiService").ErrorMessageChanged:Connect(function(m) if m and m ~= "" then task.spawn(rejoin) end end)
end)
pcall(function()
local ov = game:GetService("CoreGui").RobloxPromptGui.promptOverlay
ov.ChildAdded:Connect(function(c) if c.Name == "ErrorPrompt" then task.spawn(rejoin) end end)
end)
end
buildMenu()
end

local function padText(pad)
local parts = {}
local gui = pad:FindFirstChild("BillboardGui")
if gui then
for _, d in ipairs(gui:GetDescendants()) do
if d:IsA("TextLabel") and d.Text ~= "" then table.insert(parts, d.Text) end
end
end
return table.concat(parts, " | ")
end





local smartApi = {}

local function smartSetup()
local SMART_FILE = "WePlayHUD_do_kho.json"
local smart = env.WePlaySmart
if CONFIG.ForgetLearned then
smart = {}
if writefile then pcall(writefile, SMART_FILE, "{}") end
elseif not smart then
local ok, data = pcall(function() return HttpService:JSONDecode(readfile(SMART_FILE)) end)
smart = (ok and type(data) == "table") and data or {}
end
for _, k in ipairs({"rows", "final", "cand", "cur", "lock", "why", "gapc", "gapEnd"}) do
if type(smart[k]) ~= "table" then smart[k] = {} end
end
env.WePlaySmart = smart
dodgeStats.smart = smart

if type(CONFIG.FinalBoss) ~= "table" then CONFIG.FinalBoss = {} end
local learnedFinal = {}
for level, name in pairs(smart.final) do
if CONFIG.FinalBoss[level] == nil and type(name) == "string" then CONFIG.FinalBoss[level], learnedFinal[level] = name, true end
end
local LEVELS = (type(CONFIG.SmartLevels) == "table" and #CONFIG.SmartLevels > 0) and CONFIG.SmartLevels or {"Easy", "Normal", "Hard"}

local function saveSmart()
if writefile then pcall(function() writefile(SMART_FILE, HttpService:JSONEncode(smart)) end) end
end
local ROW_NUM = {"runs", "ok", "deaths", "fails"}
local function levelIndex(level)
for i, l in ipairs(LEVELS) do
if l == level then return i end
end
return nil
end
local function smartRow(level, n, create)
local key = tostring(level) .. "|" .. tostring(n)
local r = smart.rows[key]
if type(r) ~= "table" then
if not create then return nil end
r = {runs = 0, ok = 0, deaths = 0, fails = 0, times = {}}
smart.rows[key] = r
end
if type(r.times) ~= "table" then r.times = {} end
for _, k in ipairs(ROW_NUM) do
if type(r[k]) ~= "number" then r[k] = tonumber(r[k]) or 0 end
end
return r
end

local function lastTime(level, n)
local r = smartRow(level, n)
local ts = r and r.times
if not ts or #ts == 0 then return nil end
return tonumber(ts[#ts])
end
local function mmss(s)
s = math.max(math.floor((tonumber(s) or 0) + 0.5), 0)
return string.format("%d:%02d", math.floor(s / 60), s % 60)
end

local function startLevel(n)
local by = type(CONFIG.SmartByPlayers) == "table" and CONFIG.SmartByPlayers[n]
if levelIndex(by) then return by end
return LEVELS[levelIndex(CONFIG.DungeonDifficulty) or 1]
end

local function pickLevel(n)
n = math.clamp(math.floor(tonumber(n) or 1), 1, 6)
local key = tostring(n)
local lv = smart.cur[key]
if not levelIndex(lv) then lv = startLevel(n) end
local why = smart.why[key]
if type(why) ~= "string" or why == "" then why = string.format("%d người: %s (ban đầu)", n, lv) end
return lv, why
end


local function padPlayers(pad)
local okR, rad = pcall(function()
local s = pad.Size
return math.max(s.X, s.Y, s.Z) / 2 + 3
end)
local radius = math.clamp(tonumber(CONFIG.SmartPadRadius) or (okR and tonumber(rad)) or 12, 6, 40)
local c = pad.Position
local okP, list = pcall(function() return Players:GetPlayers() end)
local n = 0
for _, p in ipairs((okP and type(list) == "table") and list or {}) do
local ch = p.Character
local r = ch and ch:FindFirstChild("HumanoidRootPart")
local h = ch and ch:FindFirstChildOfClass("Humanoid")
if r and h and h.Health > 0 then
local d = r.Position - c
if math.sqrt(d.X * d.X + d.Z * d.Z) <= radius and math.abs(d.Y) <= 15 then n = n + 1 end
end
end
return math.max(n, 1)
end


local function partyInside(pos)
local okP, list = pcall(function() return Players:GetPlayers() end)
local n = 0
for _, p in ipairs((okP and type(list) == "table") and list or {}) do
local ch = p.Character
local r = ch and ch:FindFirstChild("HumanoidRootPart")
if r and r.Position.Y > CONFIG.DungeonMinY and (r.Position - pos).Magnitude <= 400 then n = n + 1 end
end
return n
end

local smartRun = nil
local padN, padWhy, padTxt = nil, nil, nil
dodgeStats.smartRun, dodgeStats.smartLast = nil, nil


local function smartFinish(now)
local r = smartRun
smartRun, dodgeStats.smartRun = nil, nil
if not r then return end
if r.partial or r.manual then
print("[WePlay HUD] Lượt hầm vừa rồi không tính vào tự chọn độ khó ("
.. (r.partial and "bật HUD giữa lượt" or "tắt farm / tắt tự vào hầm giữa lượt") .. ")")
return
end
local level = r.level
local n = math.clamp(math.floor(((r.n or 0) > 0) and r.n or r.padN or 1), 1, 6)
local key = tostring(n)
local outcome
if r.deaths > 0 then
outcome = "chết"
elseif r.bossDead and (r.resetDone or now - r.lastAlive >= (CONFIG.SmartClearGap or 3)) then
outcome = "xong"
else
outcome = "thất bại"
end
local secs = math.max(r.lastAlive - r.start, 0)
local row = smartRow(level, n, true)
row.runs = row.runs + 1
local i = levelIndex(level) or 1
local lo, up = LEVELS[i - 1], LEVELS[i + 1]
local SLOW, GAP, STAY = CONFIG.SmartSlow or 240, CONFIG.SmartGap or 60, CONFIG.SmartStay or 180
local ss = mmss(secs)
local lock, nxt, why = false, level, nil
if outcome == "xong" then
row.ok = row.ok + 1
table.insert(row.times, math.floor(secs * 10 + 0.5) / 10)
while #row.times > 10 do table.remove(row.times, 1) end
if r.seenMob then
local ck, g = tostring(level), r.gaps or 0
local c = smart.gapc[ck]
if type(c) == "table" and tonumber(c.g) == g then c.n = (tonumber(c.n) or 0) + 1 else c = {g = g, n = 1} end
smart.gapc[ck] = c
if smart.gapEnd[ck] ~= nil and tonumber(smart.gapEnd[ck]) ~= g then smart.gapEnd[ck] = nil end
if c.n >= 2 and g >= 1 then smart.gapEnd[ck] = g end
print(string.format("[WePlay HUD] Hầm %s: lượt này nghỉ giữa đợt %d lần (%d lượt xong liền nhau như vậy)%s", ck, g, c.n,
smart.gapEnd[ck] and " -> lượt sau đủ số lần nghỉ + hết quái thì tự reset ra sớm" or ""))
end
if r.lastBoss and CONFIG.FinalBoss[level] == nil then
local ck = tostring(level)
local c = smart.cand[ck]
if type(c) == "table" and c.name == r.lastBoss then c.n = (tonumber(c.n) or 0) + 1 else c = {name = r.lastBoss, n = 1} end
smart.cand[ck] = c
if c.n >= 2 then
CONFIG.FinalBoss[level], smart.final[level], learnedFinal[level], smart.cand[ck] = r.lastBoss, r.lastBoss, true, nil
print("[WePlay HUD] Học được boss cuối hầm " .. ck .. ": " .. r.lastBoss
.. " (2 lượt xong đều hạ con này sau cùng; lượt sau hạ xong + hết quái thì tự reset ra sớm)")
else
print("[WePlay HUD] Hầm " .. ck .. ": con hạ sau cùng là " .. r.lastBoss
.. " (thêm 1 lượt xong cũng vậy thì nhớ là boss cuối, tự reset ra sớm)")
end
end
local upT = up and lastTime(up, n) or nil
local upRow = up and smartRow(up, n) or nil
local upFailed = upRow ~= nil and (upRow.deaths + upRow.fails) > 0
if lo and secs >= SLOW then
nxt = lo
why = string.format("%s xong %s (từ %s) -> thử %s", level, ss, mmss(SLOW), lo)
elseif secs < STAY then
nxt, lock = level, true
why = string.format("%s xong %s (dưới %s) -> ở lại %s", level, ss, mmss(STAY), level)
elseif smart.lock[key] == true then
nxt, lock = level, true
why = string.format("%s xong %s -> ở lại %s (đã ở lại từ trước)", level, ss, level)
elseif up and upT and secs > upT - GAP then
nxt = up
why = string.format("%s xong %s, %s xong %s không nhanh hơn đủ %s -> quay lại %s", level, ss, up, mmss(upT),
mmss(GAP), up)
elseif up and not upT and upFailed then
nxt = up
why = string.format("%s xong %s, %s chưa xong lần nào -> thử lại %s", level, ss, up, up)
else
why = string.format("%s xong %s -> ở lại %s", level, ss, level)
end
else
if outcome == "chết" then row.deaths = row.deaths + 1 else row.fails = row.fails + 1 end
nxt = lo or level
why = string.format("%s %s -> %s", level, outcome, nxt)
end
smart.lock[key] = lock or nil
smart.cur[key] = nxt
smart.why[key] = string.format("%d người: %s", n, why)
saveSmart()
dodgeStats.smartLast = {level = level, n = n, outcome = outcome, secs = secs, nextLevel = nxt, why = why,
start = r.start, padN = r.padN}
print(string.format("[WePlay HUD] Lượt hầm %s (%d người): %s%s -> lượt sau %d người: %s (%s)", tostring(level), n, outcome,
outcome == "xong" and (" sau " .. ss) or "", n, nxt, why))
end


local function watchSmartDeath(char)
local hum = char:WaitForChild("Humanoid", 10)
if not hum then return end
hum.Died:Connect(function()
local r = smartRun
if not (running() and r) then return end
if os.clock() - (dodgeStats.resetAt or -math.huge) < 3 then return end
r.deaths = r.deaths + 1
print("[WePlay HUD] Chết trong hầm " .. tostring(r.level) .. ": tự chọn độ khó sẽ tính lượt này là chết")
end)
end
if player.Character then task.spawn(watchSmartDeath, player.Character) end
local deathConn
deathConn = player.CharacterAdded:Connect(function(char)
if not running() then deathConn:Disconnect() return end
task.spawn(watchSmartDeath, char)
end)


local function smartStep(now)
local _, hum, root = getCharacter()
if not (hum and root and hum.Health > 0) then return end
if root.Position.Y > CONFIG.DungeonMinY then
local r = smartRun
if not r then
r = {level = CONFIG.DungeonDifficulty, padN = padN, why = padWhy, padText = padTxt, start = now, deaths = 0, n = 0, lastAlive = now}
smartRun = r
print(string.format("[WePlay HUD] Vào hầm %s (%s người trên vòng tròn)%s", tostring(r.level), tostring(padN or "?"),
CONFIG.SmartDifficulty and padWhy and (": " .. padWhy) or ""))
end
dodgeStats.smartRun = r
if now - r.start < 20 then r.n = math.max(r.n or 0, partyInside(root.Position)) end
if not (CONFIG.AutoFarm and CONFIG.AutoDungeon) then r.manual = true end
if getNearestEnemies(1, root.Position, math.huge)[1] then

if r.seenMob and now - (r.lastAlive or now) >= (CONFIG.WaveGap or 3) then r.gaps = (r.gaps or 0) + 1 end
r.lastAlive, r.seenMob = now, true
end
local f = fight
if f and f.start and f.start >= r.start then r.lastBoss, r.bossDead = f.name, not isAlive(f.model) end
if (dodgeStats.resetAt or -math.huge) >= r.start then r.resetDone = true end
elseif smartRun then
smartFinish(now)
end
end
do
local _, _, root0 = getCharacter()
if root0 and root0.Position.Y > CONFIG.DungeonMinY then
smartRun = {partial = true, start = os.clock(), deaths = 0, n = 0, lastAlive = os.clock()}
end
end
task.spawn(function()
local warned = false
while running() do
task.wait(0.25)
local ok, err = pcall(smartStep, os.clock())
if not ok and not warned then
warned = true
warn("[WePlay HUD] Lỗi theo dõi lượt hầm (vẫn chạy tiếp): " .. tostring(err))
end
end
end)


task.spawn(function()
local lastSelect, lastLevel = -math.huge, nil
local warned = false
while running() do
task.wait(0.5)
if CONFIG.AutoDungeon and CONFIG.AutoFarm and not inDungeon() then
currentTarget = nil
local pad = Workspace:FindFirstChild("Dungeon")
local _, hum, myRoot = getCharacter()
if smartRun and hum and myRoot and hum.Health > 0 then
local okF, errF = pcall(smartFinish, os.clock())
if not okF then warn("[WePlay HUD] Lỗi khi tính lượt hầm vừa rồi: " .. tostring(errF)) end
end
if pad and myRoot then
if (myRoot.Position - pad.Position).Magnitude > 10 then
myRoot.CFrame = CFrame.new(pad.Position + Vector3.new(0, 3, 0))
end
myRoot.AssemblyLinearVelocity = Vector3.zero
local level, extra = CONFIG.DungeonDifficulty, ""

local okS, errS = pcall(function()
local okT, txt = pcall(padText, pad)
local n, prevN = padPlayers(pad), padN
padN, padWhy, padTxt = n, nil, okT and txt or padTxt
if CONFIG.SmartDifficulty then
local lv, why = pickLevel(n)
if lv ~= lastLevel or n ~= prevN then
print(string.format("[WePlay HUD] Tự chọn độ khó: %d người trên vòng tròn -> %s (%s)", n, lv, why))
end
level, padWhy = lv, why
CONFIG.DungeonDifficulty = lv
Title.Text = "HUD v64 · Hầm " .. lv
extra = string.format(" | %d người -> %s (tự chọn)", n, lv)
end
end)
if not okS and not warned then
warned = true
warn("[WePlay HUD] Lỗi tự chọn độ khó (dùng " .. tostring(level) .. "): " .. tostring(errS))
end
StatusLabel.Text = "🏰 Chờ ở cổng: " .. tostring(padTxt or "?") .. extra
if level ~= lastLevel or os.clock() - lastSelect > CONFIG.SelectEvery then
lastSelect, lastLevel = os.clock(), level
task.spawn(pcall, SelectDungeon.InvokeServer, SelectDungeon, level)
end
else
StatusLabel.Text = "❌ Không thấy cổng hầm ngục (workspace.Dungeon)"
end
end
end
end)


dodgeStats.smartPick = pickLevel

local function smartEnd()
local _, hum, myRoot = getCharacter()
if smartRun and hum and myRoot and hum.Health > 0 and not inDungeon() then smartFinish(os.clock()) end
return dodgeStats.smartLast
end
dodgeStats.smartEnd = smartEnd
smartApi.endNow = smartEnd
smartApi.pick, smartApi.finish, smartApi.padPlayers, smartApi.partyInside = pickLevel, smartFinish, padPlayers, partyInside
smartApi.row, smartApi.last, smartApi.watchDeath, smartApi.step = smartRow, lastTime, watchSmartDeath, smartStep
smartApi.run = function(v, set) if set then smartRun = v end return smartRun end
smartApi.data = smart



local function resetOk(now)
local level = CONFIG.DungeonDifficulty
if not learnedFinal[level] then return true, 0 end
local r = smartRun
if not r or r.partial then return false, 0 end
local best, prefix = nil, tostring(level) .. "|"
for key, row in pairs(smart.rows) do
if type(key) == "string" and key:sub(1, #prefix) == prefix and type(row) == "table" and type(row.times) == "table" then
for _, x in ipairs(row.times) do
x = tonumber(x)
if x and (not best or x < best) then best = x end
end
end
end
if not best then return false, 0 end
return (now or os.clock()) - r.start >= best * 0.6, 2
end

local function stuck(now)
local r = smartRun
local limit = tonumber(CONFIG.StuckReset)
if not (r and r.seenMob and limit and limit > 0) then return nil end
if (dodgeStats.resetAt or -math.huge) >= r.start then return nil end
local idle = (now or os.clock()) - (r.lastAlive or now)
return idle >= limit and idle or nil
end
smartApi.resetOk, smartApi.stuck, smartApi.learnedFinal = resetOk, stuck, learnedFinal


smartApi.gapKnown = function()
return CONFIG.WaveGapReset and tonumber(smart.gapEnd[tostring(CONFIG.DungeonDifficulty)]) ~= nil or false
end
smartApi.waveEnd = function(now)
local level = CONFIG.DungeonDifficulty
local g = CONFIG.WaveGapReset and tonumber(smart.gapEnd[tostring(level)])
local r = smartRun
if not (g and r and not r.partial and not r.manual and r.seenMob and r.deaths == 0 and r.level == level) then return nil end
if (r.gaps or 0) ~= g or (dodgeStats.resetAt or -math.huge) >= r.start then return nil end
local best, prefix = nil, tostring(level) .. "|"
for key, row in pairs(smart.rows) do
if type(key) == "string" and key:sub(1, #prefix) == prefix and type(row) == "table" and type(row.times) == "table" then
for _, x in ipairs(row.times) do
x = tonumber(x)
if x and (not best or x < best) then best = x end
end
end
end
if not (best and now - r.start >= best * 0.6) then return nil end
return g, (CONFIG.WaveEndDelay or 2) - (now - (r.lastAlive or now))
end

local nRows, finals = 0, {}
for _ in pairs(smart.rows) do nRows = nRows + 1 end
for level, name in pairs(smart.final) do table.insert(finals, level .. ": " .. tostring(name)) end
table.sort(finals)
print(string.format("[WePlay HUD] Tự chọn độ khó: %s | đã đi: %d kiểu (độ khó x số người) | boss cuối tự học: %s",
CONFIG.SmartDifficulty and "BẬT" or "TẮT", nRows, #finals > 0 and table.concat(finals, ", ") or "(chưa có)"))
end
smartSetup()




local function clearReset()
local f = fight
local final = CONFIG.ResetAfterClear and type(CONFIG.FinalBoss) == "table" and CONFIG.FinalBoss[CONFIG.DungeonDifficulty]
local now, wait = os.clock(), CONFIG.ResetDelay or 1
if f and f.reset and now - (dodgeStats.resetAt or -math.huge) < 15 then
StatusLabel.Text = "🏁 Đã tự reset sau khi hạ " .. f.name .. ", chờ hồi sinh / ra khỏi hầm..."
return
end



local idle = smartApi.stuck and smartApi.stuck(now)
if idle then
local _, hum = getCharacter()
if not (hum and hum.Health > 0) then return end
dodgeStats.resetAt, dodgeStats.resets, dodgeStats.resetWhy = now, (dodgeStats.resets or 0) + 1, "stuck"
StatusLabel.Text = string.format("🏁 Hầm hết quái %d giây mà chưa được đưa ra: tự reset", math.floor(idle))
print(string.format("[WePlay HUD] Hầm hết quái %d giây mà game chưa đưa ra: tự reset nhân vật để ra khỏi hầm (tắt: StuckReset = 0)",
math.floor(idle)))
pcall(function() hum.Health = 0 end)
pcall(function() hum:ChangeState(Enum.HumanoidStateType.Dead) end)
return
end

local lf = smartApi.learnedFinal
if CONFIG.ResetAfterClear and smartApi.waveEnd and (not final or (lf and lf[CONFIG.DungeonDifficulty] and smartApi.gapKnown())) then
local g, left = smartApi.waveEnd(now)
if not g then return end
if left > 0 then
StatusLabel.Text = string.format("🏁 Đủ %d lần nghỉ giữa đợt, hết quái: tự reset sau %.1fs để ra khỏi hầm sớm", g, left)
return
end
local _, hum = getCharacter()
if not (hum and hum.Health > 0) then return end
dodgeStats.resetAt, dodgeStats.resets, dodgeStats.resetWhy = now, (dodgeStats.resets or 0) + 1, "waves"
StatusLabel.Text = "🏁 Hết hầm (đủ số đợt): tự reset để ra khỏi hầm sớm"
print(string.format("[WePlay HUD] Đủ %d lần nghỉ giữa đợt như các lượt xong trước + hầm hết quái: tự reset ra khỏi hầm sớm"
.. " (tắt: WaveGapReset = false)", g))
pcall(function() hum.Health = 0 end)
pcall(function() hum:ChangeState(Enum.HumanoidStateType.Dead) end)
return
end
if not (final and f and f.name == final and not f.reset and not f.noReset and not isAlive(f.model)) then return end

local okS, extra = true, 0
if smartApi.resetOk then okS, extra = smartApi.resetOk(now) end
wait = wait + (tonumber(extra) or 0)
if not okS or now - (f.seen or -math.huge) >= wait + 5 then return end
f.clearAt = f.clearAt or now
local left = wait - (now - f.clearAt)
if left > 0 then
StatusLabel.Text = string.format("🏁 Hạ %s xong, tự reset sau %.1fs để ra khỏi hầm sớm", final, left)
return
end
local _, hum = getCharacter()
if not (hum and hum.Health > 0) then return end
f.reset = true
dodgeStats.resetAt, dodgeStats.resets, dodgeStats.resetWhy = now, (dodgeStats.resets or 0) + 1, "final"
StatusLabel.Text = "🏁 Hạ " .. final .. " xong: tự reset để ra khỏi hầm sớm"
print("[WePlay HUD] Hạ " .. final .. " xong, hầm hết quái: tự reset nhân vật để ra khỏi hầm sớm (tắt: ResetAfterClear = false)")
pcall(function() hum.Health = 0 end)
pcall(function() hum:ChangeState(Enum.HumanoidStateType.Dead) end)
end


local lastRepick = 0
task.spawn(function()
while running() do
task.wait(0.1)
local ok, err = pcall(function()
if not CONFIG.AutoFarm then
currentTarget = nil
StatusLabel.Text = "⏸️ Đã tắt Auto Farm."
return
end
if CONFIG.AutoDungeon and not inDungeon() then return end

if CONFIG.Mode == "level" and CONFIG.AutoLevel and isAlive(currentTarget) and os.clock() - lastRepick > 1 then
-- Farm Lv: đổi quest/level thì con đang đánh có thể không còn hợp lệ -> chọn lại, không đánh nốt con cũ
lastRepick = os.clock()
local _, _, r = getCharacter()
if r then
local ok2 = false
for _, e in ipairs(scanEnemies(r.Position, math.huge)) do if e.model == currentTarget then ok2 = true break end end
if not ok2 then currentTarget = nil end
end
end
if not isAlive(currentTarget) then
currentTarget = getNearestEnemy()
end
if not currentTarget then
StatusLabel.Text = CONFIG.AutoDungeon and "🔍 Trong hầm ngục, chờ quái..." or "🔍 Không thấy quái"
if CONFIG.AutoDungeon then clearReset() end
return
end
if fight and fight.clearAt then fight.noReset = true end

farmTime = farmTime + 0.1
KillLabel.Text = string.format("Quái hạ: %d | %.1f/phút", kills, kills / math.max(farmTime, 1) * 60)
local range = kiteRange()
local now = os.clock()
local hpText = dodgeStats.hpRatio and string.format(" (máu %d%%)", math.floor(dodgeStats.hpRatio * 100 + 0.5)) or ""
local waitBig = now < bigFrom and bigFrom < bigUntil
StatusLabel.Text = (bigOn(now) and ("🛡️ Né chiêu lớn" .. ((bossOnly and not CONFIG.BossFlyUp)
and (" (" .. (METHOD_NAMES[bigMethod] or bigMethod) .. (dodgeStats.bigTrial and ", thử" or "") .. ")") or "") .. " | ")
or range and lowHp and "❤️ Máu thấp: lùi xa boss chờ hồi máu | "
or range and ("🏹 Đánh boss cách " .. range .. hpText .. " | ")
or bossOnly and waitBig and string.format("⏳ Chiêu lớn tới sau %.1fs, đánh tiếp%s: ", bigFrom - now, hpText)
or bossOnly and ("⚔️ Đánh boss gần" .. stanceLabel() .. hpText .. (lowHp and " ❤️ không lùi" or "") .. ": ")
or lowHp and allowHigh() and "❤️ Máu thấp, đánh trên cao | "
or now < dodgeUntil and allowHigh() and "💨 Đang né | " or "⚔️ Đang đánh: ") .. currentTarget.Name
.. ((#gatherList > 0 and not bossOnly) and (" | 🧲 gom " .. #gatherList .. " con") or "")
.. ((smartAngle ~= 0 and now - smartAt < 0.5)
and string.format(" | 🎯 lệch %d° (+%d con)", math.floor(math.deg(smartAngle) + 0.5), smartExtra) or "")




local char, humanoid = getCharacter()
if humanoid and char and not healApi.busy then
local hold = char:FindFirstChildOfClass("Tool")
if not (hold and weaponKind(hold) == CONFIG.MainWeapon and not healApi.isTool(hold)) then
for _, w in ipairs(getWeapons()) do
if w.kind == CONFIG.MainWeapon and not healApi.isTool(w.tool) then
humanoid:EquipTool(w.tool)
dodgeStats.atk.equips = dodgeStats.atk.equips + 1
break
end
end
end
end
end)
if not ok then
currentTarget = nil
warn("[WePlay HUD] Lỗi vòng lặp:", err)
end
end
end)

print("[WePlay HUD] v64 đã load! Ctrl phải = bật/tắt farm")

end, function(x) return tostring(x) .. "\n" .. (debug and debug.traceback and debug.traceback() or "") end)
if not ok then show("LỖI CHẠY (trừ 38 dòng đầu để ra dòng trong bản gốc): " .. tostring(e), true)
else loaded = true if box then box.Parent:Destroy() box = nil end end
end)
task.spawn(function()
    task.wait(15)
    if loaded then return end
    if box and box.TextColor3 == Color3.new(1, 0.3, 0.3) then return end
    local env = (getgenv and getgenv()) or _G
    if NAME == "WePlay HUD" then
        if not env.WePlayVersion then
            show("chạy 15 giây vẫn chưa qua bước tìm Remotes của game (kẹt WaitForChild) - đang ở đúng King Legacy chưa?", true)
        elseif not player.PlayerGui:FindFirstChild("WePlayHUD") then
            show("đã qua Remotes nhưng chưa tạo giao diện sau 15 giây", true)
        else
            show("chạy OK (v" .. tostring(env.WePlayVersion) .. ")")
            task.wait(5)
            if box then box.Parent:Destroy() end
        end
    else
        show("chạy OK")
        task.wait(5)
        if box then box.Parent:Destroy() end
    end
end)
