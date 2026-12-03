
USE AdventureWorks2022;
GO

-- ==========================================
-- W6.3 PERFORMANCE ANALYSIS
-- Student: MJM
-- ==========================================


-- QUERY 1: PERSON.ADDRESS
-- Find addresses in Bothell

SELECT *
FROM Person.Address
WHERE City = 'Bothell';
GO

-- INDEX 1: Improve searching by City

IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IX_Address_City'
    AND object_id = OBJECT_ID('Person.Address')
)
BEGIN
    CREATE NONCLUSTERED INDEX IX_Address_City
    ON Person.Address (City);
END;
GO


-- QUERY 2: PERSON.PERSON
-- Find people with MiddleName A

SELECT *
FROM Person.Person
WHERE MiddleName = 'A';
GO

-- INDEX 2: Improve searching by MiddleName

IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IX_Person_MiddleName'
    AND object_id = OBJECT_ID('Person.Person')
)
BEGIN
    CREATE NONCLUSTERED INDEX IX_Person_MiddleName
    ON Person.Person (MiddleName)
    INCLUDE (
        PersonType,
        NameStyle,
        Title,
        FirstName,
        LastName,
        Suffix,
        EmailPromotion,
        AdditionalContactInfo,
        Demographics,
        rowguid,
        ModifiedDate
    );
END;
GO
