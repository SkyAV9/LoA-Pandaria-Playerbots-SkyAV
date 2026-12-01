-- D8  Squirrely Clean (28361): Tainted Squirrels clickable, the scrub gives credit
UPDATE `creature_template` SET `unit_flags` = `unit_flags` & ~33554432, `AIName` = 'SmartAI' WHERE `entry` = 48457;
DELETE FROM `smart_scripts` WHERE `entryorguid` = 48457 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`target_type`,`comment`) VALUES
(48457,0,0,1,8,0,100,0,90103,0,0,0,33,48457,0,0,7,'Tainted Squirrel - On Spellhit Scrub - Kill Credit'),
(48457,0,1,0,61,0,100,0,0,0,0,0,41,2000,0,0,1,'Tainted Squirrel - Linked - Despawn in 2 s');
