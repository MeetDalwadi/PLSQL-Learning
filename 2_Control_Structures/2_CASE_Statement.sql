-- 1. Searched CASE (checks conditions using WHEN)
DECLARE
    v_grade CHAR(1) := 'A'; -- grade is 'A'
BEGIN
    CASE
        WHEN v_grade = 'A' THEN -- check if grade is A
            dbms_output.put_line('Excellent!!'); -- this will print
    END CASE;
END;

-- 2. Simple CASE (checks the exact value of a variable)
DECLARE
    v_grade CHAR(1) := 'C'; -- grade is 'C'
BEGIN
    CASE v_grade -- check the value of v_grade
        WHEN 'A' THEN
            dbms_output.put_line('Excellent!');
        WHEN 'B' THEN
            dbms_output.put_line('Good!');
        WHEN 'C' THEN
            dbms_output.put_line('Average!'); -- this will print
        ELSE -- if no match found, run this
            dbms_output.put_line('Needs Improovement!!');
    END CASE; -- always close with END CASE;
END;