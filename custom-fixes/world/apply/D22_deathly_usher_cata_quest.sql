-- D22 Deathly Usher (8816, Blasted Lands) offers "I wish to face the Defiler." for You Are Rakh'likh, Demon (25701 Horde / 26171 Alliance)
--     and teleports you to the Rise of the Defiler. Its old C++ script only knew the pre-Cataclysm quest 3628 (with item 10757), so it showed no option.
UPDATE `creature_template` SET `AIName` = 'SmartAI', `ScriptName` = '' WHERE `entry` = 8816;
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 15 AND `SourceGroup` = 1541 AND `SourceEntry` = 0 AND `ElseGroup` IN (1, 2);
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`) VALUES
(15, 1541, 0, 0, 1, 9, 0, 25701, 0, 0, 0, 0, 0, '', 'Deathly Usher - Show option if quest 25701 is taken'),
(15, 1541, 0, 0, 2, 9, 0, 26171, 0, 0, 0, 0, 0, '', 'Deathly Usher - Show option if quest 26171 is taken');
DELETE FROM `smart_scripts` WHERE `entryorguid` = 8816 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_param4`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(8816, 0, 0, 1, 62, 0, 100, 0, 1541, 0, 0, 0, 0, 72, 0, 0, 0, 0, 0, 0, 7, 0, 0, 0, 0, 0, 0, 0, 0, 'Deathly Usher - On Gossip Option 0 Selected - Close Gossip'),
(8816, 0, 1, 0, 61, 0, 100, 0, 0, 0, 0, 0, 0, 11, 12885, 2, 0, 0, 0, 0, 7, 0, 0, 0, 0, 0, 0, 0, 0, 'Deathly Usher - Linked - Cast Teleport to Razelikh on Invoker');
