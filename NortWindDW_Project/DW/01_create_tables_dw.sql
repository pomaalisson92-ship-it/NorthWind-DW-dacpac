-- DIMENSION TIEMPO
CREATE TABLE DimTiempo (
    TiempoID INT IDENTITY(1,1) PRIMARY KEY,
    Fecha DATE,
    Anio INT,
    Mes INT,
    Dia INT
);

-- DIMENSION CLIENTE
CREATE TABLE DimCliente (
    ClienteID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID NCHAR(5),
    CompanyName NVARCHAR(40),
    City NVARCHAR(15),
    Country NVARCHAR(15)
);

-- DIMENSION PRODUCTO
CREATE TABLE DimProducto (
    ProductoID INT IDENTITY(1,1) PRIMARY KEY,
    ProductID INT,
    ProductName NVARCHAR(40),
    CategoryName NVARCHAR(15),
    UnitPrice MONEY
);

-- TABLA DE HECHOS
CREATE TABLE FactVentas (
    FactID INT IDENTITY(1,1) PRIMARY KEY,

    TiempoID INT,
    ClienteID INT,
    ProductoID INT,

    Cantidad INT,
    PrecioUnitario MONEY,
    Descuento FLOAT,
    TotalVenta MONEY,

    FOREIGN KEY (TiempoID) REFERENCES DimTiempo(TiempoID),
    FOREIGN KEY (ClienteID) REFERENCES DimCliente(ClienteID),
    FOREIGN KEY (ProductoID) REFERENCES DimProducto(ProductoID)
);