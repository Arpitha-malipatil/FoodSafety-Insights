-- FOOD SAFETY INSIGHTS: SQL ANALYSIS

-- 1. Total number of establishments
SELECT COUNT(*) AS total_establishments
FROM establishments;


-- 2. Total inspections
SELECT COUNT(*) AS total_inspections
FROM inspections;


-- 3. Average inspection score
SELECT
    ROUND(AVG(score), 2) AS average_score,
    MIN(score) AS minimum_score,
    MAX(score) AS maximum_score
FROM inspections
WHERE score IS NOT NULL;
-- 4. Standardized inspections by borough
SELECT
    CASE
        WHEN LOWER(TRIM(e.borough)) LIKE '%harbor%'
          OR LOWER(TRIM(e.borough)) LIKE '%harbour%'
            THEN 'Harbor Heights'
        WHEN LOWER(TRIM(e.borough)) LIKE '%south%'
            THEN 'Southgate'
        WHEN LOWER(TRIM(e.borough)) LIKE '%north%'
          OR LOWER(TRIM(e.borough)) LIKE "%n'field%"
            THEN 'Northfield'
        WHEN LOWER(TRIM(e.borough)) LIKE '%west%'
          OR LOWER(TRIM(e.borough)) LIKE "%w'brook%"
            THEN 'Westbrook'
        WHEN LOWER(TRIM(e.borough)) LIKE '%old%'
            THEN 'Old Quarter'
        ELSE 'Unknown'
    END AS borough_clean,
    COUNT(i.inspection_id) AS total_inspections,
    ROUND(AVG(i.score), 2) AS average_score
FROM establishments e
JOIN inspections i
    ON e.est_id = i.est_id
GROUP BY borough_clean
ORDER BY average_score DESC;

-- 5. Top 10 cuisines by inspection count
SELECT
    UPPER(TRIM(e.cuisine)) AS cuisine_clean,
    COUNT(i.inspection_id) AS total_inspections,
    ROUND(AVG(i.score), 2) AS average_score
FROM establishments e
JOIN inspections i
    ON e.est_id = i.est_id
WHERE e.cuisine IS NOT NULL
  AND TRIM(e.cuisine) != ''
GROUP BY cuisine_clean
HAVING COUNT(i.inspection_id) >= 30
ORDER BY total_inspections DESC
LIMIT 10;

-- 6. Critical violations by category
SELECT
    vc.category,
    COUNT(v.violation_id) AS total_critical_violations,
    COUNT(DISTINCT v.inspection_id) AS affected_inspections
FROM violations v
JOIN violation_codes vc
    ON v.violation_code = vc.violation_code
WHERE LOWER(TRIM(v.critical_flag)) IN ('yes', 'y', 'true', '1')
   OR vc.is_critical = 1
GROUP BY vc.category
ORDER BY total_critical_violations DESC;

-- 7. Top 10 most frequently cited violation codes
SELECT
    v.violation_code,
    vc.description,
    COUNT(*) AS violation_count
FROM violations v
JOIN violation_codes vc
    ON v.violation_code = vc.violation_code
GROUP BY v.violation_code, vc.description
ORDER BY violation_count DESC
LIMIT 10;


-- 8. Establishments with highest average inspection scores
SELECT
    e.name,
    e.borough,
    COUNT(i.inspection_id) AS inspection_count,
    ROUND(AVG(i.score), 2) AS average_score
FROM establishments e
JOIN inspections i
    ON e.est_id = i.est_id
WHERE i.score IS NOT NULL
GROUP BY e.est_id, e.name, e.borough
HAVING COUNT(i.inspection_id) >= 3
ORDER BY average_score DESC
LIMIT 10;

-- 9. Monthly inspection trends (excluding invalid dates)
SELECT
    STRFTIME('%Y-%m', inspection_date) AS inspection_month,
    COUNT(*) AS total_inspections,
    ROUND(AVG(score), 2) AS average_score,
    COUNT(score) AS valid_scores
FROM inspections
WHERE inspection_date IS NOT NULL
  AND TRIM(inspection_date) != ''
  AND STRFTIME('%Y-%m', inspection_date) IS NOT NULL
  AND STRFTIME('%Y-%m', inspection_date) != '1900-01'
GROUP BY inspection_month
ORDER BY inspection_month;


-- 10. Standardized inspection grade distribution
SELECT
    grade_clean AS grade,
    COUNT(*) AS total_inspections,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM inspections),
        2
    ) AS percentage
FROM (
    SELECT
        COALESCE(
            NULLIF(UPPER(TRIM(grade)), ''),
            'UNKNOWN'
        ) AS grade_clean
    FROM inspections
)
GROUP BY grade_clean
ORDER BY total_inspections DESC;