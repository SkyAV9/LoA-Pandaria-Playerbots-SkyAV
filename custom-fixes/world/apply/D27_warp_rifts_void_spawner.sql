-- D27 The Warp Rifts (10278, Hellfire Peninsula): the Void Spawner that the Unstable Warp Rift Generator summons lets out three Unstable Voidwalkers
--     and then disappears, instead of summoning one every 15-23 s for ever; the permanent Void Spawner (318417) and the five permanent Unstable
--     Voidwalkers in the Warp Fields (102284-102288) are removed, so they only come from the generator. As AzerothCore has it.
DELETE FROM `creature_addon` WHERE `guid` IN (318417, 102284, 102285, 102286, 102287, 102288);
DELETE FROM `creature` WHERE `guid` IN (318417, 102284, 102285, 102286, 102287, 102288);
DELETE FROM `smart_scripts` WHERE `entryorguid` = 20143 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_param4`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(20143, 0, 0, 1, 1, 0, 100, 0, 2000, 5000, 15000, 23000, 0, 11, 34943, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Void Spawner - Quest - Warp Rifts - Out of Combat - Cast ''Summon Unstable Voidwalker'''),
(20143, 0, 1, 0, 61, 0, 100, 0, 0, 0, 0, 0, 0, 23, 1, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Void Spawner - Linked - Increment Phase By 1'),
(20143, 0, 2, 0, 1, 4, 100, 0, 0, 0, 0, 0, 0, 41, 1000, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Void Spawner - Out of Combat (Phase 3) - Despawn In 1000 ms');
