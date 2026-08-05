-- ============================================================
-- 02_restaurant_stats.sql
-- Focus: open restaurants — descriptive stats & leaderboards
-- ============================================================

-- Open restaurants only
SELECT business_id, name, city, state, stars, review_count, categories
FROM business
WHERE LOWER(categories) LIKE '%restaurant%'
  AND is_open = 1;

-- Descriptive statistics for review_count and stars
SELECT
    COUNT(*)                         AS restaurant_count,
    AVG(review_count)                AS avg_review_count,
    MIN(review_count)                AS min_review_count,
    MAX(review_count)                AS max_review_count,
    AVG(stars)                       AS avg_star_rating,
    MIN(stars)                       AS min_star_rating,
    MAX(stars)                       AS max_star_rating
FROM business
WHERE LOWER(categories) LIKE '%restaurant%'
  AND is_open = 1;

-- Approximate median review_count (SQLite has no MEDIAN)
SELECT review_count AS median_review_count
FROM business
WHERE LOWER(categories) LIKE '%restaurant%'
  AND is_open = 1
ORDER BY review_count
LIMIT 1
OFFSET (
    SELECT COUNT(*) / 2
    FROM business
    WHERE LOWER(categories) LIKE '%restaurant%'
      AND is_open = 1
);

-- Top 10 brands by total reviews (chain aggregation)
SELECT
    name,
    SUM(review_count) AS total_reviews,
    ROUND(AVG(stars), 2) AS avg_stars,
    COUNT(*) AS locations
FROM business
WHERE LOWER(categories) LIKE '%restaurant%'
  AND is_open = 1
GROUP BY name
ORDER BY total_reviews DESC
LIMIT 10;

-- Top 10 by average star rating (min volume filter)
SELECT
    name,
    SUM(review_count) AS total_reviews,
    ROUND(AVG(stars), 2) AS avg_stars,
    COUNT(*) AS locations
FROM business
WHERE LOWER(categories) LIKE '%restaurant%'
  AND is_open = 1
GROUP BY name
HAVING SUM(review_count) >= 50
ORDER BY avg_stars DESC
LIMIT 10;
