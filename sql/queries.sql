-- S&P 500 Financial Performance — Analytical Queries
-- Run against financial.db, table `companies`, after numeric columns
-- (revenue_num, income_num, market_cap_num, margin_num, growth_num)
-- have been parsed from the raw text fields.

-- 1. Summary KPIs across all companies with complete numeric data
SELECT
    SUM(revenue_num) AS combined_revenue,
    SUM(income_num) AS combined_income,
    AVG(margin_num) AS avg_net_margin,
    AVG(growth_num) AS avg_revenue_growth
FROM companies
WHERE revenue_num IS NOT NULL AND income_num IS NOT NULL
  AND margin_num IS NOT NULL AND growth_num IS NOT NULL;

-- 2. Top 10 companies by revenue
SELECT Company, revenue_num, income_num, market_cap_num, margin_num, growth_num
FROM companies
WHERE revenue_num IS NOT NULL
ORDER BY revenue_num DESC
LIMIT 10;

-- 3. Top 10 companies by market capitalization
SELECT Company, market_cap_num, revenue_num, income_num, margin_num, growth_num
FROM companies
WHERE market_cap_num IS NOT NULL
ORDER BY market_cap_num DESC
LIMIT 10;

-- 4. Top 10 companies by net profit margin
SELECT Company, margin_num, revenue_num, income_num, market_cap_num, growth_num
FROM companies
WHERE margin_num IS NOT NULL
ORDER BY margin_num DESC
LIMIT 10;

-- 5. Top 10 companies by quarterly revenue growth (YoY)
SELECT Company, growth_num, revenue_num, income_num, market_cap_num, margin_num
FROM companies
WHERE growth_num IS NOT NULL
ORDER BY growth_num DESC
LIMIT 10;

-- 6. Company count by net margin tier
SELECT
    CASE
        WHEN margin_num < 0 THEN '<0%'
        WHEN margin_num < 10 THEN '0-10%'
        WHEN margin_num < 20 THEN '10-20%'
        WHEN margin_num < 30 THEN '20-30%'
        ELSE '30%+'
    END AS margin_tier,
    COUNT(*) AS company_count
FROM companies
WHERE margin_num IS NOT NULL
GROUP BY margin_tier;
