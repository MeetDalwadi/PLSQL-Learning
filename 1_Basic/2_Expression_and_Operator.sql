DECLARE
    v_num1 NUMBER := 10; -- first number = 10
    v_num2 NUMBER := 20; -- second number = 20
BEGIN
    dbms_output.put_line('Addition of two numbers ' ||(v_num1 + v_num2)); -- add: 10 + 20 = 30
    dbms_output.put_line(v_num2 - v_num1); -- subtract: 20 - 10 = 10
    dbms_output.put_line(v_num1 *(v_num2 + 30)); -- brackets first: 20 + 30 = 50, then 10 * 50 = 500
    dbms_output.put_line(v_num2 / v_num1); -- divide: 20 / 10 = 2
    dbms_output.put_line(v_num1 * * 2); -- power: 10 ** 2 = 100
END;