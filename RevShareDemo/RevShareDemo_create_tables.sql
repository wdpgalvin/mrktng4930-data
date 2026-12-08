-- Tables for database [RevShareDemo], exported 2026-12-01T01:02:08
-- Run in an empty database to recreate the tables, then load data\*.csv.
-- IDENTITY settings are kept as comments so the CSVs load without IDENTITY_INSERT.

CREATE TABLE [dbo].[dim_advertiser] (
    [advertiser_id] int NOT NULL,
    [advertiser_name] varchar(50) NOT NULL,
    [license_id] int NOT NULL,
    CONSTRAINT [PK__dim_adve__C995B9D188944284] PRIMARY KEY ([advertiser_id])
);
GO

CREATE TABLE [dbo].[dim_contract] (
    [contract_id] int NOT NULL,
    [contract_name] varchar(100) NOT NULL,
    [publisher_id] int NOT NULL,
    [advertiser_id] int NOT NULL,
    [product_type] varchar(20) NOT NULL,
    [revenue_split] varchar(10) NOT NULL,
    [platform_pct] decimal(5,2) NOT NULL,
    [publisher_pct] decimal(5,2) NOT NULL,
    CONSTRAINT [PK__dim_cont__F8D66423A01069FB] PRIMARY KEY ([contract_id])
);
GO

CREATE TABLE [dbo].[dim_date] (
    [date_key] int NOT NULL,
    [full_date] date NOT NULL,
    [year] smallint NOT NULL,
    [month] tinyint NOT NULL,
    [month_name] varchar(10) NOT NULL,
    [quarter] tinyint NOT NULL,
    [day_of_week] varchar(10) NOT NULL,
    [is_weekend] bit NOT NULL,
    CONSTRAINT [PK__dim_date__67370B447D036045] PRIMARY KEY ([date_key])
);
GO

CREATE TABLE [dbo].[dim_publisher] (
    [publisher_id] int NOT NULL /* was IDENTITY(1,1) */,
    [publisher_name] varchar(50) NOT NULL,
    CONSTRAINT [PK__dim_publ__3263F29DF69EB46D] PRIMARY KEY ([publisher_id])
);
GO

CREATE TABLE [dbo].[fact_clicks] (
    [click_fact_id] int NOT NULL /* was IDENTITY(1,1) */,
    [click_id] bigint NOT NULL,
    [session_id] int NOT NULL,
    [click_timestamp_utc] datetime NOT NULL,
    [click_timestamp_local] datetime NOT NULL,
    [date_key] int NOT NULL,
    [interaction_type] varchar(20) NOT NULL,
    [gross_price] decimal(8,2) NOT NULL,
    [platform_fee] decimal(8,2) NOT NULL,
    [publisher_payout] decimal(8,2) NOT NULL,
    [contract_price] decimal(8,2) NOT NULL,
    [price_adjustment] decimal(8,2) NOT NULL,
    [publisher_id] int NOT NULL,
    [advertiser_id] int NOT NULL,
    [contract_id] int NOT NULL,
    [product_type] varchar(20) NOT NULL,
    [placement_code] varchar(30) NOT NULL,
    [ad_spec] varchar(50) NOT NULL,
    [page_placement] varchar(30) NOT NULL,
    [account_manager] varchar(30) NOT NULL,
    [state] char(2) NOT NULL,
    [city] varchar(30) NULL,
    [transaction_type_code] tinyint NOT NULL,
    [loan_amount] int NOT NULL,
    [ltv_ratio] decimal(5,2) NOT NULL,
    [credit_tier] varchar(10) NULL,
    [device_type] varchar(10) NULL,
    [reference_id] tinyint NOT NULL,
    [specialty_program_flag] bit NOT NULL,
    [site_id] int NOT NULL,
    [rate_period] varchar(20) NOT NULL,
    [edition_code] varchar(10) NOT NULL,
    [display_name] varchar(50) NOT NULL,
    [utm_source] varchar(30) NULL,
    [utm_medium] varchar(20) NULL,
    [utm_campaign] varchar(30) NULL,
    [utm_term] varchar(30) NULL,
    [utm_content] varchar(20) NULL,
    [status] varchar(20) NOT NULL,
    [sponsored_flag] bit NOT NULL,
    CONSTRAINT [PK__fact_cli__796EBAADCBE9E1D0] PRIMARY KEY ([click_fact_id])
);
GO

CREATE TABLE [dbo].[raw_clicks] (
    [raw_row_id] int NOT NULL /* was IDENTITY(1,1) */,
    [click_id] bigint NOT NULL,
    [session_id] int NOT NULL,
    [click_timestamp_utc] datetime NOT NULL,
    [click_timestamp_local] datetime NOT NULL,
    [interaction_type] varchar(20) NOT NULL,
    [gross_price] decimal(8,2) NOT NULL,
    [platform_fee] decimal(8,2) NOT NULL,
    [publisher_payout] decimal(8,2) NOT NULL,
    [revenue_split] varchar(10) NOT NULL,
    [contract_price] decimal(8,2) NOT NULL,
    [price_adjustment] decimal(8,2) NOT NULL,
    [reference_id] tinyint NOT NULL,
    [publisher_name] varchar(50) NOT NULL,
    [placement_code] varchar(30) NOT NULL,
    [ad_spec] varchar(50) NOT NULL,
    [page_placement] varchar(30) NOT NULL,
    [advertiser_name] varchar(50) NOT NULL,
    [advertiser_account_name] varchar(100) NOT NULL,
    [account_manager] varchar(30) NOT NULL,
    [product_type] varchar(20) NOT NULL,
    [state] char(2) NOT NULL,
    [city] varchar(30) NULL,
    [transaction_type_code] tinyint NOT NULL,
    [loan_amount] int NOT NULL,
    [ltv_ratio] decimal(5,2) NOT NULL,
    [credit_tier] varchar(10) NULL,
    [device_type] varchar(10) NULL,
    [advertiser_id] int NOT NULL,
    [license_id] int NOT NULL,
    [specialty_program_flag] bit NOT NULL,
    [site_id] int NOT NULL,
    [rate_period] varchar(20) NOT NULL,
    [edition_code] varchar(10) NOT NULL,
    [display_name] varchar(50) NOT NULL,
    [utm_source] varchar(30) NULL,
    [utm_medium] varchar(20) NULL,
    [utm_campaign] varchar(30) NULL,
    [utm_term] varchar(30) NULL,
    [utm_content] varchar(20) NULL,
    [contract_id] int NOT NULL,
    [contract_name] varchar(100) NOT NULL,
    [status] varchar(20) NOT NULL,
    [sponsored_flag] bit NOT NULL,
    CONSTRAINT [PK__raw_clic__9BFA2B6043FF9480] PRIMARY KEY ([raw_row_id])
);
GO

-- Foreign keys (run after the data is loaded)
ALTER TABLE [dbo].[dim_contract] ADD CONSTRAINT [FK__dim_contr__adver__412EB0B6] FOREIGN KEY ([advertiser_id]) REFERENCES [dbo].[dim_advertiser] ([advertiser_id]);
ALTER TABLE [dbo].[dim_contract] ADD CONSTRAINT [FK__dim_contr__publi__403A8C7D] FOREIGN KEY ([publisher_id]) REFERENCES [dbo].[dim_publisher] ([publisher_id]);
ALTER TABLE [dbo].[fact_clicks] ADD CONSTRAINT [FK__fact_clic__adver__46E78A0C] FOREIGN KEY ([advertiser_id]) REFERENCES [dbo].[dim_advertiser] ([advertiser_id]);
ALTER TABLE [dbo].[fact_clicks] ADD CONSTRAINT [FK__fact_clic__contr__47DBAE45] FOREIGN KEY ([contract_id]) REFERENCES [dbo].[dim_contract] ([contract_id]);
ALTER TABLE [dbo].[fact_clicks] ADD CONSTRAINT [FK__fact_clic__date___44FF419A] FOREIGN KEY ([date_key]) REFERENCES [dbo].[dim_date] ([date_key]);
ALTER TABLE [dbo].[fact_clicks] ADD CONSTRAINT [FK__fact_clic__publi__45F365D3] FOREIGN KEY ([publisher_id]) REFERENCES [dbo].[dim_publisher] ([publisher_id]);
GO
