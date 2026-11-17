-- ==========================================
-- 1. EXECUTE IMMEDIATE (Running basic SQL strings)
-- ==========================================

-- Deleting a row using a dynamic string
DECLARE
    v_sql        VARCHAR2(200);
    v_table_name VARCHAR2(50) := 'employees'; -- table name as text
BEGIN
    -- Build the SQL statement as a string
    v_sql := 'delete from '
             || v_table_name
             || ' where employee_id = 206';
    EXECUTE IMMEDIATE v_sql; -- run the string as real SQL
END;


-- ==========================================
-- 2. EXECUTE IMMEDIATE with INTO (Catching results)
-- ==========================================

-- A function to count rows in any table
CREATE OR REPLACE FUNCTION get_row_count (
    p_table_name VARCHAR2
) RETURN NUMBER IS
    v_sql   VARCHAR2(200);
    v_count NUMBER;
BEGIN
    v_sql := 'select count(*) from ' || p_table_name; -- build string
    
    -- Run it, and put the result INTO v_count
    EXECUTE IMMEDIATE v_sql
    INTO v_count;
    RETURN v_count;
END get_row_count;

-- Testing the function
BEGIN
    dbms_output.put_line(get_row_count('employees'));
    dbms_output.put_line(get_row_count('countries'));
    dbms_output.put_line(get_row_count('departments'));
END;


-- ==========================================
-- 3. DDL Operations (Create & Drop tables dynamically)
-- ==========================================

-- Create a table using Dynamic SQL
BEGIN
    EXECUTE IMMEDIATE 'create table demo_table(p_id number)';
END;

-- Check if it exists
SELECT
    *
FROM
    demo_table;

-- Drop the table using Dynamic SQL
BEGIN
    EXECUTE IMMEDIATE 'drop table demo_table';
END;

-- This will now throw an error because the table is gone!
SELECT
    *
FROM
    demo_table; 


-- ==========================================
-- 4. USING Bind Variables (The safe way)
-- ==========================================

-- ❌ BAD WAY (String Concatenation)
-- Hackers can inject bad code if they type malicious SQL in the variable.
DECLARE
    v_sql     VARCHAR2(200);
    v_count   NUMBER;
    v_dept_id NUMBER := 30;
BEGIN
    v_sql := 'select count(*) from employees where department_id = ' || v_dept_id;
    EXECUTE IMMEDIATE v_sql
    INTO v_count;
    dbms_output.put_line('No. of Employees: ' || v_count);
END;

-- ✅ GOOD WAY (Using Bind Variables)
-- The :1 is a placeholder. The USING clause safely fills in the value.
DECLARE
    v_sql     VARCHAR2(200);
    v_count   NUMBER;
    v_dept_id NUMBER := 30;
BEGIN
    v_sql := 'select count(*) from employees where department_id=:1';
    EXECUTE IMMEDIATE v_sql
    INTO v_count
        USING v_dept_id; -- safe pass of the variable
    dbms_output.put_line('No. of Employees: ' || v_count);
END;

-- Multiple Bind Variables (:1 and :2)
DECLARE
    v_sql     VARCHAR2(200);
    v_count   NUMBER;
    v_dept_id NUMBER := 30;
    v_salary  NUMBER := 10000;
BEGIN
    v_sql := 'select count(*) from employees where department_id=:1 and salary > :2';
    EXECUTE IMMEDIATE v_sql
    INTO v_count
        USING v_dept_id, v_salary; -- pass two variables
    dbms_output.put_line('No. of Employees: ' || v_count);
END;


-- ==========================================
-- 5. Dynamic SQL with REF CURSOR (Running a dynamic SELECT)
-- ==========================================
DECLARE
    TYPE emp_cursor IS REF CURSOR;
    c_emp  emp_cursor;
    v_name employees.first_name%TYPE;
    v_sql  VARCHAR2(200);
BEGIN
    v_sql := 'select first_name from employees'; -- dynamic query
    OPEN c_emp FOR v_sql; -- open cursor using the string

    LOOP
        FETCH c_emp INTO v_name;
        EXIT WHEN c_emp%notfound;
        dbms_output.put_line(v_name);
    END LOOP;

    CLOSE c_emp;
END;