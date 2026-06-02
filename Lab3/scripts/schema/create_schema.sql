-- Task 1 — Create Schema

USE AdventureWorks2022;
GO

IF NOT EXISTS (
    SELECT *
    FROM sys.schemas
    WHERE name = 'OperationalReporting'
)
BEGIN
    EXEC('CREATE SCHEMA OperationalReporting');
END;
GO