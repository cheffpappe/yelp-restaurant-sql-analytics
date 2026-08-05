-- ============================================================
-- 01_schema_exploration.sql
-- Explore Yelp SQLite schema and row counts
-- ============================================================

-- List all tables
SELECT name
FROM sqlite_master
WHERE type = 'table'
ORDER BY name;

-- Row counts (run per table or as separate queries)
SELECT 'business' AS table_name, COUNT(*) AS row_count FROM business
UNION ALL
SELECT 'checkin',  COUNT(*) FROM checkin
UNION ALL
SELECT 'review',   COUNT(*) FROM review
UNION ALL
SELECT 'tip',      COUNT(*) FROM tip
UNION ALL
SELECT 'user',     COUNT(*) FROM user;

-- Column definitions
PRAGMA table_info(business);
PRAGMA table_info(checkin);
PRAGMA table_info(review);
PRAGMA table_info(tip);
PRAGMA table_info(user);

-- Sample rows
SELECT * FROM business LIMIT 5;
SELECT * FROM review   LIMIT 5;
SELECT * FROM tip      LIMIT 5;
SELECT * FROM user     LIMIT 5;
SELECT * FROM checkin  LIMIT 5;
