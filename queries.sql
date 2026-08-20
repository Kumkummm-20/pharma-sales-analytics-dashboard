-- select * from sales_data
-- 1. Overall territory performance ranking
SELECT 
    territory,
    territory_tier,
    ROUND(SUM(achieved_sales), 0) AS total_achieved,
    ROUND(SUM(target_sales), 0) AS total_target,
    ROUND(SUM(achieved_sales) / SUM(target_sales) * 100, 1) AS achievement_pct
FROM sales_data
GROUP BY territory, territory_tier
ORDER BY achievement_pct DESC;

-- 2. Year-Over-Year Growth by Territory
SELECT 
    territory,
    YEAR(date) AS sales_year,
    ROUND(SUM(achieved_sales), 0) AS total_achieved
FROM sales_data
GROUP BY territory, YEAR(date)
ORDER BY territory, sales_year ;

-- 3. YoY Growth %
WITH yearly_sales AS (
    SELECT 
        territory,
        YEAR(date) AS sales_year,
        SUM(achieved_sales) AS total_achieved
    FROM sales_data
    GROUP BY territory, YEAR(date)
)
SELECT 
    territory,
    sales_year,
    total_achieved,
    LAG(total_achieved) OVER (PARTITION BY territory ORDER BY sales_year) AS prev_year_sales,
    ROUND(
        (total_achieved - LAG(total_achieved) OVER (PARTITION BY territory ORDER BY sales_year)) 
        / LAG(total_achieved) OVER (PARTITION BY territory ORDER BY sales_year) * 100, 1
    ) AS yoy_growth_pct
FROM yearly_sales
ORDER BY yoy_growth_pct ASC;

-- 4. Rep-wise Performance Ranking
SELECT 
    rep_id,
    rep_name,
    territory,
    ROUND(SUM(achieved_sales), 0) AS total_achieved,
    ROUND(SUM(target_sales), 0) AS total_target,
    ROUND(SUM(achieved_sales) / SUM(target_sales) * 100, 1) AS achievement_pct
FROM sales_data
GROUP BY rep_id, rep_name, territory
ORDER BY achievement_pct DESC;

-- 5. Drug Category Seasonal Trend Analysis
SELECT 
    drug_category,
    MONTH(date) AS month_num,
    ROUND(AVG(achieved_sales), 0) AS avg_monthly_sales
FROM sales_data
GROUP BY drug_category, MONTH(date)
ORDER BY drug_category, month_num;

-- 6. Best month per category
WITH monthly_avg AS (
    SELECT 
        drug_category,
        MONTH(date) AS month_num,
        AVG(achieved_sales) AS avg_sales
    FROM sales_data
    GROUP BY drug_category, MONTH(date)
),
ranked AS (
    SELECT *,
        RANK() OVER (PARTITION BY drug_category ORDER BY avg_sales DESC) AS rnk
    FROM monthly_avg
)
SELECT drug_category, month_num, ROUND(avg_sales, 0) AS avg_sales
FROM ranked
WHERE rnk = 1;
-- 7. Tier-wise Performance Comparison (Metro vs Tier1 vs Tier2)
SELECT 
    territory_tier,
    COUNT(DISTINCT territory) AS num_territories,
    ROUND(SUM(achieved_sales), 0) AS total_achieved,
    ROUND(SUM(target_sales), 0) AS total_target,
    ROUND(SUM(achieved_sales) / SUM(target_sales) * 100, 1) AS achievement_pct,
    ROUND(SUM(achieved_sales) / COUNT(DISTINCT territory), 0) AS avg_sales_per_territory
FROM sales_data
GROUP BY territory_tier
ORDER BY achievement_pct DESC;

-- 8. Top drug by revenue overall
SELECT 
    drug_name,
    drug_category,
    ROUND(SUM(achieved_sales), 0) AS total_revenue,
    ROUND(SUM(achieved_sales) / (SELECT SUM(achieved_sales) FROM sales_data) * 100, 1) AS pct_of_total_revenue
FROM sales_data
GROUP BY drug_name, drug_category
ORDER BY total_revenue DESC;

-- 8. Rep Consistency Analysis (using STDDEV)
SELECT 
    rep_id,
    rep_name,
    territory,
    ROUND(AVG(achievement_pct), 1) AS avg_achievement_pct,
    ROUND(STDDEV(achievement_pct), 1) AS achievement_volatility
FROM sales_data
GROUP BY rep_id, rep_name, territory
ORDER BY achievement_volatility DESC;
