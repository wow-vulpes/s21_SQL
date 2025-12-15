SELECT pizza_name, pizzeria.name AS pizzeria_name
FROM person_order
INNER JOIN person ON person_id = person.id
INNER JOIN menu ON menu_id = menu.id
INNER JOIN pizzeria ON pizzeria_id = pizzeria.id
WHERE person.name = 'Anna' OR person.name = 'Denis'
ORDER BY pizza_name, pizzeria_name;

