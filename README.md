# Olist-Ecommerce-SQL-Analysis
E-Commerce data analysis using SQL Server (T-SQL)

# Olist E-Commerce SQL Analysis 🛒

## 📊 Project Overview
Analysis of Brazilian E-Commerce data using SQL Server 
Management Studio (T-SQL) covering 99,000+ orders.

## 🛠️ Tools Used
- SQL Server Management Studio (SSMS)
- T-SQL

## 📁 Dataset
- Source: Kaggle — Brazilian E-Commerce 
  Public Dataset by Olist
- Tables: Customers, Orders, Order Items, 
  Products, Sellers, Payments
- Total Records: 99,441 orders

## 📌 Concepts Covered
- SUM, AVG, COUNT, ROUND
- Multiple Table JOINs
- DATEDIFF, DATEPART
- GROUP BY, HAVING
- Subqueries
- CTEs (Common Table Expressions)
- CASE WHEN
- Window Functions — RANK(), LAG(), 
  PARTITION BY

## 💡 Key Business Insights
1.Total revenue — ₹1,60,08,872
2.Credit card dominates in revenue
3.Most of the orders were delivered successfully
4.Health & Beauty is top revenue category
5.Average delivery time is 12 days
6.2018 had the most orders
7.São Paulo dominates — most top sellers are from SP
8.Home appliances have highest average order value
9.Business grew from 4 orders in Sept 2016 to thousands by 2017
10.November 2016 had zero orders — early stage business
*/

## 📋 Problem Statements Solved
| # | Problem | Concept |
|---|---|---|
| 1 | Total Revenue | SUM |
| 2 | Revenue by Payment Type | GROUP BY |
| 3 | Orders by Status | COUNT |
| 4 | Top 5 Product Categories | JOIN |
| 5 | Average Delivery Days | DATEDIFF |
| 6 | Monthly Order Trends | DATEPART |
| 7 | Top 5 Customers by Revenue | Multiple JOINs |
| 8 | Top 10 Sellers by Revenue | JOIN |
| 9 | Avg Delivery Days by Year | DATEDIFF |
| 10 | Top 5 Categories by Avg Value | 4 Table JOIN |
| 11 | Seller Rankings | RANK() |
| 12 | Above Average Customers | CTE |
| 13 | Above Average Orders | Subquery |
| 14 | Order Value Segments | CASE WHEN |
| 15 | Monthly Order Comparison | LAG() |
