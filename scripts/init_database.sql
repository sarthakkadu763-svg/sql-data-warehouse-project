/*
===============================================================================
Create Databases and Schemas
===============================================================================

Script Purpose:
    This script creates a new database named 'DataWarehouse' after checking
    if it already exists.

    If the database exists, it is dropped and recreated.

    Additionally, the script creates three separate databases (schemas)
    named 'bronze', 'silver', and 'gold' to represent the three layers
    of the Data Warehouse architecture.

    Note:
    Unlike SQL Server, MySQL treats SCHEMA and DATABASE as equivalent.
    Therefore, bronze, silver, and gold are created as independent
    databases rather than schemas inside 'DataWarehouse'.

WARNING:
    Running this script will drop the entire 'DataWarehouse' database
    if it exists. All data stored in that database will be permanently
    deleted.

    The bronze, silver, and gold databases will also be dropped and
    recreated, permanently deleting all their existing data.

    Proceed with caution and ensure you have proper backups before
    running this script.
===============================================================================
*/

-- Drop and recreate the DataWarehouse database
DROP DATABASE IF EXISTS DataWarehouse;

CREATE DATABASE DataWarehouse;

-- Drop existing Bronze, Silver, and Gold databases
DROP DATABASE IF EXISTS bronze;
DROP DATABASE IF EXISTS silver;
DROP DATABASE IF EXISTS gold;


-- Create Bronze Layer
CREATE DATABASE bronze;

-- Create Silver Layer
CREATE DATABASE silver;

-- Create Gold Layer
CREATE DATABASE gold;





