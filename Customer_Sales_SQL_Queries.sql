-- =========================================
-- Customer Sales Dashboard SQL Queries
-- =========================================


-- =========================================
-- Total Customers
-- =========================================
SELECT COUNT(*) AS Total_Customers
FROM CustomersAll;



-- =========================================
-- Total Revenue
-- =========================================
SELECT SUM(Paid) AS Total_Revenue
FROM CustomersAll;



-- =========================================
-- Customers by Province
-- =========================================
SELECT Province,
       COUNT(*) AS Total_Customers
FROM CustomersAll
GROUP BY Province
ORDER BY Total_Customers DESC;



-- =========================================
-- Customers by Nationality
-- =========================================
SELECT Nationality,
       COUNT(*) AS Total_Customers
FROM CustomersAll
GROUP BY Nationality
ORDER BY Total_Customers DESC;



-- =========================================
-- Customers by Level
-- =========================================
SELECT Level,
       COUNT(*) AS Total_Customers
FROM CustomersAll
GROUP BY Level
ORDER BY Total_Customers DESC;



-- =========================================
-- Revenue by Level
-- =========================================
SELECT Level,
       SUM(Paid) AS Total_Revenue
FROM CustomersAll
GROUP BY Level
ORDER BY Total_Revenue DESC;



-- =========================================
-- Customers by Gender
-- =========================================
SELECT Gender,
       COUNT(*) AS Total_Customers
FROM CustomersAll
GROUP BY Gender
ORDER BY Total_Customers DESC;



-- =========================================
-- Revenue by Province
-- =========================================
SELECT Province,
       SUM(Paid) AS Total_Revenue
FROM CustomersAll
GROUP BY Province
ORDER BY Total_Revenue DESC;



-- =========================================
-- Customers by Month
-- =========================================
SELECT DATENAME(MONTH, [Start Deal]) AS Month_Name,
       MONTH([Start Deal]) AS Month_Number,
       COUNT(*) AS Total_Customers
FROM CustomersAll
GROUP BY DATENAME(MONTH, [Start Deal]),
         MONTH([Start Deal])
ORDER BY Month_Number;



-- =========================================
-- Revenue by Month
-- =========================================
SELECT DATENAME(MONTH, [Start Deal]) AS Month_Name,
       MONTH([Start Deal]) AS Month_Number,
       SUM(Paid) AS Total_Revenue
FROM CustomersAll
GROUP BY DATENAME(MONTH, [Start Deal]),
         MONTH([Start Deal])
ORDER BY Month_Number;



-- =========================================
-- Revenue by Year and Quarter
-- =========================================
SELECT 
    YEAR([Start Deal]) AS Year,
    DATEPART(QUARTER, [Start Deal]) AS Quarter,
    SUM(Paid) AS Total_Revenue
FROM CustomersAll
GROUP BY 
    YEAR([Start Deal]),
    DATEPART(QUARTER, [Start Deal])
ORDER BY Year, Quarter;



-- =========================================
-- Customer Segmentation
-- =========================================
SELECT 
    CASE
        WHEN Paid < 5000 THEN 'Low'
        WHEN Paid <= 15000 THEN 'Medium'
        ELSE 'High'
    END AS Customer_Segment,
    
    COUNT(*) AS Total_Customers
FROM CustomersAll
GROUP BY 
    CASE
        WHEN Paid < 5000 THEN 'Low'
        WHEN Paid <= 15000 THEN 'Medium'
        ELSE 'High'
    END
ORDER BY Total_Customers DESC;



-- =========================================
-- Top 10 Cities
-- =========================================
SELECT TOP 10
       City,
       COUNT(*) AS Total_Customers
FROM CustomersAll
GROUP BY City
ORDER BY Total_Customers DESC;



-- =========================================
-- Level Percentage Distribution
-- =========================================
SELECT 
    Level,
    COUNT(*) AS Total,
    
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM CustomersAll),
        2
    ) AS Percentage
FROM CustomersAll
GROUP BY Level
ORDER BY Total DESC;