# E-Commerce Sales and Customer Analytics Using SQL

**Internship Task 3 — SQL for Data Analysis**

## Objective

Analyze a relational e-commerce database to identify sales trends, customer behavior, product performance and payment preferences, while demonstrating fundamental and intermediate SQL techniques.

## Tools

- SQLite
- DB Browser for SQLite
- SQL
- GitHub for project documentation

## Dataset

The dataset is AI-assisted synthetic data prepared for this internship project. It does not represent transactions from a real company. It covers January–November 2026, with amounts in Indian rupees (INR).

| Table | Rows |
|---|---:|
| customers | 200 |
| products | 48 |
| orders | 700 |
| order_items | 1,410 |
| payments | 700 |
| Total | 3,058 |

The database uses primary and foreign keys to link customers, orders, products, order items and payments. Revenue calculations include only delivered orders and use quantity multiplied by unit price.

## Project structure

```text
SQL_Data_Analysis/
├── Ecommerce_SQL_Dataset/
│   ├── customers.csv
│   ├── products.csv
│   ├── orders.csv
│   ├── order_items.csv
│   ├── payments.csv
│   ├── ecommerce.db
│   ├── ecommerce_database.sql
│   └── Dataset_Info.txt
├── screenshots/
├── analysis_queries.sql
├── Business_Insights.md
└── README.md
```

## SQL analysis

| Query numbers | Concepts | Analysis |
|---|---|---|
| 1–6 | SELECT, WHERE, ORDER BY, GROUP BY, COUNT, AVG, MIN, MAX | Customer and product exploration |
| 7–9 | INNER JOIN, LEFT JOIN, RIGHT JOIN | Customer orders and unmatched records |
| 10–15 | SUM, JOIN, GROUP BY, HAVING | Revenue, monthly trends, top products, repeat customers |
| 16–17 | Subqueries | Products priced above average and customers with delivered orders |
| 18–19 | Aggregations | Order status and paid payment methods |
| 20 | CREATE VIEW | Reusable category sales summary |
| 21–23 | EXPLAIN QUERY PLAN, CREATE INDEX | Date-filter query optimization |

## Key findings

- Total delivered revenue: INR 1,736,265.
- Delivered orders: 578 out of 700.
- Highest-revenue category: Home & Kitchen (INR 537,060).
- Highest-revenue product: Air Fryer (INR 167,976).
- Highest-revenue month: October 2026 (INR 254,863).
- Cancelled orders: 70 (10%).
- Customers with no orders: 21; products never ordered: 2.
- The date index changes the query plan from a table scan to an indexed search.

See [Business_Insights.md](Business_Insights.md) for interpretation and recommendations.

## How to execute

1. Open DB Browser for SQLite (SQLite 3.39+ required for RIGHT JOIN).
2. Select Open Database and load Ecommerce_SQL_Dataset/ecommerce.db.
3. Open the Execute SQL tab and load analysis_queries.sql.
4. Select and run each numbered query group. For Q20, execute both the CREATE VIEW statement and the following SELECT.
5. For the optimization demonstration, remove idx_orders_date if already present using the commented reset instruction in the SQL file. Run Q21 before Q22, then Q23.
6. Save database changes if desired and review the manually captured query screenshots in the screenshots folder.

## Conclusion

This project demonstrates structured SQL analysis, aggregation, relational joins, subqueries, views and index-based query optimization. The findings are illustrative business recommendations based on synthetic data; the index comparison demonstrates a query-plan change, not a measured runtime benchmark.
