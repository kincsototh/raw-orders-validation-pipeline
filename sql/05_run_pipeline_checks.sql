USE [DE_practice]
GO

-- Run the validation pipeline
EXEC [dbo].[usp_ValidateRawOrders];
GO

-- Check clean validated rows
SELECT *
FROM [dbo].[clean_orders]
ORDER BY order_date, order_id;
GO

-- Check rejected rows with rejection reasons
SELECT *
FROM [dbo].[invalid_orders]
ORDER BY loaded_at, raw_order_id;
GO

-- Check pipeline run log
SELECT *
FROM [dbo].[pipeline_run_log]
ORDER BY run_id DESC;
GO

-- Customer-level reporting
SELECT *
FROM [dbo].[vw_customer_order_summary]
ORDER BY customer_id;
GO

-- Daily sales reporting
SELECT *
FROM [dbo].[vw_daily_sales_summary]
ORDER BY order_date;
GO

-- Rejection reason summary
SELECT *
FROM [dbo].[vw_rejected_orders_summary]
ORDER BY number_of_rejections DESC;
GO

-- Pipeline run summary
SELECT *
FROM [dbo].[vw_pipeline_run_summary]
ORDER BY run_id DESC;
GO

-- Data quality percentages
SELECT *
FROM [dbo].[vw_data_quality_summary]
ORDER BY run_id DESC;
GO