-- D24 Wing Commander Brack (19401, Reaver's Fall): "Lend me a Windrider. I'm going to Spinebreaker Post!" shows for Spinebreaker Post (10242), which is
--     complete as soon as it's accepted (condition 'quest complete' instead of 'quest taken'), and the missing "Send me to the Abyssal Shelf!" option
--     for Return to the Abyssal Shelf (10347) is added; his SmartAI already flies both. As AzerothCore has it.
UPDATE `conditions` SET `ConditionTypeOrReference` = 28 WHERE `SourceTypeOrReferenceId` = 15 AND `SourceGroup` = 7967 AND `SourceEntry` = 4 AND `ConditionTypeOrReference` = 9 AND `ConditionValue1` = 10242;
DELETE FROM `gossip_menu_option` WHERE `MenuID` = 7967 AND `OptionID` = 1;
INSERT INTO `gossip_menu_option` (`MenuID`, `OptionID`, `OptionIcon`, `OptionText`, `OptionBroadcastTextID`, `OptionType`, `OptionNpcflag`, `ActionMenuID`, `ActionPoiID`, `BoxCoded`, `BoxMoney`, `BoxText`, `BoxBroadcastTextID`, `VerifiedBuild`) VALUES
(7967, 1, 0, 'Send me to the Abyssal Shelf!', 16615, 1, 1, 0, 0, 0, 0, NULL, 0, 0);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 15 AND `SourceGroup` = 7967 AND `SourceEntry` = 1;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`) VALUES
(15, 7967, 1, 0, 0, 9, 0, 10347, 0, 0, 0, 0, 0, '', 'Wing Commander Brack - Show option 1 if quest 10347 Return to the Abyssal Shelf is taken');
