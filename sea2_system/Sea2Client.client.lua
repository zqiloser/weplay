--!nonstrict
-- LocalScript | Đặt tại: StarterPlayer > StarterPlayerScripts > Sea2Client
-- Chỉ hiển thị: hộp thoại NPC, thông báo, hiệu ứng chuyển cảnh. Mọi quyết định do Server xử lý.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local CollectionService = game:GetService("CollectionService")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local sea2Folder = ReplicatedStorage:WaitForChild("Sea2System")
local Config = require(sea2Folder:WaitForChild("Config"))
local remotes = sea2Folder:WaitForChild("Remotes")
local InteractFn = remotes:WaitForChild("Interact") :: RemoteFunction
local NotifyEvent = remotes:WaitForChild("Notify") :: RemoteEvent
local TransitionEvent = remotes:WaitForChild("Transition") :: RemoteEvent

-- ===== Giao diện (tạo bằng code, không cần dựng sẵn trong StarterGui) =====
local gui = Instance.new("ScreenGui")
gui.Name = "Sea2Gui"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.DisplayOrder = 50
gui.Parent = player:WaitForChild("PlayerGui")

local function corner(parent: Instance, radius: number)
	local c = Instance.new("UICorner")
	c.CornerRadius = UDim.new(0, radius)
	c.Parent = parent
end

local dialog = Instance.new("Frame")
dialog.Name = "Dialog"
dialog.AnchorPoint = Vector2.new(0.5, 1)
dialog.Position = UDim2.new(0.5, 0, 1, -40)
dialog.Size = UDim2.new(0, 460, 0, 0)
dialog.AutomaticSize = Enum.AutomaticSize.Y
dialog.BackgroundColor3 = Color3.fromRGB(24, 26, 38)
dialog.Visible = false
dialog.Parent = gui
corner(dialog, 12)
local pad = Instance.new("UIPadding")
pad.PaddingTop, pad.PaddingBottom = UDim.new(0, 14), UDim.new(0, 14)
pad.PaddingLeft, pad.PaddingRight = UDim.new(0, 16), UDim.new(0, 16)
pad.Parent = dialog
local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 10)
layout.SortOrder = Enum.SortOrder.LayoutOrder
layout.Parent = dialog

local function label(text: string, size: number, color: Color3, order: number): TextLabel
	local l = Instance.new("TextLabel")
	l.BackgroundTransparency = 1
	l.Size = UDim2.new(1, 0, 0, 0)
	l.AutomaticSize = Enum.AutomaticSize.Y
	l.TextWrapped = true
	l.TextXAlignment = Enum.TextXAlignment.Left
	l.Font = Enum.Font.GothamMedium
	l.TextSize = size
	l.TextColor3 = color
	l.Text = text
	l.LayoutOrder = order
	l.Parent = dialog
	return l
end

local titleLabel = label("", 20, Color3.fromRGB(255, 214, 102), 1)
local bodyLabel = label("", 16, Color3.fromRGB(235, 237, 250), 2)
local buttonRow = Instance.new("Frame")
buttonRow.BackgroundTransparency = 1
buttonRow.Size = UDim2.new(1, 0, 0, 0)
buttonRow.AutomaticSize = Enum.AutomaticSize.Y
buttonRow.LayoutOrder = 3
buttonRow.Parent = dialog
local rowLayout = Instance.new("UIListLayout")
rowLayout.FillDirection = Enum.FillDirection.Horizontal
rowLayout.Padding = UDim.new(0, 8)
rowLayout.Parent = buttonRow

local toast = Instance.new("TextLabel")
toast.Name = "Toast"
toast.AnchorPoint = Vector2.new(0.5, 0)
toast.Position = UDim2.new(0.5, 0, 0, 70)
toast.Size = UDim2.new(0, 0, 0, 0)
toast.AutomaticSize = Enum.AutomaticSize.XY
toast.BackgroundColor3 = Color3.fromRGB(24, 26, 38)
toast.BackgroundTransparency = 0.1
toast.Font = Enum.Font.GothamBold
toast.TextSize = 17
toast.TextColor3 = Color3.new(1, 1, 1)
toast.Visible = false
toast.Parent = gui
corner(toast, 10)
local toastPad = Instance.new("UIPadding")
toastPad.PaddingTop, toastPad.PaddingBottom = UDim.new(0, 10), UDim.new(0, 10)
toastPad.PaddingLeft, toastPad.PaddingRight = UDim.new(0, 16), UDim.new(0, 16)
toastPad.Parent = toast

local fade = Instance.new("Frame")
fade.Name = "Fade"
fade.Size = UDim2.fromScale(1, 1)
fade.BackgroundColor3 = Color3.new(0, 0, 0)
fade.BackgroundTransparency = 1
fade.ZIndex = 100
fade.Visible = false
fade.Parent = gui

-- ===== Logic hiển thị =====
local KIND_COLORS = {
	info = Color3.fromRGB(235, 237, 250),
	success = Color3.fromRGB(120, 230, 150),
	error = Color3.fromRGB(255, 120, 120),
}
local toastToken = 0
local function showToast(message: string, kind: string?)
	toastToken += 1
	local token = toastToken
	toast.Text = message
	toast.TextColor3 = KIND_COLORS[kind or "info"] or KIND_COLORS.info
	toast.Visible = true
	task.delay(4, function()
		if token == toastToken then
			toast.Visible = false
		end
	end)
end

local currentNpc: string? = nil
local busy = false

local function closeDialog()
	dialog.Visible = false
	currentNpc = nil
end

local function clearButtons()
	for _, child in buttonRow:GetChildren() do
		if child:IsA("TextButton") then
			child:Destroy()
		end
	end
end

local invoke -- khai báo trước để nút dùng được

local function addButton(npcId: string, id: string, text: string)
	local b = Instance.new("TextButton")
	b.Size = UDim2.new(0, 0, 0, 34)
	b.AutomaticSize = Enum.AutomaticSize.X
	b.BackgroundColor3 = Color3.fromRGB(90, 110, 255)
	b.Font = Enum.Font.GothamBold
	b.TextSize = 15
	b.TextColor3 = Color3.new(1, 1, 1)
	b.Text = "  " .. text .. "  "
	b.Parent = buttonRow
	corner(b, 8)
	b.Activated:Connect(function()
		invoke(npcId, id)
	end)
end

local function render(npcId: string, data)
	titleLabel.Text = data.title or ""
	bodyLabel.Text = data.text or ""
	clearButtons()
	for _, btn in data.buttons or {} do
		addButton(npcId, btn.id, btn.label)
	end
	addButton(npcId, "Close", "Đóng")
	dialog.Visible = true
	currentNpc = npcId
end

function invoke(npcId: string, action: string)
	if action == "Close" then
		closeDialog()
		return
	end
	if busy then
		return
	end
	busy = true
	local ok, response = pcall(function()
		return InteractFn:InvokeServer(npcId, action)
	end)
	busy = false
	if not ok or type(response) ~= "table" then
		showToast(Config.Messages.InternalError, "error")
		return
	end
	if response.message then
		showToast(response.message, response.kind or (response.ok and "info" or "error"))
	end
	if response.ok and response.dialog then
		render(npcId, response.dialog)
	elseif not response.ok then
		if action == "Open" then
			closeDialog()
		end
	elseif action == "Travel" then
		closeDialog()
	end
end

-- ===== ProximityPrompt trên NPC có tag =====
local function setupNpc(inst: Instance)
	local npcId = inst:GetAttribute(Config.NPC_ATTRIBUTE)
	local info = npcId and Config.NPCS[npcId]
	if not info then
		return
	end
	local prompt = inst:FindFirstChildWhichIsA("ProximityPrompt", true)
	if not prompt then
		local part = if inst:IsA("BasePart") then inst else (inst :: any):FindFirstChildWhichIsA("BasePart", true)
		if not part then
			return
		end
		prompt = Instance.new("ProximityPrompt")
		prompt.ActionText = "Nói chuyện"
		prompt.ObjectText = info.Name
		prompt.HoldDuration = 0
		prompt.MaxActivationDistance = Config.INTERACT_DISTANCE - 2
		prompt.Parent = part
	end
	prompt.Triggered:Connect(function(triggerPlayer)
		if triggerPlayer == player then
			invoke(npcId, "Open")
		end
	end)
end

for _, inst in CollectionService:GetTagged(Config.NPC_TAG) do
	task.spawn(setupNpc, inst)
end
CollectionService:GetInstanceAddedSignal(Config.NPC_TAG):Connect(function(inst)
	task.spawn(setupNpc, inst)
end)

-- ===== Sự kiện từ Server =====
NotifyEvent.OnClientEvent:Connect(function(message: any, kind: any)
	if type(message) == "string" then
		showToast(message, type(kind) == "string" and kind or "info")
	end
end)

TransitionEvent.OnClientEvent:Connect(function(state: any)
	if state == "Start" then
		closeDialog()
		fade.Visible = true
		TweenService:Create(fade, TweenInfo.new(0.6), { BackgroundTransparency = 0 }):Play()
	elseif state == "Cancel" then
		local tween = TweenService:Create(fade, TweenInfo.new(0.6), { BackgroundTransparency = 1 })
		tween.Completed:Once(function()
			fade.Visible = false
		end)
		tween:Play()
	end
end)

-- Đi xa khỏi NPC thì tự đóng hộp thoại
task.spawn(function()
	while true do
		task.wait(0.5)
		if currentNpc then
			local root = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
			local nearest = math.huge
			for _, inst in CollectionService:GetTagged(Config.NPC_TAG) do
				if inst:GetAttribute(Config.NPC_ATTRIBUTE) == currentNpc then
					local pos = if inst:IsA("Model") then inst:GetPivot().Position elseif inst:IsA("BasePart") then inst.Position else nil
					if root and pos then
						nearest = math.min(nearest, ((root :: BasePart).Position - pos).Magnitude)
					end
				end
			end
			if not root or nearest > Config.INTERACT_DISTANCE + 8 then
				closeDialog()
			end
		end
	end
end)
