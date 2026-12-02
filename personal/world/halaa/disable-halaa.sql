-- Turn Halaa outdoor PvP off again (the old workaround).
DELETE FROM `disables` WHERE `sourceType` = 5 AND `entry` = 2;
INSERT INTO `disables` (`sourceType`, `entry`, `flags`, `params_0`, `params_1`, `comment`) VALUES (5, 2, 0, '', '', 'Halaa outdoor PvP off (crash workaround)');
SELECT 'RESULT: Halaa outdoor PvP disabled again' AS ``;
