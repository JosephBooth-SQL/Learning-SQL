/*
Ch08_HotelReservations_Load.sql
SQL Server sample data
*/

SET NOCOUNT ON;
GO

USE HotelReservations;
GO

/*==============================================================
  Guests
==============================================================*/
INSERT INTO dbo.Guests
(
    FirstName,
    LastName,
    Email,
    Phone,
    Country,
    LoyaltyTier,
    RegistrationDate
)
VALUES
(N'Olivia', N'Bennett',  N'olivia.bennett@example.com', N'555-3001', N'USA',            N'Gold',     '2023-02-14'),
(N'Marcus', N'Reed',     N'marcus.reed@example.com',    N'555-3002', N'Canada',         N'Standard', '2023-05-20'),
(N'Sophia', N'Cole',     N'sophia.cole@example.com',    N'555-3003', N'United Kingdom', N'Platinum', '2022-11-03'),
(N'Daniel', N'Kim',      N'daniel.kim@example.com',     N'555-3004', N'South Korea',    N'Silver',   '2024-01-12'),
(N'Ava',    N'Mitchell', N'ava.mitchell@example.com',   N'555-3005', N'USA',            N'Gold',     '2023-08-09'),
(N'Noah',   N'Turner',   N'noah.turner@example.com',    N'555-3006', N'Australia',      N'Standard', '2024-04-18'),
(N'Grace',  N'Hill',     N'grace.hill@example.com',     N'555-3007', N'USA',            N'Silver',   '2024-06-22'),
(N'Liam',   N'Foster',   N'liam.foster@example.com',    N'555-3008', N'Ireland',        N'Standard', '2025-01-05');
GO

/*==============================================================
  RoomTypes
==============================================================*/
INSERT INTO dbo.RoomTypes
(
    TypeName,
    MaxOccupancy,
    BaseRate
)
VALUES
(N'Standard', 2, 159.00),
(N'Deluxe',   3, 239.00),
(N'Suite',    4, 349.00);
GO

/*==============================================================
  Rooms
==============================================================*/
INSERT INTO dbo.Rooms
(
    RoomTypeId,
    RoomNumber,
    FloorNumber,
    HasOceanView,
    Status
)
VALUES
(1, N'101', 1, 0, N'Available'),
(1, N'102', 1, 1, N'Available'),
(2, N'201', 2, 0, N'Available'),
(2, N'202', 2, 1, N'Occupied'),
(3, N'301', 3, 1, N'Occupied'),
(3, N'302', 3, 0, N'Available'),
(2, N'401', 4, 1, N'Maintenance'),
(1, N'402', 4, 1, N'Available');
GO

/*==============================================================
  Services
==============================================================*/
INSERT INTO dbo.Services
(
    ServiceName,
    ServiceType,
    Rate,
    Description
)
VALUES
(N'Room Service Breakfast', N'Dining',        24.00, N'In-room breakfast service for one guest.'),
(N'Spa Massage',            N'Wellness',     120.00, N'One-hour spa massage treatment.'),
(N'Airport Shuttle',        N'Transport',     35.00, N'One-way airport shuttle.'),
(N'Late Checkout',          N'Convenience',   40.00, N'Checkout extended until 2 PM.'),
(N'Movie Package',          N'Entertainment', 18.00, N'Premium in-room movie access.'),
(N'Parking',                N'Convenience',   22.00, N'Overnight self-parking.'),
(N'Mini Bar Restock',       N'Dining',        30.00, N'Mini bar snack and beverage restock.');
GO

/*==============================================================
  Reservations
==============================================================*/
INSERT INTO dbo.Reservations
(
    GuestId,
    RoomId,
    CheckInDate,
    CheckOutDate,
    NumGuests,
    BookingDate,
    TotalAmount,
    Status,
    SpecialRequests
)
VALUES
(1, 2, '2025-01-03', '2025-01-06', 2, '2024-12-20', 507.00,  N'Completed',  N'High floor if possible'),
(2, 3, '2025-01-05', '2025-01-08', 2, '2024-12-28', 687.00,  N'Completed',  N'Quiet room'),
(3, 5, '2025-01-07', '2025-01-10', 3, '2024-12-15', 1047.00, N'Completed',  N'Extra towels'),
(4, 1, '2025-01-10', '2025-01-12', 1, '2025-01-02', 318.00,  N'Completed',  NULL),
(5, 4, '2025-01-12', '2025-01-15', 2, '2025-01-04', 747.00,  N'Completed',  N'Near elevator'),
(6, 6, '2025-01-15', '2025-01-18', 2, '2025-01-05', 987.00,  N'Cancelled',  N'Late arrival'),
(7, 3, '2025-01-18', '2025-01-21', 2, '2025-01-10', 687.00,  N'Completed',  N'Feather-free pillows'),
(8, 2, '2025-01-20', '2025-01-22', 1, '2025-01-18', 338.00,  N'Completed',  NULL),
(1, 5, '2025-01-24', '2025-01-27', 2, '2025-01-08', 1047.00, N'Checked In', N'Anniversary stay'),
(3, 6, '2025-01-25', '2025-01-29', 2, '2025-01-12', 1316.00, N'Confirmed',  N'Ocean view upgrade if available');
GO


/*==============================================================
  ReservationGuests
==============================================================*/
INSERT INTO dbo.ReservationGuests
(
    ReservationId,
    GuestId
)
VALUES
(1001, 1),
(1001, 5),
(1002, 2),
(1002, 7),
(1003, 3),
(1003, 4),
(1003, 8),
(1004, 4),
(1005, 5),
(1005, 1),
(1006, 6),
(1006, 2),
(1007, 7),
(1007, 8),
(1008, 8),
(1009, 1),
(1009, 5),
(1010, 3),
(1010, 6);
GO

/*==============================================================
  ServiceCharges
==============================================================*/
INSERT INTO dbo.ServiceCharges
(
    ReservationId,
    ServiceId,
    ChargeDate,
    Quantity,
    Amount
)
VALUES
(1001, 1, '2025-01-04', 2,  48.00),
(1001, 6, '2025-01-05', 2,  44.00),
(1002, 3, '2025-01-05', 1,  35.00),
(1002, 5, '2025-01-07', 1,  18.00),
(1003, 2, '2025-01-08', 2, 240.00),
(1003, 7, '2025-01-09', 1,  30.00),
(1004, 4, '2025-01-11', 1,  40.00),
(1005, 1, '2025-01-13', 2,  48.00),
(1005, 6, '2025-01-14', 1,  22.00),
(1007, 3, '2025-01-18', 1,  35.00),
(1008, 6, '2025-01-21', 1,  22.00),
(1009, 2, '2025-01-25', 1, 120.00),
(1009, 4, '2025-01-26', 1,  40.00),
(1010, 1, '2025-01-26', 2,  48.00);
GO

/*==============================================================
  Payments
==============================================================*/
INSERT INTO dbo.Payments
(
    ReservationId,
    PaymentDate,
    PaymentMethod,
    Amount
)
VALUES
(1001, '2024-12-20', N'CreditCard', 507.00),
(1002, '2024-12-28', N'PayPal',     687.00),
(1003, '2024-12-15', N'CreditCard', 1047.00),
(1004, '2025-01-02', N'CreditCard', 318.00),
(1005, '2025-01-04', N'CreditCard', 747.00),
(1006, '2025-01-05', N'PayPal',     987.00),
(1007, '2025-01-10', N'CreditCard', 687.00),
(1008, '2025-01-18', N'DebitCard',  338.00),
(1009, '2025-01-08', N'CreditCard', 500.00),
(1010, '2025-01-12', N'CreditCard', 1316.00);
GO

/*==============================================================
  Validation Queries
==============================================================*/
SELECT 'Guests' AS TableName, COUNT(*) AS Row_Count FROM dbo.Guests
UNION ALL
SELECT 'RoomTypes', COUNT(*) FROM dbo.RoomTypes
UNION ALL
SELECT 'Rooms', COUNT(*) FROM dbo.Rooms
UNION ALL
SELECT 'Reservations', COUNT(*) FROM dbo.Reservations
UNION ALL
SELECT 'ReservationGuests', COUNT(*) FROM dbo.ReservationGuests
UNION ALL
SELECT 'Services', COUNT(*) FROM dbo.Services
UNION ALL
SELECT 'ServiceCharges', COUNT(*) FROM dbo.ServiceCharges
UNION ALL
SELECT 'Payments', COUNT(*) FROM dbo.Payments;
GO
