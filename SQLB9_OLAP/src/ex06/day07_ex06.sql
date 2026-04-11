SELECT pz.name AS name, COUNT(po.order_date) AS count_of_orders, ROUND(AVG(m.price), 2) AS average_price, MAX(m.price) AS max_price, MIN(m.price) AS min_price
FROM pizzeria AS pz
INNER JOIN menu AS m ON pz.id = m.pizzeria_id
INNER JOIN person_order AS po ON m.id = po.menu_id
GROUP BY name
ORDER BY name;