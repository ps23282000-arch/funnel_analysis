select * from marketing_analysis;

--- METRICS PER FUNNEL STAGE----

--- Core Funnel KPIs
SELECT 
    funnel_stage,
    SUM(spend) AS total_spend,
    SUM(impressions) AS total_impressions,
    SUM(clicks) AS total_clicks,
    SUM(conversions) AS total_conversions,
    SUM(revenue) AS total_revenue,

    ROUND(SUM(clicks)/SUM(impressions)*100,2) AS CTR,
    ROUND(SUM(conversions)/SUM(clicks)*100,2) AS CVR,
    ROUND(SUM(revenue)/SUM(spend),2) AS ROAS

FROM marketing_analysis
GROUP BY funnel_stage;


------ Cost Per 1000 Impressions (CPM)
SELECT
    platform,
    funnel_stage,
    SUM(spend) AS total_spend,
    SUM(impressions) AS total_impressions,
    ROUND((SUM(spend) / NULLIF(SUM(impressions), 0)) * 1000, 2) AS CPM
FROM marketing_analysis
GROUP BY  platform, funnel_stage
ORDER BY CPM DESC;

--- Cost Per Click(CPC)
SELECT
    platform,
    funnel_stage,
    SUM(spend) AS total_spend,
    SUM(clicks) AS total_clicks,
    ROUND(SUM(spend) / NULLIF(SUM(clicks), 0), 2) AS CPC
FROM marketing_analysis
GROUP BY platform, funnel_stage
ORDER BY CPC DESC;

---- Cost Per Conversion
SELECT
    platform,
    funnel_stage,
    SUM(spend) AS total_spend,
    SUM(conversions) AS total_conversions,
    ROUND(SUM(spend) / NULLIF(SUM(conversions), 0), 2) AS cost_per_conversion
FROM marketing_analysis
GROUP BY platform, funnel_stage
ORDER BY cost_per_conversion DESC;

----Click Through Rates (CTR)
SELECT
    platform,
    placement,
    funnel_stage,
    SUM(clicks) AS total_clicks,
    SUM(impressions) AS total_impressions,
    ROUND((SUM(clicks) / NULLIF(SUM(impressions), 0)) * 100, 4) AS CTR
FROM marketing_analysis
GROUP BY platform, placement, funnel_stage
ORDER BY CTR DESC;

---- Conversion Rate 
SELECT
    platform,
    funnel_stage,
    SUM(clicks) AS total_clicks,
    SUM(conversions) AS total_conversions,
    ROUND((SUM(conversions) / NULLIF(SUM(clicks), 0)) * 100, 4) AS CVR
FROM marketing_analysis
GROUP BY platform, funnel_stage
ORDER BY CVR DESC;

---- Return On Ad Spend (ROAS)
SELECT
    platform,
    funnel_stage,
    SUM(spend) AS total_spend,
    SUM(revenue) AS total_revenue,
    ROUND(SUM(revenue) / NULLIF(SUM(spend), 0), 2) AS ROAS
FROM marketing_analysis
GROUP BY platform, funnel_stage
ORDER BY ROAS DESC;

----Video view Through Rate 
SELECT
    platform,
    placement,
    SUM(video_views) AS total_video_views,
    SUM(impressions) AS total_impressions,
    ROUND((SUM(video_views) / NULLIF(SUM(impressions), 0)) * 100, 4) AS VTR
FROM marketing_analysis
WHERE video_views > 0
GROUP BY platform, placement
ORDER BY VTR DESC;

----Reach Efficiency- Reach per $ spent
SELECT
    platform,
    SUM(spend) AS total_spend,
    SUM(reach) AS total_reach,
    ROUND(SUM(reach) / NULLIF(SUM(spend), 0), 2) AS reach_per_dollar
FROM marketing_analysis
GROUP BY platform
ORDER BY reach_per_dollar DESC;

---- All Core Metrics Combined
SELECT
    platform,
    funnel_stage,
    account_type,
    theme,
    country,
    market_tier,
    
	SUM(spend) AS total_spend,
    SUM(impressions) AS total_impressions,
    SUM(reach) AS total_reach,
    SUM(clicks) AS total_clicks,
    SUM(conversions) AS total_conversions,
    SUM(revenue) AS total_revenue,
    SUM(video_views) AS total_video_views,

    ROUND((SUM(spend) / NULLIF(SUM(impressions), 0)) * 1000, 2) AS CPM,
    ROUND(SUM(spend) / NULLIF(SUM(clicks), 0), 2) AS CPC,
    ROUND(SUM(spend) / NULLIF(SUM(conversions), 0), 2) AS cost_per_conversion,
    ROUND((SUM(clicks) / NULLIF(SUM(impressions), 0)) * 100, 4) AS CTR,
    ROUND((SUM(conversions) / NULLIF(SUM(clicks), 0)) * 100, 4) AS CVR,
    ROUND(SUM(revenue) / NULLIF(SUM(spend), 0), 2) AS ROAS,
    ROUND((SUM(video_views) / NULLIF(SUM(impressions), 0)) * 100, 4) AS VTR,
    ROUND(SUM(reach) / NULLIF(SUM(spend), 0), 2) AS reach_per_dollar

FROM marketing_analysis
GROUP BY
    platform, funnel_stage,
    account_type, theme, country, market_tier
ORDER BY total_spend DESC;


---FUNNEL STAGE ANALYSIS---

---Spend Distribution Across Funnel Stages 
SELECT
    funnel_stage,
    COUNT(DISTINCT campaign_id) AS num_campaigns,
    ROUND(SUM(spend), 2) AS total_spend,
    ROUND(SUM(spend) / SUM(SUM(spend)) OVER () * 100, 2) AS spend_share,
    SUM(impressions) AS total_impressions,
    SUM(clicks) AS total_clicks,
    SUM(conversions) AS total_conversions,
    SUM(revenue) AS total_revenue
FROM marketing_analysis
GROUP BY funnel_stage
ORDER BY
    CASE funnel_stage
        WHEN 'Awareness'     THEN 1
        WHEN 'Consideration' THEN 2
        WHEN 'Conversion'    THEN 3
    END;
    
 ---Stage Level CTR and CVR Comaprsion
 SELECT
    funnel_stage,
    ROUND((SUM(clicks) / NULLIF(SUM(impressions), 0)) * 100, 4) AS CTR,
    ROUND((SUM(conversions) / NULLIF(SUM(clicks), 0)) * 100, 4) AS CVR,
    ROUND(SUM(spend) / NULLIF(SUM(clicks), 0), 2) AS CPC,
    ROUND(SUM(spend) / NULLIF(SUM(conversions), 0), 2) AS cost_per_conversion,
    ROUND(SUM(revenue) / NULLIF(SUM(spend), 0), 2) AS ROAS
FROM marketing_analysis
GROUP BY funnel_stage
ORDER BY
    CASE funnel_stage
        WHEN 'Awareness'     THEN 1
        WHEN 'Consideration' THEN 2
        WHEN 'Conversion'    THEN 3
    END;
    
----Funnel Dropoff Analysis
WITH stage_totals AS (
    SELECT
        funnel_stage,
        SUM(impressions) AS total_impressions,
        SUM(clicks) AS total_clicks,
        SUM(conversions) AS total_conversions
    FROM marketing_analysis
    GROUP BY funnel_stage
),
pivoted AS (
    SELECT
        MAX(CASE WHEN funnel_stage = 'Awareness' THEN total_impressions END) AS awareness_impressions,
        MAX(CASE WHEN funnel_stage = 'Consideration' THEN total_clicks END) AS consideration_clicks,
        MAX(CASE WHEN funnel_stage = 'Conversion' THEN total_conversions END) AS conversion_conversions
    FROM stage_totals
)
SELECT
    awareness_impressions,
    consideration_clicks,
    conversion_conversions,
    ROUND((consideration_clicks / NULLIF(awareness_impressions, 0)) * 100, 4) AS awareness_to_consideration,
    ROUND((conversion_conversions / NULLIF(consideration_clicks, 0)) * 100, 4) AS consideration_to_conversion,
    ROUND((conversion_conversions / NULLIF(awareness_impressions, 0)) * 100, 6) AS full_funnel_conversion
FROM pivoted;    

---Funnel Performance By Platform
SELECT
    platform,
    funnel_stage,
    ROUND(SUM(spend), 2) AS total_spend,
    SUM(impressions) AS total_impressions,
    SUM(clicks) AS total_clicks,
    SUM(conversions) AS total_conversions,
    SUM(revenue) AS total_revenue,
    ROUND((SUM(clicks) / NULLIF(SUM(impressions), 0)) * 100, 4) AS CTR,
    ROUND((SUM(conversions) / NULLIF(SUM(clicks), 0)) * 100, 4) AS CVR,
    ROUND(SUM(revenue) / NULLIF(SUM(spend), 0), 2) AS ROAS
FROM marketing_analysis
GROUP BY platform, funnel_stage
ORDER BY platform,
    CASE funnel_stage
        WHEN 'Awareness'     THEN 1
        WHEN 'Consideration' THEN 2
        WHEN 'Conversion'    THEN 3
    END;

--Funnel Performance By Country and Market Tier 
SELECT
    country,
    market_tier,
    funnel_stage,
    ROUND(SUM(spend), 2) AS total_spend,
    SUM(conversions) AS total_conversions,
    ROUND(SUM(revenue) / NULLIF(SUM(spend), 0), 2) AS ROAS,
    ROUND((SUM(clicks) / NULLIF(SUM(impressions), 0)) * 100, 4) AS CTR
FROM marketing_analysis
GROUP BY country, market_tier, funnel_stage
ORDER BY market_tier, country,
    CASE funnel_stage
        WHEN 'Awareness'     THEN 1
        WHEN 'Consideration' THEN 2
        WHEN 'Conversion'    THEN 3
    END;

--Funnel Efficiency Score Per Campaign
WITH campaign_metrics AS (
    SELECT
        campaign_id,
        campaign_name,
        platform,
        account_used,
        SUM(spend) AS total_spend,
        SUM(impressions) AS total_impressions,
        SUM(clicks) AS total_clicks,
        SUM(conversions) AS total_conversions,
        SUM(revenue) AS total_revenue,
        ROUND((SUM(clicks) / NULLIF(SUM(impressions), 0)) * 100, 4) AS CTR,
        ROUND((SUM(conversions) / NULLIF(SUM(clicks), 0)) * 100, 4) AS CVR,
        ROUND(SUM(revenue) / NULLIF(SUM(spend), 0), 2) AS ROAS
    FROM marketing_analysis
    GROUP BY campaign_id, campaign_name, platform, account_used
)
SELECT
    *,
    RANK() OVER (ORDER BY ROAS DESC) AS roas_rank,
    RANK() OVER (ORDER BY CTR DESC) AS ctr_rank,
    RANK() OVER (ORDER BY CVR DESC) AS cvr_rank
FROM campaign_metrics
WHERE total_conversions > 0
ORDER BY ROAS DESC;

--High Spend Zero Conversion Campaign
SELECT
    campaign_id,
    campaign_name,
    platform,
    funnel_stage,
    objective,
    country,
    ROUND(SUM(spend), 2) AS total_spend,
    SUM(impressions) AS total_impressions,
    SUM(clicks) AS total_clicks,
    SUM(conversions) AS total_conversions,
    SUM(revenue) AS total_revenue
FROM marketing_analysis
GROUP BY campaign_id, campaign_name, platform, funnel_stage, objective, country
HAVING SUM(conversions) = 0
   AND funnel_stage = 'Conversion'
ORDER BY total_spend DESC;

--Time Based funnel 
SELECT 
    year(event_date),
    month_name,
    funnel_stage,
    SUM(spend) AS total_spend,
    SUM(conversions) AS total_conversions,
    SUM(revenue) AS total_revenue
FROM marketing_analysis
GROUP BY year(event_date), month_name, funnel_stage
ORDER BY year(event_date), month_name;
