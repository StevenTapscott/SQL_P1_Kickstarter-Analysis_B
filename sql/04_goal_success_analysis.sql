SELECT 
    CASE 
        WHEN goal < 1000 THEN '< 1k'
        WHEN goal BETWEEN 1000 AND 9999 THEN '1k–9.9k'
        WHEN goal BETWEEN 10000 AND 49999 THEN '10k–49.9k'
        ELSE '50k+'
    END AS goal_band,
    COUNT(*) AS total_projects,
    SUM(CASE WHEN state = 'successful' THEN 1 ELSE 0 END) AS successful_projects,
    100.0 * SUM(CASE WHEN state = 'successful' THEN 1 ELSE 0 END) / COUNT(*) AS success_rate_pct
FROM Kickstarter_Projects
GROUP BY 
    CASE 
        WHEN goal < 1000 THEN '< 1k'
        WHEN goal BETWEEN 1000 AND 9999 THEN '1k–9.9k'
        WHEN goal BETWEEN 10000 AND 49999 THEN '10k–49.9k'
        ELSE '50k+'
    END
ORDER BY goal_band;
