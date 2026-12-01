-- Undo D12: restores the rows as they were at build 171e74a7. Safe to run more than once.
UPDATE `creature_loot_template` SET `ChanceOrQuestChance` = -8.5427 WHERE `entry` = 9024 AND `item` = 64305;
