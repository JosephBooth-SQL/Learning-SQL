USE HelpDesk;
GO
SET NOCOUNT ON

/* Sample Data */
INSERT INTO dbo.Customers (FirstName, LastName, Email, CompanyName, CreatedDate, IsActive)
VALUES
(N'Amy',   N'Carter',  N'amy.carter@example.com',   N'Northwind Bikes',      '2021-03-14', 1),
(N'Brian', N'Nelson',  N'brian.nelson@example.com', N'City Health Group',    '2022-06-02', 1),
(N'Carla', N'James',   N'carla.james@example.com',  N'Blue Peak Logistics',  '2020-11-20', 1),
(N'David', N'Lopez',   N'david.lopez@example.com',  N'Lopez Consulting',     '2023-01-18', 1),
(N'Emma',  N'Stone',   N'emma.stone@example.com',   N'Stone Retail',         '2021-09-09', 1),
(N'Frank', N'Miller',  N'frank.miller@example.com', N'Miller Tech',          '2024-02-01', 1);
GO

INSERT INTO dbo.Employees (FirstName, LastName, Email, HireDate, IsActive)
VALUES
(N'Hayley', N'Nguyen', N'hayley.nguyen@helpdesk.com', '2020-01-10', 1),
(N'James',  N'Patel',  N'james.patel@helpdesk.com',   '2021-07-12', 1),
(N'Olivia', N'Brooks', N'olivia.brooks@helpdesk.com', '2023-04-03', 1),
(N'Marco',  N'Reed',   N'marco.reed@helpdesk.com',    '2022-02-08', 1);
GO

INSERT INTO dbo.Categories (CategoryName)
VALUES
(N'Login Issue'),
(N'Billing'),
(N'Bug Report'),
(N'Feature Request'),
(N'Data Problem');
GO

INSERT INTO dbo.Priorities (PriorityName, PriorityRank)
VALUES
(N'Low', 1),
(N'Medium', 2),
(N'High', 3),
(N'Critical', 4);
GO

INSERT INTO dbo.Tickets
(
    CustomerId,
    AssignedEmployeeId,
    CategoryId,
    PriorityId,
    Subject,
    Description,
    CreatedDate,
    DueDate,
    FirstResponseDate,
    ClosedDate,
    Status
)
VALUES
(1, 2, 1, 3, N'Cannot log in',                  N'Customer cannot access portal after password reset.', '2025-01-03 08:30:00', '2025-01-04 17:00:00', '2025-01-03 09:10:00', '2025-01-04 11:45:00', N'Closed'),
(2, 3, 2, 2, N'Invoice amount incorrect',       N'Customer reports incorrect billing amount.',          '2025-01-06 14:00:00', '2025-01-08 17:00:00', '2025-01-06 14:20:00', NULL,                    N'In Progress'),
(3, 2, 3, 4, N'System error when saving order', N'Application throws error on save.',                   '2025-01-07 09:45:00', '2025-01-08 12:00:00', '2025-01-07 10:05:00', NULL,                    N'Open'),
(1, 4, 4, 1, N'Would like export feature',      N'Customer requested CSV export option.',               '2025-01-09 14:30:00', '2025-01-20 17:00:00', '2025-01-09 15:00:00', NULL,                    N'Pending Customer'),
(4, 3, 5, 3, N'Missing customer data',          N'Customer reports missing rows in dashboard.',         '2025-01-10 16:10:00', '2025-01-12 17:00:00', '2025-01-10 16:40:00', '2025-01-12 09:30:00',   N'Resolved'),
(5, NULL,1, 2, N'Password reset email not received', N'Customer says no reset email arrived.',          '2025-01-12 08:00:00', '2025-01-13 17:00:00', NULL,                    NULL,                    N'Open'),
(2, 3, 3, 3, N'Bug in report totals',           N'Monthly totals are incorrect in reporting page.',     '2025-01-14 13:00:00', '2025-01-15 17:00:00', '2025-01-14 13:15:00', NULL,                    N'In Progress'),
(6, 4, 2, 1, N'Need copy of receipt',           N'Customer needs duplicate receipt.',                   '2025-01-15 10:20:00', '2025-01-16 17:00:00', '2025-01-15 10:50:00', '2025-01-15 15:20:00',   N'Closed'),
(3, 2, 5, 4, N'Critical data sync issue',       N'Imported records are not syncing correctly.',         '2025-01-16 11:45:00', '2025-01-16 18:00:00', '2025-01-16 12:10:00', NULL,                    N'Open'),
(5, 4, 4, 1, N'Suggestion for dashboard colors',N'Customer requested theme customization.',             '2025-01-18 11:00:00', '2025-01-25 17:00:00', '2025-01-18 11:25:00', NULL,                    N'Open');
GO

INSERT INTO dbo.TicketUpdates
(
    TicketId,
    UpdatedByType,
    UpdatedById,
    UpdateDate,
    UpdateNote,
    NewStatus
)
VALUES
(1001, N'Employee', 2, '2025-01-03 09:10:00', N'Initial response sent to customer.', N'In Progress'),
(1001, N'Employee', 2, '2025-01-04 11:45:00', N'Issue resolved after account unlock.', N'Closed'),
(1002, N'Employee', 3, '2025-01-06 14:20:00', N'Billing team reviewing invoice details.', N'In Progress'),
(1003, N'Employee', 2, '2025-01-07 10:05:00', N'Reproduced the save error.', N'Open'),
(1004, N'Employee', 4, '2025-01-09 15:00:00', N'Requested more business details from customer.', N'Pending Customer'),
(1005, N'Employee', 3, '2025-01-10 16:40:00', N'Investigating missing dashboard rows.', N'In Progress'),
(1005, N'Employee', 3, '2025-01-12 09:30:00', N'Data issue corrected.', N'Resolved'),
(1006, N'System',   NULL, '2025-01-12 08:00:00', N'Ticket created from customer portal.', N'Open'),
(1007, N'Employee', 3, '2025-01-14 13:15:00', N'Developer notified about reporting totals bug.', N'In Progress'),
(1008, N'Employee', 4, '2025-01-15 10:50:00', N'Receipt sent to customer.', N'Closed'),
(1009, N'Employee', 2, '2025-01-16 12:10:00', N'Critical issue escalated to engineering.', N'Open'),
(1010, N'Customer', 5, '2025-01-18 11:25:00', N'Provided screenshot of desired color changes.', N'Open');
GO