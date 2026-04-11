SELECT generated::date AS missing_date
FROM generate_series('2022-01-01'::date, '2022-01-10'::date, interval '1 day') AS generated
LEFT JOIN person_visits ON generated::date = visit_date AND (person_id = 1 OR person_id = 2)
WHERE visit_date IS NULL
ORDER BY missing_date ASC;