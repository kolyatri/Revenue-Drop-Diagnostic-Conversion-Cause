-- =====================================================
-- STEP 3: Segment Analysis
-- Purpose: Identify which segments experienced
--          checkout-to-order conversion decline
-- =====================================================


-- ----------------------------------
-- Conversion by Device
-- ----------------------------------

WITH checkout_users AS (
    SELECT
        DATE_TRUNC('month', e.event_date) AS month,
        s.device_type,
        COUNT(DISTINCT e.user_id) AS checkout_users
    FROM events e
    JOIN sessions s
        ON e.user_id = s.user_id
    WHERE e.event_name = 'checkout_start'
      AND e.event_date >= '2024-01-01'
      AND e.event_date < '2024-03-01'
    GROUP BY 1, 2
),

order_users AS (
    SELECT
        DATE_TRUNC('month', o.order_date) AS month,
        s.device_type,
        COUNT(DISTINCT o.user_id) AS order_users
    FROM orders o
    JOIN sessions s
        ON o.user_id = s.user_id
    WHERE o.order_date >= '2024-01-01'
      AND o.order_date < '2024-03-01'
    GROUP BY 1, 2
)

SELECT
    c.month,
    c.device_type,
    c.checkout_users,
    o.order_users,
    o.order_users * 1.0 / c.checkout_users AS checkout_to_order_conversion
FROM checkout_users c
LEFT JOIN order_users o
    ON c.month = o.month
    AND c.device_type = o.device_type
ORDER BY c.month, c.device_type;

-- ----------------------------------
-- Conversion by Acquisition Channel
-- ----------------------------------

WITH checkout_users AS (
    SELECT
        DATE_TRUNC('month', e.event_date) AS month,
        u.acquisition_channel,
        COUNT(DISTINCT e.user_id) AS checkout_users
    FROM events e
    JOIN users u
        ON e.user_id = u.user_id
    WHERE e.event_name = 'checkout_start'
      AND e.event_date >= '2024-01-01'
      AND e.event_date < '2024-03-01'
    GROUP BY 1, 2
),

order_users AS (
    SELECT
        DATE_TRUNC('month', o.order_date) AS month,
        u.acquisition_channel,
        COUNT(DISTINCT o.user_id) AS order_users
    FROM orders o
    JOIN users u
        ON o.user_id = u.user_id
    WHERE o.order_date >= '2024-01-01'
      AND o.order_date < '2024-03-01'
    GROUP BY 1, 2
)

SELECT
    c.month,
    c.acquisition_channel,
    c.checkout_users,
    o.order_users,
    o.order_users * 1.0 / c.checkout_users AS checkout_to_order_conversion
FROM checkout_users c
LEFT JOIN order_users o
    ON c.month = o.month
    AND c.acquisition_channel = o.acquisition_channel
ORDER BY c.month, c.acquisition_channel;

-- ----------------------------------
-- Conversion by Country
-- ----------------------------------

WITH checkout_users AS (
    SELECT
        DATE_TRUNC('month', e.event_date) AS month,
        s.country,
        COUNT(DISTINCT e.user_id) AS checkout_users
    FROM events e
    JOIN sessions s
        ON e.user_id = s.user_id
    WHERE e.event_name = 'checkout_start'
      AND e.event_date >= '2024-01-01'
      AND e.event_date < '2024-03-01'
    GROUP BY 1, 2
),

order_users AS (
    SELECT
        DATE_TRUNC('month', o.order_date) AS month,
        s.country,
        COUNT(DISTINCT o.user_id) AS order_users
    FROM orders o
    JOIN sessions s
        ON o.user_id = s.user_id
    WHERE o.order_date >= '2024-01-01'
      AND o.order_date < '2024-03-01'
    GROUP BY 1, 2
)

SELECT
    c.month,
    c.country,
    c.checkout_users,
    o.order_users,
    o.order_users * 1.0 / c.checkout_users AS checkout_to_order_conversion
FROM checkout_users c
LEFT JOIN order_users o
    ON c.month = o.month
    AND c.country = o.country
ORDER BY c.month, c.country;