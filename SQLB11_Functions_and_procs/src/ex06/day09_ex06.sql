CREATE OR REPLACE FUNCTION fnc_person_visits_and_eats_on_date(IN pperson VARCHAR DEFAULT 'Dmitriy', IN pprice NUMERIC DEFAULT 500, IN pdate DATE DEFAULT '2022-01-08')
RETURNS TABLE(pizzeria_name VARCHAR)
AS $$
    BEGIN
        RETURN QUERY
        SELECT DISTINCT pizzeria.name
        FROM person_visits
        INNER JOIN person on person_id = person.id
        INNER JOIN pizzeria on person_visits.pizzeria_id = pizzeria.id
        INNER JOIN menu on pizzeria.id = menu.pizzeria_id
        WHERE person.name = pperson AND visit_date = pdate AND price < pprice;
    END;  
$$ LANGUAGE plpgsql;

select *  
from fnc_person_visits_and_eats_on_date(pprice := 800);

select *  
from fnc_person_visits_and_eats_on_date(pperson := 'Anna',pprice := 1300,pdate := '2022-01-01');