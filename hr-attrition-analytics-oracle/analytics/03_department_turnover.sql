SELECT 
    d.department_name,
    COUNT(DISTINCT t.employee_id) AS total_exits,
    COUNT(DISTINCT e.employee_id) AS total_employees,
    ROUND(
        COUNT(DISTINCT t.employee_id) * 100 /
        NULLIF(COUNT(DISTINCT e.employee_id),0)
    ,2) AS turnover_rate
FROM swa_departments d
LEFT JOIN swa_employees e
ON d.department_id = e.department_id
LEFT JOIN swa_terminations t
ON e.employee_id = t.employee_id
GROUP BY d.department_name
ORDER BY turnover_rate DESC;