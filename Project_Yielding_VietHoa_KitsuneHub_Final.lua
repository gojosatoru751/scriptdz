-- Project Yielding | Vietnamese / English UI localization
-- UI only. Does not modify gameplay logic. Remote loader is not audited.
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local playerGui = Players.LocalPlayer:WaitForChild("PlayerGui")
local env = getgenv and getgenv() or _G
local CLEANUP = "YieldingLanguageCleanup"
if type(env[CLEANUP]) == "function" then pcall(env[CLEANUP]) end
-- Optional: set this to the exact ScreenGui name if auto-detection misses it.
local TARGET_GUI_NAME = ""
local roots = {playerGui}
local function addRoot(root)
    if typeof(root) ~= "Instance" then return end
    for _, old in ipairs(roots) do if old == root then return end end
    table.insert(roots, root)
end
pcall(function() addRoot(game:GetService("CoreGui")) end)
if type(gethui) == "function" then pcall(function() addRoot(gethui()) end) end
local dict = {
['Info And Status']='Thông tin và trạng thái', ['Farming']='Cày cuốc', ['Setting']='Cài đặt', ['Fishing']='Câu cá', ['Quest And Item']='Nhiệm vụ và vật phẩm', ['Sea Event']='Sự kiện biển', ['Volcano Event']='Sự kiện núi lửa', ['Mirage And Race']='Đảo bí ẩn và tộc', ['Stats And Esp']='Chỉ số và ESP', ['Fruit And Raid']='Trái ác quỷ và Raid', ['Local Player']='Nhân vật', ['Teleport']='Dịch chuyển', ['Shopping']='Cửa hàng', ['Miscellaneous']='Khác', ['Dojo']='Võ đường', ['Droco Trial']='Thử thách Draco', ['Volcano Crafting']='Chế tạo núi lửa', ['Prehistoric Island']='Đảo tiền sử', ['Mirage Island']='Đảo bí ẩn', ['FullMoon Status']='Trạng thái trăng tròn', ['Races V2 And V3']='Tộc V2 và V3', ['Trial Race V4']='Thử thách tộc V4', ['Stats']='Chỉ số', ['Stats Value']='Số điểm cộng', ['Fruit']='Trái ác quỷ', ['Stock Fruit']='Trái đang bán', ['Advance Fruit Stock']='Kho trái nâng cao', ['Normal Fruit Stock']='Kho trái thường', ['Error while retrieving data.']='Lỗi khi lấy dữ liệu.', ['Raid']='Đột kích', ['Dungeon']='Hầm ngục', ['Combat']='Chiến đấu', ['Quest Player']='Nhiệm vụ người chơi', ['Local Player Setting']='Cài đặt nhân vật', ['Sea']='Biển', ['Island']='Đảo', ['Portal']='Cổng', ['Shop']='Cửa hàng', ['Fighting Style']='Võ thuật', ['Accessories']='Phụ kiện', ['Weapon']='Vũ khí', ['Fragment']='Mảnh vỡ', ['Server']='Máy chủ', ['GUI']='Giao diện', ['Boost FPS']='Tăng FPS', ['Other']='Khác', ['ChangeBusoStage']='Đổi cấp Haki vũ trang', ['Turn on Time']='Bật thời gian đã chọn', ['Turn on increase Boats']='Bật tăng tốc thuyền', ['Turn on Low CPU']='Giảm tải CPU', ['Turn on Fast Mode']='Bật chế độ nhanh', ['Turn on RTX Mode']='Bật chế độ RTX', ['Turn on Full Bright']='Bật sáng tối đa', ['Remove Sky Fog']='Xóa sương mù', ['Rain Fruits (Client)']='Mưa trái ác quỷ (hiển thị cục bộ)', ['Set Pirate Team']='Chọn phe hải tặc', ['Set Marine Team']='Chọn phe hải quân', ['Unlock All Portals']='Mở tất cả cổng', ['Select Haki States']='Chọn cấp Haki', ['Turn on Walk on Water']='Bật đi trên nước', ['Turn on Ice Walk']='Bật đi trên băng', ['Disable Leader Board GUI']='Ẩn bảng xếp hạng', ['Redeem All Codes']='Nhập tất cả code', ['Rejoin Server']='Vào lại máy chủ', ['Hop Server']='Đổi máy chủ', ['Hop to Lowest Players']='Đổi sang máy chủ ít người nhất', ['Hop to Lowest Pings Server']='Đổi sang máy chủ ping thấp nhất', ['Input Job Id']='Nhập Job ID', ['Copy Job ID']='Sao chép Job ID', ['Open Awakenings Expert']='Mở chuyên gia thức tỉnh', ['Open Title Selection']='Mở chọn danh hiệu', ['Dash No Cooldown']='Lướt không hồi chiêu', ['Enable Fly']='Bật bay', ['Speed Fly Mode']='Tốc độ bay', ['Ignore Same Teams']='Bỏ qua cùng phe', ['Accept Allies']='Chấp nhận đồng minh', ['Get Fruit In Inventory Below 1M']='Lấy trái dưới 1 triệu trong kho', ['Kill Aura']='Tự diệt quái xung quanh', ['Change Transparency can see']='Điều chỉnh độ trong suốt để dễ nhìn', ['Swap Drago Race']='Đổi tộc Draco', ['Look Moon + Auto V3']='Nhìn trăng và tự bật V3', ['Talk With Stone']='Nói chuyện với phiến đá', ['All Players On Server']='Tất cả người chơi trong máy chủ', ['Aimbot Status']='Trạng thái tự ngắm', ['Aimbot Method Skills']='Tự ngắm kỹ năng', ['Aimbot Camera Closet Players']='Tự ngắm người gần camera', ['Instance Energy [ INF ]']='Năng lượng vô hạn', ['Instance Soru [ INF ]']='Soru vô hạn', ['Instance Mink V3 [ INF ]']='Mink V3 vô hạn', ['Instance Observation Range [ INF ]']='Tầm quan sát vô hạn',

    -- Christmas Event (VoidHub) exact UI labels
    ['Events']='Sự kiện', ['Christmas']='Giáng Sinh',
    ['Candy Farm']='Cày Kẹo', ['Candy Farm (chimneys + gift boxes)']='Cày Kẹo (ống khói + hộp quà)',
    ['Krampus & Presents']='Krampus và Quà Tặng', ['Auto Krampus']='Tự động Krampus',
    ['Claim Free Presents']='Nhận Quà Miễn Phí', ['Present']='Quà Tặng',
    ['Open It And Store The Fruit']='Mở Quà Và Cất Trái',
    ['Reset If Fruit Storage Is Full']='Đặt Lại Khi Kho Trái Đầy',
    ['Pick Up Candy Spills']='Nhặt Kẹo Rơi', ['Your Loot']='Vật Phẩm Nhận Được',
    ['Candy']='Kẹo', ['Stockings']='Tất Giáng Sinh', ['Ornaments']='Đồ Trang Trí',
    ['This Session: 0 boxes, 0 deliveries, 0 Krampus wins, 0 rolls']='Phiên này: 0 hộp quà, 0 lần giao quà, 0 lần thắng Krampus, 0 lượt quay',
    ['Free Fruit Drop: in']='Trái Miễn Phí Xuất Hiện Sau',
    ['Step By Step']='Từng Bước', ['Chimney Deliveries']='Giao Quà Qua Ống Khói',
    ['Gift Boxes']='Hộp Quà', ['Trade Stockings For Deliveries']='Đổi Tất Lấy Lượt Giao Quà',
    ['Stockings To Keep (Krampus needs 10)']='Số Tất Giữ Lại (Krampus cần 10)',
    ['Deliveries:']='Lượt Giao Quà:', ['left, new ones in']='còn lại, lượt mới sau',
    ['Candy Shop']='Cửa Hàng Kẹo', ['Item']='Vật Phẩm',
    ['2x EXP (15 mins.)']='x2 EXP (15 phút)',
    ['Auto Buy']='Tự Động Mua', ['Candy To Keep']='Số Kẹo Giữ Lại',
    ['Festive Gacha (250 Candy)']='Gacha Lễ Hội (250 Kẹo)',
    ['Auto Roll']='Tự Động Quay', ['Roll Once']='Quay Một Lần',
    ['Sleigh To North Pole']='Xe Trượt Tuyết Đến Bắc Cực',
    ['Go To Santa']='Đến Chỗ Ông Già Noel', ['Go To Tree Elf']='Đến Chỗ Tiên Cây',
    ['Sea Lairs']='Hang Ổ Biển', ['Mirage & Race']='Mirage và Tộc',
    ['Search controls']='Tìm kiếm chức năng',

    -- Kitsune Hub sections and controls shown in the supplied screenshots
    ['KITSUNE HUB']='KITSUNE HUB', ['Control center']='Trung tâm điều khiển',
    ['Dungeon Lair']='Hang Ổ', ['Upgrade Race']='Nâng Cấp Tộc',
    ['Get and Upgrade Items']='Nhận và Nâng Cấp Vật Phẩm', ['ESP']='ESP', ['PVP']='PVP',
    ['About']='Thông tin', ['Hold and Select Skill']='Giữ và Chọn Kỹ Năng',
    ['Farming']='Cày Cuốc', ['Stack Farming']='Cày Chồng', ['Farming Other']='Cày Cuốc Khác',
    ['Christmas Event']='Sự Kiện Giáng Sinh', ['Hop']='Đổi Máy Chủ',
    ['Fruit and Raid, Dungeon']='Trái Ác Quỷ, Raid và Hầm Ngục',
    ['Status']='Trạng Thái', ['Timer']='Bộ Đếm Thời Gian', ['Server Timer']='Thời Gian Máy Chủ',
    ['Next Time Spawn Fist of Darkness or God\'s Chalice']='Thời Gian Xuất Hiện Nắm Đấm Bóng Tối hoặc Chén Thánh',
    ['Elite Hunter']='Thợ Săn Tinh Anh', ['Tyrant Eyes']='Mắt Bạo Chúa',
    ['Cake Prince']='Hoàng Tử Bánh', ['Leviathan']='Leviathan',
    ['Mirage Island']='Đảo Bí Ẩn', ['Prehistoric Island']='Đảo Tiền Sử',
    ['Frozen Dimension']='Không Gian Băng Giá', ['Moon Phase']='Pha Mặt Trăng',
    ['Bad Moon']='Trăng Xấu', ['Ancient One']='Cổ Nhân',
    ['Server']='Máy Chủ', ['Open Gui Server Browser (Low...']='Mở Giao Diện Tìm Máy Chủ (Ít Người...)',
    ['PlaceId']='ID Địa Điểm', ['Input JobId']='Nhập JobId',
    ['Type here']='Nhập tại đây', ['Spam Join']='Vào Máy Chủ Liên Tục',
    ['Join JobId']='Vào Máy Chủ Bằng JobId', ['Copy JobId']='Sao Chép JobId',
    ['Hop Server']='Đổi Máy Chủ', ['Search...']='Tìm kiếm...',
    ['Select Method...']='Chọn Phương Thức...', ['Level Farm']='Cày Cấp Độ',
    ['Farm Bones']='Cày Xương', ['Farm Katakuri']='Cày Katakuri',
    ['Farm Tyrant of the Skies']='Cày Bạo Chúa Bầu Trời', ['Aura Farm']='Cày Aura',
    ['Distance Farm Aura']='Khoảng Cách Cày Aura', ['Ignore Attack Katakuri']='Bỏ Qua Đòn Đánh Katakuri',
    ['Mastery Farm']='Cày Thông Thạo', ['Health %']='Phần Trăm Máu',
    ['Farm Mastery']='Cày Thông Thạo', ['Farming Material']='Cày Nguyên Liệu',
    ['Select Material']='Chọn Nguyên Liệu', ['Farm Material']='Tự Động Cày Nguyên Liệu',
    ['Boat Crew | Idle']='Đội Thuyền | Đang Chờ', ['Select Boat']='Chọn Thuyền',
    ['Beast Hunter']='Thợ Săn Quái Thú', ['Guardian']='Hộ Vệ', ['Lantern']='Đèn Lồng',
    ['Sleigh']='Xe Trượt Tuyết', ['Brigade']='Brigade', ['GrandBrigade']='GrandBrigade',
    ['Select Account...']='Chọn Tài Khoản...', ['Refresh']='Làm Mới',
    ['Account Buy Boat']='Tài Khoản Mua Thuyền',
    ['Account Helper Sea Dungeon...']='Tài Khoản Hỗ Trợ Hầm Ngục Biển...',
    ['Auto Dodge Skill Boss']='Tự Động Né Kỹ Năng Boss',
    ['Auto Sea Dungeon Skills']='Tự Động Tìm Đảo và Đánh Đảo trong Hầm Ngục Biển',
    ['Race Draco']='Tộc Draco', ['Race Normal']='Tộc Thường', ['Race V4']='Tộc V4',
    ['Auto Upgrade Race V2-V3 Draco']='Tự Động Nâng Cấp Tộc Draco V2-V3',
    ['Auto Upgrade Race V2-V3']='Tự Động Nâng Cấp Tộc V2-V3',
    ['Draco: You Are Done Your Race.']='Draco: Bạn Đã Hoàn Thành Tộc.',
    ['Auto Trial Draco']='Tự Động Thử Thách Draco', ['Fully Trial Draco']='Hoàn Thành Toàn Bộ Thử Thách Draco',
    ['Auto Get Fully Cyborg']='Tự Động Nhận Cyborg Hoàn Chỉnh',
    ['Auto Get Cyborg Hop Collect Chest']='Đổi Máy Chủ và Nhặt Rương để Nhận Cyborg',
    ['Auto Get Cyborg']='Tự Động Nhận Cyborg', ['Hop Server Find Boss Cursed...']='Đổi Máy Chủ Tìm Boss Bị Nguyền...',
    ['Auto Get Ghoul']='Tự Động Nhận Ghoul', ['Ignore Craft Volcanic Magnet [...]']='Bỏ Qua Chế Tạo Nam Châm Núi Lửa [...]',
    ['Auto Buy Gear Draco']='Tự Động Mua Bánh Răng Draco',
    ['Auto Finish Train Draco Quest']='Tự Động Hoàn Thành Nhiệm Vụ Huấn Luyện Draco',
    ['Select Zone']='Chọn Khu Vực', ['Zone 1']='Khu Vực 1', ['Zone 2']='Khu Vực 2',
    ['Zone 3']='Khu Vực 3', ['Zone 4']='Khu Vực 4', ['Zone 5']='Khu Vực 5', ['Zone 6']='Khu Vực 6',
    ['Select Sea Events']='Chọn Sự Kiện Biển', ['Only Farm Ship Brigade']='Chỉ Cày Tàu Brigade',
    ['Piranha']='Cá Piranha', ['SeaBeast']='Quái Thú Biển', ['Shark']='Cá Mập',
    ['Ship']='Tàu', ['Terrorshark']='Cá Mập Kinh Hoàng', ['Select Weapons...']='Chọn Vũ Khí...',
    ['Select Friend']='Chọn Bạn Bè', ['Refresh Player']='Làm Mới Danh Sách Người Chơi',
    ['Auto Sea Event With Friend']='Tự Động Tham Gia Sự Kiện Biển Cùng Bạn',
    ['Auto Repair Ur Ship']='Tự Động Sửa Thuyền', ['Auto Sea Event']='Tự Động Sự Kiện Biển',
    ['Auto Find Mirage']='Tự Động Tìm Đảo Bí Ẩn', ['Kitsune Event']='Sự Kiện Kitsune',
    ['Teleport To Kitsune Island']='Dịch Chuyển Đến Đảo Kitsune',
    ['Hop Server [ Next Night or Near...']='Đổi Máy Chủ [Đêm Tiếp Theo hoặc Gần... ',
    ['Auto Spawn Kitsune Island']='Tự Động Làm Xuất Hiện Đảo Kitsune',
    ['Auto Summon Soul Ember']='Tự Động Triệu Hồi Soul Ember',
    ['Auto Collect Soul Ember']='Tự Động Thu Thập Soul Ember',
    ['Values Azure Ember']='Giá Trị Azure Ember', ['Auto Trade Azure Ember']='Tự Động Trao Đổi Azure Ember',
    ['Leviathan Event']='Sự Kiện Leviathan', ['Buy Spy']='Mua Thông Tin Tình Báo',
    ['Teleport your boat to current...']='Dịch Chuyển Thuyền Đến Vị Trí Hiện Tại...',
    ['Use Dragonstorm For Sea Event']='Dùng Dragonstorm Cho Sự Kiện Biển',
    ['Use Click M1 Skull Guitar For Sea...']='Dùng Click M1 Skull Guitar Cho Biển...',
    ['Auto Change Dragonstorm With...']='Tự Động Đổi Sang Dragonstorm Khi...',
    ['Auto Change Dragonstorm When...']='Tự Động Đổi Dragonstorm Khi...',
    ['Use Click M1 Fruit For Sea Event']='Dùng Click M1 Trái Ác Quỷ Cho Sự Kiện Biển',
    ['Reset Character Buy Boat']='Hồi Sinh Nhân Vật Để Mua Thuyền',
    ['Auto Dodge Skill Terrorshark']='Tự Động Né Kỹ Năng Terrorshark',
    ['Auto Dodge Skill Seabeast']='Tự Động Né Kỹ Năng Quái Thú Biển',
    ['Dodge Only Skill Kamehameha and waterbeam']='Chỉ Né Kỹ Năng Kamehameha và Waterbeam',
    ['Teleport Boat Other CFrame if...']='Dịch Chuyển Thuyền Sang CFrame Khác Nếu...',
    ['Tween Until Have Sea Event']='Di Chuyển Liên Tục Đến Khi Có Sự Kiện Biển',
    ['Will Back When over 10km']='Sẽ Quay Lại Khi Vượt Quá 10 km',
    ['Boat Setting']='Cài Đặt Thuyền', ['Setting']='Cài Đặt',

    -- Additional Sea Event / Kitsune / Leviathan labels from the latest screenshots
    ['Auto Find Leviathan']='Tự Động Tìm Leviathan',
    ['Multi Find Leviathan']='Tìm Nhiều Leviathan',
    ['Auto Buy Spy']='Tự Động Mua Thông Tin Tình Báo',
    ['Auto Buy Boat Beast Hunter']='Tự Động Mua Thuyền Beast Hunter',
    ['Select Owner...']='Chọn Chủ Sở Hữu...',
    ['Fly Boat']='Thuyền Bay',
    ['Value Speed Boat']='Giá Trị Tốc Độ Thuyền',
    ['Value Speed Fly Boat']='Giá Trị Tốc Độ Thuyền Bay',
    ['Change Speed Boat']='Thay Đổi Tốc Độ Thuyền',
    ['Auto Summon Soul Ember']='Tự Động Triệu Hồi Soul Ember',
    ['Auto Collect Soul Ember']='Tự Động Thu Thập Soul Ember',
    ['Values Azure Ember']='Giá Trị Azure Ember',
    ['Auto Trade Azure Ember']='Tự Động Trao Đổi Azure Ember',
    ['Teleport your boat to current...']='Dịch Chuyển Thuyền Đến Vị Trí Hiện Tại...',
    ['Buy Spy']='Mua Thông Tin Tình Báo',
    ['Auto Dodge Skill Terrorshark']='Tự Động Né Kỹ Năng Terrorshark',
    ['Auto Dodge Skill Seabeast']='Tự Động Né Kỹ Năng Quái Thú Biển',
    ['Use Dragonstorm For Sea Event']='Dùng Dragonstorm Cho Sự Kiện Biển',
    ['Use Click M1 Skull Guitar For Sea...']='Dùng Click M1 Skull Guitar Cho Sự Kiện Biển...',
    ['Use Click M1 Fruit For Sea Event']='Dùng Click M1 Trái Ác Quỷ Cho Sự Kiện Biển',
    ['Reset Character Buy Boat']='Hồi Sinh Nhân Vật Để Mua Thuyền',
    ['Will Back When over 10km']='Sẽ Quay Lại Khi Vượt Quá 10 km',
    ['Boat Setting']='Cài Đặt Thuyền',

    -- Fruit / Raid / Dungeon labels from the latest screenshots
    ['Fruit and Raid, Dungeon']='Trái Ác Quỷ, Raid và Hầm Ngục',
    ['Select Weapon...']='Chọn Vũ Khí...',
    ['Select Weapon']='Chọn Vũ Khí',
    ['Melee']='Võ Thuật',
    ['Sword']='Kiếm',
    ['Blox Fruit']='Trái Ác Quỷ',
    ['Gun']='Súng',
    ['Select Card...']='Chọn Thẻ...',
    ['Select Card']='Chọn Thẻ',
    ['Auto Attack Dungeon']='Tự Động Tấn Công Trong Hầm Ngục',
    ['Auto Attack Mob and go next Floor']='Tự Động Đánh Quái và Sang Tầng Tiếp Theo',
    ['Auto Pick Card Dungeon']='Tự Động Chọn Thẻ Trong Hầm Ngục',
    ['Selects one offered buff through the Dungeon...']='Tự Động Chọn Một Hiệu Ứng Hỗ Trợ Được Đề Xuất Trong Hầm Ngục...',
    ['Select Player...']='Chọn Người Chơi...',
    ['Select Player']='Chọn Người Chơi',
    ['Refresh Player']='Làm Mới Danh Sách Người Chơi',
    ['Account Buy Chip']='Tài Khoản Mua Chip',
    ['Account Pick Slot Raid']='Tài Khoản Chọn Phòng Raid',
    ['Auto Multi Raid']='Tự Động Tham Gia Nhiều Raid',
    ['Join Dungeon']='Tham Gia Hầm Ngục',
    ['Select Account...']='Chọn Tài Khoản...',
    ['Min Player Join Dungeon']='Số Người Chơi Tối Thiểu Để Vào Hầm Ngục',
    ['Select Difficulty']='Chọn Độ Khó',
    ['Account Start Dungeon']='Tài Khoản Bắt Đầu Hầm Ngục',
    ['Auto Join Dungeon']='Tự Động Tham Gia Hầm Ngục'
}
local phrases = {
{'Prehistoric Island','Đảo tiền sử'}, {'Mirage Island','Đảo bí ẩn'}, {'Dragon Eggs','trứng rồng'}, {'Dino Bones','xương khủng long'}, {'Volcanic Magnet','nam châm núi lửa'}, {'Volcano Event','sự kiện núi lửa'}, {'Dragon Dojo','võ đường rồng'}, {'Advanced Fruit Dealer','đại lý trái nâng cao'}, {'Highest Point','điểm cao nhất'}, {'Mirage Chest','rương đảo bí ẩn'}, {'Race Doors','cửa tộc'}, {'Temple of Time','đền thời gian'}, {'Ancient Clock','đồng hồ cổ'}, {'Ancient One','người cổ đại'}, {'Legendary Sword','kiếm huyền thoại'}, {'Haki Color','màu Haki'}, {'Sea Event Island','đảo sự kiện biển'}, {'Advanced Dealer','đại lý nâng cao'}, {'Player Quest','nhiệm vụ người chơi'}, {'Select Players','người chơi đã chọn'}, {'Blox Fruit','trái ác quỷ'}, {'Refund Stats','đặt lại chỉ số'}, {'Reroll Race','đổi tộc ngẫu nhiên'}, {'Safe Mode','chế độ an toàn'}, {'Next Island','đảo tiếp theo'}, {'Raid Chip','chip Raid'}, {'Microchip Law','chip Law'}, {'Tween To','di chuyển đến'}, {'Tween to','di chuyển đến'}, {'Teleport To','dịch chuyển đến'}, {'Teleport to','dịch chuyển đến'}, {'Auto','Tự động'}, {'Select','Chọn'}, {'Upgrade','nâng cấp'}, {'Collect','thu thập'}, {'Find','tìm'}, {'Start','bắt đầu'}, {'Complete','hoàn thành'}, {'Train','luyện'}, {'Craft','chế tạo'}, {'Buy','mua'}, {'Kill','tiêu diệt'}, {'Store','cất'}, {'Drop','thả'}, {'Random','quay ngẫu nhiên'}, {'Travel','đến'}, {'Teleport','dịch chuyển'}, {'Tween','di chuyển'}, {'Status','trạng thái'}, {'Esp','ESP'}, {'Player','người chơi'}, {'Chest','rương'}, {'Fruit','trái ác quỷ'}, {'Flower','hoa'}, {'Berry','quả mọng'}, {'Island','đảo'}, {'Melee','võ thuật'}, {'Swords','kiếm'}, {'Sword','kiếm'}, {'Gun','súng'}, {'Defense','phòng thủ'}, {'Gear','bánh răng'}, {'Pull Lever','kéo cần gạt'}, {'Look At Moon','nhìn trăng'}, {'Awakening','thức tỉnh'}, {'Enable','bật'}, {'Get','lấy'}, {'Reset','đặt lại'}, {'False','Không'}, {'True','Có'}, {'Moon','Trăng'}, {'Next Night','Đêm tiếp theo'}, {'Sea','Biển'}, {'Exit','lối thoát'}, {'Spectate','quan sát'}, {'Aim Method','cách ngắm'}, {'Time','thời gian'}, {'Open','mở'}, {'Farm','cày'}, {'Boss','boss'}, {'Mastery','thông thạo'}, {'Level','cấp độ'}, {'Attack','tấn công'}, {'Skill','kỹ năng'}, {'Skills','kỹ năng'}, {'Fast','nhanh'}, {'Speed','tốc độ'}, {'Boat','thuyền'}, {'Fishing','câu cá'}, {'Quest','nhiệm vụ'}, {'Material','nguyên liệu'}, {'Chest','rương'}, {'Hop','đổi máy chủ'}, {'Health','máu'}, {'Distance','khoảng cách'}, {'Weapon','vũ khí'}, {'Refresh','làm mới'}, {'Stop','dừng'}, {'Enable','bật'}, {'Disable','tắt'}, {'Patch','vá'}, {'After','sau'}, {'When','khi'}, {'All','tất cả'}, {'Method','phương thức'}, {'Human','người'}, {'Angel','thiên thần'}, {'FishMan','người cá'}, {'Black Leg','Hắc Cước'}, {'ElectricClaw','Vuốt Điện'}, {'DragonTalon','Long Trảo'}, {'Fishman Karate','Karate Người Cá'}, {'Buso','Haki vũ trang'}, {'Ken','Haki quan sát'}, {'Geppo','nhảy trên không'}, {'Soru','lướt nhanh'},
 {'Deliveries:','Lượt giao quà:'}, {'left, new ones in','còn lại, lượt mới sau'},
 {'Free Fruit Drop: in','Trái miễn phí xuất hiện sau'},
 {'Krampus:','Krampus:'}, {'Status:','Trạng thái:'},
 {'Stockings','Tất Giáng Sinh'}, {'Ornaments','Đồ trang trí'},
 {'Off','Tắt'}, {'On','Bật'},
 {'Timer:','Bộ đếm:'}, {'Server Timer:','Thời gian máy chủ:'},
 {'Next Time Spawn','Thời gian xuất hiện tiếp theo'}, {'Fist of Darkness','Nắm Đấm Bóng Tối'},
 {'God\'s Chalice','Chén Thánh'}, {'Elite Hunter:','Thợ săn tinh anh:'},
 {'Tyrant Eyes:','Mắt bạo chúa:'}, {'Cake Prince:','Hoàng tử bánh:'},
 {'Mirage Island:','Đảo bí ẩn:'}, {'Prehistoric Island:','Đảo tiền sử:'},
 {'Frozen Dimension:','Không gian băng giá:'}, {'Moon Phase:','Pha mặt trăng:'},
 {'Ancient One:','Cổ nhân:'}, {'PlaceId:','ID địa điểm:'},
 {'Input JobId','Nhập JobId'}, {'Spam Join','Vào liên tục'},
 {'Join JobId','Vào bằng JobId'}, {'Copy JobId','Sao chép JobId'},
 {'Select Method','Chọn phương thức'}, {'Select Boat','Chọn thuyền'},
 {'Select Account','Chọn tài khoản'}, {'Select Zone','Chọn khu vực'},
 {'Select Sea Events','Chọn sự kiện biển'}, {'Select Weapons','Chọn vũ khí'},
 {'Select Friend','Chọn bạn bè'}, {'Auto Sea Event','Tự động sự kiện biển'},
 {'Auto Find Mirage','Tự động tìm đảo bí ẩn'}, {'Soul Ember','Soul Ember'},
 {'Azure Ember','Azure Ember'}, {'Volcanic Magnet','Nam châm núi lửa'},
 {'Farm Bones','Cày xương'}, {'Farm Katakuri','Cày Katakuri'},
 {'Farm Material','Cày nguyên liệu'}, {'Health','Máu'}, {'Distance','Khoảng cách'},
 {'Zone','Khu vực'}, {'Boat Crew','Đội thuyền'}, {'Idle','Đang chờ'},
}

-- Common UI labels and alternative spellings.
local extra = {
    ["Main"]="Chính", ["General"]="Chung", ["Settings"]="Cài đặt",
    ["Information"]="Thông tin", ["Info"]="Thông tin", ["Home"]="Trang chủ",
    ["Farm"]="Cày cuốc", ["Auto Farm"]="Tự động cày", ["Auto Farm Level"]="Tự động cày cấp",
    ["Auto Farm Nearest"]="Tự động cày quái gần nhất", ["Select Weapon"]="Chọn vũ khí",
    ["Select Mob"]="Chọn quái", ["Select Boss"]="Chọn boss", ["Select Material"]="Chọn nguyên liệu",
    ["Select Island"]="Chọn đảo", ["Auto Farm Chest"]="Tự động cày rương",
    ["Auto Farm Boss"]="Tự động cày boss", ["Auto Farm Material"]="Tự động cày nguyên liệu",
    ["Fast Attack"]="Đánh nhanh", ["Bring Mobs"]="Gom quái", ["Accept Quests"]="Nhận nhiệm vụ",
    ["UI Scale"]="Kích thước giao diện", ["Normal"]="Bình thường", ["Small"]="Nhỏ", ["Large"]="Lớn",
    ["Sea Events"]="Sự kiện biển", ["Race"]="Tộc", ["Races"]="Các tộc", ["Quests"]="Nhiệm vụ",
    ["Items"]="Vật phẩm", ["Materials"]="Nguyên liệu", ["Players"]="Người chơi",
    ["Fruits"]="Trái ác quỷ", ["Misc"]="Khác", ["Miscellaneous"]="Khác", ["Visuals"]="Hiển thị",
    ["Enabled"]="Đã bật", ["Disabled"]="Đã tắt", ["On"]="Bật", ["Off"]="Tắt",
    ["Search"]="Tìm kiếm", ["Search..."]="Tìm kiếm...", ["Close"]="Đóng", ["Cancel"]="Hủy",
    ["Confirm"]="Xác nhận", ["Save"]="Lưu", ["Loading..."]="Đang tải...", ["Refresh"]="Làm mới",
    ["Select"]="Chọn", ["None"]="Không có", ["Not Found"]="Không tìm thấy", ["Found"]="Đã tìm thấy",
    ["Status"]="Trạng thái", ["Full Moon"]="Trăng tròn", ["Kitsune Island"]="Đảo Kitsune",
    ["Frozen Dimension"]="Không gian băng giá", ["Auto Fishing"]="Tự động câu cá",
    ["Auto Sell Fish"]="Tự động bán cá", ["Select Fishing Rod"]="Chọn cần câu",
    ["Select Bait"]="Chọn mồi câu", ["Auto Buy Bait"]="Tự động mua mồi",
    ["Auto Random Fruit"]="Tự động quay trái", ["Auto Store Fruit"]="Tự động cất trái",
    ["Auto Collect Fruit"]="Tự động nhặt trái", ["Auto Start Raid"]="Tự động bắt đầu Raid",
    ["Auto Awakening"]="Tự động thức tỉnh", ["Auto Train V4"]="Tự động luyện V4",
    ["Auto Pull Lever"]="Tự động kéo cần gạt", ["Auto Complete Trial Race"]="Tự động hoàn thành thử thách tộc",
    ["Server Hop"]="Đổi máy chủ", ["Rejoin"]="Vào lại", ["Copy"]="Sao chép", ["Discord"]="Discord",
    ["Language"]="Ngôn ngữ", ["Theme"]="Giao diện", ["Notifications"]="Thông báo"
}
for k,v in pairs(extra) do dict[k]=v end
-- Longest phrases first, so e.g. Skills is handled before Skill.
table.sort(phrases,function(a,b) return #a[1]>#b[1] end)
local lowerDict={}
for k,v in pairs(dict) do lowerDict[string.lower(k)]=v end
local cache,cacheCount={},0
local function translate(s)
    if s=="" then return s end
    if cache[s] then return cache[s] end
    local out=dict[s] or lowerDict[string.lower(s)]
    if not out then
        out=s
        for _,p in ipairs(phrases) do
            local pat=p[1]:gsub("([^%w])","%%%1")
            out=out:gsub("%f[%w]"..pat.."%f[%W]",function() return p[2] end)
        end
    end
    if cacheCount>=1200 then table.clear(cache); cacheCount=0 end
    cache[s]=out; cacheCount=cacheCount+1
    return out
end
local active,vietnamese=true,true
local tracked,targets,connections,pending={},{},{},{}
local function connect(signal,fn)
    local c=signal:Connect(fn); table.insert(connections,c); return c
end
local function isText(o) return o:IsA("TextLabel") or o:IsA("TextButton") end
local function apply(o,r)
    if not active or not o.Parent then return end
    local v=vietnamese and translate(r.original) or r.original
    if o.Text~=v then r.writing=true; o.Text=v; r.writing=false end
end
local function untrack(o)
    local r=tracked[o]; if not r then return end
    if r.connection then r.connection:Disconnect() end
    tracked[o]=nil
end
local function track(o)
    if not active or not isText(o) or tracked[o] then return end
    local r={original=o.Text}; tracked[o]=r
    r.connection=o:GetPropertyChangedSignal("Text"):Connect(function()
        if not active or r.writing then return end
        local expected=vietnamese and translate(r.original) or r.original
        if o.Text==expected then return end
        r.original=o.Text; apply(o,r)
    end)
    apply(o,r)
end
local function attach(root)
    if not active or targets[root] then return end
    targets[root]=true
    connect(root.DescendantAdded,track)
    connect(root.DescendantRemoving,untrack)
    for _,o in ipairs(root:GetDescendants()) do track(o) end
end
local anchors={
    ["auto farm level"]=true,["select weapon"]=true,["sea event"]=true,["events"]=true,
    ["fruit and raid"]=true,["quest and item"]=true,["auto farm"]=true,
    ["auto mastery"]=true,["auto farm boss"]=true,["auto farm chest"]=true,
    ["auto random fruit"]=true,["mirage and race"]=true,["stats and esp"]=true
}
local function branded(s)
    s=string.lower(s)
    return s:find("yielding",1,true)~=nil
        or s:find("project yielding",1,true)~=nil
        or s:find("kitsune hub",1,true)~=nil
        or s=="control center"
end
local gui=Instance.new("ScreenGui")
gui.Name="YieldingLanguageSwitch"; gui.ResetOnSpawn=false; gui.IgnoreGuiInset=false; gui.DisplayOrder=1000
-- Respect Roblox's top bar and the device safe area.
gui.Parent=playerGui
local function inspect(root)
    if not active or not root.Parent or root==gui or targets[root] then return end
    if TARGET_GUI_NAME~="" then
        if root.Name==TARGET_GUI_NAME then attach(root) end
        return
    end
    if branded(root.Name) then attach(root); return end
    local seen,count={},0
    for _,o in ipairs(root:GetDescendants()) do
        if isText(o) then
            if branded(o.Text) then attach(root); return end
            local s=string.lower(o.Text)
            if anchors[s] and not seen[s] then seen[s]=true; count=count+1 end
        end
    end
    if count>=3 then attach(root) end
end
local function schedule(root)
    if not root or root==gui or targets[root] or pending[root] then return end
    pending[root]=true
    task.spawn(function()
        -- Kitsune Hub may create its labels after the ScreenGui appears.
        -- Retry detection while the interface finishes loading.
        for _=1,20 do
            task.wait(.5)
            if not root.Parent or targets[root] then break end
            inspect(root)
        end
        pending[root]=nil
    end)
end
local function observe(o)
    if o:IsA("ScreenGui") then schedule(o)
    elseif isText(o) then schedule(o:FindFirstAncestorWhichIsA("ScreenGui")) end
end
-- Premium animated language switch: redesigned only within this UI section.
local function corner(parent,r)
    local c=Instance.new("UICorner",parent); c.CornerRadius=UDim.new(0,r); return c
end
local shell=Instance.new("Frame",gui)
shell.Name="LanguagePill"
shell.Position=UDim2.fromOffset(12,10)
shell.Size=UDim2.fromOffset(166,44)
shell.BackgroundColor3=Color3.fromRGB(12,16,28)
shell.BorderSizePixel=0
shell.ClipsDescendants=false
corner(shell,22)

local shellGradient=Instance.new("UIGradient",shell)
shellGradient.Rotation=18
shellGradient.Color=ColorSequence.new({
    ColorSequenceKeypoint.new(0,Color3.fromRGB(25,31,54)),
    ColorSequenceKeypoint.new(.52,Color3.fromRGB(13,19,34)),
    ColorSequenceKeypoint.new(1,Color3.fromRGB(20,28,46))
})

local stroke=Instance.new("UIStroke",shell)
stroke.Thickness=1.35
stroke.Transparency=.12
stroke.Color=Color3.fromRGB(102,126,255)
local strokeGradient=Instance.new("UIGradient",stroke)
strokeGradient.Rotation=0
strokeGradient.Color=ColorSequence.new({
    ColorSequenceKeypoint.new(0,Color3.fromRGB(83,211,255)),
    ColorSequenceKeypoint.new(.5,Color3.fromRGB(132,105,255)),
    ColorSequenceKeypoint.new(1,Color3.fromRGB(83,255,205))
})

local scale=Instance.new("UIScale",shell)
local glow=Instance.new("Frame",shell)
glow.Name="Glow"
glow.Position=UDim2.fromOffset(2,2)
glow.Size=UDim2.new(1,-4,1,-4)
glow.BackgroundTransparency=1
glow.ZIndex=0
corner(glow,20)
local glowStroke=Instance.new("UIStroke",glow)
glowStroke.Thickness=5
glowStroke.Transparency=.82
glowStroke.Color=Color3.fromRGB(94,139,255)

local label=Instance.new("TextLabel",shell)
label.Name="LanguageLabel"
label.Position=UDim2.fromOffset(12,0)
label.Size=UDim2.new(1,-66,1,0)
label.BackgroundTransparency=1
label.Text="Tiếng Việt"
label.TextColor3=Color3.fromRGB(245,248,255)
label.TextSize=12
label.Font=Enum.Font.GothamBold
label.TextXAlignment=Enum.TextXAlignment.Left
label.ZIndex=2

local state=Instance.new("TextLabel",shell)
state.Name="LanguageCode"
state.Position=UDim2.new(1,-49,0,0)
state.Size=UDim2.fromOffset(34,44)
state.BackgroundTransparency=1
state.Text="VI"
state.TextColor3=Color3.fromRGB(171,190,255)
state.TextSize=11
state.Font=Enum.Font.GothamBlack
state.ZIndex=2

local track=Instance.new("Frame",shell)
track.Name="SwitchTrack"
track.Position=UDim2.new(1,-48,.5,-12)
track.Size=UDim2.fromOffset(40,24)
track.BackgroundColor3=Color3.fromRGB(39,48,69)
track.BorderSizePixel=0
track.ZIndex=3
corner(track,12)
local trackStroke=Instance.new("UIStroke",track)
trackStroke.Thickness=1
trackStroke.Transparency=.45
trackStroke.Color=Color3.fromRGB(130,151,255)

local thumb=Instance.new("Frame",track)
thumb.Name="Thumb"
thumb.Position=UDim2.fromOffset(3,3)
thumb.Size=UDim2.fromOffset(18,18)
thumb.BackgroundColor3=Color3.fromRGB(240,246,255)
thumb.BorderSizePixel=0
thumb.ZIndex=4
corner(thumb,10)
local thumbGradient=Instance.new("UIGradient",thumb)
thumbGradient.Rotation=45
thumbGradient.Color=ColorSequence.new(Color3.fromRGB(255,255,255),Color3.fromRGB(174,207,255))

local shine=Instance.new("Frame",shell)
shine.Name="Shine"
shine.Position=UDim2.new(0,-48,0,0)
shine.Size=UDim2.fromOffset(34,44)
shine.BackgroundColor3=Color3.fromRGB(255,255,255)
shine.BackgroundTransparency=.88
shine.BorderSizePixel=0
shine.Rotation=18
shine.ZIndex=1
corner(shine,12)
local shineGradient=Instance.new("UIGradient",shine)
shineGradient.Transparency=NumberSequence.new({
    NumberSequenceKeypoint.new(0,1),
    NumberSequenceKeypoint.new(.5,.15),
    NumberSequenceKeypoint.new(1,1)
})

local button=Instance.new("TextButton",shell)
button.Name="ToggleLanguage"
button.Size=UDim2.fromScale(1,1)
button.BackgroundTransparency=1
button.Text=""
button.AutoButtonColor=false
button.ZIndex=10

local running={}
local revision=0
local function animate(o,d,properties,style,direction)
    local t=TweenService:Create(o,TweenInfo.new(d,style or Enum.EasingStyle.Quint,direction or Enum.EasingDirection.Out),properties)
    table.insert(running,t)
    t:Play()
    return t
end
local function cancelAnimations()
    for _,t in ipairs(running) do pcall(function() t:Cancel() end) end
    table.clear(running)
end
local function ripple()
    local ring=Instance.new("Frame",shell)
    ring.Name="TapRipple"
    ring.AnchorPoint=Vector2.new(.5,.5)
    ring.Position=UDim2.new(1,-28,.5,0)
    ring.Size=UDim2.fromOffset(8,8)
    ring.BackgroundTransparency=1
    ring.ZIndex=6
    corner(ring,20)
    local rs=Instance.new("UIStroke",ring)
    rs.Thickness=1.5
    rs.Color=vietnamese and Color3.fromRGB(105,151,255) or Color3.fromRGB(73,226,190)
    rs.Transparency=.15
    animate(ring,.42,{Size=UDim2.fromOffset(52,52)},Enum.EasingStyle.Quad)
    animate(rs,.42,{Transparency=1},Enum.EasingStyle.Quad)
    task.delay(.46,function() if ring.Parent then ring:Destroy() end end)
end
local function switch()
    if not active then return end
    vietnamese=not vietnamese
    revision=revision+1
    local current=revision
    cancelAnimations()
    ripple()

    local accent=vietnamese and Color3.fromRGB(105,143,255) or Color3.fromRGB(67,218,183)
    local thumbX=vietnamese and 3 or 19
    local text=vietnamese and "Tiếng Việt" or "English"
    local short=vietnamese and "VI" or "EN"

    animate(scale,.12,{Scale=.96},Enum.EasingStyle.Quad)
    task.delay(.12,function()
        if active and current==revision then animate(scale,.38,{Scale=1},Enum.EasingStyle.Back) end
    end)
    animate(thumb,.38,{Position=UDim2.fromOffset(thumbX,3),BackgroundColor3=accent},Enum.EasingStyle.Back)
    animate(track,.28,{BackgroundColor3=vietnamese and Color3.fromRGB(43,57,91) or Color3.fromRGB(25,69,65)})
    animate(trackStroke,.28,{Color=accent,Transparency=.12})
    animate(stroke,.32,{Color=accent})
    animate(glowStroke,.32,{Color=accent,Transparency=.72})
    animate(label,.10,{TextTransparency=1,Position=UDim2.fromOffset(15,0)},Enum.EasingStyle.Quad)
    animate(state,.10,{TextTransparency=1},Enum.EasingStyle.Quad)
    animate(shine,.48,{Position=UDim2.new(1,20,0,0)},Enum.EasingStyle.Sine)

    task.delay(.11,function()
        if not active or current~=revision then return end
        label.Text=text
        state.Text=short
        label.Position=UDim2.fromOffset(9,0)
        animate(label,.26,{TextTransparency=0,Position=UDim2.fromOffset(12,0)},Enum.EasingStyle.Quint)
        animate(state,.26,{TextTransparency=0},Enum.EasingStyle.Quint)
    end)

    task.delay(.5,function()
        if active and current==revision then
            shine.Position=UDim2.new(0,-48,0,0)
        end
    end)
    for o,r in pairs(tracked) do apply(o,r) end
end
connect(button.Activated,switch)
for _,root in ipairs(roots) do
    pcall(function()
        connect(root.DescendantAdded,observe)
        for _,o in ipairs(root:GetDescendants()) do if o:IsA("ScreenGui") then schedule(o) end end
    end)
end
env[CLEANUP]=function()
    active=false; cancelAnimations()
    for _,c in ipairs(connections) do c:Disconnect() end
    for o,r in pairs(tracked) do
        if r.connection then r.connection:Disconnect() end
        pcall(function() if o.Parent then o.Text=r.original end end)
    end
    table.clear(tracked); gui:Destroy(); env[CLEANUP]=nil
end
-- Exact original link supplied by the user; executed only on the user's client.
local success,err=pcall(function()
    loadstring(game:HttpGet("https://flowauth.net/v1/loaders/kitsunescriptbloxfruitmain.lua"))()
end)
if not success then warn("Project Yielding loader: "..tostring(err)) end
