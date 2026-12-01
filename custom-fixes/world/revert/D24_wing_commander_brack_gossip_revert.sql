-- Undo D24: restores the rows as they were at build 171e74a7. Safe to run more than once.
UPDATE `conditions` SET `ConditionTypeOrReference` = 9 WHERE `SourceTypeOrReferenceId` = 15 AND `SourceGroup` = 7967 AND `SourceEntry` = 4 AND `ConditionTypeOrReference` = 28 AND `ConditionValue1` = 10242;
DELETE FROM `gossip_menu_option` WHERE `MenuID` = 7967 AND `OptionID` = 1;
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 15 AND `SourceGroup` = 7967 AND `SourceEntry` = 1;
