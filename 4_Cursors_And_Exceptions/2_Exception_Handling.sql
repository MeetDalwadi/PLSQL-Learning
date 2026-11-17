-- 1. Handling divide by zero (Inner block handles its own error)
DECLARE
    v_num NUMBER;
BEGIN
    dbms_output.put_line('Step-1');
    dbms_output.put_line('Step-2');
    BEGIN
        v_num := 10 / 0; -- this will cause an error
    EXCEPTION
        WHEN zero_divide THEN -- catch the specific error
            dbms_output.put_line('Divide by zero not allowed');
    END;

    dbms_output.put_line('Step-3');
    dbms_output.put_line('Step-4');
END;

-- 2. Pre-defined Exceptions (Too many rows / No data found)
DECLARE
    v_salary NUMBER;
BEGIN
    SELECT
        salary / 0
    INTO v_salary
    FROM
        employees
    WHERE
        department_id = 10;

    dbms_output.put_line(v_salary);
EXCEPTION
    WHEN too_many_rows THEN
        dbms_output.put_line('More then one employee found');
    WHEN no_data_found THEN
        dbms_output.put_line('No employee found');
    WHEN OTHERS THEN -- catches ANY other error
        dbms_output.put_line('Unexcepted Error');
END;

-- 3. User-Defined Exception (We make our own error)
DECLARE
    v_salary_too_low EXCEPTION; -- create custom error name
    v_salary NUMBER := 14000;
BEGIN
    dbms_output.put_line('Validate Salary');
    IF v_salary < 15000 THEN
        RAISE v_salary_too_low; -- trigger the error manually
    END IF;
    dbms_output.put_line(v_salary);
EXCEPTION
    WHEN v_salary_too_low THEN -- catch our custom error
        dbms_output.put_line('Salary is Very Low');
END;

-- 4. Non-Pre-Defined Exception (Catch a system error using its code)
DECLARE
    e_duplicate EXCEPTION;
    PRAGMA exception_init ( e_duplicate, -1 ); -- link to ORA-00001 (unique constraint)
BEGIN
    -- Try to insert a duplicate ID
    INSERT INTO employees (
        employee_id,
        first_name,
        last_name,
        email,
        hire_date,
        job_id
    ) VALUES ( 100,
               'John',
               'cena',
               'jhon@wwe.com',
               '01-01-1978',
               '#111' );

EXCEPTION
    WHEN e_duplicate THEN
        dbms_output.put_line('Error: Duplicate employee ID');
END;

-- 5. Raise Application Error (Show custom error to the user app)
DECLARE
    v_age NUMBER := 17;
BEGIN
    IF v_age < 18 THEN
        raise_application_error(-20001, 'Age validation error!'); -- stops the program
    END IF;
END;

-- 6. Check built-in exceptions
SELECT
    text
FROM
    all_source
WHERE
        name = 'STANDARD'
    AND upper(text) LIKE '%EXCEPTION%'
ORDER BY
    line;