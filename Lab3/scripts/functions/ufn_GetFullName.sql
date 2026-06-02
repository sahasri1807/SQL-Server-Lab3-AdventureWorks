-- Task 6 — Scalar Function


CREATE OR ALTER FUNCTION OperationalReporting.ufn_GetFullName
(
    @FirstName NVARCHAR(50),
    @LastName NVARCHAR(50)
)
RETURNS NVARCHAR(150)
AS
BEGIN

    RETURN
        LTRIM(
            RTRIM(
                ISNULL(@FirstName,'') + ' ' +
                ISNULL(@LastName,'')
            )
        );

END;
GO



SELECT OperationalReporting.ufn_GetFullName
(
    'John',
    'Smith'
);