-- Undo D17: restores the rows as they were at build 171e74a7. Safe to run more than once.
DELETE FROM `creature_queststarter` WHERE `id` = 7783 AND `quest` = 25693;
INSERT INTO `creature_queststarter` (`id`, `quest`) VALUES (7783, 25693);
