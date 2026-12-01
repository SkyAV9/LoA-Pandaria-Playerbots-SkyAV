-- D9  Arcane Rollers (48681, Winterspring) are an untouchable hazard, no longer pulled by AoE
UPDATE `creature_template` SET `unit_flags` = `unit_flags` | 2 | 256 | 512 | 33554432 WHERE `entry` = 48681;
