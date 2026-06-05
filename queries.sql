-- Total Rows
SELECT COUNT(*) AS Total_Rows
FROM superstore;

-- Sales by Region
SELECT
Region,
SUM(Sales) AS Total_Sales
FROM superstore
GROUP BY Region
ORDER BY Total_Sales DESC;

-- Profit by Category
SELECT
Category,
SUM(Profit) AS Total_Profit
FROM superstore
GROUP BY Category
ORDER BY Total_Profit DESC;

-- Top 10 Products by Sales
SELECT
`Product Name`,
SUM(Sales) AS Total_Sales
FROM superstore
GROUP BY `Product Name`
ORDER BY Total_Sales DESC
LIMIT 10;
