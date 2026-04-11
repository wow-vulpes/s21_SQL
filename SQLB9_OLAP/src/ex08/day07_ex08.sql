SELECT p.address AS address, pz.name AS name, COUNT(order_date) AS count_of_orders
FROM person AS p
INNER JOIN person_order AS po ON p.id = po.person_id
INNER JOIN menu AS m ON m.id = po.menu_id
INNER JOIN pizzeria AS pz ON pz.id = m.pizzeria_id
GROUP BY p.address, pz.name
ORDER BY address, name;