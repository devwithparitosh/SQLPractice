-- HEap
SELECT *
INTO FatInternetSales_hp
FROM FactInternetSales;

-- RowStore
SELECT *
INTO FactInternetSales_RS
FROM FatInternetSales

CREATE CLUSTERED INDEX idx_FactInternetSales_RS_PK
ON FactInternetSales_RS (SalesOrderNumber, SalesOrderLineNumber);

--ColumnStore
SELECT *
INTO FactInternetSales_CS
FROM FactInternetSales;

CREATE CLUSTERED COLUMNSTORE INDEX idx_FactInternetSales_CS_PK
ON FactInternetSales_CS;