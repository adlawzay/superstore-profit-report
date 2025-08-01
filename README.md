
# Superstore Sales Analysis using SQL

This project analyzes the Superstore dataset using structured SQL queries and interactive visualizations to uncover sales trends, regional performance, product profitability, and other key business insights. The project integrates data cleaning, relational querying, and dashboard storytelling.

---

## Dataset

- Source: [Kaggle - Superstore Dataset](https://www.kaggle.com/datasets/vivek468/superstore-dataset-final)
- Contains sales records including:
  - Order and ship details
  - Customer and region info
  - Product categories and sub-categories
  - Sales, profit, quantity, and discounts

---

## Tools Used

- **Excel** – for initial data cleaning and reformatting (especially date formats)
- **MySQL** – for writing and running structured queries
- **Power BI** – for interactive data visualization and dashboard creation
- **MySQL Workbench** – for query execution and result export

---

## Project Workflow

1. **Data Cleaning**: Performed in Excel before import (e.g., fixed date columns, removed nulls). ['Dataset'](/Dataset/Sample%20-%20Superstore.csv)
2. **SQL Querying**: Over 15 queries were executed to answer specific business questions. ['Queries'](/queries/queries.sql)
3. **Export**: Query results were saved as `.csv` for reporting. ['Csv_results'](/csv%20result/)
4. **Visualization**: Final insights were compiled into a Power BI dashboard. ['visuals'](/Images/)

---

## Key Queries and Insights

### Top 5 Most Profitable Products

- CSV: [`top_5_products.csv`](/csv%20result/top_5_products.csv)
- Top Product: Canon imageCLASS 2200 Advanced Copier
- Insight: High-end technology products generated significantly more profit than smaller accessories.

### Bottom 5 Least Profitable Products

- CSV: [`bottom_5_products.csv`](/csv%20result//bottom_5_products.csv)
- Insight: Some products consistently resulted in negative profits, highlighting the need to reevaluate pricing or supply strategies.

### Profit and Sales by Region

- CSV: [`profit_sales_by_region.csv`](/csv%20result/total_sales_and_profit_regoin.csv)
- Insight: The West region led in both sales and profit, while Central and South showed high sales with lower profit margins.

### Most Profitable Product in Each Region

- CSV: [`top_product_per_region.csv`](/csv%20result/top_product_Region.csv)
- Insight: Product profitability varies by region, indicating different consumer preferences and buying power.

### Least Profitable Product in Each Region

- CSV: [`worst_product_per_region.csv`](/csv%20result/Bottom_product_Region.csv)
- Insight: Some underperforming products were region-specific, potentially due to misaligned marketing or poor demand.

### Profit by Product Category

- CSV: [`category_profit.csv`](/csv%20result/Category_Profit.csv)
- Insight: Technology is by far the most profitable category, making up over 70% of total profit.

### Technology Sub-Category Profit

- CSV: [`tech_subcategory_profit.csv`](/csv%20result/best_selling_technology.csv)
- Insight: Copiers alone generated over $55,000 in profit, dominating the technology category.

### Top and Bottom Performing States

- CSVs: [`top_states.csv`](/csv%20result/top_5_state.csv), [`bottom_states.csv`](/csv%20result/B0ttom_5_state.csv)
- Insight: California had the highest profit, while Texas had one of the lowest, with a negative profit margin.

### Discount vs. Profit

- CSV: [`discount_vs_profit.csv`](/csv%20result/discount_vs_avgprofit.csv)
- Insight: Higher discounts consistently correlate with lower or negative average profits as show by the [Scatter plot](/Images//Scatter%20plot.png)

### Monthly Sales and Profit Trends

- CSV: [`monthly_trends.csv`](/csv%20result/Profit_Sales_Monthly.csv)
- Insight: Q4 had the strongest performance, especially in November and December.

### Shipping Mode Usage

- CSV: [`ship_mode_usage.csv`](/csv%20result/most_shipping_mode.csv)
- Insight: Standard Class shipping was used the most, likely due to its cost efficiency.

### Yearly Profit Growth

- CSV: [`yearly_profit.csv`](/csv%20result/Yearly_profit.csv)
- Insight: Profits increased year-over-year, with seasonal trends impacting performance.

---

## Power BI Dashboard

The results were visualized in a Power BI dashboard to showcase:
- Monthly profit trends
- Top products by region
- Discount impact
- Category and sub-category performance

### Preview:

![Power BI Dashboard](/Images/dashboard.png)

---

## Folder Structure

```
Superstore-SQL-Analysis/
│
├── data/
│   └── superstore_cleaned.xlsx
│
├── queries/
│   └── queries.sql
│
├── exports/
│   └── *.csv
│
├── visuals/
│   └── dashboard.png
│
└── README.md
```

---

## Learnings & Takeaways

- Applied advanced SQL skills: window functions, aggregation, date formatting
- Practiced structured data analysis with clear business objectives
- Translated raw data into insights for stakeholders
- Used Power BI to build interactive, insight-driven visuals

---

## Credits

- Dataset: Vivek468 via Kaggle  
- Data cleaning, analysis, and visualization by [Lawal Ademola Faruq]
