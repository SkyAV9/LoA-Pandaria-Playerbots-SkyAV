Custom world database fixes for the MoP server (build 171e74a7 and later), from the issue tracker.

Included: D4, D6, D7, D9, D16, D17, D18, D19, D20, D21, D22, D23, D24, D25, D26, D27, D28, D29, D30, D31, D32, D33, D34, D35
  D4  Outland / Eastern Plaguelands world-PvP announcements (trinity_string 10001-10048 added)
  D6  Tidal Striders (Tanaris) wade instead of swimming
  D7  Premium Grimm Tobacco box (Stratholme, The Great Fras Siabi) can be opened
  D9  Arcane Rollers (Winterspring) are an untouchable hazard, no longer pulled by AoE
  D16 Illycor and the Dustwallow swamp oozes no longer teleport you away
  D17 Enhancing the Stone (Blasted Lands) only from Watcher Wazzik, not from Loramus
  D18 Dreadmaul ogres (Blasted Lands) no longer fight in their sleeping pose
  D19 Serpent's Coil (Blasted Lands): one Shadowsworn per spot instead of 2-4, respawn 5 minutes
  D20 Azsh'ir Idols and Ore Heaps disappear when used (no repeat credit), back after 5 minutes
  D21 Red Reaches (Blasted Lands): 457 frozen murloc / tadpole / crate convoy spawns removed
  D22 Deathly Usher (Blasted Lands) offers the teleport for You Are Rakh'likh, Demon
  D23 Hellfire Peninsula: the four Legion portals (Disrupt Their Reinforcements) sit on the slope instead of floating
  D24 Wing Commander Brack (Reaver's Fall) offers the Spinebreaker Post and Abyssal Shelf flights
  D25 Hellfire Peninsula: 23 frozen Cursed Scarabs by the Bleeding Hollow cauldron removed
  D26 Hellfire Peninsula: 20 permanent Bleeding Hollow Skeletons in Zeth'Gor removed (Necrolytes raise them)
  D27 The Warp Rifts: the Void Spawner lets out three Unstable Voidwalkers and leaves; permanent spawner and voidwalkers removed
  D28 Outland burrowers (Crust Bursters, Tunnelers, Bone Crawlers, Nethermine Bursters) come out of the ground to fight
  D29 Hellfire Peninsula: the Khorium Vein / Fel Iron Deposit node above The Legion Front sits on the slope
  D30 Hellfire Peninsula, Bloody Vengeance: Urtrak and his Unyielding escort appear only when the Battle Horn is blown
  D31 Hellfire Peninsula, Zeth'Gor: the leftover Cursed Scarab Summoner by the cauldron removed (no more scarab packs)
  D32 Hellfire Peninsula, The Demoniac Scryer: wave event and possession option work; 21 permanent scryer/wardling spawns removed
  D33 Hellfire Peninsula, Honor the Fallen (Alliance): the ghosts appear on turn-in instead of standing at Honor Hold permanently
  D34 Hellfire Peninsula, Bloody Vengeance: Urtrak gives quest credit even when the ghosts help, shouts and attacks; the ghosts fade after the fight
  D35 Hellfire Peninsula, From the Abyss: Void Baron Galaxis and the rift appear only when the Warp Rift Generator is used

How to use (same as the world updates):
  1. Control panel: stop everything, back up.
  2. Start MySQL only.
  3. Run "Apply Custom Fixes.bat" and wait for DONE.
  4. Run "Check Custom Fixes.bat": all 24 lines must say APPLIED.
  5. Start all servers.
Retired 1 Dec, now in the project's own updates (2026_12_01_00 and _20): D8, D10, D11, D12, D13, D14.
Undo: "Revert Custom Fixes.bat" (restores every row exactly as it was), then Check: all NOT APPLIED.
All three files are safe to run more than once.
