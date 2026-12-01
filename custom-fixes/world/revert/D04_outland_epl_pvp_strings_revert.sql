-- Undo D4: restores the rows as they were at build 171e74a7. Safe to run more than once.
DELETE FROM `trinity_string` WHERE `entry` BETWEEN 10001 AND 10048;
