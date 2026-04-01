/*
Chapter 7 - Inventory Management System
SQL Server DDL + Sample Data
*/

SET NOCOUNT ON;
GO

IF DB_ID(N'Inventory') IS NULL
BEGIN
    CREATE DATABASE Inventory;
END
GO

USE Inventory;
GO

IF OBJECT_ID(N'dbo.InventoryMovements', N'U') IS NOT NULL DROP TABLE dbo.InventoryMovements;
IF OBJECT_ID(N'dbo.Line_Items', N'U') IS NOT NULL DROP TABLE dbo.Line_Items
IF OBJECT_ID(N'dbo.PurchaseOrders', N'U') IS NOT NULL DROP TABLE dbo.PurchaseOrders;
IF OBJECT_ID(N'dbo.Inventory', N'U') IS NOT NULL DROP TABLE dbo.Inventory;
IF OBJECT_ID(N'dbo.Suppliers', N'U') IS NOT NULL DROP TABLE dbo.Suppliers;
IF OBJECT_ID(N'dbo.Warehouses', N'U') IS NOT NULL DROP TABLE dbo.Warehouses;
IF OBJECT_ID(N'dbo.Products', N'U') IS NOT NULL DROP TABLE dbo.Products;
GO

CREATE TABLE dbo.Products
(
    ProductId        INT IDENTITY(1,1) NOT NULL
        CONSTRAINT PK_Products PRIMARY KEY,
    SKU              NVARCHAR(30) NOT NULL,
    ProductName      NVARCHAR(100) NOT NULL,
    Category         NVARCHAR(50) NOT NULL,
    UnitCost         DECIMAL(10,2) NOT NULL,
    Price            DECIMAL(10,2) NOT NULL,
    ReorderLevel     INT NOT NULL,
    IsActive         BIT NOT NULL CONSTRAINT DF_Products_IsActive DEFAULT (1),
    CreatedDate      DATE NOT NULL,
    CONSTRAINT UQ_Products_SKU UNIQUE (SKU),
    CONSTRAINT CK_Products_UnitCost CHECK (UnitCost >= 0),
    CONSTRAINT CK_Products_Price CHECK (Price >= 0),
    CONSTRAINT CK_Products_ReorderLevel CHECK (ReorderLevel >= 0)
);
GO

CREATE TABLE dbo.Warehouses
(
    WarehouseId      INT IDENTITY(1,1) NOT NULL
        CONSTRAINT PK_Warehouses PRIMARY KEY,
    WarehouseCode    NVARCHAR(20) NOT NULL,
    WarehouseName    NVARCHAR(100) NOT NULL,
    City             NVARCHAR(50) NOT NULL,
    StateProvince    NVARCHAR(50) NOT NULL,
    Country          NVARCHAR(50) NOT NULL,
	Location         NVARCHAR(150) NULL,
	Capacity         INT,
    IsActive         BIT NOT NULL CONSTRAINT DF_Warehouses_IsActive DEFAULT (1),
    CONSTRAINT UQ_Warehouses_Code UNIQUE (WarehouseCode)
);
GO

CREATE TABLE dbo.Suppliers
(
    SupplierId       INT IDENTITY(1,1) NOT NULL
        CONSTRAINT PK_Suppliers PRIMARY KEY,
    SupplierName     NVARCHAR(100) NOT NULL,
    ContactName      NVARCHAR(100) NULL,
    Email            NVARCHAR(255) NULL,
    Phone            NVARCHAR(30) NULL,
    IsActive         BIT NOT NULL CONSTRAINT DF_Suppliers_IsActive DEFAULT (1),
    CreatedDate      DATE NOT NULL
);
GO

CREATE TABLE dbo.Inventory
(
    InventoryId        INT IDENTITY(1,1) NOT NULL
        CONSTRAINT PK_Inventory PRIMARY KEY,
    ProductId          INT NOT NULL,
    WarehouseId        INT NOT NULL,
    QuantityOnHand     INT NOT NULL,
    QuantityReserved   INT NOT NULL,
	StockQuantity      INT,
	ReorderLevel       INT,
    LastCountDate      DATE NULL,
    CONSTRAINT FK_Inventory_Products
        FOREIGN KEY (ProductId) REFERENCES dbo.Products(ProductId),
    CONSTRAINT FK_Inventory_Warehouses
        FOREIGN KEY (WarehouseId) REFERENCES dbo.Warehouses(WarehouseId),
    CONSTRAINT UQ_Inventory_ProductWarehouse UNIQUE (ProductId, WarehouseId),
    CONSTRAINT CK_Inventory_OnHand CHECK (QuantityOnHand >= 0),
    CONSTRAINT CK_Inventory_Reserved CHECK (QuantityReserved >= 0)
);
GO

CREATE TABLE dbo.PurchaseOrders
(
    OrderId  INT IDENTITY(1001,1) NOT NULL
        CONSTRAINT PK_PurchaseOrders PRIMARY KEY,
    SupplierId       INT NOT NULL,
    WarehouseId      INT NOT NULL,
    OrderDate        DATE NOT NULL,
    ExpectedDate     DATE NULL,
    ReceivedDate     DATE NULL,
    Status           NVARCHAR(25) NOT NULL,
    TotalAmount      DECIMAL(12,2) NOT NULL,
    CONSTRAINT FK_PurchaseOrders_Suppliers
        FOREIGN KEY (SupplierId) REFERENCES dbo.Suppliers(SupplierId),
    CONSTRAINT FK_PurchaseOrders_Warehouses
        FOREIGN KEY (WarehouseId) REFERENCES dbo.Warehouses(WarehouseId),
    CONSTRAINT CK_PurchaseOrders_Status
        CHECK (Status IN (N'Draft', N'Submitted', N'Partially Received', N'Received', N'Cancelled')),
    CONSTRAINT CK_PurchaseOrders_TotalAmount CHECK (TotalAmount >= 0)
);
GO

CREATE TABLE dbo.Line_Items
(
    LineId INT IDENTITY(1,1) NOT NULL
        CONSTRAINT PK_PurchaseOrderLines PRIMARY KEY,
    OrderId     INT NOT NULL,
    ProductId           INT NOT NULL,
    Quantity            INT NOT NULL,
    ReceivedQuantity    INT NOT NULL,
    UnitCost            DECIMAL(10,2) NOT NULL,
    LineTotal           DECIMAL(12,2) NOT NULL,
    CONSTRAINT FK_PurchaseOrderLines_PurchaseOrders
        FOREIGN KEY (OrderId) REFERENCES dbo.PurchaseOrders(OrderId),
    CONSTRAINT FK_PurchaseOrderLines_Products
        FOREIGN KEY (ProductId) REFERENCES dbo.Products(ProductId),
    CONSTRAINT CK_PurchaseOrderLines_Ordered CHECK (Quantity > 0),
    CONSTRAINT CK_PurchaseOrderLines_Received CHECK (ReceivedQuantity >= 0),
    CONSTRAINT CK_PurchaseOrderLines_UnitCost CHECK (UnitCost >= 0),
    CONSTRAINT CK_PurchaseOrderLines_LineTotal CHECK (LineTotal >= 0)
);
GO

CREATE TABLE dbo.InventoryMovements
(
    MovementId        INT IDENTITY(1,1) NOT NULL
        CONSTRAINT PK_InventoryMovements PRIMARY KEY,
    ProductId         INT NOT NULL,
    WarehouseId       INT NOT NULL,
    MovementDate      DATETIME2(0) NOT NULL,
    MovementType      NVARCHAR(20) NOT NULL,
    QuantityChange    INT NOT NULL,
    ReferenceType     NVARCHAR(30) NULL,
    ReferenceId       INT NULL,
    Notes             NVARCHAR(500) NULL,
    CONSTRAINT FK_InventoryMovements_Products
        FOREIGN KEY (ProductId) REFERENCES dbo.Products(ProductId),
    CONSTRAINT FK_InventoryMovements_Warehouses
        FOREIGN KEY (WarehouseId) REFERENCES dbo.Warehouses(WarehouseId),
    CONSTRAINT CK_InventoryMovements_Type
        CHECK (MovementType IN (N'Receipt', N'Sale', N'Return', N'Adjustment', N'TransferIn', N'TransferOut', N'Damage'))
);
GO

CREATE INDEX IX_Inventory_ProductId ON dbo.Inventory(ProductId);
CREATE INDEX IX_Inventory_WarehouseId ON dbo.Inventory(WarehouseId);
CREATE INDEX IX_InventoryMovements_ProductDate ON dbo.InventoryMovements(ProductId, MovementDate);
CREATE INDEX IX_PurchaseOrders_Status ON dbo.PurchaseOrders(Status);
GO
GO
