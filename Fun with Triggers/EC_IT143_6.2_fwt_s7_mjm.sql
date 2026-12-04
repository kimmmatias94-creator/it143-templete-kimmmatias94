/*
Assignment: IT 143 - 6.2
Fun with Triggers
Step 7: Create LastModifiedBy Trigger
Author: mjm
*/

USE [EC_IT143_DA];
GO

-- Add the LastModifiedBy column if it does not exist
IF COL_LENGTH('dbo.t_w3_schools_customers', 'LastModifiedBy') IS NULL
BEGIN
    ALTER TABLE dbo.t_w3_schools_customers
    ADD LastModifiedBy VARCHAR(128) NULL;
END;
GO

-- Create a trigger to track the SQL Server user
CREATE OR ALTER TRIGGER dbo.trg_customers_LastModifiedBy
ON dbo.t_w3_schools_customers
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    -- Prevent the trigger from updating itself repeatedly
    IF UPDATE(LastModifiedBy)
        RETURN;

    UPDATE c
    SET LastModifiedBy = SUSER_NAME()
    FROM dbo.t_w3_schools_customers AS c
    INNER JOIN inserted AS i
        ON c.CustomerID = i.CustomerID;
END;
GO