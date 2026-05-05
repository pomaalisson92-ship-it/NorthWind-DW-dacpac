CREATE TABLE [dbo].[DimTiempo] (
    [TiempoID] INT  IDENTITY (1, 1) NOT NULL,
    [Fecha]    DATE NULL,
    [Anio]     INT  NULL,
    [Mes]      INT  NULL,
    [Dia]      INT  NULL,
    PRIMARY KEY CLUSTERED ([TiempoID] ASC)
);

