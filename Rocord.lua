-- LYNXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
-- will you buy me a AR-15 for my wedding? 🥺👉👈
-- If this works, well i'm impressed
local playersService = game:GetService("Players")
local httpService = game:GetService("HttpService")
local player = playersService.LocalPlayer
local gui = player:WaitForChild("PlayerGui")

local LOG_CHAT = true

for _, name in ipairs({"RocordWebhook", "Win98UI", "WindowsXP"}) do
	local old = gui:FindFirstChild(name)
	if old then old:Destroy() end
end

local screen = Instance.new("ScreenGui", gui)
screen.Name = "WindowsXP"
screen.ResetOnSpawn = false
screen.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

-- colors
local W, H = 620, 360
local FACE = Color3.fromRGB(240, 240, 240)
local WHITE = Color3.fromRGB(255, 255, 255)
local BORDER = Color3.fromRGB(49, 106, 196)
local DARK = Color3.fromRGB(64, 64, 64)
local ACCENT = Color3.fromRGB(0, 102, 204)
local TITLE_1 = Color3.fromRGB(0, 70, 180)
local TITLE_2 = Color3.fromRGB(58, 148, 255)

local window = Instance.new("Frame", screen)
window.Name = "Window"
window.Size = UDim2.new(0, W, 0, H)
window.Position = UDim2.new(0.5, -W / 2, 0.5, -H / 2)
window.BackgroundColor3 = FACE
window.BorderSizePixel = 0
window.ClipsDescendants = true
window.Active = true

local corner = Instance.new("UICorner", window)
corner.CornerRadius = UDim.new(0, 0)

local stroke = Instance.new("UIStroke", window)
stroke.Color = BORDER
stroke.Thickness = 1

-- title bar
local titleBar = Instance.new("Frame", window)
titleBar.Name = "TitleBar"
titleBar.Size = UDim2.new(1, 0, 0, 28)
titleBar.Position = UDim2.new(0, 0, 0, 0)
titleBar.BackgroundColor3 = TITLE_1
titleBar.BorderSizePixel = 0
titleBar.Active = true

local grad = Instance.new("UIGradient", titleBar)
grad.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, TITLE_1),
	ColorSequenceKeypoint.new(1, TITLE_2)
})

local title = Instance.new("TextLabel", titleBar)
title.Size = UDim2.new(1, -90, 1, 0)
title.Position = UDim2.new(0, 8, 0, 0)
title.BackgroundTransparency = 1
title.Text = "Discord Webhook Logger | Roblox Chat > Discord"
title.TextColor3 = WHITE
title.Font = Enum.Font.SourceSansBold
title.TextSize = 14
title.TextXAlignment = Enum.TextXAlignment.Left

-- button
-- kleiner stop making half life 3 references, i already got enough
local function xpButton(parent, name, pos, size, caption, isClose)
	local b = Instance.new("TextButton", parent)
	b.Name = name
	b.Size = size
	b.Position = pos
	b.BackgroundTransparency = 1
	b.BorderSizePixel = 0
	b.Text = ""
	b.ZIndex = 2

	-- Gradient background cause we all love that
	local bg = Instance.new("Frame", b)
	bg.Name = "Background"
	bg.Size = UDim2.new(1, 0, 1, 0)
	bg.Position = UDim2.new(0, 0, 0, 0)
	bg.BackgroundColor3 = isClose and Color3.fromRGB(220, 60, 60) or ACCENT
	bg.BorderSizePixel = 0
	bg.ZIndex = 1
	bg.Active = false

	local c = Instance.new("UICorner", bg)
	c.CornerRadius = UDim.new(0, 4)

	local s = Instance.new("UIStroke", bg)
	s.Color = isClose and Color3.fromRGB(150, 20, 20) or Color3.fromRGB(0, 60, 150)
	s.Thickness = 1

	local g = Instance.new("UIGradient", bg)
	g.Color = isClose and ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 130, 130)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(200, 40, 40))
	}) or ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 130, 240)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 70, 180))
	})

	-- Label sits above the gradient background so text stays visible
	local label = Instance.new("TextLabel", b)
	label.Name = "Label"
	label.Size = UDim2.new(1, 0, 1, 0)
	label.Position = UDim2.new(0, 0, 0, 0)
	label.BackgroundTransparency = 1
	label.Text = caption
	label.TextColor3 = WHITE
	label.Font = Enum.Font.SourceSansBold
	label.TextSize = 11
	label.ZIndex = 3
	label.Active = false

	return b
end

xpButton(titleBar, "Minimize", UDim2.new(1, -76, 0, 4), UDim2.new(0, 22, 0, 20), "_", false)
xpButton(titleBar, "Maximize", UDim2.new(1, -50, 0, 4), UDim2.new(0, 22, 0, 20), "[]", false)
local closeBtn = xpButton(titleBar, "Close", UDim2.new(1, -24, 0, 4), UDim2.new(0, 22, 0, 20), "X", true)
closeBtn.MouseButton1Click:Connect(function()
	screen:Destroy()
end)

-- Tab buttons & find my message that explains ts is vibecoded 🙏
local menu = Instance.new("Frame", window)
menu.Name = "MenuBar"
menu.Size = UDim2.new(1, 0, 0, 24)
menu.Position = UDim2.new(0, 0, 0, 28)
menu.BackgroundColor3 = FACE
menu.BorderSizePixel = 0

local mainTab = xpButton(menu, "MainTab", UDim2.new(0, 8, 0, 2), UDim2.new(0, 60, 0, 20), "Main", false)
local webhookTab = xpButton(menu, "WebhookTab", UDim2.new(0, 74, 0, 2), UDim2.new(0, 80, 0, 20), "Webhook", false)
local prankBtn = xpButton(menu, "WebhookPrank", UDim2.new(0, 160, 0, 2), UDim2.new(0, 80, 0, 20), "Webhook Prank", false)
mainTab.TextColor3 = WHITE
mainTab.BackgroundColor3 = ACCENT
webhookTab.TextColor3 = WHITE
webhookTab.BackgroundColor3 = ACCENT

local function makePage(name, visible)
	local page = Instance.new("Frame", window)
	page.Name = name
	page.Size = UDim2.new(1, -16, 1, -82)
	page.Position = UDim2.new(0, 8, 0, 58)
	page.BackgroundColor3 = WHITE
	page.BorderSizePixel = 0
	page.ClipsDescendants = true
	page.Visible = visible

	local c = Instance.new("UICorner", page)
	c.CornerRadius = UDim.new(0, 4)
	local s = Instance.new("UIStroke", page)
	s.Color = Color3.fromRGB(200, 200, 200)
	s.Thickness = 1
	return page
end

local content = makePage("Content", true)

local scroller = Instance.new("ScrollingFrame", content)
scroller.Name = "Scroller"
scroller.Size = UDim2.new(1, 0, 1, 0)
scroller.Position = UDim2.new(0, 0, 0, 0)
scroller.BackgroundTransparency = 1
scroller.BorderSizePixel = 0
scroller.ScrollingEnabled = true
scroller.ScrollBarThickness = 8
scroller.ScrollBarImageColor3 = Color3.fromRGB(190, 190, 190)
scroller.VerticalScrollBarInset = Enum.ScrollBarInset.Always
scroller.CanvasSize = UDim2.new(0, 0, 0, 360)

local bigText = Instance.new("TextLabel", scroller)
bigText.Size = UDim2.new(1, -16, 0, 38)
bigText.Position = UDim2.new(0, 8, 0, 6)
bigText.BackgroundTransparency = 1
bigText.Text = "Rocord!"
bigText.TextColor3 = ACCENT
bigText.Font = Enum.Font.SourceSansBold
bigText.TextSize = 28
bigText.TextXAlignment = Enum.TextXAlignment.Left

local body = Instance.new("TextLabel", scroller)
body.Size = UDim2.new(1, -16, 0, 330)
body.Position = UDim2.new(0, 8, 0, 46)
body.BackgroundTransparency = 1
body.Text = table.concat({
	"Thank you for using a vibecoded project that... literally anyone could recreate if they knew LUA, I have no clue how to even code, i'll gladly admit that and take the shame that i need from doing vibecoding, but i decided to Vibecode this simple script that doesn't really have much of a purpose other then \"Stalking\" people",
	"",
	"It's not really useful in any way, you don't get an unfair advantage it just logs people's chats from the Roblox chat and sends it to Discord via a webhook, if you know how to use that.",
	"",
	"Honestly i'm not even proud that i couldn't make something as simple as this, so take it with a gain of salt lol",
	"",
	"By the way, You can use the Webhook Prank to mess with friends, it works with any users as long as the account exist, even terminated / deleted accounts still work as far as i've tested it."
}, string.char(10))
body.TextColor3 = Color3.fromRGB(40, 40, 40)
body.Font = Enum.Font.SourceSans
body.TextSize = 13
body.TextWrapped = true
body.TextXAlignment = Enum.TextXAlignment.Left
body.TextYAlignment = Enum.TextYAlignment.Top

local webhookPage = makePage("WebhookPage", false)

local heading = Instance.new("TextLabel", webhookPage)
heading.Size = UDim2.new(1, -16, 0, 24)
heading.Position = UDim2.new(0, 8, 0, 8)
heading.BackgroundTransparency = 1
heading.Text = "Webhook"
heading.TextColor3 = ACCENT
heading.Font = Enum.Font.SourceSansBold
heading.TextSize = 16
heading.TextXAlignment = Enum.TextXAlignment.Left

local urlLabel = Instance.new("TextLabel", webhookPage)
urlLabel.Size = UDim2.new(0, 100, 0, 20)
urlLabel.Position = UDim2.new(0, 10, 0, 40)
urlLabel.BackgroundTransparency = 1
urlLabel.Text = "Webhook URL:"
urlLabel.TextColor3 = Color3.new(0, 0, 0)
urlLabel.Font = Enum.Font.SourceSans
urlLabel.TextSize = 13
urlLabel.TextXAlignment = Enum.TextXAlignment.Left

-- Data save you'll never find frfr!!!
local webhookURL = ""
local WEBHOOK_SAVE_PATH = "RocordWebhookURL.txt"
local PRANK_SAVE_PATH = "RocordPrankEntries.json"
local savedPrankEntries = {}
local okLoadPrank, rawPrank = pcall(function()
	if isfile(PRANK_SAVE_PATH) then return readfile(PRANK_SAVE_PATH) end
	return nil
end)
if okLoadPrank and rawPrank then
	local okDecode, decoded = pcall(function()
		return httpService:JSONDecode(rawPrank)
	end)
	if okDecode and type(decoded) == "table" then
		for _, item in ipairs(decoded) do
			if type(item) == "table" then
				table.insert(savedPrankEntries, {
					username = tostring(item.username or ""),
					messages = tostring(item.messages or "")
				})
			end
		end
	end
end
if #savedPrankEntries == 0 then
	savedPrankEntries[1] = { username = "", messages = "" }
end
local prankUrlBox -- forward declaration so both tabs share the saved URL
local statusText -- forward declaration so URL validation can update the status bar

local urlBox = Instance.new("TextBox", webhookPage)
urlBox.Size = UDim2.new(1, -20, 0, 26)
urlBox.Position = UDim2.new(0, 10, 0, 62)
urlBox.BackgroundColor3 = WHITE
urlBox.BorderSizePixel = 0
urlBox.Text = ""
urlBox.PlaceholderText = "Paste webhook URL here"
urlBox.PlaceholderColor3 = Color3.new(0, 0, 0)
urlBox.TextColor3 = Color3.new(0, 0, 0)
urlBox.Font = Enum.Font.SourceSans
urlBox.TextSize = 13
urlBox.TextXAlignment = Enum.TextXAlignment.Left
local ubc = Instance.new("UICorner", urlBox)
ubc.CornerRadius = UDim.new(0, 3)

-- Discord webhook URLs only: https://(canary.|ptb.)?discord(app).com/api/webhooks/<id>/<token>
-- Very strict. Very f***ed, stop stalking "my" code
local function isDiscordWebhook(value)
	local url = value:gsub("^%s+", ""):gsub("%s+$", "")
	local host, id, token = url:match("^https://([^/]+)/api/webhooks/([0-9]+)/([^/?#]+)")
	if not host or not id or not token then return false end
	return host == "discord.com"
		or host == "discordapp.com"
		or host == "canary.discord.com"
		or host == "ptb.discord.com"
end

local function validateWebhook()
	local value = urlBox.Text
	if value == "" then
		webhookURL = ""
		if prankUrlBox then prankUrlBox.Text = "" end
		pcall(function()
			if isfile(WEBHOOK_SAVE_PATH) then delfile(WEBHOOK_SAVE_PATH) end
		end)
		statusText.Text = "Ready"
		statusText.TextColor3 = Color3.fromRGB(60, 60, 60)
		return false
	end
	if isDiscordWebhook(value) then
		webhookURL = value:gsub("^%s+", ""):gsub("%s+$", "")
		if prankUrlBox then prankUrlBox.Text = webhookURL end
		pcall(function()
			writefile(WEBHOOK_SAVE_PATH, webhookURL)
		end)
		statusText.Text = "Discord webhook URL saved"
		statusText.TextColor3 = Color3.fromRGB(0, 120, 0)
		return true
	end
	webhookURL = ""
	urlBox.Text = ""
	if prankUrlBox then prankUrlBox.Text = "" end
	pcall(function()
		if isfile(WEBHOOK_SAVE_PATH) then delfile(WEBHOOK_SAVE_PATH) end
	end)
	statusText.Text = "Invalid Discord webhook URL"
	statusText.TextColor3 = Color3.fromRGB(180, 0, 0)
	return false
end

urlBox.FocusLost:Connect(function()
	validateWebhook()
end)

local logNote = Instance.new("TextLabel", webhookPage)
logNote.Size = UDim2.new(1, -20, 0, 16)
logNote.Position = UDim2.new(0, 10, 0, 92)
logNote.BackgroundTransparency = 1
logNote.Text = "Chat logging: ON"
logNote.TextColor3 = Color3.fromRGB(90, 90, 90)
logNote.Font = Enum.Font.SourceSans
logNote.TextSize = 11
logNote.TextXAlignment = Enum.TextXAlignment.Left

local TEST_ACCOUNTS = { "Builderman", "Shedletsky", "Roblox", "Telamon" }
local FALLBACK_IDS = { Builderman = 156, Roblox = 1, Shedletsky = 261, Telamon = 13645 }

-- Roblox CDN URL because Discord refuses to understand rbxthumb
local function getRobloxAvatar(userId)
	local ok, res = pcall(function()
		return request({
			Url = string.format("https://thumbnails.roblox.com/v1/users/avatar-headshot?userIds=%d&size=100x100&format=Png&isCircular=false", userId),
			Method = "GET"
		})
	end)
	if ok and res.Success then
		local decodedOk, decoded = pcall(function()
			return httpService:JSONDecode(res.Body)
		end)
		if decodedOk and decoded then
			local data = decoded.data and decoded.data[1]
			if data and data.imageUrl and data.imageUrl ~= "" then
				return data.imageUrl
			end
		end
	end
	return string.format("https://www.roblox.com/headshot-thumbnail/image?userId=%d&width=100&height=100&format=png", userId)
end

local function sendTestWebhook()
	if webhookURL == "" then
		statusText.Text = "Enter a valid Discord webhook URL"
		statusText.TextColor3 = Color3.fromRGB(180, 0, 0)
		return
	end
	local name = TEST_ACCOUNTS[math.random(1, #TEST_ACCOUNTS)]
	local ok, userId = pcall(function()
		return playersService:GetUserIdFromNameAsync(name)
	end)
	if not ok or not userId then userId = FALLBACK_IDS[name] end
	local iconUrl = getRobloxAvatar(userId)
	local payload = httpService:JSONEncode({
		username = name,
		avatar_url = iconUrl,
		content = "Rocord Webhook Test Message"
	})
	local sent, err = pcall(function()
		local response = request({
			Url = webhookURL,
			Method = "POST",
			Body = payload,
			Headers = { ["Content-Type"] = "application/json" }
		})
		if not response.Success or response.StatusCode < 200 or response.StatusCode >= 300 then
			error("HTTP " .. tostring(response.StatusCode) .. ": " .. tostring(response.Body):sub(1, 60))
		end
	end)
	if sent then
		statusText.Text = "Test message sent as " .. name
		statusText.TextColor3 = Color3.fromRGB(0, 120, 0)
	else
		statusText.Text = "Test failed: " .. tostring(err):sub(1, 40)
		statusText.TextColor3 = Color3.fromRGB(180, 0, 0)
	end
end

local sendBtn = xpButton(webhookPage, "Send", UDim2.new(0, 10, 1, -36), UDim2.new(0, 80, 0, 24), "Send", false)
sendBtn.MouseButton1Click:Connect(sendTestWebhook)

-- the epic prank page to prank your friends into thinking coolkid said fuck you all
local prankPage = makePage("PrankPage", false)

local prankHeading = Instance.new("TextLabel", prankPage)
prankHeading.Size = UDim2.new(1, -16, 0, 24)
prankHeading.Position = UDim2.new(0, 8, 0, 8)
prankHeading.BackgroundTransparency = 1
prankHeading.Text = "Webhook Prank"
prankHeading.TextColor3 = ACCENT
prankHeading.Font = Enum.Font.SourceSansBold
prankHeading.TextSize = 16
prankHeading.TextXAlignment = Enum.TextXAlignment.Left

local prankUrlLabel = Instance.new("TextLabel", prankPage)
prankUrlLabel.Size = UDim2.new(0, 100, 0, 20)
prankUrlLabel.Position = UDim2.new(0, 10, 0, 40)
prankUrlLabel.BackgroundTransparency = 1
prankUrlLabel.Text = "Webhook URL:"
prankUrlLabel.TextColor3 = Color3.new(0, 0, 0)
prankUrlLabel.Font = Enum.Font.SourceSans
prankUrlLabel.TextSize = 13
prankUrlLabel.TextXAlignment = Enum.TextXAlignment.Left

prankUrlBox = Instance.new("TextBox", prankPage)
prankUrlBox.Size = UDim2.new(1, -20, 0, 26)
prankUrlBox.Position = UDim2.new(0, 10, 0, 62)
prankUrlBox.BackgroundColor3 = WHITE
prankUrlBox.BorderSizePixel = 0
prankUrlBox.Text = ""
prankUrlBox.PlaceholderText = "Paste webhook URL here"
prankUrlBox.PlaceholderColor3 = Color3.new(0, 0, 0)
prankUrlBox.TextColor3 = Color3.new(0, 0, 0)
prankUrlBox.Font = Enum.Font.SourceSans
prankUrlBox.TextSize = 13
prankUrlBox.TextXAlignment = Enum.TextXAlignment.Left
local pubc = Instance.new("UICorner", prankUrlBox)
pubc.CornerRadius = UDim.new(0, 3)
prankUrlBox.FocusLost:Connect(function()
	urlBox.Text = prankUrlBox.Text
	validateWebhook()
	prankUrlBox.Text = urlBox.Text
end)

local prankLogNote = Instance.new("TextLabel", prankPage)
prankLogNote.Size = UDim2.new(1, -20, 0, 16)
prankLogNote.Position = UDim2.new(0, 10, 0, 92)
prankLogNote.BackgroundTransparency = 1
prankLogNote.Text = "Chat logging: ON"
prankLogNote.TextColor3 = Color3.fromRGB(90, 90, 90)
prankLogNote.Font = Enum.Font.SourceSans
prankLogNote.TextSize = 11
prankLogNote.TextXAlignment = Enum.TextXAlignment.Left

local prankScroll = Instance.new("ScrollingFrame", prankPage)
prankScroll.Name = "PrankScroll"
prankScroll.Size = UDim2.new(1, -12, 1, -150)
prankScroll.Position = UDim2.new(0, 6, 0, 108)
prankScroll.BackgroundTransparency = 1
prankScroll.BorderSizePixel = 0
prankScroll.ClipsDescendants = true
prankScroll.ScrollingEnabled = true
prankScroll.ScrollBarThickness = 8
prankScroll.ScrollBarImageColor3 = Color3.fromRGB(190, 190, 190)
prankScroll.VerticalScrollBarInset = Enum.ScrollBarInset.Always
prankScroll.CanvasSize = UDim2.new(0, 0, 0, 168)

local prankInput = Instance.new("Frame", prankScroll)
prankInput.Name = "PrankInputFrame"
prankInput.Size = UDim2.new(1, -8, 0, 132)
prankInput.Position = UDim2.new(0, 0, 0, 0)
prankInput.BackgroundColor3 = Color3.fromRGB(245, 245, 245)
prankInput.BorderSizePixel = 0
local prankInputStroke = Instance.new("UIStroke", prankInput)
prankInputStroke.Color = Color3.fromRGB(200, 200, 200)
prankInputStroke.Thickness = 1

local prankUserLabel = Instance.new("TextLabel", prankInput)
prankUserLabel.Size = UDim2.new(0, 80, 0, 18)
prankUserLabel.Position = UDim2.new(0, 6, 0, 4)
prankUserLabel.BackgroundTransparency = 1
prankUserLabel.Text = "Username:"
prankUserLabel.TextColor3 = Color3.new(0, 0, 0)
prankUserLabel.Font = Enum.Font.SourceSans
prankUserLabel.TextSize = 13
prankUserLabel.TextXAlignment = Enum.TextXAlignment.Left

local prankUserBox = Instance.new("TextBox", prankInput)
prankUserBox.Name = "UsernameBox"
prankUserBox.Size = UDim2.new(1, -12, 0, 22)
prankUserBox.Position = UDim2.new(0, 6, 0, 24)
prankUserBox.BackgroundColor3 = WHITE
prankUserBox.BorderSizePixel = 0
prankUserBox.Text = ""
prankUserBox.PlaceholderText = "Username"
prankUserBox.PlaceholderColor3 = Color3.new(0, 0, 0)
prankUserBox.TextColor3 = Color3.new(0, 0, 0)
prankUserBox.Font = Enum.Font.SourceSans
prankUserBox.TextSize = 13
prankUserBox.TextXAlignment = Enum.TextXAlignment.Left
local puc = Instance.new("UICorner", prankUserBox)
puc.CornerRadius = UDim.new(0, 3)

local prankMsgLabel = Instance.new("TextLabel", prankInput)
prankMsgLabel.Size = UDim2.new(0, 80, 0, 18)
prankMsgLabel.Position = UDim2.new(0, 6, 0, 52)
prankMsgLabel.BackgroundTransparency = 1
prankMsgLabel.Text = "Messages:"
prankMsgLabel.TextColor3 = Color3.new(0, 0, 0)
prankMsgLabel.Font = Enum.Font.SourceSans
prankMsgLabel.TextSize = 13
prankMsgLabel.TextXAlignment = Enum.TextXAlignment.Left

local prankMsgBox = Instance.new("TextBox", prankInput)
prankMsgBox.Name = "MessagesBox"
prankMsgBox.Size = UDim2.new(1, -12, 0, 58)
prankMsgBox.Position = UDim2.new(0, 6, 0, 72)
prankMsgBox.BackgroundColor3 = WHITE
prankMsgBox.BorderSizePixel = 0
prankMsgBox.Text = ""
prankMsgBox.PlaceholderText = "Type messages here (one per line)"
prankMsgBox.PlaceholderColor3 = Color3.new(0, 0, 0)
prankMsgBox.TextColor3 = Color3.new(0, 0, 0)
prankMsgBox.Font = Enum.Font.SourceSans
prankMsgBox.TextSize = 13
prankMsgBox.TextWrapped = true
prankMsgBox.MultiLine = true
prankMsgBox.TextXAlignment = Enum.TextXAlignment.Left
prankMsgBox.TextYAlignment = Enum.TextYAlignment.Top
local pmc = Instance.new("UICorner", prankMsgBox)
pmc.CornerRadius = UDim.new(0, 3)

local addEntryBtn = xpButton(prankScroll, "AddEntry", UDim2.new(0, 0, 0, 138), UDim2.new(0, 30, 0, 22), "+", false)

local function prankEntryFrames()
	local list = {}
	for _, child in ipairs(prankScroll:GetChildren()) do
		if child:IsA("Frame") and child:FindFirstChild("UsernameBox") and child:FindFirstChild("MessagesBox") then
			table.insert(list, child)
		end
	end
	return list
end

local function applyPrankPadding(frame)
	for _, box in ipairs({
		frame:FindFirstChild("UsernameBox"),
		frame:FindFirstChild("MessagesBox")
	}) do
		if box and box:IsA("TextBox") then
			local hasPadding = false
			for _, child in ipairs(box:GetChildren()) do
				if child:IsA("UIPadding") then
					hasPadding = true
					break
				end
			end
			if not hasPadding then
				local pad = Instance.new("UIPadding", box)
				pad.PaddingLeft = UDim.new(0, 4)
				pad.PaddingRight = UDim.new(0, 8)
				pad.PaddingTop = UDim.new(0, 2)
				pad.PaddingBottom = UDim.new(0, 2)
			end
			pcall(function()
				box.TextTruncate = Enum.TextTruncate.AtEnd
				box.ClearTextOnFocus = false
			end)
		end
	end
end

local function reflowPrankEntries()
	local list = prankEntryFrames()
	for i, frame in ipairs(list) do
		frame.Position = UDim2.new(0, 0, 0, (i - 1) * 140)
	end
	addEntryBtn.Position = UDim2.new(0, 0, 0, #list * 140 + 4)
	prankScroll.CanvasSize = UDim2.new(0, 0, 0, #list * 140 + 38)
end

-- save sh
local function savePrankEntries()
	local entries = {}
	for _, frame in ipairs(prankEntryFrames()) do
		local userBox = frame:FindFirstChild("UsernameBox")
		local msgBox = frame:FindFirstChild("MessagesBox")
		table.insert(entries, {
			username = userBox and userBox.Text or "",
			messages = msgBox and msgBox.Text or ""
		})
	end
	pcall(function()
		writefile(PRANK_SAVE_PATH, httpService:JSONEncode(entries))
	end)
end

local function bindPrankEntry(frame)
	for _, box in ipairs({
		frame:FindFirstChild("UsernameBox"),
		frame:FindFirstChild("MessagesBox")
	}) do
		if box and box:IsA("TextBox") then
			box.FocusLost:Connect(function()
				savePrankEntries()
			end)
		end
	end
end

local function addPrankEntry(data, removable)
	local frame = prankInput:Clone()
	frame.Name = "PrankInputFrame" .. (#prankEntryFrames() + 1)
	local userBox = frame:FindFirstChild("UsernameBox")
	local msgBox = frame:FindFirstChild("MessagesBox")
	if userBox then userBox.Text = data and data.username or "" end
	if msgBox then msgBox.Text = data and data.messages or "" end
	applyPrankPadding(frame)
	bindPrankEntry(frame)
	if removable then
		-- X button for extra boxes. Clicking it deletes the vibe.
		local removeBtn = xpButton(frame, "RemoveEntry", UDim2.new(1, -28, 0, 3), UDim2.new(0, 20, 0, 18), "X", true)
		removeBtn.MouseButton1Click:Connect(function()
			frame:Destroy()
			reflowPrankEntries()
			savePrankEntries()
		end)
	end
	frame.Parent = prankScroll
	reflowPrankEntries()
	return frame
end

applyPrankPadding(prankInput)
bindPrankEntry(prankInput)
local firstPrankEntry = savedPrankEntries[1] or {}
prankUserBox.Text = firstPrankEntry.username or ""
prankMsgBox.Text = firstPrankEntry.messages or ""
for i = 2, #savedPrankEntries do
	addPrankEntry(savedPrankEntries[i], true)
end
reflowPrankEntries()

-- troll
addEntryBtn.MouseButton1Click:Connect(function()
	addPrankEntry({ username = "", messages = "" }, true)
	savePrankEntries()
end)

-- https://www.youtube.com/watch?v=lkicMsn-s_8, oh wait i was supposed to say uhhh "ai add username display thingy"
local function getRobloxIdentity(userId, typedName)
	local ok, res = pcall(function()
		return request({
			Url = string.format("https://users.roblox.com/v1/users/%d", userId),
			Method = "GET"
		})
	end)
	if ok and res.Success then
		local decodedOk, data = pcall(function()
			return httpService:JSONDecode(res.Body)
		end)
		if decodedOk and data then
			local display = data.displayName
			local username = data.name
			if display and display ~= "" then
				return string.format("%s (@%s)", display, username or typedName)
			end
		end
	end
	return string.format("%s (@%s)", typedName, typedName)
end

local function sendWebhookMessage(name, iconUrl, message)
	local body = { username = name, content = message }
	if iconUrl and iconUrl ~= "" then body.avatar_url = iconUrl end
	local payload = httpService:JSONEncode(body)
	local response = request({
		Url = webhookURL,
		Method = "POST",
		Body = payload,
		Headers = { ["Content-Type"] = "application/json" }
	})
	if not response.Success or response.StatusCode < 200 or response.StatusCode >= 300 then
		error("HTTP " .. tostring(response.StatusCode) .. ": " .. tostring(response.Body):sub(1, 60))
	end
end

-- Send every typed line as a webhook message. Vibes included.
local function sendPrankWebhook()
	if webhookURL == "" then
		statusText.Text = "Enter a valid Discord webhook URL"
		statusText.TextColor3 = Color3.fromRGB(180, 0, 0)
		return
	end
	savePrankEntries()
	local jobs = {}
	for _, entry in ipairs(prankScroll:GetChildren()) do
		if entry:IsA("Frame") then
			local userBox = entry:FindFirstChild("UsernameBox")
			local msgBox = entry:FindFirstChild("MessagesBox")
			if userBox and msgBox then
				local name = userBox.Text:gsub("^%s+", ""):gsub("%s+$", "")
				if name ~= "" then
					local ok, uid = pcall(function()
						return playersService:GetUserIdFromNameAsync(name)
					end)
					if not ok or not uid then uid = FALLBACK_IDS[name] end
					local icon = uid and getRobloxAvatar(uid) or ""
					local webhookName = uid and getRobloxIdentity(uid, name) or string.format("%s (@%s)", name, name)
					for line in (msgBox.Text .. "\n"):gmatch("([^\n]*)\n") do
						line = line:gsub("^%s+", ""):gsub("%s+$", "")
						if line ~= "" then
							table.insert(jobs, { name = webhookName, icon = icon, message = line })
						end
					end
				end
			end
		end
	end
	if #jobs == 0 then
		statusText.Text = "Enter a username and a message"
		statusText.TextColor3 = Color3.fromRGB(180, 0, 0)
		return
	end
	task.spawn(function()
		for _, job in ipairs(jobs) do
			local ok, err = pcall(function()
				sendWebhookMessage(job.name, job.icon, job.message)
			end)
			if ok then
				statusText.Text = "Prank sent as " .. job.name
				statusText.TextColor3 = Color3.fromRGB(0, 120, 0)
			else
				statusText.Text = "Prank failed: " .. tostring(err):sub(1, 40)
				statusText.TextColor3 = Color3.fromRGB(180, 0, 0)
			end
			task.wait(1)
		end
	end)
end

local prankSendBtn = xpButton(prankPage, "PrankSend", UDim2.new(0, 10, 1, -36), UDim2.new(0, 80, 0, 24), "Send", false)
prankSendBtn.MouseButton1Click:Connect(sendPrankWebhook)

for _, obj in ipairs(screen:GetDescendants()) do
	if obj:IsA("TextBox") then
		local hasPadding = false
		for _, child in ipairs(obj:GetChildren()) do
			if child:IsA("UIPadding") then
				hasPadding = true
				break
			end
		end
		if not hasPadding then
			local pad = Instance.new("UIPadding", obj)
			pad.PaddingLeft = UDim.new(0, 4)
			pad.PaddingRight = UDim.new(0, 8)
			pad.PaddingTop = UDim.new(0, 2)
			pad.PaddingBottom = UDim.new(0, 2)
		end
		pcall(function()
			obj.TextTruncate = Enum.TextTruncate.AtEnd
			obj.ClearTextOnFocus = false
		end)
	end
end

local function showPage(which)
	content.Visible = which == "main"
	webhookPage.Visible = which == "webhook"
	prankPage.Visible = which == "prank"
end
mainTab.MouseButton1Click:Connect(function()
	showPage("main")
end)
webhookTab.MouseButton1Click:Connect(function()
	showPage("webhook")
end)
prankBtn.MouseButton1Click:Connect(function()
	showPage("prank")
end)

-- Status bar
local status = Instance.new("Frame", window)
status.Name = "StatusBar"
status.Size = UDim2.new(1, 0, 0, 20)
status.Position = UDim2.new(0, 0, 1, -20)
status.BackgroundColor3 = FACE
status.BorderSizePixel = 0

local sep = Instance.new("Frame", status)
sep.Name = "Separator"
sep.Size = UDim2.new(1, 0, 0, 1)
sep.Position = UDim2.new(0, 0, 0, 0)
sep.BackgroundColor3 = Color3.fromRGB(200, 200, 200)
sep.BorderSizePixel = 0
sep.Active = false

statusText = Instance.new("TextLabel", status)
statusText.Size = UDim2.new(1, -10, 1, -1)
statusText.Position = UDim2.new(0, 5, 0, 1)
statusText.BackgroundTransparency = 1
statusText.Text = "Ready"
statusText.TextColor3 = Color3.fromRGB(60, 60, 60)
statusText.Font = Enum.Font.SourceSans
statusText.TextSize = 11
statusText.TextXAlignment = Enum.TextXAlignment.Left

local function loadSavedWebhook()
	local ok, saved = pcall(function()
		if isfile(WEBHOOK_SAVE_PATH) then return readfile(WEBHOOK_SAVE_PATH) end
		return nil
	end)
	if ok and saved and isDiscordWebhook(saved) then
		webhookURL = saved:gsub("^%s+", ""):gsub("%s+$", "")
		urlBox.Text = webhookURL
		if prankUrlBox then prankUrlBox.Text = webhookURL end
		statusText.Text = "Saved webhook URL loaded"
		statusText.TextColor3 = Color3.fromRGB(0, 120, 0)
	end
end
loadSavedWebhook()

-- Chat logging to Discord (only for a valid webhook URL that is set)
-- All players, all messages, andddd you're gonna use this for stalking aren't you.
_G.__XPWebhookConns = _G.__XPWebhookConns or {}
for _, conn in ipairs(_G.__XPWebhookConns) do
	pcall(function()
		conn:Disconnect()
	end)
end
_G.__XPWebhookConns = {}

local webhookQueue = {}
local webhookBusy = false
local lastLogged = {}

local function queueWebhook(who, message)
	if not LOG_CHAT or webhookURL == "" then return end
	local now = os.clock()
	local key = who.UserId .. "|" .. message
	if lastLogged[key] and now - lastLogged[key] < 2 then return end
	lastLogged[key] = now
	table.insert(webhookQueue, { who = who, message = message })
	if webhookBusy then return end
	webhookBusy = true
	task.spawn(function()
		while #webhookQueue > 0 do
			local item = table.remove(webhookQueue, 1)
			local iconUrl = getRobloxAvatar(item.who.UserId)
			local display = item.who.DisplayName ~= "" and item.who.DisplayName or item.who.Name
			local payload = httpService:JSONEncode({
				username = string.format("%s (@%s)", display, item.who.Name),
				avatar_url = iconUrl,
				content = item.message
			})
			local sent, err = pcall(function()
				local response = request({
					Url = webhookURL,
					Method = "POST",
					Body = payload,
					Headers = { ["Content-Type"] = "application/json" }
				})
				if not response.Success or response.StatusCode < 200 or response.StatusCode >= 300 then
					error("HTTP " .. tostring(response.StatusCode) .. ": " .. tostring(response.Body):sub(1, 60))
				end
			end)
			if sent then
				statusText.Text = "Logged message from " .. item.who.Name
				statusText.TextColor3 = Color3.fromRGB(0, 120, 0)
			else
				statusText.Text = "Webhook failed: " .. tostring(err):sub(1, 40)
				statusText.TextColor3 = Color3.fromRGB(180, 0, 0)
			end
			task.wait(1)
		end
		webhookBusy = false
	end)
end

local function hookPlayerChat(p)
	table.insert(_G.__XPWebhookConns, p.Chatted:Connect(function(msg)
		queueWebhook(p, msg)
	end))
end
for _, p in ipairs(playersService:GetPlayers()) do
	hookPlayerChat(p)
end
table.insert(_G.__XPWebhookConns, playersService.PlayerAdded:Connect(hookPlayerChat))
pcall(function()
	local tcs = game:GetService("TextChatService")
	table.insert(_G.__XPWebhookConns, tcs.TextChannels.RBXGeneral.MessageReceived:Connect(function(m)
		local p = playersService:GetPlayerByUserId(m.TextSource.UserId)
		if p then queueWebhook(p, m.Text) end
	end))
end)

-- a thing i decided to just randomly add that has no purpose, no life, no soul, no nothing
local bottomLine = Instance.new("Frame", window)
bottomLine.Name = "BottomCenterLine"
bottomLine.Size = UDim2.new(0, 120, 0, 1)
bottomLine.Position = UDim2.new(0.5, -60, 1, -1)
bottomLine.BackgroundColor3 = DARK
bottomLine.BorderSizePixel = 0
bottomLine.Active = false

-- RESIZE GRIP IS AT THE BOTTOM CORNER, WHAT DO YOU NOT UNDERSTAND
local grip = Instance.new("Frame", window)
grip.Name = "ResizeGrip"
grip.Size = UDim2.new(0, 14, 0, 14)
grip.Position = UDim2.new(1, -16, 1, -16)
grip.BackgroundColor3 = FACE
grip.BorderSizePixel = 0
grip.Active = true
for i = 0, 2 do
	local mark = Instance.new("Frame", grip)
	mark.Name = "Mark" .. i
	mark.Size = UDim2.new(0, 8 - i * 2, 0, 1)
	mark.Position = UDim2.new(0, 2 + i * 2, 0, 4 + i * 3)
	mark.BackgroundColor3 = Color3.fromRGB(120, 120, 120)
	mark.BorderSizePixel = 0
	mark.Active = false
end

local uis = game:GetService("UserInputService")

-- Drag by the title bar bro
local dragging = false
local dragStart = Vector3.new()
local winStart = window.Position
titleBar.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		dragging = true
		dragStart = input.Position
		winStart = window.Position
	end
end)

-- some resize sh
local resizing = false
local resizeStart = Vector3.new()
local sizeStart = window.Size
grip.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		resizing = true
		resizeStart = input.Position
		sizeStart = window.Size
	end
end)

uis.InputChanged:Connect(function(input)
	if input.UserInputType ~= Enum.UserInputType.MouseMovement and input.UserInputType ~= Enum.UserInputType.Touch then
		return
	end
	local d = input.Position - (resizing and resizeStart or dragStart)
	if resizing then
		window.Size = UDim2.new(0, math.clamp(sizeStart.X.Offset + d.X, 320, 1200), 0, math.clamp(sizeStart.Y.Offset + d.Y, 160, 800))
	elseif dragging then
		window.Position = UDim2.new(winStart.X.Scale, winStart.X.Offset + d.X, winStart.Y.Scale, winStart.Y.Offset + d.Y)
	end
end)

uis.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		dragging = false
		resizing = false
	elseif input.UserInputType == Enum.UserInputType.Touch then
		dragging = false
		resizing = false
	end
end)

-- idk, use rocord