SELECT 
    SUM(CASE WHEN name IS NULL THEN 1 ELSE 0 END) AS missing_name,
    SUM(CASE WHEN state IS NULL THEN 1 ELSE 0 END) AS missing_state,
    SUM(CASE WHEN pledged IS NULL THEN 1 ELSE 0 END) AS missing_pledged,
    SUM(CASE WHEN backers_count IS NULL THEN 1 ELSE 0 END) AS missing_backers
FROM Kickstarter_Projects;
