# Enterprise Retail Data Warehouse ETL (SSIS)

A layered ETL solution built with SQL Server Integration Services that moves retail data from **Contoso RetailDW** into **RetailAnalyticsDW**, with data validation, business transformations, full and incremental loads, and execution logging.

## Architecture

```mermaid
flowchart LR
    A[(ContosoRetailDW)] --> B[staging]
    B --> C{Validation}
    C -->|valid| D[validated]
    C -->|rejected| E[errors.ValidationErrors]
    D --> F[Transformation / Full Load / Incremental Load]
    F --> G[(dw)]
```

**Tables:** FactSales, FactOnlineSales, FactInventory, DimCustomer, DimProduct, DimStore, DimDate

## SSIS Packages

| Package | Purpose |
|---|---|
| `Staging_Package` | Copies the source tables into `staging` without changes |
| `Validation_Package` | Splits valid and rejected rows |
| `Transformation_Package` | Initial enriched load into `dw` |
| `FullLoad_Package` | Truncates and reloads `dw` |
| `Incremental_Package` | Inserts new rows and updates changed rows |

## Data Quality

- **Mandatory fields:** keys must not be NULL
- **Numeric checks:** prices, costs and quantities must be valid
- **Business rules:** for example, `ReturnQuantity` cannot exceed `SalesQuantity`

Rejected rows are logged with the source table and reason. Testing confirmed that synthetic invalid rows were rejected, and found 385 rejected rows in the real `DimCustomer` data.

## Logging and Email Notifications

**Run log (`dbo.ETL_ExecutionLog`):** each package records its run here.

| Column | Description |
|---|---|
| LogID | Run identifier |
| PackageName | Package that ran |
| ExecutionDate, StartTime, EndTime | When it ran |
| Duration | Run time in seconds (computed) |
| TotalRecords, SuccessfulRecords, FailedRecords | Row counts |
| Status | Run status |

**Rejected records (`errors.ValidationErrors`):** one row per rejected record, with `RecordID`, `SourceTable`, `ErrorReason`, `PackageName` and `ErrorDate`.

**Email report:** the Staging, Validation, Full Load and Incremental packages use a C# Script Task to send a summary by Gmail SMTP when the run finishes, with total, successful and failed record counts. Details of rejected rows stay in `errors.ValidationErrors`. Set your own sender, recipient and credentials before running, and never commit passwords.

## Transformations

- **Metrics:** net sales, gross profit, profit margin, net returns value, inventory value
- **Classifications:** stock status, order size, store status, customer age group
- **Standardization:** proper case names, trimmed text, NULL handling
- **Audit columns:** `LoadDate`, `PackageName`, `ETLUser`, `BatchID`

## Incremental Load

The source has no reliable last-modified column, so changes are detected by primary key using a full cache Lookup. New keys are inserted, changed rows are updated with OLE DB Command, and unchanged rows are skipped. Deleted source rows are not handled.

## Getting Started

**Prerequisites:** SQL Server, the ContosoRetailDW sample database, Visual Studio with the SSIS extension.

1. Create the `RetailAnalyticsDW` database.
2. Run `SQL/Create_Staging_Tables.sql`, then `SQL/Create_Validated_Tables.sql`.
3. Create the `dw` tables and the `dbo.sp_LogStart` / `dbo.sp_LogEnd` procedures (scripts not yet in this repository).
4. Open `SSIS Package/RetailETL.dtproj` and update the connection strings.
5. Run Staging, Validation, then Transformation.
6. For later refreshes, run Staging, Validation, then Incremental Load (or Full Load).

The other scripts in `SQL/` insert test data and verify row counts. Full technical details are in `Report.docx`.

## Future Improvements

- Change Data Capture
- Power BI dashboards
- Scheduling with SQL Server Agent
- Include rejected record details in the email report
- Configurable connection strings and batch sizes
