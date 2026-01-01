SELECT
    YEAR(OrderDate) AS SalesYear,
    MONTH(OrderDate) AS SalesMonth,
    DATENAME(MONTH, OrderDate) + ' ' + CAST(YEAR(OrderDate) AS VARCHAR) AS MonthYear,
    SUM(TotalDue) AS TotalSales
FROM Sales.SalesOrderHeader
GROUP BY
    YEAR(OrderDate),
    MONTH(OrderDate),
    DATENAME(MONTH, OrderDate)
ORDER BY
    YEAR(OrderDate),
    MONTH(OrderDate);
