INSERT INTO menu (pizza_name, id, price, pizzeria_id)
SELECT 'Sicilian pizza', MAX(id)+1, 900, (SELECT id FROM pizzeria WHERE name = 'Dominos')
FROM menu