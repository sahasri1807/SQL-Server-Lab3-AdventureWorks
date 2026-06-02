-- Task 5 — Inventory Procedure

CREATE OR ALTER PROCEDURE OperationalReporting.usp_GetInventoryAnalysis
(
    @ReorderThreshold INT
)
AS
BEGIN

    IF @ReorderThreshold < 0
    BEGIN
        PRINT 'Invalid threshold.';
        RETURN;
    END

    SELECT
        ProductID,
        Name AS ProductName,
        SafetyStockLevel,
        ReorderPoint
    FROM Production.Product
    WHERE ReorderPoint > @ReorderThreshold
    ORDER BY ReorderPoint DESC;

END;
GO



EXEC OperationalReporting.usp_GetInventoryAnalysis
    @ReorderThreshold = 500;



-- Task 8 Validation

SELECT OperationalReporting.ufn_GetFullName
(
    'John',
    'Smith'
);

SELECT *
FROM OperationalReporting.ufn_GetProductsByColor('Red')
ORDER BY ProductName;