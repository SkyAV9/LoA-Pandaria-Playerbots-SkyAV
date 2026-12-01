-- D6  Tidal Strider (39022, Tanaris shore) wades instead of swimming
DELETE FROM `creature_template_movement` WHERE `CreatureId` = 39022;
INSERT INTO `creature_template_movement` (`CreatureId`, `Ground`, `Swim`, `Flight`, `Rooted`) VALUES (39022, 1, 0, 0, 0);
