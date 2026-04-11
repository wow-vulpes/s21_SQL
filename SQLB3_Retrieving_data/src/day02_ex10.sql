WITH first (person_name1, common_address, id) AS (
    SELECT name AS person_name1, address AS common_address, id
    FROM person)

SELECT DISTINCT person_name1, name AS person_name2, common_address
FROM person AS second
INNER JOIN first ON address = common_address AND person_name1 <> name AND first.id > second.id
ORDER BY person_name1, person_name2, common_address