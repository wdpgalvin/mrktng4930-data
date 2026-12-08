-- Tables for database [MarketingMix], exported 2026-12-01T01:01:47
-- Run in an empty database to recreate the tables, then load data\*.csv.
-- IDENTITY settings are kept as comments so the CSVs load without IDENTITY_INSERT.

CREATE TABLE [dbo].[ad_spend] (
    [spend_date] date NOT NULL,
    [campaign_id] int NOT NULL,
    [impressions] int NOT NULL,
    [clicks] int NOT NULL,
    [spend] decimal(10,2) NOT NULL,
    CONSTRAINT [PK_ad_spend] PRIMARY KEY ([spend_date], [campaign_id])
);
GO

CREATE TABLE [dbo].[brands] (
    [brand_id] int NOT NULL,
    [brand_name] nvarchar(50) NOT NULL,
    [category] nvarchar(50) NOT NULL,
    [gross_margin_pct] decimal(5,2) NOT NULL,
    CONSTRAINT [PK__brands__5E5A8E27E4BAE0AC] PRIMARY KEY ([brand_id])
);
GO

CREATE TABLE [dbo].[campaigns] (
    [campaign_id] int NOT NULL,
    [brand_id] int NOT NULL,
    [channel_id] int NOT NULL,
    [campaign_name] nvarchar(100) NOT NULL,
    [objective] nvarchar(20) NOT NULL,
    [start_date] date NOT NULL,
    [end_date] date NOT NULL,
    CONSTRAINT [PK__campaign__905B681C7E56C8AF] PRIMARY KEY ([campaign_id])
);
GO

CREATE TABLE [dbo].[channels] (
    [channel_id] int NOT NULL,
    [channel_name] nvarchar(50) NOT NULL,
    [channel_type] nvarchar(10) NOT NULL,
    CONSTRAINT [PK__channels__2D0861AB4E96CC75] PRIMARY KEY ([channel_id])
);
GO

CREATE TABLE [dbo].[customers] (
    [customer_id] int NOT NULL,
    [brand_id] int NOT NULL,
    [region] nvarchar(30) NOT NULL,
    [signup_date] date NOT NULL,
    CONSTRAINT [PK__customer__CD65CB850EF4FEE1] PRIMARY KEY ([customer_id])
);
GO

CREATE TABLE [dbo].[geo_holdout] (
    [brand_id] int NOT NULL,
    [channel_id] int NOT NULL,
    [region] nvarchar(30) NOT NULL,
    [test_group] nvarchar(10) NOT NULL,
    [households] int NOT NULL,
    [test_start] date NOT NULL,
    [test_end] date NOT NULL,
    CONSTRAINT [PK_geo_holdout] PRIMARY KEY ([brand_id], [region])
);
GO

CREATE TABLE [dbo].[orders] (
    [order_id] int NOT NULL,
    [customer_id] int NOT NULL,
    [brand_id] int NOT NULL,
    [order_datetime] datetime NOT NULL,
    [order_date] date NOT NULL,
    [order_subtotal] decimal(10,2) NOT NULL,
    [discount_amount] decimal(10,2) NOT NULL,
    [order_total] decimal(10,2) NOT NULL,
    [refund_amount] decimal(10,2) NOT NULL,
    [is_first_order] tinyint NOT NULL,
    [first_touch_channel_id] int NULL,
    [last_touch_channel_id] int NULL,
    CONSTRAINT [PK__orders__46596229977B11DB] PRIMARY KEY ([order_id])
);
GO

CREATE TABLE [dbo].[touchpoints] (
    [touchpoint_id] int NOT NULL,
    [customer_id] int NOT NULL,
    [order_id] int NULL,
    [touch_datetime] datetime NOT NULL,
    [channel_id] int NOT NULL,
    [campaign_id] int NULL,
    [touch_type] nvarchar(20) NOT NULL,
    CONSTRAINT [PK__touchpoi__404970484E37BC2B] PRIMARY KEY ([touchpoint_id])
);
GO

-- Foreign keys (run after the data is loaded)
ALTER TABLE [dbo].[ad_spend] ADD CONSTRAINT [FK__ad_spend__campai__3F466844] FOREIGN KEY ([campaign_id]) REFERENCES [dbo].[campaigns] ([campaign_id]);
ALTER TABLE [dbo].[campaigns] ADD CONSTRAINT [FK__campaigns__brand__3B75D760] FOREIGN KEY ([brand_id]) REFERENCES [dbo].[brands] ([brand_id]);
ALTER TABLE [dbo].[campaigns] ADD CONSTRAINT [FK__campaigns__chann__3C69FB99] FOREIGN KEY ([channel_id]) REFERENCES [dbo].[channels] ([channel_id]);
ALTER TABLE [dbo].[customers] ADD CONSTRAINT [FK__customers__brand__4222D4EF] FOREIGN KEY ([brand_id]) REFERENCES [dbo].[brands] ([brand_id]);
ALTER TABLE [dbo].[geo_holdout] ADD CONSTRAINT [FK__geo_holdo__brand__5070F446] FOREIGN KEY ([brand_id]) REFERENCES [dbo].[brands] ([brand_id]);
ALTER TABLE [dbo].[geo_holdout] ADD CONSTRAINT [FK__geo_holdo__chann__5165187F] FOREIGN KEY ([channel_id]) REFERENCES [dbo].[channels] ([channel_id]);
ALTER TABLE [dbo].[orders] ADD CONSTRAINT [FK__orders__brand_id__45F365D3] FOREIGN KEY ([brand_id]) REFERENCES [dbo].[brands] ([brand_id]);
ALTER TABLE [dbo].[orders] ADD CONSTRAINT [FK__orders__customer__44FF419A] FOREIGN KEY ([customer_id]) REFERENCES [dbo].[customers] ([customer_id]);
ALTER TABLE [dbo].[orders] ADD CONSTRAINT [FK__orders__first_to__46E78A0C] FOREIGN KEY ([first_touch_channel_id]) REFERENCES [dbo].[channels] ([channel_id]);
ALTER TABLE [dbo].[orders] ADD CONSTRAINT [FK__orders__last_tou__47DBAE45] FOREIGN KEY ([last_touch_channel_id]) REFERENCES [dbo].[channels] ([channel_id]);
ALTER TABLE [dbo].[touchpoints] ADD CONSTRAINT [FK__touchpoin__campa__4D94879B] FOREIGN KEY ([campaign_id]) REFERENCES [dbo].[campaigns] ([campaign_id]);
ALTER TABLE [dbo].[touchpoints] ADD CONSTRAINT [FK__touchpoin__chann__4CA06362] FOREIGN KEY ([channel_id]) REFERENCES [dbo].[channels] ([channel_id]);
ALTER TABLE [dbo].[touchpoints] ADD CONSTRAINT [FK__touchpoin__custo__4AB81AF0] FOREIGN KEY ([customer_id]) REFERENCES [dbo].[customers] ([customer_id]);
ALTER TABLE [dbo].[touchpoints] ADD CONSTRAINT [FK__touchpoin__order__4BAC3F29] FOREIGN KEY ([order_id]) REFERENCES [dbo].[orders] ([order_id]);
GO
