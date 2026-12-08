Select * 
INTO FactResellerSales_HP
FROM FactResellerSales

Select * 
from FactResellerSales_HP 
ORDER BY SalesOrderNumber

SELECT *
FROM FactResellerSales
ORDER BY SalesOrderNumber

CREATE NONCLUSTERED INDEX idx_FactReseller_CTA
ON FactResellerSales (CarrierTrackingNumber)

SELECT *
FROM FactResellerSales
WHERE CarrierTrackingNumber= '4911-403C-98';
 
SELECT
	P.EnglishProductName AS Productname,
	SUM(S.SalesAmount)as TotalSales
FROM FactResellerSales_HP AS S
JOIN DimProduct AS P
ON P.ProductKey=S.ProductKey
GROUP BY P.EnglishProductName

CREATE CLUSTERED COLUMNSTORE INDEX idx_FactResellerSalesHP
ON FactResellerSales_HP