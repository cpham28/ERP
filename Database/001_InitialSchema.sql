/*
  ERP SMART – initial schema
  Chỉ tạo cấu trúc nền tảng và dữ liệu danh mục demo tối thiểu.
  Chạy trên database riêng ERP_SMART, không chạy trên database Nexupone.
*/
IF DB_ID(N'ERP_SMART') IS NULL
    CREATE DATABASE ERP_SMART;
GO
USE ERP_SMART;
GO

IF OBJECT_ID('dbo.Customers','U') IS NULL
CREATE TABLE dbo.Customers (
    CustomerId INT IDENTITY(1,1) PRIMARY KEY,
    CustomerCode NVARCHAR(30) NOT NULL UNIQUE,
    CustomerName NVARCHAR(250) NOT NULL,
    IsActive BIT NOT NULL CONSTRAINT DF_Customers_IsActive DEFAULT(1),
    CreatedAt DATETIME2 NOT NULL CONSTRAINT DF_Customers_CreatedAt DEFAULT(SYSDATETIME())
);
GO

IF OBJECT_ID('dbo.MealPeriods','U') IS NULL
CREATE TABLE dbo.MealPeriods (
    MealPeriodId BIGINT IDENTITY(1,1) PRIMARY KEY,
    CustomerId INT NOT NULL,
    PeriodYear SMALLINT NOT NULL,
    PeriodMonth TINYINT NOT NULL,
    Status VARCHAR(20) NOT NULL CONSTRAINT DF_MealPeriods_Status DEFAULT('Draft'),
    VatRate DECIMAL(5,2) NOT NULL CONSTRAINT DF_MealPeriods_Vat DEFAULT(8.00),
    CreatedAt DATETIME2 NOT NULL CONSTRAINT DF_MealPeriods_CreatedAt DEFAULT(SYSDATETIME()),
    CONSTRAINT FK_MealPeriods_Customers FOREIGN KEY(CustomerId) REFERENCES dbo.Customers(CustomerId),
    CONSTRAINT UQ_MealPeriods_CustomerMonth UNIQUE(CustomerId, PeriodYear, PeriodMonth),
    CONSTRAINT CK_MealPeriods_Month CHECK(PeriodMonth BETWEEN 1 AND 12)
);
GO

IF OBJECT_ID('dbo.MealRegisterLines','U') IS NULL
CREATE TABLE dbo.MealRegisterLines (
    MealRegisterLineId BIGINT IDENTITY(1,1) PRIMARY KEY,
    MealPeriodId BIGINT NOT NULL,
    WorkDate DATE NOT NULL,
    LunchStandard INT NOT NULL DEFAULT(0),
    LunchMeat INT NOT NULL DEFAULT(0),
    LunchVegetarian INT NOT NULL DEFAULT(0),
    DinnerStandard INT NOT NULL DEFAULT(0),
    DinnerMeat INT NOT NULL DEFAULT(0),
    DinnerVegetarian INT NOT NULL DEFAULT(0),
    Note NVARCHAR(500) NULL,
    CreatedAt DATETIME2 NOT NULL DEFAULT(SYSDATETIME()),
    CONSTRAINT FK_MealRegisterLines_Period FOREIGN KEY(MealPeriodId) REFERENCES dbo.MealPeriods(MealPeriodId),
    CONSTRAINT UQ_MealRegisterLines_PeriodDate UNIQUE(MealPeriodId, WorkDate),
    CONSTRAINT CK_MealRegisterLines_NonNegative CHECK(
      LunchStandard>=0 AND LunchMeat>=0 AND LunchVegetarian>=0 AND
      DinnerStandard>=0 AND DinnerMeat>=0 AND DinnerVegetarian>=0)
);
GO

IF OBJECT_ID('dbo.MealPriceItems','U') IS NULL
CREATE TABLE dbo.MealPriceItems (
    MealPriceItemId INT IDENTITY(1,1) PRIMARY KEY,
    CustomerId INT NOT NULL,
    MealType VARCHAR(30) NOT NULL,
    UnitPrice DECIMAL(18,2) NOT NULL,
    EffectiveFrom DATE NOT NULL,
    EffectiveTo DATE NULL,
    CONSTRAINT FK_MealPriceItems_Customers FOREIGN KEY(CustomerId) REFERENCES dbo.Customers(CustomerId),
    CONSTRAINT CK_MealPriceItems_Price CHECK(UnitPrice>=0)
);
GO

IF OBJECT_ID('dbo.AppUsers','U') IS NULL
CREATE TABLE dbo.AppUsers (
    UserId INT IDENTITY(1,1) PRIMARY KEY,
    UserName NVARCHAR(100) NOT NULL UNIQUE,
    PasswordHash NVARCHAR(500) NOT NULL,
    DisplayName NVARCHAR(200) NOT NULL,
    IsActive BIT NOT NULL DEFAULT(1),
    CreatedAt DATETIME2 NOT NULL DEFAULT(SYSDATETIME())
);
GO

IF OBJECT_ID('dbo.Roles','U') IS NULL
CREATE TABLE dbo.Roles (
    RoleId INT IDENTITY(1,1) PRIMARY KEY,
    RoleCode NVARCHAR(50) NOT NULL UNIQUE,
    RoleName NVARCHAR(150) NOT NULL
);
GO

IF OBJECT_ID('dbo.UserRoles','U') IS NULL
CREATE TABLE dbo.UserRoles (
    UserId INT NOT NULL,
    RoleId INT NOT NULL,
    CONSTRAINT PK_UserRoles PRIMARY KEY(UserId, RoleId),
    CONSTRAINT FK_UserRoles_Users FOREIGN KEY(UserId) REFERENCES dbo.AppUsers(UserId),
    CONSTRAINT FK_UserRoles_Roles FOREIGN KEY(RoleId) REFERENCES dbo.Roles(RoleId)
);
GO

IF NOT EXISTS (SELECT 1 FROM dbo.Customers WHERE CustomerCode='KH-DEMO')
INSERT dbo.Customers(CustomerCode, CustomerName) VALUES ('KH-DEMO', N'Khách hàng mẫu');
GO
