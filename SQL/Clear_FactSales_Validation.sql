
TRUNCATE TABLE validated.FactSales;
GO
DELETE FROM errors.ValidationErrors
WHERE SourceTable = 'FactSales';
GO


SELECT COUNT(*) AS ValidatedFactSalesNow
FROM validated.FactSales;
GO

SELECT COUNT(*) AS ErrorsFactSalesNow
FROM errors.ValidationErrors
WHERE SourceTable = 'FactSales';
GO