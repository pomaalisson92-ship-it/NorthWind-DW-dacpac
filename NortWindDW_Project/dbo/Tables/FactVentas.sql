CREATE TABLE [dbo].[FactVentas] (
    [FactID]         INT        IDENTITY (1, 1) NOT NULL,
    [TiempoID]       INT        NULL,
    [ClienteID]      INT        NULL,
    [ProductoID]     INT        NULL,
    [Cantidad]       INT        NULL,
    [PrecioUnitario] MONEY      NULL,
    [Descuento]      FLOAT (53) NULL,
    [TotalVenta]     MONEY      NULL,
    PRIMARY KEY CLUSTERED ([FactID] ASC),
    FOREIGN KEY ([ClienteID]) REFERENCES [dbo].[DimCliente] ([ClienteID]),
    FOREIGN KEY ([ProductoID]) REFERENCES [dbo].[DimProducto] ([ProductoID]),
    FOREIGN KEY ([TiempoID]) REFERENCES [dbo].[DimTiempo] ([TiempoID])
);

