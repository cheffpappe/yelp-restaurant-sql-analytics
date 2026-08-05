-- ============================================================
-- 05_time_series.sql
-- Monthly engagement & ratings for high vs low rated restaurants
-- ============================================================

-- High-rated (>= 3.5) monthly reviews + tips
SELECT
    r.month_year,
    r.review_count,
    t.tip_count
FROM (
    SELECT
        strftime('%Y-%m', date) AS month_year,
        COUNT(*) AS review_count
    FROM review
    WHERE stars >= 3.5
    GROUP BY month_year
) AS r
JOIN (
    SELECT
        strftime('%Y-%m', tip.date) AS month_year,
        COUNT(*) AS tip_count
    FROM tip
    JOIN business b ON tip.business_id = b.business_id
    WHERE b.stars >= 3.5
      AND LOWER(b.categories) LIKE '%restaurant%'
    GROUP BY month_year
) AS t
    ON r.month_year = t.month_year
ORDER BY r.month_year;

-- Low-rated (< 3.5) monthly reviews + tips
SELECT
    r.month_year,
    r.review_count,
    t.tip_count
FROM (
    SELECT
        strftime('%Y-%m', date) AS month_year,
        COUNT(*) AS review_count
    FROM review
    WHERE stars < 3.5
    GROUP BY month_year
) AS r
JOIN (
    SELECT
        strftime('%Y-%m', tip.date) AS month_year,
        COUNT(*) AS tip_count
    FROM tip
    JOIN business b ON tip.business_id = b.business_id
    WHERE b.stars < 3.5
      AND LOWER(b.categories) LIKE '%restaurant%'
    GROUP BY month_year
) AS t
    ON r.month_year = t.month_year
ORDER BY r.month_year;

-- Average rating over time
SELECT
    strftime('%Y-%m', date) AS month_year,
    ROUND(AVG(stars), 3) AS avg_rating,
    COUNT(*) AS review_count
FROM review
GROUP BY month_year
ORDER BY month_year;
