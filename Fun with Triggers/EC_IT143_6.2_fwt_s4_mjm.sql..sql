/*
Assignment: IT 143 - 6.2
Fun with Triggers
Step 4: Create an AFTER UPDATE Trigger
Author: mjm
*/

USE [EC_IT143_DA];
GO

-- Add the LastModified column if it does not already exist
IF COL_LENGTH('dbo.t_w3_schools_customers', 'LastModified') IS NULL
BEGIN
    ALTER TABLE dbo.t_w3_schools_customers
    ADD LastModified DATETIME2(0) NULL;
END;
GO

-- Create a trigger to track the last modified date and time
CREATE OR ALTER TRIGGER dbo.trg_customers_LastModified
ON dbo.t_w3_schools_customers
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    -- Prevent the trigger from repeatedly updating itself
    IF UPDATE(LastModified)
        RETURN;

    UPDATE c
    SET LastModified = SYSDATETIME()
    FROM dbo.t_w3_schools_customers AS c
    INNER JOIN inserted AS i
        ON c.CustomerID = i.CustomerID;
END;
GO