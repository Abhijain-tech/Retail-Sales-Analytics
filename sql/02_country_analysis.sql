-- Project: Retail Sales Performance & Customer Insights
-- Analysis: Country-wise Sales Performance
-- Objective: Identify the top 10 countries by revenue.

SELECT
    Country,
    SUM(Revenue) AS total_revenue,
    COUNT(DISTINCT Invoice) AS total_transactions
FROM retail_sales
GROUP BY Country
ORDER BY total_revenue DESC
LIMIT 10;