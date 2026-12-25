-- 1. Display all sales records.
SELECT *
FROM dbo.cleaned_retail_sales;

-- 2. Display product names and categories.
SELECT DISTINCT Product_Name, Category
FROM dbo.cleaned_retail_sales;

-- 3. Display all unique product categories.
SELECT DISTINCT Category
FROM dbo.cleaned_retail_sales;

-- 4. Display all unique regions (using State column).
SELECT DISTINCT State AS Region
FROM dbo.cleaned_retail_sales;

-- 5. Display transactions from a selected region (change 'Maharashtra' to any state in your data).
SELECT *
FROM dbo.cleaned_retail_sales
WHERE State = 'Maharashtra';

-- 6. Display transactions above a suitable sales threshold (e.g., 5000).
SELECT *
FROM dbo.cleaned_retail_sales
WHERE TRY_CAST(REPLACE(REPLACE(REPLACE(Total_Sales, ',', ''), '₹', ''), '$', '') AS FLOAT) > 5000;

-- 7. Arrange sales from highest to lowest.
SELECT *
FROM dbo.cleaned_retail_sales
ORDER BY TRY_CAST(REPLACE(REPLACE(REPLACE(Total_Sales, ',', ''), '₹', ''), '$', '') AS FLOAT) DESC;

-- 8. Arrange sales from lowest to highest.
SELECT *
FROM dbo.cleaned_retail_sales
ORDER BY TRY_CAST(REPLACE(REPLACE(REPLACE(Total_Sales, ',', ''), '₹', ''), '$', '') AS FLOAT) ASC;

-- 9. Count the total number of transactions.
SELECT COUNT(*) AS Total_Transactions
FROM dbo.cleaned_retail_sales;

-- 10. Calculate total sales.
SELECT ROUND(SUM(TRY_CAST(REPLACE(REPLACE(REPLACE(Total_Sales, ',', ''), '₹', ''), '$', '') AS FLOAT)), 2) AS Total_Sales
FROM dbo.cleaned_retail_sales;

-- 11. Calculate total profit.
SELECT ROUND(SUM(TRY_CAST(REPLACE(REPLACE(REPLACE(Profit, ',', ''), '₹', ''), '$', '') AS FLOAT)), 2) AS Total_Profit
FROM dbo.cleaned_retail_sales;

-- 12. Calculate average transaction sales.
SELECT ROUND(AVG(TRY_CAST(REPLACE(REPLACE(REPLACE(Total_Sales, ',', ''), '₹', ''), '$', '') AS FLOAT)), 2) AS Avg_Transaction_Sales
FROM dbo.cleaned_retail_sales;

-- 13. Find the highest sales value.
SELECT MAX(TRY_CAST(REPLACE(REPLACE(REPLACE(Total_Sales, ',', ''), '₹', ''), '$', '') AS FLOAT)) AS Highest_Sales
FROM dbo.cleaned_retail_sales;

-- 14. Find the lowest sales value.
SELECT MIN(TRY_CAST(REPLACE(REPLACE(REPLACE(Total_Sales, ',', ''), '₹', ''), '$', '') AS FLOAT)) AS Lowest_Sales
FROM dbo.cleaned_retail_sales;

-- 15. Calculate category-wise total sales.
SELECT 
    Category,
    ROUND(SUM(TRY_CAST(REPLACE(REPLACE(REPLACE(Total_Sales, ',', ''), '₹', ''), '$', '') AS FLOAT)), 2) AS Total_Sales
FROM dbo.cleaned_retail_sales
GROUP BY Category
ORDER BY Total_Sales DESC;

-- 16. Calculate region-wise (State-wise) total sales.
SELECT 
    State AS Region,
    ROUND(SUM(TRY_CAST(REPLACE(REPLACE(REPLACE(Total_Sales, ',', ''), '₹', ''), '$', '') AS FLOAT)), 2) AS Total_Sales
FROM dbo.cleaned_retail_sales
GROUP BY State
ORDER BY Total_Sales DESC;

-- 17. Calculate product-wise quantity sold.
SELECT 
    Product_Name,
    SUM(TRY_CAST(Quantity AS INT)) AS Total_Quantity_Sold
FROM dbo.cleaned_retail_sales
GROUP BY Product_Name
ORDER BY Total_Quantity_Sold DESC;

-- 18. Calculate category-wise profit.
SELECT 
    Category,
    ROUND(SUM(TRY_CAST(REPLACE(REPLACE(REPLACE(Profit, ',', ''), '₹', ''), '$', '') AS FLOAT)), 2) AS Total_Profit
FROM dbo.cleaned_retail_sales
GROUP BY Category
ORDER BY Total_Profit DESC;

-- 19. Calculate region-wise (State-wise) transaction count.
SELECT 
    State AS Region,
    COUNT(*) AS Transaction_Count
FROM dbo.cleaned_retail_sales
GROUP BY State
ORDER BY Transaction_Count DESC;

-- 20. Identify the highest-selling product by total sales.
SELECT TOP 1
    Product_Name,
    ROUND(SUM(TRY_CAST(REPLACE(REPLACE(REPLACE(Total_Sales, ',', ''), '₹', ''), '$', '') AS FLOAT)), 2) AS Total_Sales
FROM dbo.cleaned_retail_sales
GROUP BY Product_Name
ORDER BY Total_Sales DESC;