-- 1. VARRAY (Fixed size array - we set the max size at the start)
DECLARE
    TYPE name_list IS
        VARRAY(4) OF VARCHAR(40); -- max 4 names allowed
    v_names name_list; -- create the variable
BEGIN
    -- give the first 2 values
    v_names := name_list('Raju', 'Sham'); 
    dbms_output.put_line(v_names(1)); -- Raju
    dbms_output.put_line(v_names(2)); -- Sham
    
    -- dbms_output.put_line(v_names(3)); -- ERROR: index 3 doesn't exist yet
    
    v_names.extend; -- add one empty space
    v_names(3) := 'Baburao'; -- put value in space 3
    dbms_output.put_line(v_names(3)); -- Baburao
    
    dbms_output.put_line(v_names.count); -- total items currently (3)
    dbms_output.put_line(v_names.first); -- first index (1)
    dbms_output.put_line(v_names.last);  -- last index (3)
    dbms_output.put_line(v_names.limit); -- max size allowed (4)
    
    -- loop through all items
    FOR i IN v_names.first..v_names.count LOOP
        dbms_output.put_line(v_names(i));
    END LOOP;

    v_names.trim(); -- remove the last item (removes 'Baburao')
    
    -- loop again (now only 2 items)
    FOR i IN v_names.first..v_names.count LOOP
        dbms_output.put_line(v_names(i));
    END LOOP;
END;


-- 2. NESTED TABLE (No fixed size - can grow or shrink anytime)
DECLARE
    TYPE num_list IS
        TABLE OF NUMBER; -- no max size defined
    v_num num_list := num_list(10, 20, 30, 40, 50); -- 5 items
BEGIN
    dbms_output.put_line(v_num(1)); -- 10
    dbms_output.put_line(v_num(2)); -- 20
    
    v_num.extend; -- add one empty space
    v_num(6) := 60; -- put 60 in the new space
    dbms_output.put_line(v_num(6)); -- 60
    
    v_num.DELETE(2); -- delete the 2nd item (this creates a hole!)
    -- dbms_output.put_line(v_num(2)); -- ERROR: item 2 is deleted
    
    dbms_output.put_line(v_num.count); -- total items remaining (5)
    dbms_output.put_line(v_num.first); -- first index (1)
    dbms_output.put_line(v_num.last);  -- last index (6)

    /* ERROR: This loop will crash because index 2 is missing (hole) 
    FOR i IN v_num.first..v_num.last LOOP
        dbms_output.put_line('Number is ' || v_num(i));
    END LOOP; */ 

    -- Safe loop: check if the item EXISTS before printing
    FOR i IN v_num.first..v_num.last LOOP
        IF v_num.EXISTS(i) THEN -- only print if the space is not deleted
            dbms_output.put_line('Number is ' || v_num(i));
        END IF;
    END LOOP;
END;


-- 3. ASSOCIATIVE ARRAY (Index by String - like a dictionary or phone book)
DECLARE
    TYPE t_contect IS
        TABLE OF VARCHAR(50) INDEX BY VARCHAR(50); -- key is text (name), value is text (number)
    v_phone_book t_contect;
    v_temp_name  VARCHAR(50);
BEGIN
    -- Add contacts
    v_phone_book('Raju') := 12345;
    v_phone_book('Sham') := 23456;
    v_phone_book('Baburao') := 123007;
    v_phone_book('Anuradha') := 123036;
    
    dbms_output.put_line(v_phone_book('Sham')); -- 23456
    dbms_output.put_line(v_phone_book('Baburao')); -- 123007
    
    v_phone_book('Sham') := 23457; -- update existing contact
    dbms_output.put_line(v_phone_book('Sham')); -- prints new number 23457
    
    v_phone_book.DELETE('Sham'); -- delete contact
    -- dbms_output.put_line(v_phone_book('Sham')); -- ERROR: contact is deleted

    -- first and last are sorted ALPHABETICALLY (unlike arrays)
    dbms_output.put_line(v_phone_book.first); -- Anuradha
    dbms_output.put_line(v_phone_book.last);  -- Raju
    
    dbms_output.put_line(v_phone_book.next('Baburao')); -- next name after Baburao (Raju)
    dbms_output.put_line(v_phone_book.PRIOR('Baburao')); -- name before Baburao (Anuradha)

    -- Loop through the whole phone book alphabetically
    v_temp_name := v_phone_book.first; -- start at the very first name
    WHILE v_temp_name IS NOT NULL LOOP
        dbms_output.put_line(v_temp_name
                             || ' '
                             || v_phone_book(v_temp_name));
        v_temp_name := v_phone_book.next(v_temp_name); -- move to next name
    END LOOP;
END;