# SQL Server Data Quality Pipeline

This project demonstrates a small SQL Server data engineering pipeline that loads messy raw order data, validates it, separates valid and invalid rows, logs each pipeline run, and exposes reporting views.

## Project Goals

- Simulate raw source data ingestion
- Validate raw text-based order data
- Convert valid rows into typed clean records
- Store invalid rows with rejection reasons
- Log each pipeline run
- Create reporting views for business and data quality analysis

## Architecture

raw_orders  
→ usp_ValidateRawOrders  
→ clean_orders / invalid_orders  
→ pipeline_run_log  
→ reporting views

## Main Components

### raw_orders
Staging table containing raw order data as text.

### clean_orders
Typed table containing validated order records.

### invalid_orders
Rejected records with rejection reasons.

### usp_ValidateRawOrders
Stored procedure that validates raw data, inserts clean rows, stores invalid rows, and logs the run.

### pipeline_run_log
Tracks each procedure execution, including row counts and status.

## Reporting Views

- vw_customer_order_summary
- vw_daily_sales_summary
- vw_rejected_orders_summary
- vw_pipeline_run_summary
- vw_data_quality_summary

## How to Run

1. Create the database.
2. Run `01_create_tables.sql`.
3. Run `02_insert_sample_raw_data.sql`.
4. Run `03_create_validation_procedure.sql`.
5. Run `04_create_reporting_views.sql`.
6. Run `05_run_pipeline_checks.sql`.

## Skills Demonstrated

- SQL Server
- Stored procedures
- Data validation
- TRY_CAST
- CTE-style validation logic
- Data quality checks
- Pipeline logging
- Reporting views

## Future Improvements

- Add Python CSV loading
- Add validation test queries
- Add batch/run IDs to track individual loads
- Add Power BI dashboard screenshots
- Add more advanced rejection reason handling