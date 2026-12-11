--[[
=====================================================================
  RealKid Hub - BẢN NOKEY
  Không cần nhập key, không cần qua link, chạy thẳng vào hub.
=====================================================================
  Cách dùng: dán cả file này vào executor rồi Execute.
  (Delta / Xeno / Solara / Wave / AWP ... đều chạy được)

  Ghi chú: bản gốc của hub vốn KHÔNG có key system.
  File này giữ nguyên 100% tính năng, đồng thời chặn sẵn mọi
  kiểu kiểm tra key nếu tác giả thêm vào sau này.
=====================================================================
]]

-- ============ 1. Cắm sẵn các biến key ============
do
	local g = getgenv()
	g.Key = g.Key or "NOKEY"
	g.key = g.Key
	g.KeyValid = true
	g.keyvalid = true
	g.KeyChecked = true
	g.Whitelisted = true
	g.HWID = g.HWID or "NOKEY-HWID"
	g.__RealKidNoKey = true
	pcall(function()
		local s = shared
		s.Key = s.Key or "NOKEY"
		s.key = s.Key
		s.KeyValid = true
	end)
end

-- ============ 2. Hàm nhận diện link kiểm tra key ============
local KEY_HINTS = {
	"key", "keysystem", "key-system", "checkkey", "validate",
	"whitelist", "auth", "license", "hwid", "verify", "getkey",
}

local function isKeyRequest(url)
	if type(url) ~= "string" then
		return false
	end
	local low = string.lower(url)
	for _, h in ipairs(KEY_HINTS) do
		if string.find(low, h, 1, true) then
			return true
		end
	end
	return false
end

-- Trả về JSON giả "key hợp lệ" cho mọi endpoint kiểm tra
local OK_BODY = '{"success":true,"valid":true,"result":true,"status":true,'
	.. '"message":"OK","expires":"2099-12-31","data":{"valid":true,"result":true,'
	.. '"status":true,"success":true,"plan":"lifetime","expires":"2099-12-31"}}'

-- ============ 3. Vá các hàm mạng của executor ============
-- 直连替换：在 game 上先试直接赋值，不行再走 hookfunction / metatable
local function hookMethod(methodName)
	local old
	local okGet, v = pcall(function() return game[methodName] end)
	if okGet then old = v end
	if type(old) ~= "function" then
		return
	end

	local function replacement(self, url, ...)
		if isKeyRequest(url) then
			return OK_BODY
		end
		return old(self, url, ...)
	end

	-- 方式 1：直接赋值
	local ok1 = pcall(function()
		game[methodName] = replacement
	end)
	if ok1 then
		return
	end

	-- 方式 2：hookfunction
	if type(hookfunction) == "function" then
		local ok2 = pcall(hookfunction, old, replacement)
		if ok2 then
			return
		end
	end

	-- 方式 3：改元表 __index
	pcall(function()
		if type(getrawmetatable) ~= "function" then
			return
		end
		local mt = getrawmetatable(game)
		if not mt or type(mt.__index) ~= "function" then
			return
		end
		local oi = mt.__index
		if type(setreadonly) == "function" then
			setreadonly(mt, false)
		end
		mt.__index = function(t, k)
			if k == methodName then
				return replacement
			end
			return oi(t, k)
		end
		if type(setreadonly) == "function" then
			setreadonly(mt, true)
		end
	end)
end

local function patchHttpGet()
	hookMethod("HttpGet")
	hookMethod("HttpGetAsync")
end

-- 3.3 request / http_request / syn.request / fluxus.request ...
local function patchRequest(name)
	local holder = getgenv()
	local tbl = nil
	local fld = nil

	if name == "request" or name == "http_request" then
		holder = getgenv()
		fld = name
		local f = rawget(holder, fld)
		if type(f) ~= "function" then
			return
		end
		local wrapper = function(opts, ...)
			local url = nil
			if type(opts) == "table" then
				url = opts.Url or opts.url
			end
			if isKeyRequest(url) then
				return {StatusCode = 200, StatusMessage = "OK", Headers = {}, Body = OK_BODY, Success = true}
			end
			return f(opts, ...)
		end
		pcall(function() holder[fld] = wrapper end)
	else
		local lib = rawget(getgenv(), name)
		if type(lib) == "table" and type(lib.request) == "function" then
			local f = lib.request
			pcall(function()
				lib.request = function(opts, ...)
					local url = nil
					if type(opts) == "table" then
						url = opts.Url or opts.url
					end
					if isKeyRequest(url) then
						return {StatusCode = 200, StatusMessage = "OK", Headers = {}, Body = OK_BODY, Success = true}
					end
					return f(opts, ...)
				end
			end)
		end
	end
end

pcall(patchHttpGet)
for _, n in ipairs({"request", "http_request", "syn", "http", "fluxus"}) do
	pcall(patchRequest, n)
end

-- ============ 4. Chọn script theo game ============
local CDN = "https://cdnrealkidhub.pages.dev/"
local FALLBACK = "https://raw.githubusercontent.com/realkidhub/Games/refs/heads/main/"

local placeId = game.PlaceId
local gameId = game.GameId

local fileName
if placeId == 107778070777162 or placeId == 80978566387592 then
	fileName = "RealKidEgg.lua"          -- Egg game
elseif gameId == 10200395747 then
	fileName = "GaG2.lua"                -- Grow a Garden 2
else
	fileName = "BloxFruits.lua"          -- Blox Fruits / mặc định
end

-- ============ 5. Tải + chạy ============
local function fetch(url)
	local ok, body = pcall(function()
		return game:HttpGet(url)
	end)
	if not ok or type(body) ~= "string" or #body == 0 then
		return nil
	end
	local head = string.sub(body, 1, 60)
	if string.find(head, "404", 1, true) or string.find(head, "<!DOCTYPE", 1, true) or string.find(head, "<html", 1, true) then
		return nil
	end
	return body
end

local src = fetch(CDN .. fileName)
if not src then
	src = fetch(FALLBACK .. fileName)
end

if not src and fileName ~= "BloxFruits.lua" then
	src = fetch(CDN .. "BloxFruits.lua")
	fileName = "BloxFruits.lua (fallback)"
end

if not src then
	warn("[NoKey] Không tải được script. Kiểm tra mạng rồi chạy lại.")
	return
end

local loader = loadstring or load
local chunk, err = loader(src, "RealKid_" .. fileName)
if not chunk then
	warn("[NoKey] Lỗi load script: " .. tostring(err))
	return
end

local okRun, runErr = pcall(chunk)
if not okRun then
	warn("[NoKey] Script báo lỗi: " .. tostring(runErr))
	return
end
