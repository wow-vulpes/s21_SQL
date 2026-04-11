SELECT person.name AS name, COUNT(visit_date) AS count_of_visits
FROM person
INNER JOIN person_visits AS pv ON person.id = pv.person_id
GROUP BY name
HAVING COUNT(visit_date) > 3;