/*
=============================================================
Create Database and Schemas
=============================================================
Script Purpose:
    This script creates a new database named 'DataWarehouse' after checking if it already exists.
    If the database exists, it is dropped and recreated. Additionally, the script sets up three schemas
    within the database: 'bronze', 'silver', and 'gold'.

WARNING:
    Running this script will drop the entire 'DataWarehouse' database if it exists.
    All data in the database will be permanently deleted. Proceed with caution
    and ensure you have proper backups before running this script.
*/

USE master;
GO

/* ============================================================================
   Script: Reset DataWarehouse Database
   Purpose: Drops an existing DataWarehouse database so a fresh build script
            can recreate it cleanly without "database in use" errors.
   Warning: WITH ROLLBACK IMMEDIATE terminates active sessions/transactions.
   ============================================================================ */

-- Only run the drop logic if 'DataWarehouse' already exists in system metadata
IF EXISTS (SELECT 1 FROM sys.databases WHERE name = 'DataWarehouse')
BEGIN
    -- Kick out other connections and roll back open transactions so DROP won't hang
    ALTER DATABASE DataWarehouse SET SINGLE_USER WITH ROLLBACK IMMEDIATE;

    -- Permanently remove the old database before recreating it
    DROP DATABASE DataWarehouse;
END;
GO -- Ends the batch so the drop completes before any next batch runs

-- Create the 'DataWarehouse' database
CREATE DATABASE DataWarehouse;
GO

USE DataWarehouse;
GO

-- Create Schemas
CREATE SCHEMA bronze;
GO

CREATE SCHEMA silver;
GO

CREATE SCHEMA gold;
GO
