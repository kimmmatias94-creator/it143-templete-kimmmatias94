
/*
Assignment: IT 143 - 6.2
Fun with Functions
Step 3: Create an Ad Hoc SQL Query
Author: mjm

Purpose:
Extract the first name from the ContactName column.
*/

USE [EC_IT143_DA];
GO

SELECT
    ContactName,
    LEFT(ContactName, CHARINDEX(' ', ContactName) - 1) AS FirstName
FROM dbo.t_w3_schools_customers
WHERE CHARINDEX(' ', ContactName) > 0;
GO
