/*SQL HINTS*/

USE SalesDB;

SELECT 
	O.Sales,
	C.Country
FROM Sales.Orders O
LEFT JOIN Sales.Customers C  -- WITH (FORCESEEK)     -- FORCE SQL TO TO SEEK ALGO NOT TO SCAN
ON O.CustomerID=C.CustomerID
OPTION (HASH JOIN)