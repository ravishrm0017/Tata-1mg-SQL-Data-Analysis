# Tata 1mg – Healthcare & Business Data Analysis Using MySQL

## Project Overview

This project focuses on analyzing healthcare and business operations using MySQL. The goal is to extract meaningful business insights from Tata 1mg-style healthcare data by analyzing orders, customers, products, deliveries, laboratory bookings, and medicine substitutions.

Through SQL queries, I explored business performance, customer behavior, delivery efficiency, product availability, and operational trends to support data-driven decision-making.

## Business Objectives

The project addresses the following business questions:

1. **Order & Revenue Analysis:** Calculate total orders, successfully delivered orders, total revenue, and Average Value per Order (AVO) for October 2026.
2. **City-wise Order Analysis:** Identify the top 10 cities based on order volume and calculate each city's percentage contribution to total orders.
3. **Express Delivery Performance:** Calculate the percentage of express orders delivered after 60 minutes in each city.
4. **Sales Growth Analysis:** Compare Fever & Cold category sales across regions for September–October 2025 and 2026 and calculate year-over-year growth.
5. **Laboratory Booking Trends:** Analyze weekly Fever Panel test bookings by city and identify weeks with more than 50% growth compared with the previous week.
6. **Out-of-Stock Analysis:** Identify Fever & Cold products that went out of stock, along with affected orders and lost units, by city.
7. **Phlebotomist Performance:** Rank phlebotomists within each city based on completed collections, including ties in the top three ranks.
8. **Generic Medicine Substitution:** Analyze category-wise medicine substitutions, substitution percentages, and total customer savings.

## SQL Skills & Concepts Used

- SELECT, WHERE, ORDER BY, GROUP BY
- Aggregate Functions: COUNT(), SUM(), AVG()
- JOINs: INNER JOIN and LEFT JOIN
- Common Table Expressions (CTEs)
- CASE WHEN and Conditional Aggregation
- Window Functions: LAG(), DENSE_RANK()
- Date Functions: YEAR(), MONTH(), YEARWEEK(), TIMESTAMPDIFF()
- Percentage and Year-over-Year Growth Calculations
- Subqueries and Data Filtering

## Key Business Findings

October 2026 order analysis:

| Business Metric | Result |
|---|---:|
| Total Orders | 1,800 |
| Delivered Orders | 1,658 |
| Total Revenue | ₹18,97,452.05 |
| Average Order Value (AVO) | ₹1,129.70 |

Additional analysis explores city-level performance, delivery breaches, seasonal sales trends, laboratory booking growth, product availability, employee performance, and customer savings.

## Database Tables

The project uses the following tables:

- `orders`
- `order_items`
- `customers`
- `cities`
- `products`
- `lab_bookings`
- `lab_tests`
- `phlebotomists`

## Tools Used

- MySQL
- MySQL Workbench
- SQL


## Project Learnings

Through this project, I strengthened my SQL skills by working on practical business scenarios. I learned how to combine multiple tables, calculate business KPIs, identify operational inefficiencies, analyze growth trends, and use window functions to solve ranking and comparison problems.

## Author

**Ravi Sharma**

Aspiring Data Analyst | SQL | Power BI | Excel | Python

[GitHub Profile](https://github.com/ravishrm0017)

---

*This project was developed for SQL practice and portfolio development using a healthcare business analysis dataset.*
