-- Task 9 SQLCMD

:setvar ProductColor Red
:setvar MinPrice 1000

PRINT 'SQLCMD Product Report';

SELECT
    ProductID,
    Name,
    Color,
    ListPrice
FROM Production.Product
WHERE Color = '$(ProductColor)'
AND ListPrice > $(MinPrice)
ORDER BY ListPrice DESC;









