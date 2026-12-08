-- Tables for database [MultiTableDemo], exported 2026-12-01T01:02:08
-- Run in an empty database to recreate the tables, then load data\*.csv.
-- IDENTITY settings are kept as comments so the CSVs load without IDENTITY_INSERT.

CREATE TABLE [dbo].[campaigns] (
    [campaign_id] int NOT NULL,
    [campaign_name] nvarchar(100) NULL,
    [channel] nvarchar(50) NULL,
    [budget] decimal(10,2) NULL,
    [start_date] date NULL,
    CONSTRAINT [PK__campaign__905B681C99678DDF] PRIMARY KEY ([campaign_id])
);
GO

CREATE TABLE [dbo].[customers] (
    [customer_id] int NOT NULL,
    [customer_name] nvarchar(100) NULL,
    [state] nvarchar(2) NULL,
    [loyalty_points] int NULL,
    CONSTRAINT [PK__customer__CD65CB85376C5816] PRIMARY KEY ([customer_id])
);
GO

CREATE TABLE [dbo].[leads] (
    [lead_id] int NOT NULL,
    [campaign_id] int NULL,
    [lead_date] date NULL,
    [lead_status] nvarchar(20) NULL,
    [created_date] date NULL,
    CONSTRAINT [PK__leads__B54D340B9DA9E14A] PRIMARY KEY ([lead_id])
);
GO

CREATE TABLE [dbo].[orders] (
    [order_id] int NOT NULL,
    [customer_id] int NULL,
    [order_date] date NULL,
    [order_total] decimal(10,2) NULL,
    CONSTRAINT [PK__orders__4659622940E7E9A7] PRIMARY KEY ([order_id])
);
GO

