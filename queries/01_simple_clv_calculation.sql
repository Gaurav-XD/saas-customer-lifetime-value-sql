-- ================================================================
-- CLV ANALYSIS
-- ================================================================
-- Calculate total revenue (CLV) per customer
-- ================================================================

SELECT 
    c.customer_id,
    c.company_name,
    c.initial_tier,
    c.signup_date,
    c.is_active,
    COUNT(i.invoice_id) as total_invoices,
    SUM(i.amount) as customer_lifetime_value,
    ROUND(AVG(i.amount), 2) as avg_invoice_amount,
    ROUND(DATEDIFF(COALESCE(c.churn_date, CURDATE()), c.signup_date) / 30, 1) as lifetime_months,
    ROUND(SUM(i.amount) / NULLIF(DATEDIFF(COALESCE(c.churn_date, CURDATE()), c.signup_date) / 30, 0), 2) as avg_monthly_revenue
FROM customers c
LEFT JOIN invoices i ON c.customer_id = i.customer_id AND i.payment_status = 'Paid'
GROUP BY c.customer_id, c.company_name, c.initial_tier, c.signup_date, c.is_active, c.churn_date
ORDER BY customer_lifetime_value DESC;