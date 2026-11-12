-- 1. Simple IF (runs only if the condition is true)
DECLARE
    v_marks NUMBER := 90; -- marks = 90
BEGIN
    IF v_marks >= 90 THEN -- check if marks are 90 or more
        dbms_output.put_line('Eligible for Scholarship'); -- this will print
    END IF;
END;

-- 2. IF-ELSE (runs one block if true, another if false)
DECLARE
    v_marks NUMBER := 36; -- marks = 36
BEGIN
    IF v_marks >= 40 THEN -- check if marks are 40 or more
        dbms_output.put_line('Pass');
    ELSE -- if marks are less than 40
        dbms_output.put_line('Fail'); -- this will print
    END IF;
END;

-- 3. IF-ELSE with BOOLEAN variable
DECLARE
    is_raining BOOLEAN := TRUE; -- boolean is either TRUE or FALSE
BEGIN
    IF is_raining THEN -- check if it is true
        dbms_output.put_line('Take Umbrella'); -- this will print
    ELSE
        dbms_output.put_line('Take Sunglasses');
    END IF;
END;

-- 4. IF with AND operator (both conditions must be true)
DECLARE
    v_marks NUMBER := 90; -- marks = 90
    v_att   NUMBER := 70; -- attendance = 70
BEGIN
    IF
        v_marks >= 90 -- first condition is true
        AND v_att >= 75 -- second condition is false (70 is not >= 75)
    THEN
        dbms_output.put_line('Eligible for Scholarship'); -- will NOT print
    END IF;
END;

-- 5. IF-ELSIF-ELSE (checks multiple conditions one by one)
DECLARE
    v_salary NUMBER := 25000; -- salary = 25000
    v_bonus  NUMBER; -- no value yet
BEGIN
    IF v_salary >= 50000 THEN -- 25000 is not >= 50000 (false)
        v_bonus := v_salary * 0.10;
    ELSIF
        v_salary >= 30000 -- 25000 is not >= 30000 (false)
        AND v_salary < 50000
    THEN
        v_bonus := v_salary * 0.07;
    ELSE -- none of the above matched, so this runs
        v_bonus := v_salary * 0.05; -- 25000 * 0.05 = 1250
    END IF;

    dbms_output.put_line('Salary is '
                         || v_salary
                         || ', Bonus is '
                         || v_bonus); -- prints: Salary is 25000, Bonus is 1250
END;