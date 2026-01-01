SELECT
    st.Name AS Region,
    SUM(soh.TotalDue) AS TotalForsaljning,
    COUNT(DISTINCT c.CustomerID) AS AntalUnikaKunder
FROM Sales.SalesTerritory st
JOIN Sales.SalesOrderHeader soh
    ON st.TerritoryID = soh.TerritoryID
JOIN Sales.Customer c
    ON soh.CustomerID = c.CustomerID
GROUP BY st.Name
ORDER BY TotalForsaljning DESC;
