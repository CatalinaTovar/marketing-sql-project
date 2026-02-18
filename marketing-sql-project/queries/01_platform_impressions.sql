-- Which platform gets the most impressions?
SELECT 
    ca.platform,
    SUM(cm.impressions) AS total_impressions,
    SUM(cm.clicks)      AS total_clicks,
    SUM(cm.spend)       AS total_spend
FROM campaigns ca
JOIN campaign_metrics cm ON ca.campaign_id = cm.campaign_id
GROUP BY ca.platform
ORDER BY total_impressions DESC;