SET QUOTED_IDENTIFIER ON
GO
SET ANSI_NULLS ON
GO

CREATE   PROCEDURE [dbo].[usp_GetCustomersByCountry]
    @Country NVARCHAR(100)
AS
BEGIN
    SET NOCOUNT ON;

    SELECT 
        c.CustomerID,
        p.FirstName,
        p.LastName,
        a.AddressLine1,
        a.City,
        sp.Name AS StateProvince,
        cr.Name AS CountryRegion
    FROM Sales.Customer AS c
    INNER JOIN Person.Person AS p ON c.PersonID = p.BusinessEntityID
    INNER JOIN Person.BusinessEntityAddress AS bea ON c.PersonID = bea.BusinessEntityID
    INNER JOIN Person.Address AS a ON bea.AddressID = a.AddressID
    INNER JOIN Person.StateProvince AS sp ON a.StateProvinceID = sp.StateProvinceID
    INNER JOIN Person.CountryRegion AS cr ON sp.CountryRegionCode = cr.CountryRegionCode
    WHERE cr.Name = @Country
    ORDER BY p.LastName, p.FirstName;
END;
GO
