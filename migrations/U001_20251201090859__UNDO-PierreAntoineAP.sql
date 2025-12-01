SET NUMERIC_ROUNDABORT OFF
GO
SET ANSI_PADDING, ANSI_WARNINGS, CONCAT_NULL_YIELDS_NULL, ARITHABORT, QUOTED_IDENTIFIER, ANSI_NULLS ON
GO
PRINT N'Removing schema binding from [HumanResources].[fn_Test6]'
GO
ALTER FUNCTION [HumanResources].[fn_Test6]()
RETURNS INT
AS
BEGIN
    RETURN HumanResources.fn_Test5()
END
GO
PRINT N'Removing schema binding from [HumanResources].[fn_Test5]'
GO
ALTER FUNCTION [HumanResources].[fn_Test5]()
RETURNS INT
AS
BEGIN
    RETURN HumanResources.fn_Test2()
END
GO
PRINT N'Removing schema binding from [HumanResources].[fn_Test3]'
GO
ALTER FUNCTION [HumanResources].[fn_Test3]()
RETURNS INT
AS
BEGIN
    RETURN HumanResources.fn_Test2()
END
GO
PRINT N'Dropping [HumanResources].[vw_Test]'
GO
DROP VIEW [HumanResources].[vw_Test]
GO
PRINT N'Dropping [dbo].[fn_Test]'
GO
DROP FUNCTION [dbo].[fn_Test]
GO
PRINT N'Dropping [HumanResources].[fn_Test6]'
GO
DROP FUNCTION [HumanResources].[fn_Test6]
GO
PRINT N'Dropping [HumanResources].[fn_Test5]'
GO
DROP FUNCTION [HumanResources].[fn_Test5]
GO
PRINT N'Dropping [HumanResources].[fn_Test3]'
GO
DROP FUNCTION [HumanResources].[fn_Test3]
GO
PRINT N'Dropping [HumanResources].[fn_Test2]'
GO
DROP FUNCTION [HumanResources].[fn_Test2]
GO

