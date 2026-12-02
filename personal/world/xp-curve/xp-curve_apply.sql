-- Kaledus levelling curve: XP needed per level, levels 58-89
--   58-69: x1.9 of stock (Outland)   70-79: x2.2 (Northrend)   80-89: x1.5 (Cataclysm + Pandaria)   1-57: unchanged
-- Table: world.player_xp_for_level (read by the worldserver at startup; restart to apply).
-- APPLY. Only rows that still hold the stock value (or already the custom value) are changed, so a level the
-- core's own updates have re-tuned is left alone and reported below instead of being overwritten.
SET NAMES utf8mb4;
DROP TEMPORARY TABLE IF EXISTS xpc;
CREATE TEMPORARY TABLE xpc (lvl TINYINT UNSIGNED PRIMARY KEY, stock INT UNSIGNED, custom INT UNSIGNED);
INSERT INTO xpc VALUES
  (58,165800,315020),
  (59,172000,326800),
  (60,290000,551000),
  (61,317000,602300),
  (62,349000,663100),
  (63,386000,733400),
  (64,428000,813200),
  (65,475000,902500),
  (66,527000,1001300),
  (67,585000,1111500),
  (68,648000,1231200),
  (69,717000,1362300),
  (70,812700,1787940),
  (71,821000,1806200),
  (72,830000,1826000),
  (73,838000,1843600),
  (74,847000,1863400),
  (75,855300,1881660),
  (76,865000,1903000),
  (77,873000,1920600),
  (78,882000,1940400),
  (79,891000,1960200),
  (80,1686300,2529450),
  (81,2121500,3182250),
  (82,2642640,3963960),
  (83,3434200,5151300),
  (84,4582500,6873750),
  (85,8670000,13005000),
  (86,10050000,15075000),
  (87,12650000,18975000),
  (88,15250000,22875000),
  (89,18370000,27555000);
UPDATE player_xp_for_level p JOIN xpc c ON c.lvl = p.lvl
   SET p.xp_for_next_level = c.custom
 WHERE p.xp_for_next_level IN (c.stock, c.custom);
SELECT CASE WHEN COUNT(*) = 32 THEN 'RESULT: OK - all 32 levels (58-89) now use the custom curve.'
            ELSE CONCAT('RESULT: WARNING - only ', COUNT(*), ' of 32 levels use the custom curve. See the list below.') END AS result
  FROM player_xp_for_level p JOIN xpc c ON c.lvl = p.lvl WHERE p.xp_for_next_level = c.custom;
SELECT p.lvl AS level, p.xp_for_next_level AS current_value, c.stock AS expected_stock, c.custom AS expected_custom
  FROM player_xp_for_level p JOIN xpc c ON c.lvl = p.lvl WHERE p.xp_for_next_level <> c.custom;
DROP TEMPORARY TABLE xpc;
