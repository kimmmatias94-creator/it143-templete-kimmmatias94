
/*
Assignment: IT 143 - 6.2
Fun with Functions
Step 4: Research and Test a Solution
Author: mjm

Research:
LEFT returns characters from the beginning
of a string.

CHARINDEX finds the position of a space
between the first and last names.

The two functions can be combined to
extract the first name.

Reference:
https://learn.microsoft.com/en-us/sql/t-sql/functions/left-transact-sql

https://learn.microsoft.com/en-us/sql/t-sql/functions/charindex-transact-sql
*/

USE [EC_IT143_DA];
GO

-- Test the first-name extraction solution
SELECT
    ContactName,
    CHARINDEX(' ', ContactName) AS SpacePosition,
    LEFT(ContactName, CHARINDEX(' ', ContactName) - 1) AS FirstName
FROM dbo.t_w3_schools_customers
WHERE CHARINDEX(' ', ContactName) > 0;
GO
