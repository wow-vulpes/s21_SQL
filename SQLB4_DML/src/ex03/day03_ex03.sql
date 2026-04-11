WITH visited_pizzerias (pizzeria_name) AS (SELECT pizzeria.name AS pizzeria_name
FROM pizzeria
INNER JOIN person_visits AS pv ON pv.pizzeria_id = pizzeria.id
INNER JOIN person ON pv.person_id = person.id
WHERE gender = 'male'

UNION ALL

SELECT pizzeria.name AS pizzeria_name
FROM pizzeria
INNER JOIN person_visits AS pv ON pv.pizzeria_id = pizzeria.id
INNER JOIN person ON pv.person_id = person.id
WHERE gender = 'female')

SELECT pizzeria_name
FROM visited_pizzerias
GROUP BY pizzeria_name
HAVING COUNT(*) % 2 <> 0
ORDER BY pizzeria_name;