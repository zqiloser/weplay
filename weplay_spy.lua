-- WePlay SPY: chạy file này TRƯỚC (hoặc cùng lúc) Wukong, bật farm level bên Wukong, để nó ghi lại Wukong làm gì.
-- Ghi: remote gọi lên server, chỗ lưu level/điểm (giá trị đổi), lần dịch chuyển + quái ở đích, cấu trúc quái.
-- Xong bấm nút "COPY LOG" góc phải màn hình rồi dán gửi lại (hoặc lấy file weplay_spy.txt trong thư mục workspace của executor).
local Players, RS, WS = game:GetService("Players"), game:GetService("ReplicatedStorage"), game:GetService("Workspace")
local player = Players.LocalPlayer
local FILE, buf, T0 = "weplay_spy.txt", {}, os.clock()
if writefile then pcall(writefile, FILE, "") end

local function log(...)
local parts = table.pack(...)
for i = 1, parts.n do parts[i] = tostring(parts[i]) end
local line = string.format("[%7.2f] %s", os.clock() - T0, table.concat(parts, " "))
print("[SPY] " .. line)
buf[#buf + 1] = line
if #buf > 3000 then table.remove(buf, 1) end
if appendfile then pcall(appendfile, FILE, line .. "\n") end
end

local function ser(v, d)
d = d or 0
local t = typeof(v)
if t == "Instance" then return "<" .. v.ClassName .. " " .. v:GetFullName() .. ">" end
if t == "string" then return string.format("%q", v) end
if t == "table" then
if d > 2 then return "{...}" end
local out, n = {}, 0
for k, x in pairs(v) do
n = n + 1
if n > 12 then out[#out + 1] = "..." break end
out[#out + 1] = tostring(k) .. "=" .. ser(x, d + 1)
end
return "{" .. table.concat(out, ", ") .. "}"
end
return tostring(v)
end

-- 1) Remote gọi lên server. Lặp lại y hệt thì chỉ in lần đầu rồi mỗi 100 lần (để không ngập log).
local counts, lastSeen = {}, {}
local function onCall(remote, method, args)
local a = {}
for i = 1, args.n do a[i] = ser(args[i]) end
local key = remote:GetFullName() .. "|" .. table.concat(a, ",")
local now = os.clock()
if lastSeen[key] == now then return end -- cùng 1 lần gọi bị bắt qua cả 2 hook
lastSeen[key] = now
counts[key] = (counts[key] or 0) + 1
local c = counts[key]
if c == 1 or c % 100 == 0 then
log("REMOTE", method, remote:GetFullName(), "(" .. table.concat(a, ", ") .. ")", c > 1 and ("x" .. c) or "")
end
end

local function isRemote(o) return typeof(o) == "Instance" and (o:IsA("RemoteEvent") or o:IsA("RemoteFunction")) end
local hooked = {}
if hookmetamethod and getnamecallmethod then
local old
old = hookmetamethod(game, "__namecall", newcclosure(function(self, ...)
local m = getnamecallmethod()
if (m == "FireServer" or m == "InvokeServer") and isRemote(self) then
local args = table.pack(...)
task.spawn(onCall, self, m, args)
end
return old(self, ...)
end))
hooked.namecall = true
end
if hookfunction then
for _, c in ipairs({{"RemoteEvent", "FireServer"}, {"RemoteFunction", "InvokeServer"}}) do
pcall(function()
local f = Instance.new(c[1])[c[2]]
local old
old = hookfunction(f, newcclosure(function(self, ...)
if isRemote(self) then task.spawn(onCall, self, c[2], table.pack(...)) end
return old(self, ...)
end))
hooked[c[2]] = true
end)
end
end
log("hook:", next(hooked) and ser(hooked) or "KHÔNG hook được (executor thiếu hookmetamethod/hookfunction)")

-- 2) Giá trị trên player đổi (level, exp, điểm stat...). In giá trị cũ -> mới.
local function snapshot()
local snap = {}
local function scan(root, path, depth)
if not root or depth > 3 then return end
for k, v in pairs(root:GetAttributes()) do snap[path .. "@" .. k] = tostring(v) end
for _, c in ipairs(root:GetChildren()) do
if c:IsA("ValueBase") then snap[path .. "/" .. c.Name] = tostring(c.Value)
elseif c:IsA("Folder") or c:IsA("Configuration") then scan(c, path .. "/" .. c.Name, depth + 1) end
end
end
scan(player, "player", 0)
scan(RS:FindFirstChild(player.Name), "RS." .. player.Name, 0)
scan(player.Character, "char", 2)
return snap
end
local prev = snapshot()
local n0 = 0
for k, v in pairs(prev) do n0 = n0 + 1; if n0 <= 60 then log("VALUE", k, "=", v) end end
task.spawn(function()
while task.wait(1) do
local cur = snapshot()
for k, v in pairs(cur) do if prev[k] ~= v then log("VALUE", k, tostring(prev[k]), "->", v) end end
prev = cur
end
end)

-- 3) Dịch chuyển: nhảy xa hơn 40 studs trong 0.25s. In nơi đến + quái gần nhất ở đó.
local function nearestMob(pos)
local best, bd
for _, fname in ipairs({"Monster", "MOB"}) do
local f = WS:FindFirstChild(fname)
if f then
for _, h in ipairs(f:GetDescendants()) do
if h:IsA("Humanoid") and h.Health > 0 and h.Parent:FindFirstChild("HumanoidRootPart") then
local d = (h.Parent.HumanoidRootPart.Position - pos).Magnitude
if not bd or d < bd then best, bd = h.Parent, d end
end
end
end
end
return best, bd
end
local last
task.spawn(function()
while task.wait(0.25) do
local hrp = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
if hrp then
local p = hrp.Position
if last and (p - last).Magnitude > 40 then
local m, d = nearestMob(p)
log("TELEPORT", string.format("(%d,%d,%d) -> (%d,%d,%d) dài %d", last.X, last.Y, last.Z, p.X, p.Y, p.Z, (p - last).Magnitude),
"| quái gần nhất:", m and (m.Name .. string.format(" cách %.0f", d)) or "không có")
end
last = p
end
end
end)

-- 4) Một lần: danh sách remote, thư mục quái, cấu trúc 1 con quái (tìm xem level nằm đâu).
task.spawn(function()
task.wait(2)
local names = {}
for _, o in ipairs(RS:GetDescendants()) do if isRemote(o) then names[#names + 1] = o:GetFullName():gsub("^ReplicatedStorage%.", "") end end
log("REMOTES có sẵn (" .. #names .. "):", table.concat(names, ", "))
local top = {}
for _, c in ipairs(WS:GetChildren()) do top[#top + 1] = c.Name .. "(" .. c.ClassName .. ")" end
log("WORKSPACE:", table.concat(top, ", "))
local m = nearestMob(last or Vector3.zero)
if m then
log("QUÁI mẫu:", m:GetFullName())
for k, v in pairs(m:GetAttributes()) do log("  attr", k, "=", tostring(v)) end
for _, d in ipairs(m:GetDescendants()) do
if d:IsA("ValueBase") then log("  value", d:GetFullName(), "=", tostring(d.Value))
elseif d:IsA("TextLabel") and d.Text ~= "" then log("  text", d:GetFullName(), "=", d.Text) end
end
else
log("QUÁI mẫu: chưa thấy quái nào trong Workspace.Monster / MOB (đứng gần quái rồi chạy lại)")
end
end)

-- Nút copy log
pcall(function()
local gui = Instance.new("ScreenGui")
gui.Name, gui.ResetOnSpawn, gui.DisplayOrder = "WePlaySpy", false, 999
local b = Instance.new("TextButton")
b.Size, b.Position, b.AnchorPoint = UDim2.new(0, 120, 0, 30), UDim2.new(1, -8, 0.5, 0), Vector2.new(1, 0.5)
b.BackgroundColor3, b.TextColor3, b.Font, b.TextSize, b.Text = Color3.fromRGB(200, 40, 40), Color3.new(1, 1, 1), Enum.Font.GothamBold, 13, "COPY LOG"
b.Parent = gui
b.MouseButton1Click:Connect(function()
local text = table.concat(buf, "\n")
if #text > 200000 then text = text:sub(-200000) end
if setclipboard then setclipboard(text) end
b.Text = "ĐÃ COPY " .. #buf .. " dòng"
task.delay(2, function() b.Text = "COPY LOG" end)
end)
gui.Parent = (gethui and gethui()) or player:WaitForChild("PlayerGui")
end)
log("SPY chạy. Bật farm level bên Wukong, để chạy 1-2 phút (lúc lên level / cộng stat càng tốt), rồi bấm COPY LOG.")
