SELECT
    termination_reason,
    COUNT(*) AS total_exits
FROM swa_terminations
GROUP BY termination_reason
ORDER BY total_exits DESC;