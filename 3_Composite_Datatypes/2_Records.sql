-- 1. %ROWTYPE (copies the ENTIRE row structure of the table automatically)
DECLARE
    emp_rec employees%rowtype; -- this variable holds 1 full row of the employees table
BEGIN
    SELECT
        * -- select ALL columns
    INTO emp_rec -- put the whole row into emp_rec
    FROM
        employees
    WHERE
        employee_id = 100; -- get employee 100

    -- Access the columns using a dot (.)
    dbms_output.put_line(emp_rec.employee_id || emp_rec.first_name);
END;

-- 2. User-defined RECORD (we build our own custom row structure)
DECLARE
    -- Define our own record type with only the columns we want
    TYPE emp_rt IS RECORD (
            emp_id       employees.employee_id%TYPE, -- copy type from table
            fname        employees.first_name%TYPE, -- copy type from table
            salary       employees.salary%TYPE, -- copy type from table
            anual_salary NUMBER -- a new custom variable
    );
    emp_rec emp_rt; -- create a variable using our custom type
BEGIN
    -- Select data into our custom record
    SELECT
        employee_id,
        first_name,
        salary
    INTO emp_rec
    FROM
        employees
    WHERE
        employee_id = 100;

    dbms_output.put_line(emp_rec.fname || emp_rec.emp_id); -- prints first name and ID
END;