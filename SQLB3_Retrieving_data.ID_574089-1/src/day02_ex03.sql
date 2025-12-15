WITH dates (generated_date) AS (
    SELECT g::date AS generated_date
    FROM generate_series('2022-01-01'::date, '2022-01-10'::date, interval '1 day') AS g
    LEFT JOIN person_visits pv
        ON g::date = pv.visit_date AND (pv.person_id = 1 OR pv.person_id = 2)
    WHERE pv.visit_date IS NULL
)
SELECT generated_date AS missing_date
FROM dates
ORDER BY generated_date ASC;