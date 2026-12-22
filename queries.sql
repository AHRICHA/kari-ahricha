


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



-- THE TOTAL OF EVERY CAR 

SELECT RESERVATION.VEHICULE_ID, SUM (PAIEMENT.MONTANT) AS TOTAL
FROM RESERVATION
JOIN PAIEMENT
ON RESERVATION.ID = PAIEMENT.RESERVATION_ID
GROUP BY RESERVATION.VEHICULE_ID;

-- mysql> SELECT RESERVATION.VEHICULE_ID, SUM(PAIEMENT.MONTANT)
--     -> AS TOTAL
--     -> FROM RESERVATION
--     -> JOIN PAIEMENT
--     -> ON RESERVATION.ID = PAIEMENT.RESERVATION_ID
--     -> GROUP BY RESERVATION.VEHICULE_ID;
-- +-------------+---------+
-- | VEHICULE_ID | TOTAL   |
-- +-------------+---------+
-- |           1 |  225000 |
-- |           6 | 1220000 |
-- |           2 |  120000 |
-- |           5 |  540000 |
-- |           4 |  224000 |
-- |           3 |  560000 |
-- +-------------+---------+
-- 6 rows in set (0.00 sec)

-- mysql>



-- UPCOMING ENTRETIENS IN 30 DAYS 


SELECT *
FROM ENTRETIEN 
WHERE DATE_PREVUE BETWEEN CURDATE() AND DATE_ADD(CURDATE() INTERVAL 30 DAY)
AND DATE_REALISEE IN NULL; 

-- mysql> SELECT *
--     -> FROM ENTRETIEN
--     -> WHERE DATE_PREVUE BETWEEN CURDATE() AND DATE_ADD(CURDATE(), INTERVAL 30 DAY)
--     -> AND DATE_REALISEE IS NULL;
-- +----+-------------+-----------------------+-------------+---------------+--------+-----------------------+
-- | id | vehicule_id | type                  | date_prevue | date_realisee | cout   | detail                |
-- +----+-------------+-----------------------+-------------+---------------+--------+-----------------------+
-- |  6 |           3 | controle technique    | 2026-12-28  | NULL          |  30000 | NULL                  |
-- |  7 |           4 | courroie distribution | 2027-01-08  | NULL          | 250000 | urgent avant 80000 km |
-- |  8 |           1 | vidange               | 2027-01-02  | NULL          |  45000 | NULL                  |
-- +----+-------------+-----------------------+-------------+---------------+--------+-----------------------+
-- 3 rows in set (0.02 sec)
