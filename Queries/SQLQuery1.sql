SELECT TOP 5 SubTotal,* FROM sales.SalesOrderHeader
SELECT TOP 5 * FROM SALES.SalesPerson
SELECT TOP 5 * FROM SALES.SalesTerritory
SELECT TOP 5 * FROM PERSON.Person 


SELECT TOP 3,TotalDue, * FROM SALES.SalesOrderHeader GROUP BY TerritoryID

SELECT ST.NAME AS TERRITORYNAME, P.FirstName + P.LastName [SALESMAN NAME],
SUM(SOH.SUBTOTAL), COUNT(SOH.SALESPERSONid) 
FROM   Sales.SalesOrderHeader  soh
JOIN   Sales.SalesPerson       sp  ON sp.BusinessEntityID = soh.SalesPersonID
JOIN   Sales.SalesTerritory    st  ON st.TerritoryID     = soh.TerritoryID
JOIN   Person.Person           p   ON p.BusinessEntityID  = sp.BusinessEntityID
GROUP BY 
ST.Name, P.FirstName, P.LastName, SOH.TerritoryID, SOH.SubTotal
HAVING COUNT(DISTINCT SOH.SalesPersonID) > =2

use AdventureWorks2022


--GROUP BY ST.TerritoryID, SOH.SubTotal, ST.NAME HAVING SUM(SOH.SUBTOTAL)>0
