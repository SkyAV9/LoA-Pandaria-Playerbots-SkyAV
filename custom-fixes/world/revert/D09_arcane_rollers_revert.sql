-- Undo D9: restores the rows as they were at build 171e74a7. Safe to run more than once.
UPDATE `creature_template` SET `unit_flags` = 0 WHERE `entry` = 48681;
