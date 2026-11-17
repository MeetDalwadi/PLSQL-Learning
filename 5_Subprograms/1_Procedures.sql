-- 1. Basic Procedure (No parameters)
CREATE OR REPLACE PROCEDURE text_proc IS
BEGIN
    dbms_output.put_line('Step - 1');
    dbms_output.put_line('Step - 2');
END text_proc;

-- How to run a procedure
EXEC text_proc;

-- (Just an example of running another procedure)
EXEC secure_dml;


-- 2. Procedure with IN parameter (Input only)
CREATE OR REPLACE PROCEDURE twice (
    num IN NUMBER -- takes a number in
) IS
BEGIN
    dbms_output.put_line(num * 2); -- prints double the number
END;

exec twice(20); -- pass 20, it prints 40


-- 3. Procedure with IN and OUT parameters (Input and Output)
CREATE OR REPLACE PROCEDURE get_square (
    p_num    IN NUMBER, -- takes number in
    p_result OUT NUMBER -- sends result out
) IS
BEGIN
    p_result := p_num * p_num; -- calculate square and send it out
END get_square;

-- How to call a procedure with an OUT parameter
DECLARE
    v_output NUMBER; -- create a variable to catch the output
BEGIN
    get_square(90, v_output); -- pass 90 in, catch result in v_output
    dbms_output.put_line('Square is ' || v_output);
END;


-- 4. Real-world Example (Update salary with error handling)
CREATE OR REPLACE PROCEDURE update_salary (
    p_salary IN NUMBER,
    p_emp_id IN employees.employee_id%TYPE
) IS
BEGIN
    -- Check if increment is negative
    IF p_salary < 0 THEN
        raise_application_error(-20001, 'Increament must be greater then one');
    END IF;
    
    -- Update the salary
    UPDATE employees
    SET
        salary = salary + p_salary
    WHERE
        employee_id = p_emp_id;

    -- Check if the update actually found the employee
    IF SQL%rowcount = 0 THEN -- 0 means no rows updated
        raise_application_error(-20002, 'Enter Valid Employee Id');
    END IF;
    dbms_output.put_line('Salary Updated');
END update_salary;

-- Run the procedure (This will fail because the employee ID is fake!)
exec update_salary(1000, 101458365);


-- 5. Check if the procedure was created successfully
SELECT
    object_name,
    status
FROM
    user_objects
WHERE
    object_type = 'PROCEDURE';