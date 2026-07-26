/*=========================================================
Project : Superstore Sales Analysis
Author  : Sahil Bharude
Database: superstore_db
Tool    : MySQL Workbench

Description:
This file contains Exploratory Data Analysis queries
used to analyze sales, customers, products and regions.

=========================================================*/

use superstore_db;

-- Which product category contributes the most to overall revenue?

SELECT
    Category,
    ROUND(SUM(Sales),2) AS Total_Sales
FROM orders
GROUP BY Category
ORDER BY Total_Sales DESC;

-- Which category actually earns the most profit?

SELECT
    Category,
    ROUND(SUM(Profit),2) AS Total_Profit
FROM orders
GROUP BY Category
ORDER BY Total_Profit DESC;

-- Are there products that consistently reduce company profit?
SELECT
    `Sub-Category`,
    ROUND(SUM(Sales),2) AS Total_Sales,
    ROUND(SUM(Profit),2) AS Total_Profit
FROM orders
GROUP BY `Sub-Category`
HAVING SUM(Profit) < 0
ORDER BY Total_Profit;

-- Which Region Performs Best?
SELECT
    Region,
    ROUND(SUM(Sales),2) AS Total_Sales,
    ROUND(SUM(Profit),2) AS Total_Profit
FROM orders
GROUP BY Region
ORDER BY Total_Sales DESC;

-- Which Customer Segment Is Most Valuable?
SELECT
    Segment,
    COUNT(DISTINCT `Customer ID`) AS Customers,
    ROUND(SUM(Sales),2) AS Total_Sales,
    ROUND(SUM(Profit),2) AS Total_Profit
FROM orders
GROUP BY Segment
ORDER BY Total_Sales DESC;

-- Monthly Sales Trend

SELECT
    YEAR(`Order Date`) AS Year,
    MONTHNAME(`Order Date`) AS Month,
    ROUND(SUM(Sales),2) AS Total_Sales
FROM orders
GROUP BY YEAR(`Order Date`), MONTH(`Order Date`), MONTHNAME(`Order Date`)
ORDER BY YEAR(`Order Date`), MONTH(`Order Date`);

-- Discount Impact
SELECT
    Discount,
    ROUND(SUM(Sales),2) AS Sales,
    ROUND(SUM(Profit),2) AS Profit
FROM orders
GROUP BY Discount
ORDER BY Discount;

-- Top 10 Customers

SELECT
    `Customer Name`,
    ROUND(SUM(Sales),2) AS Total_Sales
FROM orders
GROUP BY `Customer Name`
ORDER BY Total_Sales DESC
LIMIT 10;

-- Top 10 Products
SELECT
    `Product Name`,
    ROUND(SUM(Sales),2) AS Total_Sales
FROM orders
GROUP BY `Product Name`
ORDER BY Total_Sales DESC
LIMIT 10;