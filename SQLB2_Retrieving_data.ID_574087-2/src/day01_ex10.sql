SELECT person.name AS person_name, pizza_name, pizzeria.name AS pizzeria_name
FROM person_order
INNER JOIN person ON person_id = person.id
INNER JOIN menu ON menu_id = menu.id
INNER JOIN pizzeria ON menu.pizzeria_id = pizzeria.id
ORDER BY person_name, pizza_name, pizzeria_name;

