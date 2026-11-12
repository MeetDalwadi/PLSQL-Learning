DECLARE
    v_name    VARCHAR(50) := 'Paul'; -- variable with a starting value
    v_salary  NUMBER(10, 2); -- variable with no value (NULL for now)
    e_id      employees.employee_id%TYPE; -- anchored (copies column data type)
    c_company CONSTANT VARCHAR2(50) := 'ABC.com'; -- constant (cannot change later)
BEGIN
    v_salary := 60000.123; -- give value to salary
    dbms_output.put_line(v_name); -- prints: Paul
    -- e_id := 'TEST'; //error
    v_name := 'Paula'; -- change name (allowed)
    -- c_company := 'XYZ.com'; //error
    -- Printing details of paula
    dbms_output.put_line('Salary of '
                         || v_name
                         || ' is '
                         || v_salary); -- print salary
    dbms_output.put_line('Anual Salary of '
                         || v_name
                         || ' is '
                         || v_salary * 12); -- print yearly salary
    dbms_output.put_line('50% of Salary of '
                         || v_name
                         || ' is '
                         || v_salary * 0.5); -- print half salary
END;