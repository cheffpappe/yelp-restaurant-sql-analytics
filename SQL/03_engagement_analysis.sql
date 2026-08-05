-- ============================================================
-- 03_engagement_analysis.sql
-- Reviews, check-ins, and tips vs star rating
-- ============================================================

-- Check-in counts per business
-- (checkin.date is a comma-separated list of timestamps)
SELECT
    business_id,
    LENGTH(date) - LENGTH(REPLACE(date, ',', '')) + 1 AS checkin_count
FROM checkin;

-- Tip counts per business
SELECT
    business_id,
    COUNT(*) AS tip_count
FROM tip
GROUP BY business_id;

-- Average engagement by star rating (open restaurants)
SELECT
    total.avg_rating AS rating,
    ROUND(AVG(total.review_count), 2)  AS avg_review_count,
    ROUND(AVG(total.checkin_count), 2) AS avg_checkin_count,
    ROUND(AVG(total.tip_count), 2)     AS avg_tip_count
FROM (
    SELECT
        b.business_id,
        b.review_count,
        b.stars AS avg_rating,
        COALESCE(
            LENGTH(cc.date) - LENGTH(REPLACE(cc.date, ',', '')) + 1,
            0
        ) AS checkin_count,
        COALESCE(t.tip_count, 0) AS tip_count
    FROM business b
    LEFT JOIN checkin cc
        ON b.business_id = cc.business_id
    LEFT JOIN (
        SELECT business_id, COUNT(*) AS tip_count
        FROM tip
        GROUP BY business_id
    ) AS t
        ON b.business_id = t.business_id
    WHERE LOWER(b.categories) LIKE '%restaurant%'
      AND b.is_open = 1
) AS total
GROUP BY total.avg_rating
ORDER BY total.avg_rating;

-- High-rated (>= 3.5) vs low-rated engagement
SELECT
    CASE
        WHEN b.stars >= 3.5 THEN 'High-Rated'
        ELSE 'Low-Rated'
    END AS category,
    COUNT(*) AS restaurants,
    ROUND(AVG(b.review_count), 2) AS avg_reviews,
    ROUND(AVG(COALESCE(
        LENGTH(cc.date) - LENGTH(REPLACE(cc.date, ',', '')) + 1, 0
    )), 2) AS avg_checkins,
    ROUND(AVG(COALESCE(t.tip_count, 0)), 2) AS avg_tips
FROM business b
LEFT JOIN checkin cc ON b.business_id = cc.business_id
LEFT JOIN (
    SELECT business_id, COUNT(*) AS tip_count
    FROM tip
    GROUP BY business_id
) AS t ON b.business_id = t.business_id
WHERE LOWER(b.categories) LIKE '%restaurant%'
  AND b.is_open = 1
GROUP BY category;
