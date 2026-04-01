/*
Ch08_HotelReservations_Clean_DDL.sql
Cleaned-up Chapter 8 – Hotel Reservations
SQL Server DDL
*/

SET NOCOUNT ON;
GO

IF DB_ID(N'HotelReservations') IS NULL
BEGIN
    CREATE DATABASE HotelReservations;
END
GO

USE HotelReservations;
GO

IF OBJECT_ID(N'dbo.ServiceCharges', N'U') IS NOT NULL DROP TABLE dbo.ServiceCharges;
IF OBJECT_ID(N'dbo.Payments', N'U') IS NOT NULL DROP TABLE dbo.Payments;
IF OBJECT_ID(N'dbo.ReservationGuests', N'U') IS NOT NULL DROP TABLE dbo.ReservationGuests;
IF OBJECT_ID(N'dbo.Reservations', N'U') IS NOT NULL DROP TABLE dbo.Reservations;
IF OBJECT_ID(N'dbo.Rooms', N'U') IS NOT NULL DROP TABLE dbo.Rooms;
IF OBJECT_ID(N'dbo.Services', N'U') IS NOT NULL DROP TABLE dbo.Services;
IF OBJECT_ID(N'dbo.RoomTypes', N'U') IS NOT NULL DROP TABLE dbo.RoomTypes;
IF OBJECT_ID(N'dbo.Guests', N'U') IS NOT NULL DROP TABLE dbo.Guests;
GO

/*==============================================================
  Guests
==============================================================*/
CREATE TABLE dbo.Guests
(
    GuestId             INT IDENTITY(1,1) NOT NULL
        CONSTRAINT PK_Guests PRIMARY KEY,
    FirstName           NVARCHAR(50) NOT NULL,
    LastName            NVARCHAR(50) NOT NULL,
    Email               NVARCHAR(255) NOT NULL,
    Phone               NVARCHAR(30) NULL,
    Country             NVARCHAR(60) NOT NULL,
    LoyaltyTier         NVARCHAR(20) NOT NULL,
    RegistrationDate    DATE NOT NULL,
    CONSTRAINT UQ_Guests_Email UNIQUE (Email),
    CONSTRAINT CK_Guests_LoyaltyTier
        CHECK (LoyaltyTier IN (N'Standard', N'Silver', N'Gold', N'Platinum'))
);
GO

/*==============================================================
  RoomTypes
==============================================================*/
CREATE TABLE dbo.RoomTypes
(
    RoomTypeId          INT IDENTITY(1,1) NOT NULL
        CONSTRAINT PK_RoomTypes PRIMARY KEY,
    TypeName            NVARCHAR(20) NOT NULL,
    MaxOccupancy        INT NOT NULL,
    BaseRate            DECIMAL(10,2) NOT NULL,
    CONSTRAINT UQ_RoomTypes_TypeName UNIQUE (TypeName),
    CONSTRAINT CK_RoomTypes_TypeName
        CHECK (TypeName IN (N'Standard', N'Deluxe', N'Suite')),
    CONSTRAINT CK_RoomTypes_MaxOccupancy
        CHECK (MaxOccupancy > 0),
    CONSTRAINT CK_RoomTypes_BaseRate
        CHECK (BaseRate >= 0)
);
GO

/*==============================================================
  Rooms
==============================================================*/
CREATE TABLE dbo.Rooms
(
    RoomId              INT IDENTITY(1,1) NOT NULL
        CONSTRAINT PK_Rooms PRIMARY KEY,
    RoomTypeId          INT NOT NULL,
    RoomNumber          NVARCHAR(10) NOT NULL,
    FloorNumber         INT NOT NULL,
    HasOceanView        BIT NOT NULL
        CONSTRAINT DF_Rooms_HasOceanView DEFAULT (0),
    Status              NVARCHAR(20) NOT NULL,
    CONSTRAINT UQ_Rooms_RoomNumber UNIQUE (RoomNumber),
    CONSTRAINT FK_Rooms_RoomTypes
        FOREIGN KEY (RoomTypeId) REFERENCES dbo.RoomTypes(RoomTypeId),
    CONSTRAINT CK_Rooms_FloorNumber
        CHECK (FloorNumber > 0),
    CONSTRAINT CK_Rooms_Status
        CHECK (Status IN (N'Available', N'Occupied', N'Maintenance', N'Out of Service'))
);
GO

/*==============================================================
  Services
==============================================================*/
CREATE TABLE dbo.Services
(
    ServiceId           INT IDENTITY(1,1) NOT NULL
        CONSTRAINT PK_Services PRIMARY KEY,
    ServiceName         NVARCHAR(100) NOT NULL,
    ServiceType         NVARCHAR(30) NOT NULL,
    Rate                DECIMAL(10,2) NOT NULL,
    Description         NVARCHAR(500) NULL,
    CONSTRAINT UQ_Services_ServiceName UNIQUE (ServiceName),
    CONSTRAINT CK_Services_ServiceType
        CHECK (ServiceType IN (N'Dining', N'Wellness', N'Transport', N'Convenience', N'Entertainment')),
    CONSTRAINT CK_Services_Rate
        CHECK (Rate >= 0)
);
GO

/*==============================================================
  Reservations
==============================================================*/
CREATE TABLE dbo.Reservations
(
    ReservationId       INT IDENTITY(1001,1) NOT NULL
        CONSTRAINT PK_Reservations PRIMARY KEY,
    GuestId             INT NOT NULL,
    RoomId              INT NOT NULL,
    CheckInDate         DATE NOT NULL,
    CheckOutDate        DATE NOT NULL,
    NumGuests           INT NOT NULL,
    BookingDate         DATE NOT NULL,
    TotalAmount         DECIMAL(12,2) NOT NULL,
    Status              NVARCHAR(20) NOT NULL,
    SpecialRequests     NVARCHAR(500) NULL,
    CONSTRAINT FK_Reservations_Guests
        FOREIGN KEY (GuestId) REFERENCES dbo.Guests(GuestId),
    CONSTRAINT FK_Reservations_Rooms
        FOREIGN KEY (RoomId) REFERENCES dbo.Rooms(RoomId),
    CONSTRAINT CK_Reservations_Dates
        CHECK (CheckOutDate > CheckInDate),
    CONSTRAINT CK_Reservations_NumGuests
        CHECK (NumGuests > 0),
    CONSTRAINT CK_Reservations_TotalAmount
        CHECK (TotalAmount >= 0),
    CONSTRAINT CK_Reservations_Status
        CHECK (Status IN (N'Confirmed', N'Checked In', N'Completed', N'Cancelled'))
);
GO


/*==============================================================
  ReservationGuests
==============================================================*/
CREATE TABLE dbo.ReservationGuests
(
    ReservationGuestId  INT IDENTITY(1,1) NOT NULL
        CONSTRAINT PK_ReservationGuests PRIMARY KEY,
    ReservationId       INT NOT NULL,
    GuestId             INT NOT NULL,
    CONSTRAINT FK_ReservationGuests_Reservations
        FOREIGN KEY (ReservationId) REFERENCES dbo.Reservations(ReservationId),
    CONSTRAINT FK_ReservationGuests_Guests
        FOREIGN KEY (GuestId) REFERENCES dbo.Guests(GuestId),
    CONSTRAINT UQ_ReservationGuests_Reservation_Guest
        UNIQUE (ReservationId, GuestId)
);
GO

/*==============================================================
  ServiceCharges
==============================================================*/
CREATE TABLE dbo.ServiceCharges
(
    ServiceChargeId     INT IDENTITY(1,1) NOT NULL
        CONSTRAINT PK_ServiceCharges PRIMARY KEY,
    ReservationId       INT NOT NULL,
    ServiceId           INT NOT NULL,
    ChargeDate          DATE NOT NULL,
    Quantity            INT NOT NULL,
    Amount              DECIMAL(12,2) NOT NULL,
    CONSTRAINT FK_ServiceCharges_Reservations
        FOREIGN KEY (ReservationId) REFERENCES dbo.Reservations(ReservationId),
    CONSTRAINT FK_ServiceCharges_Services
        FOREIGN KEY (ServiceId) REFERENCES dbo.Services(ServiceId),
    CONSTRAINT CK_ServiceCharges_Quantity
        CHECK (Quantity > 0),
    CONSTRAINT CK_ServiceCharges_Amount
        CHECK (Amount >= 0)
);
GO

/*==============================================================
  Payments
==============================================================*/
CREATE TABLE dbo.Payments
(
    PaymentId           INT IDENTITY(1,1) NOT NULL
        CONSTRAINT PK_Payments PRIMARY KEY,
    ReservationId       INT NOT NULL,
    PaymentDate         DATE NOT NULL,
    PaymentMethod       NVARCHAR(20) NOT NULL,
    Amount              DECIMAL(12,2) NOT NULL,
    CONSTRAINT FK_Payments_Reservations
        FOREIGN KEY (ReservationId) REFERENCES dbo.Reservations(ReservationId),
    CONSTRAINT CK_Payments_Method
        CHECK (PaymentMethod IN (N'CreditCard', N'DebitCard', N'PayPal', N'Cash')),
    CONSTRAINT CK_Payments_Amount
        CHECK (Amount >= 0)
);
GO

/*==============================================================
  Helpful Indexes
==============================================================*/
CREATE INDEX IX_Rooms_RoomTypeId
    ON dbo.Rooms (RoomTypeId);

CREATE INDEX IX_Reservations_GuestId
    ON dbo.Reservations (GuestId);

CREATE INDEX IX_Reservations_RoomId_CheckIn_CheckOut
    ON dbo.Reservations (RoomId, CheckInDate, CheckOutDate);

CREATE INDEX IX_Reservations_Status_CheckInDate
    ON dbo.Reservations (Status, CheckInDate);

CREATE INDEX IX_ReservationGuests_ReservationId
    ON dbo.ReservationGuests (ReservationId);

CREATE INDEX IX_ReservationGuests_GuestId
    ON dbo.ReservationGuests (GuestId);

CREATE INDEX IX_ServiceCharges_ReservationId_ChargeDate
    ON dbo.ServiceCharges (ReservationId, ChargeDate);

CREATE INDEX IX_ServiceCharges_ServiceId
    ON dbo.ServiceCharges (ServiceId);

CREATE INDEX IX_Payments_ReservationId_PaymentDate
    ON dbo.Payments (ReservationId, PaymentDate);
GO
