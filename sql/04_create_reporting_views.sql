USE [DE_practice]
GO

CREATE OR ALTER VIEW [dbo].[vw_customer_order_summary] AS
SELECT customer_id, COUNT(*) AS total_orders, SUM(amount) AS total_amount, AVG(amount) AS average_order_amount, MIN(order_date) AS first_order_date, MAX(order_date) AS last_order_date
FROM clean_orders
GROUP BY customer_id;
GO

CREATE OR ALTER VIEW [dbo].[vw_daily_sales_summary] AS 
SELECT order_date, COUNT(*) AS order_count, SUM(amount) AS total_sales_amount
FROM clean_orders
GROUP BY order_date;
GO

CREATE OR ALTER VIEW [dbo].[vw_data_quality_summary] AS
SELECT
    run_id,
    raw_row_count,
    clean_row_count,
    invalid_row_count,
    CAST(clean_row_count * 100.0 / NULLIF(raw_row_count, 0) AS DECIMAL(5,2)) AS clean_percentage,
    CAST(invalid_row_count * 100.0 / NULLIF(raw_row_count, 0) AS DECIMAL(5,2)) AS invalid_percentage,
    status,
    run_finished_at
FROM pipeline_run_log;
GO

CREATE OR ALTER VIEW [dbo].[vw_pipeline_run_summary] AS
SELECT
    run_id,
    procedure_name,
    run_started_at,
    run_finished_at,
    DATEDIFF(SECOND, run_started_at, run_finished_at) AS duration_seconds,
    raw_row_count,
    clean_row_count,
    invalid_row_count,
    status
FROM pipeline_run_log;
GO

CREATE OR ALTER VIEW [dbo].[vw_rejected_orders_summary] AS
SELECT rejection_reason, COUNT(rejection_reason) AS number_of_rejections
FROM invalid_orders
GROUP BY rejection_reason;
GO