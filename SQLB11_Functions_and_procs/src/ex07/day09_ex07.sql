CREATE OR REPLACE FUNCTION func_minimum(VARIADIC arr numeric[])
RETURNS NUMERIC
AS $$
    DECLARE
        min_number NUMERIC;
    BEGIN
        SELECT MIN(arr[i]) INTO min_number
        FROM generate_subscripts(arr, 1) g(i);
        RETURN min_number;
    END;
$$ LANGUAGE plpgsql;

SELECT func_minimum(VARIADIC arr => ARRAY[10.0, -1.0, 5.0, 4.4]);