	WITH visited(pizzeria_name) AS (
		SELECT pizzeria.name AS pizzeria_name
    	FROM person_visits
    	INNER JOIN person on person_id = person.id
    	INNER JOIN pizzeria on person_visits.pizzeria_id = pizzeria.id
    	INNER JOIN menu on pizzeria.id = menu.pizzeria_id
    	WHERE person.name = 'Dmitriy' AND visit_date = '2022-01-08' AND price < 800),
		 unvisited(pizzeria_id) AS (
			SELECT DISTINCT pizzeria.id AS pizzeria_id
    		FROM person_visits
    		FULL OUTER JOIN person on person_visits.person_id = person.id
    		FULL OUTER JOIN pizzeria on person_visits.pizzeria_id = pizzeria.id
    		FULL OUTER JOIN menu on pizzeria.id = menu.pizzeria_id
			FULL OUTER JOIN visited ON pizzeria.name = visited.pizzeria_name
    		WHERE price < 800 AND pizzeria.name NOT IN (SELECT pizzeria_name FROM visited)
		 )
	INSERT INTO person_visits (id, person_id, pizzeria_id, visit_date)
	VALUES ((SELECT MAX(id)+1 FROM person_visits), (SELECT id FROM person WHERE name = 'Dmitriy'), (SELECT pizzeria_id FROM unvisited LIMIT 1), '2022-01-08');

    REFRESH MATERIALIZED VIEW mv_dmitriy_visits_and_eats;