USE Inventory;
GO
SET NOCOUNT ON

INSERT INTO dbo.Products (SKU, ProductName, Category, UnitCost, Price, ReorderLevel, IsActive, CreatedDate)
VALUES
(N'BK-100', N'Road Bike Helmet',      N'Cycling',     28.00, 49.99, 15, 1, '2024-01-10'),
(N'BK-101', N'Mountain Bike Gloves',  N'Cycling',     12.00, 24.99, 20, 1, '2024-01-12'),
(N'BK-102', N'LED Bike Light Set',    N'Cycling',     15.00, 34.99, 25, 1, '2024-01-15'),
(N'FT-200', N'Fitness Mat',           N'Fitness',     18.00, 39.99, 10, 1, '2024-01-18'),
(N'FT-201', N'Resistance Bands Kit',  N'Fitness',     10.00, 29.99, 18, 1, '2024-01-20'),
(N'EL-300', N'Smart Water Bottle',    N'Electronics', 22.00, 54.99, 12, 1, '2024-02-01'),
(N'EL-301', N'Wireless Earbuds',      N'Electronics', 35.00, 79.99,  8, 1, '2024-02-03'),
(N'BK-103', N'Bike Pump',             N'Cycling',      9.00, 19.99, 30, 1, '2024-02-05');
GO

INSERT INTO dbo.Warehouses (WarehouseCode, WarehouseName, City, StateProvince, Country, IsActive)
VALUES
(N'PA-EAST', N'East Distribution Center',  N'Philadelphia', N'PA', N'USA', 1),
(N'TX-SOUTH',N'South Distribution Center', N'Dallas',       N'TX', N'USA', 1),
(N'CA-WEST', N'West Distribution Center',  N'Sacramento',   N'CA', N'USA', 1);
GO

INSERT INTO dbo.Suppliers (SupplierName, ContactName, Email, Phone, IsActive, CreatedDate)
VALUES
(N'Velocity Wholesale',   N'Nina Carter',  N'nina@velocitywholesale.com',   N'555-1001', 1, '2023-06-01'),
(N'Peak Fitness Supply',  N'Mark Jensen',  N'mark@peakfitness.com',         N'555-1002', 1, '2023-06-15'),
(N'NextWave Electronics', N'Sandra Lee',   N'sandra@nextwaveelectronics.com',N'555-1003', 1, '2023-07-01');
GO

INSERT INTO dbo.Inventory (ProductId, WarehouseId, QuantityOnHand, QuantityReserved, LastCountDate)
VALUES
(1, 1, 12, 3, '2025-01-05'),
(1, 2, 20, 2, '2025-01-05'),
(2, 1, 45, 5, '2025-01-05'),
(2, 3,  8, 1, '2025-01-05'),
(3, 1, 18, 4, '2025-01-06'),
(3, 2, 30, 6, '2025-01-06'),
(4, 2,  6, 1, '2025-01-07'),
(5, 3, 22, 3, '2025-01-07'),
(6, 1,  9, 2, '2025-01-08'),
(7, 2,  4, 1, '2025-01-08'),
(8, 1, 60,10, '2025-01-08'),
(8, 3, 14, 2, '2025-01-08');
GO

INSERT INTO dbo.PurchaseOrders (SupplierId, WarehouseId, OrderDate, ExpectedDate, ReceivedDate, Status, TotalAmount)
VALUES
(1, 1, '2025-01-02', '2025-01-08', '2025-01-08', N'Received',           840.00),
(2, 2, '2025-01-04', '2025-01-11', NULL,         N'Submitted',          320.00),
(3, 1, '2025-01-06', '2025-01-12', NULL,         N'Partially Received', 440.00),
(1, 3, '2025-01-10', '2025-01-16', NULL,         N'Submitted',          270.00),
(3, 2, '2025-01-12', '2025-01-18', '2025-01-17', N'Received',           560.00);
GO

INSERT INTO dbo.Line_Items (OrderId, ProductId, Quantity, ReceivedQuantity, UnitCost, LineTotal)
VALUES
(1001, 1, 20, 20, 28.00, 560.00),
(1001, 2, 20, 20, 14.00, 280.00),
(1002, 4, 10,  0, 18.00, 180.00),
(1002, 5, 14,  0, 10.00, 140.00),
(1003, 6, 10,  5, 22.00, 220.00),
(1003, 7,  4,  2, 55.00, 220.00),
(1004, 8, 30,  0,  9.00, 270.00),
(1005, 7,  8,  8, 35.00, 280.00),
(1005, 6,  8,  8, 35.00, 280.00);
GO

INSERT INTO dbo.InventoryMovements (ProductId, WarehouseId, MovementDate, MovementType, QuantityChange, ReferenceType, ReferenceId, Notes)
VALUES
(1, 1, '2025-01-08 09:00:00', N'Receipt',     20, N'PurchaseOrder', 1001, N'Initial receipt'),
(1, 1, '2025-01-09 13:00:00', N'Sale',        -5, N'Order',         5001, N'Customer order'),
(2, 1, '2025-01-08 09:10:00', N'Receipt',     20, N'PurchaseOrder', 1001, N'Initial receipt'),
(3, 2, '2025-01-09 10:00:00', N'Sale',        -3, N'Order',         5002, N'Customer order'),
(4, 2, '2025-01-10 16:00:00', N'Adjustment',  -2, N'CycleCount',    9001, N'Count correction'),
(6, 1, '2025-01-13 11:30:00', N'Receipt',      5, N'PurchaseOrder', 1003, N'Partial receipt'),
(7, 1, '2025-01-13 11:35:00', N'Receipt',      2, N'PurchaseOrder', 1003, N'Partial receipt'),
(8, 3, '2025-01-11 14:00:00', N'TransferIn',  10, N'Transfer',      7001, N'Transfer from east'),
(8, 1, '2025-01-11 14:00:00', N'TransferOut',-10, N'Transfer',      7001, N'Transfer to west'),
(6, 2, '2025-01-17 09:30:00', N'Receipt',      8, N'PurchaseOrder', 1005, N'PO received'),
(7, 2, '2025-01-17 09:35:00', N'Receipt',      8, N'PurchaseOrder', 1005, N'PO received'),
(7, 2, '2025-01-18 15:20:00', N'Damage',      -1, N'Inspection',    8101, N'Damaged in transit');
GO