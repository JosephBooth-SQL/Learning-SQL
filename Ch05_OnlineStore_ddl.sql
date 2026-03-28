/* =========================================================
   Chapter 5 – Online Store Database
   Target platform: SQL Server
   Source split from uploaded script
   ========================================================= */

SET NOCOUNT ON;
GO

IF DB_ID(N'OnlineStore') IS NULL
BEGIN
    CREATE DATABASE OnlineStore;
END
GO

USE OnlineStore;
GO

IF OBJECT_ID(N'dbo.Payments', N'U') IS NOT NULL DROP TABLE dbo.Payments;
IF OBJECT_ID(N'dbo.OrderItems', N'U') IS NOT NULL DROP TABLE dbo.OrderItems;
IF OBJECT_ID(N'dbo.Orders', N'U') IS NOT NULL DROP TABLE dbo.Orders;
IF OBJECT_ID(N'dbo.Products', N'U') IS NOT NULL DROP TABLE dbo.Products;
IF OBJECT_ID(N'dbo.Customers', N'U') IS NOT NULL DROP TABLE dbo.Customers;
GO

CREATE TABLE dbo.Customers
(
    CustomerId        INT IDENTITY(1,1) NOT NULL
        CONSTRAINT PK_Customers PRIMARY KEY,
    FirstName         NVARCHAR(50) NOT NULL,
    LastName          NVARCHAR(50) NOT NULL,
    Email             NVARCHAR(255) NOT NULL,
    PhoneNumber       NVARCHAR(25) NULL,
    RegistrationDate  DATE NOT NULL,
    IsActive          BIT NOT NULL
        CONSTRAINT DF_Customers_IsActive DEFAULT (1),
    CreatedDate       DATETIME2(0) NOT NULL
        CONSTRAINT DF_Customers_CreatedDate DEFAULT (SYSDATETIME())
);
GO

ALTER TABLE dbo.Customers
ADD CONSTRAINT UQ_Customers_Email UNIQUE (Email);
GO

CREATE TABLE dbo.Products
(
    ProductId         INT IDENTITY(1,1) NOT NULL
        CONSTRAINT PK_Products PRIMARY KEY,
    ProductName       NVARCHAR(100) NOT NULL,
    CategoryName      NVARCHAR(50) NOT NULL,
    UnitPrice         DECIMAL(10,2) NOT NULL,
    IsActive          BIT NOT NULL
        CONSTRAINT DF_Products_IsActive DEFAULT (1),
    CreatedDate       DATE NOT NULL,
    CONSTRAINT CK_Products_UnitPrice
        CHECK (UnitPrice >= 0)
);
GO

CREATE TABLE dbo.Orders
(
    OrderId           INT IDENTITY(1,1) NOT NULL
        CONSTRAINT PK_Orders PRIMARY KEY,
    CustomerId        INT NOT NULL,
    OrderDate         DATETIME2(0) NOT NULL,
    OrderStatus       NVARCHAR(20) NOT NULL,
    TotalAmount       DECIMAL(12,2) NOT NULL
        CONSTRAINT DF_Orders_TotalAmount DEFAULT (0),
    Notes             NVARCHAR(500) NULL,
    CONSTRAINT FK_Orders_Customers
        FOREIGN KEY (CustomerId) REFERENCES dbo.Customers(CustomerId),
    CONSTRAINT CK_Orders_OrderStatus
        CHECK (OrderStatus IN (N'Pending', N'Paid', N'Shipped', N'Cancelled')),
    CONSTRAINT CK_Orders_TotalAmount
        CHECK (TotalAmount >= 0)
);
GO

CREATE TABLE dbo.OrderItems
(
    OrderItemId       INT IDENTITY(1,1) NOT NULL
        CONSTRAINT PK_OrderItems PRIMARY KEY,
    OrderId           INT NOT NULL,
    ProductId         INT NOT NULL,
    Quantity          INT NOT NULL,
    UnitPrice         DECIMAL(10,2) NOT NULL,
    LineTotal         DECIMAL(12,2) NOT NULL,
    CONSTRAINT FK_OrderItems_Orders
        FOREIGN KEY (OrderId) REFERENCES dbo.Orders(OrderId),
    CONSTRAINT FK_OrderItems_Products
        FOREIGN KEY (ProductId) REFERENCES dbo.Products(ProductId),
    CONSTRAINT CK_OrderItems_Quantity
        CHECK (Quantity > 0),
    CONSTRAINT CK_OrderItems_UnitPrice
        CHECK (UnitPrice >= 0),
    CONSTRAINT CK_OrderItems_LineTotal
        CHECK (LineTotal >= 0)
);
GO

CREATE TABLE dbo.Payments
(
    PaymentId             INT IDENTITY(1,1) NOT NULL
        CONSTRAINT PK_Payments PRIMARY KEY,
    OrderId               INT NOT NULL,
    PaymentDate           DATETIME2(0) NOT NULL,
    Amount                DECIMAL(12,2) NOT NULL,
    PaymentMethod         NVARCHAR(20) NOT NULL,
    TransactionReference  NVARCHAR(50) NULL,
    CONSTRAINT FK_Payments_Orders
        FOREIGN KEY (OrderId) REFERENCES dbo.Orders(OrderId),
    CONSTRAINT CK_Payments_Amount
        CHECK (Amount >= 0),
    CONSTRAINT CK_Payments_Method
        CHECK (PaymentMethod IN (N'CreditCard', N'PayPal', N'GiftCard'))
);
GO

CREATE INDEX IX_Customers_RegistrationDate
    ON dbo.Customers (RegistrationDate);

CREATE INDEX IX_Orders_CustomerId_OrderDate
    ON dbo.Orders (CustomerId, OrderDate);

CREATE INDEX IX_OrderItems_OrderId
    ON dbo.OrderItems (OrderId);

CREATE INDEX IX_OrderItems_ProductId
    ON dbo.OrderItems (ProductId);

CREATE INDEX IX_Payments_OrderId
    ON dbo.Payments (OrderId);
GO
