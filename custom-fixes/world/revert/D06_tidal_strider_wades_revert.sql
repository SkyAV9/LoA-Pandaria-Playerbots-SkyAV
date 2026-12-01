-- Undo D6: restores the rows as they were at build 171e74a7. Safe to run more than once.
DELETE FROM `creature_template_movement` WHERE `CreatureId` = 39022;
