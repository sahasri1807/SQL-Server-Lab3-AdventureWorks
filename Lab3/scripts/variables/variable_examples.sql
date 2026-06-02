-- Task 2 — Variables

USE AdventureWorks2022;
GO

DECLARE @JobTitle NVARCHAR(50);
DECLARE @MinVacationHours INT;
DECLARE @SafetyStockThreshold INT;

SET @JobTitle = 'Design Engineer';
SET @MinVacationHours = 40;
SET @SafetyStockThreshold = 500;

PRINT 'Employee Report';
PRINT '---------------';

SELECT
    E.BusinessEntityID AS EmployeeID,
    P.FirstName,
    P.LastName,
    E.JobTitle,
    E.VacationHours
FROM HumanResources.Employee E
INNER JOIN Person.Person P
    ON E.BusinessEntityID = P.BusinessEntityID
WHERE E.JobTitle = @JobTitle
AND E.VacationHours > @MinVacationHours;

PRINT 'Product Report';
PRINT '--------------';

SELECT
    ProductID,
    Name,
    SafetyStockLevel
FROM Production.Product
WHERE SafetyStockLevel > @SafetyStockThreshold;





-- Task 3 — IF ELSE

DECLARE @SalesAmount DECIMAL(10,2);

SET @SalesAmount = 3500;

IF @SalesAmount < 1000
BEGIN
    PRINT 'Low Sales';
END
ELSE IF @SalesAmount BETWEEN 1000 AND 5000
BEGIN
    PRINT 'Medium Sales';
END
ELSE
BEGIN
    PRINT 'High Sales';
END;