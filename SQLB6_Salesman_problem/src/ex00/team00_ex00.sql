CREATE TABLE graph (
    point1 CHAR(1) NOT NULL,
    point2 CHAR(1) NOT NULL, 
    cost INTEGER NOT NULL
);

INSERT INTO graph (point1, point2, cost)
VALUES ('a', 'b', 10),
       ('b', 'a', 10),
       ('b', 'c', 35),
       ('c', 'b', 35),
       ('a', 'c', 15),
       ('c', 'a', 15),
       ('a', 'd', 20),
       ('d', 'a', 20),
       ('d', 'b', 25),
       ('b', 'd', 25),
       ('d', 'c', 30),
       ('c', 'd', 30);

WITH RECURSIVE next AS (
    SELECT point1::text AS tour, point1, point2, cost AS total_cost
    FROM graph
    WHERE point1 = 'a'

    UNION ALL

    SELECT CONCAT(next.tour, ',', prev.point1) AS tour, prev.point1, prev.point2, (prev.cost + next.total_cost) AS total_cost
    FROM graph AS prev
    INNER JOIN next ON next.point2 = prev.point1
    WHERE tour !~ prev.point1
), min_cost AS (
    SELECT total_cost, CONCAT('{', tour, ',a}') AS tour FROM next
    WHERE tour LIKE 'a,%,%,%' AND total_cost = (SELECT MIN(total_cost) FROM next WHERE tour LIKE 'a,%,%,%')
)

SELECT total_cost, tour
FROM min_cost
ORDER BY total_cost, tour;
