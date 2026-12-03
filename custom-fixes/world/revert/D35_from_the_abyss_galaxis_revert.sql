-- Undo D35: restores the rows as they were at build 171e74a7. Safe to run more than once.
DELETE FROM `waypoint_data` WHERE `id` = 313949;
DELETE FROM `creature_addon` WHERE `guid` IN (313948, 313949);
DELETE FROM `creature` WHERE `guid` IN (313948, 313949);
DELETE FROM `smart_scripts` WHERE `entryorguid` = 16939 AND `source_type` = 0 AND `id` BETWEEN 3 AND 7;
DELETE FROM `smart_scripts` WHERE `entryorguid` = 20229 AND `source_type` = 0;
UPDATE `creature_template` SET `AIName` = '', `ScriptName` = '' WHERE `entry` = 20229;
UPDATE `event_scripts` SET `x` = -1237.85, `y` = 1347.8, `z` = 6.29, `o` = 1.06 WHERE `id` = 13037 AND `command` = 10 AND `datalong` = 16939;
INSERT INTO `creature` (`guid`, `id`, `map`, `zoneId`, `areaId`, `spawnMask`, `phaseMask`, `phaseId`, `phaseGroup`, `modelid`, `equipment_id`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `spawntimesecs_max`, `wander_distance`, `currentwaypoint`, `curhealth`, `curmana`, `MovementType`, `npcflag`, `npcflag2`, `unit_flags`, `unit_flags2`, `dynamicflags`, `ScriptName`, `walk_mode`, `VerifiedBuild`) VALUES (313948,20229,530,3483,3802,1,1,0,0,18684,0,-1234.5,1316.28,-6.60622,2.33874,300,0,0,0,300,0,0,0,0,0,0,0,'',0,0);
INSERT INTO `creature` (`guid`, `id`, `map`, `zoneId`, `areaId`, `spawnMask`, `phaseMask`, `phaseId`, `phaseGroup`, `modelid`, `equipment_id`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `spawntimesecs_max`, `wander_distance`, `currentwaypoint`, `curhealth`, `curmana`, `MovementType`, `npcflag`, `npcflag2`, `unit_flags`, `unit_flags2`, `dynamicflags`, `ScriptName`, `walk_mode`, `VerifiedBuild`) VALUES (313949,16939,530,3483,3802,1,1,0,0,18958,0,-1235.67,1310.91,-6.46053,1.5203,300,0,0,0,5527,0,2,0,0,0,0,0,'',0,0);
INSERT INTO `creature_addon` (`guid`, `path_id`, `mount`, `MountCreatureID`, `StandState`, `AnimTier`, `VisFlags`, `SheathState`, `PvPFlags`, `emote`, `aiAnimKit`, `movementAnimKit`, `meleeAnimKit`, `visibilityDistanceType`, `auras`) VALUES (313949,313949,0,0,0,0,0,0,0,0,0,0,0,0,NULL);
INSERT INTO `waypoint_data` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `delay`, `move_flag`, `action`, `action_chance`, `wpguid`, `entry`) VALUES (313949,1,-1236.11,1308.72,-6.92709,0,0,0,0,100,0,NULL);
INSERT INTO `waypoint_data` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `delay`, `move_flag`, `action`, `action_chance`, `wpguid`, `entry`) VALUES (313949,2,-1235.73,1309.64,-6.92709,0,0,0,0,100,0,NULL);
INSERT INTO `waypoint_data` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `delay`, `move_flag`, `action`, `action_chance`, `wpguid`, `entry`) VALUES (313949,3,-1234,1347.76,7.34196,0,0,0,0,100,0,NULL);
INSERT INTO `waypoint_data` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `delay`, `move_flag`, `action`, `action_chance`, `wpguid`, `entry`) VALUES (313949,4,-1234,1347.76,7.34196,0,0,0,0,100,0,NULL);
