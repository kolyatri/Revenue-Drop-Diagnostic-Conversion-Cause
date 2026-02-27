-- =====================================================
-- STEP 2.2: Session to Order Conversion
-- Purpose: Identify whether conversion decline
--          explains revenue drop
-- =====================================================

WITH monthly_sessions AS (
    SELECT
        DATE_TRUNC('month', session_start) AS month,
        COUNT(DISTINCT user_id) AS session_users
    FROM sessions
    WHERE session_start >= '2024-01-01'
      AND session_start < '2024-03-01'
    GROUP BY 1
),

monthly_orders AS (
    SELECT
        DATE_TRUNC('month', order_date) AS month,
        COUNT(DISTINCT user_id) AS paying_users
    FROM orders
    WHERE order_date >= '2024-01-01'
      AND order_date < '2024-03-01'
    GROUP BY 1
)

SELECT
    s.month,
    s.session_users,
    o.paying_users,
    o.paying_users * 1.0 / s.session_users AS conversion_rate
FROM monthly_sessions s
LEFT JOIN monthly_orders o
ON s.month = o.month
ORDER BY s.month;