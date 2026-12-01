-- D17 Enhancing the Stone (25693): only Watcher Wazzik starts it; Loramus Thalipedes no longer hands it out and takes it back on the spot
DELETE FROM `creature_queststarter` WHERE `id` = 7783 AND `quest` = 25693;
