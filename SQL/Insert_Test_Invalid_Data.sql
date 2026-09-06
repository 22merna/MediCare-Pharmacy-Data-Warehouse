
INSERT INTO staging.FactSales
(
    SalesKey,
    DateKey,
    ChannelKey,
    StoreKey,
    ProductKey,
    PromotionKey,
    CurrencyKey,
    UnitCost,
    UnitPrice,
    SalesQuantity,
    ReturnQuantity,
    ReturnAmount,
    DiscountQuantity,
    DiscountAmount,
    TotalCost,
    SalesAmount
)
VALUES

-- 1) SalesKey و DateKey فاضيين
(NULL, NULL, 1, 100, 500, 1, 1,
 50.00, 100.00, 5, 0, 0, 0, 0, 250.00, 500.00),

-- 2) UnitPrice بالسالب
(9000001, '2024-01-01', 1, 100, 500, 1, 1,
 50.00, -20.00, 5, 0, 0, 0, 0, 250.00, -100.00),

-- 3) SalesQuantity بصفر
(9000002, '2024-01-02', 1, 100, 500, 1, 1,
 50.00, 100.00, 0, 0, 0, 0, 0, 0.00, 0.00),

-- 4) ReturnQuantity أكبر من SalesQuantity
(9000003, '2024-01-03', 1, 100, 500, 1, 1,
 50.00, 100.00, 5, 10, 1000.00, 0, 0, 250.00, 500.00),

-- 5) UnitCost بالسالب
(9000004, '2024-01-04', 1, 100, 500, 1, 1,
 -30.00, 100.00, 5, 0, 0, 0, 0, 250.00, 500.00);
GO

SELECT COUNT(*) AS TestInvalidRowsNow
FROM staging.FactSales
WHERE SalesKey IS NULL
   OR DateKey IS NULL
   OR ProductKey IS NULL
   OR StoreKey IS NULL
   OR CurrencyKey IS NULL
   OR UnitPrice <= 0
   OR UnitCost <= 0
   OR SalesQuantity <= 0
   OR ReturnQuantity < 0
   OR ReturnQuantity > SalesQuantity;
GO