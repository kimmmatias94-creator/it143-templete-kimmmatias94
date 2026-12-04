/*
Assignment: IT 143 - 6.2
Fun with Triggers
Step 8: Test Both Triggers
Author: mjm
*/

USE [EC_IT143_DA];
GO

DECLARE @TestCustomerID INT;

SELECT @TestCustomerID = MIN(CustomerID)
FROM dbo.t_w3_schools_customers;

BEGIN TRANSACTION;

-- Update a customer record to activate both triggers
UPDATE dbo.t_w3_schools_customers
SET City = City
WHERE CustomerID = @TestCustomerID;

-- Display the tracking information
SELECT
    CustomerID,
    CustomerName,
    City,
    LastModified,
    LastModifiedBy
FROM dbo.t_w3_schools_customers
WHERE CustomerID = @TestCustomerID;

-- Undo the test update
ROLLBACK TRANSACTION;
GO