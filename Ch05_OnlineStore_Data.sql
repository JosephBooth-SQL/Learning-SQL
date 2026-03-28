/* =========================================================
   Chapter 5 – Online Store Database
   Part 2 of 2: Load Sample Data
   Target platform: SQL Server
   Run after Create_OnlineStore_Database.sql
   ========================================================= */

SET NOCOUNT ON;
GO

USE OnlineStore;
GO

INSERT INTO dbo.Customers
(
    FirstName,
    LastName,
    Email,
    PhoneNumber,
    RegistrationDate,
    IsActive
)
VALUES
(N'Amy',     N'Carter',   N'amy.carter@example.com',     N'555-1001', '2019-02-14', 1),
(N'Brian',   N'Nelson',   N'brian.nelson@example.com',   N'555-1002', '2020-06-03', 1),
(N'Carla',   N'James',    N'carla.james@example.com',    N'555-1003', '2018-11-21', 1),
(N'David',   N'Lopez',    N'david.lopez@example.com',    N'555-1004', '2021-01-15', 1),
(N'Emma',    N'Stone',    N'emma.stone@example.com',     N'555-1005', '2022-09-09', 1),
(N'Frank',   N'Miller',   N'frank.miller@example.com',   N'555-1006', '2023-02-01', 1),
(N'Grace',   N'Adams',    N'grace.adams@example.com',    N'555-1007', '2021-05-18', 0),
(N'Henry',   N'Foster',   N'henry.foster@example.com',   N'555-1008', '2024-01-10', 1),
(N'Irene',   N'Bennett',  N'irene.bennett@example.com',  N'555-1009', '2020-12-07', 1),
(N'Jason',   N'Perry',    N'jason.perry@example.com',    N'555-1010', '2024-03-22', 1),
(N'Kelly',   N'Brooks',   N'kelly.brooks@example.com',   N'555-1011', '2022-04-11', 1),
(N'Leo',     N'Watson',   N'leo.watson@example.com',     N'555-1012', '2023-11-05', 1);
GO

INSERT INTO dbo.Products
(
    ProductName,
    CategoryName,
    UnitPrice,
    IsActive,
    CreatedDate
)
VALUES
(N'Road Bike Helmet',       N'Cycling',      49.99, 1, '2024-01-10'),
(N'Mountain Bike Gloves',   N'Cycling',      24.99, 1, '2024-01-12'),
(N'LED Bike Light Set',     N'Cycling',      34.99, 1, '2024-01-15'),
(N'Fitness Mat',            N'Fitness',      39.99, 1, '2024-01-18'),
(N'Resistance Bands Kit',   N'Fitness',      29.99, 1, '2024-01-20'),
(N'Smart Water Bottle',     N'Electronics',  54.99, 1, '2024-02-01'),
(N'Wireless Earbuds',       N'Electronics',  79.99, 1, '2024-02-03'),
(N'Bike Pump',              N'Cycling',      19.99, 1, '2024-02-05'),
(N'Running Cap',            N'Fitness',      14.99, 1, '2024-02-07'),
(N'Cycling Jersey',         N'Cycling',      64.99, 1, '2024-02-10');
GO

INSERT INTO dbo.Orders
(
    CustomerId,
    OrderDate,
    OrderStatus,
    TotalAmount,
    Notes
)
VALUES
(1,  '2025-01-03 09:15:00', N'Paid',      84.97,  N'Web order'),
(2,  '2025-01-05 14:40:00', N'Shipped',  134.97,  N'Priority shipping'),
(3,  '2025-01-07 10:05:00', N'Pending',   34.99,  N'Awaiting payment'),
(1,  '2025-01-10 16:20:00', N'Cancelled', 49.99,  N'Customer cancelled'),
(4,  '2025-01-12 11:30:00', N'Paid',     109.98,  N'Gift purchase'),
(5,  '2025-01-14 08:55:00', N'Shipped',   69.97,  N''),
(6,  '2025-01-16 13:10:00', N'Paid',      94.97,  N''),
(2,  '2025-01-18 15:45:00', N'Paid',      19.99,  N'Accessory order'),
(8,  '2025-01-19 09:25:00', N'Pending',   79.99,  N'New customer'),
(9,  '2025-01-20 17:05:00', N'Shipped',  104.97,  N''),
(11, '2025-01-21 12:35:00', N'Paid',      54.99,  N''),
(12, '2025-01-22 18:15:00', N'Paid',      89.97,  N'');
GO

INSERT INTO dbo.OrderItems
(
    OrderId,
    ProductId,
    Quantity,
    UnitPrice,
    LineTotal
)
VALUES
(1,  1, 1, 49.99, 49.99),
(1,  8, 1, 19.99, 19.99),
(1,  9, 1, 14.99, 14.99),

(2,  7, 1, 79.99, 79.99),
(2,  3, 1, 34.99, 34.99),
(2,  8, 1, 19.99, 19.99),

(3,  3, 1, 34.99, 34.99),

(4,  1, 1, 49.99, 49.99),

(5,  6, 2, 54.99, 109.98),

(6,  2, 1, 24.99, 24.99),
(6,  5, 1, 29.99, 29.99),
(6,  8, 1, 19.99, 19.99),

(7, 10, 1, 64.99, 64.99),
(7,  2, 1, 24.99, 24.99),
(7,  9, 1, 14.99, 14.99),

(8,  8, 1, 19.99, 19.99),

(9,  7, 1, 79.99, 79.99),

(10, 4, 1, 39.99, 39.99),
(10, 5, 1, 29.99, 29.99),
(10, 3, 1, 34.99, 34.99),

(11, 6, 1, 54.99, 54.99),

(12, 1, 1, 49.99, 49.99),
(12, 2, 1, 24.99, 24.99),
(12, 8, 1, 14.99, 14.99);
GO

INSERT INTO dbo.Payments
(
    OrderId,
    PaymentDate,
    Amount,
    PaymentMethod,
    TransactionReference
)
VALUES
(1,  '2025-01-03 09:20:00', 84.97,  N'CreditCard', N'CC-100001'),
(2,  '2025-01-05 14:45:00', 134.97, N'PayPal',     N'PP-100002'),
(4,  '2025-01-10 16:22:00', 49.99,  N'CreditCard', N'CC-100004'),
(5,  '2025-01-12 11:32:00', 109.98, N'GiftCard',   N'GC-100005'),
(6,  '2025-01-14 09:00:00', 74.97,  N'CreditCard', N'CC-100006'),
(7,  '2025-01-16 13:12:00', 104.97, N'CreditCard', N'CC-100007'),
(8,  '2025-01-18 15:47:00', 19.99,  N'PayPal',     N'PP-100008'),
(10, '2025-01-20 17:10:00', 104.97, N'CreditCard', N'CC-100010'),
(11, '2025-01-21 12:40:00', 54.99,  N'CreditCard', N'CC-100011'),
(12, '2025-01-22 18:17:00', 89.97,  N'PayPal',     N'PP-100012');
GO

SELECT 'Customers' as TableName,COUNT(*) AS Total_rows FROM dbo.Customers
UNION ALL
SELECT 'Products',COUNT(*) AS ProductCount  FROM dbo.Products
UNION ALL
SELECT '# Orders',COUNT(*) AS OrderCount    FROM dbo.Orders
UNION ALL
SELECT 'Order items',COUNT(*) AS OrderItemCount FROM dbo.OrderItems
UNION ALL
SELECT '# Payments',COUNT(*) AS PaymentCount  FROM dbo.Payments;
GO
