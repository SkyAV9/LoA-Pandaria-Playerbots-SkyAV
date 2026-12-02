-- D28 Outland burrowers (Crust Bursters, Tunnelers, Bone Crawlers, Nethermine Bursters) come out of the ground to fight. Their template keeps them
--     submerged (stand state 9) and nothing ever lifts it, so they spat at you from underground. Added as in AzerothCore: on aggro remove the
--     submerged state, on reset (spawn, evade) put it back. Two SmartAI rows per creature, after its existing ones.
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND (`entryorguid`, `id`) IN ((16844, 16), (16844, 17), (16857, 16), (16857, 17), (16968, 3), (16968, 4), (21380, 22), (21380, 23), (21849, 2), (21849, 3), (23285, 17), (23285, 18));
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_param4`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(16844, 0, 16, 0, 4, 0, 100, 0, 0, 0, 0, 0, 0, 91, 9, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Crust Burster - On Aggro - Emerge (remove stand state submerged)'),
(16844, 0, 17, 0, 25, 0, 100, 0, 0, 0, 0, 0, 0, 90, 9, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Crust Burster - On Reset - Submerge (set stand state submerged)'),
(16857, 0, 16, 0, 4, 0, 100, 0, 0, 0, 0, 0, 0, 91, 9, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Marauding Crust Burster - On Aggro - Emerge (remove stand state submerged)'),
(16857, 0, 17, 0, 25, 0, 100, 0, 0, 0, 0, 0, 0, 90, 9, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Marauding Crust Burster - On Reset - Submerge (set stand state submerged)'),
(16968, 0, 3, 0, 4, 0, 100, 0, 0, 0, 0, 0, 0, 91, 9, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Tunneler - On Aggro - Emerge (remove stand state submerged)'),
(16968, 0, 4, 0, 25, 0, 100, 0, 0, 0, 0, 0, 0, 90, 9, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Tunneler - On Reset - Submerge (set stand state submerged)'),
(21380, 0, 22, 0, 4, 0, 100, 0, 0, 0, 0, 0, 0, 91, 9, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Greater Crust Burster - On Aggro - Emerge (remove stand state submerged)'),
(21380, 0, 23, 0, 25, 0, 100, 0, 0, 0, 0, 0, 0, 90, 9, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Greater Crust Burster - On Reset - Submerge (set stand state submerged)'),
(21849, 0, 2, 0, 4, 0, 100, 0, 0, 0, 0, 0, 0, 91, 9, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Bone Crawler - On Aggro - Emerge (remove stand state submerged)'),
(21849, 0, 3, 0, 25, 0, 100, 0, 0, 0, 0, 0, 0, 90, 9, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Bone Crawler - On Reset - Submerge (set stand state submerged)'),
(23285, 0, 17, 0, 4, 0, 100, 0, 0, 0, 0, 0, 0, 91, 9, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Nethermine Burster - On Aggro - Emerge (remove stand state submerged)'),
(23285, 0, 18, 0, 25, 0, 100, 0, 0, 0, 0, 0, 0, 90, 9, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Nethermine Burster - On Reset - Submerge (set stand state submerged)');
