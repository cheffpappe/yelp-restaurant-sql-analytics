-- ============================================================
-- 07_elite_users.sql
-- Elite vs non-elite user volume and review contribution
-- ============================================================

SELECT
    CASE
        WHEN elite = '' OR elite IS NULL THEN 'Not Elite'
        ELSE 'Elite'
    END AS elite_status,
    COUNT(*) AS user_count,
    SUM(review_count) AS total_reviews,
    ROUND(AVG(review_count), 2) AS avg_reviews_per_user,
    ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM user), 2) AS pct_of_users,
    ROUND(
        100.0 * SUM(review_count) / (SELECT SUM(review_count) FROM user),
        2
    ) AS pct_of_reviews
FROM user
GROUP BY elite_status;
