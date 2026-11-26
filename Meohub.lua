local P, RS, TS, LP = game:GetService("Players"), game:GetService("RunService"), game:GetService("TweenService"), game:GetService("Players").LocalPlayer
local SG = Instance.new("ScreenGui", LP:WaitForChild("PlayerGui"))
SG.Name, SG.ResetOnSpawn = "FP_Gui", false
SG.IgnoreGuiInset = true

-- Nếu bạn có sẵn Asset ID ảnh trên Roblox thì dán vào đây (ví dụ: "rbxassetid://123456789")
local CAR_IMAGE_ID = ""
local LOGO_IMAGE_ID = ""

-- ================= NÚT LOGO THU NHỎ VIỀN SÁNG NEON (HIỆN SAU ~5 GIÂY) =================
local BT = Instance.new("ImageButton", SG)
BT.Size, BT.Position, BT.BackgroundColor3, BT.BorderSizePixel = UDim2.new(0, 52, 0, 52), UDim2.new(0.03, 0, 0.16, 0), Color3.fromRGB(10, 16, 22), 0
BT.Active, BT.Draggable = true, true
BT.Visible = false
Instance.new("UICorner", BT).CornerRadius = UDim.new(1, 0)

local BTGlow = Instance.new("Frame", BT)
BTGlow.Size = UDim2.new(1.22, 0, 1.22, 0)
BTGlow.AnchorPoint = Vector2.new(0.5, 0.5)
BTGlow.Position = UDim2.new(0.5, 0, 0.5, 0)
BTGlow.BackgroundColor3 = Color3.fromRGB(0, 255, 185)
BTGlow.BackgroundTransparency = 0.78
BTGlow.BorderSizePixel = 0
BTGlow.ZIndex = 0
Instance.new("UICorner", BTGlow).CornerRadius = UDim.new(1, 0)

local BTStroke = Instance.new("UIStroke", BT)
BTStroke.Thickness = 3
BTStroke.Color = Color3.fromRGB(0, 255, 190)

local BTGrad = Instance.new("UIGradient", BTStroke)
BTGrad.Color = ColorSequence.new{
	ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 240, 255)),
	ColorSequenceKeypoint.new(0.5, Color3.fromRGB(0, 255, 165)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 70, 130))
}
BTGrad.Rotation = 45

local BTImg = Instance.new("ImageLabel", BT)
BTImg.Size = UDim2.new(0.86, 0, 0.86, 0)
BTImg.AnchorPoint = Vector2.new(0.5, 0.5)
BTImg.Position = UDim2.new(0.5, 0, 0.5, 0)
BTImg.BackgroundTransparency = 1
BTImg.Image = LOGO_IMAGE_ID
BTImg.Visible = LOGO_IMAGE_ID ~= ""
BTImg.ZIndex = 2
Instance.new("UICorner", BTImg).CornerRadius = UDim.new(1, 0)

local BL = Instance.new("TextLabel", BT)
BL.Size, BL.BackgroundTransparency, BL.Text, BL.TextColor3, BL.TextSize, BL.Font = UDim2.new(1, 0, 1, 0), true, "M", Color3.fromRGB(110, 255, 220), 22, Enum.Font.GothamBlack
BL.Visible = LOGO_IMAGE_ID == ""
BL.ZIndex = 2

-- ================= MENU CHỮ NHẬT NGANG VỪA PHẢI + NỀN XE LAMBORGHINI MỜ =================
local MENU_SIZE = UDim2.new(0, 380, 0, 310)
local MENU_POS = UDim2.new(0.5, -190, 0.5, -155)

local MF = Instance.new("Frame", SG)
MF.Size, MF.Position, MF.BackgroundColor3, MF.Active, MF.Draggable = MENU_SIZE, MENU_POS, Color3.fromRGB(10, 12, 16), true, true
MF.BorderSizePixel = 0
MF.ClipsDescendants = true
MF.Visible = false
Instance.new("UICorner", MF).CornerRadius = UDim.new(0, 10)

local MFSt = Instance.new("UIStroke", MF)
MFSt.Thickness = 2
MFSt.Color = Color3.fromRGB(70, 245, 205)

-- Ảnh nền xe Lamborghini mờ
local CarBg = Instance.new("ImageLabel", MF)
CarBg.Size, CarBg.Position, CarBg.BackgroundTransparency, CarBg.BorderSizePixel = UDim2.new(1, 0, 1, 0), UDim2.new(0, 0, 0, 0), 1, 0
CarBg.Image = CAR_IMAGE_ID
CarBg.ImageTransparency = 0.6
CarBg.ScaleType = Enum.ScaleType.Crop
CarBg.ZIndex = 1

-- Hình vẽ khung xe thể thao dự phòng khi chưa nhập CAR_IMAGE_ID
local CarSilhouette = Instance.new("Frame", MF)
CarSilhouette.Size = UDim2.new(0.74, 0, 0.4, 0)
CarSilhouette.AnchorPoint = Vector2.new(0.5, 0.5)
CarSilhouette.Position = UDim2.new(0.5, 0, 0.58, 0)
CarSilhouette.BackgroundColor3 = Color3.fromRGB(28, 34, 42)
CarSilhouette.BackgroundTransparency = 0.68
CarSilhouette.BorderSizePixel = 0
CarSilhouette.Visible = CAR_IMAGE_ID == ""
CarSilhouette.ZIndex = 1
Instance.new("UICorner", CarSilhouette).CornerRadius = UDim.new(0, 22)

local CarRoof = Instance.new("Frame", CarSilhouette)
CarRoof.Size = UDim2.new(0.46, 0, 0.45, 0)
CarRoof.Position = UDim2.new(0.24, 0, -0.28, 0)
CarRoof.BackgroundColor3 = Color3.fromRGB(36, 44, 54)
CarRoof.BackgroundTransparency = 0.68
CarRoof.BorderSizePixel = 0
CarRoof.ZIndex = 1
Instance.new("UICorner", CarRoof).CornerRadius = UDim.new(0, 15)

-- Lớp phủ nền đen bán trong suốt để giữ chữ và nút luôn rõ ràng
local DarkOverlay = Instance.new("Frame", MF)
DarkOverlay.Size, DarkOverlay.Position, DarkOverlay.BackgroundColor3, DarkOverlay.BackgroundTransparency, DarkOverlay.BorderSizePixel = UDim2.new(1, 0, 1, 0), UDim2.new(0, 0, 0, 0), Color3.fromRGB(8, 10, 14), 0.46, 0
DarkOverlay.ZIndex = 2

-- Hiệu ứng viền chuyển màu nhẹ + nhịp sáng cho logo
task.spawn(function()
	local tickPulse = 0
	while SG.Parent do
		for i = 0, 1, 0.01 do
			local col = Color3.fromHSV(i, 0.65, 1)
			MFSt.Color = col
			BTStroke.Color = col
			BTGrad.Rotation = (BTGrad.Rotation + 4) % 360
			tickPulse += 0.12
			BTGlow.BackgroundTransparency = 0.72 + math.sin(tickPulse) * 0.14
			task.wait(0.05)
		end
	end
end)

-- ================= ANIMATION PHÓNG TO / THU NHỎ MENU TỪ LOGO =================
local isAnimating = false
local menuOpen = false
local activeTween1 = nil

local function getLogoStartPos()
	local absPos = BT.AbsolutePosition
	local absSize = BT.AbsoluteSize
	return UDim2.new(0, absPos.X, 0, absPos.Y), UDim2.new(0, absSize.X, 0, absSize.Y)
end

local function toggleMenu()
	if isAnimating then return end
	isAnimating = true

	if activeTween1 then activeTween1:Cancel() end

	local logoPos, logoSize = getLogoStartPos()

	if not menuOpen then
		menuOpen = true
		MF.Position = logoPos
		MF.Size = logoSize
		MF.Visible = true

		local openInfo = TweenInfo.new(0.34, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
		activeTween1 = TS:Create(MF, openInfo, {
			Position = MENU_POS,
			Size = MENU_SIZE
		})
		activeTween1:Play()
		activeTween1.Completed:Connect(function()
			isAnimating = false
		end)
	else
		menuOpen = false
		local closeInfo = TweenInfo.new(0.28, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
		activeTween1 = TS:Create(MF, closeInfo, {
			Position = logoPos,
			Size = logoSize
		})
		activeTween1:Play()
		activeTween1.Completed:Connect(function(state)
			if state == Enum.PlaybackState.Completed and not menuOpen then
				MF.Visible = false
			end
			isAnimating = false
		end)
	end
end

BT.MouseButton1Click:Connect(toggleMenu)

-- Header trái: MEOW HUB v2 + STEALTH AERIAL
local TitleLbl = Instance.new("TextLabel", MF)
TitleLbl.Size, TitleLbl.Position, TitleLbl.BackgroundTransparency, TitleLbl.Text, TitleLbl.TextColor3, TitleLbl.TextSize, TitleLbl.Font, TitleLbl.TextXAlignment = UDim2.new(0.42, -10, 0, 24), UDim2.new(0, 10, 0, 8), true, "MEOW HUB v2", Color3.fromRGB(240, 248, 255), 15, Enum.Font.GothamBlack, Enum.TextXAlignment.Left
TitleLbl.ZIndex = 4

local SubLbl = Instance.new("TextLabel", MF)
SubLbl.Size, SubLbl.Position, SubLbl.BackgroundTransparency, SubLbl.Text, SubLbl.TextColor3, SubLbl.TextSize, SubLbl.Font, SubLbl.TextXAlignment = UDim2.new(0.42, -10, 0, 14), UDim2.new(0, 11, 0, 30), true, "STEALTH AERIAL", Color3.fromRGB(145, 165, 175), 9, Enum.Font.GothamBold, Enum.TextXAlignment.Left
SubLbl.ZIndex = 4

local CloseBtn = Instance.new("TextButton", MF)
CloseBtn.Size, CloseBtn.Position, CloseBtn.BackgroundColor3, CloseBtn.BackgroundTransparency, CloseBtn.Text, CloseBtn.TextColor3, CloseBtn.TextSize, CloseBtn.Font, CloseBtn.BorderSizePixel = UDim2.new(0, 20, 0, 20), UDim2.new(1, -28, 0, 8), Color3.fromRGB(35, 18, 24), 0.2, "✕", Color3.fromRGB(255, 110, 130), 10, Enum.Font.GothamBold, 0
CloseBtn.ZIndex = 5
Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(0, 5)
CloseBtn.MouseButton1Click:Connect(function()
	if menuOpen then
		toggleMenu()
	end
end)

-- Cột trái: Trạng thái mục tiêu + các nút chức năng săn người & tàng hình
local StatusCard = Instance.new("Frame", MF)
StatusCard.Size, StatusCard.Position, StatusCard.BackgroundColor3, StatusCard.BackgroundTransparency, StatusCard.BorderSizePixel = UDim2.new(0.41, -10, 0, 28), UDim2.new(0, 10, 0, 50), Color3.fromRGB(16, 18, 24), 0.35, 0
StatusCard.ZIndex = 3
Instance.new("UICorner", StatusCard).CornerRadius = UDim.new(0, 7)
local StatusStroke = Instance.new("UIStroke", StatusCard)
StatusStroke.Color = Color3.fromRGB(55, 65, 78)
StatusStroke.Thickness = 1

local ST = Instance.new("TextLabel", StatusCard)
ST.Size, ST.Position, ST.BackgroundTransparency, ST.Text, ST.TextColor3, ST.TextSize, ST.Font, ST.TextXAlignment, ST.TextTruncate = UDim2.new(1, -10, 1, 0), UDim2.new(0, 8, 0, 0), true, "🎯 Chọn: Chưa chọn", Color3.fromRGB(115, 255, 175), 10, Enum.Font.GothamBold, Enum.TextXAlignment.Left, Enum.TextTruncate.AtEnd
ST.ZIndex = 4

local TB = Instance.new("TextButton", MF)
TB.Size, TB.Position, TB.Text, TB.TextColor3, TB.TextSize, TB.Font, TB.BackgroundColor3, TB.BackgroundTransparency, TB.BorderSizePixel = UDim2.new(0.41, -10, 0, 38), UDim2.new(0, 10, 0, 84), "⚡ BÁM THEO: TẮT", Color3.fromRGB(245, 245, 250), 10, Enum.Font.GothamBlack, Color3.fromRGB(95, 28, 34), 0.25, 0
TB.ZIndex = 3
Instance.new("UICorner", TB).CornerRadius = UDim.new(0, 7)
local TBStroke = Instance.new("UIStroke", TB)
TBStroke.Color = Color3.fromRGB(160, 50, 60)
TBStroke.Thickness = 1

local OB = Instance.new("TextButton", MF)
OB.Size, OB.Position, OB.Text, OB.TextColor3, OB.TextSize, OB.Font, OB.BackgroundColor3, OB.BackgroundTransparency, OB.BorderSizePixel = UDim2.new(0.41, -10, 0, 38), UDim2.new(0, 10, 0, 128), "⚡ ZIC ZAC QUANH: TẮT", Color3.fromRGB(245, 245, 250), 10, Enum.Font.GothamBlack, Color3.fromRGB(95, 28, 34), 0.25, 0
OB.ZIndex = 3
Instance.new("UICorner", OB).CornerRadius = UDim.new(0, 7)
local OBStroke = Instance.new("UIStroke", OB)
OBStroke.Color = Color3.fromRGB(160, 50, 60)
OBStroke.Thickness = 1

local HB = Instance.new("TextButton", MF)
HB.Size, HB.Position, HB.Text, HB.TextColor3, HB.TextSize, HB.Font, HB.BackgroundColor3, HB.BackgroundTransparency, HB.BorderSizePixel = UDim2.new(0.41, -10, 0, 38), UDim2.new(0, 10, 0, 172), "🛸 ĐẦU CHẠM HÔNG: TẮT", Color3.fromRGB(245, 245, 250), 10, Enum.Font.GothamBlack, Color3.fromRGB(95, 28, 34), 0.25, 0
HB.ZIndex = 3
Instance.new("UICorner", HB).CornerRadius = UDim.new(0, 7)
local HBStroke = Instance.new("UIStroke", HB)
HBStroke.Color = Color3.fromRGB(160, 50, 60)
HBStroke.Thickness = 1

local IVB = Instance.new("TextButton", MF)
IVB.Size, IVB.Position, IVB.Text, IVB.TextColor3, IVB.TextSize, IVB.Font, IVB.BackgroundColor3, IVB.BackgroundTransparency, IVB.BorderSizePixel = UDim2.new(0.41, -10, 0, 38), UDim2.new(0, 10, 0, 216), "👻 TÀNG HÌNH: TẮT", Color3.fromRGB(245, 245, 250), 10, Enum.Font.GothamBlack, Color3.fromRGB(95, 28, 34), 0.25, 0
IVB.ZIndex = 3
Instance.new("UICorner", IVB).CornerRadius = UDim.new(0, 7)
local IVBStroke = Instance.new("UIStroke", IVB)
IVBStroke.Color = Color3.fromRGB(160, 50, 60)
IVBStroke.Thickness = 1

-- ================= NÚT FIX LAG =================
local FLB = Instance.new("TextButton", MF)
FLB.Size = UDim2.new(0.41, -10, 0, 30)
FLB.Position = UDim2.new(0, 10, 0, 258)
FLB.Text = "⚡ FIX LAG: TẮT"
FLB.TextColor3 = Color3.fromRGB(245, 245, 250)
FLB.TextSize = 10
FLB.Font = Enum.Font.GothamBlack
FLB.BackgroundColor3 = Color3.fromRGB(95, 28, 34)
FLB.BackgroundTransparency = 0.15
FLB.BorderSizePixel = 0
FLB.ZIndex = 3
Instance.new("UICorner", FLB).CornerRadius = UDim.new(0, 7)
local FLBStroke = Instance.new("UIStroke", FLB)
FLBStroke.Color = Color3.fromRGB(160, 50, 60)
FLBStroke.Thickness = 1

-- Cột phải: Ô tìm kiếm + Danh sách người chơi gọn gàng
local SearchBox = Instance.new("TextBox", MF)
SearchBox.Size, SearchBox.Position, SearchBox.BackgroundColor3, SearchBox.BackgroundTransparency, SearchBox.PlaceholderText, SearchBox.PlaceholderColor3, SearchBox.Text, SearchBox.TextColor3, SearchBox.TextSize, SearchBox.Font, SearchBox.TextXAlignment, SearchBox.ClearTextOnFocus, SearchBox.BorderSizePixel = UDim2.new(0.59, -18, 0, 28), UDim2.new(0.41, 4, 0, 32), Color3.fromRGB(14, 16, 22), 0.3, "🔍 Tìm tên...", Color3.fromRGB(130, 145, 160), "", Color3.fromRGB(240, 248, 255), 11, Enum.Font.GothamMedium, Enum.TextXAlignment.Left, false, 0
SearchBox.ZIndex = 3
Instance.new("UICorner", SearchBox).CornerRadius = UDim.new(0, 7)
local SearchStroke = Instance.new("UIStroke", SearchBox)
SearchStroke.Color = Color3.fromRGB(55, 65, 78)
SearchStroke.Thickness = 1
local SearchPad = Instance.new("UIPadding", SearchBox)
SearchPad.PaddingLeft, SearchPad.PaddingRight = UDim.new(0, 8), UDim.new(0, 8)

local SL = Instance.new("ScrollingFrame", MF)
SL.Size, SL.Position, SL.BackgroundColor3, SL.BackgroundTransparency, SL.BorderSizePixel, SL.CanvasSize, SL.ScrollBarThickness = UDim2.new(0.59, -18, 0, 188), UDim2.new(0.41, 4, 0, 66), Color3.fromRGB(14, 16, 22), 0.35, 0, UDim2.new(0, 0, 0, 0), 4
SL.ScrollBarImageColor3 = Color3.fromRGB(130, 150, 170)
SL.ZIndex = 3
Instance.new("UICorner", SL).CornerRadius = UDim.new(0, 7)
local SLStroke = Instance.new("UIStroke", SL)
SLStroke.Color = Color3.fromRGB(55, 65, 78)
SLStroke.Thickness = 1

local SLPad = Instance.new("UIPadding", SL)
SLPad.PaddingTop, SLPad.PaddingBottom, SLPad.PaddingLeft, SLPad.PaddingRight = UDim.new(0, 6), UDim.new(0, 6), UDim.new(0, 6), UDim.new(0, 6)

local UIGrid = Instance.new("UIGridLayout", SL)
UIGrid.CellSize = UDim2.new(0.49, -3, 0, 26)
UIGrid.CellPadding = UDim2.new(0, 4, 0, 4)
UIGrid.SortOrder = Enum.SortOrder.LayoutOrder

-- ================= LOGIC DANH SÁCH NGƯỜI CHƠI =================
local selP, isF, isO, isH, isInv = nil, false, false, false, false
local connF, connO, connH, invConn = nil, nil, nil, nil
local playerButtons = {}

local function stopFollow()
	isF = false
	TB.Text, TB.BackgroundColor3, TBStroke.Color = "⚡ BÁM THEO: TẮT", Color3.fromRGB(95, 28, 34), Color3.fromRGB(160, 50, 60)
	if connF then connF:Disconnect(); connF = nil end
end

local function stopOrbit()
	isO = false
	OB.Text, OB.BackgroundColor3, OBStroke.Color = "⚡ ZIC ZAC QUANH: TẮT", Color3.fromRGB(95, 28, 34), Color3.fromRGB(160, 50, 60)
	if connO then connO:Disconnect(); connO = nil end
end

local function stopHead()
	isH = false
	HB.Text, HB.BackgroundColor3, HBStroke.Color = "🛸 ĐẦU CHẠM HÔNG: TẮT", Color3.fromRGB(95, 28, 34), Color3.fromRGB(160, 50, 60)
	if connH then connH:Disconnect(); connH = nil end
end

local function applyTargetAndSelfProps(tHRP, myHRP, targetVel)
	myHRP.AssemblyLinearVelocity = targetVel
	tHRP.Size = Vector3.new(45, 45, 45)
	tHRP.Transparency = 0.85
	tHRP.CanCollide = false

	myHRP.Size = Vector3.new(2, 2, 2)
	if not isInv then myHRP.Transparency = 1 end
	myHRP.CanCollide = false
end

local function highlightSelected()
	for plr, btn in pairs(playerButtons) do
		if btn and btn.Parent then
			if plr == selP then
				btn.BackgroundColor3 = Color3.fromRGB(28, 72, 56)
				btn.TextColor3 = Color3.fromRGB(120, 255, 200)
			else
				btn.BackgroundColor3 = Color3.fromRGB(22, 26, 34)
				btn.TextColor3 = Color3.fromRGB(235, 240, 248)
			end
		end
	end
end

UIGrid:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
	SL.CanvasSize = UDim2.new(0, 0, 0, UIGrid.AbsoluteContentSize.Y + 12)
end)

local function applyFilter()
	local q = string.lower(SearchBox.Text or "")
	for plr, btn in pairs(playerButtons) do
		if btn and btn.Parent then
			if q == "" or string.find(string.lower(plr.DisplayName), q, 1, true) or string.find(string.lower(plr.Name), q, 1, true) then
				btn.Visible = true
			else
				btn.Visible = false
			end
		end
	end
end

local function refList()
	table.clear(playerButtons)
	for _, c in ipairs(SL:GetChildren()) do
		if c:IsA("TextButton") then c:Destroy() end
	end
	for _, p in ipairs(P:GetPlayers()) do
		if p ~= LP then
			local b = Instance.new("TextButton", SL)
			b.BackgroundColor3, b.BackgroundTransparency, b.TextColor3, b.Text, b.TextSize, b.Font, b.TextTruncate, b.BorderSizePixel = Color3.fromRGB(22, 26, 34), 0.15, Color3.fromRGB(235, 240, 248), p.DisplayName, 10, Enum.Font.GothamBold, Enum.TextTruncate.AtEnd, 0
			b.ZIndex = 4
			Instance.new("UICorner", b).CornerRadius = UDim.new(0, 6)
			local bStroke = Instance.new("UIStroke", b)
			bStroke.Color = Color3.fromRGB(65, 78, 94)
			bStroke.Thickness = 1
			playerButtons[p] = b
			b.MouseButton1Click:Connect(function()
				selP = p
				ST.Text = "🎯 Chọn: " .. p.DisplayName
				highlightSelected()
			end)
		end
	end
	highlightSelected()
	applyFilter()
end

SearchBox:GetPropertyChangedSignal("Text"):Connect(applyFilter)
P.PlayerAdded:Connect(refList)
P.PlayerRemoving:Connect(function(p)
	if selP == p then
		selP = nil
		ST.Text = "🎯 Chọn: Chưa chọn"
	end
	refList()
end)
refList()

-- ================= CHẾ ĐỘ 0: BÁM THEO (NÂNG CAO + NGHIÊNG 80 ĐỘ) =================
TB.MouseButton1Click:Connect(function()
	if isF then
		stopFollow()
		return
	end
	if not selP then
		ST.Text = "⚠️ Chọn 1 người!"
		return
	end
	stopOrbit()
	stopHead()
	isF = true
	TB.Text, TB.BackgroundColor3, TBStroke.Color = "🔥 BÁM THEO: BẬT", Color3.fromRGB(32, 130, 72), Color3.fromRGB(80, 245, 155)
	connF = RS.RenderStepped:Connect(function()
		if not isF or not selP or not selP.Character then return end
		local tHRP = selP.Character:FindFirstChild("HumanoidRootPart")
		local myChar = LP.Character
		if not myChar then return end
		local myHRP = myChar:FindFirstChild("HumanoidRootPart")

		if tHRP and myHRP then
			local targetVel = tHRP.AssemblyLinearVelocity
			local predictPos = tHRP.Position + (targetVel * 0.12) + Vector3.new(0, 1.5, 0)
			local tiltForward = CFrame.Angles(math.rad(-80), 0, 0)
			myHRP.CFrame = CFrame.new(predictPos) * tHRP.CFrame.Rotation * tiltForward * CFrame.new(0, 0, 3.5)
			applyTargetAndSelfProps(tHRP, myHRP, targetVel)
		end
	end)
end)

-- ================= PHẦN 1: BAY LINH TINH ZIC ZAC QUANH MỤC TIÊU NHANH HẾT CỠ =================
OB.MouseButton1Click:Connect(function()
	if isO then
		stopOrbit()
		return
	end
	if not selP then
		ST.Text = "⚠️ Chọn 1 người!"
		return
	end
	stopFollow()
	stopHead()
	isO = true
	OB.Text, OB.BackgroundColor3, OBStroke.Color = "🔥 ZIC ZAC QUANH: BẬT", Color3.fromRGB(32, 130, 72), Color3.fromRGB(80, 245, 155)

	local t = 0
	connO = RS.RenderStepped:Connect(function(dt)
		if not isO or not selP or not selP.Character then return end
		local tHRP = selP.Character:FindFirstChild("HumanoidRootPart")
		local myChar = LP.Character
		if not myChar then return end
		local myHRP = myChar:FindFirstChild("HumanoidRootPart")

		if tHRP and myHRP then
			local targetVel = tHRP.AssemblyLinearVelocity
			local centerPos = tHRP.Position + (targetVel * 0.12)

			-- Tốc độ đổi hướng zic zac gắt & nhanh hết cỡ ở cự ly gần để vẫn M1 trúng
			t += dt * 38
			local zigWave = math.sign(math.sin(t * 2.3)) * (math.abs(math.sin(t * 2.3)) ^ 0.45)
			local zagWave = math.cos(t * 4.1)
			local radius = 2.4 + math.abs(math.sin(t * 3.1)) * 1.1
			local angle = t * 1.35 + zigWave * 1.45

			local offsetX = math.cos(angle) * radius + zigWave * 0.9
			local offsetZ = math.sin(angle) * radius + zagWave * 0.9
			local offsetY = 0.4 + zigWave * 1.15
			local zigzagPos = centerPos + Vector3.new(offsetX, offsetY, offsetZ)

			-- Giữ nhân vật bám sát và hướng về mục tiêu; không đụng Camera để tránh chóng mặt
			local aimCFrame = CFrame.lookAt(zigzagPos, centerPos) * CFrame.Angles(math.rad(-80), 0, 0)
			myHRP.CFrame = aimCFrame
			applyTargetAndSelfProps(tHRP, myHRP, targetVel)
		end
	end)
end)

-- ================= PHẦN 2: ĐẦU MỤC TIÊU CHẠM VÀO HÔNG NHÂN VẬT TA =================
HB.MouseButton1Click:Connect(function()
	if isH then
		stopHead()
		return
	end
	if not selP then
		ST.Text = "⚠️ Chọn 1 người!"
		return
	end
	stopFollow()
	stopOrbit()
	isH = true
	HB.Text, HB.BackgroundColor3, HBStroke.Color = "🔥 ĐẦU CHẠM HÔNG: BẬT", Color3.fromRGB(32, 130, 72), Color3.fromRGB(80, 245, 155)

	connH = RS.RenderStepped:Connect(function()
		if not isH or not selP or not selP.Character then return end
		local tHead = selP.Character:FindFirstChild("Head")
		local tHRP = selP.Character:FindFirstChild("HumanoidRootPart")
		local myChar = LP.Character
		if not myChar then return end
		local myHRP = myChar:FindFirstChild("HumanoidRootPart")

		if tHRP and myHRP then
			local targetVel = tHRP.AssemblyLinearVelocity
			local headPos = tHead and (tHead.Position + (targetVel * 0.12)) or (tHRP.Position + (targetVel * 0.12) + Vector3.new(0, 1.5, 0))

			-- Đặt hông nhân vật ta áp sát ngay chỗ đầu mục tiêu (lệch sang hông 1.15 stud)
			local baseRot = tHRP.CFrame.Rotation
			local hipTouchCFrame = CFrame.new(headPos) * baseRot * CFrame.Angles(math.rad(-80), 0, 0) * CFrame.new(1.15, 0, 0)
			myHRP.CFrame = hipTouchCFrame
			applyTargetAndSelfProps(tHRP, myHRP, targetVel)
		end
	end)
end)

-- ================= LOGIC TÀNG HÌNH GHOST MODE =================
IVB.MouseButton1Click:Connect(function()
	isInv = not isInv
	local char = LP.Character
	if not char then return end

	if isInv then
		IVB.Text, IVB.BackgroundColor3, IVBStroke.Color = "👻 TÀNG HÌNH: BẬT", Color3.fromRGB(32, 130, 72), Color3.fromRGB(80, 245, 155)

		local humanoid = char:FindFirstChildOfClass("Humanoid")
		if humanoid then
			humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
		end

		invConn = RS.RenderStepped:Connect(function()
			if not isInv or not LP.Character then return end
			for _, obj in ipairs(LP.Character:GetDescendants()) do
				if obj:IsA("BasePart") then
					if obj.Name == "HumanoidRootPart" then
						obj.Transparency = 1
						obj.CanCollide = false
					else
						obj.Transparency = 0.5
					end
				elseif obj:IsA("Accessory") then
					local handle = obj:FindFirstChild("Handle")
					if handle then handle.Transparency = 0.5 end
				elseif obj:IsA("Clothing") or obj:IsA("Shirt") or obj:IsA("Pants") then
					obj.Transparency = 0.5
				end
			end
		end)
	else
		IVB.Text, IVB.BackgroundColor3, IVBStroke.Color = "👻 TÀNG HÌNH: TẮT", Color3.fromRGB(95, 28, 34), Color3.fromRGB(160, 50, 60)
		if invConn then invConn:Disconnect(); invConn = nil end

		local humanoid = char:FindFirstChildOfClass("Humanoid")
		if humanoid then
			humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.Viewer
		end

		for _, obj in ipairs(char:GetDescendants()) do
			if obj:IsA("BasePart") then
				if obj.Name == "HumanoidRootPart" then
					obj.Transparency = 1
					obj.CanCollide = true
				else
					obj.Transparency = 0
				end
			elseif obj:IsA("Accessory") then
				local handle = obj:FindFirstChild("Handle")
				if handle then handle.Transparency = 0 end
			elseif obj:IsA("Clothing") or obj:IsA("Shirt") or obj:IsA("Pants") then
				obj.Transparency = 0
			end
		end
	end
end)

-- ================= FIX LAG (TỐI ƯU HIỂN THỊ PHÍA CLIENT) =================
local Lighting = game:GetService("Lighting")
local fixLagEnabled = false
local oldGlobalShadows = nil
local savedPartShadows = {}
local savedEffectStates = {}
local fixLagConnections = {}

local function optimizeInstance(obj)
    if obj:IsA("BasePart") then
        if savedPartShadows[obj] == nil then
            savedPartShadows[obj] = obj.CastShadow
        end
        obj.CastShadow = false
    elseif obj:IsA("ParticleEmitter")
        or obj:IsA("Trail")
        or obj:IsA("Beam")
        or obj:IsA("Smoke")
        or obj:IsA("Fire")
        or obj:IsA("Sparkles")
        or obj:IsA("PostEffect") then

        if savedEffectStates[obj] == nil then
            savedEffectStates[obj] = obj.Enabled
        end
        obj.Enabled = false
    end
end

local function enableFixLag()
    if fixLagEnabled then return end
    fixLagEnabled = true

    oldGlobalShadows = Lighting.GlobalShadows
    Lighting.GlobalShadows = false

    for _, obj in ipairs(workspace:GetDescendants()) do
        optimizeInstance(obj)
    end
    for _, obj in ipairs(Lighting:GetDescendants()) do
        optimizeInstance(obj)
    end

    table.insert(fixLagConnections, workspace.DescendantAdded:Connect(function(obj)
        if fixLagEnabled then optimizeInstance(obj) end
    end))
    table.insert(fixLagConnections, Lighting.DescendantAdded:Connect(function(obj)
        if fixLagEnabled then optimizeInstance(obj) end
    end))

    FLB.Text = "⚡ FIX LAG: BẬT"
    FLB.BackgroundColor3 = Color3.fromRGB(32, 130, 72)
    FLBStroke.Color = Color3.fromRGB(80, 245, 155)
end

local function disableFixLag()
    if not fixLagEnabled then return end
    fixLagEnabled = false

    for _, connection in ipairs(fixLagConnections) do
        if connection then connection:Disconnect() end
    end
    table.clear(fixLagConnections)

    if oldGlobalShadows ~= nil then
        Lighting.GlobalShadows = oldGlobalShadows
        oldGlobalShadows = nil
    end

    for obj, oldValue in pairs(savedPartShadows) do
        if obj and obj.Parent then
            obj.CastShadow = oldValue
        end
    end
    table.clear(savedPartShadows)

    for obj, oldValue in pairs(savedEffectStates) do
        if obj and obj.Parent then
            obj.Enabled = oldValue
        end
    end
    table.clear(savedEffectStates)

    FLB.Text = "⚡ FIX LAG: TẮT"
    FLB.BackgroundColor3 = Color3.fromRGB(95, 28, 34)
    FLBStroke.Color = Color3.fromRGB(160, 50, 60)
end

FLB.MouseButton1Click:Connect(function()
    if fixLagEnabled then
        disableFixLag()
    else
        enableFixLag()
    end
end)

-- ================= MÀN HÌNH LOAD HACKER/CÔNG NGHỆ CAO (~5 GIÂY) =================
local Splash = Instance.new("Frame", SG)
Splash.Size = UDim2.new(1, 0, 1, 0)
Splash.BackgroundColor3 = Color3.fromRGB(6, 8, 12)
Splash.BackgroundTransparency = 0.14
Splash.BorderSizePixel = 0
Splash.ZIndex = 100

local SplashCarBg = Instance.new("ImageLabel", Splash)
SplashCarBg.Size = UDim2.new(0.72, 0, 0.72, 0)
SplashCarBg.Position = UDim2.new(0.14, 0, 0.14, 0)
SplashCarBg.BackgroundTransparency = 1
SplashCarBg.Image = CAR_IMAGE_ID ~= "" and CAR_IMAGE_ID or LOGO_IMAGE_ID
SplashCarBg.ImageTransparency = 0.62
SplashCarBg.ScaleType = Enum.ScaleType.Fit
SplashCarBg.ZIndex = 101

local LogoRing = Instance.new("Frame", Splash)
LogoRing.Size = UDim2.new(0, 126, 0, 126)
LogoRing.AnchorPoint = Vector2.new(0.5, 0.5)
LogoRing.Position = UDim2.new(0.5, 0, 0.34, 0)
LogoRing.BackgroundColor3 = Color3.fromRGB(10, 16, 22)
LogoRing.BackgroundTransparency = 0.25
LogoRing.BorderSizePixel = 0
LogoRing.ZIndex = 102
Instance.new("UICorner", LogoRing).CornerRadius = UDim.new(1, 0)

local RingStroke = Instance.new("UIStroke", LogoRing)
RingStroke.Thickness = 3.5
RingStroke.Color = Color3.fromRGB(0, 255, 180)

local LogoIcon = Instance.new("ImageLabel", LogoRing)
LogoIcon.Size = UDim2.new(0.86, 0, 0.86, 0)
LogoIcon.AnchorPoint = Vector2.new(0.5, 0.5)
LogoIcon.Position = UDim2.new(0.5, 0, 0.5, 0)
LogoIcon.BackgroundTransparency = 1
LogoIcon.Image = LOGO_IMAGE_ID
LogoIcon.Visible = LOGO_IMAGE_ID ~= ""
LogoIcon.ZIndex = 103
Instance.new("UICorner", LogoIcon).CornerRadius = UDim.new(1, 0)

local LogoText = Instance.new("TextLabel", LogoRing)
LogoText.Size = UDim2.new(1, 0, 1, 0)
LogoText.BackgroundTransparency = 1
LogoText.Text = "M"
LogoText.TextColor3 = Color3.fromRGB(110, 255, 210)
LogoText.TextSize = 56
LogoText.Font = Enum.Font.GothamBlack
LogoText.Visible = LOGO_IMAGE_ID == ""
LogoText.ZIndex = 103

local SplashTitle = Instance.new("TextLabel", Splash)
SplashTitle.Size = UDim2.new(1, 0, 0, 34)
SplashTitle.AnchorPoint = Vector2.new(0.5, 0)
SplashTitle.Position = UDim2.new(0.5, 0, 0.45, 0)
SplashTitle.BackgroundTransparency = 1
SplashTitle.Text = "MEOW HUB v2"
SplashTitle.TextColor3 = Color3.fromRGB(240, 252, 248)
SplashTitle.TextSize = 28
SplashTitle.Font = Enum.Font.GothamBlack
SplashTitle.ZIndex = 102

local SplashSub = Instance.new("TextLabel", Splash)
SplashSub.Size = UDim2.new(1, 0, 0, 20)
SplashSub.AnchorPoint = Vector2.new(0.5, 0)
SplashSub.Position = UDim2.new(0.5, 0, 0.51, 0)
SplashSub.BackgroundTransparency = 1
SplashSub.Text = "INITIALIZING AERIAL STEALTH ENGINE..."
SplashSub.TextColor3 = Color3.fromRGB(85, 235, 175)
SplashSub.TextSize = 11
SplashSub.Font = Enum.Font.GothamBold
SplashSub.ZIndex = 102

local Spinner = Instance.new("Frame", Splash)
Spinner.Size = UDim2.new(0, 30, 0, 30)
Spinner.AnchorPoint = Vector2.new(0.5, 0)
Spinner.Position = UDim2.new(0.5, 0, 0.56, 0)
Spinner.BackgroundTransparency = 1
Spinner.ZIndex = 102
Instance.new("UICorner", Spinner).CornerRadius = UDim.new(1, 0)
local SpinStroke = Instance.new("UIStroke", Spinner)
SpinStroke.Thickness = 3
SpinStroke.Color = Color3.fromRGB(95, 245, 145)

-- Khung log chạy kiểu công nghệ cao / hacker phía dưới
local LogBox = Instance.new("Frame", Splash)
LogBox.Size = UDim2.new(0, 420, 0, 118)
LogBox.AnchorPoint = Vector2.new(0.5, 0)
LogBox.Position = UDim2.new(0.5, 0, 0.63, 0)
LogBox.BackgroundColor3 = Color3.fromRGB(6, 10, 8)
LogBox.BackgroundTransparency = 0.35
LogBox.BorderSizePixel = 0
LogBox.ZIndex = 102
Instance.new("UICorner", LogBox).CornerRadius = UDim.new(0, 8)

local LogPad = Instance.new("UIPadding", LogBox)
LogPad.PaddingTop, LogPad.PaddingBottom, LogPad.PaddingLeft, LogPad.PaddingRight = UDim.new(0, 6), UDim.new(0, 6), UDim.new(0, 10), UDim.new(0, 10)

local LogLayout = Instance.new("UIListLayout", LogBox)
LogLayout.SortOrder = Enum.SortOrder.LayoutOrder
LogLayout.Padding = UDim.new(0, 2)

local hackerLines = {
	"> LOADING... ASSETS [100%]",
	"> INJECTING... MEOW_CORE_V2.LUA",
	"> DETECTING ANTI-CHEAT... [BYPASSED]",
	"> INITIALIZING AERIAL STEALTH...",
	"> AIRCRAFT: LAMBORGHINI AVENTADOR_STEALTH",
	"> MEOW_HUB_V2 READY. v2.5 BETA"
}

task.spawn(function()
	local spinRunning = true
	task.spawn(function()
		while spinRunning and Splash.Parent do
			Spinner.Rotation = (Spinner.Rotation + 9) % 360
			task.wait(0.02)
		end
	end)

	local stepDelay = 4.6 / #hackerLines
	for idx, fullText in ipairs(hackerLines) do
		if not Splash.Parent then break end
		local lbl = Instance.new("TextLabel", LogBox)
		lbl.Size = UDim2.new(1, 0, 0, 15)
		lbl.BackgroundTransparency = 1
		lbl.TextColor3 = Color3.fromRGB(95, 250, 130)
		lbl.TextSize = 11
		lbl.Font = Enum.Font.Code
		lbl.TextXAlignment = Enum.TextXAlignment.Left
		lbl.LayoutOrder = idx
		lbl.Text = ""
		lbl.ZIndex = 103

		local len = #fullText
		local charInterval = math.min(0.022, (stepDelay * 0.72) / math.max(len, 1))
		for c = 1, len do
			if not Splash.Parent then break end
			lbl.Text = string.sub(fullText, 1, c) .. (c < len and "_" or "")
			task.wait(charInterval)
		end
		lbl.Text = fullText
		task.wait(stepDelay * 0.25)
	end

	task.wait(0.35)
	spinRunning = false
	if Splash and Splash.Parent then
		local fadeTween = TS:Create(Splash, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
			BackgroundTransparency = 1
		})
		for _, desc in ipairs(Splash:GetDescendants()) do
			if desc:IsA("TextLabel") then
				TS:Create(desc, TweenInfo.new(0.22), { TextTransparency = 1 }):Play()
			elseif desc:IsA("ImageLabel") then
				TS:Create(desc, TweenInfo.new(0.22), { ImageTransparency = 1 }):Play()
			elseif desc:IsA("UIStroke") then
				TS:Create(desc, TweenInfo.new(0.22), { Transparency = 1 }):Play()
			end
		end
		fadeTween:Play()
		fadeTween.Completed:Wait()
		if Splash and Splash.Parent then
			Splash:Destroy()
		end
	end

	BT.Visible = true
end)
