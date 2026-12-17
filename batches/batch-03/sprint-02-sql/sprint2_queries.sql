-- large_orders
SELECT SaleID, StoreLocation, Quantity, TotalAmount
FROM sales WHERE TotalAmount >= 10000
ORDER BY TotalAmount DESC LIMIT 10;

-- category_revenue
SELECT p.Category, COUNT(*) AS Orders, SUM(s.Quantity) AS Units,
       ROUND(SUM(s.TotalAmount), 2) AS Revenue
FROM sales s JOIN products p ON s.ProductID = p.ProductID
GROUP BY p.Category HAVING SUM(s.TotalAmount) > 0
ORDER BY Revenue DESC;

-- customer_spend
SELECT c.CustomerID, c.FirstName, COUNT(*) AS Orders, SUM(s.TotalAmount) AS Spend
FROM sales s JOIN customers c ON s.CustomerID = c.CustomerID
GROUP BY c.CustomerID, c.FirstName ORDER BY Spend DESC LIMIT 10;

-- product_rank
WITH totals AS (
 SELECT p.Category, p.ProductName, SUM(s.TotalAmount) AS Revenue
 FROM sales s JOIN products p ON s.ProductID=p.ProductID
 GROUP BY p.Category, p.ProductID, p.ProductName
)
SELECT *, DENSE_RANK() OVER (PARTITION BY Category ORDER BY Revenue DESC) AS CategoryRank
FROM totals ORDER BY Category, CategoryRank;