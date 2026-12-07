/*=========================================================
    PROJETO: Retail Analytics
    BANCO: Data Warehouse
=========================================================*/

IF DB_ID('RetailAnalyticsDW') IS NOT NULL
BEGIN
    DROP DATABASE RetailAnalyticsDW;
END
GO

CREATE DATABASE RetailAnalyticsDW;
GO

USE RetailAnalyticsDW;
GO