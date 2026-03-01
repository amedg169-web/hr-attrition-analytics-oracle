SELECT
    ROUND(AVG(termination_date - hire_date)/365,2) AS avg_tenure_years
FROM swa_employees e
JOIN swa_terminations t
ON e.employee_id = t.employee_id;