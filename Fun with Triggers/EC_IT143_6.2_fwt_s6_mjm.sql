/*
Assignment: IT 143 - 6.2
Fun with Triggers
Step 6: Next Question
Author: mjm

Question:
How can I automatically track the SQL Server user
who last modified a customer record?

Answer:
I can use the SUSER_NAME() function inside an
AFTER UPDATE trigger to record the current
SQL Server user in a LastModifiedBy column.
*/

USE [EC_IT143_DA];
GO

-- Check the current SQL Server user
SELECT SUSER_NAME() AS CurrentServerUser;
GO

-- Check the customer table
SELECT TOP 5 *
FROM dbo.t_w3_schools_customers;
GO