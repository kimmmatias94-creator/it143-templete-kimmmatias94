
/*
Assignment: IT 143 - 6.2
Fun with Triggers
Step 3: Research and Test a Solution
Author: mjm

Research:
GETDATE() returns the current date and time.
SUSER_NAME() returns the current SQL Server user name.

These functions will help track when a customer
record was modified and who modified it.

References:
https://learn.microsoft.com/en-us/sql/t-sql/functions/getdate-transact-sql

https://learn.microsoft.com/en-us/sql/t-sql/functions/suser-name-transact-sql
*/

USE [EC_IT143_DA];
GO

-- Test the current date and time
SELECT
    GETDATE() AS CurrentDateTime;
GO

-- Test the current SQL Server user
SELECT
    SUSER_NAME() AS CurrentServerUser;
GO

-- Check the customer records
SELECT TOP 5 *
FROM dbo.t_w3_schools_customers;
GO
