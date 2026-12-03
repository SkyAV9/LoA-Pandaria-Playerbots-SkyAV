-- D35 Hellfire Peninsula, Void Ridge, From the Abyss: Void Baron Galaxis and the Void Spawner rift stood at Void Ridge permanently, before the
--     Warp Rift Generator was used. Galaxis, a flying creature, walked a waypoint path that led off the cliff edge, where he kept bobbing in the
--     air. The Warp Rift Generator's event script (13037) already summons him for 4 minutes. AzerothCore has neither spawn. The two spawns and
--     Galaxis's path are removed, and, as in AzerothCore, Galaxis opens a Summoning Voidstorm at the rift for 30 seconds when he is summoned.
DELETE FROM `waypoint_data` WHERE `id` = 313949;
DELETE FROM `creature_addon` WHERE `guid` IN (313948, 313949);
DELETE FROM `creature` WHERE (`guid` = 313949 AND `id` = 16939) OR (`guid` = 313948 AND `id` = 20229);
DELETE FROM `smart_scripts` WHERE `entryorguid` = 16939 AND `source_type` = 0 AND `id` = 3;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_param4`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(16939, 0, 3, 0, 54, 0, 100, 65537, 0, 0, 0, 0, 0, 12, 22146, 3, 30000, 0, 0, 0, 8, 0, 0, 0, 0, -1243.23, 1312.41, -1, 0, 'Void Baron Galaxis - On Just Summoned - Summon Summoning Voidstorm (No Repeat/Reset)');
