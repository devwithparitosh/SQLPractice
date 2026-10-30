--UNIQUE INDEXES
/* Syntax:- 
		CREATE UNIQUE [CLUSTERED | NONCLUSTERED] [CLOUMNSTORE]
		INDEX [idx_NAME] 
		ON TABLE_NAME[COL1,COL2]; */

SELECT *
FROM Sales.Products

CREATE UNIQUE NONCLUSTERED INDEX idx_Products_Category
ON Sales.Products(Category)        -- it throw an error because it contain the duplicates value in the table already

CREATE UNIQUE NONCLUSTERED INDEX idx_Products_Product
ON Sales.Products(Product);        -- it doesn't contain duplicate value 

INSERT INTO Sales.Products (ProductID, Product) VALUES (106,'Caps');
-- The statement has been terminated.


-- Filtered Index :- An index thts includes inly rows meeting the specified conditions.
  CREATE NONCLUSTERED INDEX idx_Customers_Country
  ON Sales.Customers (Country)
  WHERE Country = 'USA';

  SELECT * 
  FROM Sales.Customers
  WHERE Country='USA';        -- Filtered index is used 

  SELECT * 
  FROM Sales.Customers
  where Country='Germany';   -- Filtered index is not used at this time because it not include the value.

