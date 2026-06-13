# Sales Data Analytics Dashboard

## Overview
This project analyzes sales and order data using **SQL**, **Excel**, and **Tableau**. The goal is to turn raw sales records into clear business insights about revenue, profit, customer segments, product categories, regional performance, monthly trends, and the impact of discounts.

The project is designed as a practical analytics portfolio project for data analyst, business analyst, CRM analyst, operations analyst, and finance analyst roles.

---

## Business Questions
This analysis answers questions such as:

1. What are the total sales, profit, quantity sold, and order volume?
2. Which regions generate the most revenue and profit?
3. Which product categories and sub-categories perform best?
4. How do customer segments compare in sales and profitability?
5. How do monthly sales and profit trends change over time?
6. Which products drive the most sales?
7. How do discounts affect profit margin?

---

## Dataset and Schema
The project uses sales/order data organized around four core business entities:

### Tables
| Table | Description |
|---|---|
| `customers` | Customer information, including customer ID, name, segment, region, state, and city |
| `orders` | Order-level information, including order ID, customer ID, order date, ship date, and shipping mode |
| `products` | Product information, including product ID, product name, category, and sub-category |
| `order_items` | Transaction-level sales data, including sales, profit, quantity, discount, order ID, and product ID |

### Relationships
- One customer can have many orders.
- One order can contain many order items.
- One product can appear in many order items.

```text
customers → orders → order_items ← products
```

---

## Tools Used
- **SQL**: Data analysis, joins, aggregations, KPI calculations, trend analysis
- **Excel**: Data cleaning, formatting, and initial review
- **Tableau**: Dashboard building and business visualizations
- **GitHub**: Project documentation and version control

---

## Key SQL Analysis
The SQL files in the `sql/` folder include:

| File | Purpose |
|---|---|
| `01_create_schema.sql` | Creates the project tables and relationships |
| `02_kpi_summary.sql` | Calculates total sales, profit, quantity, orders, and profit margin |
| `03_monthly_sales_trends.sql` | Shows monthly sales and profit trends |
| `04_sales_by_region_category.sql` | Breaks down performance by region and product category |
| `05_customer_segment_performance.sql` | Compares customer segments by revenue and profitability |
| `06_discount_profitability.sql` | Analyzes how discounts affect profit margin |
| `07_top_products.sql` | Identifies top products by sales and profit |
| `08_subcategory_profit_margin.sql` | Compares profitability across sub-categories |

---

## Dashboard
The Tableau dashboard is designed to show:

- Total sales
- Total profit
- Total quantity sold
- Total orders
- Sales and profit by region
- Sales and profit by category and sub-category
- Monthly sales and profit trends
- Customer segment performance
- Discount impact on profitability

Dashboard screenshots should be saved in the `screenshots/` folder.

---

## Key Findings
Because exact results depend on the final dataset, these findings can be updated once the analysis is run:

1. Sales and profit performance vary across regions, categories, and customer segments.
2. Some high-sales areas may not always produce the strongest profit margins.
3. Discounts can increase sales volume but may reduce profitability when applied too heavily.
4. Monthly trend analysis helps identify stronger and weaker sales periods.
5. Product and sub-category analysis helps show which areas drive business performance.

---

## Repository Structure
```text
sales-data-analytics-dashboard/
│
├── README.md
├── data/
│   └── README.md
├── dashboard/
│   └── README.md
├── screenshots/
│   └── README.md
└── sql/
    ├── 01_create_schema.sql
    ├── 02_kpi_summary.sql
    ├── 03_monthly_sales_trends.sql
    ├── 04_sales_by_region_category.sql
    ├── 05_customer_segment_performance.sql
    ├── 06_discount_profitability.sql
    ├── 07_top_products.sql
    └── 08_subcategory_profit_margin.sql
```

---

## How to Run
1. Download or clone this repository.
2. Add the cleaned sales dataset to the `data/` folder.
3. Run `01_create_schema.sql` to create the tables.
4. Load the sales data into the tables.
5. Run the SQL analysis files in the `sql/` folder.
6. Use the results to build or update the Tableau dashboard.
7. Save dashboard screenshots in the `screenshots/` folder.

---

## Notes
If your dataset uses different table or column names, adjust the SQL queries to match the final data structure.
