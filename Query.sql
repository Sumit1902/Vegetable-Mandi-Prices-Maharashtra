USE Mandi_Prices_Maharashtra;
GO

/*
	Analysis of Mandi Prices in year 2024,2025
*/


-- Data Cleaning for Filtering the Needed Records

-- Data Validation for retrival of Outliers
SELECT FROM [dbo].[Prices_2024]
WHERE TRIM(State) != 'Maharashtra' 
   OR State IS NULL
   OR TRIM(Commodity) NOT IN ('Tomato', 'Onion') 
   OR Commodity IS NULL;

SELECT FROM [dbo].[Prices_2025]
WHERE TRIM(State) != 'Maharashtra' 
   OR State IS NULL
   OR TRIM(Commodity) NOT IN ('Tomato', 'Onion') 
   OR Commodity IS NULL;

-- Removing Outliers after verification
DELETE FROM [dbo].[Prices_2024]
WHERE TRIM(State) != 'Maharashtra' 
   OR State IS NULL
   OR TRIM(Commodity) NOT IN ('Tomato', 'Onion') 
   OR Commodity IS NULL;

DELETE FROM [dbo].[Prices_2025]
WHERE TRIM(State) != 'Maharashtra' 
   OR State IS NULL
   OR TRIM(Commodity) NOT IN ('Tomato', 'Onion') 
   OR Commodity IS NULL;


-- Combining Data
SELECT *
INTO [dbo].[Mandi_Prices]
FROM (
	SELECT * FROM [dbo].[Prices_2024]
	UNION ALL
	SELECT * FROM [dbo].[Prices_2025]
)AS Combined;


--Inspect impossible prices or inverted Min/Max values for Outliers
SELECT *
FROM [dbo].[Mandi_Prices]
WHERE Modal_Price <= 0
   OR Modal_Price > 30000          -- Even extreme Onion/Tomato peaks rarely exceed ₹30,000/quintal
   OR Min_Price > Max_Price        -- Logical impossibility
   OR Modal_Price < Min_Price * 0.5
   OR Modal_Price > Max_Price * 1.5;

-- Removing the Identified Outliers After Verification
DELETE FROM [dbo].[Mandi_Prices]
WHERE Modal_Price <= 0
   OR Modal_Price > 30000
   OR Min_Price > Max_Price
   OR Modal_Price < Min_Price * 0.5
   OR Modal_Price > Max_Price * 1.5;

-- Final Dataset: Cleaned
SELECT * FROM [dbo].[Mandi_Prices];

-- Retrieving Summary Of 2024 - 2025
SELECT
    YEAR(Arrival_Date) AS PriceYear,
    MONTH(Arrival_Date) AS PriceMonth,
    Market,
    Commodity,
    ROUND(AVG(Modal_Price), 2) AS AvgModalPrice,
    COUNT(DISTINCT Arrival_Date) AS ReportingDays
FROM [dbo].[Mandi_Prices]
WHERE Commodity IN ('Onion', 'Tomato')
  AND State = 'Maharashtra'
  AND Arrival_Date >= '2024-01-01'
  AND Arrival_Date <  '2026-01-01'
GROUP BY 
    YEAR(Arrival_Date), 
    MONTH(Arrival_Date), 
    Market, 
    Commodity
ORDER BY 
    PriceYear, 
    PriceMonth, 
    Market, 
    Commodity;

