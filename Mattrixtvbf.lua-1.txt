local credential=...
local type,pcall,error,tostring,tonumber=type,pcall,error,tostring,tonumber
local rawset,getfenv=rawset,getfenv
local globals,host=_G,game
local byte,gsub,find=string.byte,string.gsub,string.find
local wait=type(task)=="table"and task.wait
local clock=os.clock
local compile=loadstring
local function member(value,key)
local ok,result=pcall(function()return value[key]end)
if ok then return result end
end
local keyless=false
if keyless then
credential=""
elseif type(credential)~="string"then
for lv=2,4 do
local f,sc=pcall(getfenv,lv)
local v=f and type(sc)=="table"and member(sc,"script_key")
if type(v)=="string"then credential=v;pcall(rawset,sc,"script_key",nil);break end
end
end
local spawn=member(task,"spawn")
local fetch=member(host,"HttpGet")
local ok,senv=pcall(function()return getfenv()end)
if not ok or type(senv)~="table"then senv=globals end
local ok,environment=pcall(function()return getgenv()end)
if not ok or type(environment)~="table"then environment=senv end
local function global(key)return member(environment,key)or member(senv,key)or member(globals,key)end
local sample=20
local platform="?"
pcall(function()
local input=host:GetService("UserInputService")
platform=input.TouchEnabled and not input.KeyboardEnabled and"m"or"d"
end)
local function ms(x)return math.floor(x*1000+.5)end
local reqs,seen={},{}
local function add(fn,name)
if type(fn)=="function"and not seen[fn]then seen[fn]=true;reqs[#reqs+1]={fn,name}end
end
add(global("request"),"request")
add(global("http_request"),"http_request")
add(global("httpRequest"),"httpRequest")
add(global("httprequest"),"httprequest")
add(member(global("http"),"request"),"http.request")
add(member(global("syn"),"request"),"syn.request")
local bt=member(global("buffer"),"tostring")
local url="\104\116\116\112\115\58\47\47\102\108\111\119\97\117\116\104\46\110\101\116\47\97\115\115\101\116\115\47\102\108\111\119\97\117\116\104\47\115\104\97\50\53\54\47\55\50\97\56\55\54\52\54\98\48\56\51\50\99\102\54\52\101\99\100\49\99\99\57\52\101\99\101\57\52\57\57\98\102\55\51\55\56\51\101\98\49\51\102\57\56\48\50\51\49\54\49\56\49\54\53\101\48\54\100\53\102\97\53\47\118\52\95\98\111\111\116\115\116\114\97\112\112\101\114\95\109\97\114\98\101\103\46\108\117\97"
local fallback=""
local fresh=url.."?retry=378b1c21f08fa499"
local retry=gsub(url,"/sha256/[a-f0-9]+/","/").."?retry=378b1c21f08fa499"
local expected=854116
local runtime,reason,issue,pr=nil,nil,"timed out",0
local transport,issueTransport="HttpGet","HttpGet"
local function problem(message,rank)
if rank>=pr then issue,pr,issueTransport=message,rank,transport end
end
local arrived,ck,cm=0,0,0
local function accept(value)
local began=clock()
if type(value)=="buffer"then local ok,text=pcall(bt,value);value=ok and text or nil end
if type(value)~="string"then problem("unsupported response body",1);return end
if #value~=expected then
if #value<1024 and find(value,"Failed to send HTTP request.",1,true)then
problem(find(value,"timed out",1,true)and"HTTP request timed out"or"HTTP request failed",2)
else problem("received "..#value.." bytes; expected "..expected,2)end
return
end
local s1,s2,i=1.0,0.0,1
while i+7<=#value do
local a,b,c,d,e,f,g,h=byte(value,i,i+7)
s2=(s2+8*s1+8*a+7*b+6*c+5*d+4*e+3*f+2*g+h)%65521
s1=(s1+a+b+c+d+e+f+g+h)%65521;i=i+8
end
while i<=#value do s1=(s1+byte(value,i))%65521;s2=(s2+s1)%65521;i=i+1 end
if s2*65536.0+s1~=2093046188 then problem("runtime checksum mismatch",3);return end
local t=clock();ck=t-began
local ok,compiled,detail=pcall(compile,value,"=FlowAuthRuntime")
local text=not(ok and type(compiled)=="function")and tostring(ok and detail or compiled)
if text and not(find(text,"FlowAuthRuntime:")or find(text,"xpected")or find(text,"syntax"))then
if wait then pcall(wait,1.5)end
ok,compiled,detail=pcall(compile,value,"=FlowAuthRuntime")
end
cm=clock()-t
if ok and type(compiled)=="function"then runtime=compiled;return true end
reason=(ok and detail or compiled)or"compiler returned no function";issueTransport=transport
return false
end
local cs={{fetch,"HttpGet",url}}
if fallback~=""then cs[#cs+1]={fetch,"HttpGet",fallback,true}end
for i=1,#reqs do
local candidate=reqs[i]
if fallback~=""then cs[#cs+1]={candidate[1],candidate[2],fallback,true}end
cs[#cs+1]={candidate[1],candidate[2],fresh}
end
cs[#cs+1]={fetch,"HttpGet",retry}
local started,ni,ls,idle=clock(),1,0,0
local js,shut,alternate={},false,false
local asynchronous=type(spawn)=="function"and type(wait)=="function"
local function launch()
local candidate=cs[ni];ni=ni+1;ls=clock()
local job={name=candidate[2],alternate=candidate[4]};js[#js+1]=job
local function run()
if shut or job.started then return end
job.started=true
local ok,response
if job.name=="HttpGet"then ok,response=pcall(candidate[1],host,candidate[3])
else ok,response=pcall(candidate[1],{Url=candidate[3],Method="GET"})end
if not shut then job.ok,job.response,job.done=ok,response,true end
end
if asynchronous then
local ok,thread=pcall(spawn,run);job.thread=ok and thread or nil
if not job.started and type(job.thread)~="thread"then asynchronous=false;run()end
else run()end
end
launch()
for poll=1,4000 do
local active,completed=0,false
for i=1,#js do
local job=js[i]
if not job.done then active=active+1
elseif not job.read then
job.read=true;completed=true;transport=job.name;arrived=clock()-started
local response=job.response;job.response=nil
if not job.ok then problem("request failed",1)
elseif type(response)=="table"then
local status=tonumber(member(response,"StatusCode")or member(response,"status_code")or member(response,"Status")or member(response,"status"))or 0
local success=member(response,"Success");if success==nil then success=member(response,"success")end
if status==0 and success==true then status=200 end
if success==false and status<400 then status=500 end
if status>=200 and status<300 then accept(member(response,"Body")or member(response,"body")or member(response,"ResponseBody")or member(response,"response_body"))
else problem("HTTP "..status,2)end
else accept(response)end
if runtime or reason then alternate=job.alternate;break end
end
end
if runtime or reason or(active==0 and ni>#cs)then break end
local t=clock()
if t-started-idle>=40 then problem("HTTP download timed out after 40 seconds",4);break end
if ni<=#cs and(active==0 or(active<2 and(completed or t-ls>=8)))then launch()
elseif not pcall(wait,.03)then problem("HTTP download wait unavailable",4);break
else idle=idle+math.max(clock()-t-1,0)end
end
shut=true
for i=1,#js do js[i].response=nil end
local function send(base,path,body,delay)
local query="?p="..gsub('{"protocol":3,"loader_hash":"\100\51\50\56\97\56\52\97\99\50\52\101\99\53\101\52\52\98\100\55\54\49\97\99\54\57\54\54\54\55\52\98","\108\97\117\110\99\104\95\116\105\99\107\101\116":"\118\50\58\103\74\95\95\120\78\106\68\70\51\77\50\101\105\87\50\58\117\74\108\75\115\81\55\76\66\118\70\86\85\85\98\80\56\100\108\49\81\119\58\111\72\102\78\66\45\112\73\57\101\117\50\104\55\51\70\116\79\100\105\121\102\77\66\113\86\45\53\55\107\52\79\100\56\86\65\83\73\118\81\76\110\75\111\98\108\65\103\113\68\76\51\52\122\84\74\68\70\101\73\85\82\97\103\108\106\85\49\50\56\72\111\72\90\55\95\79\67\69\71\104\87\66\70\72\90\109\95\121\52\119\80\54\111\49\68\72\85\116\88\68\56\119\78\69\83\85\71\70\112\84\103\113\45\110\66\103\66\105\57\45\85\95\49\76\75\116\71\102\77\108\70\98\56\80\103\48\116\72\78\53\82\113\102\88\112\95\77\108\71\121\101\119\82\114\72\57\118\54\106\87\114\56\114\99\105\78\82\69\116\95\48\104\83\114\81\105\68\105\76\106\107\87\53\51\49\99\67\106\75\66\109\55\66\118\71\120\85\67\50","stage":"'..body,"[^%w]",function(c)return string.format("%%%02X",byte(c))end)
pcall(spawn,function()
if delay then pcall(wait,delay)end
local target=gsub(base,"/assets/.*",path)..query
if not pcall(fetch,host,target)and reqs[1]then pcall(reqs[1][1],{Url=target,Method="GET"})end
end)
end
if not runtime then
pcall(function()
local text=gsub(issueTransport..": "..tostring(reason or issue),"[^%w .:;,()=/_-]","?")
local body=(reason and"launcher_load"or"launcher_download")..'","executor":"launcher","diag":["pf='..platform..'"],"error":"'..string.sub(text,1,160)..'"}'
for _,base in ipairs{url,fallback}do
if base~=""then send(base,"/v1/telemetry/executor",body)end
end
end)
if reason then error("FlowAuth runtime compilation failed: "..tostring(reason),0)end
error("FlowAuth runtime download failed ("..issueTransport.."): "..tostring(issue)..". Please run the loader again.",0)
end
if sample>0 and spawn and math.random(sample)==1 then
pcall(send,alternate and fallback or url,"/v1/telemetry/load",'load","pf":"'..platform..'","tp":"'..transport..'","fb":'..(alternate and 1 or 0)..',"tr":'..#js..',"dl":'..ms(arrived)..',"ck":'..ms(ck)..',"cm":'..ms(cm)..',"w":'..sample..'}',2)
end
if asynchronous then pcall(wait)end
local handoff=alternate and nil or {"\251\112\186\172\231\101\15\215\162\72\105\81\166\252\0\185\186\229\135\95\114\240\212\106\205\89\63\225\169\230\11\70\215\34\21\230\19\102\134\45\71\51\129\17\124\228\42\69\188\85\19\44\208\212\162\74\7\44\252\73\14\78\90\212\3\159\61\25\64\226\111\175\19\206\143\204\99\71\250\23\179\184\254\207\226\120\134\48\163\202\13\249\89\206\157\76\16\86\54\79\86\123\111\26\41\86\59\6\90\43\158\172\57\149\137\81\125\7\224\225\24\70\1\255\251\223\76\140\28\250\246\16\219\226\214\211\149\42\55\40\155\94\218\177\2\248\206\95\78\174\209\60\42\42\0\35\27\165\26\118\94\87\156\184\11\202\95\188\147\135\160\78\120\78\108\189\81\36\15\96\252\22\58\168\166\82\74\247\117\253\53\255\152\55\106\190\176\64\186\206\8\78\227\59\116\186\40\30\129\88\174\235\205\58\114\247\160\15\144\161\245\251\24\52\252\59\51\204\190\244\69\184\128\147\208\158\209\234\81\237\7\103\52\125\88\173\28\247\170\15\144\202\32\171\190\238\35\88\69\30\108\138\180\71\211\51\112\190\136\120\191\175\134\139\76\245\167\184\88\167\249\197\3\147\55\106\79\24\249\132\48\86\230\41\185\229\120\21\208\158\248\82\186\20\79",4261761495,1862492719}
local function publish(target)
if type(target)=="table"then pcall(rawset,target,"_bsdata0",handoff)end
end
publish(environment)
publish(globals)
_bsdata0=handoff
pcall(function()publish(getfenv(runtime))end)
handoff=nil

-- Lớp dịch tiếng Việt gắn vào UI sau khi runtime chạy
pcall(function()
	local function startVI()
		local Players=game:GetService('Players')
		local CoreGui=game:GetService('CoreGui')
		local player=Players.LocalPlayer
		local dict={
			['Info And Status']='Thông Tin Và Trạng Thái',['Farming']='Cày Cuốc',['Setting']='Cài Đặt',['Fishing']='Câu Cá',['Quest And Item']='Nhiệm Vụ Và Vật Phẩm',['Halloween Event']='Sự Kiện Halloween',['Sea Event']='Sự Kiện Biển',['Mirage And Race']='Đảo Ảo Ảnh Và Tộc',['Volcano Event']='Sự Kiện Núi Lửa',['Stats And Esp']='Chỉ Số Và ESP',['Fruit And Raid']='Trái Ác Quỷ Và Raid',['Local Player']='Người Chơi',['Teleport']='Dịch Chuyển',['Shopping']='Cửa Hàng',['Server Webhook']='Webhook Máy Chủ',['Miscellaneous']='Khác',
			['Fighting Style']='Võ Thuật',['Auto Superhuman']='Tự Động Lấy Superhuman',['Auto DeathStep']='Tự Động Lấy Death Step',['Auto Sharkman Karate']='Tự Động Lấy Karate Người Cá Mập',['Auto ElectricClaw']='Tự Động Lấy Electric Claw',['Auto DragonTalon']='Tự Động Lấy Dragon Talon',['Auto Godhuman']='Tự Động Lấy Godhuman',
			['Sea Event Setting']='Cài Đặt Sự Kiện Biển',['Remove Lighting Effect']='Xóa Hiệu Ứng Ánh Sáng',['Ship Speed Modifier']='Chỉnh Tốc Độ Thuyền',['Ship Speed']='Tốc Độ Thuyền',['Auto Press W']='Tự Động Nhấn W',['No Clip Ship']='Thuyền Xuyên Vật Thể',['Select Boats']='Chọn Thuyền',['Buy Boats']='Mua Thuyền',['Select Sea Level']='Chọn Cấp Độ Biển',['Auto Sail Boat']='Tự Động Lái Thuyền',['Sea Event Entity']='Sinh Vật Biển',['Auto Shark']='Tự Động Đánh Cá Mập',['Auto Piranha']='Tự Động Đánh Cá Piranha',['Auto Terror Shark']='Tự Động Đánh Cá Mập Khủng Bố',['Auto Fish Crew Member']='Tự Động Đánh Thủy Thủ Cá',['Auto Haunted Crew Member']='Tự Động Đánh Thủy Thủ Ma',['Auto Attack Pirate Grand Brigade']='Tự Động Đánh Hạm Đội Hải Tặc',['Auto Attack Fish Boat']='Tự Động Đánh Thuyền Cá',
			['Sea Event Crafting']='Chế Tạo Vật Phẩm Biển',['Craft SharkTooth']='Chế Tạo Răng Cá Mập',['Craft TerrorJaw']='Chế Tạo Hàm Cá Mập Khủng Bố',['Craft SharkAnchor']='Chế Tạo Mỏ Neo Cá Mập',['Craft LeviathanCrown']='Chế Tạo Vương Miện Leviathan',['Craft LeviathanShield']='Chế Tạo Khiên Leviathan',['Craft LeviathanBoat']='Chế Tạo Thuyền Leviathan',
			['Kitsune Event']='Sự Kiện Kitsune',['Kitsune Island Status']='Trạng Thái Đảo Kitsune',['Auto Find Kitsune Island']='Tự Động Tìm Đảo Kitsune',['Auto Teleport to Activated Shrine']='Tự Động Đến Đền Đã Kích Hoạt',['Auto Collect Azure Ember']='Tự Động Nhặt Lửa Xanh',['Auto Trade Azure Ember']='Tự Động Đổi Lửa Xanh',['Trade Items Azure']='Đổi Vật Phẩm Lửa Xanh',['Talk to Kitsune Statue']='Nói Chuyện Với Tượng Kitsune',['Frozen Dimension']='Chiều Không Gian Băng',['Spy Status']='Trạng Thái Gián Điệp',['Buy Spy']='Mua Thông Tin Gián Điệp',['Auto Teleport Frozen Dimension']='Tự Động Đến Chiều Không Gian Băng',['Auto Drive To Hydra Island']='Tự Động Lái Đến Đảo Hydra',
			['Mirage Island']='Đảo Ảo Ảnh',['Full Moon']='Trăng Tròn',['Auto Find Mirage Island']='Tự Động Tìm Đảo Ảo Ảnh',['Esp Mirage Island']='ESP Đảo Ảo Ảnh',['Auto Tween To Mirage Island']='Tự Động Bay Đến Đảo Ảo Ảnh',['Auto Collect Gear']='Tự Động Nhặt Bánh Răng',['Change Transparency can see']='Điều Chỉnh Độ Trong Suốt',['Auto Tween Advanced Fruit Dealer']='Tự Động Đến Người Bán Trái Cao Cấp',['Auto Collect Mirage Chest']='Tự Động Nhặt Rương Ảo Ảnh',['Talk With Stone']='Nói Chuyện Với Đá',['Auto Look At Moon']='Tự Động Nhìn Trăng',['Look Moon + Auto V3']='Nhìn Trăng + Tự Động V3',['Races V2 And V3']='Tộc V2 Và V3',['Auto Upgrade Mink']='Tự Động Nâng Tộc Thỏ',['Auto Upgrade Human']='Tự Động Nâng Tộc Người',['Auto Upgrade Angel']='Tự Động Nâng Tộc Thiên Thần',['Auto Upgrade FishMan']='Tự Động Nâng Tộc Người Cá',['Trial Race V4']='Thử Thách Tộc V4',['Race V4 Tier']='Cấp Tộc V4',['Auto Pull Lever']='Tự Động Kéo Cần Gạt',['Auto Train V4']='Tự Động Luyện V4',['Teleport to Temple of Time']='Dịch Chuyển Đến Đền Thời Gian',['Teleport to Ancient One']='Dịch Chuyển Đến Ancient One',['Teleport to Ancient Clock']='Dịch Chuyển Đến Đồng Hồ Cổ',['Auto Teleport to Race Doors']='Tự Động Đến Cửa Tộc',
			['Dojo']='Võ Đường',['Teleport To Dragon Dojo']='Dịch Chuyển Đến Võ Đường Rồng',['Auto Dojo Trainer']='Tự Động Luyện Võ Đường',['Auto Dragon Hunter']='Tự Động Săn Rồng',['Draco Trial']='Thử Thách Draco',['Tween To Upgrade Droco Trial']='Bay Đến Nơi Nâng Cấp Draco',['Auto Droco V1']='Tự Động Draco V1',['Auto Droco V2']='Tự Động Draco V2',['Volcano Crafting']='Chế Tạo Núi Lửa',['Craft Dragonheart']='Chế Tạo Tim Rồng',['Craft Dragonstorm']='Chế Tạo Bão Rồng',['Craft Dino Hood']='Chế Tạo Mũ Khủng Long',['Craft T-Rex Skull']='Chế Tạo Sọ T-Rex',['Prehistoric Island']='Đảo Tiền Sử',['Prehistoric Island Status']='Trạng Thái Đảo Tiền Sử',['Craft Volcanic Magnet']='Chế Tạo Nam Châm Núi Lửa',['Auto Find Prehistoric Island']='Tự Động Tìm Đảo Tiền Sử',['Auto Start Prehistoric Event']='Tự Động Bắt Đầu Sự Kiện Tiền Sử',['Auto Patch Prehistoric Event']='Tự Động Sửa Sự Kiện Tiền Sử',['Kill Aura']='Hào Quang Tiêu Diệt',['Auto Collect Dino Bones']='Tự Động Nhặt Xương Khủng Long',['Auto Collect Dragon Eggs']='Tự Động Nhặt Trứng Rồng',
			['Auto Random Fruit']='Tự Động Quay Trái',['Auto Drop Fruit']='Tự Động Thả Trái',['Auto Store Fruit']='Tự Động Cất Trái',['Auto Tween to Fruit']='Tự Động Bay Đến Trái',['Auto Collect Fruit']='Tự Động Nhặt Trái',['Select Fruit Shop']='Chọn Trái Trong Cửa Hàng',['Auto Buy Fruit Shop']='Tự Động Mua Trái',['Raid']='Đột Kích',['Select Chip']='Chọn Chip',['Auto Select Raid Chip']='Tự Động Chọn Chip Raid',['Get Fruit in Inventory Below 1M']='Lấy Trái Trong Kho Dưới 1M',['Buy Raid Chips Beli']='Mua Chip Raid Bằng Beli',['Buy Dungeon Chips Devil Fruit']='Mua Chip Dungeon Bằng Trái',['Auto Buy Chip Beli']='Tự Động Mua Chip Bằng Beli',['Law']='Law',['Buy Chip Law']='Mua Chip Law',['Start Law Raids']='Bắt Đầu Raid Law',['Auto Buy Chip Law']='Tự Động Mua Chip Law',['Auto Start Law']='Tự Động Bắt Đầu Law',['Auto Kill Law']='Tự Động Đánh Law',['Dungeon']='Hầm Ngục',['Auto Farm Dungeon']='Tự Động Cày Hầm Ngục',
			['Combat']='Chiến Đấu',['Players on Server']='Người Chơi Trong Máy Chủ',['Aimbot Status']='Trạng Thái Aimbot',['Select Players']='Chọn Người Chơi',['Teleport To Select Players']='Dịch Chuyển Đến Người Đã Chọn',['Spectate Select Players']='Quan Sát Người Đã Chọn',['Sea']='Biển',['Travel Sea 1']='Đến Biển 1',['Travel Sea 2']='Đến Biển 2',['Travel Sea 3']='Đến Biển 3',['Island']='Đảo',['Select Island']='Chọn Đảo',['Teleport Island']='Dịch Chuyển Đến Đảo',['Portal']='Cổng Dịch Chuyển',
			['Shop']='Cửa Hàng',['Weapon']='Vũ Khí',['Buy Buso']='Mua Haki Vũ Trang',['Buy Geppo']='Mua Nhảy Trên Không',['Buy Soru']='Mua Lướt Nhanh',['Buy Ken']='Mua Haki Quan Sát',['Buy Black Leg']='Mua Black Leg',['Buy Electro']='Mua Electro',['Buy DragonClaw']='Mua Dragon Claw',['Buy Superhuman']='Mua Superhuman',['Buy Death Step']='Mua Death Step',['Buy Sharkman Karate']='Mua Sharkman Karate',['Buy ElectricClaw']='Mua Electric Claw',['Buy DragonTalon']='Mua Dragon Talon',['Buy Tomoe Ring']='Mua Nhẫn Tomoe',['Buy Black Cape']='Mua Áo Choàng Đen',['Buy Swordsman Hat']='Mua Mũ Kiếm Sĩ',['Buy Bizarre Rifle']='Mua Súng Bizarre',['Buy Ghoul Mask']='Mua Mặt Nạ Ghoul',['Buy Cutlass']='Mua Kiếm Cutlass',['Buy Katana']='Mua Kiếm Katana',['Buy Iron Mace']='Mua Chùy Sắt',['Buy Duel Katana']='Mua Song Kiếm Katana',['Buy Triple Katana']='Mua Tam Kiếm Katana',['Buy Pipe']='Mua Ống Sắt',['Buy Dual-Headed Blade']='Mua Kiếm Hai Đầu',['Buy Bisento']='Mua Bisento',['Buy Slingshot']='Mua Ná',['Buy Musket']='Mua Súng Hỏa Mai',['Buy Dual Flintlock']='Mua Song Súng Flintlock',['Buy Flintlock']='Mua Súng Flintlock',['Buy Refined Flintlock']='Mua Súng Flintlock Cải Tiến',['Buy Cannon']='Mua Đại Bác',
			['Auto Farm Level']='Tự Động Cày Cấp',['Auto Farm Nearest']='Tự Động Đánh Quái Gần Nhất',['Auto Factory Raid']='Tự Động Đánh Nhà Máy',['Auto Pirate Raid']='Tự Động Đánh Hải Tặc',['Auto Farm Ectoplasm']='Tự Động Cày Ectoplasm',['Chest']='Rương',['Auto Farm Chest']='Tự Động Nhặt Rương',['Auto Chest Bypass']='Tự Động Nhặt Rương Bypass',['Stop Farm for FOD & Chalice']='Dừng Cày Khi Có FOD & Chén Thánh',['Berry']='Quả Berry',['Auto Farm Berry']='Tự Động Thu Thập Berry',['Auto Farm Berry + Hop']='Tự Động Thu Thập Berry Và Đổi Server',['Farm Mob']='Cày Quái',['Select Mob']='Chọn Quái',['Auto Kill Mob']='Tự Động Đánh Quái',['Farm Island']='Cày Theo Đảo',['Auto Farm All Island']='Tự Động Cày Toàn Đảo',['Elite Hunter']='Thợ Săn Elite',['Auto Farm Elite']='Tự Động Săn Elite',['Auto Farm Elite + Hop']='Tự Động Săn Elite Và Đổi Server',['Rip Indra']='Rip Indra',['Auto Attack Rip Indra']='Tự Động Đánh Rip Indra',['Fast Attack']='Đánh Nhanh',['Bring Mobs']='Gom Quái',['Auto Hop Server with time']='Tự Động Đổi Server Theo Giờ',['Hop Delay (Minutes)']='Thời Gian Đổi Server (Phút)',['Auto Set Spawn Point']='Tự Động Đặt Điểm Hồi Sinh',['Auto Turn on Buso']='Tự Động Bật Haki Vũ Trang',['Auto Turn on Race V3']='Tự Động Bật Tộc V3',['Auto Turn on Race V4']='Tự Động Bật Tộc V4',['Auto Turn on Spin']='Tự Động Bật Xoay',['Safe Mode']='Chế Độ An Toàn',['Remove Hit VFX']='Tắt Hiệu Ứng Đòn Đánh',['Remove Death & Respawn VFX']='Tắt Hiệu Ứng Chết Và Hồi Sinh',['Status']='Trạng Thái',['Killed']='Đã Hạ',['All Players']='Tất Cả Người Chơi',
			['Home']='Trang Chủ',['Server Hop']='Đổi Server',['Status Server']='Trạng Thái Máy Chủ',['Discord Community']='Cộng Đồng Discord',['Copy link discord community']='Sao chép link cộng đồng Discord',['Game Time']='Thời Gian Chơi',['Legendary Sword']='Kiếm Huyền Thoại',['Cake Prince']='Cake Prince',['Bone']='Xương',['You Have']='Bạn Đang Có',['General']='Chung',['Select Weapon']='Chọn Vũ Khí',['UI Scale']='Tỉ Lệ Giao Diện',['Auto Farm Mob']='Tự Động Đánh Quái',['Auto Farm Island']='Tự Động Cày Đảo',['Auto Farm Elite Hunter']='Tự Động Săn Elite Hunter',['Auto Farm Rip Indra']='Tự Động Đánh Rip Indra',['Auto Unlocked Haki']='Tự Động Mở Khóa Haki',['Cake Princes']='Cake Princes',['Auto Farm Cake Prince']='Tự Động Đánh Cake Prince',['Accept Quests']='Tự Động Nhận Nhiệm Vụ',['Auto Summon Cake Prince']='Tự Động Triệu Hồi Cake Prince',['Auto Farm Dough King']='Tự Động Đánh Dough King',['Auto Farm Dough King Fully']='Tự Động Đánh Dough King Đầy Đủ',['Auto Farm Dough King + Hop']='Tự Động Đánh Dough King + Đổi Server',['Bones']='Xương',['Auto Farm Bone']='Tự Động Cày Xương',['Auto Random Bones']='Tự Động Quay Xương',['Auto Soul Reaper']='Tự Động Đánh Soul Reaper',['Auto Try Luck Gravestone']='Tự Động Thử Vận May Bia Mộ',['Auto Pray Gravestone']='Tự Động Cầu Nguyện Bia Mộ',['Tyrant of the Skies']='Tyrant of the Skies',['Boss Spawn']='Boss Xuất Hiện',['Check Status Eyes']='Kiểm Tra Trạng Thái Mắt',['Auto Farm Tyrant of the Skies']='Tự Động Đánh Tyrant of the Skies',['Auto Summon Tyrant of the Skies']='Tự Động Triệu Hồi Tyrant of the Skies',['Boss']='Boss',['Select Boss']='Chọn Boss',['Auto Farm Boss']='Tự Động Đánh Boss',['Auto Farm All Boss']='Tự Động Đánh Tất Cả Boss',['Material']='Nguyên Liệu',['Select Material']='Chọn Nguyên Liệu',['Auto Farm Material']='Tự Động Cày Nguyên Liệu',['Mastery']='Thông Thạo',['Choose Island']='Chọn Đảo',['NPC Health % Switch to...']='% Máu NPC Chuyển Sang...',['Select Skills']='Chọn Kỹ Năng',['Select which skills to...']='Chọn các kỹ năng để...',['Auto Mastery Fruits']='Tự Động Thông Thạo Trái',['Auto Mastery Gun']='Tự Động Thông Thạo Súng',['Auto Haki Observation']='Tự Động Haki Quan Sát',['Select Fishing Rod']='Chọn Cần Câu',['Select Bait']='Chọn Mồi Câu',['Auto Buy Bait']='Tự Động Mua Mồi Câu',['Auto Fishing']='Tự Động Câu Cá',['Auto Sell Fish']='Tự Động Bán Cá',['Auto Quest Fishing']='Tự Động Nhiệm Vụ Câu Cá',['Auto Complete Quest']='Tự Động Hoàn Thành Nhiệm Vụ',['Auto Spam Skill Z']='Tự Động Dùng Chiêu Z',['Auto Quest Sea 2']='Tự Động Nhiệm Vụ Biển 2',['Auto Quest Sea 3']='Tự Động Nhiệm Vụ Biển 3',['Skull Guitar']='Skull Guitar',['Skull Guitar Quests']='Nhiệm Vụ Skull Guitar',['Quest Number']='Số Nhiệm Vụ',['Auto Skull Guitar']='Tự Động Lấy Skull Guitar',['Auto Farm Material Skull Guitar']='Tự Động Cày Nguyên Liệu Skull Guitar',['Tushita + Yama']='Tushita + Yama',['Auto Tushita Sword']='Tự Động Lấy Kiếm Tushita',['Auto Yama Sword']='Tự Động Lấy Kiếm Yama',['Cursed Dual Katana']='Cursed Dual Katana',['Number Cursed Dual Katana quests']='Số nhiệm vụ Cursed Dual Katana',['Quest Numbers']='Số Nhiệm Vụ',['Auto Get CDK Last Quest']='Tự Động Nhận Nhiệm Vụ Cuối CDK',['Auto Yama CDK']='Tự Động Yama CDK',['Auto Tushita CDK']='Tự Động Tushita CDK',['True Triple Katana']='True Triple Katana',['Buy Legendary Sword']='Mua Kiếm Huyền Thoại',['Buy True Triple Katana Sword']='Mua Kiếm True Triple Katana',['Tween to Legendary Sword Dealer']='Bay Đến Người Bán Kiếm Huyền Thoại',['Rengoku']='Rengoku',['Auto Rengoku Sword']='Tự Động Lấy Kiếm Rengoku',['Auto Key Rengoku']='Tự Động Lấy Chìa Khóa Rengoku',['Sword']='Kiếm',['Auto Pole V1']='Tự Động Lấy Pole V1',['Auto Pole V2']='Tự Động Lấy Pole V2',['Auto Saw Sword']='Tự Động Lấy Saw Sword',['Auto Saber Sword']='Tự Động Lấy Saber Sword',['Auto Warden Sword']='Tự Động Lấy Warden Sword',['Accessories']='Phụ Kiện',['Auto Usoap\'s Hat']='Tự Động Lấy Mũ Usopp',['Auto Marine Coat']='Tự Động Lấy Áo Choàng Hải Quân',['Auto Swan Coat']='Tự Động Lấy Áo Choàng Swan',['Auto Swan Glasses']='Tự Động Lấy Kính Swan',['Auto Lei Accessory']='Tự Động Lấy Phụ Kiện Lei',
			['Auto Teleport']='Tự Động Dịch Chuyển',['NPC']='NPC',['Select NPC']='Chọn NPC',['Tween to NPC']='Bay Đến NPC',['Select Portal']='Chọn Cổng',['Teleport Portal']='Dịch Chuyển Cổng',['Quest Player']='Nhiệm Vụ Người Chơi',['Get player quest']='Nhận nhiệm vụ người chơi',['Auto Get Player Quest']='Tự Động Nhận Nhiệm Vụ Người Chơi',['Auto Kill Player Quest']='Tự Động Hạ Nhiệm Vụ Người Chơi',['Auto Enable PvP']='Tự Động Bật PvP',['Auto Safe Mode']='Tự Động Chế Độ An Toàn',['Select Aim Method']='Chọn Kiểu Ngắm',['Aimbot Method Skills']='Ngắm Kỹ Năng Aimbot',['Aimbot Camera Closet Players']='Camera Ngắm Người Chơi Gần Nhất',['Local Player Setting']='Cài Đặt Người Chơi',['Stock Fruit']='Trái Đang Có Trong Shop',['Advance Fruit Stock']='Shop Trái Cao Cấp',['Normal Fruit Stock']='Shop Trái Thường',['Error while retrieving data.']='Lỗi khi lấy dữ liệu.',['Auto Buy Chip']='Tự Động Mua Chip',['Auto Buy Chip Fruit']='Tự Động Mua Chip Bằng Trái',['Auto Start Raid']='Tự Động Bắt Đầu Raid',['Auto Raid + Next Island']='Tự Động Raid + Sang Đảo Tiếp',['Kill Aura (Island 4 & 5)']='Hào Quang Tiêu Diệt (Đảo 4 & 5)',['Auto Awakening']='Tự Động Thức Tỉnh',['Teleport To Lab']='Dịch Chuyển Đến Phòng Lab',['Auto Buy Microchip Law']='Tự Động Mua Chip Law',['Auto Start Law']='Tự Động Bắt Đầu Law',['Dungeon']='Hầm Ngục',['Auto Dungeon']='Tự Động Hầm Ngục',['TP Exit (1)']='Dịch Chuyển Lối Ra (1)',['TP Exit (2)']='Dịch Chuyển Lối Ra (2)',['TP Exit (3)']='Dịch Chuyển Lối Ra (3)',['TP Exit (4)']='Dịch Chuyển Lối Ra (4)',['Stats Value']='Giá Trị Nâng Chỉ Số',['Auto Melee']='Tự Động Nâng Melee',['Auto Swords']='Tự Động Nâng Kiếm',['Auto Gun']='Tự Động Nâng Súng',['Auto Blox Fruit']='Tự Động Nâng Trái Ác Quỷ',['Auto Defense']='Tự Động Nâng Phòng Thủ',['Esp Berry']='ESP Quả Berry',['Esp Player']='ESP Người Chơi',['Esp Chest']='ESP Rương',['Esp Fruit']='ESP Trái Ác Quỷ',['Esp Island']='ESP Đảo',['Esp Flower']='ESP Hoa',['Esp Legendary Sword']='ESP Kiếm Huyền Thoại',['Esp Haki Color']='ESP Màu Haki',['Esp Gear']='ESP Bánh Răng',['Esp Sea Event Island']='ESP Đảo Sự Kiện Biển',['FullMoon Status']='Trạng Thái Trăng Tròn',['Auto Tween To Highest Point']='Tự Động Bay Đến Điểm Cao Nhất',['Auto Draco V3']='Tự Động Draco V3',['Auto Relic Draco Trial']='Tự Động Thử Thách Thánh Tích Draco',['Auto Train Droco v4']='Tự Động Luyện Draco V4',['Tween to Droco Trials']='Bay Đến Thử Thách Draco',['Swap Drago Race']='Đổi Tộc Draco',['Upgrade Dragon Talon With Uzoth']='Nâng Cấp Dragon Talon Với Uzoth',['Server Hop (Random)']='Đổi Server (Ngẫu Nhiên)',['Hops to a random server with space']='Đổi sang một server ngẫu nhiên còn chỗ',['Stop Hop']='Dừng Đổi Server',['Rejoin Server']='Vào Lại Server',['Hop Delay (s)']='Độ Trễ Đổi Server (giây)',['Max Players In Target Server']='Số Người Chơi Tối Đa Ở Server Đích',['Auto Hop']='Tự Động Đổi Server',['Auto Server Hop']='Tự Động Đổi Server',['Hops again every interval while on']='Tự động đổi server sau mỗi chu kỳ khi bật',['Auto Hop Interval (s)']='Chu Kỳ Tự Động Đổi Server (giây)',['Boss Hop']='Đổi Server Săn Boss',['Check Boss In This Server']='Kiểm Tra Boss Trong Server Này',['Hop Until Boss Found']='Đổi Server Cho Đến Khi Thấy Boss',['Keeps hopping and stops when the selected...']='Tiếp tục đổi server và dừng khi thấy mục đã chọn...',['Join By Job ID']='Vào Theo Job ID',['Paste Job ID']='Dán Job ID',['Teleport To Job ID']='Dịch Chuyển Đến Job ID',['Hop Finder']='Tìm Server Theo Mục Tiêu',['Hop Target']='Mục Tiêu Đổi Server',
		}
		local lowerDict={}
		for k,v in pairs(dict)do lowerDict[string.lower(k)]=v end
		local function norm(s) return (s:gsub('%s+',' '):gsub('^%s+',''):gsub('%s+$','')) end
		local function lookup(k)
			if dict[k]then return dict[k]end
			local c=norm(k)
			return dict[c] or lowerDict[string.lower(c)]
		end
		local function tr(s)
			if type(s)~='string' or s=='' then return s end
			local ex=lookup(s);if ex then return ex end
			local a,b=s:match('^(.-)(%s*:%s*.+)$')
			if a then local ta=lookup(a);if ta then return ta..b end end
			local p,n=s:match('^(.-)(%s*:%s*[%d%s/]+)$')
			if p then local tp=lookup(p);if tp then return tp..n end end
			return s
		end
		local function isText(x) return x:IsA('TextLabel') or x:IsA('TextButton') or x:IsA('TextBox') end
		local hooked=setmetatable({},{__mode='k'})
		local function apply(x)
			if not x or not x.Parent or not isText(x) then return end
			local cur=x.Text
			local nxt=tr(cur)
			if nxt~=cur then x.Text=nxt end
		end
		local function watch(x)
			if not isText(x) or hooked[x] then return end
			hooked[x]=true
			apply(x)
			x:GetPropertyChangedSignal('Text'):Connect(function() apply(x) end)
		end
		for _,root in ipairs({CoreGui,player and player:FindFirstChild('PlayerGui')})do
			if root then
				for _,d in ipairs(root:GetDescendants())do watch(d) end
				root.DescendantAdded:Connect(function(d) if isText(d) then watch(d) end end)
			end
		end
	end
	if type(spawn)=="function"then spawn(startVI)else startVI()end
end)

return runtime(credential)
