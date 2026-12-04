
/*
Assignment: IT 143 - 6.2
Fun with Functions - Last Name
Step 7: Zero Results Expected Test
Author: mjm

Purpose:
Check whether the ad hoc query and user-defined
function return different last names.

Expected result:
Zero records if the function works correctly.
*/

USE [EC_IT143_DA];
GO

WITH LastNameComparison AS
(
    SELECT
        ContactName,

        RIGHT(
            ContactName,
            CHARINDEX(' ', REVERSE(ContactName)) - 1
        ) AS AdHocLastName,

        dbo.udf_get_last_name(ContactName) AS UDF_LastName

    FROM dbo.t_w3_schools_customers
    WHERE CHARINDEX(' ', ContactName) > 0
)
SELECT *
FROM LastNameComparison
WHERE AdHocLastName <> UDF_LastName;
GO
