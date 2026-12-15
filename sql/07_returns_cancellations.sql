-- Project: Retail Sales Performance & Customer Insights
-- Analysis: Returns & Cancellation Analysis
-- Objective: Analyze cancelled transactions and negative quantities.

SELECT
    SUM(CASE
        WHEN IsCancelled = TRUE THEN 1
        ELSE 0
    END) AS total_cancelled_rows,

    COUNT(DISTINCT CASE
        WHEN IsCancelled = TRUE THEN Invoice
    END) AS total_cancelled_invoices,

    SUM(CASE
        WHEN Quantity < 0 THEN 1
        ELSE 0
    END) AS total_negative_quantity_rows,

    SUM(CASE
        WHEN IsReturn = TRUE THEN 1
        ELSE 0
    END) AS total_return_flagged_rows,

    SUM(CASE
        WHEN IsCancelled = TRUE THEN Revenue
        ELSE 0
    END) AS cancelled_revenue

FROM retail_all_transactions;