SELECT 
    category_name,
    SUM(pledged) AS total_pledged
FROM Kickstarter_Projects
GROUP BY category_name
ORDER BY total_pledged DESC;
