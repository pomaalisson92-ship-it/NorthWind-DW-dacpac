CREATE TABLE [dbo].[DimCliente] (
    [ClienteID]   INT           IDENTITY (1, 1) NOT NULL,
    [CustomerID]  NCHAR (5)     NULL,
    [CompanyName] NVARCHAR (40) NULL,
    [City]        NVARCHAR (15) NULL,
    [Country]     NVARCHAR (15) NULL,
    PRIMARY KEY CLUSTERED ([ClienteID] ASC)
);

