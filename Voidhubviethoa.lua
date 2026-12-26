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

}
local phrases = {
{'Prehistoric Island','Đảo tiền sử'}, {'Mirage Island','Đảo bí ẩn'}, {'Dragon Eggs','trứng rồng'}, {'Dino Bones','xương khủng long'}, {'Volcanic Magnet','nam châm núi lửa'}, {'Volcano Event','sự kiện núi lửa'}, {'Dragon Dojo','võ đường rồng'}, {'Advanced Fruit Dealer','đại lý trái nâng cao'}, {'Highest Point','điểm cao nhất'}, {'Mirage Chest','rương đảo bí ẩn'}, {'Race Doors','cửa tộc'}, {'Temple of Time','đền thời gian'}, {'Ancient Clock','đồng hồ cổ'}, {'Ancient One','người cổ đại'}, {'Legendary Sword','kiếm huyền thoại'}, {'Haki Color','màu Haki'}, {'Sea Event Island','đảo sự kiện biển'}, {'Advanced Dealer','đại lý nâng cao'}, {'Player Quest','nhiệm vụ người chơi'}, {'Select Players','người chơi đã chọn'}, {'Blox Fruit','trái ác quỷ'}, {'Refund Stats','đặt lại chỉ số'}, {'Reroll Race','đổi tộc ngẫu nhiên'}, {'Safe Mode','chế độ an toàn'}, {'Next Island','đảo tiếp theo'}, {'Raid Chip','chip Raid'}, {'Microchip Law','chip Law'}, {'Tween To','di chuyển đến'}, {'Tween to','di chuyển đến'}, {'Teleport To','dịch chuyển đến'}, {'Teleport to','dịch chuyển đến'}, {'Auto','Tự động'}, {'Select','Chọn'}, {'Upgrade','nâng cấp'}, {'Collect','thu thập'}, {'Find','tìm'}, {'Start','bắt đầu'}, {'Complete','hoàn thành'}, {'Train','luyện'}, {'Craft','chế tạo'}, {'Buy','mua'}, {'Kill','tiêu diệt'}, {'Store','cất'}, {'Drop','thả'}, {'Random','quay ngẫu nhiên'}, {'Travel','đến'}, {'Teleport','dịch chuyển'}, {'Tween','di chuyển'}, {'Status','trạng thái'}, {'Esp','ESP'}, {'Player','người chơi'}, {'Chest','rương'}, {'Fruit','trái ác quỷ'}, {'Flower','hoa'}, {'Berry','quả mọng'}, {'Island','đảo'}, {'Melee','võ thuật'}, {'Swords','kiếm'}, {'Sword','kiếm'}, {'Gun','súng'}, {'Defense','phòng thủ'}, {'Gear','bánh răng'}, {'Pull Lever','kéo cần gạt'}, {'Look At Moon','nhìn trăng'}, {'Awakening','thức tỉnh'}, {'Enable','bật'}, {'Get','lấy'}, {'Reset','đặt lại'}, {'False','Không'}, {'True','Có'}, {'Moon','Trăng'}, {'Next Night','Đêm tiếp theo'}, {'Sea','Biển'}, {'Exit','lối thoát'}, {'Spectate','quan sát'}, {'Aim Method','cách ngắm'}, {'Time','thời gian'}, {'Open','mở'}, {'Farm','cày'}, {'Boss','boss'}, {'Mastery','thông thạo'}, {'Level','cấp độ'}, {'Attack','tấn công'}, {'Skill','kỹ năng'}, {'Skills','kỹ năng'}, {'Fast','nhanh'}, {'Speed','tốc độ'}, {'Boat','thuyền'}, {'Fishing','câu cá'}, {'Quest','nhiệm vụ'}, {'Material','nguyên liệu'}, {'Chest','rương'}, {'Hop','đổi máy chủ'}, {'Health','máu'}, {'Distance','khoảng cách'}, {'Weapon','vũ khí'}, {'Refresh','làm mới'}, {'Stop','dừng'}, {'Enable','bật'}, {'Disable','tắt'}, {'Patch','vá'}, {'After','sau'}, {'When','khi'}, {'All','tất cả'}, {'Method','phương thức'}, {'Human','người'}, {'Angel','thiên thần'}, {'FishMan','người cá'}, {'Black Leg','Hắc Cước'}, {'ElectricClaw','Vuốt Điện'}, {'DragonTalon','Long Trảo'}, {'Fishman Karate','Karate Người Cá'}, {'Buso','Haki vũ trang'}, {'Ken','Haki quan sát'}, {'Geppo','nhảy trên không'}, {'Soru','lướt nhanh'},
 {'Deliveries:','Lượt giao quà:'}, {'left, new ones in','còn lại, lượt mới sau'},
 {'Free Fruit Drop: in','Trái miễn phí xuất hiện sau'},
 {'Krampus:','Krampus:'}, {'Status:','Trạng thái:'},
 {'Stockings','Tất Giáng Sinh'}, {'Ornaments','Đồ trang trí'},
 {'Off','Tắt'}, {'On','Bật'},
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
    return s:find("yielding",1,true)~=nil or s:find("project yielding",1,true)~=nil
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
    task.delay(.35,function() pending[root]=nil; inspect(root) end)
end
local function observe(o)
    if o:IsA("ScreenGui") then schedule(o)
    elseif isText(o) then schedule(o:FindFirstAncestorWhichIsA("ScreenGui")) end
end
-- Single compact language toggle at the upper-left, inside the safe area.
local function corner(parent,r)
    local c=Instance.new("UICorner",parent); c.CornerRadius=UDim.new(0,r); return c
end
local shell=Instance.new("Frame",gui)
shell.Name="LanguagePill"; shell.Position=UDim2.fromOffset(10,8)
shell.Size=UDim2.fromOffset(128,36); shell.BackgroundColor3=Color3.fromRGB(19,23,34); shell.BorderSizePixel=0
corner(shell,18)
local stroke=Instance.new("UIStroke",shell); stroke.Thickness=1.2; stroke.Color=Color3.fromRGB(120,132,255); stroke.Transparency=.25
local gradient=Instance.new("UIGradient",shell); gradient.Rotation=15; gradient.Color=ColorSequence.new(Color3.fromRGB(255,255,255),Color3.fromRGB(175,185,230))
local badge=Instance.new("Frame",shell); badge.Position=UDim2.fromOffset(4,4); badge.Size=UDim2.fromOffset(29,28); badge.BorderSizePixel=0; badge.BackgroundColor3=Color3.fromRGB(99,102,241); corner(badge,14)
local code=Instance.new("TextLabel",badge); code.Size=UDim2.fromScale(1,1); code.BackgroundTransparency=1; code.Font=Enum.Font.GothamBold; code.TextSize=12; code.TextColor3=Color3.new(1,1,1); code.Text="VI"
local label=Instance.new("TextLabel",shell); label.Position=UDim2.fromOffset(39,0); label.Size=UDim2.new(1,-55,1,0); label.BackgroundTransparency=1; label.Text="Tiếng Việt"; label.TextColor3=Color3.fromRGB(245,246,255); label.TextSize=12; label.Font=Enum.Font.GothamBold; label.TextXAlignment=Enum.TextXAlignment.Left
local arrow=Instance.new("TextLabel",shell); arrow.Position=UDim2.new(1,-16,0,0); arrow.Size=UDim2.fromOffset(12,36); arrow.BackgroundTransparency=1; arrow.Text="↔"; arrow.TextSize=13; arrow.TextColor3=Color3.fromRGB(180,190,220); arrow.Font=Enum.Font.GothamBold
local button=Instance.new("TextButton",shell); button.Name="ToggleLanguage"; button.Size=UDim2.fromScale(1,1); button.BackgroundTransparency=1; button.Text=""; button.AutoButtonColor=false; button.ZIndex=5
local scale=Instance.new("UIScale",shell)
local running={}; local revision=0
local function animate(o,d,properties,style)
    local t=TweenService:Create(o,TweenInfo.new(d,style or Enum.EasingStyle.Quad,Enum.EasingDirection.Out),properties)
    table.insert(running,t); t:Play(); return t
end
local function cancelAnimations()
    for _,t in ipairs(running) do t:Cancel() end
    table.clear(running)
end
local function switch()
    if not active then return end
    vietnamese=not vietnamese; revision=revision+1; local current=revision
    cancelAnimations(); scale.Scale=.94
    animate(scale,.30,{Scale=1},Enum.EasingStyle.Back)
    animate(badge,.22,{BackgroundColor3=vietnamese and Color3.fromRGB(99,102,241) or Color3.fromRGB(13,148,136)})
    animate(stroke,.22,{Color=vietnamese and Color3.fromRGB(120,132,255) or Color3.fromRGB(65,210,187)})
    animate(label,.08,{TextTransparency=1,Position=UDim2.fromOffset(44,0)})
    animate(code,.08,{TextTransparency=1})
    task.delay(.08,function()
        if not active or current~=revision then return end
        label.Text=vietnamese and "Tiếng Việt" or "English"
        code.Text=vietnamese and "VI" or "EN"
        label.Position=UDim2.fromOffset(35,0)
        animate(label,.19,{TextTransparency=0,Position=UDim2.fromOffset(39,0)})
        animate(code,.19,{TextTransparency=0})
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
    loadstring(game:HttpGet("https://raw.githubusercontent.com/kazzzmo/meme/refs/heads/main/4bb1659e2870e21f32a8c7aff4e32af6.lua.txt"))()
end)
if not success then warn("Project Yielding loader: "..tostring(err)) end
