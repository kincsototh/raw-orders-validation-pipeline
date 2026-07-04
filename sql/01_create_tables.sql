USE DE_Practice;
GO

DROP TABLE IF EXISTS dbo.invalid_orders;
DROP TABLE IF EXISTS dbo.clean_orders;
DROP TABLE IF EXISTS dbo.pipeline_run_log;
DROP TABLE IF EXISTS dbo.raw_orders;
GO

CREATE TABLE dbo.raw_orders (
    order_id VARCHAR(20) NULL,
    customer_id VARCHAR(20) NULL,
    order_date VARCHAR(20) NULL,
    amount VARCHAR(20) NULL,
    status VARCHAR(50) NULL,
    loaded_at DATETIME NULL DEFAULT GETDATE()
);
GO

CREATE TABLE dbo.clean_orders (
    order_id INT NOT NULL PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    amount DECIMAL(10, 2) NOT NULL,
    status VARCHAR(50) NOT NULL,
    loaded_at DATETIME NULL
);
GO

CREATE TABLE dbo.invalid_orders (
    raw_order_id VARCHAR(20) NULL,
    raw_customer_id VARCHAR(20) NULL,
    raw_order_date VARCHAR(20) NULL,
    raw_amount VARCHAR(20) NULL,
    raw_status VARCHAR(50) NULL,
    rejection_reason VARCHAR(255) NULL,
    loaded_at DATETIME NULL
);
GO

CREATE TABLE dbo.pipeline_run_log (
    run_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    procedure_name VARCHAR(100) NULL,
    run_started_at DATETIME NULL,
    run_finished_at DATETIME NULL,
    raw_row_count INT NULL,
    clean_row_count INT NULL,
    invalid_row_count INT NULL,
    status VARCHAR(20) NULL
);
GO