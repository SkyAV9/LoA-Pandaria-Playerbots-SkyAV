-- D34 Hellfire Peninsula, Bloody Vengeance: after the horn, Urtrak had no AI (did not speak or attack), the Unyielding ghosts did not speak and
--     lingered after the fight, and the kill gave no credit when the ghosts tagged Urtrak first. Ported from AzerothCore: Urtrak shouts and
--     attacks the nearest player, the Captain shouts and the ghosts attack Urtrak, and the ghosts fade 10 s after leaving combat. Added: the
--     player who blew the horn always gets the kill credit when Urtrak dies. The horn's event script loses its three broken lines (two texts
--     that point at missing strings and an unknown command 26); its summons are unchanged.
DELETE FROM `event_scripts` WHERE `id` = 12823 AND `command` IN (0, 26);
UPDATE `creature_template` SET `AIName` = 'SmartAI', `ScriptName` = '' WHERE `entry` = 19862;
DELETE FROM `creature_text` WHERE `CreatureID` IN (19862, 19864) AND `GroupID` = 0;
INSERT INTO `creature_text` (`CreatureID`, `GroupID`, `ID`, `Text`, `Type`, `Language`, `Probability`, `Emote`, `Duration`, `Sound`, `SoundType`, `BroadcastTextId`, `TextRange`, `comment`) VALUES
(19862, 0, 0, 'Urtrak kill you!', 12, 0, 100, 0, 0, 0, 0, 17457, 0, 'Urtrak - On Spawn'),
(19864, 0, 0, 'Vengeance is ours!  Attack my brothers!', 12, 0, 100, 0, 0, 0, 0, 17458, 0, 'Vengeful Unyielding Captain - On Spawn');
DELETE FROM `smart_scripts` WHERE `entryorguid` IN (19862, 19864, 20137) AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_param4`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(19862, 0, 0, 0, 60, 0, 100, 1, 1000, 1000, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Urtrak - On Update - Say Line 0'),
(19862, 0, 1, 0, 1, 0, 100, 0, 2000, 2000, 2000, 2000, 0, 49, 0, 0, 0, 0, 0, 0, 21, 30, 0, 0, 0, 0, 0, 0, 0, 'Urtrak - Out of Combat - Attack Closest Player'),
(19862, 0, 2, 0, 6, 0, 100, 0, 0, 0, 0, 0, 0, 33, 19862, 0, 0, 0, 0, 0, 23, 0, 0, 0, 0, 0, 0, 0, 0, 'Urtrak - On Death - Kill Credit to Horn Blower'),
(19864, 0, 0, 0, 0, 0, 100, 0, 2000, 4000, 8000, 12000, 0, 11, 11976, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 'Vengeful Unyielding Captain - In Combat - Cast ''Strike'''),
(19864, 0, 1, 0, 60, 0, 100, 1, 500, 500, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Vengeful Unyielding Captain - On Update - Say Line 0'),
(19864, 0, 2, 0, 1, 0, 100, 0, 2500, 2500, 2500, 2500, 0, 49, 0, 0, 0, 0, 0, 0, 19, 19862, 0, 0, 0, 0, 0, 0, 0, 'Vengeful Unyielding Captain - Out of Combat - Attack Urtrak'),
(19864, 0, 3, 0, 1, 0, 100, 0, 10000, 10000, 10000, 10000, 0, 41, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Vengeful Unyielding Captain - Out of Combat - Despawn'),
(20137, 0, 0, 0, 0, 0, 100, 0, 2000, 4000, 8000, 12000, 0, 11, 11976, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 'Vengeful Unyielding Footman - In Combat - Cast ''Strike'''),
(20137, 0, 1, 0, 1, 0, 100, 0, 2500, 2500, 2500, 2500, 0, 49, 0, 0, 0, 0, 0, 0, 19, 19862, 0, 0, 0, 0, 0, 0, 0, 'Vengeful Unyielding Footman - Out of Combat - Attack Urtrak'),
(20137, 0, 2, 0, 1, 0, 100, 0, 10000, 10000, 10000, 10000, 0, 41, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Vengeful Unyielding Footman - Out of Combat - Despawn');
