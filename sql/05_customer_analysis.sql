-- Project: Retail Sales Performance & Customer Insights
-- Analysis: Customer Behaviour
-- Objective: Identify the top 10 customers based on spending.

SELECT
    CustomerID,
    SUM(Revenue) AS total_spending,
    COUNT(DISTINCT Invoice) AS customer_orders,
    SUM(Quantity) AS total_quantity
FROM retail_sales
WHERE CustomerID IS NOT NULL
GROUP BY CustomerID
ORDER BY total_spending DESC
LIMIT 10;