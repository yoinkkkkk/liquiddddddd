[PB NOSPREAD V103] BEGIN
GC entries: 129803
Executor: identifyexecutor available
Read-only mode: true
Unique functions scanned: 11535
PlayerScripts.cf-like functions: 380
SharedEngine.fh-like functions: 16
Spread/fire candidate functions: 666

============================================================
[1] ALL WEAPONMATH CLOSURES (NO FIRST-MATCH SHORTCUT)
============================================================
FH #1 | name=SpreadSeed | source=ReplicatedStorage.SharedEngine.fh | line=4 | nups=? | params=4
  constants: IsTrusted | random
FH #2 | name=__tostring | source=ReplicatedStorage.SharedEngine.fh | line=4 | nups=? | params=0
  constants: WeaponMath
FH #3 | name=__index | source=ReplicatedStorage.SharedEngine.fh | line=4 | nups=? | params=2
  constants: IsTrusted | [SEC_VIOLATION] Access to WeaponMath.
FH #4 | name=__newindex | source=ReplicatedStorage.SharedEngine.fh | line=4 | nups=? | params=3
  constants: [SEC_VIOLATION] WeaponMath is immutable
FH #5 | name=CalculateDamageWithArmor | source=ReplicatedStorage.SharedEngine.fh | line=4 | nups=? | params=6
FH #6 | name=GetSpread | source=ReplicatedStorage.SharedEngine.fh | line=4 | nups=? | params=4
  constants: Spread
FH #7 | name=GetBulletMuzzleOrigin | source=ReplicatedStorage.SharedEngine.fh | line=4 | nups=? | params=2
FH #8 | name=CalculateDistanceFalloffDamage | source=ReplicatedStorage.SharedEngine.fh | line=4 | nups=? | params=3
FH #9 | name=UpdateAccuracyPenalty | source=ReplicatedStorage.SharedEngine.fh | line=4 | nups=? | params=10
  constants: Inaccuracy | TransitionEndBullet | TransitionStartBullet | FireRate
FH #10 | name=GenerateRecoilTable | source=ReplicatedStorage.SharedEngine.fh | line=4 | nups=? | params=1
  constants: UniformRandomStream | Seed
FH #11 | name=q | source=ReplicatedStorage.SharedEngine.fh | line=4 | nups=? | params=1
FH #12 | name=UniformRandomStream | source=ReplicatedStorage.SharedEngine.fh | line=4 | nups=? | params=1
  constants: IsTrusted
FH #13 | name=CalculateSpreadOffset | source=ReplicatedStorage.SharedEngine.fh | line=4 | nups=? | params=3
  constants: IsTrusted
FH #14 | name=KickBack | source=ReplicatedStorage.SharedEngine.fh | line=4 | nups=? | params=6
FH #15 | name=GetInaccuracy | source=ReplicatedStorage.SharedEngine.fh | line=4 | nups=? | params=8
  constants: Inaccuracy
FH #16 | name= | source=ReplicatedStorage.SharedEngine.fh | line=4 | nups=? | params=2
  constants: random

============================================================
[2] COMBAT CLOSURES AND SPREAD-RELATED CONSTANTS
============================================================
CF #1 | name=SetScopeLevel | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
CF #2 | name=IsDead | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #3 | name=OnJump | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #4 | name=GetBaseFOV | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #5 | name=GetThirdpersonDistance | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #6 | name=GetScopeLevel | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #7 | name=GetEquippedItem | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #8 | name=IsSpawned | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #9 | name=RequestReload | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #10 | name=ToggleScope | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #11 | name=ExecutePrimaryFire | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=2
  constants: ExecutePrimaryFire
CF #12 | name=ToggleChat | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #13 | name=OnDefuseStart | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
  constants: SendWeaponAction
CF #14 | name=SetCamAngles | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=2
CF #15 | name=OnDefuseStop | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
  constants: SendWeaponAction
CF #16 | name=TriggerInspect | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #17 | name=GetCamAngles | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #18 | name=ToggleBuymenu | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #19 | name=ToggleTeamSelect | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #20 | name=ToggleScoreboard | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #21 | name=GetHvHCombat | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #22 | name=IsCrouching | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #23 | name=GetAccuracyPenalty | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #24 | name=GetBaseFOV | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #25 | name=GetScopeConfig | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #26 | name=GetThirdpersonDistance | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #27 | name=GetScopeLevel | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #28 | name=GetEquippedItem | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #29 | name=IsDead | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #30 | name=IsNoSpread | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
  constants: NoSpread
CF #31 | name=GetEffectiveVelocity | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #32 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
  constants: HoveredDropWeapon | Weapons | Weapon | AttachWeaponMotors | WeaponEnabled | WeaponTransparency | FireCFrameChanged
CF #33 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
  constants: On shot | Weapons | FireRate | RapidFire
CF #34 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
  constants: RapidFire | Weapons | FireRate | Inaccuracy | NoSpread | GetInaccuracy | GetSpread | GetBulletMuzzleOrigin
CF #35 | name=YI | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=4
  constants: Weapons | FireRate | RapidFire | SendWeaponAction | On shot | FriendlyFire | GetBulletMuzzleOrigin | Inaccuracy | GetInaccuracy | NoSpread | GetSpread | GetNextShotId | TestBulletHit | SpreadSeed | UniformRandomStream | CalculateSpreadOffset | FireAimbotEvent | aim_fire | TraceBulletPath | EvaluateAndPredictGunShot | CreateBulletHole | ShowClientShot | ShouldUnscopeAfterShot | Fire | PendingShotYaw | PendingShotPitch | PendingShot | rageShotData | RecentShots
CF #36 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #37 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
CF #38 | name=g | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=7
CF #39 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #40 | name=Ye | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
  constants: ShiftWeaponTimersForDT
CF #41 | name=Ya | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #42 | name=o | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=4
  constants: CalculateFreestanding | PendingShotYaw | PendingShotPitch | PendingShot
CF #43 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=2
CF #44 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #45 | name=getEquippedItem | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #46 | name=getLocalCollide | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #47 | name=camPitch | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #48 | name=camYaw | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #49 | name=at | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
  constants: FriendlyFire
CF #50 | name=getBacktrackInterp | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
CF #51 | name=ho | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
CF #52 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=2
  constants: ApplyWeapon | PushSnapshot | ResolveWeaponPrefix | FireAimbotEvent
CF #53 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=2
  constants: FireAimbotEvent | ApplyWeapon | FireServer
CF #54 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
  constants: SNAPSHOT_HEADER_BYTES | UnpackSnapshot | OnSnapshot | PushSnapshot
CF #55 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=2
CF #56 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=2
  constants: RecentShots | spread [inacc: %.4f | hc: %d%%] | spread [inacc: %.4f] | spread [hc: %d%%] | spread | FireAimbotEvent | GetLastShotId | GetLastShotData
CF #57 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=2
  constants: NoSpread | FriendlyFire | RapidFire
CF #58 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=2
  constants: WeaponEnum | weaponId | shotYaw | shotPitch | shotOrigin | ResolveWeaponPrefix
CF #59 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=2
CF #60 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=2
CF #61 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=2
  constants: CorrectBulletImpact
CF #62 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=2
  constants: WeaponEnum | FireAimbotEvent | GetLastShotId | GetLastShotData | Weapon | weapon | headshot
CF #63 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=2
CF #64 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=2
  constants: WeaponEnum | PushSnapshot | ResolveWeaponPrefix
CF #65 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=2
CF #66 | name=s | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
  constants: On shot
CF #67 | name=hm | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
CF #68 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #69 | name=YE | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
  constants: EquippedWeapon | WeaponId
CF #70 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #71 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #72 | name=YE | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
  constants: EquippedWeapon | WeaponId
CF #73 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #74 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #75 | name=YE | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
  constants: EquippedWeapon | WeaponId
CF #76 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #77 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #78 | name=YE | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
  constants: EquippedWeapon | WeaponId
CF #79 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #80 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #81 | name=YE | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
  constants: EquippedWeapon | WeaponId
CF #82 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #83 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #84 | name=YE | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
  constants: EquippedWeapon | WeaponId
CF #85 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #86 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #87 | name=YE | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
  constants: EquippedWeapon | WeaponId
CF #88 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #89 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #90 | name=YE | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
  constants: EquippedWeapon | WeaponId
CF #91 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #92 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #93 | name=YE | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
  constants: EquippedWeapon | WeaponId
CF #94 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=2
CF #95 | name=ExecuteRemoteAttack | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=6
  constants: weaponId | shotYaw | shotPitch | shotOrigin | ResolveWeaponPrefix | CreateBulletHole
CF #96 | name=GetCurrentServerSimTime | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #97 | name=RegisterHandler | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=2
CF #98 | name=ResolveWeaponPrefix | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=2
CF #99 | name=GetEstimatedServerTick | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #100 | name=FindSlotCollide | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
CF #101 | name=i | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=3
CF #102 | name=h | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
  constants: random
CF #103 | name=n | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
  constants: Weapons | ExecutePrimaryFire | NoSpread | GetInaccuracy | GetSpread | GetBulletMuzzleOrigin
CF #104 | name=q | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=3
CF #105 | name=hA | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #106 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #107 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=2
CF #108 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=2
CF #109 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
CF #110 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
CF #111 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #112 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #113 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
CF #114 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
CF #115 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=2
CF #116 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #117 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
CF #118 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=2
  constants: SendWeaponAction
CF #119 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #120 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #121 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #122 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #123 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #124 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #125 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #126 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
  constants: WeaponMaterial | WeaponEnabled | WeaponColor | WeaponTransparency
CF #127 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
CF #128 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
  constants: WeaponColor | ApplyWeapon | WeaponEnabled | WeaponMaterial | WeaponTransparency
CF #129 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
CF #130 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #131 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
  constants: ApplyWeapon | WeaponEnabled | WeaponColor | WeaponMaterial | WeaponTransparency
CF #132 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
  constants: WeaponTransparency | ApplyWeapon | WeaponEnabled | WeaponColor | WeaponMaterial
CF #133 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
  constants: WeaponMaterial | ApplyWeapon | WeaponEnabled | WeaponColor | WeaponTransparency
CF #134 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
CF #135 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
  constants: WeaponEnabled | ApplyWeapon | ApplyCustomWeaponToHolsters
CF #136 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
CF #137 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
  constants: SendWeaponAction
CF #138 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
  constants: BulletStart | GetWeaponCenter
CF #139 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
  constants: ApplyWeapon
CF #140 | name=Ro | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
CF #141 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #142 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
  constants: RandomizeJitter | Randomize Jitter
CF #143 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #144 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #145 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #146 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
CF #147 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #148 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
CF #149 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #150 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
CF #151 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=2
CF #152 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
CF #153 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #154 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #155 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #156 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
CF #157 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #158 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #159 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
CF #160 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
CF #161 | name=YR | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
  constants: Weapons
CF #162 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=5
  constants: CalculateFreestanding
CF #163 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #164 | name=hP | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
  constants: Weapons | FireRate | Inaccuracy | SendWeaponAction
CF #165 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
CF #166 | name=hs | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #167 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #168 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #169 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
CF #170 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
CF #171 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
CF #172 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
CF #173 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #174 | name=ShiftWeaponTimersForDT | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=2
  constants: Weapons | FireRate
CF #175 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #176 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
CF #177 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
CF #178 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
CF #179 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
CF #180 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #181 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
CF #182 | name=Yh | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
  constants: Weapons
CF #183 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
CF #184 | name=hw | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
CF #185 | name=hs | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #186 | name=Yx | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=8
CF #187 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #188 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=3
CF #189 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
CF #190 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
  constants: RandomizeJitter | Randomize Jitter
CF #191 | name=hW | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=2
  constants: SendWeaponAction
CF #192 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
CF #193 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
CF #194 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
  constants: RandomizeJitter | Randomize Jitter
CF #195 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
  constants: HvHWeaponConfigs
CF #196 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
CF #197 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
CF #198 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=2
CF #199 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #200 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #201 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
CF #202 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
CF #203 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #204 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #205 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
CF #206 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
CF #207 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #208 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
CF #209 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #210 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #211 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #212 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
CF #213 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
CF #214 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #215 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
CF #216 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
CF #217 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #218 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #219 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
CF #220 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
CF #221 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
CF #222 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #223 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
CF #224 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #225 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
CF #226 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #227 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #228 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #229 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
CF #230 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
CF #231 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #232 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #233 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #234 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #235 | name=RB | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
  constants: Random
CF #236 | name=Yh | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
CF #237 | name=YG | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
CF #238 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=2
CF #239 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
CF #240 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #241 | name=YX | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
CF #242 | name=YR | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
CF #243 | name=hK | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
CF #244 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #245 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #246 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
CF #247 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
CF #248 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
CF #249 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #250 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
CF #251 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
CF #252 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
CF #253 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=0
CF #254 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
CF #255 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
CF #256 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=2
  constants: EquippedWeapon | WeaponId
CF #257 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=2
  constants: SendWeaponAction | WeaponDropSwap | FireServer
CF #258 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
CF #259 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=6
  constants: ApplyWeapon | PushSnapshot
CF #260 | name= | source=Players.ink_lov2.PlayerScripts.cf | line=4 | nups=? | params=1
TRIMMED after 260 combat closures

============================================================
[3] MATCHED FUNCTION NAMES FROM ALL SOURCES
============================================================
MATCH | ExecutePrimaryFire | Players.ink_lov2.PlayerScripts.cf | line=4
MATCH | SpreadSeed | ReplicatedStorage.SharedEngine.fh | line=4
MATCH | GetSpread | ReplicatedStorage.SharedEngine.fh | line=4
MATCH | UniformRandomStream | ReplicatedStorage.SharedEngine.fh | line=4
MATCH | CalculateSpreadOffset | ReplicatedStorage.SharedEngine.fh | line=4
MATCH | GetInaccuracy | ReplicatedStorage.SharedEngine.fh | line=4
MATCH | SendWeaponAction | ReplicatedStorage.SharedEngine.df | line=4
NAME COUNT | getspread=1
NAME COUNT | executeprimaryfire=1
NAME COUNT | uniformrandomstream=1
NAME COUNT | calculatespreadoffset=1
NAME COUNT | getinaccuracy=1
NAME COUNT | sendweaponaction=1
NAME COUNT | spreadseed=1

============================================================
[4] DIRECT / NESTED UPVALUE REFERENCES FROM COMBAT CLOSURES
============================================================
UPVALUE TABLE TRIMMED | combat#1 | upvalue[4].Pitch
UPVALUE TABLE TRIMMED | combat#1 | upvalue[4].Crouching
UPVALUE TABLE TRIMMED | combat#1 | upvalue[4].Twist
UPVALUE TABLE TRIMMED | combat#1 | upvalue[4].AnimCode
UPVALUE TABLE TRIMMED | combat#1 | upvalue[4].HasHelmet
UPVALUE TABLE TRIMMED | combat#1 | upvalue[4].IsDead
UPVALUE FUNCTION | combat#1 owner=SetScopeLevel | at=upvalue[4].AntiAimEngine.CalculateFreestanding | target=CalculateFreestanding | source=ReplicatedStorage.SharedEngine.ep.z | line=4
UPVALUE TABLE TRIMMED | combat#1 | upvalue[4].AntiAimEngine
UPVALUE TABLE TRIMMED | combat#1 | upvalue[4].HasKevlar
UPVALUE FUNCTION | combat#1 owner=SetScopeLevel | at=upvalue[4].HvHCombat.CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#1 owner=SetScopeLevel | at=upvalue[4].HvHCombat.ShiftWeaponTimersForDT | target=ShiftWeaponTimersForDT | source=Players.ink_lov2.PlayerScripts.cf | line=4
UPVALUE TABLE TRIMMED | combat#1 | upvalue[4].HvHCombat
UPVALUE TABLE TRIMMED | combat#1 | upvalue[4].Yaw
UPVALUE TABLE TRIMMED | combat#1 | upvalue[4].FakeLag
UPVALUE TABLE TRIMMED | combat#1 | upvalue[4].WeaponEnum
UPVALUE TABLE TRIMMED | combat#1 | upvalue[4].RemoteRenderTick
UPVALUE TABLE TRIMMED | combat#1 | upvalue[4].RemoteVel
UPVALUE TABLE TRIMMED | combat#1 | upvalue[4]
UPVALUE TABLE TRIMMED | combat#2 | upvalue[4].Pitch
UPVALUE TABLE TRIMMED | combat#2 | upvalue[4].Crouching
UPVALUE TABLE TRIMMED | combat#2 | upvalue[4].Twist
UPVALUE TABLE TRIMMED | combat#2 | upvalue[4].AnimCode
UPVALUE TABLE TRIMMED | combat#2 | upvalue[4].HasHelmet
UPVALUE TABLE TRIMMED | combat#2 | upvalue[4].IsDead
UPVALUE FUNCTION | combat#2 owner=IsDead | at=upvalue[4].AntiAimEngine.CalculateFreestanding | target=CalculateFreestanding | source=ReplicatedStorage.SharedEngine.ep.z | line=4
UPVALUE TABLE TRIMMED | combat#2 | upvalue[4].AntiAimEngine
UPVALUE TABLE TRIMMED | combat#2 | upvalue[4].HasKevlar
UPVALUE FUNCTION | combat#2 owner=IsDead | at=upvalue[4].HvHCombat.CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#2 owner=IsDead | at=upvalue[4].HvHCombat.ShiftWeaponTimersForDT | target=ShiftWeaponTimersForDT | source=Players.ink_lov2.PlayerScripts.cf | line=4
UPVALUE TABLE TRIMMED | combat#2 | upvalue[4].HvHCombat
UPVALUE TABLE TRIMMED | combat#2 | upvalue[4].Yaw
UPVALUE TABLE TRIMMED | combat#2 | upvalue[4].FakeLag
UPVALUE TABLE TRIMMED | combat#2 | upvalue[4].WeaponEnum
UPVALUE TABLE TRIMMED | combat#2 | upvalue[4].RemoteRenderTick
UPVALUE TABLE TRIMMED | combat#2 | upvalue[4].RemoteVel
UPVALUE TABLE TRIMMED | combat#2 | upvalue[4]
UPVALUE FUNCTION | combat#9 owner=RequestReload | at=upvalue[1].CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#9 owner=RequestReload | at=upvalue[1].ShiftWeaponTimersForDT | target=ShiftWeaponTimersForDT | source=Players.ink_lov2.PlayerScripts.cf | line=4
UPVALUE FUNCTION | combat#9 owner=RequestReload | at=upvalue[1].RageEngine.GetNextShotId | target=GetNextShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#9 owner=RequestReload | at=upvalue[1].RageEngine.CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#9 owner=RequestReload | at=upvalue[1].RageEngine.GetLastShotData | target=GetLastShotData | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#9 owner=RequestReload | at=upvalue[1].RageEngine.FireAimbotEvent | target=FireAimbotEvent | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#9 owner=RequestReload | at=upvalue[1].RageEngine.GetLastShotId | target=GetLastShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE TABLE TRIMMED | combat#9 | upvalue[1].RageEngine
UPVALUE TABLE TRIMMED | combat#9 | upvalue[1]
UPVALUE FUNCTION | combat#10 owner=ToggleScope | at=upvalue[1].CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#10 owner=ToggleScope | at=upvalue[1].ShiftWeaponTimersForDT | target=ShiftWeaponTimersForDT | source=Players.ink_lov2.PlayerScripts.cf | line=4
UPVALUE FUNCTION | combat#10 owner=ToggleScope | at=upvalue[1].RageEngine.GetNextShotId | target=GetNextShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#10 owner=ToggleScope | at=upvalue[1].RageEngine.CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#10 owner=ToggleScope | at=upvalue[1].RageEngine.GetLastShotData | target=GetLastShotData | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#10 owner=ToggleScope | at=upvalue[1].RageEngine.FireAimbotEvent | target=FireAimbotEvent | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#10 owner=ToggleScope | at=upvalue[1].RageEngine.GetLastShotId | target=GetLastShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE TABLE TRIMMED | combat#10 | upvalue[1].RageEngine
UPVALUE TABLE TRIMMED | combat#10 | upvalue[1]
UPVALUE FUNCTION | combat#11 owner=ExecutePrimaryFire | at=upvalue[1].CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#11 owner=ExecutePrimaryFire | at=upvalue[1].ShiftWeaponTimersForDT | target=ShiftWeaponTimersForDT | source=Players.ink_lov2.PlayerScripts.cf | line=4
UPVALUE FUNCTION | combat#11 owner=ExecutePrimaryFire | at=upvalue[1].RageEngine.GetNextShotId | target=GetNextShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#11 owner=ExecutePrimaryFire | at=upvalue[1].RageEngine.CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#11 owner=ExecutePrimaryFire | at=upvalue[1].RageEngine.GetLastShotData | target=GetLastShotData | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#11 owner=ExecutePrimaryFire | at=upvalue[1].RageEngine.FireAimbotEvent | target=FireAimbotEvent | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#11 owner=ExecutePrimaryFire | at=upvalue[1].RageEngine.GetLastShotId | target=GetLastShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE TABLE TRIMMED | combat#11 | upvalue[1].RageEngine
UPVALUE TABLE TRIMMED | combat#11 | upvalue[1]
UPVALUE TABLE TRIMMED | combat#12 | upvalue[1].Pitch
UPVALUE TABLE TRIMMED | combat#12 | upvalue[1].Crouching
UPVALUE TABLE TRIMMED | combat#12 | upvalue[1].Twist
UPVALUE TABLE TRIMMED | combat#12 | upvalue[1].AnimCode
UPVALUE TABLE TRIMMED | combat#12 | upvalue[1].HasHelmet
UPVALUE TABLE TRIMMED | combat#12 | upvalue[1].IsDead
UPVALUE FUNCTION | combat#12 owner=ToggleChat | at=upvalue[1].AntiAimEngine.CalculateFreestanding | target=CalculateFreestanding | source=ReplicatedStorage.SharedEngine.ep.z | line=4
UPVALUE TABLE TRIMMED | combat#12 | upvalue[1].AntiAimEngine
UPVALUE TABLE TRIMMED | combat#12 | upvalue[1].HasKevlar
UPVALUE FUNCTION | combat#12 owner=ToggleChat | at=upvalue[1].HvHCombat.CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#12 owner=ToggleChat | at=upvalue[1].HvHCombat.ShiftWeaponTimersForDT | target=ShiftWeaponTimersForDT | source=Players.ink_lov2.PlayerScripts.cf | line=4
UPVALUE TABLE TRIMMED | combat#12 | upvalue[1].HvHCombat
UPVALUE TABLE TRIMMED | combat#12 | upvalue[1].Yaw
UPVALUE TABLE TRIMMED | combat#12 | upvalue[1].FakeLag
UPVALUE TABLE TRIMMED | combat#12 | upvalue[1].WeaponEnum
UPVALUE TABLE TRIMMED | combat#12 | upvalue[1].RemoteRenderTick
UPVALUE TABLE TRIMMED | combat#12 | upvalue[1].RemoteVel
UPVALUE TABLE TRIMMED | combat#12 | upvalue[1]
UPVALUE TABLE TRIMMED | combat#18 | upvalue[1].Pitch
UPVALUE TABLE TRIMMED | combat#18 | upvalue[1].Crouching
UPVALUE TABLE TRIMMED | combat#18 | upvalue[1].Twist
UPVALUE TABLE TRIMMED | combat#18 | upvalue[1].AnimCode
UPVALUE TABLE TRIMMED | combat#18 | upvalue[1].HasHelmet
UPVALUE TABLE TRIMMED | combat#18 | upvalue[1].IsDead
UPVALUE FUNCTION | combat#18 owner=ToggleBuymenu | at=upvalue[1].AntiAimEngine.CalculateFreestanding | target=CalculateFreestanding | source=ReplicatedStorage.SharedEngine.ep.z | line=4
UPVALUE TABLE TRIMMED | combat#18 | upvalue[1].AntiAimEngine
UPVALUE TABLE TRIMMED | combat#18 | upvalue[1].HasKevlar
UPVALUE FUNCTION | combat#18 owner=ToggleBuymenu | at=upvalue[1].HvHCombat.CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#18 owner=ToggleBuymenu | at=upvalue[1].HvHCombat.ShiftWeaponTimersForDT | target=ShiftWeaponTimersForDT | source=Players.ink_lov2.PlayerScripts.cf | line=4
UPVALUE TABLE TRIMMED | combat#18 | upvalue[1].HvHCombat
UPVALUE TABLE TRIMMED | combat#18 | upvalue[1].Yaw
UPVALUE TABLE TRIMMED | combat#18 | upvalue[1].FakeLag
UPVALUE TABLE TRIMMED | combat#18 | upvalue[1].WeaponEnum
UPVALUE TABLE TRIMMED | combat#18 | upvalue[1].RemoteRenderTick
UPVALUE TABLE TRIMMED | combat#18 | upvalue[1].RemoteVel
UPVALUE TABLE TRIMMED | combat#18 | upvalue[1]
UPVALUE TABLE TRIMMED | combat#19 | upvalue[1].Pitch
UPVALUE TABLE TRIMMED | combat#19 | upvalue[1].Crouching
UPVALUE TABLE TRIMMED | combat#19 | upvalue[1].Twist
UPVALUE TABLE TRIMMED | combat#19 | upvalue[1].AnimCode
UPVALUE TABLE TRIMMED | combat#19 | upvalue[1].HasHelmet
UPVALUE TABLE TRIMMED | combat#19 | upvalue[1].IsDead
UPVALUE FUNCTION | combat#19 owner=ToggleTeamSelect | at=upvalue[1].AntiAimEngine.CalculateFreestanding | target=CalculateFreestanding | source=ReplicatedStorage.SharedEngine.ep.z | line=4
UPVALUE TABLE TRIMMED | combat#19 | upvalue[1].AntiAimEngine
UPVALUE TABLE TRIMMED | combat#19 | upvalue[1].HasKevlar
UPVALUE FUNCTION | combat#19 owner=ToggleTeamSelect | at=upvalue[1].HvHCombat.CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#19 owner=ToggleTeamSelect | at=upvalue[1].HvHCombat.ShiftWeaponTimersForDT | target=ShiftWeaponTimersForDT | source=Players.ink_lov2.PlayerScripts.cf | line=4
UPVALUE TABLE TRIMMED | combat#19 | upvalue[1].HvHCombat
UPVALUE TABLE TRIMMED | combat#19 | upvalue[1].Yaw
UPVALUE TABLE TRIMMED | combat#19 | upvalue[1].FakeLag
UPVALUE TABLE TRIMMED | combat#19 | upvalue[1].WeaponEnum
UPVALUE TABLE TRIMMED | combat#19 | upvalue[1].RemoteRenderTick
UPVALUE TABLE TRIMMED | combat#19 | upvalue[1].RemoteVel
UPVALUE TABLE TRIMMED | combat#19 | upvalue[1]
UPVALUE TABLE TRIMMED | combat#20 | upvalue[1].Pitch
UPVALUE TABLE TRIMMED | combat#20 | upvalue[1].Crouching
UPVALUE TABLE TRIMMED | combat#20 | upvalue[1].Twist
UPVALUE TABLE TRIMMED | combat#20 | upvalue[1].AnimCode
UPVALUE TABLE TRIMMED | combat#20 | upvalue[1].HasHelmet
UPVALUE TABLE TRIMMED | combat#20 | upvalue[1].IsDead
UPVALUE FUNCTION | combat#20 owner=ToggleScoreboard | at=upvalue[1].AntiAimEngine.CalculateFreestanding | target=CalculateFreestanding | source=ReplicatedStorage.SharedEngine.ep.z | line=4
UPVALUE TABLE TRIMMED | combat#20 | upvalue[1].AntiAimEngine
UPVALUE TABLE TRIMMED | combat#20 | upvalue[1].HasKevlar
UPVALUE FUNCTION | combat#20 owner=ToggleScoreboard | at=upvalue[1].HvHCombat.CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#20 owner=ToggleScoreboard | at=upvalue[1].HvHCombat.ShiftWeaponTimersForDT | target=ShiftWeaponTimersForDT | source=Players.ink_lov2.PlayerScripts.cf | line=4
UPVALUE TABLE TRIMMED | combat#20 | upvalue[1].HvHCombat
UPVALUE TABLE TRIMMED | combat#20 | upvalue[1].Yaw
UPVALUE TABLE TRIMMED | combat#20 | upvalue[1].FakeLag
UPVALUE TABLE TRIMMED | combat#20 | upvalue[1].WeaponEnum
UPVALUE TABLE TRIMMED | combat#20 | upvalue[1].RemoteRenderTick
UPVALUE TABLE TRIMMED | combat#20 | upvalue[1].RemoteVel
UPVALUE TABLE TRIMMED | combat#20 | upvalue[1]
UPVALUE FUNCTION | combat#21 owner=GetHvHCombat | at=upvalue[1].CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#21 owner=GetHvHCombat | at=upvalue[1].ShiftWeaponTimersForDT | target=ShiftWeaponTimersForDT | source=Players.ink_lov2.PlayerScripts.cf | line=4
UPVALUE FUNCTION | combat#21 owner=GetHvHCombat | at=upvalue[1].RageEngine.GetNextShotId | target=GetNextShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#21 owner=GetHvHCombat | at=upvalue[1].RageEngine.CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#21 owner=GetHvHCombat | at=upvalue[1].RageEngine.GetLastShotData | target=GetLastShotData | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#21 owner=GetHvHCombat | at=upvalue[1].RageEngine.FireAimbotEvent | target=FireAimbotEvent | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#21 owner=GetHvHCombat | at=upvalue[1].RageEngine.GetLastShotId | target=GetLastShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE TABLE TRIMMED | combat#21 | upvalue[1].RageEngine
UPVALUE TABLE TRIMMED | combat#21 | upvalue[1]
UPVALUE TABLE TRIMMED | combat#29 | upvalue[4].Pitch
UPVALUE TABLE TRIMMED | combat#29 | upvalue[4].Crouching
UPVALUE TABLE TRIMMED | combat#29 | upvalue[4].Twist
UPVALUE TABLE TRIMMED | combat#29 | upvalue[4].AnimCode
UPVALUE TABLE TRIMMED | combat#29 | upvalue[4].HasHelmet
UPVALUE TABLE TRIMMED | combat#29 | upvalue[4].IsDead
UPVALUE FUNCTION | combat#29 owner=IsDead | at=upvalue[4].AntiAimEngine.CalculateFreestanding | target=CalculateFreestanding | source=ReplicatedStorage.SharedEngine.ep.z | line=4
UPVALUE TABLE TRIMMED | combat#29 | upvalue[4].AntiAimEngine
UPVALUE TABLE TRIMMED | combat#29 | upvalue[4].HasKevlar
UPVALUE FUNCTION | combat#29 owner=IsDead | at=upvalue[4].HvHCombat.CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#29 owner=IsDead | at=upvalue[4].HvHCombat.ShiftWeaponTimersForDT | target=ShiftWeaponTimersForDT | source=Players.ink_lov2.PlayerScripts.cf | line=4
UPVALUE TABLE TRIMMED | combat#29 | upvalue[4].HvHCombat
UPVALUE TABLE TRIMMED | combat#29 | upvalue[4].Yaw
UPVALUE TABLE TRIMMED | combat#29 | upvalue[4].FakeLag
UPVALUE TABLE TRIMMED | combat#29 | upvalue[4].WeaponEnum
UPVALUE TABLE TRIMMED | combat#29 | upvalue[4].RemoteRenderTick
UPVALUE TABLE TRIMMED | combat#29 | upvalue[4].RemoteVel
UPVALUE TABLE TRIMMED | combat#29 | upvalue[4]
UPVALUE FUNCTION | combat#31 owner=GetEffectiveVelocity | at=upvalue[5].CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#31 owner=GetEffectiveVelocity | at=upvalue[5].ShiftWeaponTimersForDT | target=ShiftWeaponTimersForDT | source=Players.ink_lov2.PlayerScripts.cf | line=4
UPVALUE FUNCTION | combat#31 owner=GetEffectiveVelocity | at=upvalue[5].RageEngine.GetNextShotId | target=GetNextShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#31 owner=GetEffectiveVelocity | at=upvalue[5].RageEngine.CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#31 owner=GetEffectiveVelocity | at=upvalue[5].RageEngine.GetLastShotData | target=GetLastShotData | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#31 owner=GetEffectiveVelocity | at=upvalue[5].RageEngine.FireAimbotEvent | target=FireAimbotEvent | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#31 owner=GetEffectiveVelocity | at=upvalue[5].RageEngine.GetLastShotId | target=GetLastShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE TABLE TRIMMED | combat#31 | upvalue[5].RageEngine
UPVALUE TABLE TRIMMED | combat#31 | upvalue[5]
UPVALUE FUNCTION | combat#32 owner= | at=upvalue[4].DropPlayerWeapons | target=DropPlayerWeapons | source=ReplicatedStorage.SharedEngine.fs | line=4
UPVALUE FUNCTION | combat#32 owner= | at=upvalue[6].CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#32 owner= | at=upvalue[6].ShiftWeaponTimersForDT | target=ShiftWeaponTimersForDT | source=Players.ink_lov2.PlayerScripts.cf | line=4
UPVALUE FUNCTION | combat#32 owner= | at=upvalue[6].RageEngine.GetNextShotId | target=GetNextShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#32 owner= | at=upvalue[6].RageEngine.CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#32 owner= | at=upvalue[6].RageEngine.GetLastShotData | target=GetLastShotData | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#32 owner= | at=upvalue[6].RageEngine.FireAimbotEvent | target=FireAimbotEvent | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#32 owner= | at=upvalue[6].RageEngine.GetLastShotId | target=GetLastShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE TABLE TRIMMED | combat#32 | upvalue[6].RageEngine
UPVALUE TABLE TRIMMED | combat#32 | upvalue[6]
UPVALUE FUNCTION | combat#32 owner= | at=upvalue[17].OnSnapshot | target=OnSnapshot | source=ReplicatedStorage.SharedEngine.ev.dd.u | line=4
UPVALUE TABLE TRIMMED | combat#32 | upvalue[31].Pitch
UPVALUE TABLE TRIMMED | combat#32 | upvalue[31].Crouching
UPVALUE TABLE TRIMMED | combat#32 | upvalue[31].Twist
UPVALUE TABLE TRIMMED | combat#32 | upvalue[31].AnimCode
UPVALUE TABLE TRIMMED | combat#32 | upvalue[31].HasHelmet
UPVALUE TABLE TRIMMED | combat#32 | upvalue[31].IsDead
UPVALUE FUNCTION | combat#32 owner= | at=upvalue[31].AntiAimEngine.CalculateFreestanding | target=CalculateFreestanding | source=ReplicatedStorage.SharedEngine.ep.z | line=4
UPVALUE TABLE TRIMMED | combat#32 | upvalue[31].AntiAimEngine
UPVALUE TABLE TRIMMED | combat#32 | upvalue[31].HasKevlar
UPVALUE FUNCTION | combat#32 owner= | at=upvalue[31].HvHCombat.CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#32 owner= | at=upvalue[31].HvHCombat.ShiftWeaponTimersForDT | target=ShiftWeaponTimersForDT | source=Players.ink_lov2.PlayerScripts.cf | line=4
UPVALUE TABLE TRIMMED | combat#32 | upvalue[31].HvHCombat
UPVALUE TABLE TRIMMED | combat#32 | upvalue[31].Yaw
UPVALUE TABLE TRIMMED | combat#32 | upvalue[31].FakeLag
UPVALUE TABLE TRIMMED | combat#32 | upvalue[31].WeaponEnum
UPVALUE TABLE TRIMMED | combat#32 | upvalue[31].RemoteRenderTick
UPVALUE TABLE TRIMMED | combat#32 | upvalue[31].RemoteVel
UPVALUE TABLE TRIMMED | combat#32 | upvalue[31]
UPVALUE FUNCTION | combat#32 owner= | at=upvalue[57].HvHCombat.CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#32 owner= | at=upvalue[57].HvHCombat.ShiftWeaponTimersForDT | target=ShiftWeaponTimersForDT | source=Players.ink_lov2.PlayerScripts.cf | line=4
UPVALUE TABLE TRIMMED | combat#32 | upvalue[57].HvHCombat
UPVALUE FUNCTION | combat#32 owner= | at=upvalue[57].CalculateFreestanding | target=CalculateFreestanding | source=ReplicatedStorage.SharedEngine.ep.z | line=4
UPVALUE TABLE TRIMMED | combat#32 | upvalue[57]
UPVALUE FUNCTION | combat#32 owner= | at=upvalue[65].SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#32 owner= | at=upvalue[65].GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#32 owner= | at=upvalue[65].AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#32 owner= | at=upvalue[76].SnapshotPose | target=SnapshotPose | source=ReplicatedStorage.SharedEngine.b | line=4
UPVALUE FUNCTION | combat#32 owner= | at=upvalue[79].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#32 owner= | at=upvalue[79].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#32 owner= | at=upvalue[79].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#32 owner= | at=upvalue[79].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#32 owner= | at=upvalue[79].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#32 owner= | at=upvalue[79].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#32 owner= | at=upvalue[79].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#32 owner= | at=upvalue[79].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#32 owner= | at=upvalue[79].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#32 owner= | at=upvalue[79].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#32 owner= | at=upvalue[79].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#32 owner= | at=upvalue[79].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#32 owner= | at=upvalue[79].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#32 owner= | at=upvalue[79].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#32 owner= | at=upvalue[79].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#32 owner= | at=upvalue[79].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#32 owner= | at=upvalue[79].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#32 owner= | at=upvalue[79].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#32 owner= | at=upvalue[79].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#32 owner= | at=upvalue[79].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#32 owner= | at=upvalue[79].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#32 owner= | at=upvalue[79].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#32 owner= | at=upvalue[79].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#32 owner= | at=upvalue[79].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#32 owner= | at=upvalue[79].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#32 owner= | at=upvalue[79].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#32 owner= | at=upvalue[79].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#32 owner= | at=upvalue[79].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#32 owner= | at=upvalue[79].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#32 owner= | at=upvalue[79].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#32 owner= | at=upvalue[86].ResolveWeaponPrefix | target=ResolveWeaponPrefix | source=Players.ink_lov2.PlayerScripts.cf | line=4
UPVALUE FUNCTION | combat#32 owner= | at=upvalue[87].PushSnapshot | target=PushSnapshot | source=ReplicatedStorage.SharedEngine.ev.dd.dh | line=4
UPVALUE FUNCTION | combat#32 owner= | at=upvalue[88].GetNextShotId | target=GetNextShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#32 owner= | at=upvalue[88].CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE TABLE TRIMMED | combat#32 | upvalue[88].PlistData
UPVALUE FUNCTION | combat#32 owner= | at=upvalue[88].GetLastShotData | target=GetLastShotData | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#32 owner= | at=upvalue[88].FireAimbotEvent | target=FireAimbotEvent | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#32 owner= | at=upvalue[88].GetLastShotId | target=GetLastShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE TABLE TRIMMED | combat#32 | upvalue[88]
UPVALUE FUNCTION | combat#33 owner= | at=upvalue[2].OnSnapshot | target=OnSnapshot | source=ReplicatedStorage.SharedEngine.ev.dd.u | line=4
UPVALUE TABLE TRIMMED | combat#33 | upvalue[6].Pitch
UPVALUE TABLE TRIMMED | combat#33 | upvalue[6].Crouching
UPVALUE TABLE TRIMMED | combat#33 | upvalue[6].Twist
UPVALUE TABLE TRIMMED | combat#33 | upvalue[6].AnimCode
UPVALUE TABLE TRIMMED | combat#33 | upvalue[6].HasHelmet
UPVALUE TABLE TRIMMED | combat#33 | upvalue[6].IsDead
UPVALUE FUNCTION | combat#33 owner= | at=upvalue[6].AntiAimEngine.CalculateFreestanding | target=CalculateFreestanding | source=ReplicatedStorage.SharedEngine.ep.z | line=4
UPVALUE TABLE TRIMMED | combat#33 | upvalue[6].AntiAimEngine
UPVALUE TABLE TRIMMED | combat#33 | upvalue[6].HasKevlar
UPVALUE FUNCTION | combat#33 owner= | at=upvalue[6].HvHCombat.CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#33 owner= | at=upvalue[6].HvHCombat.ShiftWeaponTimersForDT | target=ShiftWeaponTimersForDT | source=Players.ink_lov2.PlayerScripts.cf | line=4
UPVALUE TABLE TRIMMED | combat#33 | upvalue[6].HvHCombat
UPVALUE TABLE TRIMMED | combat#33 | upvalue[6].Yaw
UPVALUE TABLE TRIMMED | combat#33 | upvalue[6].FakeLag
UPVALUE TABLE TRIMMED | combat#33 | upvalue[6].WeaponEnum
UPVALUE TABLE TRIMMED | combat#33 | upvalue[6].RemoteRenderTick
UPVALUE TABLE TRIMMED | combat#33 | upvalue[6].RemoteVel
UPVALUE TABLE TRIMMED | combat#33 | upvalue[6]
UPVALUE FUNCTION | combat#33 owner= | at=upvalue[16].CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#33 owner= | at=upvalue[16].ShiftWeaponTimersForDT | target=ShiftWeaponTimersForDT | source=Players.ink_lov2.PlayerScripts.cf | line=4
UPVALUE FUNCTION | combat#33 owner= | at=upvalue[16].RageEngine.GetNextShotId | target=GetNextShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#33 owner= | at=upvalue[16].RageEngine.CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#33 owner= | at=upvalue[16].RageEngine.GetLastShotData | target=GetLastShotData | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#33 owner= | at=upvalue[16].RageEngine.FireAimbotEvent | target=FireAimbotEvent | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#33 owner= | at=upvalue[16].RageEngine.GetLastShotId | target=GetLastShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE TABLE TRIMMED | combat#33 | upvalue[16].RageEngine
UPVALUE TABLE TRIMMED | combat#33 | upvalue[16]
UPVALUE TABLE TRIMMED | combat#33 | upvalue[57]
UPVALUE TABLE TRIMMED | combat#33 | upvalue[59]
UPVALUE FUNCTION | combat#33 owner= | at=upvalue[63].GetRandomLadderSoundInstance | target=GetRandomLadderSoundInstance | source=ReplicatedStorage.SharedEngine.v | line=4
UPVALUE FUNCTION | combat#33 owner= | at=upvalue[63].GetRandomSoundInstance | target=GetRandomSoundInstance | source=ReplicatedStorage.SharedEngine.v | line=4
UPVALUE FUNCTION | combat#33 owner= | at=upvalue[63].GetRandomSound | target=GetRandomSound | source=ReplicatedStorage.SharedEngine.v | line=4
UPVALUE FUNCTION | combat#33 owner= | at=upvalue[65].ShouldUnscopeAfterShot | target=ShouldUnscopeAfterShot | source=ReplicatedStorage.SharedEngine.eh | line=4
UPVALUE FUNCTION | combat#33 owner= | at=upvalue[75].SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#33 owner= | at=upvalue[75].GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#33 owner= | at=upvalue[75].AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#33 owner= | at=upvalue[78].HvHCombat.CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#33 owner= | at=upvalue[78].HvHCombat.ShiftWeaponTimersForDT | target=ShiftWeaponTimersForDT | source=Players.ink_lov2.PlayerScripts.cf | line=4
UPVALUE TABLE TRIMMED | combat#33 | upvalue[78].HvHCombat
UPVALUE FUNCTION | combat#33 owner= | at=upvalue[78].CalculateFreestanding | target=CalculateFreestanding | source=ReplicatedStorage.SharedEngine.ep.z | line=4
UPVALUE TABLE TRIMMED | combat#33 | upvalue[78]
UPVALUE TABLE TRIMMED | combat#34 | upvalue[4].Pitch
UPVALUE TABLE TRIMMED | combat#34 | upvalue[4].Crouching
UPVALUE TABLE TRIMMED | combat#34 | upvalue[4].Twist
UPVALUE TABLE TRIMMED | combat#34 | upvalue[4].AnimCode
UPVALUE TABLE TRIMMED | combat#34 | upvalue[4].HasHelmet
UPVALUE TABLE TRIMMED | combat#34 | upvalue[4].IsDead
UPVALUE FUNCTION | combat#34 owner= | at=upvalue[4].AntiAimEngine.CalculateFreestanding | target=CalculateFreestanding | source=ReplicatedStorage.SharedEngine.ep.z | line=4
UPVALUE TABLE TRIMMED | combat#34 | upvalue[4].AntiAimEngine
UPVALUE TABLE TRIMMED | combat#34 | upvalue[4].HasKevlar
UPVALUE FUNCTION | combat#34 owner= | at=upvalue[4].HvHCombat.CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#34 owner= | at=upvalue[4].HvHCombat.ShiftWeaponTimersForDT | target=ShiftWeaponTimersForDT | source=Players.ink_lov2.PlayerScripts.cf | line=4
UPVALUE TABLE TRIMMED | combat#34 | upvalue[4].HvHCombat
UPVALUE TABLE TRIMMED | combat#34 | upvalue[4].Yaw
UPVALUE TABLE TRIMMED | combat#34 | upvalue[4].FakeLag
UPVALUE TABLE TRIMMED | combat#34 | upvalue[4].WeaponEnum
UPVALUE TABLE TRIMMED | combat#34 | upvalue[4].RemoteRenderTick
UPVALUE TABLE TRIMMED | combat#34 | upvalue[4].RemoteVel
UPVALUE TABLE TRIMMED | combat#34 | upvalue[4]
UPVALUE FUNCTION | combat#34 owner= | at=upvalue[5].CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#34 owner= | at=upvalue[5].ShiftWeaponTimersForDT | target=ShiftWeaponTimersForDT | source=Players.ink_lov2.PlayerScripts.cf | line=4
UPVALUE FUNCTION | combat#34 owner= | at=upvalue[5].RageEngine.GetNextShotId | target=GetNextShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#34 owner= | at=upvalue[5].RageEngine.CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#34 owner= | at=upvalue[5].RageEngine.GetLastShotData | target=GetLastShotData | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#34 owner= | at=upvalue[5].RageEngine.FireAimbotEvent | target=FireAimbotEvent | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#34 owner= | at=upvalue[5].RageEngine.GetLastShotId | target=GetLastShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE TABLE TRIMMED | combat#34 | upvalue[5].RageEngine
UPVALUE TABLE TRIMMED | combat#34 | upvalue[5]
UPVALUE FUNCTION | combat#34 owner= | at=upvalue[19].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#34 owner= | at=upvalue[19].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#34 owner= | at=upvalue[19].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#34 owner= | at=upvalue[19].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#34 owner= | at=upvalue[19].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#34 owner= | at=upvalue[19].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#34 owner= | at=upvalue[19].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#34 owner= | at=upvalue[19].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#34 owner= | at=upvalue[19].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#34 owner= | at=upvalue[19].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#34 owner= | at=upvalue[19].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#34 owner= | at=upvalue[19].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#34 owner= | at=upvalue[19].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#34 owner= | at=upvalue[19].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#34 owner= | at=upvalue[19].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#34 owner= | at=upvalue[19].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#34 owner= | at=upvalue[19].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#34 owner= | at=upvalue[19].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#34 owner= | at=upvalue[19].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#34 owner= | at=upvalue[19].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#34 owner= | at=upvalue[19].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#34 owner= | at=upvalue[19].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#34 owner= | at=upvalue[19].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#34 owner= | at=upvalue[19].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#34 owner= | at=upvalue[19].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#34 owner= | at=upvalue[19].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#34 owner= | at=upvalue[19].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#34 owner= | at=upvalue[19].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#34 owner= | at=upvalue[19].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#34 owner= | at=upvalue[19].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#34 owner= | at=upvalue[21].GetNextShotId | target=GetNextShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#34 owner= | at=upvalue[21].CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE TABLE TRIMMED | combat#34 | upvalue[21].PlistData
UPVALUE FUNCTION | combat#34 owner= | at=upvalue[21].GetLastShotData | target=GetLastShotData | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#34 owner= | at=upvalue[21].FireAimbotEvent | target=FireAimbotEvent | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#34 owner= | at=upvalue[21].GetLastShotId | target=GetLastShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE TABLE TRIMMED | combat#34 | upvalue[21]
UPVALUE FUNCTION | combat#34 owner= | at=upvalue[28].TestBulletHit | target=TestBulletHit | source=ReplicatedStorage.SharedEngine.bo | line=4
UPVALUE FUNCTION | combat#34 owner= | at=upvalue[49].ShouldUnscopeAfterShot | target=ShouldUnscopeAfterShot | source=ReplicatedStorage.SharedEngine.eh | line=4
UPVALUE FUNCTION | combat#34 owner= | at=upvalue[59] | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#35 owner=YI | at=upvalue[2].CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#35 owner=YI | at=upvalue[2].ShiftWeaponTimersForDT | target=ShiftWeaponTimersForDT | source=Players.ink_lov2.PlayerScripts.cf | line=4
UPVALUE FUNCTION | combat#35 owner=YI | at=upvalue[2].RageEngine.GetNextShotId | target=GetNextShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#35 owner=YI | at=upvalue[2].RageEngine.CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#35 owner=YI | at=upvalue[2].RageEngine.GetLastShotData | target=GetLastShotData | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#35 owner=YI | at=upvalue[2].RageEngine.FireAimbotEvent | target=FireAimbotEvent | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#35 owner=YI | at=upvalue[2].RageEngine.GetLastShotId | target=GetLastShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE TABLE TRIMMED | combat#35 | upvalue[2].RageEngine
UPVALUE TABLE TRIMMED | combat#35 | upvalue[2]
UPVALUE FUNCTION | combat#35 owner=YI | at=upvalue[17].SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#35 owner=YI | at=upvalue[17].GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#35 owner=YI | at=upvalue[17].AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#35 owner=YI | at=upvalue[19] | target=SendWeaponAction | source=ReplicatedStorage.SharedEngine.df | line=4
UPVALUE FUNCTION | combat#35 owner=YI | at=upvalue[27].ShouldUnscopeAfterShot | target=ShouldUnscopeAfterShot | source=ReplicatedStorage.SharedEngine.eh | line=4
UPVALUE FUNCTION | combat#35 owner=YI | at=upvalue[35].TestBulletHit | target=TestBulletHit | source=ReplicatedStorage.SharedEngine.bo | line=4
UPVALUE TABLE TRIMMED | combat#35 | upvalue[38].Pitch
UPVALUE TABLE TRIMMED | combat#35 | upvalue[38].Crouching
UPVALUE TABLE TRIMMED | combat#35 | upvalue[38].Twist
UPVALUE TABLE TRIMMED | combat#35 | upvalue[38].AnimCode
UPVALUE TABLE TRIMMED | combat#35 | upvalue[38].HasHelmet
UPVALUE TABLE TRIMMED | combat#35 | upvalue[38].IsDead
UPVALUE FUNCTION | combat#35 owner=YI | at=upvalue[38].AntiAimEngine.CalculateFreestanding | target=CalculateFreestanding | source=ReplicatedStorage.SharedEngine.ep.z | line=4
UPVALUE TABLE TRIMMED | combat#35 | upvalue[38].AntiAimEngine
UPVALUE TABLE TRIMMED | combat#35 | upvalue[38].HasKevlar
UPVALUE FUNCTION | combat#35 owner=YI | at=upvalue[38].HvHCombat.CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#35 owner=YI | at=upvalue[38].HvHCombat.ShiftWeaponTimersForDT | target=ShiftWeaponTimersForDT | source=Players.ink_lov2.PlayerScripts.cf | line=4
UPVALUE TABLE TRIMMED | combat#35 | upvalue[38].HvHCombat
UPVALUE TABLE TRIMMED | combat#35 | upvalue[38].Yaw
UPVALUE TABLE TRIMMED | combat#35 | upvalue[38].FakeLag
UPVALUE TABLE TRIMMED | combat#35 | upvalue[38].WeaponEnum
UPVALUE TABLE TRIMMED | combat#35 | upvalue[38].RemoteRenderTick
UPVALUE TABLE TRIMMED | combat#35 | upvalue[38].RemoteVel
UPVALUE TABLE TRIMMED | combat#35 | upvalue[38]
UPVALUE FUNCTION | combat#35 owner=YI | at=upvalue[40].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#35 owner=YI | at=upvalue[40].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#35 owner=YI | at=upvalue[40].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#35 owner=YI | at=upvalue[40].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#35 owner=YI | at=upvalue[40].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#35 owner=YI | at=upvalue[40].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#35 owner=YI | at=upvalue[40].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#35 owner=YI | at=upvalue[40].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#35 owner=YI | at=upvalue[40].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#35 owner=YI | at=upvalue[40].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#35 owner=YI | at=upvalue[40].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#35 owner=YI | at=upvalue[40].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#35 owner=YI | at=upvalue[40].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#35 owner=YI | at=upvalue[40].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#35 owner=YI | at=upvalue[40].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#35 owner=YI | at=upvalue[40].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#35 owner=YI | at=upvalue[40].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#35 owner=YI | at=upvalue[40].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#35 owner=YI | at=upvalue[40].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#35 owner=YI | at=upvalue[40].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#35 owner=YI | at=upvalue[40].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#35 owner=YI | at=upvalue[40].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#35 owner=YI | at=upvalue[40].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#35 owner=YI | at=upvalue[40].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#35 owner=YI | at=upvalue[40].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#35 owner=YI | at=upvalue[40].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#35 owner=YI | at=upvalue[40].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#35 owner=YI | at=upvalue[40].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#35 owner=YI | at=upvalue[40].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#35 owner=YI | at=upvalue[40].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#35 owner=YI | at=upvalue[42].GetNextShotId | target=GetNextShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#35 owner=YI | at=upvalue[42].CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE TABLE TRIMMED | combat#35 | upvalue[42].PlistData
UPVALUE FUNCTION | combat#35 owner=YI | at=upvalue[42].GetLastShotData | target=GetLastShotData | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#35 owner=YI | at=upvalue[42].FireAimbotEvent | target=FireAimbotEvent | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#35 owner=YI | at=upvalue[42].GetLastShotId | target=GetLastShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE TABLE TRIMMED | combat#35 | upvalue[42]
UPVALUE FUNCTION | combat#35 owner=YI | at=upvalue[51].EvaluateAndPredictGunShot | target=EvaluateAndPredictGunShot | source=ReplicatedStorage.SharedEngine.az | line=4
UPVALUE FUNCTION | combat#35 owner=YI | at=upvalue[55].ShowClientShot | target=ShowClientShot | source=ReplicatedStorage.SharedEngine.av.fy | line=4
UPVALUE FUNCTION | combat#35 owner=YI | at=upvalue[55].ShowServerShot | target=ShowServerShot | source=ReplicatedStorage.SharedEngine.av.fy | line=4
UPVALUE FUNCTION | combat#35 owner=YI | at=upvalue[55].CreateBulletHole | target=CreateBulletHole | source=ReplicatedStorage.SharedEngine.av.fy | line=4
UPVALUE FUNCTION | combat#35 owner=YI | at=upvalue[55].CorrectBulletImpact | target=CorrectBulletImpact | source=ReplicatedStorage.SharedEngine.av.fe | line=4
UPVALUE FUNCTION | combat#38 owner=g | at=upvalue[2].CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#38 owner=g | at=upvalue[2].ShiftWeaponTimersForDT | target=ShiftWeaponTimersForDT | source=Players.ink_lov2.PlayerScripts.cf | line=4
UPVALUE FUNCTION | combat#38 owner=g | at=upvalue[2].RageEngine.GetNextShotId | target=GetNextShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#38 owner=g | at=upvalue[2].RageEngine.CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#38 owner=g | at=upvalue[2].RageEngine.GetLastShotData | target=GetLastShotData | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#38 owner=g | at=upvalue[2].RageEngine.FireAimbotEvent | target=FireAimbotEvent | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#38 owner=g | at=upvalue[2].RageEngine.GetLastShotId | target=GetLastShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE TABLE TRIMMED | combat#38 | upvalue[2].RageEngine
UPVALUE TABLE TRIMMED | combat#38 | upvalue[2]
UPVALUE FUNCTION | combat#38 owner=g | at=upvalue[3].HvHCombat.CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#38 owner=g | at=upvalue[3].HvHCombat.ShiftWeaponTimersForDT | target=ShiftWeaponTimersForDT | source=Players.ink_lov2.PlayerScripts.cf | line=4
UPVALUE TABLE TRIMMED | combat#38 | upvalue[3].HvHCombat
UPVALUE FUNCTION | combat#38 owner=g | at=upvalue[3].CalculateFreestanding | target=CalculateFreestanding | source=ReplicatedStorage.SharedEngine.ep.z | line=4
UPVALUE TABLE TRIMMED | combat#38 | upvalue[3]
UPVALUE TABLE TRIMMED | combat#38 | upvalue[4].Pitch
UPVALUE TABLE TRIMMED | combat#38 | upvalue[4].Crouching
UPVALUE TABLE TRIMMED | combat#38 | upvalue[4].Twist
UPVALUE TABLE TRIMMED | combat#38 | upvalue[4].AnimCode
UPVALUE TABLE TRIMMED | combat#38 | upvalue[4].HasHelmet
UPVALUE TABLE TRIMMED | combat#38 | upvalue[4].IsDead
UPVALUE FUNCTION | combat#38 owner=g | at=upvalue[4].AntiAimEngine.CalculateFreestanding | target=CalculateFreestanding | source=ReplicatedStorage.SharedEngine.ep.z | line=4
UPVALUE TABLE TRIMMED | combat#38 | upvalue[4].AntiAimEngine
UPVALUE TABLE TRIMMED | combat#38 | upvalue[4].HasKevlar
UPVALUE FUNCTION | combat#38 owner=g | at=upvalue[4].HvHCombat.CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#38 owner=g | at=upvalue[4].HvHCombat.ShiftWeaponTimersForDT | target=ShiftWeaponTimersForDT | source=Players.ink_lov2.PlayerScripts.cf | line=4
UPVALUE TABLE TRIMMED | combat#38 | upvalue[4].HvHCombat
UPVALUE TABLE TRIMMED | combat#38 | upvalue[4].Yaw
UPVALUE TABLE TRIMMED | combat#38 | upvalue[4].FakeLag
UPVALUE TABLE TRIMMED | combat#38 | upvalue[4].WeaponEnum
UPVALUE TABLE TRIMMED | combat#38 | upvalue[4].RemoteRenderTick
UPVALUE TABLE TRIMMED | combat#38 | upvalue[4].RemoteVel
UPVALUE TABLE TRIMMED | combat#38 | upvalue[4]
UPVALUE FUNCTION | combat#39 owner= | at=upvalue[2].HvHCombat.CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#39 owner= | at=upvalue[2].HvHCombat.ShiftWeaponTimersForDT | target=ShiftWeaponTimersForDT | source=Players.ink_lov2.PlayerScripts.cf | line=4
UPVALUE TABLE TRIMMED | combat#39 | upvalue[2].HvHCombat
UPVALUE FUNCTION | combat#39 owner= | at=upvalue[2].CalculateFreestanding | target=CalculateFreestanding | source=ReplicatedStorage.SharedEngine.ep.z | line=4
UPVALUE TABLE TRIMMED | combat#39 | upvalue[2]
UPVALUE FUNCTION | combat#39 owner= | at=upvalue[3].CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#39 owner= | at=upvalue[3].ShiftWeaponTimersForDT | target=ShiftWeaponTimersForDT | source=Players.ink_lov2.PlayerScripts.cf | line=4
UPVALUE FUNCTION | combat#39 owner= | at=upvalue[3].RageEngine.GetNextShotId | target=GetNextShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#39 owner= | at=upvalue[3].RageEngine.CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#39 owner= | at=upvalue[3].RageEngine.GetLastShotData | target=GetLastShotData | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#39 owner= | at=upvalue[3].RageEngine.FireAimbotEvent | target=FireAimbotEvent | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#39 owner= | at=upvalue[3].RageEngine.GetLastShotId | target=GetLastShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE TABLE TRIMMED | combat#39 | upvalue[3].RageEngine
UPVALUE TABLE TRIMMED | combat#39 | upvalue[3]
UPVALUE TABLE TRIMMED | combat#39 | upvalue[4].Pitch
UPVALUE TABLE TRIMMED | combat#39 | upvalue[4].Crouching
UPVALUE TABLE TRIMMED | combat#39 | upvalue[4].Twist
UPVALUE TABLE TRIMMED | combat#39 | upvalue[4].AnimCode
UPVALUE TABLE TRIMMED | combat#39 | upvalue[4].HasHelmet
UPVALUE TABLE TRIMMED | combat#39 | upvalue[4].IsDead
UPVALUE FUNCTION | combat#39 owner= | at=upvalue[4].AntiAimEngine.CalculateFreestanding | target=CalculateFreestanding | source=ReplicatedStorage.SharedEngine.ep.z | line=4
UPVALUE TABLE TRIMMED | combat#39 | upvalue[4].AntiAimEngine
UPVALUE TABLE TRIMMED | combat#39 | upvalue[4].HasKevlar
UPVALUE FUNCTION | combat#39 owner= | at=upvalue[4].HvHCombat.CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#39 owner= | at=upvalue[4].HvHCombat.ShiftWeaponTimersForDT | target=ShiftWeaponTimersForDT | source=Players.ink_lov2.PlayerScripts.cf | line=4
UPVALUE TABLE TRIMMED | combat#39 | upvalue[4].HvHCombat
UPVALUE TABLE TRIMMED | combat#39 | upvalue[4].Yaw
UPVALUE TABLE TRIMMED | combat#39 | upvalue[4].FakeLag
UPVALUE TABLE TRIMMED | combat#39 | upvalue[4].WeaponEnum
UPVALUE TABLE TRIMMED | combat#39 | upvalue[4].RemoteRenderTick
UPVALUE TABLE TRIMMED | combat#39 | upvalue[4].RemoteVel
UPVALUE TABLE TRIMMED | combat#39 | upvalue[4]
UPVALUE FUNCTION | combat#40 owner=Ye | at=upvalue[1].CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#40 owner=Ye | at=upvalue[1].ShiftWeaponTimersForDT | target=ShiftWeaponTimersForDT | source=Players.ink_lov2.PlayerScripts.cf | line=4
UPVALUE FUNCTION | combat#40 owner=Ye | at=upvalue[1].RageEngine.GetNextShotId | target=GetNextShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#40 owner=Ye | at=upvalue[1].RageEngine.CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#40 owner=Ye | at=upvalue[1].RageEngine.GetLastShotData | target=GetLastShotData | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#40 owner=Ye | at=upvalue[1].RageEngine.FireAimbotEvent | target=FireAimbotEvent | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#40 owner=Ye | at=upvalue[1].RageEngine.GetLastShotId | target=GetLastShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE TABLE TRIMMED | combat#40 | upvalue[1].RageEngine
UPVALUE TABLE TRIMMED | combat#40 | upvalue[1]
UPVALUE FUNCTION | combat#40 owner=Ye | at=upvalue[2].OnSnapshot | target=OnSnapshot | source=ReplicatedStorage.SharedEngine.ev.dd.u | line=4
UPVALUE TABLE TRIMMED | combat#40 | upvalue[4]
UPVALUE TABLE TRIMMED | combat#41 | upvalue[4].Pitch
UPVALUE TABLE TRIMMED | combat#41 | upvalue[4].Crouching
UPVALUE TABLE TRIMMED | combat#41 | upvalue[4].Twist
UPVALUE TABLE TRIMMED | combat#41 | upvalue[4].AnimCode
UPVALUE TABLE TRIMMED | combat#41 | upvalue[4].HasHelmet
UPVALUE TABLE TRIMMED | combat#41 | upvalue[4].IsDead
UPVALUE FUNCTION | combat#41 owner=Ya | at=upvalue[4].AntiAimEngine.CalculateFreestanding | target=CalculateFreestanding | source=ReplicatedStorage.SharedEngine.ep.z | line=4
UPVALUE TABLE TRIMMED | combat#41 | upvalue[4].AntiAimEngine
UPVALUE TABLE TRIMMED | combat#41 | upvalue[4].HasKevlar
UPVALUE FUNCTION | combat#41 owner=Ya | at=upvalue[4].HvHCombat.CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#41 owner=Ya | at=upvalue[4].HvHCombat.ShiftWeaponTimersForDT | target=ShiftWeaponTimersForDT | source=Players.ink_lov2.PlayerScripts.cf | line=4
UPVALUE TABLE TRIMMED | combat#41 | upvalue[4].HvHCombat
UPVALUE TABLE TRIMMED | combat#41 | upvalue[4].Yaw
UPVALUE TABLE TRIMMED | combat#41 | upvalue[4].FakeLag
UPVALUE TABLE TRIMMED | combat#41 | upvalue[4].WeaponEnum
UPVALUE TABLE TRIMMED | combat#41 | upvalue[4].RemoteRenderTick
UPVALUE TABLE TRIMMED | combat#41 | upvalue[4].RemoteVel
UPVALUE TABLE TRIMMED | combat#41 | upvalue[4]
UPVALUE FUNCTION | combat#42 owner=o | at=upvalue[1].CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#42 owner=o | at=upvalue[1].ShiftWeaponTimersForDT | target=ShiftWeaponTimersForDT | source=Players.ink_lov2.PlayerScripts.cf | line=4
UPVALUE FUNCTION | combat#42 owner=o | at=upvalue[1].RageEngine.GetNextShotId | target=GetNextShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#42 owner=o | at=upvalue[1].RageEngine.CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#42 owner=o | at=upvalue[1].RageEngine.GetLastShotData | target=GetLastShotData | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#42 owner=o | at=upvalue[1].RageEngine.FireAimbotEvent | target=FireAimbotEvent | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#42 owner=o | at=upvalue[1].RageEngine.GetLastShotId | target=GetLastShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE TABLE TRIMMED | combat#42 | upvalue[1].RageEngine
UPVALUE TABLE TRIMMED | combat#42 | upvalue[1]
UPVALUE FUNCTION | combat#42 owner=o | at=upvalue[2].HvHCombat.CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#42 owner=o | at=upvalue[2].HvHCombat.ShiftWeaponTimersForDT | target=ShiftWeaponTimersForDT | source=Players.ink_lov2.PlayerScripts.cf | line=4
UPVALUE TABLE TRIMMED | combat#42 | upvalue[2].HvHCombat
UPVALUE FUNCTION | combat#42 owner=o | at=upvalue[2].CalculateFreestanding | target=CalculateFreestanding | source=ReplicatedStorage.SharedEngine.ep.z | line=4
UPVALUE TABLE TRIMMED | combat#42 | upvalue[2]
UPVALUE TABLE TRIMMED | combat#43 | upvalue[5].Pitch
UPVALUE TABLE TRIMMED | combat#43 | upvalue[5].Crouching
UPVALUE TABLE TRIMMED | combat#43 | upvalue[5].Twist
UPVALUE TABLE TRIMMED | combat#43 | upvalue[5].AnimCode
UPVALUE TABLE TRIMMED | combat#43 | upvalue[5].HasHelmet
UPVALUE TABLE TRIMMED | combat#43 | upvalue[5].IsDead
UPVALUE FUNCTION | combat#43 owner= | at=upvalue[5].AntiAimEngine.CalculateFreestanding | target=CalculateFreestanding | source=ReplicatedStorage.SharedEngine.ep.z | line=4
UPVALUE TABLE TRIMMED | combat#43 | upvalue[5].AntiAimEngine
UPVALUE TABLE TRIMMED | combat#43 | upvalue[5].HasKevlar
UPVALUE FUNCTION | combat#43 owner= | at=upvalue[5].HvHCombat.CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#43 owner= | at=upvalue[5].HvHCombat.ShiftWeaponTimersForDT | target=ShiftWeaponTimersForDT | source=Players.ink_lov2.PlayerScripts.cf | line=4
UPVALUE TABLE TRIMMED | combat#43 | upvalue[5].HvHCombat
UPVALUE TABLE TRIMMED | combat#43 | upvalue[5].Yaw
UPVALUE TABLE TRIMMED | combat#43 | upvalue[5].FakeLag
UPVALUE TABLE TRIMMED | combat#43 | upvalue[5].WeaponEnum
UPVALUE TABLE TRIMMED | combat#43 | upvalue[5].RemoteRenderTick
UPVALUE TABLE TRIMMED | combat#43 | upvalue[5].RemoteVel
UPVALUE TABLE TRIMMED | combat#43 | upvalue[5]
UPVALUE FUNCTION | combat#50 owner=getBacktrackInterp | at=upvalue[2].PushSnapshot | target=PushSnapshot | source=ReplicatedStorage.SharedEngine.ev.dd.dh | line=4
UPVALUE TABLE TRIMMED | combat#52 | upvalue[3].Pitch
UPVALUE TABLE TRIMMED | combat#52 | upvalue[3].Crouching
UPVALUE TABLE TRIMMED | combat#52 | upvalue[3].Twist
UPVALUE TABLE TRIMMED | combat#52 | upvalue[3].AnimCode
UPVALUE TABLE TRIMMED | combat#52 | upvalue[3].HasHelmet
UPVALUE TABLE TRIMMED | combat#52 | upvalue[3].IsDead
UPVALUE FUNCTION | combat#52 owner= | at=upvalue[3].AntiAimEngine.CalculateFreestanding | target=CalculateFreestanding | source=ReplicatedStorage.SharedEngine.ep.z | line=4
UPVALUE TABLE TRIMMED | combat#52 | upvalue[3].AntiAimEngine
UPVALUE TABLE TRIMMED | combat#52 | upvalue[3].HasKevlar
UPVALUE FUNCTION | combat#52 owner= | at=upvalue[3].HvHCombat.CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#52 owner= | at=upvalue[3].HvHCombat.ShiftWeaponTimersForDT | target=ShiftWeaponTimersForDT | source=Players.ink_lov2.PlayerScripts.cf | line=4
UPVALUE TABLE TRIMMED | combat#52 | upvalue[3].HvHCombat
UPVALUE TABLE TRIMMED | combat#52 | upvalue[3].Yaw
UPVALUE TABLE TRIMMED | combat#52 | upvalue[3].FakeLag
UPVALUE TABLE TRIMMED | combat#52 | upvalue[3].WeaponEnum
UPVALUE TABLE TRIMMED | combat#52 | upvalue[3].RemoteRenderTick
UPVALUE TABLE TRIMMED | combat#52 | upvalue[3].RemoteVel
UPVALUE TABLE TRIMMED | combat#52 | upvalue[3]
UPVALUE FUNCTION | combat#52 owner= | at=upvalue[4].EvaluateAndPredictGunShot | target=EvaluateAndPredictGunShot | source=ReplicatedStorage.SharedEngine.az | line=4
UPVALUE FUNCTION | combat#52 owner= | at=upvalue[22].OnSnapshot | target=OnSnapshot | source=ReplicatedStorage.SharedEngine.ev.dd.u | line=4
UPVALUE FUNCTION | combat#52 owner= | at=upvalue[23].ResolveWeaponPrefix | target=ResolveWeaponPrefix | source=Players.ink_lov2.PlayerScripts.cf | line=4
UPVALUE FUNCTION | combat#52 owner= | at=upvalue[25].CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#52 owner= | at=upvalue[25].ShiftWeaponTimersForDT | target=ShiftWeaponTimersForDT | source=Players.ink_lov2.PlayerScripts.cf | line=4
UPVALUE FUNCTION | combat#52 owner= | at=upvalue[25].RageEngine.GetNextShotId | target=GetNextShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#52 owner= | at=upvalue[25].RageEngine.CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#52 owner= | at=upvalue[25].RageEngine.GetLastShotData | target=GetLastShotData | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#52 owner= | at=upvalue[25].RageEngine.FireAimbotEvent | target=FireAimbotEvent | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#52 owner= | at=upvalue[25].RageEngine.GetLastShotId | target=GetLastShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE TABLE TRIMMED | combat#52 | upvalue[25].RageEngine
UPVALUE TABLE TRIMMED | combat#52 | upvalue[25]
UPVALUE FUNCTION | combat#52 owner= | at=upvalue[49].PushSnapshot | target=PushSnapshot | source=ReplicatedStorage.SharedEngine.ev.dd.dh | line=4
UPVALUE FUNCTION | combat#52 owner= | at=upvalue[50].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#52 owner= | at=upvalue[50].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#52 owner= | at=upvalue[50].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#52 owner= | at=upvalue[50].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#52 owner= | at=upvalue[50].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#52 owner= | at=upvalue[50].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#52 owner= | at=upvalue[50].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#52 owner= | at=upvalue[50].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#52 owner= | at=upvalue[50].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#52 owner= | at=upvalue[50].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#52 owner= | at=upvalue[50].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#52 owner= | at=upvalue[50].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#52 owner= | at=upvalue[50].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#52 owner= | at=upvalue[50].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#52 owner= | at=upvalue[50].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#52 owner= | at=upvalue[50].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#52 owner= | at=upvalue[50].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#52 owner= | at=upvalue[50].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#52 owner= | at=upvalue[50].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#52 owner= | at=upvalue[50].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#52 owner= | at=upvalue[50].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#52 owner= | at=upvalue[50].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#52 owner= | at=upvalue[50].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#52 owner= | at=upvalue[50].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#52 owner= | at=upvalue[50].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#52 owner= | at=upvalue[50].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#52 owner= | at=upvalue[50].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#52 owner= | at=upvalue[50].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#52 owner= | at=upvalue[50].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#52 owner= | at=upvalue[50].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#52 owner= | at=upvalue[53].GetNextShotId | target=GetNextShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#52 owner= | at=upvalue[53].CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE TABLE TRIMMED | combat#52 | upvalue[53].PlistData
UPVALUE FUNCTION | combat#52 owner= | at=upvalue[53].GetLastShotData | target=GetLastShotData | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#52 owner= | at=upvalue[53].FireAimbotEvent | target=FireAimbotEvent | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#52 owner= | at=upvalue[53].GetLastShotId | target=GetLastShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE TABLE TRIMMED | combat#52 | upvalue[53]
UPVALUE FUNCTION | combat#53 owner= | at=upvalue[24].OnSnapshot | target=OnSnapshot | source=ReplicatedStorage.SharedEngine.ev.dd.u | line=4
UPVALUE TABLE TRIMMED | combat#53 | upvalue[29].Pitch
UPVALUE TABLE TRIMMED | combat#53 | upvalue[29].Crouching
UPVALUE TABLE TRIMMED | combat#53 | upvalue[29].Twist
UPVALUE TABLE TRIMMED | combat#53 | upvalue[29].AnimCode
UPVALUE TABLE TRIMMED | combat#53 | upvalue[29].HasHelmet
UPVALUE TABLE TRIMMED | combat#53 | upvalue[29].IsDead
UPVALUE FUNCTION | combat#53 owner= | at=upvalue[29].AntiAimEngine.CalculateFreestanding | target=CalculateFreestanding | source=ReplicatedStorage.SharedEngine.ep.z | line=4
UPVALUE TABLE TRIMMED | combat#53 | upvalue[29].AntiAimEngine
UPVALUE TABLE TRIMMED | combat#53 | upvalue[29].HasKevlar
UPVALUE FUNCTION | combat#53 owner= | at=upvalue[29].HvHCombat.CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#53 owner= | at=upvalue[29].HvHCombat.ShiftWeaponTimersForDT | target=ShiftWeaponTimersForDT | source=Players.ink_lov2.PlayerScripts.cf | line=4
UPVALUE TABLE TRIMMED | combat#53 | upvalue[29].HvHCombat
UPVALUE TABLE TRIMMED | combat#53 | upvalue[29].Yaw
UPVALUE TABLE TRIMMED | combat#53 | upvalue[29].FakeLag
UPVALUE TABLE TRIMMED | combat#53 | upvalue[29].WeaponEnum
UPVALUE TABLE TRIMMED | combat#53 | upvalue[29].RemoteRenderTick
UPVALUE TABLE TRIMMED | combat#53 | upvalue[29].RemoteVel
UPVALUE TABLE TRIMMED | combat#53 | upvalue[29]
UPVALUE FUNCTION | combat#53 owner= | at=upvalue[41].GetNextShotId | target=GetNextShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#53 owner= | at=upvalue[41].CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE TABLE TRIMMED | combat#53 | upvalue[41].PlistData
UPVALUE FUNCTION | combat#53 owner= | at=upvalue[41].GetLastShotData | target=GetLastShotData | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#53 owner= | at=upvalue[41].FireAimbotEvent | target=FireAimbotEvent | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#53 owner= | at=upvalue[41].GetLastShotId | target=GetLastShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE TABLE TRIMMED | combat#53 | upvalue[41]
UPVALUE FUNCTION | combat#53 owner= | at=upvalue[50].CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#53 owner= | at=upvalue[50].ShiftWeaponTimersForDT | target=ShiftWeaponTimersForDT | source=Players.ink_lov2.PlayerScripts.cf | line=4
UPVALUE FUNCTION | combat#53 owner= | at=upvalue[50].RageEngine.GetNextShotId | target=GetNextShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#53 owner= | at=upvalue[50].RageEngine.CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#53 owner= | at=upvalue[50].RageEngine.GetLastShotData | target=GetLastShotData | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#53 owner= | at=upvalue[50].RageEngine.FireAimbotEvent | target=FireAimbotEvent | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#53 owner= | at=upvalue[50].RageEngine.GetLastShotId | target=GetLastShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE TABLE TRIMMED | combat#53 | upvalue[50].RageEngine
UPVALUE TABLE TRIMMED | combat#53 | upvalue[50]
UPVALUE FUNCTION | combat#54 owner= | at=upvalue[1].PackSnapshot | target=PackSnapshot | source=ReplicatedStorage.SharedEngine.ev.el | line=4
UPVALUE FUNCTION | combat#54 owner= | at=upvalue[1].PackSnapshotTemplate | target=PackSnapshotTemplate | source=ReplicatedStorage.SharedEngine.ev.el | line=4
UPVALUE FUNCTION | combat#54 owner= | at=upvalue[1].UnpackSnapshot | target=UnpackSnapshot | source=ReplicatedStorage.SharedEngine.ev.el | line=4
UPVALUE TABLE TRIMMED | combat#54 | upvalue[11].Pitch
UPVALUE TABLE TRIMMED | combat#54 | upvalue[11].Crouching
UPVALUE TABLE TRIMMED | combat#54 | upvalue[11].Twist
UPVALUE TABLE TRIMMED | combat#54 | upvalue[11].AnimCode
UPVALUE TABLE TRIMMED | combat#54 | upvalue[11].HasHelmet
UPVALUE TABLE TRIMMED | combat#54 | upvalue[11].IsDead
UPVALUE FUNCTION | combat#54 owner= | at=upvalue[11].AntiAimEngine.CalculateFreestanding | target=CalculateFreestanding | source=ReplicatedStorage.SharedEngine.ep.z | line=4
UPVALUE TABLE TRIMMED | combat#54 | upvalue[11].AntiAimEngine
UPVALUE TABLE TRIMMED | combat#54 | upvalue[11].HasKevlar
UPVALUE FUNCTION | combat#54 owner= | at=upvalue[11].HvHCombat.CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#54 owner= | at=upvalue[11].HvHCombat.ShiftWeaponTimersForDT | target=ShiftWeaponTimersForDT | source=Players.ink_lov2.PlayerScripts.cf | line=4
UPVALUE TABLE TRIMMED | combat#54 | upvalue[11].HvHCombat
UPVALUE TABLE TRIMMED | combat#54 | upvalue[11].Yaw
UPVALUE TABLE TRIMMED | combat#54 | upvalue[11].FakeLag
UPVALUE TABLE TRIMMED | combat#54 | upvalue[11].WeaponEnum
UPVALUE TABLE TRIMMED | combat#54 | upvalue[11].RemoteRenderTick
UPVALUE TABLE TRIMMED | combat#54 | upvalue[11].RemoteVel
UPVALUE TABLE TRIMMED | combat#54 | upvalue[11]
UPVALUE FUNCTION | combat#54 owner= | at=upvalue[12].OnSnapshot | target=OnSnapshot | source=ReplicatedStorage.SharedEngine.ev.dd.u | line=4
UPVALUE FUNCTION | combat#54 owner= | at=upvalue[36].ResolveWeaponPrefix | target=ResolveWeaponPrefix | source=Players.ink_lov2.PlayerScripts.cf | line=4
UPVALUE FUNCTION | combat#54 owner= | at=upvalue[40].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#54 owner= | at=upvalue[40].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#54 owner= | at=upvalue[40].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#54 owner= | at=upvalue[40].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#54 owner= | at=upvalue[40].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#54 owner= | at=upvalue[40].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#54 owner= | at=upvalue[40].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#54 owner= | at=upvalue[40].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#54 owner= | at=upvalue[40].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#54 owner= | at=upvalue[40].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#54 owner= | at=upvalue[40].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#54 owner= | at=upvalue[40].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#54 owner= | at=upvalue[40].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#54 owner= | at=upvalue[40].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#54 owner= | at=upvalue[40].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#54 owner= | at=upvalue[40].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#54 owner= | at=upvalue[40].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#54 owner= | at=upvalue[40].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#54 owner= | at=upvalue[40].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#54 owner= | at=upvalue[40].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#54 owner= | at=upvalue[40].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#54 owner= | at=upvalue[40].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#54 owner= | at=upvalue[40].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#54 owner= | at=upvalue[40].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#54 owner= | at=upvalue[40].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#54 owner= | at=upvalue[40].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#54 owner= | at=upvalue[40].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#54 owner= | at=upvalue[40].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#54 owner= | at=upvalue[40].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#54 owner= | at=upvalue[40].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#54 owner= | at=upvalue[43].PushSnapshot | target=PushSnapshot | source=ReplicatedStorage.SharedEngine.ev.dd.dh | line=4
UPVALUE FUNCTION | combat#56 owner= | at=upvalue[2].EvaluateAndPredictGunShot | target=EvaluateAndPredictGunShot | source=ReplicatedStorage.SharedEngine.az | line=4
UPVALUE TABLE TRIMMED | combat#56 | upvalue[3].Pitch
UPVALUE TABLE TRIMMED | combat#56 | upvalue[3].Crouching
UPVALUE TABLE TRIMMED | combat#56 | upvalue[3].Twist
UPVALUE TABLE TRIMMED | combat#56 | upvalue[3].AnimCode
UPVALUE TABLE TRIMMED | combat#56 | upvalue[3].HasHelmet
UPVALUE TABLE TRIMMED | combat#56 | upvalue[3].IsDead
UPVALUE FUNCTION | combat#56 owner= | at=upvalue[3].AntiAimEngine.CalculateFreestanding | target=CalculateFreestanding | source=ReplicatedStorage.SharedEngine.ep.z | line=4
UPVALUE TABLE TRIMMED | combat#56 | upvalue[3].AntiAimEngine
UPVALUE TABLE TRIMMED | combat#56 | upvalue[3].HasKevlar
UPVALUE FUNCTION | combat#56 owner= | at=upvalue[3].HvHCombat.CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#56 owner= | at=upvalue[3].HvHCombat.ShiftWeaponTimersForDT | target=ShiftWeaponTimersForDT | source=Players.ink_lov2.PlayerScripts.cf | line=4
UPVALUE TABLE TRIMMED | combat#56 | upvalue[3].HvHCombat
UPVALUE TABLE TRIMMED | combat#56 | upvalue[3].Yaw
UPVALUE TABLE TRIMMED | combat#56 | upvalue[3].FakeLag
UPVALUE TABLE TRIMMED | combat#56 | upvalue[3].WeaponEnum
UPVALUE TABLE TRIMMED | combat#56 | upvalue[3].RemoteRenderTick
UPVALUE TABLE TRIMMED | combat#56 | upvalue[3].RemoteVel
UPVALUE TABLE TRIMMED | combat#56 | upvalue[3]
UPVALUE FUNCTION | combat#56 owner= | at=upvalue[5].GetNextShotId | target=GetNextShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#56 owner= | at=upvalue[5].CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE TABLE TRIMMED | combat#56 | upvalue[5].PlistData
UPVALUE FUNCTION | combat#56 owner= | at=upvalue[5].GetLastShotData | target=GetLastShotData | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#56 owner= | at=upvalue[5].FireAimbotEvent | target=FireAimbotEvent | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#56 owner= | at=upvalue[5].GetLastShotId | target=GetLastShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE TABLE TRIMMED | combat#56 | upvalue[5]
UPVALUE TABLE TRIMMED | combat#58 | upvalue[6].Pitch
UPVALUE TABLE TRIMMED | combat#58 | upvalue[6].Crouching
UPVALUE TABLE TRIMMED | combat#58 | upvalue[6].Twist
UPVALUE TABLE TRIMMED | combat#58 | upvalue[6].AnimCode
UPVALUE TABLE TRIMMED | combat#58 | upvalue[6].HasHelmet
UPVALUE TABLE TRIMMED | combat#58 | upvalue[6].IsDead
UPVALUE FUNCTION | combat#58 owner= | at=upvalue[6].AntiAimEngine.CalculateFreestanding | target=CalculateFreestanding | source=ReplicatedStorage.SharedEngine.ep.z | line=4
UPVALUE TABLE TRIMMED | combat#58 | upvalue[6].AntiAimEngine
UPVALUE TABLE TRIMMED | combat#58 | upvalue[6].HasKevlar
UPVALUE FUNCTION | combat#58 owner= | at=upvalue[6].HvHCombat.CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#58 owner= | at=upvalue[6].HvHCombat.ShiftWeaponTimersForDT | target=ShiftWeaponTimersForDT | source=Players.ink_lov2.PlayerScripts.cf | line=4
UPVALUE TABLE TRIMMED | combat#58 | upvalue[6].HvHCombat
UPVALUE TABLE TRIMMED | combat#58 | upvalue[6].Yaw
UPVALUE TABLE TRIMMED | combat#58 | upvalue[6].FakeLag
UPVALUE TABLE TRIMMED | combat#58 | upvalue[6].WeaponEnum
UPVALUE TABLE TRIMMED | combat#58 | upvalue[6].RemoteRenderTick
UPVALUE TABLE TRIMMED | combat#58 | upvalue[6].RemoteVel
UPVALUE TABLE TRIMMED | combat#58 | upvalue[6]
UPVALUE FUNCTION | combat#58 owner= | at=upvalue[13].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#58 owner= | at=upvalue[13].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#58 owner= | at=upvalue[13].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#58 owner= | at=upvalue[13].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#58 owner= | at=upvalue[13].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#58 owner= | at=upvalue[13].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#58 owner= | at=upvalue[13].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#58 owner= | at=upvalue[13].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#58 owner= | at=upvalue[13].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#58 owner= | at=upvalue[13].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#58 owner= | at=upvalue[13].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#58 owner= | at=upvalue[13].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#58 owner= | at=upvalue[13].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#58 owner= | at=upvalue[13].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#58 owner= | at=upvalue[13].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#58 owner= | at=upvalue[13].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#58 owner= | at=upvalue[13].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#58 owner= | at=upvalue[13].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#58 owner= | at=upvalue[13].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#58 owner= | at=upvalue[13].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#58 owner= | at=upvalue[13].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#58 owner= | at=upvalue[13].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#58 owner= | at=upvalue[13].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#58 owner= | at=upvalue[13].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#58 owner= | at=upvalue[13].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#58 owner= | at=upvalue[13].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#58 owner= | at=upvalue[13].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#58 owner= | at=upvalue[13].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#58 owner= | at=upvalue[13].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#58 owner= | at=upvalue[13].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#58 owner= | at=upvalue[16].ResolveWeaponPrefix | target=ResolveWeaponPrefix | source=Players.ink_lov2.PlayerScripts.cf | line=4
UPVALUE TABLE TRIMMED | combat#59 | upvalue[2].DefaultStates
UPVALUE TABLE TRIMMED | combat#59 | upvalue[2].Flags
UPVALUE TABLE TRIMMED | combat#59 | upvalue[2].GlowRegistry
UPVALUE TABLE TRIMMED | combat#59 | upvalue[2]
UPVALUE TABLE TRIMMED | combat#60 | upvalue[2].DefaultStates
UPVALUE TABLE TRIMMED | combat#60 | upvalue[2].Flags
UPVALUE TABLE TRIMMED | combat#60 | upvalue[2].GlowRegistry
UPVALUE TABLE TRIMMED | combat#60 | upvalue[2]
UPVALUE FUNCTION | combat#61 owner= | at=upvalue[2].ShowClientShot | target=ShowClientShot | source=ReplicatedStorage.SharedEngine.av.fy | line=4
UPVALUE FUNCTION | combat#61 owner= | at=upvalue[2].ShowServerShot | target=ShowServerShot | source=ReplicatedStorage.SharedEngine.av.fy | line=4
UPVALUE FUNCTION | combat#61 owner= | at=upvalue[2].CreateBulletHole | target=CreateBulletHole | source=ReplicatedStorage.SharedEngine.av.fy | line=4
UPVALUE FUNCTION | combat#61 owner= | at=upvalue[2].CorrectBulletImpact | target=CorrectBulletImpact | source=ReplicatedStorage.SharedEngine.av.fe | line=4
UPVALUE TABLE TRIMMED | combat#62 | upvalue[5].Pitch
UPVALUE TABLE TRIMMED | combat#62 | upvalue[5].Crouching
UPVALUE TABLE TRIMMED | combat#62 | upvalue[5].Twist
UPVALUE TABLE TRIMMED | combat#62 | upvalue[5].AnimCode
UPVALUE TABLE TRIMMED | combat#62 | upvalue[5].HasHelmet
UPVALUE TABLE TRIMMED | combat#62 | upvalue[5].IsDead
UPVALUE FUNCTION | combat#62 owner= | at=upvalue[5].AntiAimEngine.CalculateFreestanding | target=CalculateFreestanding | source=ReplicatedStorage.SharedEngine.ep.z | line=4
UPVALUE TABLE TRIMMED | combat#62 | upvalue[5].AntiAimEngine
UPVALUE TABLE TRIMMED | combat#62 | upvalue[5].HasKevlar
UPVALUE FUNCTION | combat#62 owner= | at=upvalue[5].HvHCombat.CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#62 owner= | at=upvalue[5].HvHCombat.ShiftWeaponTimersForDT | target=ShiftWeaponTimersForDT | source=Players.ink_lov2.PlayerScripts.cf | line=4
UPVALUE TABLE TRIMMED | combat#62 | upvalue[5].HvHCombat
UPVALUE TABLE TRIMMED | combat#62 | upvalue[5].Yaw
UPVALUE TABLE TRIMMED | combat#62 | upvalue[5].FakeLag
UPVALUE TABLE TRIMMED | combat#62 | upvalue[5].WeaponEnum
UPVALUE TABLE TRIMMED | combat#62 | upvalue[5].RemoteRenderTick
UPVALUE TABLE TRIMMED | combat#62 | upvalue[5].RemoteVel
UPVALUE TABLE TRIMMED | combat#62 | upvalue[5]
UPVALUE FUNCTION | combat#62 owner= | at=upvalue[12].TestBulletHit | target=TestBulletHit | source=ReplicatedStorage.SharedEngine.bo | line=4
UPVALUE FUNCTION | combat#62 owner= | at=upvalue[13].OnSnapshot | target=OnSnapshot | source=ReplicatedStorage.SharedEngine.ev.dd.u | line=4
UPVALUE FUNCTION | combat#62 owner= | at=upvalue[16].CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#62 owner= | at=upvalue[16].ShiftWeaponTimersForDT | target=ShiftWeaponTimersForDT | source=Players.ink_lov2.PlayerScripts.cf | line=4
UPVALUE FUNCTION | combat#62 owner= | at=upvalue[16].RageEngine.GetNextShotId | target=GetNextShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#62 owner= | at=upvalue[16].RageEngine.CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#62 owner= | at=upvalue[16].RageEngine.GetLastShotData | target=GetLastShotData | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#62 owner= | at=upvalue[16].RageEngine.FireAimbotEvent | target=FireAimbotEvent | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#62 owner= | at=upvalue[16].RageEngine.GetLastShotId | target=GetLastShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE TABLE TRIMMED | combat#62 | upvalue[16].RageEngine
UPVALUE TABLE TRIMMED | combat#62 | upvalue[16]
UPVALUE FUNCTION | combat#62 owner= | at=upvalue[21].ResolveWeaponPrefix | target=ResolveWeaponPrefix | source=Players.ink_lov2.PlayerScripts.cf | line=4
UPVALUE FUNCTION | combat#62 owner= | at=upvalue[22].EvaluateAndPredictGunShot | target=EvaluateAndPredictGunShot | source=ReplicatedStorage.SharedEngine.az | line=4
UPVALUE FUNCTION | combat#62 owner= | at=upvalue[23].ShowClientShot | target=ShowClientShot | source=ReplicatedStorage.SharedEngine.av.fy | line=4
UPVALUE FUNCTION | combat#62 owner= | at=upvalue[23].ShowServerShot | target=ShowServerShot | source=ReplicatedStorage.SharedEngine.av.fy | line=4
UPVALUE FUNCTION | combat#62 owner= | at=upvalue[23].CreateBulletHole | target=CreateBulletHole | source=ReplicatedStorage.SharedEngine.av.fy | line=4
UPVALUE FUNCTION | combat#62 owner= | at=upvalue[23].CorrectBulletImpact | target=CorrectBulletImpact | source=ReplicatedStorage.SharedEngine.av.fe | line=4
UPVALUE FUNCTION | combat#62 owner= | at=upvalue[24].GetNextShotId | target=GetNextShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#62 owner= | at=upvalue[24].CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE TABLE TRIMMED | combat#62 | upvalue[24].PlistData
UPVALUE FUNCTION | combat#62 owner= | at=upvalue[24].GetLastShotData | target=GetLastShotData | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#62 owner= | at=upvalue[24].FireAimbotEvent | target=FireAimbotEvent | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#62 owner= | at=upvalue[24].GetLastShotId | target=GetLastShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE TABLE TRIMMED | combat#62 | upvalue[24]
UPVALUE FUNCTION | combat#62 owner= | at=upvalue[30].CreateBulletSmoke | target=CreateBulletSmoke | source=ReplicatedStorage.SharedEngine.bj | line=4
UPVALUE TABLE TRIMMED | combat#63 | upvalue[2].Pitch
UPVALUE TABLE TRIMMED | combat#63 | upvalue[2].Crouching
UPVALUE TABLE TRIMMED | combat#63 | upvalue[2].Twist
UPVALUE TABLE TRIMMED | combat#63 | upvalue[2].AnimCode
UPVALUE TABLE TRIMMED | combat#63 | upvalue[2].HasHelmet
UPVALUE TABLE TRIMMED | combat#63 | upvalue[2].IsDead
UPVALUE FUNCTION | combat#63 owner= | at=upvalue[2].AntiAimEngine.CalculateFreestanding | target=CalculateFreestanding | source=ReplicatedStorage.SharedEngine.ep.z | line=4
UPVALUE TABLE TRIMMED | combat#63 | upvalue[2].AntiAimEngine
UPVALUE TABLE TRIMMED | combat#63 | upvalue[2].HasKevlar
UPVALUE FUNCTION | combat#63 owner= | at=upvalue[2].HvHCombat.CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#63 owner= | at=upvalue[2].HvHCombat.ShiftWeaponTimersForDT | target=ShiftWeaponTimersForDT | source=Players.ink_lov2.PlayerScripts.cf | line=4
UPVALUE TABLE TRIMMED | combat#63 | upvalue[2].HvHCombat
UPVALUE TABLE TRIMMED | combat#63 | upvalue[2].Yaw
UPVALUE TABLE TRIMMED | combat#63 | upvalue[2].FakeLag
UPVALUE TABLE TRIMMED | combat#63 | upvalue[2].WeaponEnum
UPVALUE TABLE TRIMMED | combat#63 | upvalue[2].RemoteRenderTick
UPVALUE TABLE TRIMMED | combat#63 | upvalue[2].RemoteVel
UPVALUE TABLE TRIMMED | combat#63 | upvalue[2]
UPVALUE FUNCTION | combat#64 owner= | at=upvalue[1].ResolveWeaponPrefix | target=ResolveWeaponPrefix | source=Players.ink_lov2.PlayerScripts.cf | line=4
UPVALUE TABLE TRIMMED | combat#64 | upvalue[2].Pitch
UPVALUE TABLE TRIMMED | combat#64 | upvalue[2].Crouching
UPVALUE TABLE TRIMMED | combat#64 | upvalue[2].Twist
UPVALUE TABLE TRIMMED | combat#64 | upvalue[2].AnimCode
UPVALUE TABLE TRIMMED | combat#64 | upvalue[2].HasHelmet
UPVALUE TABLE TRIMMED | combat#64 | upvalue[2].IsDead
UPVALUE FUNCTION | combat#64 owner= | at=upvalue[2].AntiAimEngine.CalculateFreestanding | target=CalculateFreestanding | source=ReplicatedStorage.SharedEngine.ep.z | line=4
UPVALUE TABLE TRIMMED | combat#64 | upvalue[2].AntiAimEngine
UPVALUE TABLE TRIMMED | combat#64 | upvalue[2].HasKevlar
UPVALUE FUNCTION | combat#64 owner= | at=upvalue[2].HvHCombat.CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#64 owner= | at=upvalue[2].HvHCombat.ShiftWeaponTimersForDT | target=ShiftWeaponTimersForDT | source=Players.ink_lov2.PlayerScripts.cf | line=4
UPVALUE TABLE TRIMMED | combat#64 | upvalue[2].HvHCombat
UPVALUE TABLE TRIMMED | combat#64 | upvalue[2].Yaw
UPVALUE TABLE TRIMMED | combat#64 | upvalue[2].FakeLag
UPVALUE TABLE TRIMMED | combat#64 | upvalue[2].WeaponEnum
UPVALUE TABLE TRIMMED | combat#64 | upvalue[2].RemoteRenderTick
UPVALUE TABLE TRIMMED | combat#64 | upvalue[2].RemoteVel
UPVALUE TABLE TRIMMED | combat#64 | upvalue[2]
UPVALUE FUNCTION | combat#64 owner= | at=upvalue[4].EvaluateAndPredictGunShot | target=EvaluateAndPredictGunShot | source=ReplicatedStorage.SharedEngine.az | line=4
UPVALUE FUNCTION | combat#64 owner= | at=upvalue[7].PushSnapshot | target=PushSnapshot | source=ReplicatedStorage.SharedEngine.ev.dd.dh | line=4
UPVALUE FUNCTION | combat#64 owner= | at=upvalue[11].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#64 owner= | at=upvalue[11].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#64 owner= | at=upvalue[11].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#64 owner= | at=upvalue[11].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#64 owner= | at=upvalue[11].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#64 owner= | at=upvalue[11].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#64 owner= | at=upvalue[11].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#64 owner= | at=upvalue[11].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#64 owner= | at=upvalue[11].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#64 owner= | at=upvalue[11].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#64 owner= | at=upvalue[11].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#64 owner= | at=upvalue[11].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#64 owner= | at=upvalue[11].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#64 owner= | at=upvalue[11].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#64 owner= | at=upvalue[11].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#64 owner= | at=upvalue[11].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#64 owner= | at=upvalue[11].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#64 owner= | at=upvalue[11].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#64 owner= | at=upvalue[11].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#64 owner= | at=upvalue[11].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#64 owner= | at=upvalue[11].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#64 owner= | at=upvalue[11].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#64 owner= | at=upvalue[11].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#64 owner= | at=upvalue[11].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#64 owner= | at=upvalue[11].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#64 owner= | at=upvalue[11].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#64 owner= | at=upvalue[11].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#64 owner= | at=upvalue[11].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#64 owner= | at=upvalue[11].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#64 owner= | at=upvalue[11].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#66 owner=s | at=upvalue[1].CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#66 owner=s | at=upvalue[1].ShiftWeaponTimersForDT | target=ShiftWeaponTimersForDT | source=Players.ink_lov2.PlayerScripts.cf | line=4
UPVALUE FUNCTION | combat#66 owner=s | at=upvalue[1].RageEngine.GetNextShotId | target=GetNextShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#66 owner=s | at=upvalue[1].RageEngine.CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#66 owner=s | at=upvalue[1].RageEngine.GetLastShotData | target=GetLastShotData | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#66 owner=s | at=upvalue[1].RageEngine.FireAimbotEvent | target=FireAimbotEvent | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#66 owner=s | at=upvalue[1].RageEngine.GetLastShotId | target=GetLastShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE TABLE TRIMMED | combat#66 | upvalue[1].RageEngine
UPVALUE TABLE TRIMMED | combat#66 | upvalue[1]
UPVALUE FUNCTION | combat#69 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#69 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#69 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#69 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#69 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#69 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#69 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#69 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#69 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#69 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#69 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#69 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#69 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#69 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#69 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#69 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#69 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#69 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#69 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#69 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#69 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#69 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#69 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#69 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#69 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#69 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#69 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#69 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#69 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#69 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#72 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#72 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#72 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#72 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#72 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#72 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#72 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#72 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#72 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#72 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#72 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#72 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#72 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#72 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#72 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#72 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#72 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#72 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#72 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#72 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#72 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#72 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#72 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#72 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#72 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#72 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#72 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#72 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#72 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#72 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#75 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#75 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#75 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#75 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#75 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#75 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#75 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#75 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#75 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#75 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#75 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#75 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#75 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#75 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#75 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#75 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#75 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#75 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#75 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#75 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#75 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#75 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#75 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#75 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#75 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#75 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#75 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#75 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#75 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#75 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#78 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#78 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#78 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#78 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#78 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#78 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#78 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#78 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#78 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#78 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#78 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#78 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#78 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#78 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#78 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#78 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#78 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#78 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#78 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#78 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#78 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#78 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#78 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#78 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#78 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#78 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#78 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#78 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#78 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#78 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#81 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#81 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#81 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#81 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#81 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#81 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#81 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#81 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#81 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#81 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#81 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#81 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#81 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#81 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#81 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#81 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#81 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#81 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#81 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#81 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#81 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#81 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#81 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#81 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#81 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#81 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#81 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#81 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#81 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#81 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#84 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#84 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#84 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#84 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#84 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#84 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#84 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#84 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#84 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#84 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#84 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#84 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#84 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#84 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#84 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#84 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#84 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#84 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#84 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#84 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#84 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#84 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#84 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#84 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#84 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#84 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#84 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#84 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#84 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#84 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#87 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#87 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#87 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#87 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#87 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#87 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#87 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#87 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#87 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#87 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#87 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#87 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#87 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#87 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#87 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#87 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#87 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#87 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#87 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#87 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#87 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#87 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#87 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#87 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#87 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#87 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#87 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#87 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#87 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#87 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#90 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#90 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#90 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#90 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#90 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#90 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#90 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#90 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#90 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#90 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#90 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#90 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#90 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#90 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#90 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#90 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#90 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#90 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#90 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#90 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#90 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#90 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#90 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#90 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#90 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#90 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#90 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#90 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#90 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#90 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#93 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#93 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#93 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#93 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#93 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#93 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#93 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#93 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#93 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#93 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#93 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#93 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#93 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#93 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#93 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#93 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#93 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#93 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#93 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#93 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#93 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#93 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#93 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#93 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#93 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#93 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#93 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#93 owner=YE | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#93 owner=YE | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#93 owner=YE | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#95 owner=ExecuteRemoteAttack | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#95 owner=ExecuteRemoteAttack | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#95 owner=ExecuteRemoteAttack | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#95 owner=ExecuteRemoteAttack | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#95 owner=ExecuteRemoteAttack | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#95 owner=ExecuteRemoteAttack | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#95 owner=ExecuteRemoteAttack | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#95 owner=ExecuteRemoteAttack | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#95 owner=ExecuteRemoteAttack | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#95 owner=ExecuteRemoteAttack | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#95 owner=ExecuteRemoteAttack | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#95 owner=ExecuteRemoteAttack | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#95 owner=ExecuteRemoteAttack | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#95 owner=ExecuteRemoteAttack | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#95 owner=ExecuteRemoteAttack | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#95 owner=ExecuteRemoteAttack | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#95 owner=ExecuteRemoteAttack | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#95 owner=ExecuteRemoteAttack | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#95 owner=ExecuteRemoteAttack | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#95 owner=ExecuteRemoteAttack | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#95 owner=ExecuteRemoteAttack | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#95 owner=ExecuteRemoteAttack | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#95 owner=ExecuteRemoteAttack | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#95 owner=ExecuteRemoteAttack | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#95 owner=ExecuteRemoteAttack | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#95 owner=ExecuteRemoteAttack | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#95 owner=ExecuteRemoteAttack | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#95 owner=ExecuteRemoteAttack | at=upvalue[4].Collide.GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#95 owner=ExecuteRemoteAttack | at=upvalue[4].Collide.SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#95 owner=ExecuteRemoteAttack | at=upvalue[4].Collide.AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#95 owner=ExecuteRemoteAttack | at=upvalue[7].ResolveWeaponPrefix | target=ResolveWeaponPrefix | source=Players.ink_lov2.PlayerScripts.cf | line=4
UPVALUE FUNCTION | combat#95 owner=ExecuteRemoteAttack | at=upvalue[11].PushSnapshot | target=PushSnapshot | source=ReplicatedStorage.SharedEngine.ev.dd.dh | line=4
UPVALUE TABLE TRIMMED | combat#95 | upvalue[12].Pitch
UPVALUE TABLE TRIMMED | combat#95 | upvalue[12].Crouching
UPVALUE TABLE TRIMMED | combat#95 | upvalue[12].Twist
UPVALUE TABLE TRIMMED | combat#95 | upvalue[12].AnimCode
UPVALUE TABLE TRIMMED | combat#95 | upvalue[12].HasHelmet
UPVALUE TABLE TRIMMED | combat#95 | upvalue[12].IsDead
UPVALUE FUNCTION | combat#95 owner=ExecuteRemoteAttack | at=upvalue[12].AntiAimEngine.CalculateFreestanding | target=CalculateFreestanding | source=ReplicatedStorage.SharedEngine.ep.z | line=4
UPVALUE TABLE TRIMMED | combat#95 | upvalue[12].AntiAimEngine
UPVALUE TABLE TRIMMED | combat#95 | upvalue[12].HasKevlar
UPVALUE FUNCTION | combat#95 owner=ExecuteRemoteAttack | at=upvalue[12].HvHCombat.CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#95 owner=ExecuteRemoteAttack | at=upvalue[12].HvHCombat.ShiftWeaponTimersForDT | target=ShiftWeaponTimersForDT | source=Players.ink_lov2.PlayerScripts.cf | line=4
UPVALUE TABLE TRIMMED | combat#95 | upvalue[12].HvHCombat
UPVALUE TABLE TRIMMED | combat#95 | upvalue[12].Yaw
UPVALUE TABLE TRIMMED | combat#95 | upvalue[12].FakeLag
UPVALUE TABLE TRIMMED | combat#95 | upvalue[12].WeaponEnum
UPVALUE TABLE TRIMMED | combat#95 | upvalue[12].RemoteRenderTick
UPVALUE TABLE TRIMMED | combat#95 | upvalue[12].RemoteVel
UPVALUE TABLE TRIMMED | combat#95 | upvalue[12]
UPVALUE FUNCTION | combat#95 owner=ExecuteRemoteAttack | at=upvalue[16].ShowClientShot | target=ShowClientShot | source=ReplicatedStorage.SharedEngine.av.fy | line=4
UPVALUE FUNCTION | combat#95 owner=ExecuteRemoteAttack | at=upvalue[16].ShowServerShot | target=ShowServerShot | source=ReplicatedStorage.SharedEngine.av.fy | line=4
UPVALUE FUNCTION | combat#95 owner=ExecuteRemoteAttack | at=upvalue[16].CreateBulletHole | target=CreateBulletHole | source=ReplicatedStorage.SharedEngine.av.fy | line=4
UPVALUE FUNCTION | combat#95 owner=ExecuteRemoteAttack | at=upvalue[16].CorrectBulletImpact | target=CorrectBulletImpact | source=ReplicatedStorage.SharedEngine.av.fe | line=4
UPVALUE FUNCTION | combat#95 owner=ExecuteRemoteAttack | at=upvalue[17].ShouldUnscopeAfterShot | target=ShouldUnscopeAfterShot | source=ReplicatedStorage.SharedEngine.eh | line=4
UPVALUE FUNCTION | combat#95 owner=ExecuteRemoteAttack | at=upvalue[18].CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#95 owner=ExecuteRemoteAttack | at=upvalue[18].ShiftWeaponTimersForDT | target=ShiftWeaponTimersForDT | source=Players.ink_lov2.PlayerScripts.cf | line=4
UPVALUE FUNCTION | combat#95 owner=ExecuteRemoteAttack | at=upvalue[18].RageEngine.GetNextShotId | target=GetNextShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#95 owner=ExecuteRemoteAttack | at=upvalue[18].RageEngine.CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#95 owner=ExecuteRemoteAttack | at=upvalue[18].RageEngine.GetLastShotData | target=GetLastShotData | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#95 owner=ExecuteRemoteAttack | at=upvalue[18].RageEngine.FireAimbotEvent | target=FireAimbotEvent | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#95 owner=ExecuteRemoteAttack | at=upvalue[18].RageEngine.GetLastShotId | target=GetLastShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE TABLE TRIMMED | combat#95 | upvalue[18].RageEngine
UPVALUE TABLE TRIMMED | combat#95 | upvalue[18]
UPVALUE TABLE TRIMMED | combat#96 | upvalue[1].Pitch
UPVALUE TABLE TRIMMED | combat#96 | upvalue[1].Crouching
UPVALUE TABLE TRIMMED | combat#96 | upvalue[1].Twist
UPVALUE TABLE TRIMMED | combat#96 | upvalue[1].AnimCode
UPVALUE TABLE TRIMMED | combat#96 | upvalue[1].HasHelmet
UPVALUE TABLE TRIMMED | combat#96 | upvalue[1].IsDead
UPVALUE FUNCTION | combat#96 owner=GetCurrentServerSimTime | at=upvalue[1].AntiAimEngine.CalculateFreestanding | target=CalculateFreestanding | source=ReplicatedStorage.SharedEngine.ep.z | line=4
UPVALUE TABLE TRIMMED | combat#96 | upvalue[1].AntiAimEngine
UPVALUE TABLE TRIMMED | combat#96 | upvalue[1].HasKevlar
UPVALUE FUNCTION | combat#96 owner=GetCurrentServerSimTime | at=upvalue[1].HvHCombat.CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#96 owner=GetCurrentServerSimTime | at=upvalue[1].HvHCombat.ShiftWeaponTimersForDT | target=ShiftWeaponTimersForDT | source=Players.ink_lov2.PlayerScripts.cf | line=4
UPVALUE TABLE TRIMMED | combat#96 | upvalue[1].HvHCombat
UPVALUE TABLE TRIMMED | combat#96 | upvalue[1].Yaw
UPVALUE TABLE TRIMMED | combat#96 | upvalue[1].FakeLag
UPVALUE TABLE TRIMMED | combat#96 | upvalue[1].WeaponEnum
UPVALUE TABLE TRIMMED | combat#96 | upvalue[1].RemoteRenderTick
UPVALUE TABLE TRIMMED | combat#96 | upvalue[1].RemoteVel
UPVALUE TABLE TRIMMED | combat#96 | upvalue[1]
UPVALUE FUNCTION | combat#97 owner=RegisterHandler | at=upvalue[1].ResolveWeaponPrefix | target=ResolveWeaponPrefix | source=Players.ink_lov2.PlayerScripts.cf | line=4
UPVALUE TABLE TRIMMED | combat#99 | upvalue[4]
UPVALUE FUNCTION | combat#102 owner=h | at=upvalue[1].HvHCombat.CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#102 owner=h | at=upvalue[1].HvHCombat.ShiftWeaponTimersForDT | target=ShiftWeaponTimersForDT | source=Players.ink_lov2.PlayerScripts.cf | line=4
UPVALUE TABLE TRIMMED | combat#102 | upvalue[1].HvHCombat
UPVALUE FUNCTION | combat#102 owner=h | at=upvalue[1].CalculateFreestanding | target=CalculateFreestanding | source=ReplicatedStorage.SharedEngine.ep.z | line=4
UPVALUE TABLE TRIMMED | combat#102 | upvalue[1]
UPVALUE FUNCTION | combat#103 owner=n | at=upvalue[7].CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#103 owner=n | at=upvalue[7].ShiftWeaponTimersForDT | target=ShiftWeaponTimersForDT | source=Players.ink_lov2.PlayerScripts.cf | line=4
UPVALUE FUNCTION | combat#103 owner=n | at=upvalue[7].RageEngine.GetNextShotId | target=GetNextShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#103 owner=n | at=upvalue[7].RageEngine.CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#103 owner=n | at=upvalue[7].RageEngine.GetLastShotData | target=GetLastShotData | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#103 owner=n | at=upvalue[7].RageEngine.FireAimbotEvent | target=FireAimbotEvent | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#103 owner=n | at=upvalue[7].RageEngine.GetLastShotId | target=GetLastShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE TABLE TRIMMED | combat#103 | upvalue[7].RageEngine
UPVALUE TABLE TRIMMED | combat#103 | upvalue[7]
UPVALUE FUNCTION | combat#103 owner=n | at=upvalue[8].OnSnapshot | target=OnSnapshot | source=ReplicatedStorage.SharedEngine.ev.dd.u | line=4
UPVALUE FUNCTION | combat#104 owner=q | at=upvalue[9].SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#104 owner=q | at=upvalue[9].GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#104 owner=q | at=upvalue[9].AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#106 owner= | at=upvalue[1].CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#106 owner= | at=upvalue[1].ShiftWeaponTimersForDT | target=ShiftWeaponTimersForDT | source=Players.ink_lov2.PlayerScripts.cf | line=4
UPVALUE FUNCTION | combat#106 owner= | at=upvalue[1].RageEngine.GetNextShotId | target=GetNextShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#106 owner= | at=upvalue[1].RageEngine.CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#106 owner= | at=upvalue[1].RageEngine.GetLastShotData | target=GetLastShotData | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#106 owner= | at=upvalue[1].RageEngine.FireAimbotEvent | target=FireAimbotEvent | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#106 owner= | at=upvalue[1].RageEngine.GetLastShotId | target=GetLastShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE TABLE TRIMMED | combat#106 | upvalue[1].RageEngine
UPVALUE TABLE TRIMMED | combat#106 | upvalue[1]
UPVALUE FUNCTION | combat#107 owner= | at=upvalue[1].CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#107 owner= | at=upvalue[1].ShiftWeaponTimersForDT | target=ShiftWeaponTimersForDT | source=Players.ink_lov2.PlayerScripts.cf | line=4
UPVALUE FUNCTION | combat#107 owner= | at=upvalue[1].RageEngine.GetNextShotId | target=GetNextShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#107 owner= | at=upvalue[1].RageEngine.CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#107 owner= | at=upvalue[1].RageEngine.GetLastShotData | target=GetLastShotData | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#107 owner= | at=upvalue[1].RageEngine.FireAimbotEvent | target=FireAimbotEvent | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#107 owner= | at=upvalue[1].RageEngine.GetLastShotId | target=GetLastShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE TABLE TRIMMED | combat#107 | upvalue[1].RageEngine
UPVALUE TABLE TRIMMED | combat#107 | upvalue[1]
UPVALUE FUNCTION | combat#108 owner= | at=upvalue[1].CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#108 owner= | at=upvalue[1].ShiftWeaponTimersForDT | target=ShiftWeaponTimersForDT | source=Players.ink_lov2.PlayerScripts.cf | line=4
UPVALUE FUNCTION | combat#108 owner= | at=upvalue[1].RageEngine.GetNextShotId | target=GetNextShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#108 owner= | at=upvalue[1].RageEngine.CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#108 owner= | at=upvalue[1].RageEngine.GetLastShotData | target=GetLastShotData | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#108 owner= | at=upvalue[1].RageEngine.FireAimbotEvent | target=FireAimbotEvent | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#108 owner= | at=upvalue[1].RageEngine.GetLastShotId | target=GetLastShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE TABLE TRIMMED | combat#108 | upvalue[1].RageEngine
UPVALUE TABLE TRIMMED | combat#108 | upvalue[1]
UPVALUE FUNCTION | combat#109 owner= | at=upvalue[1].CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#109 owner= | at=upvalue[1].ShiftWeaponTimersForDT | target=ShiftWeaponTimersForDT | source=Players.ink_lov2.PlayerScripts.cf | line=4
UPVALUE FUNCTION | combat#109 owner= | at=upvalue[1].RageEngine.GetNextShotId | target=GetNextShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#109 owner= | at=upvalue[1].RageEngine.CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#109 owner= | at=upvalue[1].RageEngine.GetLastShotData | target=GetLastShotData | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#109 owner= | at=upvalue[1].RageEngine.FireAimbotEvent | target=FireAimbotEvent | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#109 owner= | at=upvalue[1].RageEngine.GetLastShotId | target=GetLastShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE TABLE TRIMMED | combat#109 | upvalue[1].RageEngine
UPVALUE TABLE TRIMMED | combat#109 | upvalue[1]
UPVALUE FUNCTION | combat#110 owner= | at=upvalue[1].CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#110 owner= | at=upvalue[1].ShiftWeaponTimersForDT | target=ShiftWeaponTimersForDT | source=Players.ink_lov2.PlayerScripts.cf | line=4
UPVALUE FUNCTION | combat#110 owner= | at=upvalue[1].RageEngine.GetNextShotId | target=GetNextShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#110 owner= | at=upvalue[1].RageEngine.CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#110 owner= | at=upvalue[1].RageEngine.GetLastShotData | target=GetLastShotData | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#110 owner= | at=upvalue[1].RageEngine.FireAimbotEvent | target=FireAimbotEvent | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#110 owner= | at=upvalue[1].RageEngine.GetLastShotId | target=GetLastShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE TABLE TRIMMED | combat#110 | upvalue[1].RageEngine
UPVALUE TABLE TRIMMED | combat#110 | upvalue[1]
UPVALUE FUNCTION | combat#111 owner= | at=upvalue[1].CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#111 owner= | at=upvalue[1].ShiftWeaponTimersForDT | target=ShiftWeaponTimersForDT | source=Players.ink_lov2.PlayerScripts.cf | line=4
UPVALUE FUNCTION | combat#111 owner= | at=upvalue[1].RageEngine.GetNextShotId | target=GetNextShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#111 owner= | at=upvalue[1].RageEngine.CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#111 owner= | at=upvalue[1].RageEngine.GetLastShotData | target=GetLastShotData | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#111 owner= | at=upvalue[1].RageEngine.FireAimbotEvent | target=FireAimbotEvent | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#111 owner= | at=upvalue[1].RageEngine.GetLastShotId | target=GetLastShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE TABLE TRIMMED | combat#111 | upvalue[1].RageEngine
UPVALUE TABLE TRIMMED | combat#111 | upvalue[1]
UPVALUE FUNCTION | combat#112 owner= | at=upvalue[1].CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#112 owner= | at=upvalue[1].ShiftWeaponTimersForDT | target=ShiftWeaponTimersForDT | source=Players.ink_lov2.PlayerScripts.cf | line=4
UPVALUE FUNCTION | combat#112 owner= | at=upvalue[1].RageEngine.GetNextShotId | target=GetNextShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#112 owner= | at=upvalue[1].RageEngine.CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#112 owner= | at=upvalue[1].RageEngine.GetLastShotData | target=GetLastShotData | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#112 owner= | at=upvalue[1].RageEngine.FireAimbotEvent | target=FireAimbotEvent | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#112 owner= | at=upvalue[1].RageEngine.GetLastShotId | target=GetLastShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE TABLE TRIMMED | combat#112 | upvalue[1].RageEngine
UPVALUE TABLE TRIMMED | combat#112 | upvalue[1]
UPVALUE FUNCTION | combat#118 owner= | at=upvalue[7].SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#118 owner= | at=upvalue[7].GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#118 owner= | at=upvalue[7].AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE TABLE TRIMMED | combat#120 | upvalue[4].Pitch
UPVALUE TABLE TRIMMED | combat#120 | upvalue[4].Crouching
UPVALUE TABLE TRIMMED | combat#120 | upvalue[4].Twist
UPVALUE TABLE TRIMMED | combat#120 | upvalue[4].AnimCode
UPVALUE TABLE TRIMMED | combat#120 | upvalue[4].HasHelmet
UPVALUE TABLE TRIMMED | combat#120 | upvalue[4].IsDead
UPVALUE FUNCTION | combat#120 owner= | at=upvalue[4].AntiAimEngine.CalculateFreestanding | target=CalculateFreestanding | source=ReplicatedStorage.SharedEngine.ep.z | line=4
UPVALUE TABLE TRIMMED | combat#120 | upvalue[4].AntiAimEngine
UPVALUE TABLE TRIMMED | combat#120 | upvalue[4].HasKevlar
UPVALUE FUNCTION | combat#120 owner= | at=upvalue[4].HvHCombat.CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#120 owner= | at=upvalue[4].HvHCombat.ShiftWeaponTimersForDT | target=ShiftWeaponTimersForDT | source=Players.ink_lov2.PlayerScripts.cf | line=4
UPVALUE TABLE TRIMMED | combat#120 | upvalue[4].HvHCombat
UPVALUE TABLE TRIMMED | combat#120 | upvalue[4].Yaw
UPVALUE TABLE TRIMMED | combat#120 | upvalue[4].FakeLag
UPVALUE TABLE TRIMMED | combat#120 | upvalue[4].WeaponEnum
UPVALUE TABLE TRIMMED | combat#120 | upvalue[4].RemoteRenderTick
UPVALUE TABLE TRIMMED | combat#120 | upvalue[4].RemoteVel
UPVALUE TABLE TRIMMED | combat#120 | upvalue[4]
UPVALUE TABLE TRIMMED | combat#137 | upvalue[4].Pitch
UPVALUE TABLE TRIMMED | combat#137 | upvalue[4].Crouching
UPVALUE TABLE TRIMMED | combat#137 | upvalue[4].Twist
UPVALUE TABLE TRIMMED | combat#137 | upvalue[4].AnimCode
UPVALUE TABLE TRIMMED | combat#137 | upvalue[4].HasHelmet
UPVALUE TABLE TRIMMED | combat#137 | upvalue[4].IsDead
UPVALUE FUNCTION | combat#137 owner= | at=upvalue[4].AntiAimEngine.CalculateFreestanding | target=CalculateFreestanding | source=ReplicatedStorage.SharedEngine.ep.z | line=4
UPVALUE TABLE TRIMMED | combat#137 | upvalue[4].AntiAimEngine
UPVALUE TABLE TRIMMED | combat#137 | upvalue[4].HasKevlar
UPVALUE FUNCTION | combat#137 owner= | at=upvalue[4].HvHCombat.CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#137 owner= | at=upvalue[4].HvHCombat.ShiftWeaponTimersForDT | target=ShiftWeaponTimersForDT | source=Players.ink_lov2.PlayerScripts.cf | line=4
UPVALUE TABLE TRIMMED | combat#137 | upvalue[4].HvHCombat
UPVALUE TABLE TRIMMED | combat#137 | upvalue[4].Yaw
UPVALUE TABLE TRIMMED | combat#137 | upvalue[4].FakeLag
UPVALUE TABLE TRIMMED | combat#137 | upvalue[4].WeaponEnum
UPVALUE TABLE TRIMMED | combat#137 | upvalue[4].RemoteRenderTick
UPVALUE TABLE TRIMMED | combat#137 | upvalue[4].RemoteVel
UPVALUE TABLE TRIMMED | combat#137 | upvalue[4]
UPVALUE FUNCTION | combat#137 owner= | at=upvalue[10].CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#137 owner= | at=upvalue[10].ShiftWeaponTimersForDT | target=ShiftWeaponTimersForDT | source=Players.ink_lov2.PlayerScripts.cf | line=4
UPVALUE FUNCTION | combat#137 owner= | at=upvalue[10].RageEngine.GetNextShotId | target=GetNextShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#137 owner= | at=upvalue[10].RageEngine.CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#137 owner= | at=upvalue[10].RageEngine.GetLastShotData | target=GetLastShotData | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#137 owner= | at=upvalue[10].RageEngine.FireAimbotEvent | target=FireAimbotEvent | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#137 owner= | at=upvalue[10].RageEngine.GetLastShotId | target=GetLastShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE TABLE TRIMMED | combat#137 | upvalue[10].RageEngine
UPVALUE TABLE TRIMMED | combat#137 | upvalue[10]
UPVALUE FUNCTION | combat#137 owner= | at=upvalue[13].SetWeaponPartPose | target=SetWeaponPartPose | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#137 owner= | at=upvalue[13].GetWeaponMotor | target=GetWeaponMotor | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#137 owner= | at=upvalue[13].AttachWeaponMotors | target=AttachWeaponMotors | source=ReplicatedStorage.SharedEngine.ed | line=4
UPVALUE FUNCTION | combat#141 owner= | at=upvalue[1].CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#141 owner= | at=upvalue[1].ShiftWeaponTimersForDT | target=ShiftWeaponTimersForDT | source=Players.ink_lov2.PlayerScripts.cf | line=4
UPVALUE FUNCTION | combat#141 owner= | at=upvalue[1].RageEngine.GetNextShotId | target=GetNextShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#141 owner= | at=upvalue[1].RageEngine.CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#141 owner= | at=upvalue[1].RageEngine.GetLastShotData | target=GetLastShotData | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#141 owner= | at=upvalue[1].RageEngine.FireAimbotEvent | target=FireAimbotEvent | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#141 owner= | at=upvalue[1].RageEngine.GetLastShotId | target=GetLastShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE TABLE TRIMMED | combat#141 | upvalue[1].RageEngine
UPVALUE TABLE TRIMMED | combat#141 | upvalue[1]
UPVALUE FUNCTION | combat#142 owner= | at=upvalue[1].CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#142 owner= | at=upvalue[1].ShiftWeaponTimersForDT | target=ShiftWeaponTimersForDT | source=Players.ink_lov2.PlayerScripts.cf | line=4
UPVALUE FUNCTION | combat#142 owner= | at=upvalue[1].RageEngine.GetNextShotId | target=GetNextShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#142 owner= | at=upvalue[1].RageEngine.CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#142 owner= | at=upvalue[1].RageEngine.GetLastShotData | target=GetLastShotData | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#142 owner= | at=upvalue[1].RageEngine.FireAimbotEvent | target=FireAimbotEvent | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#142 owner= | at=upvalue[1].RageEngine.GetLastShotId | target=GetLastShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE TABLE TRIMMED | combat#142 | upvalue[1].RageEngine
UPVALUE TABLE TRIMMED | combat#142 | upvalue[1]
UPVALUE FUNCTION | combat#143 owner= | at=upvalue[1].CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#143 owner= | at=upvalue[1].ShiftWeaponTimersForDT | target=ShiftWeaponTimersForDT | source=Players.ink_lov2.PlayerScripts.cf | line=4
UPVALUE FUNCTION | combat#143 owner= | at=upvalue[1].RageEngine.GetNextShotId | target=GetNextShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#143 owner= | at=upvalue[1].RageEngine.CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#143 owner= | at=upvalue[1].RageEngine.GetLastShotData | target=GetLastShotData | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#143 owner= | at=upvalue[1].RageEngine.FireAimbotEvent | target=FireAimbotEvent | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#143 owner= | at=upvalue[1].RageEngine.GetLastShotId | target=GetLastShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE TABLE TRIMMED | combat#143 | upvalue[1].RageEngine
UPVALUE TABLE TRIMMED | combat#143 | upvalue[1]
UPVALUE FUNCTION | combat#144 owner= | at=upvalue[1].CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#144 owner= | at=upvalue[1].ShiftWeaponTimersForDT | target=ShiftWeaponTimersForDT | source=Players.ink_lov2.PlayerScripts.cf | line=4
UPVALUE FUNCTION | combat#144 owner= | at=upvalue[1].RageEngine.GetNextShotId | target=GetNextShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#144 owner= | at=upvalue[1].RageEngine.CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#144 owner= | at=upvalue[1].RageEngine.GetLastShotData | target=GetLastShotData | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#144 owner= | at=upvalue[1].RageEngine.FireAimbotEvent | target=FireAimbotEvent | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#144 owner= | at=upvalue[1].RageEngine.GetLastShotId | target=GetLastShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE TABLE TRIMMED | combat#144 | upvalue[1].RageEngine
UPVALUE TABLE TRIMMED | combat#144 | upvalue[1]
UPVALUE FUNCTION | combat#145 owner= | at=upvalue[1].CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#145 owner= | at=upvalue[1].ShiftWeaponTimersForDT | target=ShiftWeaponTimersForDT | source=Players.ink_lov2.PlayerScripts.cf | line=4
UPVALUE FUNCTION | combat#145 owner= | at=upvalue[1].RageEngine.GetNextShotId | target=GetNextShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#145 owner= | at=upvalue[1].RageEngine.CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#145 owner= | at=upvalue[1].RageEngine.GetLastShotData | target=GetLastShotData | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#145 owner= | at=upvalue[1].RageEngine.FireAimbotEvent | target=FireAimbotEvent | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#145 owner= | at=upvalue[1].RageEngine.GetLastShotId | target=GetLastShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE TABLE TRIMMED | combat#145 | upvalue[1].RageEngine
UPVALUE TABLE TRIMMED | combat#145 | upvalue[1]
UPVALUE FUNCTION | combat#146 owner= | at=upvalue[1].CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#146 owner= | at=upvalue[1].ShiftWeaponTimersForDT | target=ShiftWeaponTimersForDT | source=Players.ink_lov2.PlayerScripts.cf | line=4
UPVALUE FUNCTION | combat#146 owner= | at=upvalue[1].RageEngine.GetNextShotId | target=GetNextShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#146 owner= | at=upvalue[1].RageEngine.CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#146 owner= | at=upvalue[1].RageEngine.GetLastShotData | target=GetLastShotData | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#146 owner= | at=upvalue[1].RageEngine.FireAimbotEvent | target=FireAimbotEvent | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#146 owner= | at=upvalue[1].RageEngine.GetLastShotId | target=GetLastShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE TABLE TRIMMED | combat#146 | upvalue[1].RageEngine
UPVALUE TABLE TRIMMED | combat#146 | upvalue[1]
UPVALUE FUNCTION | combat#147 owner= | at=upvalue[1].CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#147 owner= | at=upvalue[1].ShiftWeaponTimersForDT | target=ShiftWeaponTimersForDT | source=Players.ink_lov2.PlayerScripts.cf | line=4
UPVALUE FUNCTION | combat#147 owner= | at=upvalue[1].RageEngine.GetNextShotId | target=GetNextShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#147 owner= | at=upvalue[1].RageEngine.CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#147 owner= | at=upvalue[1].RageEngine.GetLastShotData | target=GetLastShotData | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#147 owner= | at=upvalue[1].RageEngine.FireAimbotEvent | target=FireAimbotEvent | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#147 owner= | at=upvalue[1].RageEngine.GetLastShotId | target=GetLastShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE TABLE TRIMMED | combat#147 | upvalue[1].RageEngine
UPVALUE TABLE TRIMMED | combat#147 | upvalue[1]
UPVALUE FUNCTION | combat#148 owner= | at=upvalue[1].CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#148 owner= | at=upvalue[1].ShiftWeaponTimersForDT | target=ShiftWeaponTimersForDT | source=Players.ink_lov2.PlayerScripts.cf | line=4
UPVALUE FUNCTION | combat#148 owner= | at=upvalue[1].RageEngine.GetNextShotId | target=GetNextShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#148 owner= | at=upvalue[1].RageEngine.CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#148 owner= | at=upvalue[1].RageEngine.GetLastShotData | target=GetLastShotData | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#148 owner= | at=upvalue[1].RageEngine.FireAimbotEvent | target=FireAimbotEvent | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#148 owner= | at=upvalue[1].RageEngine.GetLastShotId | target=GetLastShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE TABLE TRIMMED | combat#148 | upvalue[1].RageEngine
UPVALUE TABLE TRIMMED | combat#148 | upvalue[1]
UPVALUE FUNCTION | combat#149 owner= | at=upvalue[1].CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#149 owner= | at=upvalue[1].ShiftWeaponTimersForDT | target=ShiftWeaponTimersForDT | source=Players.ink_lov2.PlayerScripts.cf | line=4
UPVALUE FUNCTION | combat#149 owner= | at=upvalue[1].RageEngine.GetNextShotId | target=GetNextShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#149 owner= | at=upvalue[1].RageEngine.CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#149 owner= | at=upvalue[1].RageEngine.GetLastShotData | target=GetLastShotData | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#149 owner= | at=upvalue[1].RageEngine.FireAimbotEvent | target=FireAimbotEvent | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#149 owner= | at=upvalue[1].RageEngine.GetLastShotId | target=GetLastShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE TABLE TRIMMED | combat#149 | upvalue[1].RageEngine
UPVALUE TABLE TRIMMED | combat#149 | upvalue[1]
UPVALUE FUNCTION | combat#150 owner= | at=upvalue[1].CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#150 owner= | at=upvalue[1].ShiftWeaponTimersForDT | target=ShiftWeaponTimersForDT | source=Players.ink_lov2.PlayerScripts.cf | line=4
UPVALUE FUNCTION | combat#150 owner= | at=upvalue[1].RageEngine.GetNextShotId | target=GetNextShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#150 owner= | at=upvalue[1].RageEngine.CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#150 owner= | at=upvalue[1].RageEngine.GetLastShotData | target=GetLastShotData | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#150 owner= | at=upvalue[1].RageEngine.FireAimbotEvent | target=FireAimbotEvent | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#150 owner= | at=upvalue[1].RageEngine.GetLastShotId | target=GetLastShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE TABLE TRIMMED | combat#150 | upvalue[1].RageEngine
UPVALUE TABLE TRIMMED | combat#150 | upvalue[1]
UPVALUE FUNCTION | combat#153 owner= | at=upvalue[1].CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#153 owner= | at=upvalue[1].ShiftWeaponTimersForDT | target=ShiftWeaponTimersForDT | source=Players.ink_lov2.PlayerScripts.cf | line=4
UPVALUE FUNCTION | combat#153 owner= | at=upvalue[1].RageEngine.GetNextShotId | target=GetNextShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#153 owner= | at=upvalue[1].RageEngine.CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#153 owner= | at=upvalue[1].RageEngine.GetLastShotData | target=GetLastShotData | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#153 owner= | at=upvalue[1].RageEngine.FireAimbotEvent | target=FireAimbotEvent | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#153 owner= | at=upvalue[1].RageEngine.GetLastShotId | target=GetLastShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE TABLE TRIMMED | combat#153 | upvalue[1].RageEngine
UPVALUE TABLE TRIMMED | combat#153 | upvalue[1]
UPVALUE FUNCTION | combat#154 owner= | at=upvalue[1].CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#154 owner= | at=upvalue[1].ShiftWeaponTimersForDT | target=ShiftWeaponTimersForDT | source=Players.ink_lov2.PlayerScripts.cf | line=4
UPVALUE FUNCTION | combat#154 owner= | at=upvalue[1].RageEngine.GetNextShotId | target=GetNextShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#154 owner= | at=upvalue[1].RageEngine.CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#154 owner= | at=upvalue[1].RageEngine.GetLastShotData | target=GetLastShotData | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#154 owner= | at=upvalue[1].RageEngine.FireAimbotEvent | target=FireAimbotEvent | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#154 owner= | at=upvalue[1].RageEngine.GetLastShotId | target=GetLastShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE TABLE TRIMMED | combat#154 | upvalue[1].RageEngine
UPVALUE TABLE TRIMMED | combat#154 | upvalue[1]
UPVALUE FUNCTION | combat#155 owner= | at=upvalue[1].CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#155 owner= | at=upvalue[1].ShiftWeaponTimersForDT | target=ShiftWeaponTimersForDT | source=Players.ink_lov2.PlayerScripts.cf | line=4
UPVALUE FUNCTION | combat#155 owner= | at=upvalue[1].RageEngine.GetNextShotId | target=GetNextShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#155 owner= | at=upvalue[1].RageEngine.CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#155 owner= | at=upvalue[1].RageEngine.GetLastShotData | target=GetLastShotData | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#155 owner= | at=upvalue[1].RageEngine.FireAimbotEvent | target=FireAimbotEvent | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE FUNCTION | combat#155 owner= | at=upvalue[1].RageEngine.GetLastShotId | target=GetLastShotId | source=ReplicatedStorage.SharedEngine.bb.fr | line=4
UPVALUE TABLE TRIMMED | combat#155 | upvalue[1].RageEngine
UPVALUE TABLE TRIMMED | combat#155 | upvalue[1]
UPVALUE FUNCTION | combat#156 owner= | at=upvalue[1].CalculateHitchance | target=CalculateHitchance | source=ReplicatedStorage.SharedEngine.bb.er | line=4
UPVALUE FUNCTION | combat#156 owner= | at=upvalue[1].ShiftWeaponTimersForDT | tar
