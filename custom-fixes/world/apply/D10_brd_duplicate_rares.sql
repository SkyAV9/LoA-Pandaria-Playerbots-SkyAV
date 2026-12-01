-- D10 Blackrock Depths: no second Warder Stilgiss / Verek / Pyromancer Loregrain from the old rare pools
DELETE FROM `pool_creature` WHERE `guid` IN (52998, 52999, 53012);
DELETE FROM `creature_addon` WHERE `guid` IN (52998, 52999, 53012);
DELETE FROM `creature` WHERE `guid` IN (52998, 52999, 53012);
