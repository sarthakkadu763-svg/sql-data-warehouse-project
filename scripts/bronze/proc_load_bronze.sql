
/*
===============================================================================
Script: Load Bronze Layer (Source -> Bronze)
===============================================================================
Purpose:
    Load raw CSV data into Bronze Layer tables.

    1. Truncate existing Bronze tables.
    2. Import CRM and ERP CSV files.
    3. Display loading status.
    4. Calculate execution time for each table.
    5. Calculate total batch execution time.

Database: MySQL 8.0
===============================================================================
*/

USE bronze;

-- =============================================================================
-- Start Batch
-- =============================================================================

SET @batch_start_time = NOW(6);

SELECT '================================================' AS Message;
SELECT 'Loading Bronze Layer' AS Message;
SELECT '================================================' AS Message;


-- =============================================================================
-- Loading CRM Tables
-- =============================================================================

SELECT '------------------------------------------------' AS Message;
SELECT 'Loading CRM Tables' AS Message;
SELECT '------------------------------------------------' AS Message;


-- =============================================================================
-- 1. Load crm_cust_info
-- =============================================================================

SET @start_time = NOW(6);

SELECT '>> Truncating Table: bronze.crm_cust_info' AS Message;

TRUNCATE TABLE bronze.crm_cust_info;

SELECT '>> Inserting Data Into: bronze.crm_cust_info' AS Message;

LOAD DATA LOCAL INFILE
'C:/Users/LENOVO/Documents/Developer/Data_Warehouse_Project/sql-data-warehouse-project/datasets/source_crm/cust_info.csv'
INTO TABLE bronze.crm_cust_info
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES;

SET @end_time = NOW(6);

SELECT CONCAT(
    '>> Load Duration: ',
    ROUND(TIMESTAMPDIFF(MICROSECOND, @start_time, @end_time) / 1000000, 3),
    ' seconds'
) AS Message;


-- =============================================================================
-- 2. Load crm_prd_info
-- =============================================================================

SET @start_time = NOW(6);

SELECT '>> Truncating Table: bronze.crm_prd_info' AS Message;

TRUNCATE TABLE bronze.crm_prd_info;

SELECT '>> Inserting Data Into: bronze.crm_prd_info' AS Message;

LOAD DATA LOCAL INFILE
'C:/Users/LENOVO/Documents/Developer/Data_Warehouse_Project/sql-data-warehouse-project/datasets/source_crm/prd_info.csv'
INTO TABLE bronze.crm_prd_info
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES;

SET @end_time = NOW(6);

SELECT CONCAT(
    '>> Load Duration: ',
    ROUND(TIMESTAMPDIFF(MICROSECOND, @start_time, @end_time) / 1000000, 3),
    ' seconds'
) AS Message;


-- =============================================================================
-- 3. Load crm_sales_details
-- =============================================================================

SET @start_time = NOW(6);

SELECT '>> Truncating Table: bronze.crm_sales_details' AS Message;

TRUNCATE TABLE bronze.crm_sales_details;

SELECT '>> Inserting Data Into: bronze.crm_sales_details' AS Message;

LOAD DATA LOCAL INFILE
'C:/Users/LENOVO/Documents/Developer/Data_Warehouse_Project/sql-data-warehouse-project/datasets/source_crm/sales_details.csv'
INTO TABLE bronze.crm_sales_details
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES;

SET @end_time = NOW(6);

SELECT CONCAT(
    '>> Load Duration: ',
    ROUND(TIMESTAMPDIFF(MICROSECOND, @start_time, @end_time) / 1000000, 3),
    ' seconds'
) AS Message;


-- =============================================================================
-- Loading ERP Tables
-- =============================================================================

SELECT '------------------------------------------------' AS Message;
SELECT 'Loading ERP Tables' AS Message;
SELECT '------------------------------------------------' AS Message;


-- =============================================================================
-- 4. Load erp_loc_a101
-- =============================================================================

SET @start_time = NOW(6);

SELECT '>> Truncating Table: bronze.erp_loc_a101' AS Message;

TRUNCATE TABLE bronze.erp_loc_a101;

SELECT '>> Inserting Data Into: bronze.erp_loc_a101' AS Message;

LOAD DATA LOCAL INFILE
'C:/Users/LENOVO/Documents/Developer/Data_Warehouse_Project/sql-data-warehouse-project/datasets/source_erp/loc_a101.csv'
INTO TABLE bronze.erp_loc_a101
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES;

SET @end_time = NOW(6);

SELECT CONCAT(
    '>> Load Duration: ',
    ROUND(TIMESTAMPDIFF(MICROSECOND, @start_time, @end_time) / 1000000, 3),
    ' seconds'
) AS Message;


-- =============================================================================
-- 5. Load erp_cust_az12
-- =============================================================================

SET @start_time = NOW(6);

SELECT '>> Truncating Table: bronze.erp_cust_az12' AS Message;

TRUNCATE TABLE bronze.erp_cust_az12;

SELECT '>> Inserting Data Into: bronze.erp_cust_az12' AS Message;

LOAD DATA LOCAL INFILE
'C:/Users/LENOVO/Documents/Developer/Data_Warehouse_Project/sql-data-warehouse-project/datasets/source_erp/cust_az12.csv'
INTO TABLE bronze.erp_cust_az12
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES;

SET @end_time = NOW(6);

SELECT CONCAT(
    '>> Load Duration: ',
    ROUND(TIMESTAMPDIFF(MICROSECOND, @start_time, @end_time) / 1000000, 3),
    ' seconds'
) AS Message;


-- =============================================================================
-- 6. Load erp_px_cat_g1v2
-- =============================================================================

SET @start_time = NOW(6);

SELECT '>> Truncating Table: bronze.erp_px_cat_g1v2' AS Message;

TRUNCATE TABLE bronze.erp_px_cat_g1v2;

SELECT '>> Inserting Data Into: bronze.erp_px_cat_g1v2' AS Message;

LOAD DATA LOCAL INFILE
'C:/Users/LENOVO/Documents/Developer/Data_Warehouse_Project/sql-data-warehouse-project/datasets/source_erp/px_cat_g1v2.csv'
INTO TABLE bronze.erp_px_cat_g1v2
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES;

SET @end_time = NOW(6);

SELECT CONCAT(
    '>> Load Duration: ',
    ROUND(TIMESTAMPDIFF(MICROSECOND, @start_time, @end_time) / 1000000, 3),
    ' seconds'
) AS Message;


-- =============================================================================
-- Batch Completed
-- =============================================================================

SET @batch_end_time = NOW(6);

SELECT '==========================================' AS Message;

SELECT 'Bronze Layer Loading Finished' AS Message;

SELECT CONCAT(
    '>> Total Load Duration: ',
    ROUND(
        TIMESTAMPDIFF(
            MICROSECOND,
            @batch_start_time,
            @batch_end_time
        ) / 1000000,
        3
    ),
    ' seconds'
) AS Message;

SELECT '==========================================' AS Message;


-- =============================================================================
-- Verify Loaded Records
-- =============================================================================

SELECT 'crm_cust_info' AS table_name, COUNT(*) AS total_rows
FROM bronze.crm_cust_info

UNION ALL

SELECT 'crm_prd_info', COUNT(*)
FROM bronze.crm_prd_info

UNION ALL

SELECT 'crm_sales_details', COUNT(*)
FROM bronze.crm_sales_details

UNION ALL

SELECT 'erp_loc_a101', COUNT(*)
FROM bronze.erp_loc_a101

UNION ALL

SELECT 'erp_cust_az12', COUNT(*)
FROM bronze.erp_cust_az12

UNION ALL

SELECT 'erp_px_cat_g1v2', COUNT(*)
FROM bronze.erp_px_cat_g1v2;
