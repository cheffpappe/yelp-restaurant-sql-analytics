-- ============================================================
-- 08_peak_hours.sql
-- Busiest hours for restaurant engagement
-- ============================================================

-- Reviews by hour of day
SELECT
    CAST(strftime('%H', date) AS INTEGER) AS hour,
    COUNT(*) AS review_count
FROM review
GROUP BY hour
ORDER BY hour;

-- Tips by hour of day
SELECT
    CAST(strftime('%H', date) AS INTEGER) AS hour,
    COUNT(*) AS tip_count
FROM tip
GROUP BY hour
ORDER BY hour;

-- Note: check-in timestamps are comma-separated in one row per business.
-- Peak-hour check-in parsing is handled in the Python notebook
-- (Notebooks/SQL_Practice.ipynb) by expanding the CSV-like date field.
