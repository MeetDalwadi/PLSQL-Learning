-- 1. Without Loop (writing manually)
DECLARE BEGIN
    dbms_output.put_line(1);
    dbms_output.put_line(2);
    dbms_output.put_line(3);
    dbms_output.put_line(4);
    dbms_output.put_line(5);
END;

-- 2. WHILE Loop (runs as long as condition is true)
DECLARE
    counter NUMBER := 1; -- start at 1
BEGIN
    WHILE counter <= 5 LOOP -- run while counter is 5 or less
        dbms_output.put_line(counter); -- print the number
        counter := ( counter + 1 ); -- increase by 1
    END LOOP; -- end of loop
END;

-- 3. Basic LOOP (runs forever until EXIT condition is met)
DECLARE
    counter  NUMBER := &num; -- ask user for starting number
    counter2 NUMBER := &num2; -- ask user for ending number
BEGIN
    LOOP -- start infinite loop
        dbms_output.put_line(counter);
        counter := ( counter + 1 );
        EXIT WHEN counter > counter2; -- stop loop when counter is bigger
    END LOOP;
END;

-- 4. FOR Loop (runs a fixed number of times)
BEGIN
    FOR v_num IN 1..10 LOOP -- goes from 1 to 10 (increases automatically)
        dbms_output.put_line(v_num);
    END LOOP;
END;

-- 5. FOR Loop in REVERSE
BEGIN
    FOR v_num IN REVERSE 1..10 LOOP -- goes from 10 down to 1
        dbms_output.put_line(v_num);
    END LOOP;
END;

-- 6. FOR Loop just to print text
BEGIN
    FOR v_num IN 1..5 LOOP -- runs 5 times
        dbms_output.put_line('Hello!');
    END LOOP;
END;

-- 7. Exercise: Odd, Even, and Multiples of 5
DECLARE
    odd_count  NUMBER := 0; -- counter for odd numbers
    even_count NUMBER := 0; -- counter for even numbers
BEGIN
    FOR v_num IN 10..20 LOOP -- loop from 10 to 20
        IF MOD(v_num, 2) = 0 THEN -- check if remainder is 0
            dbms_output.put_line(v_num || ' is Even');
            even_count := ( even_count + 1 );
        ELSE -- if not even, it is odd
            dbms_output.put_line(v_num || ' is Odd');
            odd_count := ( odd_count + 1 );
        END IF;

        IF MOD(v_num, 5) = 0 THEN -- check if remainder is 0
            dbms_output.put_line(v_num || ' is Multiple of 5');
        END IF;
    END LOOP;

    dbms_output.put_line('Total Odd numbers: ' || odd_count);
    dbms_output.put_line('Total Even numbers: ' || even_count);
END;

-- 8. Using IF to skip a number
BEGIN
    FOR counter IN 1..5 LOOP
        IF counter <> 3 THEN -- if counter is NOT equal to 3
            dbms_output.put_line(counter); -- print it
        END IF;
    END LOOP;
END;

-- 9. CONTINUE (skip the current round and go to next)
BEGIN
    FOR counter IN 1..5 LOOP
        CONTINUE WHEN counter = 3; -- skip the rest of the loop when counter is 3
        dbms_output.put_line(counter);
    END LOOP;
END;

-- 10. EXIT (stop the loop completely)
BEGIN
    FOR counter IN 1..5 LOOP
        EXIT WHEN counter = 3; -- break out of the loop completely when counter is 3
        dbms_output.put_line(counter);
    END LOOP;
END;