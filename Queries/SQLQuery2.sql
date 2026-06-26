WITH SalesByPerson AS (
    SELECT
        st.Name AS TerritoryName,
        p.FirstName + ' ' + p.LastName AS SalesPersonName,
        soh.TerritoryID,
        SUM(soh.SubTotal) AS TotalSales
    FROM Sales.SalesOrderHeader soh
    JOIN Sales.SalesPerson sp
        ON sp.BusinessEntityID = soh.SalesPersonID
    JOIN Sales.SalesTerritory st
        ON st.TerritoryID = soh.TerritoryID
    JOIN Person.Person p
        ON p.BusinessEntityID = sp.BusinessEntityID
    GROUP BY
        st.Name, p.FirstName, p.LastName, soh.TerritoryID
),
RankedSales AS (
    SELECT
        TerritoryName,
        SalesPersonName,
        TotalSales,
        RANK() OVER (
            PARTITION BY TerritoryName
            ORDER BY TotalSales DESC
        ) AS RankInTerritory
    FROM SalesByPerson
)
SELECT
    TerritoryName,
    SalesPersonName,
    TotalSales,
    RankInTerritory
FROM RankedSales
WHERE RankInTerritory <= 3
ORDER BY TerritoryName, RankInTerritory;
