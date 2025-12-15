WITH generated (person_id) AS (
    SELECT generate_series((SELECT MIN(id) FROM person), (SELECT MAX(id) FROM person)) AS person_id
)
INSERT INTO person_order (id, person_id, menu_id, order_date)
SELECT (SELECT MAX(id) FROM person_order) + person_id, person_id, (SELECT id FROM menu WHERE pizza_name = 'greek pizza'), '2022-02-25'
FROM generated;