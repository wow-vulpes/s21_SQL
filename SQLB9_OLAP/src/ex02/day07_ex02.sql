WITH order_top(name, count, action_type) AS (SELECT pizzeria.name AS name, COUNT(order_date) AS count, 'order' AS action_type
		FROM pizzeria
		INNER JOIN menu ON pizzeria.id = menu.pizzeria_id
		INNER JOIN person_order AS po ON po.menu_id = menu.id
		GROUP BY name
		ORDER BY count DESC
		LIMIT 3),
	visit_top(name, count, action_type) AS (SELECT pizzeria.name AS name, COUNT(visit_date) AS count, 'visit' AS action_type
		FROM pizzeria
		INNER JOIN person_visits AS pv ON pizzeria.id = pv.pizzeria_id
		GROUP BY name
		ORDER BY count DESC
		LIMIT 3)

	SELECT *
	FROM order_top

	UNION ALL
	
	SELECT *
	FROM visit_top
	
	ORDER BY action_type ASC, count DESC;