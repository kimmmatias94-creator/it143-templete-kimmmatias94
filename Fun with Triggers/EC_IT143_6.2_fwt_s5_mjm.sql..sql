/*
Assignment: IT 143 - 6.2
Fun with Triggers
Step 5: Test the LastModified Trigger
Author: mjm
*/

USE [EC_IT143_DA];
GO

DECLARE @TestCustomerID INT;

SELECT @TestCustomerID = MIN(CustomerID)
FROM dbo.t_w3_schools_customers;

BEGIN TRANSACTION;

-- Update one customer record to activate the trigger
UPDATE dbo.t_w3_schools_customers
SET City = City
WHERE CustomerID = @TestCustomerID;

-- Check whether the trigger recorded the date and time
SELECT
    CustomerID,
    CustomerName,
    City,
    LastModified
FROM dbo.t_w3_schools_customers
WHERE CustomerID = @TestCustomerID;

-- Undo the test update
ROLLBACK TRANSACTION;
GO