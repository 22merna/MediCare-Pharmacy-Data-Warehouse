# Enterprise Retail Data Warehouse ETL

## Project Overview

This project implements an enterprise-level ETL solution using **SQL Server Integration Services (SSIS)** to extract, validate, transform, and load retail operational data from the Contoso Retail Data Warehouse into a dedicated analytical Data Warehouse named **RetailAnalyticsDW**.

The solution supports both Full Load and Incremental Load strategies and follows a layered architecture to ensure data quality, reliability, maintainability, and efficient analytical reporting.

## Business Problem

Operational retail data is usually transaction-oriented and not structured for analytical reporting.

This project addresses that challenge by building an ETL pipeline that:
- Extracts data from the source database.
- Validates data quality and business rules.
- Transforms and enriches records.
- Loads clean data into a dimensional Data Warehouse.
- Supports analytical reporting and dashboards.

## Architecture

The ETL pipeline consists of the following layers:

1. **Source Layer:** Contoso Retail Data Warehouse.
2. **Staging Layer:** Stores raw copies of source tables without applying business logic.
3. **Validation Layer:** Separates valid and invalid records based on data quality rules.
4. **Transformation Layer:** Applies business calculations, classifications, and standardization.
5. **Data Warehouse Layer:** Stores business-ready Fact and Dimension tables.
6. **Reporting Layer:** Provides data for analytical queries and BI dashboards.

## ETL Workflow

### 1. Staging Package
- Extracts data from the source database.
- Loads all seven source tables into the staging schema.
- Maintains a one-to-one copy of the source data.
- Does not apply business transformations.

### 2. Validation Package
- Checks mandatory fields and NULL values.
- Validates numeric fields such as prices, costs, and quantities.
- Applies business rules.
- Routes valid records to the validated schema.
- Logs rejected records into a centralized error table.

### 3. Transformation Package
- Performs financial calculations.
- Applies business classifications.
- Standardizes text fields and formats.
- Adds audit columns and metadata.
- Loads enriched records into the Data Warehouse.

### 4. Full Load Package
- Performs a complete refresh of the Data Warehouse.
- Truncates existing warehouse tables.
- Reloads all seven tables from the validated layer.

### 5. Incremental Load Package
- Loads only new and changed records.
- Uses Full Cache Lookup to detect existing records based on primary keys.
- Inserts new records using OLE DB Destination.
- Detects changed records using Conditional Split.
- Updates changed records using OLE DB Command.
- Skips unchanged records.

## Data Quality & Validation

The project implements three main validation categories:

- **Mandatory Fields:** Ensures required primary and foreign keys are not NULL.
- **Numeric Validation:** Checks that prices, costs, and quantities contain valid values.
- **Business Rules:** Ensures business conditions are satisfied, such as ReturnQuantity not exceeding SalesQuantity.

Rejected records are stored in a centralized `errors.ValidationErrors` table with details about the source table, record ID, error reason, package name, and rejection date.

## Business Transformations

### Financial Calculations
- Net Sales Amount
- Gross Profit
- Profit Margin Percentage
- Net Returns Value
- Inventory Value

### Business Classifications
- Stock Status
- Order Size
- Store Status
- Customer Age Group

### Data Standardization
- Proper Case formatting for customer names.
- Trimming leading and trailing spaces.
- Handling NULL values in optional attributes.

## Audit & Execution Logging

Each loaded warehouse record includes audit metadata:

- `LoadDate`
- `PackageName`
- `ETLUser`
- `BatchID`

An execution logging mechanism records package start time, end time, execution status, and duration in the `dbo.ETL_ExecutionLog` table.

## Technologies Used

- **SQL Server:** Database and Data Warehouse platform.
- **SSIS:** ETL development and orchestration.
- **OLE DB Source / Destination:** Data extraction and loading.
- **Lookup Transformation:** Incremental change detection.
- **Conditional Split:** Data validation and routing.
- **Derived Column:** Business calculations and audit columns.
- **OLE DB Command:** Updating changed records.
- **Execute SQL Task:** SQL execution and table management.

## Error Handling

Invalid records are isolated and logged instead of stopping the entire ETL pipeline.

The project also addresses common SSIS implementation challenges, including metadata caching, duplicate records, column name collisions, and incremental change detection.

## Testing & Verification

The solution was tested using:
- Synthetic invalid records to verify validation rules.
- Real source data to identify genuine data quality issues.
- New records to verify incremental inserts.
- Modified records to verify incremental updates.
- SQL queries to validate final warehouse record counts.

## Future Improvements

- Implement Change Data Capture (CDC) or streaming ingestion.
- Integrate Azure Data Factory or Azure Synapse Analytics.
- Connect Power BI for automated dashboards.
- Extend monitoring and alerting.
- Introduce configuration-driven ETL packages.

## Conclusion

This project delivers a complete enterprise ETL pipeline that transforms operational retail data into a reliable analytical Data Warehouse.

By combining data validation, business transformations, Full Load, Incremental Load, and execution logging, the solution provides a maintainable foundation for retail analytics and business intelligence.
