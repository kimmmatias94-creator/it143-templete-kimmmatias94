
/*
Assignment: IT 143 - 6.2
Fun with Functions - Last Name
Step 5: Create a User-Defined Scalar Function
Author: mjm

Purpose:
Create a function that extracts the last name
from a customer's ContactName.
*/

USE [EC_IT143_DA];
GO

CREATE OR ALTER FUNCTION dbo.udf_get_last_name
(
    @ContactName VARCHAR(100)
)
RETURNS VARCHAR(100)
AS
BEGIN
    DECLARE @LastName VARCHAR(100);

    SET @LastName =
        CASE
            WHEN CHARINDEX(' ', @ContactName) > 0
            THEN RIGHT(
                @ContactName,
                CHARINDEX(' ', REVERSE(@ContactName)) - 1
            )
            ELSE @ContactName
        END;

    RETURN @LastName;
END;
GO

-- Test the function
SELECT
    ContactName,
    dbo.udf_get_last_name(ContactName) AS LastName
FROM dbo.t_w3_schools_customers;
GO
