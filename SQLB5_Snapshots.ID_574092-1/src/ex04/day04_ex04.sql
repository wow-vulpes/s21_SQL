CREATE VIEW v_symmetric_union AS
WITH
    R (person_id) AS (
        SELECT person_id
        FROM person_visits
        WHERE visit_date = '2022-01-02'
    ),
    S (person_id) AS (
        SELECT person_id
        FROM person_visits
        WHERE visit_date = '2022-01-06'
    )
SELECT R.person_id
FROM R
LEFT JOIN S ON R.person_id = S.person_id
WHERE S.person_id IS NULL

UNION

SELECT S.person_id
FROM S
LEFT JOIN R ON S.person_id = R.person_id
WHERE R.person_id IS NULL
ORDER BY person_id;