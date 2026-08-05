-- ============================================================
-- 06_sentiment_votes.sql
-- Useful / funny / cool votes correlated with success
-- ============================================================

SELECT
    b.business_id,
    b.name,
    ROUND(AVG(b.stars), 2) AS avg_rating,
    SUM(b.review_count) AS review_count,
    SUM(s.useful_count) AS useful_count,
    SUM(s.funny_count) AS funny_count,
    SUM(s.cool_count) AS cool_count
FROM (
    SELECT
        business_id,
        SUM(useful) AS useful_count,
        SUM(funny)  AS funny_count,
        SUM(cool)   AS cool_count
    FROM review
    GROUP BY business_id
) AS s
JOIN business AS b
    ON b.business_id = s.business_id
WHERE LOWER(b.categories) LIKE '%restaurant%'
  AND b.is_open = 1
GROUP BY b.business_id
ORDER BY review_count DESC
LIMIT 50;
