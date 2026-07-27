DECLARE
    -- Define a cursor to point to the data
    CURSOR emp_cur IS SELECT employee_id FROM employees;
    
    TYPE num_list IS TABLE OF NUMBER;
    emp_ids num_list;
BEGIN
    OPEN emp_cur;
    LOOP
        -- Fetch only 5000 rows into RAM at a time
        FETCH emp_cur BULK COLLECT INTO emp_ids LIMIT 5000;
        
        -- Exit when there is no data left
        EXIT WHEN emp_ids.COUNT = 0;
        
        -- Process the current 5000 rows instantly
        FORALL i IN 1..emp_ids.COUNT
            UPDATE employees 
            SET salary = salary * 1.1 
            WHERE employee_id = emp_ids(i);
            
    END LOOP;
    CLOSE emp_cur;
END;
