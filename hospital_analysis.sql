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

-- Q3: Does ownership type affect hospital quality ratings in MA?
SELECT `Hospital Ownership` AS ownership,
       COUNT(*) AS num_hospitals,
       ROUND(AVG(SAFE_CAST(`Hospital overall rating` AS INT64)), 2) AS avg_rating
FROM `cms.hospitals`
WHERE State = 'MA'
  AND `Hospital overall rating` != 'Not Available'
GROUP BY ownership
ORDER BY avg_rating DESC;

-- Q4: Which MA hospitals received a 5-star rating?
SELECT `Facility Name`,
       `City Town`,
       `Hospital Ownership`
FROM `cms.hospitals`
WHERE State = 'MA'
  AND `Hospital overall rating` = '5'
ORDER BY `City Town`;
