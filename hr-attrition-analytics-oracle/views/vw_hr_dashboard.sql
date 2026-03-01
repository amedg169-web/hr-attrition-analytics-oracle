CREATE OR REPLACE VIEW vw_hr_dashboard AS
SELECT 
    d.department_name,
    COUNT(DISTINCT t.employee_id) AS total_exits,
    COUNT(DISTINCT e.employee_id) AS total_employees,
    ROUND(
        COUNT(DISTINCT t.employee_id) * 100 /
        COUNT(DISTINCT e.employee_id)
    ,2) AS turnover_rate
FROM swa_departments d
LEFT JOIN swa_employees e
ON d.department_id = e.department_id
LEFT JOIN swa_terminations t
ON e.employee_id = t.employee_id
GROUP BY d.department_name;



