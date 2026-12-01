-- Undo all custom world database fixes, generated from revert/*.sql. Safe to run more than once.

-- Undo D4: restores the rows as they were at build 171e74a7. Safe to run more than once.
DELETE FROM `trinity_string` WHERE `entry` BETWEEN 10001 AND 10048;

-- Undo D6: restores the rows as they were at build 171e74a7. Safe to run more than once.
DELETE FROM `creature_template_movement` WHERE `CreatureId` = 39022;

-- Undo D7: restores the rows as they were at build 171e74a7. Safe to run more than once.
UPDATE `gameobject_template_addon` SET `flags` = 4 WHERE `entry` = 176248;

-- Undo D8: restores the rows as they were at build 171e74a7. Safe to run more than once.
UPDATE `creature_template` SET `unit_flags` = `unit_flags` | 33554432, `AIName` = '' WHERE `entry` = 48457;
DELETE FROM `smart_scripts` WHERE `entryorguid` = 48457 AND `source_type` = 0;

-- Undo D9: restores the rows as they were at build 171e74a7. Safe to run more than once.
UPDATE `creature_template` SET `unit_flags` = 0 WHERE `entry` = 48681;

-- Undo D10: restores the rows as they were at build 171e74a7. Safe to run more than once.
DELETE FROM `pool_creature` WHERE `guid` IN (52998, 52999, 53012);
DELETE FROM `creature` WHERE `guid` IN (52998, 52999, 53012);
INSERT INTO `creature` (`guid`, `id`, `map`, `zoneId`, `areaId`, `spawnMask`, `phaseMask`, `phaseId`, `phaseGroup`, `modelid`, `equipment_id`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `spawntimesecs_max`, `wander_distance`, `currentwaypoint`, `curhealth`, `curmana`, `MovementType`, `npcflag`, `npcflag2`, `unit_flags`, `unit_flags2`, `dynamicflags`, `ScriptName`, `walk_mode`, `VerifiedBuild`) VALUES (52998,9024,230,1584,1584,2,1,0,0,0,0,530.168,-243.93,-43.018,2.23402,43200,0,0,0,24900,23250,0,0,0,0,0,0,'',0,0);
INSERT INTO `creature` (`guid`, `id`, `map`, `zoneId`, `areaId`, `spawnMask`, `phaseMask`, `phaseId`, `phaseGroup`, `modelid`, `equipment_id`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `spawntimesecs_max`, `wander_distance`, `currentwaypoint`, `curhealth`, `curmana`, `MovementType`, `npcflag`, `npcflag2`, `unit_flags`, `unit_flags2`, `dynamicflags`, `ScriptName`, `walk_mode`, `VerifiedBuild`) VALUES (52999,9041,230,1584,1584,2,1,0,0,0,0,823.387,-342.278,-50.1077,0.785398,43200,0,0,0,12156,10205,0,0,0,0,0,0,'',0,0);
INSERT INTO `creature` (`guid`, `id`, `map`, `zoneId`, `areaId`, `spawnMask`, `phaseMask`, `phaseId`, `phaseGroup`, `modelid`, `equipment_id`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `spawntimesecs_max`, `wander_distance`, `currentwaypoint`, `curhealth`, `curmana`, `MovementType`, `npcflag`, `npcflag2`, `unit_flags`, `unit_flags2`, `dynamicflags`, `ScriptName`, `walk_mode`, `VerifiedBuild`) VALUES (53012,9042,230,1584,1584,2,1,0,0,0,0,821.706,-340.384,-50.1076,0.750492,43200,0,0,0,9812,100,0,0,0,0,0,0,'',0,0);
INSERT INTO `pool_creature` (`guid`, `pool_entry`, `chance`, `description`) VALUES (52998,185,12,'9024 Pyromancer Loregrain');
INSERT INTO `pool_creature` (`guid`, `pool_entry`, `chance`, `description`) VALUES (52999,226,12,'9041 Warder Stilgiss');
INSERT INTO `pool_creature` (`guid`, `pool_entry`, `chance`, `description`) VALUES (53012,221,12,'9042 Verek');

-- Undo D11: restores the rows as they were at build 171e74a7. Safe to run more than once.
DELETE FROM `creature_addon` WHERE `guid` IN (322265, 327507);
DELETE FROM `creature` WHERE `guid` IN (322265, 327507);
INSERT INTO `creature` (`guid`, `id`, `map`, `zoneId`, `areaId`, `spawnMask`, `phaseMask`, `phaseId`, `phaseGroup`, `modelid`, `equipment_id`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `spawntimesecs_max`, `wander_distance`, `currentwaypoint`, `curhealth`, `curmana`, `MovementType`, `npcflag`, `npcflag2`, `unit_flags`, `unit_flags2`, `dynamicflags`, `ScriptName`, `walk_mode`, `VerifiedBuild`) VALUES (322265,9029,230,1584,1584,2,1,0,0,523,0,667.203,-167.951,-56.5628,3.56891,7200,0,0,0,37940,9615,2,0,0,0,0,0,'',0,0);
INSERT INTO `creature` (`guid`, `id`, `map`, `zoneId`, `areaId`, `spawnMask`, `phaseMask`, `phaseId`, `phaseGroup`, `modelid`, `equipment_id`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `spawntimesecs_max`, `wander_distance`, `currentwaypoint`, `curhealth`, `curmana`, `MovementType`, `npcflag`, `npcflag2`, `unit_flags`, `unit_flags2`, `dynamicflags`, `ScriptName`, `walk_mode`, `VerifiedBuild`) VALUES (327507,9030,230,1584,1584,2,1,0,0,11538,0,668.375,-167.418,-56.5841,3.56891,7200,0,0,0,37940,15384,2,0,0,0,0,0,'',0,0);
INSERT INTO `creature_addon` (`guid`, `path_id`, `mount`, `MountCreatureID`, `StandState`, `AnimTier`, `VisFlags`, `SheathState`, `PvPFlags`, `emote`, `aiAnimKit`, `movementAnimKit`, `meleeAnimKit`, `visibilityDistanceType`, `auras`) VALUES (322265,322265,0,0,0,0,0,1,0,0,0,0,0,0,NULL);
INSERT INTO `creature_addon` (`guid`, `path_id`, `mount`, `MountCreatureID`, `StandState`, `AnimTier`, `VisFlags`, `SheathState`, `PvPFlags`, `emote`, `aiAnimKit`, `movementAnimKit`, `meleeAnimKit`, `visibilityDistanceType`, `auras`) VALUES (327507,327507,0,0,0,0,0,0,0,0,0,0,0,0,NULL);

-- Undo D12: restores the rows as they were at build 171e74a7. Safe to run more than once.
UPDATE `creature_loot_template` SET `ChanceOrQuestChance` = -8.5427 WHERE `entry` = 9024 AND `item` = 64305;

-- Undo D13: restores the rows as they were at build 171e74a7. Safe to run more than once.
UPDATE `creature_text` SET `Type` = 12 WHERE `CreatureID` = 3840 AND `GroupID` = 0 AND `ID` = 0 AND `Type` = 16;
UPDATE `creature_text` SET `Type` = 12 WHERE `CreatureID` = 4520 AND `GroupID` = 0 AND `ID` = 0 AND `Type` = 16;
UPDATE `creature_text` SET `Type` = 12 WHERE `CreatureID` = 4530 AND `GroupID` = 0 AND `ID` = 0 AND `Type` = 16;
UPDATE `creature_text` SET `Type` = 12 WHERE `CreatureID` = 4531 AND `GroupID` = 0 AND `ID` = 0 AND `Type` = 16;
UPDATE `creature_text` SET `Type` = 12 WHERE `CreatureID` = 4532 AND `GroupID` = 0 AND `ID` = 0 AND `Type` = 16;
UPDATE `creature_text` SET `Type` = 12 WHERE `CreatureID` = 8895 AND `GroupID` = 0 AND `ID` = 0 AND `Type` = 16;
UPDATE `creature_text` SET `Type` = 12 WHERE `CreatureID` = 8896 AND `GroupID` = 0 AND `ID` = 0 AND `Type` = 16;
UPDATE `creature_text` SET `Type` = 12 WHERE `CreatureID` = 8900 AND `GroupID` = 0 AND `ID` = 0 AND `Type` = 16;
UPDATE `creature_text` SET `Type` = 12 WHERE `CreatureID` = 8904 AND `GroupID` = 0 AND `ID` = 0 AND `Type` = 16;
UPDATE `creature_text` SET `Type` = 12 WHERE `CreatureID` = 8913 AND `GroupID` = 0 AND `ID` = 0 AND `Type` = 16;
UPDATE `creature_text` SET `Type` = 12 WHERE `CreatureID` = 9500 AND `GroupID` = 3 AND `ID` = 0 AND `Type` = 16;
UPDATE `creature_text` SET `Type` = 12 WHERE `CreatureID` = 9503 AND `GroupID` = 5 AND `ID` = 0 AND `Type` = 16;
UPDATE `creature_text` SET `Type` = 14 WHERE `CreatureID` = 18831 AND `GroupID` = 3 AND `ID` = 1 AND `Type` = 16;
UPDATE `creature_text` SET `Type` = 14 WHERE `CreatureID` = 23420 AND `GroupID` = 3 AND `ID` = 0 AND `Type` = 16;
UPDATE `creature_text` SET `Type` = 14 WHERE `CreatureID` = 32914 AND `GroupID` = 1 AND `ID` = 0 AND `Type` = 16;
UPDATE `creature_text` SET `Type` = 14 WHERE `CreatureID` = 34780 AND `GroupID` = 11 AND `ID` = 0 AND `Type` = 16;
UPDATE `creature_text` SET `Type` = 12 WHERE `CreatureID` = 46250 AND `GroupID` = 0 AND `ID` = 0 AND `Type` = 16;
UPDATE `creature_text` SET `Type` = 12 WHERE `CreatureID` = 46252 AND `GroupID` = 0 AND `ID` = 0 AND `Type` = 16;
UPDATE `creature_text` SET `Type` = 12 WHERE `CreatureID` = 46261 AND `GroupID` = 0 AND `ID` = 0 AND `Type` = 16;

-- Undo D14: restores the rows as they were at build 171e74a7. Safe to run more than once.
UPDATE `creature_template` SET `unit_flags` = `unit_flags` | 33554432 WHERE `entry` = 9503;

-- Undo D16: restores the rows as they were at build 171e74a7. Safe to run more than once.
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND ((`entryorguid` = 41163 AND `id` = 0) OR (`entryorguid` IN (4393, 4394) AND `id` = 2));
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_param4`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES (4393,0,2,0,0,0,100,0,2000,3000,17000,21000,0,11,73135,0,0,0,0,0,2,0,0,0,0,0,0,0,0,'Acidic Swamp Ooze - In Combat - Cast \'Old Friends: Quest Accept & Bind\'');
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_param4`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES (4394,0,2,0,0,0,100,0,2000,3000,17000,21000,0,11,73135,0,0,0,0,0,2,0,0,0,0,0,0,0,0,'Bubbling Swamp Ooze - In Combat - Cast \'Old Friends: Quest Accept & Bind\'');
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_param4`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES (41163,0,0,0,0,0,100,0,2000,4500,14000,22000,0,11,84257,0,0,0,0,0,2,0,0,0,0,0,0,0,0,'Illycor - In Combat - Cast \'The Reckoning: Cancel Phase and Teleport\'');

SELECT 'RESULT: custom fixes reverted - run Check Custom Fixes.bat to confirm' AS ``;
