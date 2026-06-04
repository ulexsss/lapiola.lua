-- MM2 Trade Visual Menu
-- Force Accept + Freeze Trade
-- uses original MM2 UI, no fake labels

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local lp = Players.LocalPlayer
local gui = lp:WaitForChild("PlayerGui")

--------------------------------------------------
-- FORCE ACCEPT FUNCTION (твоя, рабочая)
--------------------------------------------------

local function forceAccept()
	for _, v in ipairs(gui:GetDescendants()) do
		if v:IsA("Frame") and v.Name == "Accepted" then
			local label = v:FindFirstChildWhichIsA("TextLabel")
			if label and label.Text:upper():find("OTHER PLAYER HAS ACCEPTED") then
				v.Visible = true
				label.Visible = true
				label.Text = "OTHER PLAYER HAS ACCEPTED."
				warn("[MM2 UI] Force accept shown")
				return
			end
		end
	end
	warn("[MM2 UI] Accepted frame not found (open trade)")
end

--------------------------------------------------
-- FREEZE TRADE (визуально)
--------------------------------------------------

local frozen = false
local function freezeTrade()
	frozen = not frozen
	for _, v in ipairs(gui:GetDescendants()) do
		if v:IsA("TextButton") and (v.Text == "ACCEPT" or v.Text == "DECLINE") then
			v.Active = not frozen
			v.AutoButtonColor = not frozen
		end
	end
end

--------------------------------------------------
-- GUI CREATION
--------------------------------------------------

local screen = Instance.new("ScreenGui")
screen.Name = "MM2_TradeMenu"
screen.ResetOnSpawn = false
screen.Parent = gui



local main = Instance.new("Frame")
main.Parent = screen
main.Size = UDim2.fromScale(0.22, 0.22)
main.Position = UDim2.fromScale(0.12, 0.55)
main.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
main.BorderSizePixel = 0
main.Active = true
main.Draggable = true

local corner = Instance.new("UICorner", main)
corner.CornerRadius = UDim.new(0, 14)

--------------------------------------------------
-- TITLE
--------------------------------------------------

local title = Instance.new("TextLabel")
title.Parent = main
title.Size = UDim2.fromScale(1, 0.2)
title.BackgroundTransparency = 1
title.Text = "MM2 Trade Menu"
title.Font = Enum.Font.GothamBold
title.TextSize = 18
title.TextColor3 = Color3.fromRGB(255,255,255)
title.TextXAlignment = Enum.TextXAlignment.Center
title.TextYAlignment = Enum.TextYAlignment.Center

--------------------------------------------------
-- BUTTON CREATOR
--------------------------------------------------

local function makeButton(text, posY, color)
	local btn = Instance.new("TextButton")
	btn.Parent = main
	btn.Size = UDim2.fromScale(0.85, 0.18)
	btn.Position = UDim2.fromScale(0.075, posY)
	btn.Text = text
	btn.Font = Enum.Font.GothamBold
	btn.TextSize = 14
	btn.TextColor3 = Color3.fromRGB(255,255,255)
	btn.BackgroundColor3 = color
	btn.AutoButtonColor = false
	btn.TextXAlignment = Enum.TextXAlignment.Center
	btn.TextYAlignment = Enum.TextYAlignment.Center

	local c = Instance.new("UICorner", btn)
	c.CornerRadius = UDim.new(0, 10)

	-- hover animation
	btn.MouseEnter:Connect(function()
		TweenService:Create(btn, TweenInfo.new(0.15), {
			BackgroundColor3 = color:Lerp(Color3.new(1,1,1), 0.15)
		}):Play()
	end)

	btn.MouseLeave:Connect(function()
		TweenService:Create(btn, TweenInfo.new(0.15), {
			BackgroundColor3 = color
		}):Play()
	end)

	return btn
end

--------------------------------------------------
-- TRADE WINDOW
--------------------------------------------------

local tradeWindow = Instance.new("Frame")
tradeWindow.Name = "TradeWindow"
tradeWindow.Parent = screen
tradeWindow.Size = UDim2.fromScale(0.75, 0.72)
tradeWindow.Position = UDim2.fromScale(0.125, 0.14)
tradeWindow.BackgroundColor3 = Color3.fromRGB(18, 18, 20)
tradeWindow.BorderSizePixel = 0
tradeWindow.Visible = false
tradeWindow.ClipsDescendants = true

local tradeCorner = Instance.new("UICorner", tradeWindow)
tradeCorner.CornerRadius = UDim.new(0, 18)

local tradeHeader = Instance.new("Frame")
tradeHeader.Parent = tradeWindow
tradeHeader.Size = UDim2.fromScale(1, 0.08)
tradeHeader.BackgroundTransparency = 1

local tradeTitle = Instance.new("TextLabel")
tradeTitle.Parent = tradeHeader
tradeTitle.Size = UDim2.fromScale(0.75, 1)
tradeTitle.Position = UDim2.fromScale(0.03, 0)
tradeTitle.BackgroundTransparency = 1
tradeTitle.Text = "TRADE"
tradeTitle.Font = Enum.Font.GothamBold
tradeTitle.TextSize = 20
tradeTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
tradeTitle.TextXAlignment = Enum.TextXAlignment.Left

local tradeClose = Instance.new("TextButton")
tradeClose.Parent = tradeHeader
tradeClose.Size = UDim2.fromScale(0.12, 0.7)
tradeClose.Position = UDim2.fromScale(0.86, 0.12)
tradeClose.BackgroundColor3 = Color3.fromRGB(35, 35, 38)
tradeClose.BorderSizePixel = 0
tradeClose.Text = "X"
tradeClose.Font = Enum.Font.GothamBold
tradeClose.TextSize = 18
tradeClose.TextColor3 = Color3.fromRGB(255, 255, 255)
tradeClose.AutoButtonColor = false
local tradeCloseCorner = Instance.new("UICorner", tradeClose)
tradeCloseCorner.CornerRadius = UDim.new(0, 10)

local leftPanel = Instance.new("Frame")
leftPanel.Parent = tradeWindow
leftPanel.Size = UDim2.fromScale(0.54, 0.84)
leftPanel.Position = UDim2.fromScale(0.03, 0.10)
leftPanel.BackgroundColor3 = Color3.fromRGB(22, 22, 24)
leftPanel.BorderSizePixel = 0
local leftCorner = Instance.new("UICorner", leftPanel)
leftCorner.CornerRadius = UDim.new(0, 14)

local tabsBar = Instance.new("Frame")
tabsBar.Parent = leftPanel
tabsBar.Size = UDim2.fromScale(1, 0.12)
tabsBar.BackgroundTransparency = 1

local weaponsTab = Instance.new("TextButton")
weaponsTab.Parent = tabsBar
weaponsTab.Size = UDim2.fromScale(0.35, 0.75)
weaponsTab.Position = UDim2.fromScale(0, 0.12)
weaponsTab.BackgroundColor3 = Color3.fromRGB(33, 33, 36)
weaponsTab.BorderSizePixel = 0
weaponsTab.Text = "Weapons"
weaponsTab.Font = Enum.Font.GothamBold
weaponsTab.TextSize = 16
weaponsTab.TextColor3 = Color3.fromRGB(255, 255, 255)
local weaponsTabCorner = Instance.new("UICorner", weaponsTab)
weaponsTabCorner.CornerRadius = UDim.new(0, 8)

local petsTab = Instance.new("TextButton")
petsTab.Parent = tabsBar
petsTab.Size = UDim2.fromScale(0.35, 0.75)
petsTab.Position = UDim2.fromScale(0.37, 0.12)
petsTab.BackgroundColor3 = Color3.fromRGB(28, 28, 31)
petsTab.BorderSizePixel = 0
petsTab.Text = "Pets"
petsTab.Font = Enum.Font.GothamBold
petsTab.TextSize = 16
petsTab.TextColor3 = Color3.fromRGB(255, 255, 255)
local petsTabCorner = Instance.new("UICorner", petsTab)
petsTabCorner.CornerRadius = UDim.new(0, 8)

local searchBox = Instance.new("Frame")
searchBox.Parent = tabsBar
searchBox.Size = UDim2.fromScale(0.46, 0.5)
searchBox.Position = UDim2.fromScale(0.52, 0.23)
searchBox.BackgroundColor3 = Color3.fromRGB(14, 14, 17)
searchBox.BorderSizePixel = 0
local searchCorner = Instance.new("UICorner", searchBox)
searchCorner.CornerRadius = UDim.new(0, 10)

local searchText = Instance.new("TextLabel")
searchText.Parent = searchBox
searchText.Size = UDim2.fromScale(0.9, 1)
searchText.Position = UDim2.fromScale(0.05, 0)
searchText.BackgroundTransparency = 1
searchText.Text = "Search"
searchText.Font = Enum.Font.Gotham
searchText.TextSize = 14
searchText.TextColor3 = Color3.fromRGB(142, 142, 155)
searchText.TextXAlignment = Enum.TextXAlignment.Left

local inventoryGrid = Instance.new("Frame")
inventoryGrid.Parent = leftPanel
inventoryGrid.Size = UDim2.fromScale(1, 0.82)
inventoryGrid.Position = UDim2.fromScale(0, 0.16)
inventoryGrid.BackgroundTransparency = 1

local inventoryLayout = Instance.new("UIGridLayout")
inventoryLayout.Parent = inventoryGrid
inventoryLayout.CellSize = UDim2.fromScale(0.24, 0.25)
inventoryLayout.CellPadding = UDim2.new(0.02, 0, 0.02, 0)
inventoryLayout.FillDirection = Enum.FillDirection.Horizontal
inventoryLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
inventoryLayout.SortOrder = Enum.SortOrder.LayoutOrder

local weaponList = {
    {Name = "Default Knife", Color = Color3.fromRGB(60, 60, 60)},
    {Name = "Default Gun", Color = Color3.fromRGB(70, 70, 90)},
    {Name = "Peppermint", Color = Color3.fromRGB(199, 40, 76)},
    {Name = "Aquarium", Color = Color3.fromRGB(47, 135, 217)},
    {Name = "Chromatic", Color = Color3.fromRGB(237, 70, 148)},
    {Name = "Cupid", Color = Color3.fromRGB(198, 85, 71)},
    {Name = "Cursed", Color = Color3.fromRGB(81, 26, 106)},
    {Name = "Abyssal", Color = Color3.fromRGB(13, 24, 49)},
    {Name = "Shadowstalker", Color = Color3.fromRGB(34, 34, 35)},
    {Name = "Nebula", Color = Color3.fromRGB(50, 31, 75)},
    {Name = "Rainbow", Color = Color3.fromRGB(225, 170, 50)},
    {Name = "Icebreak", Color = Color3.fromRGB(117, 192, 242)}
}

for _, weapon in ipairs(weaponList) do
    local slot = Instance.new("Frame")
    slot.Name = "WeaponSlot"
    slot.Parent = inventoryGrid
    slot.Size = UDim2.fromScale(1, 1)
    slot.BackgroundColor3 = Color3.fromRGB(23, 23, 26)
    slot.BorderSizePixel = 0
    local slotCorner = Instance.new("UICorner", slot)
    slotCorner.CornerRadius = UDim.new(0, 12)

    local itemButton = Instance.new("ImageButton")
    itemButton.Parent = slot
    itemButton.Size = UDim2.fromScale(1, 0.78)
    itemButton.Position = UDim2.fromScale(0, 0)
    itemButton.BackgroundColor3 = weapon.Color
    itemButton.BorderSizePixel = 0
    itemButton.Name = "TradeItem"
    itemButton.AutoButtonColor = false
    local imageCorner = Instance.new("UICorner", itemButton)
    imageCorner.CornerRadius = UDim.new(0, 12)

    local itemLabel = Instance.new("TextLabel")
    itemLabel.Parent = slot
    itemLabel.Size = UDim2.fromScale(1, 0.22)
    itemLabel.Position = UDim2.fromScale(0, 0.78)
    itemLabel.BackgroundTransparency = 1
    itemLabel.Text = weapon.Name
    itemLabel.Font = Enum.Font.GothamBold
    itemLabel.TextSize = 12
    itemLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    itemLabel.TextWrapped = true
    itemLabel.TextYAlignment = Enum.TextYAlignment.Top
end

local function createOfferPanel(titleText, positionY)
    local section = Instance.new("Frame")
    section.Parent = tradeWindow
    section.Size = UDim2.fromScale(0.38, 0.24)
    section.Position = UDim2.fromScale(0.58, positionY)
    section.BackgroundTransparency = 1

    local label = Instance.new("TextLabel")
    label.Parent = section
    label.Size = UDim2.fromScale(1, 0.18)
    label.BackgroundTransparency = 1
    label.Text = titleText
    label.Font = Enum.Font.GothamBold
    label.TextSize = 18
    label.TextColor3 = Color3.fromRGB(255, 255, 255)
    label.TextXAlignment = Enum.TextXAlignment.Left

    local slotsFrame = Instance.new("Frame")
    slotsFrame.Parent = section
    slotsFrame.Size = UDim2.fromScale(1, 0.72)
    slotsFrame.Position = UDim2.fromScale(0, 0.20)
    slotsFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 28)
    slotsFrame.BorderSizePixel = 0
    local slotsCorner = Instance.new("UICorner", slotsFrame)
    slotsCorner.CornerRadius = UDim.new(0, 12)

    local grid = Instance.new("UIGridLayout")
    grid.Parent = slotsFrame
    grid.CellSize = UDim2.fromScale(0.46, 0.48)
    grid.CellPadding = UDim2.new(0.04, 0, 0.03, 0)
    grid.FillDirection = Enum.FillDirection.Horizontal
    grid.HorizontalAlignment = Enum.HorizontalAlignment.Center
    grid.SortOrder = Enum.SortOrder.LayoutOrder

    for i = 1, 4 do
        local offerSlot = Instance.new("Frame")
        offerSlot.Parent = slotsFrame
        offerSlot.BackgroundColor3 = Color3.fromRGB(14, 14, 17)
        offerSlot.BorderSizePixel = 0
        local offerCorner = Instance.new("UICorner", offerSlot)
        offerCorner.CornerRadius = UDim.new(0, 10)
    end

    return section
end

local yourOffer = createOfferPanel("YOUR OFFER", 0.10)
local theirOffer = createOfferPanel("THEIR OFFER", 0.40)

local otherPlayerTag = Instance.new("TextLabel")
otherPlayerTag.Parent = theirOffer
otherPlayerTag.Size = UDim2.fromScale(0.95, 0.18)
otherPlayerTag.Position = UDim2.fromScale(0.0, 0.01)
otherPlayerTag.BackgroundTransparency = 1
otherPlayerTag.Text = "(orcalerolirls)"
otherPlayerTag.Font = Enum.Font.Gotham
otherPlayerTag.TextSize = 14
otherPlayerTag.TextColor3 = Color3.fromRGB(172, 172, 172)
otherPlayerTag.TextXAlignment = Enum.TextXAlignment.Right

local acceptBtn = Instance.new("TextButton")
acceptBtn.Parent = tradeWindow
acceptBtn.Size = UDim2.fromScale(0.38, 0.12)
acceptBtn.Position = UDim2.fromScale(0.58, 0.70)
acceptBtn.BackgroundColor3 = Color3.fromRGB(89, 89, 92)
acceptBtn.BorderSizePixel = 0
acceptBtn.Text = "ACCEPT"
acceptBtn.Font = Enum.Font.GothamBold
acceptBtn.TextSize = 18
acceptBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
local acceptCorner = Instance.new("UICorner", acceptBtn)
acceptCorner.CornerRadius = UDim.new(0, 12)

local declineBtn = Instance.new("TextButton")
declineBtn.Parent = tradeWindow
declineBtn.Size = UDim2.fromScale(0.38, 0.12)
declineBtn.Position = UDim2.fromScale(0.58, 0.83)
declineBtn.BackgroundColor3 = Color3.fromRGB(207, 5, 24)
declineBtn.BorderSizePixel = 0
declineBtn.Text = "DECLINE"
declineBtn.Font = Enum.Font.GothamBold
declineBtn.TextSize = 18
declineBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
local declineCorner = Instance.new("UICorner", declineBtn)
declineCorner.CornerRadius = UDim.new(0, 12)

local tradeStatus = Instance.new("TextLabel")
tradeStatus.Parent = tradeWindow
tradeStatus.Size = UDim2.fromScale(0.38, 0.07)
tradeStatus.Position = UDim2.fromScale(0.58, 0.60)
tradeStatus.BackgroundTransparency = 1
tradeStatus.Text = ""
tradeStatus.Font = Enum.Font.Gotham
tradeStatus.TextSize = 14
tradeStatus.TextColor3 = Color3.fromRGB(180, 180, 180)
tradeStatus.TextXAlignment = Enum.TextXAlignment.Center

tradeClose.MouseButton1Click:Connect(function()
    tradeWindow.Visible = false
    main.Visible = true
end)

acceptBtn.MouseButton1Click:Connect(function()
    tradeStatus.Text = "Offer accepted. Waiting..."
end)

declineBtn.MouseButton1Click:Connect(function()
    tradeStatus.Text = "Trade declined."
end)

--------------------------------------------------
-- BUTTONS
--------------------------------------------------

local forceBtn = makeButton("FORCE ACCEPT", 0.28, Color3.fromRGB(0, 170, 0))
forceBtn.MouseButton1Click:Connect(forceAccept)

local startTradeBtn = makeButton("START TRADE", 0.46, Color3.fromRGB(45, 120, 230))
startTradeBtn.MouseButton1Click:Connect(function()
    main.Visible = false
    tradeWindow.Visible = true
end)

local status = Instance.new("TextLabel")
status.Parent = main
status.Size = UDim2.fromScale(0.85, 0.12)
status.Position = UDim2.fromScale(0.075, 0.48)
status.BackgroundTransparency = 1
status.Text = "OTHER PLAYER HAS ACCEPTED."
status.Font = Enum.Font.Gotham
status.TextSize = 13
status.TextColor3 = Color3.fromRGB(0, 255, 0)
status.TextXAlignment = Enum.TextXAlignment.Center
status.TextYAlignment = Enum.TextYAlignment.Center
status.Visible = false

forceBtn.MouseButton1Click:Connect(function()
    status.Visible = true
end)

local freezeBtn = makeButton("FREEZE TRADE", 0.64, Color3.fromRGB(90, 90, 90))
freezeBtn.MouseButton1Click:Connect(function()
    freezeTrade()
    freezeBtn.Text = frozen and "TRADE FROZEN" or "FREEZE TRADE"
end)

--------------------------------------------------
warn("[MM2 Trade Menu] Loaded successfully")
--------------------------------------------------

