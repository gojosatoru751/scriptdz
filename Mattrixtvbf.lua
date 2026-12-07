-- Lớp đè tiếng Việt cho Matrix Hub (tối ưu nhẹ, không vòng lặp quét nặng)
pcall(function()
	local Players = game:GetService("Players")
	local CoreGui = game:GetService("CoreGui")
	local player = Players.LocalPlayer

	local dict = {
		["Info And Status"] = "Thông Tin Và Trạng Thái", ["Farming"] = "Cày Cuốc", ["Setting"] = "Cài Đặt", ["Settings"] = "Cài Đặt",
		["Fishing"] = "Câu Cá", ["Quest And Item"] = "Nhiệm Vụ Và Vật Phẩm", ["Halloween Event"] = "Sự Kiện Halloween",
		["Sea Event"] = "Sự Kiện Biển", ["Mirage And Race"] = "Đảo Ảo Ảnh Và Tộc", ["Volcano Event"] = "Sự Kiện Núi Lửa",
		["Stats And Esp"] = "Chỉ Số Và ESP", ["Fruit And Raid"] = "Trái Ác Quỷ Và Raid", ["Local Player"] = "Người Chơi",
		["Teleport"] = "Dịch Chuyển", ["Shopping"] = "Cửa Hàng", ["Shop"] = "Cửa Hàng", ["Server Webhook"] = "Webhook Máy Chủ",
		["Miscellaneous"] = "Khác", ["Home"] = "Trang Chủ", ["Server Hop"] = "Đổi Server",

		-- Info And Status
		["Status Server"] = "Trạng Thái Máy Chủ", ["Discord Community"] = "Cộng Đồng Discord",
		["Copy link discord community"] = "Sao chép link cộng đồng Discord", ["Game Time"] = "Thời Gian Chơi",
		["Mirage Island"] = "Đảo Ảo Ảnh", ["Kitsune Island"] = "Đảo Kitsune", ["Prehistoric Island"] = "Đảo Tiền Sử",
		["Frozen Dimension"] = "Chiều Không Gian Băng", ["Full Moon"] = "Trăng Tròn", ["Legendary Sword"] = "Kiếm Huyền Thoại",
		["Cake Prince"] = "Cake Prince", ["Bone"] = "Xương", ["You Have"] = "Bạn Đang Có", ["Status"] = "Trạng Thái",

		-- Farming
		["General"] = "Chung", ["Select Weapon"] = "Chọn Vũ Khí", ["UI Scale"] = "Tỉ Lệ Giao Diện",
		["Auto Farm Level"] = "Tự Động Cày Cấp", ["Auto Farm Nearest"] = "Tự Động Đánh Quái Gần Nhất",
		["Auto Factory Raid"] = "Tự Động Đánh Nhà Máy", ["Auto Pirate Raid"] = "Tự Động Đánh Hải Tặc",
		["Auto Farm Ectoplasm"] = "Tự Động Cày Ectoplasm", ["Chest"] = "Rương", ["Auto Farm Chest"] = "Tự Động Nhặt Rương",
		["Auto Chest Bypass"] = "Tự Động Nhặt Rương Bypass", ["Stop Farm for FOD & Chalice"] = "Dừng Cày Khi Có FOD & Chén Thánh",
		["Berry"] = "Quả Berry", ["Auto Farm Berry"] = "Tự Động Thu Thập Berry", ["Auto Farm Berry + Hop"] = "Tự Động Thu Thập Berry Và Đổi Server",
		["Farm Mob"] = "Cày Quái", ["Select Mob"] = "Chọn Quái", ["Auto Farm Mob"] = "Tự Động Đánh Quái", ["Auto Kill Mob"] = "Tự Động Đánh Quái",
		["Farm Island"] = "Cày Theo Đảo", ["Select Island"] = "Chọn Đảo", ["Auto Farm Island"] = "Tự Động Cày Đảo", ["Auto Farm All Island"] = "Tự Động Cày Toàn Đảo",
		["Elite Hunter"] = "Thợ Săn Elite", ["Auto Farm Elite"] = "Tự Động Săn Elite", ["Auto Farm Elite Hunter"] = "Tự Động Săn Elite Hunter", ["Auto Farm Elite + Hop"] = "Tự Động Săn Elite Và Đổi Server",
		["Auto Farm Rip Indra"] = "Tự Động Đánh Rip Indra", ["Auto Attack Rip Indra"] = "Tự Động Đánh Rip Indra", ["Auto Unlocked Haki"] = "Tự Động Mở Khóa Haki",
		["Cake Princes"] = "Cake Princes", ["Auto Farm Cake Prince"] = "Tự Động Đánh Cake Prince", ["Accept Quests"] = "Tự Động Nhận Nhiệm Vụ",
		["Auto Summon Cake Prince"] = "Tự Động Triệu Hồi Cake Prince", ["Auto Farm Dough King"] = "Tự Động Đánh Dough King",
		["Auto Farm Dough King Fully"] = "Tự Động Đánh Dough King Đầy Đủ", ["Auto Farm Dough King + Hop"] = "Tự Động Đánh Dough King + Đổi Server",
		["Bones"] = "Xương", ["Auto Farm Bone"] = "Tự Động Cày Xương", ["Auto Random Bones"] = "Tự Động Quay Xương",
		["Auto Soul Reaper"] = "Tự Động Đánh Soul Reaper", ["Auto Try Luck Gravestone"] = "Tự Động Thử Vận May Bia Mộ", ["Auto Pray Gravestone"] = "Tự Động Cầu Nguyện Bia Mộ",
		["Boss Spawn"] = "Boss Xuất Hiện", ["Check Status Eyes"] = "Kiểm Tra Trạng Thái Mắt",
		["Auto Farm Tyrant of the Skies"] = "Tự Động Đánh Tyrant of the Skies", ["Auto Summon Tyrant of the Skies"] = "Tự Động Triệu Hồi Tyrant of the Skies",
		["Boss"] = "Boss", ["Select Boss"] = "Chọn Boss", ["Auto Farm Boss"] = "Tự Động Đánh Boss", ["Auto Farm All Boss"] = "Tự Động Đánh Tất Cả Boss",
		["Material"] = "Nguyên Liệu", ["Select Material"] = "Chọn Nguyên Liệu", ["Auto Farm Material"] = "Tự Động Cày Nguyên Liệu",
		["Mastery"] = "Thông Thạo", ["Choose Island"] = "Chọn Đảo", ["NPC Health % Switch to..."] = "% Máu NPC Chuyển Sang...",
		["Select Skills"] = "Chọn Kỹ Năng", ["Select which skills to..."] = "Chọn các kỹ năng để...",
		["Auto Mastery Fruits"] = "Tự Động Thông Thạo Trái", ["Auto Mastery Gun"] = "Tự Động Thông Thạo Súng", ["Killed"] = "Đã Hạ",

		-- Setting
		["Fast Attack"] = "Đánh Nhanh", ["Bring Mobs"] = "Gom Quái", ["Auto Hop Server with time"] = "Tự Động Đổi Server Theo Giờ",
		["Hop Delay (Minutes)"] = "Thời Gian Đổi Server (Phút)", ["Auto Set Spawn Point"] = "Tự Động Đặt Điểm Hồi Sinh",
		["Auto Turn on Buso"] = "Tự Động Bật Haki Vũ Trang", ["Auto Haki Observation"] = "Tự Động Haki Quan Sát",
		["Auto Turn on Race V3"] = "Tự Động Bật Tộc V3", ["Auto Turn on Race V4"] = "Tự Động Bật Tộc V4",
		["Auto Turn on Spin"] = "Tự Động Bật Xoay", ["Safe Mode"] = "Chế Độ An Toàn",
		["Remove Hit VFX"] = "Tắt Hiệu Ứng Đòn Đánh", ["Remove Death & Respawn VFX"] = "Tắt Hiệu Ứng Chết Và Hồi Sinh",

		-- Fishing
		["Select Fishing Rod"] = "Chọn Cần Câu", ["Select Bait"] = "Chọn Mồi Câu", ["Auto Buy Bait"] = "Tự Động Mua Mồi Câu",
		["Auto Fishing"] = "Tự Động Câu Cá", ["Auto Sell Fish"] = "Tự Động Bán Cá", ["Auto Quest Fishing"] = "Tự Động Nhiệm Vụ Câu Cá",
		["Auto Complete Quest"] = "Tự Động Hoàn Thành Nhiệm Vụ", ["Auto Spam Skill Z"] = "Tự Động Dùng Chiêu Z",

		-- Quest And Item
		["Auto Quest Sea 2"] = "Tự Động Nhiệm Vụ Biển 2", ["Auto Quest Sea 3"] = "Tự Động Nhiệm Vụ Biển 3",
		["Skull Guitar Quests"] = "Nhiệm Vụ Skull Guitar", ["Quest Number"] = "Số Nhiệm Vụ",
		["Auto Skull Guitar"] = "Tự Động Lấy Skull Guitar", ["Auto Farm Material Skull Guitar"] = "Tự Động Cày Nguyên Liệu Skull Guitar",
		["Auto Tushita Sword"] = "Tự Động Lấy Kiếm Tushita", ["Auto Yama Sword"] = "Tự Động Lấy Kiếm Yama",
		["Number Cursed Dual Katana quests"] = "Số nhiệm vụ Cursed Dual Katana", ["Quest Numbers"] = "Số Nhiệm Vụ",
		["Auto Get CDK Last Quest"] = "Tự Động Nhận Nhiệm Vụ Cuối CDK", ["Auto Yama CDK"] = "Tự Động Yama CDK", ["Auto Tushita CDK"] = "Tự Động Tushita CDK",
		["Buy Legendary Sword"] = "Mua Kiếm Huyền Thoại", ["Buy True Triple Katana Sword"] = "Mua Kiếm True Triple Katana",
		["Tween to Legendary Sword Dealer"] = "Bay Đến Người Bán Kiếm Huyền Thoại",
		["Auto Rengoku Sword"] = "Tự Động Lấy Kiếm Rengoku", ["Auto Key Rengoku"] = "Tự Động Lấy Chìa Khóa Rengoku",
		["Sword"] = "Kiếm", ["Auto Pole V1"] = "Tự Động Lấy Pole V1", ["Auto Pole V2"] = "Tự Động Lấy Pole V2",
		["Auto Saw Sword"] = "Tự Động Lấy Saw Sword", ["Auto Saber Sword"] = "Tự Động Lấy Saber Sword", ["Auto Warden Sword"] = "Tự Động Lấy Warden Sword",
		["Accessories"] = "Phụ Kiện", ["Auto Usoap's Hat"] = "Tự Động Lấy Mũ Usopp", ["Auto Marine Coat"] = "Tự Động Lấy Áo Choàng Hải Quân",
		["Auto Swan Coat"] = "Tự Động Lấy Áo Choàng Swan", ["Auto Swan Glasses"] = "Tự Động Lấy Kính Swan", ["Auto Lei Accessory"] = "Tự Động Lấy Phụ Kiện Lei",

		-- Server Hop
		["Server Hop (Random)"] = "Đổi Server (Ngẫu Nhiên)", ["Hops to a random server with space"] = "Đổi sang một server ngẫu nhiên còn chỗ",
		["Stop Hop"] = "Dừng Đổi Server", ["Rejoin Server"] = "Vào Lại Server", ["Hop Delay (s)"] = "Độ Trễ Đổi Server (giây)",
		["Max Players In Target Server"] = "Số Người Chơi Tối Đa Ở Server Đích", ["Auto Hop"] = "Tự Động Đổi Server",
		["Auto Server Hop"] = "Tự Động Đổi Server", ["Hops again every interval while on"] = "Tự động đổi server sau mỗi chu kỳ khi bật",
		["Auto Hop Interval (s)"] = "Chu Kỳ Tự Động Đổi Server (giây)", ["Boss Hop"] = "Đổi Server Săn Boss",
		["Check Boss In This Server"] = "Kiểm Tra Boss Trong Server Này", ["Hop Until Boss Found"] = "Đổi Server Cho Đến Khi Thấy Boss",
		["Keeps hopping and stops when the selected..."] = "Tiếp tục đổi server và dừng khi thấy mục đã chọn...",
		["Join By Job ID"] = "Vào Theo Job ID", ["Paste Job ID"] = "Dán Job ID", ["Teleport To Job ID"] = "Dịch Chuyển Đến Job ID",
		["Hop Finder"] = "Tìm Server Theo Mục Tiêu", ["Hop Target"] = "Mục Tiêu Đổi Server",

		-- Sea Event & Volcano & Mirage & Race
		["Remove Lighting Effect"] = "Xóa Hiệu Ứng Ánh Sáng", ["Ship Speed Modifier"] = "Chỉnh Tốc Độ Thuyền", ["Ship Speed"] = "Tốc Độ Thuyền",
		["Auto Press W"] = "Tự Động Nhấn W", ["No Clip Ship"] = "Thuyền Xuyên Vật Thể", ["Select Boats"] = "Chọn Thuyền", ["Buy Boats"] = "Mua Thuyền",
		["Select Sea Level"] = "Chọn Cấp Độ Biển", ["Auto Sail Boat"] = "Tự Động Lái Thuyền", ["Sea Event Entity"] = "Sinh Vật Biển",
		["Auto Shark"] = "Tự Động Đánh Cá Mập", ["Auto Piranha"] = "Tự Động Đánh Cá Piranha", ["Auto Terror Shark"] = "Tự Động Đánh Cá Mập Khủng Bố",
		["Sea Event Crafting"] = "Chế Tạo Vật Phẩm Biển", ["Craft SharkTooth"] = "Chế Tạo Răng Cá Mập", ["Craft TerrorJaw"] = "Chế Tạo Hàm Cá Mập Khủng Bố",
		["Craft SharkAnchor"] = "Chế Tạo Mỏ Neo Cá Mập", ["Craft LeviathanCrown"] = "Chế Tạo Vương Miện Leviathan",
		["Dojo"] = "Võ Đường", ["Teleport To Dragon Dojo"] = "Dịch Chuyển Đến Võ Đường Rồng", ["Auto Dojo Trainer"] = "Tự Động Luyện Võ Đường",
		["Auto Dragon Hunter"] = "Tự Động Săn Rồng", ["Volcano Crafting"] = "Chế Tạo Núi Lửa", ["Craft Dragonheart"] = "Chế Tạo Tim Rồng",
		["Craft Dragonstorm"] = "Chế Tạo Bão Rồng", ["Craft Dino Hood"] = "Chế Tạo Mũ Khủng Long", ["Craft T-Rex Skull"] = "Chế Tạo Sọ T-Rex",
		["Tween To Upgrade Droco Trial"] = "Bay Đến Nơi Nâng Cấp Draco", ["Auto Draco V1"] = "Tự Động Draco V1", ["Auto Draco V2"] = "Tự Động Draco V2",
		["Auto Draco V3"] = "Tự Động Draco V3", ["Auto Relic Draco Trial"] = "Tự Động Thử Thách Thánh Tích Draco", ["Auto Train Droco v4"] = "Tự Động Luyện Draco V4",
		["Tween to Droco Trials"] = "Bay Đến Thử Thách Draco", ["Swap Drago Race"] = "Đổi Tộc Draco", ["Upgrade Dragon Talon With Uzoth"] = "Nâng Cấp Dragon Talon Với Uzoth",
		["FullMoon Status"] = "Trạng Thái Trăng Tròn", ["Mirage Island Status"] = "Trạng Thái Đảo Ảo Ảnh",
		["Auto Find Mirage Island"] = "Tự Động Tìm Đảo Ảo Ảnh", ["Esp Mirage Island"] = "ESP Đảo Ảo Ảnh",
		["Auto Tween To Mirage Island"] = "Tự Động Bay Đến Đảo Ảo Ảnh", ["Auto Tween To Highest Point"] = "Tự Động Bay Đến Điểm Cao Nhất",
		["Auto Collect Gear"] = "Tự Động Nhặt Bánh Răng", ["Change Transparency can see"] = "Điều Chỉnh Độ Trong Suốt",
		["Auto Tween Advanced Fruit Dealer"] = "Tự Động Đến Người Bán Trái Cao Cấp", ["Auto Collect Mirage Chest"] = "Tự Động Nhặt Rương Ảo Ảnh",
		["Races V2 And V3"] = "Tộc V2 Và V3", ["Auto Upgrade Mink"] = "Tự Động Nâng Tộc Thỏ", ["Auto Upgrade Human"] = "Tự Động Nâng Tộc Người",
		["Auto Upgrade Angel"] = "Tự Động Nâng Tộc Thiên Thần", ["Auto Upgrade FishMan"] = "Tự Động Nâng Tộc Người Cá",

		-- Stats & ESP
		["Stats Value"] = "Giá Trị Nâng Chỉ Số", ["Auto Melee"] = "Tự Động Nâng Melee", ["Auto Swords"] = "Tự Động Nâng Kiếm",
		["Auto Gun"] = "Tự Động Nâng Súng", ["Auto Blox Fruit"] = "Tự Động Nâng Trái Ác Quỷ", ["Auto Defense"] = "Tự Động Nâng Phòng Thủ",
		["Esp Berry"] = "ESP Quả Berry", ["Esp Player"] = "ESP Người Chơi", ["Esp Chest"] = "ESP Rương", ["Esp Fruit"] = "ESP Trái Ác Quỷ",
		["Esp Island"] = "ESP Đảo", ["Esp Flower"] = "ESP Hoa", ["Esp Legendary Sword"] = "ESP Kiếm Huyền Thoại",
		["Esp Haki Color"] = "ESP Màu Haki", ["Esp Gear"] = "ESP Bánh Răng", ["Esp Sea Event Island"] = "ESP Đảo Sự Kiện Biển",

		-- Fruit & Raid
		["Stock Fruit"] = "Trái Đang Có Trong Shop", ["Advance Fruit Stock"] = "Shop Trái Cao Cấp", ["Normal Fruit Stock"] = "Shop Trái Thường",
		["Error while retrieving data."] = "Lỗi khi lấy dữ liệu.", ["Auto Random Fruit"] = "Tự Động Quay Trái", ["Auto Drop Fruit"] = "Tự Động Thả Trái",
		["Auto Store Fruit"] = "Tự Động Cất Trái", ["Auto Tween to Fruit"] = "Tự Động Bay Đến Trái", ["Auto Collect Fruit"] = "Tự Động Nhặt Trái",
		["Select Fruit Shop"] = "Chọn Trái Trong Cửa Hàng", ["Auto Buy Fruit Shop"] = "Tự Động Mua Trái",
		["Select Chip"] = "Chọn Chip", ["Auto Select Raid Chip"] = "Tự Động Chọn Chip Raid", ["Get Fruit in Inventory Below 1M"] = "Lấy Trái Trong Kho Dưới 1M",
		["Auto Buy Chip"] = "Tự Động Mua Chip", ["Auto Buy Chip Fruit"] = "Tự Động Mua Chip Bằng Trái", ["Auto Start Raid"] = "Tự Động Bắt Đầu Raid",
		["Auto Raid + Next Island"] = "Tự Động Raid + Sang Đảo Tiếp", ["Kill Aura (Island 4 & 5)"] = "Hào Quang Tiêu Diệt (Đảo 4 & 5)",
		["Auto Awakening"] = "Tự Động Thức Tỉnh", ["Teleport To Lab"] = "Dịch Chuyển Đến Phòng Lab",
		["Buy Chip Law"] = "Mua Chip Law", ["Start Law"] = "Bắt Đầu Law", ["Auto Buy Microchip Law"] = "Tự Động Mua Chip Law",
		["Auto Start Law"] = "Tự Động Bắt Đầu Law", ["Auto Kill Law"] = "Tự Động Đánh Law",
		["Dungeon"] = "Hầm Ngục", ["Auto Dungeon"] = "Tự Động Hầm Ngục",
		["TP Exit (1)"] = "Dịch Chuyển Lối Ra (1)", ["TP Exit (2)"] = "Dịch Chuyển Lối Ra (2)", ["TP Exit (3)"] = "Dịch Chuyển Lối Ra (3)", ["TP Exit (4)"] = "Dịch Chuyển Lối Ra (4)",

		-- Local Player & Teleport
		["Combat"] = "Chiến Đấu", ["All Players On Server"] = "Tất Cả Người Chơi Trong Server", ["All Players"] = "Tất Cả Người Chơi",
		["Aimbot Status"] = "Trạng Thái Aimbot", ["Select Players"] = "Chọn Người Chơi", ["Teleport To Select Players"] = "Dịch Chuyển Đến Người Đã Chọn",
		["Spectate Select Players"] = "Quan Sát Người Đã Chọn", ["Select Aim Method"] = "Chọn Kiểu Ngắm", ["Aimbot Method Skills"] = "Ngắm Kỹ Năng Aimbot",
		["Aimbot Camera Closet Players"] = "Camera Ngắm Người Chơi Gần Nhất", ["Local Player Setting"] = "Cài Đặt Người Chơi",
		["Quest Player"] = "Nhiệm Vụ Người Chơi", ["Get player quest"] = "Nhận nhiệm vụ người chơi",
		["Auto Get Player Quest"] = "Tự Động Nhận Nhiệm Vụ Người Chơi", ["Auto Kill Player Quest"] = "Tự Động Hạ Nhiệm Vụ Người Chơi",
		["Auto Enable PvP"] = "Tự Động Bật PvP", ["Auto Safe Mode"] = "Tự Động Chế Độ An Toàn",
		["Sea"] = "Biển", ["Travel Sea 1"] = "Đến Biển 1", ["Travel Sea 2"] = "Đến Biển 2", ["Travel Sea 3"] = "Đến Biển 3",
		["Island"] = "Đảo", ["Auto Teleport"] = "Tự Động Dịch Chuyển", ["Select NPC"] = "Chọn NPC", ["Tween to NPC"] = "Bay Đến NPC",
		["Portal"] = "Cổng Dịch Chuyển", ["Select Portal"] = "Chọn Cổng", ["Teleport Portal"] = "Dịch Chuyển Cổng",
	}

	local lowerDict = {}
	for k, v in pairs(dict) do
		lowerDict[string.lower(k)] = v
	end

	local function lookup(k)
		if dict[k] then return dict[k] end
		local clean = k:gsub("%s+", " "):gsub("^%s+", ""):gsub("%s+$", "")
		return dict[clean] or lowerDict[string.lower(clean)]
	end

	local function tr(s)
		if type(s) ~= "string" or #s < 2 or s:match("^[%d%s%p]+$") then return s end
		local ex = lookup(s)
		if ex then return ex end
		local lead, rest = s:match("^(.-)(%s*:%s*.+)$")
		if lead then
			local tLead = lookup(lead)
			if tLead then return tLead .. rest end
		end
		return s
	end

	local function isText(x)
		return x:IsA("TextLabel") or x:IsA("TextButton") or x:IsA("TextBox")
	end

	local hooked = setmetatable({}, { __mode = "k" })
	local function apply(x)
		if not x or not x.Parent then return end
		local cur = x.Text
		local nxt = tr(cur)
		if nxt ~= cur then x.Text = nxt end
	end

	local function watch(x)
		if not isText(x) or hooked[x] then return end
		hooked[x] = true
		apply(x)
		x:GetPropertyChangedSignal("Text"):Connect(function()
			apply(x)
		end)
	end

	local roots = { CoreGui }
	if gethui then
		local ok, hui = pcall(gethui)
		if ok and hui and hui ~= CoreGui then table.insert(roots, hui) end
	end
	if player then
		local pg = player:FindFirstChild("PlayerGui") or player:WaitForChild("PlayerGui", 5)
		if pg then table.insert(roots, pg) end
	end

	for _, root in ipairs(roots) do
		for _, d in ipairs(root:GetDescendants()) do
			if isText(d) then watch(d) end
		end
		root.DescendantAdded:Connect(function(d)
			if isText(d) then watch(d) end
		end)
	end
end)

loadstring(game:HttpGet("https://flowauth.net/v1/loaders/matrixhubbfhub.lua"))()
