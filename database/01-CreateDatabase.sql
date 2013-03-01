/*
 * Accounts Payable Receivable System
 * Project #13 - Complete Database Implementation
 * SQL Server 2008/2012
 * Technology: MSSQL, SSIS
 * Created: 2012
 */

USE master;
GO

IF EXISTS (SELECT name FROM sys.databases WHERE name = 'APandARDB')
BEGIN
    ALTER DATABASE APandARDB SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE APandARDB;
END
GO

CREATE DATABASE APandARDB
ON PRIMARY
(
    NAME = 'APandARDB_Data',
    FILENAME = 'C:\SQLData\APandARDB_Data.mdf',
    SIZE = 100MB,
    MAXSIZE = 5GB,
    FILEGROWTH = 10MB
)
LOG ON
(
    NAME = 'APandARDB_Log',
    FILENAME = 'C:\SQLData\APandARDB_Log.ldf',
    SIZE = 50MB,
    MAXSIZE = 1GB,
    FILEGROWTH = 5MB
);
GO

ALTER DATABASE APandARDB SET RECOVERY SIMPLE;
ALTER DATABASE APandARDB SET AUTO_UPDATE_STATISTICS ON;
GO

USE APandARDB;
GO

PRINT 'Database APandARDB created successfully';
PRINT 'Project: Accounts Payable Receivable System';
PRINT 'Description: Invoice and payment tracking with outstanding balances';
GO
