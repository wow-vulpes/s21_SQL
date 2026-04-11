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
), all_tours as (
    select point1, point2, cost, point1 || ',' || point2 as tour
    from graph
    where point1 = 'a'

    union all

    select cd2.point1, cd2.point2, allt.cost + cd2.cost, allt.tour || ',' || cd2.point2
    from graph cd2
    join all_tours allt on allt.point2 = cd2.point1
    where position(cd2.point2 in allt.tour) = 0 or (cd2.point2 = 'a' and length(allt.tour) >= 4) 
), max_cost as (
  select cost as total_cost, CONCAT('{', tour, '}') AS tour
  from all_tours
  where point2 = 'a' and length(tour) > 4 and cost = (select MAX(cost) from all_tours where point2 = 'a' and length(tour) = 9) 
)
SELECT total_cost, tour
FROM min_cost

UNION

SELECT total_cost, tour
FROM max_cost
ORDER BY total_cost, tour;