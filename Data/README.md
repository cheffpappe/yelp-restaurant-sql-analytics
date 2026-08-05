# Data directory

Place the **Yelp Open Dataset** JSON files here before running the ETL notebook.

## Required files

| File | Approx. size | Loads into table |
|------|--------------|------------------|
| `yelp_academic_dataset_business.json` | ~120 MB | `business` |
| `yelp_academic_dataset_checkin.json` | ~290 MB | `checkin` |
| `yelp_academic_dataset_review.json` | ~5 GB | `review` |
| `yelp_academic_dataset_tip.json` | ~180 MB | `tip` |
| `yelp_academic_dataset_user.json` | ~3 GB | `user` |

## How to get the dataset

1. Visit [Yelp Open Dataset](https://www.yelp.com/dataset)
2. Accept the dataset license / terms
3. Download and extract the JSON files into this `Data/` folder

> These files are intentionally **not** committed to GitHub (multi-GB).  
> After loading, the SQLite database is written to `Notebooks/yelp.db` (also gitignored).
