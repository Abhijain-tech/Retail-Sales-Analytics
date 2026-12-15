-- Project: Retail Sales Performance & Customer Insights
-- Analysis: Monthly Sales Trends
-- Objective: Analyze revenue and transactions month by month.

SELECT
    OrderYear,
    Month,
    SUM(Revenue) AS monthly_revenue,
    COUNT(DISTINCT Invoice) AS total_transactions
FROM retail_sales
GROUP BY
    OrderYear,
    Month
ORDER BY
    OrderYear ASC,
    Month ASC;