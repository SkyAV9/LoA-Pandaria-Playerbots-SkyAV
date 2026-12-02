-- Turn Halaa (Nagrand) outdoor PvP back on: the crash (C5) is fixed in upstream 59251276.
DELETE FROM `disables` WHERE `sourceType` = 5 AND `entry` = 2;
SELECT 'RESULT: Halaa outdoor PvP enabled - takes effect when the world server starts' AS ``;
