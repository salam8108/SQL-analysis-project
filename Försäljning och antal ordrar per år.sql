SELECT 
    YEAR(OrderDate) AS Year,
    SUM(TotalDue) AS TotalSales,
    COUNT(SalesOrderID) AS NumberOfOrders
FROM Sales.SalesOrderHeader
GROUP BY YEAR(OrderDate)
ORDER BY Year;
