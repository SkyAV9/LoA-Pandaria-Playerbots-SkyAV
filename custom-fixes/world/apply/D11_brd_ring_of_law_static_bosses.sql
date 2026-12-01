-- D11 Blackrock Depths, Ring of Law: no permanent Eviscerator / Ok'thor behind the boss gate
DELETE FROM `creature_addon` WHERE `guid` IN (322265, 327507);
DELETE FROM `creature` WHERE `guid` IN (322265, 327507);
