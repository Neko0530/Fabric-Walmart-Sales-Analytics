# Walmart Sales Analytics in Microsoft Fabric

A beginner-friendly, end-to-end data analytics project built in Microsoft Fabric. It takes the Kaggle Walmart weekly sales data from a raw CSV to a Power BI dashboard in Walmart colours, with simple data governance on top.

![Sales dashboard](screenshots/05_sales_dashboard.jpg)

## The data

The Kaggle "Walmart Sales" dataset has 6,435 rows of weekly sales for 45 stores, from 5 Feb 2010 to 26 Oct 2012. Each row also has a holiday flag, temperature, fuel price, CPI and unemployment rate.

## How it is built

| Step | Fabric item | What happens |
|---|---|---|
| 1. Download | Notebook (Python) | The CSV is saved to the lakehouse `Files/raw` folder |
| 2. Bronze | Notebook (Spark) | The file is loaded as it is into `bronze_walmart_sales` |
| 3. Silver | Notebook (Spark SQL) | Dates are converted, columns renamed, temperature changed to Celsius, and each holiday week gets a name (Super Bowl, Labor Day, Thanksgiving, Christmas) |
| 4. Gold | Notebook (Spark SQL) | A small star schema: `fact_weekly_sales`, `dim_store` (with a Large / Medium / Small size group) and `dim_date` |
| 5. Data quality | Notebook (Spark SQL) | 6 checks are saved to a `dq_checks` table |
| 6. Semantic model | Direct Lake model `sm_walmart_sales` | Relationships, DAX measures with descriptions, and a row-level security role |
| 7. Report | Power BI report | A sales page and a data governance page |

The code for each step is in the [`code`](code) folder, in the same order as the notebook cells. The full notebook is [`fabric/nb_walmart_sales.ipynb`](fabric/nb_walmart_sales.ipynb).

## Dashboard

**Page 1, Walmart Sales Dashboard**
- Cards: Total Sales, Avg Weekly Sales, Holiday Uplift %, Stores, Top Store
- Weekly sales trend line
- Total sales by store
- Average weekly sales by holiday
- Sales share by store size
- Slicers for year and store size

**Page 2, Data Governance**

![Governance page](screenshots/06_governance_page.jpg)

The colours come from [`fabric/walmart_theme.json`](fabric/walmart_theme.json): Walmart blue `#0071CE`, Walmart yellow `#FFC220` and dark blue `#004C91`.

## Key findings

- Total sales over the period were about $6.74 billion.
- Store 20 sold the most ($301.4M), followed by stores 4 and 14. Store 33 sold the least.
- Holiday weeks average 7.8% more sales than normal weeks.
- Thanksgiving week is the strongest, at about $1.47M average weekly sales per store. Christmas week is the weakest, at about $0.96M. The Christmas sales peak falls in the weeks before the holiday week.

## Data governance

The setup is kept simple so a beginner can follow it.

1. **Ownership and documentation.** The semantic model has a description naming the source and the owner. Every DAX measure has a plain-English description.
2. **Medallion layers.** Raw, bronze, silver and gold tables keep the original data separate from the cleaned data.
3. **Data quality checks.** Every load checks the row count, missing sales, negative sales, duplicate store and week rows, failed date conversions and the store count. All 6 checks pass, and the results are shown on the report.
4. **Row-level security.** The `Store 1 Manager` role can only see Store 1.
5. **Endorsement.** The semantic model is marked as Promoted.
6. **Lineage.** The workspace lineage view shows how the data flows from the lakehouse to the report.

![Lineage](screenshots/07_lineage.jpg)

## Files

| Path | Contents |
|---|---|
| `code/` | Notebook steps as separate Python and Spark SQL files |
| `fabric/nb_walmart_sales.ipynb` | The Fabric notebook |
| `fabric/model.tmdl` | TMDL script for the measures, relationships and RLS role |
| `fabric/walmart_theme.json` | Power BI theme in Walmart colours |
| `fabric/Walmart_Sales_Dashboard.pbix` | The report. It is live-connected to the Fabric semantic model, so it needs access to the workspace to show data |
| `screenshots/` | Screenshots of each stage |

## Run it yourself

1. Create a Fabric workspace and a lakehouse called `lh_walmart`.
2. Import `fabric/nb_walmart_sales.ipynb`, attach it to the lakehouse and run all cells.
3. Create a semantic model from the gold tables and `dq_checks`, then run `fabric/model.tmdl` in the TMDL view.
4. Build the report and import `fabric/walmart_theme.json` as the theme.

## Tools

Microsoft Fabric (Lakehouse, Notebooks, Spark SQL, Direct Lake), Power BI, DAX and TMDL.
