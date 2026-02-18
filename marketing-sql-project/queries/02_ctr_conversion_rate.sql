-- What is the CTR and conversion rate per campaign?
SELECT 
    ca.campaign_name,
    ca.platform,
    SUM(cm.impressions)                                         AS total_impressions,
    SUM(cm.clicks)                                              AS total_clicks,
    SUM(cm.conversions)                                         AS total_conversions,
    ROUND(SUM(cm.clicks) * 100.0 / SUM(cm.impressions), 2)     AS ctr_percent,
    ROUND(SUM(cm.conversions) * 100.0 / SUM(cm.clicks), 2)     AS conversion_rate_percent
FROM campaigns ca
JOIN campaign_metrics cm ON ca.campaign_id = cm.campaign_id
GROUP BY ca.campaign_name, ca.platform
ORDER BY ctr_percent DESC;