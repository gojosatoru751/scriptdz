--[[
=====================================================================
  RealKid Hub - BẢN NOKEY v2  (sửa lỗi vào game là bị văng / không hiện menu)
=====================================================================
  Cách dùng:
    1. Vào game, đứng ở sảnh, đợi game load xong hẳn
    2. Dán TOÀN BỘ file này vào executor rồi Execute
    3. Ô trạng thái nhỏ ở góc trái trên sẽ báo đang làm gì
       -> nếu có lỗi, nó hiện luôn dòng lỗi màu đỏ (chụp lại gửi mình)
=====================================================================
  Thay đổi so với bản v1:
    - BỎ SẠCH hook mạng (HttpGet / request / syn.request...)
      => đây là thứ dễ làm executor chết giữa lúc script tự tải dữ liệu
    - Đợi game load xong (nhân vật xuất hiện) rồi mới chạy hub
    - Chạy hub trên luồng riêng, không chặn luồng chính
    - Báo lỗi ra màn hình thay vì im lặng
=====================================================================
]]

-- ============ 0. Tiện ích ============
local function log(msg)
	pcall(warn, "[RealKid] " .. tostring(msg))
end

local globalWait = wait
local globalSpawn = spawn

local function wait(t)
	if type(task) == "table" and task.wait then
		task.wait(t)
	elseif type(globalWait) == "function" then
		globalWait(t)
	else
		pcall(coroutine.yield)
	end
end

local function spawn(fn, ...)
	if type(task) == "table" and task.spawn then
		return task.spawn(fn, ...)
	elseif type(globalSpawn) == "function" then
		return globalSpawn(fn, ...)
	end
	local co = coroutine.create(fn)
	local ok, err = coroutine.resume(co, ...)
	if not ok then
		log(err)
	end
	return co
end

local statusGui, statusLabel

local function setStatus(text, isError)
	log(text)
	if statusLabel then
		pcall(function()
			statusLabel.Text = "RealKid: " .. tostring(text)
			statusLabel.TextColor3 = isError and Color3.fromRGB(255, 90, 90) or Color3.fromRGB(255, 255, 255)
		end)
	end
end

local function makeStatusUi()
	pcall(function()
		local Players = game:GetService("Players")
		local lp = Players.LocalPlayer
		if not lp then
			return
		end

		local parent
		local okh, hui = pcall(function()
			return gethui and gethui()
		end)
		if okh and hui then
			parent = hui
		end
		if not parent then
			local oks, cg = pcall(function()
				return game:GetService("CoreGui")
			end)
			if oks and cg then
				parent = cg
			end
		end
		if not parent then
			parent = lp:WaitForChild("PlayerGui", 10)
		end
		if not parent then
			return
		end

		local sg = Instance.new("ScreenGui")
		sg.Name = "RealKidNoKeyStatus"
		sg.ResetOnSpawn = false
		sg.IgnoreGuiInset = true
		sg.DisplayOrder = 999

		local lbl = Instance.new("TextLabel")
		lbl.Size = UDim2.new(0, 360, 0, 30)
		lbl.Position = UDim2.new(0, 10, 0, 10)
		lbl.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
		lbl.BackgroundTransparency = 0.2
		lbl.BorderSizePixel = 0
		lbl.TextColor3 = Color3.fromRGB(255, 255, 255)
		lbl.TextSize = 14
		lbl.Font = Enum.Font.GothamMedium
		lbl.TextXAlignment = Enum.TextXAlignment.Left
		lbl.TextWrapped = false
		lbl.Text = "RealKid: đang khởi động"
		lbl.Parent = sg

		local pad = Instance.new("UIPadding")
		pad.PaddingLeft = UDim.new(0, 8)
		pad.Parent = lbl

		local corner = Instance.new("UICorner")
		corner.CornerRadius = UDim.new(0, 6)
		corner.Parent = lbl

		sg.Parent = parent
		statusGui, statusLabel = sg, lbl
	end)
end

local function killStatusUi()
	if statusGui then
		pcall(function()
			statusGui:Destroy()
		end)
		statusGui, statusLabel = nil, nil
	end
end

-- ============ 1. Cắm sẵn biến key (bản gốc vốn không có key system) ============
pcall(function()
	local g = getgenv()
	g.Key = g.Key or ""
	g.key = g.Key
	g.KeyValid = true
	g.Whitelisted = true
	g.__RealKidNoKey = true
end)

-- ============ 2. Đợi game load xong ============
local function waitForGame(maxSeconds)
	local t0 = os.clock()
	while os.clock() - t0 < maxSeconds do
		local ok = pcall(function()
			return game:IsLoaded()
		end)
		local lp
		pcall(function()
			lp = game:GetService("Players").LocalPlayer
		end)
		if ok and lp then
			local char
			pcall(function()
				char = lp.Character
			end)
			if char then
				local hrp
				pcall(function()
					hrp = char:FindFirstChild("HumanoidRootPart")
				end)
				if hrp then
					return true
				end
			end
		end
		wait(0.4)
	end
	return false
end

-- ============ 3. Chọn nhánh script theo game ============
local function pickBranch()
	local placeId, gameId
	pcall(function()
		placeId = game.PlaceId
		gameId = game.GameId
	end)

	if placeId == 107778070777162 or placeId == 80978566387592 then
		return "RealKidEgg.lua", "Egg"
	elseif gameId == 10200395747 then
		return "GaG2.lua", "Grow a Garden 2"
	end
	return "BloxFruits.lua", "Blox Fruits / mặc định"
end

-- ============ 4. Tải script ============
local BASES = {
	"https://cdnrealkidhub.pages.dev/",
	"https://raw.githubusercontent.com/realkidhub/Games/refs/heads/main/",
}

local function looksLikeLua(body)
	if type(body) ~= "string" or #body < 1000 then
		return false
	end
	local head = string.sub(body, 1, 200)
	if string.find(head, "<!DOCTYPE", 1, true) or string.find(head, "<html", 1, true) then
		return false
	end
	if string.find(head, "404: Not Found", 1, true) then
		return false
	end
	return true
end

local function fetch(url)
	local ok, body = pcall(function()
		return game:HttpGet(url)
	end)
	if ok and looksLikeLua(body) then
		return body
	end
	return nil
end

local function loadHub()
	local fileName, gameLabel = pickBranch()
	setStatus("game: " .. gameLabel .. " | đang tải " .. fileName)

	local src
	for _, base in ipairs(BASES) do
		src = fetch(base .. fileName)
		if src then
			break
		end
	end

	-- nhánh phụ chết (GaG2 hay 404) -> quay về BloxFruits cho có menu
	if not src and fileName ~= "BloxFruits.lua" then
		for _, base in ipairs(BASES) do
			src = fetch(base .. "BloxFruits.lua")
			if src then
				fileName = "BloxFruits.lua (dự phòng)"
				break
			end
		end
	end

	if not src then
		setStatus("không tải được script. Kiểm tra mạng rồi chạy lại.", true)
		return
	end

	setStatus("đã tải " .. string.format("%.1f", #src / 1048576) .. "MB, đang chạy hub...")

	local loader = loadstring or load
	local chunk, err = loader(src, "RealKid_" .. fileName)
	if not chunk then
		setStatus("lỗi cú pháp khi nạp: " .. tostring(err), true)
		return
	end

	spawn(function()
		local okRun, runErr = pcall(chunk)
		if not okRun then
			setStatus("hub báo lỗi: " .. tostring(runErr), true)
			return
		end
		setStatus("hub đã chạy ✅")
		wait(4)
		killStatusUi()
	end)
end

-- ============ 5. Chạy ============
makeStatusUi()

spawn(function()
	setStatus("đang đợi game load xong...")
	local loaded = waitForGame(45)
	if not loaded then
		setStatus("game chưa load xong sau 45s, thử chạy luôn...")
	end
	wait(2) -- cho UI của game ổn định, tránh chạy đúng lúc đang load bản đồ
	loadHub()
end)
