CREATE INDEX idx_person_name
ON person(name);

EXPLAIN ANALYZE
SELECT name
FROM person
WHERE UPPER(name) = 'ANNA';