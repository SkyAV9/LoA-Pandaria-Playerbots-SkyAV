-- D14 Private Rocknot (9503, Blackrock Depths) can be selected
UPDATE `creature_template` SET `unit_flags` = `unit_flags` & ~33554432 WHERE `entry` = 9503;
