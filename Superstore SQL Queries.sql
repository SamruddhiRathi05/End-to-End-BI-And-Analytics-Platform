CREATE DATABASE superstore_analytics;
USE superstore_analytics;
SHOW TABLES;
SELECT COUNT(*)
FROM superstore_mysql;

SELECT SUM(Sales) AS Total_Sales
FROM superstore_mysql;
SELECT SUM(Profit) AS Total_Profit
FROM superstore_mysql;
SELECT COUNT(DISTINCT `Order.ID`) AS Total_Orders
FROM superstore_mysql;

SELECT 
    `Product.Name`,
    SUM(Sales) AS Total_Sales
FROM superstore_mysql
GROUP BY `Product.Name`
ORDER BY Total_Sales DESC
LIMIT 5;

SELECT 
    Region,
    SUM(Sales) AS Total_Sales
FROM superstore_mysql
GROUP BY Region
ORDER BY Total_Sales DESC;

SELECT 
    MONTH(`Order.Date`) AS Month_Number,
    SUM(Sales) AS Monthly_Sales
FROM superstore_mysql
GROUP BY MONTH(`Order.Date`)
ORDER BY Monthly_Sales DESC;

SELECT
    `Customer.Name`,
    SUM(Sales) AS Total_Sales
FROM superstore_mysql
GROUP BY `Customer.Name`
ORDER BY Total_Sales DESC
LIMIT 5;

SELECT
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    ROUND((SUM(Profit) / SUM(Sales)) * 100, 2) AS Profit_Margin_Percentage
FROM superstore_mysql;

SELECT
    `Product.Name`,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM superstore_mysql
GROUP BY `Product.Name`
HAVING SUM(Profit) < 0
ORDER BY Total_Profit ASC;

SELECT
    Category,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM superstore_mysql
GROUP BY Category
ORDER BY Total_Sales DESC;

SELECT
    `Ship.Mode`,
    COUNT(DISTINCT `Order.ID`) AS Total_Orders,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM superstore_mysql
GROUP BY `Ship.Mode`
ORDER BY Total_Sales DESC;

SELECT
    ROUND(SUM(Sales) / COUNT(DISTINCT `Order.ID`), 2) AS Average_Order_Value
FROM superstore_mysql;

SELECT
    `Product.Name`,
    SUM(Profit) AS Total_Profit
FROM superstore_mysql
GROUP BY `Product.Name`
ORDER BY Total_Profit DESC
LIMIT 5;

SELECT
    Year,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM superstore_mysql
GROUP BY Year
ORDER BY Year;

SELECT
    `Customer.Name`,
    SUM(Sales) AS Total_Sales
FROM superstore_mysql
GROUP BY `Customer.Name`
HAVING SUM(Sales) > (
    SELECT AVG(customer_sales)
    FROM (
        SELECT SUM(Sales) AS customer_sales
        FROM superstore_mysql
        GROUP BY `Customer.Name`
    ) AS customer_summary
)
ORDER BY Total_Sales DESC;

SELECT
    `Product.Name`,
    SUM(Sales) AS Total_Sales,
    RANK() OVER (ORDER BY SUM(Sales) DESC) AS Sales_Rank
FROM superstore_mysql
GROUP BY `Product.Name`;

CREATE VIEW product_sales_summary AS
SELECT
    `Product.Name`,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM superstore_mysql
GROUP BY `Product.Name`;
SELECT *
FROM product_sales_summary
ORDER BY Total_Sales DESC;

WITH Customer_Sales AS (
    SELECT
        `Customer.Name`,
        SUM(Sales) AS Total_Sales
    FROM superstore_mysql
    GROUP BY `Customer.Name`
)
SELECT *
FROM Customer_Sales
ORDER BY Total_Sales DESC
LIMIT 5;

SELECT
    `Product.Name`,
    SUM(Sales) AS Total_Sales,
    ROW_NUMBER() OVER (ORDER BY SUM(Sales) DESC) AS Row_Num
FROM superstore_mysql
GROUP BY `Product.Name`;

WITH Monthly_Sales AS (
    SELECT
        YEAR(`Order.Date`) AS Sales_Year,
        MONTH(`Order.Date`) AS Sales_Month,
        SUM(Sales) AS Total_Sales
    FROM superstore_mysql
    GROUP BY YEAR(`Order.Date`), MONTH(`Order.Date`)
)
SELECT
    Sales_Year,
    Sales_Month,
    Total_Sales,
    LAG(Total_Sales) OVER (
        ORDER BY Sales_Year, Sales_Month
    ) AS Previous_Month_Sales
FROM Monthly_Sales;

SELECT
    `Customer.Name`,
    SUM(Sales) AS Total_Sales,
    CASE
        WHEN SUM(Sales) >= 10000 THEN 'High Value'
        WHEN SUM(Sales) >= 5000 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS Customer_Category
FROM superstore_mysql
GROUP BY `Customer.Name`
ORDER BY Total_Sales DESC;

CREATE INDEX idx_superstore_region
ON superstore_mysql (Region(20));
SHOW INDEX FROM superstore_mysql;

SELECT
    SUM(CASE WHEN Sales IS NULL THEN 1 ELSE 0 END) AS Missing_Sales,
    SUM(CASE WHEN Profit IS NULL THEN 1 ELSE 0 END) AS Missing_Profit,
    SUM(CASE WHEN Region IS NULL THEN 1 ELSE 0 END) AS Missing_Region,
    SUM(CASE WHEN `Order.ID` IS NULL THEN 1 ELSE 0 END) AS Missing_Order_ID
FROM superstore_mysql;