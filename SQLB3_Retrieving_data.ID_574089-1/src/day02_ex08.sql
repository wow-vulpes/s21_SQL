SELECT name
FROM person
INNER JOIN person_order ON person.id = person_id
INNER JOIN menu ON menu.id = menu_id
WHERE address IN ('Moscow','Samara') AND pizza_name IN ('pepperoni pizza','mushroom pizza') AND gender = 'male'
ORDER BY name DESC;