
/*
Assignment: IT 143 - 6.2
Fun with Functions - Last Name
Step 6: Compare UDF Results to Ad Hoc Query Results
Author: mjm

Purpose:
Compare the original SQL query with the
user-defined function.
*/

USE [EC_IT143_DA];
GO

SELECT
    ContactName,

    -- Original ad hoc query
    RIGHT(
        ContactName,
        CHARINDEX(' ', REVERSE(ContactName)) - 1
    ) AS AdHocLastName,

    -- User-defined function
    dbo.udf_get_last_name(ContactName) AS UDF_LastName

FROM dbo.t_w3_schools_customers
WHERE CHARINDEX(' ', ContactName) > 0;
GO
