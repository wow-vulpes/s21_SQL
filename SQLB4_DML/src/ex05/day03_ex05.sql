SELECT DISTINCT pizzeria.name AS pizzeria_name
FROM pizzeria
INNER JOIN person_visits AS pv ON pv.pizzeria_id = pizzeria.id
INNER JOIN person ON pv.person_id = person.id
LEFT JOIN person_order AS po ON po.person_id = person.id
WHERE person.name = 'Andrey' AND visit_date <> order_date OR pv.person_id IS NULL
ORDER BY pizzeria_name;