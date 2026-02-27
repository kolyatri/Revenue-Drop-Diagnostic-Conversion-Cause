-- =====================================================
-- STEP 2.1: Traffic Analysis
-- Purpose: Determine whether traffic decline explains
--          revenue drop
-- =====================================================

SELECT
    DATE_TRUNC('month', session_start) AS month,
    COUNT(session_id) AS total_sessions,
    COUNT(DISTINCT user_id) AS active_users,
    COUNT(session_id) * 1.0 / COUNT(DISTINCT user_id) AS sessions_per_user
FROM sessions
WHERE session_start >= '2024-01-01'
  AND session_start < '2024-03-01'
GROUP BY 1
ORDER BY 1;