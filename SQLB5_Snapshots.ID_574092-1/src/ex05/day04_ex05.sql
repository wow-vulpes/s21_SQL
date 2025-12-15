CREATE VIEW v_price_with_discount AS
    WITH discount (id, discount_price) AS (
        SELECT id, (price - price * 0.1) AS discount_price
        FROM menu
    )
    SELECT name AS person_name, pizza_name, price, CAST(discount_price AS INT) AS discount_price
    FROM menu
    INNER JOIN person_order ON menu_id = menu.id
    INNER JOIN person ON person_id = person.id
    INNER JOIN discount ON discount.id = menu.id
    ORDER BY person_name, pizza_name;