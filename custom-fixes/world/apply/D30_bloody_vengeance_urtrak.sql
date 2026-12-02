-- D30 Hellfire Peninsula, Bloody Vengeance: Urtrak, the Vengeful Unyielding Captain and three Footmen stood at the Unyielding siege tower
--     all the time. They are meant to appear only when the Unyielding Battle Horn is blown (event script 12823 summons them for 3 minutes).
--     The five permanent spawns are removed, as in AzerothCore.
DELETE FROM `creature_addon` WHERE `guid` IN (318418, 318419, 318420, 318421, 318422);
DELETE FROM `creature` WHERE `guid` IN (318418, 318419, 318420, 318421, 318422) AND `id` IN (19862, 19864, 20137);
