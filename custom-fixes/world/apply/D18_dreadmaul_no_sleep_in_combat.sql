-- D18 Dreadmaul ogres (Blasted Lands) no longer fight in their sleeping pose
UPDATE `creature_template_addon` SET `StandState` = 0 WHERE `entry` IN (5974, 5975, 5978) AND `StandState` = 3;
UPDATE `creature_addon` SET `StandState` = 0 WHERE `guid` IN (163893, 163918, 164220, 164608) AND `StandState` = 3;
