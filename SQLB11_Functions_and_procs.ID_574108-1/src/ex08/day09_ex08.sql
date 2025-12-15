CREATE OR REPLACE FUNCTION fnc_fibonacci(pstop INTEGER DEFAULT 10)
RETURNS TABLE(fibonacci_number INTEGER)
AS $$
    DECLARE
        prepre INTEGER := 0;
        previous INTEGER := 1;
        result INTEGER := 1;
    BEGIN
        IF prepre < pstop THEN
            fibonacci_number := prepre;
            RETURN NEXT;
        END IF;

        IF previous < pstop THEN
            fibonacci_number := previous;
            RETURN NEXT;
        END IF;

        WHILE result < pstop LOOP
            result := prepre + previous;

            IF result >= pstop THEN
                EXIT;
            END IF;

            prepre := previous;
            previous := result;

            fibonacci_number := result;
            RETURN NEXT;
        END LOOP;    
    END;
$$ LANGUAGE plpgsql;

select * from fnc_fibonacci(100);

select * from fnc_fibonacci();