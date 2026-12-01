-- D16 No more teleporting by Illycor (41163) or the Dustwallow swamp oozes (4393, 4394)
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` = 41163 AND `id` = 0 AND `action_type` = 11 AND `action_param1` = 84257;
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` IN (4393, 4394) AND `id` = 2 AND `action_type` = 11 AND `action_param1` = 73135;
