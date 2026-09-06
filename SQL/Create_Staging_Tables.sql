CREATE SCHEMA staging;
GO

CREATE SCHEMA errors;
GO


-- Staging: FactSales
CREATE TABLE staging.FactSales (
    SalesKey         INT,
    DateKey          DATETIME,
    ChannelKey       INT,
    StoreKey         INT,
    ProductKey       INT,
    PromotionKey     INT,
    CurrencyKey      INT,
    UnitCost         DECIMAL(18,4),
    UnitPrice        DECIMAL(18,4),
    SalesQuantity    INT,
    ReturnQuantity   INT,
    ReturnAmount     DECIMAL(18,4) NULL,
    DiscountQuantity INT NULL,
    DiscountAmount   DECIMAL(18,4) NULL,
    TotalCost        DECIMAL(18,4) NULL,
    SalesAmount      DECIMAL(18,4) NULL
);
GO


-- Staging: FactOnlineSales
CREATE TABLE staging.FactOnlineSales (
    OnlineSalesKey       INT,
    DateKey              DATETIME,
    StoreKey             INT,
    ProductKey           INT,
    PromotionKey         INT,
    CurrencyKey          INT,
    CustomerKey          INT,
    SalesOrderNumber     NVARCHAR(50),
    SalesOrderLineNumber INT,
    SalesQuantity        INT,
    SalesAmount          DECIMAL(18,4),
    ReturnQuantity       INT NULL,
    ReturnAmount         DECIMAL(18,4) NULL,
    DiscountQuantity     INT NULL,
    DiscountAmount       DECIMAL(18,4) NULL,
    TotalCost            DECIMAL(18,4) NULL,
    UnitCost             DECIMAL(18,4) NULL,
    UnitPrice            DECIMAL(18,4) NULL
);
GO


-- Staging: FactInventory
CREATE TABLE staging.FactInventory (
    InventoryKey        INT,
    DateKey             DATETIME,
    StoreKey            INT,
    ProductKey          INT,
    CurrencyKey         INT,
    OnHandQuantity      INT,
    OnOrderQuantity     INT,
    SafetyStockQuantity INT,
    UnitCost            DECIMAL(18,4),
    DaysInStock         INT,
    MinDayOfSupply      INT NULL,
    MaxDayOfSupply      INT NULL
);
GO


-- Staging: DimCustomer
CREATE TABLE staging.DimCustomer (
    CustomerKey   INT,
    GeographyKey  INT,
    CustomerLabel NVARCHAR(50),
    Title         NVARCHAR(20) NULL,
    FirstName     NVARCHAR(50),
    MiddleName    NVARCHAR(50) NULL,
    LastName      NVARCHAR(50),
    NameStyle     BIT NULL,
    BirthDate     DATE NULL,
    MaritalStatus NVARCHAR(5) NULL,
    Suffix        NVARCHAR(10) NULL,
    Gender        NVARCHAR(5) NULL
);
GO


-- Staging: DimProduct
CREATE TABLE staging.DimProduct (
    ProductKey            INT,
    ProductLabel          NVARCHAR(50),
    ProductName           NVARCHAR(200),
    ProductDescription    NVARCHAR(400) NULL,
    ProductSubcategoryKey INT NULL,
    Manufacturer          NVARCHAR(100) NULL,
    BrandName             NVARCHAR(100) NULL,
    ClassID               NVARCHAR(10) NULL,
    ClassName             NVARCHAR(50) NULL,
    StyleID               NVARCHAR(10) NULL,
    StyleName             NVARCHAR(50) NULL
);
GO


-- Staging: DimStore
CREATE TABLE staging.DimStore (
    StoreKey         INT,
    GeographyKey     INT,
    StoreManager     NVARCHAR(100) NULL,
    StoreType        NVARCHAR(50) NULL,
    StoreName        NVARCHAR(200),
    StoreDescription NVARCHAR(400) NULL,
    Status           NVARCHAR(10) NULL,
    OpenDate         DATETIME NULL,
    CloseDate        DATETIME NULL,
    EntityKey        INT NULL,
    ZipCode          NVARCHAR(20) NULL
);
GO


-- Staging: DimDate
CREATE TABLE staging.DimDate (
    DateKey               DATETIME,
    FullDateLabel         NVARCHAR(20),
    DateDescription       NVARCHAR(50) NULL,
    CalendarYear          INT,
    CalendarYearLabel     NVARCHAR(20) NULL,
    CalendarHalfYear      INT NULL,
    CalendarHalfYearLabel NVARCHAR(20) NULL,
    CalendarQuarter       INT NULL,
    CalendarQuarterLabel  NVARCHAR(20) NULL,
    CalendarMonth         INT NULL,
    CalendarMonthLabel    NVARCHAR(20) NULL
);
GO


/* =========================================================
   جدول الأخطاء
   ========================================================= */

CREATE TABLE errors.ValidationErrors (
    ErrorID     INT IDENTITY(1,1) PRIMARY KEY,
    RecordID    NVARCHAR(50),
    SourceTable NVARCHAR(100),
    ErrorReason NVARCHAR(500),
    PackageName NVARCHAR(100) NULL,
    ErrorDate   DATETIME DEFAULT GETDATE()
);
GO

CREATE TABLE dbo.ETL_ExecutionLog (
    LogID             INT IDENTITY(1,1) PRIMARY KEY,
    PackageName       NVARCHAR(100),
    ExecutionDate     DATE,
    StartTime         DATETIME,
    EndTime           DATETIME NULL,
    Duration          AS DATEDIFF(SECOND, StartTime, EndTime),
    TotalRecords      INT NULL,
    SuccessfulRecords INT NULL,
    FailedRecords     INT NULL,
    Status            NVARCHAR(20) NULL
);
GO










