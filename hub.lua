--[[
    Universal Hub v12.0 (Uncut - Part 1)
]]
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local UIS = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")
local HttpService = game:GetService("HttpService")
local TweenService = game:GetService("TweenService")
local LP = Players.LocalPlayer

local CONFIG_FILE = "UniversalHub_Config.json"
local Config = { Mode = "Mobile", Theme = "Brown" }
if isfile and isfile(CONFIG_FILE) then
    local ok, data = pcall(readfile, CONFIG_FILE)
    if ok then
        local success, decoded = pcall(function() return HttpService:JSONDecode(data) end)
        if success and decoded then
            Config.Mode = decoded.Mode or "Mobile"
            Config.Theme = decoded.Theme or "Brown"
        end
    end
end
local function saveConfig() if writefile then pcall(writefile, CONFIG_FILE, HttpService:JSONEncode(Config)) end end

local Themes = {
    Brown = { Main = Color3.fromRGB(40, 25, 15), Sidebar = Color3.fromRGB(50, 30, 18), Header = Color3.fromRGB(60, 40, 20), Button = Color3.fromRGB(200, 80, 20), ButtonOn = Color3.fromRGB(50, 200, 50), Text = Color3.fromRGB(255, 200, 150), Stroke = Color3.fromRGB(255, 150, 50) },
    Purple = { Main = Color3.fromRGB(12, 12, 16), Sidebar = Color3.fromRGB(15, 15, 20), Header = Color3.fromRGB(20, 20, 28), Button = Color3.fromRGB(120, 80, 255), ButtonOn = Color3.fromRGB(50, 255, 150), Text = Color3.fromRGB(240, 240, 255), Stroke = Color3.fromRGB(255, 100, 255) },
    Blue = { Main = Color3.fromRGB(10, 20, 30), Sidebar = Color3.fromRGB(15, 25, 40), Header = Color3.fromRGB(20, 35, 55), Button = Color3.fromRGB(50, 150, 255), ButtonOn = Color3.fromRGB(50, 255, 150), Text = Color3.fromRGB(200, 230, 255), Stroke = Color3.fromRGB(100, 200, 255) }
}
local T = Themes[Config.Theme] or Themes.Brown

for _, name in ipairs({"UniversalHub"}) do
    local old = CoreGui:FindFirstChild(name)
    if old then old:Destroy() end
end

local loadGui = Instance.new("ScreenGui", CoreGui)
loadGui.Name = "UniversalHub"
loadGui.ResetOnSpawn = false
loadGui.IgnoreGuiInset = true
local loadFrame = Instance.new("Frame", loadGui)
loadFrame.Size = UDim2.new(1, 0, 1, 0); loadFrame.BackgroundColor3 = Color3.fromRGB(60, 40, 20)
loadFrame.BackgroundTransparency = 0.3; loadFrame.BorderSizePixel = 0
local logo = Instance.new("Frame", loadFrame)
logo.Size = UDim2.new(0, 80, 0, 80); logo.Position = UDim2.new(0.5, -40, 0.4, -40)
logo.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Instance.new("UICorner", logo).CornerRadius = UDim.new(0, 12)
local logoHole = Instance.new("Frame", logo)
logoHole.Size = UDim2.new(0, 30, 0, 30); logoHole.Position = UDim2.new(0.5, -15, 0.5, -15)
logoHole.BackgroundColor3 = Color3.fromRGB(60, 40, 20)
Instance.new("UICorner", logoHole).CornerRadius = UDim.new(0, 6)

task.spawn(function() while logo.Parent do logo.Rotation = logo.Rotation + 3; task.wait(0.01) end end)
task.spawn(function()
    while loadFrame.Parent do
        local particle = Instance.new("Frame", loadFrame)
        particle.Size = UDim2.new(0, 4, 0, 4); particle.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        particle.Position = UDim2.new(math.random(), 0, -0.05, 0)
        Instance.new("UICorner", particle).CornerRadius = UDim.new(1, 0)
        TweenService:Create(particle, TweenInfo.new(math.random(1, 3), Enum.EasingStyle.Linear), {Position = UDim2.new(particle.Position.X.Scale, 0, 1.05, 0), BackgroundTransparency = 1}):Play()
        task.delay(3, function() if particle then particle:Destroy() end end)
        task.wait(0.1)
    end
end)
task.wait(1.5)
loadGui:Destroy()
local gui = Instance.new("ScreenGui", CoreGui)
gui.Name = "UniversalHub"; gui.ResetOnSpawn = false; gui.IgnoreGuiInset = true
-- Keep the hub above other interface layers, including the pill-shaped overlay.
gui.DisplayOrder = 1000000
gui.ZIndexBehavior = Enum.ZIndexBehavior.Global
local main = Instance.new("Frame", gui)
local mainSize = Config.Mode == "Mobile" and UDim2.new(0, 340, 0, 260) or UDim2.new(0, 500, 0, 300)
local sideWidth = Config.Mode == "Mobile" and 95 or 120
main.Size = mainSize
main.Position = UDim2.new(0.5, -mainSize.X.Offset/2, 0.5, -mainSize.Y.Offset/2)
main.BackgroundColor3 = T.Main; main.Active = true; main.ClipsDescendants = true
main.Parent = gui
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 12)
local ms = Instance.new("UIStroke", main); ms.Color = T.Stroke; ms.Thickness = 2

local header = Instance.new("Frame", main)
header.Size = UDim2.new(1, 0, 0, 40); header.BackgroundColor3 = T.Header; header.BorderSizePixel = 0; header.ZIndex = 10000
Instance.new("UICorner", header).CornerRadius = UDim.new(0, 12)
local title = Instance.new("TextLabel", header)
title.Size = UDim2.new(1, -170, 1, 0); title.Position = UDim2.new(0, 14, 0, 0)
title.BackgroundTransparency = 1; title.Text = "⚡ UNIVERSAL HUB"; title.TextColor3 = T.Text; title.Font = Enum.Font.Code; title.TextSize = 14; title.ZIndex = 10001
title.TextXAlignment = Enum.TextXAlignment.Left

local function makeHeaderBtn(text, posX, color)
    local btn = Instance.new("TextButton", header)
    btn.Size = UDim2.new(0, 26, 0, 26); btn.Position = UDim2.new(1, posX, 0, 7)
    btn.BackgroundColor3 = Color3.fromRGB(40, 40, 40); btn.Text = text; btn.TextColor3 = color
    btn.Font = Enum.Font.GothamBold; btn.TextSize = 13; btn.ZIndex = 10002; btn.Visible = true
    btn.Active = true; btn.Selectable = true
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
    return btn
end

local settingsBtn = makeHeaderBtn("⚙", -128, T.Text)
local lockBtn = makeHeaderBtn("🔓", -96, T.Text)
local minBtn  = makeHeaderBtn("—", -64, T.Text)
local closeBtn = makeHeaderBtn("✕", -32, Color3.fromRGB(255, 115, 115))
closeBtn.MouseButton1Click:Connect(function() gui:Destroy() end)

local sidebar = Instance.new("Frame", main)
sidebar.Size = UDim2.new(0, sideWidth, 1, -40); sidebar.Position = UDim2.new(0, 0, 0, 40)
sidebar.BackgroundColor3 = T.Sidebar; sidebar.BorderSizePixel = 0
local sideLayout = Instance.new("UIListLayout", sidebar); sideLayout.Padding = UDim.new(0, 4); sideLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
local sidePad = Instance.new("UIPadding", sidebar); sidePad.PaddingTop = UDim.new(0, 10)
local content = Instance.new("Frame", main)
content.Size = UDim2.new(1, -(sideWidth + 5), 1, -45); content.Position = UDim2.new(0, sideWidth, 0, 42)
content.BackgroundTransparency = 1
local pages = {}

local function createTab(id, name)
    local btn = Instance.new("TextButton", sidebar)
    btn.Size = UDim2.new(0, sideWidth - 10, 0, 28); btn.BackgroundColor3 = T.Button
    btn.Text = name; btn.TextColor3 = Color3.fromRGB(255, 255, 255); btn.Font = Enum.Font.GothamBold; btn.TextSize = 11
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
    local page = Instance.new("ScrollingFrame", content)
    page.Size = UDim2.new(1, 0, 1, 0); page.BackgroundTransparency = 1
    page.ScrollBarThickness = 3; page.Visible = false; page.CanvasSize = UDim2.new(0,0,0,0); page.AutomaticCanvasSize = Enum.AutomaticSize.Y
    local pageLayout = Instance.new("UIListLayout", page); pageLayout.Padding = UDim.new(0, 6)
    pages[id] = page
    btn.MouseButton1Click:Connect(function()
        for _, p in pairs(pages) do p.Visible = false end
        page.Visible = true
    end)
    return page
end
-- DEAD RAILS TAB
local drPage = createTab("dr", "🩸 Dead Rails")
local shieldBtn = Instance.new("TextButton", drPage)
shieldBtn.Size = UDim2.new(1, -10, 0, 30); shieldBtn.BackgroundColor3 = T.Button
shieldBtn.Text = "SUN SHIELD: OFF"; shieldBtn.TextColor3 = Color3.new(1,1,1); shieldBtn.Font = Enum.Font.GothamBold
Instance.new("UICorner", shieldBtn).CornerRadius = UDim.new(0, 6)
local isShielded, shieldPart = false, nil
shieldBtn.MouseButton1Click:Connect(function()
    isShielded = not isShielded
    if isShielded then
        shieldBtn.Text = "SUN SHIELD: ON"; shieldBtn.BackgroundColor3 = T.ButtonOn
        shieldPart = Instance.new("Part", Workspace); shieldPart.Size = Vector3.new(50, 2, 50)
        shieldPart.Transparency = 0.5; shieldPart.Color = Color3.fromRGB(255, 150, 50); shieldPart.Anchored = true; shieldPart.CanCollide = true
    else
        shieldBtn.Text = "SUN SHIELD: OFF"; shieldBtn.BackgroundColor3 = T.Button
        if shieldPart then shieldPart:Destroy(); shieldPart = nil end
    end
end)
RunService.Heartbeat:Connect(function()
    if isShielded and shieldPart and LP.Character and LP.Character:FindFirstChild("HumanoidRootPart") then
        shieldPart.CFrame = LP.Character.HumanoidRootPart.CFrame * CFrame.new(0, 8, 0)
    end
end)

local instaKillBtn = Instance.new("TextButton", drPage)
instaKillBtn.Size = UDim2.new(1, -10, 0, 30); instaKillBtn.BackgroundColor3 = T.Button
instaKillBtn.Text = "MAX DAMAGE (INSTA-KILL)"; instaKillBtn.TextColor3 = Color3.new(1,1,1); instaKillBtn.Font = Enum.Font.GothamBold
Instance.new("UICorner", instaKillBtn).CornerRadius = UDim.new(0, 6)
instaKillBtn.MouseButton1Click:Connect(function()
    local targets = {}
    if LP.Character then for _, v in pairs(LP.Character:GetDescendants()) do table.insert(targets, v) end end
    if LP:FindFirstChild("Backpack") then for _, v in pairs(LP.Backpack:GetDescendants()) do table.insert(targets, v) end end
    for _, obj in pairs(targets) do
        if obj:IsA("NumberValue") or obj:IsA("IntValue") then
            if string.find(string.lower(obj.Name), "damage") or string.find(string.lower(obj.Name), "dmg") then
                obj.Value = 999999999999
            end
        end
    end
end)

-- RIVALS TAB
local rivalsPage = createTab("rivals", "🔫 Rivals")
local aimBtn = Instance.new("TextButton", rivalsPage)
aimBtn.Size = UDim2.new(1, -10, 0, 30); aimBtn.BackgroundColor3 = T.Button
aimBtn.Text = "SNAP AIMBOT: OFF"; aimBtn.TextColor3 = Color3.new(1,1,1); aimBtn.Font = Enum.Font.GothamBold
Instance.new("UICorner", aimBtn).CornerRadius = UDim.new(0, 6)
local isAiming = false
aimBtn.MouseButton1Click:Connect(function()
    isAiming = not isAiming
    if isAiming then aimBtn.Text = "SNAP AIMBOT: ON"; aimBtn.BackgroundColor3 = T.ButtonOn
    else aimBtn.Text = "SNAP AIMBOT: OFF"; aimBtn.BackgroundColor3 = T.Button end
end)
RunService.RenderStepped:Connect(function()
    if not isAiming or not LP.Character then return end
    local cam = Workspace.CurrentCamera
    local center = Vector2.new(cam.ViewportSize.X/2, cam.ViewportSize.Y/2)
    local closest, shortest = nil, math.huge
    for _, m in pairs(Workspace:GetDescendants()) do
        if m:IsA("Model") and m ~= LP.Character then
            local h = m:FindFirstChildOfClass("Humanoid")
            local p = m:FindFirstChild("Head") or m:FindFirstChild("HumanoidRootPart")
            if h and p and h.Health > 0 then
                local scr, on = cam:WorldToViewportPoint(p.Position)
                if on then
                    local d = (Vector2.new(scr.X, scr.Y) - center).Magnitude
                    if d < shortest then shortest = d; closest = p end
                end
            end
        end
    end
    if closest then cam.CFrame = cam.CFrame:Lerp(CFrame.new(cam.CFrame.Position, closest.Position), 0.9) end
end)

local espBtn = Instance.new("TextButton", rivalsPage)
espBtn.Size = UDim2.new(1, -10, 0, 30); espBtn.BackgroundColor3 = T.Button
espBtn.Text = "PLAYER ESP: OFF"; espBtn.TextColor3 = Color3.new(1,1,1); espBtn.Font = Enum.Font.GothamBold
Instance.new("UICorner", espBtn).CornerRadius = UDim.new(0, 6)
local isEsp = false
local highlights = {}
espBtn.MouseButton1Click:Connect(function()
    isEsp = not isEsp
    if isEsp then espBtn.Text = "PLAYER ESP: ON"; espBtn.BackgroundColor3 = T.ButtonOn
    else espBtn.Text = "PLAYER ESP: OFF"; espBtn.BackgroundColor3 = T.Button
        for _, h in pairs(highlights) do if h then h:Destroy() end end
        highlights = {}
    end
end)
RunService.Heartbeat:Connect(function()
    if not isEsp then return end
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LP and plr.Character and not highlights[plr.Character] then
            local hl = Instance.new("Highlight", plr.Character)
            hl.FillColor = Color3.fromRGB(255, 50, 50)
            highlights[plr.Character] = hl
        end
    end
end)
-- CUSTOM FLY TAB
local flyPage = createTab("fly", "🚀 Custom Fly")
local flyBtn = Instance.new("TextButton", flyPage)
flyBtn.Size = UDim2.new(1, -10, 0, 30); flyBtn.BackgroundColor3 = T.Button
flyBtn.Text = "PLATFORM FLY: OFF"; flyBtn.TextColor3 = Color3.new(1,1,1); flyBtn.Font = Enum.Font.GothamBold
Instance.new("UICorner", flyBtn).CornerRadius = UDim.new(0, 6)
local isFlying, flyPart, bodyPos, bodyGyro = false, nil, nil, nil
local currentSpeed = 3
local goingUp, goingDown = false, false
flyBtn.MouseButton1Click:Connect(function()
    isFlying = not isFlying
    if isFlying then
        flyBtn.Text = "PLATFORM FLY: ON"; flyBtn.BackgroundColor3 = T.ButtonOn
        flyPart = Instance.new("Part", Workspace)
        flyPart.Size = Vector3.new(8, 1, 8); flyPart.Transparency = 0.5; flyPart.Color = Color3.fromRGB(100, 100, 255)
        flyPart.Anchored = true; flyPart.CanCollide = false
        if LP.Character then
            flyPart.CFrame = LP.Character.HumanoidRootPart.CFrame * CFrame.new(0, -3, 0)
            bodyPos = Instance.new("BodyPosition", LP.Character.HumanoidRootPart)
            bodyPos.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
            bodyPos.P = 10000; bodyPos.D = 500; bodyPos.Position = LP.Character.HumanoidRootPart.Position
            bodyGyro = Instance.new("BodyGyro", LP.Character.HumanoidRootPart)
            bodyGyro.MaxTorque = Vector3.new(math.huge, math.huge, math.huge)
            bodyGyro.P = 3000; bodyGyro.D = 500; bodyGyro.CFrame = LP.Character.HumanoidRootPart.CFrame
        end
    else
        flyBtn.Text = "PLATFORM FLY: OFF"; flyBtn.BackgroundColor3 = T.Button
        if flyPart then flyPart:Destroy() end; if bodyPos then bodyPos:Destroy() end; if bodyGyro then bodyGyro:Destroy() end
    end
end)

local speedBox = Instance.new("TextBox", flyPage)
speedBox.Size = UDim2.new(1, -10, 0, 26); speedBox.BackgroundColor3 = T.Header
speedBox.Text = "3"; speedBox.PlaceholderText = "Fly speed (1-100)"
speedBox.TextColor3 = T.Text
speedBox.ClearTextOnFocus = false
Instance.new("UICorner", speedBox).CornerRadius = UDim.new(0, 6)
speedBox.FocusLost:Connect(function()
    local value = tonumber(speedBox.Text)
    if value then
        currentSpeed = math.clamp(value, 1, 100)
        speedBox.Text = tostring(currentSpeed)
    else
        speedBox.Text = tostring(currentSpeed)
    end
end)

local upBtn = Instance.new("TextButton", flyPage)
upBtn.Size = UDim2.new(0.5, -8, 0, 30); upBtn.BackgroundColor3 = Color3.fromRGB(50, 150, 50)
upBtn.Text = "UP"; upBtn.TextColor3 = Color3.new(1,1,1); upBtn.Font = Enum.Font.GothamBold
Instance.new("UICorner", upBtn).CornerRadius = UDim.new(0, 6)

local downBtn = Instance.new("TextButton", flyPage)
downBtn.Size = UDim2.new(0.5, -8, 0, 30); downBtn.Position = UDim2.new(0.5, 3, 0, 0)
downBtn.BackgroundColor3 = Color3.fromRGB(150, 50, 50)
downBtn.Text = "DOWN"; downBtn.TextColor3 = Color3.new(1,1,1); downBtn.Font = Enum.Font.GothamBold
Instance.new("UICorner", downBtn).CornerRadius = UDim.new(0, 6)

upBtn.MouseButton1Down:Connect(function() goingUp = true end)
upBtn.MouseButton1Up:Connect(function() goingUp = false end)
upBtn.MouseLeave:Connect(function() goingUp = false end)
downBtn.MouseButton1Down:Connect(function() goingDown = true end)
downBtn.MouseButton1Up:Connect(function() goingDown = false end)
downBtn.MouseLeave:Connect(function() goingDown = false end)

RunService.Heartbeat:Connect(function()
    if isFlying and flyPart and LP.Character and bodyPos then
        local cam = Workspace.CurrentCamera
        local root = LP.Character:FindFirstChild("HumanoidRootPart")
        local humanoid = LP.Character:FindFirstChildOfClass("Humanoid")
        if not cam or not root or not humanoid or not bodyGyro then return end
        local flatLook = Vector3.new(cam.CFrame.LookVector.X, 0, cam.CFrame.LookVector.Z)
        local moveDir = flatLook.Magnitude > 0.001 and flatLook.Unit or Vector3.zero
        if humanoid.MoveDirection.Magnitude > 0 and moveDir.Magnitude > 0 then
            flyPart.CFrame = flyPart.CFrame + (moveDir * currentSpeed * 0.1)
        end
        if goingUp then flyPart.CFrame = flyPart.CFrame + Vector3.new(0, currentSpeed * 0.5, 0)
        elseif goingDown then flyPart.CFrame = flyPart.CFrame - Vector3.new(0, currentSpeed * 0.5, 0) end
        bodyPos.Position = flyPart.Position + Vector3.new(0, 3, 0)
        bodyGyro.CFrame = CFrame.new(LP.Character.HumanoidRootPart.Position, LP.Character.HumanoidRootPart.Position + moveDir)
    end
end)

-- FTAP TAB
local ftapPage = createTab("ftap", "🥏 FTAP")
local flingBtn = Instance.new("TextButton", ftapPage)
flingBtn.Size = UDim2.new(1, -10, 0, 30); flingBtn.BackgroundColor3 = T.Button
flingBtn.Text = "FLING ALL PLAYERS"; flingBtn.TextColor3 = Color3.new(1,1,1); flingBtn.Font = Enum.Font.GothamBold
Instance.new("UICorner", flingBtn).CornerRadius = UDim.new(0, 6)
flingBtn.MouseButton1Click:Connect(function()
    flingBtn.Text = "FLINGING..."
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LP and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
            task.spawn(function()
                local target = plr.Character
                local part = Instance.new("Part", target)
                part.Size = Vector3.new(50, 50, 50); part.Transparency = 1; part.CanCollide = false; part.Massless = false
                part.CFrame = target.HumanoidRootPart.CFrame
                local weld = Instance.new("WeldConstraint", part); weld.Part0 = target.HumanoidRootPart; weld.Part1 = part
                for _ = 1, 20 do part.CFrame = part.CFrame * CFrame.Angles(math.random(), math.random(), math.random()); task.wait(0.01) end
                task.wait(1); part:Destroy()
            end)
        end
    end
    task.wait(2); flingBtn.Text = "FLING ALL PLAYERS"
end)

-- DA HOOD TAB
local hoodPage = createTab("hood", "💰 Da Hood")
local farmBtn = Instance.new("TextButton", hoodPage)
farmBtn.Size = UDim2.new(1, -10, 0, 30); farmBtn.BackgroundColor3 = T.Button
farmBtn.Text = "AUTO FARM CASH: OFF"; farmBtn.TextColor3 = Color3.new(1,1,1); farmBtn.Font = Enum.Font.GothamBold
Instance.new("UICorner", farmBtn).CornerRadius = UDim.new(0, 6)
farmBtn.MouseButton1Click:Connect(function()
    farmBtn.Text = "AUTO FARM CASH: ON"; farmBtn.BackgroundColor3 = T.ButtonOn
end)

-- SETTINGS TAB
local settingsPage = createTab("settings", "⚙️ Settings")
settingsBtn.MouseButton1Click:Connect(function()
    for _, page in pairs(pages) do page.Visible = false end
    settingsPage.Visible = true
end)
local modeBtn = Instance.new("TextButton", settingsPage)
modeBtn.Size = UDim2.new(1, -10, 0, 30); modeBtn.BackgroundColor3 = T.Button
modeBtn.Text = "Mode: " .. Config.Mode; modeBtn.TextColor3 = Color3.new(1,1,1); modeBtn.Font = Enum.Font.GothamBold
Instance.new("UICorner", modeBtn).CornerRadius = UDim.new(0, 6)
local minimized = false
local function applyMode()
    mainSize = Config.Mode == "Mobile" and UDim2.new(0, 340, 0, 260) or UDim2.new(0, 500, 0, 300)
    sideWidth = Config.Mode == "Mobile" and 95 or 120
    main.Size = minimized and UDim2.new(0, mainSize.X.Offset, 0, 40) or mainSize
    if not minimized then main.Position = UDim2.new(0.5, -mainSize.X.Offset/2, 0.5, -mainSize.Y.Offset/2) end
    sidebar.Size = UDim2.new(0, sideWidth, 1, -40)
    content.Size = UDim2.new(1, -(sideWidth + 5), 1, -45)
    content.Position = UDim2.new(0, sideWidth, 0, 42)
    for _, child in ipairs(sidebar:GetChildren()) do
        if child:IsA("TextButton") then child.Size = UDim2.new(0, sideWidth - 10, 0, 28) end
    end
    pcall(function()
        UIS.MouseIconEnabled = Config.Mode == "PC"
        if Config.Mode == "PC" then UIS.MouseBehavior = Enum.MouseBehavior.Default end
    end)
    modeBtn.Text = "Mode: " .. Config.Mode
end
applyMode()
modeBtn.MouseButton1Click:Connect(function()
    Config.Mode = Config.Mode == "Mobile" and "PC" or "Mobile"
    saveConfig()
    applyMode()
end)

local themeBtn = Instance.new("TextButton", settingsPage)
themeBtn.Size = UDim2.new(1, -10, 0, 30); themeBtn.BackgroundColor3 = T.Button
themeBtn.Text = "Theme: " .. Config.Theme; themeBtn.TextColor3 = Color3.new(1,1,1); themeBtn.Font = Enum.Font.GothamBold
Instance.new("UICorner", themeBtn).CornerRadius = UDim.new(0, 6)
local function applyTheme()
    T = Themes[Config.Theme] or Themes.Brown
    main.BackgroundColor3 = T.Main
    header.BackgroundColor3 = T.Header
    sidebar.BackgroundColor3 = T.Sidebar
    ms.Color = T.Stroke
    title.TextColor3 = T.Text
    for _, obj in ipairs(gui:GetDescendants()) do
        if obj:IsA("TextButton") then
            if obj == lockBtn or obj == minBtn or obj == closeBtn then
                -- Keep header controls distinct.
            elseif obj.Text:find(": ON", 1, true) then
                obj.BackgroundColor3 = T.ButtonOn
            elseif obj ~= upBtn and obj ~= downBtn then
                obj.BackgroundColor3 = T.Button
            end
        elseif obj:IsA("TextBox") then
            obj.BackgroundColor3 = T.Header
            obj.TextColor3 = T.Text
        elseif obj:IsA("TextLabel") then
            obj.TextColor3 = T.Text
        end
    end
    modeBtn.BackgroundColor3 = T.Button
    themeBtn.BackgroundColor3 = T.Button
    themeBtn.Text = "Theme: " .. Config.Theme
end
applyTheme()
themeBtn.MouseButton1Click:Connect(function()
    if Config.Theme == "Brown" then Config.Theme = "Purple"
    elseif Config.Theme == "Purple" then Config.Theme = "Blue"
    else Config.Theme = "Brown" end
    saveConfig()
    applyTheme()
end)
-- CLIENT-SIDE VISUAL PERFORMANCE MODES
local Lighting = game:GetService("Lighting")
local visualMode = "Off"
local originalGlobalShadows = Lighting.GlobalShadows
local savedEffects, savedParts = {}, {}
local function restoreVisuals()
    Lighting.GlobalShadows = originalGlobalShadows
    for obj, old in pairs(savedEffects) do
        if obj and obj.Parent then pcall(function() obj.Enabled = old end) end
    end
    for obj, old in pairs(savedParts) do
        if obj and obj.Parent then
            pcall(function()
                if old.CastShadow ~= nil then obj.CastShadow = old.CastShadow end
                if old.Material ~= nil then obj.Material = old.Material end
                if old.Transparency ~= nil then obj.Transparency = old.Transparency end
            end)
        end
    end
    table.clear(savedEffects); table.clear(savedParts)
end
local function applyVisualMode(mode)
    restoreVisuals()
    visualMode = mode
    if mode == "Off" then return end
    for _, obj in ipairs(Lighting:GetDescendants()) do
        if obj:IsA("PostEffect") then
            savedEffects[obj] = obj.Enabled
            obj.Enabled = false
        end
    end
    Lighting.GlobalShadows = false
    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj:IsA("BasePart") then
            savedParts[obj] = {CastShadow = obj.CastShadow}
            obj.CastShadow = false
            if mode == "Low Graphics" then
                savedParts[obj].Material = obj.Material
                obj.Material = Enum.Material.SmoothPlastic
            end
        elseif obj:IsA("ParticleEmitter") or obj:IsA("Trail") or obj:IsA("Beam") then
            savedEffects[obj] = obj.Enabled
            obj.Enabled = false
        elseif mode == "Low Graphics" and (obj:IsA("Decal") or obj:IsA("Texture")) then
            savedParts[obj] = {Transparency = obj.Transparency}
            obj.Transparency = 1
        end
    end
end
local fpsBtn = Instance.new("TextButton", settingsPage)
fpsBtn.Size = UDim2.new(1, -10, 0, 30); fpsBtn.BackgroundColor3 = T.Button
fpsBtn.Text = "FPS MODE: OFF"; fpsBtn.TextColor3 = Color3.new(1,1,1)
fpsBtn.Font = Enum.Font.GothamBold
Instance.new("UICorner", fpsBtn).CornerRadius = UDim.new(0, 6)
fpsBtn.MouseButton1Click:Connect(function()
    local nextMode = visualMode == "Off" and "Performance" or (visualMode == "Performance" and "Low Graphics" or "Off")
    applyVisualMode(nextMode)
    fpsBtn.Text = "FPS MODE: " .. string.upper(nextMode)
    fpsBtn.BackgroundColor3 = nextMode == "Off" and T.Button or T.ButtonOn
end)


-- Default Tab
pages["dr"].Visible = true

-- DRAGGING & MINIMIZE
local isLocked = false
lockBtn.MouseButton1Click:Connect(function()
    isLocked = not isLocked
    lockBtn.Text = isLocked and "🔒" or "🔓"
    lockBtn.BackgroundColor3 = isLocked and Color3.fromRGB(100, 30, 30) or Color3.fromRGB(40, 40, 40)
end)

local dragging, dragStart, startPos
title.InputBegan:Connect(function(input)
    if isLocked then return end
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true; dragStart = input.Position; startPos = main.Position
    end
end)
UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then dragging = false end
end)
UIS.InputChanged:Connect(function(input)
    if dragging and not isLocked and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

local function setMinimized(value)
    minimized = value
    sidebar.Visible = not value
    content.Visible = not value
    main.Size = value and UDim2.new(0, mainSize.X.Offset, 0, 40) or mainSize
    minBtn.Text = value and "+" or "—"
end
minBtn.MouseButton1Click:Connect(function()
    setMinimized(not minimized)
end)

-- Animate Border Pulse
task.spawn(function()
    while gui.Parent do
        ms.Thickness = 3; task.wait(0.5)
        ms.Thickness = 2; task.wait(0.5)
    end
end)