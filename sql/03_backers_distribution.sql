SELECT 
    category_name,
    AVG(backers_count) AS avg_backers
FROM Kickstarter_Projects
GROUP BY category_name
ORDER BY avg_backers DESC;

