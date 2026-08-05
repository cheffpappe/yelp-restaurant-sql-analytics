# Yelp Restaurant SQL Analytics

End-to-end **SQL + Python** analysis of the [Yelp Open Dataset](https://www.yelp.com/dataset): load multi-million-row JSON into SQLite, query restaurant performance, and surface engagement, geography, and timing insights.

Built for portfolio / resume use — demonstrates data engineering (ETL), analytical SQL, and visualization.

---

## Project highlights

| Area | What I did |
|------|------------|
| **ETL** | Chunked JSON → SQLite for 5 tables (~150K businesses, ~1.5M+ reviews, ~2M users) |
| **SQL** | Aggregations, joins, window-style medians, `CASE` segmentation, time bucketing with `strftime` |
| **Analytics** | Engagement by rating, high vs low-rated trends, success scoring, elite-user impact, peak hours |
| **Viz** | Matplotlib / Seaborn heatmaps & time series, Folium success-score map, seasonal decomposition |

### Scale (loaded database)

| Table | Rows (approx.) |
|-------|----------------|
| `business` | 150,346 |
| `checkin` | 131,930 |
| `review` | 1,540,000+ |
| `tip` | 908,915 |
| `user` | 1,987,897 |

Analysis focuses on **open restaurants** (~35K after category + `is_open` filters).

---

## Key findings (from the notebook)

1. **Engagement rises with rating** — higher-star restaurants tend to attract more reviews, check-ins, and tips.
2. **Reviews, check-ins, and tips are correlated** — multi-channel engagement moves together.
3. **Success ≠ volume alone** — a score of `avg_rating × ln(review_count + 1)` balances quality and popularity for city-level ranking.
4. **Elite users punch above their weight** — a smaller elite cohort accounts for a disproportionate share of reviews.
5. **Demand is time-sensitive** — review/tip/check-in activity clusters in clear peak hours (see notebook).

---

## Repo structure

```text
├── Data/                  # Yelp JSON (not in git — see Data/README.md)
├── Notebooks/
│   ├── Database_Creation.ipynb   # Explore / load into SQLite
│   └── SQL_Practice.ipynb        # Full restaurant analytics + charts
├── SQL/                   # Standalone .sql scripts (resume-friendly)
│   ├── 01_schema_exploration.sql
│   ├── 02_restaurant_stats.sql
│   ├── 03_engagement_analysis.sql
│   ├── 04_geographic_success.sql
│   ├── 05_time_series.sql
│   ├── 06_sentiment_votes.sql
│   ├── 07_elite_users.sql
│   └── 08_peak_hours.sql
├── scripts/
│   └── load_yelp_to_sqlite.py    # Reproducible ETL CLI
├── Visual/                # Optional chart exports
├── Output/                # Optional CSV / query exports
├── requirements.txt
└── README.md
```

---

## Skills demonstrated

- **SQL:** filtering, `GROUP BY`, multi-table `JOIN`s, subqueries, conditional aggregation, date/hour extraction  
- **Python:** pandas, SQLAlchemy, sqlite3, matplotlib, seaborn, folium, statsmodels  
- **Data engineering:** chunked ETL for large JSON, SQLite schema inspection, reproducible scripts  
- **Product thinking:** restaurant success metrics, geographic prioritization, peak-hour staffing insight  

---

## Quick start

### 1. Clone & install

```bash
git clone https://github.com/cheffpappe/yelp-restaurant-sql-analytics.git
cd yelp-restaurant-sql-analytics
python -m venv .venv
# Windows:
.venv\Scripts\activate
# macOS/Linux:
# source .venv/bin/activate
pip install -r requirements.txt
```

### 2. Download data

Follow [Data/README.md](Data/README.md) — place Yelp JSON files in `Data/`.

### 3. Build the database

```bash
python scripts/load_yelp_to_sqlite.py
```

Or run `Notebooks/Database_Creation.ipynb`.

### 4. Analyze

- Open `Notebooks/SQL_Practice.ipynb` (connects to `Notebooks/yelp.db`)
- Or run any file under `SQL/` against the database with a SQLite client:

```bash
sqlite3 Notebooks/yelp.db < SQL/02_restaurant_stats.sql
```

---

## Example query — engagement by rating

```sql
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
        COALESCE(LENGTH(cc.date) - LENGTH(REPLACE(cc.date, ',', '')) + 1, 0) AS checkin_count,
        COALESCE(t.tip_count, 0) AS tip_count
    FROM business b
    LEFT JOIN checkin cc ON b.business_id = cc.business_id
    LEFT JOIN (
        SELECT business_id, COUNT(*) AS tip_count
        FROM tip GROUP BY business_id
    ) AS t ON b.business_id = t.business_id
    WHERE LOWER(b.categories) LIKE '%restaurant%'
      AND b.is_open = 1
) AS total
GROUP BY total.avg_rating
ORDER BY total.avg_rating;
```

---

## Notes

- Raw JSON and `yelp.db` are **gitignored** (multi-GB). Clone + download dataset to reproduce.
- Dataset © Yelp — use under the [Yelp Dataset License](https://www.yelp.com/dataset).

---

## Author

**Shanmukh Suvarna** · [GitHub](https://github.com/cheffpappe)
