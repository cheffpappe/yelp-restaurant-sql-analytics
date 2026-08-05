-- ============================================================
-- 04_geographic_success.sql
-- City-level restaurant success scoring
-- Success score used in notebook: avg_rating * LN(review_count + 1)
-- ============================================================

SELECT
    city,
    state,
    AVG(latitude)  AS latitude,
    AVG(longitude) AS longitude,
    ROUND(AVG(stars), 2) AS avg_rating,
    SUM(review_count) AS total_reviews,
    COUNT(*) AS restaurant_count,
    ROUND(AVG(stars) * LN(SUM(review_count) + 1), 2) AS success_score
FROM business
WHERE LOWER(categories) LIKE '%restaurant%'
  AND is_open = 1
GROUP BY state, city
ORDER BY total_reviews DESC
LIMIT 25;
