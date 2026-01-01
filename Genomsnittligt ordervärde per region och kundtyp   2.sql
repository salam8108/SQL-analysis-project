/* Genomsnittligt ordervärde per region och kundtyp (Store vs Individual)
   Krav: Sales.SalesTerritory, Sales.SalesOrderHeader, Sales.Customer, Sales.Store
   Beräkning: Total försäljning / Antal ordrar per region
   Sortering: regioner från högst genomsnitt (totalt)
*/

WITH Orders AS (
    SELECT
        st.[Name] AS Region,
        CASE
            WHEN c.StoreID IS NOT NULL THEN 'Store'
            ELSE 'Individual'
        END AS Kundtyp,
        soh.SalesOrderID,
        soh.TotalDue AS OrderAmount
    FROM Sales.SalesOrderHeader AS soh
    INNER JOIN Sales.SalesTerritory AS st
        ON st.TerritoryID = soh.TerritoryID
    INNER JOIN Sales.Customer AS c
        ON c.CustomerID = soh.CustomerID
    LEFT JOIN Sales.Store AS s
        ON s.BusinessEntityID = c.StoreID
),
Agg AS (
    SELECT
        Region,
        Kundtyp,
        SUM(OrderAmount) AS TotalSales,
        COUNT(DISTINCT SalesOrderID) AS OrderCount,
        CAST(SUM(OrderAmount) * 1.0 / NULLIF(COUNT(DISTINCT SalesOrderID), 0) AS decimal(18,2)) AS AvgOrderValue
    FROM Orders
    GROUP BY Region, Kundtyp
),
RegionSort AS (
    SELECT
        Region,
        CAST(SUM(TotalSales) * 1.0 / NULLIF(SUM(OrderCount), 0) AS decimal(18,2)) AS AvgOrderValue_Total
    FROM Agg
    GROUP BY Region
)
SELECT
    a.Region,
    a.Kundtyp,
    a.TotalSales,
    a.OrderCount,
    a.AvgOrderValue,
    rs.AvgOrderValue_Total
FROM Agg AS a
INNER JOIN RegionSort AS rs
    ON rs.Region = a.Region
ORDER BY
    rs.AvgOrderValue_Total DESC,
    CASE a.Kundtyp WHEN 'Store' THEN 0 ELSE 1 END;
