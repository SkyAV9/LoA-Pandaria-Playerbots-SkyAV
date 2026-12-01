-- Undo D14: restores the rows as they were at build 171e74a7. Safe to run more than once.
UPDATE `creature_template` SET `unit_flags` = `unit_flags` | 33554432 WHERE `entry` = 9503;
