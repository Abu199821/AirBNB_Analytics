--Drop and recreate the 'DataWarehouse' database

IF EXISTS ( SELECT 1 FROM sys.databases WHERE name = 'AirBNB_Analytics')
BEGIN
    ALTER DATABASE AirBNB_Analytics SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE AirBNB_Analytics;
END;
GO 


-- Create the 'AirBNB_Analytics' database
CREATE DATABASE AirBNB_Analytics;
GO

USE AirBNB_Analytics;
GO


-- Create Schemas
CREATE SCHEMA bronze;
GO

CREATE SCHEMA silver;
GO

CREATE SCHEMA gold;
GO 

