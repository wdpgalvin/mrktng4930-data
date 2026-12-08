-- Tables for database [Concert], exported 2026-12-01T01:01:26
-- Run in an empty database to recreate the tables, then load data\*.csv.
-- IDENTITY settings are kept as comments so the CSVs load without IDENTITY_INSERT.

CREATE TABLE [dbo].[music] (
    [id] float NULL,
    [song_name] nvarchar(255) NULL,
    [album ] nvarchar(255) NULL,
    [year_of_release] float NULL
);
GO

CREATE TABLE [dbo].[sales] (
    [album ] nvarchar(255) NULL,
    [year_of_release] float NULL,
    [sales] float NULL
);
GO

