-- =====================================================
-- STEP 1: Revenue Validation
-- Purpose: Confirm revenue decline and identify
--          high-level drivers (orders, users, AOV)
-- =====================================================

SELECT
    DATE_TRUNC('month', order_date) AS month,

    -- Volume
    COUNT(order_id) AS total_orders,
    COUNT(DISTINCT user_id) AS paying_users,

    -- Revenue
    SUM(revenue) AS total_revenue,
    SUM(cost) AS total_cost,
    SUM(discount_amount) AS total_discount,
    SUM(revenue) - SUM(cost) AS gross_profit,

    -- Unit Economics
    ROUND(SUM(revenue) / COUNT(order_id), 2) AS avg_order_value,
    ROUND(SUM(revenue) / COUNT(DISTINCT user_id), 2) AS revenue_per_paying_user,
    ROUND(COUNT(order_id) * 1.0 / COUNT(DISTINCT user_id), 2) AS orders_per_paying_user

FROM orders
WHERE order_date >= '2024-01-01'
  AND order_date < '2024-03-01'
GROUP BY 1
ORDER BY 1;