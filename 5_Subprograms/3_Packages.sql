-- ==========================================
-- 1. BASIC PACKAGE (Grouping related procedures)
-- ==========================================

-- Package Specification (The Menu - public view)
CREATE OR REPLACE PACKAGE demo_pkg IS
    PROCEDURE say_hello; -- declare procedure
    PROCEDURE say_bye;   -- declare procedure
END demo_pkg;

-- Package Body (The Kitchen - hidden code)
CREATE OR REPLACE PACKAGE BODY demo_pkg IS
    PROCEDURE say_hello IS
    BEGIN
        dbms_output.put_line('Hello!!');
    END say_hello;

    PROCEDURE say_bye IS
    BEGIN
        dbms_output.put_line('Bye!!');
    END say_bye;
END demo_pkg;

-- How to use the package
BEGIN
    demo_pkg.say_hello; -- call using package_name.procedure_name
    demo_pkg.say_bye;
END;


-- ==========================================
-- 2. PACKAGE VARIABLES & CONSTANTS
-- ==========================================

CREATE OR REPLACE PACKAGE shopping_cart_pkg IS
    g_item_count NUMBER := 0; -- Global variable (can be used anywhere)
    c_gst_rate CONSTANT NUMBER := 0.18; -- Constant (cannot be changed)
    
    PROCEDURE item_add;
    PROCEDURE item_remove;
    PROCEDURE show_item_count;
    PROCEDURE cal_bill (p_amount IN NUMBER);
END shopping_cart_pkg;

CREATE OR REPLACE PACKAGE BODY shopping_cart_pkg IS
    v_body_var NUMBER := 50; -- Private variable (only usable inside this body)

    PROCEDURE item_add IS
    BEGIN
        g_item_count := g_item_count + 1;
        dbms_output.put_line('Item Added');
    END item_add;

    PROCEDURE item_remove IS
    BEGIN
        IF g_item_count > 0 THEN
            g_item_count := g_item_count - 1;
            dbms_output.put_line('Item Removed');
        ELSE
            dbms_output.put_line('Cart is already Empty');
        END IF;
    END item_remove;

    PROCEDURE show_item_count IS
    BEGIN
        dbms_output.put_line(g_item_count);
    END show_item_count;

    PROCEDURE cal_bill (p_amount IN NUMBER) IS
    BEGIN
        -- using the constant here
        dbms_output.put_line('Total Bill is: ' || (p_amount + (p_amount * c_gst_rate)));
    END cal_bill;
END shopping_cart_pkg;

-- Testing the package
BEGIN
    shopping_cart_pkg.g_item_count := 5; -- we can change global variables!
    -- dbms_output.put_line(shopping_cart_pkg.v_body_var); -- ERROR! Body vars are private.
    
    dbms_output.put_line(shopping_cart_pkg.g_item_count);
    shopping_cart_pkg.item_add;
    shopping_cart_pkg.show_item_count;
    shopping_cart_pkg.cal_bill(1000);
END;


-- ==========================================
-- 3. PACKAGE OVERLOADING & INITIALIZATION
-- ==========================================
-- Overloading = Two procedures with the SAME name but DIFFERENT parameters.

CREATE OR REPLACE PACKAGE emp_pkg IS
    g_emp_count NUMBER;
    
    PROCEDURE show_emp_count;
    PROCEDURE show_emp (emp_id IN NUMBER);     -- version 1 (takes number)
    PROCEDURE show_emp (email_id IN VARCHAR2); -- version 2 (takes text)
END emp_pkg;

CREATE OR REPLACE PACKAGE BODY emp_pkg IS

    PROCEDURE show_emp_count IS
    BEGIN
        dbms_output.put_line(g_emp_count);
    END show_emp_count;

    PROCEDURE show_emp (emp_id IN NUMBER) IS
        emp_rec employees%rowtype;
    BEGIN
        SELECT * INTO emp_rec FROM employees WHERE employee_id = emp_id;
        dbms_output.put_line('Employee name is ' || emp_rec.first_name || ' ' || emp_rec.last_name);
    EXCEPTION
        WHEN no_data_found THEN
            dbms_output.put_line('No Employee Found');
    END show_emp;

    PROCEDURE show_emp (email_id IN VARCHAR2) IS
        emp_rec employees%rowtype;
    BEGIN
        SELECT * INTO emp_rec FROM employees WHERE email = email_id;
        dbms_output.put_line('Employee name is ' || emp_rec.first_name || ' ' || emp_rec.last_name);
    EXCEPTION
        WHEN no_data_found THEN
            dbms_output.put_line('No Employee Found');
    END show_emp;

BEGIN
    -- PACKAGE INITIALIZATION BLOCK (runs ONCE the first time the package is called in a session)
    dbms_output.put_line('initializing');
    SELECT COUNT(*) INTO g_emp_count FROM employees;
END emp_pkg;

-- Testing Overloading
BEGIN
    emp_pkg.show_emp(102);            -- calls the NUMBER version
    emp_pkg.show_emp('PVARGAS');      -- calls the VARCHAR2 version
    emp_pkg.show_emp('dffgnjgj');     -- calls VARCHAR2 version (no data found)
    emp_pkg.show_emp(64649846);       -- calls NUMBER version (no data found)
END;


-- ==========================================
-- 4. CHECKING & GRANTING PERMISSIONS
-- ==========================================

-- Check if packages are valid
SELECT
    object_name,
    status
FROM
    user_objects
WHERE
    object_type = 'PACKAGE';

-- Give another user (co) permission to use our package
GRANT EXECUTE ON emp_pkg TO co;

/* 
-- IN THE OTHER USER'S DATABASE (co)
-- They must use the schema name (hr) to run it:
BEGIN
    hr.emp_pkg.show_emp(102);
    hr.emp_pkg.show_emp('PVARGAS');
END;
*/