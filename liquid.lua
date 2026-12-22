[PB NOSPREAD V104] BEGIN
GC entries: 79384
Unique functions scanned: 12256
Selected source closures: 12
Main fire closure matches: 1
Read-only mode: true

============================================================
[1] SELECTED FUNCTION INVENTORY
============================================================
SELECTED #1 | roles=EXECUTE_PRIMARY_FIRE_WRAPPER | name=ExecutePrimaryFire | source=Players.ink_lov2.PlayerScripts.cf | line=4 | params=2 | nups=?
  constants: ExecutePrimaryFire
SELECTED #2 | roles=NOSPREAD_STATE_FUNCTION | name=IsNoSpread | source=Players.ink_lov2.PlayerScripts.cf | line=4 | params=0 | nups=?
  constants: NoSpread
SELECTED #3 | roles=NOSPREAD_SPREAD_GATE_HELPER | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | params=0 | nups=?
  constants: Team | GetAttribute | IsDead | 0 | Health | Spectator | DoubleTapIsCharging | RagebotWantsAutoStop | CurrentRagebotTargetSlot | GetEquippedItem | Id | Knife | Zeus | Knifebot | InfAmmo | Ammo | os | clock | RapidFire | 0.04 | 0.4 | 5.5 | 3.3 | 4.7 | Vector3 | new | 1 | 1.5 | Parent | 100 | Position | Dot | CFrame | ToOrientation | Yaw | Pitch | GetResolvedEnemyYaw | Twist | GetResolvedEnemyPitch | EvaluateWorldTransforms | Torso | FindFirstChild | X | 3 | Y | Z | Angles | LookVector | Unit | Magnitude | TestKnifeHit | 0.2 | 0.45 | math | clamp | asin | -1.55 | 1.55 | atan2 | SilentAim | FakeDuck | FakeDuckActive | IsActionDown | Jump | SyncActiveCombatConfig | Ragebot | Weapons | Type | Grenade | Category | Melee | ClipSize | 10 | HasScope | AutoScope | GetEffectiveVelocity | sqrt | Walk | 0.25 | FireRate | 0.1 | AutoStopOptions | 300 | 0.035 | 0.075 | AutoStop | Early | 0.02 | 0.34 | Speed | 15.962 | 1.8 | max | Inaccuracy | Duck | 0.002 | Stand | 0.003 | NoSpread | GetInaccuracy | GetSpread | GetBulletMuzzleOrigin | Deagle | GetTarget | target | col | slot | partName | partIndex | resolvedYaw | damage | hitchance | isSafepoint | isWallbang | LastRageTarget | Hitchance | FullStop | IfAir | LastRagebotSlotId | 520 | 0.15 | 0.65 | MoveBetweenShoots | 0.8 | Distance | 0.5 | 0.05 | 0.12
SELECTED #4 | roles=MAIN_FIRE_CLOSURE_YI | name=YI | source=Players.ink_lov2.PlayerScripts.cf | line=4 | params=4 | nups=?
  constants: State | GetAttribute | Preparation | MatchEnded | DoubleTapIsCharging | GetEquippedItem | Id | SyncActiveCombatConfig | os | clock | Weapons | Category | Grenade | HE | Molotov | 0.25 | FireRate | RapidFire | 0.1 | C4 | CanPlant | InPlantZone | SendWeaponAction | C4Plant | PlayAnim | GrenadeThrow | InfAmmo | StopLayer | UnchokeFakeLag | GetEquippedSlot | GetItem | SetItem | 0 | table | remove | 4 | 6 | 3 | Knife | Zeus | EquipSlot | Hold | Equip | DeployTime | 0.65 | 0.45 | math | max | task | delay | 0.18 | 0.38 | ClipSize | Ammo | Reserve | 1 | Slot | NotifySlotChanged | PeekAssist | PeekAssistActive | PeekAssistOrigin | PeekAssistRetreatMode | On shot | PeekAssistIsRetreating | UpdatePeekMarker | 2 | Butterfly | ButterflyAttack2 | ButterflyAttack | Karambit | KarambitAttack2 | KarambitAttack | KnifeAttack2 | KnifeAttack | 3.3 | 4.7 | Vector3 | new | cos | sin | HITBOX_UPPER_TORSO | 6.5 | Parent | IsDead | Health | Position | Dot | CFrame | ToOrientation | Yaw | Pitch | GetResolvedEnemyYaw | Twist | GetResolvedEnemyPitch | EvaluateWorldTransforms | X | Y | Z | Angles | TestKnifeHit | 5.5 | LookVector | Unit | Magnitude | FriendlyFire | PredictMeleeHit | 65536 | Swing | 0.8 | Instance | stabwall | 0.9 | CreateKnifeCut | Normal | Material | BasePart | IsA | Color | zeusshoot | FakeDuck | FakeDuckActive | IsActionDown | Jump | GetBulletMuzzleOrigin | 13 | 100 | 0.01 | 0.4 | 0.2 | CreateTaserZap | defer | Sounds | Shoot | Type | Melee | GetEffectiveVelocity | sqrt | 0.34 | Speed | 15.962 | 1.8 | Inaccuracy | Duck | 0.002 | Stand | 0.003 | Walk | GetInaccuracy | NoSpread | GetSpread | Deagle | Ragebot | LastRageTarget | 0.016 | target | slot | partName | partIndex | resolvedYaw | damage | hitchance | GetTarget | _ | LastRagebotSlotId | CurrentRagebotTargetSlot | clamp | asin | -1.55 | 1.55 | atan2 | SilentAim | Name | FindFirstChild | GetNextShotId | id | tick | player | hitbox | hitbox_id | resolved_yaw | resolved_yaw_offset | eye_yaw | point | Head | deg | 3.141592653589793 | 6.283185307179586 | TestBulletHit | 0.001 | SpreadSeed | UniformRandomStream | CalculateSpreadOffset | FireAimbotEvent | origin | direction | teleported | high_priority | aim_fire | InfWallbang | TraceBulletPath | Damage | RangeModifier | PenetrationPower | maxReach | EvaluateAndPredictGunShot | 5 | walls | entryPos | 0.3 | CreateBulletHole | exitPos | 0.5 | 1.5 | 0.15 | CreateTracer | ServerVisualizers | ShowClientShot | ShouldUnscopeAfterShot | Fire | Recoil | 64 | floor | 8 | buffer | readf32 | Angle | KickBack | NoRecoil | PendingShotYaw | PendingShotPitch | PendingShot | rageShotData | Backtrack | RemoteRenderTick | 255 | RemoteRenderAlpha | round | ServerSimTimeOffset | 0.0234375 | AdaptiveInterpDelay | RecentShots | 512 | inacc | AutoReload
SELECTED #5 | roles=SHOT_PACKET_PATH_ExecuteRemoteAttack | name=ExecuteRemoteAttack | source=Players.ink_lov2.PlayerScripts.cf | line=4 | params=6 | nups=?
  constants: os | clock | 0 | Scout | AWP | 0.5 | G3SG1 | 0.2 | Knife | Zeus | 0.07 | actionType | 1 | weaponId | timestamp | shotYaw | shotPitch | shotOrigin | SetFrozen | ResolveWeaponPrefix | Attack | PlayAnim | task | delay | 0.04 | Get | Sounds | Shoot | GetLatest | yaw | Yaw | Pitch | Position | math | cos | sin | Vector3 | new | Twist | SetAimAngles | 13 | CreateTaserZap | 0.4 | 500 | CreateTracer | Instance | BasePart | IsA | Color | CreateBulletHole | Normal | Material | BodyYawOptions | BodyYaw | AntiBruteforce | 2.2 | 3.8 | X | Y | Z | 90000 | TriggerAntiBruteforce
SELECTED #6 | roles=NOSPREAD_SPREAD_GATE_HELPER | name=n | source=Players.ink_lov2.PlayerScripts.cf | line=4 | params=1 | nups=?
  constants: GetEquippedItem | Id | Deagle | 0 | Ammo | InfAmmo | os | clock | Weapons | Ragebot | ExecutePrimaryFire | GetRagebotTarget | GetEffectiveMinDmg | MinDmgValue | GetVel | X | Y | Z | IsOnGround | math | sqrt | 0.34 | Speed | 15.962 | 1.8 | max | IsActionDown | Walk | NoSpread | GetInaccuracy | GetSpread | GetBulletMuzzleOrigin | Vector3 | new | Unit | clamp | asin | -1.55 | 1.55 | atan2 | PrimaryAttack
SELECTED #7 | roles=WEAPONMATH_SpreadSeed | name=SpreadSeed | source=ReplicatedStorage.SharedEngine.fh | line=4 | params=4 | nups=?
  constants: IsTrusted | math | random | 65536 | 0 | 16 | 4294967296 | 13 | 6.283185307179586 | 65535 | 10430.219195527361 | round | -1.5707963267948966 | 1.5707963267948966 | 20860.120081168538 | 32768 | 1 | 255 | bit32 | band
SELECTED #8 | roles=WEAPONMATH_GetSpread | name=GetSpread | source=ReplicatedStorage.SharedEngine.fh | line=4 | params=4 | nups=?
  constants: Spread | 0.001 | 0.55 | 0.75 | 0.85
SELECTED #9 | roles=WEAPONMATH_UniformRandomStream | name=UniformRandomStream | source=ReplicatedStorage.SharedEngine.fh | line=4 | params=1 | nups=?
  constants: IsTrusted | 0 | table | create | 0.99999988 | buffer | writef32 | readf32
SELECTED #10 | roles=WEAPONMATH_CalculateSpreadOffset | name=CalculateSpreadOffset | source=ReplicatedStorage.SharedEngine.fh | line=4 | params=3 | nups=?
  constants: IsTrusted | 999999 | 6.283185307179586 | math | cos | sin
SELECTED #11 | roles=WEAPONMATH_GetInaccuracy | name=GetInaccuracy | source=ReplicatedStorage.SharedEngine.fh | line=4 | params=8 | nups=?
  constants: Inaccuracy | Speed | 15.962 | 0.34 | 4 | 0.2 | 0.52 | 6 | 0.5 | 0.95 | 0.1 | 0.25 | Move | JumpInitial | math | abs | sqrt | 3.4335209697917968 | 1.1445069899305989 | min | Duck | 0.0015 | Stand | 0.003 | 1.1 | 1.25
SELECTED #12 | roles=SHOT_PACKET_PATH_SendWeaponAction | name=SendWeaponAction | source=ReplicatedStorage.SharedEngine.df | line=4 | params=15 | nups=?
  constants: typeof | number | string | GetEnumById | WriteClientWeaponAction

============================================================
[2] DECOMPILED TARGET SOURCES
============================================================
DECOMPILE FAILED | ExecutePrimaryFire | invalid argument #1 to 'decompile' (userdata expected, got function)
DECOMPILE FAILED | IsNoSpread | invalid argument #1 to 'decompile' (userdata expected, got function)
DECOMPILE FAILED |  | invalid argument #1 to 'decompile' (userdata expected, got function)
DECOMPILE FAILED | YI | invalid argument #1 to 'decompile' (userdata expected, got function)
DECOMPILE FAILED | ExecuteRemoteAttack | invalid argument #1 to 'decompile' (userdata expected, got function)
DECOMPILE FAILED | n | invalid argument #1 to 'decompile' (userdata expected, got function)
DECOMPILE FAILED | SpreadSeed | invalid argument #1 to 'decompile' (userdata expected, got function)
DECOMPILE FAILED | GetSpread | invalid argument #1 to 'decompile' (userdata expected, got function)
DECOMPILE FAILED | UniformRandomStream | invalid argument #1 to 'decompile' (userdata expected, got function)
DECOMPILE FAILED | CalculateSpreadOffset | invalid argument #1 to 'decompile' (userdata expected, got function)
DECOMPILE FAILED | GetInaccuracy | invalid argument #1 to 'decompile' (userdata expected, got function)
DECOMPILE FAILED | SendWeaponAction | invalid argument #1 to 'decompile' (userdata expected, got function)

============================================================
[3] MAIN FIRE CLOSURE DIRECT UPVALUES
============================================================
Main fire upvalue count: 84
ROOT UPVALUE | key=1 | type=userdata
ROOT UPVALUE | key=2 | type=table
MATCHED UPVALUE FUNCTION | upvalue[2][ExecutePrimaryFire] | name=YI | source=Players.ink_lov2.PlayerScripts.cf | line=4
MATCHED UPVALUE FUNCTION | upvalue[2][FakeDuckKeybind][Section][Tab][Window][Library][OnWeaponConfigsUpdated] | name= | source=ReplicatedStorage.SharedEngine.em.cw | line=4
MATCHED UPVALUE TABLE | upvalue[2][FakeDuckKeybind][Section][Tab][Window][Library][DefaultWeaponConfigs] | entries=table
MATCHED UPVALUE TABLE | upvalue[2][FakeDuckKeybind][Section][Tab][Window][Library][WeaponConfigs] | entries=table
MATCHED UPVALUE FUNCTION | upvalue[2][ShiftWeaponTimersForDT] | name=ShiftWeaponTimersForDT | source=Players.ink_lov2.PlayerScripts.cf | line=4
NESTED FUNCTION | upvalue[2][ShiftWeaponTimersForDT] | name=ShiftWeaponTimersForDT | source=Players.ink_lov2.PlayerScripts.cf
MATCHED UPVALUE FUNCTION | upvalue[2][RageEngine][GetNextShotId] | name=GetNextShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
NESTED FUNCTION | upvalue[2][RageEngine][GetNextShotId] | name=GetNextShotId | source=ReplicatedStorage.SharedEngine.bb.fr
MATCHED UPVALUE FUNCTION | upvalue[2][RageEngine][GetLastShotData] | name=GetLastShotData | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
NESTED FUNCTION | upvalue[2][RageEngine][GetLastShotData] | name=GetLastShotData | source=ReplicatedStorage.SharedEngine.bb.fr
MATCHED UPVALUE FUNCTION | upvalue[2][RageEngine][FireAimbotEvent] | name=FireAimbotEvent | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
NESTED FUNCTION | upvalue[2][RageEngine][FireAimbotEvent] | name=FireAimbotEvent | source=ReplicatedStorage.SharedEngine.bb.fr
MATCHED UPVALUE FUNCTION | upvalue[2][RageEngine][GetLastShotId] | name=GetLastShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
NESTED FUNCTION | upvalue[2][RageEngine][GetLastShotId] | name=GetLastShotId | source=ReplicatedStorage.SharedEngine.bb.fr
MATCHED UPVALUE TABLE | upvalue[2][AdminModifiers] | entries=table
MATCHED UPVALUE VALUE | upvalue[2][AdminModifiers][NoSpread] | type=boolean | value=false
MATCHED UPVALUE VALUE | upvalue[2][AdminModifiers][FriendlyFire] | type=boolean | value=false
MATCHED UPVALUE VALUE | upvalue[2][AdminModifiers][RapidFire] | type=boolean | value=false
MATCHED UPVALUE VALUE | upvalue[2][BodyYawOptions][RandomizeJitter] | type=boolean | value=false
MATCHED UPVALUE VALUE | upvalue[2][AntiAimEngine][State][YawModCachedRandom] | type=number | value=0
MATCHED UPVALUE VALUE | upvalue[2][AntiAimEngine][Config][BodyYawOptions][RandomizeJitter] | type=boolean | value=false
MATCHED UPVALUE FUNCTION | upvalue[2][GetBacktrackSnapshot] | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4
MATCHED UPVALUE VALUE | upvalue[2][PendingShot] | type=boolean | value=false
UPVALUE TREE NODES | key=2 | nodes=328
ROOT UPVALUE | key=3 | type=table
UPVALUE TREE NODES | key=3 | nodes=6
ROOT UPVALUE | key=4 | type=number
ROOT UPVALUE | key=5 | type=boolean
ROOT UPVALUE | key=6 | type=number
ROOT UPVALUE | key=7 | type=table
UPVALUE TREE NODES | key=7 | nodes=1
NESTED METATABLE FUNCTION | upvalue[7] | key=__tostring | name=__tostring | source=ReplicatedStorage.SharedEngine.fh
NESTED METATABLE FUNCTION | upvalue[7] | key=__index | name=__index | source=ReplicatedStorage.SharedEngine.fh
NESTED METATABLE FUNCTION | upvalue[7] | key=__newindex | name=__newindex | source=ReplicatedStorage.SharedEngine.fh
ROOT UPVALUE | key=8 | type=table
UPVALUE TREE NODES | key=8 | nodes=0
ROOT UPVALUE | key=9 | type=number
ROOT UPVALUE | key=10 | type=function | name= | source=Players.ink_lov2.PlayerScripts.cf
ROOT UPVALUE | key=11 | type=number
ROOT UPVALUE | key=12 | type=userdata
ROOT UPVALUE | key=13 | type=table
UPVALUE TREE NODES | key=13 | nodes=1
NESTED METATABLE FUNCTION | upvalue[13] | key=__tostring | name=__tostring | source=ReplicatedStorage.SharedEngine.df
NESTED METATABLE FUNCTION | upvalue[13] | key=__index | name=__index | source=ReplicatedStorage.SharedEngine.df
NESTED METATABLE FUNCTION | upvalue[13] | key=__newindex | name=__newindex | source=ReplicatedStorage.SharedEngine.df
ROOT UPVALUE | key=14 | type=number
ROOT UPVALUE | key=15 | type=number
ROOT UPVALUE | key=16 | type=number
ROOT UPVALUE | key=17 | type=table
MATCHED UPVALUE FUNCTION | upvalue[17][SetWeaponPartPose] | name=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
NESTED FUNCTION | upvalue[17][SetWeaponPartPose] | name=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed
MATCHED UPVALUE FUNCTION | upvalue[17][GetWeaponMotor] | name=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
NESTED FUNCTION | upvalue[17][GetWeaponMotor] | name=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed
MATCHED UPVALUE FUNCTION | upvalue[17][AttachWeaponMotors] | name=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
NESTED FUNCTION | upvalue[17][AttachWeaponMotors] | name=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed
UPVALUE TREE NODES | key=17 | nodes=44
ROOT UPVALUE | key=18 | type=table
UPVALUE TREE NODES | key=18 | nodes=1
ROOT UPVALUE | key=19 | type=function | name=SendWeaponAction | source=ReplicatedStorage.SharedEngine.df
ROOT UPVALUE | key=20 | type=number
ROOT UPVALUE | key=21 | type=number
ROOT UPVALUE | key=22 | type=number
ROOT UPVALUE | key=23 | type=function | name=Ye | source=Players.ink_lov2.PlayerScripts.cf
ROOT UPVALUE | key=24 | type=table
UPVALUE TREE NODES | key=24 | nodes=1
ROOT UPVALUE | key=26 | type=function | name= | source=Players.ink_lov2.PlayerScripts.cf
ROOT UPVALUE | key=27 | type=table
MATCHED UPVALUE VALUE | upvalue[27][WEAPON_HE] | type=number | value=4
MATCHED UPVALUE VALUE | upvalue[27][WEAPON_C4] | type=number | value=7
MATCHED UPVALUE VALUE | upvalue[27][WEAPON_R8] | type=number | value=11
MATCHED UPVALUE VALUE | upvalue[27][WEAPON_TEC9] | type=number | value=9
MATCHED UPVALUE VALUE | upvalue[27][WEAPON_KNIFE] | type=number | value=1
MATCHED UPVALUE VALUE | upvalue[27][WEAPON_G3SG1] | type=number | value=8
MATCHED UPVALUE VALUE | upvalue[27][WEAPON_ZEUS] | type=number | value=6
MATCHED UPVALUE VALUE | upvalue[27][WEAPON_DEAGLE] | type=number | value=2
MATCHED UPVALUE VALUE | upvalue[27][WEAPON_AWP] | type=number | value=10
MATCHED UPVALUE VALUE | upvalue[27][WEAPON_NONE] | type=number | value=0
MATCHED UPVALUE VALUE | upvalue[27][WEAPON_MOLOTOV] | type=number | value=5
MATCHED UPVALUE FUNCTION | upvalue[27][ShouldUnscopeAfterShot] | name=ShouldUnscopeAfterShot | source=ReplicatedStorage.SharedEngine.eh | line=4
NESTED FUNCTION | upvalue[27][ShouldUnscopeAfterShot] | name=ShouldUnscopeAfterShot | source=ReplicatedStorage.SharedEngine.eh
MATCHED UPVALUE VALUE | upvalue[27][WEAPON_SCOUT] | type=number | value=3
MATCHED UPVALUE TABLE | upvalue[27][Weapons] | entries=table
MATCHED UPVALUE VALUE | upvalue[27][Weapons][Deagle][FireRate] | type=number | value=0.25
MATCHED UPVALUE TABLE | upvalue[27][Weapons][Deagle][Inaccuracy] | entries=table
MATCHED UPVALUE TABLE | upvalue[27][Weapons][Deagle][Inaccuracy][Fire] | entries=table
MATCHED UPVALUE TABLE | upvalue[27][Weapons][Deagle][Spread] | entries=table
MATCHED UPVALUE VALUE | upvalue[27][Weapons][Deagle][Recoil][Seed] | type=number | value=1454
MATCHED UPVALUE VALUE | upvalue[27][Weapons][Deagle][Recovery][TransitionEndBullet] | type=number | value=10
MATCHED UPVALUE VALUE | upvalue[27][Weapons][Deagle][Recovery][TransitionStartBullet] | type=number | value=3
MATCHED UPVALUE VALUE | upvalue[27][Weapons][Deagle][HeadshotMultiplier] | type=number | value=3.9
MATCHED UPVALUE VALUE | upvalue[27][Weapons][Scout][FireRate] | type=number | value=1.25
MATCHED UPVALUE TABLE | upvalue[27][Weapons][Scout][Inaccuracy] | entries=table
MATCHED UPVALUE TABLE | upvalue[27][Weapons][Scout][Inaccuracy][Fire] | entries=table
MATCHED UPVALUE TABLE | upvalue[27][Weapons][Scout][Spread] | entries=table
MATCHED UPVALUE VALUE | upvalue[27][Weapons][Scout][UnscopeAfterShot] | type=boolean | value=true
MATCHED UPVALUE VALUE | upvalue[27][Weapons][Scout][AltFunction][ClosesAfterFire] | type=boolean | value=true
MATCHED UPVALUE VALUE | upvalue[27][Weapons][Scout][Recoil][Seed] | type=number | value=1278
MATCHED UPVALUE VALUE | upvalue[27][Weapons][Scout][Recovery][TransitionEndBullet] | type=number | value=5
MATCHED UPVALUE VALUE | upvalue[27][Weapons][Scout][Recovery][TransitionStartBullet] | type=number | value=2
MATCHED UPVALUE VALUE | upvalue[27][Weapons][Scout][HeadshotMultiplier] | type=number | value=4
MATCHED UPVALUE VALUE | upvalue[27][Weapons][G3SG1][FireRate] | type=number | value=0.25
MATCHED UPVALUE TABLE | upvalue[27][Weapons][G3SG1][Inaccuracy] | entries=table
MATCHED UPVALUE TABLE | upvalue[27][Weapons][G3SG1][Inaccuracy][Fire] | entries=table
MATCHED UPVALUE TABLE | upvalue[27][Weapons][G3SG1][Spread] | entries=table
MATCHED UPVALUE VALUE | upvalue[27][Weapons][G3SG1][AltFunction][ClosesAfterFire] | type=boolean | value=false
MATCHED UPVALUE VALUE | upvalue[27][Weapons][G3SG1][Recoil][Seed] | type=number | value=29908
MATCHED UPVALUE VALUE | upvalue[27][Weapons][G3SG1][Recovery][TransitionEndBullet] | type=number | value=5
MATCHED UPVALUE VALUE | upvalue[27][Weapons][G3SG1][Recovery][TransitionStartBullet] | type=number | value=2
MATCHED UPVALUE VALUE | upvalue[27][Weapons][G3SG1][HeadshotMultiplier] | type=number | value=4
MATCHED UPVALUE VALUE | upvalue[27][Weapons][AWP][FireRate] | type=number | value=1.455
MATCHED UPVALUE TABLE | upvalue[27][Weapons][AWP][Inaccuracy] | entries=table
MATCHED UPVALUE TABLE | upvalue[27][Weapons][AWP][Inaccuracy][Fire] | entries=table
MATCHED UPVALUE TABLE | upvalue[27][Weapons][AWP][Spread] | entries=table
MATCHED UPVALUE VALUE | upvalue[27][Weapons][AWP][UnscopeAfterShot] | type=boolean | value=true
MATCHED UPVALUE VALUE | upvalue[27][Weapons][AWP][AltFunction][ClosesAfterFire] | type=boolean | value=true
MATCHED UPVALUE VALUE | upvalue[27][Weapons][AWP][Recoil][Seed] | type=number | value=4100
MATCHED UPVALUE VALUE | upvalue[27][Weapons][AWP][Recovery][TransitionEndBullet] | type=number | value=5
MATCHED UPVALUE VALUE | upvalue[27][Weapons][AWP][Recovery][TransitionStartBullet] | type=number | value=2
MATCHED UPVALUE VALUE | upvalue[27][Weapons][AWP][HeadshotMultiplier] | type=number | value=4
MATCHED UPVALUE VALUE | upvalue[27][Weapons][C4][FireRate] | type=number | value=1
MATCHED UPVALUE TABLE | upvalue[27][Weapons][C4][Inaccuracy] | entries=table
MATCHED UPVALUE TABLE | upvalue[27][Weapons][C4][Inaccuracy][Fire] | entries=table
MATCHED UPVALUE TABLE | upvalue[27][Weapons][C4][Spread] | entries=table
MATCHED UPVALUE VALUE | upvalue[27][Weapons][C4][Recoil][Seed] | type=number | value=0
MATCHED UPVALUE VALUE | upvalue[27][Weapons][C4][Recovery][TransitionEndBullet] | type=number | value=1
MATCHED UPVALUE VALUE | upvalue[27][Weapons][C4][Recovery][TransitionStartBullet] | type=number | value=1
MATCHED UPVALUE VALUE | upvalue[27][Weapons][C4][HeadshotMultiplier] | type=number | value=1
MATCHED UPVALUE VALUE | upvalue[27][Weapons][R8][FireRate] | type=number | value=0.5
MATCHED UPVALUE TABLE | upvalue[27][Weapons][R8][Inaccuracy] | entries=table
MATCHED UPVALUE TABLE | upvalue[27][Weapons][R8][Inaccuracy][Fire] | entries=table
MATCHED UPVALUE TABLE | upvalue[27][Weapons][R8][Spread] | entries=table
MATCHED UPVALUE VALUE | upvalue[27][Weapons][R8][Recoil][Seed] | type=number | value=1120
MATCHED UPVALUE VALUE | upvalue[27][Weapons][R8][Recovery][TransitionEndBullet] | type=number | value=4
MATCHED UPVALUE VALUE | upvalue[27][Weapons][R8][Recovery][TransitionStartBullet] | type=number | value=2
MATCHED UPVALUE VALUE | upvalue[27][Weapons][R8][HeadshotMultiplier] | type=number | value=4
MATCHED UPVALUE VALUE | upvalue[27][Weapons][Tec9][FireRate] | type=number | value=0.12
MATCHED UPVALUE TABLE | upvalue[27][Weapons][Tec9][Inaccuracy] | entries=table
MATCHED UPVALUE TABLE | upvalue[27][Weapons][Tec9][Inaccuracy][Fire] | entries=table
MATCHED UPVALUE TABLE | upvalue[27][Weapons][Tec9][Spread] | entries=table
MATCHED UPVALUE VALUE | upvalue[27][Weapons][Tec9][Recoil][Seed] | type=number | value=789
MATCHED UPVALUE VALUE | upvalue[27][Weapons][Tec9][Recovery][TransitionEndBullet] | type=number | value=10
MATCHED UPVALUE VALUE | upvalue[27][Weapons][Tec9][Recovery][TransitionStartBullet] | type=number | value=3
MATCHED UPVALUE VALUE | upvalue[27][Weapons][Tec9][HeadshotMultiplier] | type=number | value=4
MATCHED UPVALUE VALUE | upvalue[27][Weapons][Knife][FireRate] | type=number | value=0.4
MATCHED UPVALUE TABLE | upvalue[27][Weapons][Knife][Inaccuracy] | entries=table
MATCHED UPVALUE TABLE | upvalue[27][Weapons][Knife][Inaccuracy][Fire] | entries=table
MATCHED UPVALUE TABLE | upvalue[27][Weapons][Knife][Spread] | entries=table
MATCHED UPVALUE VALUE | upvalue[27][Weapons][Knife][Recoil][Seed] | type=number | value=0
MATCHED UPVALUE VALUE | upvalue[27][Weapons][Knife][Recovery][TransitionEndBullet] | type=number | value=0
MATCHED UPVALUE VALUE | upvalue[27][Weapons][Knife][Recovery][TransitionStartBullet] | type=number | value=0
MATCHED UPVALUE VALUE | upvalue[27][Weapons][Knife][HeadshotMultiplier] | type=number | value=1
MATCHED UPVALUE VALUE | upvalue[27][Weapons][Molotov][FireRate] | type=number | value=1
MATCHED UPVALUE TABLE | upvalue[27][Weapons][Molotov][Inaccuracy] | entries=table
MATCHED UPVALUE TABLE | upvalue[27][Weapons][Molotov][Inaccuracy][Fire] | entries=table
MATCHED UPVALUE TABLE | upvalue[27][Weapons][Molotov][Spread] | entries=table
MATCHED UPVALUE VALUE | upvalue[27][Weapons][Molotov][Recoil][Seed] | type=number | value=0
MATCHED UPVALUE VALUE | upvalue[27][Weapons][Molotov][Recovery][TransitionEndBullet] | type=number | value=0
MATCHED UPVALUE VALUE | upvalue[27][Weapons][Molotov][Recovery][TransitionStartBullet] | type=number | value=0
MATCHED UPVALUE VALUE | upvalue[27][Weapons][Molotov][HeadshotMultiplier] | type=number | value=1
MATCHED UPVALUE VALUE | upvalue[27][Weapons][HE][FireRate] | type=number | value=1
MATCHED UPVALUE TABLE | upvalue[27][Weapons][HE][Inaccuracy] | entries=table
MATCHED UPVALUE TABLE | upvalue[27][Weapons][HE][Inaccuracy][Fire] | entries=table
MATCHED UPVALUE TABLE | upvalue[27][Weapons][HE][Spread] | entries=table
MATCHED UPVALUE VALUE | upvalue[27][Weapons][HE][Recoil][Seed] | type=number | value=0
MATCHED UPVALUE VALUE | upvalue[27][Weapons][HE][Recovery][TransitionEndBullet] | type=number | value=0
MATCHED UPVALUE VALUE | upvalue[27][Weapons][HE][Recovery][TransitionStartBullet] | type=number | value=0
MATCHED UPVALUE VALUE | upvalue[27][Weapons][HE][HeadshotMultiplier] | type=number | value=1
MATCHED UPVALUE VALUE | upvalue[27][Weapons][Zeus][FireRate] | type=number | value=1
MATCHED UPVALUE TABLE | upvalue[27][Weapons][Zeus][Inaccuracy] | entries=table
MATCHED UPVALUE TABLE | upvalue[27][Weapons][Zeus][Inaccuracy][Fire] | entries=table
MATCHED UPVALUE TABLE | upvalue[27][Weapons][Zeus][Spread] | entries=table
MATCHED UPVALUE VALUE | upvalue[27][Weapons][Zeus][Recoil][Seed] | type=number | value=0
MATCHED UPVALUE VALUE | upvalue[27][Weapons][Zeus][Recovery][TransitionEndBullet] | type=number | value=0
MATCHED UPVALUE VALUE | upvalue[27][Weapons][Zeus][Recovery][TransitionStartBullet] | type=number | value=0
MATCHED UPVALUE VALUE | upvalue[27][Weapons][Zeus][HeadshotMultiplier] | type=number | value=1
UPVALUE TREE NODES | key=27 | nodes=215
ROOT UPVALUE | key=28 | type=function | name=PlayDeploy | source=ReplicatedStorage.SharedEngine.ft
ROOT UPVALUE | key=29 | type=boolean
ROOT UPVALUE | key=30 | type=number
ROOT UPVALUE | key=31 | type=function | name=hW | source=Players.ink_lov2.PlayerScripts.cf
ROOT UPVALUE | key=32 | type=number
ROOT UPVALUE | key=33 | type=number
ROOT UPVALUE | key=34 | type=boolean
ROOT UPVALUE | key=35 | type=table
MATCHED UPVALUE FUNCTION | upvalue[35][TestBulletHit] | name=TestBulletHit | source=ReplicatedStorage.SharedEngine.bo | line=4
NESTED FUNCTION | upvalue[35][TestBulletHit] | name=TestBulletHit | source=ReplicatedStorage.SharedEngine.bo
UPVALUE TREE NODES | key=35 | nodes=1
ROOT UPVALUE | key=36 | type=table
UPVALUE TREE NODES | key=36 | nodes=1
ROOT UPVALUE | key=38 | type=table
MATCHED UPVALUE FUNCTION | upvalue[38][GetSpreadSalt] | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4
MATCHED UPVALUE TABLE | upvalue[38][WeaponEnum] | entries=table
MATCHED UPVALUE VALUE | upvalue[38][LocalWeaponEnum] | type=number | value=1
MATCHED UPVALUE TABLE | upvalue[38][RecentShots] | entries=table
MATCHED UPVALUE VALUE | upvalue[38][LocalWeaponId] | type=string | value=
UPVALUE TREE NODES | key=38 | nodes=26
NESTED METATABLE FUNCTION | upvalue[38] | key=__tostring | name=__tostring | source=ReplicatedStorage.SharedEngine.da
ROOT UPVALUE | key=39 | type=table
UPVALUE TREE NODES | key=39 | nodes=1
ROOT UPVALUE | key=40 | type=table
MATCHED UPVALUE TABLE | upvalue[40][Collide][WeaponMotorDefaults] | entries=table
MATCHED UPVALUE TABLE | upvalue[40][Collide][WeaponMotors] | entries=table
MATCHED UPVALUE FUNCTION | upvalue[40][Collide][GetWeaponMotor] | name=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
NESTED FUNCTION | upvalue[40][Collide][GetWeaponMotor] | name=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed
MATCHED UPVALUE FUNCTION | upvalue[40][Collide][SetWeaponPartPose] | name=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
NESTED FUNCTION | upvalue[40][Collide][SetWeaponPartPose] | name=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed
MATCHED UPVALUE FUNCTION | upvalue[40][Collide][AttachWeaponMotors] | name=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
NESTED FUNCTION | upvalue[40][Collide][AttachWeaponMotors] | name=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed
MATCHED UPVALUE TABLE | upvalue[40][Collide][WeaponMotorDefaults] | entries=table
MATCHED UPVALUE TABLE | upvalue[40][Collide][WeaponMotors] | entries=table
MATCHED UPVALUE FUNCTION | upvalue[40][Collide][GetWeaponMotor] | name=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
NESTED FUNCTION | upvalue[40][Collide][GetWeaponMotor] | name=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed
MATCHED UPVALUE FUNCTION | upvalue[40][Collide][SetWeaponPartPose] | name=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
NESTED FUNCTION | upvalue[40][Collide][SetWeaponPartPose] | name=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed
MATCHED UPVALUE FUNCTION | upvalue[40][Collide][AttachWeaponMotors] | name=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
NESTED FUNCTION | upvalue[40][Collide][AttachWeaponMotors] | name=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed
MATCHED UPVALUE TABLE | upvalue[40][Collide][WeaponMotorDefaults] | entries=table
MATCHED UPVALUE TABLE | upvalue[40][Collide][WeaponMotors] | entries=table
MATCHED UPVALUE FUNCTION | upvalue[40][Collide][GetWeaponMotor] | name=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
NESTED FUNCTION | upvalue[40][Collide][GetWeaponMotor] | name=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed
MATCHED UPVALUE FUNCTION | upvalue[40][Collide][SetWeaponPartPose] | name=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
NESTED FUNCTION | upvalue[40][Collide][SetWeaponPartPose] | name=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed
MATCHED UPVALUE FUNCTION | upvalue[40][Collide][AttachWeaponMotors] | name=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
NESTED FUNCTION | upvalue[40][Collide][AttachWeaponMotors] | name=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed
MATCHED UPVALUE TABLE | upvalue[40][Collide][WeaponMotorDefaults] | entries=table
MATCHED UPVALUE TABLE | upvalue[40][Collide][WeaponMotors] | entries=table
MATCHED UPVALUE FUNCTION | upvalue[40][Collide][GetWeaponMotor] | name=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
NESTED FUNCTION | upvalue[40][Collide][GetWeaponMotor] | name=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed
MATCHED UPVALUE FUNCTION | upvalue[40][Collide][SetWeaponPartPose] | name=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
NESTED FUNCTION | upvalue[40][Collide][SetWeaponPartPose] | name=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed
MATCHED UPVALUE FUNCTION | upvalue[40][Collide][AttachWeaponMotors] | name=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
NESTED FUNCTION | upvalue[40][Collide][AttachWeaponMotors] | name=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed
MATCHED UPVALUE TABLE | upvalue[40][Collide][WeaponMotorDefaults] | entries=table
MATCHED UPVALUE TABLE | upvalue[40][Collide][WeaponMotors] | entries=table
MATCHED UPVALUE FUNCTION | upvalue[40][Collide][GetWeaponMotor] | name=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
NESTED FUNCTION | upvalue[40][Collide][GetWeaponMotor] | name=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed
MATCHED UPVALUE FUNCTION | upvalue[40][Collide][SetWeaponPartPose] | name=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
NESTED FUNCTION | upvalue[40][Collide][SetWeaponPartPose] | name=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed
MATCHED UPVALUE FUNCTION | upvalue[40][Collide][AttachWeaponMotors] | name=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
NESTED FUNCTION | upvalue[40][Collide][AttachWeaponMotors] | name=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed
MATCHED UPVALUE TABLE | upvalue[40][Collide][WeaponMotorDefaults] | entries=table
MATCHED UPVALUE TABLE | upvalue[40][Collide][WeaponMotors] | entries=table
MATCHED UPVALUE FUNCTION | upvalue[40][Collide][GetWeaponMotor] | name=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
NESTED FUNCTION | upvalue[40][Collide][GetWeaponMotor] | name=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed
MATCHED UPVALUE FUNCTION | upvalue[40][Collide][SetWeaponPartPose] | name=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
NESTED FUNCTION | upvalue[40][Collide][SetWeaponPartPose] | name=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed
MATCHED UPVALUE FUNCTION | upvalue[40][Collide][AttachWeaponMotors] | name=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
NESTED FUNCTION | upvalue[40][Collide][AttachWeaponMotors] | name=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed
MATCHED UPVALUE TABLE | upvalue[40][Collide][WeaponMotorDefaults] | entries=table
MATCHED UPVALUE TABLE | upvalue[40][Collide][WeaponMotors] | entries=table
MATCHED UPVALUE FUNCTION | upvalue[40][Collide][GetWeaponMotor] | name=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
NESTED FUNCTION | upvalue[40][Collide][GetWeaponMotor] | name=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed
MATCHED UPVALUE FUNCTION | upvalue[40][Collide][SetWeaponPartPose] | name=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
NESTED FUNCTION | upvalue[40][Collide][SetWeaponPartPose] | name=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed
MATCHED UPVALUE FUNCTION | upvalue[40][Collide][AttachWeaponMotors] | name=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
NESTED FUNCTION | upvalue[40][Collide][AttachWeaponMotors] | name=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed
MATCHED UPVALUE TABLE | upvalue[40][Collide][WeaponMotorDefaults] | entries=table
MATCHED UPVALUE TABLE | upvalue[40][Collide][WeaponMotors] | entries=table
MATCHED UPVALUE FUNCTION | upvalue[40][Collide][GetWeaponMotor] | name=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
NESTED FUNCTION | upvalue[40][Collide][GetWeaponMotor] | name=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed
MATCHED UPVALUE FUNCTION | upvalue[40][Collide][SetWeaponPartPose] | name=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
NESTED FUNCTION | upvalue[40][Collide][SetWeaponPartPose] | name=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed
MATCHED UPVALUE FUNCTION | upvalue[40][Collide][AttachWeaponMotors] | name=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
NESTED FUNCTION | upvalue[40][Collide][AttachWeaponMotors] | name=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed
MATCHED UPVALUE TABLE | upvalue[40][Collide][WeaponMotorDefaults] | entries=table
MATCHED UPVALUE TABLE | upvalue[40][Collide][WeaponMotors] | entries=table
MATCHED UPVALUE FUNCTION | upvalue[40][Collide][GetWeaponMotor] | name=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
NESTED FUNCTION | upvalue[40][Collide][GetWeaponMotor] | name=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed
MATCHED UPVALUE FUNCTION | upvalue[40][Collide][SetWeaponPartPose] | name=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
NESTED FUNCTION | upvalue[40][Collide][SetWeaponPartPose] | name=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed
MATCHED UPVALUE FUNCTION | upvalue[40][Collide][AttachWeaponMotors] | name=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
NESTED FUNCTION | upvalue[40][Collide][AttachWeaponMotors] | name=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed
UPVALUE TREE NODES | key=40 | nodes=241
ROOT UPVALUE | key=41 | type=table
UPVALUE TREE NODES | key=41 | nodes=1
ROOT UPVALUE | key=42 | type=table
UPVALUE TREE NODES | key=42 | nodes=0
ROOT UPVALUE | key=43 | type=userdata
ROOT UPVALUE | key=44 | type=userdata
ROOT UPVALUE | key=45 | type=userdata
ROOT UPVALUE | key=46 | type=userdata
ROOT UPVALUE | key=47 | type=userdata
ROOT UPVALUE | key=48 | type=function | name=mv | source=ReplicatedStorage.SharedEngine.be
ROOT UPVALUE | key=49 | type=function | name=StopDeploy | source=ReplicatedStorage.SharedEngine.ft
ROOT UPVALUE | key=50 | type=function | name=at | source=Players.ink_lov2.PlayerScripts.cf
ROOT UPVALUE | key=51 | type=table
MATCHED UPVALUE FUNCTION | upvalue[51][EvaluateAndPredictGunShot] | name=EvaluateAndPredictGunShot | source=ReplicatedStorage.SharedEngine.az | line=4
NESTED FUNCTION | upvalue[51][EvaluateAndPredictGunShot] | name=EvaluateAndPredictGunShot | source=ReplicatedStorage.SharedEngine.az
UPVALUE TREE NODES | key=51 | nodes=1
ROOT UPVALUE | key=52 | type=function | name=ho | source=Players.ink_lov2.PlayerScripts.cf
ROOT UPVALUE | key=53 | type=function | name=PlaySpatial | source=ReplicatedStorage.SharedEngine.ft
ROOT UPVALUE | key=54 | type=function | name=me | source=ReplicatedStorage.SharedEngine.be
ROOT UPVALUE | key=55 | type=table
MATCHED UPVALUE FUNCTION | upvalue[55][ShowClientShot] | name=ShowClientShot | source=ReplicatedStorage.SharedEngine.av.fy | line=4
NESTED FUNCTION | upvalue[55][ShowClientShot] | name=ShowClientShot | source=ReplicatedStorage.SharedEngine.av.fy
MATCHED UPVALUE FUNCTION | upvalue[55][ShowServerShot] | name=ShowServerShot | source=ReplicatedStorage.SharedEngine.av.fy | line=4
NESTED FUNCTION | upvalue[55][ShowServerShot] | name=ShowServerShot | source=ReplicatedStorage.SharedEngine.av.fy
MATCHED UPVALUE FUNCTION | upvalue[55][CreateBulletHole] | name=CreateBulletHole | source=ReplicatedStorage.SharedEngine.av.fy | line=4
NESTED FUNCTION | upvalue[55][CreateBulletHole] | name=CreateBulletHole | source=ReplicatedStorage.SharedEngine.av.fy
MATCHED UPVALUE FUNCTION | upvalue[55][CorrectBulletImpact] | name=CorrectBulletImpact | source=ReplicatedStorage.SharedEngine.av.fe | line=4
NESTED FUNCTION | upvalue[55][CorrectBulletImpact] | name=CorrectBulletImpact | source=ReplicatedStorage.SharedEngine.av.fe
UPVALUE TREE NODES | key=55 | nodes=1
ROOT UPVALUE | key=56 | type=function | name=PlayLocalShoot | source=ReplicatedStorage.SharedEngine.ft
ROOT UPVALUE | key=57 | type=boolean
ROOT UPVALUE | key=58 | type=boolean
ROOT UPVALUE | key=59 | type=table
UPVALUE TREE NODES | key=59 | nodes=4
ROOT UPVALUE | key=60 | type=number
ROOT UPVALUE | key=61 | type=userdata
ROOT UPVALUE | key=62 | type=function | name=d | source=ReplicatedStorage.SharedEngine.e
ROOT UPVALUE | key=63 | type=number
ROOT UPVALUE | key=64 | type=number
ROOT UPVALUE | key=65 | type=number
ROOT UPVALUE | key=66 | type=number
ROOT UPVALUE | key=67 | type=number
ROOT UPVALUE | key=68 | type=function | name=GetEffectiveMinDmgValue | source=ReplicatedStorage.SharedEngine.bb.er
ROOT UPVALUE | key=69 | type=number
ROOT UPVALUE | key=70 | type=number
ROOT UPVALUE | key=71 | type=function | name=C | source=ReplicatedStorage.SharedEngine.e
ROOT UPVALUE | key=72 | type=number
ROOT UPVALUE | key=73 | type=number
ROOT UPVALUE | key=74 | type=number
ROOT UPVALUE | key=75 | type=number
ROOT UPVALUE | key=76 | type=number
ROOT UPVALUE | key=77 | type=number
ROOT UPVALUE | key=78 | type=userdata
ROOT UPVALUE | key=79 | type=number
ROOT UPVALUE | key=80 | type=table
UPVALUE TREE NODES | key=80 | nodes=1
NESTED METATABLE FUNCTION | upvalue[80] | key=__tostring | name=__tostring | source=ReplicatedStorage.SharedEngine.ay
NESTED METATABLE FUNCTION | upvalue[80] | key=__index | name=__index | source=ReplicatedStorage.SharedEngine.ay
NESTED METATABLE FUNCTION | upvalue[80] | key=__newindex | name=__newindex | source=ReplicatedStorage.SharedEngine.ay
ROOT UPVALUE | key=81 | type=userdata
ROOT UPVALUE | key=82 | type=table
UPVALUE TREE NODES | key=82 | nodes=11
ROOT UPVALUE | key=83 | type=number
ROOT UPVALUE | key=84 | type=number
ROOT UPVALUE | key=85 | type=number
ROOT UPVALUE | key=86 | type=function | name=YR | source=Players.ink_lov2.PlayerScripts.cf
TOTAL UNIQUE UPVALUE TABLE NODES: 886
getfenv unavailable; function environment not inspected

============================================================
[4] FH CLOSURE NAME / IDENTITY CHECK
============================================================
FH TARGET | name=SpreadSeed | function=function: 0x7fc9b674a6a33407 | line=4
FH TARGET | name=GetSpread | function=function: 0x3edcd7e016e99f9f | line=4
FH TARGET | name=UniformRandomStream | function=function: 0x39f826b9f7376dbb | line=4
FH TARGET | name=CalculateSpreadOffset | function=function: 0x4ea08925f4cabbaa | line=4
FH TARGET | name=GetInaccuracy | function=function: 0xdc062d677296fcf2 | line=4

============================================================
[5] NOTES
============================================================
V103 identified a PlayerScripts.cf fire closure named YI with constants for GetSpread, GetInaccuracy, SpreadSeed, UniformRandomStream, CalculateSpreadOffset, SendWeaponAction, and TraceBulletPath.
This V104 report is designed to preserve only the target source and fire-closure upvalue paths; it does not install hooks or change game state.
[PB NOSPREAD V104] END
