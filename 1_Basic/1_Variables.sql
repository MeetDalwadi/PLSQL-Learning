declare
   v_name    varchar(50) := 'Paul';
   v_salary  number(
      10,
      2
   );
   e_id      employees.employee_id%type; -- Anchored Declaration
   c_company constant varchar2(50) := 'ABC.com'; -- Constant Declaration
begin
   v_salary := 60000.123;
   dbms_output.put_line(v_name);
    -- e_id := 'TEST'; //error
   v_name := 'Paula';
    -- c_company := 'XYZ.com'; //error
    -- Printing details of paul
   dbms_output.put_line('Salary of '
                        || v_name
                        || ' is ' || v_salary);
   dbms_output.put_line('Anual Salary of '
                        || v_name
                        || ' is ' || v_salary * 12);
   dbms_output.put_line('50% of Salary of '
                        || v_name
                        || ' is ' || v_salary * 0.5);

end;