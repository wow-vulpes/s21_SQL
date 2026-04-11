COMMENT ON TABLE person_discounts IS 'Таблица содержит персональные скидки клиентов разных пиццерий.';

COMMENT ON COLUMN person_discounts.id IS 'Уникальный идентификатор для каждой записи о скидке (первичный ключ)';
COMMENT ON COLUMN person_discounts.person_id IS 'Идентификатор клиента, получившего скидку (внешний ключ, связан с таблицей person)';
COMMENT ON COLUMN person_discounts.pizzeria_id IS 'Идентификатор пиццерии, в которой была сделана скидка (внешний ключ, связан с таблицей pizzeria)';
COMMENT ON COLUMN person_discounts.discount IS 'Скидка для клиента в соответствующей пиццерии (в %, от 0 до 100)';