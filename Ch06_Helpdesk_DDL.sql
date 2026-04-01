/*
Chapter 6 - Help Desk Application
SQL Server DDL
*/

SET NOCOUNT ON;
GO

IF DB_ID(N'HelpDesk') IS NULL
BEGIN
    CREATE DATABASE HelpDesk;
END
GO

USE HelpDesk;
GO

IF OBJECT_ID(N'dbo.TicketUpdates', N'U') IS NOT NULL DROP TABLE dbo.TicketUpdates;
IF OBJECT_ID(N'dbo.Tickets', N'U') IS NOT NULL DROP TABLE dbo.Tickets;
IF OBJECT_ID(N'dbo.Priorities', N'U') IS NOT NULL DROP TABLE dbo.Priorities;
IF OBJECT_ID(N'dbo.Categories', N'U') IS NOT NULL DROP TABLE dbo.Categories;
IF OBJECT_ID(N'dbo.Employees', N'U') IS NOT NULL DROP TABLE dbo.Employees;
IF OBJECT_ID(N'dbo.Customers', N'U') IS NOT NULL DROP TABLE dbo.Customers;
GO

/*==============================================================
  Customers
==============================================================*/
CREATE TABLE dbo.Customers
(
    CustomerId        INT IDENTITY(1,1) NOT NULL
        CONSTRAINT PK_Customers PRIMARY KEY,
    FirstName         NVARCHAR(50) NOT NULL,
    LastName          NVARCHAR(50) NOT NULL,
    Email             NVARCHAR(255) NOT NULL,
    Phone             VARCHAR(35) NULL,
    CompanyName       NVARCHAR(100) NULL,
    CreatedDate       DATE NOT NULL,
    IsActive          BIT NOT NULL
        CONSTRAINT DF_Customers_IsActive DEFAULT (1)
);
GO

ALTER TABLE dbo.Customers
ADD CONSTRAINT UQ_Customers_Email UNIQUE (Email);
GO

/*==============================================================
  Employees
==============================================================*/
CREATE TABLE dbo.Employees
(
    EmployeeId        INT IDENTITY(1,1) NOT NULL
        CONSTRAINT PK_Employees PRIMARY KEY,
    FirstName         NVARCHAR(50) NOT NULL,
    LastName          NVARCHAR(50) NOT NULL,
    Email             NVARCHAR(255) NOT NULL,
    HireDate          DATE NOT NULL,
    IsActive          BIT NOT NULL
        CONSTRAINT DF_Employees_IsActive DEFAULT (1)
);
GO

ALTER TABLE dbo.Employees
ADD CONSTRAINT UQ_Employees_Email UNIQUE (Email);
GO

/*==============================================================
  Categories
==============================================================*/
CREATE TABLE dbo.Categories
(
    CategoryId        INT IDENTITY(1,1) NOT NULL
        CONSTRAINT PK_Categories PRIMARY KEY,
    CategoryName      NVARCHAR(50) NOT NULL,
    Description       NVARCHAR(500) NULL
);
GO

ALTER TABLE dbo.Categories
ADD CONSTRAINT UQ_Categories_CategoryName UNIQUE (CategoryName);
GO

/*==============================================================
  Priorities
==============================================================*/
CREATE TABLE dbo.Priorities
(
    PriorityId        INT IDENTITY(1,1) NOT NULL
        CONSTRAINT PK_Priorities PRIMARY KEY,
    PriorityName      NVARCHAR(20) NOT NULL,
    PriorityRank      INT NOT NULL,
    CONSTRAINT CK_Priorities_Rank CHECK (PriorityRank > 0),
    Description       NVARCHAR(500) NULL    
);
GO

ALTER TABLE dbo.Priorities
ADD CONSTRAINT UQ_Priorities_PriorityName UNIQUE (PriorityName);
GO

/*==============================================================
  Tickets
==============================================================*/
CREATE TABLE dbo.Tickets
(
    TicketId              INT IDENTITY(1001,1) NOT NULL
        CONSTRAINT PK_Tickets PRIMARY KEY,
    CustomerId            INT NOT NULL,
    AssignedEmployeeId    INT NULL,
    CategoryId            INT NOT NULL,
    PriorityId            INT NOT NULL,
    Subject               NVARCHAR(150) NOT NULL,
    Description           NVARCHAR(1000) NULL,
    CreatedDate           DATETIME2(0) NOT NULL,
    DueDate               DATETIME2(0) NULL,
    FirstResponseDate     DATETIME2(0) NULL,
    ClosedDate            DATETIME2(0) NULL,
    Status                NVARCHAR(25) NOT NULL,
    CONSTRAINT FK_Tickets_Customers
        FOREIGN KEY (CustomerId) REFERENCES dbo.Customers(CustomerId),
    CONSTRAINT FK_Tickets_Employees
        FOREIGN KEY (AssignedEmployeeId) REFERENCES dbo.Employees(EmployeeId),
    CONSTRAINT FK_Tickets_Categories
        FOREIGN KEY (CategoryId) REFERENCES dbo.Categories(CategoryId),
    CONSTRAINT FK_Tickets_Priorities
        FOREIGN KEY (PriorityId) REFERENCES dbo.Priorities(PriorityId),
    CONSTRAINT CK_Tickets_Status
        CHECK (Status IN (N'Open', N'In Progress', N'Pending Customer', N'Resolved', N'Closed', N'Cancelled'))
);
GO

/*==============================================================
  TicketUpdates
==============================================================*/
CREATE TABLE dbo.TicketUpdates
(
    TicketUpdateId        INT IDENTITY(1,1) NOT NULL
        CONSTRAINT PK_TicketUpdates PRIMARY KEY,
    TicketId              INT NOT NULL,
    UpdatedByType         NVARCHAR(20) NOT NULL,
    UpdatedById           INT NULL,
    UpdateDate            DATETIME2(0) NOT NULL,
    UpdateNote            NVARCHAR(1000) NULL,
    NewStatus             NVARCHAR(25) NULL,
    CONSTRAINT FK_TicketUpdates_Tickets
        FOREIGN KEY (TicketId) REFERENCES dbo.Tickets(TicketId),
    CONSTRAINT CK_TicketUpdates_ByType
        CHECK (UpdatedByType IN (N'Customer', N'Employee', N'System'))
);
GO

/*==============================================================
  Helpful indexes
==============================================================*/
CREATE INDEX IX_Tickets_AssignedEmployeeId_Status
    ON dbo.Tickets (AssignedEmployeeId, Status);

CREATE INDEX IX_Tickets_CustomerId
    ON dbo.Tickets (CustomerId);

CREATE INDEX IX_Tickets_CreatedDate
    ON dbo.Tickets (CreatedDate);

CREATE INDEX IX_Tickets_DueDate_Status
    ON dbo.Tickets (DueDate, Status);

CREATE INDEX IX_TicketUpdates_TicketId_UpdateDate
    ON dbo.TicketUpdates (TicketId, UpdateDate);
GO
GO
