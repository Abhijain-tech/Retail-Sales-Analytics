-- Project: Retail Sales Performance & Customer Insights
-- Analysis: Product Performance Analysis
-- Objective: Identify the top 10 products based on revenue.

SELECT
    StockCode,
    Description,
    SUM(Quantity) AS total_quantity,
    SUM(Revenue) AS total_revenue
FROM retail_sales
GROUP BY
    StockCode,
    Description
ORDER BY
    total_revenue DESC
LIMIT 10;