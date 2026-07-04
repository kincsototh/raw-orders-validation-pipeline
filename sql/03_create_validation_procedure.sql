USE [DE_practice]
GO

CREATE OR ALTER PROCEDURE [dbo].[usp_ValidateRawOrders]
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @run_started_at AS DATETIME = GETDATE();
    DELETE FROM clean_orders;
    DELETE FROM invalid_orders;
    INSERT INTO clean_orders (order_id, customer_id, order_date, amount, status, loaded_at)
    SELECT TRY_CAST (order_id AS INT),
           TRY_CAST (customer_id AS INT),
           TRY_CAST (order_date AS DATE),
           TRY_CAST (amount AS DECIMAL (10, 2)),
           status,
           loaded_at
    FROM   raw_orders
    WHERE  NULLIF (LTRIM(RTRIM(order_id)), '') IS NOT NULL
           AND TRY_CAST (order_id AS INT) IS NOT NULL
           AND NULLIF (LTRIM(RTRIM(customer_id)), '') IS NOT NULL
           AND TRY_CAST (customer_id AS INT) IS NOT NULL
           AND NULLIF (LTRIM(RTRIM(order_date)), '') IS NOT NULL
           AND TRY_CAST (order_date AS DATE) IS NOT NULL
           AND NULLIF (LTRIM(RTRIM(amount)), '') IS NOT NULL
           AND TRY_CAST (amount AS DECIMAL (10, 2)) IS NOT NULL
           AND NULLIF (LTRIM(RTRIM(status)), '') IS NOT NULL;
    INSERT INTO invalid_orders (raw_order_id, raw_customer_id, raw_order_date, raw_amount, raw_status, rejection_reason, loaded_at)
    SELECT order_id,
           customer_id,
           order_date,
           amount,
           status,
           CONCAT(CASE WHEN NULLIF (LTRIM(RTRIM(order_id)), '') IS NULL THEN 'order_id is empty; ' ELSE '' END, CASE WHEN NULLIF (LTRIM(RTRIM(order_id)), '') IS NOT NULL
                                                                                                                          AND TRY_CAST (order_id AS INT) IS NULL THEN 'invalid order_id; ' ELSE '' END, CASE WHEN NULLIF (LTRIM(RTRIM(customer_id)), '') IS NULL THEN 'customer_id is empty; ' ELSE '' END, CASE WHEN NULLIF (LTRIM(RTRIM(customer_id)), '') IS NOT NULL
                                                                                                                                                                                                                                                                                                                      AND TRY_CAST (customer_id AS INT) IS NULL THEN 'invalid customer_id; ' ELSE '' END, CASE WHEN NULLIF (LTRIM(RTRIM(order_date)), '') IS NULL THEN 'order_date is empty; ' ELSE '' END, CASE WHEN NULLIF (LTRIM(RTRIM(order_date)), '') IS NOT NULL
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      AND TRY_CAST (order_date AS DATE) IS NULL THEN 'invalid order_date; ' ELSE '' END, CASE WHEN NULLIF (LTRIM(RTRIM(amount)), '') IS NULL THEN 'amount is empty; ' ELSE '' END, CASE WHEN NULLIF (LTRIM(RTRIM(amount)), '') IS NOT NULL
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             AND TRY_CAST (amount AS DECIMAL (10, 2)) IS NULL THEN 'invalid amount; ' ELSE '' END, CASE WHEN NULLIF (LTRIM(RTRIM(status)), '') IS NULL THEN 'status is empty; ' ELSE '' END) AS rejection_reason,
           loaded_at
    FROM   raw_orders
    WHERE  TRY_CAST (order_id AS INT) IS NULL
           OR TRY_CAST (customer_id AS INT) IS NULL
           OR TRY_CAST (order_date AS DATE) IS NULL
           OR TRY_CAST (amount AS DECIMAL (10, 2)) IS NULL
           OR NULLIF(LTRIM(RTRIM(customer_id)), '') IS NULL
           OR NULLIF(LTRIM(RTRIM(status)), '') IS NULL;
    INSERT INTO pipeline_run_log (procedure_name, run_started_at, run_finished_at, raw_row_count, clean_row_count, invalid_row_count, status)
    SELECT 'usp_ValidateRawOrders',
           @run_started_at,
           GETDATE(),
           (SELECT COUNT(*)
            FROM   raw_orders),
           (SELECT COUNT(*)
            FROM   clean_orders),
           (SELECT COUNT(*)
            FROM   invalid_orders),
           'SUCCESS';
END
GO


