-- Project: Retail Sales Performance & Customer Insights
-- Analysis: Overall Sales Performance

SELECT
    SUM(Revenue) AS total_revenue,
    SUM(Quantity) AS total_quantity_sold,
    COUNT(DISTINCT Invoice) AS total_transactions,
    COUNT(DISTINCT CustomerID) AS total_unique_customers,
    AVG(Price) AS average_selling_price
FROM retail_sales;