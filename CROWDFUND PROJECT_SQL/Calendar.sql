ALTER TABLE crowdfunding_project
  ADD COLUMN goal_usd DECIMAL(15,2);


UPDATE crowdfunding_project
SET goal_usd = goal * static_usd_rate
WHERE goal IS NOT NULL AND static_usd_rate IS NOT NULL;

select * from crowdfunding_project;




CREATE TABLE calendar (
  created_date DATE PRIMARY KEY,
  year_no INT,
  month_no INT,
  month_name VARCHAR(20),
  quarters VARCHAR(3),
  year_months VARCHAR(10),
  weekday_no INT,
  weekday_name VARCHAR(20),
  financial_month INT,
  financial_month_label VARCHAR(6),
  financial_quarter_label VARCHAR(8)
);


select * from calendar;

SET @min_date := (SELECT MIN(created_date) FROM crowdfunding_project);
SET @max_date := (SELECT MAX(created_date) FROM crowdfunding_project);

SET SESSION cte_max_recursion_depth = 10000;

-- fallback if null
SET @min_date = COALESCE(@min_date, DATE_SUB(CURDATE(), INTERVAL 5 YEAR));
SET @max_date = COALESCE(@max_date, CURDATE());

-- recursive CTE to fill dates
-- This script is for MySQL versions 8.0 and newer
INSERT INTO calendar 
    (created_date, year_no, month_no, month_name, quarters, year_months, weekday_no, weekday_name, financial_month, financial_month_label, financial_quarter_label)
WITH RECURSIVE seq AS (
    SELECT @min_date AS d
    UNION ALL
    SELECT DATE_ADD(d, INTERVAL 1 DAY) FROM seq WHERE d < @max_date
)
SELECT
    d,
    YEAR(d),
    MONTH(d),
    DATE_FORMAT(d, '%M'),
    CONCAT('Q', QUARTER(d)),
    DATE_FORMAT(d, '%Y-%b'),
    DAYOFWEEK(d),
    DATE_FORMAT(d, '%W'),
    CASE WHEN MONTH(d) >= 4 THEN MONTH(d) - 3 ELSE MONTH(d) + 9 END,
    CONCAT('FM', CASE WHEN MONTH(d) >= 4 THEN MONTH(d) - 3 ELSE MONTH(d) + 9 END),
    CONCAT('FQ-', CEILING(((CASE WHEN MONTH(d) >= 4 THEN MONTH(d) - 3 ELSE MONTH(d) + 9 END) / 3)))
FROM seq;


select * from calendar;