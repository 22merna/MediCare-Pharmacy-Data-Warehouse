USE RetailAnalyticsDW;
GO
-- 1) FactOnlineSales
INSERT INTO staging.FactOnlineSales
(OnlineSalesKey, DateKey, StoreKey, ProductKey, PromotionKey, CurrencyKey,
 CustomerKey, SalesOrderNumber, SalesOrderLineNumber, SalesQuantity, SalesAmount,
 ReturnQuantity, ReturnAmount, DiscountQuantity, DiscountAmount, TotalCost, UnitCost, UnitPrice)
VALUES
(99000001, '2024-03-01', 100, 500, 1, 1, 333, 'TEST-000001', 1, 2, 180.00, 0, 0, 0, 0, 80.00, 40.00, 90.00),
(99000002, '2024-03-02', 150, 620, 1, 1, 334, 'TEST-000002', 1, 1, 110.00, 0, 0, 0, 0, 55.00, 55.00, 110.00),
(99000003, '2024-03-03', 200, 730, 1, 1, 335, 'TEST-000003', 1, 3, 195.00, 0, 0, 0, 0, 90.00, 30.00, 65.00),
(99000004, '2024-03-04', 250, 840, 1, 1, 336, 'TEST-000004', 1, 1, 150.00, 0, 0, 0, 0, 70.00, 70.00, 150.00),
(99000005, '2024-03-05', 300, 950, 1, 1, 337, 'TEST-000005', 1, 4, 220.00, 0, 0, 0, 0, 100.00, 25.00, 55.00);
 
-- 2) FactInventory
INSERT INTO staging.FactInventory
(InventoryKey, DateKey, StoreKey, ProductKey, CurrencyKey,
 OnHandQuantity, OnOrderQuantity, SafetyStockQuantity, UnitCost, DaysInStock, MinDayOfSupply, MaxDayOfSupply)
VALUES
(99000001, '2024-03-01', 100, 500, 1, 20, 5, 10, 40.00, 15, 10, 30),
(99000002, '2024-03-02', 150, 620, 1, 15, 3, 8, 55.00, 20, 12, 35),
(99000003, '2024-03-03', 200, 730, 1, 25, 0, 12, 30.00, 10, 8, 25),
(99000004, '2024-03-04', 250, 840, 1, 30, 10, 15, 70.00, 25, 15, 40),
(99000005, '2024-03-05', 300, 950, 1, 18, 2, 9, 25.00, 18, 10, 28);
 
-- 3) DimCustomer
INSERT INTO staging.DimCustomer
(CustomerKey, GeographyKey, CustomerLabel, Title, FirstName, MiddleName, LastName,
 NameStyle, BirthDate, MaritalStatus, Suffix, Gender)
VALUES
(99000001, 680, 'TEST-000001', NULL, 'Test1', NULL, 'Customer1', 0, '1990-01-01', 'S', NULL, 'M'),
(99000002, 692, 'TEST-000002', NULL, 'Test2', NULL, 'Customer2', 0, '1985-05-15', 'M', NULL, 'F'),
(99000003, 493, 'TEST-000003', NULL, 'Test3', NULL, 'Customer3', 0, '1992-08-20', 'S', NULL, 'M'),
(99000004, 519, 'TEST-000004', NULL, 'Test4', NULL, 'Customer4', 0, '1988-11-30', 'M', NULL, 'F'),
(99000005, 706, 'TEST-000005', NULL, 'Test5', NULL, 'Customer5', 0, '1995-03-10', 'S', NULL, 'M');
 
-- 4) DimProduct
INSERT INTO staging.DimProduct
(ProductKey, ProductLabel, ProductName, ProductDescription, ProductSubcategoryKey,
 Manufacturer, BrandName, ClassID, ClassName, StyleID, StyleName)
VALUES
(99000001, 'TEST0001', 'Test Product 1', 'Test description 1', 1, 'Test Mfg', 'Test Brand', 1, 'Economy', 1, 'TestStyle1'),
(99000002, 'TEST0002', 'Test Product 2', 'Test description 2', 1, 'Test Mfg', 'Test Brand', 2, 'Regular', 1, 'TestStyle2'),
(99000003, 'TEST0003', 'Test Product 3', 'Test description 3', 1, 'Test Mfg', 'Test Brand', 1, 'Economy', 2, 'TestStyle3'),
(99000004, 'TEST0004', 'Test Product 4', 'Test description 4', 1, 'Test Mfg', 'Test Brand', 2, 'Regular', 1, 'TestStyle4'),
(99000005, 'TEST0005', 'Test Product 5', 'Test description 5', 1, 'Test Mfg', 'Test Brand', 1, 'Economy', 3, 'TestStyle5');
 
-- 5) DimStore
INSERT INTO staging.DimStore
(StoreKey, GeographyKey, StoreManager, StoreType, StoreName, StoreDescription,
 Status, OpenDate, CloseDate, EntityKey, ZipCode)
VALUES
(99000001, 693, 'Test Manager 1', 'Store', 'Test Store 1', 'Test Store 1 Desc', 'On', '2024-01-01', NULL, 900001, '99001'),
(99000002, 856, 'Test Manager 2', 'Store', 'Test Store 2', 'Test Store 2 Desc', 'On', '2024-01-02', NULL, 900002, '99002'),
(99000003, 424, 'Test Manager 3', 'Store', 'Test Store 3', 'Test Store 3 Desc', 'On', '2024-01-03', NULL, 900003, '99003'),
(99000004, 677, 'Test Manager 4', 'Store', 'Test Store 4', 'Test Store 4 Desc', 'On', '2024-01-04', NULL, 900004, '99004'),
(99000005, 575, 'Test Manager 5', 'Store', 'Test Store 5', 'Test Store 5 Desc', 'On', '2024-01-05', NULL, 900005, '99005');
 
-- 6) DimDate (المفتاح تاريخ، فاستخدمنا تواريخ مستقبلية غير موجودة أصلاً)
INSERT INTO staging.DimDate
(Datekey, FullDateLabel, DateDescription, CalendarYear, CalendarYearLabel,
 CalendarHalfYear, CalendarHalfYearLabel, CalendarQuarter, CalendarQuarterLabel,
 CalendarMonth, CalendarMonthLabel)
VALUES
('2030-01-01', '2030-01-01', '2030/01/01', 2030, 'Year 2030', 1, 'H1', 1, 'Q1', 1, 'January'),
('2030-01-02', '2030-01-02', '2030/01/02', 2030, 'Year 2030', 1, 'H1', 1, 'Q1', 1, 'January'),
('2030-01-03', '2030-01-03', '2030/01/03', 2030, 'Year 2030', 1, 'H1', 1, 'Q1', 1, 'January'),
('2030-01-04', '2030-01-04', '2030/01/04', 2030, 'Year 2030', 1, 'H1', 1, 'Q1', 1, 'January'),
('2030-01-05', '2030-01-05', '2030/01/05', 2030, 'Year 2030', 1, 'H1', 1, 'Q1', 1, 'January');
GO
 
SELECT 'FactOnlineSales' AS TableName, COUNT(*) AS NewRows FROM staging.FactOnlineSales WHERE OnlineSalesKey BETWEEN 99000001 AND 99000005
UNION ALL
SELECT 'FactInventory', COUNT(*) FROM staging.FactInventory WHERE InventoryKey BETWEEN 99000001 AND 99000005
UNION ALL
SELECT 'DimCustomer', COUNT(*) FROM staging.DimCustomer WHERE CustomerKey BETWEEN 99000001 AND 99000005
UNION ALL
SELECT 'DimProduct', COUNT(*) FROM staging.DimProduct WHERE ProductKey BETWEEN 99000001 AND 99000005
UNION ALL
SELECT 'DimStore', COUNT(*) FROM staging.DimStore WHERE StoreKey BETWEEN 99000001 AND 99000005
UNION ALL
SELECT 'DimDate', COUNT(*) FROM staging.DimDate WHERE Datekey BETWEEN '2030-01-01' AND '2030-01-05';
 