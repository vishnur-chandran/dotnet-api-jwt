-- DotNetApiJwtDb schema. Run against a fresh database.
USE DotNetApiJwtDb;
GO

CREATE TABLE dbo.Users (
    Id           INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    FullName     NVARCHAR(100)  NOT NULL,
    Email        NVARCHAR(256)  NOT NULL,
    PasswordHash NVARCHAR(512)  NOT NULL,
    Role         NVARCHAR(20)   NOT NULL CONSTRAINT DF_Users_Role DEFAULT ('User'),
    CreatedAtUtc DATETIME2      NOT NULL CONSTRAINT DF_Users_Created DEFAULT (SYSUTCDATETIME())
);
CREATE UNIQUE INDEX UX_Users_Email ON dbo.Users (Email);
GO

CREATE TABLE dbo.Products (
    Id           INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    Name         NVARCHAR(200)  NOT NULL,
    Description  NVARCHAR(1000) NULL,
    Price        DECIMAL(18,2)  NOT NULL CONSTRAINT CK_Products_Price CHECK (Price >= 0),
    Stock        INT            NOT NULL CONSTRAINT CK_Products_Stock CHECK (Stock >= 0),
    CreatedAtUtc DATETIME2      NOT NULL CONSTRAINT DF_Products_Created DEFAULT (SYSUTCDATETIME()),
    UpdatedAtUtc DATETIME2      NULL
);
CREATE INDEX IX_Products_Name ON dbo.Products (Name);
GO
