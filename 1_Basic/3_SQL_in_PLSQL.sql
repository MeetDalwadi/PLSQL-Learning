-- 1. SELECT INTO (fetch data from table into variables)
DECLARE
    v_name   employees.first_name%TYPE; -- variable for first name
    v_salary employees.salary%TYPE; -- variable for salary
BEGIN
    SELECT
        first_name,
        salary
    INTO
        v_name,
        v_salary
    FROM
        employees
    WHERE
        employee_id = 103; -- fetch data of employee 103

    dbms_output.put_line(v_name || v_salary); -- print name and salary together
END;

-- 2. INSERT (add a new row to the table)
DECLARE
    v_fname employees.first_name%TYPE := 'Paul'; -- starting value is 'Paul'
BEGIN
    INSERT INTO employees (
        employee_id,
        first_name,
        last_name,
        email,
        hire_date,
        job_id
    ) VALUES ( 207,
               v_fname,
               'Parker',
               'paul@example.com',
               '17-06-13',
               'PU_CLERK' );
    -- Note: You usually need a COMMIT here to save it permanently!
END;

-- 3. UPDATE (change an existing row)
BEGIN
    UPDATE employees
    SET
        salary = 15000 -- change salary to 15000
    WHERE
        employee_id = 207; -- only for employee 207
    -- Note: You usually need a COMMIT here to save it permanently!
END;

-- 4. DELETE (remove a row)
BEGIN
    DELETE FROM employees
    WHERE
        employee_id = 207; -- delete the row we just created
    -- Note: You usually need a COMMIT here to save it permanently!
END;