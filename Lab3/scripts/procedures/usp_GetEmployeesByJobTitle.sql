-- Task 4 — Stored Procedure

CREATE OR ALTER PROCEDURE OperationalReporting.usp_GetEmployeesByJobTitle
(
    @JobTitle NVARCHAR(50),
    @MinVacationHours INT
)
AS
BEGIN

    IF @MinVacationHours < 0
    BEGIN
        PRINT 'Invalid vacation hours.';
        RETURN;
    END

    SELECT
        E.BusinessEntityID AS EmployeeID,
        P.FirstName + ' ' + P.LastName AS EmployeeFullName,
        E.JobTitle,
        E.VacationHours
    FROM HumanResources.Employee E
    INNER JOIN Person.Person P
        ON E.BusinessEntityID = P.BusinessEntityID
    WHERE E.JobTitle = @JobTitle
      AND E.VacationHours >= @MinVacationHours
    ORDER BY E.VacationHours DESC;

END;
GO


EXEC OperationalReporting.usp_GetEmployeesByJobTitle
    @JobTitle='Production Technician - WC60',
    @MinVacationHours=10;