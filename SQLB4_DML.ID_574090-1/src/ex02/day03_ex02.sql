WITH excluded (menu_id) AS (
	SELECT id AS menu_id
	FROM menu

	EXCEPT

	SELECT menu_id
	FROM person_order
)

SELECT pizza_name, price, pizzeria.name AS pizzeria_name
FROM pizzeria
INNER JOIN menu ON pizzeria.id = menu.pizzeria_id
INNER JOIN excluded ON menu_id = menu.id
ORDER BY pizza_name, price, pizzeria_name;