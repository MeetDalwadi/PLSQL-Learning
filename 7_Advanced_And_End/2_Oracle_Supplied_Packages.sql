-- Oracle gives us many built-in packages (we don't have to write them!)
-- dbms_random is one of them. It generates random numbers.

BEGIN
    -- Generates a random decimal number between 1 and 100
    dbms_output.put_line(dbms_random.value(1, 100)); 
END;

-- REFERENCE FOR ALL ORACLE SUPPLIED PACKAGES:
-- https://docs.oracle.com/en/database/oracle/oracle-database/26/arpls/