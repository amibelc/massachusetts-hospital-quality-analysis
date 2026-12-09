-- Q1: How many hospitals are in Massachusetts?
-- Result: 85 hospitals
SELECT COUNT(*) AS total_hospitals
FROM `cms.hospitals`
WHERE State = 'MA';

-- Q2: How are star ratings distributed among MA hospitals?
SELECT `Hospital overall rating` AS rating,
       COUNT(*) AS num_hospitals
FROM `cms.hospitals`
WHERE State = 'MA'
GROUP BY rating
ORDER BY rating;
