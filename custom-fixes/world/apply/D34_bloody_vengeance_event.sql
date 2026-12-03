-- D34 Hellfire Peninsula, Bloody Vengeance: killing Urtrak gave no quest credit. The summoned Unyielding ghosts fight him, and a creature only
--     gives kill credit when players deal at least half of its damage. Urtrak also had no AI (he stood on the siege tower, said nothing) and the
--     ghosts stayed for 3 minutes after the fight. Ported from AzerothCore: Urtrak shouts and attacks the nearest player, the Captain shouts
--     and the ghosts attack Urtrak, the ghosts fade once the fight is over, and Urtrak gives credit to whoever tagged him however much the ghosts
--     helped (and to the player who blew the horn if the ghosts kill him before anyone tags him). The horn's event script loses three broken rows (two say lines pointing at a missing text table, one unknown command 26).
UPDATE `creature_template` SET `AIName` = 'SmartAI', `ScriptName` = '', `flags_extra` = `flags_extra` | 4194304 WHERE `entry` = 19862;
DELETE FROM `creature_text` WHERE `CreatureID` IN (19862, 19864);
INSERT INTO `creature_text` (`CreatureID`, `GroupID`, `ID`, `Text`, `Type`, `Language`, `Probability`, `Emote`, `Duration`, `Sound`, `SoundType`, `BroadcastTextId`, `TextRange`, `comment`) VALUES
(19862, 0, 0, 'Urtrak kill you!', 12, 0, 100, 0, 0, 0, 0, 17457, 0, 'Urtrak'),
(19864, 0, 0, 'Vengeance is ours!  Attack my brothers!', 12, 0, 100, 0, 0, 0, 0, 17458, 0, 'Vengeful Unyielding Captain');
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND (`entryorguid` = 19862 OR (`entryorguid` IN (19864, 20137) AND `id` > 0));
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_param4`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(19862, 0, 0, 0, 60, 0, 100, 65537, 1000, 1000, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Urtrak - On Update - Say Line 0'),
(19862, 0, 1, 0, 1, 0, 100, 65537, 2000, 2000, 0, 0, 0, 49, 0, 0, 0, 0, 0, 0, 21, 30, 0, 0, 0, 0, 0, 0, 0, 'Urtrak - Out of Combat - Attack Closest Player'),
(19862, 0, 2, 0, 6, 0, 100, 0, 0, 0, 0, 0, 0, 33, 19862, 0, 0, 0, 0, 0, 23, 0, 0, 0, 0, 0, 0, 0, 0, 'Urtrak - On Death - Kill Credit to Horn Blower'),
(19864, 0, 1, 0, 60, 0, 100, 65537, 500, 500, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Vengeful Unyielding Captain - On Update - Say Line 0'),
(19864, 0, 2, 0, 1, 0, 100, 65537, 2500, 2500, 0, 0, 0, 49, 0, 0, 0, 0, 0, 0, 19, 19862, 30, 0, 0, 0, 0, 0, 0, 'Vengeful Unyielding Captain - Out of Combat - Attack Urtrak'),
(19864, 0, 3, 0, 1, 0, 100, 65537, 10000, 10000, 0, 0, 0, 41, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Vengeful Unyielding Captain - Out of Combat - Despawn'),
(20137, 0, 1, 0, 1, 0, 100, 65537, 2500, 2500, 0, 0, 0, 49, 0, 0, 0, 0, 0, 0, 19, 19862, 30, 0, 0, 0, 0, 0, 0, 'Vengeful Unyielding Footman - Out of Combat - Attack Urtrak'),
(20137, 0, 2, 0, 1, 0, 100, 65537, 10000, 10000, 0, 0, 0, 41, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Vengeful Unyielding Footman - Out of Combat - Despawn');
DELETE FROM `event_scripts` WHERE `id` = 12823 AND `command` IN (0, 26);
