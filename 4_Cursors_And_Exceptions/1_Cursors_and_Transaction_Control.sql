-- 1. Explicit Cursor (The long way: OPEN, FETCH, CLOSE)
DECLARE
    CURSOR c_emp IS
    SELECT
        *
    FROM
        employees
    WHERE
        department_id = 30;

    r_emp employees%rowtype; -- variable to hold one row
BEGIN
    OPEN c_emp; -- start the query
    LOOP
        FETCH c_emp INTO r_emp; -- get one row
        EXIT WHEN c_emp%notfound; -- stop if no rows left

        dbms_output.put_line(r_emp.employee_id
                             || ' '
                             || r_emp.first_name);
    END LOOP;

    dbms_output.put_line(c_emp%rowcount); -- total rows found
    CLOSE c_emp; -- end the query (free memory)
END;

-- 2. FOR Loop with Explicit Cursor (The easy way)
-- PL/SQL automatically opens, fetches, and closes it for us!
DECLARE
    CURSOR c_emp IS
    SELECT
        *
    FROM
        employees
    WHERE
        department_id = 30;

BEGIN
    FOR emp_rec IN c_emp LOOP
        dbms_output.put_line(emp_rec.employee_id
                             || ' '
                             || emp_rec.first_name);
    END LOOP;
END;

-- 3. Cursor FOR Loop with direct SELECT (No cursor declared)
BEGIN
    FOR emp_rec IN (
        SELECT
            *
        FROM
            employees
        WHERE
            department_id = 30
    ) LOOP
        dbms_output.put_line(emp_rec.employee_id
                             || ' '
                             || emp_rec.first_name);
    END LOOP;
END;

-- 4. Cursor with Parameters (Pass the department number)
DECLARE
    CURSOR c_emp (
        p_dept_id NUMBER
    ) IS -- parameter
    SELECT
        *
    FROM
        employees
    WHERE
        department_id = p_dept_id;

BEGIN
    FOR r_emp IN c_emp(20) LOOP -- pass 20 as the parameter
        dbms_output.put_line(r_emp.employee_id
                             || ' '
                             || r_emp.first_name);
    END LOOP;
END;

-- 5. FOR UPDATE & WHERE CURRENT OF (Update rows safely while looping)
DECLARE
    CURSOR c_emp IS
    SELECT
        *
    FROM
        employees
    WHERE
        department_id = 20
    FOR UPDATE; -- locks rows
BEGIN
    FOR emp IN c_emp LOOP
        IF emp.salary < 10000 THEN
            UPDATE employees
            SET
                salary = emp.salary * 1.20
            WHERE
                CURRENT OF c_emp; -- update exact row
        ELSIF emp.salary <= 20000 THEN
            UPDATE employees
            SET
                salary = emp.salary * 1.10
            WHERE
                CURRENT OF c_emp;

        ELSE
            UPDATE employees
            SET
                salary = emp.salary * 1.05
            WHERE
                CURRENT OF c_emp;

        END IF;

        dbms_output.put_line(emp.first_name || ' Salary Updated ');
    END LOOP;

    COMMIT; -- save the changes!
END;

-- 6. Reference Cursor (REF CURSOR) - Dynamic Query
DECLARE
    TYPE emp_cursor IS REF CURSOR; -- create a pointer type
    c_emp  emp_cursor; -- create the cursor
    v_name employees.first_name%TYPE;
BEGIN
    OPEN c_emp FOR SELECT
                                      first_name
                                  FROM
                                      employees
                   WHERE
                       department_id = 20; -- attach query
    LOOP
        FETCH c_emp INTO v_name;
        EXIT WHEN c_emp%notfound;
        dbms_output.put_line(v_name);
    END LOOP;

    CLOSE c_emp;
END;