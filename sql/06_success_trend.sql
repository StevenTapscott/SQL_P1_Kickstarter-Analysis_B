SELECT 
    category_name,
    COUNT(*) AS total_projects,
    SUM(CASE WHEN state = 'successful' THEN 1 ELSE 0 END) AS successful_projects,
    100.0 * SUM(CASE WHEN state = 'successful' THEN 1 ELSE 0 END) / COUNT(*) AS success_rate_pct
FROM Kickstarter_Projects
GROUP BY category_name
ORDER BY success_rate_pct DESC;
