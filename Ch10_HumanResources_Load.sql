USE HumanResources;
GO
SET NOCOUNT ON
/* =========================================================
   Seed Data - Departments
   ========================================================= */

INSERT INTO Departments (DepartmentName, DepartmentCode, LocationName, BudgetAmount)
VALUES
('Executive',      'EXEC', 'New York',     850000.00),
('Human Resources','HR',   'Philadelphia', 420000.00),
('Finance',        'FIN',  'New York',     610000.00),
('Information Technology', 'IT', 'Chicago', 1200000.00),
('Sales',          'SALES','Atlanta',      950000.00),
('Operations',     'OPS',  'Dallas',       780000.00);
GO

/* =========================================================
   Seed Data - Job Titles
   ========================================================= */

INSERT INTO JobTitles (JobTitleName, JobLevel, ExemptStatus, MinSalary, MaxSalary)
VALUES
('Chief Executive Officer', 'Director', 'Exempt', 180000.00, 350000.00),
('HR Director',             'Director', 'Exempt', 110000.00, 180000.00),
('Finance Director',        'Director', 'Exempt', 115000.00, 185000.00),
('IT Director',             'Director', 'Exempt', 125000.00, 200000.00),
('Sales Director',          'Director', 'Exempt', 120000.00, 210000.00),
('Operations Director',     'Director', 'Exempt', 115000.00, 190000.00),
('HR Generalist',           'Intermediate', 'Exempt', 55000.00, 85000.00),
('Recruiter',               'Intermediate', 'Exempt', 60000.00, 90000.00),
('Accountant',              'Intermediate', 'Exempt', 65000.00, 95000.00),
('Systems Administrator',   'Senior', 'Exempt', 80000.00, 120000.00),
('Software Developer',      'Senior', 'Exempt', 85000.00, 130000.00),
('Sales Representative',    'Intermediate', 'Non-Exempt', 45000.00, 80000.00),
('Operations Analyst',      'Intermediate', 'Exempt', 60000.00, 90000.00),
('HR Assistant',            'Entry', 'Non-Exempt', 40000.00, 55000.00);
GO

/* =========================================================
   Seed Data - Employees
   ========================================================= */

INSERT INTO Employees
(
    EmployeeNumber, FirstName, LastName, Email, PhoneNumber,
    HireDate, TerminationDate, BirthDate, GenderCode,
    DepartmentId, Position, ManagerId,
    EmploymentStatus, EmploymentType, BaseSalary, BonusEligible,
    City, StateCode
)
VALUES
('E1001', 'Olivia',  'Bennett',  'olivia.bennett@company.com', '555-1001', '2018-01-15', NULL, '1982-06-10', 'F', 1, 1,  NULL, 'Active', 'Full-Time', 240000.00, 1, 'New York',      'NY'),
('E1002', 'Marcus',  'Reed',     'marcus.reed@company.com',    '555-1002', '2019-03-11', NULL, '1979-09-21', 'M', 2, 2, 1001, 'Active', 'Full-Time', 145000.00, 1, 'Philadelphia', 'PA'),
('E1003', 'Sophia',  'Cole',     'sophia.cole@company.com',    '555-1003', '2019-04-08', NULL, '1984-02-12', 'F', 3, 3, 1001, 'Active', 'Full-Time', 150000.00, 1, 'New York',      'NY'),
('E1004', 'Daniel',  'Kim',      'daniel.kim@company.com',     '555-1004', '2020-02-03', NULL, '1986-12-01', 'M', 4, 4, 1001, 'Active', 'Full-Time', 165000.00, 1, 'Chicago',       'IL'),
('E1005', 'Ava',     'Mitchell', 'ava.mitchell@company.com',   '555-1005', '2020-06-22', NULL, '1988-07-18', 'F', 5, 5, 1001, 'Active', 'Full-Time', 158000.00, 1, 'Atlanta',       'GA'),
('E1006', 'Noah',    'Turner',   'noah.turner@company.com',    '555-1006', '2021-01-10', NULL, '1983-11-30', 'M', 6, 6, 1001, 'Active', 'Full-Time', 148000.00, 1, 'Dallas',        'TX'),

('E1007', 'Chloe',   'Parker',   'chloe.parker@company.com',   '555-1007', '2021-04-05', NULL, '1990-03-05', 'F', 2, 7, 1002, 'Active', 'Full-Time',  72000.00, 1, 'Philadelphia', 'PA'),
('E1008', 'Ethan',   'Brooks',   'ethan.brooks@company.com',   '555-1008', '2022-05-16', NULL, '1992-10-14', 'M', 2, 8, 1002, 'Active', 'Full-Time',  78000.00, 1, 'Philadelphia', 'PA'),
('E1009', 'Grace',   'Hill',     'grace.hill@company.com',     '555-1009', '2021-07-19', NULL, '1989-04-22', 'F', 3, 9, 1003, 'Active', 'Full-Time',  88000.00, 1, 'New York',      'NY'),
('E1010', 'Liam',    'Foster',   'liam.foster@company.com',    '555-1010', '2020-09-14', NULL, '1987-08-09', 'M', 4, 10,1004, 'Active', 'Full-Time', 105000.00, 1, 'Chicago',       'IL'),
('E1011', 'Mia',     'Sanders',  'mia.sanders@company.com',    '555-1011', '2022-01-24', NULL, '1993-01-17', 'F', 4, 11,1004, 'Active', 'Full-Time', 110000.00, 1, 'Chicago',       'IL'),
('E1012', 'Jacob',   'Price',    'jacob.price@company.com',    '555-1012', '2021-08-30', NULL, '1991-05-28', 'M', 5, 12,1005, 'Active', 'Full-Time',  67000.00, 1, 'Atlanta',       'GA'),
('E1013', 'Ella',    'Rivera',   'ella.rivera@company.com',    '555-1013', '2022-11-07', NULL, '1994-09-02', 'F', 5, 12,1005, 'Active', 'Full-Time',  64000.00, 1, 'Atlanta',       'GA'),
('E1014', 'James',   'Ward',     'james.ward@company.com',     '555-1014', '2021-10-18', NULL, '1988-02-25', 'M', 6, 13,1006, 'Active', 'Full-Time',  76000.00, 0, 'Dallas',        'TX'),
('E1015', 'Hannah',  'Cook',     'hannah.cook@company.com',    '555-1015', '2023-02-13', NULL, '1998-06-11', 'F', 2, 14,1002, 'Active', 'Full-Time',  47000.00, 0, 'Philadelphia', 'PA'),
('E1016', 'Owen',    'Bailey',   'owen.bailey@company.com',    '555-1016', '2023-06-12', '2025-01-10', '1995-12-20', 'M', 5, 12,1005, 'Terminated', 'Full-Time', 59000.00, 0, 'Atlanta', 'GA');
GO

/* =========================================================
   Seed Data - Salary History
   ========================================================= */

INSERT INTO EmployeeSalaryHistory (EmployeeId, EffectiveDate, SalaryAmount, ChangeReason)
VALUES
(1001, '2018-01-15', 220000.00, 'Initial Salary'),
(1001, '2023-01-01', 240000.00, 'Annual Adjustment'),

(1002, '2019-03-11', 125000.00, 'Initial Salary'),
(1002, '2024-01-01', 145000.00, 'Promotion Adjustment'),

(1003, '2019-04-08', 130000.00, 'Initial Salary'),
(1003, '2024-01-01', 150000.00, 'Annual Adjustment'),

(1004, '2020-02-03', 145000.00, 'Initial Salary'),
(1004, '2024-01-01', 165000.00, 'Annual Adjustment'),

(1005, '2020-06-22', 140000.00, 'Initial Salary'),
(1005, '2024-01-01', 158000.00, 'Annual Adjustment'),

(1006, '2021-01-10', 132000.00, 'Initial Salary'),
(1006, '2024-01-01', 148000.00, 'Annual Adjustment'),

(1007, '2021-04-05', 65000.00, 'Initial Salary'),
(1007, '2024-01-01', 72000.00, 'Annual Adjustment'),

(1008, '2022-05-16', 72000.00, 'Initial Salary'),
(1008, '2024-01-01', 78000.00, 'Market Adjustment'),

(1009, '2021-07-19', 79000.00, 'Initial Salary'),
(1009, '2024-01-01', 88000.00, 'Annual Adjustment'),

(1010, '2020-09-14', 92000.00, 'Initial Salary'),
(1010, '2024-01-01', 105000.00, 'Merit Increase'),

(1011, '2022-01-24', 98000.00, 'Initial Salary'),
(1011, '2024-01-01', 110000.00, 'Annual Adjustment'),

(1012, '2021-08-30', 59000.00, 'Initial Salary'),
(1012, '2024-01-01', 67000.00, 'Performance Increase'),

(1013, '2022-11-07', 58000.00, 'Initial Salary'),
(1013, '2024-01-01', 64000.00, 'Annual Adjustment'),

(1014, '2021-10-18', 70000.00, 'Initial Salary'),
(1014, '2024-01-01', 76000.00, 'Annual Adjustment'),

(1015, '2023-02-13', 43000.00, 'Initial Salary'),
(1015, '2024-01-01', 47000.00, 'Annual Adjustment'),

(1016, '2023-06-12', 59000.00, 'Initial Salary');
GO

/* =========================================================
   Seed Data - Performance Reviews
   ========================================================= */

INSERT INTO PerformanceReviews
(
    EmployeeId, ReviewDate, ReviewerEmployeeId,
    ReviewPeriodStart, ReviewPeriodEnd,
    Rating, ReviewRating,
    Strengths, ImprovementAreas, Comments
)
VALUES
(1007, '2025-01-15', 1002, '2024-01-01', '2024-12-31', 4.20, 'Exceeds Expectations',
 'Strong employee relations and dependable follow-through.',
 'Could improve executive presentation skills.',
 'Chloe consistently handled HR support requests quickly and accurately.'),

(1008, '2025-01-18', 1002, '2024-01-01', '2024-12-31', 4.50, 'Exceeds Expectations',
 'Strong recruiting pipeline development and candidate communication.',
 'Needs to shorten time-to-fill for technical roles.',
 'Ethan improved hiring throughput and candidate quality.'),

(1009, '2025-01-20', 1003, '2024-01-01', '2024-12-31', 4.00, 'Meets Expectations',
 'Reliable month-end close support and strong attention to detail.',
 'Could automate recurring reporting tasks.',
 'Grace remains a solid and dependable finance team member.'),

(1010, '2025-01-22', 1004, '2024-01-01', '2024-12-31', 4.70, 'Outstanding',
 'Excellent infrastructure stability and incident response.',
 'Should delegate more operational work.',
 'Liam played a major role in improving uptime and system reliability.'),

(1011, '2025-01-24', 1004, '2024-01-01', '2024-12-31', 4.60, 'Outstanding',
 'High-quality development work and strong collaboration.',
 'Could document solutions more consistently.',
 'Mia delivered several high-impact internal tools.'),

(1012, '2025-01-26', 1005, '2024-01-01', '2024-12-31', 3.80, 'Meets Expectations',
 'Steady sales activity and good customer relationships.',
 'Needs to improve close rate.',
 'Jacob met most goals and contributed positively to team revenue.'),

(1013, '2025-01-26', 1005, '2024-01-01', '2024-12-31', 4.10, 'Exceeds Expectations',
 'Strong new account growth and persistence.',
 'Could improve forecasting accuracy.',
 'Ella exceeded quota in two quarters and built a healthy pipeline.'),

(1014, '2025-01-28', 1006, '2024-01-01', '2024-12-31', 3.90, 'Meets Expectations',
 'Solid analytical work and dependable reporting.',
 'Could improve stakeholder communication.',
 'James delivered useful operational insights throughout the year.'),

(1015, '2025-01-30', 1002, '2024-01-01', '2024-12-31', 3.60, 'Meets Expectations',
 'Organized and responsive in administrative support.',
 'Needs more confidence handling cross-team requests independently.',
 'Hannah continues to grow into the HR Assistant role.');
GO

/* =========================================================
   Simple Validation Queries
   ========================================================= */

SELECT * FROM Departments ORDER BY DepartmentId;
SELECT * FROM JobTitles ORDER BY JobTitleId;
SELECT * FROM Employees ORDER BY EmployeeId;
SELECT * FROM EmployeeSalaryHistory ORDER BY EmployeeId, EffectiveDate;
SELECT * FROM PerformanceReviews ORDER BY ReviewDate, EmployeeId;
GO