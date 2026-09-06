
CREATE SCHEMA validated;
GO

-- validated.FactSales
SELECT *
INTO validated.FactSales
FROM staging.FactSales
WHERE 1 = 0;
GO


-- validated.FactOnlineSales
SELECT *
INTO validated.FactOnlineSales
FROM staging.FactOnlineSales
WHERE 1 = 0;
GO


-- validated.FactInventory
SELECT *
INTO validated.FactInventory
FROM staging.FactInventory
WHERE 1 = 0;
GO


-- validated.DimCustomer
SELECT *
INTO validated.DimCustomer
FROM staging.DimCustomer
WHERE 1 = 0;
GO


-- validated.DimProduct
SELECT *
INTO validated.DimProduct
FROM staging.DimProduct
WHERE 1 = 0;
GO


-- validated.DimStore
SELECT *
INTO validated.DimStore
FROM staging.DimStore
WHERE 1 = 0;
GO


-- validated.DimDate
SELECT *
INTO validated.DimDate
FROM staging.DimDate
WHERE 1 = 0;
GO

