
/*
Assignment: IT 143 - 6.2
Fun with Functions
Step 2: Begin Creating an Answer
Author: mjm

Current progress:
I need to find a way to separate the first name
from the customer's contact name.

Next logical step:
I will examine the customer table and use SQL
string functions to extract the first name.
*/

USE EC_IT143_DA;
GO

-- The next step is to examine the customer data.
SELECT TOP 10
    ContactName
FROM dbo.t_w3_schools_customers;
GO
