SELECT TOP 2 * FROM HumanResources.Employee
SELECT TOP 2 * FROM HumanResources.EmployeeDepartmentHistory
SELECT TOP 2 * FROM HumanResources.Department
SELECT TOP 2 * FROM HumanResources.EmployeePayHistory

SELECT D.[NAME], COUNT(EDH.DEPARTMENTID) [No. of Emp Count], AVG(EPH.RATE) AvgDeptPayRate, 
AVG(AVG(EPH.RATE)) OVER () [AVERAGE COMPANYWIDE],
(sum(eph.rate)/count(edh.departmentid)) [Average PayRate], (sum(eph.rate)/count(e.BusinessEntityID)) [Average PayRate By Company] FROM HumanResources.Department D
INNER JOIN HumanResources.EmployeeDepartmentHistory EDH ON EDH.DepartmentID = D.DepartmentID
INNER JOIN HumanResources.Employee E ON E.BusinessEntityID = EDH.BusinessEntityID
INNER JOIN HumanResources.EmployeePayHistory EPH ON EPH.BusinessEntityID = E.BusinessEntityID 
WHERE EDH.ENDDATE IS NULL

GROUP BY D.Name, EDH.DepartmentID


