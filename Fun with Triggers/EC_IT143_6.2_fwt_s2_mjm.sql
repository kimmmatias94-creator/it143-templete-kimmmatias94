
/*
Assignment: IT 143 - 6.2
Fun with Triggers
Step 2: Begin Creating an Answer
Author: mjm

Current progress:
I want to track when a database record
was last modified.

Next logical step:
I need to examine my existing tables and
identify a suitable table for the trigger.
*/

USE [EC_IT143_DA];
GO

-- Examine existing tables and their columns
SELECT
    TABLE_NAME,
    COLUMN_NAME,
    DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
ORDER BY TABLE_NAME, ORDINAL_POSITION;
GO
