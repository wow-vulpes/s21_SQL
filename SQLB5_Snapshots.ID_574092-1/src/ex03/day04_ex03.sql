SELECT generated_date AS missing_date
FROM person_visits
RIGHT JOIN v_generated_dates ON generated_date = visit_date
WHERE visit_date IS NULL
ORDER BY missing_date;