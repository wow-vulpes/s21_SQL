CREATE SEQUENCE IF NOT EXISTS seq_person_discounts
    INCREMENT BY 1
    START WITH 1
    OWNED BY person_discounts.id;

SELECT setval('seq_person_discounts', (SELECT COUNT(*) FROM person_discounts) + 1, true);

ALTER TABLE person_discounts
ALTER COLUMN id SET DEFAULT nextval('seq_person_discounts');
