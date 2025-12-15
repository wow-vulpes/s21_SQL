WITH order_top(name, count) AS (SELECT pizzeria.name AS name, COUNT(order_date) AS count
		FROM pizzeria
		INNER JOIN menu ON pizzeria.id = menu.pizzeria_id
		INNER JOIN person_order AS po ON po.menu_id = menu.id
		GROUP BY name),
	visit_top(name, count) AS (SELECT pizzeria.name AS name, COUNT(visit_date) AS count
		FROM pizzeria
		INNER JOIN person_visits AS pv ON pizzeria.id = pv.pizzeria_id
		GROUP BY name)

	SELECT pz.name AS name, (COALESCE(order_top.count, 0) + COALESCE(visit_top.count, 0)) AS total_count
	FROM pizzeria AS pz
	FULL OUTER JOIN order_top ON order_top.name = pz.name
	FULL OUTER JOIN visit_top ON visit_top.name = pz.name
	ORDER BY total_count DESC, name ASC;