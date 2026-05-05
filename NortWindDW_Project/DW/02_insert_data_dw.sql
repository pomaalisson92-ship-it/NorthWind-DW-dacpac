-- =========================
-- LIMPIEZA 
-- =========================
DELETE FROM FactVentas;
DELETE FROM DimTiempo;
DELETE FROM DimCliente;
DELETE FROM DimProducto;

-- =========================
-- DIM CLIENTE
-- =========================
INSERT INTO DimCliente (CustomerID, CompanyName, City, Country)
SELECT 
    CustomerID, 
    CompanyName, 
    City, 
    Country
FROM Northwind.dbo.Customers;

-- =========================
-- DIM PRODUCTO
-- =========================
INSERT INTO DimProducto (ProductID, ProductName, CategoryName, UnitPrice)
SELECT 
    p.ProductID, 
    p.ProductName, 
    c.CategoryName, 
    p.UnitPrice
FROM Northwind.dbo.Products p
JOIN Northwind.dbo.Categories c 
    ON p.CategoryID = c.CategoryID;

-- =========================
-- DIM TIEMPO
-- =========================
INSERT INTO DimTiempo (Fecha, Anio, Mes, Dia)
SELECT 
    Fecha,
    YEAR(Fecha),
    MONTH(Fecha),
    DAY(Fecha)
FROM (
    SELECT DISTINCT CAST(OrderDate AS DATE) AS Fecha
    FROM Northwind.dbo.Orders
    WHERE OrderDate IS NOT NULL
) t;

-- =========================
-- FACT VENTAS
-- =========================
INSERT INTO FactVentas (
    TiempoID, ClienteID, ProductoID,
    Cantidad, PrecioUnitario, Descuento, TotalVenta
)
SELECT 
    dt.TiempoID,
    dc.ClienteID,
    dp.ProductoID,
    od.Quantity,
    od.UnitPrice,
    od.Discount,
    (od.Quantity * od.UnitPrice * (1 - od.Discount)) AS TotalVenta
FROM Northwind.dbo.Orders o
JOIN Northwind.dbo.OrderDetails od 
    ON o.OrderID = od.OrderID
JOIN DimCliente dc 
    ON o.CustomerID = dc.CustomerID
JOIN DimProducto dp 
    ON od.ProductID = dp.ProductID
JOIN DimTiempo dt 
    ON CAST(o.OrderDate AS DATE) = dt.Fecha;