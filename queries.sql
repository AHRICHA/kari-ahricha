


USE KARI;



--RESERVATIONS PAR STATUS

SELECT STATUT, COUNT(*) FROM RESERVATION GROUP BY STATUT;
-- +------------+----------+
-- | STATUT     | COUNT(*) |
-- +------------+----------+
-- | terminee   |       13 |
-- | annulee    |        2 |
-- | en_cours   |        2 |
-- | confirmee  |        3 |
-- | en_attente |        2 |
-- +------------+----------+
-- 5 rows in set (0.00 sec)



--THE CLIENTS WITH 2 RESERVATIONS OR MORE 

SELECT CLIENT_ID, COUNT(*) AS TOTAL FROM RESERVATION GROUP BY CLIENT_ID HAVING COUNT(*) > 2;

-- mysql> SELECT CLIENT_ID, COUNT(*) FROM RESERVATION GROUP BY CLIENT_ID HAVING COUNT(*) > 2;
-- +-----------+----------+
-- | CLIENT_ID | COUNT(*) |
-- +-----------+----------+
-- |         1 |        3 |
-- |         2 |        3 |
-- |         7 |        4 |
-- +-----------+----------+
-- 3 rows in set (0.00 sec)



--THE TOP 3 CARS RENT


SELECT VEHICULE_ID, 
COUNT(*) AS TOTAL FROM RESERVATION 
WHERE STATUS_ IN ("TERMINEE", "EN_COURS", "CONFIRMEE") 
GROUP BY VEHICULE_ID 
ORDER BY TOTAL DESC 
LIMIT 3  ;

-- mysql> SELECT VEHICULE_ID,
--     -> COUNT(*) AS TOTAL
--     -> FROM RESERVATION
--     -> WHERE STATUT IN ("TERMINEE","EN_COURS","CONFIRMEE")
--     -> GROUP BY VEHICULE_ID
--     -> ORDER BY TOTAL DESC
--     -> LIMIT 3;
-- +-------------+-------+
-- | VEHICULE_ID | TOTAL |
-- +-------------+-------+
-- |           1 |     4 |
-- |           6 |     4 |
-- |           2 |     3 |
-- +-------------+-------+
-- 3 rows in set (0.01 sec)

-- mysql>