-- D20 Azsh'ir Idols (False Idols 25705) and Ore Heaps (It's All Mine 25677) disappear when used and come back after 5 minutes
UPDATE `gameobject_template` SET `data5` = 1 WHERE `entry` IN (203289, 203183) AND `type` = 10;
