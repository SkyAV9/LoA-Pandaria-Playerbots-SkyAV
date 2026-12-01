-- D13 Emote texts ("%s attempts to run away in fear!", "%s laughs." ...) shown as emotes, not speech with a literal %s
UPDATE `creature_text` SET `Type` = 16 WHERE `Type` IN (12, 14) AND `Text` LIKE '\\%s %';
