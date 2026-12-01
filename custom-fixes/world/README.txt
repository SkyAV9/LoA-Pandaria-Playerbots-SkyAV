Custom world database fixes for the MoP server (build 171e74a7 and later), from the issue tracker.

Included: D4, D6, D7, D8, D9, D10, D11, D12, D13, D14, D16, D17, D18, D19, D20, D21, D22
  D4  Outland / Eastern Plaguelands world-PvP announcements (trinity_string 10001-10048 added)
  D6  Tidal Striders (Tanaris) wade instead of swimming
  D7  Premium Grimm Tobacco box (Stratholme, The Great Fras Siabi) can be opened
  D8  Squirrely Clean (Felwood): Tainted Squirrels clickable, scrubbing gives credit
  D9  Arcane Rollers (Winterspring) are an untouchable hazard, no longer pulled by AoE
  D10 Blackrock Depths: no doubled Warder Stilgiss / Verek / Pyromancer Loregrain
  D11 Blackrock Depths, Ring of Law: no permanent Eviscerator / Ok'thor behind the boss gate
  D12 Loregrain's Grimoire always drops
  D13 "%s attempts to run away in fear!" and 18 similar lines shown as emotes
  D14 Private Rocknot (Grim Guzzler) selectable
  D16 Illycor and the Dustwallow swamp oozes no longer teleport you away
  D17 Enhancing the Stone (Blasted Lands) only from Watcher Wazzik, not from Loramus
  D18 Dreadmaul ogres (Blasted Lands) no longer fight in their sleeping pose
  D19 Serpent's Coil (Blasted Lands): one Shadowsworn per spot instead of 2-4, respawn 5 minutes
  D20 Azsh'ir Idols and Ore Heaps disappear when used (no repeat credit), back after 5 minutes
  D21 Red Reaches (Blasted Lands): 457 frozen murloc / tadpole / crate convoy spawns removed
  D22 Deathly Usher (Blasted Lands) offers the teleport for You Are Rakh'likh, Demon

How to use (same as the world updates):
  1. Control panel: stop everything, back up.
  2. Start MySQL only.
  3. Run "Apply Custom Fixes.bat" and wait for DONE.
  4. Run "Check Custom Fixes.bat": all 17 lines must say APPLIED.
  5. Start all servers.
Undo: "Revert Custom Fixes.bat" (restores every row exactly as it was), then Check: all NOT APPLIED.
All three files are safe to run more than once.
