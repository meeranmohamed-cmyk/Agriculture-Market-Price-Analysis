create database marketDB;
use marketDB;

CREATE TABLE markets (
    State VARCHAR(100),
    District VARCHAR(100),
    Market VARCHAR(150),
    Commodity VARCHAR(100),
    Variety VARCHAR(100),
    Grade VARCHAR(50),
    Arrival_Date DATE,
    Min_Price DECIMAL(10,2),
    Max_Price DECIMAL(10,2),
    Modal_Price DECIMAL(10,2)
);

use marketDB;

select * from markets;
show tables;

CREATE DATABASE IF NOT EXISTS Agriculture_Project;
USE Agriculture_Project;

CREATE TABLE IF NOT EXISTS mandi_market_prices_new (
    State VARCHAR(100),
    District VARCHAR(100),
    Market VARCHAR(150),
    Commodity VARCHAR(100),
    Variety VARCHAR(100),
    Grade VARCHAR(50),
    Arrival_Date DATE,
    Min_Price DECIMAL(10,2),
    Max_Price DECIMAL(10,2),
    Modal_Price DECIMAL(10,2)
);

select * from mandi_market_prices_new;

SELECT COUNT(*) AS Total_Records
FROM mandi_market_prices_new;

Select * from  mandi_market_prices_new
limit 15;

DESCRIBE mandi_market_prices_new;

SELECT DISTINCT State
FROM mandi_market_prices_new;

SELECT DISTINCT Commodity
FROM mandi_market_prices_new;

SELECT State, COUNT(*) AS Total_Markets
FROM mandi_market_prices_new
GROUP BY State;

SELECT Commodity,
       ROUND(AVG(Modal_Price), 2) AS Average_Price
FROM mandi_market_prices_new
GROUP BY Commodity
ORDER BY Average_Price DESC;

SELECT Commodity,
       ROUND(MAX(Modal_Price), 2) AS Max_Price
FROM mandi_market_prices_new
GROUP BY Commodity
ORDER BY Max_Price DESC;

SELECT Commodity,
       ROUND(MIN(Modal_Price), 2) AS Min_Price
FROM mandi_market_prices_new
GROUP BY Commodity
ORDER BY Min_Price ASC;

SELECT *
FROM mandi_market_prices_new
ORDER BY Modal_Price DESC
LIMIT 10;

SELECT *
FROM mandi_market_prices_new
ORDER BY Modal_Price ASC
LIMIT 10;

SELECT State,
       ROUND(AVG(Modal_Price), 2) AS Average_Price
FROM mandi_market_prices_new
GROUP BY State
ORDER BY Average_Price DESC;

SELECT Arrival_Date, Commodity, Modal_Price
FROM mandi_market_prices_new
ORDER BY Arrival_Date;

SELECT
    Commodity,
    COUNT(*) AS Total_Records
FROM mandi_market_prices_new
GROUP BY Commodity
ORDER BY Total_Records DESC;

SELECT
    State,
    ROUND(AVG(Modal_Price), 2) AS Average_Price
FROM mandi_market_prices_new
GROUP BY State
ORDER BY Average_Price DESC;

SELECT *
FROM mandi_market_prices_new
WHERE Modal_Price > 50000
ORDER BY Modal_Price DESC;

SELECT
    State,
    District,
    Market,
    Commodity,
    Modal_Price
FROM mandi_market_prices_new
WHERE Commodity = 'Tomato';

SELECT
    State,
    Commodity,
    ROUND(AVG(Modal_Price), 2) AS Average_Price
FROM mandi_market_prices_new
GROUP BY State, Commodity
ORDER BY State, Average_Price DESC;

SELECT
    State,
    Commodity,
    MIN(Min_Price) AS Lowest_Price,
    MAX(Max_Price) AS Highest_Price
FROM mandi_market_prices_new
GROUP BY Commodity,State;

SELECT
    Market,
    ROUND(AVG(Modal_Price), 2) AS Average_Price
FROM mandi_market_prices_new
GROUP BY Market
ORDER BY Average_Price DESC;

SELECT
    Arrival_Date,
    Commodity,
    ROUND(AVG(Modal_Price), 2) AS Average_Price
FROM mandi_market_prices_new
GROUP BY Arrival_Date, Commodity
ORDER BY Arrival_Date;

SELECT
    Commodity,
    ROUND(AVG(Modal_Price), 2) AS Average_Price
FROM mandi_market_prices_new
WHERE Modal_Price IS NOT NULL
GROUP BY Commodity
ORDER BY Average_Price DESC
LIMIT 10;

SELECT
    State,
    COUNT(DISTINCT Market) AS Total_Markets
FROM mandi_market_prices_new
GROUP BY State
ORDER BY Total_Markets DESC;

SELECT
    Commodity,
    COUNT(*) AS Total_Records
FROM mandi_market_prices_new
GROUP BY Commodity
ORDER BY Total_Records DESC
LIMIT 10;

SELECT
    State,
    Market,
    ROUND(AVG(Modal_Price), 2) AS Average_Price
FROM mandi_market_prices_new
WHERE Modal_Price IS NOT NULL
GROUP BY State, Market
ORDER BY Average_Price ASC
LIMIT 10;

SELECT
    Commodity,
    ROUND(AVG(Modal_Price), 2) AS Average_Price
FROM mandi_market_prices_new
WHERE Modal_Price IS NOT NULL
GROUP BY Commodity
HAVING AVG(Modal_Price) < 5000
ORDER BY Average_Price ASC;

SELECT
    State,
    Commodity,
    ROUND(AVG(Modal_Price), 2) AS Average_Price
FROM mandi_market_prices_new
WHERE Modal_Price IS NOT NULL
GROUP BY State, Commodity
ORDER BY State, Average_Price DESC;

SELECT
    Commodity,
    State,
    ROUND(AVG(Modal_Price), 2) AS Average_Price
FROM mandi_market_prices_new
WHERE Modal_Price IS NOT NULL
GROUP BY Commodity, State
ORDER BY Commodity, Average_Price DESC;

SELECT
    Commodity,
    ROUND(AVG(Modal_Price), 2) AS Average_Price
FROM mandi_market_prices_new
GROUP BY Commodity
ORDER BY Average_Price DESC
LIMIT 10;

SELECT
    State,
    ROUND(AVG(Modal_Price), 2) AS Average_Price
FROM mandi_market_prices_new
GROUP BY State
ORDER BY Average_Price DESC;

SELECT
    State,
    Market,
    Commodity,
    ROUND(MAX(Modal_Price) - MIN(Modal_Price), 2)
        AS Price_Variation
FROM mandi_market_prices_new
GROUP BY State, Market, Commodity
ORDER BY Price_Variation DESC
LIMIT 500;

SELECT
    Commodity,
    MIN(Min_Price) AS Lowest_Min_Price,
    MAX(Max_Price) AS Highest_Max_Price,
    ROUND(MAX(Max_Price) - MIN(Min_Price), 2)
        AS Overall_Price_Range
FROM mandi_market_prices_new
GROUP BY Commodity
ORDER BY Overall_Price_Range DESC;

WITH Crop_State_Prices AS (
    SELECT
        State,
        Commodity,
        ROUND(AVG(Modal_Price), 2) AS Average_Price
    FROM mandi_market_prices_new
    GROUP BY State, Commodity
),
Ranked_Prices AS (
    SELECT
        State,
        Commodity,
        Average_Price,
        RANK() OVER (
            PARTITION BY State
            ORDER BY Average_Price DESC
        ) AS Price_Rank
    FROM Crop_State_Prices
)
SELECT
    State,
    Commodity,
    Average_Price
FROM Ranked_Prices
WHERE Price_Rank = 1
ORDER BY State;

select * from mandi_market_prices_new;

WITH MarketPrices AS (
    SELECT
        State,
        Commodity,
        Market,
        ROUND(AVG(Modal_Price), 2) AS Average_Price
    FROM mandi_market_prices_new
    GROUP BY State, Commodity, Market
),
PriceLimits AS (
    SELECT
        State,
        Commodity,
        MAX(Average_Price) AS Highest_Price,
        MIN(Average_Price) AS Lowest_Price
    FROM MarketPrices
    GROUP BY State, Commodity
)
SELECT
    m.State,
    m.Commodity,
    m.Market,
    m.Average_Price,
    CASE
        WHEN m.Average_Price = p.Highest_Price THEN 'Highest Price'
        WHEN m.Average_Price = p.Lowest_Price THEN 'Lowest Price'
    END AS Price_Status
FROM MarketPrices m
JOIN PriceLimits p
    ON m.State = p.State
    AND m.Commodity = p.Commodity
WHERE m.Average_Price IN (p.Highest_Price, p.Lowest_Price)
ORDER BY m.State, m.Commodity;

SELECT
    Commodity,
    YEAR(Arrival_Date) AS Year,
    MONTH(Arrival_Date) AS Month_Number,
    DATE_FORMAT(Arrival_Date, '%Y-%m') AS Month,
    ROUND(AVG(Modal_Price), 2) AS Average_Modal_Price
FROM mandi_market_prices_new
GROUP BY
    Commodity,
    YEAR(Arrival_Date),
    MONTH(Arrival_Date),
    DATE_FORMAT(Arrival_Date, '%Y-%m')
ORDER BY
    Commodity,
    Year,
    Month_Number;
    
SELECT
    Commodity,
    MAX(Market_Avg_Price) AS Highest_Market_Price,
    MIN(Market_Avg_Price) AS Lowest_Market_Price,
    ROUND(
        MAX(Market_Avg_Price) - MIN(Market_Avg_Price), 2
    ) AS Price_Variation
FROM (
    SELECT
        Commodity,
        Market,
        AVG(Modal_Price) AS Market_Avg_Price
    FROM mandi_market_prices_new
    GROUP BY Commodity, Market
) AS MarketData
GROUP BY Commodity
ORDER BY Price_Variation DESC;

SELECT
    Commodity,
    DATE_FORMAT(Arrival_Date, '%Y-%m') AS Month,
    ROUND(AVG(Modal_Price), 2) AS Average_Modal_Price
FROM mandi_market_prices_new
GROUP BY
    Commodity,
    DATE_FORMAT(Arrival_Date, '%Y-%m')
ORDER BY
    Commodity,
    Month;
    

SELECT
    Commodity,
    MAX(Avg_Price) AS Highest_Price,
    MIN(Avg_Price) AS Lowest_Price,
    ROUND(MAX(Avg_Price) - MIN(Avg_Price), 2)
        AS Price_Variation
FROM (
    SELECT
        Commodity,
        Market,
        AVG(Modal_Price) AS Avg_Price
    FROM mandi_market_prices_new
    GROUP BY Commodity, Market
) AS Market_Data
GROUP BY Commodity
ORDER BY Price_Variation DESC;

WITH Monthly_Prices AS (
    SELECT
        Commodity,
        DATE_FORMAT(Arrival_Date, '%Y-%m') AS Month,
        AVG(Modal_Price) AS Avg_Price
    FROM mandi_market_prices_new
    GROUP BY
        Commodity,
        DATE_FORMAT(Arrival_Date, '%Y-%m')
),
Price_Changes AS (
    SELECT
        Commodity,
        Month,
        Avg_Price,
        LAG(Avg_Price) OVER (
            PARTITION BY Commodity
            ORDER BY Month
        ) AS Previous_Month_Price
    FROM Monthly_Prices
)
SELECT
    Commodity,
    Month,
    ROUND(Avg_Price, 2) AS Current_Month_Price,
    ROUND(Previous_Month_Price, 2) AS Previous_Month_Price,
    ROUND(Avg_Price - Previous_Month_Price, 2) AS Price_Change,
    CASE
        WHEN Avg_Price > Previous_Month_Price THEN 'Price Increased'
        WHEN Avg_Price < Previous_Month_Price THEN 'Price Decreased'
        ELSE 'No Change'
    END AS Price_Trend
FROM Price_Changes
WHERE Previous_Month_Price IS NOT NULL
ORDER BY Commodity, Month;

SELECT COUNT(*) AS Total_Rows
FROM mandi_market_prices_new;

SELECT
    Commodity,
    Arrival_Date,
    Modal_Price
FROM mandi_market_prices_new
LIMIT 20;

SELECT
    COUNT(*) AS Total_Rows,
    SUM(Arrival_Date IS NULL) AS Missing_Dates,
    SUM(Modal_Price IS NULL) AS Missing_Prices
FROM mandi_market_prices_new;

SELECT
    DATE_FORMAT(Arrival_Date, '%Y-%m') AS Month,
    COUNT(*) AS Total_Records,
    AVG(Modal_Price) AS Average_Price
FROM mandi_market_prices_new
WHERE Arrival_Date IS NOT NULL
  AND Modal_Price IS NOT NULL
GROUP BY DATE_FORMAT(Arrival_Date, '%Y-%m')
ORDER BY Month;

SELECT
    State,
    Commodity,
    Market,
    ROUND(AVG(Modal_Price), 2) AS Average_Price,
    MIN(Modal_Price) AS Minimum_Price,
    MAX(Modal_Price) AS Maximum_Price
FROM mandi_market_prices_new
WHERE Modal_Price IS NOT NULL
GROUP BY
    State,
    Commodity,
    Market
ORDER BY
    State,
    Commodity,
    Average_Price DESC;
    
SELECT
    DATE_FORMAT(Arrival_Date, '%Y-%m') AS Month,
    COUNT(*) AS Total_Records,
    ROUND(AVG(Modal_Price), 2) AS Average_Price
FROM mandi_market_prices_new
WHERE Arrival_Date IS NOT NULL
  AND Modal_Price IS NOT NULL
GROUP BY DATE_FORMAT(Arrival_Date, '%Y-%m')
ORDER BY Month;

SELECT Arrival_Date
FROM mandi_market_prices_new
LIMIT 100;

SELECT
    Commodity,
    ROUND(MAX(Modal_Price), 2) AS Highest_Price,
    ROUND(MIN(Modal_Price), 2) AS Lowest_Price,
    ROUND(
        MAX(Modal_Price) - MIN(Modal_Price), 2
    ) AS Price_Difference
FROM mandi_market_prices_new
WHERE Modal_Price IS NOT NULL
GROUP BY Commodity
ORDER BY Price_Difference DESC;

SELECT
    State,
    Market,
    ROUND(AVG(Modal_Price), 2) AS Average_Price
FROM mandi_market_prices_new
WHERE Modal_Price IS NOT NULL
GROUP BY State, Market
ORDER BY Average_Price DESC
LIMIT 10;

