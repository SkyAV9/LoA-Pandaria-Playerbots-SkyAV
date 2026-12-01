-- Undo D20: restores the rows as they were at build 171e74a7. Safe to run more than once.
UPDATE `gameobject_template` SET `data5` = 0 WHERE `entry` IN (203289, 203183) AND `type` = 10;
