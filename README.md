# Massachusetts Hospital Quality Analysis

## Overview
This project analyzes hospital quality ratings in Massachusetts using public data from the Centers for Medicare & Medicaid Services (CMS). The goal is to understand how hospitals in the state are rated and whether factors like ownership type are linked to quality.

## Business Question
**Which Massachusetts hospitals receive the highest quality ratings, and does ownership type make a difference?**

## Data
- **Source:** [CMS Hospital General Information](https://data.cms.gov/provider-data/dataset/xubh-q36u)
- **Description:** Information on every Medicare-certified hospital in the US, including location, hospital type, ownership, emergency services, and overall star rating (1–5)
- **Scope:** 85 hospitals in Massachusetts

## Tools
- **SQL (Google BigQuery):** data loading, cleaning, and analysis
- **Power BI:** data visualization *(in progress)*
- **GitHub:** project documentation

## Process
1. Downloaded the hospital dataset from CMS
2. Loaded the CSV into Google BigQuery and created a `hospitals` table
3. Wrote SQL queries to filter, group, and summarize the data
4. Handled missing values by excluding hospitals marked "Not Available"
5. Exported results to CSV for visualization

## Key Findings
1. **Massachusetts has 85 hospitals** in the CMS dataset.
2. **Rating distribution:** Of the 54 rated hospitals, 21 (39%) earned 4 or 5 stars, while 17 (31%) received only 1 or 2 stars. The most common rating was 3 stars (16 hospitals).
3. **Ownership:** Non-profit hospitals, which make up 45 of the 54 rated hospitals in MA, averaged about 3.3 stars, while for-profit (proprietary) hospitals averaged just 2.17 stars, more than a full star lower. Government and VA categories contain only one hospital each, so their averages are not meaningful
4. **Top performers:** All 9 five-star hospitals in Massachusetts are private non-profits, including Massachusetts General Hospital and Brigham and Women's Hospital. Eight of the nine are in the Greater Boston area; Fairview Hospital in Great Barrington is the only five-star hospital in Western Massachusetts.
5. **National comparison:** Massachusetts ranks 27th out of 49 states with an average rating of 3.20 stars, despite being home to nationally known hospitals. It ranks below most New England states, including Rhode Island (8th), Connecticut (13th), and Vermont (20th). Utah leads the nation (4.24), while Mississippi ranks last (2.33). *(States with fewer than 10 rated hospitals were excluded.)*

## Files
| File | Description |
|------|-------------|
| `hospital_analysis.sql` | All SQL queries with comments |
| `Q2_rating_distribution.csv` | Number of MA hospitals by star rating |
| `Q3_rating_by_ownership.csv` | Average rating by ownership type |

## Next Steps
- Build a Power BI dashboard to visualize the findings
- Compare Massachusetts with other states
- Join readmission data to explore the link between ratings and patient outcomes

## Author
**Amina Belcadi**
www.linkedin.com/in/amina-belcadi-665182422 · aminabelcadi07@gmail.com
