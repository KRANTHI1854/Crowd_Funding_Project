-- Total Projects by State
SELECT state, COUNT(*) AS total_projects
FROM crowdfunding_project
GROUP BY state;


-- Total Projects by locations
SELECT location_id, COUNT(*) AS total_projects
FROM crowdfunding_project
GROUP BY location_id;

-- Total Projects by Category
SELECT p.name, COUNT(*) AS total_projects
FROM crowdfunding_project p
JOIN category_done c ON p.category_id = c.ï»¿id
GROUP BY p.name
order by total_projects DESC;


-- Projects by Year/Month
SELECT YEAR(created_date) AS Year,
       MONTHNAME(created_date) AS Month,
       COUNT(*) AS TotalProjects
FROM crowdfunding_project
GROUP BY Year, Month;



-- Successful Projects: Total Raised
SELECT SUM(goal_usd) AS TotalRaisedUSD
FROM crowdfunding_project
WHERE state = 'successful';

-- Successful Projects: Total Backers
SELECT SUM(backers_count) AS TotalBackers
FROM crowdfunding_project
WHERE state = 'successful';

-- Successful Projects: Avg Days
SELECT AVG(DATEDIFF(successful_date, launched_date)) AS AvgDays
FROM crowdfunding_project
WHERE state = 'successful';

-- Top Successful Projects by Backers
SELECT name, backers_count
FROM crowdfunding_project
WHERE state = 'successful'
order by backers_count DESC
limit 10;


-- Top Successful Projects by Amount Raised
SELECT name, usd_pledged
FROM crowdfunding_project
WHERE state = 'successful'
order by usd_pledged DESC
LIMIT 10;

-- Success Rate Overall
SELECT 
    (SUM(CASE WHEN state = 'successful' THEN 1 ELSE 0 END) * 100.0 / COUNT(*)) AS SuccessRate
FROM crowdfunding_project;


-- Success Rate by Category
SELECT c.name,
       (SUM(CASE WHEN p.state = 'successful' THEN 1 ELSE 0 END) * 100.0 / COUNT(*)) AS SuccessRate
FROM crowdfunding_project p
JOIN category_done c ON p.category_id = c.ï»¿id
GROUP BY c.name;


--   Percentage of Successful Projects by Year , Month etc..
SELECT 
    YEAR(created_date) AS project_year,
    ROUND(100.0 * SUM(CASE WHEN state = 'successful' THEN 1 ELSE 0 END) / COUNT(*),2) AS success_percentage
FROM crowdfunding_project
GROUP BY YEAR(created_date)
ORDER BY project_year;





SELECT 
    CASE 
        WHEN goal < 1000 THEN '< 1K'
        WHEN goal BETWEEN 1000 AND 4999 THEN '1K - 5K'
        WHEN goal BETWEEN 5000 AND 9999 THEN '5K - 10K'
        WHEN goal BETWEEN 10000 AND 49999 THEN '10K - 50K'
        ELSE '50K+'
    END AS goal_range,
    
    ROUND(100.0 * SUM(CASE WHEN state = 'successful' THEN 1 ELSE 0 END) / COUNT(*),2) AS success_percentage
FROM crowdfunding_project
GROUP BY goal_range
ORDER BY MIN(goal);

-- Total Number of Projects based on outcome
SELECT 
    state AS project_outcome,
    COUNT(*) AS total_projects
FROM crowdfunding_project
GROUP BY state
ORDER BY total_projects DESC;

