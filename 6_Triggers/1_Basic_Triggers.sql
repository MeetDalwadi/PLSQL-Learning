-- ==========================================
-- 1. STATEMENT-LEVEL TRIGGER (Runs once for the whole statement)
-- ==========================================
CREATE OR REPLACE TRIGGER trg_emp_ai_msg AFTER
    INSERT ON employees
BEGIN
    -- This fires only ONCE, even if you insert 100 rows at the same time.
    dbms_output.put_line('An employee has been added');
END;

-- Testing it
INSERT INTO employees (
    employee_id,
    first_name,
    last_name,
    email,
    hire_date,
    job_id
) VALUES ( 207,
           'paul',
           'parker',
           'paul@email.com',
           '17-jan-13',
           'PU_CLERK' );


-- ==========================================
-- 2. BEFORE UPDATE TRIGGER
-- ==========================================
CREATE OR REPLACE TRIGGER trg_emp_bu_msg BEFORE
    UPDATE ON employees
BEGIN
    -- Fires once before the update happens.
    dbms_output.put_line('Salary Updated!');
END;

-- Testing it
UPDATE employees
SET
    salary = salary + 10
WHERE
    employee_id = 101;


-- ==========================================
-- 3. FOR EACH ROW (Row-Level Trigger)
-- ==========================================
CREATE OR REPLACE TRIGGER trg_emp_au_msg AFTER
    UPDATE ON employees
    FOR EACH ROW -- This makes it fire for EVERY SINGLE ROW that is updated
BEGIN
    dbms_output.put_line('Salary Updated!');
END;

-- Testing it (This will print 'Salary Updated!' for every employee in dept 20)
UPDATE employees
SET
    salary = salary + 10
WHERE
    department_id = 20;


-- ==========================================
-- 4. :NEW and :OLD (Modifying data before it saves)
-- ==========================================
CREATE OR REPLACE TRIGGER trg_emp_bi_email_upper_case BEFORE
    INSERT ON employees
    FOR EACH ROW
BEGIN
    -- :NEW refers to the new data being inserted.
    -- This forces every email to be saved in UPPERCASE.
    :new.email := upper(:new.email);
END;

-- Testing it (The email 'paul@email.com' will be saved as 'PAUL@EMAIL.COM')
INSERT INTO employees (
    employee_id,
    first_name,
    last_name,
    email,
    hire_date,
    job_id
) VALUES ( 207,
           'paul',
           'parker',
           'paul@email.com',
           '17-jan-13',
           'PU_CLERK' );


-- ==========================================
-- 5. REAL-WORLD TASK: Salary Audit (Using :OLD and :NEW)
-- ==========================================

-- First, create a table to store the history
CREATE TABLE employee_salary_audit (
    audit_id    NUMBER
        GENERATED ALWAYS AS IDENTITY, -- auto-generate ID (1, 2, 3...)
    employee_id NUMBER,
    old_salary  NUMBER,
    new_salary  NUMBER,
    updated_by  VARCHAR2(100),
    updated_on  DATE
);

-- Now create the trigger to fill this table automatically
CREATE OR REPLACE TRIGGER trg_emp_salar_audit AFTER
    UPDATE ON employees
    FOR EACH ROW
BEGIN
    INSERT INTO employee_salary_audit (
        employee_id,
        old_salary,
        new_salary,
        updated_by,
        updated_on
    ) VALUES ( :old.employee_id, -- the ID of the employee
               :old.salary,      -- the salary BEFORE the update
               :new.salary,      -- the salary AFTER the update
               user,             -- the database user who made the change
               sysdate           -- the current date and time
                );

END;

-- Testing it (Give a $10 raise to department 20)
UPDATE employees
SET
    salary = salary + 10
WHERE
    department_id = 20;

-- Check the history table to see what happened!
SELECT
    *
FROM
    employee_salary_audit;

-- Check if the trigger is valid
SELECT
    object_name,
    status
FROM
    user_objects
WHERE
    object_type = 'TRIGGER';