-- Views, stored procedures, functions and triggers in [MultiTableDemo]

-- VIEW: dbo.vw_campaign_performance
CREATE   VIEW dbo.vw_campaign_performance
AS
SELECT
    c.campaign_id,
    c.campaign_name,
    c.channel,
    c.start_date,
    c.budget,
    COALESCE(l.lead_count, 0)      AS lead_count,
    COALESCE(l.converted_count, 0) AS converted_leads,
    CAST(ROUND(c.budget * 1.0 / NULLIF(l.lead_count, 0), 2) AS DECIMAL(10, 2)) AS cost_per_lead,
    CAST(ROUND(100.0 * l.converted_count / NULLIF(l.lead_count, 0), 1) AS DECIMAL(5, 1)) AS conversion_rate_pct
FROM dbo.campaigns AS c
LEFT JOIN (
    SELECT campaign_id,
           COUNT(*) AS lead_count,
           SUM(CASE WHEN lead_status = 'Converted' THEN 1 ELSE 0 END) AS converted_count
    FROM dbo.leads
    GROUP BY campaign_id
) AS l ON c.campaign_id = l.campaign_id;
GO
