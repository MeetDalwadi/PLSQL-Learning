-- 1. Basic Function (Must return a value)
CREATE OR REPLACE FUNCTION get_cube (
    p_num NUMBER
) RETURN NUMBER IS -- Must say what data type it will return
BEGIN
    RETURN p_num * p_num * p_num; -- sends the answer back
END get_cube;

-- How to run a function in SQL (must use SELECT)
SELECT
    get_cube(5) -- returns 125
FROM
    dual; -- dummy table used for calculations

-- How to run a function inside PL/SQL
DECLARE
    v_number NUMBER;
BEGIN
    v_number := get_cube(10); -- assign the answer to a variable
    dbms_output.put_line(v_number); -- prints 1000
END;


-- 2. Real-world Example (Calculate annual salary)
CREATE OR REPLACE FUNCTION get_anual_salary (
    p_emp_id employees.employee_id%TYPE
) RETURN NUMBER IS
    v_salary employees.salary%TYPE; -- local variable inside the function
BEGIN
    -- Get the monthly salary from the table
    SELECT
        salary
    INTO v_salary
    FROM
        employees
    WHERE
        employee_id = p_emp_id;

    RETURN v_salary * 12; -- multiply by 12 and send it back
END get_anual_salary;

-- Run it in SQL
SELECT
    get_anual_salary(101) -- returns annual salary of employee 101
FROM
    dual;


-- 3. Check if the function was created successfully
SELECT
    object_name,
    status
FROM
    user_objects
WHERE
    object_type = 'FUNCTION';