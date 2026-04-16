# ShopEase E-Commerce Database — SQL Analysis

## Project Overview
End-to-end SQL analysis of a fictional e-commerce business "ShopEase". Raw CSV data was migrated into a relational database and 20 SQL queries were written to extract business insights around revenue, customers, products, and inventory.

---

## Tools Used
- SQL (PostgreSQL)
- CSV data migration

---

## Database Structure
| Table | Description |
|---|---|
| customers | 15 registered customers across 9 cities |
| products | 20 products across 6 categories |
| categories | 6 product categories |
| orders | 40 orders with quantities and amounts |

---

## Key Business Metrics
| Metric | Value |
|---|---|
| Total Revenue | ₹57,356 |
| Total Orders | 40 |
| Total Customers | 15 |
| Total Products | 20 |
| Average Order Value | ₹1,433.90 |
| Top Category by Revenue | Electronics (₹14,138) |
| Top Customer by Spending | Rahul Sharma (₹6,645) |

---

## SQL Queries Covered (20 Total)

| Query | Description |
|---|---|
| 4.1 | Total number of customers |
| 4.2 | Total number of products |
| 4.3 | List all categories |
| 4.4 | Total revenue from all orders |
| 4.5 | Total number of orders |
| 4.6 | Category-wise revenue |
| 4.7 | Customer-wise total spending |
| 4.8 | Number of orders per customer |
| 4.9 | Top 5 best-selling products |
| 4.10 | Monthly revenue trend |
| 4.11 | Average order value |
| 4.12 | City-wise customer count |
| 4.13 | Low stock products (below 100 units) |
| 4.14 | Category-wise product count |
| 4.15 | Revenue by category and month |
| 4.16 | High-spending customers (above ₹3,000) |
| 4.17 | Price range per category |
| 4.18 | Full order details report |
| 4.19 | Customers who have not ordered |
| 4.20 | Repeat customers (more than 2 orders) |

---

## SQL Concepts Used
- SELECT, WHERE, ORDER BY, LIMIT
- COUNT(), SUM(), AVG(), MAX(), MIN(), ROUND()
- GROUP BY, HAVING
- INNER JOIN, LEFT JOIN (multi-table, up to 4 tables)
- IS NULL (finding non-matching rows)
- TO_CHAR() for date formatting
- String concatenation using ||
- Column aliases (AS)

---

## Key Findings
- Electronics was the top revenue category at ₹14,138
- Rahul Sharma and Priya Patel were the highest spending customers at ₹6,645 and ₹6,146
- 6 repeat customers placed 3 or more orders
- 6 products were flagged as low stock (below 100 units), with Cricket Bat at only 45 units
- Revenue grew month-over-month from ₹10,539 (Jan) to ₹17,842 (Apr 2025)
- All 15 customers placed at least one order (0 inactive customers)

---

## Project Files
```
shopease-ecommerce-sql-analysis/
├── schema.sql              # Table creation scripts
├── data/
│   ├── customers.csv
│   ├── products.csv
│   ├── categories.csv
│   └── orders.csv
├── queries/
│   └── shopease_project.sql   # All 20 queries
└── README.md
```

---

## How to Run
1. Import the CSV files into your SQL database (PostgreSQL recommended)
2. Open `shopease_project.sql` and run queries individually
3. Each query includes comments explaining the business purpose

---

## Author
**Abhinand Amrith**
📧 abhiabhinand4044@gmail.com
📍 Kollam, Kerala
