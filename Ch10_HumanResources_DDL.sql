/* =========================================================
   Human Resources Chapter
   SQL Server version
   ========================================================= */

SET NOCOUNT ON;

IF DB_ID(N'HumanResources') is null

BEGIN
    CREATE DATABASE HumanResources;
END
GO

USE HumanResources;

/* =========================================================
   Cleanup
   ========================================================= */
IF OBJECT_ID('PerformanceReviews', 'U') IS NOT NULL DROP TABLE PerformanceReviews;
IF OBJECT_ID('EmployeeSalaryHistory', 'U') IS NOT NULL DROP TABLE EmployeeSalaryHistory;
IF OBJECT_ID('Employees', 'U') IS NOT NULL DROP TABLE Employees;
IF OBJECT_ID('Departments', 'U') IS NOT NULL DROP TABLE Departments;
IF OBJECT_ID('JobTitles', 'U') IS NOT NULL DROP TABLE JobTitles;

/* =========================================================
   Tables
   ========================================================= */

CREATE TABLE Departments
(
    DepartmentId      INT IDENTITY(1,1) NOT NULL,
    DepartmentName    VARCHAR(100) NOT NULL,
    DepartmentCode    VARCHAR(20)  NOT NULL,
    LocationName      VARCHAR(100) NULL,
    BudgetAmount      DECIMAL(12,2) NULL,
    CreatedDate       DATE NOT NULL CONSTRAINT DF_Departments_CreatedDate DEFAULT (CAST(GETDATE() AS DATE)),
    CONSTRAINT PK_Departments PRIMARY KEY (DepartmentId),
    CONSTRAINT UQ_Departments_DepartmentName UNIQUE (DepartmentName),
    CONSTRAINT UQ_Departments_DepartmentCode UNIQUE (DepartmentCode),
    CONSTRAINT CK_Departments_BudgetAmount CHECK (BudgetAmount IS NULL OR BudgetAmount >= 0)
);
GO

CREATE TABLE JobTitles
(
    JobTitleId        INT IDENTITY(1,1) NOT NULL,
    JobTitleName      VARCHAR(100) NOT NULL,
    JobLevel          VARCHAR(30)  NOT NULL,
    ExemptStatus      VARCHAR(20)  NOT NULL,
    MinSalary         DECIMAL(12,2) NOT NULL,
    MaxSalary         DECIMAL(12,2) NOT NULL,
    CONSTRAINT PK_JobTitles PRIMARY KEY (JobTitleId),
    CONSTRAINT UQ_JobTitles_JobTitleName UNIQUE (JobTitleName),
    CONSTRAINT CK_JobTitles_JobLevel CHECK (JobLevel IN ('Entry','Intermediate','Senior','Lead','Director')),
    CONSTRAINT CK_JobTitles_ExemptStatus CHECK (ExemptStatus IN ('Exempt','Non-Exempt')),
    CONSTRAINT CK_JobTitles_SalaryRange CHECK (MinSalary >= 0 AND MaxSalary >= MinSalary)
);
GO

CREATE TABLE Employees
(
    EmployeeId        INT IDENTITY(1001,1) NOT NULL,
    EmployeeNumber    VARCHAR(20)  NOT NULL,
    FirstName         VARCHAR(50)  NOT NULL,
    LastName          VARCHAR(50)  NOT NULL,
    Email             VARCHAR(150) NOT NULL,
    PhoneNumber       VARCHAR(25)  NULL,
    HireDate          DATE NOT NULL,
    TerminationDate   DATE NULL,
    BirthDate         DATE NULL,
    GenderCode        CHAR(1) NULL,
    DepartmentId      INT NOT NULL,
    Position          INT NOT NULL,
    ManagerId         INT NULL,
    EmploymentStatus  VARCHAR(20) NOT NULL,
    EmploymentType    VARCHAR(20) NOT NULL,
    BaseSalary        DECIMAL(12,2) NOT NULL,
    BonusEligible     BIT NOT NULL CONSTRAINT DF_Employees_BonusEligible DEFAULT (0),
    City              VARCHAR(100) NULL,
    StateCode         CHAR(2) NULL,
    CONSTRAINT PK_Employees PRIMARY KEY (EmployeeId),
    CONSTRAINT UQ_Employees_EmployeeNumber UNIQUE (EmployeeNumber),
    CONSTRAINT UQ_Employees_Email UNIQUE (Email),

    CONSTRAINT FK_Employees_Departments
        FOREIGN KEY (DepartmentId) REFERENCES Departments(DepartmentId),

    CONSTRAINT FK_Employees_Position
        FOREIGN KEY (Position) REFERENCES JobTitles(JobTitleId),

    CONSTRAINT FK_Employees_Manager
        FOREIGN KEY (ManagerId) REFERENCES Employees(EmployeeId),

    CONSTRAINT CK_Employees_EmploymentStatus
        CHECK (EmploymentStatus IN ('Active','Leave','Terminated')),

    CONSTRAINT CK_Employees_EmploymentType
        CHECK (EmploymentType IN ('Full-Time','Part-Time','Contract')),

    CONSTRAINT CK_Employees_GenderCode
        CHECK (GenderCode IS NULL OR GenderCode IN ('F','M','X')),

    CONSTRAINT CK_Employees_BaseSalary
        CHECK (BaseSalary >= 0),

    CONSTRAINT CK_Employees_TerminationDate
        CHECK (TerminationDate IS NULL OR TerminationDate >= HireDate)
);
GO

CREATE TABLE EmployeeSalaryHistory
(
    SalaryHistoryId   INT IDENTITY(1,1) NOT NULL,
    EmployeeId        INT NOT NULL,
    EffectiveDate     DATE NOT NULL,
    SalaryAmount      DECIMAL(12,2) NOT NULL,
    ChangeReason      VARCHAR(100) NOT NULL,
    CONSTRAINT PK_EmployeeSalaryHistory PRIMARY KEY (SalaryHistoryId),
    CONSTRAINT FK_EmployeeSalaryHistory_Employees
        FOREIGN KEY (EmployeeId) REFERENCES Employees(EmployeeId),
    CONSTRAINT CK_EmployeeSalaryHistory_SalaryAmount CHECK (SalaryAmount >= 0)
);
GO

CREATE TABLE PerformanceReviews
(
    ReviewId          INT IDENTITY(1,1) NOT NULL,
    EmployeeId        INT NOT NULL,
    ReviewDate        DATE NOT NULL,
    ReviewerEmployeeId INT NOT NULL,
    ReviewPeriodStart DATE NOT NULL,
    ReviewPeriodEnd   DATE NOT NULL,
    Rating            DECIMAL(3,2) NOT NULL,
    ReviewRating      VARCHAR(20) NOT NULL,
    Strengths         VARCHAR(500) NULL,
    ImprovementAreas  VARCHAR(500) NULL,
    Comments          VARCHAR(1000) NULL,
    CONSTRAINT PK_PerformanceReviews PRIMARY KEY (ReviewId),

    CONSTRAINT FK_PerformanceReviews_Employee
        FOREIGN KEY (EmployeeId) REFERENCES Employees(EmployeeId),

    CONSTRAINT FK_PerformanceReviews_Reviewer
        FOREIGN KEY (ReviewerEmployeeId) REFERENCES Employees(EmployeeId),

    CONSTRAINT CK_PerformanceReviews_PerformanceScore
        CHECK (Rating BETWEEN 1.00 AND 5.00),

    CONSTRAINT CK_PerformanceReviews_ReviewRating
        CHECK (ReviewRating IN ('Needs Improvement','Meets Expectations','Exceeds Expectations','Outstanding')),

    CONSTRAINT CK_PerformanceReviews_Period
        CHECK (ReviewPeriodEnd >= ReviewPeriodStart)
);
GO

/* =========================================================
   Helpful Indexes
   ========================================================= */

CREATE INDEX IX_Employees_DepartmentId ON Employees(DepartmentId);
CREATE INDEX IX_Employees_JobTitleId ON Employees(position);
CREATE INDEX IX_Employees_ManagerEmployeeId ON Employees(ManagerId);
CREATE INDEX IX_Employees_HireDate ON Employees(HireDate);

CREATE INDEX IX_EmployeeSalaryHistory_EmployeeId_EffectiveDate
    ON EmployeeSalaryHistory(EmployeeId, EffectiveDate);

CREATE INDEX IX_PerformanceReviews_EmployeeId_ReviewDate
    ON PerformanceReviews(EmployeeId, ReviewDate);
GO
GO
