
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

(9000005, '2024-02-01', 1, 100, 500, 1, 1,
 40.00, 90.00, 3, 0, 0, 0, 0, 120.00, 270.00),

(9000006, '2024-02-02', 2, 150, 620, 1, 1,
 55.00, 110.00, 2, 0, 0, 0, 0, 110.00, 220.00),

(9000007, '2024-02-03', 1, 200, 730, 1, 1,
 30.00, 65.00, 4, 0, 0, 0, 0, 120.00, 260.00),

(9000008, '2024-02-04', 3, 250, 840, 1, 1,
 70.00, 150.00, 1, 0, 0, 0, 0, 70.00, 150.00),

(9000009, '2024-02-05', 1, 300, 950, 1, 1,
 25.00, 55.00, 5, 0, 0, 0, 0, 125.00, 275.00),

(9000010, '2024-02-06', 2, 100, 500, 1, 1,
 40.00, 90.00, 2, 0, 0, 0, 0, 80.00, 180.00);
GO

SELECT COUNT(*) AS NewRowsInStaging
FROM staging.FactSales
WHERE SalesKey BETWEEN 9000005 AND 9000010;
GO


SELECT COUNT(*) AS SameRowsInDW_ShouldBeZero
FROM dw.FactSales
WHERE SalesKey BETWEEN 9000005 AND 9000010;
GO