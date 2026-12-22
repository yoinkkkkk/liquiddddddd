[PB NOSPREAD V105] BEGIN
Read-only mode: true
decompile available: true

============================================================
TARGET | PlayerScripts.cf
============================================================
INSTANCE | class=LocalScript | path=Players.ink_lov2.PlayerScripts.cf
DECOMPILE INSTANCE OK | chars=871616
SOURCE CONTEXTS | PlayerScripts.cf | matches=39 | merged=20
CONTEXT BEGIN | PlayerScripts.cf | #1 | bytes=21364-22677 | terms=AdminModifiers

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
            OverrideMin
CONTEXT END | PlayerScripts.cf | #1
CONTEXT BEGIN | PlayerScripts.cf | #2 | bytes=60923-62235 | terms=GetSpreadSalt,GetSpread
lse
    local u1268 = 0
    local u1269 = 0
    local u1270 = false
    local u1271 = 0
    local u1272 = 0
    local u1273 = false
    local u1274 = 0
    local u1275 = 0

    function da.GetEquippedItem() -- Line: 4; upvalues: u67 (ref)
        if u67 then
            return (u67:GetEquippedItem())
        end

        return nil
    end

    function da.GetScopeLevel() -- Line: 4; upvalues: u1272 (ref)
        return u1272
    end

    function da.GetLocalFeetYaw() -- Line: 4; upvalues: u3165 (ref)
        return u3165
    end

    function da.GetIsReloading() -- Line: 4; upvalues: u1267 (ref)
        return u1267
    end

    function da.GetSpreadSalt() -- Line: 4; upvalues: u2775 (ref)
        return u2775
    end

    function da.GetLocalTick() -- Line: 4
        return clientTick
    end

    local u1286 = 0
    local u1287 = 10
    local u1288 = 0
    local u1289 = 0
    local u1290 = 10
    local u1291 = 0
    local u1292 = 0
    local u1293 = 0
    local u1294 = 0
    local u1295 = 0
    local u1296 = 0
    local u1297 = 0
    local u1298 = 0

    local function ao(a1) -- Line: 4; upvalues: u2316 (val), u1296 (ref), u1298 (ref)
        u2316.ApplyDamageTag(a1)

        u1296 = u1296 * a1
        u1298 = u1298 * a1
    end

    local u1301 = false
    local u1302 = false
    local u1
CONTEXT END | PlayerScripts.cf | #2
CONTEXT BEGIN | PlayerScripts.cf | #3 | bytes=72727-74042 | terms=SendWeaponAction
             v1 = u3212[EquippedItem.Id]

                    if EquippedItem.Id == "Knife" then
                        if u17.Butterfly == true then
                            v1 = "ButterflyInspect"
                        elseif u17.Karambit == true then
                            v1 = "KarambitInspect"
                        end
                    end

                    if not v1 then
                        return
                    end

                    u1273 = false
                    u1274 = 0

                    if u68 then
                        u68:PlayAnim(v1, true)
                    end

                    u1934.SendWeaponAction(2, EquippedItem.Id, u1322 or 0, u1310 or 0, u1311 or 0, 0)
                end
            end
        end
    end

    da.TriggerInspect = u2414.TriggerInspect

    function u17.UpdatePeekMarker() -- Line: 4; upvalues: u17 (ref)
        if u17.PeekAssist and u17.PeekAssistActive and u17.PeekAssistOrigin then
            local PeekMarkerPart = u17.PeekMarkerPart
            local v1 = u17.PeekAssistSize or 3.5
            local v2 = u17.PeekAssistTransparency or 0.2
            local PeekAssistColorActive = if not u17.PeekAssistIsRetreating then
                u17.PeekAssistColorInactive or Color3.fromRGB(80, 160, 255)
            else
    
CONTEXT END | PlayerScripts.cf | #3
CONTEXT BEGIN | PlayerScripts.cf | #4 | bytes=178877-180187 | terms=function YI
                        v1 = Characters:FindFirstChild(j.Name)

                        if not v1 or not v1:IsA("Model") then
                            break
                        end

                        if j == LocalPlayer then
                            Ya(a1, v1)
                            return
                        end

                        Yh(v1)

                        return
                    end
                end
            end
        end

        for m, i5 in AppearanceCache:GetChildren() do
            Yp(i5)
        end

        AppearanceCache.ChildAdded:Connect(Yp)

        local u175 = {}

        local function Yi(a1)
            -- Line: 4
            -- upvalues: u2056 (upval), u3189 (upval), u3184 (upval), u175 (val), u3205 (upval), u3176 (upval)
            local v1 = CFrame.new(0, -10000, 0)

            if u2056 and u2056.HideSlot then
                u2056.HideSlot(a1)
            end

            local v2 = u3189[a1]

            if v2 then
                local v3 = u3184[v2]

                if not v3 or not (-5000 < v3.Y) then
                    if -5000 < v2.Position.Y and u175[a1] == nil then
                        u175[a1] = v2.Position
                    end
                elseif u175[a1] == nil then
                    u175[a1] = v
CONTEXT END | PlayerScripts.cf | #4
CONTEXT BEGIN | PlayerScripts.cf | #5 | bytes=317717-319057 | terms=SendWeaponAction,SendWeaponAction
es: u1316 (ref), u1317 (ref), u1318 (ref), u2775 (ref), u2085 (val), u1319 (ref), u1320 (ref)
        -- upvalues: u1400 (ref), u1323 (ref), ReplicatedStorage (val), u1703 (val)
        local PlaySpatial = ft.PlaySpatial
        local PlaySequence = ft.PlaySequence
        local StopDeploy = ft.StopDeploy
        local PlayDeploy = ft.PlayDeploy
        local PlayLocalShoot = ft.PlayLocalShoot
        local u10 = {}

        for i, j in eh.Weapons do
            if 0 < (j.ClipSize or 0) and j.Recoil then
                u10[i] = (table.freeze(u1958.GenerateRecoilTable(j)))
            end
        end

        table.freeze(u10)

        local SendWeaponAction = u1934.SendWeaponAction
        local u28 = nil
        local u29 = nil

        local function hg() -- Line: 4; upvalues: u2414 (upval)
            if u2414.TriggerInspect then
                u2414.TriggerInspect()
            end
        end

        local function hm(a1) -- Line: 4; upvalues: u17 (upval)
            if u17.SyncActiveCombatConfig then
                u17.SyncActiveCombatConfig(a1)
            end
        end

        local function ho(a1) -- Line: 4; upvalues: u3198 (upval), u1647 (upval)
            local v1 = u3198[a1]

            if v1 ~= nil then
                return v1
            end

            v1 = false
            local Parent = a1
CONTEXT END | PlayerScripts.cf | #5
CONTEXT BEGIN | PlayerScripts.cf | #6 | bytes=322168-323483 | terms=SendWeaponAction
moTime
            u1270 = false
            v1 = u1586[a1.Id]

            if v1 and u68 then
                u68:PlayAnim(v1, true)
            end

            StopDeploy()

            v1 = u3134 or Vector3.new(u1286, u1287, u1288)
            local v2 = eh.Get(a1.Id)

            if v2 and v2.Sounds.Reload then
                PlaySequence(
                    v2.Sounds.Reload,
                    v1,
                    0.85,
                    function() -- Line: 4; upvalues: u1267 (upval)
                        return not u1267
                    end,
                    "LOCAL"
                )
            end

            u1934.SendWeaponAction(3, a1.Id, u1322, u1310, u1311, 0)
        end

        local u46 = 0

        local function hP()
            -- Line: 4
            -- upvalues: u1773 (upval), u1271 (upval), u1267 (upval), u1268 (upval), u67 (upval), u1645 (upval)
            -- upvalues: eh (upval), u1430 (upval), u46 (ref), u1272 (upval), u1275 (upval), u1273 (upval)
            -- upvalues: u1274 (upval), u68 (upval), PlaySpatial (val), u3134 (upval), u1286 (upval), u1287 (upval)
            -- upvalues: u1288 (upval), u1302 (upval), u1428 (upval), u1934 (upval), u1322 (upval), u1310 (upval)
            -- upvalues: u1311 (upval)
            local Attribute = u1773 and 
CONTEXT END | PlayerScripts.cf | #6
CONTEXT BEGIN | PlayerScripts.cf | #7 | bytes=324589-325904 | terms=SendWeaponAction
  end

                    u1272 = (u1272 + 1) % 3
                    u1273 = false
                    u1274 = 0

                    if u68 then
                        u68:StopLayer(4)
                    end

                    PlaySpatial("scope", u3134 or Vector3.new(u1286, u1287, u1288), 0.9)

                    if u1272 > 0 and v2 and v2.Inaccuracy then
                        local v3 = u1302 and v2.Inaccuracy.Duck[2]
                            or v2.Inaccuracy.Stand[2]

                        if v3 < u1428 then
                            u1428 = v3
                        end
                    end

                    u1934.SendWeaponAction(4, EquippedItem.Id, u1322, u1310, u1311, u1272)
                end
            end
        end

        local function YR()
            -- Line: 4
            -- upvalues: u1773 (upval), u1271 (upval), u67 (upval), u1958 (upval), u1267 (upval), hW (val)
            local Attribute = u1773 and u1773:GetAttribute("State")

            if Attribute ~= "Preparation" and Attribute ~= "MatchEnded" then
                if os.clock() < u1271 then
                    return
                end

                local EquippedItem = u67:GetEquippedItem()

                if EquippedItem then
                    local v1 = u1958.Weapons[EquippedItem.Id
CONTEXT END | PlayerScripts.cf | #7
CONTEXT BEGIN | PlayerScripts.cf | #8 | bytes=332378-333691 | terms=AdminModifiers
e = at,
            isProtected = ho,
            remoteVisualRigs = u3176,
            remotePrevPositions = u3184,
            remoteAnimControllers = u3179,
            getBacktrackInterp = function(a1) -- Line: 4; upvalues: u2204 (upval), dh (upval)
                return u2204[a1], dh
            end,
            getEquippedItem = function() -- Line: 4; upvalues: u67 (upval)
                if u67 then
                    return (u67:GetEquippedItem())
                end

                return nil
            end,
            worldBulletRaycast = u2486,
            worldBulletRayParams = u2462,
            hvhCombat = u17,
            adminModifiers = u3070,
            clientState = da,
        })

        local PredictDamage = u2061.PredictDamage
        local CalculateHitchance = u2061.CalculateHitchance
        local GetEffectiveMinDmgValue = u2061.GetEffectiveMinDmgValue
        u17.PredictDamage = PredictDamage
        u17.CalculateHitchance = CalculateHitchance

        function u17.GetRagebotTarget(a1, a2, a3, a4, a5, a6, a7, a8) -- Line: 4; upvalues: u2061 (upval)
            return u2061.GetTarget(a1, a2, a3, a4, a5, a6, a7, a8)
        end

        u17.GetEffectiveMinDmg = GetEffectiveMinDmgValue

        local function Ye(a1) -- Line: 4; upvalues: u17 (upval), u2316 (upval),
CONTEXT END | PlayerScripts.cf | #8
CONTEXT BEGIN | PlayerScripts.cf | #9 | bytes=334154-335887 | terms=function YI,SendWeaponAction
   and v5 <= v4
                and not v6
                and DoubleTapRechargeCooldownTicks <= 0 then
                u2316.QueueDTRelease()

                v1.DoubleTapChargedTicks = 0
                v1.DoubleTapIsCharging = false
                v1.DoubleTapRechargeCooldownTicks = u2224.DT_COOLDOWN_TICKS

                if a1 and a1.Id == "Deagle" and v1.ShiftWeaponTimersForDT then
                    v1.ShiftWeaponTimersForDT(v5, true)
                end

                return true
            end

            return false
        end

        u17.TryReleaseDoubleTap = Ye
        local u124 = 0
        local u125 = 0

        local function YI(a1, a2, a3, a4)
            -- Line: 4
            -- upvalues: u1773 (upval), u17 (upval), u67 (upval), u1271 (upval), u1267 (upval), u1268 (upval)
            -- upvalues: u1958 (upval), u3070 (upval), u1430 (upval), u1645 (upval), u1275 (upval), LocalPlayer (upval)
            -- upvalues: u1934 (upval), u1322 (upval), u1310 (upval), u1311 (upval), u68 (upval), u3211 (upval)
            -- upvalues: SendWeaponAction (val), u1286 (upval), u1287 (upval), u1288 (upval), Ye (val), u1266 (upval)
            -- upvalues: u69 (upval), u1887 (upval), eh (upval), PlayDeploy (val), u1273 (upval), u1274 (upval)
            -- upvalues: hW (val), u124 (ref), u125 (ref), u1302 (upval), u2010 (upval), u3189 (upval), u3134 (upval)
            -- upvalues: da (upval), u3176 (upval), u3179 (upval), u3184 (upval), u2061 (upval), u65 (val), u70 (val)
            -- upvalues: u75 (val), u80 (val), u85 (val), u2486 (upval), StopDeploy (val), at (upval), u2109 (upval)
            -- upvalues: ho (val), PlaySpatial (val), u2510 (upval), u1982 (upval), PlayLocalShoot (val), u1
CONTEXT END | PlayerScripts.cf | #9
CONTEXT BEGIN | PlayerScripts.cf | #10 | bytes=345517-346832 | terms=SendWeaponAction
                              if LocalPlayer:GetAttribute("CanPlant") == true then 40 else 39
                                end
                            elseif dispatch < 46 then
                                if dispatch < 42 then
                                    if dispatch < 40 then
                                        dispatch = if LocalPlayer:GetAttribute("InPlantZone") ~= true then
                                            42
                                        else
                                            40
                                    elseif dispatch < 41 then
                                        u1934.SendWeaponAction(5, "C4", u1322, u1310, u1311)

                                        dispatch = if not u68 then 42 else 41
                                    else
                                        u68:PlayAnim("C4Plant", true)

                                        dispatch = 42
                                    end
                                elseif not (dispatch < 44) then
                                    dispatch = if dispatch < 45 then
                                        if v55.Category == "Grenade" then 48 else 45
                                    else
                                        if EquippedItem.Category == "Grenad
CONTEXT END | PlayerScripts.cf | #10
CONTEXT BEGIN | PlayerScripts.cf | #11 | bytes=349819-351134 | terms=SendWeaponAction
              if dispatch < 60 then
                                        v60 = u1311
                                        dispatch = 60
                                    elseif dispatch < 61 then
                                        dispatch = if not u17.UnchokeFakeLag then 62 else 61
                                    else
                                        u17.UnchokeFakeLag()

                                        dispatch = 62
                                    end
                                elseif dispatch < 64 then
                                    if dispatch < 63 then
                                        SendWeaponAction(1, EquippedItem.Id, u1322, v59, v60, 0, 0, nil, nil, u1286, u1287, u1288)
                                        Ye(EquippedItem)

                                        dispatch = if v58 then 108 else 63
                                    else
                                        EquippedSlot = u67:GetEquippedSlot()
                                        dispatch = if not EquippedSlot then 66 else 64
                                    end
                                elseif dispatch < 65 then
                                    dispatch = if not (EquippedSlot > 0) then 66 else 65
                                else
             
CONTEXT END | PlayerScripts.cf | #11
CONTEXT BEGIN | PlayerScripts.cf | #12 | bytes=424759-427142 | terms=GetInaccuracy,GetSpread
en
                            if dispatch < 347 then
                                v10 = 0.003
                                dispatch = 347
                            elseif dispatch < 348 then
                                dispatch = if not (u1428 < v10) then 349 else 348
                            else
                                u1428 = v10
                                dispatch = 349
                            end
                        elseif dispatch < 351 then
                            if dispatch < 350 then
                                Walk = u2958.IsActionDown("Walk")
                                v15 = u1958.GetInaccuracy(u1428, v55, v5, v13, v9, v11, u1302, Walk)
                                dispatch = if not u3070.NoSpread then 351 else 350
                            else
                                v15 = 0
                                v6 = 0
                                dispatch = 352
                            end
                        elseif dispatch < 352 then
                            v6 = v15
                            dispatch = 352
                        else
                            dispatch = if not u3070.NoSpread then 354 else 353
                        end
                    elseif dispatch < 380 then
                        if dispatch < 366 then
                            if dispatch < 359 then
                                if dispatch < 356 then
                                    if dispatch < 354 then
                                        v14 = 0
                                        dispatch = 355
                                    elseif dispatch < 355 then
                                        v14 = u1958.GetSpread(v55, v5, v8, u1302)
                                        dispatch = 355
                                    else
                                        v13 = false
                                        dispatch = if u17.FakeDuck ~= true then 360 else 356
                                    end
                                elseif dispatch < 357 then
                                    v13 = false
                                    dispatch = if u17.FakeDuckActive ~= true then 360 else 357
                                elseif dispatch < 358 then
                                    v13 = u1301
                                    dis
CONTEXT END | PlayerScripts.cf | #12
CONTEXT BEGIN | PlayerScripts.cf | #13 | bytes=448751-450832 | terms=SpreadSeed,UniformRandomStream,CalculateSpreadOffset
        v17 = 1
                            dispatch = 440
                        else
                            v17 = Position_2 + LookVector_3 * v17 - v13
                            Magnitude_4 = v17.Magnitude
                            dispatch = if not (Magnitude_4 > 0.001) then 442 else 441
                        end
                    elseif dispatch < 442 then
                        v11 = v17 / Magnitude_4
                        v44 = math.asin((math.clamp(v11.Y, -1, 1)))
                        v60 = math.atan2(-v11.X, -v11.Z)
                        dispatch = 442
                    else
                        v17 = u1958.SpreadSeed(v7, u2775, v60, v44)
                        v18 = u1958.UniformRandomStream(v17)
                        dispatch = if not u3070.NoSpread then 444 else 443
                    end
                elseif dispatch < 512 then
                    if dispatch < 470 then
                        if dispatch < 456 then
                            if dispatch < 449 then
                                if dispatch < 446 then
                                    if dispatch < 444 then
                                        v19 = 0
                                        v20 = 0
                                        dispatch = 445
                                    elseif dispatch < 445 then
                                        v21, v22 = u1958.CalculateSpreadOffset(v18, v15, v14)
                                        v19 = v21
                                        v20 = v22
                                        dispatch = 445
                                    else
                                        v18 = math.cos(v44)
                                        v17 = math.sin(v44)
                                        v15 = math.cos(v60)
                                        v14 = math.sin(v60)
                                        v21 = Vector3.new(-v14 * v18, v17, -v15 * v18)
                                        v22 = Vector3.new(v15, 0, -v14)
                                       
CONTEXT END | PlayerScripts.cf | #13
CONTEXT BEGIN | PlayerScripts.cf | #14 | bytes=452282-453596 | terms=TraceBulletPath
 dispatch = 452
                                end
                            elseif dispatch < 454 then
                                if dispatch < 453 then
                                    dispatch = if u3070.InfWallbang == true then 454 else 453
                                else
                                    v20 = false
                                    dispatch = 455
                                end
                            elseif dispatch < 455 then
                                v20 = true
                                dispatch = 455
                            else
                                v19 = u2085.TraceBulletPath(v13, Unit_3, v9, v55.Damage or 0, v55.RangeModifier or 1, v55.PenetrationPower or 0, u2462, v20)
                                dispatch = if not v20 then 457 else 456
                            end
                        elseif dispatch < 463 then
                            if dispatch < 459 then
                                if dispatch < 457 then
                                    maxReach = v9
                                    dispatch = 458
                                elseif dispatch < 458 then
                                    maxReach = v19.maxReach
                                    dispatch = 458
                    
CONTEXT END | PlayerScripts.cf | #14
CONTEXT BEGIN | PlayerScripts.cf | #15 | bytes=476676-477993 | terms=ExecutePrimaryFire
   else
                            if u3070.InfAmmo then 565 else 562
                    end
                elseif not (dispatch < 564) then
                    if not (dispatch < 565) then
                        return true
                    end

                    task.defer(YR)

                    dispatch = 565
                else
                    dispatch = if dispatch < 563 then
                        if not ((EquippedItem.Ammo or 0) <= 0) then 565 else 563
                    else
                        if not (0 < (EquippedItem.Reserve or 0)) then 565 else 564
                end
            end
        end

        u17.ExecutePrimaryFire = YI

        u60.InputBegan:Connect(function(a1, a2)
            -- Line: 4
            -- upvalues: u60 (val), u1400 (upval), da (upval), u1345 (upval), u1344 (upval), LocalPlayer (upval)
            -- upvalues: u64 (upval), u3132 (upval), u2958 (upval), u63 (upval), u17 (upval), u1323 (upval)
            -- upvalues: KeyToSlot (val), Yh (val), hP (val), YI (val), YR (val), u2414 (upval), u67 (upval)
            -- upvalues: u1934 (upval), u1322 (upval), u1310 (upval), u1311 (upval), u68 (upval), u1773 (upval)
            -- upvalues: u1286 (upval), u1287 (upval), u1288 (upval), ReplicatedStorage (upval), u28 (ref), u29 (ref)
            
CONTEXT END | PlayerScripts.cf | #15
CONTEXT BEGIN | PlayerScripts.cf | #16 | bytes=564743-566667 | terms=GetInaccuracy,GetSpread
   dispatch = 208
                    else
                        dispatch = if not u3070.NoSpread then 210 else 209
                    end
                elseif dispatch < 282 then
                    if dispatch < 245 then
                        if dispatch < 227 then
                            if dispatch < 218 then
                                if dispatch < 213 then
                                    if dispatch < 211 then
                                        v10 = if dispatch < 210 then
                                            0
                                        else
                                            u1958.GetInaccuracy(v9, v24, v57, v4, v60, v3, u1302, v61)
                                        dispatch = 211
                                    elseif dispatch < 212 then
                                        dispatch = if not u3070.NoSpread then 213 else 212
                                    else
                                        v60 = 0
                                        dispatch = 214
                                    end
                                elseif dispatch < 215 then
                                    if dispatch < 214 then
                                        v60 = u1958.GetSpread(v24, v57, v8, u1302)
                                        dispatch = 214
                                    else
                                        v8 = false
                                        dispatch = if u17.FakeDuck ~= true then 219 else 215
                                    end
                                elseif dispatch < 216 then
                                    v8 = false
                                    dispatch = if u17.FakeDuckActive ~= true then 219 else 216
                                elseif dispatch < 217 then
                                    v8 = u1301
                                    dispa
CONTEXT END | PlayerScripts.cf | #16
CONTEXT BEGIN | PlayerScripts.cf | #17 | bytes=578643-580744 | terms=GetInaccuracy,GetSpread
     YI(v29, v28, v23, v26)

                            dispatch = 293
                        end
                    elseif dispatch < 279 then
                        dispatch = if dispatch < 278 then
                            if not u17.AutoStop then 291 else 278
                        else
                            if not v25 then 291 else 279
                    elseif dispatch < 280 then
                        dispatch = if not u3070.NoSpread then 281 else 280
                    else
                        v27 = if dispatch < 281 then
                            0
                        else
                            u1958.GetInaccuracy(v9, v24, v57, 0, 0, v3, u1302, v61)
                        dispatch = 282
                    end
                elseif dispatch < 318 then
                    if dispatch < 300 then
                        if dispatch < 291 then
                            if dispatch < 286 then
                                if dispatch < 284 then
                                    if dispatch < 283 then
                                        dispatch = if not u3070.NoSpread then 284 else 283
                                    else
                                        v33 = 0
                                        dispatch = 285
                                    end
                                elseif dispatch < 285 then
                                    v33 = u1958.GetSpread(v24, v57, true, u1302)
                                    dispatch = 285
                                else
                                    v34 = CalculateHitchance
                                    Hitchance_2 = u17.Hitchance
                                    dispatch = if v31 == true then 287 else 286
                                end
                            elseif dispatch < 288 then
                                v53 = not (dispatch < 287)
                                dispatch = 288
                            elseif dispatch < 289 then
                                v34 = v34(v16, v8, v29, v28, v27, v33, v12, v17, 
CONTEXT END | PlayerScripts.cf | #17
CONTEXT BEGIN | PlayerScripts.cf | #18 | bytes=587544-589345 | terms=GetInaccuracy,GetSpread
5 then
                            YM(EquippedItem.Id, v24, v59)

                            dispatch = 325
                        else
                            dispatch = if dispatch < 326 then
                                if not v26 then 354 else 326
                            else
                                if not u3070.NoSpread then 328 else 327
                        end
                    elseif dispatch < 331 then
                        if dispatch < 329 then
                            v15 = if dispatch < 328 then
                                0
                            else
                                u1958.GetInaccuracy(v9, v24, v57, 0, 0, v3, u1302, v61)
                            dispatch = 329
                        elseif dispatch < 330 then
                            dispatch = if not u3070.NoSpread then 331 else 330
                        else
                            v10 = 0
                            dispatch = 332
                        end
                    elseif dispatch < 333 then
                        if dispatch < 332 then
                            v10 = u1958.GetSpread(v24, v57, true, u1302)
                            dispatch = 332
                        else
                            v7 = u2486(Vector3.new(u1286, u1287 + 1, u1288), (Vector3.new(v23 * v21, 0, v22 * v21)))
                            dispatch = if not v7 then 335 else 333
                        end
                    elseif dispatch < 334 then
                        dispatch = if not (v7.Distance < v21) then 335 else 334
                    else
                        v35 = if dispatch < 335 then math.max(0, v7.Distance - 0.25) else v21
                        dispatch = 336
                    end
                elseif dispatch <
CONTEXT END | PlayerScripts.cf | #18
CONTEXT BEGIN | PlayerScripts.cf | #19 | bytes=611516-617346 | terms=ExecutePrimaryFire,GetInaccuracy,GetSpread,ExecutePrimaryFire,ExecutePrimaryFire,ExecutePrimaryFire,ExecutePrimaryFire,GetInaccuracy,GetSpread,ExecutePrimaryFire,ExecutePrimaryFire
 u67 and u67:GetEquippedItem()

            if EquippedItem and EquippedItem.Id == "Deagle" then
                local GetEffectiveMinDmg, GetRagebotTarget, Unit, X, Y, Z, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10,
                    v11, v12, v13, v14, v15, v16, v17
                local v18 = EquippedItem.Ammo or 0
                local v19 = u3070 and u3070.InfAmmo == true
                local v20 = os.clock()

                if v18 > 0 then
                    if not u1267 and u1271 <= v20 then
                        v14 = u1958.Weapons[EquippedItem.Id]
                        v15 = false

                        if u17.Ragebot and u17.ExecutePrimaryFire and v14 then
                            GetRagebotTarget = u17.GetRagebotTarget
                            GetEffectiveMinDmg = u17.GetEffectiveMinDmg
                            v17 = GetEffectiveMinDmg and GetEffectiveMinDmg() or u17.MinDmgValue or 0
                            v16 = u2316.GetVel()
                            X = v16.X
                            Y = v16.Y
                            Z = v16.Z
                            v3 = u2316.IsOnGround()
                            v4 = math.sqrt(X * X + Z * Z)
                            v2 = (if not v14.Speed then
                                15.962
                            else
                                v14.Speed[1] or v14.Speed[1] or 15.962)
                                * 0.34
                            v1 = v3 and v4 <= math.max(1.8, v2)
                            v2 = u2958.IsActionDown("Walk")
                            v5 = if not u3070.NoSpread then
                                u1958.GetInaccuracy(u1428, v14, 1, v4, Y, v3, u1302, v2)
                            else
                                0
                            v4 = if not u3070.NoSpread then
                                u1958.GetSpread(v14, 1, v1, u1302)
                            else
                                0
                            v2 = u1958.GetBulletMuzzleOrigin(Vector3.new(u1286, u1287, u1288), if not a1 then u1303 else 0)

                            if GetRagebotTarget then
                                v6, v7, v8, v9, v10, v11, v12, v13 = GetRagebotTarget(v2, 350, v14, v17, v5, v4)

                                if v6 and v7 and v8 and v9 and v10 and v11 and v12 and v13 then
                                    Unit = (v6 - v2).Unit
                                    u17.ExecutePrimaryFire(math.clamp(math.asin((math.clamp(Unit.Y, -1, 1))), -1.55, 1.55), (math.atan2(-Unit.X, -Unit.Z)))

                                    v15 = true
                                end
                            end
                        end

                        if not v15
                            and u17.ExecutePrimaryFire
                            and u2958.IsActionDown("PrimaryAttack") then
                            u17.ExecutePrimaryFire(u1311, u1310)
                        end
                    end
                elseif v19 and not u1267 and u1271 <= v20 then
                    v14 = u1958.Weapons[EquippedItem.Id]
                    v15 = false

                    if u17.Ragebot and u17.ExecutePrimaryFire and v14 then
                        GetRagebotTarget = u17.GetRagebotTarget
                        GetEffectiveMinDmg = u17.GetEffectiveMinDmg
                        v17 = GetEffectiveMinDmg and GetEffectiveMinDmg() or u17.MinDmgValue or 0
                        v16 = u2316.GetVel()
                        X = v16.X
                        Y = v16.Y
                        Z = v16.Z
                        v3 = u2316.IsOnGround()
                        v4 = math.sqrt(X * X + Z * Z)
                        v2 = (if not v14.Speed then
                            15.962
                        else
                            v14.Speed[1] or v14.Speed[1] or 15.962)
                            * 0.34
                        v1 = v3 and v4 <= math.max(1.8, v2)
                        v2 = u2958.IsActionDown("Walk")
                        v5 = if not u3070.NoSpread then
                            u1958.GetInaccuracy(u1428, v14, 1, v4, Y, v3, u1302, v2)
                        else
                            0
                        v4 = if not u3070.NoSpread then
                            u1958.GetSpread(v14, 1, v1, u1302)
                        else
                            0
                        v2 = u1958.GetBulletMuzzleOrigin(Vector3.new(u1286, u1287, u1288), if not a1 then u1303 else 0)

                        if GetRagebotTarget then
                            v6, v7, v8, v9, v10, v11, v12, v13 = GetRagebotTarget(v2, 350, v14, v17, v5, v4)

                            if v6 and v7 and v8 and v9 and v10 and v11 and v12 and v13 then
                                Unit = (v6 - v2).Unit
                                u17.ExecutePrimaryFire(math.clamp(math.asin((math.clamp(Unit.Y, -1, 1))), -1.55, 1.55), (math.atan2(-Unit.X, -Unit.Z)))

                                v15 = true
                            end
                        end
                    end

                    if not v15 and u17.ExecutePrimaryFire and u2958.IsActionDown("PrimaryAttack") then
                        u17.ExecutePrimaryFire(u1311, u1310)
                    end
                end
            end
        end
    end)()

    ;(function()
        -- Line: 4
        -- upvalues: u1748 (val), ft (val), u1451 (val), u2316 (val), LocalPlayer (val), u1703 (val), u63 (ref)
        -- upvalues: u64 (ref), u3132 (ref), da (val), u1296 (ref), u1297 (ref), u1298 (ref), u1323 (ref), u1273 (ref)
        -- upvalues: u1272 (ref), u1274 (ref), u1267 (ref), u17 (ref), u1675 (val), u1793 (ref), u2958 (val)
        -- upvalues: u2980 (ref), u1301 (ref), u1305 (ref), u1310 (ref), u1311 (ref
CONTEXT END | PlayerScripts.cf | #19
CONTEXT BEGIN | PlayerScripts.cf | #20 | bytes=865132-866441 | terms=IsNoSpread
 = true

                if LocalPlayer:GetAttribute("IsDead") ~= true then
                    v1 = (LocalPlayer:GetAttribute("Health") or 0) <= 0
                end

                local v2 = Attribute == "Spectator"
                local v3 = u64

                if not v3 then
                    if u3132 == nil then
                        v3 = v1 or v2
                    else
                        v3 = true

                        if da.IsDead[u3132] ~= true then
                            v3 = v1 or v2
                        end
                    end
                end

                return v3
            end,
            IsNoSpread = function() -- Line: 4; upvalues: u3070 (upval)
                return u3070 and u3070.NoSpread == true
            end,
            GetHvHCombat = function() -- Line: 4; upvalues: u17 (upval)
                return u17
            end,
        })
    end)()

    ;(function()
        -- Line: 4
        -- upvalues: u1748 (val), u1310 (ref), u1311 (ref), u17 (ref), u2414 (val), LocalPlayer (val), u64 (ref)
        -- upvalues: u3132 (ref), da (val), u63 (ref), u67 (ref), u1272 (ref), u1273 (ref), u1274 (ref), u2610 (ref)
        -- upvalues: u2658 (ref), u1323 (ref), u1934 (val), u1322 (ref)
        (require((u1748:WaitForChild("ew")))).Init
CONTEXT END | PlayerScripts.cf | #20

============================================================
TARGET | ReplicatedStorage.SharedEngine.fh
============================================================
INSTANCE | class=ModuleScript | path=ReplicatedStorage.SharedEngine.fh
DECOMPILE INSTANCE OK | chars=15262
SOURCE CONTEXTS | ReplicatedStorage.SharedEngine.fh | matches=16 | merged=5
CONTEXT BEGIN | ReplicatedStorage.SharedEngine.fh | #1 | bytes=1054-3629 | terms=SpreadSeed,IsTrusted,UniformRandomStream,IsTrusted
ationModifier = 0.95, MaxThickness = 5, Solid = true},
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
   
CONTEXT END | ReplicatedStorage.SharedEngine.fh | #1
CONTEXT BEGIN | ReplicatedStorage.SharedEngine.fh | #2 | bytes=4765-6548 | terms=GetSpread,CalculateSpreadOffset,IsTrusted
, u62 (upval), u26 (val)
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

CONTEXT END | ReplicatedStorage.SharedEngine.fh | #2
CONTEXT BEGIN | ReplicatedStorage.SharedEngine.fh | #3 | bytes=9072-10384 | terms=GetInaccuracy
= v6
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

        v2 = Inaccuracy.Move[a3] or Ina
CONTEXT END | ReplicatedStorage.SharedEngine.fh | #3
CONTEXT BEGIN | ReplicatedStorage.SharedEngine.fh | #4 | bytes=10854-12172 | terms=UniformRandomStream
se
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
            v6 = v9 + (v8(-v1
CONTEXT END | ReplicatedStorage.SharedEngine.fh | #4
CONTEXT BEGIN | ReplicatedStorage.SharedEngine.fh | #5 | bytes=14195-15262 | terms=IsTrusted,SEC_VIOLATION,WeaponMath,SEC_VIOLATION,WeaponMath,immutable,WeaponMath
n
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
CONTEXT END | ReplicatedStorage.SharedEngine.fh | #5

[PB NOSPREAD V105] END
