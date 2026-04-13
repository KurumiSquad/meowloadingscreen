-- me0wscrept Loading Screen — Sharkify Style
-- Place inside StarterGui as a LocalScript
-- Duration: 2 minutes 30 seconds (150 seconds)

local Players       = game:GetService("Players")
local TweenService  = game:GetService("TweenService")
local RunService    = game:GetService("RunService")
local player        = Players.LocalPlayer

-- ══════════════════════════════════════════
--  CONFIG
-- ══════════════════════════════════════════

local LOGO_IMAGE     = "rbxassetid://YOUR_IMAGE_ID_HERE"
local ACCENT         = Color3.fromRGB(168, 85, 247)    -- purple
local ACCENT2        = Color3.fromRGB(120, 60, 210)    -- deeper purple
local BG_COLOR       = Color3.fromRGB(12, 10, 20)
local CARD_COLOR     = Color3.fromRGB(18, 15, 30)
local CARD_BORDER    = Color3.fromRGB(80, 50, 160)
local MUTED          = Color3.fromRGB(100, 85, 140)
local WHITE          = Color3.fromRGB(255, 255, 255)
local SUBTEXT        = Color3.fromRGB(130, 110, 170)

local TOTAL_DURATION = 150  -- 2 min 30 sec

local STEPS = {
    "Initializing modules",
    "Loading assets",
    "Fetching player data",
    "Syncing with server",
    "Spawning character",
}

-- ══════════════════════════════════════════
--  ROOT GUI
-- ══════════════════════════════════════════

local screenGui = Instance.new("ScreenGui")
screenGui.Name            = "me0wscryptLoadingScreen"
screenGui.ResetOnSpawn    = false
screenGui.IgnoreGuiInset  = true
screenGui.DisplayOrder    = 999
screenGui.ZIndexBehavior  = Enum.ZIndexBehavior.Sibling
screenGui.Parent          = player.PlayerGui

-- Full background
local bg = Instance.new("Frame")
bg.Size             = UDim2.new(1, 0, 1, 0)
bg.BackgroundColor3 = BG_COLOR
bg.BackgroundTransparency = 0.15
bg.BorderSizePixel  = 0
bg.Parent           = screenGui

-- ══════════════════════════════════════════
--  TOP NOTIFICATION BAR
-- ══════════════════════════════════════════

local notifBar = Instance.new("Frame")
notifBar.Size             = UDim2.new(0, 340, 0, 44)
notifBar.Position         = UDim2.new(0.5, -170, 0, 12)
notifBar.BackgroundColor3 = Color3.fromRGB(24, 20, 38)
notifBar.BorderSizePixel  = 0
notifBar.Parent           = screenGui

local notifCorner = Instance.new("UICorner")
notifCorner.CornerRadius = UDim.new(0, 10)
notifCorner.Parent = notifBar

local notifStroke = Instance.new("UIStroke")
notifStroke.Color     = Color3.fromRGB(60, 45, 100)
notifStroke.Thickness = 1
notifStroke.Parent    = notifBar

-- Warning icon
local warnIcon = Instance.new("TextLabel")
warnIcon.Size                 = UDim2.new(0, 26, 0, 26)
warnIcon.Position             = UDim2.new(0, 10, 0.5, -13)
warnIcon.BackgroundColor3     = Color3.fromRGB(230, 180, 30)
warnIcon.BorderSizePixel      = 0
warnIcon.Text                 = "!"
warnIcon.TextColor3           = Color3.fromRGB(30, 20, 0)
warnIcon.TextSize             = 14
warnIcon.Font                 = Enum.Font.GothamBold
warnIcon.TextXAlignment       = Enum.TextXAlignment.Center
warnIcon.Parent               = notifBar
local wic = Instance.new("UICorner")
wic.CornerRadius = UDim.new(0, 5)
wic.Parent = warnIcon

-- Notif title
local notifTitle = Instance.new("TextLabel")
notifTitle.Size                 = UDim2.new(1, -48, 0, 16)
notifTitle.Position             = UDim2.new(0, 44, 0, 6)
notifTitle.BackgroundTransparency = 1
notifTitle.RichText             = true
notifTitle.Text                 = '<font color="#ffffff"><b>me0wscrept</b></font><font color="#aaaaaa"> — Loading</font>'
notifTitle.TextSize             = 11
notifTitle.Font                 = Enum.Font.Gotham
notifTitle.TextXAlignment       = Enum.TextXAlignment.Left
notifTitle.Parent               = notifBar

local notifSub = Instance.new("TextLabel")
notifSub.Size                 = UDim2.new(1, -48, 0, 14)
notifSub.Position             = UDim2.new(0, 44, 0, 22)
notifSub.BackgroundTransparency = 1
notifSub.Text                 = "Please wait 2 min 30 sec for the script to load."
notifSub.TextColor3           = MUTED
notifSub.TextSize             = 9
notifSub.Font                 = Enum.Font.Gotham
notifSub.TextXAlignment       = Enum.TextXAlignment.Left
notifSub.Parent               = notifBar

-- ══════════════════════════════════════════
--  MAIN CARD
-- ══════════════════════════════════════════

local CARD_W, CARD_H = 300, 310

local card = Instance.new("Frame")
card.Size             = UDim2.new(0, CARD_W, 0, CARD_H)
card.Position         = UDim2.new(0.5, -CARD_W / 2, 0.5, -CARD_H / 2 + 20)
card.BackgroundColor3 = CARD_COLOR
card.BorderSizePixel  = 0
card.Parent           = screenGui

local cardCorner = Instance.new("UICorner")
cardCorner.CornerRadius = UDim.new(0, 18)
cardCorner.Parent = card

local cardStroke = Instance.new("UIStroke")
cardStroke.Color     = CARD_BORDER
cardStroke.Thickness = 1.5
cardStroke.Parent    = card

-- ── Logo circle ───────────────────────────
local LOGO_SIZE = 80

local logoRing = Instance.new("Frame")
logoRing.Size             = UDim2.new(0, LOGO_SIZE + 8, 0, LOGO_SIZE + 8)
logoRing.Position         = UDim2.new(0.5, -(LOGO_SIZE + 8) / 2, 0, 24)
logoRing.BackgroundColor3 = ACCENT
logoRing.BorderSizePixel  = 0
logoRing.Parent           = card

local lrc = Instance.new("UICorner")
lrc.CornerRadius = UDim.new(1, 0)
lrc.Parent = logoRing

-- Pulse the ring
TweenService:Create(logoRing, TweenInfo.new(1.8, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
    BackgroundColor3 = ACCENT2
}):Play()

local logoInner = Instance.new("Frame")
logoInner.Size             = UDim2.new(0, LOGO_SIZE, 0, LOGO_SIZE)
logoInner.Position         = UDim2.new(0.5, -LOGO_SIZE / 2, 0.5, -LOGO_SIZE / 2)
logoInner.BackgroundColor3 = Color3.fromRGB(30, 20, 50)
logoInner.BorderSizePixel  = 0
logoInner.Parent           = logoRing
local lic = Instance.new("UICorner")
lic.CornerRadius = UDim.new(1, 0)
lic.Parent = logoInner

local logoImg = Instance.new("ImageLabel")
logoImg.Size                   = UDim2.new(0, LOGO_SIZE - 6, 0, LOGO_SIZE - 6)
logoImg.Position               = UDim2.new(0.5, -(LOGO_SIZE - 6) / 2, 0.5, -(LOGO_SIZE - 6) / 2)
logoImg.BackgroundTransparency = 1
logoImg.Image                  = LOGO_IMAGE
logoImg.ScaleType              = Enum.ScaleType.Crop
logoImg.Parent                 = logoRing
local imgc = Instance.new("UICorner")
imgc.CornerRadius = UDim.new(1, 0)
imgc.Parent = logoImg

-- ── Channel name + handle ─────────────────
local NAME_Y = 24 + LOGO_SIZE + 20

local nameLbl = Instance.new("TextLabel")
nameLbl.Size                 = UDim2.new(1, -16, 0, 26)
nameLbl.Position             = UDim2.new(0, 8, 0, NAME_Y)
nameLbl.BackgroundTransparency = 1
nameLbl.Text                 = "me0wscrept"
nameLbl.TextColor3           = WHITE
nameLbl.TextSize             = 20
nameLbl.Font                 = Enum.Font.GothamBold
nameLbl.TextXAlignment       = Enum.TextXAlignment.Center
nameLbl.Parent               = card

local handleLbl = Instance.new("TextLabel")
handleLbl.Size                 = UDim2.new(1, -16, 0, 16)
handleLbl.Position             = UDim2.new(0, 8, 0, NAME_Y + 28)
handleLbl.BackgroundTransparency = 1
handleLbl.Text                 = "@me0wscrept"
handleLbl.TextColor3           = SUBTEXT
handleLbl.TextSize             = 11
handleLbl.Font                 = Enum.Font.Gotham
handleLbl.TextXAlignment       = Enum.TextXAlignment.Center
handleLbl.Parent               = card

-- ── "SCRIPT LOADING" header ───────────────
local SECTION_Y = NAME_Y + 56

local boltLbl = Instance.new("TextLabel")
boltLbl.Size                 = UDim2.new(0, 18, 0, 18)
boltLbl.Position             = UDim2.new(0, 16, 0, SECTION_Y)
boltLbl.BackgroundTransparency = 1
boltLbl.Text                 = "Z"   -- lightning look with Gotham
boltLbl.TextColor3           = Color3.fromRGB(255, 210, 40)
boltLbl.TextSize             = 16
boltLbl.Font                 = Enum.Font.GothamBold
boltLbl.TextXAlignment       = Enum.TextXAlignment.Center
boltLbl.Parent               = card

local sectionLbl = Instance.new("TextLabel")
sectionLbl.Size                 = UDim2.new(1, -44, 0, 18)
sectionLbl.Position             = UDim2.new(0, 36, 0, SECTION_Y)
sectionLbl.BackgroundTransparency = 1
sectionLbl.Text                 = "SCRIPT LOADING"
sectionLbl.TextColor3           = Color3.fromRGB(168, 85, 247)
sectionLbl.TextSize             = 12
sectionLbl.Font                 = Enum.Font.GothamBold
sectionLbl.TextXAlignment       = Enum.TextXAlignment.Left
sectionLbl.Parent               = card

-- Current step text
local stepLbl = Instance.new("TextLabel")
stepLbl.Size                 = UDim2.new(1, -32, 0, 14)
stepLbl.Position             = UDim2.new(0, 16, 0, SECTION_Y + 20)
stepLbl.BackgroundTransparency = 1
stepLbl.Text                 = "Initializing modules..."
stepLbl.TextColor3           = MUTED
stepLbl.TextSize             = 10
stepLbl.Font                 = Enum.Font.Gotham
stepLbl.TextXAlignment       = Enum.TextXAlignment.Left
stepLbl.Parent               = card

-- ── Progress bar ──────────────────────────
local BAR_Y = SECTION_Y + 40

local barBg = Instance.new("Frame")
barBg.Size             = UDim2.new(1, -32, 0, 5)
barBg.Position         = UDim2.new(0, 16, 0, BAR_Y)
barBg.BackgroundColor3 = Color3.fromRGB(40, 30, 65)
barBg.BorderSizePixel  = 0
barBg.ClipsDescendants = true
barBg.Parent           = card
local bbc = Instance.new("UICorner")
bbc.CornerRadius = UDim.new(1, 0)
bbc.Parent = barBg

local barFill = Instance.new("Frame")
barFill.Size             = UDim2.new(0, 0, 1, 0)
barFill.BackgroundColor3 = ACCENT
barFill.BorderSizePixel  = 0
barFill.Parent           = barBg
local bfc = Instance.new("UICorner")
bfc.CornerRadius = UDim.new(1, 0)
bfc.Parent = barFill

-- ── Timer | Percent row ───────────────────
local METRICS_Y = BAR_Y + 10

local timerLbl = Instance.new("TextLabel")
timerLbl.Size                 = UDim2.new(0.5, -8, 0, 20)
timerLbl.Position             = UDim2.new(0, 16, 0, METRICS_Y)
timerLbl.BackgroundTransparency = 1
timerLbl.Text                 = "00:00"
timerLbl.TextColor3           = Color3.fromRGB(180, 160, 220)
timerLbl.TextSize             = 13
timerLbl.Font                 = Enum.Font.GothamBold
timerLbl.TextXAlignment       = Enum.TextXAlignment.Left
timerLbl.Parent               = card

local pctLbl = Instance.new("TextLabel")
pctLbl.Size                 = UDim2.new(0.5, -8, 0, 20)
pctLbl.Position             = UDim2.new(0.5, 8, 0, METRICS_Y)
pctLbl.BackgroundTransparency = 1
pctLbl.Text                 = "0%"
pctLbl.TextColor3           = Color3.fromRGB(180, 160, 220)
pctLbl.TextSize             = 13
pctLbl.Font                 = Enum.Font.GothamBold
pctLbl.TextXAlignment       = Enum.TextXAlignment.Right
pctLbl.Parent               = card

-- ── Dot pagination ────────────────────────
local DOT_Y = BAR_Y + 38
local DOTS_N = 3
local dots = {}

for i = 1, DOTS_N do
    local d = Instance.new("Frame")
    d.Size             = UDim2.new(0, 8, 0, 8)
    d.Position         = UDim2.new(0.5, (i - 2) * 18 - 4, 0, DOT_Y)
    d.BackgroundColor3 = i == 1 and ACCENT or Color3.fromRGB(50, 40, 70)
    d.BorderSizePixel  = 0
    d.Parent           = card
    local dc = Instance.new("UICorner")
    dc.CornerRadius = UDim.new(1, 0)
    dc.Parent = d
    table.insert(dots, d)
end

-- ── Footer ────────────────────────────────
local footerLbl = Instance.new("TextLabel")
footerLbl.Size                 = UDim2.new(1, -16, 0, 14)
footerLbl.Position             = UDim2.new(0, 8, 1, -20)
footerLbl.BackgroundTransparency = 1
footerLbl.RichText             = true
footerLbl.Text                 = '<font color="#6b5f8a">me0wscrept</font><font color="#3d3555">  •  for educational purposes only</font>'
footerLbl.TextSize             = 9
footerLbl.Font                 = Enum.Font.Gotham
footerLbl.TextXAlignment       = Enum.TextXAlignment.Center
footerLbl.Parent               = card

-- ══════════════════════════════════════════
--  ANIMATION LOGIC
-- ══════════════════════════════════════════

-- Dot cycle animation
local dotIdx = 1
local dotConn = RunService.Heartbeat:Connect(function()
    -- handled in timer loop
end)
dotConn:Disconnect()

local activeDot = 1
task.spawn(function()
    while true do
        task.wait(0.8)
        dots[activeDot].BackgroundColor3 = Color3.fromRGB(50, 40, 70)
        activeDot = (activeDot % DOTS_N) + 1
        dots[activeDot].BackgroundColor3 = ACCENT
    end
end)

-- Shimmer on bar
task.spawn(function()
    local shimmer = Instance.new("Frame")
    shimmer.Size             = UDim2.new(0, 50, 1, 0)
    shimmer.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    shimmer.BackgroundTransparency = 0.7
    shimmer.BorderSizePixel  = 0
    shimmer.Parent           = barFill
    local sc = Instance.new("UICorner")
    sc.CornerRadius = UDim.new(1, 0)
    sc.Parent = shimmer

    while true do
        shimmer.Position = UDim2.new(-0.4, 0, 0, 0)
        TweenService:Create(shimmer, TweenInfo.new(1.4, Enum.EasingStyle.Linear), {
            Position = UDim2.new(1.2, 0, 0, 0)
        }):Play()
        task.wait(2.8)
    end
end)

-- Step cycling
local currentStepIdx = 1
local function advanceStep(pct)
    local idx = math.min(math.ceil(pct / 20), #STEPS)
    if idx ~= currentStepIdx then
        currentStepIdx = idx
        stepLbl.Text = STEPS[idx] .. "..."
    end
end

-- Main progress loop
local startTime = os.clock()

task.spawn(function()
    while true do
        task.wait(0.05)
        local elapsed = os.clock() - startTime
        local pct     = math.min((elapsed / TOTAL_DURATION) * 100, 100)

        -- Timer (elapsed shown like 00:06)
        local elapsedSec = math.floor(elapsed)
        local em = math.floor(elapsedSec / 60)
        local es = elapsedSec % 60
        timerLbl.Text = string.format("%02d:%02d", em, es)

        -- Bar
        TweenService:Create(barFill, TweenInfo.new(0.1, Enum.EasingStyle.Linear), {
            Size = UDim2.new(pct / 100, 0, 1, 0)
        }):Play()

        -- Pct
        pctLbl.Text = math.floor(pct) .. "%"

        -- Step
        advanceStep(pct)

        if pct >= 100 then break end
    end

    -- Completion
    stepLbl.Text  = "Complete!"
    timerLbl.Text = string.format("%02d:%02d", math.floor(TOTAL_DURATION / 60), TOTAL_DURATION % 60)
    pctLbl.Text   = "100%"

    for _, d in ipairs(dots) do
        d.BackgroundColor3 = ACCENT
    end

    task.wait(1.5)

    -- Slide up + fade out
    TweenService:Create(card, TweenInfo.new(0.6, Enum.EasingStyle.Quart, Enum.EasingDirection.In), {
        Position             = UDim2.new(0.5, -CARD_W / 2, 0.35, -CARD_H / 2),
        BackgroundTransparency = 1,
    }):Play()
    TweenService:Create(notifBar, TweenInfo.new(0.4, Enum.EasingStyle.Quart), {
        BackgroundTransparency = 1,
    }):Play()
    TweenService:Create(bg, TweenInfo.new(0.7, Enum.EasingStyle.Quart, Enum.EasingDirection.In), {
        BackgroundTransparency = 1,
    }):Play()

    task.wait(0.8)
    screenGui:Destroy()
end)
