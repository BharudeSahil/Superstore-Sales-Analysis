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
-- How did sales change over time?

SELECT
    YEAR(`Order Date`) AS Order_Year,
    MONTH(`Order Date`) AS Order_Month,
    ROUND(SUM(Sales),2) AS Total_Sales
FROM orders
GROUP BY
    YEAR(`Order Date`),
    MONTH(`Order Date`)
ORDER BY
    Order_Year,
    Order_Month;

-- Monthly Profit Trend

SELECT
    YEAR(`Order Date`) AS Order_Year,
    MONTH(`Order Date`) AS Order_Month,
    ROUND(SUM(Profit),2) AS Total_Profit
FROM orders
GROUP BY
    YEAR(`Order Date`),
    MONTH(`Order Date`)
ORDER BY
    Order_Year,
    Order_Month;
    
-- Top 10 Customers by Sales
SELECT
    `Customer Name`,
    ROUND(SUM(Sales),2) AS Total_Sales
FROM orders
GROUP BY `Customer Name`
ORDER BY Total_Sales DESC
LIMIT 10;

-- Top 10 Products by Profit
SELECT
    `Product Name`,
    ROUND(SUM(Profit),2) AS Total_Profit
FROM orders
GROUP BY `Product Name`
ORDER BY Total_Profit DESC
LIMIT 10;

-- Top 10 Loss-Making Products.
SELECT
    `Product Name`,
    ROUND(SUM(Profit),2) AS Total_Loss
FROM orders
GROUP BY `Product Name`
HAVING SUM(Profit) < 0
ORDER BY Total_Loss
LIMIT 10;

-- Average Shipping Time

SELECT
    ROUND(
        AVG(DATEDIFF(`Ship Date`,`Order Date`)),
        2
    ) AS Average_Shipping_Days
FROM orders;

-- Sales by Ship Mode

SELECT
    `Ship Mode`,
    COUNT(*) AS Orders,
    ROUND(SUM(Sales),2) AS Total_Sales,
    ROUND(SUM(Profit),2) AS Total_Profit
FROM orders
GROUP BY `Ship Mode`
ORDER BY Total_Sales DESC;

-- Discount Impact

SELECT
    Discount,
    COUNT(*) AS Orders,
    ROUND(AVG(Profit),2) AS Average_Profit,
    ROUND(SUM(Profit),2) AS Total_Profit
FROM orders
GROUP BY Discount
ORDER BY Discount;

-- Highest Sales State

SELECT
    State,
    ROUND(SUM(Sales),2) AS Total_Sales,
    ROUND(SUM(Profit),2) AS Total_Profit
FROM orders
GROUP BY State
ORDER BY Total_Sales DESC
LIMIT 10;

-- Customer Ranking

SELECT
    `Customer Name`,
    ROUND(SUM(Sales),2) AS Total_Sales,
    RANK() OVER (
        ORDER BY SUM(Sales) DESC
    ) AS Customer_Rank
FROM orders
GROUP BY `Customer Name`;