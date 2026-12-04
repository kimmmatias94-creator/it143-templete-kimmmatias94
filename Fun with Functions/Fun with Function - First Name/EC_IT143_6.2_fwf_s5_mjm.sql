
/*
Assignment: IT 143 - 6.2
Fun with Functions
Step 5: Create a User-Defined Scalar Function
Author: mjm

Purpose:
Create a function that extracts the first name
from a customer's ContactName.
*/

USE [EC_IT143_DA];
GO

CREATE OR ALTER FUNCTION dbo.udf_get_first_name
(
    @ContactName VARCHAR(100)
)
RETURNS VARCHAR(100)
AS
BEGIN
    DECLARE @FirstName VARCHAR(100);

    SET @FirstName =
        CASE
            WHEN CHARINDEX(' ', @ContactName) > 0
            THEN LEFT(@ContactName, CHARINDEX(' ', @ContactName) - 1)
            ELSE @ContactName
        END;

    RETURN @FirstName;
END;
GO

-- Test the function
SELECT
    ContactName,
    dbo.udf_get_first_name(ContactName) AS FirstName
FROM dbo.t_w3_schools_customers;
GO
