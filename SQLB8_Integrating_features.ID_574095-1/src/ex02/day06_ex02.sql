SELECT person.name AS name, pizza_name, price, ROUND(price - price * (discount/100), 2) AS discount_price, pizzeria.name AS pizzeria_name
FROM person_order AS po
INNER JOIN person ON person.id = po.person_id
INNER JOIN menu ON menu.id = po.menu_id
INNER JOIN person_discounts AS pd ON pd.person_id = person.id
INNER JOIN pizzeria ON pizzeria.id = menu.pizzeria_id
ORDER BY name, pizza_name;