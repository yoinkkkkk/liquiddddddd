local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local CAS = game:GetService("ContextActionService")
local RS = game:GetService("ReplicatedStorage")
local CoreGui = game:GetService("CoreGui")
local TweenService = game:GetService("TweenService")

local LP = Players.LocalPlayer

-- V90: palette-aware Aero controls, contrast audit, glossy keycaps, and UI repaint fixes.
-- Uses an embedded, optimized Aero landscape so the background loads without external CDN access.
-- V86: dual-style GUI with a dedicated Frutiger Aero visual system layered over V85.
-- V82: reliable rapid-pass Auto Stop with standard-target priority.
-- V93: mobile startup diagnostics + restored legacy feature names; V92 movement settings retained.
-- V94: faster Auto Stop scans, wider high-speed pass prediction, and shorter stale-target hold.
-- Keeps V78 target revalidation, WASD release sweep, and stronger solver braking.
local ENV = (getgenv and getgenv()) or _G

-- Mobile compatibility probe (diagnostic only; missing optional executor APIs must not stop GUI creation).
local function pbHasFunction(name)
    local value = ENV and ENV[name]
    if typeof(value) == "function" then return true end
    local ok, globalValue = pcall(function() return _G[name] end)
    return ok and typeof(globalValue) == "function"
end
local function pbLogStartupCapabilities()
    local camera = workspace.CurrentCamera
    local viewport = camera and camera.ViewportSize or Vector2.zero
    print(string.format(
        "[PB V94] startup | touch=%s | viewport=%dx%d | hookfunction=%s | getgc=%s | getcustomasset=%s | base64decode=%s | writefile=%s",
        tostring(UIS.TouchEnabled), math.floor(viewport.X), math.floor(viewport.Y),
        tostring(pbHasFunction("hookfunction")), tostring(pbHasFunction("getgc")),
        tostring(pbHasFunction("getcustomasset") or pbHasFunction("getsynasset")),
        tostring(pbHasFunction("base64decode")), tostring(pbHasFunction("writefile"))
    ))
end
pcall(pbLogStartupCapabilities)

-- V51: stop UI-owned transient drags before replacing the interface.
if typeof(ENV.PB_UI_CLEANUP) == "function" then
    pcall(ENV.PB_UI_CLEANUP)
end
ENV.PB_UI_CLEANUP = nil
local previousUiDragConnections = ENV.PB_UI_NATIVE_DRAG_CONNS
if typeof(previousUiDragConnections) == "table" then
    for _, connection in ipairs(previousUiDragConnections) do
        if connection then pcall(function() connection:Disconnect() end) end
    end
end
ENV.PB_UI_NATIVE_DRAG_CONNS = nil

-- Disconnect global connections left by an earlier execution. Destroying a
-- ScreenGui does not disconnect listeners attached to UIS/RunService/workspace.
for _, connectionKey in ipairs({
    "PB_UI_DRAG_CONN", "PB_UI_DRAG_END_CONN", "PB_UI_DRAG_MOVE_CONN",
    "PB_BUBBLE_MOVE_CONN", "PB_BUBBLE_END_CONN",
    "PB_HEARTBEAT_CONN", "PB_FLOOR_GUARD_CONN", "PB_JUMP_REQUEST_CONN", "PB_CHAR_ADDED_CONN",
    "PB_PLAYER_ADDED_CONN", "PB_PLAYER_REMOVING_CONN", "PB_CAMERA_CHANGED_CONN",
    "PB_UI_FOCUS_CONN", "PB_UI_REFOCUS_CONN", "PB_UI_VIEWPORT_CONN", "PB_UI_BUBBLE_VIEWPORT_CONN",
    "PB_EXPOSURE_MOVE_CONN", "PB_EXPOSURE_END_CONN", "PB_FLY_INPUT_END_CONN", "PB_FLOOR_PRESIM_CONN"
}) do
    local connection = ENV[connectionKey]
    if connection then
        pcall(function() connection:Disconnect() end)
        ENV[connectionKey] = nil
    end
end

-- V26 lifecycle repair: older builds left permanent hooks behind.  Before
-- invalidating their session, turn their feature flags off and repair the old
-- s.dr.Step hook's stale-session branch (V25 called the hooked target again).
local function repairPreviousPBSession()
    local oldToken = tonumber(ENV.PB_SESSION) or 0
    local oldClean = ENV.PB_BHOP_CLEAN or ENV.PB_UNLOAD_CLEANUP
    if oldToken == 0 and typeof(oldClean) ~= "function" then return 0, oldToken, false end

    local dbg = debug
    local getUp = dbg and dbg.getupvalue
    local setUp = (dbg and dbg.setupvalue) or ENV.setupvalue or setupvalue
    local gc = ENV.getgc or getgc
    local repaired = 0
    local reset = 0

    if typeof(gc) == "function" and typeof(getUp) == "function" then
        local ok, objects = pcall(gc, true)
        if ok and typeof(objects) == "table" then
            for _, fn in pairs(objects) do
                if typeof(fn) == "function" then
                    local values, indexes = {}, {}
                    for i = 1, 96 do
                        local readOk, name, value = pcall(getUp, fn, i)
                        if not readOk or name == nil then break end
                        values[name] = value
                        indexes[name] = i
                    end

                    local oldCfg = values.CFG
                    if typeof(oldCfg) == "table" and typeof(rawget(oldCfg, "On")) == "table"
                        and values.ENV == ENV and typeof(values.SESSION) == "number" then
                        for id in pairs(oldCfg.On) do oldCfg.On[id] = false end
                        oldCfg.Floor = false
                        oldCfg.XRay = 0
                        reset += 1
                    end

                    -- Exact signature of the legacy s.dr.Step hook callback.
                    if values.ENV == ENV
                        and typeof(values.SESSION) == "number"
                        and typeof(values.step) == "function"
                        and typeof(values.oldStep) == "function"
                        and typeof(values.needsStepRewrite) == "function"
                        and indexes.step and typeof(setUp) == "function"
                        and values.step ~= values.oldStep then
                        local writeOk = pcall(setUp, fn, indexes.step, values.oldStep)
                        if writeOk then
                            local verifyOk, verifyName, verifyValue = pcall(getUp, fn, indexes.step)
                            if verifyOk and verifyName == "step" and verifyValue == values.oldStep then
                                repaired += 1
                            end
                        end
                    end
                end
            end
        end
    end

    -- Keep old cleanup from changing the session token itself. We decide below
    -- whether old hooks can be invalidated safely; otherwise they stay on the
    -- same token with every prior feature forced OFF and simply pass through.
    local cleanSessionPatched = false
    if typeof(oldClean) == "function" and typeof(getUp) == "function" and typeof(setUp) == "function" then
        for i = 1, 96 do
            local readOk, name = pcall(getUp, oldClean, i)
            if not readOk or name == nil then break end
            if name == "SESSION" then
                local writeOk = pcall(setUp, oldClean, i, oldToken + 1)
                if writeOk then
                    local verifyOk, verifyName, verifyValue = pcall(getUp, oldClean, i)
                    cleanSessionPatched = verifyOk and verifyName == "SESSION" and verifyValue == oldToken + 1
                end
                break
            end
        end
    end

    if typeof(oldClean) == "function" and cleanSessionPatched then
        pcall(oldClean)
    end

    if repaired > 0 then
        print("[PB V66] repaired legacy Step hook(s): " .. tostring(repaired))
    elseif oldToken > 0 then
        warn("[PB V66] no legacy Step hook repaired; previous session will remain pass-through")
    end
    if reset > 0 then
        print("[PB V66] disabled previous feature state(s): " .. tostring(reset))
    end
    return repaired, oldToken, typeof(oldClean) == "function"
end

local repairedLegacyHooks, previousToken, hadPreviousSession = repairPreviousPBSession()
if previousToken == 0 and not hadPreviousSession then
    ENV.PB_SESSION = 1
elseif repairedLegacyHooks > 0 then
    ENV.PB_SESSION = previousToken + 1
else
    -- Do not invalidate an un-repaired permanent hook: V25's old branch would
    -- call its own hooked target on token mismatch. Its flags were cleared above.
    ENV.PB_SESSION = previousToken
end
local SESSION = ENV.PB_SESSION

pcall(function()
	if ENV.PB_INPUT_CONN then ENV.PB_INPUT_CONN:Disconnect() end
	ENV.PB_INPUT_CONN = nil
end)
pcall(function()
	if ENV.PB_MOVE_BEGIN_CONN then ENV.PB_MOVE_BEGIN_CONN:Disconnect() end
	if ENV.PB_MOVE_END_CONN then ENV.PB_MOVE_END_CONN:Disconnect() end
	ENV.PB_MOVE_BEGIN_CONN = nil
	ENV.PB_MOVE_END_CONN = nil
end)
pcall(function() RunService:UnbindFromRenderStep("PB_AUTOSTOP") end)
pcall(function() RunService:UnbindFromRenderStep("PB_LOCK") end)
pcall(function()
	for _, name in ipairs({ "PB_BHOP", "PB_BHOP_GUI", "PB_VIP" }) do
		local o = CoreGui:FindFirstChild(name); if o then o:Destroy() end
		local p = LP:FindFirstChild(name); if p then p:Destroy() end
	end
	-- Remove every orphaned PB_FLOOR, not just the first matching child.
    -- Older runs could leave a collidable safety platform behind after OFF.
    for _, oldFloor in ipairs(workspace:GetDescendants()) do
        if oldFloor.Name == "PB_FLOOR" then
            pcall(function() oldFloor:Destroy() end)
        end
    end
    local charsFolder = workspace:FindFirstChild("Characters")
    local rigs = { LP.Character }
    if charsFolder then table.insert(rigs, charsFolder:FindFirstChild(LP.Name)) end
    for _, rig in ipairs(rigs) do
        if rig then
            for _, obj in ipairs(rig:GetDescendants()) do
                if obj.Name == "PB_AutoStopPlanarBrake" or obj.Name == "PB_AutoStopBrakeAttachment" then
                    pcall(function() obj:Destroy() end)
                end
            end
        end
    end
end)
pcall(function() ENV.PB_BHOP_CLEAN = nil end)
pcall(function()
    LP:SetAttribute("AdminNoclip", false)
    LP:SetAttribute("FriendlyFire", false)
    LP:SetAttribute("ServerVisualizers", false)
    LP:SetAttribute("AdminMinify", false)
end)
task.wait(0.15)
if SESSION ~= ENV.PB_SESSION then return end

local TOGGLES = {
	{ id = "custombhop", label = "Custom Bhop" },
	{ id = "customspeed", label = "Custom Speed" },
	{ id = "customjump", label = "Custom Jump" },
	{ id = "infjump", label = "Infinite Jump" },
	{ id = "autostop", label = "Auto Stop" },
	{ id = "forcestop", label = "Force Stop" },
	{ id = "nospread", label = "Nospread" },
	{ id = "x2bhop", label = "X2 Bhop" },
	{ id = "friendly", label = "Friendly Fire" },
	{ id = "servervis", label = "Server Visualizers" },
	{ id = "minify", label = "Minify" },
	{ id = "noclip", label = "Noclip" },
	{ id = "flyvertical", label = "Noclip Up/Down" },
	{ id = "fallmap", label = "Fall Under Map" },
}

-- V73: V72 base + vertical noclip collision bypass, predicted-Y override, processed-key-safe input.
-- Keeps independent Wallbang/AWall options, Fall Under Map real barrier, and separate Noclip toggles.
local CFG = {
	Floor = false, Drop = 90, BhopSpeed = 90, WalkSpeed = 210, JumpPower = 50,
    XRay = 0, NoclipSpeed = 1.0, FlySpeed = 70, FlyUpKey = "PageUp", FlyDownKey = "PageDown", AS_Reaction = 0.055, AS_Delay = 0.000, AutoStopRange = 350, HeadVisiblePct = 30, AutoStopWallbang = true, AutoStopAWall = true,
    AutoStopPhase = "idle", AutoStopSpeed = 0,
    On = {}, Binds = {}, SliderBinds = {},
	Pref = { BhopSpeed = 90, WalkSpeed = 210, JumpPower = 50, Drop = 90, XRay = 0, NoclipSpeed = 1.0, FlySpeed = 70, AS_Reaction = 0.055, AS_Delay = 0.000, HeadVisiblePct = 30 },
	BindVal = { bhop = 90, walk = 210, jump = 50, drop = 90, xray = 0, noclipspeed = 1.0, flyspeed = 70, asr = 0.055, asdelay = 0.000 },
}
for _, t in ipairs(TOGGLES) do
    CFG.On[t.id] = (t.id == "custombhop" or t.id == "infjump")
    CFG.Binds[t.id] = nil
end
local BASE_WALK, BASE_JUMP = 16, 50
local floorLockY = nil -- forward-declared for the floor slider callbacks below

local keyToId = {}
-- forward decls (sliders/UI call these before their definitions)
local refreshAnyFeature, applyXRay, syncUI, showSliderVal, paintHud, toggleFlag

local function rebuildKeys()
	if table.clear then table.clear(keyToId) else for k in pairs(keyToId) do keyToId[k] = nil end end
	for id, key in pairs(CFG.Binds) do
		if typeof(key) == "string" and key ~= "" then keyToId[key] = id end
	end
end

local SLIDER_FIELD = {
	bhop = "BhopSpeed", walk = "WalkSpeed", jump = "JumpPower",
	drop = "Drop", xray = "XRay", noclipspeed = "NoclipSpeed", flyspeed = "FlySpeed", asr = "AS_Reaction", asdelay = "AS_Delay",
}
local sliderHot = {}
local sliderBefore = {}
local sliderKeyToId = {}

local function writeLive(id, v)
	CFG[SLIDER_FIELD[id]] = v
	if id == "drop" then floorLockY = nil end
	if id == "xray" then
		if refreshAnyFeature then refreshAnyFeature() end
		if applyXRay then applyXRay() end
	end
end

local SLIDERS = {
	{ id = "bhop", label = "Bhop Speed", field = "BhopSpeed", get = function() return CFG.Pref.BhopSpeed end, set = function(v)
		if sliderBefore.bhop == nil then sliderBefore.bhop = CFG.BhopSpeed end
		CFG.Pref.BhopSpeed = v
		if sliderHot.bhop ~= false then CFG.BhopSpeed = v end
	end, step = 10, minv = 40, maxv = 800, base = 90 },
	{ id = "walk", label = "Walk Speed", field = "WalkSpeed", get = function() return CFG.Pref.WalkSpeed end, set = function(v)
		if sliderBefore.walk == nil then sliderBefore.walk = CFG.WalkSpeed end
		CFG.Pref.WalkSpeed = v
		if sliderHot.walk ~= false then CFG.WalkSpeed = v end
	end, step = 5, minv = 0, maxv = 777, base = 210 },
	{ id = "jump", label = "Jump Power", field = "JumpPower", get = function() return CFG.Pref.JumpPower end, set = function(v)
		if sliderBefore.jump == nil then sliderBefore.jump = CFG.JumpPower end
		CFG.Pref.JumpPower = v
		if sliderHot.jump ~= false then CFG.JumpPower = v end
	end, step = 5, minv = 10, maxv = 250, base = 50 },
	{ id = "drop", label = "Floor scan depth", field = "Drop", get = function() return CFG.Pref.Drop end, set = function(v)
		if sliderBefore.drop == nil then sliderBefore.drop = CFG.Drop end
		CFG.Pref.Drop = v
		if sliderHot.drop ~= false then CFG.Drop = v; floorLockY = nil end
	end, step = 10, minv = 25, maxv = 500, base = 90 },
	{ id = "xray", label = "X-Ray %", field = "XRay", get = function() return CFG.Pref.XRay end, set = function(v)
		if sliderBefore.xray == nil then sliderBefore.xray = CFG.XRay end
		CFG.Pref.XRay = v
		if sliderHot.xray ~= false then
			CFG.XRay = v
			if refreshAnyFeature then refreshAnyFeature() end
			if applyXRay then applyXRay() end
		end
	end, step = 5, minv = 0, maxv = 100, base = 0 },
	{ id = "noclipspeed", label = "Noclip Speed", field = "NoclipSpeed", get = function() return CFG.Pref.NoclipSpeed end, set = function(v)
		if sliderBefore.noclipspeed == nil then sliderBefore.noclipspeed = CFG.NoclipSpeed end
		CFG.Pref.NoclipSpeed = math.clamp(v, 0.1, 100)
		if sliderHot.noclipspeed ~= false then CFG.NoclipSpeed = CFG.Pref.NoclipSpeed end
	end, step = 0.2, minv = 0.1, maxv = 100, fmt = "decimal", base = 1.0 },
	{ id = "flyspeed", label = "Up/Down Speed", field = "FlySpeed", get = function() return CFG.Pref.FlySpeed end, set = function(v)
		if sliderBefore.flyspeed == nil then sliderBefore.flyspeed = CFG.FlySpeed end
		CFG.Pref.FlySpeed = math.clamp(v, 5, 250)
		if sliderHot.flyspeed ~= false then CFG.FlySpeed = CFG.Pref.FlySpeed end
	end, step = 5, minv = 5, maxv = 250, base = 70 },
	{ id = "asr", label = "AS Release Grace", field = "AS_Reaction", get = function() return CFG.Pref.AS_Reaction end, set = function(v)
		if sliderBefore.asr == nil then sliderBefore.asr = CFG.AS_Reaction end
		CFG.Pref.AS_Reaction = v
		if sliderHot.asr ~= false then CFG.AS_Reaction = v end
	end, step = 0.01, minv = 0.010, maxv = 0.50, fmt = "sec", base = 0.055 },
	{ id = "asdelay", label = "AS Delay", field = "AS_Delay", get = function() return CFG.Pref.AS_Delay end, set = function(v)
		if sliderBefore.asdelay == nil then sliderBefore.asdelay = CFG.AS_Delay end
		CFG.Pref.AS_Delay = v
		if sliderHot.asdelay ~= false then CFG.AS_Delay = v end
	end, step = 0.01, minv = 0.000, maxv = 0.50, fmt = "sec", base = 0.000 },
}
local function rebuildSliderKeys()
	if table.clear then table.clear(sliderKeyToId) else for k in pairs(sliderKeyToId) do sliderKeyToId[k] = nil end end
	for id, key in pairs(CFG.SliderBinds) do
		if typeof(key) == "string" and key ~= "" then sliderKeyToId[key] = id end
	end
end
local waitingSliderBind = nil
local waitingFlyBind = nil
local flyBindBtns = {}
local flyUpHeld, flyDownHeld = false, false
local flyUpKeyHeld, flyDownKeyHeld = false, false
local flyUpTouchCount, flyDownTouchCount = 0, 0
local flyTouchInputs = {}
local fallMapState = "off" -- off, pending, descending, landed, failed
local fallMapBarrierY, fallMapBarrierPart = nil, nil
local fallMapPendingAt, fallMapLastProbe = 0, 0
local sliderBindBtns = {}
local sliderNumBoxes = {}
local sliderValLabels = {}


local hooked, oldStep, hookHits = false, nil, 0
local releaseAutoStopBrake -- defined after getRoot(); used by stop/respawn cleanup
local lastInstallAttempt = 0
local status, liveSpd = "", 0
local waitingBind = nil
local speedLabel, walkLabel, jumpLabel, xrayLabel, asReactLabel
local visNextScanAt, visLastPositiveAt, visResult = 0, 0, false
local moveHookState = {
    visTargetChar = nil,
    autoStopDetectedTarget = nil,
    autoStopLockedTarget = nil,
    moveKeyUpSweepAt = 0,
	isKeyDown = false,
	getKeysPressed = false,
	humanoidMove = false,
	playerModule = false,
	stepTick = false,
	stepTickAttempt = 0,
	stepTickFreezeSeen = false,	stepFreezeSeen = false,	stepLastActiveAt = 0,	ddStep = false,	ddStepAttempt = 0,	ddStepCalls = 0,	ddStepHeldCalls = 0,	ddStepLastActiveAt = 0,	dpFreeze = false,	dpFreezeAttempt = 0,	dpFreezeHits = 0,	dpFreezeSeen = false,	dpFreezeLastActiveAt = 0,	fallbackBrakeAt = 0, bhopStopUnwindDelta = Vector3.zero, bhopStopUnwindSteps = 0,
	moveClearHumanoids = 0, moveClearCalls = 0, stopBrakeCalls = 0, stopBrakeWrites = 0
}
local autoStopActive = false
local stopHoldUntil = 0
local autoStopTargetLatched = false
local autoStopLastTargetAt = 0
-- A separate acquisition timer: unlike AS_Reaction (release grace), AS_Delay
-- waits this long after the first valid target observation before engaging.
local autoStopPendingSince = 0
local autoStopPendingLastSeenAt = 0
local AUTO_STOP_ACQUIRE_GRACE = 0.035
local stopReleaseUntil = 0 -- very short movement-tail guard after the brake pulse
local lastWriteFlags, flagsDirty = 0, true
local lastFloorX, lastFloorZ
local lastSafeFloorProbeAt = 0
local FLOOR_MOVE_THRESHOLD = 12
local attrQueue, attrQueueLast = {}, 0
local lastNoclipWrite = 0
local bindDebounce = {}
local stopEngaged, stopZeroCount = false, 0
local jumpArmed = true
local jumpBoosted = false
local prevOnGround = true
local jumpHeldUntil = 0
local sliderUndo = {}

-- One-tick rollback for impulses / movement modifiers already written by a
-- custom feature.  Turning a toggle off clears the feature immediately and
-- cancels its last applied delta on the next physics update.
local customJumpBoostDeltaY = 0
local pendingCustomJumpUndo = false
local customBhopBoostDelta = Vector3.zero
local pendingCustomBhopUndo = false
local pendingCustomSpeedReset = false

local xrayParts, xrayOrig, xrayApplying = {}, {}, false
local lastXRayPos, lastXRayMoveCheck = nil, 0
local noTargetFrames = 0
local spawnUnlockUntil = 0
local anyFeatureOn = false
local plantPos = nil
local stopLockPos = nil
local lastHitName = "-"

local paramsQ = RaycastParams.new()
paramsQ.FilterType = Enum.RaycastFilterType.Exclude
paramsQ.IgnoreWater = true
pcall(function() paramsQ.RespectCanCollide = false end)
-- Secondary ray checks collidable geometry that deliberately has CanQuery=false.
-- It is only run when the normal query ray does not hit anything.
local paramsSolid = RaycastParams.new()
paramsSolid.FilterType = Enum.RaycastFilterType.Exclude
paramsSolid.IgnoreWater = true
pcall(function() paramsSolid.RespectCanCollide = true end)

local function xz(v) return Vector3.new(v.X, 0, v.Z) end
local function wantNospread() return CFG.On.nospread == true end
-- Auto Stop only handles movement. It must not silently toggle the separate
-- NoSpread setting; that feature remains controlled by its own explicit toggle.
local function wantClientNoSpread()
    return wantNospread()
end
local function getFlyDirection()
	-- Vertical movement is a separate feature; it never replaces ordinary Noclip.
	if CFG.On.flyvertical ~= true then return 0 end
	if flyUpHeld == flyDownHeld then return 0 end
	return flyUpHeld and 1 or -1
end
local function wantNoclip()
	return (CFG.On.noclip == true and CFG.On.fallmap ~= true)
		or (CFG.On.fallmap == true and fallMapState == "descending")
		or getFlyDirection() ~= 0
end

-- NoSpread integration is controlled only by its explicit independent toggle.
-- Auto Stop does not enable, disable, or modify that setting.
-- not replicated server attributes.
local nsAdminModifiers = nil
local nsCombatOwner = nil
local nsFireFunction = nil
local nsNextScan = 0
local nsScanStartedAt = 0
local nsLastNotice = ""
local nsAppliedLocal = false

local function isAdminModifiersTable(t)
	if typeof(t) ~= "table" then return false end
	local keys = { "NoSpread", "RapidFire", "UnhitableHitboxes", "AlwaysResolve", "InfWallbang", "InfAmmo", "X2Bhop" }
	for i = 1, #keys do
		if typeof(rawget(t, keys[i])) ~= "boolean" then return false end
	end
	return true
end

local function readFunctionUpvalues(fn)
	local getter = ENV.getupvalues or getupvalues
	if typeof(getter) == "function" then
		local ok, values = pcall(getter, fn)
		if ok and typeof(values) == "table" then return values end
	end
	local out = {}
	local dbg = debug
	if dbg and typeof(dbg.getupvalue) == "function" then
		for i = 1, 96 do
			local ok, name, value = pcall(dbg.getupvalue, fn, i)
			if not ok or name == nil then break end
			out[i] = value
		end
	end
	return out
end

local function hasNoSpreadFireConstants(fn)
	local getter = ENV.getconstants or getconstants
	-- The exact ExecutePrimaryFire back-reference below is the primary filter.
	-- If this executor has no constants API, still allow that identity check.
	if typeof(getter) ~= "function" then return true end
	local ok, constants = pcall(getter, fn)
	if not ok or typeof(constants) ~= "table" then return true end
	local found = {}
	for _, value in pairs(constants) do
		if typeof(value) == "string" then found[value] = true end
	end
	-- The exact ExecutePrimaryFire owner back-reference and AdminModifiers
	-- identity are checked below. Constants differ between compiler builds,
	-- so accept any one of the distinctive weapon-spread markers.
	return found.CalculateSpreadOffset == true
		or found.GetInaccuracy == true
		or found.GetSpread == true
		or found.SpreadSeed == true
end

local function discoverNoSpreadController()
	local gc = ENV.getgc or getgc
	if typeof(gc) ~= "function" then return nil end
	local ok, objects = pcall(gc, true)
	if not ok or typeof(objects) ~= "table" then return nil end

	for _, fn in pairs(objects) do
		if typeof(fn) == "function" and hasNoSpreadFireConstants(fn) then
			local ups = readFunctionUpvalues(fn)
			-- Dump V7: upvalue #2 is u17 and #8 is u3070.
			local combat = ups[2]
			local mods = ups[8]
			if typeof(combat) == "table"
				and rawget(combat, "ExecutePrimaryFire") == fn
				and isAdminModifiersTable(mods)
				and rawget(combat, "AdminModifiers") == mods then
				return mods, combat, fn
			end

			-- Fallback for executors that return upvalues in a nonstandard shape.
			for _, owner in pairs(ups) do
				if typeof(owner) == "table" and rawget(owner, "ExecutePrimaryFire") == fn then
					local candidate = rawget(owner, "AdminModifiers")
					if isAdminModifiersTable(candidate) then
						return candidate, owner, fn
					end
				end
			end
		end
	end
	return nil
end

local function serverNoSpreadActive()
	local stats = RS:FindFirstChild("GameStats")
	local roundFlag = false
	pcall(function() roundFlag = stats and stats:GetAttribute("NoSpreadRound") == true end)
	local allMods
	pcall(function() allMods = workspace:GetAttribute("AllAdminMods") end)
	local bitFlag = typeof(allMods) == "number" and bit32.band(allMods, 1) ~= 0
	return roundFlag or bitFlag
end

local function nsControllerIsCurrent()
	return isAdminModifiersTable(nsAdminModifiers)
		and typeof(nsCombatOwner) == "table"
		and typeof(nsFireFunction) == "function"
		and rawget(nsCombatOwner, "AdminModifiers") == nsAdminModifiers
		and rawget(nsCombatOwner, "ExecutePrimaryFire") == nsFireFunction
end

local function syncGameNoSpread()
	if not wantClientNoSpread() then return end
	if not nsControllerIsCurrent() and os.clock() >= nsNextScan then
		if nsScanStartedAt == 0 then nsScanStartedAt = os.clock() end
		nsNextScan = os.clock() + 2
		local found, owner, fireFn = discoverNoSpreadController()
		if found then
			nsAdminModifiers, nsCombatOwner, nsFireFunction = found, owner, fireFn
		end
	end

	if nsControllerIsCurrent() then
		local ok = pcall(rawset, nsAdminModifiers, "NoSpread", true)
		if ok and rawget(nsAdminModifiers, "NoSpread") == true then
			nsAppliedLocal = true
			if nsLastNotice ~= "active" then
				print("[PB NS] live PlayerScripts.cf fire path: NoSpread enabled locally")
				nsLastNotice = "active"
			end
		else
			nsAppliedLocal = false
			nsAdminModifiers = nil
			nsCombatOwner = nil
			nsFireFunction = nil
			nsLastNotice = "write-failed"
		end
	elseif nsScanStartedAt > 0 and os.clock() - nsScanStartedAt >= 8 and nsLastNotice ~= "not-found" then
		warn("[PB NS] live ExecutePrimaryFire/AdminModifiers not found; retrying every 2 seconds")
		nsLastNotice = "not-found"
	end
end

local function releaseGameNoSpread(clearCache)
	if nsControllerIsCurrent() and nsAppliedLocal then
		local authoritative = serverNoSpreadActive()
		pcall(rawset, nsAdminModifiers, "NoSpread", authoritative)
	end
	nsAppliedLocal = false
	if clearCache == true then
		nsAdminModifiers = nil
		nsCombatOwner = nil
		nsFireFunction = nil
		nsNextScan = 0
		nsScanStartedAt = 0
		nsLastNotice = ""
	end
end

local nsLastSyncAt = 0
local function updateGameNoSpreadForState(force)
	if wantClientNoSpread() then
        local now = os.clock()
        if force == true or now - nsLastSyncAt >= 0.25 then
            nsLastSyncAt = now
            pcall(syncGameNoSpread)
        end
	elseif nsAppliedLocal then
		-- Restore the replicated state but retain the verified controller
		-- reference as a warm cache for the next explicit NoSpread toggle.
		pcall(releaseGameNoSpread, false)
        nsLastSyncAt = 0
	end
end

-- AWall is independent from the NoSpread toggle: discover the live combat
-- modifier table only when Auto Stop needs the AWall fallback. This is read-only.
ENV.PB_AWALL_STATE = { nextScanAt = 0 }
ENV.PB_AWALL_STATE.hasInfWallbangModifier = function()
    if CFG.AutoStopAWall ~= true then return false end
    local now = os.clock()
    if not nsControllerIsCurrent() and now >= (ENV.PB_AWALL_STATE.nextScanAt or 0) then
        ENV.PB_AWALL_STATE.nextScanAt = now + 4.0
        local found, owner, fireFn = discoverNoSpreadController()
        if found then
            nsAdminModifiers, nsCombatOwner, nsFireFunction = found, owner, fireFn
        end
    end
    return nsControllerIsCurrent() and rawget(nsAdminModifiers, "InfWallbang") == true
end

local IS_MOBILE = UIS.TouchEnabled

local function isJumpDown()
	if UIS:IsKeyDown(Enum.KeyCode.Space) then return true end
	if UIS:IsKeyDown(Enum.KeyCode.ButtonA) then return true end -- gamepad
	if os.clock() < jumpHeldUntil then return true end -- mobile JumpRequest / touch jump
	return false
end

-- mobile jump hold window
pcall(function()
    ENV.PB_JUMP_REQUEST_CONN = UIS.JumpRequest:Connect(function()
        if SESSION ~= ENV.PB_SESSION then return end
        jumpHeldUntil = os.clock() + 0.35
    end)
end)


local restoreStopCharacter -- assigned with the character stop helpers below

local function hardUnlock(clearForce)
	autoStopActive = false
	stopHoldUntil = 0
	CFG.AutoStopPhase = "idle"
	autoStopTargetLatched = false
	autoStopLastTargetAt = 0
    autoStopPendingSince = 0
    autoStopPendingLastSeenAt = 0
    moveHookState.autoStopLockedTarget = nil
    moveHookState.autoStopLockedRapid = false
    moveHookState.autoStopRapidLockUntil = 0
    moveHookState.autoStopRapidLockMaxDistance = 0
    moveHookState.autoStopDetectedTarget = nil
    moveHookState.autoStopDetectedRapid = false
    moveHookState.autoStopDetectedPassTime = 0
    moveHookState.visTargetRapid = false
    moveHookState.visTargetPassTime = 0
    moveHookState.visTargetChar = nil
    moveHookState.autoStopRefreshAt = 0
    moveHookState.autoStopMotionPosition = nil
    moveHookState.autoStopMotionAt = 0
    moveHookState.autoStopMotionHistory = nil
    visNextScanAt, visLastPositiveAt, visResult = 0, 0, false
	stopReleaseUntil = 0
    stopEngaged = false
    noTargetFrames = 0
	plantPos = nil
	stopLockPos = nil
	if releaseAutoStopBrake then pcall(releaseAutoStopBrake) end
	if clearForce ~= false then CFG.On.forcestop = false end
end

refreshAnyFeature = function()
	anyFeatureOn = CFG.On.custombhop or CFG.On.customspeed or CFG.On.customjump
		or CFG.On.infjump or CFG.On.autostop or CFG.On.forcestop
		or CFG.On.nospread or CFG.On.noclip or CFG.On.flyvertical or CFG.On.fallmap
		or flyUpHeld or flyDownHeld
		or CFG.On.friendly or CFG.On.servervis or CFG.On.minify
		or CFG.Floor or (CFG.XRay or 0) > 0
end

local function isStopping()
	if os.clock() < spawnUnlockUntil then return false end
	if CFG.On.forcestop then return true end
	if CFG.On.autostop and (autoStopActive or os.clock() < stopHoldUntil) then return true end
	return false
end

-- V52 regression fix: movement suppression callers use wantMoveBlock(),
-- while the V52 rebuild retained the predicate under the name isStopping().
-- Keep one canonical predicate so render/input hooks never call nil.
local function wantMoveBlock()
	return isStopping()
end

local MOVE_KEYS = {
	[Enum.KeyCode.W] = true,
	[Enum.KeyCode.A] = true,
	[Enum.KeyCode.S] = true,
	[Enum.KeyCode.D] = true,
	[Enum.KeyCode.Up] = true,
	[Enum.KeyCode.Down] = true,
	[Enum.KeyCode.Left] = true,
	[Enum.KeyCode.Right] = true,
	[Enum.KeyCode.Thumbstick1] = true,
}
-- Movement input blocking is installed in independent pieces. A failed hook
-- must not mark the whole system as installed; missing pieces are retried.
local MOVE_SINK_ACTION = "PB_AUTOSTOP_MOVE_SINK"
local MOVE_SINK_PRIORITY = 10000
local MOVE_INPUTS = {
	Enum.KeyCode.W, Enum.KeyCode.A, Enum.KeyCode.S, Enum.KeyCode.D,
	Enum.KeyCode.Up, Enum.KeyCode.Down, Enum.KeyCode.Left, Enum.KeyCode.Right,
	Enum.KeyCode.Thumbstick1,
}
local KEYBOARD_MOVE_KEYS = {
	[Enum.KeyCode.W] = true, [Enum.KeyCode.A] = true,
	[Enum.KeyCode.S] = true, [Enum.KeyCode.D] = true,
	[Enum.KeyCode.Up] = true, [Enum.KeyCode.Down] = true,
	[Enum.KeyCode.Left] = true, [Enum.KeyCode.Right] = true,
}
local KEYBOARD_MOVE_LIST = {
	Enum.KeyCode.W, Enum.KeyCode.A, Enum.KeyCode.S, Enum.KeyCode.D,
	Enum.KeyCode.Up, Enum.KeyCode.Down, Enum.KeyCode.Left, Enum.KeyCode.Right,
}
local moveSinkBound = false
local moveWrappedMethods = setmetatable({}, { __mode = "k" })
local moveHookedHumanoids = setmetatable({}, { __mode = "k" })
local lastMoveHookAttempt = 0

local moveSuppressionActive = false
local moveSuppressionWasActive = false
local deferredMoveKeys = {}
local syntheticKeyUpPending = {}
local moveOriginalIsKeyDown = nil
local moveKeyReleaseCount = 0
local moveVirtualMode = "NO"
local executorKeyRelease = nil
local moveVirtualInputManager = nil

pcall(function()
    executorKeyRelease = ENV.keyrelease or _G.keyrelease
    if typeof(executorKeyRelease) == "function" then moveVirtualMode = "EX" end
end)
pcall(function()
    local candidate = game:GetService("VirtualInputManager")
    if candidate and typeof(candidate.SendKeyEvent) == "function" then
        moveVirtualInputManager = candidate
        if moveVirtualMode == "NO" then moveVirtualMode = "VIM" end
    end
end)

local MOVE_VK = {
    [Enum.KeyCode.W] = 0x57, [Enum.KeyCode.A] = 0x41,
    [Enum.KeyCode.S] = 0x53, [Enum.KeyCode.D] = 0x44,
    [Enum.KeyCode.Up] = 0x26, [Enum.KeyCode.Down] = 0x28,
    [Enum.KeyCode.Left] = 0x25, [Enum.KeyCode.Right] = 0x27,
}

local function sendVirtualMoveKeyUp(key)
    local vk = MOVE_VK[key]
    local ok, err = false, nil
    if vk and typeof(executorKeyRelease) == "function" then
        local result
        ok, result = pcall(executorKeyRelease, vk)
        if ok and result ~= false then moveVirtualMode = "EX"; return true end
        err = result
    end
    if moveVirtualInputManager then
        ok, err = pcall(function()
            moveVirtualInputManager:SendKeyEvent(false, key, false, game)
        end)
        if ok then moveVirtualMode = "VIM"; return true end
        moveVirtualInputManager = nil
    end
    moveVirtualMode = "NO"
    return false, tostring(err or "key-release API unavailable")
end

local function scheduleSyntheticKeyUp(key)
    if not KEYBOARD_MOVE_KEYS[key] or syntheticKeyUpPending[key] then return false end
    syntheticKeyUpPending[key] = true
    local ok = sendVirtualMoveKeyUp(key)
    if not ok then
        syntheticKeyUpPending[key] = nil
        return false
    end
    moveKeyReleaseCount += 1
    task.delay(0.15, function()
        if syntheticKeyUpPending[key] then syntheticKeyUpPending[key] = nil end
    end)
    return true
end

local function rawMoveKeyDown(key)
    if typeof(moveOriginalIsKeyDown) == "function" then
        local ok, value = pcall(moveOriginalIsKeyDown, UIS, key)
        if ok then return value == true end
    end
    local ok, value = pcall(function() return UIS:IsKeyDown(key) end)
    return ok and value == true
end

local function syncMoveKeySuppression()
    local shouldSuppress = wantMoveBlock()
    local now = os.clock()
    moveSuppressionActive = shouldSuppress
    if shouldSuppress then
        -- A physically held key can remain down after one synthetic release.
        -- Re-issue KeyUp for every movement key at 20 Hz while the stop is active,
        -- even when UIS:IsKeyDown is masked by our own hook. The CAS sink and
        -- PlayerModule/Step hooks independently prevent a new Begin from moving.
        if (not moveSuppressionWasActive) or (now - moveHookState.moveKeyUpSweepAt >= 0.05) then
            moveHookState.moveKeyUpSweepAt = now
            for _, key in ipairs(KEYBOARD_MOVE_LIST) do
                -- Release only keys that are actually held or whose Begin was
                -- intercepted by our CAS sink. This keeps the 20 Hz recovery
                -- sweep without emitting eight unnecessary KeyUp events each pass.
                if deferredMoveKeys[key] or rawMoveKeyDown(key) then
                    local ok = sendVirtualMoveKeyUp(key)
                    if ok then moveKeyReleaseCount += 1 end
                end
            end
        end
        moveSuppressionWasActive = true
    else
        moveSuppressionWasActive = false
        moveHookState.moveKeyUpSweepAt = 0
        for key in pairs(deferredMoveKeys) do deferredMoveKeys[key] = nil end
        for key in pairs(syntheticKeyUpPending) do syntheticKeyUpPending[key] = nil end
        if restoreStopCharacter then pcall(restoreStopCharacter) end
    end
end

-- Sink movement presses while stopped and deliver key-up events to game listeners.
-- A single synthetic key-up at stop entry clears game-side cached WASD state; no
-- synthetic key-down is emitted on exit, avoiding phantom movement.
local function moveSinkCallback(_, inputState, inputObject)
    local key = inputObject and inputObject.KeyCode
    -- Always let KeyUp/Cancel reach game listeners. In particular, synthetic
    -- KeyUp at the stop edge must clear the game's cached movement-key state.
    if inputState == Enum.UserInputState.End or inputState == Enum.UserInputState.Cancel then
        if key ~= nil then deferredMoveKeys[key] = nil end
        return Enum.ContextActionResult.Pass
    end
    if not wantMoveBlock() then return Enum.ContextActionResult.Pass end
    if KEYBOARD_MOVE_KEYS[key] and inputState == Enum.UserInputState.Begin then
        deferredMoveKeys[key] = true
    end
    return Enum.ContextActionResult.Sink
end

local function wrapMoveMethods(obj)
	if typeof(obj) ~= "table" then return false end
	local names = { "GetMoveVector", "getMoveVector", "GetMoveVector2" }
	local wrappedAny = false
	local state = moveWrappedMethods[obj]
	if not state then
		state = {}
		moveWrappedMethods[obj] = state
	end
	for _, name in ipairs(names) do
		if not state[name] then
			local original
			original = rawget(obj, name) or obj[name]
			if typeof(original) == "function" then
				local ok = pcall(function()
					obj[name] = function(...)
						if wantMoveBlock() then return Vector3.zero end
						return original(...)
					end
				end)
				if ok and typeof(obj[name]) == "function" then
					state[name] = true
					wrappedAny = true
				end
			end
		end
	end

	local active = obj.activeController or obj.ActiveController
	if typeof(active) == "table" and active ~= obj then
		local activeState = moveWrappedMethods[active]
		if not activeState then
			activeState = {}
			moveWrappedMethods[active] = activeState
		end
		for _, name in ipairs({ "GetMoveVector", "getMoveVector" }) do
			if not activeState[name] then
				local original
				original = rawget(active, name) or active[name]
				if typeof(original) == "function" then
					local ok = pcall(function()
						active[name] = function(...)
							if wantMoveBlock() then return Vector3.zero end
							return original(...)
						end
					end)
					if ok and typeof(active[name]) == "function" then
						activeState[name] = true
						wrappedAny = true
					end
				end
			end
		end
	end
	return wrappedAny
end

local function installMoveKeyBlock(force)
	local now = os.clock()
	if not force and now - lastMoveHookAttempt < 1 then return end
	lastMoveHookAttempt = now

	-- High-priority pass-through keeps input state synchronized; output is blocked below.
	if not moveSinkBound then
		local ok = pcall(function()
			CAS:BindActionAtPriority(
				MOVE_SINK_ACTION,
				moveSinkCallback,
				false,
				MOVE_SINK_PRIORITY,
				unpack(MOVE_INPUTS)
			)
		end)
		if ok then moveSinkBound = true end
	end

	local hf = hookfunction or ENV.hookfunction
	if typeof(hf) == "function" then
		if not moveHookState.isKeyDown then
			local original
			local ok = pcall(function()
				original = hf(UIS.IsKeyDown, function(self, key)
					if wantMoveBlock() and MOVE_KEYS[key] then return false end
					return original(self, key)
				end)
			end)
			if ok and typeof(original) == "function" then
				moveOriginalIsKeyDown = original
				moveHookState.isKeyDown = true
			end
		end

		if not moveHookState.getKeysPressed then
			local original
			local ok = pcall(function()
				original = hf(UIS.GetKeysPressed, function(self)
					local keys = original(self)
					if not wantMoveBlock() or typeof(keys) ~= "table" then return keys end
					local filtered = {}
					for i = 1, #keys do
						local entry = keys[i]
						if not (entry and MOVE_KEYS[entry.KeyCode]) then
							filtered[#filtered + 1] = entry
						end
					end
					return filtered
				end)
			end)
			if ok and typeof(original) == "function" then
				moveHookState.getKeysPressed = true
			end
		end

		-- IMPORTANT: Do not hook Humanoid:Move globally. Roblox exposes this as a
		-- shared engine method; hookfunction on one instance can affect every
		-- Humanoid using that method on this client. Auto Stop uses the local
		-- PlayerModule input path and hardLockRoot()'s local-Humanoid fallback.

	end

	-- PlayerModule may not exist when the script first starts. Retry later;
	-- wrappedMethods prevents wrapping the same function more than once.
	pcall(function()
		local scripts = LP:FindFirstChild("PlayerScripts")
		local playerModule = scripts and (scripts:FindFirstChild("PlayerModule")
			or scripts:FindFirstChild("PlayerModule", true))
		if not playerModule then return end
		local ok, module = pcall(require, playerModule)
		if not ok or typeof(module) ~= "table" then return end
		local controls = module
		if typeof(module.GetControls) == "function" then
			local okControls, result = pcall(function() return module:GetControls() end)
			if okControls and typeof(result) == "table" then controls = result end
		elseif typeof(module.controls) == "table" then
			controls = module.controls
		end
		local wrapped = wrapMoveMethods(controls)
		if typeof(controls.GetActiveController) == "function" then
			local okController, controller = pcall(function()
				return controls:GetActiveController()
			end)
			if okController and wrapMoveMethods(controller) then wrapped = true end
		end
		if wrapped then moveHookState.playerModule = true end
	end)
end

-- Track real key state; repeated synthetic KeyUp is issued while Auto Stop is active.
ENV.PB_MOVE_BEGIN_CONN = UIS.InputBegan:Connect(function(input)
	if SESSION ~= ENV.PB_SESSION or not moveSuppressionActive then return end
	local key = input and input.KeyCode
	if not KEYBOARD_MOVE_KEYS[key] then return end
	deferredMoveKeys[key] = true
end)
ENV.PB_MOVE_END_CONN = UIS.InputEnded:Connect(function(input)
    if SESSION ~= ENV.PB_SESSION then return end
    local key = input and input.KeyCode
    if not KEYBOARD_MOVE_KEYS[key] then return end
    deferredMoveKeys[key] = nil
end)

local function countDeferredMoveKeys()
	local count = 0
	for _ in pairs(deferredMoveKeys) do count += 1 end
	return count
end

local function needsStepRewrite()
	if os.clock() < spawnUnlockUntil then return false end
	return isStopping()
		or CFG.On.autostop
		or CFG.On.custombhop or CFG.On.customspeed or CFG.On.customjump
		or CFG.On.infjump or wantNoclip() or CFG.Floor == true
        or pendingCustomJumpUndo or pendingCustomBhopUndo or pendingCustomSpeedReset
end

-- V71: no locally-created safety platform. Fall protection is performed by
-- the local movement solver against real collidable surfaces returned by Raycast.
local floorPart = nil
ENV.PB_FLOOR_API = {} -- keep helper functions off the crowded main chunk (Luau 200-local limit)

ENV.PB_FLOOR_API.disableSafetyFloor = function()
    floorLockY = nil
    lastFloorX, lastFloorZ = nil, nil
    lastSafeFloorProbeAt = 0
end

local function getChar()
	local chars = workspace:FindFirstChild("Characters")
	if chars then
		local c = chars:FindFirstChild(LP.Name)
		if c then return c end
	end
	return LP.Character
end
local function getRoot()
	local char = getChar()
	if not char then return nil end
	return char:FindFirstChild("Collide") or char:FindFirstChild("HumanoidRootPart") or char.PrimaryPart
end

-- V73: vertical noclip must disable the local rig's actual collider while a
-- vertical key is held. AdminNoclip alone is only an attribute and does not
-- guarantee that local BasePart collisions are disabled.
local flyCollisionParts = {}
local flyCollisionCharacter = nil
local lastFlyStepAt = 0
local function restoreFlyCollision()
    for part, originalCanCollide in pairs(flyCollisionParts) do
        if part and part.Parent then
            pcall(function() part.CanCollide = originalCanCollide end)
        end
    end
    if table.clear then table.clear(flyCollisionParts) else
        for part in pairs(flyCollisionParts) do flyCollisionParts[part] = nil end
    end
    flyCollisionCharacter = nil
    lastFlyStepAt = 0
end

local function syncFlyCollision()
    local active = CFG.On.flyvertical == true and getFlyDirection() ~= 0
    if not active then
        if next(flyCollisionParts) ~= nil then restoreFlyCollision() end
        lastFlyStepAt = 0
        return
    end

    local char = getChar()
    if char ~= flyCollisionCharacter then
        restoreFlyCollision()
        flyCollisionCharacter = char
    end
    if not char then return end

    for _, obj in ipairs(char:GetDescendants()) do
        if obj:IsA("BasePart") then
            if flyCollisionParts[obj] == nil then
                flyCollisionParts[obj] = obj.CanCollide
            end
            if obj.CanCollide then
                pcall(function() obj.CanCollide = false end)
            end
        end
    end
end

local autoStopBrakeActive = false

releaseAutoStopBrake = function()
    -- V58 has no external VectorForce actuator. Clear legacy V56 objects from
    -- the local rig only; the custom s.dr solver is the single braking path.
    local char = getChar()
    if char then
        for _, obj in ipairs(char:GetDescendants()) do
            if obj.Name == "PB_AutoStopPlanarBrake" or obj.Name == "PB_AutoStopBrakeAttachment" then
                pcall(function() obj:Destroy() end)
            end
        end
    end
    autoStopBrakeActive = false
    CFG.AutoStopSpeed = 0
end

local function updateAutoStopBrake()
    -- Telemetry only. Do not overwrite solver-output speed with AssemblyLinearVelocity:
    -- this game advances movement through s.dr.Step and the two values can differ.
    if not wantMoveBlock() then
        autoStopBrakeActive = false
        CFG.AutoStopSpeed = 0
        return
    end
    autoStopBrakeActive = moveHookState.solverStopApplied == true
end

local function getTeamOf(obj)
	if not obj then return nil end
	local t
	pcall(function() t = obj:GetAttribute("Team") end)
	if t ~= nil and t ~= "" and t ~= "None" then return tostring(t) end
	local plr = nil
	pcall(function()
		plr = obj:IsA("Player") and obj or Players:FindFirstChild(obj.Name)
	end)
	if plr then
		t = plr:GetAttribute("Team")
		if t ~= nil and t ~= "" and t ~= "None" then return tostring(t) end
		local team
		pcall(function() team = plr.Team end)
		if team then return tostring(team.Name) end
		local neutral = true
		pcall(function() neutral = plr.Neutral end)
		if neutral == false then
			local color
			pcall(function() color = plr.TeamColor end)
			if color then return "TeamColor:" .. tostring(color.Name) end
		end
	end
	return nil
end

local function isDeadOrProtected(char, cachedHumanoid, cachedPlayer)
	if not char or not char.Parent then return true end
	local plr = cachedPlayer or Players:FindFirstChild(char.Name)
	if plr then
		if plr:GetAttribute("IsDead") == true or plr:GetAttribute("Protected") == true then return true end
		local hp = plr:GetAttribute("Health")
		if typeof(hp) == "number" and hp <= 0 then return true end
	end
	if char:GetAttribute("Protected") == true or char:GetAttribute("IsDead") == true then return true end
	local chp = char:GetAttribute("Health")
	if typeof(chp) == "number" and chp <= 0 then return true end
	-- The target cache already searched the model once; do not recursively
	-- search again on every 20 Hz scan when a game rig has no Humanoid.
	local hum = cachedHumanoid
	if hum and (hum.Health <= 0 or hum:GetState() == Enum.HumanoidStateType.Dead) then return true end
	return false
end

local function isTeammateChar(char)
	if not char or char.Name == LP.Name then return true end
	local myT, ot = getTeamOf(LP), getTeamOf(char)
	-- Penablox is team-based: fail closed when either side's team is unresolved.
	-- Auto Stop may target only a player whose team is positively identified
	-- and differs from the local player's team. Never assume FFA.
	if myT == nil or ot == nil then return true end
	return myT == ot
end

local function rebuildFilter()
    local list = {}
    local myChar = getChar()
    if myChar then list[#list + 1] = myChar end
    if floorPart then list[#list + 1] = floorPart end
    paramsQ.FilterDescendantsInstances = list
    paramsSolid.FilterDescendantsInstances = list
end

-- Cached target-part lookup. Character hierarchy is stable for most of a life;
-- refresh periodically instead of performing recursive lookups on every 15Hz scan. Weak keys allow removed character models to be collected.
ENV.PB_TARGET_PART_CACHE = setmetatable({}, { __mode = "k" })
ENV.PB_GET_TARGET_INFO = function(enemyChar)
    if not enemyChar or not enemyChar.Parent then return nil end
    local cache = ENV.PB_TARGET_PART_CACHE
    local now = os.clock()
    local info = cache[enemyChar]
    if info then
        local age = now - (info.updatedAt or 0)
        local headOk = info.head and info.head.Parent and info.head:IsDescendantOf(enemyChar)
        local rootOk = info.root and info.root.Parent and info.root:IsDescendantOf(enemyChar)
        local bodyOk = info.body == nil or (info.body.Parent and info.body:IsDescendantOf(enemyChar))
        local humOk = info.humanoid == nil or (info.humanoid.Parent and info.humanoid:IsDescendantOf(enemyChar))
        local refreshInterval = (headOk and rootOk and bodyOk and humOk) and 0.40 or 0.12
        if age < refreshInterval then return info end
    end

    local skin = enemyChar:FindFirstChild("VisualSkin")
    local head = skin and skin:FindFirstChild("Head")
    if not (head and head:IsA("BasePart")) then
        head = enemyChar:FindFirstChild("Head", true)
    end
    if not (head and head:IsA("BasePart")) then head = nil end

    local root = enemyChar:FindFirstChild("Collide")
    if not (root and root:IsA("BasePart")) then root = enemyChar.PrimaryPart end
    if not (root and root:IsA("BasePart")) then root = enemyChar:FindFirstChild("HumanoidRootPart", true) end
    if not (root and root:IsA("BasePart")) then root = enemyChar:FindFirstChild("RootPart", true) end
    if not (root and root:IsA("BasePart")) then root = nil end

    local body = nil
    for _, partName in ipairs({ "UpperTorso", "Upper Torso", "Torso", "Chest", "Body", "LowerTorso", "Lower Torso" }) do
        local candidate = enemyChar:FindFirstChild(partName, true)
        if candidate and candidate:IsA("BasePart") and candidate ~= head then
            body = candidate
            break
        end
    end
    if not body and root and root ~= head then body = root end

    info = {
        head = head,
        body = body,
        root = root,
        humanoid = enemyChar:FindFirstChildWhichIsA("Humanoid", true),
        player = Players:FindFirstChild(enemyChar.Name),
        updatedAt = now,
        team = nil,
        teamUpdatedAt = 0,
    }
    cache[enemyChar] = info
    return info
end

-- Estimate visible head area with nine deterministic probes. The slider accepts
-- every integer 1..100; measured exposure has 9-sample resolution (~11.1%).
local function getHeadExposurePercent(enemyChar, head, origin, requiredExposure)
    if not (head and head.Parent and head:IsDescendantOf(enemyChar)) then return 0, false end
    requiredExposure = math.clamp(tonumber(requiredExposure) or 30, 1, 100)
    local cf, sz = head.CFrame, head.Size
    -- Spread the grid toward the outer head area so a narrow exposed edge
    -- is less likely to fall between the sample points.
    local rx = cf.RightVector * (sz.X * 0.33)
    local uy = cf.UpVector * (sz.Y * 0.33)
    local center = head.Position
    -- FAKESCRIPT compatibility: count only accessories physically fitted close
    -- to the head, not backpacks/weapons elsewhere on the rig. This recovers the
    -- old edge-of-cover detection without allowing the torso to substitute for
    -- a hidden head.
    local function isHeadAccessoryPart(part)
        if not part or not part:IsA("BasePart") then return false end
        if not part:IsDescendantOf(enemyChar) then return false end
        local accessory = part:FindFirstAncestorOfClass("Accessory")
        if not accessory then return false end
        local handle = accessory:FindFirstChild("Handle")
        if not (handle and handle:IsA("BasePart")) then handle = part end
        local headRadius = math.max(head.Size.Magnitude * 0.65, 0.75)
        return (handle.Position - head.Position).Magnitude <= headRadius
    end
    local function isVisibleHeadHit(instance)
        return instance == head
            or instance:IsDescendantOf(head)
            or isHeadAccessoryPart(instance)
    end
    local function sampleVisible(pos)
        local to = pos - origin
        if to.Magnitude < 1e-4 then return false end
        local hit = workspace:Raycast(origin, to, paramsQ)
        if hit then
            return isVisibleHeadHit(hit.Instance)
        end
        -- Only pay for the collision-respecting fallback when the chosen
        -- visual head is non-queryable. Queryable heads never need a second ray.
        if head.CanQuery == false then
            local solidHit = workspace:Raycast(origin, to, paramsSolid)
            if solidHit then
                return isVisibleHeadHit(solidHit.Instance)
            end
            -- A non-queryable head cannot be treated as visible merely because
            -- Raycast returned nil: a manually placed wall may also be
            -- non-queryable. Ask the camera for visual occluders; fail closed if
            -- that API is unavailable or errors.
            local camera = workspace.CurrentCamera
            if camera then
                local okObscure, blockers = pcall(function()
                    return camera:GetPartsObscuringTarget({ pos }, { enemyChar, getChar() })
                end)
                if okObscure and type(blockers) == "table" then
                    return #blockers == 0
                end
            end
            return false
        end
        return false
    end

    local samples = {
        center,
        center + rx, center - rx,
        center + uy, center - uy,
        center + rx + uy, center - rx + uy,
        center + rx - uy, center - rx - uy,
    }
    local visible = 0
    for i = 1, 9 do
        if sampleVisible(samples[i]) then visible += 1 end
        local pct = math.floor((visible * 100 / 9) + 0.5)
        if pct >= requiredExposure then return pct, true end
        local maxPossible = math.floor(((visible + 9 - i) * 100 / 9) + 0.5)
        if maxPossible < requiredExposure then return pct, false end
    end
    return math.floor((visible * 100 / 9) + 0.5), false
end

-- Wallbang fallback is deliberately fail-closed. Standard Wallbang accepts
-- one known thin blocker; AWall accepts a bounded chain only while the live
-- InfWallbang modifier is present. In both cases the ray must reach the enemy
-- after excluding the penetrated blocker(s). A direct enemy hit is NOT a way
-- around HeadVisiblePct: direct visibility is evaluated by the nine head probes.
local WALLBANG_MATERIAL_LIMITS = {
    [Enum.Material.Glass] = 5.0,
    [Enum.Material.Wood] = 3.25,
    [Enum.Material.WoodPlanks] = 3.25,
    [Enum.Material.Plastic] = 2.5,
    [Enum.Material.SmoothPlastic] = 2.5,
    [Enum.Material.Fabric] = 1.5,
}

local function isPotentialWallbangTarget(origin, targetPos, enemyChar)
    local to = targetPos - origin
    local distance = to.Magnitude
    if distance < 1e-4 or distance > 180 then return false end

    local infiniteWallbang = CFG.AutoStopAWall == true
        and ENV.PB_AWALL_STATE.hasInfWallbangModifier()
    if not infiniteWallbang and CFG.AutoStopWallbang ~= true then return false end

    local exclusions = {}
    local baseExclusions = paramsQ.FilterDescendantsInstances
    if type(baseExclusions) == "table" then
        for i = 1, #baseExclusions do
            exclusions[#exclusions + 1] = baseExclusions[i]
        end
    end

    local traceParams = RaycastParams.new()
    traceParams.FilterType = Enum.RaycastFilterType.Exclude
    traceParams.IgnoreWater = true
    pcall(function() traceParams.RespectCanCollide = false end)

    local penetrated = 0
    local maxPenetrations = infiniteWallbang and 6 or 1
    -- Up to eight ray hops also let non-collidable query decorations be skipped,
    -- while keeping worst-case raycast cost bounded.
    for _ = 1, 8 do
        traceParams.FilterDescendantsInstances = exclusions
        local hit = workspace:Raycast(origin, to, traceParams)
        if not hit or not hit.Instance then return false end

        local instance = hit.Instance
        if instance:IsDescendantOf(enemyChar) then
            -- At least one real blocker must have been crossed. A straight hit
            -- on the enemy belongs to head-exposure logic, not wallbang logic.
            return penetrated > 0
        end

        if not instance:IsA("BasePart") then return false end
        exclusions[#exclusions + 1] = instance

        if instance.CanCollide == true then
            penetrated += 1
            if penetrated > maxPenetrations then return false end

            if not infiniteWallbang then
                local maxThickness = WALLBANG_MATERIAL_LIMITS[instance.Material]
                if not maxThickness then return false end
                local localDirection = instance.CFrame:VectorToObjectSpace(to.Unit)
                local estimatedThickness = math.abs(localDirection.X) * instance.Size.X
                    + math.abs(localDirection.Y) * instance.Size.Y
                    + math.abs(localDirection.Z) * instance.Size.Z
                if estimatedThickness > maxThickness then return false end
            end
        end
    end

    return false
end

local function getBestAimPart(info, cam, range)
    if not (info and info.head and info.head.Parent) then return nil, -1, math.huge end
    local origin = cam.CFrame.Position
    local range2 = range * range
    local bestPart, bestDot, bestDist = nil, -1, math.huge
    -- Auto Stop's visibility contract is head-only. The body must never be
    -- used as a substitute aim/visibility point: this caused false stops when
    -- the torso was visible around a corner while the head stayed behind cover.
    local aimParts = { info.head }
    for _, part in ipairs(aimParts) do
        local delta = part.Position - origin
        local d2 = delta:Dot(delta)
        if d2 > 0.5 and d2 <= range2 then
            local dist = math.sqrt(d2)
            local dot = cam.CFrame.LookVector:Dot(delta / dist)
            if dot > bestDot then
                bestPart, bestDot, bestDist = part, dot, dist
            end
        end
    end
    -- Restore FAKESCRIPT's wider head-only acquisition cone. The far threshold
    -- is slightly wider to compensate for angular error at long range; body
    -- parts are still never substituted for the head.
    local threshold = bestDist > 140 and 0.68 or 0.74
    if not bestPart or bestDot < threshold then return nil, bestDot, bestDist end
    return bestPart, bestDot, bestDist
end

moveHookState.getCharacterPartExposurePercent = function(enemyChar, part, origin, requiredExposure)
    if not (part and part.Parent and part:IsDescendantOf(enemyChar)) then return 0, false end
    requiredExposure = math.clamp(tonumber(requiredExposure) or 55, 1, 100)
    local cf, sz = part.CFrame, part.Size
    local rx = cf.RightVector * (sz.X * 0.30)
    local uy = cf.UpVector * (sz.Y * 0.30)
    local center = part.Position
    local samples = {
        center, center + rx, center - rx, center + uy, center - uy,
        center + rx + uy, center - rx + uy,
        center + rx - uy, center - rx - uy,
    }
    local visible = 0
    for i = 1, #samples do
        local delta = samples[i] - origin
        if delta.Magnitude > 1e-4 then
            local hit = workspace:Raycast(origin, delta, paramsQ)
            if hit and hit.Instance and hit.Instance:IsDescendantOf(enemyChar) then
                visible += 1
            end
        end
        local pct = math.floor((visible * 100 / #samples) + 0.5)
        if pct >= requiredExposure then return pct, true end
        local maxPossible = math.floor(((visible + #samples - i) * 100 / #samples) + 0.5)
        if maxPossible < requiredExposure then return pct, false end
    end
    return math.floor((visible * 100 / #samples) + 0.5), false
end

local targetRoster = {}
local targetRosterFolder = nil
local targetRosterRefreshAt = 0
local TARGET_ROSTER_INTERVAL = 1 / 144 -- refresh roster more often during fast lateral passes; metadata remains cached

local function refreshTargetRoster(chars)
    local now = os.clock()
    if targetRosterFolder == chars and now < targetRosterRefreshAt then return end
    targetRosterFolder = chars
    targetRosterRefreshAt = now + TARGET_ROSTER_INTERVAL
    table.clear(targetRoster)

    local myTeam = getTeamOf(LP)
    if myTeam == nil then
        lastHitName = "local-team-unknown"
        return
    end
    for _, char in ipairs(chars:GetChildren()) do
        if char.Name ~= LP.Name and char.Name ~= "PlantedBomb" then
            local info = ENV.PB_GET_TARGET_INFO(char)
            if info and info.head and info.root and info.head.Parent and info.root.Parent then
                if now - (info.teamUpdatedAt or 0) >= 0.65 then
                    info.team = getTeamOf(info.player or char)
                    info.teamUpdatedAt = now
                end
                local enemyTeam = info.team
                if enemyTeam ~= nil and enemyTeam ~= myTeam
                    and not isDeadOrProtected(char, info.humanoid, info.player) then
                    targetRoster[#targetRoster + 1] = { info = info, char = char }
                end
            end
        end
    end
end

-- Estimate real horizontal movement even when the game/executor changes the
-- character CFrame directly and AssemblyLinearVelocity stays near zero.
-- Kept on moveHookState to avoid adding main-chunk locals near Luau's register cap.
moveHookState.getAutoStopMotionProfile = function(myRoot, now)
    if not (myRoot and myRoot.Parent) then return Vector3.zero, 0 end
    local pos = myRoot.Position
    local actual = Vector3.zero
    pcall(function()
        local v = myRoot.AssemblyLinearVelocity
        actual = Vector3.new(v.X, 0, v.Z)
    end)

    -- Keep a short position history instead of using a single 8ms delta.
    -- This avoids alternating zero/oversized estimates when CFrame movement
    -- updates at 60Hz but acquisition can be sampled at up to 180Hz.
    local history = moveHookState.autoStopMotionHistory
    if not history then
        history = {}
        moveHookState.autoStopMotionHistory = history
    end
    history[#history + 1] = { at = now, pos = pos }
    while #history > 1 and (now - history[1].at) > 0.12 do
        table.remove(history, 1)
    end

    local anchor = nil
    for i = 1, #history do
        local age = now - history[i].at
        if age >= 0.020 and age <= 0.090 then anchor = history[i] end
    end
    local estimated = Vector3.zero
    if anchor then
        local dt = now - anchor.at
        if dt >= 0.018 and dt <= 0.12 then
            local delta = pos - anchor.pos
            estimated = Vector3.new(delta.X / dt, 0, delta.Z / dt)
        end
    end

    -- Reject implausible position jitter, but prefer the measured trajectory
    -- whenever velocity is absent or points in a materially different direction.
    local velocity = actual
    local actualSpeed = actual.Magnitude
    local estimatedSpeed = estimated.Magnitude
    if estimatedSpeed >= 18 and estimatedSpeed <= 900 then
        if actualSpeed < 18 then
            velocity = estimated
        else
            local directionAgreement = actual.Unit:Dot(estimated.Unit)
            if directionAgreement < 0.55
                or estimatedSpeed > actualSpeed * 1.25
                or estimatedSpeed < actualSpeed * 0.55 then
                velocity = estimated
            else
                velocity = actual * 0.60 + estimated * 0.40
            end
        end
    elseif actualSpeed < 18 and estimatedSpeed >= 3 and estimatedSpeed < 900 then
        velocity = estimated
    end

    moveHookState.autoStopMotionPosition = pos
    moveHookState.autoStopMotionAt = now
    return velocity, velocity.Magnitude
end

-- Fast-pass prediction is deliberately permissive, but it is never a substitute
-- for head visibility. It predicts the closest horizontal approach over a longer
-- window so the stop can engage BEFORE the player has already passed the enemy.
moveHookState.isRapidPassCandidate = function(info, myRoot, myVelocity, mySpeed)
    if mySpeed < 18 or not (info and info.root and info.root.Parent and myRoot and myRoot.Parent) then
        return false, math.huge, math.huge
    end

    local enemyVelocity = Vector3.zero
    pcall(function()
        local v = info.root.AssemblyLinearVelocity
        enemyVelocity = Vector3.new(v.X, 0, v.Z)
    end)
    local delta = info.root.Position - myRoot.Position
    local relativePosition = Vector3.new(delta.X, 0, delta.Z)
    local relativeVelocity = enemyVelocity - Vector3.new(myVelocity.X, 0, myVelocity.Z)
    local relativeSpeed2 = relativeVelocity:Dot(relativeVelocity)
    if relativeSpeed2 < 400 then return false, math.huge, math.huge end

    -- Wider predictive window for high-speed passes: check both upcoming and recently crossed paths.
    -- The backward window catches a target crossed between two rendered frames.
    local futureWindow = math.clamp(0.24 + (mySpeed - 18) * 0.00040, 0.24, 0.52)
    local pastWindow = math.clamp(0.18 + (mySpeed - 18) * 0.00042, 0.18, 0.50)
    local captureRadius = math.clamp(19 + (mySpeed - 18) * 0.045, 19, 52)
    local verticalGap = math.abs(delta.Y)
    -- Bhop/Infinite Jump can put the local root above the target during a rush.
    -- Keep a wider vertical lane for that requested movement profile; head LOS
    -- still has to pass, so this does not accept a body-only/hidden-head target.
    local verticalTolerance = (CFG.On.custombhop == true or CFG.On.infjump == true) and 48 or 26
    if verticalGap > verticalTolerance then return false, math.huge, math.huge end

    local rawTime = -relativePosition:Dot(relativeVelocity) / relativeSpeed2
    local currentlyClose = relativePosition.Magnitude <= captureRadius * 0.85
    if rawTime < -pastWindow and not currentlyClose then
        return false, math.huge, math.huge
    end
    if rawTime > futureWindow and not currentlyClose then
        return false, math.huge, math.huge
    end

    local closestTime = math.clamp(rawTime, -pastWindow, futureWindow)
    local closestOffset = relativePosition + relativeVelocity * closestTime
    local horizontalMiss = closestOffset.Magnitude
    if horizontalMiss > captureRadius then
        return false, horizontalMiss, math.abs(closestTime)
    end

    return true, horizontalMiss, math.abs(closestTime)
end

moveHookState.buildAutoStopCheckIndices = function(candidates, checkLimit, speed)
    local normalCount = 0
    for i = 1, #candidates do
        if candidates[i].standardAim then normalCount += 1 else break end
    end
    local checkIndices = {}
    -- At high speed reserve half the checks for ordinary aim acquisition and
    -- half for pass-only targets. If one group is small, unused slots go to the other.
    local normalSlots = math.min(normalCount, speed >= 45 and math.ceil(checkLimit / 2) or checkLimit)
    for i = 1, normalSlots do checkIndices[#checkIndices + 1] = i end
    local rapidStart = normalCount + 1
    local rapidSlots = math.min(math.max(0, checkLimit - #checkIndices), #candidates - normalCount)
    for i = 0, rapidSlots - 1 do checkIndices[#checkIndices + 1] = rapidStart + i end
    local nextNormal = normalSlots + 1
    while #checkIndices < checkLimit and nextNormal <= normalCount do
        checkIndices[#checkIndices + 1] = nextNormal
        nextNormal += 1
    end
    return checkIndices
end

local function hasTargetableEnemy()
    moveHookState.autoStopDetectedTarget = nil
    moveHookState.autoStopDetectedRapid = false
    moveHookState.autoStopDetectedPassTime = 0
    local chars = workspace:FindFirstChild("Characters")
    if not chars then lastHitName = "no-characters-folder"; return false end
    local myRoot = getRoot()
    if not myRoot then lastHitName = "no-local-root"; return false end
    local cam = workspace.CurrentCamera
    if not cam then lastHitName = "no-camera"; return false end

    -- Keep movement sampling alive even when there are temporarily no enemy
    -- candidates, so the first frame an enemy enters range already knows speed.
    local myVelocity, mySpeed = moveHookState.getAutoStopMotionProfile(myRoot, os.clock())
    refreshTargetRoster(chars)
    if #targetRoster == 0 then
        if lastHitName ~= "local-team-unknown" then lastHitName = "no-enemy-roster" end
        return false
    end

    local eye = cam.CFrame.Position
    local myPos = myRoot.Position
    local range = tonumber(CFG.AutoStopRange) or 350
    local range2 = range * range
    local candidates = {}
    -- During fast movement, spend more raycast slots so a nearby passer is not
    -- starved behind hidden/high-dot players in the rotating candidate list.
    local CHECK_LIMIT = mySpeed >= 160 and 16 or (mySpeed >= 45 and 10 or 5)
    local targetableInCone = 0

    -- Cheap vector/range/angle math runs on each high-frequency acquisition scan.
    -- Character enumeration refreshes at 60Hz; part/team metadata remains cached.
    for _, entry in ipairs(targetRoster) do
        local info, char = entry.info, entry.char
        local root, head = info.root, info.head
        if char.Parent and root and root.Parent and head and head.Parent
            and root:IsDescendantOf(char) and head:IsDescendantOf(char) then
            local offset = root.Position - myPos
            local d2 = offset:Dot(offset)
            if d2 > 0.25 and d2 <= range2 then
                local part, dot, dist = getBestAimPart(info, cam, range)
                local rapidPass, passDistance, passTime = moveHookState.isRapidPassCandidate(
                    info, myRoot, myVelocity, mySpeed
                )
                if part or rapidPass then
                    targetableInCone += 1
                    candidates[#candidates + 1] = {
                        info = info, char = char, head = part or head,
                        dot = dot, dist = dist, standardAim = part ~= nil,
                        rapidPass = rapidPass, passDistance = passDistance, passTime = passTime,
                    }
                end
            end
        end
    end

    local requiredExposure = math.clamp(tonumber(CFG.HeadVisiblePct) or 30, 1, 100)
    if #candidates == 0 then
        lastHitName = targetableInCone == 0 and "no-head-in-aim-cone" or "no-valid-head"
        return false
    end

    -- Check ordinary aim-cone targets first. Reserve the remaining raycast
    -- budget for rapid-only candidates, otherwise a crowd of speculative
    -- pass predictions can consume every slot and the aimed-at enemy is missed.
    table.sort(candidates, function(a, b)
        if a.standardAim ~= b.standardAim then return a.standardAim == true end
        if a.standardAim then
            if a.dot ~= b.dot then return a.dot > b.dot end
            return a.dist < b.dist
        end
        if a.passDistance ~= b.passDistance then return a.passDistance < b.passDistance end
        if a.passTime ~= b.passTime then return a.passTime < b.passTime end
        if a.dist ~= b.dist then return a.dist < b.dist end
        return a.dot > b.dot
    end)

    local checkIndices = moveHookState.buildAutoStopCheckIndices(candidates, CHECK_LIMIT, mySpeed)

    local bestExposure = 0
    for _, index in ipairs(checkIndices) do
        local candidate = candidates[index]
        if candidate and candidate.char.Parent and candidate.head.Parent then
            -- Always measure the actual head, never the body fallback.
            local exposure, qualified = getHeadExposurePercent(
                candidate.char, candidate.info.head, eye, requiredExposure
            )
            if exposure > bestExposure then bestExposure = exposure end
            if qualified then
                moveHookState.autoStopDetectedTarget = candidate.char
                moveHookState.autoStopDetectedRapid = candidate.standardAim ~= true and candidate.rapidPass == true
                moveHookState.autoStopDetectedPassTime = candidate.passTime or 0
                lastHitName = candidate.rapidPass and "rapid-pass-head" or string.format("head-pass-%d%%", requiredExposure)
                return true, candidate.char
            end
            -- Only the best-aligned candidate may use the thin-cover fallback.
            -- This allows a deliberate wallbang peek without stopping for every
            -- enemy elsewhere in the broad player roster.
            if index == 1 and candidate.dot >= 0.94
                and isPotentialWallbangTarget(eye, candidate.info.head.Position, candidate.char) then
                moveHookState.autoStopDetectedTarget = candidate.char
                lastHitName = "wallbang-ready"
                return true, candidate.char
            end
        end
    end
    lastHitName = string.format("head-occluded-%d%%", bestExposure)
    return false
end

local AUTO_STOP_SCAN_INTERVAL = 1 / 180 -- scan as often as the active frame cadence allows, up to 180 Hz
local AUTO_STOP_TARGET_STICKY = 0.070 -- cached positives are still revalidated before they can engage
local function hasTargetableEnemyCached()
    local now = os.clock()
    local freshScan = false
    if now >= visNextScanAt then
        freshScan = true
        visNextScanAt = now + AUTO_STOP_SCAN_INTERVAL
        local found, targetChar = hasTargetableEnemy()
        visResult = found == true
        if visResult then
            visLastPositiveAt = now
            moveHookState.visTargetChar = targetChar or moveHookState.autoStopDetectedTarget
            moveHookState.visTargetRapid = moveHookState.autoStopDetectedRapid == true
            moveHookState.visTargetPassTime = tonumber(moveHookState.autoStopDetectedPassTime) or 0
        elseif visLastPositiveAt > 0 and now - visLastPositiveAt <= AUTO_STOP_TARGET_STICKY then
            -- The target is only a cached candidate now; the state machine must
            -- revalidate it before it can continue or re-engage the stop.
            return true, moveHookState.visTargetChar, false
        else
            moveHookState.visTargetChar = nil
            moveHookState.visTargetRapid = false
            moveHookState.visTargetPassTime = 0
        end
    end
    local valid = visResult or (visLastPositiveAt > 0 and now - visLastPositiveAt <= AUTO_STOP_TARGET_STICKY)
    return valid, valid and moveHookState.visTargetChar or nil, freshScan
end

local SKIP_MAT = {
	[Enum.Material.Glass] = true,
	[Enum.Material.Neon] = true,
	[Enum.Material.ForceField] = true,
}
local function paintPart(p, t)
	if xrayOrig[p] == nil then xrayOrig[p] = p.LocalTransparencyModifier end
	p.LocalTransparencyModifier = t
end
local function rebuildXRayCache()
	xrayParts = {}
	local root = getRoot()
	local cam = workspace.CurrentCamera
	lastXRayPos = (root and root.Position) or (cam and cam.CFrame.Position) or Vector3.zero
	local chars = workspace:FindFirstChild("Characters")
	local myChar = getChar()
	local r2 = 150 * 150
	local origin = lastXRayPos
	for _, d in ipairs(workspace:GetDescendants()) do
		if d:IsA("BasePart") and d.Name ~= "PB_FLOOR" and d.Transparency <= 0.02
			and not SKIP_MAT[d.Material] and d.Size.Magnitude >= 2 then
			if chars and d:IsDescendantOf(chars) then
			elseif myChar and d:IsDescendantOf(myChar) then
			else
				local p = d.Position
				local dx, dy, dz = p.X - origin.X, p.Y - origin.Y, p.Z - origin.Z
				if dx * dx + dy * dy + dz * dz <= r2 then
					xrayParts[#xrayParts + 1] = d
				end
			end
		end
	end
end
applyXRay = function()
	local t = math.clamp((CFG.XRay or 0) / 100, 0, 1)
	if t <= 0 then
		xrayApplying = false
		local list = xrayOrig
		xrayOrig, xrayParts, lastXRayPos = {}, {}, nil
		task.spawn(function()
			local n = 0
			for p, o in pairs(list) do
				if typeof(p) == "Instance" and p.Parent then
					pcall(function() p.LocalTransparencyModifier = (typeof(o) == "number") and o or 0 end)
				end
				n += 1
				if n % 500 == 0 then task.wait() end
			end
		end)
		return
	end
	if xrayApplying then return end
	xrayApplying = true
	task.spawn(function()
		pcall(function()
			rebuildXRayCache()
			local keep = {}
			local n = 0
			for i = 1, #xrayParts do
				if (CFG.XRay or 0) <= 0 then return end
				local p = xrayParts[i]
				if p and p.Parent then paintPart(p, t); keep[p] = true end
				n += 1
				if n % 400 == 0 then task.wait() end
			end
			for p in pairs(xrayOrig) do
				if not keep[p] then
					local o = xrayOrig[p]
					if typeof(p) == "Instance" and p.Parent then
						pcall(function() p.LocalTransparencyModifier = (typeof(o) == "number") and o or 0 end)
					end
					xrayOrig[p] = nil
				end
			end
		end)
		xrayApplying = false
	end)
end
local function maybeRefreshXRay()
	if (CFG.XRay or 0) <= 0 or xrayApplying then return end
	local now = os.clock()
	if now - lastXRayMoveCheck < 0.4 then return end
	lastXRayMoveCheck = now
	local root = getRoot()
	local pos = root and root.Position
	if not pos then return end
	if not lastXRayPos or (pos - lastXRayPos).Magnitude > 20 then applyXRay() end
end

local function boostVel(vel, onGround)
	-- Suppress the custom boost while stopping, but never replace the solver's
	-- current physical velocity with an abrupt zero vector.
	if isStopping() or os.clock() < stopReleaseUntil then
		return vel
	end
	if typeof(vel) ~= "Vector3" or onGround == true or CFG.On.custombhop ~= true then return vel end
	local cap = CFG.BhopSpeed
	if typeof(cap) ~= "number" or cap < 1 then return vel end
	local flat = xz(vel)
	if flat.Magnitude > 0.35 then
		local n = flat.Unit * cap
		return Vector3.new(n.X, vel.Y, n.Z)
	end
	local cam = workspace.CurrentCamera
	local look = cam and xz(cam.CFrame.LookVector) or Vector3.new(0, 0, -1)
	if look.Magnitude < 0.05 then look = Vector3.new(0, 0, -1) else look = look.Unit end
	local right = cam and xz(cam.CFrame.RightVector) or Vector3.new(1, 0, 0)
	if right.Magnitude > 0.05 then right = right.Unit end
	local dir = Vector3.zero
	local function down(k) return UIS:IsKeyDown(k) end
	if down(Enum.KeyCode.W) then dir += look end
	if down(Enum.KeyCode.S) then dir -= look end
	if down(Enum.KeyCode.A) then dir -= right end
	if down(Enum.KeyCode.D) then dir += right end
	if dir.Magnitude < 0.05 then return vel end
	dir = dir.Unit * cap
	return Vector3.new(dir.X, vel.Y, dir.Z)
end

local function findDrModule()
	local se = RS:FindFirstChild("SharedEngine")
	if not se then return nil end
	local ev = se:FindFirstChild("ev")
	if not ev then return nil end
	local s = ev:FindFirstChild("s")
	if not s then return nil end
	local dr = s:FindFirstChild("dr")
	if dr and dr:IsA("ModuleScript") then return dr end
	return nil
end

-- Auto Stop has one target latch and one input-neutralization path.
-- It deliberately does not snap CFrame/AssemblyLinearVelocity: abrupt local
-- teleports are likely to be corrected by the server and can invalidate a shot.
local AUTO_STOP_TAIL = 0.020
-- AS_Reaction is release grace after losing a target.
-- AS_Delay is the user-adjustable wait before the first stop engagement.
local AUTO_STOP_MIN_LOSS_GRACE = 0.005

local function getAutoStopReleaseGrace()
    return math.clamp(tonumber(CFG.AS_Reaction) or 0.055,
        AUTO_STOP_MIN_LOSS_GRACE, 0.50)
end

local function getAutoStopReactionDelay()
    return math.clamp(tonumber(CFG.AS_Delay) or 0.000, 0, 0.50)
end

local function engageAutoStopNow()
    local now = os.clock()
    autoStopPendingSince = 0
    autoStopPendingLastSeenAt = 0
    autoStopActive = true
    autoStopTargetLatched = true
    autoStopLastTargetAt = now
    stopHoldUntil = now + getAutoStopReleaseGrace()
    stopReleaseUntil = 0
    stopEngaged = true
    CFG.AutoStopPhase = "tracking"
    local root = getRoot()
    local velocity = Vector3.zero
    if root then pcall(function() velocity = root.AssemblyLinearVelocity end) end
    -- Telemetry only; no direct velocity/position snap.
    CFG.AutoStopSpeed = Vector3.new(velocity.X, 0, velocity.Z).Magnitude
end

moveHookState.isAutoStopLockedTargetAlive = function(char, allowRapidCandidate)
    if not char or not char.Parent then return false end
    local info = ENV.PB_GET_TARGET_INFO(char)
    if not info or isDeadOrProtected(char, info.humanoid, info.player) then return false end
    if not (info.head and info.head.Parent and info.root and info.root.Parent) then return false end
    if (os.clock() - (info.teamUpdatedAt or 0)) >= 0.65 then
        info.team = getTeamOf(info.player or char)
        info.teamUpdatedAt = os.clock()
    end
    local myTeam = getTeamOf(LP)
    if myTeam == nil or info.team == nil or myTeam == info.team then return false end

    local cam = workspace.CurrentCamera
    local myRoot = getRoot()
    if not cam or not myRoot then return false end
    local now = os.clock()
    local delta = info.root.Position - myRoot.Position
    local range = tonumber(CFG.AutoStopRange) or 350
    if delta:Dot(delta) > range * range then return false end

    local requiredExposure = math.clamp(tonumber(CFG.HeadVisiblePct) or 30, 1, 100)
    local rapidLocked = allowRapidCandidate == true
        or (char == moveHookState.autoStopLockedTarget
            and moveHookState.autoStopLockedRapid == true
            and now <= (moveHookState.autoStopRapidLockUntil or 0))

    if rapidLocked then
        -- A rapid-pass candidate is intentionally allowed outside the camera
        -- cone. The old validator demanded getBestAimPart() again immediately
        -- after acquisition, so every off-cone pass lock was discarded next tick.
        local maxDistance = tonumber(moveHookState.autoStopRapidLockMaxDistance) or 80
        if delta:Dot(delta) > maxDistance * maxDistance then return false end
        local exposure, visible = getHeadExposurePercent(char, info.head, cam.CFrame.Position, requiredExposure)
        if visible then return true end
        lastHitName = string.format("rapid-lock-head-occluded-%d%%", exposure)
        return false
    end

    local headPart, dot = getBestAimPart(info, cam, range)
    if not headPart then return false end
    local exposure, visible = getHeadExposurePercent(char, info.head, cam.CFrame.Position, requiredExposure)
    if visible then return true end

    -- Hidden heads may remain valid only through the explicitly enabled
    -- penetration path; body visibility is never used.
    if dot >= 0.94 and isPotentialWallbangTarget(cam.CFrame.Position, info.head.Position, char) then
        return true
    end
    lastHitName = string.format("locked-head-occluded-%d%%", exposure)
    return false
end

local function updateAutoStopTargetState(sawTarget, observedTarget, freshScan)
    local now = os.clock()
    local invalidatedTarget = nil

    -- Keep the exact enemy latched only while its head remains currently
    -- targetable (visible or explicitly wallbang-qualified).
    if moveHookState.autoStopLockedTarget then
        local locked = moveHookState.autoStopLockedTarget
        if moveHookState.isAutoStopLockedTargetAlive(locked) then
            autoStopPendingSince = 0
            autoStopPendingLastSeenAt = 0
            autoStopActive = true
            autoStopTargetLatched = true
            autoStopLastTargetAt = now
            stopHoldUntil = now + getAutoStopReleaseGrace()
            stopReleaseUntil = 0
            stopEngaged = true
            CFG.AutoStopPhase = "tracking-lock"
            return
        end
        -- Remember the failed lock for this update so a stale positive cache
        -- cannot immediately reacquire the exact same now-hidden target.
        invalidatedTarget = locked
        moveHookState.autoStopLockedTarget = nil
        moveHookState.autoStopLockedRapid = false
        moveHookState.autoStopRapidLockUntil = 0
        moveHookState.autoStopRapidLockMaxDistance = 0
    end

    if sawTarget then
        local candidateValid = observedTarget ~= nil
        if candidateValid and observedTarget == invalidatedTarget then
            candidateValid = false
        elseif candidateValid and freshScan ~= true then
            -- Cached positives are not proof of current visibility. Revalidate
            -- before they can engage the stop again, preserving rapid-only mode.
            candidateValid = moveHookState.isAutoStopLockedTargetAlive(
                observedTarget, moveHookState.visTargetRapid == true
            )
        end

        if candidateValid then
            autoStopPendingLastSeenAt = now
            if not autoStopActive then
                if autoStopPendingSince <= 0 then
                    autoStopPendingSince = now
                    stopHoldUntil = 0
                    stopReleaseUntil = 0
                    stopEngaged = false
                end
                local reactionDelay = getAutoStopReactionDelay()
                if (now - autoStopPendingSince) < reactionDelay then
                    CFG.AutoStopPhase = "reaction-delay"
                    return
                end
            end
            moveHookState.autoStopLockedTarget = observedTarget
            moveHookState.autoStopLockedRapid = moveHookState.visTargetRapid == true
            if moveHookState.autoStopLockedRapid then
                local passTime = math.max(0, tonumber(moveHookState.visTargetPassTime) or 0)
                local lockDuration = math.clamp(passTime + 0.10, 0.12, 0.24)
                local currentDistance = 0
                pcall(function()
                    local localRoot = getRoot()
                    local targetInfo = ENV.PB_GET_TARGET_INFO(observedTarget)
                    if localRoot and targetInfo and targetInfo.root then
                        currentDistance = (targetInfo.root.Position - localRoot.Position).Magnitude
                    end
                end)
                moveHookState.autoStopRapidLockUntil = now + lockDuration
                moveHookState.autoStopRapidLockMaxDistance = math.clamp(currentDistance + 8, 35, 90)
            else
                moveHookState.autoStopRapidLockUntil = 0
                moveHookState.autoStopRapidLockMaxDistance = 0
            end
            engageAutoStopNow()
            return
        end

        -- Poisoned cache entries are dropped immediately and the next scan is
        -- forced on the following refresh instead of waiting out the 110 ms TTL.
        if observedTarget == moveHookState.visTargetChar then
            visResult = false
            visLastPositiveAt = 0
            visNextScanAt = 0
            moveHookState.visTargetChar = nil
            moveHookState.visTargetRapid = false
            moveHookState.visTargetPassTime = 0
        end
        sawTarget = false
    end

    if not autoStopActive and autoStopPendingSince > 0 then
        if (now - (autoStopPendingLastSeenAt or 0)) <= AUTO_STOP_ACQUIRE_GRACE then
            CFG.AutoStopPhase = "reaction-delay"
            return
        end
        autoStopPendingSince = 0
        autoStopPendingLastSeenAt = 0
        CFG.AutoStopPhase = "idle"
    end

    local timeSinceTarget = now - (autoStopLastTargetAt or 0)
    if autoStopActive and timeSinceTarget <= getAutoStopReleaseGrace() then
        CFG.AutoStopPhase = "release-grace"
        return
    end

    if autoStopActive then
        autoStopActive = false
        autoStopTargetLatched = false
        stopEngaged = false
        stopHoldUntil = now + AUTO_STOP_TAIL
        stopReleaseUntil = now + AUTO_STOP_TAIL
        CFG.AutoStopPhase = "target-dead-tail"
    elseif now >= stopHoldUntil then
        stopHoldUntil = 0
        autoStopTargetLatched = false
        CFG.AutoStopPhase = "idle"
    end
end

-- Target acquisition feeds the local input suppressor. No shared movement
-- module is rewritten because the known Step signatures do not identify the
-- LocalPlayer model with enough certainty.
moveHookState.refreshAutoStopFromCachedTarget = function()
	if CFG.On.autostop and not CFG.On.forcestop and os.clock() >= spawnUnlockUntil then
        local now = os.clock()
        -- dd.u.Step, s.dr.Step, and RenderStep can all reach this updater in
        -- one frame. Match the scan cadence while avoiding duplicate work per frame.
        if now - (moveHookState.autoStopRefreshAt or 0) < (1 / 180) then return end
        moveHookState.autoStopRefreshAt = now
        local sawTarget, targetChar, freshScan = hasTargetableEnemyCached()
        updateAutoStopTargetState(sawTarget, targetChar, freshScan)
	end
end

-- dd.u.Step is the game's movement-command serialization boundary. The earlier
-- module dump identified arg2 as the moving flag and arg3 as movement direction.
-- Neutralizing both here clears the game's own movement state, not just local input.
moveHookState.installDDMoveInputHook = function()
    if moveHookState.ddStep then return true end
    local now = os.clock()
    if now - (moveHookState.ddStepAttempt or 0) < 1 then return false end
    moveHookState.ddStepAttempt = now

    local hf = hookfunction or ENV.hookfunction
    if typeof(hf) ~= "function" then return false end
    local se = RS:FindFirstChild("SharedEngine")
    local ev = se and se:FindFirstChild("ev")
    local dd = ev and ev:FindFirstChild("dd")
    local mod = dd and dd:FindFirstChild("u")
    if not (mod and mod:IsA("ModuleScript")) then return false end

    local okApi, api = pcall(require, mod)
    if not okApi or typeof(api) ~= "table" then return false end
    local target = rawget(api, "Step")
    if typeof(target) ~= "function" then return false end

    local original
    local okHook = pcall(function()
        original = hf(target, function(...)
            if SESSION ~= ENV.PB_SESSION then return original(...) end
            if CFG.On.autostop and not CFG.On.forcestop and os.clock() >= spawnUnlockUntil then
                moveHookState.refreshAutoStopFromCachedTarget()
            end
            if not wantMoveBlock() then return original(...) end

            local n = select("#", ...)
            if n < 3 then return original(...) end
            local args = { ... }
            if typeof(args[2]) ~= "boolean" or typeof(args[3]) ~= "number" then
                return original(...)
            end
            if args[2] == true then moveHookState.ddStepHeldCalls += 1 end
            args[2] = false
            args[3] = 0
            moveHookState.ddStepCalls += 1
            moveHookState.ddStepLastActiveAt = os.clock()
            return original(unpack(args, 1, n))
        end)
    end)
    if okHook and typeof(original) == "function" then
        moveHookState.ddStep = true
    end
    return moveHookState.ddStep
end

local function installStepHook()
    pcall(moveHookState.installDDMoveInputHook)
    -- Hook the local s.dr solver path; remote calls are filtered by position scope.
	if hooked then return true end
	local now = os.clock()
	if now - lastInstallAttempt < 3 then return false end
	lastInstallAttempt = now
	local hf = hookfunction or ENV.hookfunction
	if typeof(hf) ~= "function" then status = "no hookfunction"; return false end
	local mod = findDrModule()
	if not mod then status = "no s.dr"; return false end
	local ok, api = pcall(require, mod)
	if not ok or typeof(api) ~= "table" then status = "require fail"; return false end
	local step = rawget(api, "Step")
	if typeof(step) ~= "function" then status = "no Step"; return false end

	oldStep = hf(step, function(...)
		if SESSION ~= ENV.PB_SESSION then
            -- Never call `step` here: it is the hooked target and can recurse.
			return oldStep(...)
		end
        -- Update target state at the movement/weapon simulation boundary to avoid one-frame lag.
        if CFG.On.autostop and not CFG.On.forcestop and os.clock() >= spawnUnlockUntil then
            moveHookState.refreshAutoStopFromCachedTarget()
        end
		if not needsStepRewrite() then
            -- Do not carry a partially staged Bhop correction through a period
            -- when every movement feature is disabled.
            moveHookState.bhopStopUnwindDelta = Vector3.zero
            moveHookState.bhopStopUnwindSteps = 0
			plantPos = nil
			stopEngaged = false
			local rets = { oldStep(...) }
			if #rets >= 3 and typeof(rets[3]) == "boolean" then
				prevOnGround = rets[3]
				if rets[3] then jumpArmed = true end
			end
			return unpack(rets, 1, #rets)
		end

		local n = select("#", ...)
		local args = { ... }
        -- s.dr.Step is a shared ModuleScript function. Only alter calls whose
        -- predicted position matches the local player's own collision root.
        -- This prevents accidental effects on remote character simulations.
        local localRootForStep = getRoot()
        local localStepCall = false
        if localRootForStep and typeof(args[1]) == "Vector3" then
            local okScope, scopeDistance = pcall(function()
                return (args[1] - localRootForStep.Position).Magnitude
            end)
            localStepCall = okScope and scopeDistance <= 18
        end
        if not localStepCall then
            moveHookState.solverScopeMisses = (moveHookState.solverScopeMisses or 0) + 1
            return oldStep(...)
        end
		-- same-tick engage from cached LOS (RenderStep updates cache fast)
		local stopNow = wantMoveBlock()
        if stopNow then
            moveHookState.stepLastActiveAt = os.clock()
        else
            moveHookState.solverStopApplied = false
        end
		local fall = CFG.On.fallmap == true and fallMapState == "descending"
		local flyDirection = getFlyDirection()
		local flySpeed = math.clamp(tonumber(CFG.FlySpeed) or 70, 5, 250)

        if n >= 16 then
            if pendingCustomSpeedReset then
                args[16] = 1
                pendingCustomSpeedReset = false
			elseif wantNoclip() or (stopNow and CFG.On.customspeed) then
				-- Keep the existing Noclip Speed multiplier while flying or noclipping.
				if ((CFG.On.noclip and CFG.On.fallmap ~= true) or flyDirection ~= 0) and not fall and not stopNow then
					args[16] = math.clamp(tonumber(CFG.NoclipSpeed) or 1.0, 0.1, 100)
				else
					args[16] = 1
				end
            elseif CFG.On.customspeed then
                local w = CFG.WalkSpeed
                if typeof(w) == "number" then
                    args[16] = (w <= 0) and 0 or (w / BASE_WALK)
                end
            end
        end

		if not stopNow and CFG.On.infjump then
			jumpArmed = true
			if isJumpDown() and n >= 12 then
				args[12] = true
			end
		end

        if stopNow then
            -- Local input is already suppressed by CAS/PlayerModule. Leave native
            -- solver flags and predicted position untouched; damp only its output.
            moveHookState.stepLastActiveAt = os.clock()
        else
            stopLockPos = nil
        end
		if not stopNow and fall and typeof(args[2]) == "Vector3" then
			local v = args[2]
			args[2] = Vector3.new(v.X * 0.35, math.min(v.Y, -110), v.Z * 0.35)
		elseif not stopNow and flyDirection ~= 0 and typeof(args[2]) == "Vector3" then
			local v = args[2]
			args[2] = Vector3.new(v.X, flyDirection * flySpeed, v.Z)
		end

		local rets = { oldStep(unpack(args, 1, n)) }
		hookHits += 1

        -- V73: StepTick can still clip the vertical component against geometry.
        -- Keep the solver's planar result, but advance its predicted Y directly
        -- for this local Step call so the vertical path is not cancelled by a wall.
        if not stopNow and flyDirection ~= 0
            and typeof(args[1]) == "Vector3"
            and typeof(rets[1]) == "Vector3" then
            local nowFly = os.clock()
            local flyDt = 1 / 60
            if lastFlyStepAt > 0 then
                flyDt = math.clamp(nowFly - lastFlyStepAt, 1 / 240, 1 / 20)
            end
            lastFlyStepAt = nowFly
            local nextY = args[1].Y + flyDirection * flySpeed * flyDt
            rets[1] = Vector3.new(rets[1].X, nextY, rets[1].Z)
            if typeof(rets[2]) == "Vector3" then
                rets[2] = Vector3.new(rets[2].X, flyDirection * flySpeed, rets[2].Z)
            end
            if typeof(rets[3]) == "boolean" then rets[3] = false end
        elseif flyDirection == 0 then
            lastFlyStepAt = 0
        end

        -- Undo the last custom movement deltas exactly once after a feature is
        -- switched OFF.  This prevents the previous boosted value being carried
        -- into another movement tick while allowing native movement to resume.
        if typeof(rets[2]) == "Vector3" then
            if stopNow then
                -- Do not subtract a stale Bhop delta from the new solver result.
                -- The hard planar stop below zeros the complete planar output once.
                customBhopBoostDelta = Vector3.zero
                moveHookState.bhopStopUnwindDelta = Vector3.zero
                moveHookState.bhopStopUnwindSteps = 0
            elseif moveHookState.bhopStopUnwindSteps > 0 then
                -- If the target disappears before the unwind finishes, preserve
                -- the remaining movement rather than carrying a stale correction
                -- into a later, unrelated movement step.
                moveHookState.bhopStopUnwindDelta = Vector3.zero
                moveHookState.bhopStopUnwindSteps = 0
            end
            if not stopNow and pendingCustomJumpUndo then
                if rets[3] ~= true and customJumpBoostDeltaY ~= 0 then
                    rets[2] = Vector3.new(rets[2].X, rets[2].Y - customJumpBoostDeltaY, rets[2].Z)
                end
                pendingCustomJumpUndo = false
                customJumpBoostDeltaY = 0
                jumpBoosted = false
            end
            if pendingCustomBhopUndo and not stopNow then
                if rets[3] ~= true and customBhopBoostDelta.Magnitude > 0 then
                    rets[2] = Vector3.new(rets[2].X - customBhopBoostDelta.X, rets[2].Y,
                        rets[2].Z - customBhopBoostDelta.Z)
                end
                pendingCustomBhopUndo = false
                customBhopBoostDelta = Vector3.zero
            elseif stopNow then
                pendingCustomBhopUndo = false
            end
        end

        if stopNow then
            stopEngaged = true
            stopZeroCount += 1
            if #rets >= 3 and typeof(rets[3]) == "boolean" then
                prevOnGround = rets[3]
                if rets[3] then jumpArmed = true end
            end

            -- The input command is already neutralized in dd.u.Step. Do not
            -- leave an exponential tail that can keep sliding while the user is
            -- holding WASD: zero the complete planar solver output immediately.
            -- Vertical velocity is preserved; no CFrame/assembly-velocity writes.
            if typeof(rets[2]) == "Vector3" then
                local outVel = rets[2]
                rets[2] = Vector3.new(0, outVel.Y, 0)
                CFG.AutoStopSpeed = 0
                liveSpd = 0
                moveHookState.solverStopApplied = true
                moveHookState.solverDampFactor = 0
            else
                moveHookState.solverStopApplied = false
                CFG.AutoStopSpeed = 0
                liveSpd = 0
            end
            autoStopBrakeActive = moveHookState.solverStopApplied == true
            return unpack(rets, 1, #rets)
        end

		plantPos = nil
		stopLockPos = nil
		stopEngaged = false
        moveHookState.solverStopApplied = false
        moveHookState.solverDampFactor = 1
        autoStopBrakeActive = false
		if #rets >= 2 and typeof(rets[2]) == "Vector3" then
			local preVel = args[2]
			local jy = CFG.JumpPower or BASE_JUMP
			local onGroundNow = rets[3] == true
			local space = isJumpDown()
			local leftGround = prevOnGround and not onGroundNow
			local dy = 0
			if typeof(preVel) == "Vector3" then
				dy = rets[2].Y - preVel.Y
			end


			-- infinite jump
			if CFG.On.infjump == true and not onGroundNow and space then
				if rets[2].Y < jy * 0.35 then
					rets[2] = Vector3.new(rets[2].X, jy * 0.85, rets[2].Z)
				end
			end

			if fall then
				local v = rets[2]
				local halfY = math.max(localRootForStep.Size.Y * 0.5, 2)
				local safeCenterY = (fallMapBarrierY or -math.huge) + halfY + 0.12
				local landTriggerY = safeCenterY + 8
				local predictedY = typeof(rets[1]) == "Vector3" and rets[1].Y or math.huge
				local currentY = typeof(args[1]) == "Vector3" and args[1].Y or math.huge
				if predictedY <= landTriggerY or currentY <= landTriggerY + 1.2 then
					-- Re-enable normal collision while still ABOVE the existing barrier.
					-- Do not pin to an invented plane or mark grounded prematurely.
					fallMapState = "landing"
					pcall(function() LP:SetAttribute("AdminNoclip", false) end)
					rets[2] = Vector3.new(v.X * 0.4, -24, v.Z * 0.4)
					if typeof(rets[3]) == "boolean" then rets[3] = false end
				else
					rets[2] = Vector3.new(v.X * 0.4, math.min(v.Y, -110), v.Z * 0.4)
					if typeof(rets[3]) == "boolean" then rets[3] = false end
				end
			else
				-- horizontal bhop first (keeps Y). Remember the last injected delta
                -- so the OFF transition can remove it on the next physics tick.
                local beforeBhop = rets[2]
				rets[2] = boostVel(rets[2], onGroundNow)
                if CFG.On.custombhop == true and not onGroundNow then
                    customBhopBoostDelta = xz(rets[2] - beforeBhop)
                elseif onGroundNow then
                    customBhopBoostDelta = Vector3.zero
                end
				if CFG.On.noclip and not CFG.On.fallmap then
					if typeof(rets[3]) == "boolean" then rets[3] = true end
				end
				if flyDirection ~= 0 then
					rets[2] = Vector3.new(rets[2].X, flyDirection * flySpeed, rets[2].Z)
					if typeof(rets[3]) == "boolean" then rets[3] = false end
				end
			end

			-- Apply Jump Power on the frame you actually leave the ground while holding jump.
			-- Do not boost while still grounded: the ground eats it, then the real hop stays vanilla.
			-- Do not boost a ledge drop if jump is not held.
			if CFG.On.customjump == true and CFG.On.infjump ~= true and not fall then
				if onGroundNow then
					jumpBoosted = false
                    customJumpBoostDeltaY = 0
				end
				if isJumpDown() and not jumpBoosted and leftGround then
                    local nativeJumpY = rets[2].Y
					rets[2] = Vector3.new(rets[2].X, jy, rets[2].Z)
                    customJumpBoostDeltaY = jy - nativeJumpY
					jumpBoosted = true
				end
			end

			-- Anti Map Fall: clamp the LOCAL solver's predicted root position to the
			-- safety plane. Use the actual collision-root half-height instead of a
			-- fixed +3/+4 offset, which could leave small rigs below the platform.
			if CFG.Floor == true and CFG.On.fallmap ~= true and CFG.On.noclip ~= true and flyDirection == 0 and floorLockY ~= nil and typeof(rets[1]) == "Vector3" then
				local top = floorLockY + 60
				local halfY = 2
				if localRootForStep and localRootForStep:IsA("BasePart") then
					halfY = math.max(localRootForStep.Size.Y * 0.5, 2)
				end
				local safeCenterY = top + halfY + 0.12
				if rets[1].Y < safeCenterY - 0.05 then
					rets[1] = Vector3.new(rets[1].X, safeCenterY, rets[1].Z)
					if typeof(rets[2]) == "Vector3" and rets[2].Y < 0 then
						rets[2] = Vector3.new(rets[2].X, 0, rets[2].Z)
					end
					if typeof(rets[3]) == "boolean" and not fall then
						rets[3] = true
					end
				end
			end

			prevOnGround = (rets[3] == true)
			-- re-arm only after the hop lock, and only on the ground.
			-- re-arming the same frame (old code) + held jump = fly.
			if onGroundNow and os.clock() >= (jumpLockUntil or 0) then
				jumpArmed = true
			end
			liveSpd = xz(rets[2]).Magnitude
		end

		return unpack(rets, 1, #rets)
	end)
	hooked = true
	return true
end

local function forceWriteNoclip()
	pcall(function() LP:SetAttribute("AdminNoclip", wantNoclip()) end)
end
local function queueAttr(obj, name, val)
	if not obj then return end
	if name == "AdminNoclip" then
		pcall(function() obj:SetAttribute(name, val) end)
		return
	end
	local ok, cur = pcall(obj.GetAttribute, obj, name)
	if ok and cur == val then return end
	for i = 1, #attrQueue do
		local it = attrQueue[i]
		if it.obj == obj and it.name == name then it.val = val; return end
	end
	attrQueue[#attrQueue + 1] = { obj = obj, name = name, val = val }
end
local function flushAttrQueue()
	if #attrQueue == 0 then return end
	local now = os.clock()
	if now - attrQueueLast < 0.15 then return end
	attrQueueLast = now
	local item = table.remove(attrQueue, 1)
	pcall(function() item.obj:SetAttribute(item.name, item.val) end)
end
local function writeFlags(force)
	if not force and not flagsDirty and os.clock() - lastWriteFlags < 0.5 then
		if wantNoclip() and os.clock() - lastNoclipWrite > 0.5 then
			forceWriteNoclip(); lastNoclipWrite = os.clock()
		end
		return
	end
	flagsDirty = false
	lastWriteFlags = os.clock()
	forceWriteNoclip()
	lastNoclipWrite = os.clock()
	queueAttr(LP, "FriendlyFire", CFG.On.friendly == true)
	queueAttr(LP, "ServerVisualizers", CFG.On.servervis == true)
	queueAttr(LP, "AdminMinify", CFG.On.minify == true)
end


-- Find the nearest real, collidable map surface below the player. The old
-- implementation always put the safety plane exactly CFG.Drop studs below
-- the player; with the default 90 this often placed it underneath the map.
-- Clamp that offset to the map surface so Fall Under Map cannot bypass the
-- safety plane just by disabling the character's normal collisions.
ENV.PB_FLOOR_API.surfaceTopY = function(hit)
	if not hit then return nil end
	local inst = hit.Instance
	-- A ray from below hits the underside. For horizontal BaseParts, convert
	-- that hit to the actual top face; for normal top hits, use the ray contact.
	if inst and inst:IsA("BasePart") and hit.Normal.Y < -0.55 then
		local ok, y = pcall(function()
			local localHit = inst.CFrame:PointToObjectSpace(hit.Position)
			return inst.CFrame:PointToWorldSpace(Vector3.new(localHit.X, inst.Size.Y * 0.5, localHit.Z)).Y
		end)
		if ok and typeof(y) == "number" then return y end
	end
	return hit.Position.Y
end

ENV.PB_FLOOR_API.resolveSafeFloorTop = function(pos, root)
	local halfY = 2
	if root and root:IsA("BasePart") then halfY = math.max(root.Size.Y * 0.5, 2) end
	local scanDepth = math.clamp(tonumber(CFG.Drop) or 90, 25, 500)
	-- Start both rays at the collision-root centre. Starting the upward ray
	-- below the root caused false ceiling hits while standing on normal ground.
	local originDown = pos
	local originUp = pos
	local downHit, upHit
	pcall(function() downHit = workspace:Raycast(originDown, Vector3.new(0, -scanDepth, 0), paramsSolid) end)
	pcall(function() upHit = workspace:Raycast(originUp, Vector3.new(0, scanDepth, 0), paramsSolid) end)
	-- If the player has crossed the already-registered surface, keep that lock
	-- even when the lower Mirage barrier is now closer to the downward ray.
	-- Exception: a visible lower floor that the root is actually standing on is
	-- a legitimate new level (for example, walking down a staircase).
	local lockedHit = false
	if floorLockY ~= nil and upHit then
		local y = ENV.PB_FLOOR_API.surfaceTopY(upHit)
		lockedHit = y ~= nil and math.abs(y - (floorLockY + 60)) <= 8
	end
	if lockedHit then
		local lowerIsRealLevel = false
		if downHit and downHit.Instance and downHit.Instance:IsA("BasePart") then
			local part = downHit.Instance
			local ok, collidable, transparency, localTransparency, size = pcall(function()
				return part.CanCollide, part.Transparency, part.LocalTransparencyModifier, part.Size
			end)
			local hiddenBroadBarrier = ok and collidable == true
				and (transparency >= 0.90 or localTransparency >= 0.90)
				and math.min(size.X, size.Z) >= 64 and size.Y <= 24
			local downTop = ENV.PB_FLOOR_API.surfaceTopY(downHit)
			local rootAboveDown = downTop and (pos.Y - (downTop + halfY)) or math.huge
			lowerIsRealLevel = not hiddenBroadBarrier and rootAboveDown ~= math.huge
				and rootAboveDown >= -0.35 and rootAboveDown <= 1.5
		end
		if not lowerIsRealLevel then
			local y = ENV.PB_FLOOR_API.surfaceTopY(upHit)
			if y then return y + 0.05, upHit.Instance end
		end
	end
	if downHit and math.abs(downHit.Normal.Y) >= 0.55 then
		local y = ENV.PB_FLOOR_API.surfaceTopY(downHit)
		if y then return y + 0.05, downHit.Instance end
	end
	-- Do not guess a new floor from an arbitrary ceiling on the first scan.
	return nil, nil
end

-- Mirage Fall Under Map support: resolve the lower, collidable safety
-- platform below the map instead of locking the PB safety plane to the map's
-- walkable surface. The game map surface is the first ray hit; the invisible
-- barrier below it is normally the next distinct collidable hit (~20 studs).
ENV.PB_FLOOR_API.raycastBelowIgnoring = function(instance, origin, distance)
	local rp = RaycastParams.new()
	rp.FilterType = Enum.RaycastFilterType.Exclude
	rp.IgnoreWater = true
	pcall(function() rp.RespectCanCollide = true end)
	local list = {}
	for _, existing in ipairs(paramsSolid.FilterDescendantsInstances) do list[#list + 1] = existing end
	if instance then list[#list + 1] = instance end
	rp.FilterDescendantsInstances = list
	return workspace:Raycast(origin, Vector3.new(0, -distance, 0), rp)
end

ENV.PB_FLOOR_API.raycastAboveIgnoring = function(instance, origin, distance)
	local rp = RaycastParams.new()
	rp.FilterType = Enum.RaycastFilterType.Exclude
	rp.IgnoreWater = true
	pcall(function() rp.RespectCanCollide = true end)
	local list = {}
	for _, existing in ipairs(paramsSolid.FilterDescendantsInstances) do list[#list + 1] = existing end
	if instance then list[#list + 1] = instance end
	rp.FilterDescendantsInstances = list
	return workspace:Raycast(origin, Vector3.new(0, distance, 0), rp)
end

-- The Mirage lower safety barrier is an EXISTING, invisible collidable part.
-- Never create a replacement platform: accept only a broad, thin, invisible part.
ENV.PB_FLOOR_API.isMirageBarrierHit = function(hit, normalSign)
	if not hit or not hit.Instance then return false end
	local part = hit.Instance
	if not part:IsA("BasePart") then return false end
	local ok, canCollide, transparency, localTransparency, size = pcall(function()
		return part.CanCollide, part.Transparency, part.LocalTransparencyModifier, part.Size
	end)
	if not ok or canCollide ~= true then return false end
	if hit.Normal.Y * (normalSign or 1) < 0.55 then return false end
	local invisible = transparency >= 0.90 or localTransparency >= 0.90
	local broadThin = math.min(size.X, size.Z) >= 64 and size.Y <= 24
	return invisible and broadThin
end

ENV.PB_FLOOR_API.resolveFallMapBarrierTop = function(pos, root)
	-- Both casts originate at the root centre. This yields a clean layout:
	-- above map = map below + barrier second; between = map above + barrier below;
	-- already below = barrier underside above + map further above.
	local downHit, upHit
	pcall(function() downHit = workspace:Raycast(pos, Vector3.new(0, -1024, 0), paramsSolid) end)
	pcall(function() upHit = workspace:Raycast(pos, Vector3.new(0, 1024, 0), paramsSolid) end)

	-- Already below the barrier: only accept it when that invisible barrier is
	-- the nearest upward collidable surface and the map is the next one above.
	if upHit and ENV.PB_FLOOR_API.isMirageBarrierHit(upHit, -1) then
		local nextUp
		pcall(function()
			nextUp = ENV.PB_FLOOR_API.raycastAboveIgnoring(upHit.Instance, upHit.Position + Vector3.new(0, 0.15, 0), 256)
		end)
		if nextUp then
			local gap = nextUp.Position.Y - upHit.Position.Y
			local upDistance = (upHit.Position - pos).Magnitude
			local downDistance = downHit and (downHit.Position - pos).Magnitude or math.huge
			if gap >= 6 and gap <= 48 and upDistance + 3 < downDistance then
				local barrierTop = ENV.PB_FLOOR_API.surfaceTopY(upHit)
				if barrierTop then return barrierTop + 0.05, upHit.Instance end
			end
		end
	end

	-- Between map and barrier: map surface above, invisible barrier below.
	if upHit and downHit and upHit.Position.Y > pos.Y and downHit.Position.Y < pos.Y
		and ENV.PB_FLOOR_API.isMirageBarrierHit(downHit, 1) then
		local gap = upHit.Position.Y - downHit.Position.Y
		if gap >= 6 and gap <= 48 then
			local barrierTop = ENV.PB_FLOOR_API.surfaceTopY(downHit)
			if barrierTop then return barrierTop + 0.05, downHit.Instance end
		end
	end

	-- From above the map: first hit is the map; next hit must be the hidden barrier.
	if downHit and downHit.Instance then
		local nextDown
		pcall(function()
			nextDown = ENV.PB_FLOOR_API.raycastBelowIgnoring(downHit.Instance, downHit.Position - Vector3.new(0, 0.15, 0), 256)
		end)
		if nextDown and ENV.PB_FLOOR_API.isMirageBarrierHit(nextDown, 1) then
			local gap = downHit.Position.Y - nextDown.Position.Y
			if gap >= 6 and gap <= 48 then
				local barrierTop = ENV.PB_FLOOR_API.surfaceTopY(nextDown)
				if barrierTop then return barrierTop + 0.05, nextDown.Instance end
			end
		end
	end
	return nil, nil
end

ENV.PB_FLOOR_API.clampRootToFloor = function()
	if CFG.Floor ~= true or CFG.On.fallmap == true or CFG.On.noclip == true or getFlyDirection() ~= 0 or floorLockY == nil then return end
	local root = getRoot()
	if not (root and root:IsA("BasePart")) then return end
	local pos = root.Position
	local top = floorLockY + 60
	local halfY = math.max(root.Size.Y * 0.5, 2)
	local fixedY = top + halfY + 0.12
	if pos.Y < fixedY - 0.18 then
		pcall(function()
			root.CFrame = CFrame.new(pos.X, fixedY, pos.Z) * (root.CFrame - root.CFrame.Position)
			local v = root.AssemblyLinearVelocity
			if v.Y < 0 then root.AssemblyLinearVelocity = Vector3.new(v.X, 0, v.Z) end
		end)
	end
end

ENV.PB_FLOOR_API.updateFloor = function()
	-- Anti Map Fall uses the real collision surface and the movement solver only.
	if CFG.Floor ~= true or CFG.On.fallmap == true or CFG.On.noclip == true or getFlyDirection() ~= 0 then
		ENV.PB_FLOOR_API.disableSafetyFloor()
		return
	end
	local root = getRoot()
	if not (root and root:IsA("BasePart")) then return end
	local pos = root.Position
	local now = os.clock()
	if floorLockY == nil or now - lastSafeFloorProbeAt >= 0.12 then
		lastSafeFloorProbeAt = now
		local safeTop = ENV.PB_FLOOR_API.resolveSafeFloorTop(pos, root)
		if typeof(safeTop) == "number" then
			local halfY = math.max(root.Size.Y * 0.5, 2)
			local rootAboveSurface = pos.Y - (safeTop + halfY)
			-- Learn a new height only while the root is at/just above that real
			-- surface. A surface 20 studs below means we've already fallen through;
			-- keep the previously locked top instead of following the lower barrier.
			if rootAboveSurface >= -0.35 and rootAboveSurface <= 8 then
				floorLockY = safeTop - 60
			end
		end
	end
	ENV.PB_FLOOR_API.clampRootToFloor()
end

ENV.PB_FLOOR_API.syncFlyHeld = function()
	flyUpHeld = flyUpKeyHeld or flyUpTouchCount > 0
	flyDownHeld = flyDownKeyHeld or flyDownTouchCount > 0
	refreshAnyFeature()
	flagsDirty = true
	forceWriteNoclip()
    pcall(syncFlyCollision)
end

ENV.PB_FLOOR_API.setFlyKeyHeld = function(direction, held)
	if direction == "up" then flyUpKeyHeld = held == true else flyDownKeyHeld = held == true end
	ENV.PB_FLOOR_API.syncFlyHeld()
end

ENV.PB_FLOOR_API.setFlyTouchHeld = function(direction, delta)
	if direction == "up" then flyUpTouchCount = math.max(0, flyUpTouchCount + delta)
	else flyDownTouchCount = math.max(0, flyDownTouchCount + delta) end
	ENV.PB_FLOOR_API.syncFlyHeld()
end

ENV.PB_FLOOR_API.beginFallUnderMap = function()
	floorLockY = nil
	fallMapBarrierY, fallMapBarrierPart = nil, nil
	fallMapState = "pending"
	fallMapPendingAt = os.clock()
	fallMapLastProbe = 0
	-- No noclip until the real lower collision surface is identified.
	forceWriteNoclip()
end

ENV.PB_FLOOR_API.finishFallMapLanding = function(root)
	if fallMapState ~= "landing" and fallMapState ~= "descending" then return end
	if typeof(fallMapBarrierY) ~= "number" then return end
	root = root or getRoot()
	if not (root and root:IsA("BasePart")) then return end
	local halfY = math.max(root.Size.Y * 0.5, 2)
	local standY = fallMapBarrierY + halfY + 0.12
	local pos = root.Position
	-- Only recover if the real barrier was crossed. When just above it, wait
	-- for normal collision to settle instead of holding the character in mid-air.
	if pos.Y < standY - 0.08 then
		pcall(function()
			root.CFrame = CFrame.new(pos.X, standY, pos.Z) * (root.CFrame - root.CFrame.Position)
			local v = root.AssemblyLinearVelocity
			if v.Y < 0 then root.AssemblyLinearVelocity = Vector3.new(v.X, 0, v.Z) end
		end)
	elseif pos.Y > standY + 0.18 then
		return
	end
	pcall(function()
		local v = root.AssemblyLinearVelocity
		if v.Y < 0 then root.AssemblyLinearVelocity = Vector3.new(v.X, 0, v.Z) end
	end)
	fallMapState = "landed"
	forceWriteNoclip()
end

ENV.PB_FLOOR_API.updateFallUnderMap = function()
	if not CFG.On.fallmap or (fallMapState ~= "pending" and fallMapState ~= "descending" and fallMapState ~= "landing") then return end
	local root = getRoot()
	if not (root and root:IsA("BasePart")) then return end
	local now = os.clock()
	if fallMapState == "pending" and now - fallMapLastProbe >= 0.05 then
		fallMapLastProbe = now
		local barrierY, barrierPart = ENV.PB_FLOOR_API.resolveFallMapBarrierTop(root.Position, root)
		if typeof(barrierY) == "number" and barrierPart then
			fallMapBarrierY, fallMapBarrierPart = barrierY, barrierPart
			local halfY = math.max(root.Size.Y * 0.5, 2)
			local standY = barrierY + halfY + 0.12
			if root.Position.Y < standY - 0.25 then
				-- Already below the real barrier: switch collision back on and recover once.
				fallMapState = "landing"
				forceWriteNoclip()
				ENV.PB_FLOOR_API.finishFallMapLanding(root)
			else
				fallMapState = "descending"
				forceWriteNoclip()
			end
		elseif now - fallMapPendingAt > 3.0 then
			-- Fail closed: don't invent a plane and don't leave noclip enabled.
			fallMapState = "failed"
			CFG.On.fallmap = false
			forceWriteNoclip()
			refreshAnyFeature()
			if syncUI then syncUI() end
			warn("[PB V71] Fall Under Map: real lower Mirage barrier not detected; disabled without creating a local platform.")
			return
		end
	end
	if fallMapState == "descending" and typeof(fallMapBarrierY) == "number" then
		local halfY = math.max(root.Size.Y * 0.5, 2)
		local standY = fallMapBarrierY + halfY + 0.12
		if root.Position.Y <= standY + 8 then
			fallMapState = "landing"
			pcall(function()
				local v = root.AssemblyLinearVelocity
				if v.Y < -24 then root.AssemblyLinearVelocity = Vector3.new(v.X, -24, v.Z) end
			end)
			forceWriteNoclip() -- false: let Mirage's real barrier catch the player
		end
	end
	if fallMapState == "landing" and typeof(fallMapBarrierY) == "number" then
		local halfY = math.max(root.Size.Y * 0.5, 2)
		local standY = fallMapBarrierY + halfY + 0.12
		if root.Position.Y <= standY + 0.18 then ENV.PB_FLOOR_API.finishFallMapLanding(root) end
	end
end



restoreStopCharacter = function()
    -- V35 avoids conflicting writes to duplicated Humanoids and assembly velocities, so there is
    -- nothing to restore. This remains as a compatibility cleanup entry point.
    moveHookState.moveClearHumanoids = 0
end

moveHookState.hardLockRoot = function()
    if not wantMoveBlock() then
        moveHookState.moveClearHumanoids = 0
        return
    end

    local now = os.clock()
    -- The command hook only suppresses the outgoing movement flag; it is not
    -- a physical brake. Keep the local Humanoid move request neutral as well.
    -- RenderStep is the sole caller; rate-limit fallback work to 30 Hz.
    if now - (moveHookState.fallbackBrakeAt or 0) < (1 / 30) then return end
    moveHookState.fallbackBrakeAt = now
    moveHookState.stopBrakeCalls += 1
    moveHookState.moveClearHumanoids = 0
    -- dd.u.Step already sends a neutral moving flag + zero direction. Repeated
    -- Humanoid:Move(0) writes on top of that boundary can fight the game's
    -- animation/controller update and look like running-in-place jitter.
    -- Keep this fallback only when the command hook is unavailable (or Force Stop is used).
    if CFG.On.autostop == true and CFG.On.forcestop ~= true and moveHookState.ddStep == true then
        return
    end
    local model = getChar()
    if not model then return end

    local hum = model:FindFirstChildWhichIsA("Humanoid", true)
    if hum then
        local ok = pcall(function() hum:Move(Vector3.zero, false) end)
        if ok then
            moveHookState.moveClearHumanoids = 1
            moveHookState.stopBrakeWrites += 1
        end
    end

    -- No AssemblyLinearVelocity or CFrame writes here. If the native movement
    -- boundary is unavailable, clear only the Humanoid's requested move vector.
    moveHookState.moveClearCalls += 1
end

local function tickLive()
	if not hooked then installStepHook() end
	local stopTag = "as-off"
	if CFG.On.forcestop then stopTag = "FORCE"
	elseif autoStopActive or os.clock() < stopHoldUntil then stopTag = "STOP"
	elseif CFG.On.autostop then stopTag = "as-ready" end
	local extra = ""
	if stopEngaged then extra ..= " LOCK" end
	if CFG.On.fallmap then extra ..= " FALL" elseif CFG.Floor then extra ..= " FLOOR" end
	if not needsStepRewrite() then extra ..= " passthru" end
	local nsState = nsControllerIsCurrent() and (wantClientNoSpread() and "ON" or "CACHED")
		or (wantClientNoSpread() and "SCAN" or "OFF")
	status = string.format("AS=%s spd=%.2f scope=%s damp=%.3f brake=%s dd=%s/%d keyup=%s:%d cas=%s key=%s/%s pm=%s mv=%d clr=%d fallback=%d/%d hits=%d steps=%d hit=%s scopeMiss=%d LOCAL %s%s r=%.2f delay=%.2f NS=%s",
        CFG.AutoStopPhase, CFG.AutoStopSpeed,
        moveHookState.solverStopApplied and "LOCAL" or "--",
        moveHookState.solverDampFactor or 1,
        autoStopBrakeActive and "SOLVER" or "off",
        moveHookState.ddStep and "ON" or "off", moveHookState.ddStepCalls or 0,
        moveVirtualMode, moveKeyReleaseCount,
        moveSinkBound and "SINK" or "-",
        moveHookState.isKeyDown and "Y" or "-",
        moveHookState.getKeysPressed and "Y" or "-",
        moveHookState.playerModule and "Y" or "-",
        moveHookState.moveClearHumanoids, moveHookState.moveClearCalls, moveHookState.stopBrakeCalls, moveHookState.stopBrakeWrites,
        hookHits, stopZeroCount, lastHitName,
        moveHookState.solverScopeMisses or 0, stopTag, extra,
        CFG.AS_Reaction or 0, CFG.AS_Delay or 0, nsState)
    status ..= string.format(" bhopUnwind=%d", moveHookState.bhopStopUnwindSteps)
    status ..= string.format(" JUMP=%s BHOP=%s SPEED=%s undoJ=%s undoB=%s undoS=%s",
        CFG.On.customjump and "ON" or "off",
        CFG.On.custombhop and "ON" or "off",
        CFG.On.customspeed and "ON" or "off",
        pendingCustomJumpUndo and "yes" or "no",
        pendingCustomBhopUndo and "yes" or "no",
        pendingCustomSpeedReset and "yes" or "no")
end

-- Keep GUI state and the large builder off the crowded main chunk.
-- Luau limits a function/chunk to 200 local registers.
ENV.PB_GUI = nil
ENV.PB_BUILD_GUI = function()
	ENV.PB_GUI = Instance.new("ScreenGui")
ENV.PB_GUI.Name = "PB_BHOP"
ENV.PB_GUI.ResetOnSpawn = false
ENV.PB_GUI.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ENV.PB_GUI.IgnoreGuiInset = true
ENV.PB_GUI.DisplayOrder = 10000
ENV.PB_GUI.Enabled = true
-- PlayerGui is the reliable path on touch clients; CoreGui is only a fallback.
local playerGui = LP:FindFirstChildOfClass("PlayerGui")
if not playerGui then
    pcall(function() playerGui = LP:WaitForChild("PlayerGui", UIS.TouchEnabled and 12 or 5) end)
end
if playerGui then
    local oldGui = playerGui:FindFirstChild("PB_BHOP")
    if oldGui then pcall(function() oldGui:Destroy() end) end
    ENV.PB_GUI.Parent = playerGui
else
    pcall(function() ENV.PB_GUI.Parent = CoreGui end)
end
if not ENV.PB_GUI.Parent then
    warn("[PB V64] ScreenGui could not be parented to PlayerGui/CoreGui")
    return
end

local UI_W = IS_MOBILE and 720 or 820
local UI_H = IS_MOBILE and 500 or 540
local ROW_H = IS_MOBILE and 34 or 31

-- Dragging is delegated to Roblox UIDragDetector (native mouse/touch tracking).
-- Script code applies only the detector's screen-space delta to root UDim2 offsets.
local TXT = IS_MOBILE and 14 or 14
local TITLE_H = 52

-- Neutral liquid-glass palettes: no pink/white default and readable contrast.
local THEMES = {
	obsidian = {
		-- True obsidian base with champagne-bronze glass reflections.
		bg = Color3.fromRGB(8, 10, 14), bg2 = Color3.fromRGB(36, 32, 28),
		row = Color3.fromRGB(34, 35, 39), rowOff = Color3.fromRGB(43, 45, 49),
		on = Color3.fromRGB(214, 183, 137), onSoft = Color3.fromRGB(110, 82, 52),
		accent = Color3.fromRGB(255, 228, 190), text = Color3.fromRGB(255, 253, 248),
		muted = Color3.fromRGB(224, 216, 203), gold = Color3.fromRGB(250, 209, 155),
		g0 = Color3.fromRGB(51, 40, 29), g1 = Color3.fromRGB(2, 3, 6),
		title0 = Color3.fromRGB(75, 55, 37), title1 = Color3.fromRGB(10, 12, 16),
	},
	lime = {
		-- Deep olive glass with crisp chartreuse highlights.
		bg = Color3.fromRGB(10, 15, 7), bg2 = Color3.fromRGB(34, 47, 22),
		row = Color3.fromRGB(35, 46, 28), rowOff = Color3.fromRGB(43, 56, 34),
		on = Color3.fromRGB(164, 213, 82), onSoft = Color3.fromRGB(83, 112, 43),
		accent = Color3.fromRGB(216, 255, 143), text = Color3.fromRGB(247, 255, 232),
		muted = Color3.fromRGB(213, 232, 185), gold = Color3.fromRGB(205, 239, 133),
		g0 = Color3.fromRGB(58, 83, 30), g1 = Color3.fromRGB(3, 6, 2),
		title0 = Color3.fromRGB(77, 107, 38), title1 = Color3.fromRGB(11, 17, 7),
	},
	pearl = {
		bg = Color3.fromRGB(29, 32, 36), bg2 = Color3.fromRGB(110, 108, 101),
		row = Color3.fromRGB(65, 68, 69), rowOff = Color3.fromRGB(76, 78, 78),
		on = Color3.fromRGB(218, 211, 195), onSoft = Color3.fromRGB(132, 129, 120),
		accent = Color3.fromRGB(247, 239, 222), text = Color3.fromRGB(255, 253, 247),
		muted = Color3.fromRGB(231, 226, 214), gold = Color3.fromRGB(239, 221, 184),
		g0 = Color3.fromRGB(126, 123, 113), g1 = Color3.fromRGB(17, 21, 25),
		title0 = Color3.fromRGB(144, 141, 130), title1 = Color3.fromRGB(39, 43, 46),
	},
	graphite = {
		bg = Color3.fromRGB(18, 23, 28), bg2 = Color3.fromRGB(77, 94, 99),
		row = Color3.fromRGB(53, 63, 67), rowOff = Color3.fromRGB(64, 74, 78),
		on = Color3.fromRGB(180, 203, 205), onSoft = Color3.fromRGB(87, 116, 122),
		accent = Color3.fromRGB(218, 238, 239), text = Color3.fromRGB(250, 253, 251),
		muted = Color3.fromRGB(207, 225, 226), gold = Color3.fromRGB(226, 220, 195),
		g0 = Color3.fromRGB(88, 114, 120), g1 = Color3.fromRGB(10, 15, 19),
		title0 = Color3.fromRGB(88, 123, 129), title1 = Color3.fromRGB(27, 36, 41),
	},
	stone = {
		bg = Color3.fromRGB(30, 26, 24), bg2 = Color3.fromRGB(112, 82, 57),
		row = Color3.fromRGB(65, 56, 49), rowOff = Color3.fromRGB(77, 65, 55),
		on = Color3.fromRGB(211, 174, 129), onSoft = Color3.fromRGB(133, 96, 63),
		accent = Color3.fromRGB(248, 219, 180), text = Color3.fromRGB(255, 250, 241),
		muted = Color3.fromRGB(230, 211, 188), gold = Color3.fromRGB(246, 205, 151),
		g0 = Color3.fromRGB(137, 99, 67), g1 = Color3.fromRGB(16, 14, 13),
		title0 = Color3.fromRGB(154, 111, 73), title1 = Color3.fromRGB(39, 30, 25),
	},
	burgundy = {
		bg = Color3.fromRGB(23, 8, 15), bg2 = Color3.fromRGB(91, 24, 48),
		row = Color3.fromRGB(53, 25, 36), rowOff = Color3.fromRGB(68, 29, 45),
		on = Color3.fromRGB(190, 75, 111), onSoft = Color3.fromRGB(112, 35, 64),
		accent = Color3.fromRGB(255, 157, 188), text = Color3.fromRGB(255, 242, 247),
		muted = Color3.fromRGB(226, 183, 199), gold = Color3.fromRGB(255, 190, 211),
		g0 = Color3.fromRGB(103, 29, 57), g1 = Color3.fromRGB(10, 3, 8),
		title0 = Color3.fromRGB(116, 31, 62), title1 = Color3.fromRGB(19, 7, 14),
	},
	softpink = {
		bg = Color3.fromRGB(28, 17, 25), bg2 = Color3.fromRGB(112, 68, 91),
		row = Color3.fromRGB(64, 42, 57), rowOff = Color3.fromRGB(78, 51, 69),
		on = Color3.fromRGB(230, 151, 190), onSoft = Color3.fromRGB(135, 79, 111),
		accent = Color3.fromRGB(255, 205, 226), text = Color3.fromRGB(255, 247, 251),
		muted = Color3.fromRGB(232, 199, 215), gold = Color3.fromRGB(255, 220, 235),
		g0 = Color3.fromRGB(111, 65, 91), g1 = Color3.fromRGB(12, 7, 12),
		title0 = Color3.fromRGB(135, 75, 108), title1 = Color3.fromRGB(27, 15, 24),
	},
	ocean = {
		bg = Color3.fromRGB(7, 19, 29), bg2 = Color3.fromRGB(28, 83, 112),
		row = Color3.fromRGB(25, 49, 63), rowOff = Color3.fromRGB(31, 61, 78),
		on = Color3.fromRGB(69, 177, 211), onSoft = Color3.fromRGB(32, 104, 137),
		accent = Color3.fromRGB(158, 231, 248), text = Color3.fromRGB(241, 252, 255),
		muted = Color3.fromRGB(184, 221, 231), gold = Color3.fromRGB(193, 241, 250),
		g0 = Color3.fromRGB(25, 91, 120), g1 = Color3.fromRGB(3, 9, 15),
		title0 = Color3.fromRGB(27, 105, 139), title1 = Color3.fromRGB(7, 20, 30),
	},
	violet = {
		bg = Color3.fromRGB(16, 11, 29), bg2 = Color3.fromRGB(72, 48, 119),
		row = Color3.fromRGB(43, 34, 65), rowOff = Color3.fromRGB(54, 42, 80),
		on = Color3.fromRGB(151, 119, 231), onSoft = Color3.fromRGB(84, 61, 147),
		accent = Color3.fromRGB(213, 194, 255), text = Color3.fromRGB(250, 247, 255),
		muted = Color3.fromRGB(211, 199, 235), gold = Color3.fromRGB(226, 215, 255),
		g0 = Color3.fromRGB(79, 56, 132), g1 = Color3.fromRGB(7, 5, 15),
		title0 = Color3.fromRGB(90, 62, 153), title1 = Color3.fromRGB(17, 11, 30),
	},
}
-- V86: visual style is independent from the selected color palette.
-- Color chips remain available in both visual modes.
ENV.PB_AERO_UI = {
    mode = "liquid",
    aeroBase = {
        bg = Color3.fromRGB(222, 246, 254),
        bg2 = Color3.fromRGB(16, 133, 195),
        row = Color3.fromRGB(247, 253, 255),
        rowOff = Color3.fromRGB(227, 246, 253),
        on = Color3.fromRGB(47, 183, 222),
        onSoft = Color3.fromRGB(12, 132, 190),
        accent = Color3.fromRGB(8, 117, 171),
        text = Color3.fromRGB(8, 54, 82),
        muted = Color3.fromRGB(44, 104, 132),
        gold = Color3.fromRGB(229, 255, 156),
        g0 = Color3.fromRGB(237, 252, 255),
        g1 = Color3.fromRGB(91, 194, 225),
        title0 = Color3.fromRGB(37, 178, 222),
        title1 = Color3.fromRGB(8, 105, 175),
    },
    aeroTints = {
        obsidian = { accent = Color3.fromRGB(35, 142, 183), on = Color3.fromRGB(30, 179, 201), onSoft = Color3.fromRGB(13, 105, 152), gold = Color3.fromRGB(224, 255, 162) },
        lime = { accent = Color3.fromRGB(61, 157, 83), on = Color3.fromRGB(112, 209, 94), onSoft = Color3.fromRGB(37, 132, 76), gold = Color3.fromRGB(239, 255, 149) },
        pearl = { accent = Color3.fromRGB(49, 166, 193), on = Color3.fromRGB(106, 215, 227), onSoft = Color3.fromRGB(33, 134, 172), gold = Color3.fromRGB(255, 247, 192) },
        graphite = { accent = Color3.fromRGB(43, 125, 172), on = Color3.fromRGB(63, 168, 205), onSoft = Color3.fromRGB(29, 100, 145), gold = Color3.fromRGB(193, 244, 255) },
        stone = { accent = Color3.fromRGB(187, 122, 54), on = Color3.fromRGB(232, 170, 82), onSoft = Color3.fromRGB(157, 91, 43), gold = Color3.fromRGB(255, 231, 154) },
        burgundy = { accent = Color3.fromRGB(184, 70, 105), on = Color3.fromRGB(232, 111, 137), onSoft = Color3.fromRGB(157, 51, 91), gold = Color3.fromRGB(255, 211, 176) },
        softpink = { accent = Color3.fromRGB(191, 100, 159), on = Color3.fromRGB(235, 146, 198), onSoft = Color3.fromRGB(158, 73, 139), gold = Color3.fromRGB(255, 222, 239) },
        ocean = { accent = Color3.fromRGB(8, 128, 169), on = Color3.fromRGB(28, 196, 198), onSoft = Color3.fromRGB(0, 105, 157), gold = Color3.fromRGB(220, 255, 160) },
        violet = { accent = Color3.fromRGB(111, 101, 190), on = Color3.fromRGB(155, 143, 226), onSoft = Color3.fromRGB(80, 83, 163), gold = Color3.fromRGB(226, 220, 255) },
    },
}
local themeName = "obsidian"
local GLASS_MAIN_OPACITY = 0.34
local GLASS_PANEL_OPACITY = 0.40
local COL = {}
for k, v in pairs(THEMES[themeName]) do COL[k] = v end

local function addCorner(p, r)
	local c = Instance.new("UICorner")
	c.CornerRadius = UDim.new(0, r or 8)
	c.Parent = p
	return c
end
local function addGrad(p, c0, c1, rot)
	local g = Instance.new("UIGradient")
	g.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, c0),
		ColorSequenceKeypoint.new(1, c1),
	})
	g.Rotation = rot or 90
	g.Parent = p
	return g
end
local function addStroke(p, color, th)
	local st = Instance.new("UIStroke")
	st.Color = color or COL.accent
	st.Thickness = th or 1
	st.Transparency = 0.5
	st.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	st.Parent = p
	return st
end
local function addLayeredShadow(host, w, h)
	for i, transparency in ipairs({ 0.925, 0.955, 0.978 }) do
		local sh = Instance.new("Frame")
		sh.Name = "Shadow" .. i
		local pad = 6 + i * 5
		sh.Size = UDim2.fromOffset(w + pad, h + pad)
		sh.Position = UDim2.fromOffset(-pad * 0.38, 4 + i * 2.5)
		sh.BackgroundColor3 = Color3.fromRGB(8, 10, 13)
		sh.BackgroundTransparency = transparency
		sh.BorderSizePixel = 0
		sh.ZIndex = 1
		sh.Parent = host
		addCorner(sh, 24)
	end
end
local function addGloss(parent, heightScale)
	local gloss = Instance.new("Frame")
	gloss.Name = "Gloss"
	gloss.Size = UDim2.new(1, 0, heightScale or 0.34, 0)
	gloss.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	gloss.BackgroundTransparency = 0.86
	gloss.BorderSizePixel = 0
	gloss.ZIndex = (parent.ZIndex or 1) + 1
	gloss.Active = false
	gloss.Parent = parent
	addCorner(gloss, 20)
	local gg = addGrad(gloss, Color3.fromRGB(255, 255, 255), Color3.fromRGB(255, 255, 255), 90)
	gg.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0.42),
		NumberSequenceKeypoint.new(0.55, 0.84),
		NumberSequenceKeypoint.new(1, 1),
	})
	return gloss
end

local function bindGlassButtonMotion(button, baseTransparency)
    if not button or button:GetAttribute("PB_GlassMotionBound") then return end
    button:SetAttribute("PB_GlassMotionBound", true)
    button.AutoButtonColor = false
    local scale = Instance.new("UIScale")
    scale.Name = "GlassPressScale"
    scale.Scale = 1
    scale.Parent = button
    local stroke = button:FindFirstChildOfClass("UIStroke")
    local activeTween
    local pressed = false
    local function animate(down, hovered)
        if activeTween then activeTween:Cancel() end
        local targetScale = down and 0.965 or (hovered and 1.012 or 1)
        activeTween = TweenService:Create(scale,
            TweenInfo.new(down and 0.075 or 0.15, Enum.EasingStyle.Quart,
                down and Enum.EasingDirection.Out or Enum.EasingDirection.Out),
            { Scale = targetScale }
        )
        activeTween:Play()
        if stroke then
            local solidBind = button:GetAttribute("PB_KeepSolid") == true
            local st = TweenService:Create(stroke,
                TweenInfo.new(0.14, Enum.EasingStyle.Sine, Enum.EasingDirection.Out),
                { Transparency = down and 0.06 or (hovered and (solidBind and 0.08 or 0.16) or (solidBind and 0.10 or 0.40)) }
            )
            st:Play()
        end
        if button:IsA("TextButton") then
            local solidBind = button:GetAttribute("PB_KeepSolid") == true
            local targetTransparency = down and (solidBind and 0.02 or 0.08)
                or (hovered and (solidBind and (baseTransparency or 0.02) or 0.20) or baseTransparency or 0.34)
            TweenService:Create(button,
                TweenInfo.new(0.14, Enum.EasingStyle.Sine, Enum.EasingDirection.Out),
                { BackgroundTransparency = targetTransparency }
            ):Play()
        end
    end
    button.MouseButton1Down:Connect(function()
        pressed = true
        animate(true, true)
    end)
    button.MouseButton1Up:Connect(function()
        pressed = false
        animate(false, true)
    end)
    button.MouseEnter:Connect(function()
        if not pressed then animate(false, true) end
    end)
    button.MouseLeave:Connect(function()
        pressed = false
        animate(false, false)
    end)
end

-- Shared palette-aware control skin. No bind or step button may keep a hard-coded blue tint.
ENV.PB_AERO_UI.stepButtons = ENV.PB_AERO_UI.stepButtons or {}
ENV.PB_AERO_UI.controlTextFor = function(color)
    local function linear(v)
        if v <= 0.04045 then return v / 12.92 end
        return ((v + 0.055) / 1.055) ^ 2.4
    end
    local luminance = 0.2126 * linear(color.R) + 0.7152 * linear(color.G) + 0.0722 * linear(color.B)
    local darkInk = Color3.fromRGB(0, 15, 24)
    local darkLuminance = 0.2126 * linear(darkInk.R) + 0.7152 * linear(darkInk.G) + 0.0722 * linear(darkInk.B)
    local whiteContrast = 1.05 / (luminance + 0.05)
    local darkContrast = (luminance + 0.05) / (darkLuminance + 0.05)
    return darkContrast > whiteContrast and darkInk or Color3.fromRGB(255, 255, 255)
end
ENV.PB_STYLE_BIND_BUTTON = function(button, active)
    if not button or not button.Parent then return end
    local aeroMode = ENV.PB_AERO_UI and ENV.PB_AERO_UI.mode == "aero"
    local fill
    if aeroMode then
        fill = active and COL.onSoft:Lerp(COL.on, 0.34) or COL.onSoft:Lerp(COL.accent, 0.12)
    else
        fill = active and COL.onSoft:Lerp(COL.accent, 0.20) or COL.rowOff:Lerp(COL.accent, 0.08)
    end
    button:SetAttribute("PB_KeepSolid", true)
    button:SetAttribute("PB_IsBindButton", true)
    button.AutoButtonColor = false
    button.BackgroundColor3 = fill
    button.BackgroundTransparency = aeroMode and 0.02 or 0.08
    -- Keep text on the TextButton itself free of UIGradient: Roblox applies a
    -- button's UIGradient to its glyphs as well as its background.
    button.TextColor3 = ENV.PB_AERO_UI.controlTextFor(fill)
    button.TextTransparency = 0
    button.TextStrokeTransparency = 1
    button.Font = Enum.Font.GothamBold
    button.TextSize = (button.Size.Y.Scale > 0 or button.Size.Y.Offset >= 28) and 12 or 11
    button.TextXAlignment = Enum.TextXAlignment.Center
    button.TextYAlignment = Enum.TextYAlignment.Center
    button.BorderSizePixel = 0
    local stroke = button:FindFirstChildOfClass("UIStroke")
    if not stroke then stroke = addStroke(button, COL.accent, 1) end
    stroke.Color = aeroMode and COL.accent:Lerp(Color3.fromRGB(255,255,255), 0.24) or COL.accent
    stroke.Thickness = active and 1.35 or 1.0
    stroke.Transparency = active and 0.04 or (aeroMode and 0.16 or 0.28)
    stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    local corner = button:FindFirstChildOfClass("UICorner")
    if not corner then corner = addCorner(button, 9) end
    corner.CornerRadius = UDim.new(0, math.max(7, math.min(10, math.floor(button.AbsoluteSize.Y * 0.34))))
    -- Remove old gradients and decorative overlays that previously washed out
    -- the text in Liquid Glass and made the bind look like stacked plastic.
    for _, oldName in ipairs({"BindGradient", "BindGloss", "BindLowerRim", "BindSurface"}) do
        local old = button:FindFirstChild(oldName)
        if old then old:Destroy() end
    end
end
ENV.PB_STYLE_STEP_BUTTON = function(button, positive)
    if not button or not button.Parent then return end
    local aeroMode = ENV.PB_AERO_UI and ENV.PB_AERO_UI.mode == "aero"
    local fill
    if aeroMode then
        fill = positive and COL.onSoft:Lerp(COL.accent, 0.25) or COL.onSoft:Lerp(Color3.fromRGB(255,255,255), 0.34)
    else
        fill = positive and COL.onSoft:Lerp(COL.accent, 0.18) or COL.rowOff:Lerp(COL.accent, 0.06)
    end
    button:SetAttribute("PB_KeepSolid", true)
    button:SetAttribute("PB_StepButton", true)
    button.AutoButtonColor = false
    button.BackgroundColor3 = fill
    button.BackgroundTransparency = aeroMode and 0.02 or 0.08
    button.TextColor3 = ENV.PB_AERO_UI.controlTextFor(fill)
    button.TextTransparency = 0
    button.TextStrokeTransparency = 1
    button.Font = Enum.Font.GothamBold
    button.TextSize = 17
    button.BorderSizePixel = 0
    local corner = button:FindFirstChildOfClass("UICorner")
    if not corner then corner = addCorner(button, 9) end
    corner.CornerRadius = UDim.new(0, 9)
    local edge = button:FindFirstChildOfClass("UIStroke")
    if not edge then edge = addStroke(button, COL.accent, 1) end
    edge.Color = aeroMode and COL.accent:Lerp(Color3.fromRGB(255,255,255), 0.28) or COL.accent
    edge.Thickness = positive and 1.15 or 0.95
    edge.Transparency = positive and 0.14 or 0.24
    -- Old StepGloss/StepLowerRim made the 27px controls look cluttered.
    for _, oldName in ipairs({"StepGloss", "StepLowerRim", "StepGradient"}) do
        local old = button:FindFirstChild(oldName)
        if old then old:Destroy() end
    end
end
ENV.PB_STYLE_VALUE_INPUT = function(box)
    if not box or not box.Parent then return end
    local aeroMode = ENV.PB_AERO_UI and ENV.PB_AERO_UI.mode == "aero"
    local fill = aeroMode and Color3.fromRGB(250, 254, 255):Lerp(COL.accent, 0.10) or COL.rowOff
    box.BackgroundColor3 = fill
    box.BackgroundTransparency = aeroMode and 0.025 or 0.12
    box.TextColor3 = aeroMode and ENV.PB_AERO_UI.controlTextFor(fill) or COL.text
    box.TextStrokeTransparency = 1
    box.PlaceholderColor3 = aeroMode and Color3.fromRGB(67, 117, 139) or COL.muted
    local edge = box:FindFirstChildOfClass("UIStroke")
    if not edge then edge = addStroke(box, COL.accent, 0.8) end
    if edge then edge.Color = COL.accent; edge.Transparency = aeroMode and 0.22 or 0.34 end
end

local shell = Instance.new("Frame")
shell.Name = "Shell"
shell.Size = UDim2.fromOffset(UI_W + 20, UI_H + 20)
shell.AnchorPoint = Vector2.new(0.5, 0.5)
shell.Position = UDim2.fromScale(0.5, 0.5)
shell.BackgroundTransparency = 1
shell.BorderSizePixel = 0
shell.Parent = ENV.PB_GUI
local responsiveScale = Instance.new("UIScale")
responsiveScale.Name = "ResponsiveScale"
responsiveScale.Parent = shell
local viewportConn
local bubbleViewportConn
local function updateResponsiveScale()
    local camera = workspace.CurrentCamera
    local viewport = camera and camera.ViewportSize or Vector2.new(1280, 720)
    local availableW = math.max(240, viewport.X - (IS_MOBILE and 18 or 36))
    local availableH = math.max(220, viewport.Y - (IS_MOBILE and 48 or 36))
    local fit = math.min(availableW / (UI_W + 20), availableH / (UI_H + 20), 1)
    responsiveScale.Scale = math.max(0.36, fit)
end
updateResponsiveScale()
local function bindViewportCamera()
    if viewportConn then pcall(function() viewportConn:Disconnect() end); viewportConn = nil end
    ENV.PB_UI_VIEWPORT_CONN = nil
    local camera = workspace.CurrentCamera
    if camera then
        viewportConn = camera:GetPropertyChangedSignal("ViewportSize"):Connect(updateResponsiveScale)
        ENV.PB_UI_VIEWPORT_CONN = viewportConn
    end
    updateResponsiveScale()
end
bindViewportCamera()
addLayeredShadow(shell, UI_W, UI_H)

local main = Instance.new("Frame")
main.Name = "Main"
main.Size = UDim2.fromOffset(UI_W, UI_H)
main.Position = UDim2.fromOffset(10, 6)
main.BackgroundColor3 = COL.bg
main.BackgroundTransparency = GLASS_MAIN_OPACITY
main.BorderSizePixel = 0
main.Active = true
main.ClipsDescendants = true
main.ZIndex = 2
main.Parent = shell
local uiMotionScale = Instance.new("UIScale")
uiMotionScale.Name = "GlassMotionScale"
uiMotionScale.Scale = 1
uiMotionScale.Parent = main
addCorner(main, 24)
local mainGrad = addGrad(main, COL.g0, COL.g1, 135)
mainGrad.Transparency = NumberSequence.new({
	NumberSequenceKeypoint.new(0, 0.38),
	NumberSequenceKeypoint.new(0.48, 0.52),
	NumberSequenceKeypoint.new(1, 0.66),
})
addStroke(main, Color3.fromRGB(255, 236, 204), 1.25)
local mainStroke = main:FindFirstChildOfClass("UIStroke")
if mainStroke then
	mainStroke.Color = COL.accent
	mainStroke.Transparency = 0.12
	mainStroke.Thickness = 1.1
end

-- Liquid-glass engraving layer: topographic contours, faceted diagrams, instrument ticks,
-- circuit traces and floating dust. Decorations stay behind the functional panels.
local innerGlassRim = Instance.new("Frame")
innerGlassRim.Name = "InnerGlassRim"
innerGlassRim.Size = UDim2.new(1, -6, 1, -6)
innerGlassRim.Position = UDim2.fromOffset(3, 3)
innerGlassRim.BackgroundTransparency = 1
innerGlassRim.BorderSizePixel = 0
innerGlassRim.ZIndex = 3
innerGlassRim.Active = false
innerGlassRim.Parent = main
addCorner(innerGlassRim, 21)
local innerRimStroke = Instance.new("UIStroke")
innerRimStroke.Color = COL.accent
innerRimStroke.Thickness = 0.7
innerRimStroke.Transparency = 0.54
innerRimStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
innerRimStroke.Parent = innerGlassRim

local patternA = COL.accent
local patternB = COL.gold
local patternRoot = Instance.new("Frame")
patternRoot.Name = "GlassPattern"
patternRoot.Size = UDim2.fromScale(1, 1)
patternRoot.BackgroundTransparency = 1
patternRoot.BorderSizePixel = 0
patternRoot.ZIndex = 3
patternRoot.Active = false
patternRoot.Parent = main

local function addPatternLine(name, x1, y1, x2, y2, color, transparency, thickness)
    local dx, dy = x2 - x1, y2 - y1
    local length = math.sqrt(dx * dx + dy * dy)
    local line = Instance.new("Frame")
    line.Name = name
    line.AnchorPoint = Vector2.new(0.5, 0.5)
    line.Size = UDim2.fromOffset(length, thickness or 1)
    line.Position = UDim2.fromOffset((x1 + x2) * 0.5, (y1 + y2) * 0.5)
    line.Rotation = math.deg(math.atan2(dy, dx))
    line.BackgroundColor3 = color
    line.BackgroundTransparency = transparency or 0
    line.BorderSizePixel = 0
    line.ZIndex = 3
    line.Active = false
    line.Parent = patternRoot
    return line
end

local function addPatternRing(name, x, y, diameter, color, transparency, thickness)
    local ring = Instance.new("Frame")
    ring.Name = name
    ring.Size = UDim2.fromOffset(diameter, diameter)
    ring.Position = UDim2.fromOffset(x, y)
    ring.BackgroundTransparency = 1
    ring.BorderSizePixel = 0
    ring.ZIndex = 3
    ring.Active = false
    ring.Parent = patternRoot
    addCorner(ring, math.floor(diameter / 2))
    local stroke = Instance.new("UIStroke")
    stroke.Color = color
    stroke.Thickness = thickness or 1
    stroke.Transparency = transparency
    stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    stroke.Parent = ring
    return stroke
end

local function addPatternDiamond(name, x, y, size, color, transparency)
    local diamond = Instance.new("Frame")
    diamond.Name = name
    diamond.AnchorPoint = Vector2.new(0.5, 0.5)
    diamond.Size = UDim2.fromOffset(size, size)
    diamond.Position = UDim2.fromOffset(x, y)
    diamond.Rotation = 45
    diamond.BackgroundColor3 = color
    diamond.BackgroundTransparency = transparency or 0
    diamond.BorderSizePixel = 0
    diamond.ZIndex = 3
    diamond.Active = false
    diamond.Parent = patternRoot
    addCorner(diamond, 2)
    return diamond
end

local function addDotCluster(name, x, y, rows, columns, spacing, color, transparency)
    local dots = {}
    local dotSize = 2.5
    for row = 0, rows - 1 do
        for column = 0, columns - 1 do
            local dot = Instance.new("Frame")
            dot.Name = name .. "_" .. row .. "_" .. column
            dot.Size = UDim2.fromOffset(dotSize, dotSize)
            dot.Position = UDim2.fromOffset(
                x + column * spacing,
                y + row * spacing
            )
            dot.BackgroundColor3 = color
            dot.BackgroundTransparency = transparency or 0
            dot.BorderSizePixel = 0
            dot.ZIndex = 3
            dot.Active = false
            dot.Parent = patternRoot
            addCorner(dot, 2)
            dots[#dots + 1] = dot
        end
    end
    return dots
end

local orbitStrokes = {}
local contourAccents = {}
local animatedDiamonds = {}

-- Dense, fine topographic contours. The loops are separated into corner islands
-- so the pattern reads as intentional glass engraving rather than tangled scribbles.
local function addContourLoop(name, cx, cy, rx, ry, color, transparency, phase, segments)
    local result = {}
    local count = segments or 26
    local previous
    for step = 0, count do
        local angle = (step / count) * math.pi * 2
        local ripple = 1 + 0.035 * math.sin(angle * 3 + (phase or 0))
                    + 0.018 * math.cos(angle * 5 + (phase or 0) * 0.7)
        local point = Vector2.new(
            cx + math.cos(angle) * rx * ripple,
            cy + math.sin(angle) * ry * ripple
        )
        if previous then
            local line = addPatternLine(name .. "_" .. step,
                previous.X, previous.Y, point.X, point.Y,
                color, transparency, 0.9)
            result[#result + 1] = line
        end
        previous = point
    end
    if #result > 0 then
        contourAccents[#contourAccents + 1] = result[math.floor(#result * 0.32) + 1]
        contourAccents[#contourAccents + 1] = result[math.floor(#result * 0.76) + 1]
    end
    return result
end

local function addHexFrame(name, cx, cy, radius, color, transparency)
    local pts = {}
    for i = 0, 5 do
        local a = math.rad(30 + i * 60)
        pts[#pts + 1] = Vector2.new(cx + math.cos(a) * radius, cy + math.sin(a) * radius)
    end
    local lines = {}
    for i = 1, 6 do
        local a, b = pts[i], pts[(i % 6) + 1]
        lines[#lines + 1] = addPatternLine(name .. "_Edge" .. i,
            a.X, a.Y, b.X, b.Y, color, transparency, 1.05)
    end
    for i = 1, 3 do
        local a, b = pts[i], pts[i + 3]
        lines[#lines + 1] = addPatternLine(name .. "_Spoke" .. i,
            a.X, a.Y, b.X, b.Y, color, math.min(0.96, transparency + 0.12), 0.8)
    end
    return lines
end

local function addRadialTicks(name, cx, cy, innerRadius, outerRadius, count, color, transparency)
    for i = 0, count - 1 do
        local a = (i / count) * math.pi * 2
        local r2 = outerRadius - ((i % 3 == 0) and 0 or 5)
        local x1, y1 = cx + math.cos(a) * innerRadius, cy + math.sin(a) * innerRadius
        local x2, y2 = cx + math.cos(a) * r2, cy + math.sin(a) * r2
        addPatternLine(name .. "_" .. i, x1, y1, x2, y2,
            color, transparency + ((i % 2 == 0) and 0 or 0.08), 0.9)
    end
end

-- Upper-left: layered topographic map + a fine radial instrument ring.
for i = 1, 5 do
    addContourLoop("TopoNorthWest_" .. i, 98, 134,
        30 + i * 13, 18 + i * 8, patternA, 0.78 + i * 0.025, i * 0.7, 28)
end
orbitStrokes[#orbitStrokes + 1] = addPatternRing("NorthWestInstrumentRing",
    34, 72, 76, patternB, 0.68, 1.0)
addRadialTicks("NorthWestTicks", 72, 110, 53, 65, 16, patternB, 0.70)

-- Upper-right: a faceted hex / molecule diagram with detached satellite nodes.
addHexFrame("HexPrismNorth", UI_W - 100, 118, 45, patternB, 0.68)
addHexFrame("HexPrismNorthInner", UI_W - 100, 118, 23, patternA, 0.76)
for i, pnt in ipairs({
    { UI_W - 154, 80 }, { UI_W - 47, 80 },
    { UI_W - 154, 156 }, { UI_W - 47, 156 }
}) do
    local node = Instance.new("Frame")
    node.Name = "PrismSatellite" .. i
    node.Size = UDim2.fromOffset(5, 5)
    node.Position = UDim2.fromOffset(pnt[1] - 2.5, pnt[2] - 2.5)
    node.BackgroundColor3 = patternB
    node.BackgroundTransparency = 0.34
    node.BorderSizePixel = 0
    node.ZIndex = 3
    node.Active = false
    node.Parent = patternRoot
    addCorner(node, 5)
end

-- Lower-right: broad flowing contour lines, like etched topographic glass.
for i = 1, 5 do
    addContourLoop("TopoSouthEast_" .. i, UI_W - 72, UI_H - 83,
        34 + i * 15, 20 + i * 10, patternA, 0.80 + i * 0.022, i * 0.9, 30)
end
orbitStrokes[#orbitStrokes + 1] = addPatternRing("SouthEastHalo",
    UI_W - 148, UI_H - 146, 104, patternB, 0.70, 1.0)
addRadialTicks("SouthEastTicks", UI_W - 96, UI_H - 94, 58, 72, 20, patternB, 0.74)

-- Lower-left: connected circuit paths and a second faceted element.
local circuit = {
    { 24, UI_H - 106 }, { 24, UI_H - 66 }, { 66, UI_H - 66 },
    { 66, UI_H - 30 }, { 112, UI_H - 30 }, { 112, UI_H - 73 },
    { 154, UI_H - 73 }, { 154, UI_H - 48 }, { 194, UI_H - 48 }
}
for i = 1, #circuit - 1 do
    local a, b = circuit[i], circuit[i + 1]
    local line = addPatternLine("CircuitTrace" .. i,
        a[1], a[2], b[1], b[2], patternA, 0.66, 1.15)
    if i == 2 or i == 5 or i == 7 then contourAccents[#contourAccents + 1] = line end
end
for i, point in ipairs({ circuit[1], circuit[3], circuit[5], circuit[7], circuit[9] }) do
    local node = Instance.new("Frame")
    node.Name = "CircuitNode" .. i
    node.Size = UDim2.fromOffset(i % 2 == 0 and 6 or 4, i % 2 == 0 and 6 or 4)
    node.Position = UDim2.fromOffset(point[1] - 2, point[2] - 2)
    node.BackgroundColor3 = patternB
    node.BackgroundTransparency = 0.30
    node.BorderSizePixel = 0
    node.ZIndex = 3
    node.Active = false
    node.Parent = patternRoot
    addCorner(node, 5)
end
addHexFrame("HexPrismSouth", 202, UI_H - 119, 26, patternB, 0.76)

-- Center spine: a few precise guide marks make the space between the two panels intentional.
for i = 0, 6 do
    local y = 112 + i * 46
    local x = UI_W * 0.5
    addPatternLine("CenterSpineLeft" .. i, x - 7, y, x - 2, y, patternB, 0.63, 1.1)
    addPatternLine("CenterSpineRight" .. i, x + 2, y, x + 7, y, patternA, 0.72, 1.1)
end

-- Three separated dot matrices, used as texture rather than a single tiny patch.
addDotCluster("GlassDotsNorthWest", 28, 206, 4, 7, 10, patternB, 0.70)
addDotCluster("GlassDotsNorthEast", UI_W - 105, 206, 4, 7, 10, patternA, 0.74)
addDotCluster("GlassDotsSouthCenter", UI_W * 0.5 - 24, UI_H - 34, 3, 5, 9, patternB, 0.76)

-- A handful of glass facets with animated tilt, spaced away from one another.
local diamondA = addPatternDiamond("GlassDiamondNorth", UI_W - 185, 72, 16, patternB, 0.42)
local diamondB = addPatternDiamond("GlassDiamondMid", 250, UI_H - 58, 12, patternA, 0.50)
local diamondC = addPatternDiamond("GlassDiamondLower", UI_W - 240, UI_H - 45, 19, patternB, 0.48)
animatedDiamonds = { diamondA, diamondB, diamondC }

local lightBloom = Instance.new("Frame")
lightBloom.Name = "LiquidBloom"
lightBloom.Size = UDim2.new(0.92, 0, 0.68, 0)
lightBloom.Position = UDim2.fromOffset(-30, -35)
lightBloom.BackgroundColor3 = patternA
lightBloom.BackgroundTransparency = 0.88
lightBloom.BorderSizePixel = 0
lightBloom.ZIndex = 3
lightBloom.Active = false
lightBloom.Parent = patternRoot
addCorner(lightBloom, 80)
local bloomGradient = addGrad(lightBloom, patternA, patternB, 22)
bloomGradient.Transparency = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 0.72),
    NumberSequenceKeypoint.new(0.42, 0.90),
    NumberSequenceKeypoint.new(1, 1),
})

local glassSweep = Instance.new("Frame")
glassSweep.Name = "GlassReflection"
glassSweep.Size = UDim2.fromOffset(190, UI_H + 120)
glassSweep.Position = UDim2.fromOffset(145, -45)
glassSweep.Rotation = 18
glassSweep.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
glassSweep.BackgroundTransparency = 0.89
glassSweep.BorderSizePixel = 0
glassSweep.ZIndex = 3
glassSweep.Active = false
glassSweep.Parent = patternRoot
local sweepGradient = addGrad(glassSweep, Color3.fromRGB(255, 255, 255), Color3.fromRGB(255, 255, 255), 0)
sweepGradient.Transparency = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 1),
    NumberSequenceKeypoint.new(0.35, 0.68),
    NumberSequenceKeypoint.new(0.50, 0.34),
    NumberSequenceKeypoint.new(0.65, 0.68),
    NumberSequenceKeypoint.new(1, 1),
})
local sweepTween = TweenService:Create(sweepGradient,
    TweenInfo.new(10, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true),
    { Offset = Vector2.new(0.72, 0) }
)
sweepTween:Play()

local glassFxTweens = { sweepTween }

local titleBar = Instance.new("Frame")
titleBar.Name = "TitleBar"
titleBar.Size = UDim2.new(1, 0, 0, TITLE_H)
titleBar.BackgroundColor3 = COL.bg2
titleBar.BackgroundTransparency = 0.32
titleBar.BorderSizePixel = 0
titleBar.ZIndex = 3
titleBar.Parent = main
addCorner(titleBar, 24)
local titleGrad = addGrad(titleBar, COL.title0, COL.title1, 0)
titleGrad.Transparency = NumberSequence.new({
	NumberSequenceKeypoint.new(0, 0.20),
	NumberSequenceKeypoint.new(0.55, 0.40),
	NumberSequenceKeypoint.new(1, 0.62),
})
addGloss(titleBar, 0.88)
local titleStroke = addStroke(titleBar, Color3.fromRGB(255, 250, 239), 1.2)
titleStroke.Transparency = 0.10

local brandDot = Instance.new("Frame")
brandDot.Name = "BrandDot"
brandDot.Size = UDim2.fromOffset(9, 9)
brandDot.Position = UDim2.fromOffset(21, 17)
brandDot.BackgroundColor3 = COL.accent
brandDot.BorderSizePixel = 0
brandDot.ZIndex = 5
brandDot.Parent = titleBar
addCorner(brandDot, 5)

local title = Instance.new("TextLabel")
title.Name = "Title"
title.Size = UDim2.new(1, -190, 0, 24)
title.Position = UDim2.fromOffset(39, 5)
title.BackgroundTransparency = 1
title.Font = Enum.Font.GothamBold
title.TextSize = IS_MOBILE and 16 or 18
title.Font = Enum.Font.GothamBlack
title.TextColor3 = Color3.fromRGB(255, 231, 194)
title.TextStrokeColor3 = Color3.fromRGB(62, 43, 25)
title.TextStrokeTransparency = 0.38
Instance.new("UIGradient", title).Color = ColorSequence.new(Color3.fromRGB(255, 246, 224), Color3.fromRGB(224, 181, 124))
title.TextXAlignment = Enum.TextXAlignment.Left
title.Text = "PENABLOX  /  LIQUID GLASS"
title.Active = true
title.ZIndex = 5
title.Parent = titleBar

local subTitle = Instance.new("TextLabel")
subTitle.Name = "SubTitle"
subTitle.Size = UDim2.new(1, -190, 0, 15)
subTitle.Position = UDim2.fromOffset(40, 29)
subTitle.BackgroundTransparency = 1
subTitle.Font = Enum.Font.GothamSemibold
subTitle.TextSize = 10
subTitle.TextColor3 = Color3.fromRGB(218, 191, 157)
subTitle.TextStrokeColor3 = Color3.fromRGB(37, 27, 18)
subTitle.TextStrokeTransparency = 0.48
subTitle.TextTransparency = 0.02
subTitle.TextXAlignment = Enum.TextXAlignment.Left
subTitle.Text = "MOVEMENT  •  COMBAT  •  VISUALS  •  SETTINGS"
subTitle.ZIndex = 5
subTitle.Parent = titleBar

local headerStatus = Instance.new("Frame")
headerStatus.Name = "GlassStatusCapsule"
headerStatus.Size = UDim2.fromOffset(76, 20)
headerStatus.Position = UDim2.new(1, -132, 0.5, -10)
headerStatus.BackgroundColor3 = COL.onSoft
headerStatus.BackgroundTransparency = 0.58
headerStatus.BorderSizePixel = 0
headerStatus.ZIndex = 5
headerStatus.Parent = titleBar
addCorner(headerStatus, 10)
local statusRim = addStroke(headerStatus, Color3.fromRGB(255,255,255), 0.75)
statusRim.Transparency = 0.58
local statusDot = Instance.new("Frame")
statusDot.Name = "StatusLight"
statusDot.Size = UDim2.fromOffset(5, 5)
statusDot.Position = UDim2.fromOffset(9, 7.5)
statusDot.BackgroundColor3 = Color3.fromRGB(174, 245, 204)
statusDot.BorderSizePixel = 0
statusDot.ZIndex = 6
statusDot.Parent = headerStatus
addCorner(statusDot, 4)
local statusText = Instance.new("TextLabel")
statusText.Name = "StatusText"
statusText.Size = UDim2.new(1, -22, 1, 0)
statusText.Position = UDim2.fromOffset(18, 0)
statusText.BackgroundTransparency = 1
statusText.Font = Enum.Font.GothamBold
statusText.TextSize = 8
statusText.TextColor3 = Color3.fromRGB(235, 244, 239)
statusText.Text = "GLASS  /  ON"
statusText.TextXAlignment = Enum.TextXAlignment.Left
statusText.ZIndex = 6
statusText.Parent = headerStatus
local statusPulse = TweenService:Create(statusDot,
    TweenInfo.new(2.2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true),
    { BackgroundTransparency = 0.58 }
)
glassFxTweens[#glassFxTweens + 1] = statusPulse
statusPulse:Play()

local minBtn = Instance.new("TextButton")
minBtn.Name = "Minimize"
minBtn.Size = UDim2.fromOffset(34, 30)
minBtn.Position = UDim2.new(1, -47, 0.5, -15)
minBtn.BackgroundColor3 = COL.onSoft
minBtn.BackgroundTransparency = 0.32
minBtn.Text = "—"
minBtn.TextColor3 = Color3.fromRGB(250, 231, 202)
minBtn.Font = Enum.Font.GothamBold
minBtn.TextSize = 18
minBtn.BorderSizePixel = 0
minBtn.ZIndex = 6
minBtn.Parent = titleBar
addCorner(minBtn, 12)
addStroke(minBtn, Color3.fromRGB(255, 255, 255), 0.9)
bindGlassButtonMotion(minBtn, 0.32)
local menuOpen = true

local panelTop = TITLE_H + 13
local panelH = UI_H - panelTop - 14
local panelW = math.floor((UI_W - 40) / 2)
local panelLeft = Instance.new("Frame")
panelLeft.Name = "FeaturesGlass"
panelLeft.Size = UDim2.fromOffset(panelW, panelH)
panelLeft.Position = UDim2.fromOffset(12, panelTop)
panelLeft.BackgroundColor3 = COL.bg
panelLeft.BackgroundTransparency = GLASS_PANEL_OPACITY
panelLeft.BorderSizePixel = 0
panelLeft.ZIndex = 3
panelLeft.Parent = main
addCorner(panelLeft, 19)
local leftStroke = addStroke(panelLeft, Color3.fromRGB(255, 255, 255), 1)
leftStroke.Transparency = 0.16

local panelRight = Instance.new("Frame")
panelRight.Name = "SettingsGlass"
panelRight.Size = UDim2.fromOffset(panelW, panelH)
panelRight.Position = UDim2.fromOffset(28 + panelW, panelTop)
panelRight.BackgroundColor3 = COL.bg
panelRight.BackgroundTransparency = GLASS_PANEL_OPACITY
panelRight.BorderSizePixel = 0
panelRight.ZIndex = 3
panelRight.Parent = main
addCorner(panelRight, 19)
local rightStroke = addStroke(panelRight, Color3.fromRGB(255, 255, 255), 1)
rightStroke.Transparency = 0.16

local panelGradients = {}
for _, glassPanel in ipairs({ panelLeft, panelRight }) do
	local panelGradient = addGrad(glassPanel, COL.g0, COL.bg, 90)
	panelGradient.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0.40),
		NumberSequenceKeypoint.new(0.48, 0.56),
		NumberSequenceKeypoint.new(1, 0.72),
	})
	panelGradients[#panelGradients + 1] = panelGradient
	local panelGloss = addGloss(glassPanel, 0.54)
	panelGloss.ZIndex = 4
    panelGloss.BackgroundTransparency = 0.88
	local innerEdge = Instance.new("UIStroke")
	innerEdge.Color = Color3.fromRGB(255, 239, 211)
	innerEdge.Thickness = 0.8
	innerEdge.Transparency = 0.32
	innerEdge.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	innerEdge.Parent = glassPanel
end

local function sectionLabel(parent, text)
	local l = Instance.new("TextLabel")
    l.Name = "PanelSectionTitle"
	l.Size = UDim2.new(1, -24, 0, 20)
	l.Position = UDim2.fromOffset(0, 9)
	l.BackgroundTransparency = 1
	l.Font = Enum.Font.GothamSemibold
	l.TextSize = 12
	l.TextColor3 = Color3.fromRGB(247, 216, 174)
	l.TextStrokeColor3 = Color3.fromRGB(35, 25, 16)
	l.TextStrokeTransparency = 0.40
	Instance.new("UIGradient", l).Color = ColorSequence.new(Color3.fromRGB(255, 239, 211), Color3.fromRGB(218, 174, 119))
	l.TextTransparency = 0.00
	l.TextXAlignment = Enum.TextXAlignment.Left
	l.Text = text
	l.ZIndex = 5
	l.Parent = parent
    local hairline = Instance.new("Frame")
    hairline.Name = "SectionHairline"
    hairline.Size = UDim2.new(1, -116, 0, 1)
    hairline.Position = UDim2.new(0, 112, 0, 14)
    hairline.BackgroundColor3 = COL.accent
    hairline.BackgroundTransparency = 0.78
    hairline.BorderSizePixel = 0
    hairline.ZIndex = 5
    hairline.Parent = l
	return l
end
sectionLabel(panelLeft, "FEATURES")
sectionLabel(panelRight, "SETTINGS & APPEARANCE")

local function makeScroll(parent, name)
	local sf = Instance.new("ScrollingFrame")
	sf.Name = name
	sf.Size = UDim2.new(1, -18, 1, -43)
	sf.Position = UDim2.fromOffset(9, 34)
	sf.BackgroundTransparency = 1
	sf.BorderSizePixel = 0
	sf.ScrollBarThickness = IS_MOBILE and 5 or 3
	sf.ScrollBarImageColor3 = COL.accent
	sf.ScrollingDirection = Enum.ScrollingDirection.Y
	sf.CanvasSize = UDim2.fromOffset(0, 0)
	sf.AutomaticCanvasSize = Enum.AutomaticSize.Y
	sf.ZIndex = 4
	sf.Parent = parent
	local lay = Instance.new("UIListLayout")
	lay.Padding = UDim.new(0, 6)
	lay.SortOrder = Enum.SortOrder.LayoutOrder
	lay.Parent = sf
	local pad = Instance.new("UIPadding")
	pad.PaddingLeft = UDim.new(0, 2)
	pad.PaddingRight = UDim.new(0, 4)
	pad.PaddingBottom = UDim.new(0, 8)
	pad.Parent = sf
	return sf
end
local scroll = makeScroll(panelLeft, "FeatureList")
local settingsScroll = makeScroll(panelRight, "SettingsList")

local function addSettingsHeader(order, caption)
	local header = Instance.new("TextLabel")
	header.Name = "SettingsGroup_" .. caption:gsub("%W+", "")
	header.Size = UDim2.new(1, -4, 0, 22)
	header.BackgroundTransparency = 1
	header.LayoutOrder = order
	header.Font = Enum.Font.GothamBold
	header.TextSize = 11
	header.TextColor3 = COL.accent
	header.TextXAlignment = Enum.TextXAlignment.Left
	header.Text = caption
	header.ZIndex = 5
	header.Parent = settingsScroll
    local hairline = Instance.new("Frame")
    hairline.Name = "SectionHairline"
    hairline.Size = UDim2.new(1, -104, 0, 1)
    hairline.Position = UDim2.new(0, 100, 0, 16)
    hairline.BackgroundColor3 = COL.accent
    hairline.BackgroundTransparency = 0.72
    hairline.BorderSizePixel = 0
    hairline.ZIndex = 5
    hairline.Parent = header
	return header
end
addSettingsHeader(-1, "APPEARANCE")
addSettingsHeader(4, "MOVEMENT")
addSettingsHeader(8, "VISUALS")
addSettingsHeader(10, "AUTO STOP")
addSettingsHeader(30, "NO CLIP & MAP")


-- Multiple traveling specular highlights across the full glass surface.
-- They are visual-only and remain below interactive controls/text.
local glintRoot = Instance.new("Frame")
glintRoot.Name = "TravelingGlassHighlights"
glintRoot.Size = UDim2.fromScale(1, 1)
glintRoot.BackgroundTransparency = 1
glintRoot.BorderSizePixel = 0
glintRoot.ClipsDescendants = true
glintRoot.Active = false
glintRoot.ZIndex = 4
glintRoot.Parent = main

-- V85: restrained ambient glass architecture. These ornaments sit below the
-- content panels (ZIndex 2), so they add depth without reducing readability.
local ambientOrnaments = {}
local function addAmbientHalo(name, x, y, diameter, color, alpha)
    local halo = Instance.new("Frame")
    halo.Name = name
    halo.AnchorPoint = Vector2.new(0.5, 0.5)
    halo.Size = UDim2.fromOffset(diameter, diameter)
    halo.Position = UDim2.fromOffset(x, y)
    halo.BackgroundColor3 = color
    halo.BackgroundTransparency = alpha
    halo.BorderSizePixel = 0
    halo.ZIndex = 2
    halo.Active = false
    halo.Parent = main
    addCorner(halo, math.floor(diameter / 2))
    local gradient = addGrad(halo, color, color:Lerp(Color3.new(1, 1, 1), 0.48), 35)
    gradient.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.28),
        NumberSequenceKeypoint.new(0.48, 0.72),
        NumberSequenceKeypoint.new(1, 1),
    })
    local rim = Instance.new("UIStroke")
    rim.Color = Color3.fromRGB(255, 255, 255)
    rim.Thickness = 0.8
    rim.Transparency = 0.78
    rim.Parent = halo
    ambientOrnaments[#ambientOrnaments + 1] = { frame = halo, stroke = rim, base = alpha }
    return halo
end

local haloNorth = addAmbientHalo("AmbientHaloNorth", UI_W * 0.34, 24, 250, patternA, 0.91)
local haloSouth = addAmbientHalo("AmbientHaloSouth", UI_W * 0.72, UI_H - 8, 310, patternB, 0.93)
local haloSide = addAmbientHalo("AmbientHaloSide", 8, UI_H * 0.52, 190, patternB, 0.94)
for i, item in ipairs(ambientOrnaments) do
    local halo = item.frame
    local base = halo.Position
    local drift = TweenService:Create(halo,
        TweenInfo.new(13 + i * 3, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true, i * 1.7),
        { Position = UDim2.fromOffset(base.X.Offset + (i % 2 == 0 and -18 or 22), base.Y.Offset + (i % 2 == 0 and 13 or -16)) }
    )
    glassFxTweens[#glassFxTweens + 1] = drift
    drift:Play()
    local rimPulse = TweenService:Create(item.stroke,
        TweenInfo.new(8 + i * 2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true, i * 0.9),
        { Transparency = 0.62 }
    )
    glassFxTweens[#glassFxTweens + 1] = rimPulse
    rimPulse:Play()
end

-- A slim refraction seam and tiny calibration marks make the center spine feel intentional.
local refractionSeam = Instance.new("Frame")
refractionSeam.Name = "GlassRefractionSeam"
refractionSeam.AnchorPoint = Vector2.new(0.5, 0)
refractionSeam.Size = UDim2.new(0, 1, 1, -104)
refractionSeam.Position = UDim2.new(0.5, 0, 0, 84)
refractionSeam.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
refractionSeam.BackgroundTransparency = 0.88
refractionSeam.BorderSizePixel = 0
refractionSeam.ZIndex = 2
refractionSeam.Active = false
refractionSeam.Parent = main
local seamGradient = addGrad(refractionSeam, Color3.fromRGB(255,255,255), patternA, 90)
seamGradient.Transparency = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 1),
    NumberSequenceKeypoint.new(0.22, 0.45),
    NumberSequenceKeypoint.new(0.50, 0.82),
    NumberSequenceKeypoint.new(0.78, 0.45),
    NumberSequenceKeypoint.new(1, 1),
})
local seamPulse = TweenService:Create(refractionSeam,
    TweenInfo.new(11, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true, 1.3),
    { BackgroundTransparency = 0.95 }
)
glassFxTweens[#glassFxTweens + 1] = seamPulse
seamPulse:Play()

-- V87: Frutiger Aero uses a real landscape wallpaper as the visual foundation.
-- It is cached locally through sUNC file APIs and loaded as a custom Roblox image asset.
do
    local scene = Instance.new("Frame")
    scene.Name = "FrutigerAeroLandscape"
    scene.Size = UDim2.fromScale(1, 1)
    scene.Position = UDim2.fromOffset(0, 0)
    scene.BackgroundColor3 = Color3.fromRGB(39, 151, 207)
    scene.BackgroundTransparency = 0
    scene.BorderSizePixel = 0
    scene.ClipsDescendants = true
    scene.Active = false
    scene.ZIndex = 2
    scene.Visible = false
    scene.Parent = main
    ENV.PB_AERO_UI.scene = scene

    local fallbackGradient = Instance.new("UIGradient")
    fallbackGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(20, 125, 214)),
        ColorSequenceKeypoint.new(0.52, Color3.fromRGB(90, 207, 236)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(48, 177, 130)),
    })
    fallbackGradient.Rotation = 90
    fallbackGradient.Parent = scene

    local photo = Instance.new("ImageLabel")
    photo.Name = "AeroPhotoBackground"
    photo.Size = UDim2.fromScale(1, 1)
    photo.Position = UDim2.fromOffset(0, 0)
    photo.BackgroundTransparency = 1
    photo.Image = ""
    photo.ImageTransparency = 0.02
    photo.ScaleType = Enum.ScaleType.Crop
    photo.BorderSizePixel = 0
    photo.ZIndex = 2
    photo.Parent = scene
    ENV.PB_AERO_UI.photo = photo

    -- Very light aqua veil keeps the wallpaper bright without washing it out.
    local veil = Instance.new("Frame")
    veil.Name = "AeroPhotoVeil"
    veil.Size = UDim2.fromScale(1, 1)
    veil.BackgroundColor3 = Color3.fromRGB(173, 239, 251)
    veil.BackgroundTransparency = 0.985
    veil.BorderSizePixel = 0
    veil.ZIndex = 2
    veil.Active = false
    veil.Parent = scene
    local veilGradient = Instance.new("UIGradient")
    veilGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
        ColorSequenceKeypoint.new(0.55, Color3.fromRGB(189, 244, 255)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(110, 233, 202)),
    })
    veilGradient.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.985),
        NumberSequenceKeypoint.new(0.55, 0.975),
        NumberSequenceKeypoint.new(1, 0.965),
    })
    veilGradient.Rotation = 90
    veilGradient.Parent = veil

    -- Use the second landscape reference (green hills, glass city and blue sky).
    -- If that host is temporarily unavailable, fall back to a second public Aero wallpaper.
    -- Embedded CC-independent custom artwork. The wallpaper is stored inside this
    -- Lua file and written once to the executor workspace through sUNC.
    ENV.PB_AERO_UI.wallpaperEncoded = [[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]]
    ENV.PB_AERO_UI.loadPhoto = function()
        local state = ENV.PB_AERO_UI
        if state.photoAsset then return state.photoAsset end

        local decoder = ENV.base64decode or base64decode
        local writer = ENV.writefile or writefile
        local reader = ENV.readfile or readfile
        local exists = ENV.isfile or isfile
        local assetGetter = ENV.getcustomasset or ENV.getsynasset or getcustomasset or getsynasset
        local path = "PB_FRUTIGER_AERO_LANDSCAPE_V88.jpg"
        local function isJpeg(data)
            return type(data) == "string" and #data > 4096
                and data:byte(1) == 255 and data:byte(2) == 216
        end

        local bytes = nil
        if type(exists) == "function" and type(reader) == "function" then
            local existsOk, fileThere = pcall(exists, path)
            if existsOk and fileThere then
                local readOk, cached = pcall(reader, path)
                if readOk and isJpeg(cached) then bytes = cached end
            end
        end

        if not bytes and type(decoder) == "function" and type(writer) == "function" then
            local decodeOk, decoded = pcall(decoder, state.wallpaperEncoded)
            if decodeOk and isJpeg(decoded) then
                bytes = decoded
                local writeOk = pcall(writer, path, bytes)
                if not writeOk then bytes = nil end
            end
        end

        if bytes and type(assetGetter) == "function" then
            local assetOk, asset = pcall(assetGetter, path)
            if assetOk and type(asset) == "string" and #asset > 0 then
                state.photoAsset = asset
                state.photoStatus = "embedded wallpaper loaded"
                return asset
            end
        end
        state.photoStatus = "wallpaper loader unavailable; using fallback gradient"
        return nil
    end

    task.spawn(function()
        local asset = ENV.PB_AERO_UI.loadPhoto()
        if asset and photo and photo.Parent then
            photo.Image = asset
            photo.ImageTransparency = 0.02
            ENV.PB_AERO_UI.photoReady = true
        else
            -- Keep a clean aqua gradient if the executor blocks image downloading.
            photo.Image = ""
            ENV.PB_AERO_UI.photoReady = false
        end
    end)
end


-- V88: soft soap bubbles rise through the scenery, then gently pop and respawn.
-- Kept behind the functional panels so the moving background never harms readability.
do
    local scene = ENV.PB_AERO_UI.scene
    if scene then
        local bubbleSpecs = {
            { x = 0.055, size = 25, duration = 11.5, delay = 0.2, drift = 0.055 },
            { x = 0.175, size = 15, duration = 9.5, delay = 2.8, drift = -0.035 },
            { x = 0.355, size = 21, duration = 13.0, delay = 4.1, drift = 0.045 },
            { x = 0.545, size = 13, duration = 10.2, delay = 1.6, drift = -0.045 },
            { x = 0.755, size = 27, duration = 14.0, delay = 5.3, drift = 0.035 },
            { x = 0.915, size = 17, duration = 10.8, delay = 3.4, drift = -0.055 },
        }
        for index, spec in ipairs(bubbleSpecs) do
            local bubble = Instance.new("Frame")
            bubble.Name = "AeroSoapBubble" .. index
            bubble.Size = UDim2.fromOffset(spec.size, spec.size)
            bubble.Position = UDim2.new(spec.x, 0, 1.08, 0)
            bubble.BackgroundColor3 = Color3.fromRGB(218, 249, 255)
            bubble.BackgroundTransparency = 0.78
            bubble.BorderSizePixel = 0
            bubble.ZIndex = 2
            bubble.Active = false
            bubble.Parent = scene
            addCorner(bubble, spec.size)
            local bubbleStroke = Instance.new("UIStroke")
            bubbleStroke.Color = Color3.fromRGB(244, 255, 255)
            bubbleStroke.Thickness = 1.15
            bubbleStroke.Transparency = 0.22
            bubbleStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
            bubbleStroke.Parent = bubble
            local bubbleGradient = Instance.new("UIGradient")
            bubbleGradient.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(255,255,255)),
                ColorSequenceKeypoint.new(0.48, Color3.fromRGB(179,239,255)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(58,175,224)),
            })
            bubbleGradient.Rotation = 125
            bubbleGradient.Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0.28),
                NumberSequenceKeypoint.new(0.52, 0.76),
                NumberSequenceKeypoint.new(1, 0.46),
            })
            bubbleGradient.Parent = bubble
            local bubbleScale = Instance.new("UIScale")
            bubbleScale.Scale = 0.82
            bubbleScale.Parent = bubble
            local glint = Instance.new("Frame")
            glint.Name = "BubbleSpecular"
            glint.Size = UDim2.new(0.38, 0, 0.16, 0)
            glint.Position = UDim2.new(0.19, 0, 0.14, 0)
            glint.BackgroundColor3 = Color3.fromRGB(255,255,255)
            glint.BackgroundTransparency = 0.18
            glint.BorderSizePixel = 0
            glint.ZIndex = 2
            glint.Active = false
            glint.Parent = bubble
            addCorner(glint, 20)
            local glintGrad = Instance.new("UIGradient")
            glintGrad.Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0.12),
                NumberSequenceKeypoint.new(1, 1),
            })
            glintGrad.Parent = glint

            task.spawn(function()
                task.wait(spec.delay)
                while bubble.Parent and not (ENV.PB_AERO_UI and ENV.PB_AERO_UI.bubbleLoopsStopped == true) do
                    if not scene.Visible then
                        task.wait(0.8)
                    else
                        bubble.Position = UDim2.new(spec.x, 0, 1.08, 0)
                        bubble.BackgroundTransparency = 0.78
                        bubbleStroke.Transparency = 0.22
                        bubbleScale.Scale = 0.78
                        local appear = TweenService:Create(bubbleScale,
                            TweenInfo.new(0.42, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
                            { Scale = 1 })
                        appear:Play()
                        local rise = TweenService:Create(bubble,
                            TweenInfo.new(spec.duration, Enum.EasingStyle.Sine, Enum.EasingDirection.Out),
                            { Position = UDim2.new(spec.x + spec.drift, 0, -0.18, 0), BackgroundTransparency = 0.91 })
                        rise:Play()
                        rise.Completed:Wait()
                        if not bubble.Parent then break end
                        local pop = TweenService:Create(bubbleScale,
                            TweenInfo.new(0.17, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
                            { Scale = 1.48 })
                        local fade = TweenService:Create(bubbleStroke,
                            TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
                            { Transparency = 1 })
                        pop:Play()
                        fade:Play()
                        pop.Completed:Wait()
                        if not bubble.Parent then break end
                        task.wait(0.22)
                    end
                end
            end)
        end

        -- Three quiet expanding rings imitate sunlight ripples on the lake surface.
        for index, x in ipairs({ 0.24, 0.52, 0.81 }) do
            local ripple = Instance.new("Frame")
            ripple.Name = "AeroWaterRipple" .. index
            ripple.AnchorPoint = Vector2.new(0.5, 0.5)
            ripple.Size = UDim2.fromOffset(18, 7)
            ripple.Position = UDim2.new(x, 0, 0.955, 0)
            ripple.BackgroundTransparency = 1
            ripple.BorderSizePixel = 0
            ripple.ZIndex = 2
            ripple.Active = false
            ripple.Parent = scene
            addCorner(ripple, 20)
            local rippleStroke = Instance.new("UIStroke")
            rippleStroke.Color = Color3.fromRGB(224, 255, 255)
            rippleStroke.Thickness = 1.2
            rippleStroke.Transparency = 0.44
            rippleStroke.Parent = ripple
            task.spawn(function()
                task.wait(index * 1.1)
                while ripple.Parent and not (ENV.PB_AERO_UI and ENV.PB_AERO_UI.bubbleLoopsStopped == true) do
                    if scene.Visible then
                        ripple.Size = UDim2.fromOffset(18, 7)
                        rippleStroke.Transparency = 0.38
                        local expand = TweenService:Create(ripple,
                            TweenInfo.new(3.2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out),
                            { Size = UDim2.fromOffset(116, 22) })
                        local fade = TweenService:Create(rippleStroke,
                            TweenInfo.new(3.2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out),
                            { Transparency = 1 })
                        expand:Play()
                        fade:Play()
                        expand.Completed:Wait()
                    else
                        task.wait(0.8)
                    end
                    task.wait(0.45)
                end
            end)
        end
    end
end

-- Slow, out-of-phase edge and ornament breathing keeps the glass from looking flat.
local function pulseGlassProperty(object, propertyGoal, duration, delay)
	if not object then return end
	local tw = TweenService:Create(object,
		TweenInfo.new(duration, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true, delay or 0),
		propertyGoal
	)
	glassFxTweens[#glassFxTweens + 1] = tw
	tw:Play()
end
pulseGlassProperty(mainStroke, { Transparency = 0.25 }, 5.8, 0.2)
pulseGlassProperty(titleStroke, { Transparency = 0.26 }, 6.7, 0.8)
pulseGlassProperty(leftStroke, { Transparency = 0.30 }, 7.4, 1.4)
pulseGlassProperty(rightStroke, { Transparency = 0.30 }, 8.1, 2.0)
pulseGlassProperty(innerRimStroke, { Transparency = 0.73 }, 9.0, 0.6)
for i, ringStroke in ipairs(orbitStrokes) do
	pulseGlassProperty(ringStroke, { Transparency = math.min(0.95, ringStroke.Transparency + 0.10) }, 12 + i * 0.55, i * 0.38)
end
for i, line in ipairs(contourAccents) do
	pulseGlassProperty(line, { BackgroundTransparency = math.max(0.58, line.BackgroundTransparency - 0.12) }, 7.5 + (i % 5) * 0.7, (i % 7) * 0.31)
end
for i, diamond in ipairs(animatedDiamonds) do
	local baseRotation = diamond.Rotation
	local tw = TweenService:Create(diamond,
		TweenInfo.new(8 + i * 2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true, i * 0.8),
		{ Rotation = baseRotation + 28 }
	)
	glassFxTweens[#glassFxTweens + 1] = tw
	tw:Play()
end

local streakSpecs = {
	{ width = 148, rotation = 17, y = -50, brightness = 0.035, duration = 16.0, delay = 0.4 },
	{ width = 88, rotation = -13, y = -20, brightness = 0.075, duration = 21.0, delay = 9.0 },
}
for i, spec in ipairs(streakSpecs) do
	local streak = Instance.new("Frame")
	streak.Name = "TravelingGlint" .. i
	streak.Size = UDim2.fromOffset(spec.width, UI_H + 180)
	streak.Position = UDim2.fromOffset(-spec.width - 80, spec.y)
	streak.Rotation = spec.rotation
	streak.BackgroundColor3 = Color3.fromRGB(255, 245, 224)
	streak.BackgroundTransparency = 0.68
	streak.BorderSizePixel = 0
	streak.ZIndex = 3
	streak.Active = false
	streak.Parent = glintRoot
	local round = Instance.new("UICorner")
	round.CornerRadius = UDim.new(0, math.floor(spec.width / 2))
	round.Parent = streak
	local shine = Instance.new("UIGradient")
	shine.Color = ColorSequence.new(Color3.fromRGB(255, 255, 255), Color3.fromRGB(255, 225, 183))
	shine.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 1),
		NumberSequenceKeypoint.new(0.24, 0.79),
		NumberSequenceKeypoint.new(0.50, spec.brightness),
		NumberSequenceKeypoint.new(0.76, 0.79),
		NumberSequenceKeypoint.new(1, 1),
	})
	shine.Rotation = 0
	shine.Parent = streak
	local travel = TweenService:Create(streak,
		TweenInfo.new(spec.duration, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, false, spec.delay),
		{ Position = UDim2.fromOffset(UI_W + spec.width + 100, spec.y + 24) }
	)
	glassFxTweens[#glassFxTweens + 1] = travel
	travel:Play()
end

-- Small luminous motes drift diagonally at different speeds.
local moteSpecs = {
	{ x = 130, y = 90, dx = 460, dy = 240, d = 14.0, delay = 1.0, size = 3 },
	{ x = 690, y = 340, dx = -420, dy = -210, d = 17.0, delay = 7.0, size = 3 },
    { x = 390, y = 45, dx = 210, dy = 90, d = 19.0, delay = 3.2, size = 2 },
    { x = 735, y = 80, dx = -120, dy = 230, d = 15.0, delay = 5.4, size = 4 },
    { x = 80, y = 305, dx = 250, dy = -140, d = 18.0, delay = 8.6, size = 2 },
    { x = 560, y = 450, dx = -330, dy = -160, d = 20.0, delay = 2.4, size = 3 },
    { x = 300, y = 250, dx = 180, dy = 160, d = 22.0, delay = 11.0, size = 2 },
    { x = 770, y = 385, dx = -230, dy = -100, d = 16.0, delay = 13.0, size = 3 },
}
for i, spec in ipairs(moteSpecs) do
	local mote = Instance.new("Frame")
	mote.Name = "GlassMote" .. i
	mote.Size = UDim2.fromOffset(spec.size, spec.size)
	mote.Position = UDim2.fromOffset(spec.x, spec.y)
	mote.BackgroundColor3 = Color3.fromRGB(255, 232, 194)
	mote.BackgroundTransparency = 0.16
	mote.BorderSizePixel = 0
	mote.ZIndex = 3
	mote.Parent = glintRoot
	addCorner(mote, spec.size)
	local moteStroke = Instance.new("UIStroke")
	moteStroke.Color = Color3.fromRGB(255, 255, 255)
	moteStroke.Thickness = 1
	moteStroke.Transparency = 0.45
	moteStroke.Parent = mote
	local drift = TweenService:Create(mote,
		TweenInfo.new(spec.d, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true, spec.delay),
		{ Position = UDim2.fromOffset(spec.x + spec.dx, spec.y + spec.dy), BackgroundTransparency = 0.62 }
	)
	glassFxTweens[#glassFxTweens + 1] = drift
	drift:Play()
end

local function ensureGloss(b)
	-- Do not place an overlay above a TextButton's glyphs; the panel glass already carries the reflections.
	-- Keeping this helper as a no-op preserves existing rowBtn call sites without hiding their text.
	return
end

local function rowBtn(order, text)
	local b = Instance.new("TextButton")
    b.Name = "UtilityRowButton"
	b.Size = UDim2.new(1, 0, 0, ROW_H)
	b.BackgroundColor3 = COL.rowOff
	b.BackgroundTransparency = 0.58
	b.Font = Enum.Font.GothamSemibold
	b.TextSize = TXT
	b.TextColor3 = Color3.fromRGB(247, 226, 196)
	b.TextStrokeColor3 = Color3.fromRGB(42, 30, 18)
	b.TextStrokeTransparency = 0.48
	b.Text = text
	b.BorderSizePixel = 0
	b.AutoButtonColor = false
	b.LayoutOrder = order
	b.ZIndex = 5
	b.ClipsDescendants = true
	b.Parent = settingsScroll
	addCorner(b, 12)
	local g = addGrad(b, COL.rowOff, COL.bg, 90)
	g.Transparency = NumberSequence.new(0.57)
	local rowStroke = addStroke(b, Color3.fromRGB(255, 255, 255), 1.0)
	rowStroke.Transparency = 0.42
	ensureGloss(b)
    bindGlassButtonMotion(b, 0.58)
	return b
end
local function paint(b, on)
	if not b then return end
	b.Font = Enum.Font.GothamSemibold
	b.TextSize = math.max(TXT, 13)
	-- Keep toggle labels bright in BOTH states. Active toggles use a deeper bronze
	-- plate so warm-white text remains readable instead of turning charcoal.
	local aeroMode = ENV.PB_AERO_UI and ENV.PB_AERO_UI.mode == "aero"
	local optionButton = b.Name == "OptionToggle" or b.Name == "UtilityRowButton"
	local inactiveFill = aeroMode and Color3.fromRGB(248, 254, 255):Lerp(COL.accent, 0.18) or COL.rowOff
	local activeFill = aeroMode and COL.onSoft:Lerp(COL.accent, 0.34) or (COL.onSoft or COL.accent)
	b.BackgroundTransparency = optionButton and (aeroMode and 0.025 or 0.12) or (aeroMode and 1 or (on and 0.18 or 0.34))
	b.TextColor3 = optionButton and ENV.PB_AERO_UI.controlTextFor(on and activeFill or inactiveFill)
		or (aeroMode and Color3.fromRGB(8, 58, 84) or COL.text)
	b.TextTransparency = 0
	b.TextStrokeColor3 = aeroMode and Color3.fromRGB(8, 76, 110) or COL.bg
	b.TextStrokeTransparency = 1
	b.BackgroundColor3 = on and activeFill or inactiveFill
	local g = b:FindFirstChildOfClass("UIGradient")
	if g then
		-- UIGradient also affects TextButton glyphs. Keep it neutral and fully opaque;
		-- the button's BackgroundColor3/BackgroundTransparency provide the glass plate.
		g.Color = ColorSequence.new(Color3.fromRGB(255, 255, 255), Color3.fromRGB(255, 255, 255))
		g.Transparency = NumberSequence.new(0)
	end
	local st = b:FindFirstChildOfClass("UIStroke")
	if st then
		st.Color = on and COL.accent or Color3.fromRGB(255, 255, 255)
		st.Thickness = on and 1.2 or 0.85
		st.Transparency = on and 0.18 or 0.42
	end
	local gloss = b:FindFirstChild("Gloss")
	if gloss then gloss.BackgroundTransparency = on and 0.86 or 0.92 end
    local switchTrack = b:FindFirstChild("ToggleTrack")
    local switchKnob = switchTrack and switchTrack:FindFirstChild("ToggleKnob")
    if switchTrack and switchKnob then
        local previous = b:GetAttribute("PB_ToggleVisualOn")
        b:SetAttribute("PB_ToggleVisualOn", on == true)
        local trackGoal = on and (aeroMode and COL.accent:Lerp(COL.on, 0.28) or COL.onSoft)
            or (aeroMode and Color3.fromRGB(240, 251, 255):Lerp(COL.accent, 0.16) or COL.rowOff)
        local knobGoal = on and UDim2.new(1, -19, 0.5, -8) or UDim2.new(0, 3, 0.5, -8)
        local trackAlpha = aeroMode and 0.02 or (on and 0.12 or 0.24)
        local trackGradient = switchTrack:FindFirstChildOfClass("UIGradient")
        if trackGradient then
            if aeroMode then
                trackGradient.Color = on and ColorSequence.new(COL.onSoft, COL.accent)
                    or ColorSequence.new(Color3.fromRGB(250, 254, 255), Color3.fromRGB(188, 220, 235):Lerp(COL.accent, 0.24))
            else
                trackGradient.Color = on and ColorSequence.new(COL.on, COL.onSoft)
                    or ColorSequence.new(COL.rowOff, COL.bg2)
            end
        end
        if previous == nil or previous == (on == true) then
            switchTrack.BackgroundColor3 = trackGoal
            switchTrack.BackgroundTransparency = trackAlpha
            switchKnob.BackgroundColor3 = Color3.fromRGB(248, 254, 255)
            if previous == nil then switchKnob.Position = knobGoal end
        elseif previous ~= (on == true) then
            TweenService:Create(switchTrack,
                TweenInfo.new(0.22, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
                { BackgroundColor3 = trackGoal, BackgroundTransparency = trackAlpha }
            ):Play()
            TweenService:Create(switchKnob,
                TweenInfo.new(0.24, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
                { Position = knobGoal, BackgroundColor3 = Color3.fromRGB(248, 254, 255) }
            ):Play()
        end
    end
    if optionButton then
        local optionStroke = b:FindFirstChildOfClass("UIStroke")
        if optionStroke then
            optionStroke.Color = aeroMode and COL.accent:Lerp(Color3.fromRGB(255,255,255), 0.28) or COL.accent
            optionStroke.Thickness = on and 1.25 or 0.95
            optionStroke.Transparency = on and 0.08 or 0.24
        end
    end
end

showSliderVal = function(val, n, fmt)
	if not val then return end
	if fmt == "sec" then val.Text = string.format("%.2f", n)
	elseif fmt == "decimal" then val.Text = string.format("%.1f", n)
	else val.Text = tostring(math.floor(n + 1e-6)) end
end

-- Keep the committed number visible and select it for replacement.
-- ClearTextOnFocus is deliberately false: Roblox clearing the displayed text
-- while CFG still stores the old value made the field look blank/stale.
local function selectNumericTextOnFocus(textBox)
    textBox.ClearTextOnFocus = false
    textBox.TextTransparency = 0
    textBox.TextStrokeTransparency = 1
    textBox.Focused:Connect(function()
        task.defer(function()
            if not textBox.Parent or not textBox:IsFocused() then return end
            local length = #tostring(textBox.Text or "")
            if length > 0 then
                -- Roblox TextBox uses SelectionStart + CursorPosition as the
                -- two ends of the selection. Set both after focus has settled.
                textBox.SelectionStart = 1
                textBox.CursorPosition = length + 1
            end
        end)
    end)
end

local function mkSliderRowEx(order, spec)
	local row = Instance.new("Frame")
	row.Name = "SliderRow"
	row.Size = UDim2.new(1, 0, 0, 42)
	row.BackgroundColor3 = COL.row
	row.BackgroundTransparency = 0.64
	row.BorderSizePixel = 0
	row.LayoutOrder = order
	row.ZIndex = 5
	row.Parent = settingsScroll
	addCorner(row, 13)
	local rowGrad = addGrad(row, COL.row, COL.bg, 90)
	rowGrad.Transparency = NumberSequence.new(0.56)
	local rowStroke = addStroke(row, Color3.fromRGB(255, 255, 255), 0.9)
	rowStroke.Transparency = 0.42
	local lay = Instance.new("UIListLayout")
	lay.FillDirection = Enum.FillDirection.Horizontal
	lay.VerticalAlignment = Enum.VerticalAlignment.Center
	lay.HorizontalAlignment = Enum.HorizontalAlignment.Left
	lay.Padding = UDim.new(0, 4)
	lay.SortOrder = Enum.SortOrder.LayoutOrder
	lay.Parent = row
	local pad = Instance.new("UIPadding")
	pad.PaddingLeft = UDim.new(0, 8)
	pad.PaddingRight = UDim.new(0, 7)
	pad.Parent = row

	local lab = Instance.new("TextLabel")
	lab.Name = "SliderName"
	lab.Size = UDim2.new(0, 112, 1, 0)
	lab.BackgroundTransparency = 1
	lab.Font = Enum.Font.GothamMedium
	lab.TextSize = 13
	lab.TextColor3 = COL.text
	lab.TextXAlignment = Enum.TextXAlignment.Left
	lab.TextTruncate = Enum.TextTruncate.AtEnd
	lab.Text = spec.label
	lab.LayoutOrder = 1
	lab.ZIndex = 6
	lab.Parent = row

	local val = Instance.new("TextBox")
	val.Size = UDim2.new(0, 43, 0, 25)
	val.BackgroundColor3 = Color3.fromRGB(22, 23, 24)
	val.BackgroundTransparency = 0.40
	val.BorderSizePixel = 0
	val.Font = Enum.Font.GothamBold
	val.TextSize = 14
	val.TextColor3 = Color3.fromRGB(255, 226, 184)
	val.ClearTextOnFocus = false
	val.LayoutOrder = 2
	val.ZIndex = 6
	val.Parent = row
	selectNumericTextOnFocus(val)
	addCorner(val, 8)
	local valStroke = addStroke(val, COL.accent, 0.8)
	valStroke.Transparency = 0.34
    ENV.PB_STYLE_VALUE_INPUT(val)
	showSliderVal(val, CFG[spec.field], spec.fmt)
	sliderValLabels[spec.id] = { lab = val, fmt = spec.fmt, get = function() return CFG[spec.field] end }
	val.FocusLost:Connect(function()
		local raw = tostring(val.Text or ""):gsub("%s+", ""):gsub(",", ".")
		local n = tonumber(raw)
		if n == nil or n ~= n then
			showSliderVal(val, spec.get(), spec.fmt)
			return
		end
		local low, high = math.min(spec.minv, spec.maxv), math.max(spec.minv, spec.maxv)
		n = math.max(low, math.min(high, n))
		if spec.fmt == "sec" then n = math.floor(n * 100 + 0.5) / 100
		elseif spec.fmt == "decimal" then n = math.floor(n * 10 + 0.5) / 10 end
		local ok = pcall(function()
			spec.set(n)
			writeLive(spec.id, n)
			sliderUndo[spec.id] = nil
		end)
		if not ok then
			showSliderVal(val, spec.get(), spec.fmt)
			return
		end
		showSliderVal(val, n, spec.fmt)
		if syncUI then syncUI() end
	end)

	local box = Instance.new("TextBox")
	box.Size = UDim2.new(0, 43, 0, 25)
	box.BackgroundColor3 = Color3.fromRGB(22, 23, 24)
	box.BackgroundTransparency = 0.46
	box.BorderSizePixel = 0
	box.Font = Enum.Font.GothamBold
	box.TextSize = 13
	box.TextColor3 = COL.gold
	box.ClearTextOnFocus = false
	box.Text = tostring(CFG.BindVal[spec.id])
	box.PlaceholderText = "value"
	box.LayoutOrder = 3
	box.ZIndex = 6
	box.Parent = row
	selectNumericTextOnFocus(box)
	addCorner(box, 8)
    ENV.PB_STYLE_VALUE_INPUT(box)
	sliderNumBoxes[spec.id] = box
	box.FocusLost:Connect(function()
		local raw = tostring(box.Text or ""):gsub("%s+", ""):gsub(",", ".")
		local n = tonumber(raw)
		if n == nil or n ~= n then
			n = tonumber(CFG.BindVal[spec.id]) or spec.get()
		end
		local low, high = math.min(spec.minv, spec.maxv), math.max(spec.minv, spec.maxv)
		n = math.max(low, math.min(high, n))
		if spec.fmt == "sec" then n = math.floor(n * 100 + 0.5) / 100
		elseif spec.fmt == "decimal" then n = math.floor(n * 10 + 0.5) / 10 end
		CFG.BindVal[spec.id] = n
		if spec.fmt == "sec" then box.Text = string.format("%.2f", n)
		elseif spec.fmt == "decimal" then box.Text = string.format("%.1f", n)
		else box.Text = tostring(math.floor(n + 1e-6)) end
		if sliderHot[spec.id] == true then writeLive(spec.id, n) end
		if syncUI then syncUI() end
	end)

	local kb = Instance.new("TextButton")
	kb.Size = UDim2.new(0, 52, 0, 27)
	kb.BackgroundColor3 = COL.rowOff
	kb.BackgroundTransparency = 0.02
	kb.Font = Enum.Font.GothamBold
	kb.TextSize = 11
	kb.TextColor3 = Color3.fromRGB(255, 255, 255)
	kb.Text = CFG.SliderBinds[spec.id] or "bind"
	kb.BorderSizePixel = 0
	kb.LayoutOrder = 4
	kb.ZIndex = 6
	kb.Parent = row
	addCorner(kb, 10)
	local kbStroke = addStroke(kb, Color3.fromRGB(255, 255, 255), 1.05)
	kbStroke.Transparency = 0.12
	sliderBindBtns[spec.id] = kb
    ENV.PB_STYLE_BIND_BUTTON(kb, false)
    bindGlassButtonMotion(kb, 0.02)
	kb.MouseButton1Click:Connect(function()
		if waitingSliderBind == spec.id then
			waitingSliderBind = nil
			kb.Text = CFG.SliderBinds[spec.id] or "bind"
            ENV.PB_STYLE_BIND_BUTTON(kb, false)
			return
		end
		waitingSliderBind = spec.id
		waitingBind = nil
		kb.Text = "key?"
        ENV.PB_STYLE_BIND_BUTTON(kb, true)
	end)

	local function mk(txt, d, ord)
		local b = Instance.new("TextButton")
		b.Name = d < 0 and "StepMinus" or "StepPlus"
		b.Size = UDim2.new(0, 27, 0, 27)
		b.BackgroundColor3 = COL.onSoft
		b.BackgroundTransparency = 0.24
		b.Text = txt
		b.Font = Enum.Font.GothamBold
		b.TextSize = 15
		b.ZIndex = 6
		b.TextColor3 = Color3.fromRGB(255, 255, 255)
		b.BorderSizePixel = 0
		b.LayoutOrder = ord
		b.Parent = row
		addCorner(b, 9)
        ENV.PB_AERO_UI.stepButtons[#ENV.PB_AERO_UI.stepButtons + 1] = { button = b, positive = d > 0 }
        ENV.PB_STYLE_STEP_BUTTON(b, d > 0)
        bindGlassButtonMotion(b, 0.025)
		b.MouseButton1Click:Connect(function()
			local nv = math.clamp(spec.get() + d, spec.minv, spec.maxv)
			if spec.fmt == "sec" then nv = math.floor(nv * 100 + 0.5) / 100
			elseif spec.fmt == "decimal" then nv = math.floor(nv * 10 + 0.5) / 10 end
			pcall(function()
				spec.set(nv)
				CFG.BindVal[spec.id] = nv
				sliderUndo[spec.id] = nil
				if showSliderVal and not val:IsFocused() then showSliderVal(val, nv, spec.fmt) end
				local numberBox = sliderNumBoxes[spec.id]
				if numberBox and not numberBox:IsFocused() then
					if spec.fmt == "sec" then
						numberBox.Text = string.format("%.2f", nv)
					elseif spec.fmt == "decimal" then
						numberBox.Text = string.format("%.1f", nv)
					else
						numberBox.Text = tostring(math.floor(nv + 1e-6))
					end
				end
				if syncUI then syncUI() end
			end)
		end)
	end
	mk("−", -spec.step, 5)
	mk("+", spec.step, 6)
	return val
end

-- build slider rows from SLIDERS (order 2+)
do
	local orderMap = { bhop = 5, walk = 6, jump = 7, drop = 32, xray = 9, noclipspeed = 33, flyspeed = 34, asdelay = 11, asr = 12 }
	for _, spec in ipairs(SLIDERS) do
		local ord = orderMap[spec.id] or 3
		local vlab = mkSliderRowEx(ord, spec)
		if spec.id == "bhop" then speedLabel = vlab end
		if spec.id == "walk" then walkLabel = vlab end
		if spec.id == "jump" then jumpLabel = vlab end
		if spec.id == "xray" then xrayLabel = vlab end
		if spec.id == "asr" then asReactLabel = vlab end
	end
end

-- Dedicated real slider for minimum visible head exposure (1..100%, step 1).
local stopExposureDragUi
 do
    local row = Instance.new("Frame")
    row.Name = "HeadVisibilitySliderRow"
    row.Size = UDim2.new(1, 0, 0, 52)
    row.BackgroundColor3 = COL.row
    row.BackgroundTransparency = 0.48
    row.BorderSizePixel = 0
    row.LayoutOrder = 13
    row.ZIndex = 5
    row.Parent = settingsScroll
    addCorner(row, 13)
    addStroke(row, COL.accent, 0.68).Transparency = 0.42
    local label = Instance.new("TextLabel")
    label.BackgroundTransparency = 1
    label.Position = UDim2.fromOffset(10, 4)
    label.Size = UDim2.new(1, -70, 0, 19)
    label.Font = Enum.Font.GothamMedium
    label.TextSize = 12
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.TextColor3 = Color3.fromRGB(238, 226, 205)
    label.Text = "Head visible to Auto Stop"
    label.ZIndex = 6
    label.Parent = row
    local value = Instance.new("TextBox")
    value.Name = "HeadExposureValue"
    value.BackgroundColor3 = Color3.fromRGB(20, 22, 25)
    value.BackgroundTransparency = 0.28
    value.BorderSizePixel = 0
    value.AnchorPoint = Vector2.new(1, 0)
    value.Position = UDim2.new(1, -10, 0, 2)
    value.Size = UDim2.fromOffset(58, 23)
    value.Font = Enum.Font.GothamBold
    value.TextSize = 13
    value.TextColor3 = COL.accent
    value.TextXAlignment = Enum.TextXAlignment.Center
    value.ClearTextOnFocus = false
    value.ZIndex = 7
    value.Parent = row
    selectNumericTextOnFocus(value)
    addCorner(value, 7)
    addStroke(value, COL.accent, 0.62)
    ENV.PB_STYLE_VALUE_INPUT(value)
    local track = Instance.new("TextButton")
    track.Name = "HeadExposureTrack"
    track.Text = ""
    track.AutoButtonColor = false
    track.Position = UDim2.fromOffset(10, 30)
    track.Size = UDim2.new(1, -20, 0, 10)
    track.BackgroundColor3 = Color3.fromRGB(20, 22, 25)
    track.BorderSizePixel = 0
    track.ZIndex = 6
    track.Parent = row
    addCorner(track, 8)
    local fill = Instance.new("Frame")
    fill.Name = "HeadExposureFill"
    fill.BorderSizePixel = 0
    fill.BackgroundColor3 = COL.accent
    fill.Size = UDim2.fromScale(0, 1)
    fill.ZIndex = 7
    fill.Parent = track
    addCorner(fill, 8)
    local knob = Instance.new("Frame")
    knob.Name = "HeadExposureKnob"
    knob.AnchorPoint = Vector2.new(0.5, 0.5)
    knob.Size = UDim2.fromOffset(14, 14)
    knob.Position = UDim2.fromScale(0, 0.5)
    knob.BackgroundColor3 = Color3.fromRGB(255,255,255)
    knob.BorderSizePixel = 0
    knob.ZIndex = 8
    knob.Parent = track
    addCorner(knob, 9)
    addStroke(knob, COL.accent, 0.15)
    local dragging = false
    local exposureMoveConn, exposureEndConn
    local function stopExposureDrag()
        dragging = false
        if exposureMoveConn then pcall(function() exposureMoveConn:Disconnect() end); exposureMoveConn = nil end
        if exposureEndConn then pcall(function() exposureEndConn:Disconnect() end); exposureEndConn = nil end
        ENV.PB_EXPOSURE_MOVE_CONN = nil
        ENV.PB_EXPOSURE_END_CONN = nil
    end
    stopExposureDragUi = stopExposureDrag
    local function setExposureFromX(x)
        local width = math.max(1, track.AbsoluteSize.X)
        local alpha = math.clamp((x - track.AbsolutePosition.X) / width, 0, 1)
        local pct = math.clamp(math.floor(1 + alpha * 99 + 0.5), 1, 100)
        CFG.HeadVisiblePct = pct
        CFG.Pref.HeadVisiblePct = pct
        local a = (pct - 1) / 99
        fill.Size = UDim2.fromScale(a, 1)
        knob.Position = UDim2.fromScale(a, 0.5)
        if not value:IsFocused() then value.Text = tostring(pct) .. "%" end
    end
    value.FocusLost:Connect(function()
        local raw = tostring(value.Text or ""):gsub("%%", ""):gsub("%s+", ""):gsub(",", ".")
        local entered = tonumber(raw)
        if entered == nil or entered ~= entered then
            entered = tonumber(CFG.HeadVisiblePct) or 55
        end
        local pct = math.clamp(math.floor(entered + 0.5), 1, 100)
        CFG.HeadVisiblePct = pct
        CFG.Pref.HeadVisiblePct = pct
        local a = (pct - 1) / 99
        fill.Size = UDim2.fromScale(a, 1)
        knob.Position = UDim2.fromScale(a, 0.5)
        value.Text = tostring(pct) .. "%"
    end)
    do
        local initialPct = math.clamp(tonumber(CFG.HeadVisiblePct) or 55, 1, 100)
        CFG.HeadVisiblePct = initialPct
        CFG.Pref.HeadVisiblePct = initialPct
        local initialAlpha = (initialPct - 1) / 99
        fill.Size = UDim2.fromScale(initialAlpha, 1)
        knob.Position = UDim2.fromScale(initialAlpha, 0.5)
        value.Text = tostring(initialPct) .. "%"
    end
    track.Active = true
    track.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            if value:IsFocused() then pcall(function() value:ReleaseFocus() end) end
            stopExposureDrag()
            dragging = true
            setExposureFromX(input.Position.X)
            exposureMoveConn = UIS.InputChanged:Connect(function(moveInput)
                if not dragging then return end
                if moveInput.UserInputType == Enum.UserInputType.MouseMovement
                    or moveInput.UserInputType == Enum.UserInputType.Touch then
                    setExposureFromX(moveInput.Position.X)
                end
            end)
            exposureEndConn = UIS.InputEnded:Connect(function(endInput)
                if endInput.UserInputType == Enum.UserInputType.MouseButton1
                    or endInput.UserInputType == Enum.UserInputType.Touch then
                    stopExposureDrag()
                end
            end)
            ENV.PB_EXPOSURE_MOVE_CONN = exposureMoveConn
            ENV.PB_EXPOSURE_END_CONN = exposureEndConn
        end
    end)
end

-- Auto Stop's penetration permissions. These are settings, not movement toggles.
-- Wallbang = thin known materials; AWall = confirmed InfWallbang game modifier.
ENV.PB_AUTOSTOP_OPTION_UI = { buttons = {} }
ENV.PB_AUTOSTOP_OPTION_UI.makeRow = function(order, key, labelText)
    local row = Instance.new("Frame")
    row.Name = "AutoStopOption_" .. key
    row.Size = UDim2.new(1, 0, 0, 36)
    row.BackgroundColor3 = COL.row
    row.BackgroundTransparency = 0.50
    row.BorderSizePixel = 0
    row.LayoutOrder = order
    row.ZIndex = 5
    row.Parent = settingsScroll
    addCorner(row, 11)
    addStroke(row, COL.accent, 0.78).Transparency = 0.48

    local label = Instance.new("TextLabel")
    label.Name = "OptionLabel"
    label.BackgroundTransparency = 1
    label.Position = UDim2.fromOffset(10, 0)
    label.Size = UDim2.new(1, -104, 1, 0)
    label.Font = Enum.Font.GothamMedium
    label.TextSize = 12
    label.TextColor3 = Color3.fromRGB(238, 216, 184)
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Text = labelText
    label.ZIndex = 6
    label.Parent = row

    local button = Instance.new("TextButton")
    button.Name = "OptionToggle"
    button.AnchorPoint = Vector2.new(1, 0.5)
    button.Position = UDim2.new(1, -8, 0.5, 0)
    button.Size = UDim2.fromOffset(72, 25)
    button.BackgroundColor3 = COL.rowOff
    button.BackgroundTransparency = 0.34
    button.BorderSizePixel = 0
    button.Font = Enum.Font.GothamBold
    button.TextSize = 12
    button.TextColor3 = Color3.fromRGB(250, 232, 204)
    button.Text = CFG[key] == true and "ON" or "OFF"
    button.ZIndex = 7
    button.Parent = row
    addCorner(button, 8)
    addStroke(button, COL.accent, 0.78).Transparency = 0.40
    bindGlassButtonMotion(button, 0.34)
    button.MouseButton1Click:Connect(function()
        CFG[key] = CFG[key] ~= true
        if key == "AutoStopAWall" then
            ENV.PB_AWALL_STATE.nextScanAt = 0
        end
        if syncUI then syncUI() end
    end)
    ENV.PB_AUTOSTOP_OPTION_UI.buttons[key] = button
end
ENV.PB_AUTOSTOP_OPTION_UI.makeRow(14, "AutoStopWallbang", "Enable Wallbang")
ENV.PB_AUTOSTOP_OPTION_UI.makeRow(15, "AutoStopAWall", "Enable AWall")

-- Configurable vertical flight keys (defaults PageUp/PageDown); movement is enabled by the separate Vertical No Clip toggle.
local flyBindRow = Instance.new("Frame")
flyBindRow.Name = "FlyVerticalBinds"
flyBindRow.Size = UDim2.new(1, 0, 0, 38)
flyBindRow.BackgroundColor3 = COL.row
flyBindRow.BackgroundTransparency = 0.48
flyBindRow.BorderSizePixel = 0
flyBindRow.LayoutOrder = 35
flyBindRow.ZIndex = 5
flyBindRow.Parent = settingsScroll
addCorner(flyBindRow, 11)
addStroke(flyBindRow, COL.accent, 0.75).Transparency = 0.48
local flyBindLabel = Instance.new("TextLabel")
flyBindLabel.Size = UDim2.new(1, -166, 1, 0)
flyBindLabel.Position = UDim2.fromOffset(9, 0)
flyBindLabel.BackgroundTransparency = 1
flyBindLabel.Font = Enum.Font.GothamMedium
flyBindLabel.TextSize = 12
flyBindLabel.TextColor3 = COL.text
flyBindLabel.TextXAlignment = Enum.TextXAlignment.Left
flyBindLabel.Text = "Noclip Up / Down keys"
flyBindLabel.ZIndex = 6
flyBindLabel.Parent = flyBindRow
local function makeFlyBindButton(kind, x)
	local b = Instance.new("TextButton")
	b.Size = UDim2.fromOffset(72, 26)
	b.Position = UDim2.new(1, x, 0.5, -13)
	b.AnchorPoint = Vector2.new(1, 0)
	b.BackgroundColor3 = COL.rowOff
	b.BackgroundTransparency = 0.28
	b.BorderSizePixel = 0
	b.Font = Enum.Font.GothamBold
	b.TextSize = 12
	b.TextColor3 = Color3.fromRGB(255, 242, 220)
	b.Text = kind == "up" and ("↑ " .. CFG.FlyUpKey) or ("↓ " .. CFG.FlyDownKey)
	b.ZIndex = 7
	b.Parent = flyBindRow
	addCorner(b, 8)
	addStroke(b, Color3.fromRGB(255, 255, 255), 1.1).Transparency = 0.12
    ENV.PB_STYLE_BIND_BUTTON(b, false)
    bindGlassButtonMotion(b, 0.02)
	b.MouseButton1Click:Connect(function()
		if waitingFlyBind == kind then waitingFlyBind = nil; syncUI(); return end
		waitingFlyBind = kind
		waitingBind = nil
		waitingSliderBind = nil
		b.Text = "PRESS KEY"
        ENV.PB_STYLE_BIND_BUTTON(b, true)
	end)
	flyBindBtns[kind] = b
	return b
end
makeFlyBindButton("up", -86)
makeFlyBindButton("down", -8)

local info = Instance.new("TextLabel")
info.Size = UDim2.new(1, -4, 0, 54)
info.BackgroundTransparency = 1
info.Font = Enum.Font.Gotham
info.TextSize = 13
info.TextColor3 = Color3.fromRGB(225, 207, 180)
info.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
info.TextStrokeTransparency = 0.48
info.TextXAlignment = Enum.TextXAlignment.Left
info.TextYAlignment = Enum.TextYAlignment.Top
info.TextWrapped = true
info.LayoutOrder = 50
info.Parent = settingsScroll
local rescanBtn = rowBtn(51, "Refresh Player List")
local sep1 = rowBtn(52, "GAME MODIFIERS")
sep1.AutoButtonColor = false
-- Anti Map Fall sits with the other feature toggles (bottom block)
local floorBtn = rowBtn(50, "Map Fall Protection OFF")

local flagBtns, bindBtns = {}, {}

syncUI = function()
	floorBtn.Text = CFG.Floor and "Map Fall Protection ON" or "Map Fall Protection OFF"
	paint(floorBtn, CFG.Floor == true)
    for key, button in pairs(ENV.PB_AUTOSTOP_OPTION_UI.buttons) do
        if button and button.Parent then
            local enabled = CFG[key] == true
            button.Text = enabled and "ON" or "OFF"
            paint(button, enabled)
        end
    end
	for id, meta in pairs(sliderValLabels) do
		if meta.lab then
            -- Never replace text while the user is editing. The old implementation
            -- refreshed the textbox from CFG every few seconds, which reinserted
            -- the committed value into the in-progress edit.
            if not meta.lab:IsFocused() then
                showSliderVal(meta.lab, meta.get(), meta.fmt)
            end
			meta.lab.TextColor3 = COL.accent
		end
	end
	for id, kb in pairs(sliderBindBtns) do
		if kb and waitingSliderBind ~= id then
			kb.Text = CFG.SliderBinds[id] or "bind"
            ENV.PB_STYLE_BIND_BUTTON(kb, sliderHot[id] == true)
		end
	end
	for _, spec in ipairs(TOGGLES) do
		local b = flagBtns[spec.id]
		if b then
			b.Text = spec.label
			paint(b, CFG.On[spec.id] == true)
			b.TextTransparency = 0
		end
		local kb = bindBtns[spec.id]
		if kb and waitingBind ~= spec.id then
			kb.Text = CFG.Binds[spec.id] or "bind"
            ENV.PB_STYLE_BIND_BUTTON(kb, false)
		end
	end
	info.Text = string.format("%s\nspd=%.0f  walk=%s  jump=%s  asR=%.2f\nNoclip Up/Down: %s | hold %s / %s", status, liveSpd,
		tostring(math.floor(CFG.WalkSpeed)), tostring(math.floor(CFG.JumpPower)),
		CFG.AS_Reaction or 0, CFG.On.flyvertical and "ON" or "OFF",
		(CFG.FlyUpKey ~= "" and CFG.FlyUpKey or "-") , (CFG.FlyDownKey ~= "" and CFG.FlyDownKey or "-"))
	for kind, btn in pairs(flyBindBtns) do
		if btn and waitingFlyBind ~= kind then
			local key = kind == "up" and CFG.FlyUpKey or CFG.FlyDownKey
			btn.Text = (kind == "up" and "↑ " or "↓ ") .. ((key and key ~= "") and key or "-")
            ENV.PB_STYLE_BIND_BUTTON(btn, false)
		end
	end
    info.TextColor3 = (ENV.PB_AERO_UI and ENV.PB_AERO_UI.mode == "aero")
        and Color3.fromRGB(9,65,91) or COL.text
	info.TextStrokeTransparency = 0.48
	-- force-repaint every known button so none stay on dark theme bg
	paint(rescanBtn, false)
	paint(sep1, false)
    sep1.TextColor3 = (ENV.PB_AERO_UI and ENV.PB_AERO_UI.mode == "aero")
        and Color3.fromRGB(11,75,101) or COL.accent
end

local function applyToggleNumbers(id, turningOn)
	if id == "custombhop" then
		if turningOn then CFG.BhopSpeed = CFG.Pref.BhopSpeed or CFG.BhopSpeed end
	elseif id == "customspeed" then
		if turningOn then CFG.WalkSpeed = CFG.Pref.WalkSpeed or CFG.WalkSpeed end
	elseif id == "customjump" then
		if turningOn then CFG.JumpPower = CFG.Pref.JumpPower or CFG.JumpPower end
	end
end

toggleFlag = function(id)
    local turningOn = not CFG.On[id]
    CFG.On[id] = turningOn
    flagsDirty = true

    if id == "customjump" then
        if turningOn then
            jumpBoosted = false
        else
            pendingCustomJumpUndo = (customJumpBoostDeltaY ~= 0) and not prevOnGround
            jumpBoosted = false
        end
    elseif id == "custombhop" then
        if turningOn then
            pendingCustomBhopUndo = false
        else
            pendingCustomBhopUndo = customBhopBoostDelta.Magnitude > 0
        end
    elseif id == "customspeed" and not turningOn then
        pendingCustomSpeedReset = true
    elseif id == "infjump" and not turningOn then
        jumpArmed = true
        jumpHeldUntil = 0
    elseif id == "flyvertical" and not turningOn then
        -- Cancel held input and restore every character collider immediately.
        flyUpKeyHeld, flyDownKeyHeld = false, false
        flyUpTouchCount, flyDownTouchCount = 0, 0
        flyUpHeld, flyDownHeld = false, false
        pcall(restoreFlyCollision)
    elseif id == "fallmap" then
        floorLockY = nil
        if turningOn then
            ENV.PB_FLOOR_API.beginFallUnderMap()
        else
            fallMapState = "off"
            fallMapBarrierY, fallMapBarrierPart = nil, nil
            forceWriteNoclip()
            if not CFG.Floor then ENV.PB_FLOOR_API.disableSafetyFloor() end
        end
    end

    refreshAnyFeature()
    applyToggleNumbers(id, turningOn)
    if id == "nospread" then
        if turningOn then
            nsNextScan = 0
            nsScanStartedAt = 0
            nsLastNotice = ""
        end
        pcall(updateGameNoSpreadForState)
    end
    if id == "autostop" and CFG.On.autostop then pcall(moveHookState.installDDMoveInputHook) end
    if id == "forcestop" and CFG.On.forcestop then pcall(moveHookState.installDDMoveInputHook) end
    if id == "autostop" and not CFG.On.autostop then hardUnlock(false) end
    if id == "forcestop" and not CFG.On.forcestop then hardUnlock(false) end
    if not isStopping() then
        stopEngaged = false
        plantPos = nil
        stopLockPos = nil
        stopReleaseUntil = 0
        pcall(syncMoveKeySuppression)
        pcall(updateGameNoSpreadForState)
        if restoreStopCharacter then pcall(restoreStopCharacter) end
    end
    if id == "noclip" or id == "flyvertical" or id == "fallmap" then forceWriteNoclip() end
    -- Recompute immediately; turning OFF the last feature must not leave the
    -- heartbeat/render callbacks in an active feature state.
    refreshAnyFeature()
    pcall(updateGameNoSpreadForState)
    writeFlags(true)
    syncUI()
end

local featureOrder = {
	custombhop = 11, customspeed = 12, customjump = 13, infjump = 14, x2bhop = 15,
	autostop = 22, forcestop = 23, nospread = 24, friendly = 25,
	servervis = 32, minify = 33,
	noclip = 42, flyvertical = 43, fallmap = 44,
}
local function addFeatureHeader(order, caption)
	local h = Instance.new("TextLabel")
	h.Name = "FeatureGroup_" .. caption:gsub("%W+", "")
	h.Size = UDim2.new(1, -4, 0, 21)
	h.BackgroundTransparency = 1
	h.LayoutOrder = order
	h.Font = Enum.Font.GothamBold
	h.TextSize = 11
	h.TextColor3 = COL.accent
	h.TextXAlignment = Enum.TextXAlignment.Left
	h.Text = caption
	h.ZIndex = 5
	h.Parent = scroll
    local hairline = Instance.new("Frame")
    hairline.Name = "SectionHairline"
    hairline.Size = UDim2.new(1, -104, 0, 1)
    hairline.Position = UDim2.new(0, 100, 0, 15)
    hairline.BackgroundColor3 = COL.accent
    hairline.BackgroundTransparency = 0.76
    hairline.BorderSizePixel = 0
    hairline.ZIndex = 5
    hairline.Parent = h
end
addFeatureHeader(10, "MOVEMENT")
addFeatureHeader(20, "COMBAT")
addFeatureHeader(30, "VISUALS & GAME")
addFeatureHeader(40, "NO CLIP & MAP")

for i, spec in ipairs(TOGGLES) do
	local row = Instance.new("Frame")
	row.Name = "FeatureRow"
	row.Size = UDim2.new(1, 0, 0, ROW_H)
	row.BackgroundColor3 = COL.row
	row.BackgroundTransparency = 0.42
	row.BorderSizePixel = 0
	row.LayoutOrder = featureOrder[spec.id] or (60 + i)
	row.ZIndex = 5
	row.Parent = scroll
	addCorner(row, 12)
    local rowGloss = Instance.new("Frame")
    rowGloss.Name = "RowSpecular"
    rowGloss.Size = UDim2.new(1, -2, 0, 1)
    rowGloss.Position = UDim2.fromOffset(1, 1)
    rowGloss.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    rowGloss.BackgroundTransparency = 0.76
    rowGloss.BorderSizePixel = 0
    rowGloss.ZIndex = 6
    rowGloss.Active = false
    rowGloss.Parent = row
    local rowGlossGradient = Instance.new("UIGradient")
    rowGlossGradient.Color = ColorSequence.new(Color3.fromRGB(255,255,255), COL.accent)
    rowGlossGradient.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.25),
        NumberSequenceKeypoint.new(0.35, 0.72),
        NumberSequenceKeypoint.new(1, 1),
    })
    rowGlossGradient.Parent = rowGloss
	local rowStroke = addStroke(row, Color3.fromRGB(255, 255, 255), 0.8)
	rowStroke.Transparency = 0.48
    row.MouseEnter:Connect(function()
        TweenService:Create(rowStroke, TweenInfo.new(0.16, Enum.EasingStyle.Sine, Enum.EasingDirection.Out),
            { Transparency = 0.20, Thickness = 1.15 }):Play()
    end)
    row.MouseLeave:Connect(function()
        TweenService:Create(rowStroke, TweenInfo.new(0.20, Enum.EasingStyle.Sine, Enum.EasingDirection.Out),
            { Transparency = 0.48, Thickness = 0.8 }):Play()
    end)
	local b = Instance.new("TextButton")
	b.Size = UDim2.new(0.73, -5, 1, 0)
	b.BackgroundColor3 = COL.rowOff
	b.BackgroundTransparency = 0.34
	b.Font = Enum.Font.GothamSemibold
	b.TextSize = math.max(TXT, 14)
	b.TextColor3 = Color3.fromRGB(255, 255, 255)
	b.TextXAlignment = Enum.TextXAlignment.Left
	b.TextStrokeColor3 = Color3.fromRGB(8, 10, 14)
	b.TextStrokeTransparency = 1
	b.Text = spec.label
	b.BorderSizePixel = 0
	b.AutoButtonColor = false
	b.ZIndex = 6
	b.Parent = row
	addCorner(b, 11)
	local bp = Instance.new("UIPadding")
	bp.PaddingLeft = UDim.new(0, 12)
    bp.PaddingRight = UDim.new(0, 64)
	bp.Parent = b
    local switchTrack = Instance.new("Frame")
    switchTrack.Name = "ToggleTrack"
    switchTrack.AnchorPoint = Vector2.new(1, 0.5)
    switchTrack.Size = UDim2.fromOffset(48, 23)
    switchTrack.Position = UDim2.new(1, -8, 0.5, 0)
    switchTrack.BackgroundColor3 = Color3.fromRGB(58, 62, 70)
    switchTrack.BackgroundTransparency = 0.24
    switchTrack.BorderSizePixel = 0
    switchTrack.ZIndex = 8
    switchTrack.Active = false
    switchTrack.Parent = b
    addCorner(switchTrack, 12)
    local switchTrackStroke = addStroke(switchTrack, Color3.fromRGB(255, 255, 255), 1.1)
    switchTrackStroke.Transparency = 0.26
    local switchTrackGradient = addGrad(switchTrack, Color3.fromRGB(246,253,255), Color3.fromRGB(166,209,228), 90)
    switchTrackGradient.Transparency = NumberSequence.new(0.03)
    local trackGloss = Instance.new("Frame")
    trackGloss.Name = "TrackGloss"
    trackGloss.Size = UDim2.new(1, -8, 0, 7)
    trackGloss.Position = UDim2.fromOffset(4, 2)
    trackGloss.BackgroundColor3 = Color3.fromRGB(255,255,255)
    trackGloss.BackgroundTransparency = 0.48
    trackGloss.BorderSizePixel = 0
    trackGloss.ZIndex = 9
    trackGloss.Active = false
    trackGloss.Parent = switchTrack
    addCorner(trackGloss, 6)
    local switchKnob = Instance.new("Frame")
    switchKnob.Name = "ToggleKnob"
    switchKnob.Size = UDim2.fromOffset(17, 17)
    switchKnob.Position = UDim2.new(0, 3, 0.5, -8)
    switchKnob.BackgroundColor3 = Color3.fromRGB(248, 254, 255)
    switchKnob.BorderSizePixel = 0
    switchKnob.ZIndex = 9
    switchKnob.Active = false
    switchKnob.Parent = switchTrack
    addCorner(switchKnob, 9)
    local knobStroke = addStroke(switchKnob, Color3.fromRGB(255,255,255), 0.8)
    knobStroke.Transparency = 0.18
    local knobGradient = addGrad(switchKnob, Color3.fromRGB(255,255,255), Color3.fromRGB(195,232,246), 90)
    knobGradient.Transparency = NumberSequence.new(0.02)
    local knobGlint = Instance.new("Frame")
    knobGlint.Name = "KnobGlint"
    knobGlint.Size = UDim2.new(0.48, 0, 0, 4)
    knobGlint.Position = UDim2.new(0.25, 0, 0.16, 0)
    knobGlint.BackgroundColor3 = Color3.fromRGB(255,255,255)
    knobGlint.BackgroundTransparency = 0.12
    knobGlint.BorderSizePixel = 0
    knobGlint.ZIndex = 10
    knobGlint.Active = false
    knobGlint.Parent = switchKnob
    addCorner(knobGlint, 5)
	local toggleStroke = addStroke(b, Color3.fromRGB(255, 255, 255), 1.0)
	toggleStroke.Transparency = 0.40
	flagBtns[spec.id] = b
    bindGlassButtonMotion(b, 0.34)
	b.MouseButton1Click:Connect(function() toggleFlag(spec.id) end)
	paint(b, CFG.On[spec.id] == true)
	local kb = Instance.new("TextButton")
	kb.Size = UDim2.new(0.27, -2, 1, 0)
	kb.Position = UDim2.new(0.73, 2, 0, 0)
	kb.BackgroundColor3 = COL.rowOff
	kb.BackgroundTransparency = 0.02
	kb.Font = Enum.Font.GothamBold
	kb.TextSize = 11
	kb.TextColor3 = Color3.fromRGB(255, 255, 255)
	kb.TextStrokeTransparency = 1
	kb.Text = "bind"
	kb.BorderSizePixel = 0
	kb.ZIndex = 6
	kb.Parent = row
	addCorner(kb, 11)
	local kbStroke = addStroke(kb, Color3.fromRGB(255, 255, 255), 1.15)
	kbStroke.Transparency = 0.12
	bindBtns[spec.id] = kb
    ENV.PB_STYLE_BIND_BUTTON(kb, false)
    bindGlassButtonMotion(kb, 0.02)
	kb.MouseButton1Click:Connect(function()
		if waitingBind == spec.id then
			waitingBind = nil
			kb.Text = CFG.Binds[spec.id] or "bind"
            ENV.PB_STYLE_BIND_BUTTON(kb, false)
			return
		end
		waitingBind = spec.id
		kb.Text = "..."
        ENV.PB_STYLE_BIND_BUTTON(kb, true)
	end)
end

floorBtn.MouseButton1Click:Connect(function()
	CFG.Floor = not CFG.Floor
    if CFG.Floor or CFG.On.fallmap then
        floorLockY = nil
        ENV.PB_FLOOR_API.updateFloor()
    else
        ENV.PB_FLOOR_API.disableSafetyFloor()
    end
	refreshAnyFeature()
	syncUI()
end)
rescanBtn.MouseButton1Click:Connect(function()
	task.spawn(function()
		rebuildFilter()
		installStepHook()
        local cache = ENV.PB_TARGET_PART_CACHE
        if cache then
            if table.clear then table.clear(cache) else for k in pairs(cache) do cache[k] = nil end end
        end
        visNextScanAt, visLastPositiveAt, visResult = 0, 0, false
		if CFG.XRay and CFG.XRay > 0 then applyXRay() end
		syncUI()
	end)
end)

ENV.PB_INPUT_CONN = UIS.InputBegan:Connect(function(input, gpe)
	if SESSION ~= ENV.PB_SESSION then return end
	-- keyboard + gamepad
	local isKey = input.UserInputType == Enum.UserInputType.Keyboard
		or input.UserInputType == Enum.UserInputType.Gamepad1
	if not isKey then return end
	local name = input.KeyCode.Name
	if name == "Unknown" or name == "" then return end

	if waitingFlyBind then
		local kind = waitingFlyBind
		waitingFlyBind = nil
		if name == "Escape" then syncUI(); return end
		if kind == "up" then
			if CFG.FlyDownKey == name then CFG.FlyDownKey = "" end
			CFG.FlyUpKey = name
		else
			if CFG.FlyUpKey == name then CFG.FlyUpKey = "" end
			CFG.FlyDownKey = name
		end
		for other, key in pairs(CFG.Binds) do if key == name then CFG.Binds[other] = nil end end
		for other, key in pairs(CFG.SliderBinds) do if key == name then CFG.SliderBinds[other] = nil end end
		rebuildKeys(); rebuildSliderKeys(); syncUI()
		return
	end

	if waitingSliderBind then
		local sid = waitingSliderBind
		waitingSliderBind = nil
		for other, key in pairs(CFG.SliderBinds) do
			if key == name then CFG.SliderBinds[other] = nil end
		end
		CFG.SliderBinds[sid] = name
		if CFG.FlyUpKey == name then CFG.FlyUpKey = "" end
		if CFG.FlyDownKey == name then CFG.FlyDownKey = "" end
		rebuildSliderKeys()
		bindDebounce[name] = os.clock()
		syncUI()
		return
	end

	if waitingBind then
		local id = waitingBind
		waitingBind = nil
		for other, key in pairs(CFG.Binds) do
			if key == name then CFG.Binds[other] = nil end
		end
		CFG.Binds[id] = name
		if CFG.FlyUpKey == name then CFG.FlyUpKey = "" end
		if CFG.FlyDownKey == name then CFG.FlyDownKey = "" end
		rebuildKeys()
		bindDebounce[name] = os.clock()
		syncUI()
		return
	end
	-- Read configured flight keys before honoring gameProcessedEvent. The game
	-- marks interaction keys (notably E) as processed, which previously ate them.
	if CFG.On.flyvertical == true then
		if CFG.FlyUpKey ~= "" and name == CFG.FlyUpKey then ENV.PB_FLOOR_API.setFlyKeyHeld("up", true); return end
		if CFG.FlyDownKey ~= "" and name == CFG.FlyDownKey then ENV.PB_FLOOR_API.setFlyKeyHeld("down", true); return end
	end
	if gpe then return end

	local now = os.clock()
	if bindDebounce[name] and (now - bindDebounce[name]) < 0.18 then return end

	-- slider bind: +step, with Shift/ButtonL2 = -step
	local sid = sliderKeyToId[name]
	if sid then
		bindDebounce[name] = now
		local spec = nil
		for _, s in ipairs(SLIDERS) do if s.id == sid then spec = s break end end
		if spec then
			local custom = CFG.BindVal[sid]
			if typeof(custom) ~= "number" then custom = CFG.Pref[spec.field] end
			if sliderHot[sid] ~= true then
				sliderBefore[sid] = CFG[spec.field]
				sliderHot[sid] = true
				writeLive(sid, custom)
			else
				sliderHot[sid] = false
				writeLive(sid, sliderBefore[sid] ~= nil and sliderBefore[sid] or spec.base)
			end
			syncUI()
		end
		return
	end

	local id = keyToId[name]
	if not id then return end
	bindDebounce[name] = now
	toggleFlag(id)
end)

ENV.PB_FLY_INPUT_END_CONN = UIS.InputEnded:Connect(function(input)
	if SESSION ~= ENV.PB_SESSION then return end
	if input.UserInputType == Enum.UserInputType.Keyboard or input.UserInputType == Enum.UserInputType.Gamepad1 then
		local name = input.KeyCode.Name
		if CFG.FlyUpKey ~= "" and name == CFG.FlyUpKey then ENV.PB_FLOOR_API.setFlyKeyHeld("up", false) end
		if CFG.FlyDownKey ~= "" and name == CFG.FlyDownKey then ENV.PB_FLOOR_API.setFlyKeyHeld("down", false) end
	end
	local kind = flyTouchInputs[input]
	if kind then
		flyTouchInputs[input] = nil
		ENV.PB_FLOOR_API.setFlyTouchHeld(kind, -1)
	end
end)

local function pollFlyKeyboardState()
    if CFG.On.flyvertical ~= true then return end
    local function down(name)
        if typeof(name) ~= "string" or name == "" then return false end
        local keyCode
        pcall(function() keyCode = Enum.KeyCode[name] end)
        if not keyCode then return false end
        local ok, value = pcall(function() return UIS:IsKeyDown(keyCode) end)
        return ok and value == true
    end
    local upNow = down(CFG.FlyUpKey)
    local downNow = down(CFG.FlyDownKey)
    if upNow ~= flyUpKeyHeld or downNow ~= flyDownKeyHeld then
        flyUpKeyHeld, flyDownKeyHeld = upNow, downNow
        ENV.PB_FLOOR_API.syncFlyHeld()
    end
end

local function onChar(char)
	if not char then return end
    pcall(restoreFlyCollision)
	hardUnlock()
	flyUpKeyHeld, flyDownKeyHeld = false, false
	flyUpTouchCount, flyDownTouchCount = 0, 0
	if table.clear then table.clear(flyTouchInputs) else for key in pairs(flyTouchInputs) do flyTouchInputs[key] = nil end end
	flyUpHeld, flyDownHeld = false, false
	if refreshAnyFeature then refreshAnyFeature() end
	if forceWriteNoclip then forceWriteNoclip() end
	if restoreStopCharacter then pcall(restoreStopCharacter) end
	spawnUnlockUntil = os.clock() + 0.5
    if CFG.On.fallmap then
        ENV.PB_FLOOR_API.beginFallUnderMap()
    elseif not CFG.Floor then
        ENV.PB_FLOOR_API.disableSafetyFloor()
    else
        floorLockY = nil
    end
	jumpArmed = true
	prevOnGround = true
	task.defer(rebuildFilter)
end
if LP.Character then onChar(LP.Character) end
ENV.PB_CHAR_ADDED_CONN = LP.CharacterAdded:Connect(onChar)
ENV.PB_PLAYER_ADDED_CONN = Players.PlayerAdded:Connect(function()
    targetRosterRefreshAt = 0
    task.spawn(rebuildFilter)
end)
ENV.PB_PLAYER_REMOVING_CONN = Players.PlayerRemoving:Connect(function()
    targetRosterRefreshAt = 0
    task.spawn(rebuildFilter)
end)

task.spawn(function()
	task.wait(0.2)
	if SESSION ~= ENV.PB_SESSION then return end
	for _, t in ipairs(TOGGLES) do
        CFG.On[t.id] = (t.id == "custombhop" or t.id == "infjump")
    end
	CFG.Floor = false
	CFG.XRay = 0
	hardUnlock()
	spawnUnlockUntil = os.clock() + 0.5
    ENV.PB_FLOOR_API.disableSafetyFloor()
	refreshAnyFeature()
	forceWriteNoclip()
	rebuildFilter()
	installStepHook()
	syncUI()
end)

ENV.PB_FLOOR_PRESIM_CONN = RunService.PreSimulation:Connect(function()
    if SESSION ~= ENV.PB_SESSION then return end
    if CFG.Floor == true and CFG.On.fallmap ~= true and CFG.On.noclip ~= true and getFlyDirection() == 0 then pcall(ENV.PB_FLOOR_API.clampRootToFloor) end
end)

ENV.PB_FLOOR_GUARD_CONN = RunService.PostSimulation:Connect(function()
    if SESSION ~= ENV.PB_SESSION then return end
    if CFG.Floor == true and CFG.On.fallmap ~= true and CFG.On.noclip ~= true and getFlyDirection() == 0 then pcall(ENV.PB_FLOOR_API.clampRootToFloor) end
end)

ENV.PB_HEARTBEAT_CONN = RunService.Heartbeat:Connect(function()
    if SESSION ~= ENV.PB_SESSION then return end
    pcall(pollFlyKeyboardState)
    pcall(syncFlyCollision)
	installMoveKeyBlock()
	pcall(ENV.PB_FLOOR_API.updateFallUnderMap)
    if CFG.On.autostop or CFG.On.forcestop then pcall(moveHookState.installDDMoveInputHook) end
    pcall(updateAutoStopBrake)
	pcall(updateGameNoSpreadForState)
	if not anyFeatureOn then
        -- Attribute OFF writes are queued by writeFlags(true). Flush them even
        -- when the last feature has just been disabled; otherwise this early
        -- return leaves FriendlyFire/Visualizer/Minify stuck at their old value.
        flushAttrQueue()
		if not hooked then installStepHook() end
		if LP:GetAttribute("AdminNoclip") == true then forceWriteNoclip() end
        -- Keep the floor state synchronized even when every feature is OFF.
        -- ENV.PB_FLOOR_API.updateFloor() now actively disables and parks the part in that state.
        ENV.PB_FLOOR_API.updateFloor()
		if os.clock() % 4 < 0.05 then
			tickLive()
			syncUI()
		end
		return
	end
	writeFlags(false)
	flushAttrQueue()
	ENV.PB_FLOOR_API.updateFloor()
	if not wantNoclip() and LP:GetAttribute("AdminNoclip") == true then forceWriteNoclip() end
	if isStopping() and not CFG.On.forcestop then
		if not autoStopActive and os.clock() >= stopHoldUntil then
			noTargetFrames += 1
			if noTargetFrames > 6 then hardUnlock() end
		else
			noTargetFrames = 0
		end
	else
		noTargetFrames = 0
	end
	if CFG.XRay and CFG.XRay > 0 then maybeRefreshXRay() end
	if os.clock() % 3 < 0.05 then
		tickLive()
		syncUI()
	end
end)

pcall(function()
	RunService:BindToRenderStep("PB_AUTOSTOP", Enum.RenderPriority.Last.Value + 10, function()
		if SESSION ~= ENV.PB_SESSION then return end
        if not CFG.On.autostop and not CFG.On.forcestop then
            autoStopActive = false
            stopHoldUntil = 0
            CFG.AutoStopPhase = "idle"
            autoStopTargetLatched = false
            autoStopLastTargetAt = 0
            autoStopPendingSince = 0
            autoStopPendingLastSeenAt = 0
            moveHookState.autoStopLockedTarget = nil
            moveHookState.autoStopLockedRapid = false
            moveHookState.autoStopRapidLockUntil = 0
            moveHookState.autoStopRapidLockMaxDistance = 0
            moveHookState.autoStopDetectedTarget = nil
            moveHookState.autoStopDetectedRapid = false
            moveHookState.autoStopDetectedPassTime = 0
            moveHookState.visTargetRapid = false
            moveHookState.visTargetPassTime = 0
            moveHookState.visTargetChar = nil
            moveHookState.autoStopMotionPosition = nil
            moveHookState.autoStopMotionAt = 0
            moveHookState.autoStopMotionHistory = nil
            stopReleaseUntil = 0
            visResult = false
            visLastPositiveAt = 0
            visNextScanAt = 0
            return
        end
		if os.clock() < spawnUnlockUntil then
            autoStopActive = false
            stopHoldUntil = 0
            CFG.AutoStopPhase = "idle"
            autoStopTargetLatched = false
            autoStopLastTargetAt = 0
            autoStopPendingSince = 0
            autoStopPendingLastSeenAt = 0
            moveHookState.autoStopLockedTarget = nil
            moveHookState.autoStopLockedRapid = false
            moveHookState.autoStopRapidLockUntil = 0
            moveHookState.autoStopRapidLockMaxDistance = 0
            moveHookState.autoStopDetectedTarget = nil
            moveHookState.autoStopDetectedRapid = false
            moveHookState.autoStopDetectedPassTime = 0
            moveHookState.visTargetRapid = false
            moveHookState.visTargetPassTime = 0
            moveHookState.visTargetChar = nil
            moveHookState.autoStopMotionPosition = nil
            moveHookState.autoStopMotionAt = 0
            moveHookState.autoStopMotionHistory = nil
            visResult = false
            visLastPositiveAt = 0
            visNextScanAt = 0
			return
		end
		if CFG.On.autostop then
            moveHookState.refreshAutoStopFromCachedTarget()
        else
            autoStopActive = false
            stopHoldUntil = 0
            autoStopTargetLatched = false
            autoStopLastTargetAt = 0
            autoStopPendingSince = 0
            autoStopPendingLastSeenAt = 0
            moveHookState.autoStopLockedTarget = nil
            moveHookState.autoStopLockedRapid = false
            moveHookState.autoStopRapidLockUntil = 0
            moveHookState.autoStopRapidLockMaxDistance = 0
            moveHookState.autoStopDetectedTarget = nil
            moveHookState.autoStopDetectedRapid = false
            moveHookState.autoStopDetectedPassTime = 0
            moveHookState.visTargetRapid = false
            moveHookState.visTargetPassTime = 0
            moveHookState.visTargetChar = nil
            CFG.AutoStopPhase = CFG.On.forcestop and "force" or "idle"
            if not CFG.On.forcestop then stopReleaseUntil = 0 end
        end
	end)
end)

pcall(function()
	-- Run after Roblox's normal character/control render callbacks.
	RunService:BindToRenderStep("PB_LOCK", Enum.RenderPriority.Last.Value + 50, function()
		if SESSION ~= ENV.PB_SESSION then return end
		syncMoveKeySuppression()
        if wantMoveBlock() then moveHookState.hardLockRoot() end
	end)
end)


ENV.PB_BHOP_CLEAN = function()
    pcall(restoreFlyCollision)
    -- Hard-disable every feature before invalidating this session. This is
    -- important because hookfunction wrappers cannot be physically unhooked.
    for id in pairs(CFG.On) do CFG.On[id] = false end
    CFG.Floor = false
    pendingCustomJumpUndo = false
    pendingCustomBhopUndo = false
    pendingCustomSpeedReset = false
    customJumpBoostDeltaY = 0
    customBhopBoostDelta = Vector3.zero
    moveHookState.bhopStopUnwindDelta = Vector3.zero
    moveHookState.bhopStopUnwindSteps = 0
    jumpBoosted = false
	-- Restore the server-replicated NoSpread value before disconnecting.
	CFG.On.nospread = false
	pcall(releaseGameNoSpread, true)
	-- Restore values temporarily zeroed by Auto Stop before disconnecting its loop.
	CFG.On.autostop = false
	CFG.On.forcestop = false
    autoStopActive = false
    stopHoldUntil = 0
    CFG.AutoStopPhase = "idle"
    autoStopTargetLatched = false
	autoStopLastTargetAt = 0
    autoStopPendingSince = 0
    autoStopPendingLastSeenAt = 0
	stopReleaseUntil = 0
	stopEngaged = false
    if releaseAutoStopBrake then pcall(releaseAutoStopBrake) end
	pcall(syncMoveKeySuppression)
	pcall(updateGameNoSpreadForState)
	if restoreStopCharacter then pcall(restoreStopCharacter) end
	if ENV.PB_SESSION == SESSION then ENV.PB_SESSION += 1 end
	pcall(function()
		for _, tw in ipairs(glassFxTweens) do tw:Cancel() end
	end)
    if ENV.PB_AERO_UI then ENV.PB_AERO_UI.bubbleLoopsStopped = true end
	pcall(function()
		CAS:UnbindAction(MOVE_SINK_ACTION)
		moveSinkBound = false
	end)
    pcall(function()
        if typeof(ENV.PB_UI_CLEANUP) == "function" then ENV.PB_UI_CLEANUP() end
        ENV.PB_UI_CLEANUP = nil
        for _, connectionKey in ipairs({
            "PB_INPUT_CONN", "PB_MOVE_BEGIN_CONN", "PB_MOVE_END_CONN",
            "PB_HEARTBEAT_CONN", "PB_FLOOR_GUARD_CONN", "PB_JUMP_REQUEST_CONN", "PB_CHAR_ADDED_CONN",
            "PB_PLAYER_ADDED_CONN", "PB_PLAYER_REMOVING_CONN", "PB_CAMERA_CHANGED_CONN",
            "PB_UI_DRAG_END_CONN", "PB_UI_DRAG_MOVE_CONN",
            "PB_BUBBLE_MOVE_CONN", "PB_BUBBLE_END_CONN",
            "PB_EXPOSURE_MOVE_CONN", "PB_EXPOSURE_END_CONN", "PB_UI_FOCUS_CONN",
            "PB_FLY_INPUT_END_CONN", "PB_FLOOR_PRESIM_CONN"
        }) do
            local connection = ENV[connectionKey]
            if connection then pcall(function() connection:Disconnect() end); ENV[connectionKey] = nil end
        end
    end)
	pcall(function() RunService:UnbindFromRenderStep("PB_AUTOSTOP") end)
pcall(function() RunService:UnbindFromRenderStep("PB_LOCK") end)
	pcall(function() if sweepTween then sweepTween:Cancel() end end)
	pcall(function()
        LP:SetAttribute("AdminNoclip", false)
        LP:SetAttribute("FriendlyFire", false)
        LP:SetAttribute("ServerVisualizers", false)
        LP:SetAttribute("AdminMinify", false)
    end)
	CFG.XRay = 0
	pcall(applyXRay)
	if floorPart then
		pcall(function() floorPart:Destroy() end)
		floorPart = nil
	end
	if viewportConn then pcall(function() viewportConn:Disconnect() end); viewportConn = nil end
    if bubbleViewportConn then pcall(function() bubbleViewportConn:Disconnect() end); bubbleViewportConn = nil end
    for _, connectionKey in ipairs({
        "PB_UI_DRAG_CONN", "PB_UI_DRAG_END_CONN", "PB_UI_DRAG_MOVE_CONN",
        "PB_BUBBLE_MOVE_CONN", "PB_BUBBLE_END_CONN"
    }) do
        local connection = ENV[connectionKey]
        if connection then
            pcall(function() connection:Disconnect() end)
            ENV[connectionKey] = nil
        end
    end
	if ENV.PB_GUI then
		pcall(function() ENV.PB_GUI:Destroy() end)
		ENV.PB_GUI = nil
	end
end
ENV.PB_UNLOAD_CLEANUP = ENV.PB_BHOP_CLEAN

-- Floating reopen bubble — glossy black disc, accent ring, ???
local bubble = Instance.new("TextButton")
bubble.Name = "OpenBubble"
bubble.Size = UDim2.fromOffset(58, 58)
bubble.Position = UDim2.new(0.02, 12, IS_MOBILE and 0.08 or 0.05, 12)
bubble.BackgroundColor3 = Color3.fromRGB(48, 47, 44)
bubble.Text = ""
bubble.BorderSizePixel = 0
bubble.Visible = false
bubble.ZIndex = 20
bubble.AutoButtonColor = false
bubble.Parent = ENV.PB_GUI
addCorner(bubble, 32)
local bubbleStroke = Instance.new("UIStroke")
bubbleStroke.Color = COL.accent
bubbleStroke.Thickness = 1.8
bubbleStroke.Transparency = 0.05
bubbleStroke.Parent = bubble
-- Intentionally no UIScale press animation on the drag handle: its bounds stay fixed.
addGrad(bubble, Color3.fromRGB(40, 40, 44), Color3.fromRGB(6, 6, 8), 120)
addGloss(bubble, 0.45)
local bubbleLbl = Instance.new("TextLabel")
bubbleLbl.Size = UDim2.fromScale(1, 1)
bubbleLbl.BackgroundTransparency = 1
bubbleLbl.Text = "PB"
bubbleLbl.Font = Enum.Font.GothamBlack
bubbleLbl.TextSize = 17
bubbleLbl.TextColor3 = COL.accent
bubbleLbl.ZIndex = 22
bubbleLbl.Parent = bubble
bubbleLbl.Active = false
bubbleLbl.Selectable = false
-- soft outer glow ring
local bubbleGlow = Instance.new("Frame")
bubbleGlow.Size = UDim2.fromOffset(70, 70)
bubbleGlow.Position = UDim2.fromOffset(-6, -6)
bubbleGlow.BackgroundColor3 = COL.accent
bubbleGlow.BackgroundTransparency = 0.85
bubbleGlow.BorderSizePixel = 0
bubbleGlow.ZIndex = 19
bubbleGlow.Parent = bubble
addCorner(bubbleGlow, 38)

local menuTransitionToken = 0
local menuScaleTween
local menuFadeTween

-- All movable UI is clamped in screen-space. IgnoreGuiInset is enabled on this
-- ScreenGui, so (0,0) is the actual top-left of the viewport.
local function getUiViewport()
    local camera = workspace.CurrentCamera
    return camera and camera.ViewportSize or Vector2.new(1280, 720)
end
local function clampBubblePosition(x, y)
    local viewport = getUiViewport()
    local size = bubble.AbsoluteSize
    local pad = 8
    local maxX = math.max(pad, viewport.X - size.X - pad)
    local maxY = math.max(pad, viewport.Y - size.Y - pad)
    return math.clamp(x, pad, maxX), math.clamp(y, pad, maxY)
end
local function setBubblePosition(x, y)
    x, y = clampBubblePosition(x, y)
    local current = bubble.AbsolutePosition
    local dx, dy = x - current.X, y - current.Y
    local p = bubble.Position
    bubble.Position = UDim2.new(p.X.Scale, p.X.Offset + dx,
        p.Y.Scale, p.Y.Offset + dy)
end
local function clampShellCenter(x, y)
    local viewport = getUiViewport()
    local halfW = shell.AbsoluteSize.X * 0.5
    local halfH = shell.AbsoluteSize.Y * 0.5
    local margin = 8
    local minX = math.min(halfW + margin, viewport.X * 0.5)
    local maxX = math.max(viewport.X - halfW - margin, viewport.X * 0.5)
    local minY = math.min(halfH + margin, viewport.Y * 0.5)
    local maxY = math.max(viewport.Y - halfH - margin, viewport.Y * 0.5)
    return math.clamp(x, minX, maxX), math.clamp(y, minY, maxY)
end
local function setShellCenter(x, y)
    x, y = clampShellCenter(x, y)
    local current = shell.AbsolutePosition + shell.AbsoluteSize * 0.5
    local dx, dy = x - current.X, y - current.Y
    local p = shell.Position
    shell.Position = UDim2.new(p.X.Scale, p.X.Offset + dx,
        p.Y.Scale, p.Y.Offset + dy)
end
-- UIDragDetector provides a native screen-space pointer stream.
-- TranslatePlane + CustomOffset keeps the detector from moving its own parent;
-- we apply the exact DragStart-to-DragContinue delta to the intended root.
local uiDragConnections = {}
ENV.PB_UI_NATIVE_DRAG_CONNS = uiDragConnections
local function keepUiDragConnection(connection)
    uiDragConnections[#uiDragConnections + 1] = connection
    return connection
end
local function makeNativeUiDragDetector(parent, detectorName)
    local ok, detector = pcall(Instance.new, "UIDragDetector")
    if not ok or not detector then return nil end
    local configured = pcall(function()
        detector.Name = detectorName
        detector.DragStyle = Enum.UIDragDetectorDragStyle.TranslatePlane
        detector.ResponseStyle = Enum.UIDragDetectorResponseStyle.CustomOffset
        detector.DragSpace = Enum.UIDragDetectorDragSpace.LayerCollector
        -- CustomOffset deliberately leaves the detector's parent untouched;
        -- our DragContinue handler moves the intended root using screen delta.
        detector.Parent = parent
        detector.Enabled = true
    end)
    if not configured then
        pcall(function() detector:Destroy() end)
        return nil
    end
    return detector
end
local function clampShellTopLeft(x, y)
    local viewport = getUiViewport()
    local size = shell.AbsoluteSize
    local pad = 8
    return math.clamp(x, pad, math.max(pad, viewport.X - size.X - pad)),
        math.clamp(y, pad, math.max(pad, viewport.Y - size.Y - pad))
end
local function moveShellFromDrag(startPosition, startAbs, delta)
    local p = startPosition
    shell.Position = UDim2.new(p.X.Scale, p.X.Offset + delta.X,
        p.Y.Scale, p.Y.Offset + delta.Y)
    local actual = shell.AbsolutePosition
    local desiredX, desiredY = clampShellTopLeft(startAbs.X + delta.X, startAbs.Y + delta.Y)
    local correctionX, correctionY = desiredX - actual.X, desiredY - actual.Y
    if math.abs(correctionX) > 0.01 or math.abs(correctionY) > 0.01 then
        local nowPos = shell.Position
        shell.Position = UDim2.new(nowPos.X.Scale, nowPos.X.Offset + correctionX,
            nowPos.Y.Scale, nowPos.Y.Offset + correctionY)
    end
end
local function moveBubbleFromDrag(startPosition, startAbs, delta)
    local p = startPosition
    bubble.Position = UDim2.new(p.X.Scale, p.X.Offset + delta.X,
        p.Y.Scale, p.Y.Offset + delta.Y)
    local actual = bubble.AbsolutePosition
    local desiredX, desiredY = clampBubblePosition(startAbs.X + delta.X, startAbs.Y + delta.Y)
    local correctionX, correctionY = desiredX - actual.X, desiredY - actual.Y
    if math.abs(correctionX) > 0.01 or math.abs(correctionY) > 0.01 then
        local nowPos = bubble.Position
        bubble.Position = UDim2.new(nowPos.X.Scale, nowPos.X.Offset + correctionX,
            nowPos.Y.Scale, nowPos.Y.Offset + correctionY)
    end
end

titleBar.Active = true
local mainDragPointerOrigin
local titleDragDetector = makeNativeUiDragDetector(titleBar, "PB_TitleDragDetector")
local mainDragStartPosition, mainDragStartAbs
if titleDragDetector then
    keepUiDragConnection(titleDragDetector.DragStart:Connect(function(pointer)
        mainDragPointerOrigin = pointer
        mainDragStartPosition = shell.Position
        mainDragStartAbs = shell.AbsolutePosition
    end))
    keepUiDragConnection(titleDragDetector.DragContinue:Connect(function(pointer)
        if not (mainDragPointerOrigin and mainDragStartPosition and mainDragStartAbs)
            or SESSION ~= ENV.PB_SESSION then return end
        moveShellFromDrag(mainDragStartPosition, mainDragStartAbs,
            pointer - mainDragPointerOrigin)
    end))
    keepUiDragConnection(titleDragDetector.DragEnd:Connect(function()
        mainDragPointerOrigin, mainDragStartPosition, mainDragStartAbs = nil, nil, nil
    end))
else
    warn("[PB V64] UIDragDetector unavailable for title bar; drag handle disabled")
end

local function setMenuOpen(open)
    menuOpen = open
    menuTransitionToken += 1
    local myToken = menuTransitionToken
    if menuScaleTween then menuScaleTween:Cancel() end
    if menuFadeTween then menuFadeTween:Cancel() end
    if open then
        shell.Visible = true
        local currentCenter = shell.AbsolutePosition + shell.AbsoluteSize * 0.5
        setShellCenter(currentCenter.X, currentCenter.Y)
        bubble.Visible = false
        scroll.Visible = true
        main.Size = UDim2.fromOffset(UI_W, UI_H)
        shell.Size = UDim2.fromOffset(UI_W + 20, UI_H + 20)
        minBtn.Text = "—"
        uiMotionScale.Scale = 0.965
        main.BackgroundTransparency = math.min(0.82, (ENV.PB_AERO_UI.mode == "aero" and 1 or GLASS_MAIN_OPACITY) + 0.18)
        menuScaleTween = TweenService:Create(uiMotionScale,
            TweenInfo.new(0.20, Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
            { Scale = 1 }
        )
        menuFadeTween = TweenService:Create(main,
            TweenInfo.new(0.24, Enum.EasingStyle.Sine, Enum.EasingDirection.Out),
            { BackgroundTransparency = (ENV.PB_AERO_UI.mode == "aero" and 1 or GLASS_MAIN_OPACITY) }
        )
        menuScaleTween:Play()
        menuFadeTween:Play()
    else
        bubble.Visible = true
        setBubblePosition(bubble.AbsolutePosition.X, bubble.AbsolutePosition.Y)
        scroll.Visible = false
        menuScaleTween = TweenService:Create(uiMotionScale,
            TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
            { Scale = 0.94 }
        )
        menuFadeTween = TweenService:Create(main,
            TweenInfo.new(0.16, Enum.EasingStyle.Sine, Enum.EasingDirection.In),
            { BackgroundTransparency = math.min(0.9, (ENV.PB_AERO_UI.mode == "aero" and 1 or GLASS_MAIN_OPACITY) + 0.3) }
        )
        menuScaleTween:Play()
        menuFadeTween:Play()
        task.delay(0.18, function()
            if menuTransitionToken == myToken and not menuOpen and shell and shell.Parent then
                shell.Visible = false
                uiMotionScale.Scale = 1
                main.BackgroundTransparency = (ENV.PB_AERO_UI.mode == "aero" and 1 or GLASS_MAIN_OPACITY)
            end
        end)
    end
end

minBtn.MouseButton1Click:Connect(function()
    local center = shell.AbsolutePosition + shell.AbsoluteSize * 0.5
    setBubblePosition(center.X - bubble.AbsoluteSize.X * 0.5,
        center.Y - bubble.AbsoluteSize.Y * 0.5)
    setMenuOpen(false)
end)

-- Floating button uses the same detector coordinates; a tap opens, a drag moves.
bubble.AnchorPoint = Vector2.zero
bubble.Active = true
local bubbleDragPointerOrigin
local bubbleDragStartPosition, bubbleDragStartAbs
local bubbleDragMoved = false
local bubbleDragDetector = makeNativeUiDragDetector(bubble, "PB_BubbleDragDetector")
if bubbleDragDetector then
    keepUiDragConnection(bubbleDragDetector.DragStart:Connect(function(pointer)
        bubbleDragPointerOrigin = pointer
        bubbleDragStartPosition = bubble.Position
        bubbleDragStartAbs = bubble.AbsolutePosition
        bubbleDragMoved = false
    end))
    keepUiDragConnection(bubbleDragDetector.DragContinue:Connect(function(pointer)
        if not (bubbleDragPointerOrigin and bubbleDragStartPosition and bubbleDragStartAbs)
            or SESSION ~= ENV.PB_SESSION then return end
        local delta = pointer - bubbleDragPointerOrigin
        if delta.Magnitude > 3 then bubbleDragMoved = true end
        if bubbleDragMoved then
            moveBubbleFromDrag(bubbleDragStartPosition, bubbleDragStartAbs, delta)
        end
    end))
    keepUiDragConnection(bubbleDragDetector.DragEnd:Connect(function(pointer)
        if bubbleDragPointerOrigin and bubbleDragStartPosition and bubbleDragStartAbs then
            local delta = pointer - bubbleDragPointerOrigin
            if delta.Magnitude > 3 then bubbleDragMoved = true end
            if not bubbleDragMoved and bubble and bubble.Parent then
                local center = bubble.AbsolutePosition + bubble.AbsoluteSize * 0.5
                setShellCenter(center.X, center.Y)
                setMenuOpen(true)
            end
        end
        bubbleDragPointerOrigin, bubbleDragStartPosition, bubbleDragStartAbs = nil, nil, nil
        bubbleDragMoved = false
    end))
else
    warn("[PB V64] UIDragDetector unavailable for floating button; drag handle disabled")
end

-- Keep the reopen control reachable when Roblox changes viewport dimensions.
local function refreshFloatingControl()
    if bubble and bubble.Parent and bubble.Visible then
        setBubblePosition(bubble.AbsolutePosition.X, bubble.AbsolutePosition.Y)
    end
    if shell and shell.Parent and shell.Visible then
        local center = shell.AbsolutePosition + shell.AbsoluteSize * 0.5
        setShellCenter(center.X, center.Y)
    end
end
local function bindFloatingViewport()
    if bubbleViewportConn then pcall(function() bubbleViewportConn:Disconnect() end); bubbleViewportConn = nil end
    ENV.PB_UI_BUBBLE_VIEWPORT_CONN = nil
    local camera = workspace.CurrentCamera
    if camera then
        bubbleViewportConn = camera:GetPropertyChangedSignal("ViewportSize"):Connect(refreshFloatingControl)
        ENV.PB_UI_BUBBLE_VIEWPORT_CONN = bubbleViewportConn
    end
    refreshFloatingControl()
end
bindFloatingViewport()
ENV.PB_CAMERA_CHANGED_CONN = workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function()
    bindViewportCamera()
    bindFloatingViewport()
end)
ENV.PB_UI_FOCUS_CONN = UIS.WindowFocusReleased:Connect(function()
    mainDragPointerOrigin, mainDragStartPosition, mainDragStartAbs = nil, nil, nil
    bubbleDragPointerOrigin, bubbleDragStartPosition, bubbleDragStartAbs = nil, nil, nil
    bubbleDragMoved = false
    if stopExposureDragUi then pcall(stopExposureDragUi) end
    -- Toggling Enabled cancels any detector-owned capture when focus is lost.
    if titleDragDetector then pcall(function() titleDragDetector.Enabled = false end) end
    if bubbleDragDetector then pcall(function() bubbleDragDetector.Enabled = false end) end
end)
ENV.PB_UI_REFOCUS_CONN = UIS.WindowFocused:Connect(function()
    if SESSION ~= ENV.PB_SESSION then return end
    if titleDragDetector and titleDragDetector.Parent then
        pcall(function() titleDragDetector.Enabled = true end)
    end
    if bubbleDragDetector and bubbleDragDetector.Parent then
        pcall(function() bubbleDragDetector.Enabled = true end)
    end
end)
ENV.PB_UI_CLEANUP = function()
    mainDragPointerOrigin, mainDragStartPosition, mainDragStartAbs = nil, nil, nil
    bubbleDragPointerOrigin, bubbleDragStartPosition, bubbleDragStartAbs = nil, nil, nil
    bubbleDragMoved = false
    if stopExposureDragUi then
        pcall(stopExposureDragUi)
    else
        for _, key in ipairs({"PB_EXPOSURE_MOVE_CONN", "PB_EXPOSURE_END_CONN"}) do
            local connection = ENV[key]
            if connection then pcall(function() connection:Disconnect() end) end
            ENV[key] = nil
        end
    end
    if ENV.PB_UI_FOCUS_CONN then
        pcall(function() ENV.PB_UI_FOCUS_CONN:Disconnect() end)
        ENV.PB_UI_FOCUS_CONN = nil
    end
    if ENV.PB_UI_REFOCUS_CONN then
        pcall(function() ENV.PB_UI_REFOCUS_CONN:Disconnect() end)
        ENV.PB_UI_REFOCUS_CONN = nil
    end
    if ENV.PB_CAMERA_CHANGED_CONN then
        pcall(function() ENV.PB_CAMERA_CHANGED_CONN:Disconnect() end)
        ENV.PB_CAMERA_CHANGED_CONN = nil
    end
    if viewportConn then pcall(function() viewportConn:Disconnect() end); viewportConn = nil end
    if bubbleViewportConn then pcall(function() bubbleViewportConn:Disconnect() end); bubbleViewportConn = nil end
    ENV.PB_UI_VIEWPORT_CONN = nil
    ENV.PB_UI_BUBBLE_VIEWPORT_CONN = nil
    if ENV.PB_UI_NATIVE_DRAG_CONNS then
        for _, connection in ipairs(ENV.PB_UI_NATIVE_DRAG_CONNS) do
            if connection then pcall(function() connection:Disconnect() end) end
        end
        ENV.PB_UI_NATIVE_DRAG_CONNS = nil
    end
    if titleDragDetector then pcall(function() titleDragDetector:Destroy() end) end
    if bubbleDragDetector then pcall(function() bubbleDragDetector:Destroy() end) end
end

-- theme chips
-- Two visual systems sit immediately above the color chips.
ENV.PB_AERO_UI.styleRow = Instance.new("Frame")
ENV.PB_AERO_UI.styleRow.Name = "VisualStyleChooser"
ENV.PB_AERO_UI.styleRow.Size = UDim2.new(1, 0, 0, 30)
ENV.PB_AERO_UI.styleRow.BackgroundTransparency = 1
ENV.PB_AERO_UI.styleRow.LayoutOrder = 0
ENV.PB_AERO_UI.styleRow.ZIndex = 4
ENV.PB_AERO_UI.styleRow.Parent = settingsScroll

local themeRow = Instance.new("Frame")
themeRow.Name = "ThemePaletteGrid"
themeRow.Size = UDim2.new(1, 0, 0, 82)
themeRow.BackgroundTransparency = 1
themeRow.LayoutOrder = 1
themeRow.ZIndex = 4
themeRow.Parent = settingsScroll
local themeLay = Instance.new("UIGridLayout")
themeLay.CellSize = UDim2.new(1/3, -5, 0, 23)
themeLay.CellPadding = UDim2.fromOffset(5, 5)
themeLay.SortOrder = Enum.SortOrder.LayoutOrder
themeLay.Parent = themeRow

local customPrimaryHex = nil
local customBaseHex = nil

local function applyTheme(name)
    local t = THEMES[name]
    if not t then return end
    themeName = name
    if ENV.PB_AERO_UI.mode == "aero" then
        for k, v in pairs(ENV.PB_AERO_UI.aeroBase) do COL[k] = v end
        local tint = ENV.PB_AERO_UI.aeroTints[name] or ENV.PB_AERO_UI.aeroTints.ocean
        COL.accent = tint.accent
        COL.on = tint.on
        COL.onSoft = tint.onSoft
        COL.gold = tint.gold
    else
        for k, v in pairs(t) do COL[k] = v end
    end
    if customPrimaryHex then
        COL.accent = customPrimaryHex
        COL.on = customPrimaryHex
        COL.gold = customPrimaryHex:Lerp(Color3.new(1, 1, 1), 0.22)
        COL.onSoft = customPrimaryHex:Lerp(COL.bg, 0.22)
    end
    if customBaseHex then
        COL.bg = customBaseHex
        COL.bg2 = customBaseHex:Lerp(Color3.new(1, 1, 1), 0.14)
        COL.g1 = customBaseHex:Lerp(Color3.new(0, 0, 0), 0.72)
        COL.title1 = COL.g1
        COL.row = customBaseHex:Lerp(Color3.new(1, 1, 1), 0.10)
        COL.rowOff = customBaseHex:Lerp(Color3.new(1, 1, 1), 0.16)
    end
    if customPrimaryHex then
        -- Keep the pressed/active shade derived from the custom primary, not the previous preset.
        COL.onSoft = customPrimaryHex:Lerp(COL.bg, 0.22)
    end
    local isAero = ENV.PB_AERO_UI.mode == "aero"
    patternA = COL.accent
    patternB = COL.gold
    patternRoot.Visible = not isAero
    refractionSeam.Visible = not isAero
    if glintRoot then glintRoot.Visible = not isAero end
    if ENV.PB_AERO_UI.scene then ENV.PB_AERO_UI.scene.Visible = isAero end
    for _, deco in ipairs(patternRoot:GetDescendants()) do
        if deco:IsA("UIStroke") then
            if deco.Parent and deco.Parent.Name:match("Inner") then deco.Color = patternB else deco.Color = patternA end
        elseif deco:IsA("Frame") then
            if deco.Name == "LiquidBloom" or deco.Name:match("^Topo")
                or deco.Name:match("^CircuitTrace") or deco.Name:match("^CenterSpineLeft")
                or deco.Name:match("^HexPrism") or deco.Name:match("^SouthEastTicks")
                or deco.Name:match("^NorthWestTicks") then
                deco.BackgroundColor3 = patternA
            elseif deco.Name:match("Node") or deco.Name:match("Satellite")
                or deco.Name:match("GlassDot") or deco.Name:match("GlassDiamond") then
                deco.BackgroundColor3 = patternB
            end
        end
    end
    for _, root in ipairs({ scroll, settingsScroll }) do
        for _, child in ipairs(root:GetDescendants()) do
            if child.Name == "SectionHairline" then
                child.BackgroundColor3 = COL.accent
            elseif child.Name == "RowSpecular" then
                child.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            end
        end
    end
    for _, item in ipairs(ambientOrnaments) do
        item.frame.Visible = not isAero
        item.frame.BackgroundColor3 = item.frame.Name == "AmbientHaloSouth" and COL.gold or COL.accent
        local gradient = item.frame:FindFirstChildOfClass("UIGradient")
        if gradient then
            gradient.Color = ColorSequence.new(item.frame.BackgroundColor3,
                item.frame.BackgroundColor3:Lerp(Color3.new(1,1,1), 0.48))
        end
    end
    if headerStatus then
        headerStatus.BackgroundColor3 = COL.onSoft
        statusRim.Color = Color3.fromRGB(255,255,255)
    end
    main.BackgroundColor3 = COL.bg
    main.BackgroundTransparency = isAero and 1 or GLASS_MAIN_OPACITY
    if mainGrad then
        mainGrad.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, COL.g0),
            ColorSequenceKeypoint.new(1, COL.g1),
        })
        mainGrad.Transparency = isAero and NumberSequence.new(1) or NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.38),
            NumberSequenceKeypoint.new(0.48, 0.52),
            NumberSequenceKeypoint.new(1, 0.66),
        })
    end
    if mainStroke then
        mainStroke.Color = isAero and Color3.fromRGB(255, 255, 255) or COL.accent
        mainStroke.Transparency = isAero and 0.08 or 0.12
        mainStroke.Thickness = isAero and 1.45 or 1.1
    end
    if innerRimStroke then innerRimStroke.Color = isAero and Color3.fromRGB(236, 253, 255) or COL.accent end
    titleBar.BackgroundColor3 = COL.bg2
    titleBar.BackgroundTransparency = isAero and 0.04 or 0.32
    if titleGrad then
        titleGrad.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, COL.title0),
            ColorSequenceKeypoint.new(1, COL.title1),
        })
        titleGrad.Transparency = isAero and NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.02),
            NumberSequenceKeypoint.new(0.55, 0.08),
            NumberSequenceKeypoint.new(1, 0.18),
        }) or NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.20),
            NumberSequenceKeypoint.new(0.55, 0.40),
            NumberSequenceKeypoint.new(1, 0.62),
        })
    end
    local titleTextGradient = title:FindFirstChildOfClass("UIGradient")
    if titleTextGradient then titleTextGradient.Color = ColorSequence.new(Color3.fromRGB(255,255,255), isAero and Color3.fromRGB(218,255,255) or COL.accent) end
    title.Text = isAero and "PENABLOX  /  FRUTIGER AERO" or "PENABLOX  /  LIQUID GLASS"
    subTitle.Text = isAero and "AQUA  •  NATURE  •  TECHNOLOGY" or "MOVEMENT  •  COMBAT  •  VISUALS  •  SETTINGS"
    title.TextColor3 = isAero and Color3.fromRGB(255,255,255) or COL.text
    title.TextStrokeColor3 = isAero and Color3.fromRGB(8, 67, 112) or Color3.fromRGB(62, 43, 25)
    title.TextStrokeTransparency = isAero and 0.90 or 0.38
    subTitle.TextColor3 = isAero and Color3.fromRGB(231, 251, 255) or COL.muted
    subTitle.TextStrokeColor3 = isAero and Color3.fromRGB(8, 67, 112) or Color3.fromRGB(37, 27, 18)
    subTitle.TextStrokeTransparency = isAero and 0.96 or 0.48
    brandDot.BackgroundColor3 = isAero and Color3.fromRGB(218,255,142) or COL.accent
    statusText.Text = isAero and "AERO  /  ON" or "GLASS  /  ON"
    minBtn.BackgroundColor3 = COL.onSoft
    minBtn.TextColor3 = ENV.PB_AERO_UI.controlTextFor(minBtn.BackgroundColor3)
    for _, groupLabel in ipairs(settingsScroll:GetChildren()) do
        if groupLabel:IsA("TextLabel") and groupLabel.Name:match("^SettingsGroup_") then groupLabel.TextColor3 = isAero and Color3.fromRGB(5, 107, 128) or COL.accent end
    end
    for _, groupLabel in ipairs(scroll:GetChildren()) do
        if groupLabel:IsA("TextLabel") and groupLabel.Name:match("^FeatureGroup_") then groupLabel.TextColor3 = isAero and Color3.fromRGB(5, 107, 128) or COL.accent end
    end
    for _, label in ipairs(main:GetDescendants()) do
        if label:IsA("TextLabel") and label.Name == "PanelSectionTitle" then
            label.TextColor3 = isAero and Color3.fromRGB(9, 72, 101) or Color3.fromRGB(247, 216, 174)
            label.TextStrokeTransparency = 1
            local labelGradient = label:FindFirstChildOfClass("UIGradient")
            if labelGradient then
                labelGradient.Color = isAero
                    and ColorSequence.new(Color3.fromRGB(7, 92, 131), Color3.fromRGB(49, 158, 183))
                    or ColorSequence.new(Color3.fromRGB(255, 239, 211), Color3.fromRGB(218, 174, 119))
            end
        elseif label:IsA("TextLabel") and label.Name == "SliderName" then
            label.TextColor3 = isAero and Color3.fromRGB(10, 64, 88) or Color3.fromRGB(238, 216, 184)
            label.TextStrokeTransparency = 1
        end
    end
    for index, panel in ipairs({ panelLeft, panelRight }) do
        panel.BackgroundColor3 = isAero and Color3.fromRGB(222, 248, 255) or COL.bg
        panel.BackgroundTransparency = isAero and 0.20 or GLASS_PANEL_OPACITY
        local st = panel:FindFirstChildOfClass("UIStroke")
        if st then st.Color = isAero and Color3.fromRGB(255,255,255) or COL.accent; st.Transparency = isAero and 0.08 or 0.16; st.Thickness = isAero and 1.25 or 1 end
        local pg = panelGradients[index]
        if pg then
            pg.Color = isAero
                and ColorSequence.new(Color3.fromRGB(231, 251, 255), Color3.fromRGB(91, 194, 225))
                or ColorSequence.new(COL.g0, COL.bg)
            pg.Transparency = isAero and NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0.78),
                NumberSequenceKeypoint.new(0.48, 0.88),
                NumberSequenceKeypoint.new(1, 0.94),
            }) or NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0.48),
                NumberSequenceKeypoint.new(0.48, 0.64),
                NumberSequenceKeypoint.new(1, 0.78),
            })
        end
    end
    if titleStroke then titleStroke.Color = Color3.fromRGB(255,255,255) end
    scroll.ScrollBarImageColor3 = COL.accent
    settingsScroll.ScrollBarImageColor3 = COL.accent
    bubble.BackgroundColor3 = isAero and COL.onSoft:Lerp(COL.accent, 0.30) or COL.rowOff
    bubbleStroke.Color = isAero and Color3.fromRGB(255,255,255) or COL.accent
    bubbleLbl.TextColor3 = isAero and ENV.PB_AERO_UI.controlTextFor(bubble.BackgroundColor3) or COL.accent
    bubbleGlow.BackgroundColor3 = isAero and Color3.fromRGB(148, 240, 255) or COL.accent
    pcall(function()
        paint(floorBtn, CFG.Floor == true)
        paint(rescanBtn, false)
        if sep1 then
            sep1.TextColor3 = isAero and Color3.fromRGB(11, 75, 101) or COL.muted
            paint(sep1, false)
        end
        for id, b in pairs(flagBtns) do
            paint(b, CFG.On[id] == true)
        end
        for id, kb in pairs(bindBtns) do
            ENV.PB_STYLE_BIND_BUTTON(kb, waitingBind == id)
        end
        for id, kb in pairs(sliderBindBtns) do
            ENV.PB_STYLE_BIND_BUTTON(kb, waitingSliderBind == id or sliderHot[id] == true)
        end
        for kind, kb in pairs(flyBindBtns) do
            ENV.PB_STYLE_BIND_BUTTON(kb, waitingFlyBind == kind)
        end
        for _, featureRow in ipairs(scroll:GetChildren()) do
            if featureRow.Name == "FeatureRow" then
                featureRow.BackgroundColor3 = isAero and Color3.fromRGB(226, 249, 255) or COL.row
                featureRow.BackgroundTransparency = isAero and 0.10 or 0.42
                local featureStroke = featureRow:FindFirstChildOfClass("UIStroke")
                if featureStroke then
                    featureStroke.Color = isAero and Color3.fromRGB(255,255,255) or Color3.fromRGB(255,255,255)
                    featureStroke.Transparency = isAero and 0.10 or 0.48
                    featureStroke.Thickness = isAero and 1.05 or 0.8
                end
                local rowGloss = featureRow:FindFirstChild("RowSpecular")
                local rowGlossGradient = rowGloss and rowGloss:FindFirstChildOfClass("UIGradient")
                if rowGlossGradient then
                    rowGlossGradient.Color = isAero
                        and ColorSequence.new(Color3.fromRGB(255,255,255), Color3.fromRGB(145,232,248))
                        or ColorSequence.new(Color3.fromRGB(255,255,255), COL.accent)
                end
            end
        end
        for _, child in ipairs(settingsScroll:GetChildren()) do
            if child.Name == "SliderRow" then
                child.BackgroundColor3 = isAero and Color3.fromRGB(226, 249, 255) or COL.row
                child.BackgroundTransparency = isAero and 0.10 or 0.64
                local g = child:FindFirstChildOfClass("UIGradient")
                if g then
                    g.Transparency = isAero and NumberSequence.new(0.82) or NumberSequence.new(0.57)
                    g.Color = isAero
                    and ColorSequence.new(Color3.fromRGB(250,255,255), Color3.fromRGB(151,225,242))
                    or ColorSequence.new(COL.row, COL.bg) end
                local st = child:FindFirstChildOfClass("UIStroke")
                if st then st.Color = Color3.fromRGB(255, 255, 255); st.Transparency = isAero and 0.18 or 0.42 end
                for _, inner in ipairs(child:GetChildren()) do
                    if inner:IsA("TextBox") then
                        inner.BackgroundColor3 = isAero and Color3.fromRGB(232, 250, 255) or Color3.fromRGB(22,23,24)
                        inner.TextColor3 = isAero and Color3.fromRGB(8, 64, 89) or (inner.Name == "" and COL.gold or COL.text)
                        inner.BackgroundTransparency = isAero and 0.02 or 0.40
                    elseif inner:IsA("TextLabel") and inner.Name == "SliderName" then
                        inner.TextColor3 = isAero and Color3.fromRGB(10, 64, 88) or Color3.fromRGB(238,216,184)
                    elseif inner:IsA("TextButton") then
                        if inner:GetAttribute("PB_StepButton") then
                            ENV.PB_STYLE_STEP_BUTTON(inner, inner.Name == "StepPlus")
                        elseif inner:GetAttribute("PB_IsBindButton") then
                            ENV.PB_STYLE_BIND_BUTTON(inner, false)
                        else
                            inner.TextColor3 = isAero and ENV.PB_AERO_UI.controlTextFor(inner.BackgroundColor3) or COL.text
                        end
                    end
                end
            elseif child.Name:match("^AutoStopOption_") or child.Name == "HeadVisibilitySliderRow" or child.Name == "FlyVerticalBinds" then
                child.BackgroundColor3 = isAero and Color3.fromRGB(226, 249, 255) or COL.row
                child.BackgroundTransparency = isAero and 0.10 or 0.48
                local rowStroke = child:FindFirstChildOfClass("UIStroke")
                if rowStroke then
                    rowStroke.Color = isAero and Color3.fromRGB(255,255,255) or COL.accent
                    rowStroke.Transparency = isAero and 0.18 or 0.42
                end
                for _, inner in ipairs(child:GetDescendants()) do
                    if inner:IsA("TextLabel") then
                        inner.TextColor3 = isAero and Color3.fromRGB(10,64,88) or Color3.fromRGB(238,216,184)
                    elseif inner:IsA("TextBox") then
                        inner.BackgroundColor3 = isAero and Color3.fromRGB(232,250,255) or Color3.fromRGB(20,22,25)
                        inner.TextColor3 = isAero and Color3.fromRGB(8,64,89) or COL.accent
                    elseif inner:IsA("TextButton") then
                        if inner:GetAttribute("PB_IsBindButton") then
                            ENV.PB_STYLE_BIND_BUTTON(inner, false)
                        elseif inner:GetAttribute("PB_StepButton") then
                            ENV.PB_STYLE_STEP_BUTTON(inner, inner.Name == "StepPlus")
                        else
                            inner.BackgroundColor3 = isAero and Color3.fromRGB(248,254,255):Lerp(COL.accent, 0.18) or COL.rowOff
                            inner.TextColor3 = isAero and ENV.PB_AERO_UI.controlTextFor(inner.BackgroundColor3) or COL.text
                        end
                        local innerStroke = inner:FindFirstChildOfClass("UIStroke")
                        if innerStroke then innerStroke.Color = isAero and COL.accent:Lerp(Color3.fromRGB(255,255,255), 0.28) or COL.accent end
                    end
                end
            end
        end
        for kind, bind in pairs(flyBindBtns) do
            if bind and bind.Parent then ENV.PB_STYLE_BIND_BUTTON(bind, waitingFlyBind == kind) end
        end
        if info then info.TextColor3 = isAero and Color3.fromRGB(9,65,91) or Color3.fromRGB(225,207,180) end
        for _, wrap in ipairs(settingsScroll:GetChildren()) do
            if wrap.Name:match("^CustomColor_") then
                for _, control in ipairs(wrap:GetChildren()) do
                    if control:IsA("TextLabel") then control.TextColor3 = isAero and Color3.fromRGB(10,64,88) or COL.text end
                    if control:IsA("TextBox") then
                        control.BackgroundColor3 = isAero and Color3.fromRGB(242,252,255) or COL.rowOff
                        control.BackgroundTransparency = isAero and 0.06 or 0.18
                        control.TextColor3 = isAero and Color3.fromRGB(8,64,89) or COL.text
                        control.PlaceholderColor3 = COL.muted
                    end
                end
            end
        end
        for _, child in ipairs(themeRow:GetChildren()) do
            if child:IsA("TextButton") then
                child.TextColor3 = ENV.PB_AERO_UI.controlTextFor(child.BackgroundColor3)
                child.TextStrokeTransparency = 1
                local st = child:FindFirstChildOfClass("UIStroke")
                if st then
                    st.Color = isAero and Color3.fromRGB(255,255,255) or COL.accent
                    st.Transparency = (child.Name == name) and 0.05 or 0.58
                    st.Thickness = (child.Name == name) and 1.5 or 0.9
                end
            end
        end
        for _, child in ipairs(ENV.PB_AERO_UI.styleRow:GetChildren()) do
            if child:IsA("TextButton") then
                local active = (child.Name == (isAero and "FrutigerAero" or "LiquidGlass"))
                local stroke = child:FindFirstChildOfClass("UIStroke")
                if stroke then
                    stroke.Color = active and Color3.fromRGB(255,255,255) or Color3.fromRGB(190,230,245)
                    stroke.Transparency = active and 0.04 or 0.48
                    stroke.Thickness = active and 1.7 or 0.9
                end
                local gloss = child:FindFirstChild("StyleGloss")
                if gloss then gloss.BackgroundTransparency = active and 0.72 or 0.88 end
                child.TextTransparency = active and 0 or 0.18
            end
        end
        if syncUI then syncUI() end
        if paintHud then paintHud() end
        -- One final pass keeps every interactive control in the selected palette after syncUI.
        for id, bindButton in pairs(bindBtns) do
            if bindButton and bindButton.Parent then ENV.PB_STYLE_BIND_BUTTON(bindButton, waitingBind == id) end
        end
        for id, bindButton in pairs(sliderBindBtns) do
            if bindButton and bindButton.Parent then ENV.PB_STYLE_BIND_BUTTON(bindButton, waitingSliderBind == id or sliderHot[id] == true) end
        end
        for kind, bindButton in pairs(flyBindBtns) do
            if bindButton and bindButton.Parent then ENV.PB_STYLE_BIND_BUTTON(bindButton, waitingFlyBind == kind) end
        end
        for _, stepInfo in ipairs(ENV.PB_AERO_UI.stepButtons) do
            if stepInfo.button and stepInfo.button.Parent then ENV.PB_STYLE_STEP_BUTTON(stepInfo.button, stepInfo.positive) end
        end
        for _, child in ipairs(settingsScroll:GetChildren()) do
            if child.Name == "SliderRow" then
                child.BackgroundColor3 = isAero and Color3.fromRGB(242, 251, 255) or COL.row
                child.BackgroundTransparency = isAero and 0.10 or 0.42
                local rowEdge = child:FindFirstChildOfClass("UIStroke")
                if rowEdge then rowEdge.Color = isAero and Color3.fromRGB(255,255,255) or COL.accent; rowEdge.Transparency = isAero and 0.15 or 0.34 end
                for _, inner in ipairs(child:GetChildren()) do
                    if inner:IsA("TextLabel") then
                        inner.TextColor3 = isAero and Color3.fromRGB(7, 53, 81) or COL.text
                        inner.TextStrokeTransparency = 1
                    elseif inner:IsA("TextBox") then
                        ENV.PB_STYLE_VALUE_INPUT(inner)
                    elseif inner:IsA("TextButton") then
                        if inner.Name == "StepPlus" or inner.Name == "StepMinus" then
                            ENV.PB_STYLE_STEP_BUTTON(inner, inner.Name == "StepPlus")
                        elseif inner:GetAttribute("PB_IsBindButton") then
                            ENV.PB_STYLE_BIND_BUTTON(inner, false)
                        end
                    end
                end
            elseif child.Name == "HeadVisibilitySliderRow" then
                child.BackgroundColor3 = isAero and Color3.fromRGB(242, 251, 255) or COL.row
                child.BackgroundTransparency = isAero and 0.10 or 0.42
                local headTrack = child:FindFirstChild("HeadExposureTrack")
                if headTrack then
                    headTrack.BackgroundColor3 = isAero and COL.rowOff:Lerp(COL.accent, 0.12) or COL.rowOff
                    local headFill = headTrack:FindFirstChild("HeadExposureFill")
                    if headFill then headFill.BackgroundColor3 = COL.accent end
                    local headKnob = headTrack:FindFirstChild("HeadExposureKnob")
                    if headKnob then
                        headKnob.BackgroundColor3 = Color3.fromRGB(255,255,255)
                        local knobEdge = headKnob:FindFirstChildOfClass("UIStroke")
                        if knobEdge then knobEdge.Color = COL.accent end
                    end
                end
                for _, inner in ipairs(child:GetChildren()) do
                    if inner:IsA("TextBox") then ENV.PB_STYLE_VALUE_INPUT(inner)
                    elseif inner:IsA("TextLabel") then inner.TextColor3 = isAero and Color3.fromRGB(7,53,81) or COL.text end
                end
            elseif child.Name == "FlyVerticalBinds" then
                child.BackgroundColor3 = isAero and Color3.fromRGB(242, 251, 255) or COL.row
                child.BackgroundTransparency = isAero and 0.10 or 0.42
                local label = child:FindFirstChildWhichIsA("TextLabel")
                if label then label.TextColor3 = isAero and Color3.fromRGB(7,53,81) or COL.text end
            elseif child.Name:match("^AutoStopOption_") then
                child.BackgroundColor3 = isAero and Color3.fromRGB(242, 251, 255) or COL.row
                child.BackgroundTransparency = isAero and 0.10 or 0.42
                local label = child:FindFirstChild("OptionLabel")
                if label and label:IsA("TextLabel") then label.TextColor3 = isAero and Color3.fromRGB(7,53,81) or COL.text end
            end
        end
        for _, descendant in ipairs(ENV.PB_GUI:GetDescendants()) do
            if descendant:IsA("TextBox") and (descendant.Name == "HeadExposureValue" or descendant.Parent.Name == "SliderRow" or descendant.Parent.Name:match("^CustomColor_")) then
                ENV.PB_STYLE_VALUE_INPUT(descendant)
            end
        end
        if isAero then
            -- V88: high-contrast, bright Windows-Aero-like surfaces and tactile gel controls.
            local aeroInk = Color3.fromRGB(7, 53, 81)
            local aeroMuted = Color3.fromRGB(38, 96, 123)
            for _, panel in ipairs({ panelLeft, panelRight }) do
                panel.BackgroundColor3 = Color3.fromRGB(238, 250, 255)
                panel.BackgroundTransparency = 0.20
                local border = panel:FindFirstChildOfClass("UIStroke")
                if border then border.Color = Color3.fromRGB(255,255,255); border.Transparency = 0.10; border.Thickness = 1.35 end
                local panelGradient = panel:FindFirstChildOfClass("UIGradient")
                if panelGradient then
                    panelGradient.Color = ColorSequence.new(Color3.fromRGB(255,255,255), Color3.fromRGB(190,235,249))
                    panelGradient.Transparency = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 0.30),
                        NumberSequenceKeypoint.new(0.5, 0.46),
                        NumberSequenceKeypoint.new(1, 0.58),
                    })
                end
            end

            -- Remove UIGradients from text buttons: Roblox gradients tint their glyphs too.
            for _, styleButton in ipairs(ENV.PB_AERO_UI.styleRow:GetChildren()) do
                if styleButton:IsA("TextButton") then
                    local textGradient = styleButton:FindFirstChildOfClass("UIGradient")
                    if textGradient then textGradient:Destroy() end
                    local activeStyle = styleButton.Name == "FrutigerAero"
                    styleButton.BackgroundColor3 = activeStyle and Color3.fromRGB(17, 145, 192) or Color3.fromRGB(24, 75, 110)
                    styleButton.BackgroundTransparency = activeStyle and 0.02 or 0.12
                    styleButton.TextColor3 = ENV.PB_AERO_UI.controlTextFor(styleButton.BackgroundColor3)
                    styleButton.TextStrokeTransparency = 1
                    local styleGloss = styleButton:FindFirstChild("StyleGloss")
                    if styleGloss then styleGloss.BackgroundTransparency = activeStyle and 0.52 or 0.68 end
                end
            end

            -- Feature rows: light glass cards; label and switch remain visually separate.
            for _, featureRow in ipairs(scroll:GetChildren()) do
                if featureRow.Name == "FeatureRow" then
                    featureRow.BackgroundColor3 = Color3.fromRGB(244, 252, 255)
                    featureRow.BackgroundTransparency = 0.10
                    local rowBorder = featureRow:FindFirstChildOfClass("UIStroke")
                    if rowBorder then rowBorder.Color = Color3.fromRGB(255,255,255); rowBorder.Transparency = 0.12; rowBorder.Thickness = 1.1 end
                    local rowGloss = featureRow:FindFirstChild("RowSpecular")
                    if rowGloss then rowGloss.BackgroundTransparency = 0.40 end
                end
            end
            for id, featureButton in pairs(flagBtns) do
                if featureButton and featureButton.Parent then
                    featureButton.BackgroundTransparency = 1
                    featureButton.TextColor3 = aeroInk
                    featureButton.TextStrokeTransparency = 1
                    featureButton.Font = Enum.Font.GothamSemibold
                    featureButton.TextSize = 14
                    local featureStroke = featureButton:FindFirstChildOfClass("UIStroke")
                    if featureStroke then featureStroke.Transparency = 1 end
                    local track = featureButton:FindFirstChild("ToggleTrack")
                    if track then
                        local isOn = CFG.On[id] == true
                        track.BackgroundColor3 = isOn and COL.onSoft:Lerp(COL.accent, 0.34) or Color3.fromRGB(240, 251, 255):Lerp(COL.accent, 0.16)
                        track.BackgroundTransparency = 0.02
                        local trackGradient = track:FindFirstChildOfClass("UIGradient")
                        if trackGradient then
                            trackGradient.Color = isOn
                                and ColorSequence.new(COL.onSoft, COL.accent)
                                or ColorSequence.new(Color3.fromRGB(250, 254, 255), Color3.fromRGB(188, 220, 235):Lerp(COL.accent, 0.24))
                            trackGradient.Transparency = NumberSequence.new(0.02)
                        end
                        local trackStroke = track:FindFirstChildOfClass("UIStroke")
                        if trackStroke then trackStroke.Color = Color3.fromRGB(255,255,255); trackStroke.Transparency = 0.16 end
                        local knob = track:FindFirstChild("ToggleKnob")
                        if knob then
                            knob.BackgroundColor3 = Color3.fromRGB(250, 254, 255)
                            local knobStroke = knob:FindFirstChildOfClass("UIStroke")
                            if knobStroke then knobStroke.Color = Color3.fromRGB(255,255,255); knobStroke.Transparency = 0.12 end
                        end
                    end
                end
            end
            -- Bind and +/- controls are repainted by the shared palette-aware skins below.
            for id, bindButton in pairs(bindBtns) do
                if bindButton and bindButton.Parent then ENV.PB_STYLE_BIND_BUTTON(bindButton, waitingBind == id) end
            end
            for id, bindButton in pairs(sliderBindBtns) do
                if bindButton and bindButton.Parent then ENV.PB_STYLE_BIND_BUTTON(bindButton, waitingSliderBind == id or sliderHot[id] == true) end
            end
            for _, stepInfo in ipairs(ENV.PB_AERO_UI.stepButtons) do
                if stepInfo.button and stepInfo.button.Parent then ENV.PB_STYLE_STEP_BUTTON(stepInfo.button, stepInfo.positive) end
            end

            -- Slider cards and numeric fields use bright glass with navy text.
            for _, child in ipairs(settingsScroll:GetChildren()) do
                if child.Name == "SliderRow" then
                    child.BackgroundColor3 = Color3.fromRGB(242, 251, 255)
                    child.BackgroundTransparency = 0.10
                    local rowBorder = child:FindFirstChildOfClass("UIStroke")
                    if rowBorder then rowBorder.Color = Color3.fromRGB(255,255,255); rowBorder.Transparency = 0.15; rowBorder.Thickness = 1.05 end
                    local rowGradient = child:FindFirstChildOfClass("UIGradient")
                    if rowGradient then
                        rowGradient.Color = ColorSequence.new(Color3.fromRGB(255,255,255), Color3.fromRGB(208,240,251))
                        rowGradient.Transparency = NumberSequence.new({
                            NumberSequenceKeypoint.new(0, 0.30),
                            NumberSequenceKeypoint.new(1, 0.58),
                        })
                    end
                    for _, inner in ipairs(child:GetChildren()) do
                        if inner:IsA("TextLabel") then
                            inner.TextColor3 = aeroInk
                            inner.TextStrokeTransparency = 1
                        elseif inner:IsA("TextBox") then
                            ENV.PB_STYLE_VALUE_INPUT(inner)
                            inner.TextStrokeTransparency = 1
                        elseif inner:IsA("TextButton") then
                            if inner.Name == "StepPlus" or inner.Name == "StepMinus" then
                                ENV.PB_STYLE_STEP_BUTTON(inner, inner.Name == "StepPlus")
                            elseif inner:GetAttribute("PB_IsBindButton") then
                                ENV.PB_STYLE_BIND_BUTTON(inner, waitingSliderBind ~= nil and inner == sliderBindBtns[waitingSliderBind])
                            end
                        end
                    end
                elseif child.Name:match("^AutoStopOption_") or child.Name == "HeadVisibilitySliderRow" or child.Name == "FlyVerticalBinds" then
                    child.BackgroundColor3 = Color3.fromRGB(242, 251, 255)
                    child.BackgroundTransparency = 0.10
                end
            end

            -- The last typography pass is authoritative: no black strokes on Aero text.
            for _, textObject in ipairs(ENV.PB_GUI:GetDescendants()) do
                if textObject:IsA("TextLabel") or textObject:IsA("TextButton") or textObject:IsA("TextBox") then
                    local glyphGradient = textObject:FindFirstChildOfClass("UIGradient")
                    if glyphGradient and textObject:IsA("TextButton") then glyphGradient:Destroy() end
                    textObject.TextTransparency = 0
                    textObject.TextStrokeTransparency = 1
                    local inHeader = textObject == title or textObject == subTitle or textObject == statusText
                        or textObject == minBtn or textObject == bubbleLbl
                    local inStyleRow = textObject.Parent == ENV.PB_AERO_UI.styleRow
                    local inThemeRow = textObject.Parent == themeRow
                    if inHeader or inStyleRow or inThemeRow then
                        textObject.TextColor3 = Color3.fromRGB(255,255,255)
                    elseif textObject.Name == "PanelSectionTitle" or textObject.Name:match("^SettingsGroup_")
                        or textObject.Name:match("^FeatureGroup_") then
                        textObject.TextColor3 = Color3.fromRGB(7, 82, 116)
                    elseif textObject:IsA("TextLabel") or textObject:IsA("TextBox") then
                        textObject.TextColor3 = aeroInk
                    elseif textObject:IsA("TextButton") and textObject.Parent ~= nil then
                        if textObject.Name == "OpenBubble" or textObject.Name == "Minimize" then
                            textObject.TextColor3 = Color3.fromRGB(255,255,255)
                        elseif textObject.Parent.Name == "FeatureRow" or flagBtns[textObject] then
                            textObject.TextColor3 = aeroInk
                        elseif bindBtns[textObject] or sliderBindBtns[textObject] or textObject:GetAttribute("PB_IsBindButton") then
                            textObject.TextColor3 = ENV.PB_AERO_UI.controlTextFor(textObject.BackgroundColor3)
                        elseif textObject:GetAttribute("PB_StepButton") then
                            textObject.TextColor3 = ENV.PB_AERO_UI.controlTextFor(textObject.BackgroundColor3)
                        elseif textObject.Parent.Name:match("^CustomColor_") then
                            textObject.TextColor3 = aeroInk
                        else
                            textObject.TextColor3 = aeroInk
                        end
                    end
                    if glyphGradient and glyphGradient.Parent then
                        glyphGradient.Color = ColorSequence.new(textObject.TextColor3, textObject.TextColor3)
                        glyphGradient.Transparency = NumberSequence.new(0)
                    end
                end
            end
        else
            -- Restore a distinct cool glass treatment when returning to Liquid Glass.
            for _, styleButton in ipairs(ENV.PB_AERO_UI.styleRow:GetChildren()) do
                if styleButton:IsA("TextButton") then
                    local liquidSelected = styleButton.Name == "LiquidGlass"
                    styleButton.BackgroundColor3 = liquidSelected and Color3.fromRGB(34, 48, 65) or Color3.fromRGB(25, 91, 112)
                    styleButton.BackgroundTransparency = liquidSelected and 0.05 or 0.16
                    styleButton.TextColor3 = Color3.fromRGB(255,255,255)
                    local styleGloss = styleButton:FindFirstChild("StyleGloss")
                    if styleGloss then styleGloss.BackgroundTransparency = liquidSelected and 0.56 or 0.76 end
                end
            end
        end
        if isAero then
            -- Reapply clean Aero typography after syncUI repaints toggles and bind labels.
            for _, textObject in ipairs(ENV.PB_GUI:GetDescendants()) do
                if textObject:IsA("TextLabel") or textObject:IsA("TextButton") or textObject:IsA("TextBox") then
                    if isAero then
                        textObject.TextStrokeColor3 = Color3.fromRGB(8, 76, 110)
                        textObject.TextStrokeTransparency = 1
                    else
                        local originalAlpha = textObject:GetAttribute("PB_OriginalTextStrokeTransparency")
                        local originalColor = textObject:GetAttribute("PB_OriginalTextStrokeColor")
                        if type(originalAlpha) == "number" then textObject.TextStrokeTransparency = originalAlpha end
                        if typeof(originalColor) == "Color3" then textObject.TextStrokeColor3 = originalColor end
                    end
                end
            end
        end
    end)
end

local themeOrder = { "obsidian", "lime", "pearl", "graphite", "stone", "burgundy", "softpink", "ocean", "violet" }
local themeLabels = { obsidian = "OBSIDIAN", lime = "LIME", pearl = "PEARL", graphite = "GRAPHITE", stone = "STONE", burgundy = "BURGUNDY", softpink = "SOFT PINK", ocean = "OCEAN", violet = "VIOLET" }
local themeColors = {
	obsidian = Color3.fromRGB(57, 47, 37),
	lime = Color3.fromRGB(164, 213, 82),
	pearl = Color3.fromRGB(84, 79, 69),
	graphite = Color3.fromRGB(37, 54, 59),
	stone = Color3.fromRGB(74, 49, 32),
	burgundy = Color3.fromRGB(126, 35, 67),
	softpink = Color3.fromRGB(193, 119, 157),
	ocean = Color3.fromRGB(36, 119, 151),
	violet = Color3.fromRGB(103, 78, 169),
}
for i, name in ipairs(themeOrder) do
	local chip = Instance.new("TextButton")
	chip.Name = name
	chip.Size = UDim2.new(1, 0, 0, 23)
	chip.BackgroundColor3 = themeColors[name]
	chip.BackgroundTransparency = 0.14
	chip.Text = themeLabels[name] or string.upper(name)
	chip.TextColor3 = Color3.fromRGB(250, 231, 202)
	chip.Font = Enum.Font.GothamBold
	chip.TextSize = 10
	chip.AutoButtonColor = false
	chip.BorderSizePixel = 0
	chip.LayoutOrder = i
	chip.ZIndex = 5
	chip.Parent = themeRow
	addCorner(chip, 12)
	addStroke(chip, Color3.fromRGB(255, 255, 255), 0.9)
    bindGlassButtonMotion(chip, 0.14)
	chip.MouseButton1Click:Connect(function()
		applyTheme(name)
	end)
end

-- Frutiger Aero / Liquid Glass style switch. The color chips above remain
-- independent: choosing a different color never removes the selected style.
do
    local styleSpecs = {
        { name = "LiquidGlass", text = "LIQUID GLASS", left = Color3.fromRGB(48, 60, 75), right = Color3.fromRGB(10, 20, 34), mode = "liquid" },
        { name = "FrutigerAero", text = "FRUTIGER AERO", left = Color3.fromRGB(31, 184, 222), right = Color3.fromRGB(38, 153, 101), mode = "aero" },
    }
    for index, spec in ipairs(styleSpecs) do
        local button = Instance.new("TextButton")
        button.Name = spec.name
        button.Size = UDim2.new(0.5, -4, 1, 0)
        button.Position = UDim2.new((index - 1) * 0.5, index == 1 and 0 or 4, 0, 0)
        button.BackgroundColor3 = spec.left
        button.BackgroundTransparency = 0.08
        button.Text = spec.text
        button.TextColor3 = Color3.fromRGB(255,255,255)
        button.Font = Enum.Font.GothamBold
        button.TextSize = 10
        button.AutoButtonColor = false
        button.BorderSizePixel = 0
        button.ZIndex = 5
        button.Parent = ENV.PB_AERO_UI.styleRow
        addCorner(button, 10)
        -- Keep the TextButton itself solid: UIGradient also tints text in Roblox.
        -- The StyleGloss child supplies the separate glass highlight band.
        addStroke(button, Color3.fromRGB(255,255,255), 1)
        local gloss = Instance.new("Frame")
        gloss.Name = "StyleGloss"
        gloss.Size = UDim2.new(1, -4, 0, 9)
        gloss.Position = UDim2.fromOffset(2, 1)
        gloss.BackgroundColor3 = Color3.fromRGB(255,255,255)
        gloss.BackgroundTransparency = 0.74
        gloss.BorderSizePixel = 0
        gloss.ZIndex = 6
        gloss.Parent = button
        addCorner(gloss, 8)
        local modeForButton = spec.mode
        button.MouseButton1Click:Connect(function()
            ENV.PB_AERO_UI.mode = modeForButton
            applyTheme(themeName)
        end)
        bindGlassButtonMotion(button, 0.08)
    end
end
applyTheme(themeName)

-- Custom color controls: enter any RGB hex value (e.g. #A6FF4D).
-- Primary controls accents/highlights; Base controls the glass/background.

local function parseHexColor(value)
    if typeof(value) ~= "string" then return nil end
    local hex = value:gsub("#", ""):gsub("%s", "")
    if #hex ~= 6 or not hex:match("^%x%x%x%x%x%x$") then return nil end
    local ok, color = pcall(function() return Color3.fromHex(hex) end)
    return ok and color or nil
end

local function applyCustomPalette()
    if customPrimaryHex then
        COL.accent = customPrimaryHex
        COL.on = customPrimaryHex
        COL.gold = customPrimaryHex:Lerp(Color3.new(1, 1, 1), 0.22)
    end
    if customBaseHex then
        COL.bg = customBaseHex
        COL.bg2 = customBaseHex:Lerp(Color3.new(1, 1, 1), 0.14)
        COL.g1 = customBaseHex:Lerp(Color3.new(0, 0, 0), 0.72)
        COL.title1 = COL.g1
        COL.row = customBaseHex:Lerp(Color3.new(1, 1, 1), 0.10)
        COL.rowOff = customBaseHex:Lerp(Color3.new(1, 1, 1), 0.16)
    end
    -- Re-run the normal full theme painter so every widget receives the palette.
    applyTheme(themeName)
end

local function addHexSetting(labelText, placeholder, order, initial)
    local wrap = Instance.new("Frame")
    wrap.Name = "CustomColor_" .. labelText
    wrap.Size = UDim2.new(1, 0, 0, 38)
    wrap.BackgroundTransparency = 1
    wrap.LayoutOrder = order
    wrap.ZIndex = 5
    wrap.Parent = settingsScroll

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(0.42, -4, 1, 0)
    label.BackgroundTransparency = 1
    label.Text = labelText
    label.TextColor3 = (ENV.PB_AERO_UI and ENV.PB_AERO_UI.mode == "aero") and Color3.fromRGB(10, 64, 88) or COL.text
    label.Font = Enum.Font.GothamSemibold
    label.TextSize = 11
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.ZIndex = 6
    label.Parent = wrap

    local input = Instance.new("TextBox")
    input.Size = UDim2.new(0.58, -4, 0, 30)
    input.Position = UDim2.new(0.42, 4, 0.5, -15)
    input.BackgroundColor3 = (ENV.PB_AERO_UI and ENV.PB_AERO_UI.mode == "aero") and Color3.fromRGB(242,252,255) or COL.rowOff
    input.BackgroundTransparency = (ENV.PB_AERO_UI and ENV.PB_AERO_UI.mode == "aero") and 0.06 or 0.18
    input.BorderSizePixel = 0
    input.Text = initial
    input.PlaceholderText = placeholder
    input.PlaceholderColor3 = COL.muted
    input.TextColor3 = (ENV.PB_AERO_UI and ENV.PB_AERO_UI.mode == "aero") and Color3.fromRGB(8,64,89) or COL.text
    input.Font = Enum.Font.GothamBold
    input.TextSize = 12
    input.ClearTextOnFocus = false
    input.ZIndex = 6
    input.Parent = wrap
    addCorner(input, 8)
    addStroke(input, COL.accent, 0.8)

    input.FocusLost:Connect(function()
        local color = parseHexColor(input.Text)
        if not color then
            input.Text = initial
            return
        end
        if labelText == "Primary color" then
            customPrimaryHex = color
        else
            customBaseHex = color
        end
        applyCustomPalette()
    end)
    return wrap
end

addHexSetting("Primary color", "#A6FF4D", 2, "#D8FF8F")
addHexSetting("Base color", "#101510", 3, "#0A0F07")

-- push floor button order so themes stay on top
floorBtn.LayoutOrder = 50

-- floating mobile quick toggles (always reachable with thumb)
local hud = Instance.new("Frame")
hud.Name = "MobileHUD"
hud.Size = UDim2.fromOffset(IS_MOBILE and 118 or 100, IS_MOBILE and 264 or 0)
hud.Position = UDim2.new(1, IS_MOBILE and -122 or -110, 0.42, 0)
hud.ZIndex = 100
hud.BackgroundTransparency = 1
hud.Visible = IS_MOBILE
hud.Parent = ENV.PB_GUI

local function hudBtn(text, y, color)
	local b = Instance.new("TextButton")
	b.Size = UDim2.fromOffset(IS_MOBILE and 110 or 96, IS_MOBILE and 44 or 36)
	b.Position = UDim2.fromOffset(0, y)
	b.BackgroundColor3 = color
	b.BackgroundTransparency = 0.20
	b.Text = text
	b.TextColor3 = Color3.fromRGB(250, 231, 202)
	b.Font = Enum.Font.GothamSemibold
	b.TextSize = IS_MOBILE and 14 or 12
	b.BorderSizePixel = 0
	b.AutoButtonColor = false
	b.Parent = hud
	addCorner(b, 13)
	addStroke(b, Color3.fromRGB(255, 255, 255), 0.9)
    local gloss = Instance.new("Frame")
    gloss.Name = "HUDGloss"
    gloss.AnchorPoint = Vector2.new(0.5, 0)
    gloss.Position = UDim2.new(0.5, 0, 0, 2)
    gloss.Size = UDim2.new(0.74, 0, 0, 4)
    gloss.BackgroundColor3 = Color3.fromRGB(255,255,255)
    gloss.BackgroundTransparency = 0.28
    gloss.BorderSizePixel = 0
    gloss.ZIndex = b.ZIndex + 1
    gloss.Active = false
    gloss.Parent = b
    addCorner(gloss, 3)
	return b
end

local hudAS = hudBtn("AutoStop", 0, COL.rowOff)
local hudFS = hudBtn("ForceStop", 52, COL.rowOff)
local hudMenu = hudBtn("Menu", 104, COL.onSoft)
local hudFlyUp = hudBtn("↑ Fly", 156, COL.onSoft)
local hudFlyDown = hudBtn("↓ Fly", 208, COL.onSoft)

local function bindFlyTouchButton(button, direction)
	button.InputBegan:Connect(function(input)
		if (input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1)
			and CFG.On.flyvertical == true then
			flyTouchInputs[input] = direction
			ENV.PB_FLOOR_API.setFlyTouchHeld(direction, 1)
		end
	end)
end
bindFlyTouchButton(hudFlyUp, "up")
bindFlyTouchButton(hudFlyDown, "down")

paintHud = function()
    local aeroMode = ENV.PB_AERO_UI and ENV.PB_AERO_UI.mode == "aero"
	hudAS.BackgroundColor3 = CFG.On.autostop and COL.on or COL.rowOff
	hudFS.BackgroundColor3 = CFG.On.forcestop and COL.on or COL.rowOff
	hudAS.Text = CFG.On.autostop and "AS ON" or "AutoStop"
	hudFS.Text = CFG.On.forcestop and "FORCE" or "ForceStop"
	local verticalOn = CFG.On.flyvertical == true
	hudFlyUp.BackgroundColor3 = verticalOn and COL.on or COL.rowOff
	hudFlyDown.BackgroundColor3 = verticalOn and COL.on or COL.rowOff
	hudFlyUp.Text = verticalOn and "↑ Fly UP" or "↑ Fly OFF"
	hudFlyDown.Text = verticalOn and "↓ Fly DOWN" or "↓ Fly OFF"
    for _, button in ipairs({ hudAS, hudFS, hudMenu, hudFlyUp, hudFlyDown }) do
        local active = button.BackgroundColor3 == COL.on
        if aeroMode then
            button.BackgroundTransparency = 0.025
            button.TextColor3 = ENV.PB_AERO_UI.controlTextFor(button.BackgroundColor3)
        else
            button.BackgroundTransparency = 0.20
            button.TextColor3 = COL.text
        end
        local stroke = button:FindFirstChildOfClass("UIStroke")
        if stroke then
            stroke.Color = aeroMode and COL.accent:Lerp(Color3.fromRGB(255,255,255), 0.28) or COL.accent
            stroke.Transparency = active and 0.10 or 0.28
        end
        local gloss = button:FindFirstChild("HUDGloss")
        if gloss then gloss.BackgroundTransparency = aeroMode and 0.18 or 0.40 end
    end
end

hudAS.MouseButton1Click:Connect(function()
	toggleFlag("autostop")
	paintHud()
end)
hudFS.MouseButton1Click:Connect(function()
	toggleFlag("forcestop")
	paintHud()
end)
hudMenu.MouseButton1Click:Connect(function()
	main.Visible = not main.Visible
end)

-- keep HUD colors in sync
local oldSync = syncUI
syncUI = function()
	oldSync()
	pcall(paintHud)
end

refreshAnyFeature()
syncUI()

-- Hard legibility guard for feature toggles: white text must not inherit a dark/faded gradient.
for toggleId, toggleButton in pairs(flagBtns) do
	if toggleButton and toggleButton.Parent then
        local aeroMode = ENV.PB_AERO_UI and ENV.PB_AERO_UI.mode == "aero"
        local toggleOn = CFG.On[toggleId] == true
		toggleButton.TextColor3 = aeroMode and (toggleOn and Color3.fromRGB(255,255,255) or Color3.fromRGB(9,66,91)) or Color3.fromRGB(255, 255, 255)
		toggleButton.TextTransparency = 0
		toggleButton.TextStrokeColor3 = aeroMode and Color3.fromRGB(255,255,255) or Color3.fromRGB(3, 5, 8)
		toggleButton.TextStrokeTransparency = aeroMode and (toggleOn and 0.66 or 0.88) or 0.20
		local textGradient = toggleButton:FindFirstChildOfClass("UIGradient")
		if textGradient then textGradient:Destroy() end
	end
end

-- Final legibility pass, after the first syncUI repaint.
-- Keep the decorative watermark faint; all functional labels get opaque text and a soft dark keyline.
do
    local aeroMode = ENV.PB_AERO_UI and ENV.PB_AERO_UI.mode == "aero"
	for _, textObject in ipairs(ENV.PB_GUI:GetDescendants()) do
		if textObject:IsA("TextLabel") or textObject:IsA("TextButton") or textObject:IsA("TextBox") then
			if textObject.Name ~= "GlassWatermark" then
                if textObject:GetAttribute("PB_OriginalTextStrokeTransparency") == nil then
                    textObject:SetAttribute("PB_OriginalTextStrokeTransparency", textObject.TextStrokeTransparency)
                    textObject:SetAttribute("PB_OriginalTextStrokeColor", textObject.TextStrokeColor3)
                end
				textObject.TextTransparency = 0
                if aeroMode then
                    -- Clean Frutiger typography: no thick black/white outline around every glyph.
                    textObject.TextStrokeColor3 = Color3.fromRGB(8, 76, 110)
                    textObject.TextStrokeTransparency = 1
                    if textObject:IsA("TextLabel") and textObject.Name ~= "Title"
                        and textObject.Name ~= "SubTitle" and textObject.Name ~= "StatusText"
                        and textObject.Name ~= "GlassWatermark" then
                        if textObject.Name == "PanelSectionTitle" or textObject.Name:match("^SettingsGroup_")
                            or textObject.Name:match("^FeatureGroup_") then
                            textObject.TextColor3 = Color3.fromRGB(8, 91, 119)
                        elseif textObject.Name == "SliderName" then
                            textObject.TextColor3 = Color3.fromRGB(15, 75, 101)
                        end
                    end
                else
                    textObject.TextStrokeColor3 = Color3.fromRGB(8, 10, 14)
                    if textObject.TextStrokeTransparency > 0.54 then
                        textObject.TextStrokeTransparency = 0.54
                    end
                end
			end
		end
	end
end
print("[PB] V91: simplified Frutiger Aero bind capsule; single gradient and border; removed stacked gloss bars; gameplay logic retained")
end -- buildGUI

local pbGuiBuildOk, pbGuiBuildError = pcall(ENV.PB_BUILD_GUI)
ENV.PB_BUILD_GUI = nil
if not pbGuiBuildOk then
    warn("[PB V94] GUI build failed: " .. tostring(pbGuiBuildError))
    if ENV.PB_GUI then
        pcall(function() ENV.PB_GUI:Destroy() end)
        ENV.PB_GUI = nil
    end
else
    local parentName = (ENV.PB_GUI and ENV.PB_GUI.Parent and ENV.PB_GUI.Parent.Name) or "none"
    print("[PB V94] GUI build finished | parent=" .. tostring(parentName))
end
