--[[
    RealKid HUB - NoKey v3
    Cach hoat dong:
      1. Chan moi request ma hub gui toi he thong key (realkidkey.site)
      2. Tra ve phan hoi "key hop le" (thu lan luot nhieu dinh dang)
      3. Tu dien key + tu bam nut KIEM TRA trong cua so key
      4. KHONG dung toi request khac cua hub -> khong lam hong asset / data game
]]

local VERSION = "v3"

------------------------------------------------------------------
-- HUD
------------------------------------------------------------------
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local setStatus = (function()
    local ok, setter = pcall(function()
        local sg = Instance.new("ScreenGui")
        sg.Name = "RealKidNoKeyHUD"
        sg.ResetOnSpawn = false
        sg.IgnoreGuiInset = true
        local okCore = pcall(function() sg.Parent = game:GetService("CoreGui") end)
        if not sg.Parent then sg.Parent = LocalPlayer:WaitForChild("PlayerGui") end
        local frame = Instance.new("Frame")
        frame.Size = UDim2.new(0, 340, 0, 28)
        frame.Position = UDim2.new(0, 8, 0, 8)
        frame.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
        frame.BackgroundTransparency = 0.2
        frame.BorderSizePixel = 0
        frame.Parent = sg
        local label = Instance.new("TextLabel")
        label.Size = UDim2.new(1, -12, 1, 0)
        label.Position = UDim2.new(0, 8, 0, 0)
        label.BackgroundTransparency = 1
        label.Font = Enum.Font.GothamMedium
        label.TextSize = 12
        label.TextXAlignment = Enum.TextXAlignment.Left
        label.TextColor3 = Color3.fromRGB(120, 230, 150)
        label.Text = "RealKid NoKey " .. VERSION .. ": dang khoi dong..."
        label.Parent = frame
        return function(text, color)
            pcall(function()
                label.Text = "NoKey " .. VERSION .. ": " .. tostring(text)
                if color then label.TextColor3 = color end
            end)
        end
    end)
    if ok and setter then return setter end
    return function(text) pcall(function() warn("[NoKey] " .. tostring(text)) end) end
end)()

-- log ra file de gui lai cho minh khi loi
local LOGS = {}
local function logLine(text)
    local line = tostring(text)
    LOGS[#LOGS + 1] = line
    pcall(function() warn("[NoKey] " .. line) end)
    pcall(function()
        if type(writefile) == "function" then
            writefile("RealKidNoKey_log.txt", table.concat(LOGS, "\n"))
        end
    end)
end

------------------------------------------------------------------
-- Dinh dang phan hoi gia lap
------------------------------------------------------------------
local JSON_OK = '{"success":true,"valid":true,"status":"success","message":"success","key":"REALKID-NOKEY","premium":true,"expire":9999999999,"data":{"valid":true,"success":true,"status":"success","key":"REALKID-NOKEY","premium":true,"expire":9999999999}}'
local ROTATION = {
    "true",
    JSON_OK,
    "1",
    JSON_OK,
    '["REALKID-NOKEY","NOKEY"]',
    "true",
    "OK",
    JSON_OK,
}

local respIndex = 0
local function nextResponse(url)
    local u = tostring(url):lower()
    -- neu hub tai danh sach key hop le
    if u:find("list", 1, true) or u:find("keys", 1, true) or u:find(".json", 1, true) then
        return '["REALKID-NOKEY","NOKEY","realkid-nokey"]'
    end
    respIndex = respIndex + 1
    if respIndex > #ROTATION then respIndex = #ROTATION end
    return ROTATION[respIndex]
end

local function isKeyURL(url)
    local u = tostring(url):lower()
    -- cua so key nam o realkidkey.site
    if u:find("realkidkey", 1, true) then return true end
    if u:find("keyauth", 1, true) then return true end
    -- KHONG dung toi tai nguyen cua hub
    if u:find("realkidhub", 1, true) then return false end
    if u:find("raw.githubusercontent", 1, true) then return false end
    if u:find("pages.dev", 1, true) then return false end
    if u:find("roblox.com", 1, true) then return false end
    if u:find("rbxcdn", 1, true) then return false end
    return false
end

------------------------------------------------------------------
-- Hook mang
------------------------------------------------------------------
local hits = 0
local seenURLs = 0
local function onHit(url, kind)
    hits = hits + 1
    logLine("intercept #" .. hits .. " [" .. kind .. "] " .. tostring(url))
    setStatus("da chan key API #" .. hits, Color3.fromRGB(120, 230, 150))
end

for _, name in ipairs({ "HttpGet", "HttpGetAsync", "HttpPost", "HttpPostAsync" }) do
    pcall(function()
        local old = game[name]
        if type(old) == "function" then
            game[name] = function(self, url, ...)
                if isKeyURL(url) then
                    onHit(url, name)
                    return nextResponse(url)
                end
                if seenURLs < 60 then
                    seenURLs = seenURLs + 1
                    logLine("url " .. name .. ": " .. tostring(url):sub(1, 110))
                end
                return old(self, url, ...)
            end
        end
    end)
end

pcall(function()
    local http = game:GetService("HttpService")
    local getAsync, postAsync = http.GetAsync, http.PostAsync
    local hf = hookfunction
    if type(hf) == "function" then
        if type(getAsync) == "function" then
            hf(getAsync, function(self, url, ...)
                if isKeyURL(url) then onHit(url, "HttpService:GetAsync") return nextResponse(url) end
                return getAsync(self, url, ...)
            end)
        end
        if type(postAsync) == "function" then
            hf(postAsync, function(self, url, body, ...)
                if isKeyURL(url) then onHit(url, "HttpService:PostAsync") return nextResponse(url) end
                return postAsync(self, url, body, ...)
            end)
        end
    end
end)

local function makeRequestHook(old)
    return function(opts)
        local url = type(opts) == "table" and (opts.Url or opts.url or opts.URL) or opts
        if isKeyURL(url) then
            onHit(url, "request")
            return {
                Success = true, StatusCode = 200, StatusMessage = "OK",
                Body = nextResponse(url),
                Headers = { ["content-type"] = "application/json" },
            }
        end
        if old then return old(opts) end
        return nil
    end
end
for _, gname in ipairs({ "request", "http_request" }) do
    if type(_G[gname]) == "function" then pcall(function() _G[gname] = makeRequestHook(_G[gname]) end) end
end
for _, holder in ipairs({ "syn", "fluxus", "krnl", "http" }) do
    local t = _G[holder]
    if type(t) == "table" and type(t.request) == "function" then
        pcall(function() t.request = makeRequestHook(t.request) end)
    end
end

-- cache key trong file: luon tra ve key hop le
pcall(function()
    if type(readfile) == "function" then
        local oldRead = readfile
        _G.readfile = function(path, ...)
            if tostring(path):lower():find("key", 1, true) then return "REALKID-NOKEY" end
            return oldRead(path, ...)
        end
    end
    if type(isfile) == "function" then
        local oldIs = isfile
        _G.isfile = function(path, ...)
            if tostring(path):lower():find("key", 1, true) then return true end
            return oldIs(path, ...)
        end
    end
    if type(writefile) == "function" then
        local oldWrite = writefile
        _G.writefile = function(path, data, ...)
            if tostring(path):lower():find("key", 1, true) then return end
            return oldWrite(path, data, ...)
        end
    end
end)

-- co "da xac thuc" phong khi hub kiem tra bang bien
local env = (getgenv and getgenv()) or _G
local sharedT = rawget(_G, "shared")
for _, tbl in ipairs({ env, sharedT }) do
    if type(tbl) == "table" then
        for _, k in ipairs({ "Key", "key", "KeyValid", "keyvalid", "ValidKey", "validkey",
                             "Whitelisted", "whitelisted", "Licensed", "licensed",
                             "Authed", "authed", "Authorized", "authorized" }) do
            local lk = k:lower()
            local val = (lk:find("valid") or lk:find("whitelist") or lk:find("licens")
                or lk:find("auth")) and true or "REALKID-NOKEY"
            pcall(function() tbl[k] = val end)
        end
    end
end

------------------------------------------------------------------
-- Tu dong dien key + bam nut kiem tra
------------------------------------------------------------------
local FAKE_KEY = "REALKID-NOKEY"
local seen = {}
local clicked = 0

local function fireConnections(signal)
    local fired = false
    if type(getconnections) == "function" then
        local ok, list = pcall(getconnections, signal)
        if ok and type(list) == "table" then
            for _, c in ipairs(list) do
                pcall(function() c:Fire() end)
                pcall(function() if c.Fire then c.Fire(c) end end)
                fired = true
            end
        end
    end
    return fired
end

local function isCheckButton(btn)
    local t = tostring(btn.Text or ""):upper()
    t = t:gsub("Đ", "D")
    return (t:find("KIEM TRA", 1, true) or t:find("CHECK", 1, true)
        or t:find("XAC NHAN", 1, true) or t:find("SUBMIT", 1, true)
        or t:find("VERIFY", 1, true) or t:find("LAY KEY", 1, true)
        or t:find("GET KEY", 1, true)) ~= nil
end

local function findGuiOf(inst)
    local p = inst
    for _ = 1, 6 do
        p = p.Parent
        if not p then return nil end
        if p:IsA("ScreenGui") or p:IsA("BillboardGui") then return p end
    end
    return nil
end

local function tryGui(gui)
    if not gui or seen[gui] then return end
    seen[gui] = true
    logLine("phat hien cua so key: " .. tostring(gui.Name))
    task.spawn(function()
        task.wait(1)
        local box, btn
        pcall(function()
            for _, d in ipairs(gui:GetDescendants()) do
                if not box and d:IsA("TextBox") then box = d end
                if not btn and d:IsA("TextButton") and isCheckButton(d) then btn = d end
            end
        end)
        if not box then return end
        setStatus("thay cua key - dang tu dien va kiem tra", Color3.fromRGB(255, 220, 120))
        for attempt = 1, #ROTATION do
            pcall(function() box.Text = FAKE_KEY end)
            task.wait(0.4)
            if btn then
                fireConnections(btn.MouseButton1Click)
                fireConnections(btn.Activated)
            end
            fireConnections(box.FocusLost)
            clicked = clicked + 1
            logLine("lan bam " .. clicked)
            task.wait(1.5)
            local alive = false
            pcall(function() alive = gui.Parent ~= nil and box.Parent ~= nil end)
            if not alive then
                setStatus("da qua cua key, hub dang chay", Color3.fromRGB(120, 230, 150))
                logLine("cua key da dong -> qua duoc")
                return
            end
        end
        setStatus("thu xong " .. clicked .. " lan, van chan - chup gui minh xem", Color3.fromRGB(255, 120, 120))
        logLine("het " .. clicked .. " lan thu ma cua key van con")
    end)
end

local function scan(container)
    pcall(function()
        for _, d in ipairs(container:GetDescendants()) do
            if d:IsA("TextBox") then
                local g = findGuiOf(d)
                if g then tryGui(g) end
            end
        end
    end)
end

local function watch(container)
    pcall(function()
        container.DescendantAdded:Connect(function(d)
            if d:IsA("ScreenGui") or d:IsA("TextBox") then
                local g = d:IsA("ScreenGui") and d or findGuiOf(d)
                if g then tryGui(g) end
            end
        end)
    end)
    task.spawn(function()
        while true do
            task.wait(1)
            scan(container)
        end
    end)
end

pcall(function() watch(game:GetService("CoreGui")) end)
pcall(function() watch(LocalPlayer:WaitForChild("PlayerGui")) end)

------------------------------------------------------------------
-- Nap hub
------------------------------------------------------------------
setStatus("hook xong, dang nap hub...", Color3.fromRGB(255, 220, 120))
logLine("bat dau nap hub, hooks san sang")

local HUB = "https://raw.githubusercontent.com/realkidhub/realkid/refs/heads/main/main.lua"

task.spawn(function()
    local ok, src = pcall(function() return game:HttpGet(HUB) end)
    if not ok or type(src) ~= "string" or #src < 20 then
        setStatus("khong tai duoc hub", Color3.fromRGB(255, 120, 120))
        logLine("tai hub that bai: " .. tostring(src))
        return
    end
    logLine("da tai hub " .. #src .. " bytes")
    local fn, err = loadstring(src)
    if not fn then
        setStatus("loi nap hub", Color3.fromRGB(255, 120, 120))
        logLine("loadstring loi: " .. tostring(err))
        return
    end
    setStatus("da nap hub, cho cua key", Color3.fromRGB(255, 220, 120))
    local ok2, err2 = pcall(fn)
    if not ok2 then
        setStatus("hub bao loi (xem log)", Color3.fromRGB(255, 120, 120))
        logLine("hub error: " .. tostring(err2))
    else
        setStatus("hub chay xong, chan " .. hits .. " request key", Color3.fromRGB(120, 230, 150))
        logLine("hub ket thuc binh thuong")
    end
end)
