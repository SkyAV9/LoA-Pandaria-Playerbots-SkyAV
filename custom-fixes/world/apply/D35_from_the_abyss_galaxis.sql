-- D35 Hellfire Peninsula, Void Ridge, From the Abyss: Void Baron Galaxis and the Void Spawner rift stood at Void Ridge permanently, before the
--     Warp Rift Generator was used. Galaxis, a flying creature, walked a waypoint path that led off the cliff edge, where he kept bobbing in the
--     air. The Warp Rift Generator's event script (13037) already summons him for 4 minutes. AzerothCore has neither spawn. The two spawns and
--     Galaxis's path are removed, and, as in AzerothCore, Galaxis opens a Summoning Voidstorm at the rift for 30 seconds when he is summoned.
--     Revised 3 Dec: the rift itself (Void Spawner 20229) now appears with Galaxis for 4 minutes at its old spot, always with its visible
--     rift model (the template picks an invisible model half the time). As in AzerothCore, Galaxis now appears above the rift and flies down
--     to his spot on the ridge, which becomes his home position (the Warp Rift Generator's summon point is moved to AzerothCore's).
UPDATE `event_scripts` SET `x` = -1243.23, `y` = 1312.41, `z` = 3.55, `o` = 1.34 WHERE `id` = 13037 AND `command` = 10 AND `datalong` = 16939;
DELETE FROM `waypoint_data` WHERE `id` = 313949;
DELETE FROM `creature_addon` WHERE `guid` IN (313948, 313949);
DELETE FROM `creature` WHERE (`guid` = 313949 AND `id` = 16939) OR (`guid` = 313948 AND `id` = 20229);
UPDATE `creature_template` SET `AIName` = 'SmartAI', `ScriptName` = '' WHERE `entry` = 20229;
DELETE FROM `smart_scripts` WHERE `entryorguid` = 16939 AND `source_type` = 0 AND `id` BETWEEN 3 AND 7;
DELETE FROM `smart_scripts` WHERE `entryorguid` = 20229 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_param4`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(16939, 0, 3, 0, 54, 0, 100, 65537, 0, 0, 0, 0, 0, 12, 22146, 3, 30000, 0, 0, 0, 8, 0, 0, 0, 0, -1243.23, 1312.41, -1, 0, 'Void Baron Galaxis - On Just Summoned - Summon Summoning Voidstorm (No Repeat/Reset)'),
(16939, 0, 4, 0, 54, 0, 100, 65537, 0, 0, 0, 0, 0, 12, 20229, 3, 240000, 0, 0, 0, 8, 0, 0, 0, 0, -1234.5, 1316.28, -6.60622, 2.33874, 'Void Baron Galaxis - On Just Summoned - Summon Void Spawner rift for 4 min (No Repeat/Reset)'),
(16939, 0, 5, 0, 54, 0, 100, 65537, 0, 0, 0, 0, 0, 60, 1, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Void Baron Galaxis - On Just Summoned - Set Fly On (No Repeat/Reset)'),
(16939, 0, 6, 0, 60, 0, 100, 65537, 2000, 2000, 0, 0, 0, 69, 1, 0, 0, 0, 0, 0, 8, 0, 0, 0, 0, -1232.9, 1355.96, 5.23, 1, 'Void Baron Galaxis - On Update - Fly Down To Ridge (No Repeat/Reset)'),
(16939, 0, 7, 0, 34, 0, 100, 65537, 8, 1, 0, 0, 0, 101, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Void Baron Galaxis - On Reached Point 1 - Set Home Position (No Repeat/Reset)'),
(20229, 0, 0, 0, 54, 0, 100, 0, 0, 0, 0, 0, 0, 3, 0, 18684, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Void Spawner - Quest - Void Ridge - Galaxis - On Just Summoned - Morph to rift model');
