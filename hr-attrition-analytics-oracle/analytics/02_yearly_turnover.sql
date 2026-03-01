SELECT
    EXTRACT(YEAR FROM termination_date) AS year,
    COUNT(*) AS total_exits
FROM swa_terminations
GROUP BY EXTRACT(YEAR FROM termination_date)
ORDER BY year;