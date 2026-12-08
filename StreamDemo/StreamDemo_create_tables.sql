-- Tables for database [StreamDemo], exported 2026-12-01T01:02:33
-- Run in an empty database to recreate the tables, then load data\*.csv.
-- IDENTITY settings are kept as comments so the CSVs load without IDENTITY_INSERT.

CREATE TABLE [dbo].[dim_subscriber] (
    [subscriber_id] int NOT NULL,
    [signup_date] date NOT NULL,
    [plan_tier] varchar(10) NOT NULL,
    [monthly_price] decimal(6,2) NOT NULL,
    [region] varchar(20) NOT NULL,
    [status] varchar(10) NOT NULL,
    [cancel_date] date NULL,
    CONSTRAINT [PK__dim_subs__2560B2FC5CE62F55] PRIMARY KEY ([subscriber_id])
);
GO

CREATE TABLE [dbo].[dim_title] (
    [title_id] int NOT NULL,
    [title_name] varchar(100) NOT NULL,
    [content_type] varchar(10) NOT NULL,
    [genre] varchar(30) NOT NULL,
    [is_original] bit NOT NULL,
    [release_year] int NOT NULL,
    CONSTRAINT [PK__dim_titl__1062D97723F743AE] PRIMARY KEY ([title_id])
);
GO

CREATE TABLE [dbo].[fact_viewing] (
    [view_id] int NOT NULL,
    [subscriber_id] int NOT NULL,
    [title_id] int NOT NULL,
    [watch_date] date NOT NULL,
    [minutes_watched] int NOT NULL,
    [completed_flag] bit NOT NULL,
    CONSTRAINT [PK__fact_vie__B5A34EE24F4A0974] PRIMARY KEY ([view_id])
);
GO

-- Foreign keys (run after the data is loaded)
ALTER TABLE [dbo].[fact_viewing] ADD CONSTRAINT [FK_fact_viewing_subscriber] FOREIGN KEY ([subscriber_id]) REFERENCES [dbo].[dim_subscriber] ([subscriber_id]);
ALTER TABLE [dbo].[fact_viewing] ADD CONSTRAINT [FK_fact_viewing_title] FOREIGN KEY ([title_id]) REFERENCES [dbo].[dim_title] ([title_id]);
GO
