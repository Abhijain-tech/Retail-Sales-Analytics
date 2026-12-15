-- Project: Retail Sales Performance & Customer Insights
-- Analysis: Customer Segmentation
-- Objective: Classify customers based on their total spending.

SELECT
    CustomerID,
    SUM(Revenue) AS total_spending,
    CASE
        WHEN SUM(Revenue) > 10000 THEN 'High Value'
        WHEN SUM(Revenue) >= 1000 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS customer_segment
FROM retail_sales
WHERE CustomerID IS NOT NULL
GROUP BY CustomerID
ORDER BY total_spending DESC;