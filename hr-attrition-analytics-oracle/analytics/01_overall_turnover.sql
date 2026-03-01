SSELECT 
    COUNT(DISTINCT t.employee_id) AS total_exits,
    COUNT(DISTINCT e.employee_id) AS total_employees,
    ROUND(
        COUNT(DISTINCT t.employee_id) * 100 /
        NULLIF(COUNT(DISTINCT e.employee_id),0)
    ,2) AS turnover_rate
FROM swa_employees e
LEFT JOIN swa_terminations t
ON e.employee_id = t.employee_id;