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

-- Total Sales
SELECT
    ROUND(SUM(Sales), 2) AS Total_Sales
FROM orders;

-- Total Profit
SELECT
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM orders;

-- Total Orders
SELECT
    COUNT(DISTINCT `Order ID`) AS Total_Orders
FROM orders;

-- Total Customers	
SELECT
    COUNT(DISTINCT `Customer ID`) AS Total_Customers
FROM orders;

-- Average Order Value
SELECT
    ROUND(SUM(Sales) / COUNT(DISTINCT `Order ID`), 2) AS Average_Order_Value
FROM orders;

---- Section B – Category Analysis

-- Sales by Category.

SELECT
    Category,
    ROUND(SUM(Sales),2) AS Total_Sales
FROM orders
GROUP BY Category
ORDER BY Total_Sales DESC;

-- Profit by Category
SELECT
    Category,
    ROUND(SUM(Profit),2) AS Total_Profit
FROM orders
GROUP BY Category
ORDER BY Total_Profit DESC;

-- Sales by Sub-Category
SELECT
    `Sub-Category`,
    ROUND(SUM(Sales),2) AS Total_Sales
FROM orders
GROUP BY `Sub-Category`
ORDER BY Total_Sales DESC;

-- Profit by Sub-Category
SELECT
    `Sub-Category`,
    ROUND(SUM(Profit),2) AS Total_Profit
FROM orders
GROUP BY `Sub-Category`
ORDER BY Total_Profit DESC;

-- Top 10 Products by Sales
SELECT
    `Product Name`,
    ROUND(SUM(Sales),2) AS Total_Sales
FROM orders
GROUP BY `Product Name`
ORDER BY Total_Sales DESC
LIMIT 10;

---- Section C – Customer Analysis

-- Top 10 Customers by Sales
SELECT
    `Customer Name`,
    ROUND(SUM(Sales),2) AS Total_Sales
FROM orders
GROUP BY `Customer Name`
ORDER BY Total_Sales DESC
LIMIT 10;

-- Top 10 Customers by Profit
SELECT
    `Customer Name`,
    ROUND(SUM(Profit),2) AS Total_Profit
FROM orders
GROUP BY `Customer Name`
ORDER BY Total_Profit DESC
LIMIT 10;

---- Section D – Geographic Analysis

-- Sales by Region
SELECT
    Region,
    ROUND(SUM(Sales),2) AS Total_Sales
FROM orders
GROUP BY Region
ORDER BY Total_Sales DESC;

-- Profit by Region
SELECT
    Region,
    ROUND(SUM(Profit),2) AS Total_Profit
FROM orders
GROUP BY Region
ORDER BY Total_Profit DESC;

-- Top 10 States by Sales
SELECT
    State,
    ROUND(SUM(Sales),2) AS Total_Sales
FROM orders
GROUP BY State
ORDER BY Total_Sales DESC
LIMIT 10;

-- Top 10 Cities by Sales
SELECT
    City,
    ROUND(SUM(Sales),2) AS Total_Sales
FROM orders
GROUP BY City
ORDER BY Total_Sales DESC
LIMIT 10;

---- Section E – Segment Analysis

-- Sales by Customer Segment
SELECT
    Segment,
    ROUND(SUM(Sales),2) AS Total_Sales,
    ROUND(SUM(Profit),2) AS Total_Profit
FROM orders
GROUP BY Segment
ORDER BY Total_Sales DESC;

---- Section F – Shipping Analysis

-- Ship Mode Performance
SELECT
    `Ship Mode`,
    COUNT(*) AS Orders,
    ROUND(SUM(Sales),2) AS Total_Sales,
    ROUND(AVG(Sales),2) AS Avg_Sales
FROM orders
GROUP BY `Ship Mode`
ORDER BY Total_Sales DESC;

---- Section G – Discount Analysis

-- Profit by Discount
SELECT
    Discount,
    ROUND(SUM(Sales),2) AS Sales,
    ROUND(SUM(Profit),2) AS Profit
FROM orders
GROUP BY Discount
ORDER BY Discount;

-- Loss-Making Products
SELECT
    `Product Name`,
    ROUND(SUM(Profit),2) AS Total_Loss
FROM orders
GROUP BY `Product Name`
HAVING Total_Loss < 0
ORDER BY Total_Loss;

