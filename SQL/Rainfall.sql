CREATE DATABASE rainfall_project;
USE rainfall_project;
USE rainfall_project;

CREATE TABLE rainfalls_data (
    SUBDIVISION VARCHAR(100),
    YEAR INT,
    JAN FLOAT,
    FEB FLOAT,
    MAR FLOAT,
    APR FLOAT,
    MAY FLOAT,
    JUN FLOAT,
    JUL FLOAT,
    AUG FLOAT,
    SEP FLOAT,
    OCT FLOAT,
    NOV FLOAT,
    `DEC` FLOAT,
    ANNUAL FLOAT,
    JF FLOAT,
    MAM FLOAT,
    JJAS FLOAT,
    OND FLOAT
);
Describe rainfalls_data;

Select * from rainfalls_data;

SELECT COUNT(*) FROM rainfalls_data;

SELECT * FROM rainfalls_data LIMIT 10;

SELECT COUNT(*) AS Total_Records
FROM rainfalls_data;

SELECT ROUND(AVG(ANNUAL), 1) AS Average_Annual_Rainfall
FROM rainfalls_data;

SELECT SUBDIVISION, YEAR, ANNUAL
FROM rainfalls_data
ORDER BY ANNUAL DESC
LIMIT 10;

SELECT SUBDIVISION, YEAR, ANNUAL
FROM rainfalls_data
WHERE ANNUAL IS NOT NULL
ORDER BY ANNUAL ASC
LIMIT 10;

SELECT
    SUBDIVISION,
    ROUND(AVG(ANNUAL), 2) AS Average_Rainfall
FROM rainfalls_data
GROUP BY SUBDIVISION
ORDER BY Average_Rainfall DESC;

SELECT
    YEAR,
    ROUND(AVG(ANNUAL), 2) AS Average_Rainfall
FROM rainfalls_data
GROUP BY YEAR
ORDER BY YEAR;

SELECT
    ROUND(AVG(JAN), 2) AS Avg_Jan,
    ROUND(AVG(FEB), 2) AS Avg_Feb,
    ROUND(AVG(MAR), 2) AS Avg_Mar,
    ROUND(AVG(APR), 2) AS Avg_Apr,
    ROUND(AVG(MAY), 2) AS Avg_May,
    ROUND(AVG(JUN), 2) AS Avg_Jun,
    ROUND(AVG(JUL), 2) AS Avg_Jul,
    ROUND(AVG(AUG), 2) AS Avg_Aug,
    ROUND(AVG(SEP), 2) AS Avg_Sep,
    ROUND(AVG(OCT), 2) AS Avg_Oct,
    ROUND(AVG(NOV), 2) AS Avg_Nov,
    ROUND(AVG(`DEC`), 2) AS Avg_Dec
FROM rainfalls_data;

SELECT
    'JAN' AS Month_Name,
    ROUND(AVG(JAN), 2) AS Average_Rainfall
FROM rainfalls_data

UNION ALL

SELECT 'FEB', ROUND(AVG(FEB), 2) FROM rainfalls_data
UNION ALL
SELECT 'MAR', ROUND(AVG(MAR), 2) FROM rainfalls_data
UNION ALL
SELECT 'APR', ROUND(AVG(APR), 2) FROM rainfalls_data
UNION ALL
SELECT 'MAY', ROUND(AVG(MAY), 2) FROM rainfalls_data
UNION ALL
SELECT 'JUN', ROUND(AVG(JUN), 2) FROM rainfalls_data
UNION ALL
SELECT 'JUL', ROUND(AVG(JUL), 2) FROM rainfalls_data
UNION ALL
SELECT 'AUG', ROUND(AVG(AUG), 2) FROM rainfalls_data
UNION ALL
SELECT 'SEP', ROUND(AVG(SEP), 2) FROM rainfalls_data
UNION ALL
SELECT 'OCT', ROUND(AVG(OCT), 2) FROM rainfalls_data
UNION ALL
SELECT 'NOV', ROUND(AVG(NOV), 2) FROM rainfalls_data
UNION ALL
SELECT 'DEC', ROUND(AVG(`DEC`), 2) FROM rainfalls_data

ORDER BY Average_Rainfall DESC;

SELECT
    YEAR,
    ROUND(MAX(ANNUAL), 2) AS Highest_Rainfall
FROM rainfalls_data
GROUP BY YEAR
ORDER BY Highest_Rainfall DESC
LIMIT 10;

SELECT
    SUBDIVISION,
    ROUND(MAX(ANNUAL), 2) AS Maximum_Rainfall
FROM rainfalls_data
GROUP BY SUBDIVISION
ORDER BY Maximum_Rainfall DESC;

SELECT
    SUBDIVISION,
    YEAR,
    ANNUAL
FROM rainfalls_data
WHERE ANNUAL > (
    SELECT AVG(ANNUAL)
    FROM rainfalls_data
)
ORDER BY ANNUAL DESC;

SELECT
    ROUND(AVG(JF), 2) AS Winter_Avg,
    ROUND(AVG(MAM), 2) AS Summer_Avg,
    ROUND(AVG(JJAS), 2) AS Monsoon_Avg,
    ROUND(AVG(OND), 2) AS Post_Monsoon_Avg
FROM rainfalls_data;

SELECT
    SUBDIVISION,
    YEAR,
    ANNUAL,
    CASE
        WHEN ANNUAL < 500 THEN 'Low Rainfall'
        WHEN ANNUAL < 1000 THEN 'Moderate Rainfall'
        WHEN ANNUAL < 2000 THEN 'High Rainfall'
        ELSE 'Very High Rainfall'
    END AS Rainfall_Category
FROM rainfalls_data
LIMIT 20;

SELECT
    SUBDIVISION,
    YEAR,
    ANNUAL,
    IF(ANNUAL >= 1000, 'Above 1000', 'Below 1000') AS Rainfall_Status
FROM rainfalls_data
LIMIT 20;

SELECT
    SUBDIVISION,
    YEAR,
    ROUND(ANNUAL, 2) AS Annual_Rainfall
FROM rainfalls_data
LIMIT 20;

SELECT
    SUBDIVISION,
    YEAR,
    COALESCE(ANNUAL, 0) AS Annual_Rainfall
FROM rainfalls_data
LIMIT 20;


SELECT
    CASE
        WHEN ANNUAL < 500 THEN 'Low'
        WHEN ANNUAL < 1000 THEN 'Moderate'
        WHEN ANNUAL < 2000 THEN 'High'
        ELSE 'Very High'
    END AS Rainfall_Category,
    COUNT(*) AS Total_Records
FROM rainfalls_data
WHERE ANNUAL IS NOT NULL
GROUP BY Rainfall_Category
ORDER BY Total_Records DESC;


SELECT
    SUBDIVISION,
    MAX(ANNUAL) AS Maximum_Rainfall,
    MIN(ANNUAL) AS Minimum_Rainfall,
    ROUND(MAX(ANNUAL) - MIN(ANNUAL), 2) AS Rainfall_Difference
FROM rainfalls_data
WHERE ANNUAL IS NOT NULL
GROUP BY SUBDIVISION
ORDER BY Rainfall_Difference DESC;

WITH Rainfall_Trend AS (
    SELECT
        SUBDIVISION,
        YEAR,
        ANNUAL,
        LAG(ANNUAL) OVER (
            PARTITION BY SUBDIVISION
            ORDER BY YEAR
        ) AS Previous_Year_Rainfall
    FROM rainfalls_data
)
SELECT
    SUBDIVISION,
    YEAR,
    ANNUAL,
    Previous_Year_Rainfall,
    ROUND(
        ANNUAL - Previous_Year_Rainfall, 2
    ) AS Rainfall_Change
FROM Rainfall_Trend
ORDER BY SUBDIVISION, YEAR;

SELECT
    SUBDIVISION,
    YEAR,
    ANNUAL,
    RANK() OVER (
        PARTITION BY SUBDIVISION
        ORDER BY ANNUAL DESC
    ) AS Rainfall_Rank
FROM rainfalls_data;

WITH Rainfall_Trend AS (
    SELECT
        SUBDIVISION,
        YEAR,
        ANNUAL,
        LAG(ANNUAL) OVER (
            PARTITION BY SUBDIVISION
            ORDER BY YEAR
        ) AS Previous_Rainfall
    FROM rainfalls_data
)
SELECT
    SUBDIVISION,
    YEAR,
    ANNUAL,
    ROUND(
        (ANNUAL - Previous_Rainfall)
        / NULLIF(Previous_Rainfall, 0) * 100,
        2
    ) AS Change_Percentage
FROM Rainfall_Trend;

SELECT
    SUBDIVISION,
    ROUND(AVG(ANNUAL), 2) AS Average_Rainfall
FROM rainfalls_data
GROUP BY SUBDIVISION
HAVING AVG(ANNUAL) > 2000
ORDER BY Average_Rainfall DESC;

WITH Rainfall_Trend AS (
    SELECT
        SUBDIVISION,
        YEAR,
        ANNUAL,
        LAG(ANNUAL) OVER (
            PARTITION BY SUBDIVISION
            ORDER BY YEAR
        ) AS Previous_Rainfall
    FROM rainfalls_data
)
SELECT
    SUBDIVISION,
    YEAR,
    ANNUAL,
    Previous_Rainfall,
    CASE
        WHEN Previous_Rainfall IS NULL THEN 'No Previous Data'
        WHEN ANNUAL > Previous_Rainfall THEN 'Increased'
        WHEN ANNUAL < Previous_Rainfall THEN 'Decreased'
        ELSE 'No Change'
    END AS Rainfall_Status
FROM Rainfall_Trend;



USE rainfall_project;

SELECT *
FROM rainfalls_data
WHERE ANNUAL < (
    SELECT AVG(ANNUAL)
    FROM rainfalls_data
);


SELECT
    SUBDIVISION,
    AVG(ANNUAL) AS Average_Rainfall
FROM rainfalls_data
GROUP BY SUBDIVISION
HAVING AVG(ANNUAL) = (
    SELECT MAX(Average_Rainfall)
    FROM (
        SELECT AVG(ANNUAL) AS Average_Rainfall
        FROM rainfalls_data
        GROUP BY SUBDIVISION
    ) AS Temp
);

SELECT
    SUBDIVISION,
    YEAR,
    ANNUAL
FROM rainfalls_data r1
WHERE ANNUAL > (
    SELECT AVG(r2.ANNUAL)
    FROM rainfalls_data r2
    WHERE r2.YEAR = r1.YEAR
);


SELECT
    SUBDIVISION,
    ROUND(STDDEV(ANNUAL), 2) AS Rainfall_Deviation
FROM rainfalls_data
GROUP BY SUBDIVISION
ORDER BY Rainfall_Deviation DESC;

SELECT
    SUBDIVISION,
    ROUND(VARIANCE(ANNUAL), 2) AS Rainfall_Variance
FROM rainfalls_data
GROUP BY SUBDIVISION
ORDER BY Rainfall_Variance DESC;

SELECT
    SUBDIVISION,
    YEAR,
    ANNUAL
FROM rainfalls_data
WHERE ANNUAL BETWEEN 1000 AND 2000
ORDER BY ANNUAL DESC;

SELECT DISTINCT SUBDIVISION
FROM rainfalls_data;

SELECT
    SUBDIVISION,
    YEAR,
    ANNUAL,
    ROUND(
        AVG(ANNUAL) OVER (
            PARTITION BY SUBDIVISION
        ), 2
    ) AS Subdivision_Average
FROM rainfalls_data;

SELECT
    SUBDIVISION,
    YEAR,
    ANNUAL,
    NTILE(4) OVER (
        ORDER BY ANNUAL
    ) AS Rainfall_Quartile
FROM rainfalls_data;

CREATE TABLE subdivision_info (
    SUBDIVISION VARCHAR(100),
    REGION VARCHAR(100)
);


INSERT INTO subdivision_info
(SUBDIVISION, REGION)
VALUES
('Tamil Nadu', 'South'),
('Kerala', 'South'),
('Punjab', 'North'),
('Assam', 'North East'),
('West Bengal', 'East');

SELECT
    r.SUBDIVISION,
    r.YEAR,
    r.ANNUAL,
    s.REGION
FROM rainfalls_data r
INNER JOIN subdivision_info s
ON r.SUBDIVISION = s.SUBDIVISION;

SELECT
    r.SUBDIVISION,
    r.YEAR,
    r.ANNUAL,
    s.REGION
FROM rainfalls_data r
LEFT JOIN subdivision_info s
ON r.SUBDIVISION = s.SUBDIVISION;

SELECT
    r.SUBDIVISION,
    r.YEAR,
    r.ANNUAL,
    s.REGION
FROM rainfalls_data r
RIGHT JOIN subdivision_info s
ON r.SUBDIVISION = s.SUBDIVISION;

SELECT
    r.SUBDIVISION,
    s.REGION
FROM rainfalls_data r
CROSS JOIN subdivision_info s;

SELECT
    r.SUBDIVISION,
    r.YEAR,
    s.REGION
FROM rainfalls_data r
LEFT JOIN subdivision_info s
ON r.SUBDIVISION = s.SUBDIVISION

UNION

SELECT
    r.SUBDIVISION,
    r.YEAR,
    s.REGION
FROM rainfalls_data r
RIGHT JOIN subdivision_info s
ON r.SUBDIVISION = s.SUBDIVISION;

use rainfall_project;

SELECT
    SUBDIVISION,
    YEAR,
    ANNUAL,
    ROW_NUMBER() OVER (
        PARTITION BY SUBDIVISION
        ORDER BY YEAR
    ) AS Row_Num
FROM rainfalls_data;

Select
Subdivision,
Year,
Annual,
Rank() over(
Partition by Subdivision
Order by Annual DESC
) AS Rainfall_Rank
from rainfalls_data;

SELECT
    SUBDIVISION,
    YEAR,
    ANNUAL,
    DENSE_RANK() OVER (
        PARTITION BY SUBDIVISION
        ORDER BY ANNUAL DESC
    ) AS Dense_Rank_No
FROM rainfalls_data;

SELECT
    SUBDIVISION,
    YEAR,
    ANNUAL,
    LAG(ANNUAL) OVER (
        PARTITION BY SUBDIVISION
        ORDER BY YEAR
    ) AS Previous_Rainfall
FROM rainfalls_data;

SELECT
    SUBDIVISION,
    YEAR,
    ANNUAL,
    LEAD(ANNUAL) OVER (
        PARTITION BY SUBDIVISION
        ORDER BY YEAR
    ) AS Next_Rainfall
FROM rainfalls_data;

SELECT
    SUBDIVISION,
    YEAR,
    ANNUAL,
    FIRST_VALUE(ANNUAL) OVER (
        PARTITION BY SUBDIVISION
        ORDER BY YEAR
    ) AS First_Year_Rainfall
FROM rainfalls_data;


SELECT
    SUBDIVISION,
    YEAR,
    ANNUAL,
    LAST_VALUE(ANNUAL) OVER (
        PARTITION BY SUBDIVISION
        ORDER BY YEAR
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND UNBOUNDED FOLLOWING
    ) AS Last_Year_Rainfall
FROM rainfalls_data;

SELECT
    SUBDIVISION,
    YEAR,
    ANNUAL,
    SUM(ANNUAL) OVER (
        PARTITION BY SUBDIVISION
        ORDER BY YEAR
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND CURRENT ROW
    ) AS Cumulative_Rainfall
FROM rainfalls_data;

SELECT
    SUBDIVISION,
    YEAR,
    ANNUAL,
    ROUND(
        AVG(ANNUAL) OVER (
            PARTITION BY SUBDIVISION
        ), 2
    ) AS Average_Rainfall
FROM rainfalls_data;

SELECT
    SUBDIVISION,
    YEAR,
    ANNUAL,
    MIN(ANNUAL) OVER (
        PARTITION BY SUBDIVISION
    ) AS Minimum_Rainfall
FROM rainfalls_data;

SELECT
    SUBDIVISION,
    YEAR,
    ANNUAL,
    MAX(ANNUAL) OVER (
        PARTITION BY SUBDIVISION
    ) AS Maximum_Rainfall
FROM rainfalls_data;

WITH Rainfall_Analysis AS (
    SELECT
        SUBDIVISION,
        YEAR,
        ANNUAL,
        LAG(ANNUAL) OVER (
            PARTITION BY SUBDIVISION
            ORDER BY YEAR
        ) AS Previous_Rainfall
    FROM rainfalls_data
)
SELECT
    SUBDIVISION,
    YEAR,
    ANNUAL,
    Previous_Rainfall,
    ROUND(
        (ANNUAL - Previous_Rainfall)
        / NULLIF(Previous_Rainfall, 0) * 100,
        2
    ) AS Change_Percentage
FROM Rainfall_Analysis;

SELECT *
FROM rainfalls_data
WHERE ANNUAL > (
    SELECT AVG(ANNUAL)
    FROM rainfalls_data
);

SELECT *
FROM rainfalls_data
WHERE ANNUAL = (
    SELECT MAX(ANNUAL)
    FROM rainfalls_data
);

SELECT *
FROM rainfalls_data
WHERE ANNUAL = (
    SELECT MIN(ANNUAL)
    FROM rainfalls_data
);

SELECT
    SUBDIVISION,
    AVG(ANNUAL) AS Average_Rainfall
FROM rainfalls_data
GROUP BY SUBDIVISION
HAVING AVG(ANNUAL) > (
    SELECT AVG(ANNUAL)
    FROM rainfalls_data
);

USE rainfall_project;

WITH Rainfall_CTE AS (
    SELECT
        SUBDIVISION,
        AVG(ANNUAL) AS Average_Rainfall
    FROM rainfalls_data
    GROUP BY SUBDIVISION
)
SELECT *
FROM Rainfall_CTE
ORDER BY Average_Rainfall DESC;

WITH Rainfall_CTE AS (
    SELECT
        SUBDIVISION,
        AVG(ANNUAL) AS Average_Rainfall
    FROM rainfalls_data
    GROUP BY SUBDIVISION
)
SELECT *
FROM Rainfall_CTE
ORDER BY Average_Rainfall DESC
LIMIT 10;

WITH Rainfall_CTE AS (
    SELECT
        SUBDIVISION,
        AVG(ANNUAL) AS Average_Rainfall
    FROM rainfalls_data
    GROUP BY SUBDIVISION
)
SELECT *
FROM Rainfall_CTE
ORDER BY Average_Rainfall DESC
LIMIT 10;

WITH Yearly_Rainfall AS (
    SELECT
        YEAR,
        AVG(ANNUAL) AS Average_Rainfall
    FROM rainfalls_data
    GROUP BY YEAR
)
SELECT *
FROM Yearly_Rainfall
ORDER BY YEAR;

WITH Rainfall_Category AS (
    SELECT
        SUBDIVISION,
        YEAR,
        ANNUAL,
        CASE
            WHEN ANNUAL < 500 THEN 'Low'
            WHEN ANNUAL < 1000 THEN 'Moderate'
            WHEN ANNUAL < 2000 THEN 'High'
            ELSE 'Very High'
        END AS Category
    FROM rainfalls_data
)
SELECT
    Category,
    COUNT(*) AS Total_Records
FROM Rainfall_Category
GROUP BY Category;

