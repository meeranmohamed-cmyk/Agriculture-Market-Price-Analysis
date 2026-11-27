Create Database CropDB;
Use CropDB;
CREATE TABLE crop_data (
    State VARCHAR(100),
    District VARCHAR(100),
    Crop VARCHAR(100),
    Crop_Year INT,
    Season VARCHAR(50),
    Area DOUBLE,
    Production DOUBLE,
    Yield DOUBLE
);

select * from crop_data;
Describe crop_data;

Select COUNT(*) from crop_data;

Select * from crop_data
limit 100;

SELECT State, District, Crop
FROM crop_data
LIMIT 100;

Select Count(*) AS Total_Records
from crop_data;

Select Distinct State from crop_data;

Select 
State,
District,
Crop,
Crop_year
from crop_data
where Crop_year >= 2015;

Select 
State , 
SUM(Production) AS Total_Production
from crop_data
group by State;

SELECT
    Crop,
    AVG(Yield) AS Avg_Yield
FROM crop_data
GROUP BY Crop;

SELECT
    Crop,
    SUM(production) AS Total_Production
FROM crop_data
GROUP BY Crop
ORDER BY Total_Production DESC
LIMIT 10;

Select MAX(Production) AS Maximum_Value
from crop_data;

Select 
Season,
Count(*) AS Total_Records
from crop_data
group by Season;

SELECT
    State,
    SUM(Production) AS Total_Production
FROM crop_data
GROUP BY State
HAVING Total_Production > 10000000;

SELECT
    State,
    SUM(Production) AS Total_Production
FROM crop_data
GROUP BY State
ORDER BY Total_Production DESC;

Select
Crop_Year,
SUM(Area) AS Total_Area,
SUM(Production) AS Total_Production
from crop_data
Group by Crop_Year;

Select
State,
AVG(Yield) AS Average_Yield
from crop_data
Group by State
Order by Average_Yield DESC
Limit 10;

SELECT
    COUNT(DISTINCT State) AS Unique_States,
    COUNT(DISTINCT Crop) AS Unique_Crops
FROM crop_data; 

Use CropDB;

Select
State,
MIN(Production) AS Minimum_Production
from crop_data
Group by State;

Select
Crop,
ROUND(AVG(Yield),2) AS Average_Yield
from crop_data
Group by Crop;

Select 
Crop,
Production,
CASE
WHEN Production >= 10000 THEN 'High'
WHEN Production >= 5000 THEN 'Medium'
Else 'Low'
END AS Production_Category
from crop_data;

Select * from crop_data
where crop LIKE "%D";

Select * from crop_data
WHERE State IN('TamilNadu','Andhra Pradesh','Delhi');

Select * from crop_data
WHERE Crop_Year BETWEEN 1990 and 2010;

SELECT State
FROM crop_data
WHERE Crop_Year = 2015

UNION

SELECT State
FROM crop_data
WHERE Crop_Year = 2020;

SELECT *
FROM crop_data
WHERE Yield > (
    SELECT AVG(Yield)
    FROM crop_data
);

SELECT
    State,
    Crop,
    Production,
    ROW_NUMBER() OVER(
        PARTITION BY State
        ORDER BY Production DESC
    ) AS Row_Num
FROM crop_data;

SELECT
    Crop,
    Production,
    RANK() OVER(
        ORDER BY Production DESC
    ) AS Crop_Rank
FROM crop_data;

SELECT
    Crop,
    Production,
    DENSE_RANK() OVER(
        ORDER BY Production DESC
    ) AS 'Dense_Rank'
FROM crop_data;

SELECT
    Crop,
    Crop_Year,
    Production,
    LAG(Production) OVER(
        PARTITION BY Crop
        ORDER BY Crop_Year
    ) AS Previous_Production
FROM crop_data;

Select
Crop,
Crop_Year,
Production,
LEAD (Production) OVER(
Partition by crop
Order By Crop_Year
) AS NEXT_Production
from crop_data;

Select
State,
Crop,
Production,
SUM(Production) OVER(
Partition by State
) AS State_Total_Production
from crop_data; 

Select
Crop,
Production,
AVG(Production) OVER() AS Overall_Average
from crop_data;

Select
Crop,
Production,
MAX(Production) OVER() AS Overall_Maximum
From crop_data; 


START TRANSACTION;

UPDATE crop_data
SET Production = 50000
WHERE Crop = 'Rice';

COMMIT;

START TRANSACTION;

UPDATE crop_data
SET Production = 50000
WHERE Crop = 'Rice';

ROLLBACK;

START TRANSACTION;

UPDATE crop_data
SET Production = 50000
WHERE Crop = 'Rice';

SAVEPOINT point1;

UPDATE crop_data
SET Production = 60000
WHERE Crop = 'Wheat';

ROLLBACK TO point1;

COMMIT;

