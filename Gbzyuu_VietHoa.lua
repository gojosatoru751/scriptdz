--[[
    gbZyuu Hub · Giao diện tiếng Việt (VI / EN)
    ---------------------------------------------------------------
    Chỉ đổi chữ hiển thị trên giao diện. Không sửa logic, không đổi gameplay,
    không gửi dữ liệu đi đâu. Bấm nút góc trái trên để chuyển VI <-> EN.
    Nếu hub đã chạy sẵn thì chỉ dịch, không nạp lại hub.
    Dùng: loadstring(game:HttpGet("<link file này>"))()
--]]

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local playerGui = Players.LocalPlayer:WaitForChild("PlayerGui")
local env = getgenv and getgenv() or _G

local CLEANUP = "gbZyuuVI_Cleanup"
if type(env[CLEANUP]) == "function" then pcall(env[CLEANUP]) end

-- =====================================================================
-- 1. TỪ ĐIỂN (khớp nguyên chuỗi)
-- =====================================================================
local dict = {
    -- Thanh bên / tab
    ["Dashboard"] = "Bảng điều khiển",
    ["Christmas"] = "Giáng Sinh",
    ["Farm"] = "Cày cuốc",
    ["Materials"] = "Nguyên liệu",
    ["Items"] = "Vật phẩm",
    ["Quests"] = "Nhiệm vụ",
    ["Crafts"] = "Chế tạo",
    ["Craft"] = "Chế tạo",
    ["Settings"] = "Cài đặt",
    ["Setting"] = "Cài đặt",
    ["Main"] = "Chính",
    ["Home"] = "Trang chủ",
    ["Miscellaneous"] = "Khác",
    ["Misc"] = "Khác",
    ["Visuals"] = "Hiển thị",
    ["Visual"] = "Hiển thị",
    ["Players"] = "Người chơi",
    ["Player"] = "Người chơi",
    ["Fruits"] = "Trái",
    ["Fruit"] = "Trái",
    ["Raids"] = "Raid",
    ["Raid"] = "Raid",
    ["Fishing"] = "Câu cá",
    ["Sea Events"] = "Sự kiện biển",
    ["Sea Event"] = "Sự kiện biển",
    ["Races"] = "Các tộc",
    ["Race"] = "Tộc",
    ["Trials"] = "Thử thách",
    ["Trial"] = "Thử thách",
    ["Stats"] = "Chỉ số",
    ["Teleport"] = "Dịch chuyển",
    ["Codes"] = "Mã code",
    ["Premium"] = "Cao cấp",
    ["Key System"] = "Hệ thống key",
    ["Discord"] = "Discord",
    ["Status"] = "Trạng thái",
    ["Account"] = "Tài khoản",
    ["Information"] = "Thông tin",
    ["Info"] = "Thông tin",
    ["Leaderboard"] = "Bảng xếp hạng",
    ["Inventory"] = "Kho đồ",
    ["Shop"] = "Cửa hàng",
    ["Store"] = "Cửa hàng",

    -- Khung chat / dòng trạng thái của hub
    ["Moving you now"] = "Đang di chuyển bạn",
    ["Nobody"] = "Không có ai",
    ["Active"] = "Hoạt động",
    ["Idle"] = "Chờ",
    ["Online"] = "Trực tuyến",
    ["Offline"] = "Ngoại tuyến",
    ["Ready"] = "Sẵn sàng",
    ["Not ready"] = "Chưa sẵn sàng",
    ["Loading..."] = "Đang tải...",
    ["Loading"] = "Đang tải",
    ["Please wait..."] = "Vui lòng chờ...",
    ["Error"] = "Lỗi",
    ["Success"] = "Thành công",
    ["Warning"] = "Cảnh báo",
    ["None"] = "Không có",
    ["Unknown"] = "Không rõ",

    -- Ô tìm kiếm / nút chung
    ["Search all..."] = "Tìm tất cả...",
    ["Search all"] = "Tìm tất cả",
    ["Search..."] = "Tìm kiếm...",
    ["Search"] = "Tìm kiếm",
    ["Close"] = "Đóng",
    ["Cancel"] = "Hủy",
    ["Confirm"] = "Xác nhận",
    ["Save"] = "Lưu",
    ["Apply"] = "Áp dụng",
    ["Reset"] = "Đặt lại",
    ["Reset All"] = "Đặt lại tất cả",
    ["Clear"] = "Xóa",
    ["Clear All"] = "Xóa tất cả",
    ["Copy"] = "Sao chép",
    ["Refresh"] = "Làm mới",
    ["Reload"] = "Tải lại",
    ["Select"] = "Chọn",
    ["Select All"] = "Chọn tất cả",
    ["Deselect All"] = "Bỏ chọn tất cả",
    ["Enabled"] = "Đã bật",
    ["Disabled"] = "Đã tắt",
    ["On"] = "Bật",
    ["Off"] = "Tắt",
    ["Yes"] = "Có",
    ["No"] = "Không",
    ["OK"] = "OK",
    ["Show"] = "Hiện",
    ["Hide"] = "Ẩn",
    ["Menu"] = "Menu",
    ["Toggle UI"] = "Ẩn/hiện giao diện",
    ["Language"] = "Ngôn ngữ",
    ["Theme"] = "Giao diện",
    ["Notifications"] = "Thông báo",
    ["Notification"] = "Thông báo",
    ["Webhook"] = "Webhook",
    ["Config"] = "Cấu hình",
    ["Save Config"] = "Lưu cấu hình",
    ["Load Config"] = "Tải cấu hình",
    ["Delete Config"] = "Xóa cấu hình",
    ["UI Scale"] = "Kích thước giao diện",
    ["Keybind"] = "Phím tắt",
    ["Toggle"] = "Bật/tắt",
    ["Slider"] = "Thanh trượt",
    ["Dropdown"] = "Danh sách",
    ["Version"] = "Phiên bản",
    ["Time left"] = "Thời gian còn lại",
    ["Cooldown"] = "Hồi chiêu",
    ["Session"] = "Phiên",
    ["This Session"] = "Phiên này",
    ["Total"] = "Tổng",
    ["Amount"] = "Số lượng",
    ["Quantity"] = "Số lượng",
    ["Price"] = "Giá",
    ["Value"] = "Giá trị",
    ["Level"] = "Cấp",
    ["Locked"] = "Đã khóa",
    ["Unlocked"] = "Đã mở khóa",
    ["In stock"] = "Còn hàng",
    ["Sold out"] = "Hết hàng",
    ["Free"] = "Miễn phí",
    ["New"] = "Mới",
    ["Claim"] = "Nhận",
    ["Claim All"] = "Nhận tất cả",
    ["Buy"] = "Mua",
    ["Sell"] = "Bán",
    ["Use"] = "Dùng",
    ["Drop"] = "Thả",
    ["Collect"] = "Nhặt",
    ["Start"] = "Bắt đầu",
    ["Stop"] = "Dừng",
    ["Pause"] = "Tạm dừng",
    ["Resume"] = "Tiếp tục",

    ["gbzyuu hub"] = "gbzyuu hub",

    -- Sự kiện Giáng sinh (đúng như menu)
    ["Christmas 2026"] = "Giáng Sinh 2026",
    ["Next free present"] = "Quà miễn phí kế tiếp",
    ["Chimneys"] = "Ống khói",
    ["Chimney"] = "Ống khói",
    ["Krampus"] = "Krampus",
    ["Gift boxes on the map"] = "Hộp quà trên bản đồ",
    ["Candy"] = "Kẹo",
    ["Stockings"] = "Tất",
    ["Stocking"] = "Tất",
    ["Ornaments"] = "Đồ trang trí",
    ["Ornament"] = "Đồ trang trí",
    ["Christmas Gacha"] = "Gacha Giáng Sinh",
    ["Gacha"] = "Gacha",
    ["Open now"] = "Đang mở",
    ["Portal open"] = "Cổng đang mở",
    ["Closed"] = "Đã đóng",
    ["Present"] = "Quà",
    ["Presents"] = "Quà",
    ["Gift"] = "Quà",
    ["Gifts"] = "Quà",
    ["Gift Box"] = "Hộp quà",
    ["Gift Boxes"] = "Hộp quà",
    ["Auto Gift Deliveries"] = "Tự động giao quà",
    ["Auto Trade Stockings"] = "Tự động đổi tất",
    ["Auto Krampus"] = "Tự động Krampus",
    ["Goes down the chimneys and does what each house asks for"] = "Chui xuống ống khói và làm theo yêu cầu của từng nhà",
    ["Gives Santa 10 stockings for 8 more deliveries when yours are done"] = "Tặng ông già Noel 10 chiếc tất để đổi thêm 8 lượt giao quà khi bạn hết lượt",
    ["Hops between chimneys and completes every house request"] = "Nhảy giữa các ống khói và hoàn thành mọi yêu cầu",
    ["Automatically trades 10 stockings for 8 extra deliveries"] = "Tự động đổi 10 chiếc tất lấy thêm 8 lượt giao quà",
    ["Collects presents from Krampus automatically"] = "Tự động nhận quà từ Krampus",
    ["Candy Farm"] = "Cày kẹo",
    ["Candy Shop"] = "Cửa hàng kẹo",
    ["Candy Cane"] = "Kẹo gậy",
    ["Candy Cane Island"] = "Đảo kẹo gậy",
    ["Festive Gacha"] = "Gacha lễ hội",
    ["Sleigh"] = "Xe trượt tuyết",
    ["Santa"] = "Ông già Noel",
    ["Elf"] = "Yêu tinh",
    ["North Pole"] = "Bắc Cực",
    ["Christmas Tree"] = "Cây thông Noel",
    ["Fireplace"] = "Lò sưởi",
    ["Reindeer"] = "Tuần lộc",
    ["Snow"] = "Tuyết",
    ["Workshop"] = "Xưởng",
    ["Delivery"] = "Lượt giao quà",
    ["Deliveries"] = "Lượt giao quà",

    -- Tự động hoá thường gặp
    ["Auto Farm"] = "Tự động cày",
    ["Auto Farm Level"] = "Tự động cày cấp",
    ["Auto Farm Chest"] = "Tự động cày rương",
    ["Auto Farm Chests"] = "Tự động cày rương",
    ["Auto Farm Boss"] = "Tự động cày boss",
    ["Auto Farm Material"] = "Tự động cày nguyên liệu",
    ["Auto Farm Nearest"] = "Tự động cày quái gần nhất",
    ["Auto Mastery"] = "Tự động luyện mastery",
    ["Auto Sword"] = "Tự động luyện kiếm",
    ["Auto Gun"] = "Tự động luyện súng",
    ["Auto Melee"] = "Tự động luyện cận chiến",
    ["Auto Haki"] = "Tự động luyện Haki",
    ["Auto Quest"] = "Tự động làm nhiệm vụ",
    ["Auto Accept Quest"] = "Tự động nhận nhiệm vụ",
    ["Auto Buy"] = "Tự động mua",
    ["Auto Sell"] = "Tự động bán",
    ["Auto Store"] = "Tự động cất",
    ["Auto Collect"] = "Tự động nhặt",
    ["Auto Collect Fruit"] = "Tự động nhặt trái",
    ["Auto Drop Fruit"] = "Tự động thả trái",
    ["Auto Random Fruit"] = "Tự động quay trái",
    ["Auto Store Fruit"] = "Tự động cất trái",
    ["Auto Use"] = "Tự động dùng",
    ["Auto Fish"] = "Tự động câu cá",
    ["Auto Fishing"] = "Tự động câu cá",
    ["Auto Raid"] = "Tự động raid",
    ["Auto Start Raid"] = "Tự động bắt đầu raid",
    ["Auto Awakening"] = "Tự động thức tỉnh",
    ["Auto Join"] = "Tự động vào",
    ["Auto Rejoin"] = "Tự động vào lại",
    ["Auto Hop"] = "Tự động đổi server",
    ["Auto Pull Lever"] = "Tự động kéo cần gạt",
    ["Auto Complete Trial"] = "Tự động hoàn thành thử thách",
    ["Auto Race"] = "Tự động luyện tộc",
    ["Auto Train V4"] = "Tự động luyện V4",
    ["Auto Upgrade"] = "Tự động nâng cấp",
    ["Auto Click"] = "Tự động bấm",
    ["Auto Roll"] = "Tự động quay",
    ["Roll Once"] = "Quay một lần",
    ["Server Hop"] = "Đổi máy chủ",
    ["Join Server"] = "Vào server",
    ["Rejoin"] = "Vào lại",
    ["Hop"] = "Đổi server",
    ["Fast Attack"] = "Đánh nhanh",
    ["Fast Farm"] = "Cày nhanh",
    ["Kill Aura"] = "Aura sát thương",
    ["Bring Mobs"] = "Gom quái",
    ["Bring Chests"] = "Gom rương",
    ["Bring Chest"] = "Gom rương",
    ["No Clip"] = "Xuyên vật thể",
    ["Noclip"] = "Xuyên vật thể",
    ["Walk Speed"] = "Tốc độ chạy",
    ["Jump Power"] = "Lực nhảy",
    ["Infinite Jump"] = "Nhảy vô hạn",
    ["Anti AFK"] = "Chống AFK",
    ["Anti Kick"] = "Chống kick",
    ["Anti Ban"] = "Chống ban",
    ["ESP"] = "ESP",
    ["Stats ESP"] = "ESP chỉ số",
    ["Player ESP"] = "ESP người chơi",
    ["Fruit ESP"] = "ESP trái",
    ["Chest ESP"] = "ESP rương",
    ["Distance"] = "Khoảng cách",
    ["Tracer"] = "Đường nối",
    ["Highlight"] = "Làm nổi bật",
    ["Select Weapon"] = "Chọn vũ khí",
    ["Select Mob"] = "Chọn quái",
    ["Select Boss"] = "Chọn boss",
    ["Select Item"] = "Chọn vật phẩm",
    ["Select Island"] = "Chọn đảo",
    ["Select Fruit"] = "Chọn trái",
    ["Select NPC"] = "Chọn NPC",
    ["Select Fishing Rod"] = "Chọn cần câu",
    ["Select Bait"] = "Chọn mồi câu",
    ["Weapon"] = "Vũ khí",
    ["Mob"] = "Quái",
    ["Boss"] = "Boss",
    ["Chest"] = "Rương",
    ["Island"] = "Đảo",
    ["Quest"] = "Nhiệm vụ",

    -- Blox Fruits
    ["Blox Fruit"] = "Trái Blox",
    ["Devil Fruit"] = "Trái ác quỷ",
    ["Beli"] = "Beli",
    ["Fragments"] = "Mảnh",
    ["Fragment"] = "Mảnh",
    ["Mastery"] = "Mastery",
    ["Haki"] = "Haki",
    ["Observation"] = "Quan sát",
    ["Armament"] = "Vũ trang",
    ["Conqueror"] = "Bá vương",
    ["Buso"] = "Buso",
    ["Kenbun"] = "Kenbun",
    ["Haoshoku"] = "Haoshoku",
    ["Sea Beast"] = "Quái biển",
    ["Great Tree"] = "Đại thụ",
    ["Hydra Island"] = "Đảo Hydra",
    ["Castle on the Sea"] = "Lâu đài trên biển",
    ["Port Town"] = "Thị trấn cảng",
    ["Upper Town"] = "Thượng thành",
    ["Middle Town"] = "Trung thành",
    ["Green Zone"] = "Vùng xanh",
    ["Kingdom of Rose"] = "Vương quốc Hoa Hồng",
    ["Cursed Ship"] = "Tàu bị nguyền",
    ["Haunted Ship"] = "Tàu ma",
    ["Kitsune Island"] = "Đảo Kitsune",
    ["Mirage Island"] = "Đảo ảo ảnh",
    ["Prehistoric Island"] = "Đảo tiền sử",
    ["Volcano"] = "Núi lửa",
    ["Dojo"] = "Võ đường",
    ["Trial"] = "Thử thách",
    ["Race V4"] = "Tộc V4",
    ["Full Moon"] = "Trăng tròn",
    ["Frozen Dimension"] = "Không gian băng giá",
    ["Water Fight"] = "Đấu nước",
    ["Kitsune"] = "Kitsune",
}

-- =====================================================================
-- 2. CỤM TỪ (khớp bên trong câu dài) — phải là chữ thường
-- =====================================================================
local phrases = {
    { "gives santa 10 stockings for 8 more deliveries when yours are done", "tặng ông già Noel 10 chiếc tất để đổi thêm 8 lượt giao quà khi bạn hết lượt" },
    { "goes down the chimneys and does what each house asks for", "chui xuống ống khói và làm theo yêu cầu của từng nhà" },
    { "hops between chimneys and completes every house request", "nhảy giữa các ống khói và hoàn thành mọi yêu cầu" },
    { "automatically trades 10 stockings for 8 extra deliveries", "tự động đổi 10 chiếc tất lấy thêm 8 lượt giao quà" },
    { "collects presents from krampus automatically", "tự động nhận quà từ Krampus" },
    { "gift boxes on the map", "hộp quà trên bản đồ" },
    { "christmas gacha", "Gacha Giáng Sinh" },
    { "next free present", "quà miễn phí kế tiếp" },
    { "auto gift deliveries", "tự động giao quà" },
    { "auto trade stockings", "tự động đổi tất" },
    { "left, new ones in", "còn lại, lượt mới sau" },
    { "new ones in", "lượt mới sau" },
    { "moving you now", "đang di chuyển bạn" },
    { "candy cane island", "đảo kẹo gậy" },
    { "candy cane", "kẹo gậy" },
    { "gift boxes", "hộp quà" },
    { "free fruit drop", "trái miễn phí" },
    { "stockings", "tất" },
    { "stocking", "tất" },
    { "chimneys", "ống khói" },
    { "chimney", "ống khói" },
    { "ornaments", "đồ trang trí" },
    { "presents", "quà" },
    { "deliveries", "lượt giao quà" },
    { "delivery", "lượt giao quà" },
    { "candy", "kẹo" },
    { "boxes", "hộp" },
    { "wins", "lần thắng" },
    { "rolls", "lượt quay" },
    { "singles", "lượt đơn" },
}

-- =====================================================================
-- 3. MẪU CÂU CÓ SỐ (thời gian, số lượng)
-- =====================================================================
local patterns = {
    { "^(%d+) left, new ones in (.+)$", "còn lại %1, lượt mới sau %2" },
    { "^(%d+) boxes, (%d+) deliveries, (%d+) Krampus wins, (%d+) rolls$", "%1 hộp, %2 lượt giao quà, %3 lần thắng Krampus, %4 lượt quay" },
    { "^Active: ?(%d+)$", "Hoạt động: %1" },
    { "^Lv%.? ?(%d+)$", "Cấp %1" },
    { "^Level ?(%d+)$", "Cấp %1" },
    { "(%d+)m (%d+)s", "%1 phút %2 giây" },
    { "(%d+)h (%d+)m", "%1 giờ %2 phút" },
    { "(%d+)m(%f[%W])", "%1 phút" },
    { "(%d+)s(%f[%W])", "%1 giây" },
    { "(%d+)h(%f[%W])", "%1 giờ" },
    { "(%d+)d(%f[%W])", "%1 ngày" },
}

-- =====================================================================
-- 4. BỘ DỊCH
-- =====================================================================
table.sort(phrases, function(a, b) return #a[1] > #b[1] end)

local lowerDict = {}
for k, v in pairs(dict) do lowerDict[string.lower(k)] = v end

local function isWordChar(c)
    if c == "" then return false end
    return c:match("[%w_]") ~= nil
end

local function ireplace(s, from, to)
    local lowerS = string.lower(s)
    local parts, lastEnd, start, hit = nil, 0, 1, false
    while true do
        local i, j = string.find(lowerS, from, start, true)
        if not i then break end
        local before = ""
        local after = ""
        if i > 1 then before = string.sub(s, i - 1, i - 1) end
        if j < #s then after = string.sub(s, j + 1, j + 1) end
        if not isWordChar(before) and not isWordChar(after) then
            parts = parts or {}
            table.insert(parts, string.sub(s, lastEnd + 1, i - 1))
            table.insert(parts, to)
            lastEnd = j
            start = j + 1
            hit = true
        else
            start = i + 1
        end
    end
    if not hit then return nil end
    table.insert(parts, string.sub(s, lastEnd + 1))
    return table.concat(parts)
end

local cache, cacheCount = {}, 0
local missing = {}

local function translate(s)
    if type(s) ~= "string" or s == "" then return s end

    local cached = cache[s]
    if cached ~= nil then return cached end

    local out = dict[s]
    if out == nil then out = lowerDict[string.lower(s)] end

    if out == nil then
        out = s
        if string.find(s, "%a") then
            for i = 1, #patterns do
                out = string.gsub(out, patterns[i][1], patterns[i][2])
            end
            if not string.find(out, "<") then
                local edited, replacedAny = out, false
                for i = 1, #phrases do
                    local replaced = ireplace(edited, phrases[i][1], phrases[i][2])
                    if replaced then
                        edited = replaced
                        replacedAny = true
                    end
                end
                -- câu gốc mở đầu bằng chữ hoa thì bản dịch cũng vậy
                if replacedAny and string.match(s, "^%u") then
                    local first = string.sub(edited, 1, 1)
                    if string.match(first, "^%l") then
                        edited = string.upper(first) .. string.sub(edited, 2)
                    end
                end
                out = edited
            end
        else
            out = string.gsub(out, "(%d+)m ?(%d+)s", "%1 phút %2 giây")
            out = string.gsub(out, "(%d+)h ?(%d+)m", "%1 giờ %2 phút")
            out = string.gsub(out, "(%d+)m(%f[%W])", "%1 phút")
            out = string.gsub(out, "(%d+)s(%f[%W])", "%1 giây")
            out = string.gsub(out, "(%d+)h(%f[%W])", "%1 giờ")
        end
        if out == s and #missing < 800 then missing[s] = true end
    end

    if cacheCount >= 2500 then
        table.clear(cache)
        cacheCount = 0
    end
    cache[s] = out
    cacheCount = cacheCount + 1
    return out
end

-- =====================================================================
-- 5. THEO DÕI GIAO DIỆN
-- =====================================================================
local active, vietnamese = true, true
local tracked, targets, connections, pending = {}, {}, {}, {}
local gui

local function connect(signal, fn)
    local c = signal:Connect(fn)
    table.insert(connections, c)
    return c
end

local function isTextObject(o)
    return o:IsA("TextLabel") or o:IsA("TextButton") or o:IsA("TextBox")
end

local function apply(o, r)
    if not active or not o.Parent then return end
    local want = vietnamese and translate(r.original) or r.original
    if r.field == "PlaceholderText" then
        if o.PlaceholderText ~= want then
            r.writing = true
            pcall(function() o.PlaceholderText = want end)
            r.writing = false
        end
        return
    end
    if o.Text ~= want then
        r.writing = true
        pcall(function() o.Text = want end)
        r.writing = false
    end
end

local function untrack(o)
    local r = tracked[o]
    if not r then return end
    if r.connection then r.connection:Disconnect() end
    tracked[o] = nil
end

local function track(o)
    if not active or tracked[o] or not isTextObject(o) then return end
    if gui and (o == gui or o:IsDescendantOf(gui)) then return end

    if o:IsA("TextBox") then
        if o.PlaceholderText == "" then return end
        local r = { original = o.PlaceholderText, field = "PlaceholderText" }
        tracked[o] = r
        r.connection = o:GetPropertyChangedSignal("PlaceholderText"):Connect(function()
            if not active or r.writing then return end
            local expected = vietnamese and translate(r.original) or r.original
            if o.PlaceholderText == expected then return end
            r.original = o.PlaceholderText
            apply(o, r)
        end)
        apply(o, r)
        return
    end

    local r = { original = o.Text, field = "Text" }
    tracked[o] = r
    r.connection = o:GetPropertyChangedSignal("Text"):Connect(function()
        if not active or r.writing then return end
        local expected = vietnamese and translate(r.original) or r.original
        if o.Text == expected then return end
        r.original = o.Text
        apply(o, r)
    end)
    apply(o, r)
end

-- Cụm nhận diện hub (để không dịch bừa giao diện khác của game)
local hubish = {
    ["auto"] = true, ["auto farm"] = true, ["auto farm level"] = true, ["esp"] = true,
    ["quest"] = true, ["quests"] = true, ["farm"] = true, ["items"] = true,
    ["materials"] = true, ["crafts"] = true, ["dashboard"] = true, ["settings"] = true,
    ["christmas"] = true, ["sea event"] = true, ["toggle"] = true, ["config"] = true,
    ["hub"] = true, ["script"] = true, ["premium"] = true, ["key system"] = true,
}

local keyish = {}
for k in pairs(dict) do keyish[k] = true; keyish[string.lower(k)] = true end
for i = 1, #phrases do keyish[phrases[i][1]] = true end

local skipNames = {
    ["RobloxGui"] = true, ["Chat"] = true, ["PlayerList"] = true,
    ["TopbarApp"] = true, ["TouchGui"] = true, ["ControlFrame"] = true,
    ["TouchControlFrame"] = true, ["EmotesMenu"] = true,
}

local function attach(root)
    if not active or targets[root] then return end
    targets[root] = true
    connect(root.DescendantAdded, function(o)
        if isTextObject(o) then track(o) end
    end)
    connect(root.DescendantRemoving, untrack)
    for _, o in ipairs(root:GetDescendants()) do
        if isTextObject(o) then track(o) end
    end
end

local function inspect(root)
    if not active or not root.Parent or targets[root] or root == gui then return end
    if skipNames[root.Name] then return end

    local hits, hubHit, seen = 0, false, {}
    for _, o in ipairs(root:GetDescendants()) do
        if isTextObject(o) then
            local t
            if o:IsA("TextBox") then t = o.PlaceholderText else t = o.Text end
            if t and t ~= "" then
                local low = string.lower(t)
                if keyish[t] or keyish[low] then
                    if not seen[low] then
                        seen[low] = true
                        hits = hits + 1
                    end
                    if hubish[low] then hubHit = true end
                elseif string.find(low, "gbzyuu", 1, true) or string.find(low, "yielding", 1, true) then
                    hubHit = true
                end
            end
        end
    end

    if hubHit or hits >= 4 then attach(root) end
end

local function schedule(root)
    if not root or root == gui or targets[root] or pending[root] then return end
    pending[root] = true
    task.delay(0.3, function()
        pending[root] = nil
        pcall(inspect, root)
    end)
end

local function observe(o)
    if o == gui then return end
    local root
    if o:IsA("ScreenGui") then root = o else root = o:FindFirstAncestorWhichIsA("ScreenGui") end
    if root then schedule(root) end
end

-- =====================================================================
-- 6. NÚT VI / EN
-- =====================================================================
local function corner(parent, radius)
    local c = Instance.new("UICorner", parent)
    c.CornerRadius = UDim.new(0, radius)
    return c
end

gui = Instance.new("ScreenGui")
gui.Name = "gbZyuuLanguageSwitch"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = false
gui.DisplayOrder = 1000
gui.Parent = playerGui

local shell = Instance.new("Frame", gui)
shell.Name = "LanguagePill"
shell.Position = UDim2.fromOffset(10, 8)
shell.Size = UDim2.fromOffset(118, 32)
shell.BackgroundColor3 = Color3.fromRGB(19, 23, 34)
shell.BorderSizePixel = 0
corner(shell, 16)

local stroke = Instance.new("UIStroke", shell)
stroke.Thickness = 1.2
stroke.Color = Color3.fromRGB(120, 132, 255)
stroke.Transparency = 0.25

local badge = Instance.new("Frame", shell)
badge.Position = UDim2.fromOffset(4, 4)
badge.Size = UDim2.fromOffset(27, 24)
badge.BorderSizePixel = 0
badge.BackgroundColor3 = Color3.fromRGB(99, 102, 241)
corner(badge, 12)

local code = Instance.new("TextLabel", badge)
code.Size = UDim2.fromScale(1, 1)
code.BackgroundTransparency = 1
code.Font = Enum.Font.GothamBold
code.TextSize = 12
code.TextColor3 = Color3.new(1, 1, 1)
code.Text = "VI"

local label = Instance.new("TextLabel", shell)
label.Position = UDim2.fromOffset(36, 0)
label.Size = UDim2.new(1, -52, 1, 0)
label.BackgroundTransparency = 1
label.Text = "Tiếng Việt"
label.TextColor3 = Color3.fromRGB(245, 246, 255)
label.TextSize = 12
label.Font = Enum.Font.GothamBold
label.TextXAlignment = Enum.TextXAlignment.Left

local arrow = Instance.new("TextLabel", shell)
arrow.Position = UDim2.new(1, -16, 0, 0)
arrow.Size = UDim2.fromOffset(12, 32)
arrow.BackgroundTransparency = 1
arrow.Text = "↔"
arrow.TextSize = 12
arrow.TextColor3 = Color3.fromRGB(180, 190, 220)
arrow.Font = Enum.Font.GothamBold

local button = Instance.new("TextButton", shell)
button.Name = "ToggleLanguage"
button.Size = UDim2.fromScale(1, 1)
button.BackgroundTransparency = 1
button.Text = ""
button.AutoButtonColor = false
button.ZIndex = 5

local scale = Instance.new("UIScale", shell)
local running = {}
local revision = 0

local function animate(o, d, properties, style)
    local t = TweenService:Create(o, TweenInfo.new(d, style or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), properties)
    table.insert(running, t)
    t:Play()
    return t
end

local function cancelAnimations()
    for _, t in ipairs(running) do t:Cancel() end
    table.clear(running)
end

local function switch()
    if not active then return end
    vietnamese = not vietnamese
    revision = revision + 1
    local current = revision
    cancelAnimations()
    scale.Scale = 0.94
    animate(scale, 0.3, { Scale = 1 }, Enum.EasingStyle.Back)
    animate(badge, 0.22, { BackgroundColor3 = vietnamese and Color3.fromRGB(99, 102, 241) or Color3.fromRGB(13, 148, 136) })
    animate(stroke, 0.22, { Color = vietnamese and Color3.fromRGB(120, 132, 255) or Color3.fromRGB(65, 210, 187) })
    animate(label, 0.08, { TextTransparency = 1 })
    animate(code, 0.08, { TextTransparency = 1 })
    task.delay(0.08, function()
        if not active or current ~= revision then return end
        label.Text = vietnamese and "Tiếng Việt" or "English"
        code.Text = vietnamese and "VI" or "EN"
        animate(label, 0.19, { TextTransparency = 0 })
        animate(code, 0.19, { TextTransparency = 0 })
    end)
    for o, r in pairs(tracked) do
        apply(o, r)
    end
end

connect(button.Activated, switch)

-- =====================================================================
-- 7. GẮN VÀO MỌI GIAO DIỆN
-- =====================================================================
local roots = { playerGui }
local function addRoot(root)
    if typeof(root) ~= "Instance" then return end
    for _, old in ipairs(roots) do
        if old == root then return end
    end
    table.insert(roots, root)
end
pcall(function() addRoot(game:GetService("CoreGui")) end)
if type(gethui) == "function" then pcall(function() addRoot(gethui()) end) end

for _, root in ipairs(roots) do
    pcall(function()
        connect(root.DescendantAdded, observe)
        connect(root.ChildAdded, observe)
        for _, o in ipairs(root:GetDescendants()) do
            if o:IsA("ScreenGui") then schedule(o) end
        end
    end)
end

-- dọn dẹp: gỡ hết, trả chữ gốc
env[CLEANUP] = function()
    active = false
    cancelAnimations()
    for _, c in ipairs(connections) do pcall(function() c:Disconnect() end) end
    for o, r in pairs(tracked) do
        if r.connection then pcall(function() r.connection:Disconnect() end) end
        pcall(function()
            if not o.Parent then return end
            if r.field == "PlaceholderText" then
                o.PlaceholderText = r.original
            else
                o.Text = r.original
            end
        end)
    end
    table.clear(tracked)
    table.clear(targets)
    if gui then pcall(function() gui:Destroy() end) end
    env[CLEANUP] = nil
end

-- xuất danh sách chữ chưa dịch (gõ trong executor) để bổ sung từ điển
env.gbZyuuVI_missing = function()
    local list = {}
    for s in pairs(missing) do table.insert(list, s) end
    table.sort(list)
    if type(setclipboard) == "function" then
        pcall(setclipboard, table.concat(list, "\n"))
    end
    warn("=== gbZyuu VI: chưa dịch (" .. #list .. ") ===")
    for i = 1, math.min(#list, 300) do warn(list[i]) end
    warn("=== hết ===")
    return list
end

env.gbZyuuVI_toggle = switch

-- =====================================================================
-- 8. NẠP HUB (nếu chưa chạy)
-- =====================================================================
local function hubRunning()
    local ok, found = pcall(function()
        for _, root in ipairs(roots) do
            for _, o in ipairs(root:GetDescendants()) do
                if o:IsA("TextLabel") then
                    local t = o.Text
                    if t and string.find(string.lower(t), "gbzyuu", 1, true) then
                        return true
                    end
                end
            end
        end
        return false
    end)
    return ok and found
end

if not hubRunning() then
    local ok, err = pcall(function()
        loadstring(game:HttpGet("https://gbzyuu.pages.dev/loader"))()
    end)
    if not ok then
        warn("gbZyuu loader: " .. tostring(err))
    end
end
