-- Undo D7: restores the rows as they were at build 171e74a7. Safe to run more than once.
UPDATE `gameobject_template_addon` SET `flags` = 4 WHERE `entry` = 176248;
