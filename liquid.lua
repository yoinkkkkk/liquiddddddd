[PB NOSPREAD TARGETED V7] BEGIN
Time: 2026-12-23 02:04:26
PlaceId: 122764594952227 | GameId: 7829171002
Executor: Real
LocalPlayer: ink_lov2
decompile: true
getgc: true
getconstants: true
getupvalues: true
getinfo: true
writefile: true

============================================================
[1] EXACT GAME STATE
============================================================
workspace.AllAdminMods = 0
ReplicatedStorage.GameStats = ReplicatedStorage.GameStats
GameStats.NoSpreadRound = false
GameStats.RoundNoSpreadVoteActive = false
GameStats.NoSpreadVote = 
GameStats.State = RoundTime
GameStats.Gamemode = Competitive
GameStats.AllAdminMods = nil

============================================================
[2] PRIORITIZED GAME MODULE SOURCE
============================================================
Prioritized targets: 12
TARGET 01 | PlayerScripts.cf | LocalScript | Players.ink_lov2.PlayerScripts.cf
TARGET 02 | PlayerScripts.dg | LocalScript | Players.ink_lov2.PlayerScripts.dg
TARGET 03 | StarterPlayerScripts.cf | LocalScript | StarterPlayer.StarterPlayerScripts.cf
TARGET 04 | StarterPlayerScripts.dg | LocalScript | StarterPlayer.StarterPlayerScripts.dg
TARGET 05 | SharedEngine.bb | ModuleScript | ReplicatedStorage.SharedEngine.bb
TARGET 06 | SharedEngine.bb.er | ModuleScript | ReplicatedStorage.SharedEngine.bb.er
TARGET 07 | SharedEngine.db | ModuleScript | ReplicatedStorage.SharedEngine.db
TARGET 08 | SharedEngine.df | ModuleScript | ReplicatedStorage.SharedEngine.df
TARGET 09 | SharedEngine.dy | ModuleScript | ReplicatedStorage.SharedEngine.dy
TARGET 10 | SharedEngine.fh | ModuleScript | ReplicatedStorage.SharedEngine.fh
TARGET 11 | SharedEngine.p.ce | ModuleScript | ReplicatedStorage.SharedEngine.p.ce
TARGET 12 | SharedEngine.p.ce.w | ModuleScript | ReplicatedStorage.SharedEngine.p.ce.w

============================================================
SOURCE: PlayerScripts.cf | Players.ink_lov2.PlayerScripts.cf
============================================================
Source length: 871616
SOURCE TRIMMED to 27000 chars
-- Script path: game:GetService("Players").ink_lov2.PlayerScripts.cf
-- Decompile time: 543.99 ms

local v1
local u1619 = require(((game:GetService("ReplicatedStorage")):WaitForChild("SharedEngine")):WaitForChild("ga"))
local u17 = nil

local function v2(a1) -- Line: 4
    return ((a1 + 3.141592653589793) % 6.283185307179586 + 6.283185307179586) % 6.283185307179586
        - 3.141592653589793
end

local u1647 = u1619[22]
local u1675 = u1619[7]
local u1703 = u1619[20]
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = u1647.LocalPlayer
local CurrentCamera = workspace.CurrentCamera

if not CurrentCamera then
    CurrentCamera = workspace:FindFirstChildOfClass("Camera")

    if not CurrentCamera then
        CurrentCamera = workspace:WaitForChild("Camera", 5)
    end
end

CurrentCamera.CameraType = Enum.CameraType.Scriptable
local u1748 = ReplicatedStorage:FindFirstChild("SharedEngine")

if not u1748 then
    u1748 = ReplicatedStorage:WaitForChild("SharedEngine", 5)
end

local u1773 = ReplicatedStorage:FindFirstChild("GameStats")
local u1793 = false
local u63 = false
local u64 = false
local u1817 = false
local u1841 = false
local u67 = nil
local u68 = nil
local u69 = nil
local u1887 = nil

if not u1773 then
    task.spawn(function() -- Line: 4; upvalues: ReplicatedStorage (val), u1773 (ref), u1793 (ref)
        local GameStats = ReplicatedStorage:WaitForChild("GameStats", 30)

        if GameStats then
            u1773 = GameStats
            u1793 = GameStats:GetAttribute("State") == "Preparation"

            ;(GameStats:GetAttributeChangedSignal("State")):Connect(function()
                -- Line: 4
                -- upvalues: u1793 (upval), GameStats (val)
                u1793 = GameStats:GetAttribute("State") == "Preparation"
            end)
        end
    end)
else
    u1793 = u1773:GetAttribute("State") == "Preparation"
    ;(u1773:GetAttributeChangedSignal("State")):Connect(function()
        -- Line: 4
        -- upvalues: u1773 (ref), u1793 (ref), u1817 (ref), u1841 (ref), LocalPlayer (val), u64 (ref), u63 (ref)
        local Attribute = u1773:GetAttribute("State")
        u1793 = Attribute == "Preparation"

        if Attribute == "Preparation" or Attribute == "Warmup" or Attribute == "RoundTime" then
            u1817 = false
            u1841 = false
            local Attribute_2 = LocalPlayer:GetAttribute("Team")

            if Attribute_2 == "CT" or Attribute_2 == "T" then
                local v1 = LocalPlayer:GetAttribute("Health") or 100

                if v1 > 0 and LocalPlayer:GetAttribute("IsDead") ~= true then
                    u64 = false
                    u63 = true

                    if mySlotId then
                        ClientState.IsDead[mySlotId] = false
                        ClientState.Health[mySlotId] = v1
                    end
                end
            end
        end
    end)
end

local eh = require(u1748:WaitForChild("eh"))

local function u1645(a1) -- Line: 4; upvalues: eh (val)
    return eh.HasScope(a1)
end

local ft = require(u1748:WaitForChild("ft"))
local v3 = ft.PlaySpatial
local u1934 = require(u1748:WaitForChild("df"))
local u1958 = require(u1748:WaitForChild("fh"))
local u1982 = require(u1748:WaitForChild("av"))
local u1986 = require(u1748:WaitForChild("ed"))
local u2010 = require(u1748:WaitForChild("bo"))
local u2016 = require(u1748:WaitForChild("bj"))
local u2036 = require(u1748:WaitForChild("b"))
local u2056 = require(u1748:WaitForChild("ad"))
local u2058 = require(u1748:WaitForChild("ep"))
local u2061 = require(u1748:WaitForChild("bb"))
local u2085 = require(u1748:WaitForChild("ay"))
local u2109 = require(u1748:WaitForChild("az"))
local v = require(u1748:WaitForChild("v"))

task.spawn(function() -- Line: 4; upvalues: v (val)
    v:PreloadAll()
end)

local u2157 = require(u1748:WaitForChild("be"))
local v4 = require(u1748:WaitForChild("e"))
local v5 = u1748:WaitForChild("ev")
local u2224 = require(v5:WaitForChild("ef"))
local u2248 = require(v5:WaitForChild("el"))

require(((v5:WaitForChild("s")):WaitForChild("fa")))

local u2272 = require((v5:WaitForChild("dp")):WaitForChild("cl"))
local u2296 = require((v5:WaitForChild("dp")):WaitForChild("bm"))
local u2316 = require((v5:WaitForChild("dd")):WaitForChild("u"))
local dh = require((v5:WaitForChild("dd")):WaitForChild("dh"))
local STAND_BOX = u2224.STAND_BOX
local DUCK_BOX = u2224.DUCK_BOX
local FIXED_DT = u2224.FIXED_DT
local v6 = u2157.SetIgnoreList
local v7 = {u2157()}
local v8 = v7[1]
local u2438 = v7[4]
local v9 = v7[10]
local u2462 = v7[11]()
local u2486 = v7[14]
local u2510 = v7[15]
local u2204 = {}

function v3(a1) -- Line: 4; upvalues: u2204 (val), dh (val)
    local v1 = u2204[a1]

    if not v1 then
        u2204[a1] = (dh.CreateState())
    end

    return v1
end

local u2514 = {}
local v10 = {v4()}
local u2538 = v10[1]
local u2562 = v10[2]
local u2586 = v10[3]
local u2610 = v10[5]
local v11 = v10[6]
local u2634 = v10[8]
local u2658 = v10[10]
local u2682 = v10[12]
local v12 = v10[17]
local u2706 = v10[18]
local v13 = v10[19]

do
    local v14 = v10[20]
    u2514.SetThirdpersonDistance = v10[4]
    u2514.SetVMOffset = v10[7]
    u2514.SetBaseFOV = v10[9]
    u2514.SetScopeConfig = v10[11]
    u2514.SetCameraClipHook = v10[15]
    u2514.SetAspectRatio = v12
    u2514.GetAspectRatio = u2706

    local function Rk(a1)
        -- Line: 4
        -- upvalues: u64 (ref), u63 (ref), u1817 (ref), u1841 (ref), u17 (ref), CurrentCamera (ref), u2538 (ref)
        posX = a1.X
        posY = a1.Y
        posZ = a1.Z
        prevPosX = a1.X
        prevPosY = a1.Y
        prevPosZ = a1.Z
        visualErrorX = 0
        visualErrorY = 0
        visualErrorZ = 0
        velX = 0
        velY = 0
        velZ = 0
        camPitch = 0
        camYaw = 0
        camRoll = 0
        vpX = 0
        vpY = 0
        vpZ = 0
        apX = 0
        apY = 0
        apZ = 0
        u64 = false
        u63 = true
        u1817 = false
        u1841 = false
        ClientState.IsDeathCamActive = false

        if mySlotId then
            ClientState.IsDead[mySlotId] = false
            ClientState.Health[mySlotId] = 100
        end

        if u17 then
            u17.DoubleTapIsCharging = false
            u17.DoubleTapChargedTicks = 0
            u17.DoubleTapShifting = false
        end

        if localCollide then
            local u48 = CFrame.new(a1 + Vector3.new(0, 2.5, 0))
            localCollide.CFrame = u48

            if localCollide.Parent then
                pcall(function() -- Line: 4; upvalues: u48 (val)
                    localCollide.Parent:PivotTo(u48)
                end)
            end
        end

        CurrentCamera = workspace.CurrentCamera or CurrentCamera

        if CurrentCamera then
            CurrentCamera.CameraType = Enum.CameraType.Scriptable
            local v1 = u2538(a1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0)
            CurrentCamera.CFrame = v1
            CurrentCamera.Focus = v1
        end
    end

    if v14 then
        v14(function() -- Line: 4; upvalues: LocalPlayer (val), Rk (val)
            local Characters = workspace:FindFirstChild("Characters")
            local Character = Characters and Characters:FindFirstChild(LocalPlayer.Name)
                or LocalPlayer.Character
            local _localCollide = Character and Character:FindFirstChild("Collide") or localCollide
            local v1 = if LocalPlayer:GetAttribute("Team") ~= "T" then
                Vector3.new(-224.47000122070312, 838, -542.9000244140625)
            else
                Vector3.new(-334.1199951171875, 845, -759.4299926757812)

            Rk(if not _localCollide then v1 else if not ((math.abs(_localCollide.Position.Y)) < 5000) then v1 else _localCollide.Position)
        end)
    end
end

local u2180 = require(u1748:WaitForChild("ds"))
u2180.Init()

local u2729 = u1934.GetUnreliableEvent()
local u2752 = u1934.GetReliableEvent()
local u2775 = 0
local u2818 = nil
local u2841 = nil
local u2864 = nil
local u2887 = nil
local da = require(u1748:WaitForChild("da"))

function da.OnLocalJumped(a1) -- Line: 4; upvalues: u2180 (val)
    if u2180 and u2180.OnLocalPlayerJump then
        u2180.OnLocalPlayerJump(a1)
    end
end

function da.OnLocalLanded(a1) -- Line: 4; upvalues: u2180 (val)
    if u2180 and u2180.OnLocalPlayerLand then
        u2180.OnLocalPlayerLand(a1)
    end
end

local EnumToId = eh.EnumToId
local IdToEnum = eh.IdToEnum
local u2958 = require(u1748:WaitForChild("en"))
local u2980 = true
local u3002 = false
local u3024 = true
local u3046 = false
local u3068 = false
local u409 = false
local u410 = 0

u2316.SetMovementOptions(u2980, u3002, u3024, u3046, u3068)

local u419 = false
local u420 = nil

local function RB(a1)
    -- Line: 4
    -- upvalues: u419 (ref), u2058 (val), u409 (ref), u410 (ref), u17 (ref), u3024 (ref), u3046 (ref), u2316 (val)
    -- upvalues: u2980 (ref), u3002 (ref), u3068 (ref), u420 (ref), u1934 (val)
    local v1, v2, v3
    u419 = false
    local v4 = if not u2058 or u2058.Overrides.Yaw == nil then
        u410
    else
        math.round((math.deg(u2058.Overrides.Yaw)))
    local YawModifier_2 = if not u2058 or u2058.Overrides.YawModifier == nil then
        u17 and u17.AntiAimYawModifier
    else
        if type(u2058.Overrides.YawModifier) ~= "string" then
            u17 and u17.AntiAimYawModifier
        else
            u2058.Overrides.YawModifier
    local v5 = 0

    if YawModifier_2 == "Center" or YawModifier_2 == "Jitter" then
        v5 = 1
    elseif YawModifier_2 == "Offset" then
        v5 = 2
    elseif YawModifier_2 == "Random" then
        v5 = 3
    elseif YawModifier_2 == "Spin" then
        v5 = 4
    elseif YawModifier_2 == "3-Way" then
        v5 = 5
    elseif YawModifier_2 == "5-Way" then
        v5 = 6
    end

    local FakeLagLimit = if not u2058 then
        if not u2058 then
            if not u17 then 0 else if u17.FakeLag ~= true then 0 else u17.FakeLagLimit or 14
        else
            if not u2058.IsFakeLagActive() then
                if not u17 then
                    0
                else
                    if u17.FakeLag ~= true then 0 else u17.FakeLagLimit or 14
            else
                u2058.GetFakeLagLimit()
    else
        if not u2058.GetConfiguredFakeLagLimit then
            if not u2058 then
                if not u17 then
                    0
                else
                    if u17.FakeLag ~= true then 0 else u17.FakeLagLimit or 14
            else
                if not u2058.IsFakeLagActive() then
                    if not u17 then
                        0
                    else
                        if u17.FakeLag ~= true then 0 else u17.FakeLagLimit or 14
                else
                    u2058.GetFakeLagLimit()
        else
            u2058.GetConfiguredFakeLagLimit()
    local v6 = u17 and u17.DoubleTapIsCharging == true
    local v7 = u17 and u17.GetFakeDuckActive and u17.GetFakeDuckActive() or false

    if not u17 then
        v3 = false
    else
        v3 = true

        if u17.AntiAimAtTargets ~= true then
            v3 = false
        end
    end

    local AntiAimYawModifierOffset = u17 and u17.AntiAimYawModifierOffset or 0
    local v8 = u17 and u17.AutoStop == true
    local AutoStopOptions = v8

    if AutoStopOptions then
        AutoStopOptions = false

        if u17.RagebotWantsAutoStop == true then
            AutoStopOptions = u17.AutoStopOptions and u17.AutoStopOptions.IfAir == true
        end
    end

    local v9 = u3024 or v8
    v8 = u3046 or AutoStopOptions == true

    u2316.SetMovementOptions(u2980, u3002, v9, v8, u3068)
    u2316.SetFakeLagUi(FakeLagLimit)

    local v10 = if not u2058 then 0 else u2058.GetFakePitchAngle()
    local v11 = if not u2058 then 0 else u2058.GetRollAngle()
    local format = string.format
    local v12 = tostring(u2980)
    local v13 = tostring(u3002)
    local v14 = tostring(v9)
    local v15 = tostring(if not u2058 then u409 else u2058.IsYawActive())
    local v16 = tostring(v8)
    local v17 = tostring(v3)
    local v18 = tostring(v6)
    local v19 = tostring(v7)
    local v20 = u3068
    local v21 = format("%s_%s_%s_%s_%d_%s_%s_%d_%d_%d_%s_%s_%d_%d_%d_%s", v12, v13, v14, v15, v4, v16, v17, v5, AntiAimYawModifierOffset, FakeLagLimit, v18, v19, if not u2058 then 0 else u2058.GetExtendedAngles(), v10, v11, (tostring(v20)))

    if a1 == true then
        u420 = nil
    end

    if not a1 and v21 == u420 then
        return
    end

    u420 = v21
    u1934.SendMoveConfig(u2980, u3002, v9, v1, v4, v8, v3, v5, AntiAimYawModifierOffset, FakeLagLimit, v6, v7, v2, v10, v11, u3068)
end

local function u2795(a1, a2) -- Line: 4; upvalues: RB (val), u420 (ref), u419 (ref)
    if a1 == true then
        RB(a2)
        return
    end

    if a2 == true then
        u420 = nil
    end

    if not u419 then
        u419 = true
        task.defer(RB)
    end
end

if u2058 then
    u2058.SyncMoveConfig = u2795
end

function u2514.SetBhopEnabled(a1)
    -- Line: 4
    -- upvalues: u2980 (ref), u2316 (val), u3002 (ref), u3024 (ref), u3046 (ref), u3068 (ref), u2795 (ref)
    u2980 = true
    u2316.SetMovementOptions(true, u3002, u3024, u3046, u3068)
    u2795()
end

function u2514.GetBhopEnabled() -- Line: 4
    return true
end

function u2514.SetWasdStrafeEnabled(a1)
    -- Line: 4
    -- upvalues: u3002 (ref), u2316 (val), u2980 (ref), u3024 (ref), u3046 (ref), u3068 (ref), u2795 (ref)
    u3002 = a1
    u2316.SetMovementOptions(u2980, a1, u3024, u3046, u3068)
    u2795()
end

function u2514.GetWasdStrafeEnabled() -- Line: 4; upvalues: u3002 (ref)
    return u3002
end

function u2514.SetFastStopEnabled(a1)
    -- Line: 4
    -- upvalues: u3024 (ref), u2316 (val), u2980 (ref), u3002 (ref), u3046 (ref), u3068 (ref), u2795 (ref)
    u3024 = a1
    u2316.SetMovementOptions(u2980, u3002, a1, u3046, u3068)
    u2795()
end

function u2514.GetFastStopEnabled() -- Line: 4; upvalues: u3024 (ref)
    return u3024
end

function u2514.SetFastStopInAirEnabled(a1)
    -- Line: 4
    -- upvalues: u3046 (ref), u2316 (val), u2980 (ref), u3002 (ref), u3024 (ref), u3068 (ref), u2795 (ref)
    u3046 = a1 == true
    u2316.SetMovementOptions(u2980, u3002, u3024, u3046, u3068)
    u2795()
end

function u2514.SetFastLadderEnabled(a1)
    -- Line: 4
    -- upvalues: u3068 (ref), u2316 (val), u2980 (ref), u3002 (ref), u3024 (ref), u3046 (ref), u2795 (ref)
    u3068 = a1 == true
    u2316.SetMovementOptions(u2980, u3002, u3024, u3046, u3068)
    u2795()
end

u17 = (function() -- Line: 4; upvalues: u2058 (val), u2061 (val)
    local v1 = {
        Ragebot = false,
        SilentAim = true,
        AutoScope = false,
        AutoStop = false,
        AutoReload = false,
        RagebotWantsAutoStop = false,
        AutoStopOptions = {Early = false, IfAir = false, FullStop = false, MoveBetweenShoots = false},
        PeekAssist = false,
        PeekAssistActive = false,
        PeekAssistRetreatMode = "On shot",
        PeekAssistOrigin = nil,
        PeekAssistIsRetreating = false,
        PeekMarkerPart = nil,
        PeekAssistColorInactive = Color3.fromRGB(80, 160, 255),
        PeekAssistColorActive = Color3.fromRGB(255, 120, 60),
        PeekAssistSize = 3.5,
        PeekAssistTransparency = 0.2,
        TargetSelection = "Highest damage",
        Hitchance = 0,
        MinDmg = false,
        MinDmgValue = 0,
        OverrideMinDmg = false,
        OverrideMinDmgActive = false,
        OverrideMinDmgValue = 0,
        BAim = false,
        BAimActive = false,
        BAimKey = "NONE",
        BAimMode = "Always",
        BAimTargetMode = "If lethal",
        SafePoint = false,
        SafePointActive = false,
        SafePointKey = "NONE",
        SafePointMode = "Always",
        SafePointTargetMode = "Prefer",
        SafePointHitparts = {"Head", "Chest", "Stomach"},
        AntiAimEngine = u2058,
        RageEngine = u2061,
        AntiAimPitch = "Disabled",
        CurrentLocalAntiAimPitch = 0,
        AntiAimYaw = false,
        AntiAimYawOffset = 0,
        AntiAimAtTargets = false,
        AntiAimYawModifier = "Disabled",
        AntiAimYawModifierOffset = 0,
        CurrentLocalAntiAimYaw = 0,
        LastRagebotSlotId = nil,
        Hitparts = {
            Head = false,
            UpperTorso = false,
            LowerTorso = false,
            LeftArm = false,
            RightArm = false,
            LeftLeg = false,
            RightLeg = false,
        },
        Multipoints = {
            Head = false,
            UpperTorso = false,
            LowerTorso = false,
            LeftArm = false,
            RightArm = false,
            LeftLeg = false,
            RightLeg = false,
        },
        MultipointScale = 0,
        FakeLag = false,
        FakeLagLimit = 14,
        FakeLagVariability = 0,
        ShowFake = false,
        FakeLagVisualizer = false,
        Backtrack = false,
        BacktrackTicks = 4,
        Manuals = false,
        ActiveManual = nil,
        ManualIndicators = false,
        ManualIndicatorsOffset = 80,
        ManualIndicatorsScale = 1,
        LastSentPos = Vector3.new(0, 0, 0),
        LastSentYaw = 0,
        LastSentFeetYaw = 0,
        LastSentFakeFeetYaw = nil,
        LastSentFakeTwist = nil,
        LastSentPitch = nil,
        LaggedFeetYaw = 0,
        LaggedFakeFeetYaw = nil,
        LaggedFakeTwist = nil,
        LaggedPitch = nil,
        FakeLagChoking = false,
        FakeLagUnchokeTriggered = false,
        ChokedAnimDuration = 0,
        FlushChokedPackets = nil,
        UnchokeFakeLag = nil,
        PendingShot = false,
        PendingShotYaw = nil,
        PendingShotPitch = nil,
        NoViewmodelBob = false,
        VMScale = 0.2,
        NoRecoil = false,
        BodyYaw = false,
        BodyYawInverter = false,
        BodyYawLeftLimit = 84,
        BodyYawRightLimit = 84,
        BodyYawFreestandingMode = "Off",
        BodyYawFreestanding = false,
        FreestandingDisableModifiers = false,
        FreestandingInverter = nil,
        FreestandingYaw = nil,
        FreestandingDebugData = nil,
        BodyYawOptions = {Jitter = false, RandomizeJitter = false, AntiBruteforce = false, AvoidOverlap = false},
        BodyYawAntiBruteforceInvert = false,
        BodyYawAntiBruteforceLastHitTime = 0,
        BodyYawJitterState = false,
        BodyYawJitterNextTime = 0,
        TriggerAntiBruteforce = nil,
        DoubleTap = false,
        DoubleTapActive = false,
        DoubleTapChargedTicks = 0,
        DoubleTapIsCharging = false,
        DoubleTapShifting = false,
        DoubleTapRechargeCooldownTicks = 0,
        DoubleTapKey = "NONE",
        DoubleTapMode = "Toggle",
        DoubleTapKeybind = nil,
        ExecuteDoubleTapShift = nil,
        ResetDoubleTap = nil,
        SetDoubleTapActive = nil,
        FakeDuck = false,
        FakeDuckActive = false,
        FakeDuckKey = "NONE",
        FakeDuckMode = "Hold",
        FakeDuckKeybind = nil,
        SetFakeDuckActive = nil,
        GetFakeDuckActive = nil,
        SyncMoveConfig = nil,
        Knifebot = false,
        Karambit = false,
        Butterfly = false,
        SmoothCamFollow = false,
        SmoothCamFollowAmount = 50,
        CurrentRagebotTargetSlot = nil,
    }
    v1.LastRagebotSlotId = nil

    return v1
end)()
u17.SyncMoveConfig = u2795
u2514.HvHCombat = u17

if da then
    da.HvHCombat = u17
end

do
    local function Ru()
        -- Line: 4
        -- upvalues: LocalPlayer (val), u17 (ref), u1934 (val), u67 (ref), u68 (ref), u69 (ref), u1887 (ref)
        local v1 = LocalPlayer:GetAttribute("Karambit") == true
        u17.Karambit = v1

        if u1934 and u1934.SendSetKarambit then
            u1934.SendSetKarambit(v1)
        end

        if v1 and LocalPlayer:GetAttribute("Butterfly") == true then
            return
        end

        if u67 and u68 then
            local EquippedItem = u67:GetEquippedItem()

            if EquippedItem and EquippedItem.Id == "Knife" then
                if u69 and u1887 then
                    u1887(u69, "Knife")
                end

                u68:StopLayer(4)
                u68:StopLayer(3)
                u68:PlayAnim(if not v1 then "KnifeHold" else "KarambitHold", true)
                u68:PlayAnim(if not v1 then "KnifeEquip" else "KarambitEquip", true)
            end
        end
    end

    function u17.SetKarambit(a1) -- Line: 4; upvalues: Ru (val)
        Ru()
    end

    local function Rq()
        -- Line: 4
        -- upvalues: LocalPlayer (val), u17 (ref), u1934 (val), u67 (ref), u68 (ref), u69 (ref), u1887 (ref), Ru (val)
        local v1 = LocalPlayer:GetAttribute("Butterfly") == true
        u17.Butterfly = v1

        if u1934 and u1934.SendSetKarambit then
            u1934.SendSetKarambit(v1)
        end

        if u67 and u68 then
            local EquippedItem = u67:GetEquippedItem()

            if EquippedItem and EquippedItem.Id == "Knife" then
                if u69 and u1887 then
                    u1887(u69, "Knife")
                end

                u68:StopLayer(4)
                u68:StopLayer(3)

                if v1 then
                    u68:PlayAnim("ButterflyHold", true)
                    u68:PlayAnim("ButterflyEquip", true)

                    return
                end

                Ru()
            end
        end
    end

    function u17.SetButterfly(a1) -- Line: 4; upvalues: Rq (val)
        Rq()
    end

    ;(LocalPlayer:GetAttributeChangedSignal("Karambit")):Connect(Ru)
    ;(LocalPlayer:GetAttributeChangedSignal("Butterfly")):Connect(Rq)
    Ru()
    Rq()
end

da.SetKarambit = u17.SetKarambit
u2514.SetKarambit = u17.SetKarambit
da.SetButterfly = u17.SetButterfly
u2514.SetButterfly = u17.SetButterfly

if u2058 then
    u2058.HvHCombat = u17
end

local u3070 = {
    NoSpread = false,
    RapidFire = false,
    UnhitableHitboxes = false,
    AlwaysResolve = false,
    InfWallbang = false,
    InfAmmo = false,
    X2Bhop = false,
}
u17.AdminModifiers = u3070

do
    local function v15(a1) -- Line: 4
        return {
            Enabled = a1,
            Ragebot = true,
            SilentAim = true,
            AutoScope = true,
            AutoStop = true,
            AutoStopOptions = {Early = true, IfAir = false, FullStop = true, MoveBetweenShoots = false},
            DoubleTap = false,
            DoubleTapActive = false,
            DoubleTapKey = "NONE",
            DoubleTapMode = "Toggle",
            TargetSelection = "Highest damage",
            Hitchance = 50,
            MinDmg = false,
            MinDmgValue = 10,
            OverrideMinDmg = false,
            OverrideMinDmgActive = false,
            OverrideMinDmgKey = "NONE",
            OverrideMinDmgMode = "Toggle",
            OverrideMinDmgValue = 20,
            BAim = false,
            BAimActive = false,
            BAimKey = "NONE",
            BAimMode = "Always",
            BAimTargetMode = "If lethal",
            SafePoint = false,
            SafePointActive = false,
            SafePointKey = "NONE",
            SafePointMode = "Always",
            SafePointTargetMode = "Prefer",
            SafePointHitparts = {"Head", "Chest", "Stomach"},
            Hitparts = {
                Head = true,
                UpperTorso = true,
                LowerTorso = true,
                LeftArm = false,
                RightArm = false,
                LeftLeg = false,
                RightLeg = false,
            },
            Multipoints = {
                Head = false,
                UpperTorso = false,
                LowerTorso = false,
                LeftArm = false,
                RightArm = false,
                LeftLeg = false,
                RightLeg = false,
            },
            MultipointScale = 50,
            Autowall = true,
            Awall = true,
        }
    end

    u2514.HvHWeaponConfigs = {Global = v15(true), ["SSG 08"] = v15(false), ["Desert Eagle"] = v15(false)}
end

function u17.ResetDoubleTap() -- Line: 4; upvalues: u17 (ref)
    u17.DoubleTapChargedTicks = 0
    u17.DoubleTapIsCharging = false
    u17.DoubleTapShifting = false
    u17.DoubleTapRechargeCooldownTicks = 0
    u17.DoubleTapActive = false

    if u17.DoubleTapKeybind and u17.DoubleTapKeybind.SetActive then
        u17.DoubleTapKeybind:SetActive(false, true)
    end
end

do
    local u522 = 0

    function u17.SetDoubleTapActive(a1)
        -- Line: 4
        -- upvalues: u17 (ref), u2316 (val), u522 (ref), u2795 (ref), u1793 (ref), u2224 (val)
        local v1 = a1 == true
        local v2 = u17.DoubleTapActive == true
        local v3, v4 = u2316.GetDTStats()

        if v1 == v2 then
            return
        end

        local v5 = os.clock()

        if v5 - u522 < 0.22 then
            if u17.DoubleTapKeybind and u17.DoubleTapKeybind.SetActive then
                u17.DoubleTapKeybind:SetActive(v2, true)
            end

            return
        end

        u522 = v5
        u17.DoubleTapActive = v1

        if v1 then
            u17.DoubleTapChargedTicks = 0
            u17.DoubleTapIsCharging = false

            if u17.FlushChokedPackets then
                u17.FlushChokedPackets()
            end

            if not u2795 then
                return
            end

            u2795(true)

            return
        end

        if u17.FlushChokedPackets then
            u17.FlushChokedPackets()
        end

        if not v2 or not (v4 <= v3) then
            if not u17.CancelDoubleTapCharge then
                u17.DoubleTapChargedTicks = 0
                u17.DoubleTapIsCharging = false
                u17.DoubleTapRechargeCooldownTicks = 0

                u2316.ResetDTState()
            else
                u17.CancelDoubleTapCharge()
            end
        elseif not u1793 then
            u2316.QueueDTRelease()

            u17.DoubleTapChargedTicks = 0
            u17.DoubleTapIsCharging = false
            u17.DoubleTapRechargeCooldownTicks = u2224.DT_COOLDOWN_TICKS
        elseif not u17.CancelDoubleTapCharge then
            u17.DoubleTapChargedTicks = 0
            u17.DoubleTapIsCharging = false
            u17.DoubleTapRechargeCooldownTicks = 0

            u2316.ResetDTState()
        else
            u17.CancelDoubleTapCharge()
        end

        if u2795 then
            u2795(true)
        end
    end
end

u2514.SetDoubleTapActive = u17.SetDoubleTapActive

do
    local u538 = {"Head", "LeftArm", "RightArm", "LeftLeg", "RightLeg"}

    function u17.SyncActiveCombatConfig(a1)
        -- Line: 4
        -- upvalues: u2514 (val), u2061 (val), u17 (ref), u538 (val), u2795 (ref)
        local Awall, v1, v2, v3
        local HvHWeaponConfigs = u2514.HvHWeaponConfigs or {}
        local Global = HvHWeaponConfigs.Global or {}
        local v4 = HvHWeaponConfigs["SSG 08"]
        local v5 = HvHWeaponConfigs["Desert Eagle"]
        local v6 = false
        local v7 = Global

        if a1 ~= "Scout" or not v4 then
     

============================================================
SOURCE: PlayerScripts.dg | Players.ink_lov2.PlayerScripts.dg
============================================================
Source length: 454028
SOURCE TRIMMED to 27000 chars
-- Script path: game:GetService("Players").ink_lov2.PlayerScripts.dg
-- Decompile time: 193.76 ms

local ga = require(((game:GetService("ReplicatedStorage")):WaitForChild("SharedEngine")):WaitForChild("ga"))
local u15 = ga[22]
local u21 = game:GetService("ReplicatedStorage")
local u22 = ga[17]
local u23 = ga[7]
local u24 = ga[9]
local u25 = ga[11]
local u26 = ga[15]
local u27 = ga[18]
local u28 = ga[21]

pcall(function() -- Line: 4; upvalues: u27 (val), u28 (val)
    u27:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, false)
    u27:SetCoreGuiEnabled(Enum.CoreGuiType.Chat, false)

    local ChatWindowConfiguration = u28:FindFirstChild("ChatWindowConfiguration")

    if ChatWindowConfiguration then
        ChatWindowConfiguration.Enabled = false
    end

    local ChatInputBarConfiguration = u28:FindFirstChild("ChatInputBarConfiguration")

    if ChatInputBarConfiguration then
        ChatInputBarConfiguration.Enabled = false
    end
end)

local LocalPlayer = u15.LocalPlayer
local u37 = LocalPlayer:WaitForChild("PlayerGui")
local SharedEngine = u21:WaitForChild("SharedEngine")
local u48 = require(SharedEngine:WaitForChild("at"))
local u55 = require(SharedEngine:WaitForChild("ax"))
local u62 = require(SharedEngine:WaitForChild("fh"))
local u69 = require(SharedEngine:WaitForChild("da"))
local u76 = require(SharedEngine:WaitForChild("en"))
local u83 = require(SharedEngine:WaitForChild("df"))
local u90 = require(SharedEngine:WaitForChild("eh"))

require((SharedEngine:WaitForChild("ft")))

local u104 = require(SharedEngine:WaitForChild("fl"))
local fv = require(SharedEngine:WaitForChild("fv"))
local SV_BACKPACK_SYNC = u83.Opcodes.SV_BACKPACK_SYNC

u83.GetUnreliableEvent()

local u117 = u83.GetReliableEvent()
local FireServer = u117.FireServer
local u124 = Font.new("rbxassetid://12187375422", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
local u130 = Font.new("rbxassetid://12187375422", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
local u136 = Font.new("rbxassetid://12187375422", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
local u142 = Font.new("rbxasset://fonts/families/Oswald.json", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
local u143 = {
    Knife = "rbxassetid://70960871195271",
    Karambit = "rbxassetid://120751722413293",
    Butterfly = "rbxassetid://111124636691005",
    Balisong = "rbxassetid://111124636691005",
    Deagle = "rbxassetid://130484320728025",
    ["Desert Eagle"] = "rbxassetid://130484320728025",
    Scout = "rbxassetid://96142540919110",
    ["SSG 08"] = "rbxassetid://96142540919110",
    AK47 = "rbxassetid://128350364872474",
    AWP = "rbxassetid://113148917969890",
    G3SG1 = "rbxassetid://100763505178142",
    Tec9 = "rbxassetid://131664116590709",
    ["Tec-9"] = "rbxassetid://131664116590709",
    ["TEC-9"] = "rbxassetid://131664116590709",
    R8 = "rbxassetid://130484320728025",
    ["R8 Revolver"] = "rbxassetid://130484320728025",
    Glock = "rbxassetid://77342029832358",
    C4 = "rbxassetid://137019640976200",
    HE = "rbxassetid://137592331957143",
    Molotov = "rbxassetid://79716586365293",
    Zeus = "rbxassetid://105849873946659",
    ["Zeus x27"] = "rbxassetid://105849873946659",
}
local u171 = Color3.fromRGB(184, 214, 239)
local u177 = Color3.fromRGB(234, 210, 139)
local u183 = Color3.fromRGB(214, 0, 0)
local u189 = Color3.fromRGB(58, 7, 7)
local u195 = Color3.fromRGB(0, 0, 0)
local u196 = {
    Knife = "rbxassetid://136729952609515",
    CT_Knife = "rbxassetid://136729952609515",
    T_Knife = "rbxassetid://91375814135483",
    Karambit = "rbxassetid://120751722413293",
    Butterfly = "rbxassetid://111124636691005",
    Balisong = "rbxassetid://111124636691005",
    Zeus = "rbxassetid://105849873946659",
    ["Zeus x27"] = "rbxassetid://105849873946659",
    Deagle = "rbxassetid://130484320728025",
    ["Desert Eagle"] = "rbxassetid://130484320728025",
    Scout = "rbxassetid://96142540919110",
    ["SSG 08"] = "rbxassetid://96142540919110",
    ["SSG-08"] = "rbxassetid://96142540919110",
    AWP = "rbxassetid://128322472496551",
    AK47 = "rbxassetid://103328569146383",
    ["AK-47"] = "rbxassetid://103328569146383",
    M4A4 = "rbxassetid://100848375948816",
    ["M4A1-S"] = "rbxassetid://101776623713550",
    M4A1 = "rbxassetid://101776623713550",
    Glock = "rbxassetid://132981893698378",
    HE = "rbxassetid://130530858077564",
    ["HE Grenade"] = "rbxassetid://130530858077564",
    Molotov = "rbxassetid://97598614084572",
    ["Glock-18"] = "rbxassetid://132981893698378",
    USP = "rbxassetid://86980467045933",
    ["USP-S"] = "rbxassetid://86980467045933",
    P250 = "rbxassetid://102021838083248",
    P2000 = "rbxassetid://102021838083248",
    ["TEC-9"] = "rbxassetid://82558165508334",
    Tec9 = "rbxassetid://82558165508334",
    ["Tec-9"] = "rbxassetid://82558165508334",
    R8 = "rbxassetid://130484320728025",
    ["R8 Revolver"] = "rbxassetid://130484320728025",
    ["Five-seveN"] = "rbxassetid://103047103081406",
    Dual_Berettas = "rbxassetid://130510965833386",
    ["CZ75-Auto"] = "rbxassetid://119568499682206",
    MP9 = "rbxassetid://104781707426369",
    MP7 = "rbxassetid://132243524456830",
    ["MP5-SD"] = "rbxassetid://126901112931486",
    ["MAC-10"] = "rbxassetid://72879107579572",
    ["UMP-45"] = "rbxassetid://97747164267995",
    P90 = "rbxassetid://112640762739116",
    ["PPSH-41"] = "rbxassetid://83510034983849",
    Famas_F1 = "rbxassetid://124612650211720",
    Famas = "rbxassetid://124612650211720",
    Galil = "rbxassetid://84027416531227",
    Galil_ACE = "rbxassetid://84027416531227",
    AUG = "rbxassetid://78883991167232",
    AUG_A3 = "rbxassetid://78883991167232",
    SG_553 = "rbxassetid://100688760178782",
    ["SCAR-20"] = "rbxassetid://91661422219754",
    G3SG1 = "rbxassetid://103622033073452",
    Remington_870 = "rbxassetid://79170135549001",
    XM1014 = "rbxassetid://78511979539734",
    ["MAG-7"] = "rbxassetid://92644632368344",
    ["Sawed-Off"] = "rbxassetid://104613794906232",
}
u196.Karambit = "rbxassetid://120751722413293"
u196.Butterfly = "rbxassetid://111124636691005"
u196.Balisong = "rbxassetid://111124636691005"
u196.Shadow_Daggers = "rbxassetid://116152000898575"
u196.Kukri = "rbxassetid://90685362564430"
u196.Jagdkommando = "rbxassetid://131655986965000"
u196.Cleaver = "rbxassetid://79270649122459"
u196.Bomb = "rbxassetid://137019640976200"
u196.C4 = "rbxassetid://137019640976200"
local u267 = Color3.fromRGB(184, 214, 239)
local u273 = Color3.fromRGB(234, 210, 139)
local u279 = Color3.new(1, 1, 1)
local u284 = Color3.fromRGB(255, 0, 4)
local u290 = Color3.fromRGB(255, 203, 107)
local u291 = {
    ["1"] = 0.125,
    ["2"] = 0.14285714285714285,
    ["3"] = 0.16666666666666666,
    ["4"] = 0.16666666666666666,
    ["5"] = 0.16666666666666666,
    ["6"] = 0.16666666666666666,
    ["7"] = 0.14285714285714285,
    ["8"] = 0.16666666666666666,
    ["9"] = 0.16666666666666666,
    ["0"] = 0.16666666666666666,
    [" "] = 0.16666666666666666,
    ["$"] = 0.16666666666666666,
}
local u309 = TweenInfo.new(0.05, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
local u315 = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local u319 = u48.create(
    "ScreenGui",
    {
        Name = "KontraHUD",
        ResetOnSpawn = false,
        IgnoreGuiInset = true,
        DisplayOrder = 105,
        Parent = u37,
    }
)
local u336 = u48.create(
    "Frame",
    {
        Name = "Down",
        Visible = false,
        Active = false,
        Selectable = false,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.965),
        Size = UDim2.fromScale(0.65, 0.06),
        Parent = u319,
    }
)

u48.create(
    "UIAspectRatioConstraint",
    {Name = "DownRatio", AspectRatio = 15, Parent = u336}
)

local v1 = u48.create(
    "Frame",
    {
        Name = "Circle",
        ZIndex = 10,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.4),
        Size = UDim2.fromScale(0.9, 0.9),
        Corner = UDim.new(1, 0),
        Parent = u336,
    }
)
local u367 = u48.create(
    "UIStroke",
    {
        Name = "CircleStroke",
        Thickness = 0.04,
        Color = u267,
        StrokeSizingMode = Enum.StrokeSizingMode.ScaledSize,
        Parent = v1,
    }
)

u48.create(
    "UIAspectRatioConstraint",
    {Name = "CircleRatio", DominantAxis = Enum.DominantAxis.Height, Parent = v1}
)

u48.create(
    "ImageLabel",
    {
        Name = "CircleBlur",
        Image = "rbxassetid://108060254555731",
        ImageTransparency = 0.74,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(1, 1),
        Corner = UDim.new(1, 0),
        Parent = v1,
    }
)

local u416 = u48.create(
    "ImageButton",
    {
        Name = "TeamIcon",
        Active = false,
        Image = "rbxassetid://80131603188765",
        ZIndex = 12,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        ScaleType = Enum.ScaleType.Fit,
        Size = UDim2.fromScale(0.8, 0.8),
        Corner = UDim.new(1, 0),
        Parent = v1,
    }
)
local v2 = u48.create(
    "Frame",
    {
        Name = "LeftLine",
        BackgroundTransparency = 0.5,
        ZIndex = 8,
        AnchorPoint = Vector2.new(1, 0.5),
        BackgroundColor3 = u279,
        Position = UDim2.new(0, -4, 0.5, 0),
        Size = UDim2.new(3.5, 0, 0, 1),
        Parent = v1,
    }
)

u48.create(
    "UIGradient",
    {
        Name = "LeftGradient",
        Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), (NumberSequenceKeypoint.new(1, 0))}),
        Parent = v2,
    }
)

v2 = u48.create(
    "Frame",
    {
        Name = "RightLine",
        BackgroundTransparency = 0.5,
        ZIndex = 8,
        AnchorPoint = Vector2.new(0, 0.5),
        BackgroundColor3 = u279,
        Position = UDim2.new(1, 4, 0.5, 0),
        Size = UDim2.new(3.5, 0, 0, 1),
        Parent = v1,
    }
)
u48.create(
    "UIGradient",
    {
        Name = "RightGradient",
        Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), (NumberSequenceKeypoint.new(1, 1))}),
        Parent = v2,
    }
)

local u487 = nil
local u488 = nil
local u489 = false
local u490 = nil
local u491 = nil
local u492 = nil
local u493 = nil
local u494 = 0
local u495 = 0
local u496 = 0
local u497 = 0
local u498 = nil
local u499 = nil
local u500 = nil
local u501 = nil
local u502 = nil
local u503 = false
local u504 = nil
local u505 = nil
local u506 = nil
local u507 = nil
local u508 = nil
local u509 = nil

;(function()
    -- Line: 4
    -- upvalues: u48 (val), u319 (val), u488 (ref), LocalPlayer (val), u124 (val), u279 (val), u291 (val), u501 (ref)
    -- upvalues: u336 (val), u284 (val), u23 (val), u26 (val), u69 (val), u55 (val), u83 (val), u22 (val), u315 (val)
    -- upvalues: u309 (val), u498 (ref), u499 (ref), u500 (ref), u143 (val), u196 (val), u90 (val), u62 (val)
    -- upvalues: u491 (ref), u117 (val), SV_BACKPACK_SYNC (val), u493 (ref), u494 (ref), u495 (ref), u496 (ref)
    -- upvalues: u497 (ref), u492 (ref), u37 (val), u487 (ref), u416 (val), u367 (val), u273 (val), u267 (val)
    -- upvalues: u502 (ref), u142 (val)
    local Button_2
    local u17 = u48.create(
        "Frame",
        {
            Name = "Money",
            AutoLocalize = false,
            ZIndex = 9,
            Visible = false,
            AnchorPoint = Vector2.new(0, 1),
            Position = UDim2.fromScale(0.015, 0.98),
            Size = UDim2.fromScale(0.8, 0.04),
            Parent = u319,
        }
    )

    u48.create(
        "UIAspectRatioConstraint",
        {
            Name = "UIAspectRatioConstraint",
            AspectRatio = 2.5,
            AspectType = Enum.AspectType.ScaleWithParentSize,
            DominantAxis = Enum.DominantAxis.Height,
            Parent = u17,
        }
    )

    u488 = u48.create(
        "ImageLabel",
        {
            Name = "BuyZone",
            AutoLocalize = false,
            BackgroundTransparency = 0,
            Image = "rbxassetid://76451012510004",
            ZIndex = 18,
            AnchorPoint = Vector2.new(1, 0.5),
            BackgroundColor3 = Color3.fromRGB(124, 204, 129),
            ImageColor3 = Color3.fromRGB(50, 50, 50),
            Position = UDim2.fromScale(1.4, 0.5),
            ScaleType = Enum.ScaleType.Fit,
            Size = UDim2.fromScale(0.75, 0.75),
            SizeConstraint = Enum.SizeConstraint.RelativeYY,
            Visible = LocalPlayer:GetAttribute("InBuyZone") == true,
            Corner = UDim.new(0.1, 0),
            Parent = u17,
        },
        {
            u48.create(
                "UIAspectRatioConstraint",
                {DominantAxis = Enum.DominantAxis.Height}
            ),
        }
    )
    local create_5 = u48.create
    local v1 = {
        Name = "PlantZone",
        AutoLocalize = false,
        BackgroundTransparency = 0,
        Image = "rbxassetid://137019640976200",
        ZIndex = 18,
        AnchorPoint = Vector2.new(1, 0.5),
        BackgroundColor3 = Color3.fromRGB(220, 80, 50),
        ImageColor3 = Color3.fromRGB(255, 255, 255),
        Position = UDim2.fromScale(1.8, 0.5),
        ScaleType = Enum.ScaleType.Fit,
        Size = UDim2.fromScale(0.75, 0.75),
        SizeConstraint = Enum.SizeConstraint.RelativeYY,
    }
    local v2 = false

    if LocalPlayer:GetAttribute("InPlantZone") == true then
        v2 = LocalPlayer:GetAttribute("Team") == "T"
    end

    v1.Visible = v2
    v1.Corner = UDim.new(0.1, 0)
    v1.Parent = u17
    local u135 = create_5(
        "ImageLabel",
        v1,
        {
            u48.create(
                "UIAspectRatioConstraint",
                {DominantAxis = Enum.DominantAxis.Height}
            ),
        }
    )
    local v3 = u48.create(
        "Frame",
        {
            Name = "Frame",
            Size = UDim2.fromScale(1, 1),
            List = {
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Right,
            },
            Parent = u17,
        }
    )
    local u148 = {}

    local function Jj(a1, a2) -- Line: 4; upvalues: u124 (upval), u279 (upval)
        local TextLabel
        local Frame = Instance.new("Frame")
        Frame.Name = tostring(a2)
        Frame.AnchorPoint = Vector2.new(1, 0)
        Frame.AutoLocalize = false
        Frame.BackgroundTransparency = 1
        Frame.ClipsDescendants = true
        Frame.Position = UDim2.fromScale(1, 0)
        Frame.Size = UDim2.fromScale(0.167, 1)
        Frame.ZIndex = 9
        local UIPageLayout = Instance.new("UIPageLayout")
        UIPageLayout.Name = "UIPageLayout"
        UIPageLayout.Circular = true
        UIPageLayout.FillDirection = Enum.FillDirection.Vertical
        UIPageLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right
        UIPageLayout.VerticalAlignment = Enum.VerticalAlignment.Center
        UIPageLayout.TouchInputEnabled = false
        UIPageLayout.ScrollWheelInputEnabled = false
        UIPageLayout.GamepadInputEnabled = false
        UIPageLayout.Parent = Frame
        local v1 = {}

        for i, j in {"1", "2", "3", "4", "5", "6", "7", "8", "9", "0", "$", " "} do
            TextLabel = Instance.new("TextLabel")
            TextLabel.Name = j
            TextLabel.AnchorPoint = Vector2.new(1, 0)
            TextLabel.AutoLocalize = false
            TextLabel.BackgroundTransparency = 1
            TextLabel.FontFace = u124
            TextLabel.Position = UDim2.fromScale(1, 0)
            TextLabel.Size = UDim2.fromScale(6, 1)
            TextLabel.Text = j
            TextLabel.TextColor3 = u279
            TextLabel.TextScaled = true
            TextLabel.TextXAlignment = Enum.TextXAlignment.Right
            TextLabel.ZIndex = 9
            TextLabel.Parent = Frame
            v1[j] = TextLabel
        end

        Frame.Parent = a1

        return {Frame = Frame, Layout = UIPageLayout, Labels = v1}
    end

    for i = 1, 6 do
        u148[i] = (Jj(v3, i))
    end

    function u501(a1) -- Line: 4; upvalues: u148 (val), u291 (upval)
        local v1, v2
        local v3 = "$" .. tostring(a1)
        local v4 = #v3

        if v4 < 6 then
            v3 = (string.rep(" ", 6 - v4)) .. v3
        end

        for i = 1, 6 do
            v4 = u148[i]

            if v4 then
                v1 = string.sub(v3, i, i)

                if v1 == "" then
                    v1 = " "
                end

                v2 = v4.Labels[v1]

                if v2 then
                    v4.Layout:JumpTo(v2)
                end

                v2 = u291[v1] or 0.166667
                v4.Frame.Size = UDim2.new(v2, 0, 1, 0)
            end
        end
    end

    local Frame_7 = Instance.new("Frame")
    Frame_7.Name = "Health"
    Frame_7.AnchorPoint = Vector2.new(0, 0.5)
    Frame_7.BackgroundTransparency = 1
    Frame_7.Position = UDim2.fromScale(0.125, 0.5)
    Frame_7.Size = UDim2.fromScale(0.065, 0.9)
    Frame_7.Parent = u336
    local u190 = Instance.new("ImageLabel")
    u190.Name = "HPBlur"
    u190.AnchorPoint = Vector2.new(0, 0.5)
    u190.BackgroundTransparency = 1
    u190.Image = "rbxassetid://6430908053"
    u190.ImageColor3 = Color3.fromRGB(255, 75, 75)
    u190.ImageTransparency = 1
    u190.Position = UDim2.fromScale(-0.2, 0.5)
    u190.Size = UDim2.fromScale(1.4, 1.4)
    u190.ScaleType = Enum.ScaleType.Fit
    u190.ZIndex = 1
    u190.Parent = Frame_7
    local TextLabel = Instance.new("TextLabel")
    TextLabel.Name = "DropHP"
    TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)
    TextLabel.BackgroundTransparency = 1
    TextLabel.FontFace = u124
    TextLabel.Position = UDim2.fromScale(0.5, 0.45)
    TextLabel.Size = UDim2.fromScale(1, 0.8)
    TextLabel.Text = "100"
    TextLabel.TextColor3 = u284
    TextLabel.TextScaled = true
    TextLabel.TextTransparency = 1
    TextLabel.ZIndex = 8
    TextLabel.Parent = Frame_7
    local TextLabel_2 = Instance.new("TextLabel")
    TextLabel_2.Name = "HealthText"
    TextLabel_2.AnchorPoint = Vector2.new(0.5, 0.5)
    TextLabel_2.BackgroundTransparency = 1
    TextLabel_2.FontFace = u124
    TextLabel_2.Position = UDim2.fromScale(0.5, 0.45)
    TextLabel_2.Size = UDim2.fromScale(1, 0.8)
    TextLabel_2.Text = "100"
    TextLabel_2.TextColor3 = u279
    TextLabel_2.TextScaled = true
    TextLabel_2.ZIndex = 9
    TextLabel_2.Parent = Frame_7
    local Frame_8 = Instance.new("Frame")
    Frame_8.Name = "HealthLine"
    Frame_8.BackgroundTransparency = 1
    Frame_8.Position = UDim2.fromScale(0, 0.75)
    Frame_8.Size = UDim2.fromScale(1, 0.1)
    Frame_8.Parent = Frame_7
    local u275 = Instance.new("Frame")
    u275.Name = "HealthBar"
    u275.AnchorPoint = Vector2.new(0, 0.5)
    u275.BackgroundColor3 = u279
    u275.BackgroundTransparency = 0.2
    u275.BorderSizePixel = 0
    u275.Position = UDim2.fromScale(0, 0.5)
    u275.Size = UDim2.fromScale(1, 1)
    u275.Parent = Frame_8
    local Frame = Instance.new("Frame")
    Frame.Name = "RedBar"
    Frame.AnchorPoint = Vector2.new(1, 0.5)
    Frame.BackgroundColor3 = u279
    Frame.BackgroundTransparency = 0.5
    Frame.BorderSizePixel = 0
    Frame.Position = UDim2.fromScale(1, 0.5)
    Frame.Size = UDim2.fromScale(0, 1)
    local UIGradient = Instance.new("UIGradient")
    UIGradient.Name = "HealthGradient"
    UIGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, u284),
        (ColorSequenceKeypoint.new(1, Color3.new(0, 0, 0))),
    })
    UIGradient.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0),
        NumberSequenceKeypoint.new(0.9, 1),
        (NumberSequenceKeypoint.new(1, 1)),
    })
    UIGradient.Parent = Frame
    Frame.Parent = Frame_8
    local Frame_2 = Instance.new("Frame")
    Frame_2.Name = "Shield"
    Frame_2.AnchorPoint = Vector2.new(0, 0.5)
    Frame_2.BackgroundTransparency = 1
    Frame_2.Position = UDim2.fromScale(0.075, 0.5)
    Frame_2.Size = UDim2.fromScale(0.04, 1)
    Frame_2.Visible = true
    Frame_2.Parent = u336
    local u367_2 = Instance.new("TextLabel")
    u367_2.Name = "ArmorText"
    u367_2.AnchorPoint = Vector2.new(0.5, 0.5)
    u367_2.BackgroundTransparency = 1
    u367_2.FontFace = u124
    u367_2.Position = UDim2.fromScale(0.5, 0.515)
    u367_2.Size = UDim2.fromScale(0.75, 1)
    u367_2.SizeConstraint = Enum.SizeConstraint.RelativeXX
    u367_2.Text = "100"
    u367_2.TextColor3 = u279
    u367_2.TextScaled = true
    u367_2.ZIndex = 9
    u367_2.Parent = Frame_2
    local ImageLabel = Instance.new("ImageLabel")
    ImageLabel.Name = "Armor"
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
    ImageLabel.BackgroundTransparency = 1
    ImageLabel.Image = "rbxassetid://91731410947069"
    ImageLabel.ImageColor3 = Color3.fromRGB(172, 195, 220)
    ImageLabel.ImageTransparency = 0.2
    ImageLabel.Position = UDim2.fromScale(0.5, 0.5)
    ImageLabel.ScaleType = Enum.ScaleType.Fit
    ImageLabel.Size = UDim2.fromScale(1, 0.7)
    ImageLabel.ZIndex = 2
    local UIScale_2 = Instance.new("UIScale")
    UIScale_2.Scale = 1.35
    UIScale_2.Parent = ImageLabel
    ImageLabel.Parent = Frame_2
    local ImageLabel_2 = Instance.new("ImageLabel")
    ImageLabel_2.Name = "ArmorHelmet"
    ImageLabel_2.AnchorPoint = Vector2.new(0.5, 0.5)
    ImageLabel_2.BackgroundTransparency = 1
    ImageLabel_2.Image = "rbxassetid://110203604577722"
    ImageLabel_2.Position = UDim2.fromScale(0.5, 0.5)
    ImageLabel_2.ScaleType = Enum.ScaleType.Fit
    ImageLabel_2.Size = UDim2.fromScale(1, 0.8)
    ImageLabel_2.ZIndex = 3
    ImageLabel_2.Visible = false
    local UIScale_3 = Instance.new("UIScale")
    UIScale_3.Scale = 1.35
    UIScale_3.Parent = ImageLabel_2
    ImageLabel_2.Parent = Frame_2
    local Frame_3 = Instance.new("Frame")
    Frame_3.Name = "Ammo"
    Frame_3.AnchorPoint = Vector2.new(0, 0.5)
    Frame_3.BackgroundTransparency = 1
    Frame_3.Position = UDim2.fromScale(0.775, 0.5)
    Frame_3.Size = UDim2.fromScale(0.2, 0.9)
    Frame_3.Parent = u336
    local TextLabel_3 = Instance.new("TextLabel")
    TextLabel_3.Name = "AmmoLeftText"
    TextLabel_3.AnchorPoint = Vector2.new(0, 0.5)
    TextLabel_3.BackgroundTransparency = 1
    TextLabel_3.FontFace = u124
    TextLabel_3.Position = UDim2.fromScale(0, 0.5)
    TextLabel_3.Size = UDim2.fromScale(0.5, 1)
    TextLabel_3.Text = "10"
    TextLabel_3.TextColor3 = u279
    TextLabel_3.TextScaled = true
    TextLabel_3.ZIndex = 9
    TextLabel_3.Parent = Frame_3
    local ImageLabel_3 = Instance.new("ImageLabel")
    ImageLabel_3.Name = "AMBlur"
    ImageLabel_3.AnchorPoint = Vector2.new(0, 0.5)
    ImageLabel_3.BackgroundTransparency = 1
    ImageLabel_3.Image = "rbxassetid://6430908053"
    ImageLabel_3.ImageColor3 = Color3.fromRGB(255, 75, 75)
    ImageLabel_3.ImageTransparency = 0.2
    ImageLabel_3.Position = UDim2.fromScale(-0.25, 0.5)
    ImageLabel_3.Size = UDim2.fromScale(1, 1)
    ImageLabel_3.ScaleType = Enum.ScaleType.Fit
    ImageLabel_3.Visible = false
    ImageLabel_3.ZIndex = 1
    ImageLabel_3.Parent = Frame_3
    local Frame_9 = Instance.new("Frame")
    Frame_9.Name = "StoredAmmo"
    Frame_9.AnchorPoint = Vector2.new(1, 0.5)
    Frame_9.BackgroundTransparency = 1
    Frame_9.Position = UDim2.fromScale(1, 0.5)
    Frame_9.Size = UDim2.fromScale(0.5, 0.9)
    Frame_9.Parent = Frame_3
    local Frame_10 = Instance.new("Frame")
    Frame_10.Name = "AmmoLine"
    Frame_10.AnchorPoint = Vector2.new(1, 0.5)
    Frame_10.BackgroundColor3 = u279
    Frame_10.BackgroundTransparency = 0.6
    Frame_10.BorderSizePixel = 0
    Frame_10.Position = UDim2.fromScale(0, 0.5)
    Frame_10.Size = UDim2.fromScale(0.025, 0.5)
    Frame_10.Parent = Frame_9
    local TextLabel_4 = Instance.new("TextLabel")
    TextLabel_4.Name = "AmmoRightText"
    TextLabel_4.AnchorPoint = Vector2.new(0, 0.5)
    TextLabel_4.BackgroundTransparency = 1
    TextLabel_4.FontFace = u124
    TextLabel_4.Position = UDim2.fromScale(0, 0.5)
    TextLabel_4.Size = UDim2.fromScale(0.4, 0.5)
    TextLabel_4.Text = "90"
    TextLabel_4.TextColor3 = u279
    TextLabel_4.TextScaled = true
    TextLabel_4.ZIndex = 9
    TextLabel_4.Parent = Frame_9
    local ImageLabel_4 = Instance.new("ImageLabel")
    ImageLabel_4.Name = "AmmoIcon"
    ImageLabel_4.AnchorPoint = Vector2.new(0, 0.5)
    ImageLabel_4.BackgroundTransparency = 1
    ImageLabel_4.Image = "rbxassetid://98690031947493"
    ImageLabel_4.Position = UDim2.fromScale(0.5, 0.5)
    ImageLabel_4.ScaleType = Enum.ScaleType.Fit
    ImageLabel_4.Size = UDim2.fromScale(0.3, 0.5)
    ImageLabel_4.ZIndex = 2
    ImageLabel_4.Parent = Frame_9
    local TouchEnabled_2 = u23.TouchEnabled
        and (not u23.KeyboardEnabled or not u23.MouseEnabled)
    local Frame_4 = Instance.new("Frame")
    Frame_4.Name = "Inventory"
    Frame_4.AnchorPoint = Vector2.new(1, 1)
    Frame_4.BackgroundTransparency = 1
    local u608 = Instance.new("UIAspectRatioConstraint")
    u608.AspectRatio = 1.3
    u608.Parent = if not TouchEnabled_2 then Frame_4 else nil

    if not TouchEnabled_2 then
        Frame_4.Position = UDim2.fromScale(0.985, 0.985)
        Frame_4.Size = UDim2.fromScale(0.24, 0.28)
    else
        local success, v4
        local X = 14
        success, _, v4 = pcall(function() -- Line: 4; upvalues: u26 (upval)
            return u26:GetGuiInset()
        end)

        if success and v4 and X < v4.X then
            X = v4.X
        end

        Frame_4.Position = UDim2.new(1, -X - 6, 0.54, 0)
        Frame_4.Size = UDim2.new(0, 80, 0, 135)
    end

    Frame_4.ZIndex = 30
    Frame_4.Visible = false
    Frame_4.Parent = u319
    local CurrentCamera = Workspace.CurrentCamera

    if CurrentCamera then
        (CurrentCamera:GetPropertyChangedSignal("ViewportSize")):Connect(function()
            -- Line: 4
            -- upvalues: u23 (upval), u26 (upval), Frame_4 (val), u608 (val)
            local success, v1
            local TouchEnabled = u23.TouchEnabled
                and (not u23.KeyboardEnabled or not u23.MouseEnabled)

            if not TouchEnabled then
                Frame_4.Position = UDim2.fromScale(0.985, 0.985)
                Frame_4.Size = UDim2.fromScale(0.24, 0.28)
                u608.Parent = Frame_4

                return
            end

            local X = 14
            success, _, v1 = pcall(function() -- Line: 4; upvalues: u26 (upval)
                return u26:GetGuiInset()
            end)

            if success and v1 and X < v1.X then
                X = v1.X
            end

            Frame_4.Position = UDim2.new(1, -X - 6, 0.54, 0)
            Frame_4.Size = UDim2.new(0, 80, 0, 135)
            u608.Parent = nil
        end)
    end

    local u665 = {}
    local u666 = nil

    local function Xv(a1, a2, a3) -- Line: 4; upvalues: Frame_4 (val), u124 (upval), u279 (upval), u665 (val)
        local Frame = Instance.new("Frame")
        Frame.Name = a2
        F

============================================================
SOURCE: StarterPlayerScripts.cf | StarterPlayer.StarterPlayerScripts.cf
============================================================
Source length: 871620
SOURCE TRIMMED to 27000 chars
-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.cf
-- Decompile time: 501.02 ms

local v1
local u1619 = require(((game:GetService("ReplicatedStorage")):WaitForChild("SharedEngine")):WaitForChild("ga"))
local u17 = nil

local function v2(a1) -- Line: 4
    return ((a1 + 3.141592653589793) % 6.283185307179586 + 6.283185307179586) % 6.283185307179586
        - 3.141592653589793
end

local u1647 = u1619[22]
local u1675 = u1619[7]
local u1703 = u1619[20]
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = u1647.LocalPlayer
local CurrentCamera = workspace.CurrentCamera

if not CurrentCamera then
    CurrentCamera = workspace:FindFirstChildOfClass("Camera")

    if not CurrentCamera then
        CurrentCamera = workspace:WaitForChild("Camera", 5)
    end
end

CurrentCamera.CameraType = Enum.CameraType.Scriptable
local u1748 = ReplicatedStorage:FindFirstChild("SharedEngine")

if not u1748 then
    u1748 = ReplicatedStorage:WaitForChild("SharedEngine", 5)
end

local u1773 = ReplicatedStorage:FindFirstChild("GameStats")
local u1793 = false
local u63 = false
local u64 = false
local u1817 = false
local u1841 = false
local u67 = nil
local u68 = nil
local u69 = nil
local u1887 = nil

if not u1773 then
    task.spawn(function() -- Line: 4; upvalues: ReplicatedStorage (val), u1773 (ref), u1793 (ref)
        local GameStats = ReplicatedStorage:WaitForChild("GameStats", 30)

        if GameStats then
            u1773 = GameStats
            u1793 = GameStats:GetAttribute("State") == "Preparation"

            ;(GameStats:GetAttributeChangedSignal("State")):Connect(function()
                -- Line: 4
                -- upvalues: u1793 (upval), GameStats (val)
                u1793 = GameStats:GetAttribute("State") == "Preparation"
            end)
        end
    end)
else
    u1793 = u1773:GetAttribute("State") == "Preparation"
    ;(u1773:GetAttributeChangedSignal("State")):Connect(function()
        -- Line: 4
        -- upvalues: u1773 (ref), u1793 (ref), u1817 (ref), u1841 (ref), LocalPlayer (val), u64 (ref), u63 (ref)
        local Attribute = u1773:GetAttribute("State")
        u1793 = Attribute == "Preparation"

        if Attribute == "Preparation" or Attribute == "Warmup" or Attribute == "RoundTime" then
            u1817 = false
            u1841 = false
            local Attribute_2 = LocalPlayer:GetAttribute("Team")

            if Attribute_2 == "CT" or Attribute_2 == "T" then
                local v1 = LocalPlayer:GetAttribute("Health") or 100

                if v1 > 0 and LocalPlayer:GetAttribute("IsDead") ~= true then
                    u64 = false
                    u63 = true

                    if mySlotId then
                        ClientState.IsDead[mySlotId] = false
                        ClientState.Health[mySlotId] = v1
                    end
                end
            end
        end
    end)
end

local eh = require(u1748:WaitForChild("eh"))

local function u1645(a1) -- Line: 4; upvalues: eh (val)
    return eh.HasScope(a1)
end

local ft = require(u1748:WaitForChild("ft"))
local v3 = ft.PlaySpatial
local u1934 = require(u1748:WaitForChild("df"))
local u1958 = require(u1748:WaitForChild("fh"))
local u1982 = require(u1748:WaitForChild("av"))
local u1986 = require(u1748:WaitForChild("ed"))
local u2010 = require(u1748:WaitForChild("bo"))
local u2016 = require(u1748:WaitForChild("bj"))
local u2036 = require(u1748:WaitForChild("b"))
local u2056 = require(u1748:WaitForChild("ad"))
local u2058 = require(u1748:WaitForChild("ep"))
local u2061 = require(u1748:WaitForChild("bb"))
local u2085 = require(u1748:WaitForChild("ay"))
local u2109 = require(u1748:WaitForChild("az"))
local v = require(u1748:WaitForChild("v"))

task.spawn(function() -- Line: 4; upvalues: v (val)
    v:PreloadAll()
end)

local u2157 = require(u1748:WaitForChild("be"))
local v4 = require(u1748:WaitForChild("e"))
local v5 = u1748:WaitForChild("ev")
local u2224 = require(v5:WaitForChild("ef"))
local u2248 = require(v5:WaitForChild("el"))

require(((v5:WaitForChild("s")):WaitForChild("fa")))

local u2272 = require((v5:WaitForChild("dp")):WaitForChild("cl"))
local u2296 = require((v5:WaitForChild("dp")):WaitForChild("bm"))
local u2316 = require((v5:WaitForChild("dd")):WaitForChild("u"))
local dh = require((v5:WaitForChild("dd")):WaitForChild("dh"))
local STAND_BOX = u2224.STAND_BOX
local DUCK_BOX = u2224.DUCK_BOX
local FIXED_DT = u2224.FIXED_DT
local v6 = u2157.SetIgnoreList
local v7 = {u2157()}
local v8 = v7[1]
local u2438 = v7[4]
local v9 = v7[10]
local u2462 = v7[11]()
local u2486 = v7[14]
local u2510 = v7[15]
local u2204 = {}

function v3(a1) -- Line: 4; upvalues: u2204 (val), dh (val)
    local v1 = u2204[a1]

    if not v1 then
        u2204[a1] = (dh.CreateState())
    end

    return v1
end

local u2514 = {}
local v10 = {v4()}
local u2538 = v10[1]
local u2562 = v10[2]
local u2586 = v10[3]
local u2610 = v10[5]
local v11 = v10[6]
local u2634 = v10[8]
local u2658 = v10[10]
local u2682 = v10[12]
local v12 = v10[17]
local u2706 = v10[18]
local v13 = v10[19]

do
    local v14 = v10[20]
    u2514.SetThirdpersonDistance = v10[4]
    u2514.SetVMOffset = v10[7]
    u2514.SetBaseFOV = v10[9]
    u2514.SetScopeConfig = v10[11]
    u2514.SetCameraClipHook = v10[15]
    u2514.SetAspectRatio = v12
    u2514.GetAspectRatio = u2706

    local function Rk(a1)
        -- Line: 4
        -- upvalues: u64 (ref), u63 (ref), u1817 (ref), u1841 (ref), u17 (ref), CurrentCamera (ref), u2538 (ref)
        posX = a1.X
        posY = a1.Y
        posZ = a1.Z
        prevPosX = a1.X
        prevPosY = a1.Y
        prevPosZ = a1.Z
        visualErrorX = 0
        visualErrorY = 0
        visualErrorZ = 0
        velX = 0
        velY = 0
        velZ = 0
        camPitch = 0
        camYaw = 0
        camRoll = 0
        vpX = 0
        vpY = 0
        vpZ = 0
        apX = 0
        apY = 0
        apZ = 0
        u64 = false
        u63 = true
        u1817 = false
        u1841 = false
        ClientState.IsDeathCamActive = false

        if mySlotId then
            ClientState.IsDead[mySlotId] = false
            ClientState.Health[mySlotId] = 100
        end

        if u17 then
            u17.DoubleTapIsCharging = false
            u17.DoubleTapChargedTicks = 0
            u17.DoubleTapShifting = false
        end

        if localCollide then
            local u48 = CFrame.new(a1 + Vector3.new(0, 2.5, 0))
            localCollide.CFrame = u48

            if localCollide.Parent then
                pcall(function() -- Line: 4; upvalues: u48 (val)
                    localCollide.Parent:PivotTo(u48)
                end)
            end
        end

        CurrentCamera = workspace.CurrentCamera or CurrentCamera

        if CurrentCamera then
            CurrentCamera.CameraType = Enum.CameraType.Scriptable
            local v1 = u2538(a1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0)
            CurrentCamera.CFrame = v1
            CurrentCamera.Focus = v1
        end
    end

    if v14 then
        v14(function() -- Line: 4; upvalues: LocalPlayer (val), Rk (val)
            local Characters = workspace:FindFirstChild("Characters")
            local Character = Characters and Characters:FindFirstChild(LocalPlayer.Name)
                or LocalPlayer.Character
            local _localCollide = Character and Character:FindFirstChild("Collide") or localCollide
            local v1 = if LocalPlayer:GetAttribute("Team") ~= "T" then
                Vector3.new(-224.47000122070312, 838, -542.9000244140625)
            else
                Vector3.new(-334.1199951171875, 845, -759.4299926757812)

            Rk(if not _localCollide then v1 else if not ((math.abs(_localCollide.Position.Y)) < 5000) then v1 else _localCollide.Position)
        end)
    end
end

local u2180 = require(u1748:WaitForChild("ds"))
u2180.Init()

local u2729 = u1934.GetUnreliableEvent()
local u2752 = u1934.GetReliableEvent()
local u2775 = 0
local u2818 = nil
local u2841 = nil
local u2864 = nil
local u2887 = nil
local da = require(u1748:WaitForChild("da"))

function da.OnLocalJumped(a1) -- Line: 4; upvalues: u2180 (val)
    if u2180 and u2180.OnLocalPlayerJump then
        u2180.OnLocalPlayerJump(a1)
    end
end

function da.OnLocalLanded(a1) -- Line: 4; upvalues: u2180 (val)
    if u2180 and u2180.OnLocalPlayerLand then
        u2180.OnLocalPlayerLand(a1)
    end
end

local EnumToId = eh.EnumToId
local IdToEnum = eh.IdToEnum
local u2958 = require(u1748:WaitForChild("en"))
local u2980 = true
local u3002 = false
local u3024 = true
local u3046 = false
local u3068 = false
local u409 = false
local u410 = 0

u2316.SetMovementOptions(u2980, u3002, u3024, u3046, u3068)

local u419 = false
local u420 = nil

local function RB(a1)
    -- Line: 4
    -- upvalues: u419 (ref), u2058 (val), u409 (ref), u410 (ref), u17 (ref), u3024 (ref), u3046 (ref), u2316 (val)
    -- upvalues: u2980 (ref), u3002 (ref), u3068 (ref), u420 (ref), u1934 (val)
    local v1, v2, v3
    u419 = false
    local v4 = if not u2058 or u2058.Overrides.Yaw == nil then
        u410
    else
        math.round((math.deg(u2058.Overrides.Yaw)))
    local YawModifier_2 = if not u2058 or u2058.Overrides.YawModifier == nil then
        u17 and u17.AntiAimYawModifier
    else
        if type(u2058.Overrides.YawModifier) ~= "string" then
            u17 and u17.AntiAimYawModifier
        else
            u2058.Overrides.YawModifier
    local v5 = 0

    if YawModifier_2 == "Center" or YawModifier_2 == "Jitter" then
        v5 = 1
    elseif YawModifier_2 == "Offset" then
        v5 = 2
    elseif YawModifier_2 == "Random" then
        v5 = 3
    elseif YawModifier_2 == "Spin" then
        v5 = 4
    elseif YawModifier_2 == "3-Way" then
        v5 = 5
    elseif YawModifier_2 == "5-Way" then
        v5 = 6
    end

    local FakeLagLimit = if not u2058 then
        if not u2058 then
            if not u17 then 0 else if u17.FakeLag ~= true then 0 else u17.FakeLagLimit or 14
        else
            if not u2058.IsFakeLagActive() then
                if not u17 then
                    0
                else
                    if u17.FakeLag ~= true then 0 else u17.FakeLagLimit or 14
            else
                u2058.GetFakeLagLimit()
    else
        if not u2058.GetConfiguredFakeLagLimit then
            if not u2058 then
                if not u17 then
                    0
                else
                    if u17.FakeLag ~= true then 0 else u17.FakeLagLimit or 14
            else
                if not u2058.IsFakeLagActive() then
                    if not u17 then
                        0
                    else
                        if u17.FakeLag ~= true then 0 else u17.FakeLagLimit or 14
                else
                    u2058.GetFakeLagLimit()
        else
            u2058.GetConfiguredFakeLagLimit()
    local v6 = u17 and u17.DoubleTapIsCharging == true
    local v7 = u17 and u17.GetFakeDuckActive and u17.GetFakeDuckActive() or false

    if not u17 then
        v3 = false
    else
        v3 = true

        if u17.AntiAimAtTargets ~= true then
            v3 = false
        end
    end

    local AntiAimYawModifierOffset = u17 and u17.AntiAimYawModifierOffset or 0
    local v8 = u17 and u17.AutoStop == true
    local AutoStopOptions = v8

    if AutoStopOptions then
        AutoStopOptions = false

        if u17.RagebotWantsAutoStop == true then
            AutoStopOptions = u17.AutoStopOptions and u17.AutoStopOptions.IfAir == true
        end
    end

    local v9 = u3024 or v8
    v8 = u3046 or AutoStopOptions == true

    u2316.SetMovementOptions(u2980, u3002, v9, v8, u3068)
    u2316.SetFakeLagUi(FakeLagLimit)

    local v10 = if not u2058 then 0 else u2058.GetFakePitchAngle()
    local v11 = if not u2058 then 0 else u2058.GetRollAngle()
    local format = string.format
    local v12 = tostring(u2980)
    local v13 = tostring(u3002)
    local v14 = tostring(v9)
    local v15 = tostring(if not u2058 then u409 else u2058.IsYawActive())
    local v16 = tostring(v8)
    local v17 = tostring(v3)
    local v18 = tostring(v6)
    local v19 = tostring(v7)
    local v20 = u3068
    local v21 = format("%s_%s_%s_%s_%d_%s_%s_%d_%d_%d_%s_%s_%d_%d_%d_%s", v12, v13, v14, v15, v4, v16, v17, v5, AntiAimYawModifierOffset, FakeLagLimit, v18, v19, if not u2058 then 0 else u2058.GetExtendedAngles(), v10, v11, (tostring(v20)))

    if a1 == true then
        u420 = nil
    end

    if not a1 and v21 == u420 then
        return
    end

    u420 = v21
    u1934.SendMoveConfig(u2980, u3002, v9, v1, v4, v8, v3, v5, AntiAimYawModifierOffset, FakeLagLimit, v6, v7, v2, v10, v11, u3068)
end

local function u2795(a1, a2) -- Line: 4; upvalues: RB (val), u420 (ref), u419 (ref)
    if a1 == true then
        RB(a2)
        return
    end

    if a2 == true then
        u420 = nil
    end

    if not u419 then
        u419 = true
        task.defer(RB)
    end
end

if u2058 then
    u2058.SyncMoveConfig = u2795
end

function u2514.SetBhopEnabled(a1)
    -- Line: 4
    -- upvalues: u2980 (ref), u2316 (val), u3002 (ref), u3024 (ref), u3046 (ref), u3068 (ref), u2795 (ref)
    u2980 = true
    u2316.SetMovementOptions(true, u3002, u3024, u3046, u3068)
    u2795()
end

function u2514.GetBhopEnabled() -- Line: 4
    return true
end

function u2514.SetWasdStrafeEnabled(a1)
    -- Line: 4
    -- upvalues: u3002 (ref), u2316 (val), u2980 (ref), u3024 (ref), u3046 (ref), u3068 (ref), u2795 (ref)
    u3002 = a1
    u2316.SetMovementOptions(u2980, a1, u3024, u3046, u3068)
    u2795()
end

function u2514.GetWasdStrafeEnabled() -- Line: 4; upvalues: u3002 (ref)
    return u3002
end

function u2514.SetFastStopEnabled(a1)
    -- Line: 4
    -- upvalues: u3024 (ref), u2316 (val), u2980 (ref), u3002 (ref), u3046 (ref), u3068 (ref), u2795 (ref)
    u3024 = a1
    u2316.SetMovementOptions(u2980, u3002, a1, u3046, u3068)
    u2795()
end

function u2514.GetFastStopEnabled() -- Line: 4; upvalues: u3024 (ref)
    return u3024
end

function u2514.SetFastStopInAirEnabled(a1)
    -- Line: 4
    -- upvalues: u3046 (ref), u2316 (val), u2980 (ref), u3002 (ref), u3024 (ref), u3068 (ref), u2795 (ref)
    u3046 = a1 == true
    u2316.SetMovementOptions(u2980, u3002, u3024, u3046, u3068)
    u2795()
end

function u2514.SetFastLadderEnabled(a1)
    -- Line: 4
    -- upvalues: u3068 (ref), u2316 (val), u2980 (ref), u3002 (ref), u3024 (ref), u3046 (ref), u2795 (ref)
    u3068 = a1 == true
    u2316.SetMovementOptions(u2980, u3002, u3024, u3046, u3068)
    u2795()
end

u17 = (function() -- Line: 4; upvalues: u2058 (val), u2061 (val)
    local v1 = {
        Ragebot = false,
        SilentAim = true,
        AutoScope = false,
        AutoStop = false,
        AutoReload = false,
        RagebotWantsAutoStop = false,
        AutoStopOptions = {Early = false, IfAir = false, FullStop = false, MoveBetweenShoots = false},
        PeekAssist = false,
        PeekAssistActive = false,
        PeekAssistRetreatMode = "On shot",
        PeekAssistOrigin = nil,
        PeekAssistIsRetreating = false,
        PeekMarkerPart = nil,
        PeekAssistColorInactive = Color3.fromRGB(80, 160, 255),
        PeekAssistColorActive = Color3.fromRGB(255, 120, 60),
        PeekAssistSize = 3.5,
        PeekAssistTransparency = 0.2,
        TargetSelection = "Highest damage",
        Hitchance = 0,
        MinDmg = false,
        MinDmgValue = 0,
        OverrideMinDmg = false,
        OverrideMinDmgActive = false,
        OverrideMinDmgValue = 0,
        BAim = false,
        BAimActive = false,
        BAimKey = "NONE",
        BAimMode = "Always",
        BAimTargetMode = "If lethal",
        SafePoint = false,
        SafePointActive = false,
        SafePointKey = "NONE",
        SafePointMode = "Always",
        SafePointTargetMode = "Prefer",
        SafePointHitparts = {"Head", "Chest", "Stomach"},
        AntiAimEngine = u2058,
        RageEngine = u2061,
        AntiAimPitch = "Disabled",
        CurrentLocalAntiAimPitch = 0,
        AntiAimYaw = false,
        AntiAimYawOffset = 0,
        AntiAimAtTargets = false,
        AntiAimYawModifier = "Disabled",
        AntiAimYawModifierOffset = 0,
        CurrentLocalAntiAimYaw = 0,
        LastRagebotSlotId = nil,
        Hitparts = {
            Head = false,
            UpperTorso = false,
            LowerTorso = false,
            LeftArm = false,
            RightArm = false,
            LeftLeg = false,
            RightLeg = false,
        },
        Multipoints = {
            Head = false,
            UpperTorso = false,
            LowerTorso = false,
            LeftArm = false,
            RightArm = false,
            LeftLeg = false,
            RightLeg = false,
        },
        MultipointScale = 0,
        FakeLag = false,
        FakeLagLimit = 14,
        FakeLagVariability = 0,
        ShowFake = false,
        FakeLagVisualizer = false,
        Backtrack = false,
        BacktrackTicks = 4,
        Manuals = false,
        ActiveManual = nil,
        ManualIndicators = false,
        ManualIndicatorsOffset = 80,
        ManualIndicatorsScale = 1,
        LastSentPos = Vector3.new(0, 0, 0),
        LastSentYaw = 0,
        LastSentFeetYaw = 0,
        LastSentFakeFeetYaw = nil,
        LastSentFakeTwist = nil,
        LastSentPitch = nil,
        LaggedFeetYaw = 0,
        LaggedFakeFeetYaw = nil,
        LaggedFakeTwist = nil,
        LaggedPitch = nil,
        FakeLagChoking = false,
        FakeLagUnchokeTriggered = false,
        ChokedAnimDuration = 0,
        FlushChokedPackets = nil,
        UnchokeFakeLag = nil,
        PendingShot = false,
        PendingShotYaw = nil,
        PendingShotPitch = nil,
        NoViewmodelBob = false,
        VMScale = 0.2,
        NoRecoil = false,
        BodyYaw = false,
        BodyYawInverter = false,
        BodyYawLeftLimit = 84,
        BodyYawRightLimit = 84,
        BodyYawFreestandingMode = "Off",
        BodyYawFreestanding = false,
        FreestandingDisableModifiers = false,
        FreestandingInverter = nil,
        FreestandingYaw = nil,
        FreestandingDebugData = nil,
        BodyYawOptions = {Jitter = false, RandomizeJitter = false, AntiBruteforce = false, AvoidOverlap = false},
        BodyYawAntiBruteforceInvert = false,
        BodyYawAntiBruteforceLastHitTime = 0,
        BodyYawJitterState = false,
        BodyYawJitterNextTime = 0,
        TriggerAntiBruteforce = nil,
        DoubleTap = false,
        DoubleTapActive = false,
        DoubleTapChargedTicks = 0,
        DoubleTapIsCharging = false,
        DoubleTapShifting = false,
        DoubleTapRechargeCooldownTicks = 0,
        DoubleTapKey = "NONE",
        DoubleTapMode = "Toggle",
        DoubleTapKeybind = nil,
        ExecuteDoubleTapShift = nil,
        ResetDoubleTap = nil,
        SetDoubleTapActive = nil,
        FakeDuck = false,
        FakeDuckActive = false,
        FakeDuckKey = "NONE",
        FakeDuckMode = "Hold",
        FakeDuckKeybind = nil,
        SetFakeDuckActive = nil,
        GetFakeDuckActive = nil,
        SyncMoveConfig = nil,
        Knifebot = false,
        Karambit = false,
        Butterfly = false,
        SmoothCamFollow = false,
        SmoothCamFollowAmount = 50,
        CurrentRagebotTargetSlot = nil,
    }
    v1.LastRagebotSlotId = nil

    return v1
end)()
u17.SyncMoveConfig = u2795
u2514.HvHCombat = u17

if da then
    da.HvHCombat = u17
end

do
    local function Ru()
        -- Line: 4
        -- upvalues: LocalPlayer (val), u17 (ref), u1934 (val), u67 (ref), u68 (ref), u69 (ref), u1887 (ref)
        local v1 = LocalPlayer:GetAttribute("Karambit") == true
        u17.Karambit = v1

        if u1934 and u1934.SendSetKarambit then
            u1934.SendSetKarambit(v1)
        end

        if v1 and LocalPlayer:GetAttribute("Butterfly") == true then
            return
        end

        if u67 and u68 then
            local EquippedItem = u67:GetEquippedItem()

            if EquippedItem and EquippedItem.Id == "Knife" then
                if u69 and u1887 then
                    u1887(u69, "Knife")
                end

                u68:StopLayer(4)
                u68:StopLayer(3)
                u68:PlayAnim(if not v1 then "KnifeHold" else "KarambitHold", true)
                u68:PlayAnim(if not v1 then "KnifeEquip" else "KarambitEquip", true)
            end
        end
    end

    function u17.SetKarambit(a1) -- Line: 4; upvalues: Ru (val)
        Ru()
    end

    local function Rq()
        -- Line: 4
        -- upvalues: LocalPlayer (val), u17 (ref), u1934 (val), u67 (ref), u68 (ref), u69 (ref), u1887 (ref), Ru (val)
        local v1 = LocalPlayer:GetAttribute("Butterfly") == true
        u17.Butterfly = v1

        if u1934 and u1934.SendSetKarambit then
            u1934.SendSetKarambit(v1)
        end

        if u67 and u68 then
            local EquippedItem = u67:GetEquippedItem()

            if EquippedItem and EquippedItem.Id == "Knife" then
                if u69 and u1887 then
                    u1887(u69, "Knife")
                end

                u68:StopLayer(4)
                u68:StopLayer(3)

                if v1 then
                    u68:PlayAnim("ButterflyHold", true)
                    u68:PlayAnim("ButterflyEquip", true)

                    return
                end

                Ru()
            end
        end
    end

    function u17.SetButterfly(a1) -- Line: 4; upvalues: Rq (val)
        Rq()
    end

    ;(LocalPlayer:GetAttributeChangedSignal("Karambit")):Connect(Ru)
    ;(LocalPlayer:GetAttributeChangedSignal("Butterfly")):Connect(Rq)
    Ru()
    Rq()
end

da.SetKarambit = u17.SetKarambit
u2514.SetKarambit = u17.SetKarambit
da.SetButterfly = u17.SetButterfly
u2514.SetButterfly = u17.SetButterfly

if u2058 then
    u2058.HvHCombat = u17
end

local u3070 = {
    NoSpread = false,
    RapidFire = false,
    UnhitableHitboxes = false,
    AlwaysResolve = false,
    InfWallbang = false,
    InfAmmo = false,
    X2Bhop = false,
}
u17.AdminModifiers = u3070

do
    local function v15(a1) -- Line: 4
        return {
            Enabled = a1,
            Ragebot = true,
            SilentAim = true,
            AutoScope = true,
            AutoStop = true,
            AutoStopOptions = {Early = true, IfAir = false, FullStop = true, MoveBetweenShoots = false},
            DoubleTap = false,
            DoubleTapActive = false,
            DoubleTapKey = "NONE",
            DoubleTapMode = "Toggle",
            TargetSelection = "Highest damage",
            Hitchance = 50,
            MinDmg = false,
            MinDmgValue = 10,
            OverrideMinDmg = false,
            OverrideMinDmgActive = false,
            OverrideMinDmgKey = "NONE",
            OverrideMinDmgMode = "Toggle",
            OverrideMinDmgValue = 20,
            BAim = false,
            BAimActive = false,
            BAimKey = "NONE",
            BAimMode = "Always",
            BAimTargetMode = "If lethal",
            SafePoint = false,
            SafePointActive = false,
            SafePointKey = "NONE",
            SafePointMode = "Always",
            SafePointTargetMode = "Prefer",
            SafePointHitparts = {"Head", "Chest", "Stomach"},
            Hitparts = {
                Head = true,
                UpperTorso = true,
                LowerTorso = true,
                LeftArm = false,
                RightArm = false,
                LeftLeg = false,
                RightLeg = false,
            },
            Multipoints = {
                Head = false,
                UpperTorso = false,
                LowerTorso = false,
                LeftArm = false,
                RightArm = false,
                LeftLeg = false,
                RightLeg = false,
            },
            MultipointScale = 50,
            Autowall = true,
            Awall = true,
        }
    end

    u2514.HvHWeaponConfigs = {Global = v15(true), ["SSG 08"] = v15(false), ["Desert Eagle"] = v15(false)}
end

function u17.ResetDoubleTap() -- Line: 4; upvalues: u17 (ref)
    u17.DoubleTapChargedTicks = 0
    u17.DoubleTapIsCharging = false
    u17.DoubleTapShifting = false
    u17.DoubleTapRechargeCooldownTicks = 0
    u17.DoubleTapActive = false

    if u17.DoubleTapKeybind and u17.DoubleTapKeybind.SetActive then
        u17.DoubleTapKeybind:SetActive(false, true)
    end
end

do
    local u522 = 0

    function u17.SetDoubleTapActive(a1)
        -- Line: 4
        -- upvalues: u17 (ref), u2316 (val), u522 (ref), u2795 (ref), u1793 (ref), u2224 (val)
        local v1 = a1 == true
        local v2 = u17.DoubleTapActive == true
        local v3, v4 = u2316.GetDTStats()

        if v1 == v2 then
            return
        end

        local v5 = os.clock()

        if v5 - u522 < 0.22 then
            if u17.DoubleTapKeybind and u17.DoubleTapKeybind.SetActive then
                u17.DoubleTapKeybind:SetActive(v2, true)
            end

            return
        end

        u522 = v5
        u17.DoubleTapActive = v1

        if v1 then
            u17.DoubleTapChargedTicks = 0
            u17.DoubleTapIsCharging = false

            if u17.FlushChokedPackets then
                u17.FlushChokedPackets()
            end

            if not u2795 then
                return
            end

            u2795(true)

            return
        end

        if u17.FlushChokedPackets then
            u17.FlushChokedPackets()
        end

        if not v2 or not (v4 <= v3) then
            if not u17.CancelDoubleTapCharge then
                u17.DoubleTapChargedTicks = 0
                u17.DoubleTapIsCharging = false
                u17.DoubleTapRechargeCooldownTicks = 0

                u2316.ResetDTState()
            else
                u17.CancelDoubleTapCharge()
            end
        elseif not u1793 then
            u2316.QueueDTRelease()

            u17.DoubleTapChargedTicks = 0
            u17.DoubleTapIsCharging = false
            u17.DoubleTapRechargeCooldownTicks = u2224.DT_COOLDOWN_TICKS
        elseif not u17.CancelDoubleTapCharge then
            u17.DoubleTapChargedTicks = 0
            u17.DoubleTapIsCharging = false
            u17.DoubleTapRechargeCooldownTicks = 0

            u2316.ResetDTState()
        else
            u17.CancelDoubleTapCharge()
        end

        if u2795 then
            u2795(true)
        end
    end
end

u2514.SetDoubleTapActive = u17.SetDoubleTapActive

do
    local u538 = {"Head", "LeftArm", "RightArm", "LeftLeg", "RightLeg"}

    function u17.SyncActiveCombatConfig(a1)
        -- Line: 4
        -- upvalues: u2514 (val), u2061 (val), u17 (ref), u538 (val), u2795 (ref)
        local Awall, v1, v2, v3
        local HvHWeaponConfigs = u2514.HvHWeaponConfigs or {}
        local Global = HvHWeaponConfigs.Global or {}
        local v4 = HvHWeaponConfigs["SSG 08"]
        local v5 = HvHWeaponConfigs["Desert Eagle"]
        local v6 = false
        local v7 = Global

        if a1 ~= "Scout" or not v4 then
 

============================================================
SOURCE: StarterPlayerScripts.dg | StarterPlayer.StarterPlayerScripts.dg
============================================================
Source length: 454032
SOURCE TRIMMED to 27000 chars
-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.dg
-- Decompile time: 191.35 ms

local ga = require(((game:GetService("ReplicatedStorage")):WaitForChild("SharedEngine")):WaitForChild("ga"))
local u15 = ga[22]
local u21 = game:GetService("ReplicatedStorage")
local u22 = ga[17]
local u23 = ga[7]
local u24 = ga[9]
local u25 = ga[11]
local u26 = ga[15]
local u27 = ga[18]
local u28 = ga[21]

pcall(function() -- Line: 4; upvalues: u27 (val), u28 (val)
    u27:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, false)
    u27:SetCoreGuiEnabled(Enum.CoreGuiType.Chat, false)

    local ChatWindowConfiguration = u28:FindFirstChild("ChatWindowConfiguration")

    if ChatWindowConfiguration then
        ChatWindowConfiguration.Enabled = false
    end

    local ChatInputBarConfiguration = u28:FindFirstChild("ChatInputBarConfiguration")

    if ChatInputBarConfiguration then
        ChatInputBarConfiguration.Enabled = false
    end
end)

local LocalPlayer = u15.LocalPlayer
local u37 = LocalPlayer:WaitForChild("PlayerGui")
local SharedEngine = u21:WaitForChild("SharedEngine")
local u48 = require(SharedEngine:WaitForChild("at"))
local u55 = require(SharedEngine:WaitForChild("ax"))
local u62 = require(SharedEngine:WaitForChild("fh"))
local u69 = require(SharedEngine:WaitForChild("da"))
local u76 = require(SharedEngine:WaitForChild("en"))
local u83 = require(SharedEngine:WaitForChild("df"))
local u90 = require(SharedEngine:WaitForChild("eh"))

require((SharedEngine:WaitForChild("ft")))

local u104 = require(SharedEngine:WaitForChild("fl"))
local fv = require(SharedEngine:WaitForChild("fv"))
local SV_BACKPACK_SYNC = u83.Opcodes.SV_BACKPACK_SYNC

u83.GetUnreliableEvent()

local u117 = u83.GetReliableEvent()
local FireServer = u117.FireServer
local u124 = Font.new("rbxassetid://12187375422", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
local u130 = Font.new("rbxassetid://12187375422", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
local u136 = Font.new("rbxassetid://12187375422", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
local u142 = Font.new("rbxasset://fonts/families/Oswald.json", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
local u143 = {
    Knife = "rbxassetid://70960871195271",
    Karambit = "rbxassetid://120751722413293",
    Butterfly = "rbxassetid://111124636691005",
    Balisong = "rbxassetid://111124636691005",
    Deagle = "rbxassetid://130484320728025",
    ["Desert Eagle"] = "rbxassetid://130484320728025",
    Scout = "rbxassetid://96142540919110",
    ["SSG 08"] = "rbxassetid://96142540919110",
    AK47 = "rbxassetid://128350364872474",
    AWP = "rbxassetid://113148917969890",
    G3SG1 = "rbxassetid://100763505178142",
    Tec9 = "rbxassetid://131664116590709",
    ["Tec-9"] = "rbxassetid://131664116590709",
    ["TEC-9"] = "rbxassetid://131664116590709",
    R8 = "rbxassetid://130484320728025",
    ["R8 Revolver"] = "rbxassetid://130484320728025",
    Glock = "rbxassetid://77342029832358",
    C4 = "rbxassetid://137019640976200",
    HE = "rbxassetid://137592331957143",
    Molotov = "rbxassetid://79716586365293",
    Zeus = "rbxassetid://105849873946659",
    ["Zeus x27"] = "rbxassetid://105849873946659",
}
local u171 = Color3.fromRGB(184, 214, 239)
local u177 = Color3.fromRGB(234, 210, 139)
local u183 = Color3.fromRGB(214, 0, 0)
local u189 = Color3.fromRGB(58, 7, 7)
local u195 = Color3.fromRGB(0, 0, 0)
local u196 = {
    Knife = "rbxassetid://136729952609515",
    CT_Knife = "rbxassetid://136729952609515",
    T_Knife = "rbxassetid://91375814135483",
    Karambit = "rbxassetid://120751722413293",
    Butterfly = "rbxassetid://111124636691005",
    Balisong = "rbxassetid://111124636691005",
    Zeus = "rbxassetid://105849873946659",
    ["Zeus x27"] = "rbxassetid://105849873946659",
    Deagle = "rbxassetid://130484320728025",
    ["Desert Eagle"] = "rbxassetid://130484320728025",
    Scout = "rbxassetid://96142540919110",
    ["SSG 08"] = "rbxassetid://96142540919110",
    ["SSG-08"] = "rbxassetid://96142540919110",
    AWP = "rbxassetid://128322472496551",
    AK47 = "rbxassetid://103328569146383",
    ["AK-47"] = "rbxassetid://103328569146383",
    M4A4 = "rbxassetid://100848375948816",
    ["M4A1-S"] = "rbxassetid://101776623713550",
    M4A1 = "rbxassetid://101776623713550",
    Glock = "rbxassetid://132981893698378",
    HE = "rbxassetid://130530858077564",
    ["HE Grenade"] = "rbxassetid://130530858077564",
    Molotov = "rbxassetid://97598614084572",
    ["Glock-18"] = "rbxassetid://132981893698378",
    USP = "rbxassetid://86980467045933",
    ["USP-S"] = "rbxassetid://86980467045933",
    P250 = "rbxassetid://102021838083248",
    P2000 = "rbxassetid://102021838083248",
    ["TEC-9"] = "rbxassetid://82558165508334",
    Tec9 = "rbxassetid://82558165508334",
    ["Tec-9"] = "rbxassetid://82558165508334",
    R8 = "rbxassetid://130484320728025",
    ["R8 Revolver"] = "rbxassetid://130484320728025",
    ["Five-seveN"] = "rbxassetid://103047103081406",
    Dual_Berettas = "rbxassetid://130510965833386",
    ["CZ75-Auto"] = "rbxassetid://119568499682206",
    MP9 = "rbxassetid://104781707426369",
    MP7 = "rbxassetid://132243524456830",
    ["MP5-SD"] = "rbxassetid://126901112931486",
    ["MAC-10"] = "rbxassetid://72879107579572",
    ["UMP-45"] = "rbxassetid://97747164267995",
    P90 = "rbxassetid://112640762739116",
    ["PPSH-41"] = "rbxassetid://83510034983849",
    Famas_F1 = "rbxassetid://124612650211720",
    Famas = "rbxassetid://124612650211720",
    Galil = "rbxassetid://84027416531227",
    Galil_ACE = "rbxassetid://84027416531227",
    AUG = "rbxassetid://78883991167232",
    AUG_A3 = "rbxassetid://78883991167232",
    SG_553 = "rbxassetid://100688760178782",
    ["SCAR-20"] = "rbxassetid://91661422219754",
    G3SG1 = "rbxassetid://103622033073452",
    Remington_870 = "rbxassetid://79170135549001",
    XM1014 = "rbxassetid://78511979539734",
    ["MAG-7"] = "rbxassetid://92644632368344",
    ["Sawed-Off"] = "rbxassetid://104613794906232",
}
u196.Karambit = "rbxassetid://120751722413293"
u196.Butterfly = "rbxassetid://111124636691005"
u196.Balisong = "rbxassetid://111124636691005"
u196.Shadow_Daggers = "rbxassetid://116152000898575"
u196.Kukri = "rbxassetid://90685362564430"
u196.Jagdkommando = "rbxassetid://131655986965000"
u196.Cleaver = "rbxassetid://79270649122459"
u196.Bomb = "rbxassetid://137019640976200"
u196.C4 = "rbxassetid://137019640976200"
local u267 = Color3.fromRGB(184, 214, 239)
local u273 = Color3.fromRGB(234, 210, 139)
local u279 = Color3.new(1, 1, 1)
local u284 = Color3.fromRGB(255, 0, 4)
local u290 = Color3.fromRGB(255, 203, 107)
local u291 = {
    ["1"] = 0.125,
    ["2"] = 0.14285714285714285,
    ["3"] = 0.16666666666666666,
    ["4"] = 0.16666666666666666,
    ["5"] = 0.16666666666666666,
    ["6"] = 0.16666666666666666,
    ["7"] = 0.14285714285714285,
    ["8"] = 0.16666666666666666,
    ["9"] = 0.16666666666666666,
    ["0"] = 0.16666666666666666,
    [" "] = 0.16666666666666666,
    ["$"] = 0.16666666666666666,
}
local u309 = TweenInfo.new(0.05, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
local u315 = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local u319 = u48.create(
    "ScreenGui",
    {
        Name = "KontraHUD",
        ResetOnSpawn = false,
        IgnoreGuiInset = true,
        DisplayOrder = 105,
        Parent = u37,
    }
)
local u336 = u48.create(
    "Frame",
    {
        Name = "Down",
        Visible = false,
        Active = false,
        Selectable = false,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.965),
        Size = UDim2.fromScale(0.65, 0.06),
        Parent = u319,
    }
)

u48.create(
    "UIAspectRatioConstraint",
    {Name = "DownRatio", AspectRatio = 15, Parent = u336}
)

local v1 = u48.create(
    "Frame",
    {
        Name = "Circle",
        ZIndex = 10,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.4),
        Size = UDim2.fromScale(0.9, 0.9),
        Corner = UDim.new(1, 0),
        Parent = u336,
    }
)
local u367 = u48.create(
    "UIStroke",
    {
        Name = "CircleStroke",
        Thickness = 0.04,
        Color = u267,
        StrokeSizingMode = Enum.StrokeSizingMode.ScaledSize,
        Parent = v1,
    }
)

u48.create(
    "UIAspectRatioConstraint",
    {Name = "CircleRatio", DominantAxis = Enum.DominantAxis.Height, Parent = v1}
)

u48.create(
    "ImageLabel",
    {
        Name = "CircleBlur",
        Image = "rbxassetid://108060254555731",
        ImageTransparency = 0.74,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(1, 1),
        Corner = UDim.new(1, 0),
        Parent = v1,
    }
)

local u416 = u48.create(
    "ImageButton",
    {
        Name = "TeamIcon",
        Active = false,
        Image = "rbxassetid://80131603188765",
        ZIndex = 12,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        ScaleType = Enum.ScaleType.Fit,
        Size = UDim2.fromScale(0.8, 0.8),
        Corner = UDim.new(1, 0),
        Parent = v1,
    }
)
local v2 = u48.create(
    "Frame",
    {
        Name = "LeftLine",
        BackgroundTransparency = 0.5,
        ZIndex = 8,
        AnchorPoint = Vector2.new(1, 0.5),
        BackgroundColor3 = u279,
        Position = UDim2.new(0, -4, 0.5, 0),
        Size = UDim2.new(3.5, 0, 0, 1),
        Parent = v1,
    }
)

u48.create(
    "UIGradient",
    {
        Name = "LeftGradient",
        Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), (NumberSequenceKeypoint.new(1, 0))}),
        Parent = v2,
    }
)

v2 = u48.create(
    "Frame",
    {
        Name = "RightLine",
        BackgroundTransparency = 0.5,
        ZIndex = 8,
        AnchorPoint = Vector2.new(0, 0.5),
        BackgroundColor3 = u279,
        Position = UDim2.new(1, 4, 0.5, 0),
        Size = UDim2.new(3.5, 0, 0, 1),
        Parent = v1,
    }
)
u48.create(
    "UIGradient",
    {
        Name = "RightGradient",
        Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), (NumberSequenceKeypoint.new(1, 1))}),
        Parent = v2,
    }
)

local u487 = nil
local u488 = nil
local u489 = false
local u490 = nil
local u491 = nil
local u492 = nil
local u493 = nil
local u494 = 0
local u495 = 0
local u496 = 0
local u497 = 0
local u498 = nil
local u499 = nil
local u500 = nil
local u501 = nil
local u502 = nil
local u503 = false
local u504 = nil
local u505 = nil
local u506 = nil
local u507 = nil
local u508 = nil
local u509 = nil

;(function()
    -- Line: 4
    -- upvalues: u48 (val), u319 (val), u488 (ref), LocalPlayer (val), u124 (val), u279 (val), u291 (val), u501 (ref)
    -- upvalues: u336 (val), u284 (val), u23 (val), u26 (val), u69 (val), u55 (val), u83 (val), u22 (val), u315 (val)
    -- upvalues: u309 (val), u498 (ref), u499 (ref), u500 (ref), u143 (val), u196 (val), u90 (val), u62 (val)
    -- upvalues: u491 (ref), u117 (val), SV_BACKPACK_SYNC (val), u493 (ref), u494 (ref), u495 (ref), u496 (ref)
    -- upvalues: u497 (ref), u492 (ref), u37 (val), u487 (ref), u416 (val), u367 (val), u273 (val), u267 (val)
    -- upvalues: u502 (ref), u142 (val)
    local Button_2
    local u17 = u48.create(
        "Frame",
        {
            Name = "Money",
            AutoLocalize = false,
            ZIndex = 9,
            Visible = false,
            AnchorPoint = Vector2.new(0, 1),
            Position = UDim2.fromScale(0.015, 0.98),
            Size = UDim2.fromScale(0.8, 0.04),
            Parent = u319,
        }
    )

    u48.create(
        "UIAspectRatioConstraint",
        {
            Name = "UIAspectRatioConstraint",
            AspectRatio = 2.5,
            AspectType = Enum.AspectType.ScaleWithParentSize,
            DominantAxis = Enum.DominantAxis.Height,
            Parent = u17,
        }
    )

    u488 = u48.create(
        "ImageLabel",
        {
            Name = "BuyZone",
            AutoLocalize = false,
            BackgroundTransparency = 0,
            Image = "rbxassetid://76451012510004",
            ZIndex = 18,
            AnchorPoint = Vector2.new(1, 0.5),
            BackgroundColor3 = Color3.fromRGB(124, 204, 129),
            ImageColor3 = Color3.fromRGB(50, 50, 50),
            Position = UDim2.fromScale(1.4, 0.5),
            ScaleType = Enum.ScaleType.Fit,
            Size = UDim2.fromScale(0.75, 0.75),
            SizeConstraint = Enum.SizeConstraint.RelativeYY,
            Visible = LocalPlayer:GetAttribute("InBuyZone") == true,
            Corner = UDim.new(0.1, 0),
            Parent = u17,
        },
        {
            u48.create(
                "UIAspectRatioConstraint",
                {DominantAxis = Enum.DominantAxis.Height}
            ),
        }
    )
    local create_5 = u48.create
    local v1 = {
        Name = "PlantZone",
        AutoLocalize = false,
        BackgroundTransparency = 0,
        Image = "rbxassetid://137019640976200",
        ZIndex = 18,
        AnchorPoint = Vector2.new(1, 0.5),
        BackgroundColor3 = Color3.fromRGB(220, 80, 50),
        ImageColor3 = Color3.fromRGB(255, 255, 255),
        Position = UDim2.fromScale(1.8, 0.5),
        ScaleType = Enum.ScaleType.Fit,
        Size = UDim2.fromScale(0.75, 0.75),
        SizeConstraint = Enum.SizeConstraint.RelativeYY,
    }
    local v2 = false

    if LocalPlayer:GetAttribute("InPlantZone") == true then
        v2 = LocalPlayer:GetAttribute("Team") == "T"
    end

    v1.Visible = v2
    v1.Corner = UDim.new(0.1, 0)
    v1.Parent = u17
    local u135 = create_5(
        "ImageLabel",
        v1,
        {
            u48.create(
                "UIAspectRatioConstraint",
                {DominantAxis = Enum.DominantAxis.Height}
            ),
        }
    )
    local v3 = u48.create(
        "Frame",
        {
            Name = "Frame",
            Size = UDim2.fromScale(1, 1),
            List = {
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Right,
            },
            Parent = u17,
        }
    )
    local u148 = {}

    local function Jj(a1, a2) -- Line: 4; upvalues: u124 (upval), u279 (upval)
        local TextLabel
        local Frame = Instance.new("Frame")
        Frame.Name = tostring(a2)
        Frame.AnchorPoint = Vector2.new(1, 0)
        Frame.AutoLocalize = false
        Frame.BackgroundTransparency = 1
        Frame.ClipsDescendants = true
        Frame.Position = UDim2.fromScale(1, 0)
        Frame.Size = UDim2.fromScale(0.167, 1)
        Frame.ZIndex = 9
        local UIPageLayout = Instance.new("UIPageLayout")
        UIPageLayout.Name = "UIPageLayout"
        UIPageLayout.Circular = true
        UIPageLayout.FillDirection = Enum.FillDirection.Vertical
        UIPageLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right
        UIPageLayout.VerticalAlignment = Enum.VerticalAlignment.Center
        UIPageLayout.TouchInputEnabled = false
        UIPageLayout.ScrollWheelInputEnabled = false
        UIPageLayout.GamepadInputEnabled = false
        UIPageLayout.Parent = Frame
        local v1 = {}

        for i, j in {"1", "2", "3", "4", "5", "6", "7", "8", "9", "0", "$", " "} do
            TextLabel = Instance.new("TextLabel")
            TextLabel.Name = j
            TextLabel.AnchorPoint = Vector2.new(1, 0)
            TextLabel.AutoLocalize = false
            TextLabel.BackgroundTransparency = 1
            TextLabel.FontFace = u124
            TextLabel.Position = UDim2.fromScale(1, 0)
            TextLabel.Size = UDim2.fromScale(6, 1)
            TextLabel.Text = j
            TextLabel.TextColor3 = u279
            TextLabel.TextScaled = true
            TextLabel.TextXAlignment = Enum.TextXAlignment.Right
            TextLabel.ZIndex = 9
            TextLabel.Parent = Frame
            v1[j] = TextLabel
        end

        Frame.Parent = a1

        return {Frame = Frame, Layout = UIPageLayout, Labels = v1}
    end

    for i = 1, 6 do
        u148[i] = (Jj(v3, i))
    end

    function u501(a1) -- Line: 4; upvalues: u148 (val), u291 (upval)
        local v1, v2
        local v3 = "$" .. tostring(a1)
        local v4 = #v3

        if v4 < 6 then
            v3 = (string.rep(" ", 6 - v4)) .. v3
        end

        for i = 1, 6 do
            v4 = u148[i]

            if v4 then
                v1 = string.sub(v3, i, i)

                if v1 == "" then
                    v1 = " "
                end

                v2 = v4.Labels[v1]

                if v2 then
                    v4.Layout:JumpTo(v2)
                end

                v2 = u291[v1] or 0.166667
                v4.Frame.Size = UDim2.new(v2, 0, 1, 0)
            end
        end
    end

    local Frame_7 = Instance.new("Frame")
    Frame_7.Name = "Health"
    Frame_7.AnchorPoint = Vector2.new(0, 0.5)
    Frame_7.BackgroundTransparency = 1
    Frame_7.Position = UDim2.fromScale(0.125, 0.5)
    Frame_7.Size = UDim2.fromScale(0.065, 0.9)
    Frame_7.Parent = u336
    local u190 = Instance.new("ImageLabel")
    u190.Name = "HPBlur"
    u190.AnchorPoint = Vector2.new(0, 0.5)
    u190.BackgroundTransparency = 1
    u190.Image = "rbxassetid://6430908053"
    u190.ImageColor3 = Color3.fromRGB(255, 75, 75)
    u190.ImageTransparency = 1
    u190.Position = UDim2.fromScale(-0.2, 0.5)
    u190.Size = UDim2.fromScale(1.4, 1.4)
    u190.ScaleType = Enum.ScaleType.Fit
    u190.ZIndex = 1
    u190.Parent = Frame_7
    local TextLabel = Instance.new("TextLabel")
    TextLabel.Name = "DropHP"
    TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)
    TextLabel.BackgroundTransparency = 1
    TextLabel.FontFace = u124
    TextLabel.Position = UDim2.fromScale(0.5, 0.45)
    TextLabel.Size = UDim2.fromScale(1, 0.8)
    TextLabel.Text = "100"
    TextLabel.TextColor3 = u284
    TextLabel.TextScaled = true
    TextLabel.TextTransparency = 1
    TextLabel.ZIndex = 8
    TextLabel.Parent = Frame_7
    local TextLabel_2 = Instance.new("TextLabel")
    TextLabel_2.Name = "HealthText"
    TextLabel_2.AnchorPoint = Vector2.new(0.5, 0.5)
    TextLabel_2.BackgroundTransparency = 1
    TextLabel_2.FontFace = u124
    TextLabel_2.Position = UDim2.fromScale(0.5, 0.45)
    TextLabel_2.Size = UDim2.fromScale(1, 0.8)
    TextLabel_2.Text = "100"
    TextLabel_2.TextColor3 = u279
    TextLabel_2.TextScaled = true
    TextLabel_2.ZIndex = 9
    TextLabel_2.Parent = Frame_7
    local Frame_8 = Instance.new("Frame")
    Frame_8.Name = "HealthLine"
    Frame_8.BackgroundTransparency = 1
    Frame_8.Position = UDim2.fromScale(0, 0.75)
    Frame_8.Size = UDim2.fromScale(1, 0.1)
    Frame_8.Parent = Frame_7
    local u275 = Instance.new("Frame")
    u275.Name = "HealthBar"
    u275.AnchorPoint = Vector2.new(0, 0.5)
    u275.BackgroundColor3 = u279
    u275.BackgroundTransparency = 0.2
    u275.BorderSizePixel = 0
    u275.Position = UDim2.fromScale(0, 0.5)
    u275.Size = UDim2.fromScale(1, 1)
    u275.Parent = Frame_8
    local Frame = Instance.new("Frame")
    Frame.Name = "RedBar"
    Frame.AnchorPoint = Vector2.new(1, 0.5)
    Frame.BackgroundColor3 = u279
    Frame.BackgroundTransparency = 0.5
    Frame.BorderSizePixel = 0
    Frame.Position = UDim2.fromScale(1, 0.5)
    Frame.Size = UDim2.fromScale(0, 1)
    local UIGradient = Instance.new("UIGradient")
    UIGradient.Name = "HealthGradient"
    UIGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, u284),
        (ColorSequenceKeypoint.new(1, Color3.new(0, 0, 0))),
    })
    UIGradient.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0),
        NumberSequenceKeypoint.new(0.9, 1),
        (NumberSequenceKeypoint.new(1, 1)),
    })
    UIGradient.Parent = Frame
    Frame.Parent = Frame_8
    local Frame_2 = Instance.new("Frame")
    Frame_2.Name = "Shield"
    Frame_2.AnchorPoint = Vector2.new(0, 0.5)
    Frame_2.BackgroundTransparency = 1
    Frame_2.Position = UDim2.fromScale(0.075, 0.5)
    Frame_2.Size = UDim2.fromScale(0.04, 1)
    Frame_2.Visible = true
    Frame_2.Parent = u336
    local u367_2 = Instance.new("TextLabel")
    u367_2.Name = "ArmorText"
    u367_2.AnchorPoint = Vector2.new(0.5, 0.5)
    u367_2.BackgroundTransparency = 1
    u367_2.FontFace = u124
    u367_2.Position = UDim2.fromScale(0.5, 0.515)
    u367_2.Size = UDim2.fromScale(0.75, 1)
    u367_2.SizeConstraint = Enum.SizeConstraint.RelativeXX
    u367_2.Text = "100"
    u367_2.TextColor3 = u279
    u367_2.TextScaled = true
    u367_2.ZIndex = 9
    u367_2.Parent = Frame_2
    local ImageLabel = Instance.new("ImageLabel")
    ImageLabel.Name = "Armor"
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
    ImageLabel.BackgroundTransparency = 1
    ImageLabel.Image = "rbxassetid://91731410947069"
    ImageLabel.ImageColor3 = Color3.fromRGB(172, 195, 220)
    ImageLabel.ImageTransparency = 0.2
    ImageLabel.Position = UDim2.fromScale(0.5, 0.5)
    ImageLabel.ScaleType = Enum.ScaleType.Fit
    ImageLabel.Size = UDim2.fromScale(1, 0.7)
    ImageLabel.ZIndex = 2
    local UIScale_2 = Instance.new("UIScale")
    UIScale_2.Scale = 1.35
    UIScale_2.Parent = ImageLabel
    ImageLabel.Parent = Frame_2
    local ImageLabel_2 = Instance.new("ImageLabel")
    ImageLabel_2.Name = "ArmorHelmet"
    ImageLabel_2.AnchorPoint = Vector2.new(0.5, 0.5)
    ImageLabel_2.BackgroundTransparency = 1
    ImageLabel_2.Image = "rbxassetid://110203604577722"
    ImageLabel_2.Position = UDim2.fromScale(0.5, 0.5)
    ImageLabel_2.ScaleType = Enum.ScaleType.Fit
    ImageLabel_2.Size = UDim2.fromScale(1, 0.8)
    ImageLabel_2.ZIndex = 3
    ImageLabel_2.Visible = false
    local UIScale_3 = Instance.new("UIScale")
    UIScale_3.Scale = 1.35
    UIScale_3.Parent = ImageLabel_2
    ImageLabel_2.Parent = Frame_2
    local Frame_3 = Instance.new("Frame")
    Frame_3.Name = "Ammo"
    Frame_3.AnchorPoint = Vector2.new(0, 0.5)
    Frame_3.BackgroundTransparency = 1
    Frame_3.Position = UDim2.fromScale(0.775, 0.5)
    Frame_3.Size = UDim2.fromScale(0.2, 0.9)
    Frame_3.Parent = u336
    local TextLabel_3 = Instance.new("TextLabel")
    TextLabel_3.Name = "AmmoLeftText"
    TextLabel_3.AnchorPoint = Vector2.new(0, 0.5)
    TextLabel_3.BackgroundTransparency = 1
    TextLabel_3.FontFace = u124
    TextLabel_3.Position = UDim2.fromScale(0, 0.5)
    TextLabel_3.Size = UDim2.fromScale(0.5, 1)
    TextLabel_3.Text = "10"
    TextLabel_3.TextColor3 = u279
    TextLabel_3.TextScaled = true
    TextLabel_3.ZIndex = 9
    TextLabel_3.Parent = Frame_3
    local ImageLabel_3 = Instance.new("ImageLabel")
    ImageLabel_3.Name = "AMBlur"
    ImageLabel_3.AnchorPoint = Vector2.new(0, 0.5)
    ImageLabel_3.BackgroundTransparency = 1
    ImageLabel_3.Image = "rbxassetid://6430908053"
    ImageLabel_3.ImageColor3 = Color3.fromRGB(255, 75, 75)
    ImageLabel_3.ImageTransparency = 0.2
    ImageLabel_3.Position = UDim2.fromScale(-0.25, 0.5)
    ImageLabel_3.Size = UDim2.fromScale(1, 1)
    ImageLabel_3.ScaleType = Enum.ScaleType.Fit
    ImageLabel_3.Visible = false
    ImageLabel_3.ZIndex = 1
    ImageLabel_3.Parent = Frame_3
    local Frame_9 = Instance.new("Frame")
    Frame_9.Name = "StoredAmmo"
    Frame_9.AnchorPoint = Vector2.new(1, 0.5)
    Frame_9.BackgroundTransparency = 1
    Frame_9.Position = UDim2.fromScale(1, 0.5)
    Frame_9.Size = UDim2.fromScale(0.5, 0.9)
    Frame_9.Parent = Frame_3
    local Frame_10 = Instance.new("Frame")
    Frame_10.Name = "AmmoLine"
    Frame_10.AnchorPoint = Vector2.new(1, 0.5)
    Frame_10.BackgroundColor3 = u279
    Frame_10.BackgroundTransparency = 0.6
    Frame_10.BorderSizePixel = 0
    Frame_10.Position = UDim2.fromScale(0, 0.5)
    Frame_10.Size = UDim2.fromScale(0.025, 0.5)
    Frame_10.Parent = Frame_9
    local TextLabel_4 = Instance.new("TextLabel")
    TextLabel_4.Name = "AmmoRightText"
    TextLabel_4.AnchorPoint = Vector2.new(0, 0.5)
    TextLabel_4.BackgroundTransparency = 1
    TextLabel_4.FontFace = u124
    TextLabel_4.Position = UDim2.fromScale(0, 0.5)
    TextLabel_4.Size = UDim2.fromScale(0.4, 0.5)
    TextLabel_4.Text = "90"
    TextLabel_4.TextColor3 = u279
    TextLabel_4.TextScaled = true
    TextLabel_4.ZIndex = 9
    TextLabel_4.Parent = Frame_9
    local ImageLabel_4 = Instance.new("ImageLabel")
    ImageLabel_4.Name = "AmmoIcon"
    ImageLabel_4.AnchorPoint = Vector2.new(0, 0.5)
    ImageLabel_4.BackgroundTransparency = 1
    ImageLabel_4.Image = "rbxassetid://98690031947493"
    ImageLabel_4.Position = UDim2.fromScale(0.5, 0.5)
    ImageLabel_4.ScaleType = Enum.ScaleType.Fit
    ImageLabel_4.Size = UDim2.fromScale(0.3, 0.5)
    ImageLabel_4.ZIndex = 2
    ImageLabel_4.Parent = Frame_9
    local TouchEnabled_2 = u23.TouchEnabled
        and (not u23.KeyboardEnabled or not u23.MouseEnabled)
    local Frame_4 = Instance.new("Frame")
    Frame_4.Name = "Inventory"
    Frame_4.AnchorPoint = Vector2.new(1, 1)
    Frame_4.BackgroundTransparency = 1
    local u608 = Instance.new("UIAspectRatioConstraint")
    u608.AspectRatio = 1.3
    u608.Parent = if not TouchEnabled_2 then Frame_4 else nil

    if not TouchEnabled_2 then
        Frame_4.Position = UDim2.fromScale(0.985, 0.985)
        Frame_4.Size = UDim2.fromScale(0.24, 0.28)
    else
        local success, v4
        local X = 14
        success, _, v4 = pcall(function() -- Line: 4; upvalues: u26 (upval)
            return u26:GetGuiInset()
        end)

        if success and v4 and X < v4.X then
            X = v4.X
        end

        Frame_4.Position = UDim2.new(1, -X - 6, 0.54, 0)
        Frame_4.Size = UDim2.new(0, 80, 0, 135)
    end

    Frame_4.ZIndex = 30
    Frame_4.Visible = false
    Frame_4.Parent = u319
    local CurrentCamera = Workspace.CurrentCamera

    if CurrentCamera then
        (CurrentCamera:GetPropertyChangedSignal("ViewportSize")):Connect(function()
            -- Line: 4
            -- upvalues: u23 (upval), u26 (upval), Frame_4 (val), u608 (val)
            local success, v1
            local TouchEnabled = u23.TouchEnabled
                and (not u23.KeyboardEnabled or not u23.MouseEnabled)

            if not TouchEnabled then
                Frame_4.Position = UDim2.fromScale(0.985, 0.985)
                Frame_4.Size = UDim2.fromScale(0.24, 0.28)
                u608.Parent = Frame_4

                return
            end

            local X = 14
            success, _, v1 = pcall(function() -- Line: 4; upvalues: u26 (upval)
                return u26:GetGuiInset()
            end)

            if success and v1 and X < v1.X then
                X = v1.X
            end

            Frame_4.Position = UDim2.new(1, -X - 6, 0.54, 0)
            Frame_4.Size = UDim2.new(0, 80, 0, 135)
            u608.Parent = nil
        end)
    end

    local u665 = {}
    local u666 = nil

    local function Xv(a1, a2, a3) -- Line: 4; upvalues: Frame_4 (val), u124 (upval), u279 (upval), u665 (val)
        local Frame = Instance.new("Frame")
        Frame.Name = a2
     

============================================================
SOURCE: SharedEngine.bb | ReplicatedStorage.SharedEngine.bb
============================================================
Source length: 11785
-- Script path: game:GetService("ReplicatedStorage").SharedEngine.bb
-- Decompile time: 4.66 ms

local find = table.find
local insert = table.insert
local u9 = require(script:WaitForChild("c"))
local u17 = require(script:WaitForChild("bu"))
local u25 = require(script:WaitForChild("er"))
local fr = require(script:WaitForChild("fr"))
local u33 = {
    Overrides = u9.Overrides,
    PlistData = u9.PlistData,
    CurrentTarget = u9.CurrentTarget,
    LastCycleSlotId = 0,
    NormalizeHitbox = u9.NormalizeHitbox,
    HitboxNameToIndex = u9.HitboxNameToIndex,
    HitboxIndexToName = u9.HitboxIndexToName,
    SetSlotMappings = fr.SetSlotMappings,
    ResolveSlotId = fr.ResolveSlotId,
    GetSlotPlayer = fr.GetSlotPlayer,
    IsProtected = fr.IsProtected,
    SetPlist = fr.SetPlist,
    GetPlist = fr.GetPlist,
    ResetPlist = fr.ResetPlist,
    ResetAllPlist = fr.ResetAllPlist,
    GetResolvedEnemyPitch = u17.GetResolvedEnemyPitch,
    GetResolvedEnemyYaw = u17.GetResolvedEnemyYaw,
}

function u33.GetResolverState(a1) -- Line: 4; upvalues: u9 (val)
    return u9.ResolverState[a1]
end

u33.ResetResolverState = u9.ResetResolverState

function u33.SetResolverEnabled(a1) -- Line: 4; upvalues: u9 (val), u17 (val)
    u9.ResolverConfig.Enabled = a1 == true
    u17.InvalidateCache()
end

function u33.GetResolverEnabled() -- Line: 4; upvalues: u9 (val)
    return u9.ResolverConfig.Enabled == true
end

function u33.SetResolverMode(a1) -- Line: 4; upvalues: u9 (val), u17 (val)
    u9.ResolverConfig.Mode = a1 or "Adaptive"
    u17.InvalidateCache()
end

function u33.GetResolverMode() -- Line: 4; upvalues: u9 (val)
    return u9.ResolverConfig.Mode or "Adaptive"
end

function u33.SetResolverMissLimit(a1) -- Line: 4; upvalues: u9 (val)
    u9.ResolverConfig.MissLimit = math.max(1, (math.floor(a1 or 1)))
end

function u33.GetResolverMissLimit() -- Line: 4; upvalues: u9 (val)
    return u9.ResolverConfig.MissLimit or 1
end

function u33.SetResolverBaimAfterMisses(a1) -- Line: 4; upvalues: u9 (val)
    u9.ResolverConfig.BaimAfterMisses = math.max(0, (math.floor(a1 or 0)))
end

function u33.GetResolverBaimAfterMisses() -- Line: 4; upvalues: u9 (val)
    return u9.ResolverConfig.BaimAfterMisses or 2
end

function u33.OverrideEnabled(a1) -- Line: 4; upvalues: u9 (val)
    u9.Overrides.Enabled = a1
end

function u33.GetOverrideEnabled() -- Line: 4; upvalues: u9 (val)
    return u9.Overrides.Enabled
end

function u33.IsRagebotActive() -- Line: 4; upvalues: u9 (val)
    local Overrides = u9.Overrides

    if Overrides.Enabled ~= nil then
        return Overrides.Enabled == true
    end

    if Overrides.MinDmg == nil
        and Overrides.Hitchance == nil
        and Overrides.Hitboxes == nil
        and Overrides.HitboxPriority == nil
        and Overrides.TargetSelection == nil then
        return nil
    end

    return true
end

function u33.OverrideSilentAim(a1) -- Line: 4; upvalues: u9 (val)
    u9.Overrides.SilentAim = a1
end

function u33.GetOverrideSilentAim() -- Line: 4; upvalues: u9 (val)
    return u9.Overrides.SilentAim
end

function u33.OverrideAwall(a1) -- Line: 4; upvalues: u9 (val)
    u9.Overrides.Awall = a1
    u9.Overrides.Autowall = a1
end

function u33.OverrideAutowall(a1) -- Line: 4; upvalues: u9 (val)
    u9.Overrides.Awall = a1
    u9.Overrides.Autowall = a1
end

function u33.GetOverrideAwall() -- Line: 4; upvalues: u9 (val)
    return u9.Overrides.Awall
end

function u33.GetOverrideAutowall() -- Line: 4; upvalues: u9 (val)
    return u9.Overrides.Autowall
end

function u33.OverrideMinDmg(a1) -- Line: 4; upvalues: u9 (val)
    u9.Overrides.MinDmg = if a1 == nil then nil else math.max(0, a1)
end

function u33.GetOverrideMinDmg() -- Line: 4; upvalues: u9 (val)
    return u9.Overrides.MinDmg
end

function u33.OverrideHitchance(a1) -- Line: 4; upvalues: u9 (val)
    u9.Overrides.Hitchance = if a1 == nil then nil else math.clamp(a1, 0, 100)
end

function u33.GetOverrideHitchance() -- Line: 4; upvalues: u9 (val)
    return u9.Overrides.Hitchance
end

function u33.OverrideHitboxes(a1) -- Line: 4; upvalues: u9 (val)
    if a1 == nil then
        u9.Overrides.Hitboxes = nil
        return
    end

    local v1 = {}

    if type(a1) == "table" then
        local v2

        if a1[1] == nil then
            for i, j in a1 do
                v2 = u9.NormalizeHitbox(i)

                if v2 and j == true then
                    v1[v2] = true
                end
            end
        else
            local v3
            local v4 = nil
            local v5 = nil

            for k, n in a1, v4, v5 do
                v2 = u9.NormalizeHitbox(n)

                if v2 then
                    v1[v2] = true
                elseif type(n) == "string" then
                    v3 = string.lower(n)

                    if v3 == "body" or v3 == "torso" then
                        v1.UpperTorso = true
                        v1.LowerTorso = true
                    elseif v3 == "arms" then
                        v1.RightArm = true
                        v1.LeftArm = true
                    elseif v3 == "legs" then
                        v1.RightLeg = true
                        v1.LeftLeg = true
                    end
                end
            end
        end
    end

    u9.Overrides.Hitboxes = v1
end

function u33.GetOverrideHitboxes() -- Line: 4; upvalues: u9 (val), insert (val)
    if not u9.Overrides.Hitboxes then
        return nil
    end

    local v1 = {}

    for i, j in u9.Overrides.Hitboxes do
        if j then
            insert(v1, i)
        end
    end

    return v1
end

function u33.OverrideHitboxPriority(a1) -- Line: 4; upvalues: u9 (val), find (val), insert (val)
    local v1, v2

    if a1 == nil then
        u9.Overrides.HitboxPriority = nil
        return
    end

    local v3 = {}
    local v4 = nil
    local v5 = nil

    for i, j in a1, v4, v5 do
        v1 = u9.NormalizeHitbox(j)

        if not v1 then
            if type(j) == "string" then
                v2 = string.lower(j)

                if v2 == "body" or v2 == "torso" then
                    if find(v3, "LowerTorso") == nil then
                        insert(v3, "LowerTorso")
                    end

                    if find(v3, "UpperTorso") == nil then
                        insert(v3, "UpperTorso")
                    end
                elseif v2 == "arms" then
                    if find(v3, "RightArm") == nil then
                        insert(v3, "RightArm")
                    end

                    if find(v3, "LeftArm") == nil then
                        insert(v3, "LeftArm")
                    end
                elseif v2 == "legs" then
                    if find(v3, "RightLeg") == nil then
                        insert(v3, "RightLeg")
                    end

                    if find(v3, "LeftLeg") == nil then
                        insert(v3, "LeftLeg")
                    end
                end
            end
        elseif find(v3, v1) == nil then
            insert(v3, v1)
        elseif type(j) == "string" then
            v2 = string.lower(j)

            if v2 == "body" or v2 == "torso" then
                if find(v3, "LowerTorso") == nil then
                    insert(v3, "LowerTorso")
                end

                if find(v3, "UpperTorso") == nil then
                    insert(v3, "UpperTorso")
                end
            elseif v2 == "arms" then
                if find(v3, "RightArm") == nil then
                    insert(v3, "RightArm")
                end

                if find(v3, "LeftArm") == nil then
                    insert(v3, "LeftArm")
                end
            elseif v2 == "legs" then
                if find(v3, "RightLeg") == nil then
                    insert(v3, "RightLeg")
                end

                if find(v3, "LeftLeg") == nil then
                    insert(v3, "LeftLeg")
                end
            end
        end
    end

    u9.Overrides.HitboxPriority = if not (#v3 > 0) then nil else v3
end

function u33.GetOverrideHitboxPriority() -- Line: 4; upvalues: u9 (val)
    return u9.Overrides.HitboxPriority
end

function u33.OverrideHitboxMinDmg(a1, a2) -- Line: 4; upvalues: u9 (val)
    local v1 = u9.NormalizeHitbox(a1)

    if v1 then
        u9.Overrides.HitboxMinDmg[v1] = if a2 == nil then nil else math.max(0, a2)
    end
end

function u33.GetHitboxMinDmg(a1) -- Line: 4; upvalues: u9 (val)
    local v1 = u9.NormalizeHitbox(a1)

    if v1 then
        return u9.Overrides.HitboxMinDmg[v1]
    end

    return nil
end

function u33.OverrideHitboxHitchance(a1, a2) -- Line: 4; upvalues: u9 (val)
    local v1 = u9.NormalizeHitbox(a1)

    if v1 then
        u9.Overrides.HitboxHitchance[v1] = if a2 == nil then nil else math.clamp(a2, 0, 100)
    end
end

function u33.GetHitboxHitchance(a1) -- Line: 4; upvalues: u9 (val)
    local v1 = u9.NormalizeHitbox(a1)

    if v1 then
        return u9.Overrides.HitboxHitchance[v1]
    end

    return nil
end

function u33.OverrideForceBAim(a1) -- Line: 4; upvalues: u9 (val)
    u9.Overrides.ForceBAim = a1
end

function u33.IsForceBAim() -- Line: 4; upvalues: u9 (val)
    return u9.Overrides.ForceBAim
end

function u33.OverrideForceSafePoint(a1) -- Line: 4; upvalues: u9 (val)
    u9.Overrides.ForceSafePoint = a1
end

function u33.IsForceSafePoint() -- Line: 4; upvalues: u9 (val)
    return u9.Overrides.ForceSafePoint
end

function u33.OverrideTargetSelection(a1) -- Line: 4; upvalues: u9 (val)
    u9.Overrides.TargetSelection = a1
end

function u33.GetTargetSelection() -- Line: 4; upvalues: u9 (val)
    return u9.Overrides.TargetSelection
end

function u33.OverrideMultipointScale(a1) -- Line: 4; upvalues: u9 (val)
    u9.Overrides.MultipointScale = if a1 == nil then nil else math.clamp(a1, 0, 100)
end

function u33.GetMultipointScale() -- Line: 4; upvalues: u9 (val)
    return u9.Overrides.MultipointScale
end

function u33.OverrideHitboxMultipoint(a1, a2) -- Line: 4; upvalues: u9 (val)
    local v1 = u9.NormalizeHitbox(a1)

    if v1 then
        u9.Overrides.HitboxMultipoints[v1] = a2 == true
    end
end

function u33.IsHitboxMultipointOverridden(a1) -- Line: 4; upvalues: u9 (val)
    local v1 = u9.NormalizeHitbox(a1)

    if v1 then
        return u9.Overrides.HitboxMultipoints[v1]
    end

    return nil
end

function u33.OverrideSafePointHitparts(a1) -- Line: 4; upvalues: u9 (val)
    u9.Overrides.SafePointHitparts = a1
end

u33.ResetOverrides = u9.ResetOverrides

function u33.Reset() -- Line: 4; upvalues: u9 (val), fr (val)
    u9.ResetOverrides()
    fr.ResetAllPlist()
    u9.ClearCurrentTarget()
end

u33.GetEffectiveMinDmg = fr.GetEffectiveMinDmg
u33.GetEffectiveHitchance = fr.GetEffectiveHitchance
u33.IsBodyAimForced = fr.IsBodyAimForced
u33.IsSafePointPreferred = fr.IsSafePointPreferred
u33.IsSafePointForced = fr.IsSafePointForced
u33.IsPartSafePointRequired = fr.IsPartSafePointRequired
u33.GetHitboxConfig = fr.GetHitboxConfig
u33.SetCurrentTarget = u9.SetCurrentTarget
u33.ClearCurrentTarget = u9.ClearCurrentTarget
u33.GetCurrentTarget = u9.GetCurrentTarget
u33.ScanCurrentTarget = u25.ScanCurrentTarget
u33.GetNextShotId = fr.GetNextShotId
u33.GetLastShotId = fr.GetLastShotId
u33.GetLastShotData = fr.GetLastShotData
u33.RegisterEventListener = fr.RegisterEventListener
u33.FireAimbotEvent = fr.FireAimbotEvent

function u33.InitSolver(a1) -- Line: 4; upvalues: u9 (val)
    u9.solverCtx = a1
end

u33.PredictDamage = u25.PredictDamage
u33.GetEffectiveMinDmgValue = u25.GetEffectiveMinDmgValue
u33.CalculateHitchance = u25.CalculateHitchance

function u33.GetTarget(a1, a2, a3, a4, a5, a6, a7, a8) -- Line: 4; upvalues: u25 (val), u33 (val)
    u25.LastCycleSlotId = u33.LastCycleSlotId
    return u25.GetTarget(a1, a2, a3, a4, a5, a6, a7, a8)
end

return u33

============================================================
SOURCE: SharedEngine.bb.er | ReplicatedStorage.SharedEngine.bb.er
============================================================
Source length: 97605
SOURCE TRIMMED to 27000 chars
-- Script path: game:GetService("ReplicatedStorage").SharedEngine.bb.er
-- Decompile time: 57.91 ms

local v1, v2, v3, v4, v5
local identity = CFrame.identity
local sqrt = math.sqrt
local new = Vector3.new
local ga = require(((game:GetService("ReplicatedStorage")):WaitForChild("SharedEngine")):WaitForChild("ga"))
local u19 = ga[22]
local v6 = ga[7]
local ReplicatedStorage_2 = game:GetService("ReplicatedStorage")
local Parent = script.Parent and script.Parent.Parent
    or ReplicatedStorage_2:WaitForChild("SharedEngine")
local u44 = require(Parent:WaitForChild("bo"))
local u51 = require(Parent:WaitForChild("ay"))
local u58 = require(Parent:WaitForChild("fh"))
local u65 = require(Parent:WaitForChild("eh"))
local u74 = require(script.Parent:WaitForChild("c"))
local u83 = require(script.Parent:WaitForChild("bu"))
local u92 = require(script.Parent:WaitForChild("fr"))
local u93 = {}
local TouchEnabled = v6.TouchEnabled and not v6.KeyboardEnabled
local u101 = if not TouchEnabled then 40 else 32
local u105 = table.create(u101)

for i = 1, u101 do
    v6 = u58.UniformRandomStream(i)
    v1 = v6(0, 1)
    v2 = v6(0, u74.TWO_PI)
    v3 = v6(0, u74.TWO_PI)
    v4 = v6(0, 1)
    v5 = {
        c1 = v1 * math.cos(v2),
        s1 = v1 * math.sin(v2),
        c2 = v4 * math.cos(v3),
        s2 = v4 * math.sin(v3),
    }
    u105[i] = v5
end

local u171 = CFrame.new(0, -0.5, 0)
local u177 = CFrame.new(0, 0.5, 0)
local u179 = {}
u179[1] = (Vector3.new(-1, -1, -1))
u179[2] = (Vector3.new(1, -1, -1))
u179[3] = (Vector3.new(-1, 1, -1))
u179[4] = (Vector3.new(1, 1, -1))
u179[5] = (Vector3.new(-1, -1, 1))
u179[6] = (Vector3.new(1, -1, 1))
u179[7] = (Vector3.new(-1, 1, 1))
u179[8] = (Vector3.new(1, 1, 1))
u179[9] = (Vector3.new(0, 0, 0))
local u189 = {}
u189[1] = (Vector3.new(0.75, 0, 0))
u189[2] = (Vector3.new(-0.75, 0, 0))
u189[3] = (Vector3.new(0, 0.75, 0))
u189[4] = (Vector3.new(0, -0.75, 0))
u189[5] = (Vector3.new(0, 0, -0.75))
u189[6] = (Vector3.new(0, 0, 0.75))
u189[7] = (Vector3.new(0.6499999761581421, 0.5, -0.4000000059604645))
u189[8] = (Vector3.new(-0.6499999761581421, 0.5, -0.4000000059604645))
local u198 = {}
u198[1] = (Vector3.new(0.75, 0, 0))
u198[2] = (Vector3.new(-0.75, 0, 0))
u198[3] = (Vector3.new(0, 0, -0.75))
u198[4] = (Vector3.new(0, 0, 0.75))
local u203 = {"Head", "LowerTorso", "UpperTorso", "RightArm", "LeftArm", "RightLeg", "LeftLeg"}

local function l(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17)
    -- Line: 4
    -- upvalues: u51 (val), sqrt (val), u44 (val)
    local v1, v2, v3

    if not a17 and u51.IsPathBlockedByNoWallbang(a1, a2) then
        return false, nil, false
    end

    local v4 = sqrt(a4)
    local v5 = false
    local v6 = nil
    local v7 = false
    local v8 = a15(a1, a3)

    if v8 then
        v1 = v8.Position - a1

        if 0.3 < v4 - sqrt((v1:Dot(v1))) then
            v5 = true

            if a5 and a14 then
                v2 = a14.PenetrationPower or 0

                if v2 > 0 then
                    local v9
                    v2, v3, _, v9 = u51.SimulateBulletRayToTarget(a1, a2, a14, a16, a17, v8)

                    if v2 and v3 >= 1 then
                        v5 = false
                        v6 = v3
                        v7 = v9
                    end
                end
            end
        end
    end

    if not v5 and a6 then
        local v10
        v1, v10 = u44.TestBulletHit(a1, if not (v4 > 0.0001) then Vector3.new(0, 0, 1) else a3 / v4, a8, a9, a10, a11, a12, a13, v4 + 1)
        v2 = true

        if a7 ~= u44.HITBOX_UPPER_TORSO then
            v2 = a7 == u44.HITBOX_LOWER_TORSO
        end

        v3 = true

        if v10 ~= u44.HITBOX_UPPER_TORSO then
            v3 = v10 == u44.HITBOX_LOWER_TORSO
        end

        if not v1 then
            v5 = true
        elseif v10 ~= a7 then
            if not v2 or not v3 then
                v5 = true
            end
        end
    end

    return not v5, v6, v7
end

local function e(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13)
    -- Line: 4
    -- upvalues: u74 (val), l (val), u179 (val), u189 (val), u198 (val), new (val)
    local solverCtx = u74.solverCtx

    if a1 and solverCtx then
        local v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17
        local hvhCombat = solverCtx.hvhCombat
        local adminModifiers = solverCtx.adminModifiers
        local worldBulletRaycast = solverCtx.worldBulletRaycast
        local worldBulletRayParams = solverCtx.worldBulletRayParams
        local v18 = adminModifiers and adminModifiers.InfWallbang == true
        local Awall = hvhCombat and (hvhCombat.Awall or hvhCombat.Autowall)
        local v19 = false

        if a4 ~= nil then
            v19 = false

            if a7 ~= nil then
                v19 = false

                if a8 ~= nil then
                    v19 = false

                    if a9 ~= nil then
                        v19 = false

                        if a10 ~= nil then
                            v19 = false

                            if a11 ~= nil then
                                v19 = a12 ~= nil
                            end
                        end
                    end
                end
            end
        end

        local Position = a1.Position
        local v20 = Position - a5
        local v21 = v20:Dot(v20)

        if v21 > 0.25 and v21 < a6 then
            v1, v2, v3 = l(a5, Position, v20, v21, Awall, v19, a4, a7, a8, a9, a10, a11, a12, a13, worldBulletRaycast, worldBulletRayParams, v18)

            if v1 then
                return true, v21, Position, v2, v3
            end
        end

        local Overrides = u74.Overrides
        local Multipoints = a3

        if Multipoints then
            Multipoints = true

            if Overrides.HitboxMultipoints[a3] ~= true then
                Multipoints = hvhCombat
                    and hvhCombat.Multipoints and hvhCombat.Multipoints[a3] == true
            end
        end

        if not Multipoints then
            return false, 0, Vector3.new(0, 0, 0), nil, false
        end

        v1 = true

        if a3 ~= "RightArm" then
            v1 = true

            if a3 ~= "LeftArm" then
                v1 = true

                if a3 ~= "RightLeg" then
                    v1 = a3 == "LeftLeg"
                end
            end
        end

        local v22 = math.clamp((if Overrides.MultipointScale == nil then hvhCombat and hvhCombat.MultipointScale else Overrides.MultipointScale) or 0, 0, 100)

        if v22 <= 0 then
            return false, 0, Vector3.new(0, 0, 0), nil, false
        end

        v2 = v22 * 0.0088
        v3 = a2.X * 0.5 * v2
        local v23 = a2.Y * 0.5 * v2
        local v24 = a2.Z * 0.5 * v2
        local v25 = if a3 ~= "Head" then
            if a3 == "UpperTorso" then
                u189
            else
                if a3 == "LowerTorso" then u189 else if a3 ~= "Torso" then u198 else u189
        else
            u179
        local Position_2 = a1.Position
        local RightVector = a1.RightVector
        local UpVector = a1.UpVector
        local v26 = -a1.LookVector
        local X_3 = Position_2.X
        local Y_3 = Position_2.Y
        local Z_4 = Position_2.Z
        local X_4 = RightVector.X
        local Y_4 = RightVector.Y
        local Z_5 = RightVector.Z
        local X_5 = UpVector.X
        local Y_5 = UpVector.Y
        local Z = UpVector.Z
        local X = v26.X
        local Y = v26.Y
        local Z_2 = v26.Z
        local X_2 = a5.X
        local Y_2 = a5.Y
        local Z_3 = a5.Z
        local v27 = #v25
        local v28, v29, v30, v31, v32, v33, v34, v35, v36, v37 =
            a6, a5, a4, a7, a8, a9, a10, a11, a12, a13

        for i = 1, v27 do
            v26 = v25[i]
            v4 = v26.X * v3
            v5 = v26.Y * v23
            v6 = v26.Z * v24
            v7 = X_3 + X_4 * v4 + X_5 * v5 + X * v6
            v8 = Y_3 + Y_4 * v4 + Y_5 * v5 + Y * v6
            v9 = Z_4 + Z_5 * v4 + Z * v5 + Z_2 * v6
            v10 = v7 - X_2
            v11 = v8 - Y_2
            v12 = v9 - Z_3
            v6 = v10 * v10 + v11 * v11 + v12 * v12

            if v6 > 0.25 and v6 < v28 then
                v13 = new(v7, v8, v9)
                v17 = Awall and not v1
                v14, v15, v16 = l(v29, v13, new(v10, v11, v12), v6, v17, v19, v30, v31, v32, v33, v34, v35, v36, v37, worldBulletRaycast, worldBulletRayParams, v18)

                if v14 then
                    return true, v6, v13, v15, v16
                end
            end
        end

        return false, 0, Vector3.new(0, 0, 0), nil, false
    end

    return false, 0, Vector3.new(0, 0, 0), nil, false
end

function u93.PredictDamage(a1, a2, a3, a4, a5, a6) -- Line: 4; upvalues: u74 (val), u44 (val), u58 (val)
    local v1

    if not a4 then
        return 0
    end

    local solverCtx = u74.solverCtx
    local clientState = if not solverCtx then nil else solverCtx.clientState
    local collideToSlot = if not solverCtx then nil else solverCtx.collideToSlot
    local v2 = a6 or a1 and (collideToSlot and collideToSlot[a1] or a1:GetAttribute("SlotId"))
    local v3 = v2 and clientState and clientState.Armor and clientState.Armor[v2] or 100
    local v4 = if not v2 then
        v3 > 0
    else
        if not clientState then
            v3 > 0
        else
            if not clientState.HasHelmet then
                v3 > 0
            else
                if clientState.HasHelmet[v2] == nil then
                    v3 > 0
                else
                    clientState.HasHelmet[v2]
    local v5 = if not v2 then
        v3 > 0
    else
        if not clientState then
            v3 > 0
        else
            if not clientState.HasKevlar then
                v3 > 0
            else
                if clientState.HasKevlar[v2] == nil then
                    v3 > 0
                else
                    clientState.HasKevlar[v2]

    if v3 <= 0 then
        v4 = false
        v5 = false
    end

    local v6 = a4.Id or ""
    local v7 = true

    if v6 ~= "Knife" then
        v7 = a4.Category == "Melee"
    end

    local v8 = true

    if v6 ~= "Zeus" then
        v8 = v6 == "Taser"
    end

    if v8 then
        v1 = 500
    elseif not v7 then
        v1 = math.floor((if not a5 then math.max(0, (math.floor((a4.Damage or 0) * (a4.RangeModifier or 1) ^ (a3 / 34.7)))) else math.floor(a5)) * (a4.HitboxMultipliers and a4.HitboxMultipliers[a2] or 1))
    else
        v1 = if a2 ~= u44.HITBOX_HEAD then
            if a2 == u44.HITBOX_UPPER_TORSO then
                25
            else
                if a2 ~= u44.HITBOX_LOWER_TORSO then 20 else 25
        else
            34
    end

    return (u58.CalculateDamageWithArmor(v1, a2, v3, v4, v5, if not v8 then if not v7 then a4.ArmorRatio or 1 else 1.7 else 2))
end

function u93.GetEffectiveMinDmgValue() -- Line: 4; upvalues: u74 (val)
    local solverCtx = u74.solverCtx
    local hvhCombat = if not solverCtx then nil else solverCtx.hvhCombat

    if hvhCombat and hvhCombat.MinDmg then
        if hvhCombat.OverrideMinDmg and hvhCombat.OverrideMinDmgActive then
            return hvhCombat.OverrideMinDmgValue
        end

        return hvhCombat.MinDmgValue
    end

    return 1
end

local function I(a1, a2, a3, a4, a5, a6, a7) -- Line: 4; upvalues: u74 (val), u93 (val), sqrt (val)
    if a4 and a5 and not (a5 <= 1) then
        local solverCtx = u74.solverCtx
        local clientState = if not solverCtx then nil else solverCtx.clientState
        local collideToSlot = if not solverCtx then nil else solverCtx.collideToSlot
        local v1 = a7 or a1 and (collideToSlot and collideToSlot[a1] or a1:GetAttribute("SlotId"))
        local v2 = v1 and clientState and clientState.Health and clientState.Health[v1]
            or 100
        local v3 = u93.PredictDamage(a1, a2, sqrt(a3), a4, a6, v1)

        return (if not (a5 >= 101) then
            if not (a5 >= 100) then if not (v2 <= v3) then a5 else v2 else a5
        else
            v2 + (a5 - 101))
            <= v3
    end

    return true
end

function u93.CalculateHitchance(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17, a18)
    -- Line: 4
    -- upvalues: u74 (val), new (val), u51 (val), sqrt (val), u101 (val), u105 (val), u44 (val)
    local Hitchance, Hitparts, Position, SimulateBulletRayToTarget, SimulateBulletRayToTarget_2, X, X_2, X_3, Y, Y_2,
        Y_3, Z, Z_2, Z_3, adminModifiers, clientState, collideToSlot, hvhCombat, solverCtx, v1, v2, v3, v4, v5, v6,
        v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28,
        v29, v30, worldBulletRayParams, worldBulletRaycast
    local dispatch = 0

    while true do
        if dispatch < 29 then
            if dispatch < 14 then
                if dispatch < 7 then
                    if dispatch < 3 then
                        if dispatch < 1 then
                            solverCtx = u74.solverCtx
                            dispatch = if not a1 then 3 else 1
                        else
                            dispatch = if dispatch < 2 then
                                if not a1.Parent then 3 else 2
                            else
                                if solverCtx then 4 else 3
                        end
                    elseif dispatch < 5 then
                        if dispatch < 4 then
                            return 0
                        else
                            clientState = solverCtx.clientState
                            collideToSlot = solverCtx.collideToSlot
                            hvhCombat = solverCtx.hvhCombat
                            adminModifiers = solverCtx.adminModifiers
                            worldBulletRaycast = solverCtx.worldBulletRaycast
                            worldBulletRayParams = solverCtx.worldBulletRayParams
                            dispatch = if not collideToSlot then 6 else 5
                        end
                    elseif dispatch < 6 then
                        v1 = collideToSlot[a1]
                        dispatch = if v1 then 7 else 6
                    else
                        v1 = a1:GetAttribute("SlotId")
                        dispatch = 7
                    end
                elseif dispatch < 10 then
                    dispatch = if dispatch < 8 then
                        if not v1 then 12 else 8
                    else
                        if dispatch < 9 then
                            if not clientState then 12 else 9
                        else
                            if clientState.IsDead[v1] then 11 else 10
                elseif dispatch < 12 then
                    if not (dispatch < 11) then
                        return 0
                    end

                    dispatch = if not ((clientState.Health[v1] or 100) <= 0) then 12 else 11
                elseif dispatch < 13 then
                    v2 = math.cos(a3)
                    v3 = math.sin(a3)
                    v4 = math.cos(a4)
                    v5 = math.sin(a4)
                    v6 = new(-v5 * v2, v3, -v4 * v2)
                    v7 = new(v4, 0, -v5)
                    v8 = new(-v5 * -v3, v2, -v4 * -v3)
                    dispatch = if not a14 then 17 else 13
                else
                    dispatch = if not adminModifiers then 15 else 14
                end
            elseif dispatch < 21 then
                if dispatch < 17 then
                    if dispatch < 15 then
                        dispatch = if adminModifiers.InfWallbang == true then 17 else 15
                    else
                        if not (dispatch < 16) then
                            return 0
                        end

                        dispatch = if not u51.IsPathBlockedByNoWallbang(a2, a14) then 17 else 16
                    end
                elseif dispatch < 19 then
                    if dispatch < 18 then
                        v9 = worldBulletRaycast(a2, v6 * a7)
                        v10 = a7
                        v11 = 100
                        dispatch = if not a14 then 19 else 18
                    else
                        v12 = a14.X - a2.X
                        v13 = a14.Y - a2.Y
                        v14 = a14.Z - a2.Z
                        v11 = sqrt(v12 * v12 + v13 * v13 + v14 * v14)
                        dispatch = 19
                    end
                elseif dispatch < 20 then
                    dispatch = if not v9 then 40 else 20
                else
                    Position = v9.Position
                    v12 = Position.X - a2.X
                    v13 = Position.Y - a2.Y
                    v14 = Position.Z - a2.Z
                    v5 = sqrt(v12 * v12 + v13 * v13 + v14 * v14)
                    dispatch = if not (v5 < v11 - 0.5) then 39 else 21
                end
            elseif dispatch < 25 then
                if not (dispatch < 23) then
                    dispatch = if dispatch < 24 then
                        if not hvhCombat then 37 else 24
                    else
                        if hvhCombat.Awall then 26 else 25
                elseif dispatch < 22 then
                    dispatch = if a17 ~= true then 23 else 22
                else
                    v10 = v11 + 2
                    dispatch = 40
                end
            else
                dispatch = if dispatch < 27 then
                    if dispatch < 26 then
                        if not hvhCombat.Autowall then 37 else 26
                    else
                        if not a16 then 37 else 27
                else
                    if dispatch < 28 then
                        if not (0 < (a16.PenetrationPower or 0)) then 37 else 28
                    else
                        if not a14 then 37 else 29
            end
        elseif dispatch < 44 then
            if dispatch < 36 then
                if dispatch < 32 then
                    if dispatch < 30 then
                        SimulateBulletRayToTarget = u51.SimulateBulletRayToTarget
                        v17 = adminModifiers
                        dispatch = if not v17 then 33 else 30
                    elseif dispatch < 31 then
                        dispatch = if adminModifiers.InfWallbang == true then 32 else 31
                    else
                        v17 = false
                        dispatch = 33
                    end
                elseif not (dispatch < 34) then
                    if not (dispatch < 35) then
                        return 0
                    end

                    dispatch = if not (v16 < 1) then 36 else 35
                elseif dispatch < 33 then
                    v17 = true
                    dispatch = 33
                else
                    v15, v16 = SimulateBulletRayToTarget(a2, a14, a16, worldBulletRayParams, v17)
                    dispatch = if not v15 then 35 else 34
                end
            elseif dispatch < 40 then
                if dispatch < 37 then
                    v10 = v11 + 2
                    dispatch = 40
                elseif dispatch < 39 then
                    return 0
                else
                    v10 = v5
                    dispatch = 40
                end
            elseif dispatch < 42 then
                dispatch = if dispatch < 41 then
                    if not adminModifiers then 43 else 41
                else
                    if not adminModifiers.NoSpread then 43 else 42
            elseif dispatch < 43 then
                return 100
            else
                Hitparts = hvhCombat
                dispatch = if not Hitparts then 45 else 44
            end
        elseif dispatch < 51 then
            if dispatch < 47 then
                if dispatch < 45 then
                    Hitparts = hvhCombat.Hitparts
                    dispatch = 45
                elseif dispatch < 46 then
                    Hitchance = a15
                    dispatch = if Hitchance then 49 else 46
                else
                    dispatch = if not hvhCombat then 48 else 47
                end
            elseif dispatch < 49 then
                if dispatch < 48 then
                    Hitchance = hvhCombat.Hitchance
                    dispatch = if Hitchance then 49 else 48
                else
                    Hitchance = 50
                    dispatch = 49
                end
            elseif dispatch < 50 then
                v14 = false
                dispatch = if a15 == nil then 53 else 50
            else
                dispatch = if a15 > 0 then 52 else 51
            end
        elseif not (dispatch < 55) then
            if not (dispatch < 59) then
                if not (dispatch < 145) then
                    return (math.floor(v16 / u101 * 100))
                end

                return 0
            end

            if dispatch < 56 then
                v15 = 0
                dispatch = 56
            else
                v16 = 0
                X_2 = v6.X
                Y_2 = v6.Y
                Z_3 = v6.Z
                X_3 = v7.X
                Y_3 = v7.Y
                Z = v7.Z
                X = v8.X
                Y = v8.Y
                Z_2 = v8.Z
                v18 = u101
                local dispatchExit = nil

                for j = 1, v18 do
                    local dispatch2 = 57

                    while true do
                        if dispatch2 < 101 then
                            if dispatch2 < 79 then
                                if dispatch2 < 68 then
                                    if dispatch2 < 63 then
                                        if dispatch2 < 60 then
                                            if dispatch2 < 58 then
                                                dispatch2 = if not v14 then 60 else 58
                                            else
                                                if v16 + (u101 - j + 1) < v15 then
                                                    return 0
                                                end

                                                dispatch2 = 60
                                            end
                                        elseif dispatch2 < 61 then
                                            v13 = u105[j]
                                            v19 = v13.c1 * a5 + v13.c2 * a6
                                            v20 = v13.s1 * a5 + v13.s2 * a6
                                            v21 = X_2 + X_3 * v19 + X * v20
                                            v22 = Y_2 + Y_3 * v19 + Y * v20
                                            v23 = Z_3 + Z * v19 + Z_2 * v20
                                            v20 = 1
                                                / sqrt(v21 * v21 + v22 * v22 + v23 * v23)
                                            v19 = new(v21 * v20, v22 * v20, v23 * v20)
                                            v24, v25, v26 = u44.TestBulletHit(a2, v19, a8, a9, a10, a11, a12, a13, v10)

                                            if not v24 then
                                                break
                                            else
                                                dispatch2 = 61
                                            end
                                        elseif not (dispatch2 < 62) then
                                            v23 = false
                                            dispatch2 = if not (v26 > 1.5) then 85 else 63
                                        elseif not (v26 <= v10) then
                                            break
                                        else
                                            dispatch2 = 62
                                        end
                                    elseif dispatch2 < 65 then
                                        dispatch2 = if dispatch2 < 64 then
                                            if v9 ~= nil then 67 else 64
                                        else
                                            if a17 == true then 67 else 65
                                    elseif dispatch2 < 66 then
                                        dispatch2 = if not hvhCombat then 85 else 66
                                    elseif dispatch2 < 67 then
                                        dispatch2 = if hvhCombat.Freestanding ~= true then 85 else 67
                                    else
                                        v22 = worldBulletRaycast(a2, v19 * (v26 - 0.2))
                                        dispatch2 = if not v22 then 85 else 68
                                    end
                                elseif dispatch2 < 73 then
                                    dispatch2 = if dispatch2 < 70 then
                                        if dispatch2 < 69 then
                                            if not (v22.Distance < v26 - 0.35) then 85 else 69
                                        else
                                            if a17 ~= true then 84 else 70
                                    else
                                        if dispatch2 < 71 then
                                            if not hvhCombat then 84 else 71
                                        else
                                            if dispatch2 < 72 then
                                                if hvhCombat.Awall then 73 else 72
                                            else
                                                if not hvhCombat.Autowall then 84 else 73
                                elseif dispatch2 < 76 then
                                    dispatch2 = if dispatch2 < 74 then
                                        if not a16 then 84 else 74
                                    else
                                        if dispatch2 < 75 then
                                            if not (0 < (a16.PenetrationPower or 0)) then 84 else 75
                                        else
                                            if not v9 then 77 else 76
                                elseif dispatch2 < 77 then
                                    dispatch2 = if v22.Instance == v9.Instance then 85 else 77
                                elseif dispatch2 < 78 then
                                    SimulateBulletRayToTarget_2 = u51.SimulateBulletRayToTarget
                                    v29 = a2 + v19 * v26
                                    v30 = adminModifiers
                                    dispatch2 = if not v30 then 81 else 78
                                else
                                    dispatch2 = if adminModifiers.InfWallbang == true then 80 else 79
                                end
                            elseif dispatch2 < 90 then
   

============================================================
SOURCE: SharedEngine.db | ReplicatedStorage.SharedEngine.db
============================================================
Source length: 34373
SOURCE TRIMMED to 27000 chars
-- Script path: game:GetService("ReplicatedStorage").SharedEngine.db
-- Decompile time: 20.54 ms

local Yk, v1
local ga = require(((game:GetService("ReplicatedStorage")):WaitForChild("SharedEngine")):WaitForChild("ga"))
local v2 = ga[20]
local u21 = game:GetService("ReplicatedStorage")
local u22 = ga[22]
local Parent = script.Parent or u21:WaitForChild("SharedEngine")
local v3 = require(Parent:WaitForChild("t"))
local dy = require(Parent:WaitForChild("dy"))

local function y(a1) -- Line: 4
    local v1 = false

    if a1 == a1 then
        v1 = false

        if a1 ~= (1 / 0) then
            v1 = a1 ~= (-1 / 0)
        end
    end

    return v1
end

local v4 = debug.info(1, "s")
local u50 = {}
local u51 = 0

local function d(a1) -- Line: 4; upvalues: u51 (ref), u50 (val)
    u51 = u51 % 32 + 1
    local v1 = u50[a1]

    if not v1 then
        if not (a1 <= 512) then
            return buffer.create(a1)
        else
            v1 = table.create(32)

            for i = 1, 32 do
                v1[i] = (buffer.create(a1))
            end

            u50[a1] = v1
        end
    end

    return v1[u51]
end

local function r(a1, a2, a3) -- Line: 4; upvalues: dy (val), d (val)
    return dy.WriteStr8(d, a1, a2, a3)
end

local function O(a1, a2) -- Line: 4; upvalues: dy (val)
    return dy.ReadStr8(a1, a2)
end

local OP = dy.OP
local Enums = dy.Enums
local WEAPON_NONE = Enums.WEAPON_NONE
local WEAPON_KNIFE = Enums.WEAPON_KNIFE
local WEAPON_DEAGLE = Enums.WEAPON_DEAGLE
local WEAPON_SCOUT = Enums.WEAPON_SCOUT
local WEAPON_HE = Enums.WEAPON_HE
local WEAPON_MOLOTOV = Enums.WEAPON_MOLOTOV
local WEAPON_ZEUS = Enums.WEAPON_ZEUS
local WEAPON_C4 = Enums.WEAPON_C4
local ID_TO_WEAPON = Enums.ID_TO_WEAPON
local WEAPON_TO_ID = Enums.WEAPON_TO_ID
local MAP_ID_TO_ENUM = Enums.MAP_ID_TO_ENUM
local MAP_ENUM_TO_ID = Enums.MAP_ENUM_TO_ID
local OP_CL_INPUT = OP.OP_CL_INPUT
local OP_CL_EQUIP = OP.OP_CL_EQUIP
local OP_CL_WEAPON_ACTION = OP.OP_CL_WEAPON_ACTION
local OP_CL_WORLD_SYNC = OP.OP_CL_WORLD_SYNC
local OP_CL_READY = OP.OP_CL_READY
local OP_CL_MOVE_CONFIG = OP.OP_CL_MOVE_CONFIG
local OP_CL_SELECT_TEAM = OP.OP_CL_SELECT_TEAM
local OP_CL_BUY = OP.OP_CL_BUY
local OP_CL_SAVE_CONFIG = OP.OP_CL_SAVE_CONFIG
local OP_CL_LOAD_CONFIG = OP.OP_CL_LOAD_CONFIG
local OP_CL_FETCH_CONFIGS = OP.OP_CL_FETCH_CONFIGS
local OP_CL_DELETE_CONFIG = OP.OP_CL_DELETE_CONFIG
local OP_CL_SAVE_CROSSHAIR = OP.OP_CL_SAVE_CROSSHAIR
local OP_CL_FETCH_CROSSHAIR = OP.OP_CL_FETCH_CROSSHAIR
local OP_CL_ADMIN_HANDSHAKE = OP.OP_CL_ADMIN_HANDSHAKE
local OP_CL_ADMIN_COMMAND = OP.OP_CL_ADMIN_COMMAND
local OP_SV_ADMIN_SYNC = OP.OP_SV_ADMIN_SYNC
local OP_CL_ADMIN_ANNOUNCE = OP.OP_CL_ADMIN_ANNOUNCE
local OP_CL_PING_REPORT = OP.OP_CL_PING_REPORT
local OP_CL_SPECTATE_TARGET = OP.OP_CL_SPECTATE_TARGET
local OP_CL_MAP_VOTE = OP.OP_CL_MAP_VOTE
local OP_CL_SET_KARAMBIT = OP.OP_CL_SET_KARAMBIT
local OP_CL_SET_CLANTAG = OP.OP_CL_SET_CLANTAG
local OP_SV_SNAPSHOT = OP.OP_SV_SNAPSHOT
local OP_SV_SPAWN = OP.OP_SV_SPAWN
local OP_SV_BACKPACK_SYNC = OP.OP_SV_BACKPACK_SYNC
local OP_SV_WEAPON_ACTION = OP.OP_SV_WEAPON_ACTION
local OP_SV_HIT_NOTIFY = OP.OP_SV_HIT_NOTIFY
local OP_SV_FULL_PLAYER_STATE = OP.OP_SV_FULL_PLAYER_STATE
local OP_SV_PLAYER_RESPAWN = OP.OP_SV_PLAYER_RESPAWN
local OP_SV_CONFIG_RESPONSE = OP.OP_SV_CONFIG_RESPONSE
local OP_SV_USER_CONFIGS = OP.OP_SV_USER_CONFIGS
local OP_SV_MISS_NOTIFY = OP.OP_SV_MISS_NOTIFY
local OP_SV_BULLET_IMPACT = OP.OP_SV_BULLET_IMPACT
local OP_SV_ANNOUNCE = OP.OP_SV_ANNOUNCE
local OP_SV_VISUALIZER_HITBOXES = OP.OP_SV_VISUALIZER_HITBOXES
local OP_SV_VISUALIZER_BULLET = OP.OP_SV_VISUALIZER_BULLET
local OP_SV_SYNC_CROSSHAIR = OP.OP_SV_SYNC_CROSSHAIR
local OP_SV_VISUALIZER_LAGCOMP = OP.OP_SV_VISUALIZER_LAGCOMP

local function ce(a1, a2, a3, a4, a5) -- Line: 4; upvalues: dy (val), d (val)
    return dy.WriteWorldSyncRequest(d, a1, a2, a3, a4, a5)
end

local function cN(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11) -- Line: 4; upvalues: dy (val), d (val)
    return dy.WriteClientReadyPacket(d, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11)
end

local function cl(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16)
    -- Line: 4
    -- upvalues: dy (val), d (val)
    return dy.WriteClientMoveConfig(d, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16)
end

local function cq(a1) -- Line: 4
    local v1 = buffer.readu8(a1, 1)
    local v2 = bit32.band(v1, 1) ~= 0
    local v3 = bit32.band(v1, 2) ~= 0
    local v4 = bit32.band(v1, 4) ~= 0
    local v5 = bit32.band(v1, 8) ~= 0
    local v6 = 4 <= (buffer.len(a1)) and buffer.readi16(a1, 2) or 0
    local v7 = bit32.band(v1, 16) ~= 0
    local v8 = bit32.band(v1, 32) ~= 0
    local v9 = bit32.band(v1, 64) ~= 0
    local v10 = bit32.band(v1, 128) ~= 0

    return v2, v3, v4, v5, v6, v7, v8, 5 <= (buffer.len(a1)) and buffer.readu8(a1, 4) or 0,
        7 <= (buffer.len(a1)) and buffer.readi16(a1, 5) or 0,
        8 <= (buffer.len(a1)) and buffer.readu8(a1, 7) or 0, v9, v10,
        9 <= (buffer.len(a1)) and buffer.readi8(a1, 8) or 0,
        10 <= (buffer.len(a1)) and buffer.readi8(a1, 9) or 0,
        11 <= (buffer.len(a1)) and buffer.readi8(a1, 10) or 0,
        bit32.band(12 <= (buffer.len(a1)) and buffer.readu8(a1, 11) or 0, 1) ~= 0
end

local function co(a1) -- Line: 4; upvalues: OP_CL_EQUIP (val)
    local v1 = math.clamp(a1, 0, 9)
    local v2 = equipBufPool[v1]

    if not v2 then
        v2 = buffer.create(2)
        buffer.writeu8(v2, 0, OP_CL_EQUIP)
        buffer.writeu8(v2, 1, v1)

        equipBufPool[v1] = v2
    end

    return v2
end

local function cS(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15)
    -- Line: 4
    -- upvalues: ID_TO_WEAPON (val), dy (val), d (val)
    local v1 = 0

    if typeof(a2) == "number" then
        v1 = a2
    elseif typeof(a2) == "string" then
        v1 = ID_TO_WEAPON[a2] or 0
    end

    return dy.WriteClientWeaponAction(d, a1, v1, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15)
end

local function cM(a1) -- Line: 4
    local v1, v2, v3
    local v4 = buffer.len(a1)

    if v4 < 9 then
        return 0, 0, 0, 0, 0, 0, nil, nil, nil, nil, false, nil, 0
    end

    local v5 = buffer.readu16(a1, 1)
    local v6 = buffer.readu16(a1, 3)
    local v7 = buffer.readi16(a1, 5)
    local v8 = buffer.readu8(a1, 7)
    local v9 = bit32.band(v8, 127)
    local v10 = bit32.band(v8, 128) ~= 0
    local v11 = buffer.readu8(a1, 8)
    local v12 = v4 >= 10 and buffer.readu8(a1, 9) or 0
    local v13 = v4 >= 14 and buffer.readf32(a1, 10) or nil

    if v13 ~= nil then
        v1 = false

        if v13 == v13 then
            v1 = false

            if v13 ~= (1 / 0) then
                v1 = v13 ~= (-1 / 0)
            end
        end

        if not v1 then
            v13 = 0
        end
    end

    v8 = v4 >= 15 and buffer.readu8(a1, 14) or 255
    v1 = if v8 ~= 255 then v8 else nil
    local v14 = v4 >= 16 and buffer.readu8(a1, 15) or 0
    local v15 = if v14 ~= 0 then v14 else nil
    local v16 = v6 * 9.587526218325454e-05
    local v17 = v7 * 4.7938362584151635e-05
    local v18 = nil

    if v4 >= 28 then
        v2 = buffer.readf32(a1, 16)
        v3 = buffer.readf32(a1, 20)
        local v19 = buffer.readf32(a1, 24)

        if v2 == v2
            and v3 == v3
            and v19 == v19
            and (math.abs(v2)) < 100000
            and (math.abs(v3)) < 100000
            and (math.abs(v19)) < 100000 then
            v18 = Vector3.new(v2, v3, v19)
        end
    end

    v2 = nil
    v3 = 0

    if v4 >= 31 then
        v2 = buffer.readu16(a1, 28)
        v3 = buffer.readu8(a1, 30) / 255
    end

    return v5, v16, v17, v9, v11, v12, v13, v1, v15, v18, v10, v2, v3
end

local function cg(a1, a2, a3, a4, a5) -- Line: 4; upvalues: d (val), OP_SV_SPAWN (val)
    local v1 = d(19)
    buffer.writeu8(v1, 0, OP_SV_SPAWN)
    buffer.writef32(v1, 1, a1)
    buffer.writef32(v1, 5, a2)
    buffer.writef32(v1, 9, a3)

    local v2 = a4 % 65536
    buffer.writeu16(v1, 13, v2)
    buffer.writeu32(v1, 15, a5 or 0)

    return v1
end

local function ca(a1) -- Line: 4
    local v1 = buffer.readf32(a1, 1)
    local v2 = buffer.readf32(a1, 5)
    local v3 = buffer.readf32(a1, 9)
    local v4 = buffer.readu16(a1, 13)

    if 19 <= (buffer.len(a1)) then
        return v1, v2, v3, v4, (buffer.readu32(a1, 15))
    end

    return v1, v2, v3, v4, 0
end

local function cm(a1, a2, a3, a4, a5, a6, a7, a8, a9)
    -- Line: 4
    -- upvalues: ID_TO_WEAPON (val), d (val), OP_SV_WEAPON_ACTION (val)
    local v1 = 0

    if typeof(a3) == "number" then
        v1 = a3
    elseif typeof(a3) == "string" then
        v1 = ID_TO_WEAPON[a3] or tonumber(a3) or 0
    end

    local v2 = false

    if a2 == 1 then
        v2 = a5 ~= nil
    end

    local v3 = d(if not v2 then 5 else 25)
    buffer.writeu8(v3, 0, OP_SV_WEAPON_ACTION)
    buffer.writeu8(v3, 1, a1)
    buffer.writeu8(v3, 2, a2)
    buffer.writeu8(v3, 3, v1)

    local v4 = math.clamp(a4 or not (a2 ~= 4) and tonumber(a3) or 0, 0, 3)
    buffer.writeu8(v3, 4, v4)

    if v2 then
        local X, Y, Z

        if typeof(a7) ~= "Vector3" then
            X = not (typeof(a7) ~= "number") and a7 or 0
            Y = not (typeof(a8) ~= "number") and a8 or 0
            Z = not (typeof(a9) ~= "number") and a9 or 0
        else
            X = a7.X
            Y = a7.Y
            Z = a7.Z
        end

        buffer.writef32(v3, 5, a5 or 0)
        buffer.writef32(v3, 9, a6 or 0)
        buffer.writef32(v3, 13, X)
        buffer.writef32(v3, 17, Y)
        buffer.writef32(v3, 21, Z)
    end

    return v3
end

local function ck(a1) -- Line: 4
    local v1 = buffer.readu8(a1, 1)
    local v2 = buffer.readu8(a1, 2)
    local v3 = buffer.readu8(a1, 3)
    local v4 = 5 <= (buffer.len(a1)) and buffer.readu8(a1, 4) or 0
    local v5 = nil
    local v6 = nil
    local v7 = nil

    if 25 <= (buffer.len(a1)) then
        v5 = buffer.readf32(a1, 5)
        v6 = buffer.readf32(a1, 9)
        v7 = Vector3.new(buffer.readf32(a1, 13), buffer.readf32(a1, 17), (buffer.readf32(a1, 21)))
    end

    return v1, v2, v3, v4, v5, v6, v7
end

local function cp(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17, a18, a19)
    -- Line: 4
    -- upvalues: d (val), OP_SV_HIT_NOTIFY (val)
    local v1
    local v2 = d(if not (a11 == true) then 21 else 28)

    buffer.writeu8(v2, 0, OP_SV_HIT_NOTIFY)
    buffer.writeu8(v2, 1, a1)
    buffer.writeu8(v2, 2, a2)

    local v3 = math.clamp(a3, 0, 255)
    buffer.writeu8(v2, 3, v3)
    buffer.writeu8(v2, 4, a4)

    local v4 = (if not a5 then 0 else 1) + (if not a19 then 0 else 2)
    buffer.writeu8(v2, 5, v4)

    v3 = math.clamp(a6 or 0, 0, 255)
    buffer.writeu8(v2, 6, v3)

    v3 = math.clamp(a7 or 0, 0, 255)
    buffer.writeu8(v2, 7, v3)

    local v5 = (if not v1 then 0 else 1) + (if a12 == false then 0 else 2)
    v4 = v5 + (if a13 == false then 0 else 4)

    buffer.writeu8(v2, 8, v4)
    buffer.writef32(v2, 9, a8 or 0)
    buffer.writef32(v2, 13, a9 or 0)
    buffer.writef32(v2, 17, a10 or 0)

    if v1 then
        buffer.writeu8(v2, 21, a14 or 0)
        buffer.writeu16(v2, 22, a15 or 0)
        buffer.writeu8(v2, 24, a16 or 0)
        buffer.writeu16(v2, 25, a17 or 0)
        buffer.writeu8(v2, 27, a18 or 0)
    end

    return v2
end

local function cQ(a1) -- Line: 4
    local v1 = buffer.readu8(a1, 1)
    local v2 = buffer.readu8(a1, 2)
    local v3 = buffer.readu8(a1, 3)
    local v4 = buffer.readu8(a1, 4)
    local v5 = buffer.readu8(a1, 5)
    local v6 = bit32.band(v5, 1) ~= 0
    local v7 = bit32.band(v5, 2) ~= 0
    local v8 = buffer.len(a1)
    local v9 = v8 >= 7 and buffer.readu8(a1, 6) or 0
    local v10 = v8 >= 8 and buffer.readu8(a1, 7) or 0
    local v11 = v8 >= 9 and buffer.readu8(a1, 8) or 0
    local v12 = bit32.band(v11, 1) ~= 0
    local v13 = bit32.band(v11, 2) ~= 0
    local v14 = bit32.band(v11, 4) ~= 0
    local v15 = Vector3.new(0, 0, 0)

    if v8 >= 21 then
        v15 = Vector3.new(buffer.readf32(a1, 9), buffer.readf32(a1, 13), (buffer.readf32(a1, 17)))
    end

    local v16 = 0
    local v17 = 0
    local v18 = 0
    local v19 = 0
    local v20 = 0

    if v12 and v8 >= 28 then
        v16 = buffer.readu8(a1, 21)
        v17 = buffer.readu16(a1, 22)
        v18 = buffer.readu8(a1, 24)
        v19 = buffer.readu16(a1, 25)
        v20 = buffer.readu8(a1, 27)
    end

    return v1, v2, v3, v4, v6, v9, v10, v15, v12, v13, v14, v16, v17, v18, v19, v20, v7
end

local function ci(a1, a2, a3, a4, a5, a6) -- Line: 4; upvalues: d (val), OP_SV_MISS_NOTIFY (val)
    local v1 = false

    if a6 ~= nil then
        v1 = a6 > 0
    end

    local v2 = d(if not v1 then 7 else 9)
    buffer.writeu8(v2, 0, OP_SV_MISS_NOTIFY)

    local v3 = math.clamp(a1 or 255, 0, 255)
    buffer.writeu8(v2, 1, v3)

    v3 = math.clamp(a2 or 0, 0, 255)
    buffer.writeu8(v2, 2, v3)

    v3 = math.clamp(a3 or 2, 0, 255)
    buffer.writeu8(v2, 3, v3)

    v3 = (a4 or 0) % 65536
    buffer.writeu16(v2, 4, v3)

    v3 = math.clamp(math.round(a5 or 0), 0, 100)
    buffer.writeu8(v2, 6, v3)

    if v1 then
        v3 = (a6 or 0) % 65536
        buffer.writeu16(v2, 7, v3)
    end

    return v2
end

local function cG(a1) -- Line: 4
    return (buffer.readu8(a1, 1)), (buffer.readu8(a1, 2)), (buffer.readu8(a1, 3)),
        6 <= (buffer.len(a1)) and buffer.readu16(a1, 4) or 0,
        7 <= (buffer.len(a1)) and buffer.readu8(a1, 6) or 0,
        9 <= (buffer.len(a1)) and buffer.readu16(a1, 7) or 0
end

local function cI(a1, a2, a3, a4, a5, a6, a7) -- Line: 4; upvalues: d (val), OP_SV_BULLET_IMPACT (val)
    local v1 = d(18)
    buffer.writeu8(v1, 0, OP_SV_BULLET_IMPACT)

    local v2 = (a1 or 0) % 65536
    buffer.writeu16(v1, 1, v2)
    buffer.writef32(v1, 3, a2)
    buffer.writef32(v1, 7, a3)
    buffer.writef32(v1, 11, a4)
    buffer.writeu8(v1, 15, a5 or 0)
    buffer.writeu8(v1, 16, a6 or 255)
    buffer.writeu8(v1, 17, a7 or 0)

    return v1
end

local function cu(a1) -- Line: 4
    local v1 = buffer.readu16(a1, 1)
    local v2 = buffer.readf32(a1, 3)
    local v3 = buffer.readf32(a1, 7)
    local v4 = buffer.readf32(a1, 11)
    local v5 = 16 <= (buffer.len(a1)) and buffer.readu8(a1, 15) or 0
    local v6 = 17 <= (buffer.len(a1)) and buffer.readu8(a1, 16) or 255
    local v7 = 18 <= (buffer.len(a1)) and buffer.readu8(a1, 17) or 0

    return v1, (Vector3.new(v2, v3, v4)), v5, v6, v7
end

local function cL(a1, a2, a3, a4, a5, a6) -- Line: 4; upvalues: d (val), OP_SV_PLAYER_RESPAWN (val)
    local v1 = d(11)
    buffer.writeu8(v1, 0, OP_SV_PLAYER_RESPAWN)
    buffer.writeu8(v1, 1, a1)
    buffer.writeu8(v1, 2, a2 or 1)

    local v2 = math.clamp(math.round((a3 or 0) * 8), -32768, 32767)
    buffer.writei16(v1, 3, v2)

    v2 = math.clamp(math.round((a4 or 0) * 8), -32768, 32767)
    buffer.writei16(v1, 5, v2)

    v2 = math.clamp(math.round((a5 or 0) * 8), -32768, 32767)
    buffer.writei16(v1, 7, v2)

    v2 = math.floor((a6 or 0) % 6.283185307179586 * 10430.219195527361)
    buffer.writeu16(v1, 9, v2)

    return v1
end

local function cw(a1) -- Line: 4
    local v1 = buffer.readu8(a1, 1)
    local v2 = buffer.readu8(a1, 2)

    if 11 <= (buffer.len(a1)) then
        return v1, v2, buffer.readi16(a1, 3) * 0.125, buffer.readi16(a1, 5) * 0.125,
            buffer.readi16(a1, 7) * 0.125, buffer.readu16(a1, 9) * 9.587526218325454e-05
    end

    return v1, v2, nil, nil, nil, nil
end

local function cA(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13)
    -- Line: 4
    -- upvalues: d (val), OP_SV_FULL_PLAYER_STATE (val)
    local v1, v2
    local v3 = d(2 + a1 * 16)

    buffer.writeu8(v3, 0, OP_SV_FULL_PLAYER_STATE)
    buffer.writeu8(v3, 1, a1)

    local v4 = 2

    for i = 1, a1 do
        v2 = a2[i]
        buffer.writeu8(v3, v4, v2)

        v1 = v4 + 1
        v2 = a3[i]

        buffer.writeu8(v3, v1, v2)

        v1 = v4 + 2
        v2 = a4[i]

        buffer.writeu8(v3, v1, v2)

        v1 = v4 + 3
        v2 = a5[i]

        buffer.writeu8(v3, v1, v2)

        v1 = v4 + 4
        v2 = a6[i]

        buffer.writeu8(v3, v1, v2)

        v1 = v4 + 5
        v2 = a7[i]

        buffer.writeu8(v3, v1, v2)

        v1 = v4 + 6
        v2 = a8[i]

        buffer.writei16(v3, v1, v2)

        v1 = v4 + 8
        v2 = a9[i]

        buffer.writei16(v3, v1, v2)

        v1 = v4 + 10
        v2 = a10[i]

        buffer.writei16(v3, v1, v2)

        v1 = v4 + 12
        v2 = a11[i]

        buffer.writeu16(v3, v1, v2)

        v1 = v4 + 14
        v2 = a12[i]

        buffer.writei8(v3, v1, v2)

        v1 = v4 + 15
        v2 = a13[i]

        buffer.writei8(v3, v1, v2)

        v4 = v4 + 16
    end

    return v3
end

local u128 = {}

for i = 1, 4 do
    v1 = buffer.create(2)
    buffer.writeu8(v1, 0, OP_CL_SELECT_TEAM)
    buffer.writeu8(v1, 1, i)

    u128[i] = v1
end

local function cB(a1) -- Line: 4; upvalues: r (val), OP_CL_BUY (val)
    return r(OP_CL_BUY, a1, 64)
end

local function cP(a1) -- Line: 4; upvalues: O (val)
    return O(a1, 64)
end

local function Yn(a1, a2, a3, a4, a5) -- Line: 4; upvalues: OP_SV_ANNOUNCE (val)
    local v1 = math.clamp(#a4, 0, 32)
    local v2 = math.clamp(#a5, 1, 255)
    local v3 = buffer.create(v1 + 6 + v2)

    buffer.writeu8(v3, 0, OP_SV_ANNOUNCE)

    local v4 = math.clamp(a1, 0, 1)
    buffer.writeu8(v3, 1, v4)

    v4 = math.clamp(a2, 3, 60)
    buffer.writeu8(v3, 2, v4)

    v4 = math.clamp(a3, 0, 2)
    buffer.writeu8(v3, 3, v4)
    buffer.writeu8(v3, 4, v1)

    if v1 > 0 then
        buffer.writestring(v3, 5, a4, v1)
    end

    local v5 = v1 + 5
    buffer.writeu8(v3, v5, v2)
    buffer.writestring(v3, v1 + 6, a5, v2)

    return v3
end

local function YJ(a1) -- Line: 4
    local v1 = buffer.len(a1)

    if v1 < 6 then
        return 0, 10, 0, "", ""
    end

    local v2 = buffer.readu8(a1, 1)
    local v3 = buffer.readu8(a1, 2)
    local v4 = buffer.readu8(a1, 3)
    local v5 = buffer.readu8(a1, 4)
    local v6 = ""

    if v5 > 0 and v5 + 5 <= v1 then
        v6 = buffer.readstring(a1, 5, v5)
    end

    local v7 = v5 + 5

    if v1 < v7 + 1 then
        return v2, v3, v4, v6, ""
    end

    v5 = buffer.readu8(a1, v7)

    if not (v5 < 1) and not (v1 < v7 + 1 + v5) then
        return v2, v3, v4, v6, (buffer.readstring(a1, v7 + 1, v5))
    end

    return v2, v3, v4, v6, ""
end

v2:IsServer()

local u227 = nil
local u228 = nil
local u229 = nil
local u230 = nil
local u231 = nil
local u232 = nil
local u233 = nil

local function Ya()
    -- Line: 4
    -- upvalues: u232 (ref), u233 (ref), u21 (val), u227 (ref), u229 (ref), u230 (ref), u228 (ref), u231 (ref)
    if u232 and u233 then
        return
    end

    local v1 = nil

    for i, j in u21:GetChildren() do
        if j.Name ~= "Network" and j.Name ~= "Net" and not j.Name:match("^Net_") then
            continue
        end

        v1 = j
        break
    end

    if not v1 then
        v1 = u21:WaitForChild("ex", 5)
    end

    if v1 then
        u232 = v1:FindFirstChild("Reliable") or v1:WaitForChild("Reliable", 5)
        u233 = v1:FindFirstChild("Unreliable") or v1:WaitForChild("Unreliable", 5)

        if u232 then
            u227 = u232.FireServer
            u229 = u232.FireClient
            u230 = u232.FireAllClients
        end

        if u233 then
            u228 = u233.FireServer
            u231 = u233.FireClient
        end
    end
end

v2 = {
    Opcodes = dy.Opcodes,
    Enums = dy.Enums,
    Pool = {Alloc = d, Acquire = d},
    Packets = {
        Combat = {
            WriteClientWeaponAction = cS,
            ReadClientWeaponAction = cM,
            WriteServerWeaponAction = cm,
            ReadServerWeaponAction = ck,
            WriteWeaponAction = cS,
            ReadWeaponAction = ck,
            WriteHitNotify = cp,
            ReadHitNotify = cQ,
            WriteMissNotify = ci,
            ReadMissNotify = cG,
            WriteBulletImpact = cI,
            ReadBulletImpact = cu,
            WriteEquip = co,
        },
        Movement = {WriteMoveConfig = cl, ReadMoveConfig = cq, WriteWorldSync = ce, WriteClientReady = cN},
        Player = {
            WriteSpawn = cg,
            ReadSpawn = ca,
            WritePlayerRespawn = cL,
            ReadPlayerRespawn = cw,
            WriteFullPlayerState = cA,
        },
        Shop = {
            WriteBuy = cB,
            ReadBuy = cP,
            WriteSelectTeam = function(a1) -- Line: 4; upvalues: u128 (val), OP_CL_SELECT_TEAM (val)
                local v1 = u128[a1]

                if v1 then
                    return v1
                end

                v1 = buffer.create(2)
                buffer.writeu8(v1, 0, OP_CL_SELECT_TEAM)
                buffer.writeu8(v1, 1, a1)

                return v1
            end,
            ReadSelectTeam = function(a1) -- Line: 4
                if (buffer.len(a1)) < 2 then
                    return 0
                end

                return (buffer.readu8(a1, 1))
            end,
        },
        Config = {
            WriteSaveConfig = function(a1, a2) -- Line: 4; upvalues: dy (val)
                return dy.WriteClientSaveConfig(a1, a2)
            end,
            ReadSaveConfig = function(a1) -- Line: 4
                local v1 = buffer.len(a1)

                if v1 < 4 then
                    return "", ""
                end

                local v2 = buffer.readu8(a1, 1)

                if not (v2 < 1) and not (v2 > 24) then
                    if v1 < v2 + 2 + 2 then
                        return "", ""
                    end

                    local v3 = buffer.readstring(a1, 2, v2)
                    local v4 = v2 + 2
                    local v5 = buffer.readu16(a1, v4)

                    if not (v5 < 1) and not (v5 > 2048) then
                        if v1 < v2 + 4 + v5 then
                            return "", ""
                        end

                        return v3, (buffer.readstring(a1, v2 + 4, v5))
                    end

                    return "", ""
                end

                return "", ""
            end,
            WriteLoadConfig = function(a1) -- Line: 4; upvalues: r (val), OP_CL_LOAD_CONFIG (val)
                return r(OP_CL_LOAD_CONFIG, a1, 32)
            end,
            ReadLoadConfig = function(a1) -- Line: 4; upvalues: O (val)
                return O(a1, 32)
            end,
            WriteConfigResponse = function(a1, a2, a3) -- Line: 4; upvalues: OP_SV_CONFIG_RESPONSE (val)
                local v1 = math.clamp(#a2, 0, 24)
                local v2 = math.clamp(#a3, 0, 2048)
                local v3 = buffer.create(v1 + 3 + 2 + v2)

                buffer.writeu8(v3, 0, OP_SV_CONFIG_RESPONSE)

                local v4 = if not a1 then 0 else 1
                buffer.writeu8(v3, 1, v4)
                buffer.writeu8(v3, 2, v1)

                if v1 > 0 then
                    buffer.writestring(v3, 3, a2, v1)
                end

                local v5 = v1 + 3
                buffer.writeu16(v3, v5, v2)

                if v2 > 0 then
                    buffer.writestring(v3, v1 + 5, a3, v2)
                end

                return v3
            end,
            ReadConfigResponse = function(a1) -- Line: 4
                local v1 = buffer.readu8(a1, 1) == 1
                local v2 = buffer.readu8(a1, 2)
                local v3 = v2 > 0 and buffer.readstring(a1, 3, v2) or ""
                local v4 = v2 + 3
                local v5 = buffer.readu16(a1, v4)

                return v1, v3, v5 > 0 and buffer.readstring(a1, v2 + 5, v5) or ""
            end,
            WriteDeleteConfig = function(a1) -- Line: 4; upvalues: r (val), OP_CL_DELETE_CONFIG (val)
                return r(OP_CL_DELETE_CONFIG, a1, 24)
            end,
            ReadDeleteConfig = function(a1) -- Line: 4; upvalues: O (val)
                return O(a1, 24)
            end,
            WriteUserConfigs = function(a1) -- Line: 4; upvalues: d (val), OP_SV_USER_CONFIGS (val)
                local v1, v2, v3, v4
                local v5 = math.clamp(#a1, 0, 32)
                local v6 = 2

                for i = 1, v5 do
                    v1 = math.clamp(#a1[i].name, 1, 24)
                    v2 = math.clamp(#a1[i].data, 1, 2048)
                    v6 = v6 + (v1 + 5 + 2 + v2)
                end

                local v7 = d(v6)
                buffer.writeu8(v7, 0, OP_SV_USER_CONFIGS)
                buffer.writeu8(v7, 1, v5)

                v6 = 2

                for j = 1, v5 do
                    v2 = a1[j].id or 0
                    v3 = math.clamp(#a1[j].name, 1, 24)
                    v4 = math.clamp(#a1[j].data, 1, 2048)

                    buffer.writeu32(v7, v6, v2)

                    v6 = v6 + 4
                    buffer.writeu8(v7, v6, v3)
                    buffer.writestring(v7, v6 + 1, a1[j].name, v3)

                    v6 = v6 + (v3 + 1)
                    buffer.writeu16(v7, v6, v4)
                    buffer.writestring(v7, v6 + 2, a1[j].data, v4)

                    v6 = v6 + (v4 + 2)
                end

                return v7
            end,
            ReadUserConfigs = function(a1) -- Line: 4
                local v1, v2, v3, v4
                local v5 = {}
                local v6 = {}
                local v7 = 2

                for i = 1, (buffer.readu8(a1, 1)) do
                    v3 = buffer.readu32(a1, v7)
                    v7 = v7 + 4
                    v4 = buffer.readu8(a1, v7)
                    v1 = buffer.readstring(a1, v7 + 1, v4)
                    v7 = v7 + (v4 + 1)
                    v4 = buffer.readu16(a1, v7)
                    v2 = buffer.readstring(a1, v7 + 2, v4)
                    v7 = v7 + (v4 + 2)
                    v5[v1] = v2
                    v6[v1] = v3
                end

                return v5, v6
            end,
            WriteSaveCrosshair = function(a1) -- Line: 4; upvalues: dy (val)
                return dy.WriteClientSaveCrosshair(a1)
            end,
            ReadSaveCrosshair = function(a1) -- Line: 4
                local v1 = buffer.len(a1)

                if v1 < 3 then
                    return ""
                end

                local v2 = buffer.readu16(a1, 1)

                if not (v2 < 1) and not (v2 > 4096) then
                    if v1 < v2 + 3 then
                        return ""
                    end

                    return buffer.readstring(a1, 3, v2)
                end

                return ""
            end,
            WriteFetchCrosshair = function() -- Line: 4; upvalues: OP_CL_FETCH_CROSSHAIR (val)
                local v1 = buffer.create(1)
                buffer.writeu8(v1, 0, OP_CL_FETCH_CROSSHAIR)

                return v1
            end,
            WriteSyncCrosshair = function(a1) -- Line: 4; upvalues: OP_SV_SYNC_CROSSHAIR (val)
                local v1 = math.clamp(#a1, 0, 4096)
                local v2 = buffer.create(v1 + 3)

              

============================================================
SOURCE: SharedEngine.df | ReplicatedStorage.SharedEngine.df
============================================================
Source length: 12255
-- Script path: game:GetService("ReplicatedStorage").SharedEngine.df
-- Decompile time: 7.46 ms

local dx, u503, v1, v2, v3
local writeu8 = buffer.writeu8
local create = buffer.create
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Parent = script.Parent or ReplicatedStorage:WaitForChild("SharedEngine")
local u554 = require(Parent:WaitForChild("t"))
local u301 = require(Parent:WaitForChild("dy"))
local u344 = require(Parent:WaitForChild("eh"))
local db = require(Parent:WaitForChild("db"))
local OP = u301.OP
local OP_CL_EQUIP = OP.OP_CL_EQUIP
local OP_CL_SELECT_TEAM = OP.OP_CL_SELECT_TEAM
local OP_CL_BUY = OP.OP_CL_BUY
local OP_CL_LOAD_CONFIG = OP.OP_CL_LOAD_CONFIG
local OP_CL_FETCH_CONFIGS = OP.OP_CL_FETCH_CONFIGS
local OP_CL_DELETE_CONFIG = OP.OP_CL_DELETE_CONFIG
local OP_CL_FETCH_CROSSHAIR = OP.OP_CL_FETCH_CROSSHAIR
local OP_CL_ADMIN_HANDSHAKE = OP.OP_CL_ADMIN_HANDSHAKE
local OP_CL_ADMIN_COMMAND = OP.OP_CL_ADMIN_COMMAND
local OP_CL_PING_REPORT = OP.OP_CL_PING_REPORT
local OP_CL_SPECTATE_TARGET = OP.OP_CL_SPECTATE_TARGET
local OP_CL_MAP_VOTE = OP.OP_CL_MAP_VOTE
local OP_CL_SET_KARAMBIT = OP.OP_CL_SET_KARAMBIT
local OP_CL_SET_CLANTAG = OP.OP_CL_SET_CLANTAG
local ex = ReplicatedStorage:FindFirstChild("ex")

if not ex then
    ex = ReplicatedStorage:WaitForChild("ex", 5)
end

if not ex then
    u503 = ex

    if u503 then
        u503 = ex:WaitForChild("aq", 5)
    end
else
    u503 = ex:FindFirstChild("aq")

    if not u503 then
        u503 = ex

        if u503 then
            u503 = ex:WaitForChild("aq", 5)
        end
    end
end

if not ex then
    dx = ex

    if dx then
        dx = ex:WaitForChild("dx", 5)
    end
else
    dx = ex:FindFirstChild("dx")

    if not dx then
        dx = ex

        if dx then
            dx = ex:WaitForChild("dx", 5)
        end
    end
end

local FireServer = u503.FireServer
local FireServer_2 = dx.FireServer

local function O(a1) -- Line: 4; upvalues: FireServer (val), u503 (val)
    FireServer(u503, a1)
end

local function L(a1) -- Line: 4; upvalues: FireServer_2 (val), dx (val)
    FireServer_2(dx, a1)
end

local u100 = {}
local u154 = 0

for i = 2, 32 do
    v1 = table.create(32)

    for j = 1, 32 do
        v1[j] = (create(i))
    end

    u100[i] = v1
end

local function V(a1) -- Line: 4; upvalues: u100 (val), u154 (ref), create (val)
    local v1 = u100[a1]

    if not v1 then
        return create(a1)
    end

    u154 = u154 % 32 + 1

    return v1[u154]
end

local u156 = {}

for k = 0, 9 do
    v2 = create(2)
    writeu8(v2, 0, OP_CL_EQUIP)
    writeu8(v2, 1, k)

    u156[k] = v2
end

local u203 = {}

for n = 1, 4 do
    v3 = create(2)
    writeu8(v3, 0, OP_CL_SELECT_TEAM)
    writeu8(v3, 1, n)

    u203[n] = v3
end

local u247 = create(1)
writeu8(u247, 0, OP_CL_FETCH_CONFIGS)

local u270 = create(1)
writeu8(u270, 0, OP_CL_FETCH_CROSSHAIR)

local u289 = {}

function u289.SendWorldSync(a1, a2, a3, a4, a5)
    -- Line: 4
    -- upvalues: u301 (val), V (val), FireServer_2 (val), dx (val)
    FireServer_2(dx, (u301.WriteWorldSyncRequest(V, a1, a2, a3, a4, a5)))
end

function u289.SendReady(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11)
    -- Line: 4
    -- upvalues: u301 (val), V (val), FireServer_2 (val), dx (val)
    FireServer_2(dx, (u301.WriteClientReadyPacket(V, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11)))
end

function u289.SendMoveConfig(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16)
    -- Line: 4
    -- upvalues: u301 (val), V (val), FireServer_2 (val), dx (val)
    FireServer_2(dx, (u301.WriteClientMoveConfig(V, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16)))
end

function u289.SendEquip(a1)
    -- Line: 4
    -- upvalues: u156 (val), create (val), OP_CL_EQUIP (val), writeu8 (val), FireServer_2 (val), dx (val)
    local v1 = math.clamp(a1, 0, 9)
    local v2 = u156[v1]

    if not v2 then
        v2 = create(2)
        writeu8(v2, 0, OP_CL_EQUIP)
        writeu8(v2, 1, v1)
    end

    FireServer_2(dx, v2)
end

function u289.SendWeaponAction(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15)
    -- Line: 4
    -- upvalues: u344 (val), u301 (val), V (val), FireServer_2 (val), dx (val)
    local v1 = 0

    if typeof(a2) == "number" then
        v1 = a2
    elseif typeof(a2) == "string" then
        v1 = u344.GetEnumById(a2)
    end

    FireServer_2(dx, (u301.WriteClientWeaponAction(V, a1, v1, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15)))
end

function u289.SendBuy(a1)
    -- Line: 4
    -- upvalues: create (val), OP_CL_BUY (val), writeu8 (val), FireServer_2 (val), dx (val)
    local v1 = #a1
    local v2 = create(v1 + 2)

    writeu8(v2, 0, OP_CL_BUY)
    writeu8(v2, 1, v1)
    buffer.writestring(v2, 2, a1, v1)
    FireServer_2(dx, v2)
end

local u361 = 0

function u289.SendSelectTeam(a1)
    -- Line: 4
    -- upvalues: u361 (ref), u203 (val), FireServer_2 (val), dx (val), create (val), OP_CL_SELECT_TEAM (val)
    -- upvalues: writeu8 (val)
    local v1 = os.clock()

    if u361 > 0 and v1 - u361 < 1 then
        return
    end

    u361 = v1
    v1 = u203[a1]

    if v1 then
        FireServer_2(dx, v1)
        return
    end

    v1 = create(2)
    writeu8(v1, 0, OP_CL_SELECT_TEAM)
    writeu8(v1, 1, a1)
    FireServer_2(dx, v1)
end

local u365 = {
    de_mirage = 1,
    mirage = 1,
    de_dust2 = 2,
    dust2 = 2,
    dustii = 2,
}

function u289.SendMapVote(a1) -- Line: 4; upvalues: u365 (val), u301 (val), FireServer_2 (val), dx (val)
    FireServer_2(dx, (u301.WriteMapVote(u365[string.lower(a1)] or 1)))
end

function u289.SendNoSpreadVote(a1) -- Line: 4; upvalues: u301 (val), FireServer_2 (val), dx (val)
    FireServer_2(dx, (u301.WriteMapVote(if not a1 then 10 else 11)))
end

function u289.SendSetKarambit(a1)
    -- Line: 4
    -- upvalues: create (val), OP_CL_SET_KARAMBIT (val), writeu8 (val), FireServer_2 (val), dx (val)
    local v1 = create(2)
    writeu8(v1, 0, OP_CL_SET_KARAMBIT)
    writeu8(v1, 1, if not a1 then 0 else 1)
    FireServer_2(dx, v1)
end

function u289.SendSaveConfig(a1, a2) -- Line: 4; upvalues: u301 (val), FireServer_2 (val), dx (val)
    FireServer_2(dx, (u301.WriteClientSaveConfig(a1, a2)))
end

function u289.SendLoadConfig(a1)
    -- Line: 4
    -- upvalues: create (val), OP_CL_LOAD_CONFIG (val), writeu8 (val), FireServer_2 (val), dx (val)
    local v1 = math.clamp(#a1, 1, 32)
    local v2 = create(v1 + 2)

    writeu8(v2, 0, OP_CL_LOAD_CONFIG)
    writeu8(v2, 1, v1)
    buffer.writestring(v2, 2, a1, v1)
    FireServer_2(dx, v2)
end

function u289.SendDeleteConfig(a1)
    -- Line: 4
    -- upvalues: create (val), OP_CL_DELETE_CONFIG (val), writeu8 (val), FireServer_2 (val), dx (val)
    local v1 = math.clamp(#a1, 1, 24)
    local v2 = create(v1 + 2)

    writeu8(v2, 0, OP_CL_DELETE_CONFIG)
    writeu8(v2, 1, v1)
    buffer.writestring(v2, 2, a1, v1)
    FireServer_2(dx, v2)
end

function u289.SendFetchConfigs() -- Line: 4; upvalues: u247 (val), FireServer_2 (val), dx (val)
    FireServer_2(dx, u247)
end

function u289.SendSaveCrosshair(a1) -- Line: 4; upvalues: u301 (val), FireServer_2 (val), dx (val)
    FireServer_2(dx, (u301.WriteClientSaveCrosshair(a1)))
end

function u289.SendFetchCrosshair() -- Line: 4; upvalues: u270 (val), FireServer_2 (val), dx (val)
    FireServer_2(dx, u270)
end

function u289.SendAdminHandshake()
    -- Line: 4
    -- upvalues: create (val), OP_CL_ADMIN_HANDSHAKE (val), writeu8 (val), FireServer_2 (val), dx (val)
    local v1 = create(1)
    writeu8(v1, 0, OP_CL_ADMIN_HANDSHAKE)
    FireServer_2(dx, v1)
end

function u289.SendAdminCommand(a1, a2, a3)
    -- Line: 4
    -- upvalues: create (val), OP_CL_ADMIN_COMMAND (val), writeu8 (val), FireServer_2 (val), dx (val)
    local v1 = a3 or 0
    local v2 = create(12)

    writeu8(v2, 0, OP_CL_ADMIN_COMMAND)
    writeu8(v2, 1, a1)
    writeu8(v2, 2, a2)
    writeu8(v2, 3, if v1 ~= 0 then 1 else 0)
    buffer.writef64(v2, 4, v1)
    FireServer_2(dx, v2)
end

function u289.SendAdminAnnounce(a1, a2, a3, a4) -- Line: 4; upvalues: u301 (val), FireServer_2 (val), dx (val)
    FireServer_2(dx, (u301.WriteAdminAnnounce(a1, a2, a3, a4)))
end

function u289.SendPingReport(a1)
    -- Line: 4
    -- upvalues: create (val), OP_CL_PING_REPORT (val), writeu8 (val), FireServer_2 (val), dx (val)
    local v1 = create(3)
    writeu8(v1, 0, OP_CL_PING_REPORT)

    local v2 = math.clamp(math.floor((tonumber(a1)) or 0), 0, 999)
    buffer.writeu16(v1, 1, v2)
    FireServer_2(dx, v1)
end

function u289.SendSpectateTarget(a1)
    -- Line: 4
    -- upvalues: create (val), OP_CL_SPECTATE_TARGET (val), writeu8 (val), FireServer_2 (val), dx (val)
    local v1 = create(9)
    writeu8(v1, 0, OP_CL_SPECTATE_TARGET)

    local v2 = tonumber(a1)
    buffer.writef64(v1, 1, v2 or 0)
    FireServer_2(dx, v1)
end

local function M(a1, a2) -- Line: 4
    if a1 == "" then
        return ""
    end

    local v1 = utf8.offset(a1, a2 + 1)

    if v1 then
        return (string.sub(a1, 1, v1 - 1))
    end

    return a1
end

function u289.SendClantag(a1)
    -- Line: 4
    -- upvalues: create (val), OP_CL_SET_CLANTAG (val), writeu8 (val), FireServer_2 (val), dx (val)
    local v1, v2
    local v3 = if not a1 then "" else tostring(a1)

    if v3 ~= "" then
        v2 = utf8.offset(v3, 33)
        v1 = if not v2 then v3 else string.sub(v3, 1, v2 - 1)
    else
        v1 = ""
    end

    v3 = #v1
    v2 = math.clamp(v3, 0, 96)

    if v2 < v3 then
        local v4 = v1

        if v4 ~= "" then
            local v5 = utf8.offset(v4, 25)
            v1 = if not v5 then v4 else string.sub(v4, 1, v5 - 1)
        else
            v1 = ""
        end

        v2 = #v1
    end

    v3 = create(v2 + 2)
    writeu8(v3, 0, OP_CL_SET_CLANTAG)
    writeu8(v3, 1, v2)

    if v2 > 0 then
        buffer.writestring(v3, 2, v1, v2)
    end

    FireServer_2(dx, v3)
end

function u289.InvokeAdminModeration(a1) -- Line: 4; upvalues: ex (val)
    local AdminModeration = ex

    if AdminModeration then
        AdminModeration = ex:FindFirstChild("AdminModeration")

        if not AdminModeration then
            AdminModeration = ex:WaitForChild("AdminModeration", 3)
        end
    end

    if not AdminModeration then
        return false, "Network remote AdminModeration not found"
    end

    local success, err = pcall(function() -- Line: 4; upvalues: AdminModeration (val), a1 (val)
        return AdminModeration:InvokeServer(a1)
    end)

    if not success then
        return false, (tostring(err))
    end

    if typeof(err) == "table" then
        return err.success == true, (tostring(err.message or ""))
    end

    return false, "Unexpected server response"
end

function u289.GetReliableEvent() -- Line: 4; upvalues: dx (val)
    return dx
end

function u289.GetUnreliableEvent() -- Line: 4; upvalues: u503 (val)
    return u503
end

u289.OP_CL_INPUT = OP_CL_INPUT
u289.OP_CL_EQUIP = OP_CL_EQUIP
u289.OP_CL_WEAPON_ACTION = OP_CL_WEAPON_ACTION
u289.OP_CL_WORLD_SYNC = OP_CL_WORLD_SYNC
u289.OP_CL_READY = OP_CL_READY
u289.OP_CL_MOVE_CONFIG = OP_CL_MOVE_CONFIG
u289.OP_CL_SELECT_TEAM = OP_CL_SELECT_TEAM
u289.OP_CL_BUY = OP_CL_BUY
u289.OP_CL_ADMIN_HANDSHAKE = OP_CL_ADMIN_HANDSHAKE
u289.OP_CL_ADMIN_COMMAND = OP_CL_ADMIN_COMMAND
u289.OP_CL_ADMIN_ANNOUNCE = OP_CL_ADMIN_ANNOUNCE
u289.OP_CL_PING_REPORT = OP_CL_PING_REPORT
u289.OP_CL_SPECTATE_TARGET = OP_CL_SPECTATE_TARGET
u289.OP_SV_ANNOUNCE = OP_SV_ANNOUNCE
u289.Net = db
u289.Opcodes = db.Opcodes
u289.Packets = db.Packets
u289.Pool = db.Pool
u289.SendReliable = db.Client.SendReliable
u289.SendUnreliable = db.Client.SendUnreliable

table.freeze(u289)

local u540 = debug.info(1, "s")
local v4 = {}
local v5 = {
    __metatable = "The metatable is locked",
    __index = function(a1, a2) -- Line: 4; upvalues: u554 (val), u540 (val), u289 (val)
        if not u554.IsTrusted(u540, true) then
            error("[SEC_VIOLATION] Access to NetworkClient." .. (tostring(a2)) .. " rejected: unauthorized caller context")
        end

        return u289[a2]
    end,
    __newindex = function(a1, a2, a3) -- Line: 4
        error("[SEC_VIOLATION] NetworkClient is immutable")
    end,
    __tostring = function() -- Line: 4
        return "NetworkClient"
    end,
}

setmetatable(v4, v5)

return v4

============================================================
SOURCE: SharedEngine.dy | ReplicatedStorage.SharedEngine.dy
============================================================
Source length: 10269
-- Script path: game:GetService("ReplicatedStorage").SharedEngine.dy
-- Decompile time: 4.08 ms

local round = math.round
local writei16 = buffer.writei16
local writeu8 = buffer.writeu8
local clamp = math.clamp
local v1 = {
    OP = {
        OP_CL_INPUT = 168,
        OP_CL_EQUIP = 126,
        OP_CL_WEAPON_ACTION = 167,
        OP_CL_WORLD_SYNC = 32,
        OP_CL_READY = 30,
        OP_CL_MOVE_CONFIG = 64,
        OP_CL_SELECT_TEAM = 211,
        OP_CL_BUY = 53,
        OP_CL_SAVE_CONFIG = 190,
        OP_CL_LOAD_CONFIG = 195,
        OP_CL_FETCH_CONFIGS = 187,
        OP_CL_DELETE_CONFIG = 122,
        OP_CL_SAVE_CROSSHAIR = 97,
        OP_CL_FETCH_CROSSHAIR = 163,
        OP_CL_ADMIN_HANDSHAKE = 43,
        OP_CL_ADMIN_COMMAND = 169,
        OP_SV_ADMIN_SYNC = 13,
        OP_CL_ADMIN_ANNOUNCE = 121,
        OP_CL_PING_REPORT = 238,
        OP_CL_SPECTATE_TARGET = 12,
        OP_CL_MAP_VOTE = 15,
        OP_CL_SET_KARAMBIT = 193,
        OP_CL_SET_CLANTAG = 38,
        OP_SV_SNAPSHOT = 217,
        OP_SV_SPAWN = 59,
        OP_SV_BACKPACK_SYNC = 153,
        OP_SV_WEAPON_ACTION = 125,
        OP_SV_HIT_NOTIFY = 71,
        OP_SV_FULL_PLAYER_STATE = 137,
        OP_SV_PLAYER_RESPAWN = 196,
        OP_SV_CONFIG_RESPONSE = 120,
        OP_SV_USER_CONFIGS = 60,
        OP_SV_MISS_NOTIFY = 91,
        OP_SV_BULLET_IMPACT = 113,
        OP_SV_ANNOUNCE = 164,
        OP_SV_VISUALIZER_HITBOXES = 62,
        OP_SV_VISUALIZER_BULLET = 180,
        OP_SV_SYNC_CROSSHAIR = 184,
        OP_SV_VISUALIZER_LAGCOMP = 17,
    },
    Opcodes = {
        CL_EQUIP = 126,
        CL_WEAPON_ACTION = 167,
        CL_WORLD_SYNC = 32,
        CL_READY = 30,
        CL_MOVE_CONFIG = 64,
        CL_SELECT_TEAM = 211,
        CL_BUY = 53,
        CL_SAVE_CONFIG = 190,
        CL_LOAD_CONFIG = 195,
        CL_FETCH_CONFIGS = 187,
        CL_DELETE_CONFIG = 122,
        CL_SAVE_CROSSHAIR = 97,
        CL_FETCH_CROSSHAIR = 163,
        CL_ADMIN_HANDSHAKE = 43,
        CL_ADMIN_COMMAND = 169,
        CL_ADMIN_ANNOUNCE = 121,
        CL_PING_REPORT = 238,
        CL_SPECTATE_TARGET = 12,
        CL_MAP_VOTE = 15,
        CL_SET_KARAMBIT = 193,
        CL_SET_CLANTAG = 38,
        CL_INPUT = 168,
        SV_SNAPSHOT = 217,
        SV_SPAWN = 59,
        SV_BACKPACK_SYNC = 153,
        SV_WEAPON_ACTION = 125,
        SV_HIT_NOTIFY = 71,
        SV_FULL_PLAYER_STATE = 137,
        SV_PLAYER_RESPAWN = 196,
        SV_CONFIG_RESPONSE = 120,
        SV_USER_CONFIGS = 60,
        SV_MISS_NOTIFY = 91,
        SV_BULLET_IMPACT = 113,
        SV_ANNOUNCE = 164,
        SV_VISUALIZER_HITBOXES = 62,
        SV_VISUALIZER_BULLET = 180,
        SV_SYNC_CROSSHAIR = 184,
        SV_VISUALIZER_LAGCOMP = 17,
        SV_ADMIN_SYNC = 13,
    },
    Enums = {
        WEAPON_NONE = 0,
        WEAPON_KNIFE = 1,
        WEAPON_DEAGLE = 2,
        WEAPON_SCOUT = 3,
        WEAPON_HE = 4,
        WEAPON_MOLOTOV = 5,
        WEAPON_ZEUS = 6,
        WEAPON_C4 = 7,
        WEAPON_G3SG1 = 8,
        WEAPON_TEC9 = 9,
        WEAPON_AWP = 10,
        WEAPON_R8 = 11,
        ID_TO_WEAPON = {
            Knife = 1,
            Deagle = 2,
            Scout = 3,
            HE = 4,
            Molotov = 5,
            Zeus = 6,
            C4 = 7,
            G3SG1 = 8,
            Tec9 = 9,
            AWP = 10,
            R8 = 11,
        },
        WEAPON_TO_ID = {"Knife", "Deagle", "Scout", "HE", "Molotov", "Zeus", "C4", "G3SG1", "Tec9", "AWP", "R8"},
        MAP_ID_TO_ENUM = {de_mirage = 1, de_dust2 = 2},
        MAP_ENUM_TO_ID = {"de_mirage", "de_dust2"},
    },
    WriteStr8 = function(a1, a2, a3, a4) -- Line: 4; upvalues: clamp (val), writeu8 (val)
        local v1 = clamp(#a3, 0, a4)
        local v2 = a1(v1 + 2)

        writeu8(v2, 0, a2)
        writeu8(v2, 1, v1)

        if v1 > 0 then
            buffer.writestring(v2, 2, a3, v1)
        end

        return v2
    end,
    ReadStr8 = function(a1, a2) -- Line: 4
        local v1 = buffer.len(a1)

        if v1 < 2 then
            return ""
        end

        local v2 = buffer.readu8(a1, 1)

        if not (v2 < 1) and not (a2 < v2) and not (v1 < v2 + 2) then
            return buffer.readstring(a1, 2, v2)
        end

        return ""
    end,
    WriteWorldSyncRequest = function(a1, a2, a3, a4, a5, a6) -- Line: 4; upvalues: writeu8 (val), round (val), clamp (val), writei16 (val)
        local v1 = a1(5)
        local v2 = (if a2 ~= true then 0 else 1) + (if a3 ~= true then 0 else 2)
        local v3 = v2 + (if a4 ~= true then 0 else 4)
        local v4 = v3 + (if a5 ~= true then 0 else 8)

        writeu8(v1, 0, 32)
        writeu8(v1, 1, v4)
        writei16(v1, 2, (clamp(round(if typeof(a6) ~= "number" then 0 else a6), -180, 180)))

        return v1
    end,
    WriteClientReadyPacket = function(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12)
        -- Line: 4
        -- upvalues: writeu8 (val), round (val), clamp (val), writei16 (val)
        local v1 = a1(8)
        local v2 = (if a2 ~= true then 0 else 1) + (if a3 ~= true then 0 else 2)
        local v3 = v2 + (if a4 ~= true then 0 else 4)
        local v4 = v3 + (if a5 ~= true then 0 else 8)
        local v5 = v4 + (if a7 ~= true then 0 else 16)
        local v6 = v5 + (if a8 ~= true then 0 else 32)
        local v7 = v6 + (if a12 ~= true then 0 else 64)

        writeu8(v1, 0, 30)
        writeu8(v1, 1, v7)
        writei16(v1, 2, (clamp(round(if typeof(a6) ~= "number" then 0 else a6), -180, 180)))
        writeu8(v1, 4, (clamp(round(if typeof(a9) ~= "number" then 0 else a9), 0, 6)))
        writei16(v1, 5, (clamp(round(if typeof(a10) ~= "number" then 0 else a10), -180, 180)))
        writeu8(v1, 7, (clamp(round(if typeof(a11) ~= "number" then 0 else a11), 0, 14)))

        return v1
    end,
    WriteClientMoveConfig = function(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17)
        -- Line: 4
        -- upvalues: writeu8 (val), round (val), clamp (val), writei16 (val)
        local v1 = a1(12)
        writeu8(v1, 0, 64)
        writeu8(v1, 1, (if a2 ~= true then 0 else 1) + (if a3 ~= true then 0 else 2) + (if a4 ~= true then 0 else 4) + (if a5 ~= true then 0 else 8) + (if a7 ~= true then 0 else 16) + (if a8 ~= true then 0 else 32) + (if a12 ~= true then 0 else 64) + (if a13 ~= true then 0 else 128))
        writei16(v1, 2, (clamp(round(if typeof(a6) ~= "number" then 0 else a6), -180, 180)))
        writeu8(v1, 4, (clamp(round(if typeof(a9) ~= "number" then 0 else a9), 0, 6)))
        writei16(v1, 5, (clamp(round(if typeof(a10) ~= "number" then 0 else a10), -180, 180)))
        writeu8(v1, 7, (clamp(round(if typeof(a11) ~= "number" then 0 else a11), 0, 14)))

        local v2 = clamp(round(if typeof(a14) ~= "number" then 0 else a14), -100, 100)
        buffer.writei8(v1, 8, v2)

        v2 = clamp(round(if typeof(a15) ~= "number" then 0 else a15), -20, 20)
        buffer.writei8(v1, 9, v2)

        v2 = clamp(round(if typeof(a16) ~= "number" then 0 else a16), -15, 15)
        buffer.writei8(v1, 10, v2)
        writeu8(v1, 11, if a17 ~= true then 0 else 1)

        return v1
    end,
    WriteClientWeaponAction = function(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16)
        -- Line: 4
        -- upvalues: writeu8 (val), round (val), clamp (val), writei16 (val)
        local v1 = false

        if a11 ~= nil then
            v1 = false

            if a12 ~= nil then
                v1 = a13 ~= nil
            end
        end

        local v2 = v1 and a15 ~= nil
        local v3 = a1(if not v2 then if not v1 then 16 else 28 else 31)

        writeu8(v3, 0, 167)

        local v4 = (a4 or 0) % 65536
        buffer.writeu16(v3, 1, v4)

        local v5 = tonumber(a5) or 0
        local v6 = tonumber(a2) or 1

        if a14 == true then
            v6 = bit32.band(v6, 127) + 128
        end

        local v7 = round((v5 % 6.283185307179586 + 6.283185307179586) % 6.283185307179586 * 10430.219195527361)
            % 65535
        local v8 = clamp(round((tonumber(a6) or 0) * 20860.120081168538), -32768, 32767)

        buffer.writeu16(v3, 3, v7)
        writei16(v3, 5, v8)
        writeu8(v3, 7, v6)
        writeu8(v3, 8, a3)
        writeu8(v3, 9, tonumber(a7) or 0)

        local v9 = tonumber(a8)
        buffer.writef32(v3, 10, v9 or 0)
        writeu8(v3, 14, (clamp(a9 or 255, 0, 255)))
        writeu8(v3, 15, (clamp(a10 or 0, 0, 255)))

        if v1 then
            buffer.writef32(v3, 16, a11)
            buffer.writef32(v3, 20, a12)
            buffer.writef32(v3, 24, a13)

            if v2 then
                local v10 = a15 % 65536
                buffer.writeu16(v3, 28, v10)
                writeu8(v3, 30, (clamp(round(a16 or 0), 0, 255)))
            end
        end

        return v3
    end,
    WriteClientSaveConfig = function(a1, a2) -- Line: 4; upvalues: clamp (val), writeu8 (val)
        local v1 = clamp(#a1, 1, 24)
        local v2 = clamp(#a2, 1, 2048)
        local v3 = buffer.create(v1 + 2 + 2 + v2)

        writeu8(v3, 0, 190)
        writeu8(v3, 1, v1)
        buffer.writestring(v3, 2, a1, v1)

        local v4 = v1 + 2
        buffer.writeu16(v3, v4, v2)
        buffer.writestring(v3, v1 + 4, a2, v2)

        return v3
    end,
    WriteClientSaveCrosshair = function(a1) -- Line: 4; upvalues: clamp (val), writeu8 (val)
        local v1 = clamp(#a1, 1, 4096)
        local v2 = buffer.create(v1 + 3)

        writeu8(v2, 0, 97)
        buffer.writeu16(v2, 1, v1)
        buffer.writestring(v2, 3, a1, v1)

        return v2
    end,
    WriteAdminAnnounce = function(a1, a2, a3, a4) -- Line: 4; upvalues: clamp (val), writeu8 (val)
        local v1 = clamp(#a4, 1, 255)
        local v2 = buffer.create(v1 + 5)

        writeu8(v2, 0, 121)
        writeu8(v2, 1, (clamp(a1, 0, 1)))
        writeu8(v2, 2, (clamp(a2, 3, 60)))
        writeu8(v2, 3, (clamp(a3, 0, 2)))
        writeu8(v2, 4, v1)
        buffer.writestring(v2, 5, a4, v1)

        return v2
    end,
    WriteMapVote = function(a1) -- Line: 4; upvalues: writeu8 (val)
        local v1 = buffer.create(2)
        writeu8(v1, 0, 15)
        writeu8(v1, 1, a1)

        return v1
    end,
}

table.freeze(v1.OP)
table.freeze(v1.Opcodes)
table.freeze(v1.Enums)
table.freeze(v1)

return v1

============================================================
SOURCE: SharedEngine.fh | ReplicatedStorage.SharedEngine.fh
============================================================
Source length: 15261
-- Script path: game:GetService("ReplicatedStorage").SharedEngine.fh
-- Decompile time: 9.73 ms

local max = math.max
local clamp = math.clamp
local rshift = bit32.rshift
local bxor = bit32.bxor
local floor = math.floor
local v1 = require(((game:GetService("ReplicatedStorage")):WaitForChild("SharedEngine")):WaitForChild("ga"))
local ReplicatedStorage_2 = game:GetService("ReplicatedStorage")
local v2 = v1[20]
local Parent = script.Parent or ReplicatedStorage_2:WaitForChild("SharedEngine")
local u40 = require(Parent:WaitForChild("t"))
local v3 = require(Parent:WaitForChild("eh"))
local u48 = {Weapons = v3.Weapons}
u48.PenetrationMaterials = {
    CharacterBody = {PenetrationModifier = 0.8, MaxThickness = 3, Solid = true},
    Wood = {PenetrationModifier = 0.75, MaxThickness = 2.5, Solid = true},
    Plastic = {PenetrationModifier = 0.7, MaxThickness = 2, Solid = true},
    Cardboard = {PenetrationModifier = 0.9, MaxThickness = 4, Solid = true},
    Metal = {PenetrationModifier = 0.35, MaxThickness = 0.8, Solid = true},
    Glass = {PenetrationModifier = 0.95, MaxThickness = 5, Solid = true},
    Default = {PenetrationModifier = 0.5, MaxThickness = 1.5, Solid = true},
}
u48.Weapons = v3.Weapons
local u62 = buffer.create(4)

function u48.f32(a1) -- Line: 4; upvalues: u62 (val)
    buffer.writef32(u62, 0, a1)
    return (buffer.readf32(u62, 0))
end

local v4 = os.clock()
v2 = v4 - v4
local u72 = floor(v2) + 2654435769
local u76 = floor(v2) + 34283
local u80 = floor(v2) + 49843
local u84 = floor(v2) + 16807
local u88 = floor(v2) + 127773
local u92 = floor(v2) + 2836
local u96 = floor(v2) + 2147483647
local u100 = floor(v2) + 67108864
local u104 = debug.info(1, "s")

function u48.SpreadSeed(a1, a2, a3, a4)
    -- Line: 4
    -- upvalues: u40 (val), u104 (val), floor (val), bxor (val), u72 (val), rshift (val), u76 (val), u80 (val)
    -- upvalues: clamp (val)
    if not u40.IsTrusted(u104, true) then
        return (math.random(1, 256))
    end

    local v1 = bxor(bxor(floor(a1 or 0) % 65536, a2 or 0), u72)
    local v2 = (bxor(v1, (rshift(v1, 16)))) * u76 % 4294967296
    v1 = (bxor(v2, (rshift(v2, 13)))) * u80 % 4294967296
    v2 = bxor(v1, (rshift(v1, 16)))

    if a3 ~= nil and a4 ~= nil then
        local v3 = math.round((a3 % 6.283185307179586 + 6.283185307179586) % 6.283185307179586 * 10430.219195527361)
            % 65535
        local v4 = (clamp(math.round((clamp(a4, -1.5707963267948966, 1.5707963267948966)) * 20860.120081168538), -32768, 32767)
            + 32768)
            % 65536
        v4 = bxor(v2, v3 * 65536 + v4)
        v4 = bxor(v4, (rshift(v4, 16))) * u76 % 4294967296
        v4 = bxor(v4, (rshift(v4, 13))) * u80 % 4294967296
        v2 = bxor(v4, (rshift(v4, 16)))
    end

    return bit32.band(v2, 255) + 1
end

function u48.UniformRandomStream(a1)
    -- Line: 4
    -- upvalues: u40 (val), u104 (val), u88 (val), u84 (val), u92 (val), u96 (val), u100 (val), u62 (val)
    local u10

    if not u40.IsTrusted(u104, true) then
        return function(a1, a2) -- Line: 4
            return math.random() * (a2 - a1) + a1
        end
    end

    if not (a1 < 0) then
        u10 = -a1
    else
        u10 = a1

        if not u10 then
            u10 = -a1
        end
    end

    local u11 = 0
    local u15 = table.create(32, 0)

    local function V()
        -- Line: 4
        -- upvalues: u10 (ref), u11 (ref), u88 (upval), u84 (upval), u92 (upval), u96 (upval), u15 (val), u100 (upval)
        local v1

        if u10 <= 0 then
            u10 = if not (-u10 < 1) then -u10 else 1

            for i = 39, 0, -1 do
                v1 = u10 // u88
                u10 = u84 * (u10 - v1 * u88) - u92 * v1

                if u10 < 0 then
                    u10 = u10 + u96
                end

                if i < 32 then
                    u15[i + 1] = u10
                end
            end

            u11 = u15[1]
        elseif u11 == 0 then
            u10 = if not (-u10 < 1) then -u10 else 1

            for j = 39, 0, -1 do
                v1 = u10 // u88
                u10 = u84 * (u10 - v1 * u88) - u92 * v1

                if u10 < 0 then
                    u10 = u10 + u96
                end

                if j < 32 then
                    u15[j + 1] = u10
                end
            end

            u11 = u15[1]
        end

        local v2 = u10 // u88
        u10 = u84 * (u10 - v2 * u88) - u92 * v2

        if u10 < 0 then
            u10 = u10 + u96
        end

        v2 = u11 // u100
        u11 = u15[v2 + 1]
        u15[v2 + 1] = u10

        return u11
    end

    local v1 = u62

    buffer.writef32(v1, 0, 0.99999988)

    local v2 = u62
    local u26 = buffer.readf32(v2, 0)

    return function(a1, a2) -- Line: 4; upvalues: V (val), u62 (upval), u26 (val)
        local v1 = (V()) * 4.656612875245797e-10
        local v2 = u62

        buffer.writef32(v2, 0, v1)

        v2 = u62
        local v3 = buffer.readf32(v2, 0)

        if v3 > 0.99999988 then
            v3 = u26
        end

        local v4 = a2 - a1
        local v5 = u62

        buffer.writef32(v5, 0, v4)

        v5 = u62
        local v6 = v3 * (buffer.readf32(v5, 0))
        v4 = u62

        buffer.writef32(v4, 0, v6)

        v4 = u62
        local v7 = (buffer.readf32(v4, 0)) + a1
        v6 = u62

        buffer.writef32(v6, 0, v7)

        return (buffer.readf32(u62, 0))
    end
end

function u48.GetSpread(a1, a2, a3, a4) -- Line: 4
    if a1 and a1.Spread then
        local v1 = a1.Spread[a2] or a1.Spread[1] or 0.001

        if a3 then
            if a4 then
                return v1 * 0.55
            end

            return v1 * 0.75
        end

        if a4 then
            return v1 * 0.85
        end

        return v1
    end

    return 0.001
end

function u48.CalculateSpreadOffset(a1, a2, a3) -- Line: 4; upvalues: u40 (val), u104 (val)
    if not u40.IsTrusted(u104, true) then
        return 999999, 999999
    end

    local v1 = a1(0, 1) * a2
    local v2 = a1(0, 6.283185307179586)
    local v3 = a1(0, 6.283185307179586)
    local v4 = a1(0, 1) * a3

    return v1 * math.cos(v2) + v4 * math.cos(v3), v1 * math.sin(v2) + v4 * math.sin(v3)
end

local function g(a1, a2, a3, a4, a5) -- Line: 4; upvalues: clamp (val)
    if a3 == a2 then
        return a4
    end

    local v1 = clamp((a1 - a2) / (a3 - a2), 0, 1)

    return a4 + (a5 - a4) * v1
end

function u48.UpdateAccuracyPenalty(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10)
    -- Line: 4
    -- upvalues: floor (val), clamp (val), max (val), u62 (val)
    local v1, v2, v3, v4
    local Inaccuracy = a3.Inaccuracy

    if a5 then
        v1 = Inaccuracy.Ladder[a4] or Inaccuracy.Ladder[1] or 0
    elseif not a6 then
        v2 = Inaccuracy.Stand[a4] or Inaccuracy.Stand[1] or 0
        v3 = Inaccuracy.Jump[a4] or Inaccuracy.Jump[1] or 0
        v1 = v2 + v3
    else
        v1 = if not a7 then
            Inaccuracy.Stand[a4] or Inaccuracy.Stand[1] or 0
        else
            Inaccuracy.Duck[a4] or Inaccuracy.Duck[1] or 0
    end

    local v5 = a1

    if v5 < v1 then
        v5 = v1
    elseif v5 > 0 and v5 ~= v1 then
        local Stand
        local Recovery = a3.Recovery

        if a5 then
            Stand = Recovery.Stand
        elseif not a6 then
            Stand = Recovery.Duck * 4
        else
            local v6, v7

            if not a7 then
                Stand = Recovery.Stand

                if Recovery.StandFinal
                    and Recovery.StandFinal ~= -1
                    and Recovery.TransitionStartBullet < Recovery.TransitionEndBullet then
                    v4 = floor(a2)
                    local TransitionStartBullet_2 = Recovery.TransitionStartBullet
                    local TransitionEndBullet_4 = Recovery.TransitionEndBullet
                    v6 = Stand
                    local StandFinal = Recovery.StandFinal

                    if TransitionEndBullet_4 ~= TransitionStartBullet_2 then
                        v7 = clamp((v4 - TransitionStartBullet_2) / (TransitionEndBullet_4 - TransitionStartBullet_2), 0, 1)
                        Stand = v6 + (StandFinal - v6) * v7
                    else
                        Stand = v6
                    end
                end
            else
                Stand = Recovery.Duck

                if Recovery.DuckFinal
                    and Recovery.DuckFinal ~= -1
                    and Recovery.TransitionStartBullet < Recovery.TransitionEndBullet then
                    v4 = floor(a2)
                    local TransitionStartBullet = Recovery.TransitionStartBullet
                    local TransitionEndBullet_2 = Recovery.TransitionEndBullet
                    v6 = Stand
                    local DuckFinal = Recovery.DuckFinal

                    if TransitionEndBullet_2 ~= TransitionStartBullet then
                        v7 = clamp((v4 - TransitionStartBullet) / (TransitionEndBullet_2 - TransitionStartBullet), 0, 1)
                        Stand = v6 + (DuckFinal - v6) * v7
                    else
                        Stand = v6
                    end
                end
            end
        end

        v2 = a8 * -2.302585092994046 / (max(Stand, 0.05))
        v4 = v1 + (v5 - v1) * (math.exp(v2))

        buffer.writef32(u62, 0, v4)

        v5 = buffer.readf32(u62, 0)
    end

    v2 = a2
    v3 = a3.FireRate or 0.25

    if v2 > 0 then
        v4 = a10 - a9

        if v3 + 0.015625 < v4 then
            v4 = v2 * (math.exp(a8 * -4.605170185988092))
            buffer.writef32(u62, 0, v4)

            v2 = buffer.readf32(u62, 0)

            if v2 < 0.001 then
                v2 = 0
            end
        end
    end

    return v5, v2
end

function u48.GetInaccuracy(a1, a2, a3, a4, a5, a6, a7, a8) -- Line: 4; upvalues: max (val), clamp (val)
    local v1, v2
    local Inaccuracy = a2.Inaccuracy
    local v3 = a2.Speed[a3] or a2.Speed[1] or 15.962
    local v4 = a1
    local v5 = 0

    if a4 > 1 then
        if a7 then
            v5 = clamp(a4 / max(v3 * 0.34, 4), 0, 1) * 0.2
        elseif not a8 then
            v1 = v3 * 0.34

            if v1 < a4 then
                v2 = max(v3 * 0.95, v1 + 0.1)
                v5 = clamp((a4 - v1) / (v2 - v1), 0, 1) ^ 0.25
            end
        else
            v5 = clamp(a4 / max(v3 * 0.52, 6), 0, 1) * 0.5
        end

        v2 = Inaccuracy.Move[a3] or Inaccuracy.Move[1] or 0
        v4 = v4 + v5 * v2
    end

    if not a6 then
        v1 = if not Inaccuracy.JumpInitial then
            0
        else
            Inaccuracy.JumpInitial[a3] or Inaccuracy.JumpInitial[1] or 0
        v4 = v4
            + clamp((math.sqrt((math.abs(a5))) - 1.1445069899305989) / 3.4335209697917968 * v1, 0, 2 * v1)
    end

    v1 = math.min(1, v4)
    v2 = if not a7 then
        if not Inaccuracy.Stand then
            0.003
        else
            Inaccuracy.Stand[a3] or Inaccuracy.Stand[1] or 0.003
    else
        if not Inaccuracy.Duck then
            0.0015
        else
            Inaccuracy.Duck[a3] or Inaccuracy.Duck[1] or 0.0015

    if v2 < v1 then
        local v6 = clamp(a1 - v2, 0, v1 - v2)
        v1 = v2 + v6 * (if not a6 then 1.25 else 1.1) + (v1 - v2 - v6) * 1.25
    end

    return v1
end

function u48.GenerateRecoilTable(a1) -- Line: 4; upvalues: u48 (val), u62 (val)
    local Angle, AngleVariance, Magnitude, MagnitudeVariance, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12
    local v13 = {}
    local v14 = a1

    for i = 1, 2 do
        v8 = u48.UniformRandomStream(v14.Recoil.Seed)
        Angle = v14.Recoil.Angle

        buffer.writef32(u62, 0, Angle)

        v9 = buffer.readf32(u62, 0)
        AngleVariance = v14.Recoil.AngleVariance

        buffer.writef32(u62, 0, AngleVariance)

        v10 = buffer.readf32(u62, 0)
        Magnitude = v14.Recoil.Magnitude

        buffer.writef32(u62, 0, Magnitude)

        v11 = buffer.readf32(u62, 0)
        MagnitudeVariance = v14.Recoil.MagnitudeVariance

        buffer.writef32(u62, 0, MagnitudeVariance)

        v12 = buffer.readf32(u62, 0)
        v1 = buffer.create(512)
        v2 = 0
        v3 = 0

        for j = 0, 63 do
            v6 = v9 + (v8(-v10, v10))
            buffer.writef32(u62, 0, v6)

            v4 = buffer.readf32(u62, 0)
            v6 = v11 + (v8(-v12, v12))

            buffer.writef32(u62, 0, v6)

            v5 = buffer.readf32(u62, 0)

            if not v14.Automatic or j <= 0 then
                v2 = v4
                v3 = v5
            else
                v6 = v2 + 0.55 * (v4 - v2)
                buffer.writef32(u62, 0, v6)

                v2 = buffer.readf32(u62, 0)
                v6 = v3 + 0.55 * (v5 - v3)

                buffer.writef32(u62, 0, v6)

                v3 = buffer.readf32(u62, 0)
            end

            v7 = j * 8
            buffer.writef32(v1, v7, v2)

            v7 = j * 8 + 4
            buffer.writef32(v1, v7, v3)
        end

        v13[i] = v1
    end

    return v13
end

function u48.KickBack(a1, a2, a3, a4, a5, a6) -- Line: 4
    local v1 = math.rad(a1)
    local v2 = math.cos(v1)
    local v3 = math.sin(v1)
    local v4 = a3 + v2 * a2
    local v5 = a4 - v3 * a2
    local v6 = a2 * 0.15

    return v4, v5, a5 + v2 * v6, a6 - v3 * v6
end

function u48.CalculateDistanceFalloffDamage(a1, a2, a3) -- Line: 4
    return a1 * (a2 or 1) ^ (a3 / 34.7)
end

function u48.GetBulletMuzzleOrigin(a1, a2) -- Line: 4
    return (Vector3.new(a1.X, a1.Y + 4.4 - 0.72 * (a2 or 0), a1.Z))
end

function u48.CalculateDamageWithArmor(a1, a2, a3, a4, a5, a6) -- Line: 4; upvalues: floor (val), max (val)
    local v1 = a3 or 0

    if not (v1 <= 0) and a5 then
        local v2, v3, v4, v5

        if a2 == 1 then
            if not a4 then
                return (floor(a1)), v1, false
            end

            v3 = (a6 or 1) * 0.5
            v4 = (a1 - a1 * v3) * 0.5

            if not (v1 < v4) then
                v2 = v1 - (if not (v4 < 0) then v4 else 1)
                v5 = a1 * v3
            else
                v5 = a1 - v1 * 2
                v2 = 0
            end

            return (max(1, (floor(v5)))), (max(0, (floor(v2)))), true
        end

        if a2 ~= 6 and a2 ~= 7 then
            v3 = (a6 or 1) * 0.5
            v4 = (a1 - a1 * v3) * 0.5

            if not (v1 < v4) then
                v2 = v1 - (if not (v4 < 0) then v4 else 1)
                v5 = a1 * v3
            else
                v5 = a1 - v1 * 2
                v2 = 0
            end

            return (max(1, (floor(v5)))), (max(0, (floor(v2)))), true
        end

        return (floor(a1)), v1, false
    end

    return (floor(a1)), 0, false
end

table.freeze(u48)

local v5 = {}
local v6 = {
    __metatable = "The metatable is locked",
    __index = function(a1, a2) -- Line: 4; upvalues: u40 (val), u104 (val), u48 (val)
        if not u40.IsTrusted(u104, true) then
            error("[SEC_VIOLATION] Access to WeaponMath." .. (tostring(a2)) .. " rejected: unauthorized caller context")
        end

        return u48[a2]
    end,
    __newindex = function(a1, a2, a3) -- Line: 4
        error("[SEC_VIOLATION] WeaponMath is immutable")
    end,
    __tostring = function() -- Line: 4
        return "WeaponMath"
    end,
}

setmetatable(v5, v6)

return v5

============================================================
SOURCE: SharedEngine.p.ce | ReplicatedStorage.SharedEngine.p.ce
============================================================
Source length: 30181
SOURCE TRIMMED to 27000 chars
-- Script path: game:GetService("ReplicatedStorage").SharedEngine.p.ce
-- Decompile time: 12.99 ms

local format = string.format
local ga = require(((game:GetService("ReplicatedStorage")):WaitForChild("SharedEngine")):WaitForChild("ga"))
local u16 = ga[13]
local u17 = ga[22]
local u23 = game:GetService("ReplicatedStorage")
local u24 = ga[6]
local u33 = require(script.Parent:WaitForChild("fn"))
local u42 = require(script.Parent:WaitForChild("l"))
local u51 = require(script.Parent:WaitForChild("af"))

require((script.Parent:WaitForChild("bi")))

local u69 = require(script.Parent:WaitForChild("fg"))
require((script.Parent:WaitForChild("de")))

local u86 = require(script:WaitForChild("fw"))
local v1 = require(script:WaitForChild("bt"))
local u102 = require(script:WaitForChild("w"))
local v2 = require(script:WaitForChild("cu"))
local v3 = require(script:WaitForChild("ag"))
local cd = require(script:WaitForChild("cd"))
local v4 = {SetEngine = u86.SetEngine}
local sharedEngine = u86.sharedEngine
local RageEngine = u86.RageEngine
local ClantagEngine = u86.ClantagEngine
local STATIC_MATH = u86.STATIC_MATH
local STATIC_STRING = u86.STATIC_STRING
local STATIC_TABLE = u86.STATIC_TABLE
local STATIC_COROUTINE = u86.STATIC_COROUTINE
local STATIC_OS = u86.STATIC_OS
local STATIC_DRAWING_FONTS = u86.STATIC_DRAWING_FONTS
local formatArgs = u86.formatArgs
local getLocalTick = u86.getLocalTick
local getLuaEngine = u86.getLuaEngine
local resolveInputTarget = u86.resolveInputTarget
local STATIC_GLOBALS_API = v1.STATIC_GLOBALS_API
local STATIC_AA_API = v1.STATIC_AA_API
local STATIC_PLIST_API = v1.STATIC_PLIST_API
local STATIC_RAGE_API = v1.STATIC_RAGE_API
local STATIC_ENTITY_API = v1.STATIC_ENTITY_API
local STATIC_CLIENT_BASE = u102.STATIC_CLIENT_BASE
local STATIC_TRACE_API = u102.STATIC_TRACE_API
local STATIC_INPUT_BASE = u102.STATIC_INPUT_BASE
local STATIC_SOUND_API = u102.STATIC_SOUND_API
local STATIC_WEAPON_API = u102.STATIC_WEAPON_API
local STATIC_MOVEMENT_API = u102.STATIC_MOVEMENT_API
local STATIC_CHAMS_API = u102.STATIC_CHAMS_API
local LAZY_SYNUI = u102.LAZY_SYNUI
local toColor3 = u102.toColor3
local showNotification = u102.showNotification
local createSecureInstanceProxy = v2.createSecureInstanceProxy
local createSandboxedInstance = v2.createSandboxedInstance
local performHttpRequest = v3.performHttpRequest
local performHttpGet = v3.performHttpGet
local executeSendChat = v3.executeSendChat
local createTextChatServiceWrapper = v3.createTextChatServiceWrapper
local createChatApi = v3.createChatApi
local createSandboxedGame = v3.createSandboxedGame
local createTrackedTask = v3.createTrackedTask
local createSandboxedScript = v3.createSandboxedScript

function v4.Create(a1)
    -- Line: 4
    -- upvalues: u42 (val), u51 (val), createSandboxedGame (val), createSecureInstanceProxy (val), u16 (val), u17 (val)
    -- upvalues: createSandboxedScript (val), createSandboxedInstance (val), u33 (val), STATIC_DRAWING_FONTS (val)
    -- upvalues: getLuaEngine (val), format (val), formatArgs (val), STATIC_MATH (val), STATIC_STRING (val)
    -- upvalues: STATIC_TABLE (val), STATIC_OS (val), STATIC_COROUTINE (val), createTrackedTask (val)
    -- upvalues: STATIC_GLOBALS_API (val), STATIC_AA_API (val), STATIC_ENTITY_API (val), STATIC_PLIST_API (val)
    -- upvalues: STATIC_RAGE_API (val), STATIC_SOUND_API (val), STATIC_TRACE_API (val), STATIC_WEAPON_API (val)
    -- upvalues: u102 (val), cd (val), u69 (val), LAZY_SYNUI (val), u86 (val), u24 (val), ga (val)
    -- upvalues: STATIC_MOVEMENT_API (val), STATIC_CHAMS_API (val), showNotification (val), performHttpRequest (val)
    -- upvalues: performHttpGet (val), createChatApi (val), createTextChatServiceWrapper (val), executeSendChat (val)
    local Name, v1, v2, v3

    if a1 then
        if not a1.Globals then
            a1.Globals = {}
        end

        if not a1.UIElements then
            a1.UIElements = {}
        end

        if not a1.RenderDrawings then
            a1.RenderDrawings = {}
        end
    end

    local u9 = {}
    u9._G = u9
    u9._VERSION = "Luau (penablox)"
    u9.shared = shared or {}

    function u9.getgenv() -- Line: 4; upvalues: u9 (val)
        return u9
    end

    function u9.getrenv() -- Line: 4; upvalues: u42 (upval), u9 (val)
        local v1, v2 = u42.Get()

        if v1 and v2 then
            return v2
        end

        return u9
    end

    function u9.getfenv(a1) -- Line: 4; upvalues: u51 (upval), u42 (upval), u9 (val)
        if type(a1) == "function" then
            local v1 = u51.GetClosureEnv(a1)

            if v1 then
                return v1
            end

            local v2, v3 = u42.Get(a1)

            if v2 and type(v3) == "table" and v3 ~= u42.GetZeroEnv() then
                return v3
            end
        end

        return u9
    end

    function u9.setfenv(a1, a2) -- Line: 4; upvalues: u51 (upval), u42 (upval)
        if type(a2) ~= "table" then
            error("bad argument #2 to 'setfenv' (table expected)", 0)
        end

        if type(a1) ~= "function" or u51.SetClosureEnv(a1, a2) then
            return a1
        end

        u42.Set(a1, a2)

        return a1
    end

    u9.game = createSandboxedGame(a1)
    u9.workspace = createSecureInstanceProxy(u16, a1)
    u9.Workspace = u9.workspace
    u9.Players = createSecureInstanceProxy(u17, a1)
    u9.players = u9.Players
    u9.script = createSandboxedScript(a1)
    u9.Instance = createSandboxedInstance(a1)
    u9.Enum = Enum
    u9.Vector2 = Vector2
    u9.Vector3 = Vector3
    u9.CFrame = CFrame
    u9.UDim = UDim
    u9.UDim2 = UDim2
    u9.Color3 = Color3
    u9.ColorSequence = ColorSequence
    u9.ColorSequenceKeypoint = ColorSequenceKeypoint
    u9.NumberSequence = NumberSequence
    u9.NumberSequenceKeypoint = NumberSequenceKeypoint
    u9.NumberRange = NumberRange
    u9.TweenInfo = TweenInfo
    u9.Ray = Ray
    u9.RaycastParams = RaycastParams
    u9.Rect = Rect
    u9.Font = Font
    u9.DateTime = DateTime
    u9.Random = Random
    u9.Faces = Faces
    u9.Axes = Axes
    u9.PhysicalProperties = PhysicalProperties
    u9.OverlapParams = OverlapParams
    local RenderDrawings = a1.RenderDrawings

    if not RenderDrawings then
        RenderDrawings = {}
    end

    u9.Drawing = {
        new = function(a1) -- Line: 4; upvalues: u33 (upval), RenderDrawings (val)
            return u33.New(a1, RenderDrawings)
        end,
        New = function(a1) -- Line: 4; upvalues: u33 (upval), RenderDrawings (val)
            return u33.New(a1, RenderDrawings)
        end,
        Fonts = STATIC_DRAWING_FONTS,
        MeasureText = u33.MeasureText,
        measure_text = u33.MeasureText,
        GetScreenSize = u33.GetScreenSize,
        get_screen_size = u33.GetScreenSize,
        UnlockCursor = function() -- Line: 4; upvalues: a1 (val), u33 (upval)
            a1.UnlockedCursor = true
            u33.UnlockCursor()
        end,
        unlock_cursor = function() -- Line: 4; upvalues: a1 (val), u33 (upval)
            a1.UnlockedCursor = true
            u33.UnlockCursor()
        end,
        LockCursor = function() -- Line: 4; upvalues: a1 (val), u33 (upval)
            a1.UnlockedCursor = false
            u33.LockCursor()
        end,
        lock_cursor = function() -- Line: 4; upvalues: a1 (val), u33 (upval)
            a1.UnlockedCursor = false
            u33.LockCursor()
        end,
        SetCursorUnlocked = function(a1_2) -- Line: 4; upvalues: a1 (val), u33 (upval)
            a1.UnlockedCursor = a1_2 == true
            u33.SetCursorUnlocked(a1_2)
        end,
        set_cursor_unlocked = function(a1_2) -- Line: 4; upvalues: a1 (val), u33 (upval)
            a1.UnlockedCursor = a1_2 == true
            u33.SetCursorUnlocked(a1_2)
        end,
        IsCursorUnlocked = u33.IsCursorUnlocked,
        is_cursor_unlocked = u33.IsCursorUnlocked,
        ToggleCursor = function() -- Line: 4; upvalues: u33 (upval), a1 (val)
            local v1 = u33.ToggleCursor()
            a1.UnlockedCursor = v1

            return v1
        end,
        toggle_cursor = function() -- Line: 4; upvalues: u33 (upval), a1 (val)
            local v1 = u33.ToggleCursor()
            a1.UnlockedCursor = v1

            return v1
        end,
        IsHovered = u33.IsHovered,
        is_hovered = u33.IsHovered,
        IsClicked = u33.IsClicked,
        is_clicked = u33.IsClicked,
        GetMouseLocation = u33.GetMouseLocation,
        get_mouse_location = u33.GetMouseLocation,
    }
    local v4 = {
        __index = vector,
        __call = function(a1, a2, a3, a4) -- Line: 4
            if a4 == nil then
                return Vector2.new(a2 or 0, a3 or 0)
            end

            if vector and vector.create then
                return (vector.create(a2 or 0, a3 or 0, a4))
            end

            return (Vector3.new(a2 or 0, a3 or 0, a4))
        end,
    }
    u9.vector = setmetatable(
        {},
        v4
    )

    function u9.color(a1, a2, a3, a4) -- Line: 4
        local v1

        if a2 == nil and a3 == nil then
            if type(a1) == "string" then
                local success, err = pcall(Color3.fromHex, a1)

                if success and err then
                    return err
                end
            end

            v1 = tonumber(a1) or 255

            if v1 > 1 then
                return Color3.fromRGB(v1, v1, v1)
            end

            return Color3.new(v1, v1, v1)
        end

        v1 = tonumber(a1) or 255
        local v2 = tonumber(a2) or 255
        local v3 = tonumber(a3) or 255

        if not (v1 > 1) and not (v2 > 1) and not (v3 > 1) then
            return Color3.new(v1, v2, v3)
        end

        return Color3.fromRGB(v1, v2, v3)
    end

    u9.setmetatable = setmetatable
    u9.getmetatable = getmetatable
    u9.rawget = rawget
    u9.rawset = rawset
    u9.rawequal = rawequal
    u9.rawlen = rawlen
        or function(a1) -- Line: 4
            return #a1
        end

    function u9.collectgarbage() -- Line: 4
        return 0
    end

    function u9.require(a1) -- Line: 4; upvalues: getLuaEngine (upval), format (upval)
        if type(a1) ~= "string" then
            error("lua violation: requiring in-game ModuleScripts is blocked", 0)
        end

        local v1 = getLuaEngine()

        if v1 and v1.LoadedScripts then
            local v2 = v1.LoadedScripts[a1] or v1.LoadedScripts[a1 .. ".lua"]

            if v2 and v2.Globals then
                return v2.Globals
            end
        end

        error(format("require: module '%s' not found", (tostring(a1))), 0)
    end

    u9.assert = assert
    u9.error = error
    u9.pcall = pcall
    u9.xpcall = xpcall

    function u9.type(a1) -- Line: 4
        return (type(a1))
    end

    function u9.typeof(a1) -- Line: 4
        return (typeof(a1))
    end

    function u9.tostring(a1) -- Line: 4
        return (tostring(a1))
    end

    function u9.tonumber(a1, a2) -- Line: 4
        if a1 == nil then
            return nil
        end

        if a2 ~= nil then
            return (tonumber(a1, a2))
        end

        return (tonumber(a1))
    end

    u9.select = select
    u9.unpack = unpack or table.unpack
    u9.next = next
    u9.pairs = pairs
    u9.ipairs = ipairs

    function u9.print(...) -- Line: 4; upvalues: formatArgs (upval), format (upval), a1 (val), getLuaEngine (upval)
        local v1 = formatArgs(...)
        print(format("[%s]", a1.Name), ...)

        local v2 = getLuaEngine()

        if v2 and v2.Log then
            v2:Log("info", (format("[%s] %s", a1.Name, v1)))
        end
    end

    function u9.warn(...) -- Line: 4; upvalues: formatArgs (upval), format (upval), a1 (val), getLuaEngine (upval)
        local v1 = formatArgs(...)
        warn(format("[%s]", a1.Name), ...)

        local v2 = getLuaEngine()

        if v2 and v2.Log then
            v2:Log("warn", (format("[%s] %s", a1.Name, v1)))
        end
    end

    u9.math = STATIC_MATH
    u9.string = STATIC_STRING
    u9.table = STATIC_TABLE
    u9.os = STATIC_OS
    u9.coroutine = STATIC_COROUTINE
    u9.bit = bit32
    u9.bit32 = bit32
    u9.buffer = buffer
    u9.utf8 = utf8
    u9.__scriptInstance = a1
    u9.task = createTrackedTask(a1)
    u9.wait = u9.task.wait
    u9.delay = u9.task.delay
    u9.spawn = u9.task.spawn
    u9.tick = os.clock
    u9.time = time
    u9.globals = STATIC_GLOBALS_API
    u9.choke_ticks = STATIC_GLOBALS_API.choke_ticks
    u9.aa = STATIC_AA_API
    u9.entity = STATIC_ENTITY_API
    u9.plist = STATIC_PLIST_API
    u9.rage = STATIC_RAGE_API
    u9.sound = STATIC_SOUND_API
    u9.sounds = STATIC_SOUND_API
    u9.trace = STATIC_TRACE_API
    u9.weapon = STATIC_WEAPON_API
    v1, v2, v4 = u102.CreateClientApis(a1, u9)
    _, v3 = cd.Create(a1, u9, v2, RenderDrawings, v4)
    u9.menu = u69.Create(a1, LAZY_SYNUI)

    u102.CreateUIApi(a1, u9)

    if not a1 then
        Name = "default"
    else
        Name = a1.Name

        if not Name then
            Name = "default"
        end
    end

    local u209 = u86.PERSISTENT_SCRIPT_DATABASES[Name]

    if not u209 then
        u209 = {}
        u86.PERSISTENT_SCRIPT_DATABASES[Name] = u209

        pcall(function() -- Line: 4; upvalues: u17 (upval), Name (val), u24 (upval), u209 (ref)
            local v1 = nil
            local LocalPlayer = u17.LocalPlayer

            if LocalPlayer then
                local Attribute = LocalPlayer:GetAttribute("__PENABLOX_DB_" .. Name)

                if type(Attribute) == "string" then
                    v1 = Attribute
                end
            end

            if v1 and v1 ~= "" then
                local v2 = u24:JSONDecode(v1)

                if type(v2) == "table" then
                    for i, j in v2 do
                        u209[i] = j
                    end
                end
            end
        end)
    end

    a1.Globals.__DB_STORE = u209
    u9.database = {
        read = function(a1) -- Line: 4; upvalues: u209 (ref)
            if not a1 then
                return nil
            end

            return u209[a1]
        end,
        write = function(a1, a2) -- Line: 4; upvalues: u209 (ref)
            if not a1 then
                return
            end

            u209[a1] = a2
        end,
        delete = function(a1) -- Line: 4; upvalues: u209 (ref)
            if not a1 then
                return
            end

            u209[a1] = nil
        end,
        remove = function(a1) -- Line: 4; upvalues: u209 (ref)
            if not a1 then
                return
            end

            u209[a1] = nil
        end,
        clear = function() -- Line: 4; upvalues: u209 (ref)
            table.clear(u209)
        end,
        get_all = function() -- Line: 4; upvalues: u209 (ref)
            local v1 = {}

            for i, j in u209 do
                v1[i] = j
            end

            return v1
        end,
        flush = function() -- Line: 4; upvalues: u24 (upval), u209 (ref), u17 (upval), Name (val)
            pcall(function() -- Line: 4; upvalues: u24 (upval), u209 (upval), u17 (upval), Name (upval)
                local v1 = u24:JSONEncode(u209)
                local LocalPlayer = u17.LocalPlayer

                if LocalPlayer then
                    LocalPlayer:SetAttribute("__PENABLOX_DB_" .. Name, v1)
                end
            end)
        end,
    }
    local __CVAR_STORE = a1.Globals.__CVAR_STORE

    if not __CVAR_STORE then
        __CVAR_STORE = {
            sv_gravity = 800,
            sv_jump_impulse = 301.99,
            sv_airaccelerate = 12,
            cl_crosshairsize = 3,
            safezonex = 1,
            safezoney = 1,
            r_aspectratio = 0,
            sensitivity = 2,
            cl_clock_correction = 1,
            cl_clock_correction_force_server_tick = 0,
        }
        a1.Globals.__CVAR_STORE = __CVAR_STORE
    end

    local function YG(a1) -- Line: 4; upvalues: __CVAR_STORE (ref)
        return {
            get_float = function(a1_2) -- Line: 4; upvalues: __CVAR_STORE (upval), a1 (val)
                return tonumber(__CVAR_STORE[a1]) or 0
            end,
            get_int = function(a1_2) -- Line: 4; upvalues: __CVAR_STORE (upval), a1 (val)
                return (math.floor((tonumber(__CVAR_STORE[a1])) or 0))
            end,
            get_string = function(a1_2) -- Line: 4; upvalues: __CVAR_STORE (upval), a1 (val)
                return (tostring(__CVAR_STORE[a1] or ""))
            end,
            set_float = function(a1_2, a2) -- Line: 4; upvalues: __CVAR_STORE (upval), a1 (val)
                __CVAR_STORE[a1] = tonumber(a2) or 0
            end,
            set_int = function(a1_2, a2) -- Line: 4; upvalues: __CVAR_STORE (upval), a1 (val)
                __CVAR_STORE[a1] = (math.floor((tonumber(a2)) or 0))
            end,
            set_string = function(a1_2, a2) -- Line: 4; upvalues: __CVAR_STORE (upval), a1 (val)
                __CVAR_STORE[a1] = (tostring(a2 or ""))
            end,
        }
    end

    local u239 = {}
    local v5 = {
        __index = function(a1, a2) -- Line: 4; upvalues: u239 (val), YG (val)
            if type(a2) ~= "string" then
                return nil
            end

            local v1 = string.lower(a2)

            if not u239[v1] then
                u239[v1] = (YG(v1))
            end

            return u239[v1]
        end,
    }
    u9.cvar = setmetatable(
        {},
        v5
    )
    local u248 = ga[6]
    u9.json = {
        stringify = function(a1) -- Line: 4; upvalues: u248 (val)
            local success, err = pcall(function() -- Line: 4; upvalues: u248 (upval), a1 (val)
                return u248:JSONEncode(a1)
            end)

            if success then
                return err
            end

            return "{}"
        end,
        parse = function(a1) -- Line: 4; upvalues: u248 (val)
            local success, err = pcall(function() -- Line: 4; upvalues: u248 (upval), a1 (val)
                return u248:JSONDecode(a1)
            end)

            if success then
                return err
            end

            return {}
        end,
    }
    u9.weapon = STATIC_WEAPON_API
    u9.movement = STATIC_MOVEMENT_API
    u9.chams = STATIC_CHAMS_API
    u9.notify = showNotification
    v2 = {
        request = performHttpRequest,
        Request = performHttpRequest,
        get = function(a1, a2) -- Line: 4; upvalues: performHttpRequest (upval), format (upval)
            if type(a1) ~= "string" then
                error("bad argument #1 to 'http.get' (string expected)", 2)
            end

            local v1 = performHttpRequest({Method = "GET", Url = a1, Headers = a2})

            if not v1.Success then
                error(v1.Error or v1.StatusMessage or format("HTTP GET failed with status %s", (tostring(v1.StatusCode))), 2)
            end

            return v1.Body
        end,
        post = function(a1, a2, a3, a4) -- Line: 4; upvalues: performHttpRequest (upval), format (upval)
            if type(a1) ~= "string" then
                error("bad argument #1 to 'http.post' (string expected)", 2)
            end

            local v1 = if type(a4) ~= "table" then {} else table.clone(a4)

            if a3 and not v1["Content-Type"] and not v1["content-type"] then
                v1["Content-Type"] = a3
            end

            local v2 = performHttpRequest({Method = "POST", Url = a1, Body = a2 or "", Headers = v1})

            if not v2.Success then
                error(v2.Error or v2.StatusMessage or format("HTTP POST failed with status %s", (tostring(v2.StatusCode))), 2)
            end

            return v2.Body
        end,
        json_encode = u9.json.stringify,
        json_decode = u9.json.parse,
    }
    u9.http = v2

    function u9.HttpGet(a1, a2) -- Line: 4; upvalues: performHttpGet (upval)
        return performHttpGet(a1)
    end

    u9.http_get = u9.HttpGet
    u9.HttpGetAsync = u9.HttpGet
    u9.http_get_async = u9.HttpGet
    u9.request = performHttpRequest
    u9.http_request = performHttpRequest
    u9.syn = {request = performHttpRequest}
    v1.weapon = STATIC_WEAPON_API
    v1.movement = STATIC_MOVEMENT_API
    v1.chams = STATIC_CHAMS_API
    v1.render3d = v3
    v1.Drawing3D = v3
    v1.notify = showNotification
    v1.http = v2
    v1.request = performHttpRequest
    v1.HttpGet = u9.HttpGet
    local v6 = createChatApi(a1)
    local v7 = createTextChatServiceWrapper(a1)
    u9.chat = v6
    u9.TextChatService = v7

    function v1.chat(a1, a2) -- Line: 4; upvalues: executeSendChat (upval)
        return executeSendChat(a1, a2 == true)
    end

    function v1.say(a1) -- Line: 4; upvalues: executeSendChat (upval)
        return executeSendChat(a1, false)
    end

    v1.send_chat = v1.chat
    local u298 = nil

    local function YI() -- Line: 4; upvalues: u298 (ref), getLuaEngine (upval)
        if u298 then
            return u298
        end

        local v1 = getLuaEngine()

        if v1 then
            u298 = v1
            return v1
        end

        local cy = script.Parent:FindFirstChild("cy")

        if cy and cy:IsA("ModuleScript") then
            u298 = require(cy)
            return u298
        end

        return nil
    end

    local function YM(a1, a2, a3, a4)
        -- Line: 4
        -- upvalues: format (upval), u298 (ref), getLuaEngine (upval), u9 (val), u51 (upval)
        local LoadstringProtoCache, cy, err, success, u133, u146, u148, v1, v2, v3, v4, v5, v6

        if type(a1) ~= "function" then
            if type(a1) ~= "string" then
                return nil, format("bad argument #1 to 'loadstring' (string expected, got %s)", (type(a1)))
            end

            if not u298 then
                v3 = getLuaEngine()

                if not v3 then
                    cy = script.Parent:FindFirstChild("cy")

                    if not cy or not cy:IsA("ModuleScript") then
                        v2 = nil
                    else
                        u298 = require(cy)
                        v2 = u298
                    end
                else
                    u298 = v3
                    v2 = v3
                end
            else
                v2 = u298
            end

            if not v2 then
                return nil, "loadstring is not supported in this environment"
            end

            if #a1 <= 65536 then
                LoadstringProtoCache = v2.LoadstringProtoCache

                if not LoadstringProtoCache then
                    v2.LoadstringProtoCache = {}
                end

                u133 = LoadstringProtoCache[a1]

                if not u133 then
                    v5, v6 = v2:Compile(a1)

                    if not v5 then
                        v1 = v6 or "Compilation failed"

                        if type(a2) == "string" and a2 ~= "" then
                            v1 = format("[%s] %s", a2, v1)
                        end

                        return nil, v1
                    end

                    v6 = (v2._loadstringCacheCount or 0) + 1

                    if v6 > 128 then
                        table.clear(LoadstringProtoCache)

                        v6 = 1
                    end

                    v2._loadstringCacheCount = v6
                    LoadstringProtoCache[a1] = v5
                end

                u146 = if type(a4) ~= "table" then u9 else a4

                function u148(...) -- Line: 4; upvalues: u51 (upval), u148 (ref), u146 (val), u133 (ref)
                    return u51.Execute(u133, u51.GetClosureEnv(u148) or u146, ...)
                end

                u51.RegisterClosureEnv(u148, u146)

                v5 = u148

                return v5, nil
            end

            v4, v5 = v2:Compile(a1)

            if not v4 then
                v6 = v5 or "Compilation failed"

                if type(a2) == "string" and a2 ~= "" then
                    v6 = format("[%s] %s", a2, v6)
                end

                return nil, v6
            end

            u133 = v4
            u146 = if type(a4) ~= "table" then u9 else a4

            function u148(...) -- Line: 4; upvalues: u51 (upval), u148 (ref), u146 (val), u133 (ref)
                return u51.Execute(u133, u51.GetClosureEnv(u148) or u146, ...)
            end

            u51.RegisterClosureEnv(u148, u146)

            v5 = u148

            return v5, nil
        end

        v2 = {}

        while true do
            success, err = pcall(a1)

            if not success then
                break
            end

            if err ~= nil and err ~= "" then
                if type(err) ~= "string" then
                    return nil, "reader function must return a string"
                end

                table.insert(v2, err)
                continue
            end

            a1 = table.concat(v2)

            if not u298 then
                v3 = getLuaEngine()

                if not v3 then
                    cy = script.Parent:FindFirstChild("cy")

                    if not cy or not cy:IsA("ModuleScript") then
                        v2 = nil
                    else
                        u298 = require(cy)
                        v2 = u298
                    end
                else
                    u298 = v3
                    v2 = v3
                end
            else
                v2 = u298
            end

            if not v2 then
                return nil, "loadstring is not supported in this environment"
            end

            if not (#a1 <= 65536) then
                v4, v5 = v2:Compile(a1)

                if not v4 then
                    v6 = v5 or "Compilation failed"

                    if type(a2) == "string" and a2 ~= "" then
                        v6 = format("[%s] %s", a2, v6)
                    end

                    return nil, v6
                end

                u133 = v4
                u146 = if type(a4) ~= "table" then u9 else a4

                function u148(...) -- Line: 4; upvalues: u51 (upval), u148 (ref), u146 (val), u133 (ref)
                    return u51.Execute(u133, u51.GetClosureEnv(u148) or u146, ...)
                end

                u51.RegisterClosureEnv(u148, u146)

                v5 = u148

                return v5, nil
            end

            LoadstringProtoCache = v2.LoadstringProtoCache

            if not LoadstringProtoCache then
                v2.LoadstringProtoCache = {}
            end

            u133 = LoadstringProtoCache[a1]

            if not u133 then
                v5, v6 = v2:Compile(a1)

                if not v5 then
                    v1 = v6 or "Compilation failed"

                    if type(a2) == "string" and a2 ~= "" then
                        v1 = format("[%s] %s", a2, v1)
                    end

                    return nil, v1
                end

                v6 = (v2._loadstringCacheCount or 0) + 1

                if v6 > 128 then
               

============================================================
SOURCE: SharedEngine.p.ce.w | ReplicatedStorage.SharedEngine.p.ce.w
============================================================
Source length: 132091
SOURCE TRIMMED to 27000 chars
-- Script path: game:GetService("ReplicatedStorage").SharedEngine.p.ce.w
-- Decompile time: 59.66 ms

local v1
local ga = require(((game:GetService("ReplicatedStorage")):WaitForChild("SharedEngine")):WaitForChild("ga"))
local u15 = ga[13]
local u16 = ga[22]
local u17 = ga[7]
local v2 = ga[20]
local u24 = game:GetService("ReplicatedStorage")
local v3 = ga[6]
local Parent = script.Parent.Parent
local u35 = require(Parent:WaitForChild("fn"))
local u42 = require(Parent:WaitForChild("bi"))
local v4 = require(Parent:WaitForChild("ae"))
local de = require(Parent:WaitForChild("de"))
local BLOCKED_METHODS = v4.BLOCKED_METHODS
local BLOCKED_CLASSES = v4.BLOCKED_CLASSES
local BLOCKED_SERVICES = v4.BLOCKED_SERVICES
local u67 = require(script.Parent:WaitForChild("fw"))
local STATIC_ENTITY_API = require(script.Parent:WaitForChild("bt")).STATIC_ENTITY_API
local sharedEngine = u67.sharedEngine
local ClientState = u67.ClientState
local AntiAimEngine = u67.AntiAimEngine
local RageEngine = u67.RageEngine
local WeaponRegistry = u67.WeaponRegistry
local SoundEngine = u67.SoundEngine
local WeaponMath = u67.WeaponMath
local ChamsEngine = u67.ChamsEngine
local ChamsMaterials = u67.ChamsMaterials
local ClantagEngine = u67.ClantagEngine
local getEngineDelta = u67.getEngineDelta
local RAD_TO_DEG = u67.RAD_TO_DEG
local DEG_TO_RAD = u67.DEG_TO_RAD
local STATIC_DRAWING_FONTS = u67.STATIC_DRAWING_FONTS
local NormalizeAngle = u67.NormalizeAngle
local toVector2 = u67.toVector2
local getLocalTick = u67.getLocalTick
local getLocalPos = u67.getLocalPos
local getLocalVel = u67.getLocalVel
local getLocalAngles = u67.getLocalAngles
local getLocalSlotId = u67.getLocalSlotId
local getLocalScopeLevel = u67.getLocalScopeLevel
local getLocalWeapon = u67.getLocalWeapon
local getLocalState = u67.getLocalState
local getLocalLBY = u67.getLocalLBY
local getLocalFakeLBY = u67.getLocalFakeLBY
local getLocalTwist = u67.getLocalTwist
local resolvePlayer = u67.resolvePlayer
local resolveSlot = u67.resolveSlot
local isLocalTarget = u67.isLocalTarget
local getPlayerCharacter = u67.getPlayerCharacter
local getCharacterHead = u67.getCharacterHead
local getCharacterRoot = u67.getCharacterRoot
local getCharacterTorso = u67.getCharacterTorso
local getPlayerParts = u67.getPlayerParts
local getPlayerTeam = u67.getPlayerTeam
local isPlayerEnemy = u67.isPlayerEnemy
local getPlayerScopeLevel = u67.getPlayerScopeLevel
local getPlayerWeapon = u67.getPlayerWeapon
local computePlayerState = u67.computePlayerState
local getPlayerLBY = u67.getPlayerLBY
local getPlayerTwist = u67.getPlayerTwist
local resolveInputTarget = u67.resolveInputTarget
local PERSISTENT_SCRIPT_DATABASES = u67.PERSISTENT_SCRIPT_DATABASES
local v5 = {}
local u122 = {}

function u122.screen_size() -- Line: 4; upvalues: u15 (val)
    local CurrentCamera = u15.CurrentCamera

    if CurrentCamera then
        return CurrentCamera.ViewportSize.X, CurrentCamera.ViewportSize.Y
    end

    return 1920, 1080
end

function u122.system_time() -- Line: 4
    return os.time()
end

function u122.get_tick() -- Line: 4; upvalues: getLocalTick (val)
    return getLocalTick()
end

function u122.get_local_position() -- Line: 4; upvalues: getLocalPos (val)
    return getLocalPos()
end

u122.get_position = u122.get_local_position

function u122.get_local_velocity() -- Line: 4; upvalues: getLocalVel (val)
    return getLocalVel()
end

u122.get_velocity = u122.get_local_velocity

function u122.get_local_speed() -- Line: 4; upvalues: getLocalVel (val)
    local v1 = getLocalVel()
    return (math.sqrt(v1.X * v1.X + v1.Z * v1.Z))
end

u122.get_speed = u122.get_local_speed

function u122.get_local_state() -- Line: 4; upvalues: computePlayerState (val)
    return computePlayerState(nil)
end

u122.get_state = u122.get_local_state

function u122.get_camera_angles() -- Line: 4; upvalues: getLocalAngles (val)
    return getLocalAngles()
end

function u122.get_camera_angles_deg() -- Line: 4; upvalues: getLocalAngles (val), RAD_TO_DEG (val)
    local v1, v2, v3 = getLocalAngles()
    return v1 * RAD_TO_DEG, v2 * RAD_TO_DEG, v3 * RAD_TO_DEG
end

function u122.get_pitch_yaw() -- Line: 4; upvalues: getLocalAngles (val)
    local v1, v2 = getLocalAngles()
    return v1, v2
end

u122.get_angles = u122.get_camera_angles

function u122.get_weapon() -- Line: 4; upvalues: getLocalWeapon (val)
    return getLocalWeapon()
end

function u122.get_weapon_name() -- Line: 4; upvalues: getLocalWeapon (val)
    return getLocalWeapon().id or ""
end

function u122.get_scope_level() -- Line: 4; upvalues: getLocalScopeLevel (val)
    return getLocalScopeLevel()
end

u122.get_scope_state = u122.get_scope_level

function u122.is_scoped() -- Line: 4; upvalues: getLocalScopeLevel (val)
    return 0 < getLocalScopeLevel()
end

function u122.is_sniper() -- Line: 4; upvalues: getLocalWeapon (val)
    return getLocalWeapon().is_sniper == true
end

function u122.get_lby() -- Line: 4; upvalues: getLocalLBY (val)
    return getLocalLBY()
end

u122.get_lower_body_yaw = u122.get_lby
u122.get_feet_yaw = u122.get_lby

function u122.get_lby_deg() -- Line: 4; upvalues: getLocalLBY (val), RAD_TO_DEG (val)
    return getLocalLBY() * RAD_TO_DEG
end

u122.get_lower_body_yaw_deg = u122.get_lby_deg
u122.get_feet_yaw_deg = u122.get_lby_deg

function u122.get_fake_lby() -- Line: 4; upvalues: getLocalFakeLBY (val)
    return getLocalFakeLBY()
end

u122.get_fake_lower_body_yaw = u122.get_fake_lby
u122.get_fake_feet_yaw = u122.get_fake_lby

function u122.get_fake_lby_deg() -- Line: 4; upvalues: getLocalFakeLBY (val), RAD_TO_DEG (val)
    return getLocalFakeLBY() * RAD_TO_DEG
end

u122.get_fake_lower_body_yaw_deg = u122.get_fake_lby_deg
u122.get_fake_feet_yaw_deg = u122.get_fake_lby_deg

function u122.get_twist() -- Line: 4; upvalues: getLocalTwist (val)
    return getLocalTwist()
end

function u122.get_twist_deg() -- Line: 4; upvalues: getLocalTwist (val), RAD_TO_DEG (val)
    return getLocalTwist() * RAD_TO_DEG
end

function u122.is_key_down(a1) -- Line: 4; upvalues: resolveInputTarget (val), u17 (val)
    local u3 = resolveInputTarget(a1)

    if not u3 then
        return false
    end

    local success, err = pcall(function() -- Line: 4; upvalues: u3 (val), u17 (upval)
        if u3.EnumType == Enum.KeyCode then
            return u17:IsKeyDown(u3)
        end

        if u3.EnumType == Enum.UserInputType then
            return u17:IsMouseButtonPressed(u3)
        end

        return false
    end)

    return success and err == true
end

u122.key_state = u122.is_key_down
u122.is_key_pressed = u122.is_key_down

function u122.is_mouse_down(a1) -- Line: 4; upvalues: resolveInputTarget (val), u35 (val), u17 (val)
    local err, success
    local MouseButton3 = resolveInputTarget(a1)

    if not MouseButton3 then
        if a1 == 1 or a1 == "1" or a1 == "left" or a1 == "Left" then
            MouseButton3 = Enum.UserInputType.MouseButton1
        elseif a1 == 2 or a1 == "2" or a1 == "right" or a1 == "Right" then
            MouseButton3 = Enum.UserInputType.MouseButton2
        elseif a1 == 3 or a1 == "3" or a1 == "middle" or a1 == "Middle" then
            MouseButton3 = Enum.UserInputType.MouseButton3
        end
    end

    if a1 ~= 1
        and a1 ~= "1"
        and a1 ~= "left"
        and a1 ~= "Left"
        and MouseButton3 ~= Enum.UserInputType.MouseButton1
        and MouseButton3 ~= Enum.UserInputType.Touch then
        if MouseButton3 and MouseButton3.EnumType == Enum.UserInputType then
            success, err = pcall(function() -- Line: 4; upvalues: u17 (upval), MouseButton3 (ref)
                return u17:IsMouseButtonPressed(MouseButton3)
            end)
            return success and err == true
        end

        return false
    end

    if u35 and u35.IsPointerDown and u35.IsPointerDown(1) then
        return true
    end

    if MouseButton3 and MouseButton3.EnumType == Enum.UserInputType then
        success, err = pcall(function() -- Line: 4; upvalues: u17 (upval), MouseButton3 (ref)
            return u17:IsMouseButtonPressed(MouseButton3)
        end)
        return success and err == true
    end

    return false
end

function u122.get_mouse_position() -- Line: 4; upvalues: u17 (val)
    local MouseLocation = u17:GetMouseLocation()
    return MouseLocation.X, MouseLocation.Y
end

u122.get_mouse_pos = u122.get_mouse_position
u122.mouse_position = u122.get_mouse_position

function u122.mouse_pos() -- Line: 4; upvalues: u17 (val)
    local MouseLocation = u17:GetMouseLocation()
    return Vector2.new(MouseLocation.X, MouseLocation.Y)
end

function u122.latency() -- Line: 4; upvalues: u16 (val)
    local LocalPlayer = u16.LocalPlayer

    if LocalPlayer then
        local success, err = pcall(LocalPlayer.GetNetworkPing, LocalPlayer)

        if success and type(err) == "number" and err >= 0 then
            return err
        end
    end

    return 0.025
end

u122.real_latency = u122.latency

function u122.timestamp() -- Line: 4
    return (math.floor((os.time()) * 1000))
end

function u122.camera_angles() -- Line: 4; upvalues: u122 (val)
    return u122.get_camera_angles_deg()
end

function u122.eye_position() -- Line: 4; upvalues: u15 (val), getLocalPos (val)
    local CurrentCamera = u15.CurrentCamera

    if CurrentCamera then
        local Position = CurrentCamera.CFrame.Position
        return Position.X, Position.Y, Position.Z
    end

    local v1 = getLocalPos()

    return v1.X, v1.Y + 1.5, v1.Z
end

function u122.userid_to_entindex(a1) -- Line: 4; upvalues: u16 (val)
    local v1
    local v2 = tonumber(a1)

    if not v2 then
        return a1
    end

    local Players = u16:GetPlayers()
    local v3 = #Players

    for i = 1, v3 do
        v1 = Players[i]

        if v1.UserId == v2 then
            return v1
        end
    end

    return a1
end

function u122.exec(a1) -- Line: 4
end

function u122.error_log(...) -- Line: 4
    warn(string.format("[%s]", "Lua Error"), ...)
end

function u122.is_crouching() -- Line: 4; upvalues: STATIC_ENTITY_API (val)
    return STATIC_ENTITY_API.is_crouching(nil)
end

u122.is_ducking = u122.is_crouching

function u122.is_in_air() -- Line: 4; upvalues: STATIC_ENTITY_API (val)
    return STATIC_ENTITY_API.is_in_air(nil)
end

function u122.is_moving() -- Line: 4; upvalues: STATIC_ENTITY_API (val)
    return STATIC_ENTITY_API.is_moving(nil)
end

function u122.get_desync_delta() -- Line: 4; upvalues: STATIC_ENTITY_API (val)
    return STATIC_ENTITY_API.get_desync_delta(nil)
end

function u122.get_info() -- Line: 4; upvalues: STATIC_ENTITY_API (val)
    return STATIC_ENTITY_API.get_info(nil)
end

function u122.get_local_player_name() -- Line: 4; upvalues: u16 (val)
    local LocalPlayer = u16.LocalPlayer

    if LocalPlayer then
        return LocalPlayer.Name
    end

    return ""
end

local u181 = nil

local function KT() -- Line: 4; upvalues: u181 (ref), sharedEngine (val), u24 (val)
    if u181 == nil then
        local SharedEngine = sharedEngine or u24:FindFirstChild("SharedEngine")
        local be = SharedEngine and SharedEngine:FindFirstChild("be")

        if be and be:IsA("ModuleScript") then
            local success, err = pcall(require, be)

            if success then
                u181 = err
            end
        end
    end

    return u181
end

local u185 = RaycastParams.new()
u185.FilterType = Enum.RaycastFilterType.Exclude

function u122.raycast(a1, a2) -- Line: 4; upvalues: KT (val), u185 (val)
    local v1 = KT()

    if v1 and v1.BulletRaycast then
        return v1.BulletRaycast(a1, a2)
    end

    return workspace.Raycast(workspace, a1, a2, u185)
end

local u188 = {}

function u188.line(a1, a2)
    -- Line: 4
    -- upvalues: u16 (val), getPlayerCharacter (val), resolvePlayer (val), resolveSlot (val)
    local v1 = a2 - a1
    local Magnitude = v1.Magnitude

    if Magnitude < 0.0001 then
        return 1, nil, a2, (Vector3.new(0, 1, 0))
    end

    local v2 = RaycastParams.new()
    local v3 = {}
    local LocalPlayer = u16.LocalPlayer
    local Character = if not LocalPlayer then
        nil
    else
        getPlayerCharacter(LocalPlayer) or LocalPlayer.Character

    if Character then
        table.insert(v3, Character)
    end

    v2.FilterDescendantsInstances = v3
    v2.FilterType = Enum.RaycastFilterType.Exclude
    local v4 = workspace.Raycast(workspace, a1, v1, v2)

    if not v4 then
        return 1, nil, a2, (Vector3.new(0, 1, 0))
    end

    local v5 = math.clamp((v4.Position - a1).Magnitude / Magnitude, 0, 1)
    local v6 = resolvePlayer(v4.Instance) or resolveSlot(v4.Instance)

    return v5, v6, v4.Position, v4.Normal
end

u188.trace_line = u188.line

function u122.trace_line(a1, a2) -- Line: 4; upvalues: u188 (val)
    return u188.line(a1, a2)
end

function u122.get_server_info() -- Line: 4; upvalues: u24 (val), ClientState (val), getEngineDelta (val)
    local v1
    local GameStats = u24:FindFirstChild("GameStats")
    local v2 = GameStats and GameStats:GetAttribute("Map") or "de_mirage"
    local v3 = false

    if not GameStats then
        if ClientState
            and ClientState.AdminModifiers
            and ClientState.AdminModifiers.NoSpread == true then
            v3 = true
        end
    elseif GameStats:GetAttribute("NoSpreadRound") == true
        or ClientState
            and ClientState.AdminModifiers and ClientState.AdminModifiers.NoSpread == true then
        v3 = true
    end

    local v4 = 64

    if getEngineDelta then
        v1 = getEngineDelta()

        if v1 and v1 > 0 then
            v4 = math.round(1 / v1)
        end
    end

    v1 = {}
    v1.tickrate = v4
    v1.spread = not v3
    v1.nospread = v3
    v1.no_spread = v3
    v1.map = v2
    v1.map_name = v2
    v1.state = GameStats and GameStats:GetAttribute("State") or "Warmup"

    return v1
end

function u122.is_typing() -- Line: 4; upvalues: u17 (val)
    return u17:GetFocusedTextBox() ~= nil
end

u122.is_chat_open = u122.is_typing
u122.is_focused = u122.is_typing

function u122.set_clantag(a1, a2, a3) -- Line: 4; upvalues: ClantagEngine (val)
    if ClantagEngine then
        ClantagEngine.Set(a1, a2, a3)
    end
end

function u122.reset_clantag() -- Line: 4; upvalues: ClantagEngine (val)
    if ClantagEngine then
        ClantagEngine.Reset()
    end
end

function u122.get_clantag() -- Line: 4; upvalues: ClantagEngine (val)
    if ClantagEngine then
        return (ClantagEngine.Get())
    end

    return ""
end

local u202 = table.freeze(u122)
local v6 = table.freeze(u188)
local v7 = {
    is_key_down = u122.is_key_down,
    key_state = u122.is_key_down,
    is_key_pressed = u122.is_key_down,
    is_mouse_down = u122.is_mouse_down,
    get_mouse_position = u122.get_mouse_position,
    get_mouse_pos = u122.get_mouse_position,
    mouse_position = u122.get_mouse_position,
    mouse_pos = u122.mouse_pos,
    is_typing = function() -- Line: 4; upvalues: u17 (val)
        return u17:GetFocusedTextBox() ~= nil
    end,
}
v7.is_chat_open = v7.is_typing
v7.is_focused = v7.is_typing

function v7.get_mouse_delta() -- Line: 4; upvalues: u35 (val)
    return u35.GetPointerDelta()
end

v7.mouse_delta = v7.get_mouse_delta
v7.get_pointer_delta = v7.get_mouse_delta
v7.pointer_delta = v7.get_mouse_delta

function v7.get_pointer_position() -- Line: 4; upvalues: u35 (val)
    local v1 = u35.GetPointerPosition()
    return v1.X, v1.Y
end

v7.pointer_position = v7.get_pointer_position
v7.get_pointer_pos = v7.get_pointer_position
v7.pointer_pos = v7.get_pointer_position

function v7.is_pointer_down(a1) -- Line: 4; upvalues: u35 (val)
    return u35.IsPointerDown(a1)
end

function v7.is_touch() -- Line: 4; upvalues: u35 (val)
    return u35.IsTouch()
end

function v7.is_just_pressed(a1) -- Line: 4; upvalues: u35 (val)
    return u35.IsJustPressed(a1)
end

function v7.is_held(a1) -- Line: 4; upvalues: u35 (val)
    return u35.IsDown(a1)
end

v7.is_down = v7.is_held

function v7.is_just_released(a1) -- Line: 4; upvalues: u35 (val)
    return u35.IsJustReleased(a1)
end

function v7.make_draggable(a1, a2, a3) -- Line: 4; upvalues: u35 (val)
    return u35.MakeDraggable(a1, a2, a3)
end

function v7.is_cursor_unlocked() -- Line: 4; upvalues: u35 (val)
    return u35.IsCursorUnlocked()
end

v7.is_cursor_open = v7.is_cursor_unlocked

function v7.is_hovered(a1, a2, a3, a4) -- Line: 4; upvalues: u35 (val)
    return u35.IsHovered(a1, a2, a3, a4)
end

function v7.is_clicked(a1, a2, a3, a4, a5) -- Line: 4; upvalues: u35 (val)
    return u35.IsClicked(a1, a2, a3, a4, a5)
end

local u241 = table.freeze(v7)
local v8 = {
    screen_size = function() -- Line: 4; upvalues: u35 (val)
        return u35.GetScreenSize()
    end,
}
v8.get_screen_size = v8.screen_size

function v8.screen_size_vec() -- Line: 4; upvalues: u35 (val)
    local v1, v2 = u35.GetScreenSize()
    return Vector2.new(v1, v2)
end

v8.get_screen_bounds = v8.screen_size_vec

function v8.cursor_pos() -- Line: 4; upvalues: u17 (val)
    local MouseLocation = u17:GetMouseLocation()
    return Vector2.new(MouseLocation.X, MouseLocation.Y)
end

v8.get_cursor_pos = v8.cursor_pos
v8.mouse_pos = v8.cursor_pos

function v8.get_mouse_position() -- Line: 4; upvalues: u17 (val)
    local MouseLocation = u17:GetMouseLocation()
    return MouseLocation.X, MouseLocation.Y
end

v8.get_mouse_pos = v8.get_mouse_position

function v8.measure_text(a1, a2, a3) -- Line: 4; upvalues: u35 (val)
    local v1, v2
    local v3 = type(a1)
    local v4 = type(a2)
    local v5 = type(a3)

    if v3 ~= "number" and typeof(a1) ~= "EnumItem" then
        if v3 ~= "string" then
            if v4 == "string" then
                return u35.MeasureText(a2, tonumber(a3) or 13, a1)
            end

            if v5 == "string" then
                return u35.MeasureText(a3, 13, a1)
            end

            return Vector2.new(0, 0)
        end

        v1 = string.lower(a1)
        v2 = true

        if v1 ~= "ui" then
            v2 = true

            if v1 ~= "system" then
                v2 = true

                if v1 ~= "plex" then
                    v2 = true

                    if v1 ~= "code" then
                        v2 = true

                        if v1 ~= "monospace" then
                            v2 = true

                            if v1 ~= "gotham" then
                                v2 = true

                                if v1 ~= "arial" then
                                    v2 = v1 == "roboto"
                                end
                            end
                        end
                    end
                end
            end
        end

        if v2 and v4 == "string" then
            return u35.MeasureText(a2, tonumber(a3) or 13, a1)
        end

        if v4 == "number" then
            return u35.MeasureText(a1, a2, a3)
        end

        if v4 == "string" and v5 == "number" then
            return u35.MeasureText(a1, a3, a2)
        end

        if v4 ~= "nil" and v5 == "nil" then
            return u35.MeasureText(a1, 13, a2)
        end

        return u35.MeasureText(a1, tonumber(a2) or 13, a3)
    end

    if v4 == "string" then
        if v5 == "number" then
            return u35.MeasureText(a2, a3, a1)
        end

        return u35.MeasureText(a2, 13, a1)
    end

    if v4 == "number" and v5 == "string" then
        return u35.MeasureText(a3, a2, a1)
    end

    if v3 ~= "string" then
        if v4 == "string" then
            return u35.MeasureText(a2, tonumber(a3) or 13, a1)
        end

        if v5 == "string" then
            return u35.MeasureText(a3, 13, a1)
        end

        return Vector2.new(0, 0)
    end

    v1 = string.lower(a1)
    v2 = true

    if v1 ~= "ui" then
        v2 = true

        if v1 ~= "system" then
            v2 = true

            if v1 ~= "plex" then
                v2 = true

                if v1 ~= "code" then
                    v2 = true

                    if v1 ~= "monospace" then
                        v2 = true

                        if v1 ~= "gotham" then
                            v2 = true

                            if v1 ~= "arial" then
                                v2 = v1 == "roboto"
                            end
                        end
                    end
                end
            end
        end
    end

    if v2 and v4 == "string" then
        return u35.MeasureText(a2, tonumber(a3) or 13, a1)
    end

    if v4 == "number" then
        return u35.MeasureText(a1, a2, a3)
    end

    if v4 == "string" and v5 == "number" then
        return u35.MeasureText(a1, a3, a2)
    end

    if v4 ~= "nil" and v5 == "nil" then
        return u35.MeasureText(a1, 13, a2)
    end

    return u35.MeasureText(a1, tonumber(a2) or 13, a3)
end

v8.get_text_size = v8.measure_text
v8.text_size = v8.measure_text

function v8.world_to_screen(a1, a2, a3) -- Line: 4; upvalues: u15 (val)
    local v1, v2
    local CurrentCamera = u15.CurrentCamera

    if not CurrentCamera then
        return nil, nil, false
    end

    if typeof(a1) == "Vector3" then
        v1, v2 = CurrentCamera:WorldToViewportPoint(a1)

        if not v2 then
            return nil, nil, false
        end

        return v1.X, v1.Y, true
    end

    if type(a1) == "number" then
        local v3 = tonumber(a3)
        v1, v2 = CurrentCamera:WorldToViewportPoint((Vector3.new(a1, tonumber(a2) or 0, v3 or 0)))

        if not v2 then
            return nil, nil, false
        end

        return v1.X, v1.Y, true
    end

    if type(a1) ~= "table" then
        return nil, nil, false
    end

    if not a1.X and not a1.x and not a1[1] then
        return nil, nil, false
    end

    v1, v2 = CurrentCamera:WorldToViewportPoint((Vector3.new(a1.X or a1.x or a1[1] or 0, a1.Y or a1.y or a1[2] or 0, a1.Z or a1.z or a1[3] or 0)))

    if not v2 then
        return nil, nil, false
    end

    return v1.X, v1.Y, true
end

function v8.world_to_screen_vec(a1) -- Line: 4; upvalues: u15 (val)
    local CurrentCamera = u15.CurrentCamera

    if CurrentCamera and a1 then
        local v1, v2 = CurrentCamera:WorldToViewportPoint(a1)
        return (Vector2.new(v1.X, v1.Y)), v2
    end

    return (Vector2.new(0, 0)), false
end

v8.fonts = STATIC_DRAWING_FONTS
local v9 = table.freeze(v8)
local u261 = {}

function u261.play(a1, a2, a3) -- Line: 4; upvalues: SoundEngine (val)
    if not SoundEngine then
        return nil
    end

    return SoundEngine.PlayLocal(SoundEngine.ResolveSoundId(a1) or tostring(a1 or ""), a2, a3)
end

function u261.play_spatial(a1, a2, a3, a4, a5, a6) -- Line: 4; upvalues: SoundEngine (val)
    if not SoundEngine then
        return nil
    end

    return SoundEngine.PlaySpatial(SoundEngine.ResolveSoundId(a1) or tostring(a1 or ""), a2, a3, a5, a6, a4)
end

function u261.play_hitsound(a1, a2, a3) -- Line: 4; upvalues: SoundEngine (val), u261 (val)
    if not SoundEngine then
        return false
    end

    if a1 == nil then
        return SoundEngine.PlayHitsound()
    end

    u261.play(a1, a2, a3)

    return true
end

function u261.play_killsound(a1, a2, a3) -- Line: 4; upvalues: SoundEngine (val), u261 (val)
    if not SoundEngine then
        return false
    end

    if a1 == nil then
        return SoundEngine.PlayKillsound()
    end

    u261.play(a1, a2, a3)

    return true
end

function u261.override_hitsound(a1, a2, a3) -- Line: 4; upvalues: SoundEngine (val)
    if SoundEngine then
        SoundEngine.SetHitsoundOverride(a1, a2, a3)
    end
end

u261.set_hitsound_override = u261.override_hitsound

function u261.override_killsound(a1, a2, a3) -- Line: 4; upvalues: SoundEngine (val)
    if SoundEngine then
        SoundEngine.SetKillsoundOverride(a1, a2, a3)
    end
end

u261.set_killsound_override = u261.override_killsound

function u261.reset_hitsound() -- Line: 4; upvalues: SoundEngine (val)
    if SoundEngine then
        SoundEngine.ClearHitsoundOverride()
    end
end

u261.clear_hitsound_override = u261.reset_hitsound

function u261.reset_killsound() -- Line: 4; upvalues: SoundEngine (val)
    if SoundEngine then
        SoundEngine.ClearKillsoundOverride()
    end
end

u261.clear_killsound_override = u261.reset_killsound

function u261.get_hitsound_override() -- Line: 4; upvalues: SoundEngine (val)
    if SoundEngine then
        return SoundEngine.GetHitsoundOverride()
    end

    return nil
end

function u261.get_killsound_override() -- Line: 4; upvalues: SoundEngine (val)
    if SoundEngine then
        return SoundEngine.GetKillsoundOverride()
    end

    return nil
end

function u261.get_hitsound_names() -- Line: 4; upvalues: SoundEngine (val)
    if SoundEngine then
        return SoundEngine.GetHitSoundNames()
    end

    return {}
end

function u261.resolve_id(a1) -- Line: 4; upvalues: SoundEngine (val)
    if SoundEngine then
        return SoundEngine.ResolveSoundId(a1)
    end

    return nil
end

if not SoundEngine then
    v1 = {}
else
    v1 = SoundEngine.GetHitSoundMap()

    if type(v1) == "table" and not table.isfrozen(v1) then
        table.freeze(v1)
    end
end

u261.presets = v1

if type(u261) == "table" and not table.isfrozen(u261) then
    table.freeze(u261)
end

local u303 = u261
local u304 = nil
local v10 = {
    __index = function(a1, a2) -- Line: 4; upvalues: u304 (ref), Parent (val)
        if not u304 then
            u304 = require(Parent.Parent.bs)
        end

        local v1 = u304

        return v1 and v1[a2]
    end,
}
local v11 = setmetatable(
    {},
    v10
)

local function Kb(a1, a2) -- Line: 4
    local v1 = a2 or Color3.new(1, 1, 1)

    if typeof(a1) == "Color3" then
        return a1
    end

    if type(a1) == "table" then
        local v2, v3, v4

        if a1.r ~= nil and a1.g ~= nil and a1.b ~= nil then
            v2 = tonumber(a1.r) or 0
            v3 = tonumber(a1.g) or 0
            v4 = tonumber(a1.b) or 0

            if not (v2 > 1) and not (v3 > 1) and not (v4 > 1) then
                return Color3.new(v2, v3, v4)
            end

            return Color3.fromRGB(v2, v3, v4)
        end

        if a1[1] ~= nil and a1[2] ~= nil and a1[3] ~= nil then
            v2 = tonumber(a1[1]) or 0
            v3 = tonumber(a1[2]) or 0
            v4 = tonumber(a1[3]) or 0

            if not (v2 > 1) and not (v3 > 1) and not (v4 > 1) then
                return Color3.new(v2, v3, v4)
            end

            return Color3.fromRGB(v2, v3, v4)
        end
    end

    return v1
end

local function KI(a1, a2, a3, a4) -- Line: 4; upvalues: u304 (ref), Parent (val)
    if not u304 then
        u304 = require(Parent.Parent.bs)
    end

    local u10 = u304

    if u10 and u10.Notification then
        if type(a1) == "table" then
            pcall(function() -- Line: 4; upvalues: u10 (val), a1 (val)
                u10:Notification(a1)
            end)
            return
        end

        pcall(function() -- Line: 4; upvalues: u10 (val), a1 (val), a2 (val), a3 (val), a4 (val)
            u10:Notification({
                Title = tostring(a1 or "Notification"),
 
Successfully decompiled: 12/12

============================================================
[3] RUNTIME SHOT / SPREAD CLOSURE SCAN
============================================================
getgc objects: 48000
GC functions scanned: 12856
Matching closures: 55
getinfo available: true | constants: true | upvalues: true

============================================================
CLOSURE 01 | match=nospread | name=
============================================================
source== | line=1 | what=Lua
constants: 10=game | 12=Players | 13=GetService | 14=ReplicatedStorage | 15=StarterPlayer | 16=LocalPlayer | 17=PlayerScripts | 18=StarterPlayerScripts | 19=SharedEngine | 20=[PB NOSPREAD TARGETED V7] BEGIN | 21=unavailable | 22=os | 24=type | 26=table | 27=date | 29=function | 30=%Y-%m-%d %H:%M:%S | 31=pcall | 33=tostring | 35=Time:  | 36=PlaceId:  | 37=PlaceId | 38= | GameId:  | 39=GameId | 40=not reported | 41=identifyexecutor | 42=getexecutorname | 43=Executor:  | 44=LocalPlayer:  | 45=Name | 46=nil | 47=ipairs | 49=decompile | 50=getgc | 51=getconstants | 52=getupvalues | 53=getinfo | 54=writefile | 55=:  | 56=[1] EXACT GAME STATE | 58=workspace.AllAdminMods =  | 59=GameStats | 60=ReplicatedStorage.GameStats =  | 61=NoSpreadRound | 62=RoundNoSpreadVoteActive | 63=NoSpreadVote | 64=State | 65=Gamemode | 66=AllAdminMods | 67=GameStats. | 68= =  | 69=ReplicatedStorage.GameStats = NOT FOUND | 70=Other GameStats instances (diagnostic only): | 72=1 | 73=   | 74= |  | 75=Other GameStats count =  | 76=[2] PRIORITIZED GAME MODULE SOURCE | 78=PlayerScripts.cf | 79=cf | 80=PlayerScripts.dg | 81=dg | 82=StarterPlayerScripts.cf | 83=StarterPlayerScripts.dg | 84=SharedEngine.bb | 85=bb | 86=SharedEngine.bb.er | 87=er | 88=SharedEngine.db | 89=db | 90=SharedEngine.df | 91=df | 92=SharedEngine.dy | 93=dy | 94=SharedEngine.fh | 95=fh | 96=SharedEngine.p.ce | 97=p | 98=ce | 99=SharedEngine.p.ce.w | 100=w | 101=weapon | 102=true | 103=spread | 104=bullet | 105=projectile | 106=combat | 107=fire | 108=shoot | 110=ModuleScript | 111=LocalScript | 112=string | 113=lower | 115=pairs | 117=find | 119=extra-game-candidate | 120=Prioritized targets:  | 121=format | 123=TARGET %02d | %s | %s | %s | 124=label | 125=className | 126=path | 127=SOURCE:  | 128=SOURCE UNAVAILABLE: decompile API missing | 129=instance | 130=Source length:  | 131=SOURCE TRIMMED to  | 132= chars | 133=sub | 135=SOURCE UNAVAILABLE:  | 136=Successfully decompiled:  | 137=/ | 138=[3] RUNTIME SHOT / SPREAD CLOSURE SCAN | 139=debug | 140=nospread | 141=spreadseed | 142=getspread | 143=inaccuracy | 144=spreadoffset | 145=calculatespread | 146=weaponaction | 147=op_cl_weapon_action | 148=sv_weapon_action | 149=writeclientweaponaction | 150=readclientweaponaction | 151=primaryfire | 152=executeprimaryfire | 153=fireweapon | 154=aimdirection | 155=bulletdirection | 156=spreadsalt | 157=uniformrandomstream | 160=nS | 161= | 162=name | 163=source | 164=short_src | 165=  | 166=fn | 167=line | 168=what | 169=constants | 170=cText | 171=matched | 173=linedefined | 174=getgc objects:  | 175=GC functions scanned:  | 176=Matching closures:  | 177=getinfo available:  | 178= | constants:  | 179= | upvalues:  | 180=CLOSURE %02d | match=%s | name=%s | 181=source= | 182= | line= | 183= | what= | 184=constants:  | 185=upvalue[ | 186=] =  | 187=upvalues unavailable:  | 188=FUNCTION SOURCE BEGIN | chars= | 189=FUNCTION SOURCE TRIMMED | 190=FUNCTION SOURCE END | 191=Function decompile unavailable:  | 192=[4] GAME REMOTE INVENTORY | 194=RemoteEvent | 195=UnreliableRemoteEvent | 196=RemoteFunction | 197=shot | 198=dx | 199=aq | 200=REMOTE  | 201=Total ReplicatedStorage remotes:  | 202= | likely combat remotes listed:  | 203=[5] REPORT STATUS | 204=This is a client-side diagnostic only. It records replicated client modules and client-visible runtime closures. | 205=NoSpread flags, votes, remotes, admin state, and weapon firing state were not changed. | 206=REPORT LIMIT REACHED at  | 207=760000 | 208= chars; later output may be incomplete. | 209=[PB NOSPREAD TARGETED V7] END | 210=concat | 212=
 | 213=PB_NOSPREAD_TARGETED_V7.txt | 214=print | 216=[PB NOSPREAD TARGETED V7] COMPLETE | 217=Report chars:  | 218=Targets:  | 219= | modules decompiled:  | 220=Runtime functions scanned:  | 221= | matching closures:  | 222=FULL REPORT SAVED: PB_NOSPREAD_TARGETED_V7.txt | 223=writefile unavailable/failed:  | 224=API not present | 225=Use the saved report through executor file browser if available; avoid copying huge console output.
Function decompile unavailable: invalid argument #1 to 'decompile' (userdata expected, got function)

============================================================
CLOSURE 02 | match=primaryfire | name=controllerIsCurrent
============================================================
source== | line=634 | what=Lua
constants: 1=adminModifiers | 2=combatOwner | 3=typeof | 5=table | 6=fireFunction | 7=function | 8=AdminModifiers | 9=rawget | 11=ExecutePrimaryFire
upvalue[1] = <function>
upvalue[2] = table{originalNoSpread=false, lastScanAt=6336.778833099999, fireHookError=disabled-safe: ExecutePrimaryFire is not hooked, scanStartedAt=6336.7456354999995, appliedLocal=false, nextScan=6338.745635599999, adminModifiers=<table>, fireFunction=<function>, lastSyncAt=0, fireHookCount=0, lastScanCount=13071, combatOwner=<table>, fireHookRetryAt=<table>, originalModifiers=<table>, lastNotice=local-active, fireHooks=<table>}
Function decompile unavailable: invalid argument #1 to 'decompile' (userdata expected, got function)

============================================================
CLOSURE 03 | match=primaryfire | name=inspectFireFunction
============================================================
source== | line=528 | what=Lua
constants: 1=typeof | 3=function | 4=table | 5=ExecutePrimaryFire | 6=rawget | 8=AdminModifiers | 9=pairs
upvalue[1] = <function>
upvalue[2] = <function>
Function decompile unavailable: invalid argument #1 to 'decompile' (userdata expected, got function)

============================================================
CLOSURE 04 | match=getspread | name=get_hitchance
============================================================
source==ReplicatedStorage.SharedEngine.p.ce.bt | line=4 | what=Lua
constants: 1=CalculateHitchance | 2=Collide | 3=FindFirstChild | 4=entityApi | 5=get_hitbox_position | 8=Magnitude | 9=0.001 | 10=1 | 11=Y | 12=math | 13=clamp | 15=asin | 17=-1.55 | 18=1.55 | 19=X | 20=Z | 21=atan2 | 23=id | 24= | 25=Scout | 26=Get | 27=sqrt | 29=LocalOnGround | 30=LocalCrouching | 31=0.34 | 32=Speed | 33=15.962 | 34=1.8 | 35=max | 37=0.01 | 38=Inaccuracy | 39=Duck | 40=0.002 | 41=Stand | 42=0.003 | 43=GetInaccuracy | 44=GetSpread | 45=Range | 46=get_player_position | 48=EvaluateR6Transforms | 49=get_player_angles | 51=is_crouching | 53=AnimCode | 54=Twist | 55=WeaponEnum | 56=ExtendedAngles | 57=RollAngles | 58=os | 59=clock | 61=CFrame | 62=new | 65=0.5 | 66=-1.2 | 67=-0.5 | 68=Character | 69=PrimaryPart | 70=0
upvalue[1] = table{SetResolverMode=<function>, OverrideHitchance=<function>, GetNextShotId=<function>, IsSafePointPreferred=<function>, OverrideSafePointHitparts=<function>, IsRagebotActive=<function>, IsProtected=<function>, OverrideMultipointScale=<function>, GetResolverMode=<function>, GetOverrideAutowall=<function>, GetResolverState=<function>, OverrideHitboxHitchance=<function>, IsSafePointForced=<function>, GetOverrideAwall=<function>, GetEffectiveHitchance=<function>, OverrideHitboxMultipoint=<function>, ResetAllPlist=<function>, GetPlist=<function>}
upvalue[2] = <function>
upvalue[3] = <function>
upvalue[4] = <function>
upvalue[5] = <function>
upvalue[6] = table{WEAPON_HE=4, GetEnumById=<function>, WEAPON_C4=7, WEAPON_R8=11, WEAPON_TEC9=9, WEAPON_KNIFE=1, WEAPON_G3SG1=8, WEAPON_ZEUS=6, GetByEnum=<function>, IdToEnum=<table>, GetEquipment=<function>, GetGrip=<function>, GetShopCatalog=<function>, WEAPON_DEAGLE=2, GetEquipMode=<function>, HasScope=<function>, EnumToId=<table>, WEAPON_AWP=10}
upvalue[7] = <function>
upvalue[8] = <function>
upvalue[9] = <function>
upvalue[10] = table{Pitch=<table>, Crouching=<table>, IsMainMenuOpen=<function>, SetButterfly=<function>, Twist=<table>, GlowEnabled=true, LocalYaw=-2.412240071296704, IsDeathCamActive=false, PredictiveLead=0, OnLocalLanded=<function>, OnLocalInventorySynced=<function>, LocalInventory=<table>, ResetAntiAimOverrides=<function>, LocalDuckAmount=0, AnimCode=<table>, ExtendedAngles=<table>, MainMenuApi=<table>, ServerSimTimeOffset=-5771.552623351398}
upvalue[11] = table{}
upvalue[12] = <function>
upvalue[13] = table{IntersectRayOBB=<function>, HITBOX_LEFT_ARM=5, TestBulletHit=<function>, HITBOX_LEFT_LEG=7, TestKnifeHit=<function>, HITBOX_TORSO=2, HITBOX_UPPER_TORSO=2, HITBOX_RIGHT_LEG=6, EvaluateR6Transforms=<function>, HITBOX_LOWER_TORSO=3, HITBOX_RIGHT_ARM=4, DistanceSqPointOBB=<function>, HITBOX_HEAD=1}
Function decompile unavailable: invalid argument #1 to 'decompile' (userdata expected, got function)

============================================================
CLOSURE 05 | match=spreadseed | name=get_seed
============================================================
source==ReplicatedStorage.SharedEngine.p.ce.w | line=4 | what=Lua
constants: 1=GetSpreadSalt | 2=SpreadSeed | 3=pcall | 5=type | 7=number | 8=get_recoil | 9=seed
upvalue[1] = table{}
upvalue[2] = <function>
upvalue[3] = <function>
upvalue[4] = <function>
upvalue[5] = table{Pitch=<table>, Crouching=<table>, IsMainMenuOpen=<function>, SetButterfly=<function>, Twist=<table>, GlowEnabled=true, LocalYaw=-2.412240071296704, IsDeathCamActive=false, PredictiveLead=0, OnLocalLanded=<function>, OnLocalInventorySynced=<function>, LocalInventory=<table>, ResetAntiAimOverrides=<function>, LocalDuckAmount=0, AnimCode=<table>, ExtendedAngles=<table>, MainMenuApi=<table>, ServerSimTimeOffset=-5771.552623351398}
upvalue[6] = <function>
upvalue[7] = table{get_ammo=<function>, get_active=<function>, get_scope_level=<function>, get_clip_size=<function>, get_reserve=<function>, get_seed=<function>, get_info=<function>, get_weapon=<function>, get_recoil=<function>, get_max_ammo=<function>, is_scoped=<function>, get_spread=<function>, is_reloading=<function>, get_inaccuracy=<function>}
Function decompile unavailable: invalid argument #1 to 'decompile' (userdata expected, got function)

============================================================
CLOSURE 06 | match=nospread | name=
============================================================
source==Players.ink_lov2.PlayerScripts.dg | line=4 | what=Lua
constants: 1=Visible | 2=SendNoSpreadVote | 3=TextColor3
upvalue[1] = <userdata>
upvalue[3] = table{}
upvalue[4] = <userdata>
upvalue[5] = <userdata>
upvalue[6] = <userdata>
upvalue[7] = <userdata>
upvalue[8] = <function>
Function decompile unavailable: invalid argument #1 to 'decompile' (userdata expected, got function)

============================================================
CLOSURE 07 | match=nospread | name=
============================================================
source==Players.ink_lov2.PlayerScripts.dg | line=4 | what=Lua
constants: 1=Visible | 2=KeyCode | 3=Enum | 4=F1 | 6=SendNoSpreadVote | 7=TextColor3 | 8=F2
upvalue[1] = <userdata>
upvalue[3] = table{}
upvalue[4] = <userdata>
upvalue[5] = <userdata>
upvalue[6] = <userdata>
upvalue[7] = <userdata>
upvalue[8] = <function>
upvalue[9] = <userdata>
Function decompile unavailable: invalid argument #1 to 'decompile' (userdata expected, got function)

============================================================
CLOSURE 08 | match=nospread | name=
============================================================
source==Players.ink_lov2.PlayerScripts.dg | line=4 | what=Lua
constants: 1=Visible | 2=SendNoSpreadVote | 3=TextColor3
upvalue[1] = <userdata>
upvalue[3] = table{}
upvalue[4] = <userdata>
upvalue[5] = <userdata>
upvalue[6] = <userdata>
upvalue[7] = <userdata>
upvalue[8] = <function>
Function decompile unavailable: invalid argument #1 to 'decompile' (userdata expected, got function)

============================================================
CLOSURE 09 | match=inaccuracy | name=get_inaccuracy
============================================================
source==ReplicatedStorage.SharedEngine.p.ce.w | line=4 | what=Lua
constants: 1=get_active | 2=id | 3= | 4=Get | 5=Inaccuracy | 6=get_scope_level | 7=is_crouching | 8=Duck | 9=Stand | 10=GetInaccuracy | 11=X | 12=Z | 13=math | 14=sqrt | 16=LocalOnGround | 17=Y
upvalue[1] = table{get_ammo=<function>, get_active=<function>, get_scope_level=<function>, get_clip_size=<function>, get_reserve=<function>, get_seed=<function>, get_info=<function>, get_weapon=<function>, get_recoil=<function>, get_max_ammo=<function>, is_scoped=<function>, get_spread=<function>, is_reloading=<function>, get_inaccuracy=<function>}
upvalue[2] = table{WEAPON_HE=4, GetEnumById=<function>, WEAPON_C4=7, WEAPON_R8=11, WEAPON_TEC9=9, WEAPON_KNIFE=1, WEAPON_G3SG1=8, WEAPON_ZEUS=6, GetByEnum=<function>, IdToEnum=<table>, GetEquipment=<function>, GetGrip=<function>, GetShopCatalog=<function>, WEAPON_DEAGLE=2, GetEquipMode=<function>, HasScope=<function>, EnumToId=<table>, WEAPON_AWP=10}
upvalue[3] = <function>
upvalue[4] = <function>
upvalue[5] = table{is_ducking=<function>, get_local_speed=<function>, get_player=<function>, get_enemies=<function>, get_weapon=<function>, get_player_animstate=<function>, get_player_lby_deg=<function>, get_state=<function>, get_player_lower_body_yaw=<function>, is_sniper=<function>, get_team=<function>, is_alive=<function>, get_scope_state=<function>, get_player_armor=<function>, get_player_lower_body_yaw_deg=<function>, get_player_team=<function>, is_slow_walking=<function>, get_angles=<function>}
upvalue[6] = table{}
upvalue[7] = <function>
upvalue[8] = table{Pitch=<table>, Crouching=<table>, IsMainMenuOpen=<function>, SetButterfly=<function>, Twist=<table>, GlowEnabled=true, LocalYaw=-2.412240071296704, IsDeathCamActive=false, PredictiveLead=0, OnLocalLanded=<function>, OnLocalInventorySynced=<function>, LocalInventory=<table>, ResetAntiAimOverrides=<function>, LocalDuckAmount=0, AnimCode=<table>, ExtendedAngles=<table>, MainMenuApi=<table>, ServerSimTimeOffset=-5771.552623351398}
Function decompile unavailable: invalid argument #1 to 'decompile' (userdata expected, got function)

============================================================
CLOSURE 10 | match=weaponaction | name=OnDefuseStop
============================================================
source==Players.ink_lov2.PlayerScripts.cf | line=4 | what=Lua
constants: 1=IsDefusing | 2=GetAttribute | 3=SendWeaponAction | 4=Defuse
upvalue[1] = <userdata>
upvalue[2] = table{}
upvalue[3] = 44864
upvalue[4] = -2.412240071296704
upvalue[5] = -0.47195999282598583
Function decompile unavailable: invalid argument #1 to 'decompile' (userdata expected, got function)

============================================================
CLOSURE 11 | match=weaponaction | name=OnDefuseStart
============================================================
source==Players.ink_lov2.PlayerScripts.cf | line=4 | what=Lua
constants: 1=CanDefuse | 2=GetAttribute | 3=IsDefusing | 4=SendWeaponAction | 5=Defuse
upvalue[1] = <userdata>
upvalue[2] = table{}
upvalue[3] = 44864
upvalue[4] = -2.412240071296704
upvalue[5] = -0.47195999282598583

============================================================
CLOSURE 12 | match=nospread | name=XI
============================================================
source==Players.ink_lov2.PlayerScripts.dg | line=4 | what=Lua
constants: 1=NoSpreadVote | 2=GetAttribute | 3=JSONDecode | 4=pcall | 6=typeof | 8=table | 9=0 | 10=yes | 11=no | 12=YES:  | 13=tostring | 15=Text | 16=NO: 
upvalue[1] = <userdata>
upvalue[2] = <userdata>
upvalue[3] = <userdata>
upvalue[4] = <userdata>

============================================================
CLOSURE 13 | match=primaryfire | name=
============================================================
source==ReplicatedStorage.SharedEngine.ew | line=4 | what=Lua
constants: 1=SetVirtualAction | 2=PrimaryAttack | 3=ExecutePrimaryFire | 4=GetCamAngles
upvalue[1] = table{VirtualState=<table>, MoveLeft=<userdata>, PrimaryAttack=<userdata>, SetVirtualAction=<function>, SlotKeys=<table>, Inspect=<userdata>, MoveBackward=<userdata>, Crouch=<userdata>, SecondaryAttack=<userdata>, SetBinding=<function>, Reload=<userdata>, IsActionDown=<function>, SetSlotKey=<function>, KeyToSlot=<table>, MoveForward=<userdata>, Jump=<userdata>, Buymenu=<userdata>, MoveRight=<userdata>}
upvalue[2] = table{IsSpawned=<function>, OnJump=<function>, GetEquippedItem=<function>, ToggleChat=<function>, IsDead=<function>, RequestReload=<function>, GetScopeLevel=<function>, OnDefuseStart=<function>, ToggleScope=<function>, SetCamAngles=<function>, OnDefuseStop=<function>, GetThirdpersonDistance=<function>, TriggerInspect=<function>, GetCamAngles=<function>, ToggleBuymenu=<function>, ToggleTeamSelect=<function>, ToggleScoreboard=<function>, GetBaseFOV=<function>}

============================================================
CLOSURE 14 | match=primaryfire | name=ExecutePrimaryFire
============================================================
source==Players.ink_lov2.PlayerScripts.cf | line=4 | what=Lua
constants: 1=ExecutePrimaryFire
upvalue[1] = table{FakeDuckRollback=false, SetButterfly=<function>, RequestReload=<function>, CalculateFreestanding=<function>, GetResolverMode=<function>, ResolverMissLimit=1, ToggleScope=<function>, LastRagebotSlotId=241, GetRagebotTarget=<function>, GetBacktrackEnabled=<function>, LastSentPitch=-1.5584278517807635, BodyYawLeftLimit=12, ChokedAnimDuration=0, SetBodyYawLeftLimit=<function>, SafePointTargetMode=Force, GetEffectiveVelocity=<function>, PeekAssist=true, AutoStopOptions=<table>}

============================================================
CLOSURE 15 | match=projectile | name=G
============================================================
source==ReplicatedStorage.SharedEngine.ez.an | line=4 | what=Lua
constants: 1=Name | 2=Grenade | 3= | 4=gsub | 5=Projectile | 6=%d+$ | 7=rbxassetid://130530858077564 | 8=HE | 9=HE Grenade | 10=Molotov | 11=rbxassetid://97598614084572 | 12=Flashbang | 13=rbxassetid://114727075797815 | 14=Smoke | 15=rbxassetid://108060254555731 | 16=WeaponId | 17=GetAttribute | 18=typeof | 20=string

============================================================
CLOSURE 16 | match=nospread | name=get_server_info
============================================================
source==ReplicatedStorage.SharedEngine.p.ce.w | line=4 | what=Lua
constants: 1=GameStats | 2=FindFirstChild | 3=Map | 4=GetAttribute | 5=de_mirage | 6=NoSpreadRound | 7=AdminModifiers | 8=NoSpread | 9=1 | 10=math | 11=round | 13=tickrate | 14=spread | 15=nospread | 16=no_spread | 17=map | 18=map_name | 19=state | 21=State | 22=Warmup
upvalue[1] = <userdata>
upvalue[2] = table{Pitch=<table>, Crouching=<table>, IsMainMenuOpen=<function>, SetButterfly=<function>, Twist=<table>, GlowEnabled=true, LocalYaw=-2.412240071296704, IsDeathCamActive=false, PredictiveLead=0, OnLocalLanded=<function>, OnLocalInventorySynced=<function>, LocalInventory=<table>, ResetAntiAimOverrides=<function>, LocalDuckAmount=0, AnimCode=<table>, ExtendedAngles=<table>, MainMenuApi=<table>, ServerSimTimeOffset=-5771.552623351398}
upvalue[3] = <function>

============================================================
CLOSURE 17 | match=nospread | name=
============================================================
source== | line=761 | what=Lua
constants: 1=discovered | 2=localApplied | 3=fireHookInstalled | 4=false | 5=fireHookMode | 6=disabled-safe | 7=fireHookCalls | 8=0 | 9=fireHookLastWriteOk | 10=serverFlagKnown | 11=serverNoSpread | 12=noSpreadRound | 13=roundNoSpreadVoteActive | 14=noSpreadVote | 15=allAdminMods | 16=scannedFunctions | 17=lastScanAt | 18=hookError | 19=lastNotice | 21=appliedLocal | 22=lastScanCount | 23=fireHookError
upvalue[1] = <function>
upvalue[2] = <function>
upvalue[3] = table{originalNoSpread=false, lastScanAt=6336.778833099999, fireHookError=disabled-safe: ExecutePrimaryFire is not hooked, scanStartedAt=6336.7456354999995, appliedLocal=false, nextScan=6338.745635599999, adminModifiers=<table>, fireFunction=<function>, lastSyncAt=0, fireHookCount=0, lastScanCount=13071, combatOwner=<table>, fireHookRetryAt=<table>, originalModifiers=<table>, lastNotice=local-active, fireHooks=<table>}

============================================================
CLOSURE 18 | match=nospread | name=releaseGameNoSpread
============================================================
source== | line=688 | what=Lua
constants: 1=appliedLocal | 2=originalNoSpread | 3=typeof | 5=boolean | 6=rawset | 8=adminModifiers | 9=NoSpread | 10=pcall | 12=combatOwner | 13=fireFunction | 14=nextScan | 15=scanStartedAt | 16= | 17=lastNotice | 18=originalModifiers | 19=lastSyncAt
upvalue[1] = <function>
upvalue[2] = table{originalNoSpread=false, lastScanAt=6336.778833099999, fireHookError=disabled-safe: ExecutePrimaryFire is not hooked, scanStartedAt=6336.7456354999995, appliedLocal=false, nextScan=6338.745635599999, adminModifiers=<table>, fireFunction=<function>, lastSyncAt=0, fireHookCount=0, lastScanCount=13071, combatOwner=<table>, fireHookRetryAt=<table>, originalModifiers=<table>, lastNotice=local-active, fireHooks=<table>}
upvalue[3] = <function>

============================================================
CLOSURE 19 | match=nospread | name=
============================================================
source==Players.ink_lov2.PlayerScripts.dg | line=4 | what=Lua
constants: 1=RoundNoSpreadVoteActive | 2=GetAttribute
upvalue[1] = <userdata>
upvalue[2] = <function>
upvalue[3] = <function>

============================================================
CLOSURE 20 | match=nospread | name=
============================================================
source==Players.ink_lov2.PlayerScripts.cf | line=4 | what=Lua
constants: 1=Team | 2=GetAttribute | 3=IsDead | 4=0 | 5=Health | 6=Spectator | 7=DoubleTapIsCharging | 8=RagebotWantsAutoStop | 9=CurrentRagebotTargetSlot | 10=GetEquippedItem | 11=Id | 12=Knife | 13=Zeus | 14=Knifebot | 15=InfAmmo | 16=Ammo | 17=os | 18=clock | 20=RapidFire | 21=0.04 | 22=0.4 | 23=5.5 | 24=3.3 | 25=4.7 | 26=Vector3 | 27=new | 29=1 | 30=1.5 | 31=Parent | 32=100 | 33=Position | 34=Dot | 36=CFrame | 37=ToOrientation | 38=Yaw | 39=Pitch | 40=GetResolvedEnemyYaw | 41=Twist | 42=GetResolvedEnemyPitch | 43=EvaluateWorldTransforms | 44=Torso | 45=FindFirstChild | 47=X | 48=3 | 49=Y | 50=Z | 51=Angles | 53=LookVector | 54=Unit | 56=Magnitude | 57=TestKnifeHit | 58=0.2 | 59=0.45 | 60=math | 61=clamp | 63=asin | 65=-1.55 | 66=1.55 | 67=atan2 | 69=SilentAim | 70=FakeDuck | 71=FakeDuckActive | 72=IsActionDown | 73=Jump | 74=SyncActiveCombatConfig | 75=Ragebot | 76=Weapons | 77=Type | 78=Grenade | 79=Category | 80=Melee | 81=ClipSize | 82=10 | 83=HasScope | 84=AutoScope | 85=GetEffectiveVelocity | 86=sqrt | 88=Walk | 89=0.25 | 90=FireRate | 91=0.1 | 92=AutoStopOptions | 93=300 | 94=0.035 | 95=0.075 | 96=AutoStop | 97=Early | 98=0.02 | 99=0.34 | 100=Speed | 101=15.962 | 102=1.8 | 103=max | 105=Inaccuracy | 106=Duck | 107=0.002 | 108=Stand | 109=0.003 | 110=NoSpread | 111=GetInaccuracy | 112=GetSpread | 113=GetBulletMuzzleOrigin | 114=Deagle | 115=GetTarget | 116=target | 117=col | 118=slot | 119=partName | 120=partIndex | 121=resolvedYaw | 122=damage | 123=hitchance | 124=isSafepoint | 125=isWallbang | 126=LastRageTarget | 127=Hitchance | 128=FullStop | 129=IfAir | 130=LastRagebotSlotId | 131=520 | 132=0.15 | 133=0.65 | 134=MoveBetweenShoots | 135=0.8 | 136=Distance | 137=0.5 | 138=0.05 | 139=0.12
upvalue[1] = <userdata>
upvalue[2] = false
upvalue[3] = 1
upvalue[4] = table{Pitch=<table>, Crouching=<table>, IsMainMenuOpen=<function>, SetButterfly=<function>, Twist=<table>, GlowEnabled=true, LocalYaw=-2.412240071296704, IsDeathCamActive=false, PredictiveLead=0, OnLocalLanded=<function>, OnLocalInventorySynced=<function>, LocalInventory=<table>, ResetAntiAimOverrides=<function>, LocalDuckAmount=0, AnimCode=<table>, ExtendedAngles=<table>, MainMenuApi=<table>, ServerSimTimeOffset=-5771.552623351398}
upvalue[5] = table{FakeDuckRollback=false, SetButterfly=<function>, RequestReload=<function>, CalculateFreestanding=<function>, GetResolverMode=<function>, ResolverMissLimit=1, ToggleScope=<function>, LastRagebotSlotId=241, GetRagebotTarget=<function>, GetBacktrackEnabled=<function>, LastSentPitch=-1.5584278517807635, BodyYawLeftLimit=12, ChokedAnimDuration=0, SetBodyYawLeftLimit=<function>, SafePointTargetMode=Force, GetEffectiveVelocity=<function>, PeekAssist=true, AutoStopOptions=<table>}
upvalue[6] = table{SetItem=<function>, PredictedEquipTime=0, GetEquippedItem=<function>, _equippedListeners=<table>, EquipSlot=<function>, AddEquippedListener=<function>, Deserialize=<function>, Serialize=<function>, GetEquippedSlot=<function>, State=<table>, OnSlotChanged=<function>, _slotListeners=<table>, AddSlotListener=<function>, NotifySlotChanged=<function>, Unequip=<function>, PredictedEquippedSlot=0, GetItem=<function>}
upvalue[7] = table{AlwaysResolve=false, NoSpread=false, FriendlyFire=false, RapidFire=false, X2Bhop=false, InfAmmo=false, InfWallbang=false, UnhitableHitboxes=false}
upvalue[8] = 0
upvalue[9] = 0
upvalue[10] = false
upvalue[11] = 841.3197631835938
upvalue[12] = -334.1223449707031
upvalue[13] = -753.4342041015625
upvalue[14] = table{1=<userdata>, 4=<userdata>, 5=<userdata>, 9=<userdata>, 10=<userdata>, 11=<userdata>, 12=<userdata>, 13=<userdata>, 16=<userdata>, 166=<userdata>, 249=<userdata>, 246=<userdata>, 21=<userdata>, 20=<userdata>, 26=<userdata>, 19=<userdata>, 24=<userdata>, 248=<userdata>}
upvalue[15] = <userdata>
upvalue[16] = <function>
upvalue[17] = <function>
upvalue[18] = table{Collide=<userdata>, Collide=<userdata>, Collide=<userdata>, Collide=<userdata>, Collide=<userdata>, Collide=<userdata>, Collide=<userdata>, Collide=<userdata>, Collide=<userdata>, Collide=<userdata>, Collide=<userdata>, Collide=<userdata>, Collide=<userdata>, Collide=<userdata>, Collide=<userdata>}
upvalue[19] = table{Collide=<table>, Collide=<table>, Collide=<table>, Collide=<table>, Collide=<table>, Collide=<table>, Collide=<table>, Collide=<table>, Collide=<table>, Collide=<table>, Collide=<table>, Collide=<table>, Collide=<table>, Collide=<table>, Collide=<table>}
upvalue[20] = table{Collide=<vector>, Collide=<vector>, Collide=<vector>, Collide=<vector>, Collide=<vector>, Collide=<vector>, Collide=<vector>, Collide=<vector>, Collide=<vector>, Collide=<vector>, Collide=<vector>, Collide=<vector>, Collide=<vector>, Collide=<vector>, Collide=<vector>}
upvalue[21] = table{SetResolverMode=<function>, OverrideHitchance=<function>, GetNextShotId=<function>, IsSafePointPreferred=<function>, OverrideSafePointHitparts=<function>, IsRagebotActive=<function>, IsProtected=<function>, OverrideMultipointScale=<function>, GetResolverMode=<function>, GetOverrideAutowall=<function>, GetResolverState=<function>, OverrideHitboxHitchance=<function>, IsSafePointForced=<function>, GetOverrideAwall=<function>, GetEffectiveHitchance=<function>, OverrideHitboxMultipoint=<function>, ResetAllPlist=<function>, GetPlist=<function>}
upvalue[22] = <userdata>
upvalue[23] = <userdata>
upvalue[24] = <userdata>
upvalue[25] = <userdata>
upvalue[26] = <userdata>
upvalue[27] = table{}
upvalue[28] = table{IntersectRayOBB=<function>, HITBOX_LEFT_ARM=5, TestBulletHit=<function>, HITBOX_LEFT_LEG=7, TestKnifeHit=<function>, HITBOX_TORSO=2, HITBOX_UPPER_TORSO=2, HITBOX_RIGHT_LEG=6, EvaluateR6Transforms=<function>, HITBOX_LOWER_TORSO=3, HITBOX_RIGHT_ARM=4, DistanceSqPointOBB=<function>, HITBOX_HEAD=1}
upvalue[29] = <function>
upvalue[30] = -2.412240071296704
upvalue[31] = -0.47195999282598583
upvalue[32] = 1.5533430342749532
upvalue[33] = true
upvalue[34] = false
upvalue[35] = table{VirtualState=<table>, MoveLeft=<userdata>, PrimaryAttack=<userdata>, SetVirtualAction=<function>, SlotKeys=<table>, Inspect=<userdata>, MoveBackward=<userdata>, Crouch=<userdata>, SecondaryAttack=<userdata>, SetBinding=<function>, Reload=<userdata>, IsActionDown=<function>, SetSlotKey=<function>, KeyToSlot=<table>, MoveForward=<userdata>, Jump=<userdata>, Buymenu=<userdata>, MoveRight=<userdata>}
upvalue[36] = 0

============================================================
CLOSURE 21 | match=nospread | name=YI
============================================================
source==Players.ink_lov2.PlayerScripts.cf | line=4 | what=Lua
constants: 1=State | 2=GetAttribute | 3=Preparation | 4=MatchEnded | 5=DoubleTapIsCharging | 6=GetEquippedItem | 7=Id | 8=SyncActiveCombatConfig | 9=os | 10=clock | 12=Weapons | 13=Category | 14=Grenade | 15=HE | 16=Molotov | 17=0.25 | 18=FireRate | 19=RapidFire | 20=0.1 | 21=C4 | 22=CanPlant | 23=InPlantZone | 24=SendWeaponAction | 25=C4Plant | 26=PlayAnim | 27=GrenadeThrow | 28=InfAmmo | 29=StopLayer | 30=UnchokeFakeLag | 31=GetEquippedSlot | 32=GetItem | 33=SetItem | 34=0 | 35=table | 36=remove | 38=4 | 39=6 | 40=3 | 41=Knife | 42=Zeus | 43=EquipSlot | 44=Hold | 45=Equip | 46=DeployTime | 47=0.65 | 48=0.45 | 49=math | 50=max | 52=task | 53=delay | 55=0.18 | 56=0.38 | 57=ClipSize | 58=Ammo | 59=Reserve | 60=1 | 61=Slot | 62=NotifySlotChanged | 63=PeekAssist | 64=PeekAssistActive | 65=PeekAssistOrigin | 66=PeekAssistRetreatMode | 67=On shot | 68=PeekAssistIsRetreating | 69=UpdatePeekMarker | 70=2 | 71=Butterfly | 72=ButterflyAttack2 | 73=ButterflyAttack | 74=Karambit | 75=KarambitAttack2 | 76=KarambitAttack | 77=KnifeAttack2 | 78=KnifeAttack | 79=3.3 | 80=4.7 | 81=Vector3 | 82=new | 84=cos | 86=sin | 88=HITBOX_UPPER_TORSO | 89=6.5 | 90=Parent | 91=IsDead | 92=Health | 93=Position | 94=Dot | 96=CFrame | 97=ToOrientation | 98=Yaw | 99=Pitch | 100=GetResolvedEnemyYaw | 101=Twist | 102=GetResolvedEnemyPitch | 103=EvaluateWorldTransforms | 105=X | 106=Y | 107=Z | 108=Angles | 110=TestKnifeHit | 111=5.5 | 112=LookVector | 113=Unit | 114=Magnitude | 115=FriendlyFire | 116=PredictMeleeHit | 117=65536 | 118=Swing | 119=0.8 | 120=Instance | 121=stabwall | 122=0.9 | 123=CreateKnifeCut | 124=Normal | 125=Material | 126=BasePart | 127=IsA | 128=Color | 129=zeusshoot | 130=FakeDuck | 131=FakeDuckActive | 132=IsActionDown | 133=Jump | 134=GetBulletMuzzleOrigin | 135=13 | 136=100 | 137=0.01 | 138=0.4 | 139=0.2 | 140=CreateTaserZap | 141=defer | 143=Sounds | 144=Shoot | 145=Type | 146=Melee | 147=GetEffectiveVelocity | 148=sqrt | 150=0.34 | 151=Speed | 152=15.962 | 153=1.8 | 154=Inaccuracy | 155=Duck | 156=0.002 | 157=Stand | 158=0.003 | 159=Walk | 160=GetInaccuracy | 161=NoSpread | 162=GetSpread | 163=Deagle | 164=Ragebot | 165=LastRageTarget | 166=0.016 | 167=target | 168=slot | 169=partName | 170=partIndex | 171=resolvedYaw | 172=damage | 173=hitchance | 174=GetTarget | 175=_ | 176=LastRagebotSlotId | 177=CurrentRagebotTargetSlot | 178=clamp | 180=asin | 182=-1.55 | 183=1.55 | 184=atan2 | 186=SilentAim | 187=Name | 188=FindFirstChild | 189=GetNextShotId | 190=id | 191=tick | 192=player | 193=hitbox | 194=hitbox_id | 195=resolved_yaw | 196=resolved_yaw_offset | 197=eye_yaw | 198=point | 200=Head | 201=deg | 203=3.141592653589793 | 204=6.283185307179586 | 205=TestBulletHit | 206=0.001 | 207=SpreadSeed | 208=UniformRandomStream | 209=CalculateSpreadOffset | 210=FireAimbotEvent | 211=origin | 212=direction | 213=teleported | 214=high_priority | 215=aim_fire | 216=InfWallbang | 217=TraceBulletPath | 218=Damage | 219=RangeModifier | 220=PenetrationPower | 221=maxReach | 222=EvaluateAndPredictGunShot | 223=5 | 224=walls | 225=entryPos | 226=0.3 | 227=CreateBulletHole | 228=exitPos | 229=0.5 | 230=1.5 | 231=0.15 | 232=CreateTracer | 233=ServerVisualizers | 234=ShowClientShot | 235=ShouldUnscopeAfterShot
upvalue[1] = <userdata>
upvalue[2] = table{FakeDuckRollback=false, SetButterfly=<function>, RequestReload=<function>, CalculateFreestanding=<function>, GetResolverMode=<function>, ResolverMissLimit=1, ToggleScope=<function>, LastRagebotSlotId=241, GetRagebotTarget=<function>, GetBacktrackEnabled=<function>, LastSentPitch=-1.5584278517807635, BodyYawLeftLimit=12, ChokedAnimDuration=0, SetBodyYawLeftLimit=<function>, SafePointTargetMode=Force, GetEffectiveVelocity=<function>, PeekAssist=true, AutoStopOptions=<table>}
upvalue[3] = table{SetItem=<function>, PredictedEquipTime=0, GetEquippedItem=<function>, _equippedListeners=<table>, EquipSlot=<function>, AddEquippedListener=<function>, Deserialize=<function>, Serialize=<function>, GetEquippedSlot=<function>, State=<table>, OnSlotChanged=<function>, _slotListeners=<table>, AddSlotListener=<function>, NotifySlotChanged=<function>, Unequip=<function>, PredictedEquippedSlot=0, GetItem=<function>}
upvalue[4] = 0
upvalue[5] = false
upvalue[6] = 0
upvalue[7] = table{}
upvalue[8] = table{AlwaysResolve=false, NoSpread=false, FriendlyFire=false, RapidFire=false, X2Bhop=false, InfAmmo=false, InfWallbang=false, UnhitableHitboxes=false}
upvalue[9] = 0
upvalue[10] = <function>
upvalue[11] = 0
upvalue[12] = <userdata>
upvalue[13] = table{}
upvalue[14] = 44864
upvalue[15] = -2.412240071296704
upvalue[16] = -0.47195999282598583
upvalue[17] = table{CurrentPitch=-1.55334303, ButterflyArmPosOffset=<vector>, DragPos=-1.55334303, RollAngle=-15, SetLayerSpeed=<function>, PlayAnim=<function>, Time=783.4263143308926, WeaponMotorDefaults=<table>, WeaponMotors=<table>, SetButterflyTransforms=<function>, BaseC0=<table>, SetTimePosition=<function>, TurnStepProgress=0, LocoState=<table>, Destroy=<function>, IsLocalPlayer=true, Update=<function>, EvaluateWorldTransforms=<function>}
upvalue[18] = table{Deagle=DeagleShoot, Scout=ScoutShoot, G3SG1=G3SG1Shoot, AWP=AWPShoot, C4=C4Plant, R8=R8Shoot, Zeus=ZeusShoot, Knife=KnifeAttack, Molotov=MolotovThrow, HE=HEThrow, Tec9=Tec9Shoot}
upvalue[19] = <function>
upvalue[20] = -334.1223449707031
upvalue[21] = 841.3197631835938
upvalue[22] = -753.4342041015625
upvalue[23] = <function>
upvalue[24] = table{}
upvalue[25] = <userdata>
upvalue[26] = <function>
upvalue[27] = table{WEAPON_HE=4, GetEnumById=<function>, WEAPON_C4=7, WEAPON_R8=11, WEAPON_TEC9=9, WEAPON_KNIFE=1, WEAPON_G3SG1=8, WEAPON_ZEUS=6, GetByEnum=<function>, IdToEnum=<table>, GetEquipment=<function>, GetGrip=<function>, GetShopCatalog=<function>, WEAPON_DEAGLE=2, GetEquipMode=<function>, HasScope=<function>, EnumToId=<table>, WEAPON_AWP=10}
upvalue[28] = <function>
upvalue[29] = false
upvalue[30] = 0
upvalue[31] = <function>
upvalue[32] = 0
upvalue[33] = 0
upvalue[34] = false
upvalue[35] = table{IntersectRayOBB=<function>, HITBOX_LEFT_ARM=5, TestBulletHit=<function>, HITBOX_LEFT_LEG=7, TestKnifeHit=<function>, HITBOX_TORSO=2, HITBOX_UPPER_TORSO=2, HITBOX_RIGHT_LEG=6, EvaluateR6Transforms=<function>, HITBOX_LOWER_TORSO=3, HITBOX_RIGHT_ARM=4, DistanceSqPointOBB=<function>, HITBOX_HEAD=1}
upvalue[36] = table{1=<userdata>, 4=<userdata>, 5=<userdata>, 9=<userdata>, 10=<userdata>, 11=<userdata>, 12=<userdata>, 13=<userdata>, 16=<userdata>, 166=<userdata>, 249=<userdata>, 246=<userdata>, 21=<userdata>, 20=<userdata>, 26=<userdata>, 19=<userdata>, 24=<userdata>, 248=<userdata>}

============================================================
CLOSURE 22 | match=nospread | name=
============================================================
source== | line=844 | what=Lua
constants: 1=On | 2=custombhop | 3=customspeed | 4=customjump | 5=infjump | 6=autostop | 7=forcestop | 8=nospread | 9=noclip | 10=flyvertical | 11=fallmap | 12=friendly | 13=servervis | 14=minify | 15=Floor | 16=0 | 17=XRay
upvalue[1] = true
upvalue[2] = table{BhopSpeed=90, XRay=0, NoclipSpeed=1, FlySpeed=70, Drop=90, Binds=<table>, WalkSpeed=210, AutoStopRange=350, FlyDownKey=PageDown, Floor=false, Pref=<table>, SliderBinds=<table>, AutoStopSpeed=0, On=<table>, FlyUpKey=PageUp, AutoStopPhase=idle, AutoStopAWall=true, JumpPower=50}
upvalue[3] = false
upvalue[4] = false

============================================================
CLOSURE 23 | match=nospread | name=
============================================================
source==Players.ink_lov2.PlayerScripts.cf | line=4 | what=Lua
constants: 1=1 | 2=bit32 | 3=band | 5=0 | 6=NoSpread | 7=512 | 8=FriendlyFire | 9=2 | 10=RapidFire | 11=4 | 12=UnhitableHitboxes | 13=8 | 14=AlwaysResolve | 15=16 | 16=InfWallbang | 17=32 | 18=InfAmmo | 19=64 | 20=X2Bhop | 21=SetInfWallbang | 22=EffectiveMods | 23=SetAttribute | 24=AdminRole | 25=ServerVisualizers | 26=AdminStateMask
upvalue[1] = <function>
upvalue[2] = table{AlwaysResolve=false, NoSpread=false, FriendlyFire=false, RapidFire=false, X2Bhop=false, InfAmmo=false, InfWallbang=false, UnhitableHitboxes=false}
upvalue[3] = table{}
upvalue[4] = <userdata>

============================================================
CLOSURE 24 | match=nospread | name=
============================================================
source== | line=788 | what=Lua
constants: 1=PB_NOSPREAD_API | 2=hasInfWallbangModifier
upvalue[1] = table{cleartpqueue=<function>, rconsolehide=<function>, mouse_scroll=<function>, cansignalreplicate=<function>, PB_UI_NATIVE_DRAG_CONNS=<table>, queue_on_teleport=<function>, clear_tp_queue=<function>, lz4decompress=<function>, get_script_bytecode=<function>, is_executor_thread=<function>, append_file_async=<function>, getcurrentactor=<function>, is_exploit_function=<function>, getcallingscript=<function>, getallthreads=<function>, getrenv=<function>, get_hwid=<function>, isexecutorfunction=<function>}

============================================================
CLOSURE 25 | match=nospread | name=wantClientNoSpread
============================================================
source== | line=439 | what=Lua
upvalue[1] = <function>

============================================================
CLOSURE 26 | match=nospread | name=wantNospread
============================================================
source== | line=436 | what=Lua
constants: 1=On | 2=nospread
upvalue[1] = table{BhopSpeed=90, XRay=0, NoclipSpeed=1, FlySpeed=70, Drop=90, Binds=<table>, WalkSpeed=210, AutoStopRange=350, FlyDownKey=PageDown, Floor=false, Pref=<table>, SliderBinds=<table>, AutoStopSpeed=0, On=<table>, FlyUpKey=PageUp, AutoStopPhase=idle, AutoStopAWall=true, JumpPower=50}

============================================================
CLOSURE 27 | match=nospread | name=
============================================================
source== | line=5354 | what=Lua
constants: 1=On | 2=customjump | 3=custombhop | 4=Magnitude | 5=customspeed | 6=infjump | 7=flyvertical | 8=pcall | 10=fallmap | 11=PB_FLOOR_API | 12=beginFallUnderMap | 13=off | 14=Floor | 15=disableSafetyFloor | 16=nospread | 17=PB_NOSPREAD_API | 18=resetScan | 19=update | 20=autostop | 21=installDDMoveInputHook | 22=forcestop | 23=noclip
upvalue[1] = table{BhopSpeed=90, XRay=0, NoclipSpeed=1, FlySpeed=70, Drop=90, Binds=<table>, WalkSpeed=210, AutoStopRange=350, FlyDownKey=PageDown, Floor=false, Pref=<table>, SliderBinds=<table>, AutoStopSpeed=0, On=<table>, FlyUpKey=PageUp, AutoStopPhase=idle, AutoStopAWall=true, JumpPower=50}
upvalue[2] = false
upvalue[3] = false
upvalue[4] = false
upvalue[5] = 0
upvalue[6] = true
upvalue[7] = false
upvalue[8] = <vector>
upvalue[9] = false
upvalue[10] = true
upvalue[11] = 0
upvalue[12] = false
upvalue[13] = false
upvalue[14] = 0
upvalue[15] = 0
upvalue[16] = false
upvalue[17] = false
upvalue[18] = <function>
upvalue[20] = table{cleartpqueue=<function>, rconsolehide=<function>, mouse_scroll=<function>, cansignalreplicate=<function>, PB_UI_NATIVE_DRAG_CONNS=<table>, queue_on_teleport=<function>, clear_tp_queue=<function>, lz4decompress=<function>, get_script_bytecode=<function>, is_executor_thread=<function>, append_file_async=<function>, getcurrentactor=<function>, is_exploit_function=<function>, getcallingscript=<function>, getallthreads=<function>, getrenv=<function>, get_hwid=<function>, isexecutorfunction=<function>}
upvalue[21] = off
upvalue[24] = <function>
upvalue[25] = <function>
upvalue[26] = <function>
upvalue[27] = table{getAutoStopEnemyMotionProfile=<function>, ddStepLastActiveAt=7404.285592199999, ddStepCalls=84, hardLockRoot=<function>, autoStopMotionPosition=<vector>, moveClearHumanoids=0, moveKeyUpSweepAt=0, autoStopEnemyMotionHistory=<table>, autoStopRapidLockMaxDistance=0, stopBrakeCalls=21, dpFreezeHits=0, getCharacterPartExposurePercent=<function>, autoStopLockedRapid=false, bhopStopUnwindDelta=<vector>, getKeysPressed=true, autoStopRefreshAt=7496.4390526, playerModule=false, stepTickAttempt=0}
upvalue[28] = <function>
upvalue[29] = <function>
upvalue[30] = false
upvalue[33] = 7404.2917534
upvalue[34] = <function>
upvalue[35] = <function>
upvalue[36] = <function>
upvalue[37] = <function>

============================================================
CLOSURE 28 | match=projectile | name=Build
============================================================
source==ReplicatedStorage.SharedEngine.em.bd | line=4 | what=Lua
constants: 1=HvHCombat | 2=CustomVM | 3=SetThirdpersonDistance | 5=SetCameraClipHook | 7=SetBaseFOV | 9=SetAspectRatio | 11=SetVMOffset | 13=SetScopeConfig | 15=Visuals | 16=rbxassetid://10723346959 | 17=CreateTab | 18=ESP | 19=Left | 20=CreateSection | 21=Enemy | 22=Name | 23=Who | 24=Flag | 25=ESP_Who | 26=Options | 27=Default | 28=1 | 29=Callback | 31=Team | 32=CreateDroplet | 33=FireCallbackOnSilent | 34=Font | 35=ESP_Font | 36=Items | 38=Silkscreen | 39=Config | 41=CreateDropdown | 42=Enabled | 43=ESP_Master_Enabled | 46=CreateToggle | 47=ESP Key | 48=ESP_Master_Keybind | 49=NONE | 50=Mode | 51=Always | 54=CreateKeybind | 55=SetVisible | 56=World ESP | 57=Fire | 58=ESP_World_Fire | 60=FireEnabled | 62=Fire Color | 63=ESP_World_Fire_Color | 65=FireColor | 67=CreateColorPicker | 68=Bomb | 69=ESP_World_Bomb | 71=BombEnabled | 73=Bomb Color | 74=ESP_World_Bomb_Color | 76=BombColor | 79=AddSettings | 80=Projectiles | 81=ESP_World_Grenades | 83=GrenadesEnabled | 85=Projectiles Color | 86=ESP_World_Grenades_Color | 88=GrenadesColor | 91=Camera | 92=Thirdperson | 93=Thirdperson_Master | 94=true | 96=Thirdperson Key | 97=Thirdperson_Keybind | 98=Toggle | 100=Enum | 101=KeyCode | 102=Z | 104=Field of View | 105=Camera_FOV | 106=Min | 107=50 | 108=Max | 109=120 | 110=70 | 112=CreateSlider | 113=Aspect ratio | 114=Camera_AspectRatio | 115=10 | 116=100 | 117=Step | 118=Decimals | 119=0 | 120=Suffix | 121=% | 123=No recoil | 124=VM_NoRecoil | 125=false | 127=Scope | 128=Remove Scope overlay | 129=Remove_Scope_Overlay | 131=Scope x1 scale | 132=Scope_x1_scale | 134=Scope x2 scale | 135=Scope_x2_scale | 137=RegisterSection | 138=Preview | 139=Right | 140=Height | 141=270 | 142=ESP_Layout | 144=CreateEspPreview | 145=EspPreview | 146=OnSelect | 147=Viewmodel | 148=Offset X | 149=VM_Offset_X | 150=-3 | 151=3 | 152=0.05 | 153=2 | 155=Offset Y | 156=VM_Offset_Y | 158=Offset Z | 159=VM_Offset_Z | 161=Roll X | 162=VM_Roll_X | 163=-180 | 164=180 | 165=Â° | 167=Roll Y | 168=VM_Roll_Y | 170=Roll Z | 171=VM_Roll_Z | 173=No viewmodel bob | 174=VM_NoBob | 176=Custom Arms | 177=VM_CustomArms | 179=Arms Color | 180=VM_CustomArms_Color | 182=Custom Weapon | 183=VM_CustomWeapon | 185=Weapon Color | 186=VM_CustomWeapon_Color | 188=Effects | 189=Bullet Tracers | 190=Vis_BulletTracers | 194=Color | 195=Vis_TracerColor | 198=Hitmarkers | 199=Vis_Hitmarker | 202=Vis_HitColor | 205=Hit Lifetime | 206=Vis_HitLife | 207=0.2 | 208=s | 211=Hit Ghost | 212=Vis_HitGhost | 215=Vis_HitGhostColor | 219=Hit effect | 220=Vis_HitEffect | 221=None | 223=orbs | 224=lines | 225=glass | 226=slash1 | 227=slash2 | 229=Vis_HitEffectColor | 232=Damage indicator | 233=Vis_DamageIndicator | 236=Vis_DamageIndicatorColor | 239=Healthshoot | 240=Vis_Healthshoot | 243=Vis_HealthshootColor | 247=GetSoundNames | 248=Hitsound | 249=Skeet | 250=SetHitsoundConfig | 251=Killsound | 252=Neverlose | 253=SetKillsoundConfig
upvalue[1] = table{SetTargetConfig=<function>, SetNameTransparency=<function>, setOOFAvatarFillTransparency=<function>, setOOFAvatarSize=<function>, SetNameType=<function>, setOOFTransparency=<function>, setNameTransparency=<function>, FontIds=<table>, setOOFNameEnabled=<function>, setNameType=<function>, setOOFNameColor=<function>, FontNames=<table>, setOOFAvatarFillColor=<function>, SetConfig=<function>, setOOFDistEnabled=<function>, setOOFEnabled=<function>, setOOFAvatarFilled=<function>, setOOFAvatarOutline=<function>}
upvalue[2] = table{SetFireColor=<function>, SetGrenadesName=<function>, SetGrenadesColor=<function>, SetGrenadesEnabled=<function>, SetBombTime=<function>, SetGrenadesIndicator=<function>, SetBombIcon=<function>, SetBombEnabled=<function>, SetGrenadesFutureTracerColor=<function>, SetBombColor=<function>, SetFont=<function>, SetFireEnabled=<function>, Config=<table>, SetGrenadesFutureTracer=<function>, SetGrenadesIcon=<function>, SetGrenadesPostTracer=<function>, SetBombName=<function>, _OnRenderStep=<function>}
upvalue[3] = <function>
upvalue[4] = <function>
upvalue[5] = table{setCloudsCover=<function>, JumpCirclesOnJump=true, RainDirection=0, setFogColor=<function>, SetAtmosOffset=<function>, SkyNames=<table>, AtmosOffset=0, setSkyOrientX=<function>, SetSkyPreset=<function>, SetJumpCirclesDuration=<function>, CloudsEnabled=true, StarsColor=<userdata>, SetContrastAmount=<function>, SkySunRotationCustom=true, OrigExposure=0.20000000298023224, ExposureConn=<userdata>, SetFogDistance=<function>, SkyEnabled=true}
upvalue[6] = table{Highlight=<function>, OnConfigListUpdated=<function>, CreateLuaTab=<function>, Constants=<table>, GlowEnabled=true, RefreshAllGlows=<function>, SpectatorsHUD=<table>, OnWeaponConfigsUpdated=<function>, RefreshElementTheme=<function>, SaveLuaFile=<function>, GetSafeBounds=<function>, _NotifSound=<userdata>, SaveConfig=<function>, Window=<table>, KeybindsHUD=<table>, LoadedConfigs=<table>, AddGlow=<function>, Elements=<table>}
upvalue[7] = table{SetThirdPersonCheck=<function>, CreateHitGhost=<function>, CreateTaserZap=<function>, PlayHitsound=<function>, ShowClientShot=<function>, ShowServerShot=<function>, SetTracerConfig=<function>, GetSoundNames=<function>, CreateHitEffect=<function>, IsClipInstance=<function>, CreateHitMarker=<function>, PlayKillsound=<function>, CreateBulletHole=<function>, CreateTracer=<function>, TriggerHealthshoot=<function>, SetDamageIndicatorConfig=<function>, GetHealthshootConfig=<function>, SetHealthshootConfig=<function>}

============================================================
CLOSURE 29 | match=weaponaction | name=
============================================================
source==Players.ink_lov2.PlayerScripts.cf | line=4 | what=Lua
constants: 1=UserInputType | 2=PrimaryAttack | 3=KeyCode | 4=Enum | 5=E | 7=IsPlanting | 8=GetAttribute | 9=SendWeaponAction | 10=C4 | 11=C4Plant | 12=StopAnim | 13=C4Hold | 14=PlayAnim | 15=IsDefusing | 16=CanDefuse | 17=Defuse
upvalue[1] = table{VirtualState=<table>, MoveLeft=<userdata>, PrimaryAttack=<userdata>, SetVirtualAction=<function>, SlotKeys=<table>, Inspect=<userdata>, MoveBackward=<userdata>, Crouch=<userdata>, SecondaryAttack=<userdata>, SetBinding=<function>, Reload=<userdata>, IsActionDown=<function>, SetSlotKey=<function>, KeyToSlot=<table>, MoveForward=<userdata>, Jump=<userdata>, Buymenu=<userdata>, MoveRight=<userdata>}
upvalue[2] = <userdata>
upvalue[3] = table{}
upvalue[4] = 44864
upvalue[5] = -2.412240071296704
upvalue[6] = -0.47195999282598583
upvalue[7] = table{CurrentPitch=-1.55334303, ButterflyArmPosOffset=<vector>, DragPos=-1.55334303, RollAngle=-15, SetLayerSpeed=<function>, PlayAnim=<function>, Time=783.4263143308926, WeaponMotorDefaults=<table>, WeaponMotors=<table>, SetButterflyTransforms=<function>, BaseC0=<table>, SetTimePosition=<function>, TurnStepProgress=0, LocoState=<table>, Destroy=<function>, IsLocalPlayer=true, Update=<function>, EvaluateWorldTransforms=<function>}

============================================================
CLOSURE 30 | match=nospread | name=
============================================================
source==ReplicatedStorage.SharedEngine.ff | line=4 | what=Lua
constants: 1=GetHvHCombat | 2=Manuals | 3=ManualIndicators | 4=IsDead | 5=ActiveManual | 6=1 | 7=ManualIndicatorsScale | 8=math | 9=round | 11=80 | 12=ManualIndicatorsOffset | 13=abs | 15=Left | 16=UDim2 | 17=fromOffset | 19=Size | 20=new | 22=0.5 | 23=Position | 24=Visible | 25=Right | 26=GetEquippedItem | 27=Id | 28= | 29=Weapons | 30=GetEffectiveVelocity | 31=sqrt | 33=HasScope | 34=GetThirdpersonDistance | 35=0.01 | 36=GetScopeConfig | 37=GetScopeLevel | 38=workspace | 40=CurrentCamera | 41=IsActionDown | 42=Walk | 43=IsNoSpread | 44=GetInaccuracy | 45=GetAccuracyPenalty | 46=IsCrouching | 47=Inaccuracy | 48=Stand | 49=0.003 | 50=AltFunction | 51=Zoom | 52=Second | 53=First | 54=25 | 55=max | 57=320 | 58=0 | 59=rad | 61=tan | 63=100 | 64=clamp | 66=10 | 67=min | 69=0.9 | 70=-0.09999999999999998 | 71=fromScale | 73=0.7 | 74=GroupTransparency | 75=5 | 76=0.15 | 77=-0.15 | 78=ShowWithSniper | 79=ShowInThirdperson | 80=Type | 81=Melee | 82=Gap | 83=Length | 84=ImageId | 85=ImageSize | 86=Style | 87=Static | 88=1.8 | 89=GetSpread | 90=ViewportSize | 91=Y | 92=FieldOfView | 93=4 | 94=CrosshairMinDistance | 95=0.25
upvalue[1] = table{GetBaseFOV=<function>, GetEquippedItem=<function>, IsDead=<function>, GetThirdpersonDistance=<function>, GetScopeLevel=<function>, GetScopeConfig=<function>, IsCrouching=<function>, GetHvHCombat=<function>, IsNoSpread=<function>, GetEffectiveVelocity=<function>, GetAccuracyPenalty=<function>}
upvalue[3] = -1
upvalue[4] = -1
upvalue[5] = <userdata>
upvalue[6] = <userdata>
upvalue[7] = false
upvalue[8] = <userdata>
upvalue[9] = <userdata>
upvalue[10] = table{}
upvalue[11] = Scout
upvalue[12] = 87.84768100148769
upvalue[13] = 1
upvalue[14] = table{WEAPON_HE=4, GetEnumById=<function>, WEAPON_C4=7, WEAPON_R8=11, WEAPON_TEC9=9, WEAPON_KNIFE=1, WEAPON_G3SG1=8, WEAPON_ZEUS=6, GetByEnum=<function>, IdToEnum=<table>, GetEquipment=<function>, GetGrip=<function>, GetShopCatalog=<function>, WEAPON_DEAGLE=2, GetEquipMode=<function>, HasScope=<function>, EnumToId=<table>, WEAPON_AWP=10}
upvalue[15] = table{VirtualState=<table>, MoveLeft=<userdata>, PrimaryAttack=<userdata>, SetVirtualAction=<function>, SlotKeys=<table>, Inspect=<userdata>, MoveBackward=<userdata>, Crouch=<userdata>, SecondaryAttack=<userdata>, SetBinding=<function>, Reload=<userdata>, IsActionDown=<function>, SetSlotKey=<function>, KeyToSlot=<table>, MoveForward=<userdata>, Jump=<userdata>, Buymenu=<userdata>, MoveRight=<userdata>}
upvalue[16] = <userdata>
upvalue[17] = <userdata>
upvalue[18] = <userdata>
upvalue[19] = <userdata>
upvalue[20] = <userdata>
upvalue[21] = table{DotEnabled=false, ColorR=255, OutlineTransparency=0, OutlineColorG=0, ShowWithSniper=false, ColorB=255, ColorG=255, ImageColorR=255, OutlineColorR=0, Length=4, ImageColorB=255, ImageSize=32, ImagePixelated=false, ImageRotation=0, ImageTransparency=0, Gap=1, OutlineColorB=0, Thickness=2}
upvalue[22] = <userdata>
upvalue[23] = <userdata>
upvalue[24] = <userdata>
upvalue[25] = <userdata>
upvalue[26] = <userdata>

============================================================
CLOSURE 31 | match=inaccuracy | name=hP
============================================================
source==Players.ink_lov2.PlayerScripts.cf | line=4 | what=Lua
constants: 1=State | 2=GetAttribute | 3=Preparation | 4=MatchEnded | 5=os | 6=clock | 8=GetEquippedItem | 9=Id | 10=Weapons | 11=FireRate | 12=1.25 | 13=AltFunction | 14=DelayBetweenSwitch | 15=0.225 | 16=0 | 17=0.03 | 18=3 | 19=1 | 20=StopLayer | 21=scope | 22=Vector3 | 23=new | 25=0.9 | 26=Inaccuracy | 27=Duck | 28=Stand | 29=SendWeaponAction
upvalue[1] = <userdata>
upvalue[2] = 0
upvalue[3] = false
upvalue[4] = 0
upvalue[5] = table{SetItem=<function>, PredictedEquipTime=0, GetEquippedItem=<function>, _equippedListeners=<table>, EquipSlot=<function>, AddEquippedListener=<function>, Deserialize=<function>, Serialize=<function>, GetEquippedSlot=<function>, State=<table>, OnSlotChanged=<function>, _slotListeners=<table>, AddSlotListener=<function>, NotifySlotChanged=<function>, Unequip=<function>, PredictedEquippedSlot=0, GetItem=<function>}
upvalue[6] = <function>
upvalue[7] = table{WEAPON_HE=4, GetEnumById=<function>, WEAPON_C4=7, WEAPON_R8=11, WEAPON_TEC9=9, WEAPON_KNIFE=1, WEAPON_G3SG1=8, WEAPON_ZEUS=6, GetByEnum=<function>, IdToEnum=<table>, GetEquipment=<function>, GetGrip=<function>, GetShopCatalog=<function>, WEAPON_DEAGLE=2, GetEquipMode=<function>, HasScope=<function>, EnumToId=<table>, WEAPON_AWP=10}
upvalue[8] = 0
upvalue[9] = 7397.551688899999
upvalue[10] = 0
upvalue[11] = 0
upvalue[12] = false
upvalue[13] = 0
upvalue[14] = table{CurrentPitch=-1.55334303, ButterflyArmPosOffset=<vector>, DragPos=-1.55334303, RollAngle=-15, SetLayerSpeed=<function>, PlayAnim=<function>, Time=783.4263143308926, WeaponMotorDefaults=<table>, WeaponMotors=<table>, SetButterflyTransforms=<function>, BaseC0=<table>, SetTimePosition=<function>, TurnStepProgress=0, LocoState=<table>, Destroy=<function>, IsLocalPlayer=true, Update=<function>, EvaluateWorldTransforms=<function>}
upvalue[15] = <function>
upvalue[16] = <userdata>
upvalue[17] = -334.1223449707031
upvalue[18] = 841.3197631835938
upvalue[19] = -753.4342041015625
upvalue[20] = false
upvalue[21] = 0.040246665477752686
upvalue[22] = table{}
upvalue[23] = 44864
upvalue[24] = -2.412240071296704
upvalue[25] = -0.47195999282598583

============================================================
CLOSURE 32 | match=nospread | name=isAdminModifiersTable
============================================================
source== | line=479 | what=Lua
constants: 1=typeof | 3=table | 4=NoSpread | 5=rawget | 7=boolean | 8=RapidFire | 9=UnhitableHitboxes | 10=AlwaysResolve | 11=InfWallbang | 12=InfAmmo | 13=X2Bhop

============================================================
CLOSURE 33 | match=nospread | name=
============================================================
source== | line=5958 | what=Lua
constants: 1=pcall | 3=pairs | 5=On | 6=Floor | 7=Vector3 | 8=zero | 10=bhopStopUnwindDelta | 11=bhopStopUnwindSteps | 12=nospread | 13=PB_NOSPREAD_API | 14=release | 15=autostop | 16=forcestop | 17=idle | 18=AutoStopPhase | 19=update | 20=PB_SESSION | 21=1 | 22=PB_AERO_UI | 23=bubbleLoopsStopped | 28=XRay | 29=ipairs | 31=PB_UI_DRAG_CONN | 32=PB_UI_DRAG_END_CONN | 33=PB_UI_DRAG_MOVE_CONN | 34=PB_BUBBLE_MOVE_CONN | 35=PB_BUBBLE_END_CONN | 36=PB_GUI
upvalue[1] = <function>
upvalue[2] = table{BhopSpeed=90, XRay=0, NoclipSpeed=1, FlySpeed=70, Drop=90, Binds=<table>, WalkSpeed=210, AutoStopRange=350, FlyDownKey=PageDown, Floor=false, Pref=<table>, SliderBinds=<table>, AutoStopSpeed=0, On=<table>, FlyUpKey=PageUp, AutoStopPhase=idle, AutoStopAWall=true, JumpPower=50}
upvalue[3] = false
upvalue[4] = false
upvalue[5] = false
upvalue[6] = 0
upvalue[7] = <vector>
upvalue[8] = table{getAutoStopEnemyMotionProfile=<function>, ddStepLastActiveAt=7404.285592199999, ddStepCalls=84, hardLockRoot=<function>, autoStopMotionPosition=<vector>, moveClearHumanoids=0, moveKeyUpSweepAt=0, autoStopEnemyMotionHistory=<table>, autoStopRapidLockMaxDistance=0, stopBrakeCalls=21, dpFreezeHits=0, getCharacterPartExposurePercent=<function>, autoStopLockedRapid=false, bhopStopUnwindDelta=<vector>, getKeysPressed=true, autoStopRefreshAt=7496.4390526, playerModule=false, stepTickAttempt=0}
upvalue[9] = false
upvalue[10] = table{cleartpqueue=<function>, rconsolehide=<function>, mouse_scroll=<function>, cansignalreplicate=<function>, PB_UI_NATIVE_DRAG_CONNS=<table>, queue_on_teleport=<function>, clear_tp_queue=<function>, lz4decompress=<function>, get_script_bytecode=<function>, is_executor_thread=<function>, append_file_async=<function>, getcurrentactor=<function>, is_exploit_function=<function>, getcallingscript=<function>, getallthreads=<function>, getrenv=<function>, get_hwid=<function>, isexecutorfunction=<function>}
upvalue[11] = false
upvalue[12] = 0
upvalue[13] = false
upvalue[14] = 7404.2156349
upvalue[15] = 0
upvalue[16] = 0
upvalue[17] = 7404.2917534
upvalue[18] = false
upvalue[19] = <function>
upvalue[20] = <function>
upvalue[21] = <function>
upvalue[22] = 1
upvalue[23] = table{1=<userdata>, 2=<userdata>, 3=<userdata>, 4=<userdata>, 5=<userdata>, 6=<userdata>, 7=<userdata>, 8=<userdata>, 9=<userdata>, 10=<userdata>, 11=<userdata>, 12=<userdata>, 13=<userdata>, 14=<userdata>, 15=<userdata>, 16=<userdata>, 17=<userdata>, 18=<userdata>}
upvalue[24] = <userdata>
upvalue[25] = true
upvalue[26] = <userdata>
upvalue[27] = <userdata>
upvalue[28] = <userdata>
upvalue[29] = <function>
upvalue[31] = <userdata>
upvalue[32] = <userdata>

============================================================
CLOSURE 34 | match=weaponaction | name=
============================================================
source==Players.ink_lov2.PlayerScripts.cf | line=4 | what=Lua
constants: 1=GetFocusedTextBox | 2=KeyCode | 3=Enum | 4=F8 | 6=LeftControl | 8=IsKeyDown | 9=RightControl | 11=LeftShift | 13=RightShift | 15=M | 17=ToggleTeamSelect | 18=Team | 19=GetAttribute | 20=Name | 21= | 22=Health | 23=IsDead | 24=Spectator | 25=UserInputType | 26=PrimaryAttack | 27=SecondaryAttack | 28=MouseBehavior | 29=LockCenter | 31=MouseIconEnabled | 32=DoubleTapIsCharging | 33=Jump | 34=Reload | 35=Inspect | 36=TriggerInspect | 37=E | 39=string | 40=upper | 42=find | 44=CT | 45=COUNTER | 46=TERROR | 47=T | 48=GetEquippedItem | 49=Id | 50=C4 | 51=CanPlant | 52=InPlantZone | 53=SendWeaponAction | 54=C4Plant | 55=PlayAnim | 56=workspace | 58=Characters | 59=FindFirstChild | 60=PlantedBomb | 61=BombPlanted | 62=Parent | 63=PlantedBombPos | 64=PrimaryPart | 65=Position | 66=Vector3 | 67=new | 69=Magnitude | 70=CanDefuse | 71=IsDefusing | 72=Defuse | 73=HoveredDropId | 74=ex | 75=WeaponDropSwap | 76=FireServer
upvalue[1] = <userdata>
upvalue[2] = <function>
upvalue[3] = table{Pitch=<table>, Crouching=<table>, IsMainMenuOpen=<function>, SetButterfly=<function>, Twist=<table>, GlowEnabled=true, LocalYaw=-2.412240071296704, IsDeathCamActive=false, PredictiveLead=0, OnLocalLanded=<function>, OnLocalInventorySynced=<function>, LocalInventory=<table>, ResetAntiAimOverrides=<function>, LocalDuckAmount=0, AnimCode=<table>, ExtendedAngles=<table>, MainMenuApi=<table>, ServerSimTimeOffset=-5771.552623351398}
upvalue[4] = <function>
upvalue[5] = <function>
upvalue[6] = <userdata>
upvalue[7] = false
upvalue[8] = 1
upvalue[9] = table{VirtualState=<table>, MoveLeft=<userdata>, PrimaryAttack=<userdata>, SetVirtualAction=<function>, SlotKeys=<table>, Inspect=<userdata>, MoveBackward=<userdata>, Crouch=<userdata>, SecondaryAttack=<userdata>, SetBinding=<function>, Reload=<userdata>, IsActionDown=<function>, SetSlotKey=<function>, KeyToSlot=<table>, MoveForward=<userdata>, Jump=<userdata>, Buymenu=<userdata>, MoveRight=<userdata>}
upvalue[10] = true
upvalue[11] = table{FakeDuckRollback=false, SetButterfly=<function>, RequestReload=<function>, CalculateFreestanding=<function>, GetResolverMode=<function>, ResolverMissLimit=1, ToggleScope=<function>, LastRagebotSlotId=241, GetRagebotTarget=<function>, GetBacktrackEnabled=<function>, LastSentPitch=-1.5584278517807635, BodyYawLeftLimit=12, ChokedAnimDuration=0, SetBodyYawLeftLimit=<function>, SafePointTargetMode=Force, GetEffectiveVelocity=<function>, PeekAssist=true, AutoStopOptions=<table>}
upvalue[12] = false
upvalue[13] = table{Enum.KeyCode.Two=2, Enum.KeyCode.Eight=8, Enum.KeyCode.Three=3, Enum.KeyCode.Five=5, Enum.KeyCode.Four=4, Enum.KeyCode.One=1, Enum.KeyCode.Seven=7, Enum.KeyCode.Nine=9, Enum.KeyCode.Six=6}
upvalue[14] = <function>
upvalue[15] = <function>
upvalue[16] = <function>
upvalue[17] = <function>
upvalue[18] = table{ApplyWeapon=<function>, SetArmsColor=<function>, SetWeaponColor=<function>, ArmsTransparency=0, LastThirdPersonState=true, ArmsEnabled=true, WeaponMaterial=ForceField, SetArmsEnabled=<function>, GetWeaponCenter=<function>, SetWeaponEffectOfHolding=<function>, SetWeaponTransparency=<function>, SetWeaponMaterial=<function>, SetArmsMaterial=<function>, SetWeaponEnabled=<function>, WeaponEnabled=true, SetArmsTransparency=<function>, ApplyArms=<function>, ArmsColor=<userdata>}
upvalue[19] = table{SetItem=<function>, PredictedEquipTime=0, GetEquippedItem=<function>, _equippedListeners=<table>, EquipSlot=<function>, AddEquippedListener=<function>, Deserialize=<function>, Serialize=<function>, GetEquippedSlot=<function>, State=<table>, OnSlotChanged=<function>, _slotListeners=<table>, AddSlotListener=<function>, NotifySlotChanged=<function>, Unequip=<function>, PredictedEquippedSlot=0, GetItem=<function>}
upvalue[20] = table{}
upvalue[21] = 44864
upvalue[22] = -2.412240071296704
upvalue[23] = -0.47195999282598583
upvalue[24] = table{CurrentPitch=-1.55334303, ButterflyArmPosOffset=<vector>, DragPos=-1.55334303, RollAngle=-15, SetLayerSpeed=<function>, PlayAnim=<function>, Time=783.4263143308926, WeaponMotorDefaults=<table>, WeaponMotors=<table>, SetButterflyTransforms=<function>, BaseC0=<table>, SetTimePosition=<function>, TurnStepProgress=0, LocoState=<table>, Destroy=<function>, IsLocalPlayer=true, Update=<function>, EvaluateWorldTransforms=<function>}
upvalue[25] = <userdata>
upvalue[26] = -334.1223449707031
upvalue[27] = 841.3197631835938
upvalue[28] = -753.4342041015625
upvalue[29] = <userdata>

============================================================
CLOSURE 35 | match=nospread | name=getServerNoSpreadState
============================================================
source== | line=614 | what=Lua
constants: 1=GameStats | 2=FindFirstChild | 3=workspace | 5=game | 7=pcall | 9=typeof | 11=number | 12=1 | 13=bit32 | 14=band
upvalue[1] = <userdata>

============================================================
CLOSURE 36 | match=nospread | name=
============================================================
source== | line=5821 | what=Lua
constants: 1=PB_SESSION | 2=pcall | 4=PB_FLOOR_API | 5=updateFallUnderMap | 6=On | 7=autostop | 8=forcestop | 9=installDDMoveInputHook | 10=PB_NOSPREAD_API | 11=update | 12=AdminNoclip | 13=GetAttribute | 14=updateFloor | 15=4 | 16=os | 17=clock | 19=0.05 | 20=1 | 21=XRay | 22=3
upvalue[1] = 1
upvalue[2] = table{cleartpqueue=<function>, rconsolehide=<function>, mouse_scroll=<function>, cansignalreplicate=<function>, PB_UI_NATIVE_DRAG_CONNS=<table>, queue_on_teleport=<function>, clear_tp_queue=<function>, lz4decompress=<function>, get_script_bytecode=<function>, is_executor_thread=<function>, append_file_async=<function>, getcurrentactor=<function>, is_exploit_function=<function>, getcallingscript=<function>, getallthreads=<function>, getrenv=<function>, get_hwid=<function>, isexecutorfunction=<function>}
upvalue[3] = <function>
upvalue[4] = <function>
upvalue[5] = <function>
upvalue[6] = table{BhopSpeed=90, XRay=0, NoclipSpeed=1, FlySpeed=70, Drop=90, Binds=<table>, WalkSpeed=210, AutoStopRange=350, FlyDownKey=PageDown, Floor=false, Pref=<table>, SliderBinds=<table>, AutoStopSpeed=0, On=<table>, FlyUpKey=PageUp, AutoStopPhase=idle, AutoStopAWall=true, JumpPower=50}
upvalue[7] = table{getAutoStopEnemyMotionProfile=<function>, ddStepLastActiveAt=7404.285592199999, ddStepCalls=84, hardLockRoot=<function>, autoStopMotionPosition=<vector>, moveClearHumanoids=0, moveKeyUpSweepAt=0, autoStopEnemyMotionHistory=<table>, autoStopRapidLockMaxDistance=0, stopBrakeCalls=21, dpFreezeHits=0, getCharacterPartExposurePercent=<function>, autoStopLockedRapid=false, bhopStopUnwindDelta=<vector>, getKeysPressed=true, autoStopRefreshAt=7496.4390526, playerModule=false, stepTickAttempt=0}
upvalue[8] = <function>
upvalue[9] = true
upvalue[10] = <function>
upvalue[11] = true
upvalue[12] = <function>
upvalue[13] = <userdata>
upvalue[14] = <function>
upvalue[15] = <function>
upvalue[16] = <function>
upvalue[17] = <function>
upvalue[18] = <function>
upvalue[19] = <function>
upvalue[20] = false
upvalue[21] = 0
upvalue[22] = 0
upvalue[23] = <function>
upvalue[24] = <function>

============================================================
CLOSURE 37 | match=nospread | name=Y
============================================================
source==ReplicatedStorage.SharedEngine.et.dv | line=4 | what=Lua
constants: 1=ex | 2=FindFirstChild | 3=ServerListCache | 4=StringValue | 5=IsA | 6=Value | 7= | 8=JSONDecode | 9=pcall | 11=type | 13=table | 14=GetNetworkPing | 15=number | 16=1000 | 17=math | 18=round | 20=clamp | 22=GetPlayers | 23=0 | 24=workspace | 26=AllAdminMods | 27=GetAttribute | 28=1 | 29=bit32 | 30=band | 32=jobId | 33=isVip | 34=isPrivate | 35=isCurrent | 36=game | 38=JobId | 39=playerList | 40=userId | 41=name | 42=displayName | 44=tonumber | 46=Player | 47=tostring | 49=noSpread | 50=Server # | 51=string | 52=find | 54=^%[NS%] | 55=[NS]  | 56=id | 57=map | 58=ping | 59=players | 60=maxPlayers | 61=20 | 62=placeId | 63=countryCode | 64=city | 65=region | 67=de_mirage | 68=45 | 69=PlaceId | 70=DE | 71=Frankfurt | 72=EU | 73=IsVipServer
upvalue[1] = <userdata>
upvalue[2] = <userdata>
upvalue[3] = <userdata>
upvalue[4] = <userdata>
upvalue[5] = <function>
upvalue[6] = <function>
upvalue[7] = <function>
upvalue[8] = false
upvalue[9] = <function>

============================================================
CLOSURE 38 | match=spreadseed | name=SpreadSeed
============================================================
source==ReplicatedStorage.SharedEngine.fh | line=4 | what=Lua
constants: 1=IsTrusted | 2=math | 3=random | 5=65536 | 6=0 | 7=16 | 8=4294967296 | 9=13 | 10=6.283185307179586 | 11=65535 | 12=10430.219195527361 | 13=round | 15=-1.5707963267948966 | 16=1.5707963267948966 | 17=20860.120081168538 | 18=32768 | 19=1 | 20=255 | 21=bit32 | 22=band
upvalue[1] = table{IsTrusted=<function>}
upvalue[2] = ReplicatedStorage.SharedEngine.fh
upvalue[3] = <function>
upvalue[4] = <function>
upvalue[5] = 2654435769
upvalue[6] = <function>
upvalue[7] = 34283
upvalue[8] = 49843
upvalue[9] = <function>

============================================================
CLOSURE 39 | match=weaponaction | name=
============================================================
source==Players.ink_lov2.PlayerScripts.cf | line=4 | what=Lua
constants: 1=RaycastParams | 2=new | 4=Enum | 5=RaycastFilterType | 6=Exclude | 8=FilterType | 9=task | 10=wait | 12=0.12 | 13=Parent | 14=workspace | 16=Characters | 17=FindFirstChild | 18=PlantedBomb | 19=BombPlanted | 20=GetAttribute | 21=CanDefuse | 22=SetAttribute | 23=Team | 24=Name | 25= | 26=string | 27=upper | 29=find | 31=CT | 32=COUNTER | 33=Health | 34=IsDead | 35=PlantedBombPos | 36=PrimaryPart | 37=Position | 38=Vector3 | 40=Magnitude | 41=IsDefusing | 42=SendWeaponAction | 43=Defuse | 44=CurrentCamera | 45=CFrame | 46=LookVector | 48=Unit | 49=Dot | 50=0.2 | 51=Character | 52=table | 53=insert | 55=FilterDescendantsInstances | 56=0.95 | 57=Raycast | 58=Instance | 59=CanCollide | 60=IsDescendantOf | 61=KeyCode | 62=E | 64=IsKeyDown
upvalue[1] = <userdata>
upvalue[2] = <userdata>
upvalue[3] = -334.1223449707031
upvalue[4] = 841.3197631835938
upvalue[5] = -753.4342041015625
upvalue[6] = table{}
upvalue[7] = 44864
upvalue[8] = -2.412240071296704
upvalue[9] = -0.47195999282598583
upvalue[10] = <userdata>

============================================================
CLOSURE 40 | match=projectile | name=TryRegisterGrenade
============================================================
source==ReplicatedStorage.SharedEngine.ez.an | line=4 | what=Lua
constants: 1=IsGrenadeProjectile | 2=GetAttribute | 3=Name | 4=string | 5=find | 7=Grenade | 8=HE | 9=Molotov | 10=Flashbang | 11=Smoke | 12=GetServerTimeNow | 13=Position | 14=SpawnPos | 15=typeof | 17=Vector3 | 18=SpawnTime | 19=number | 20=InitialVel | 22=MOLOTOV_AIR_MAX | 23=HE_FUSE_TIME | 24=Magnitude | 25=0.5 | 26=FilterDescendantsInstances | 27=SimulateTrajectory | 28=points | 29=finalPos | 30=flightTime | 31=math | 32=min | 34=Icon | 35=WeaponId | 36=LastTime | 37=LastPos | 38=Velocity | 39=History | 40=AllPoints | 41=DetonationPos | 42=FlightTime | 43=TotalFuse | 44=HasSimulated
upvalue[1] = <function>
upvalue[2] = <userdata>
upvalue[3] = table{Raycast=<function>, LAUNCH_SPEED_FULL=62, VELOCITY_INHERITANCE=1.25, GRENADE_RADIUS=0.35, CreateVisualPart=<function>, RESTITUTION=0.45, AIR_DRAG=0.04, LAUNCH_SPEED_SHORT=35, LAUNCH_SPEED_MEDIUM=48, HE_FUSE_TIME=1.8, MOLOTOV_AIR_MAX=2, IsClipInstance=<function>, Step=<function>, ComputeLaunch=<function>, DT_64HZ=0.015625, SimulateTrajectory=<function>, FRICTION=0.35, GRAVITY_STUDS=23.480000000000004}
upvalue[4] = <userdata>
upvalue[5] = <function>
upvalue[6] = table{}

============================================================
CLOSURE 41 | match=nospread | name=n
============================================================
source==Players.ink_lov2.PlayerScripts.cf | line=4 | what=Lua
constants: 1=GetEquippedItem | 2=Id | 3=Deagle | 4=0 | 5=Ammo | 6=InfAmmo | 7=os | 8=clock | 10=Weapons | 11=Ragebot | 12=ExecutePrimaryFire | 13=GetRagebotTarget | 14=GetEffectiveMinDmg | 15=MinDmgValue | 16=GetVel | 17=X | 18=Y | 19=Z | 20=IsOnGround | 21=math | 22=sqrt | 24=0.34 | 25=Speed | 26=15.962 | 27=1.8 | 28=max | 30=IsActionDown | 31=Walk | 32=NoSpread | 33=GetInaccuracy | 34=GetSpread | 35=GetBulletMuzzleOrigin | 36=Vector3 | 37=new | 39=Unit | 40=clamp | 42=asin | 44=-1.55 | 45=1.55 | 46=atan2 | 48=PrimaryAttack
upvalue[1] = false
upvalue[2] = table{SetItem=<function>, PredictedEquipTime=0, GetEquippedItem=<function>, _equippedListeners=<table>, EquipSlot=<function>, AddEquippedListener=<function>, Deserialize=<function>, Serialize=<function>, GetEquippedSlot=<function>, State=<table>, OnSlotChanged=<function>, _slotListeners=<table>, AddSlotListener=<function>, NotifySlotChanged=<function>, Unequip=<function>, PredictedEquippedSlot=0, GetItem=<function>}
upvalue[3] = table{AlwaysResolve=false, NoSpread=false, FriendlyFire=false, RapidFire=false, X2Bhop=false, InfAmmo=false, InfWallbang=false, UnhitableHitboxes=false}
upvalue[4] = false
upvalue[5] = 0
upvalue[6] = table{}
upvalue[7] = table{FakeDuckRollback=false, SetButterfly=<function>, RequestReload=<function>, CalculateFreestanding=<function>, GetResolverMode=<function>, ResolverMissLimit=1, ToggleScope=<function>, LastRagebotSlotId=241, GetRagebotTarget=<function>, GetBacktrackEnabled=<function>, LastSentPitch=-1.5584278517807635, BodyYawLeftLimit=12, ChokedAnimDuration=0, SetBodyYawLeftLimit=<function>, SafePointTargetMode=Force, GetEffectiveVelocity=<function>, PeekAssist=true, AutoStopOptions=<table>}
upvalue[8] = table{GetLastAckTick=<function>, GetDTStats=<function>, IsInitialized=<function>, GetLastDirAngle=<function>, Step=<function>, SetMovementOptions=<function>, ResetDTState=<function>, SetSlotId=<function>, OnSnapshot=<function>, GetTargetLead=<function>, GetDuckAmount=<function>, SetFakeLagUi=<function>, GetClientTick=<function>, GetFakeLag=<function>, IsOnGround=<function>, QueueDTRelease=<function>, Init=<function>, GetMeasuredPingMs=<function>}
upvalue[9] = table{VirtualState=<table>, MoveLeft=<userdata>, PrimaryAttack=<userdata>, SetVirtualAction=<function>, SlotKeys=<table>, Inspect=<userdata>, MoveBackward=<userdata>, Crouch=<userdata>, SecondaryAttack=<userdata>, SetBinding=<function>, Reload=<userdata>, IsActionDown=<function>, SetSlotKey=<function>, KeyToSlot=<table>, MoveForward=<userdata>, Jump=<userdata>, Buymenu=<userdata>, MoveRight=<userdata>}
upvalue[10] = 0.040246665477752686
upvalue[11] = false
upvalue[12] = 0
upvalue[13] = -334.1223449707031
upvalue[14] = 841.3197631835938
upvalue[15] = -753.4342041015625
upvalue[16] = -0.47195999282598583
upvalue[17] = -2.412240071296704

============================================================
CLOSURE 42 | match=weaponaction | name=
============================================================
source==Players.ink_lov2.PlayerScripts.cf | line=4 | what=Lua
constants: 1=Team | 2=GetAttribute | 3=IsDead | 4=0 | 5=Health | 6=Spectator | 7=os | 8=clock | 10=0.15 | 11=GetEquippedItem | 12=Id | 13=Knife | 14=Butterfly | 15=ButterflyInspect | 16=Karambit | 17=KarambitInspect | 18=PlayAnim | 19=SendWeaponAction
upvalue[1] = <userdata>
upvalue[2] = false
upvalue[3] = 1
upvalue[4] = table{Pitch=<table>, Crouching=<table>, IsMainMenuOpen=<function>, SetButterfly=<function>, Twist=<table>, GlowEnabled=true, LocalYaw=-2.412240071296704, IsDeathCamActive=false, PredictiveLead=0, OnLocalLanded=<function>, OnLocalInventorySynced=<function>, LocalInventory=<table>, ResetAntiAimOverrides=<function>, LocalDuckAmount=0, AnimCode=<table>, ExtendedAngles=<table>, MainMenuApi=<table>, ServerSimTimeOffset=-5771.552623351398}
upvalue[5] = false
upvalue[6] = 0
upvalue[7] = 0
upvalue[8] = table{SetItem=<function>, PredictedEquipTime=0, GetEquippedItem=<function>, _equippedListeners=<table>, EquipSlot=<function>, AddEquippedListener=<function>, Deserialize=<function>, Serialize=<function>, GetEquippedSlot=<function>, State=<table>, OnSlotChanged=<function>, _slotListeners=<table>, AddSlotListener=<function>, NotifySlotChanged=<function>, Unequip=<function>, PredictedEquippedSlot=0, GetItem=<function>}
upvalue[9] = table{Deagle=DeagleInspect, Scout=ScoutInspect, G3SG1=G3SG1Inspect, AWP=AWPInspect, C4=C4Inspect, R8=R8Inspect, Zeus=ZeusInspect, Knife=KnifeInspect, Tec9=Tec9Inspect}
upvalue[10] = table{FakeDuckRollback=false, SetButterfly=<function>, RequestReload=<function>, CalculateFreestanding=<function>, GetResolverMode=<function>, ResolverMissLimit=1, ToggleScope=<function>, LastRagebotSlotId=241, GetRagebotTarget=<function>, GetBacktrackEnabled=<function>, LastSentPitch=-1.5584278517807635, BodyYawLeftLimit=12, ChokedAnimDuration=0, SetBodyYawLeftLimit=<function>, SafePointTargetMode=Force, GetEffectiveVelocity=<function>, PeekAssist=true, AutoStopOptions=<table>}
upvalue[11] = false
upvalue[12] = 0
upvalue[13] = table{CurrentPitch=-1.55334303, ButterflyArmPosOffset=<vector>, DragPos=-1.55334303, RollAngle=-15, SetLayerSpeed=<function>, PlayAnim=<function>, Time=783.4263143308926, WeaponMotorDefaults=<table>, WeaponMotors=<table>, SetButterflyTransforms=<function>, BaseC0=<table>, SetTimePosition=<function>, TurnStepProgress=0, LocoState=<table>, Destroy=<function>, IsLocalPlayer=true, Update=<function>, EvaluateWorldTransforms=<function>}
upvalue[14] = table{}
upvalue[15] = 44864
upvalue[16] = -2.412240071296704
upvalue[17] = -0.47195999282598583

============================================================
CLOSURE 43 | match=getspread | name=GetSpread
============================================================
source==ReplicatedStorage.SharedEngine.fh | line=4 | what=Lua
constants: 1=Spread | 2=0.001 | 3=0.55 | 4=0.75 | 5=0.85

============================================================
CLOSURE 44 | match=inaccuracy | name=YM
============================================================
source==Players.ink_lov2.PlayerScripts.cf | line=4 | what=Lua
constants: 1=0.03 | 2=StopLayer | 3=scope | 4=Vector3 | 5=new | 7=0.9 | 8=Inaccuracy | 9=Duck | 10=Stand | 11=SendWeaponAction
upvalue[1] = 0
upvalue[2] = 0
upvalue[3] = false
upvalue[4] = 0
upvalue[5] = table{CurrentPitch=-1.55334303, ButterflyArmPosOffset=<vector>, DragPos=-1.55334303, RollAngle=-15, SetLayerSpeed=<function>, PlayAnim=<function>, Time=783.4263143308926, WeaponMotorDefaults=<table>, WeaponMotors=<table>, SetButterflyTransforms=<function>, BaseC0=<table>, SetTimePosition=<function>, TurnStepProgress=0, LocoState=<table>, Destroy=<function>, IsLocalPlayer=true, Update=<function>, EvaluateWorldTransforms=<function>}
upvalue[6] = <function>
upvalue[7] = <userdata>
upvalue[8] = -334.1223449707031
upvalue[9] = 841.3197631835938
upvalue[10] = -753.4342041015625
upvalue[11] = false
upvalue[12] = 0.040246665477752686
upvalue[13] = table{}
upvalue[14] = 44864
upvalue[15] = -2.412240071296704
upvalue[16] = -0.47195999282598583

============================================================
CLOSURE 45 | match=weaponaction | name=hW
============================================================
source==Players.ink_lov2.PlayerScripts.cf | line=4 | what=Lua
constants: 1=os | 2=clock | 4=2.2 | 5=ReloadTime | 6=ReloadAmmoTime | 7=0.5 | 8=Id | 9=PlayAnim | 10=Vector3 | 11=new | 13=Get | 14=Sounds | 15=Reload | 16=0.85 | 17=LOCAL | 18=SendWeaponAction
upvalue[1] = false
upvalue[2] = 0
upvalue[3] = false
upvalue[4] = 0
upvalue[5] = 0
upvalue[6] = 0
upvalue[7] = false
upvalue[8] = table{Deagle=DeagleReload, Scout=ScoutReload, G3SG1=G3SG1Reload, AWP=AWPReload, Tec9=Tec9Reload, R8=R8Reload}
upvalue[9] = table{CurrentPitch=-1.55334303, ButterflyArmPosOffset=<vector>, DragPos=-1.55334303, RollAngle=-15, SetLayerSpeed=<function>, PlayAnim=<function>, Time=783.4263143308926, WeaponMotorDefaults=<table>, WeaponMotors=<table>, SetButterflyTransforms=<function>, BaseC0=<table>, SetTimePosition=<function>, TurnStepProgress=0, LocoState=<table>, Destroy=<function>, IsLocalPlayer=true, Update=<function>, EvaluateWorldTransforms=<function>}
upvalue[10] = <function>
upvalue[11] = <userdata>
upvalue[12] = -334.1223449707031
upvalue[13] = 841.3197631835938
upvalue[14] = -753.4342041015625
upvalue[15] = table{WEAPON_HE=4, GetEnumById=<function>, WEAPON_C4=7, WEAPON_R8=11, WEAPON_TEC9=9, WEAPON_KNIFE=1, WEAPON_G3SG1=8, WEAPON_ZEUS=6, GetByEnum=<function>, IdToEnum=<table>, GetEquipment=<function>, GetGrip=<function>, GetShopCatalog=<function>, WEAPON_DEAGLE=2, GetEquipMode=<function>, HasScope=<function>, EnumToId=<table>, WEAPON_AWP=10}
upvalue[16] = <function>
upvalue[17] = table{}
upvalue[18] = 44864
upvalue[19] = -2.412240071296704
upvalue[20] = -0.47195999282598583

============================================================
CLOSURE 46 | match=nospread | name=tickLive
============================================================
source== | line=3148 | what=Lua
constants: 1=as-off | 2=On | 3=forcestop | 4=FORCE | 5=os | 6=clock | 8=STOP | 9=autostop | 10=as-ready | 11= | 12= LOCK | 13=fallmap | 14= FALL | 15=Floor | 16= FLOOR | 17= passthru | 18=PB_NOSPREAD_API | 19=getStatus | 20=string | 21=format | 23=AS=%s spd=%.2f scope=%s damp=%.3f brake=%s dd=%s/%d keyup=%s:%d cas=%s key=%s/%s pm=%s mv=%d clr=%d fallback=%d/%d hits=%d steps=%d hit=%s scopeMiss=%d LOCAL %s%s r=%.2f delay=%.2f NS=%s | 24=AutoStopPhase | 25=AutoStopSpeed | 26=solverStopApplied | 27=LOCAL | 28=-- | 29=1 | 30=solverDampFactor | 31=SOLVER | 32=off | 33=ddStep | 34=ON | 35=0 | 36=ddStepCalls | 37=SINK | 38=- | 39=isKeyDown | 40=Y | 41=getKeysPressed | 42=playerModule | 43=moveClearHumanoids | 44=moveClearCalls | 45=stopBrakeCalls | 46=stopBrakeWrites | 47=solverScopeMisses | 48=AS_Reaction | 49=AS_Delay | 50= bhopUnwind=%d | 51=bhopStopUnwindSteps | 52= JUMP=%s BHOP=%s SPEED=%s undoJ=%s undoB=%s undoS=%s | 53=customjump | 54=custombhop | 55=customspeed | 56=yes | 57=no
upvalue[1] = true
upvalue[2] = <function>
upvalue[3] = table{BhopSpeed=90, XRay=0, NoclipSpeed=1, FlySpeed=70, Drop=90, Binds=<table>, WalkSpeed=210, AutoStopRange=350, FlyDownKey=PageDown, Floor=false, Pref=<table>, SliderBinds=<table>, AutoStopSpeed=0, On=<table>, FlyUpKey=PageUp, AutoStopPhase=idle, AutoStopAWall=true, JumpPower=50}
upvalue[4] = false
upvalue[5] = 0
upvalue[6] = false
upvalue[7] = <function>
upvalue[8] = table{cleartpqueue=<function>, rconsolehide=<function>, mouse_scroll=<function>, cansignalreplicate=<function>, PB_UI_NATIVE_DRAG_CONNS=<table>, queue_on_teleport=<function>, clear_tp_queue=<function>, lz4decompress=<function>, get_script_bytecode=<function>, is_executor_thread=<function>, append_file_async=<function>, getcurrentactor=<function>, is_exploit_function=<function>, getcallingscript=<function>, getallthreads=<function>, getrenv=<function>, get_hwid=<function>, isexecutorfunction=<function>}
upvalue[9] = AS=idle spd=0.00 scope=-- damp=1.000 brake=off dd=ON/84 keyup=EX:5 cas=SINK key=Y/Y pm=- mv=0 clr=0 fallback=21/0 hits=43778 steps=49 hit=head-occluded-0% scopeMiss=230 LOCAL as-re
upvalue[10] = table{getAutoStopEnemyMotionProfile=<function>, ddStepLastActiveAt=7404.285592199999, ddStepCalls=84, hardLockRoot=<function>, autoStopMotionPosition=<vector>, moveClearHumanoids=0, moveKeyUpSweepAt=0, autoStopEnemyMotionHistory=<table>, autoStopRapidLockMaxDistance=0, stopBrakeCalls=21, dpFreezeHits=0, getCharacterPartExposurePercent=<function>, autoStopLockedRapid=false, bhopStopUnwindDelta=<vector>, getKeysPressed=true, autoStopRefreshAt=7496.4390526, playerModule=false, stepTickAttempt=0}
upvalue[11] = false
upvalue[12] = EX
upvalue[13] = 5
upvalue[14] = true
upvalue[15] = 43811
upvalue[16] = 49
upvalue[17] = head-occluded-0%
upvalue[18] = false
upvalue[19] = false
upvalue[20] = false

============================================================
CLOSURE 47 | match=nospread | name=
============================================================
source== | line=732 | what=Lua
constants: 1=AutoStopAWall | 2=os | 3=clock | 5=0 | 6=PB_AWALL_STATE | 7=nextScanAt | 8=4 | 9=originalModifiers | 10=NoSpread | 11=rawget | 13=originalNoSpread | 14=adminModifiers | 15=combatOwner | 16=fireFunction | 17=InfWallbang
upvalue[1] = table{BhopSpeed=90, XRay=0, NoclipSpeed=1, FlySpeed=70, Drop=90, Binds=<table>, WalkSpeed=210, AutoStopRange=350, FlyDownKey=PageDown, Floor=false, Pref=<table>, SliderBinds=<table>, AutoStopSpeed=0, On=<table>, FlyUpKey=PageUp, AutoStopPhase=idle, AutoStopAWall=true, JumpPower=50}
upvalue[2] = <function>
upvalue[3] = table{cleartpqueue=<function>, rconsolehide=<function>, mouse_scroll=<function>, cansignalreplicate=<function>, PB_UI_NATIVE_DRAG_CONNS=<table>, queue_on_teleport=<function>, clear_tp_queue=<function>, lz4decompress=<function>, get_script_bytecode=<function>, is_executor_thread=<function>, append_file_async=<function>, getcurrentactor=<function>, is_exploit_function=<function>, getcallingscript=<function>, getallthreads=<function>, getrenv=<function>, get_hwid=<function>, isexecutorfunction=<function>}
upvalue[4] = <function>
upvalue[5] = table{originalNoSpread=false, lastScanAt=6336.778833099999, fireHookError=disabled-safe: ExecutePrimaryFire is not hooked, scanStartedAt=6336.7456354999995, appliedLocal=false, nextScan=6338.745635599999, adminModifiers=<table>, fireFunction=<function>, lastSyncAt=0, fireHookCount=0, lastScanCount=13071, combatOwner=<table>, fireHookRetryAt=<table>, originalModifiers=<table>, lastNotice=local-active, fireHooks=<table>}

============================================================
CLOSURE 48 | match=nospread | name=syncGameNoSpread
============================================================
source== | line=642 | what=Lua
constants: 1=os | 2=clock | 4=nextScan | 5=scanStartedAt | 6=2 | 7=originalModifiers | 8=NoSpread | 9=rawget | 11=originalNoSpread | 12=adminModifiers | 13=combatOwner | 14=fireFunction | 15=lastNotice | 16=rawset | 18=pcall | 20=appliedLocal | 21=disabled-safe: ExecutePrimaryFire is not hooked | 22=fireHookError | 23=local-active | 24=print | 26=[PB NS] local NoSpread modifier set | fireHook=disabled | serverFlag= | 27=tostring | 29=unknown | 30=write-failed | 31=not-found | 32=warn | 34=[PB NS] verified ExecutePrimaryFire/AdminModifiers pair not found; rescanning
upvalue[1] = <function>
upvalue[2] = <function>
upvalue[3] = table{originalNoSpread=false, lastScanAt=6336.778833099999, fireHookError=disabled-safe: ExecutePrimaryFire is not hooked, scanStartedAt=6336.7456354999995, appliedLocal=false, nextScan=6338.745635599999, adminModifiers=<table>, fireFunction=<function>, lastSyncAt=0, fireHookCount=0, lastScanCount=13071, combatOwner=<table>, fireHookRetryAt=<table>, originalModifiers=<table>, lastNotice=local-active, fireHooks=<table>}
upvalue[4] = <function>
upvalue[5] = <function>

============================================================
CLOSURE 49 | match=weaponaction | name=SendWeaponAction
============================================================
source==ReplicatedStorage.SharedEngine.df | line=4 | what=Lua
constants: 1=typeof | 3=number | 4=string | 5=GetEnumById | 6=WriteClientWeaponAction
upvalue[1] = table{WEAPON_HE=4, GetEnumById=<function>, WEAPON_C4=7, WEAPON_R8=11, WEAPON_TEC9=9, WEAPON_KNIFE=1, WEAPON_G3SG1=8, WEAPON_ZEUS=6, GetByEnum=<function>, IdToEnum=<table>, GetEquipment=<function>, GetGrip=<function>, GetShopCatalog=<function>, WEAPON_DEAGLE=2, GetEquipMode=<function>, HasScope=<function>, EnumToId=<table>, WEAPON_AWP=10}
upvalue[2] = table{OP=<table>, WriteClientWeaponAction=<function>, WriteWorldSyncRequest=<function>, WriteAdminAnnounce=<function>, WriteStr8=<function>, ReadStr8=<function>, WriteClientSaveConfig=<function>, WriteMapVote=<function>, Enums=<table>, WriteClientSaveCrosshair=<function>, WriteClientMoveConfig=<function>, Opcodes=<table>, WriteClientReadyPacket=<function>}
upvalue[3] = <function>
upvalue[4] = <function>
upvalue[5] = <userdata>

============================================================
CLOSURE 50 | match=uniformrandomstream | name=UniformRandomStream
============================================================
source==ReplicatedStorage.SharedEngine.fh | line=4 | what=Lua
constants: 1=IsTrusted | 3=0 | 4=table | 5=create | 7=0.99999988 | 8=buffer | 9=writef32 | 11=readf32
upvalue[1] = table{IsTrusted=<function>}
upvalue[2] = ReplicatedStorage.SharedEngine.fh
upvalue[3] = 127773
upvalue[4] = 16807
upvalue[5] = 2836
upvalue[6] = 2147483647
upvalue[7] = 67108864
upvalue[8] = <buffer>

============================================================
CLOSURE 51 | match=nospread | name=IsNoSpread
============================================================
source==Players.ink_lov2.PlayerScripts.cf | line=4 | what=Lua
constants: 1=NoSpread
upvalue[1] = table{AlwaysResolve=false, NoSpread=false, FriendlyFire=false, RapidFire=false, X2Bhop=false, InfAmmo=false, InfWallbang=false, UnhitableHitboxes=false}

============================================================
CLOSURE 52 | match=nospread | name=discoverNoSpreadController
============================================================
source== | line=582 | what=Lua
constants: 1=pairs | 3=typeof | 5=function | 6=1 | 7=lastScanCount | 8=os | 9=clock | 11=lastScanAt | 12=no verified ExecutePrimaryFire/AdminModifiers pair
upvalue[1] = <function>
upvalue[2] = <function>
upvalue[3] = table{originalNoSpread=false, lastScanAt=6336.778833099999, fireHookError=disabled-safe: ExecutePrimaryFire is not hooked, scanStartedAt=6336.7456354999995, appliedLocal=false, nextScan=6338.745635599999, adminModifiers=<table>, fireFunction=<function>, lastSyncAt=0, fireHookCount=0, lastScanCount=13071, combatOwner=<table>, fireHookRetryAt=<table>, originalModifiers=<table>, lastNotice=local-active, fireHooks=<table>}
upvalue[4] = <function>

============================================================
CLOSURE 53 | match=inaccuracy | name=UpdateAccuracyPenalty
============================================================
source==ReplicatedStorage.SharedEngine.fh | line=4 | what=Lua
constants: 1=Inaccuracy | 2=Ladder | 3=Stand | 4=Jump | 5=Duck | 6=Recovery | 7=4 | 8=DuckFinal | 9=-1 | 10=TransitionEndBullet | 11=TransitionStartBullet | 12=StandFinal | 13=-2.302585092994046 | 14=0.05 | 15=math | 16=exp | 18=buffer | 19=writef32 | 21=0 | 22=readf32 | 24=0.25 | 25=FireRate | 26=0.015625 | 27=-4.605170185988092 | 28=0.001
upvalue[1] = <function>
upvalue[2] = <function>
upvalue[3] = <function>
upvalue[4] = <buffer>

============================================================
CLOSURE 54 | match=weaponaction | name=WriteClientWeaponAction
============================================================
source==ReplicatedStorage.SharedEngine.dy | line=4 | what=Lua
constants: 1=65536 | 2=0 | 3=buffer | 4=writeu16 | 6=tonumber | 8=1 | 9=128 | 10=127 | 11=bit32 | 12=band | 14=6.283185307179586 | 15=65535 | 16=10430.219195527361 | 17=20860.120081168538 | 18=writef32 | 20=255
upvalue[1] = <function>
upvalue[2] = <function>
upvalue[3] = <function>
upvalue[4] = <function>

============================================================
CLOSURE 55 | match=nospread | name=CalculateHitchance
============================================================
source==ReplicatedStorage.SharedEngine.bb.er | line=4 | what=Lua
constants: 1=solverCtx | 2=Parent | 3=clientState | 4=collideToSlot | 5=hvhCombat | 6=adminModifiers | 7=worldBulletRaycast | 8=worldBulletRayParams | 9=SlotId | 10=GetAttribute | 11=IsDead | 12=100 | 13=Health | 14=math | 15=cos | 17=sin | 19=InfWallbang | 20=IsPathBlockedByNoWallbang | 21=X | 22=Y | 23=Z | 24=Position | 25=0.5 | 26=2 | 27=Awall | 28=Autowall | 29=0 | 30=PenetrationPower | 31=SimulateBulletRayToTarget | 32=NoSpread | 33=Hitparts | 34=Hitchance | 35=ceil | 37=1 | 38=c1 | 39=c2 | 40=s1 | 41=s2 | 42=TestBulletHit | 43=1.5 | 44=Freestanding | 45=0.2 | 46=Distance | 47=0.35 | 48=Instance | 49=HITBOX_HEAD | 50=HITBOX_UPPER_TORSO | 51=HITBOX_LOWER_TORSO | 52=Head | 53=UpperTorso | 54=Torso | 55=LowerTorso | 56=HITBOX_RIGHT_ARM | 57=RightArm | 58=HITBOX_LEFT_ARM | 59=LeftArm | 60=HITBOX_RIGHT_LEG | 61=RightLeg | 62=HITBOX_LEFT_LEG | 63=LeftLeg | 64=floor
upvalue[1] = table{ResolverState=<table>, DEFAULT_HITBOX_PRIORITY=<table>, CurrentTarget=<table>, SetCurrentTarget=<function>, ClearCurrentTarget=<function>, MAX_SLOTS=256, CANONICAL_HITBOX_MAP=<table>, TWO_PI=6.283185307179586, ResetResolverState=<function>, ResolverConfig=<table>, HitboxNameToIndex=<function>, solverCtx=<table>, PlistData=<table>, HITBOX_NAME_TO_INDEX=<table>, HitboxIndexToName=<function>, createSlotState=<function>, ResetOverrides=<function>, PI=3.141592653589793}
upvalue[2] = <function>
upvalue[3] = table{}
upvalue[4] = <function>
upvalue[5] = 40
upvalue[6] = table{1=<table>, 2=<table>, 3=<table>, 4=<table>, 5=<table>, 6=<table>, 7=<table>, 8=<table>, 9=<table>, 10=<table>, 11=<table>, 12=<table>, 13=<table>, 14=<table>, 15=<table>, 16=<table>, 17=<table>, 18=<table>}
upvalue[7] = table{IntersectRayOBB=<function>, HITBOX_LEFT_ARM=5, TestBulletHit=<function>, HITBOX_LEFT_LEG=7, TestKnifeHit=<function>, HITBOX_TORSO=2, HITBOX_UPPER_TORSO=2, HITBOX_RIGHT_LEG=6, EvaluateR6Transforms=<function>, HITBOX_LOWER_TORSO=3, HITBOX_RIGHT_ARM=4, DistanceSqPointOBB=<function>, HITBOX_HEAD=1}

============================================================
[4] GAME REMOTE INVENTORY
============================================================
REMOTE RemoteEvent | ReplicatedStorage.ex.WeaponDropSwap
REMOTE UnreliableRemoteEvent | ReplicatedStorage.ex.aq
REMOTE RemoteEvent | ReplicatedStorage.ex.dx
Total ReplicatedStorage remotes: 10 | likely combat remotes listed: 3

============================================================
[5] REPORT STATUS
============================================================
This is a client-side diagnostic only. It records replicated client modules and client-visible runtime closures.
NoSpread flags, votes, remotes, admin state, and weapon firing state were not changed.
[PB NOSPREAD TARGETED V7] END
