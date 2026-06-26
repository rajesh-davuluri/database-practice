SELECT TOP 5 * FROM Production.Product
--Name, ListPrice, ProductSubcategoryID
SELECT TOP 5 * FROM Production.ProductSubcategory
--ProductSubcategoryID, Name, ProductCategoryID
SELECT TOP 5 * FROM Production.ProductCategory
--ProductCategoryID, Name

SELECT P.[Name], PSC.[Name], P.LISTPRICE FROM Production.[PRODUCT] P
INNER JOIN PRODUCTION.[ProductSubcategory] PSC ON PSC.ProductSubcategoryID = P.ProductSubcategoryID
INNER JOIN PRODUCTION.[PRODUCTCATEGORY] PC ON PC.PRODUCTCATEGORYID = PSC.PRODUCTCATEGORYID
WHERE P.LISTPRICE > 0.00 AND PC.NAME='BIKES'
ORDER BY P.LISTPRICE DESC
----
SELECT TOP 5 * FROM SALES.SalesOrderHeader

SELECT Year(SOH.ORDERDATE)   as Year, Month(SOH.ORDERDATE)   as Month,
DATENAME(month, OrderDate)         AS MonthName,
SUM(SUBTOTAL) MONTHLYSALES
FROM SALES.SalesOrderHeader SOH
GROUP BY 
        YEAR(OrderDate),
        MONTH(OrderDate),
        DATENAME(month, OrderDate)
ORDER BY 1,2 ASC

