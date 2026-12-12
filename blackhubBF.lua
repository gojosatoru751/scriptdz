--[[
    ==========================================================
     BlackHub  –  Standalone (KHONG CAN KEY / NO KEY NEEDED)
     - Keo payload goc tu server, giai ma AHENC roi chay
     - Cache xuong file: lan sau mo len la vao ngay
     - Chong vang: boc pcall, loi chi warn khong sup game
     - Khong co UI nhap key, khong popup thong bao cua loader
    ==========================================================
]]

local CONFIG = {
    ScriptName     = "blackhub",
    ApiBase        = "https://auradt.site/api/autokey/load?script=",
    CacheFile      = "BlackHub_core_cache.lua",
    UseCache       = true,      -- true = doc cache truoc cho nhanh
    CacheMaxHours  = 6,         -- qua so gio nay thi tu tai ban moi
    Verbose        = true,      -- in log ra console (F9)
}

--========================= helpers =========================--
local function log(...)
    if CONFIG.Verbose then
        warn("[BlackHub] " .. table.concat({...}, " "))
    end
end

local function notify(text, dur)
    pcall(function()
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = "BlackHub",
            Text = tostring(text),
            Duration = dur or 4,
        })
    end)
end

local function HttpGet(url)
    local reqFn = (syn and syn.request) or (http and http.request) or http_request or request
    if reqFn then
        local ok, res = pcall(function()
            return reqFn({
                Url = url, url = url,
                Method = "GET", method = "GET",
                Headers = { ["User-Agent"] = "AuraHub-RobloxClient/2.0" },
            })
        end)
        if ok and res then
            local body = res.Body or res.body
            if body and body ~= "" then return true, body end
        end
    end
    local ok, body = pcall(function() return game:HttpGet(url, true) end)
    return ok and body ~= nil and body ~= "", body
end

local function GetHWID()
    local id = ""
    pcall(function()
        if gethwid then
            id = tostring(gethwid())
        elseif identifyexecutor and getgenv and getgenv().gethwid then
            id = tostring(getgenv().gethwid())
        elseif game:GetService("RbxAnalyticsService") then
            id = tostring(game:GetService("RbxAnalyticsService"):GetClientId())
        end
    end)
    if id == "" or id == "nil" then
        pcall(function()
            local plr = game:GetService("Players").LocalPlayer
            id = tostring(plr and plr.UserId or "UNKNOWN_DEVICE")
        end)
    end
    return id ~= "" and id or "UNKNOWN_DEVICE"
end

local function RandomSessionKey()
    local seed = tostring(math.random(100000, 999999))
    local clock = 0
    pcall(function() clock = math.floor((os.clock() or 1) * 1000) end)
    return "nk" .. seed .. tostring(clock)
end

-- Giai ma kieu RC4 bien the ma loader dung: cipher = (plain + keystream) % 256
local function HexDecrypt(hexStr, key)
    local keyLen = #key
    if keyLen == 0 then return hexStr end

    local S = {}
    for i = 0, 255 do S[i] = i end
    local j = 0
    for i = 0, 255 do
        j = (j + S[i] + string.byte(key, (i % keyLen) + 1)) % 256
        S[i], S[j] = S[j], S[i]
    end

    local si, sj = 0, 0
    local out, buf, bufLen = {}, {}, 0
    local len = #hexStr
    for i = 1, len - 1, 2 do
        local encByte = tonumber(string.sub(hexStr, i, i + 1), 16)
        if not encByte then break end
        si = (si + 1) % 256
        sj = (sj + S[si]) % 256
        S[si], S[sj] = S[sj], S[si]
        local kByte = S[(S[si] + S[sj]) % 256]
        bufLen = bufLen + 1
        buf[bufLen] = string.char((encByte - kByte) % 256)
        if bufLen >= 4096 then
            out[#out + 1] = table.concat(buf)
            buf, bufLen = {}, 0
        end
    end
    if bufLen > 0 then out[#out + 1] = table.concat(buf) end
    return table.concat(out)
end

--========================= cache ==========================--
local function CacheRead()
    if not (readfile and isfile) then return nil end
    local ok, exists = pcall(isfile, CONFIG.CacheFile)
    if not ok or not exists then return nil end
    local rok, content = pcall(readfile, CONFIG.CacheFile)
    if not rok or not content or #content < 1000 then return nil end
    local stamp = 0
    local s = string.match(content, "^%-%-@(%d+)\n")
    if s then stamp = tonumber(s) or 0 end
    return content, stamp
end

local function CacheWrite(code)
    if not writefile then return false end
    local stamp = 0
    pcall(function() stamp = os.time() end)
    local ok = pcall(function()
        writefile(CONFIG.CacheFile, "--@" .. tostring(stamp) .. "\n" .. code)
    end)
    return ok
end

--========================= fetch ==========================--
local function FetchCore()
    local sessionKey = RandomSessionKey()
    local url = CONFIG.ApiBase .. CONFIG.ScriptName
        .. "&key=FREE_NO_KEY"
        .. "&hwid=" .. tostring(GetHWID())
        .. "&session_key=" .. sessionKey

    log("dang tai script tu server...")
    local ok, body = HttpGet(url)
    if not ok or not body or #body < 200 then
        return nil, "khong ket noi duoc server"
    end

    -- server tra JSON bao loi (key het han / khoa thiet bi...)
    if string.sub(body, 1, 1) == "{" then
        local msg = body
        pcall(function()
            local data = game:GetService("HttpService"):JSONDecode(body)
            msg = tostring(data.message or data.error or body)
        end)
        return nil, msg
    end

    if string.sub(body, 1, 6) ~= "AHENC:" then
        -- khong ma hoa -> dung truc tiep
        return body
    end

    -- giai ma bang chinh session_key vua gui
    local hex = string.gsub(string.sub(body, 7), "%s", "")
    log("dang giai ma payload (" .. tostring(math.floor(#hex / 2048)) .. " KB)...")
    local code = HexDecrypt(hex, sessionKey)
    if not code or #code < 1000 then
        return nil, "giai ma that bai"
    end
    return code
end

--========================== run ===========================--
local function Execute(code)
    local loader = loadstring or load
    local fn, err = loader(code)
    if type(fn) ~= "function" then
        return false, tostring(err)
    end
    local ok, runErr = pcall(fn)
    if not ok then
        return false, tostring(runErr)
    end
    return true
end

local function Main()
    local cached, stamp = nil, 0
    if CONFIG.UseCache then
        cached, stamp = CacheRead()
    end

    local fresh = false
    if cached then
        local now = 0
        pcall(function() now = os.time() end)
        fresh = (now > 0 and stamp > 0 and (now - stamp) < CONFIG.CacheMaxHours * 3600)
        log(fresh and "dung cache trong may" or "cache cu, se thu tai ban moi")
    end

    local code, fetchErr

    if cached and fresh then
        code = cached
    else
        code, fetchErr = FetchCore()
        if code then
            CacheWrite(code)
        elseif cached then
            log("tai that bai (" .. tostring(fetchErr) .. ") -> dung cache cu")
            code = cached
            fetchErr = nil
        end
    end

    if not code then
        notify("Khong tai duoc script: " .. tostring(fetchErr))
        return
    end

    local ok, err = Execute(code)
    if ok then
        log("chay thanh cong")
        return
    end

    -- loi lan 1: neu dang dung cache thi bo cache, tai lai roi thu tiep
    if cached and fresh then
        log("loi khi chay tu cache, tai lai ban moi...")
        local freshCode = FetchCore()
        if freshCode then
            CacheWrite(freshCode)
            local ok2, err2 = Execute(freshCode)
            if ok2 then return end
            warn("[BlackHub] Hub bao loi: " .. tostring(err2))
            notify("Hub bao loi, xem F9")
            return
        end
    end

    warn("[BlackHub] Hub bao loi: " .. tostring(err))
    notify("Hub bao loi, xem F9 (console)")
end

pcall(Main)
