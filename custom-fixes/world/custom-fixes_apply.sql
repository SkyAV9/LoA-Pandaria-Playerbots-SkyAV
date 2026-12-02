-- Custom world database fixes (all), generated from apply/*.sql. Safe to run more than once.

-- D4  Outland / Eastern Plaguelands world-PvP announcements: trinity_string 10001-10048 were missing
DELETE FROM `trinity_string` WHERE `entry` BETWEEN 10001 AND 10048;
INSERT INTO `trinity_string` (`entry`, `content_default`) VALUES
(10001, 'The Horde has taken The Overlook!'),
(10002, 'The Alliance has taken The Overlook!'),
(10003, 'The Horde has taken The Stadium!'),
(10004, 'The Alliance has taken The Stadium!'),
(10005, 'The Horde has taken Broken Hill!'),
(10006, 'The Alliance has taken Broken Hill!'),
(10007, 'The Horde lost The Overlook!'),
(10008, 'The Alliance lost The Overlook!'),
(10009, 'The Horde lost The Stadium!'),
(10010, 'The Alliance lost The Stadium!'),
(10011, 'The Horde lost Broken Hill!'),
(10012, 'The Alliance lost Broken Hill!'),
(10013, 'The Horde has taken the West Beacon!'),
(10014, 'The Alliance has taken the West Beacon!'),
(10015, 'The Horde has taken the East Beacon!'),
(10016, 'The Alliance has taken the East Beacon!'),
(10017, 'The Horde has captured the Twin Spire Graveyard!'),
(10018, 'The Alliance has captured the Twin Spire Graveyard!'),
(10019, 'The Horde lost the West Beacon!'),
(10020, 'The Alliance lost the West Beacon!'),
(10021, 'The Horde lost the East Beacon!'),
(10022, 'The Alliance lost the East Beacon!'),
(10023, 'The Horde lost the Twin Spire Graveyard!'),
(10024, 'The Alliance lost the Twin Spire Graveyard!'),
(10025, 'The Horde has captured Halaa!'),
(10026, 'The Alliance has captured Halaa!'),
(10027, 'The Horde lost Halaa!'),
(10028, 'The Alliance lost Halaa!'),
(10029, 'The Horde has taken a Spirit Tower!'),
(10030, 'The Alliance has taken a Spirit Tower!'),
(10031, 'The Horde lost a Spirit Tower!'),
(10032, 'The Alliance lost a Spirit Tower!'),
(10033, 'The Horde has taken the Northpass Tower!'),
(10034, 'The Alliance has taken the Northpass Tower!'),
(10035, 'The Horde has taken the Eastwall Tower!'),
(10036, 'The Alliance has taken the Eastwall Tower!'),
(10037, 'The Horde has taken the Crown Guard Tower!'),
(10038, 'The Alliance has taken the Crown Guard Tower!'),
(10039, 'The Horde has taken the Plaguewood Tower!'),
(10040, 'The Alliance has taken the Plaguewood Tower!'),
(10041, 'The Horde lost the Northpass Tower!'),
(10042, 'The Alliance lost the Northpass Tower!'),
(10043, 'The Horde lost the Eastwall Tower!'),
(10044, 'The Alliance lost the Eastwall Tower!'),
(10045, 'The Horde lost the Crown Guard Tower!'),
(10046, 'The Alliance lost the Crown Guard Tower!'),
(10047, 'The Horde lost the Plaguewood Tower!'),
(10048, 'The Alliance lost the Plaguewood Tower!');

-- D6  Tidal Strider (39022, Tanaris shore) wades instead of swimming
DELETE FROM `creature_template_movement` WHERE `CreatureId` = 39022;
INSERT INTO `creature_template_movement` (`CreatureId`, `Ground`, `Swim`, `Flight`, `Rooted`) VALUES (39022, 1, 0, 0, 0);

-- D7  Premium Grimm Tobacco box (176248, Stratholme, The Great Fras Siabi 27192) can be opened
UPDATE `gameobject_template_addon` SET `flags` = 0 WHERE `entry` = 176248;

-- D9  Arcane Rollers (48681, Winterspring) are an untouchable hazard, no longer pulled by AoE
UPDATE `creature_template` SET `unit_flags` = `unit_flags` | 2 | 256 | 512 | 33554432 WHERE `entry` = 48681;

-- D16 No more teleporting by Illycor (41163) or the Dustwallow swamp oozes (4393, 4394)
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` = 41163 AND `id` = 0 AND `action_type` = 11 AND `action_param1` = 84257;
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` IN (4393, 4394) AND `id` = 2 AND `action_type` = 11 AND `action_param1` = 73135;

-- D17 Enhancing the Stone (25693): only Watcher Wazzik starts it; Loramus Thalipedes no longer hands it out and takes it back on the spot
DELETE FROM `creature_queststarter` WHERE `id` = 7783 AND `quest` = 25693;

-- D18 Dreadmaul ogres (Blasted Lands) no longer fight in their sleeping pose
UPDATE `creature_template_addon` SET `StandState` = 0 WHERE `entry` IN (5974, 5975, 5978) AND `StandState` = 3;
UPDATE `creature_addon` SET `StandState` = 0 WHERE `guid` IN (163893, 163918, 164220, 164608) AND `StandState` = 3;

-- D19 Serpent's Coil (Blasted Lands): one Shadowsworn per spot instead of 2-4 (25 removed), respawn 60 s -> 300 s
DELETE FROM `waypoint_data` WHERE `id` IN (164375, 164379);
DELETE FROM `creature_addon` WHERE `guid` IN (164019,164132,164135,164137,164138,164139,164143,164300,164303,164308,164311,164358,164375,164379,164413,164421,164422,164423,164426,164427,164429,164430,164431,164434,164437);
DELETE FROM `creature` WHERE `guid` IN (164019,164132,164135,164137,164138,164139,164143,164300,164303,164308,164311,164358,164375,164379,164413,164421,164422,164423,164426,164427,164429,164430,164431,164434,164437);
UPDATE `creature` SET `spawntimesecs` = 300 WHERE `areaId` = 1440 AND `id` IN (6004, 6005, 6006) AND `spawntimesecs` = 60;

-- D20 Azsh'ir Idols (False Idols 25705) and Ore Heaps (It's All Mine 25677) disappear when used and come back after 5 minutes
UPDATE `gameobject_template` SET `data5` = 1 WHERE `entry` IN (203289, 203183) AND `type` = 10;

-- D21 Red Reaches (Blasted Lands): 457 frozen crate-convoy spawns removed (Rockpool Murlocs 41357/41384, Rockpool Tadpoles 41358/41385,
--     Bloodwash Crates 41362, each with a few yards of its own path). The three tadpoles on each Abandoned Bloodwash Crate stay.
DELETE FROM `waypoint_data` WHERE `id` IN (164649,164651,164652,164657,164658,164659,164665,164666,164667,164668,164673,164674,164675,164677,164679,164681,164682,164683,164684,164688,164689,164690,164691,164692,164693,164694,164695,164696,164698,164699,164700,164702,164703,164704,164705,164706,164707,164708,164709,164710,164711,164712,164717,164718,164719,164720,164721,164722,164723,164724,164729,164730,164731,164732,164733,164734,164735,164736,164737,164738,164740,164741,164742,164744,164745,164746,164747,164749,164750,164751,164753,164755,164756,164757,164758,164760,164762,164763,164764,164765,164766,164767,164768,164769,164770,164771,164772,164773,164778,164779,164781,164786,164787,164788,164789,164791,164792,164797,164798,164799,164800,164802,164803,164804,164805,164806,164807,164808,164809,164810,164811,164812,164813,164814,164815,164816,164817,164818,164819,164820,164821,164822,164823,164824,164825,164826,164827,164828,164829,164830,164831,164836,164841,164842,164843,164844,164845,164846,164847,164848,164849,164854,164855,164856,164862,164863,164868,164869,164870,164875,164877,164878,164879,164884,164885,164886,164887,164888,164889,164891,164896,164897,164898,164899,164904,164905,164906,164907,164908,164913,164914,164916,164922,164923,164924,164925,164926,164927,164929,164930,164931,164932,164933,164934,164935,164940,164941,164942,164943,164944,164945,164946,164947,164948,164950,164951,164952,164954,164955,164956,164957,164958,164959,164961,164962,164963,164964,164969,164970,164971,164972,164973,164974,164975,164976,164977,164979,164980,164981,164982,164983,164985,164986,164987,164988,164990,164991,164992,164993,164996,164998,164999,165000,165004,165006,165007,165008,165009,165010,165011,165014,165015,165017,165018,165019,165020,165021,165022,165023,165024,165025,165026,165027,165028,165029,165031,165032,165033,165034,165035,165036,165037,165038,165039,165041,165042,165044,165045,165046,165047,165048,165049,165050,165051,165052,165053,165054,165055,165056,165057,165058,165059,165060,165065,165066,165067,165068,165069,165070,165073,165075,165079,165080,165082,165083,165086,165088,165090,165092,165094,165095,165096,165097,165103,165108,165109,165110,165111,165112,165113,165114,165115,165116,165117,165123,165127,165128,165129,165130,165131,165133,165134,165135,165136,165137,165138);
DELETE FROM `creature_addon` WHERE `guid` IN (164649,164650,164651,164652,164653,164654,164655,164656,164657,164658,164659,164660,164661,164662,164663,164664,164665,164666,164667,164668,164669,164670,164671,164672,164673,164674,164675,164676,164677,164678,164679,164680,164681,164682,164683,164684,164685,164688,164689,164690,164691,164692,164693,164694,164695,164696,164697,164698,164699,164700,164701,164702,164703,164704,164705,164706,164707,164708,164709,164710,164711,164712,164713,164714,164715,164716,164717,164718,164719,164720,164721,164722,164723,164724,164725,164726,164727,164728,164729,164730,164731,164732,164733,164734,164735,164736,164737,164738,164739,164740,164741,164742,164743,164744,164745,164746,164747,164748,164749,164750,164751,164752,164753,164754,164755,164756,164757,164758,164759,164760,164761,164762,164763,164764,164765,164766,164767,164768,164769,164770,164771,164772,164773,164774,164775,164776,164777,164778,164779,164781,164782,164783,164784,164785,164786,164787,164788,164789,164791,164792,164793,164794,164795,164796,164797,164798,164799,164800,164802,164803,164804,164805,164806,164807,164808,164809,164810,164811,164812,164813,164814,164815,164816,164817,164818,164819,164820,164821,164822,164823,164824,164825,164826,164827,164828,164829,164830,164831,164832,164833,164834,164835,164836,164837,164838,164839,164840,164841,164842,164843,164844,164845,164846,164847,164848,164849,164850,164851,164852,164853,164854,164855,164856,164857,164858,164859,164860,164861,164862,164863,164864,164865,164866,164867,164868,164869,164870,164871,164872,164873,164874,164875,164877,164878,164879,164880,164881,164882,164883,164884,164885,164886,164887,164888,164889,164891,164892,164893,164894,164895,164896,164897,164898,164899,164900,164901,164902,164903,164904,164905,164906,164907,164908,164909,164910,164911,164912,164913,164914,164916,164917,164918,164919,164920,164921,164922,164923,164924,164925,164926,164927,164929,164930,164931,164932,164933,164934,164935,164936,164937,164938,164939,164940,164941,164942,164943,164944,164945,164946,164947,164948,164949,164950,164951,164952,164953,164954,164955,164956,164957,164958,164959,164961,164962,164963,164964,164965,164966,164967,164968,164969,164970,164971,164972,164973,164974,164975,164976,164977,164979,164980,164981,164982,164983,164984,164985,164986,164987,164988,164990,164991,164992,164993,164996,164998,164999,165000,165001,165002,165004,165005,165006,165007,165008,165009,165010,165011,165012,165014,165015,165017,165018,165019,165020,165021,165022,165023,165024,165025,165026,165027,165028,165029,165031,165032,165033,165034,165035,165036,165037,165038,165039,165041,165042,165044,165045,165046,165047,165048,165049,165050,165051,165052,165053,165054,165055,165056,165057,165058,165059,165060,165061,165062,165063,165064,165065,165066,165067,165068,165069,165070,165073,165074,165075,165079,165080,165082,165083,165084,165086,165087,165088,165090,165092,165094,165095,165096,165097,165098,165099,165100,165101,165103,165104,165105,165106,165107,165108,165109,165110,165111,165112,165113,165114,165115,165116,165117,165118,165119,165120,165121,165123,165124,165125,165126,165127,165128,165129,165130,165131,165132,165133,165134,165135,165136,165137,165138);
DELETE FROM `creature` WHERE `guid` IN (164649,164650,164651,164652,164653,164654,164655,164656,164657,164658,164659,164660,164661,164662,164663,164664,164665,164666,164667,164668,164669,164670,164671,164672,164673,164674,164675,164676,164677,164678,164679,164680,164681,164682,164683,164684,164685,164688,164689,164690,164691,164692,164693,164694,164695,164696,164697,164698,164699,164700,164701,164702,164703,164704,164705,164706,164707,164708,164709,164710,164711,164712,164713,164714,164715,164716,164717,164718,164719,164720,164721,164722,164723,164724,164725,164726,164727,164728,164729,164730,164731,164732,164733,164734,164735,164736,164737,164738,164739,164740,164741,164742,164743,164744,164745,164746,164747,164748,164749,164750,164751,164752,164753,164754,164755,164756,164757,164758,164759,164760,164761,164762,164763,164764,164765,164766,164767,164768,164769,164770,164771,164772,164773,164774,164775,164776,164777,164778,164779,164781,164782,164783,164784,164785,164786,164787,164788,164789,164791,164792,164793,164794,164795,164796,164797,164798,164799,164800,164802,164803,164804,164805,164806,164807,164808,164809,164810,164811,164812,164813,164814,164815,164816,164817,164818,164819,164820,164821,164822,164823,164824,164825,164826,164827,164828,164829,164830,164831,164832,164833,164834,164835,164836,164837,164838,164839,164840,164841,164842,164843,164844,164845,164846,164847,164848,164849,164850,164851,164852,164853,164854,164855,164856,164857,164858,164859,164860,164861,164862,164863,164864,164865,164866,164867,164868,164869,164870,164871,164872,164873,164874,164875,164877,164878,164879,164880,164881,164882,164883,164884,164885,164886,164887,164888,164889,164891,164892,164893,164894,164895,164896,164897,164898,164899,164900,164901,164902,164903,164904,164905,164906,164907,164908,164909,164910,164911,164912,164913,164914,164916,164917,164918,164919,164920,164921,164922,164923,164924,164925,164926,164927,164929,164930,164931,164932,164933,164934,164935,164936,164937,164938,164939,164940,164941,164942,164943,164944,164945,164946,164947,164948,164949,164950,164951,164952,164953,164954,164955,164956,164957,164958,164959,164961,164962,164963,164964,164965,164966,164967,164968,164969,164970,164971,164972,164973,164974,164975,164976,164977,164979,164980,164981,164982,164983,164984,164985,164986,164987,164988,164990,164991,164992,164993,164996,164998,164999,165000,165001,165002,165004,165005,165006,165007,165008,165009,165010,165011,165012,165014,165015,165017,165018,165019,165020,165021,165022,165023,165024,165025,165026,165027,165028,165029,165031,165032,165033,165034,165035,165036,165037,165038,165039,165041,165042,165044,165045,165046,165047,165048,165049,165050,165051,165052,165053,165054,165055,165056,165057,165058,165059,165060,165061,165062,165063,165064,165065,165066,165067,165068,165069,165070,165073,165074,165075,165079,165080,165082,165083,165084,165086,165087,165088,165090,165092,165094,165095,165096,165097,165098,165099,165100,165101,165103,165104,165105,165106,165107,165108,165109,165110,165111,165112,165113,165114,165115,165116,165117,165118,165119,165120,165121,165123,165124,165125,165126,165127,165128,165129,165130,165131,165132,165133,165134,165135,165136,165137,165138);

-- D22 Deathly Usher (8816, Blasted Lands) offers "I wish to face the Defiler." for You Are Rakh'likh, Demon (25701 Horde / 26171 Alliance)
--     and teleports you to the Rise of the Defiler. Its old C++ script only knew the pre-Cataclysm quest 3628 (with item 10757), so it showed no option.
UPDATE `creature_template` SET `AIName` = 'SmartAI', `ScriptName` = '' WHERE `entry` = 8816;
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 15 AND `SourceGroup` = 1541 AND `SourceEntry` = 0 AND `ElseGroup` IN (1, 2);
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`) VALUES
(15, 1541, 0, 0, 1, 9, 0, 25701, 0, 0, 0, 0, 0, '', 'Deathly Usher - Show option if quest 25701 is taken'),
(15, 1541, 0, 0, 2, 9, 0, 26171, 0, 0, 0, 0, 0, '', 'Deathly Usher - Show option if quest 26171 is taken');
DELETE FROM `smart_scripts` WHERE `entryorguid` = 8816 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_param4`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(8816, 0, 0, 1, 62, 0, 100, 0, 1541, 0, 0, 0, 0, 72, 0, 0, 0, 0, 0, 0, 7, 0, 0, 0, 0, 0, 0, 0, 0, 'Deathly Usher - On Gossip Option 0 Selected - Close Gossip'),
(8816, 0, 1, 0, 61, 0, 100, 0, 0, 0, 0, 0, 0, 11, 12885, 2, 0, 0, 0, 0, 7, 0, 0, 0, 0, 0, 0, 0, 0, 'Deathly Usher - Linked - Cast Teleport to Razelikh on Invoker');

-- D23 Hellfire Peninsula, Disrupt Their Reinforcements (10208 Horde / 10144 Alliance): the four Legion portals sit on the slope as AzerothCore has them,
--     tilted with the ground, instead of level and half floating / half sunk. Positions and rotations from AzerothCore.
UPDATE `gameobject` SET `position_x` = 147.005,  `position_y` = 1718.12, `position_z` = 35.8016, `orientation` = 3.14159, `rotation0` = 0.06086,  `rotation1` = -0.078313, `rotation2` = 0.995058, `rotation3` = 0.00479  WHERE `guid` = 39493 AND `id` = 184289;
UPDATE `gameobject` SET `position_x` = -84.7899, `position_y` = 1881.73, `position_z` = 72.1902, `orientation` = 2.54818, `rotation0` = 0.101759, `rotation1` = 0.005215,  `rotation2` = 0.9523,   `rotation3` = 0.28765  WHERE `guid` = 39494 AND `id` = 184290;
UPDATE `gameobject` SET `position_x` = -418.401, `position_y` = 1848.88, `position_z` = 78.5888, `orientation` = 1.53589, `rotation0` = 0.077892, `rotation1` = -0.124166, `rotation2` = 0.683997, `rotation3` = 0.714607 WHERE `guid` = 20804 AND `id` = 184414;
UPDATE `gameobject` SET `position_x` = -548.939, `position_y` = 1783.98, `position_z` = 56.2879, `orientation` = 2.6529,  `rotation0` = 0.106593, `rotation1` = -0.075655, `rotation2` = 0.96054,  `rotation3` = 0.245516 WHERE `guid` = 20805 AND `id` = 184415;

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

-- D25 Hellfire Peninsula: 23 frozen Cursed Scarabs (21306) removed near the Bleeding Hollow cauldron. They are temporary summons that run at
--     their summoner and despawn after a timer; a sniff saved every one it saw as a permanent spawn with a few yards of path. AzerothCore has none.
DELETE FROM `waypoint_data` WHERE `id` IN (318354,318359,318360,318361,318362,318365,318369,318370,318371,318379,318380,318381,318383,318386,318387,318390,318392,318393,318398,318399,318400,318401,318405);
DELETE FROM `creature_addon` WHERE `guid` IN (318354,318359,318360,318361,318362,318365,318369,318370,318371,318379,318380,318381,318383,318386,318387,318390,318392,318393,318398,318399,318400,318401,318405);
DELETE FROM `creature` WHERE `guid` IN (318354,318359,318360,318361,318362,318365,318369,318370,318371,318379,318380,318381,318383,318386,318387,318390,318392,318393,318398,318399,318400,318401,318405);

-- D26 Hellfire Peninsula, Zeth'Gor: 20 permanent Bleeding Hollow Skeletons (19460) removed. Skeletons are raised by a Bleeding Hollow Necrolyte
--     when it kills something (Raise Dead, 34019); AzerothCore has no permanent ones. Several stood in pairs a yard apart.
DELETE FROM `creature_addon` WHERE `guid` IN (58948,58949,58960,58961,58962,58963,58964,58965,58971,58972,58975,58987,58992,59001,59012,59013,59016,59017,59018,59019);
DELETE FROM `creature` WHERE `guid` IN (58948,58949,58960,58961,58962,58963,58964,58965,58971,58972,58975,58987,58992,59001,59012,59013,59016,59017,59018,59019);

-- D27 The Warp Rifts (10278, Hellfire Peninsula): the Void Spawner that the Unstable Warp Rift Generator summons lets out three Unstable Voidwalkers
--     and then disappears, instead of summoning one every 15-23 s for ever; the permanent Void Spawner (318417) and the five permanent Unstable
--     Voidwalkers in the Warp Fields (102284-102288) are removed, so they only come from the generator. As AzerothCore has it.
DELETE FROM `creature_addon` WHERE `guid` IN (318417, 102284, 102285, 102286, 102287, 102288);
DELETE FROM `creature` WHERE `guid` IN (318417, 102284, 102285, 102286, 102287, 102288);
DELETE FROM `smart_scripts` WHERE `entryorguid` = 20143 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_param4`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(20143, 0, 0, 1, 1, 0, 100, 0, 2000, 5000, 15000, 23000, 0, 11, 34943, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Void Spawner - Quest - Warp Rifts - Out of Combat - Cast ''Summon Unstable Voidwalker'''),
(20143, 0, 1, 0, 61, 0, 100, 0, 0, 0, 0, 0, 0, 23, 1, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Void Spawner - Linked - Increment Phase By 1'),
(20143, 0, 2, 0, 1, 4, 100, 0, 0, 0, 0, 0, 0, 41, 1000, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Void Spawner - Out of Combat (Phase 3) - Despawn In 1000 ms');

-- D28 Outland burrowers (Crust Bursters, Tunnelers, Bone Crawlers, Nethermine Bursters) come out of the ground to fight. Their template keeps them
--     submerged (stand state 9) and nothing ever lifts it, so they spat at you from underground. Added as in AzerothCore: on aggro remove the
--     submerged state, on reset (spawn, evade) put it back. Two SmartAI rows per creature, after its existing ones.
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND (`entryorguid`, `id`) IN ((16844, 16), (16844, 17), (16857, 16), (16857, 17), (16968, 3), (16968, 4), (21380, 22), (21380, 23), (21849, 2), (21849, 3), (23285, 17), (23285, 18));
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_param4`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(16844, 0, 16, 0, 4, 0, 100, 0, 0, 0, 0, 0, 0, 91, 9, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Crust Burster - On Aggro - Emerge (remove stand state submerged)'),
(16844, 0, 17, 0, 25, 0, 100, 0, 0, 0, 0, 0, 0, 90, 9, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Crust Burster - On Reset - Submerge (set stand state submerged)'),
(16857, 0, 16, 0, 4, 0, 100, 0, 0, 0, 0, 0, 0, 91, 9, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Marauding Crust Burster - On Aggro - Emerge (remove stand state submerged)'),
(16857, 0, 17, 0, 25, 0, 100, 0, 0, 0, 0, 0, 0, 90, 9, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Marauding Crust Burster - On Reset - Submerge (set stand state submerged)'),
(16968, 0, 3, 0, 4, 0, 100, 0, 0, 0, 0, 0, 0, 91, 9, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Tunneler - On Aggro - Emerge (remove stand state submerged)'),
(16968, 0, 4, 0, 25, 0, 100, 0, 0, 0, 0, 0, 0, 90, 9, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Tunneler - On Reset - Submerge (set stand state submerged)'),
(21380, 0, 22, 0, 4, 0, 100, 0, 0, 0, 0, 0, 0, 91, 9, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Greater Crust Burster - On Aggro - Emerge (remove stand state submerged)'),
(21380, 0, 23, 0, 25, 0, 100, 0, 0, 0, 0, 0, 0, 90, 9, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Greater Crust Burster - On Reset - Submerge (set stand state submerged)'),
(21849, 0, 2, 0, 4, 0, 100, 0, 0, 0, 0, 0, 0, 91, 9, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Bone Crawler - On Aggro - Emerge (remove stand state submerged)'),
(21849, 0, 3, 0, 25, 0, 100, 0, 0, 0, 0, 0, 0, 90, 9, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Bone Crawler - On Reset - Submerge (set stand state submerged)'),
(23285, 0, 17, 0, 4, 0, 100, 0, 0, 0, 0, 0, 0, 91, 9, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Nethermine Burster - On Aggro - Emerge (remove stand state submerged)'),
(23285, 0, 18, 0, 25, 0, 100, 0, 0, 0, 0, 0, 0, 90, 9, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Nethermine Burster - On Reset - Submerge (set stand state submerged)');

-- D29 Hellfire Peninsula, The Legion Front: the Khorium Vein / Fel Iron Deposit node (pool 2844) above The Legion Front sits on the slope instead of
--     floating beside it. Both spawns of the node moved to AzerothCore's spot for it.
UPDATE `gameobject` SET `position_x` = -594.649, `position_y` = 1784.18, `position_z` = 72.2885, `orientation` = 2.80997, `rotation0` = 0, `rotation1` = 0, `rotation2` = 0.986285, `rotation3` = 0.165053 WHERE `guid` IN (38312, 76695) AND `id` IN (181555, 181557);

-- D30 Hellfire Peninsula, Bloody Vengeance: Urtrak, the Vengeful Unyielding Captain and three Footmen stood at the Unyielding siege tower
--     all the time. They are meant to appear only when the Unyielding Battle Horn is blown (event script 12823 summons them for 3 minutes).
--     The five permanent spawns are removed, as in AzerothCore.
DELETE FROM `creature_addon` WHERE `guid` IN (318418, 318419, 318420, 318421, 318422);
DELETE FROM `creature` WHERE `guid` IN (318418, 318419, 318420, 318421, 318422) AND `id` IN (19862, 19864, 20137);

SELECT 'RESULT: custom fixes applied - run Check Custom Fixes.bat to confirm' AS ``;
