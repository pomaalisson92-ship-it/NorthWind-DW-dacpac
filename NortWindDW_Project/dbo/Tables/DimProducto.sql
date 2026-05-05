CREATE TABLE [dbo].[DimProducto] (
    [ProductoID]   INT           IDENTITY (1, 1) NOT NULL,
    [ProductID]    INT           NULL,
    [ProductName]  NVARCHAR (40) NULL,
    [CategoryName] NVARCHAR (15) NULL,
    [UnitPrice]    MONEY         NULL,
    PRIMARY KEY CLUSTERED ([ProductoID] ASC)
);

