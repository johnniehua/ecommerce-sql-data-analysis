# E-Commerce Sales & Customer Analytics using PostgreSQL

## Project Overview
This project analyzes the UCI Online Retail II dataset (2010–2011) using PostgreSQL. It demonstrates SQL skills through data quality checks, sales analysis, product performance, customer analytics, monthly revenue trends, and RFM customer segmentation.

## Business Questions
- How much positive-sales revenue was recorded?
- Which countries and products generated the highest revenue?
- How did revenue change month over month?
- Which customers contributed the most revenue?
- Which customer segments are most valuable or potentially at risk?

## Dataset
- Source: [UCI Machine Learning Repository – Online Retail II](https://archive.ics.uci.edu/dataset/502/online+retail+ii)
- Period: 2010–2011 worksheet
- Imported staging rows: 541,910
- Currency: GBP (£)
- CSV filename used: `online_retail_2010_2011.csv`

The dataset is not included in this repository. See `data/README.md`.

## Tools
PostgreSQL, DBeaver, SQL, Git, and GitHub.

## Repository Structure
```text
ecommerce-sql-data-analysis/
├── data/README.md
├── sql/
│   ├── 01_database_setup.sql
│   ├── 02_data_cleaning_and_quality_checks.sql
│   ├── 03_data_transformation.sql
│   ├── 04_sales_analysis.sql
│   ├── 05_customer_analysis.sql
│   ├── 06_product_analysis.sql
│   └── 07_advanced_rfm_analysis.sql
├── results/analysis_results.md
├── dashboard/README.md
└── README.md
```

## Data Preparation
The original import is preserved in `staging_online_retail`. The cleaned analysis table is `online_retail_clean`. The cleaning step trims text, converts quantity to integer, parses invoice dates, converts prices to `NUMERIC(12,2)`, and retains missing Customer IDs as NULL.

The SQL scripts assume both tables already exist in database `ecommerce_analysis`. The CSV was imported through DBeaver. Review comments before rerunning table-creation statements.

## Key Findings
- Positive-sales revenue: **£10,666,702.54**
- United Kingdom revenue: **£9,025,222.08** (approximately 84.6%)
- Highest-revenue month: **November 2011 (£1,509,496.33)**
- Highest-revenue regular product: **REGENCY CAKESTAND 3 TIER (£174,484.74)**
- RFM customers with known Customer ID: **4,338**
- Champions: **965 customers**, generating approximately **£5.82 million**

See `results/analysis_results.md` for detailed findings.

## SQL Skills Demonstrated
Filtering, aggregations, GROUP BY, HAVING, sorting, date functions, CTEs, `LAG()`, `NTILE()`, `CASE WHEN`, and safe division with `NULLIF()`.

## Analytical Definitions and Limitations
1. Positive-sales revenue includes rows where invoice does not start with `C`, quantity > 0, and price > 0. It is not net revenue after returns.
2. Cancellations and non-positive quantity/price rows are excluded from positive-sales analyses, not deleted.
3. Missing Customer IDs remain in sales analysis but cannot be included in customer-level RFM.
4. Product ranking excludes identified non-standard codes: `DOT`, `POST`, `M`, `m`, `AMAZONFEE`, `B`, and `S`.
5. RFM uses fixed reference date **2011-12-10**.
6. December 2011 is incomplete and should not be compared directly with full months.
7. `NTILE(5)` creates approximately equal-sized groups; tied values can fall into different buckets at boundaries.

## How to Run
1. Create/connect to PostgreSQL database `ecommerce_analysis`.
2. Import the 2010–2011 CSV worksheet into `staging_online_retail`.
3. Verify staging column mapping.
4. Review and run SQL files in numerical order.
5. Save result exports or dashboard screenshots in the relevant folders.

## Future Improvements
- Validate keys and build a normalized data model.
- Analyze returns and cancellations separately.
- Add customer cohort and retention analysis.
- Build a Power BI or Tableau dashboard.
- Investigate unusual high-quantity transactions.

## Author
SQL portfolio project developed as a practical demonstration of PostgreSQL and data analysis skills.
