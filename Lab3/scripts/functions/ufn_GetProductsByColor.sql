-- Task 7 — Inline Table-Valued Function

CREATE FUNCTION OperationalReporting.ufn_GetProductsByColor
(
    @Color NVARCHAR(15)
)
RETURNS TABLE
AS
RETURN
(
    SELECT
        ProductID,
        Name AS ProductName,
        Color,
        ListPrice
    FROM Production.Product
    WHERE Color IS NOT NULL
      AND Color = @Color
);
GO





SELECT *
FROM OperationalReporting.ufn_GetProductsByColor('Red')
ORDER BY ProductName;