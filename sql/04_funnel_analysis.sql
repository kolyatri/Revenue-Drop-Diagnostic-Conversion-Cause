-- =====================================================
-- STEP 2.3: Funnel Breakdown (Ordered by Step)
-- =====================================================

WITH monthly_events AS (
    SELECT
        DATE_TRUNC('month', event_date) AS month,
        event_name,
        CASE
            WHEN event_name = 'view_product' THEN 1
            WHEN event_name = 'add_to_cart' THEN 2
            WHEN event_name = 'checkout_start' THEN 3
        END AS event_step,
        COUNT(DISTINCT user_id) AS users
    FROM events
    WHERE event_date >= '2024-01-01'
      AND event_date < '2024-03-01'
    GROUP BY 1, 2
),

monthly_orders AS (
    SELECT
        DATE_TRUNC('month', order_date) AS month,
        'order' AS event_name,
        4 AS event_step,
        COUNT(DISTINCT user_id) AS users
    FROM orders
    WHERE order_date >= '2024-01-01'
      AND order_date < '2024-03-01'
    GROUP BY 1
)

SELECT *
FROM monthly_events

UNION ALL

SELECT *
FROM monthly_orders

ORDER BY month, event_step;