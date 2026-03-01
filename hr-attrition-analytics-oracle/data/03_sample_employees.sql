INSERT INTO swa_employees
(employee_id, full_name, email, hire_date, department_id, position_id, status, created_at)
SELECT
    LEVEL,
    'Employee_' || LEVEL,
    'emp' || LEVEL || '@company.com',
    DATE '2018-01-01' + TRUNC(DBMS_RANDOM.VALUE(0, 2500)),
    TRUNC(DBMS_RANDOM.VALUE(1,6)),
    TRUNC(DBMS_RANDOM.VALUE(1,6)),
    'ACTIVE',
    SYSDATE
FROM dual
CONNECT BY LEVEL <= 200;