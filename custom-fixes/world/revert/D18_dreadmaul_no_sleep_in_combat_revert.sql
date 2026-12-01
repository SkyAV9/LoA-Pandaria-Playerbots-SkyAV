-- Undo D18: restores the rows as they were at build 171e74a7. Safe to run more than once.
UPDATE `creature_template_addon` SET `StandState` = 3 WHERE `entry` IN (5974, 5975, 5978);
UPDATE `creature_addon` SET `StandState` = 3 WHERE `guid` IN (163893, 163918, 164220, 164608);
