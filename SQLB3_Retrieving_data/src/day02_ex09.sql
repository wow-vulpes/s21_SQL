WITH women_with_order (name, pizza_name) AS (
    SELECT name, pizza_name
    FROM person
    INNER JOIN person_order ON person.id = person_id
    INNER JOIN menu ON person_order.menu_id = menu.id
    WHERE gender = 'female'
)

SELECT name
FROM women_with_order
WHERE pizza_name = 'pepperoni pizza'

INTERSECT

SELECT name
FROM women_with_order
WHERE pizza_name = 'cheese pizza'
ORDER BY name;