CREATE MATERIALIZED VIEW mv_dmitriy_visits_and_eats AS
    SELECT pizzeria.name AS pizzeria_name
    FROM person_visits
    INNER JOIN person on person_id = person.id
    INNER JOIN pizzeria on person_visits.pizzeria_id = pizzeria.id
    INNER JOIN menu on pizzeria.id = menu.pizzeria_id
    WHERE person.name = 'Dmitriy' AND visit_date = '2022-01-08' AND price < 800;