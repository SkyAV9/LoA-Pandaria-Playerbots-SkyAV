-- Read-only: shows APPLIED / NOT APPLIED for each custom fix.
SELECT 'D4'  AS `Fix`, IF((SELECT COUNT(*) FROM `trinity_string` WHERE `entry` BETWEEN 10001 AND 10048) = 48, 'APPLIED', 'NOT APPLIED') AS `Status`, 'Outland/EPL world-PvP announcements' AS `What`
UNION ALL SELECT 'D6',  IF(EXISTS(SELECT 1 FROM `creature_template_movement` WHERE `CreatureId` = 39022 AND `Swim` = 0), 'APPLIED', 'NOT APPLIED'), 'Tidal Strider wades'
UNION ALL SELECT 'D7',  IF((SELECT `flags` FROM `gameobject_template_addon` WHERE `entry` = 176248) = 0, 'APPLIED', 'NOT APPLIED'), 'Premium Grimm Tobacco box opens'
UNION ALL SELECT 'D8',  IF((SELECT `unit_flags` & 33554432 FROM `creature_template` WHERE `entry` = 48457) = 0 AND (SELECT COUNT(*) FROM `smart_scripts` WHERE `entryorguid` = 48457 AND `source_type` = 0) = 2, 'APPLIED', 'NOT APPLIED'), 'Squirrely Clean squirrels'
UNION ALL SELECT 'D9',  IF((SELECT `unit_flags` & 33554432 FROM `creature_template` WHERE `entry` = 48681) <> 0, 'APPLIED', 'NOT APPLIED'), 'Arcane Rollers untouchable'
UNION ALL SELECT 'D10', IF((SELECT COUNT(*) FROM `creature` WHERE `guid` IN (52998, 52999, 53012)) = 0, 'APPLIED', 'NOT APPLIED'), 'BRD duplicate rares removed'
UNION ALL SELECT 'D11', IF((SELECT COUNT(*) FROM `creature` WHERE `guid` IN (322265, 327507)) = 0, 'APPLIED', 'NOT APPLIED'), 'Ring of Law static bosses removed'
UNION ALL SELECT 'D12', IF((SELECT `ChanceOrQuestChance` FROM `creature_loot_template` WHERE `entry` = 9024 AND `item` = 64305) = -100, 'APPLIED', 'NOT APPLIED'), 'Loregrain''s Grimoire always drops'
UNION ALL SELECT 'D13', IF((SELECT COUNT(*) FROM `creature_text` WHERE `Type` IN (12, 14) AND `Text` LIKE '\\%s %') = 0, 'APPLIED', 'NOT APPLIED'), 'Emote texts as emotes'
UNION ALL SELECT 'D14', IF((SELECT `unit_flags` & 33554432 FROM `creature_template` WHERE `entry` = 9503) = 0, 'APPLIED', 'NOT APPLIED'), 'Private Rocknot selectable'
UNION ALL SELECT 'D16', IF((SELECT COUNT(*) FROM `smart_scripts` WHERE `source_type` = 0 AND ((`entryorguid` = 41163 AND `action_param1` = 84257) OR (`entryorguid` IN (4393, 4394) AND `action_param1` = 73135))) = 0, 'APPLIED', 'NOT APPLIED'), 'No teleporting mobs';
