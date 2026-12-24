# Zepto Inventory & Product Analysis | SQL (PostgreSQL)

## Project Overview
This project focuses on analyzing Zepto's product and inventory dataset using SQL. The objective is to explore product pricing, discount patterns, stock availability, and inventory value to generate meaningful business insights and support data-driven decision-making.

## Business Objectives
- Analyze product distribution across different categories.
- Identify products with the highest discounts.
- Evaluate stock availability and out-of-stock products.
- Analyze category-wise inventory value.
- Identify high-priced products with low discounts.
- Compare product pricing based on weight.
- Understand inventory distribution and product performance.

## Tools & Technologies
- PostgreSQL
- SQL
- Aggregate Functions (SUM, AVG, COUNT)
- GROUP BY & ORDER BY
- DISTINCT & HAVING
- CASE WHEN Statements
- Data Cleaning & Null Value Handling
- Subqueries and Filtering
- Window Functions (DENSE_RANK)

## Project Workflow

### 1. Database Exploration
- Checked total records in the dataset.
- Explored sample product records.
- Identified distinct product categories.
- Checked null values and duplicate product names.
- Analyzed stock availability.

### 2. Data Cleaning
- Identified products with zero MRP or selling price.
- Removed invalid zero-MRP records.
- Checked price units and handled price conversion where required.

### 3. Exploratory Data Analysis
- Analyzed product discounts and pricing.
- Compared average MRP across categories.
- Identified products with discounts greater than 50%.
- Evaluated product weight and price per gram.

### 4. Business Analysis
- Identified top 10 products with the highest discounts.
- Analyzed high-priced products that were out of stock.
- Calculated category-wise estimated inventory value.
- Identified categories with the highest average discounts.
- Analyzed total inventory weight by category.
- Ranked products based on discount percentages.

## Key Business Questions
1. Which products offer the highest discounts?
2. Which categories have the highest average discounts?
3. How much estimated inventory value is available across categories?
4. Which expensive products are currently out of stock?
5. Which products provide the lowest price per gram?
6. Which categories contribute the most to inventory weight?
7. How are products ranked based on their discount percentages?

## Key SQL Concepts Demonstrated
- Data Exploration
- Data Cleaning
- Aggregate Analysis
- Conditional Logic using CASE WHEN
- Product Ranking using DENSE_RANK()
- Inventory and Pricing Analysis
- Business-Oriented SQL Queries

## Project Files
- Zepto Inventory Analysis SQL Script
-
