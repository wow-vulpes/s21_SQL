SELECT COALESCE(person.name, '-') AS person_name, visit_date, COALESCE(pizzeria.name, '-') AS pizzeria_name
FROM (
    SELECT *
    FROM person_visits
    RIGHT JOIN generate_series('2022-01-01'::date, '2022-01-03'::date, interval '1 day') AS gen ON visit_date = gen
) AS current_visits
FULL OUTER JOIN person ON person.id = current_visits.person_id
FULL OUTER JOIN pizzeria ON pizzeria.id = current_visits.pizzeria_id
ORDER BY person_name, visit_date, pizzeria_name