-- Undo D22: restores the rows as they were at build 171e74a7. Safe to run more than once.
UPDATE `creature_template` SET `AIName` = '', `ScriptName` = 'npc_deathly_usher' WHERE `entry` = 8816;
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 15 AND `SourceGroup` = 1541 AND `SourceEntry` = 0 AND `ElseGroup` IN (1, 2);
DELETE FROM `smart_scripts` WHERE `entryorguid` = 8816 AND `source_type` = 0;
