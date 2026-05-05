# Proyecto Northwind DW (Data Warehouse + DACPAC)

## Dominio del negocio

El proyecto se basa en el dominio de **ventas comerciales**, utilizando la base de datos Northwind como sistema transaccional (OLTP). Este sistema gestiona información relacionada con clientes, pedidos, productos y categorías.

## Alcance del sistema

El objetivo es diseñar un Data Warehouse (DW) que permita analizar las ventas desde diferentes perspectivas, facilitando la toma de decisiones.

## Entidades principales (OLTP)

* Customers (Clientes)
* Orders (Pedidos)
* OrderDetails (Detalle de pedidos)
* Products (Productos)
* Categories (Categorías)

## Relaciones

* Un cliente puede realizar muchos pedidos.
* Un pedido puede contener varios productos.
* Cada producto pertenece a una categoría.

## Modelo Data Warehouse

Se implementó un modelo dimensional tipo **estrella**, compuesto por:

* **Tabla de hechos:**

  * FactVentas (contiene métricas de ventas)

* **Tablas de dimensiones:**

  * DimCliente
  * DimProducto
  * DimTiempo

Este modelo permite analizar las ventas por cliente, producto y tiempo de manera eficiente.

---

## Modelo del sistema

### 🔹 Diagrama OLTP
![ER Northwind](Diagrams/ER_Northwind.png)

### 🔹 Modelo Estrella (DW)
![DW Modelo Estrella](Diagrams/DW_Modelo_Estrella.png)

---

## ⚙️ Tecnologías utilizadas

- SQL Server
- SQL Server Management Studio (SSMS)
- Visual Studio (SQL Server Database Project)
- GitHub

---

## Archivos del proyecto

- `DW/01_create_tables_dw.sql` → creación de tablas del DW
- `DW/02_insert_data_dw.sql` → carga de datos
- `NortWindDW_Project/` → proyecto Visual Studio
- `Diagrams/` → diagramas del modelo
- `.dacpac` → paquete de despliegue

---

## Cómo ejecutar el proyecto

1. Ejecutar `01_create_tables_dw.sql`
2. Ejecutar `02_insert_data_dw.sql`
3. Abrir proyecto en Visual Studio
4. Compilar solución para generar `.dacpac`

---