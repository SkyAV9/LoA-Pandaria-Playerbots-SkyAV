-- D12 Loregrain's Grimoire (64305) always drops from Pyromancer Loregrain (9024)
UPDATE `creature_loot_template` SET `ChanceOrQuestChance` = -100 WHERE `entry` = 9024 AND `item` = 64305;
