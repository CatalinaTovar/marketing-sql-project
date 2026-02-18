-- Which campaign gave the best return on spend?
SELECT 
    cl.client_name,
    ca.campaign_name,
    ca.budget                                                   AS total_budget,
    SUM(cm.spend)                                               AS actual_spend,
    SUM(cm.conversions)                                         AS total_conversions,
    ROUND(SUM(cm.spend) / SUM(cm.conversions), 2)              AS cost_per_conversion
FROM clients cl
JOIN campaigns ca ON cl.client_id = ca.client_id
JOIN campaign_metrics cm ON ca.campaign_id = cm.campaign_id
GROUP BY cl.client_name, ca.campaign_name, ca.budget
ORDER BY cost_per_conversion ASC;