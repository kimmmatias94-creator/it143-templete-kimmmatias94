
/*
Assignment: IT 143 - 6.2
Fun with Functions - Last Name
Step 4: Research and Test a Solution
Author: mjm

Research:
REVERSE changes the order of characters.
CHARINDEX finds the position of a space
in the reversed contact name.
RIGHT extracts the last name.

References:
https://learn.microsoft.com/en-us/sql/t-sql/functions/right-transact-sql

https://learn.microsoft.com/en-us/sql/t-sql/functions/reverse-transact-sql

https://learn.microsoft.com/en-us/sql/t-sql/functions/charindex-transact-sql
*/

USE [EC_IT143_DA];
GO

-- Test the last-name extraction solution
SELECT
    ContactName,
    REVERSE(ContactName) AS ReversedName,
    CHARINDEX(' ', REVERSE(ContactName)) AS SpacePosition,
    RIGHT(
        ContactName,
        CHARINDEX(' ', REVERSE(ContactName)) - 1
    ) AS LastName
FROM dbo.t_w3_schools_customers
WHERE CHARINDEX(' ', ContactName) > 0;
GO
