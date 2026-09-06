
SELECT
    'DimCustomer' AS TableName,
    (SELECT COUNT(*) FROM validated.DimCustomer) AS ValidatedCount,
    (SELECT COUNT(*) FROM dw.DimCustomer) AS DW_Count,
    CASE
        WHEN (SELECT COUNT(*) FROM validated.DimCustomer)
           = (SELECT COUNT(*) FROM dw.DimCustomer)
        THEN 'Match ✔'
        ELSE 'Mismatch ✘'
    END AS Status

UNION ALL

SELECT
    'DimProduct',
    (SELECT COUNT(*) FROM validated.DimProduct),
    (SELECT COUNT(*) FROM dw.DimProduct),
    CASE
        WHEN (SELECT COUNT(*) FROM validated.DimProduct)
           = (SELECT COUNT(*) FROM dw.DimProduct)
        THEN 'Match ✔'
        ELSE 'Mismatch ✘'
    END

UNION ALL

SELECT
    'DimStore',
    (SELECT COUNT(*) FROM validated.DimStore),
    (SELECT COUNT(*) FROM dw.DimStore),
    CASE
        WHEN (SELECT COUNT(*) FROM validated.DimStore)
           = (SELECT COUNT(*) FROM dw.DimStore)
        THEN 'Match ✔'
        ELSE 'Mismatch ✘'
    END

UNION ALL

SELECT
    'DimDate',
    (SELECT COUNT(*) FROM validated.DimDate),
    (SELECT COUNT(*) FROM dw.DimDate),
    CASE
        WHEN (SELECT COUNT(*) FROM validated.DimDate)
           = (SELECT COUNT(*) FROM dw.DimDate)
        THEN 'Match ✔'
        ELSE 'Mismatch ✘'
    END

UNION ALL

SELECT
    'FactSales',
    (SELECT COUNT(*) FROM validated.FactSales),
    (SELECT COUNT(*) FROM dw.FactSales),
    CASE
        WHEN (SELECT COUNT(*) FROM validated.FactSales)
           = (SELECT COUNT(*) FROM dw.FactSales)
        THEN 'Match ✔'
        ELSE 'Mismatch ✘'
    END

UNION ALL

SELECT
    'FactOnlineSales',
    (SELECT COUNT(*) FROM validated.FactOnlineSales),
    (SELECT COUNT(*) FROM dw.FactOnlineSales),
    CASE
        WHEN (SELECT COUNT(*) FROM validated.FactOnlineSales)
           = (SELECT COUNT(*) FROM dw.FactOnlineSales)
        THEN 'Match ✔'
        ELSE 'Mismatch ✘'
    END

UNION ALL

SELECT
    'FactInventory',
    (SELECT COUNT(*) FROM validated.FactInventory),
    (SELECT COUNT(*) FROM dw.FactInventory),
    CASE
        WHEN (SELECT COUNT(*) FROM validated.FactInventory)
           = (SELECT COUNT(*) FROM dw.FactInventory)
        THEN 'Match ✔'
        ELSE 'Mismatch ✘'
    END;