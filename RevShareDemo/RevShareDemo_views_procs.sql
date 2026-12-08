-- Views, stored procedures, functions and triggers in [RevShareDemo]

-- VIEW: dbo.vw_clicks_analysis
CREATE   VIEW dbo.vw_clicks_analysis
AS
SELECT
    -- identifiers
    f.click_fact_id,
    f.click_id,
    f.session_id,

    -- when (raw timestamps + friendly date attributes from dim_date)
    f.click_timestamp_utc,
    f.click_timestamp_local,
    d.full_date,
    d.year,
    d.month,
    d.month_name,
    d.quarter,
    d.day_of_week,
    d.is_weekend,

    -- who: publisher (clean, canonical name -- casing issue already resolved)
    p.publisher_id,
    p.publisher_name,

    -- who: advertiser
    a.advertiser_id,
    a.advertiser_name,
    a.license_id,

    -- the deal: contract + revenue split
    c.contract_id,
    c.contract_name,
    c.revenue_split,
    c.platform_pct,
    c.publisher_pct,

    -- what happened
    f.interaction_type,
    f.product_type,

    -- money (publisher_payout already recomputed in fact_clicks -- always foots)
    f.gross_price,
    f.platform_fee,
    f.publisher_payout,
    f.contract_price,
    f.price_adjustment,

    -- placement / creative
    f.placement_code,
    f.ad_spec,
    f.page_placement,
    f.account_manager,
    f.rate_period,
    f.edition_code,
    f.display_name,

    -- visitor / loan context
    f.state,
    f.city,
    f.transaction_type_code,
    f.loan_amount,
    f.ltv_ratio,
    f.credit_tier,
    f.device_type,
    f.reference_id,
    f.specialty_program_flag,
    f.site_id,

    -- attribution
    f.utm_source,
    f.utm_medium,
    f.utm_campaign,
    f.utm_term,
    f.utm_content,

    -- status
    f.status,
    f.sponsored_flag

FROM dbo.fact_clicks f
JOIN dbo.dim_publisher  p ON f.publisher_id  = p.publisher_id
JOIN dbo.dim_advertiser a ON f.advertiser_id = a.advertiser_id
JOIN dbo.dim_contract   c ON f.contract_id   = c.contract_id
JOIN dbo.dim_date       d ON f.date_key      = d.date_key;
GO
