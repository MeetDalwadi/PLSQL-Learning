-- ==========================================
-- 1. Preventing High Salary (USING WHEN CLAUSE)
-- ==========================================
CREATE OR REPLACE TRIGGER trg_emp_bu_prevent_high_salary BEFORE
    UPDATE OF salary ON employees
    FOR EACH ROW
    WHEN ( new.salary > 75000 ) -- only check if new salary is above 75k
BEGIN
    raise_application_error(-20010, 'salary cannot be more then 75k'); -- stop the update
END;

-- Testing it (This will fail because 20k + 70k = 90k, which is > 75k)
UPDATE employees
SET
    salary = salary + 70000
WHERE
    department_id = 20;

-- How to turn the trigger off and on
ALTER TRIGGER trg_emp_bu_prevent_high_salary DISABLE; -- turn off
ALTER TRIGGER trg_emp_bu_prevent_high_salary ENABLE; -- turn on


-- ==========================================
-- 2. COMPOUND TRIGGER (Counting updated rows)
-- ==========================================
-- Used to share variables between different timing points.
CREATE OR REPLACE TRIGGER trg_salary_update FOR
    UPDATE OF salary ON employees
COMPOUND TRIGGER
    g_count NUMBER := 0; -- shared variable to count rows

    BEFORE STATEMENT IS BEGIN
        dbms_output.put_line('Salary Update Started.');
    END BEFORE STATEMENT;
    AFTER EACH ROW IS BEGIN
        g_count := g_count + 1; -- count every row that gets updated
    END AFTER EACH ROW;
    AFTER STATEMENT IS BEGIN
        dbms_output.put_line(g_count || ' - Employee Updated!'); -- print total count
    END AFTER STATEMENT;
END;

-- Testing it
UPDATE employees
SET
    salary = salary + 10
WHERE
    department_id = 20;


-- ==========================================
-- 3. Handling Multiple DMLs (Insert, Update, Delete)
-- ==========================================
CREATE OR REPLACE TRIGGER trg_emp_changes FOR
    INSERT OR UPDATE OR DELETE ON employees
COMPOUND TRIGGER
    BEFORE STATEMENT IS BEGIN
        IF inserting THEN -- check if user is inserting
            dbms_output.put_line('An insert operation is about to begin.');
        ELSIF updating THEN -- check if user is updating
            dbms_output.put_line('An update operation is about to begin.');
        ELSIF deleting THEN -- check if user is deleting
            dbms_output.put_line('A delete operation is about to bigin');
        END IF;
    END BEFORE STATEMENT;
END trg_emp_changes;

-- Testing it
UPDATE employees
SET
    salary = salary + 10
WHERE
    department_id = 20;


-- ==========================================
-- 4. MUTATING TABLE ERROR (The Problem)
-- ==========================================
CREATE OR REPLACE TRIGGER trg_check_salary AFTER
    UPDATE OF salary ON employees
    FOR EACH ROW
DECLARE
    v_count NUMBER;
BEGIN
    -- ❌ ERROR: You cannot SELECT from the table that is currently being updated.
    -- This will throw ORA-04091 (table is mutating, trigger may not see it)
    SELECT
        COUNT(*)
    INTO v_count
    FROM
        employees;

END;

UPDATE employees
SET
    salary = salary + 10
WHERE
    department_id = 20;