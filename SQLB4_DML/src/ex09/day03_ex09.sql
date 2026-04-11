INSERT INTO person_visits (id, pizzeria_id, person_id, visit_date)
VALUES
        ((SELECT MAX(id)+1 FROM person_visits), (SELECT id FROM pizzeria WHERE name = 'Dominos'), (SELECT id FROM person WHERE name = 'Denis'), '2022-02-24'),
        ((SELECT MAX(id)+2 FROM person_visits), (SELECT id FROM pizzeria WHERE name = 'Dominos'), (SELECT id FROM person WHERE name = 'Irina'), '2022-02-24');