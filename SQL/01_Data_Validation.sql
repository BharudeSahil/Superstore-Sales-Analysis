/*=========================================================
Project : Superstore Sales Analysis
Author  : Sahil Bharude
Database: superstore_db
Tool    : MySQL Workbench

Description:
This file contains Exploratory Data Analysis queries
used to analyze sales, customers, products and regions.

=========================================================*/

SELECT COUNT(*) AS Total_Orders
FROM orders;

DESCRIBE orders;

-- Preview Data--  
SELECT *
FROM orders
LIMIT 10;

-- Missing Values-- 
SELECT
SUM(`Row ID` IS NULL) AS RowID,
SUM(`Order ID` IS NULL) AS OrderID,
SUM(`Order Date` IS NULL) AS OrderDate,
SUM(`Ship Date` IS NULL) AS ShipDate,
SUM(Sales IS NULL) AS Sales,
SUM(Profit IS NULL) AS Profit
FROM orders;

# Duplicate Orders
SELECT
`Order ID`,
COUNT(*)
FROM orders
GROUP BY `Order ID`
HAVING COUNT(*)>1;

# Duplicate Row IDs
SELECT
`Row ID`,
COUNT(*)
FROM orders
GROUP BY `Row ID`
HAVING COUNT(*)>1;

# Date Range
SELECT
MIN(`Order Date`) AS First_Order,
MAX(`Order Date`) AS Last_Order
FROM orders;

# Sales Statistics
SELECT
MIN(Sales),
MAX(Sales),
AVG(Sales)
FROM orders;

# Profit Statistics
SELECT
MIN(Profit),
MAX(Profit),
AVG(Profit)
FROM orders;

# Discount Values
SELECT DISTINCT Discount
FROM orders
ORDER BY Discount;