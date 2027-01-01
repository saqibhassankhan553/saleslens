-- SalesLens: SQL questions on the clean sales data (SQLite)
-- Table: sales (Invoice, StockCode, Description, Quantity, InvoiceDate, Price, CustomerID, Country, Sales)

-- Sales by year
SELECT strftime('%Y', InvoiceDate) AS Year,
       COUNT(DISTINCT Invoice) AS Orders,
       ROUND(SUM(Sales)) AS Total_sales
FROM sales
GROUP BY Year
ORDER BY Year;

-- Sales by day of the week
SELECT CASE strftime('%w', InvoiceDate)
           WHEN '0' THEN 'Sunday'   WHEN '1' THEN 'Monday'
           WHEN '2' THEN 'Tuesday'  WHEN '3' THEN 'Wednesday'
           WHEN '4' THEN 'Thursday' WHEN '5' THEN 'Friday'
           ELSE 'Saturday' END AS Day,
       COUNT(DISTINCT Invoice) AS Orders,
       ROUND(SUM(Sales)) AS Total_sales
FROM sales
GROUP BY Day
ORDER BY Total_sales DESC;

-- The 5 best days
SELECT date(InvoiceDate) AS Date,
       ROUND(SUM(Sales)) AS Total_sales
FROM sales
GROUP BY Date
ORDER BY Total_sales DESC
LIMIT 5;

-- Growth from month to month
WITH monthly AS (
    SELECT strftime('%Y-%m', InvoiceDate) AS Month,
           SUM(Sales) AS Total
    FROM sales
    WHERE InvoiceDate < '2011-12-01'
    GROUP BY Month
)
SELECT Month,
       ROUND(Total) AS Total_sales,
       ROUND(LAG(Total) OVER (ORDER BY Month)) AS Last_month,
       ROUND((Total - LAG(Total) OVER (ORDER BY Month)) * 100.0
             / LAG(Total) OVER (ORDER BY Month), 1) AS Growth_percent
FROM monthly
ORDER BY Month;

-- Top 10 countries
SELECT Country,
       COUNT(DISTINCT CustomerID) AS Customers,
       COUNT(DISTINCT Invoice) AS Orders,
       ROUND(SUM(Sales)) AS Total_sales,
       ROUND(SUM(Sales) / COUNT(DISTINCT Invoice)) AS Avg_order,
       ROUND(SUM(Sales) * 100.0 / SUM(SUM(Sales)) OVER (), 1) AS Share_percent
FROM sales
GROUP BY Country
ORDER BY Total_sales DESC
LIMIT 10;

-- How much each country depends on its biggest customer
WITH spent AS (
    SELECT Country, CustomerID, SUM(Sales) AS Total
    FROM sales
    WHERE CustomerID IS NOT NULL
    GROUP BY Country, CustomerID
),
ranked AS (
    SELECT Country, CustomerID, Total,
           ROW_NUMBER() OVER (PARTITION BY Country ORDER BY Total DESC) AS Position,
           SUM(Total) OVER (PARTITION BY Country) AS Country_total
    FROM spent
)
SELECT Country,
       CAST(CustomerID AS INTEGER) AS Top_customer,
       ROUND(Total) AS Customer_sales,
       ROUND(Country_total) AS Country_sales,
       ROUND(Total * 100.0 / Country_total, 1) AS Depends_percent
FROM ranked
WHERE Position = 1
ORDER BY Country_total DESC
LIMIT 10;
