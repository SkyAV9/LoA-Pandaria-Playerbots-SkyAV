-- Undo D28: restores the rows as they were at build 171e74a7. Safe to run more than once.
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND (`entryorguid`, `id`) IN ((16844, 16), (16844, 17), (16857, 16), (16857, 17), (16968, 3), (16968, 4), (21380, 22), (21380, 23), (21849, 2), (21849, 3), (23285, 17), (23285, 18));
