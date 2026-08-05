"""
Load Yelp Open Dataset JSON files into a local SQLite database.

Usage (from project root):
    python scripts/load_yelp_to_sqlite.py

Requires JSON files in Data/ (see Data/README.md).
Writes Notebooks/yelp.db (gitignored — multi-GB).
"""

from __future__ import annotations

import json
from pathlib import Path

import pandas as pd
from sqlalchemy import create_engine

ROOT = Path(__file__).resolve().parents[1]
DATA_DIR = ROOT / "Data"
DB_PATH = ROOT / "Notebooks" / "yelp.db"

TABLES = {
    "business": "yelp_academic_dataset_business.json",
    "checkin": "yelp_academic_dataset_checkin.json",
    "review": "yelp_academic_dataset_review.json",
    "tip": "yelp_academic_dataset_tip.json",
    "user": "yelp_academic_dataset_user.json",
}

CHUNK_SIZE = 10_000


def load_json_table(table: str, filename: str, engine) -> None:
    path = DATA_DIR / filename
    if not path.exists():
        raise FileNotFoundError(
            f"Missing {path}. Download the Yelp Open Dataset into Data/."
        )

    print(f"Loading {table} from {filename} ...")
    chunk: list[dict] = []
    first = True
    rows = 0

    with path.open("r", encoding="utf-8") as f:
        for line in f:
            chunk.append(json.loads(line))
            if len(chunk) == CHUNK_SIZE:
                pd.DataFrame(chunk).to_sql(
                    table,
                    engine,
                    if_exists="replace" if first else "append",
                    index=False,
                )
                rows += len(chunk)
                first = False
                chunk.clear()
                if rows % 100_000 == 0:
                    print(f"  ... {rows:,} rows")

    if chunk:
        pd.DataFrame(chunk).to_sql(
            table,
            engine,
            if_exists="replace" if first else "append",
            index=False,
        )
        rows += len(chunk)

    print(f"  Done: {rows:,} rows -> {table}")


def main() -> None:
    DB_PATH.parent.mkdir(parents=True, exist_ok=True)
    if DB_PATH.exists():
        DB_PATH.unlink()

    engine = create_engine(f"sqlite:///{DB_PATH.as_posix()}")
    for table, filename in TABLES.items():
        load_json_table(table, filename, engine)

    print(f"\nSQLite database ready: {DB_PATH}")


if __name__ == "__main__":
    main()
