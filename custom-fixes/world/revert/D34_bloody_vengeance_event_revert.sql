-- Undo D34: restores the rows as they were at build 171e74a7. Safe to run more than once.
UPDATE `creature_template` SET `AIName` = '', `ScriptName` = '', `flags_extra` = `flags_extra` & ~4194304 WHERE `entry` = 19862;
DELETE FROM `creature_text` WHERE `CreatureID` IN (19862, 19864);
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND (`entryorguid` = 19862 OR (`entryorguid` IN (19864, 20137) AND `id` > 0));
DELETE FROM `event_scripts` WHERE `id` = 12823 AND `command` IN (0, 26);
INSERT INTO `event_scripts` (`id`, `delay`, `command`, `datalong`, `datalong2`, `dataint`, `x`, `y`, `z`, `o`) VALUES (12823,1,0,0,19862,2000000715,0,0,0,0);
INSERT INTO `event_scripts` (`id`, `delay`, `command`, `datalong`, `datalong2`, `dataint`, `x`, `y`, `z`, `o`) VALUES (12823,3,26,0,19862,0,0,0,0,0);
INSERT INTO `event_scripts` (`id`, `delay`, `command`, `datalong`, `datalong2`, `dataint`, `x`, `y`, `z`, `o`) VALUES (12823,7,0,0,19864,2000000716,0,0,0,0);
