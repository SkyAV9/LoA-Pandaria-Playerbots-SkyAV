-- Undo D8: restores the rows as they were at build 171e74a7. Safe to run more than once.
UPDATE `creature_template` SET `unit_flags` = `unit_flags` | 33554432, `AIName` = '' WHERE `entry` = 48457;
DELETE FROM `smart_scripts` WHERE `entryorguid` = 48457 AND `source_type` = 0;
