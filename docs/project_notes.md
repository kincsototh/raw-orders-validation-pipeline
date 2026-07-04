# Project Notes

## Project Purpose

This project simulates a small SQL Server data quality pipeline. The goal is to take messy raw order data, validate it, separate valid and invalid records, log each pipeline run, and expose simple reporting views.

## Data Flow

raw_orders  
→ usp_ValidateRawOrders  
→ clean_orders / invalid_orders  
→ pipeline_run_log  
→ reporting views

## Tables

### raw_orders

This is the staging table. All columns are stored as text because raw source data is often not typed correctly when it first arrives.

Example issues:
- invalid dates
- invalid numeric values
- empty customer IDs
- empty statuses
- negative or malformed amounts

### clean_orders

This table contains only validated records. Data types are converted properly:

- order_id → INT
- customer_id → INT
- order_date → DATE
- amount → DECIMAL
- status → VARCHAR

### invalid_orders

This table stores rejected records. It keeps the original raw values and adds a rejection_reason column.

This is useful because rejected data should not just disappear. It should be reviewable.

### pipeline_run_log

This table logs every procedure execution.

It stores:
- procedure name
- run start time
- run finish time
- number of raw rows
- number of clean rows
- number of invalid rows
- run status

## Stored Procedure

### usp_ValidateRawOrders

This procedure performs the main validation pipeline.

Steps:
1. Clears previous clean and invalid outputs.
2. Reads data from raw_orders.
3. Inserts valid rows into clean_orders.
4. Inserts invalid rows into invalid_orders with rejection reasons.
5. Inserts a run summary into pipeline_run_log.

## Validation Rules

A row is considered valid if:

- order_id is not empty and can be converted to INT
- customer_id is not empty and can be converted to INT
- order_date is not empty and can be converted to DATE
- amount is not empty and can be converted to DECIMAL(10,2)
- status is not empty

Invalid rows are stored with one or more rejection reasons.

## Reporting Views

### vw_customer_order_summary

Shows customer-level order metrics:
- total orders
- total amount
- average order amount
- first order date
- last order date

### vw_daily_sales_summary

Shows daily sales metrics:
- order date
- order count
- total sales amount

### vw_rejected_orders_summary

Shows how many rows were rejected per rejection reason.

### vw_pipeline_run_summary

Shows pipeline execution information, including duration and row counts.

### vw_data_quality_summary

Shows clean and invalid percentages per pipeline run.

## Skills Demonstrated

- SQL Server table design
- Stored procedures
- Data validation
- TRY_CAST
- Handling invalid raw data
- Rejection reason tracking
- Pipeline logging
- Reporting views
- Data quality monitoring

## Possible Future Improvements

- Add stricter business rules, such as rejecting negative amounts
- Store multiple rejection reasons in a cleaner normalized format
- Add a source file name column to raw_orders
- Add batch_id/run_id to connect raw rows to a specific pipeline run
- Load the raw data from CSV using Python
- Add automated tests for row counts and validation rules
- Create a Power BI dashboard on top of the reporting views