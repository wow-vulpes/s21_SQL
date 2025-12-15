SELECT pizza_name, price, pz.name AS pizzeria_name, visit_date
FROM menu AS m
INNER JOIN pizzeria AS pz ON m.pizzeria_id = pz.id
INNER JOIN person_visits AS pv ON pv.pizzeria_id = pz.id
INNER JOIN person AS p ON p.id = pv.person_id
WHERE p.name = 'Kate' AND 
      price BETWEEN 800 AND 1000
ORDER BY pizza_name, price, pizzeria_name;