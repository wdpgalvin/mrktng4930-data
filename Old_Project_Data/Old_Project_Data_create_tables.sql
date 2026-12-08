-- Tables for database [FirstProject], exported 2026-12-01T01:01:26
-- Run in an empty database to recreate the tables, then load data\*.csv.
-- IDENTITY settings are kept as comments so the CSVs load without IDENTITY_INSERT.

CREATE TABLE [dbo].[Items] (
    [asin] nvarchar(50) NOT NULL,
    [brand] nvarchar(50) NULL,
    [title] nvarchar(200) NOT NULL,
    [price] decimal(10,2) NULL,
    [originalPrice] decimal(10,2) NULL
);
GO

CREATE TABLE [dbo].[Review] (
    [asin] nvarchar(50) NOT NULL,
    [rating] tinyint NOT NULL,
    [review_date] date NOT NULL,
    [review_year] smallint NOT NULL,
    [review_month] tinyint NOT NULL,
    [review_week] tinyint NOT NULL,
    [verified] tinyint NULL,
    [helpfulVotes] float NULL
);
GO

