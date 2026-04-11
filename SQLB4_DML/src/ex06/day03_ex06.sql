WITH pizzeria_1 (pizza_name, pizzeria_name_1, price, id) AS (SELECT pizza_name, pizzeria.name AS pizzeria_name_1, price, pizzeria.id AS id
FROM pizzeria
INNER JOIN menu ON pizzeria.id = pizzeria_id)

SELECT DISTINCT menu.pizza_name, pizzeria_name_1, pizzeria.name AS pizzeria_name_2, menu.price
FROM pizzeria
INNER JOIN menu ON pizzeria.id = pizzeria_id
INNER JOIN pizzeria_1 ON menu.pizza_name = pizzeria_1.pizza_name AND menu.price = pizzeria_1.price AND pizzeria_name_1 <> pizzeria.name AND pizzeria.id < pizzeria_1.id
ORDER BY pizza_name;