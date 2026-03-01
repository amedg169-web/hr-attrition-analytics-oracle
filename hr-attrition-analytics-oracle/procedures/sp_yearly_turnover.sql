CREATE OR REPLACE PROCEDURE sp_yearly_turnover(p_year NUMBER)
IS
BEGIN
    FOR rec IN (
        SELECT 
            COUNT(*) * 100 /
            (SELECT COUNT(*) 
             FROM swa_employees 
             WHERE hire_date <= TO_DATE(p_year || '-12-31','YYYY-MM-DD')
            ) AS turnover_rate
        FROM swa_terminations
        WHERE EXTRACT(YEAR FROM termination_date) = p_year
    )
    LOOP
        DBMS_OUTPUT.PUT_LINE('Turnover Rate: ' || rec.turnover_rate || '%');
    END LOOP;
END;
/



