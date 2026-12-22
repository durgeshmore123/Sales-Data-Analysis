
CREATE DATABASE sales_analysis;
USE sales_analysis;

-- 1. Total Sales, Profit and Orders
SELECT
    SUM(Revenue) AS Total_Revenue,
    SUM(Profit) AS Total_Profit,
    COUNT(DISTINCT Order_ID) AS Total_Orders
FROM sales_data;

-- 2. Monthly Sales
SELECT
    DATE_FORMAT(Order_Date, '%Y-%m') AS Month,
    SUM(Revenue) AS Monthly_Revenue
FROM sales_data
GROUP BY Month
ORDER BY Month;

-- 3. Region-wise Sales
SELECT
    Region,
    SUM(Revenue) AS Total_Revenue
FROM sales_data
GROUP BY Region
ORDER BY Total_Revenue DESC;

-- 4. Top Selling Products
SELECT
    Product_Name,
    SUM(Quantity) AS Units_Sold
FROM sales_data
GROUP BY Product_Name
ORDER BY Units_Sold DESC
LIMIT 10;

-- 5. Category-wise Profit
SELECT
    Category,
    SUM(Profit) AS Total_Profit
FROM sales_data
GROUP BY Category
ORDER BY Total_Profit DESC;

-- 6. Top 10 Customers
SELECT
    Customer_Name,
    SUM(Revenue) AS Total_Spending
FROM sales_data
GROUP BY Customer_Name
ORDER BY Total_Spending DESC
LIMIT 10;

-- 7. City-wise Sales
SELECT
    City,
    SUM(Revenue) AS Total_Revenue
FROM sales_data
GROUP BY City
ORDER BY Total_Revenue DESC;

-- 8. Average Discount
SELECT
    AVG(Discount) AS Average_Discount
FROM sales_data;

-- 9. Loss-making Orders
SELECT *
FROM sales_data
WHERE Profit < 0;

-- 10. Overall Profit Margin
SELECT
    ROUND(SUM(Profit) / NULLIF(SUM(Revenue), 0) * 100, 2)
    AS Profit_Margin_Percentage
FROM sales_data;
