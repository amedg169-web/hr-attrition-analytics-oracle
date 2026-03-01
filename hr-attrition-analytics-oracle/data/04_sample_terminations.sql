INSERT INTO swa_terminations
(termination_id, employee_id, termination_date, termination_reason, created_at)
SELECT
    LEVEL,
    LEVEL,
    DATE '2019-01-01' + TRUNC(DBMS_RANDOM.VALUE(0, 2000)),
    CASE 
        WHEN MOD(LEVEL,3)=0 THEN 'Resignation'
        WHEN MOD(LEVEL,3)=1 THEN 'Better Opportunity'
        ELSE 'Personal Reasons'
    END,
    SYSDATE
FROM dual
CONNECT BY LEVEL <= 40;