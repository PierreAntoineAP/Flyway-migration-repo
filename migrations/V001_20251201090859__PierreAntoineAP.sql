SET NUMERIC_ROUNDABORT OFF
GO
SET ANSI_PADDING, ANSI_WARNINGS, CONCAT_NULL_YIELDS_NULL, ARITHABORT, QUOTED_IDENTIFIER, ANSI_NULLS ON
GO
PRINT N'Creating [HumanResources].[fn_Test2]'
GO
CREATE FUNCTION [HumanResources].[fn_Test2]()
RETURNS INT
WITH SCHEMABINDING
AS
BEGIN
    RETURN 1
END
GO
PRINT N'Creating [HumanResources].[fn_Test3]'
GO
CREATE FUNCTION [HumanResources].[fn_Test3]()
RETURNS INT
WITH SCHEMABINDING
AS
BEGIN
    RETURN HumanResources.fn_Test2()
END
GO
PRINT N'Creating [HumanResources].[fn_Test5]'
GO
CREATE FUNCTION [HumanResources].[fn_Test5]()
RETURNS INT
WITH SCHEMABINDING
AS
BEGIN
    RETURN HumanResources.fn_Test2()
END
GO
PRINT N'Creating [HumanResources].[fn_Test6]'
GO
CREATE FUNCTION [HumanResources].[fn_Test6]()
RETURNS INT
WITH SCHEMABINDING
AS
BEGIN
    RETURN HumanResources.fn_Test5()
END
GO
PRINT N'Creating [dbo].[fn_Test]'
GO
CREATE FUNCTION [dbo].[fn_Test]()
RETURNS INT
WITH SCHEMABINDING
AS
BEGIN
    RETURN 1
END
GO
PRINT N'Creating [HumanResources].[vw_Test]'
GO
CREATE VIEW [HumanResources].[vw_Test]
AS
SELECT dbo.fn_Test() AS Result
GO

