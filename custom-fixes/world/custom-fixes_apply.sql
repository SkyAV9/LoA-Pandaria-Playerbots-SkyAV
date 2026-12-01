-- Custom world database fixes (all), generated from apply/*.sql. Safe to run more than once.

-- D4  Outland / Eastern Plaguelands world-PvP announcements: trinity_string 10001-10048 were missing
DELETE FROM `trinity_string` WHERE `entry` BETWEEN 10001 AND 10048;
INSERT INTO `trinity_string` (`entry`, `content_default`) VALUES
(10001, 'The Horde has taken The Overlook!'),
(10002, 'The Alliance has taken The Overlook!'),
(10003, 'The Horde has taken The Stadium!'),
(10004, 'The Alliance has taken The Stadium!'),
(10005, 'The Horde has taken Broken Hill!'),
(10006, 'The Alliance has taken Broken Hill!'),
(10007, 'The Horde lost The Overlook!'),
(10008, 'The Alliance lost The Overlook!'),
(10009, 'The Horde lost The Stadium!'),
(10010, 'The Alliance lost The Stadium!'),
(10011, 'The Horde lost Broken Hill!'),
(10012, 'The Alliance lost Broken Hill!'),
(10013, 'The Horde has taken the West Beacon!'),
(10014, 'The Alliance has taken the West Beacon!'),
(10015, 'The Horde has taken the East Beacon!'),
(10016, 'The Alliance has taken the East Beacon!'),
(10017, 'The Horde has captured the Twin Spire Graveyard!'),
(10018, 'The Alliance has captured the Twin Spire Graveyard!'),
(10019, 'The Horde lost the West Beacon!'),
(10020, 'The Alliance lost the West Beacon!'),
(10021, 'The Horde lost the East Beacon!'),
(10022, 'The Alliance lost the East Beacon!'),
(10023, 'The Horde lost the Twin Spire Graveyard!'),
(10024, 'The Alliance lost the Twin Spire Graveyard!'),
(10025, 'The Horde has captured Halaa!'),
(10026, 'The Alliance has captured Halaa!'),
(10027, 'The Horde lost Halaa!'),
(10028, 'The Alliance lost Halaa!'),
(10029, 'The Horde has taken a Spirit Tower!'),
(10030, 'The Alliance has taken a Spirit Tower!'),
(10031, 'The Horde lost a Spirit Tower!'),
(10032, 'The Alliance lost a Spirit Tower!'),
(10033, 'The Horde has taken the Northpass Tower!'),
(10034, 'The Alliance has taken the Northpass Tower!'),
(10035, 'The Horde has taken the Eastwall Tower!'),
(10036, 'The Alliance has taken the Eastwall Tower!'),
(10037, 'The Horde has taken the Crown Guard Tower!'),
(10038, 'The Alliance has taken the Crown Guard Tower!'),
(10039, 'The Horde has taken the Plaguewood Tower!'),
(10040, 'The Alliance has taken the Plaguewood Tower!'),
(10041, 'The Horde lost the Northpass Tower!'),
(10042, 'The Alliance lost the Northpass Tower!'),
(10043, 'The Horde lost the Eastwall Tower!'),
(10044, 'The Alliance lost the Eastwall Tower!'),
(10045, 'The Horde lost the Crown Guard Tower!'),
(10046, 'The Alliance lost the Crown Guard Tower!'),
(10047, 'The Horde lost the Plaguewood Tower!'),
(10048, 'The Alliance lost the Plaguewood Tower!');

-- D6  Tidal Strider (39022, Tanaris shore) wades instead of swimming
DELETE FROM `creature_template_movement` WHERE `CreatureId` = 39022;
INSERT INTO `creature_template_movement` (`CreatureId`, `Ground`, `Swim`, `Flight`, `Rooted`) VALUES (39022, 1, 0, 0, 0);

-- D7  Premium Grimm Tobacco box (176248, Stratholme, The Great Fras Siabi 27192) can be opened
UPDATE `gameobject_template_addon` SET `flags` = 0 WHERE `entry` = 176248;

-- D8  Squirrely Clean (28361): Tainted Squirrels clickable, the scrub gives credit
UPDATE `creature_template` SET `unit_flags` = `unit_flags` & ~33554432, `AIName` = 'SmartAI' WHERE `entry` = 48457;
DELETE FROM `smart_scripts` WHERE `entryorguid` = 48457 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`target_type`,`comment`) VALUES
(48457,0,0,1,8,0,100,0,90103,0,0,0,33,48457,0,0,7,'Tainted Squirrel - On Spellhit Scrub - Kill Credit'),
(48457,0,1,0,61,0,100,0,0,0,0,0,41,2000,0,0,1,'Tainted Squirrel - Linked - Despawn in 2 s');

-- D9  Arcane Rollers (48681, Winterspring) are an untouchable hazard, no longer pulled by AoE
UPDATE `creature_template` SET `unit_flags` = `unit_flags` | 2 | 256 | 512 | 33554432 WHERE `entry` = 48681;

-- D10 Blackrock Depths: no second Warder Stilgiss / Verek / Pyromancer Loregrain from the old rare pools
DELETE FROM `pool_creature` WHERE `guid` IN (52998, 52999, 53012);
DELETE FROM `creature_addon` WHERE `guid` IN (52998, 52999, 53012);
DELETE FROM `creature` WHERE `guid` IN (52998, 52999, 53012);

-- D11 Blackrock Depths, Ring of Law: no permanent Eviscerator / Ok'thor behind the boss gate
DELETE FROM `creature_addon` WHERE `guid` IN (322265, 327507);
DELETE FROM `creature` WHERE `guid` IN (322265, 327507);

-- D12 Loregrain's Grimoire (64305) always drops from Pyromancer Loregrain (9024)
UPDATE `creature_loot_template` SET `ChanceOrQuestChance` = -100 WHERE `entry` = 9024 AND `item` = 64305;

-- D13 Emote texts ("%s attempts to run away in fear!", "%s laughs." ...) shown as emotes, not speech with a literal %s
UPDATE `creature_text` SET `Type` = 16 WHERE `Type` IN (12, 14) AND `Text` LIKE '\\%s %';

-- D14 Private Rocknot (9503, Blackrock Depths) can be selected
UPDATE `creature_template` SET `unit_flags` = `unit_flags` & ~33554432 WHERE `entry` = 9503;

-- D16 No more teleporting by Illycor (41163) or the Dustwallow swamp oozes (4393, 4394)
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` = 41163 AND `id` = 0 AND `action_type` = 11 AND `action_param1` = 84257;
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` IN (4393, 4394) AND `id` = 2 AND `action_type` = 11 AND `action_param1` = 73135;

SELECT 'RESULT: custom fixes applied - run Check Custom Fixes.bat to confirm' AS ``;
