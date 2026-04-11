(SELECT pizzeria.name AS pizzeria_name
FROM pizzeria
INNER JOIN menu ON pizzeria_id = pizzeria.id
INNER JOIN person_order AS po ON po.menu_id = menu.id
INNER JOIN person ON po.person_id = person.id
WHERE gender = 'female'

EXCEPT

SELECT pizzeria.name AS pizzeria_name
FROM pizzeria
INNER JOIN menu ON pizzeria_id = pizzeria.id
INNER JOIN person_order AS po ON po.menu_id = menu.id
INNER JOIN person ON po.person_id = person.id
WHERE gender = 'male')

UNION

(SELECT pizzeria.name AS pizzeria_name
FROM pizzeria
INNER JOIN menu ON pizzeria_id = pizzeria.id
INNER JOIN person_order AS po ON po.menu_id = menu.id
INNER JOIN person ON po.person_id = person.id
WHERE gender = 'male'

EXCEPT

SELECT pizzeria.name AS pizzeria_name
FROM pizzeria
INNER JOIN menu ON pizzeria_id = pizzeria.id
INNER JOIN person_order AS po ON po.menu_id = menu.id
INNER JOIN person ON po.person_id = person.id
WHERE gender = 'female')
ORDER BY pizzeria_name;



