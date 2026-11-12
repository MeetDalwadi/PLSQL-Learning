-- 1. Scope of Variables (Outer can be seen inside, but Inner cannot be seen outside)
DECLARE
    v_outer NUMBER := 10; -- outer variable
BEGIN
    dbms_output.put_line('Outer Block - ' || v_outer); -- prints 10
    
    DECLARE
        v_inner NUMBER := 20; -- inner variable
    BEGIN
        -- We can use BOTH outer and inner variables here
        dbms_output.put_line(' inner block - '
                             || v_outer
                             || v_inner); -- prints 1020
    END;

    -- dbms_output.put_line('Outer Block - ' || v_inner); error
    -- ERROR because inner variables die when the inner block ends
    
END;

-- 2. Variable Shadowing (Inner variable hides the outer variable with the same name)
DECLARE
    v_num NUMBER := 10; -- outer variable (value is 10)
BEGIN
    dbms_output.put_line('Outer Block - ' || v_num); -- prints 10
    
    DECLARE
        v_num NUMBER := 20; -- inner variable (SAME NAME, value is 20)
    BEGIN
        -- Because the name is the same, PL/SQL uses the closest one (inner)
        dbms_output.put_line('Inner Block - ' || v_num); -- prints 20
    END;

    -- Back in the outer block, the outer variable is still 10
END;