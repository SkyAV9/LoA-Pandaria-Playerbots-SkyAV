-- D26 Hellfire Peninsula, Zeth'Gor: 20 permanent Bleeding Hollow Skeletons (19460) removed. Skeletons are raised by a Bleeding Hollow Necrolyte
--     when it kills something (Raise Dead, 34019); AzerothCore has no permanent ones. Several stood in pairs a yard apart.
DELETE FROM `creature_addon` WHERE `guid` IN (58948,58949,58960,58961,58962,58963,58964,58965,58971,58972,58975,58987,58992,59001,59012,59013,59016,59017,59018,59019);
DELETE FROM `creature` WHERE `guid` IN (58948,58949,58960,58961,58962,58963,58964,58965,58971,58972,58975,58987,58992,59001,59012,59013,59016,59017,59018,59019);
