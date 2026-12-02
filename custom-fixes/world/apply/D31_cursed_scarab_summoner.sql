-- D31 Hellfire Peninsula, Zeth'Gor: Cursed Scarabs kept appearing around the Bleeding Hollow cauldron after D25. A permanent invisible
--     Cursed Scarab Summoner (21308) sat by the cauldron and summoned a new pack every time it spawned; its scarabs have no script to
--     wander off or despawn. AzerothCore has no spawn of it. The leftover spawn is removed.
DELETE FROM `creature_addon` WHERE `guid` = 318349;
DELETE FROM `creature` WHERE `guid` = 318349 AND `id` = 21308;
