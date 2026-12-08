-- Tables for database [MinorLeagueTickets], exported 2026-12-01T01:01:58
-- Run in an empty database to recreate the tables, then load data\*.csv.
-- IDENTITY settings are kept as comments so the CSVs load without IDENTITY_INSERT.

CREATE TABLE [dbo].[accounts] (
    [account_id] int NOT NULL,
    [account_type] nvarchar(15) NOT NULL,
    [city] nvarchar(30) NOT NULL,
    [zip_code] char(5) NOT NULL,
    [signup_date] date NOT NULL,
    [email_opt_in] tinyint NOT NULL,
    CONSTRAINT [PK__accounts__46A222CD6C2C75ED] PRIMARY KEY ([account_id])
);
GO

CREATE TABLE [dbo].[concession_sales] (
    [game_id] int NOT NULL,
    [category] nvarchar(15) NOT NULL,
    [units_sold] int NOT NULL,
    [revenue] decimal(10,2) NOT NULL,
    CONSTRAINT [PK_concession_sales] PRIMARY KEY ([game_id], [category])
);
GO

CREATE TABLE [dbo].[games] (
    [game_id] int NOT NULL,
    [game_date] date NOT NULL,
    [day_of_week] nvarchar(10) NOT NULL,
    [start_time] time(0) NOT NULL,
    [opponent] nvarchar(50) NOT NULL,
    [promotion_id] int NULL,
    [weather] nvarchar(10) NOT NULL,
    [game_time_temp_f] int NOT NULL,
    CONSTRAINT [PK__games__FFE11FCFFBC36F1E] PRIMARY KEY ([game_id])
);
GO

CREATE TABLE [dbo].[promotions] (
    [promotion_id] int NOT NULL,
    [promotion_name] nvarchar(60) NOT NULL,
    [promotion_type] nvarchar(20) NOT NULL,
    [sponsor_name] nvarchar(60) NULL,
    [cost_per_game] decimal(10,2) NOT NULL,
    CONSTRAINT [PK__promotio__2CB9556B20BF91E8] PRIMARY KEY ([promotion_id])
);
GO

CREATE TABLE [dbo].[scans] (
    [scan_id] int NOT NULL,
    [ticket_id] int NOT NULL,
    [scan_datetime] datetime NOT NULL,
    [gate] nvarchar(20) NOT NULL,
    CONSTRAINT [PK__scans__9846B9BB5792BC4A] PRIMARY KEY ([scan_id])
);
GO

CREATE TABLE [dbo].[seat_sections] (
    [section_id] int NOT NULL,
    [section_name] nvarchar(10) NOT NULL,
    [seat_tier] nvarchar(10) NOT NULL,
    [capacity] int NOT NULL,
    [base_price] decimal(10,2) NOT NULL,
    CONSTRAINT [PK__seat_sec__F842676AB16880CD] PRIMARY KEY ([section_id])
);
GO

CREATE TABLE [dbo].[ticket_orders] (
    [order_id] int NOT NULL,
    [account_id] int NOT NULL,
    [order_datetime] datetime NOT NULL,
    [sales_channel] nvarchar(20) NOT NULL,
    CONSTRAINT [PK__ticket_o__46596229B7093DC6] PRIMARY KEY ([order_id])
);
GO

CREATE TABLE [dbo].[tickets] (
    [ticket_id] int NOT NULL,
    [order_id] int NOT NULL,
    [game_id] int NOT NULL,
    [section_id] int NOT NULL,
    [ticket_type] nvarchar(10) NOT NULL,
    [price_paid] decimal(10,2) NOT NULL,
    CONSTRAINT [PK__tickets__D596F96B6D288A19] PRIMARY KEY ([ticket_id])
);
GO

-- Foreign keys (run after the data is loaded)
ALTER TABLE [dbo].[concession_sales] ADD CONSTRAINT [FK__concessio__game___4BAC3F29] FOREIGN KEY ([game_id]) REFERENCES [dbo].[games] ([game_id]);
ALTER TABLE [dbo].[games] ADD CONSTRAINT [FK__games__promotion__3B75D760] FOREIGN KEY ([promotion_id]) REFERENCES [dbo].[promotions] ([promotion_id]);
ALTER TABLE [dbo].[scans] ADD CONSTRAINT [FK__scans__ticket_id__48CFD27E] FOREIGN KEY ([ticket_id]) REFERENCES [dbo].[tickets] ([ticket_id]);
ALTER TABLE [dbo].[ticket_orders] ADD CONSTRAINT [FK__ticket_or__accou__403A8C7D] FOREIGN KEY ([account_id]) REFERENCES [dbo].[accounts] ([account_id]);
ALTER TABLE [dbo].[tickets] ADD CONSTRAINT [FK__tickets__game_id__440B1D61] FOREIGN KEY ([game_id]) REFERENCES [dbo].[games] ([game_id]);
ALTER TABLE [dbo].[tickets] ADD CONSTRAINT [FK__tickets__order_i__4316F928] FOREIGN KEY ([order_id]) REFERENCES [dbo].[ticket_orders] ([order_id]);
ALTER TABLE [dbo].[tickets] ADD CONSTRAINT [FK__tickets__section__44FF419A] FOREIGN KEY ([section_id]) REFERENCES [dbo].[seat_sections] ([section_id]);
GO
