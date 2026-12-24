CREATE DATABASE zepto_analysis;
DROP TABLE IF EXISTS zepto;

CREATE TABLE zepto (
    sku_id SERIAL PRIMARY KEY,
    category VARCHAR(120),
    name VARCHAR(150) NOT NULL,
    mrp NUMERIC(10,2),
    discountPercent NUMERIC(5,2),
    availableQuantity INTEGER,
    discountedSellingPrice NUMERIC(10,2),
    weightInGms INTEGER,
    outOfStock BOOLEAN,
    quantity INTEGER
);



Q1. Total records check karna
SELECT COUNT(*)
FROM zepto;

Q2. Sample data dekhna
SELECT *
FROM zepto
LIMIT 10;


Q3. Null values check karna
SELECT *
FROM zepto
WHERE name IS NULL
   OR category IS NULL
   OR mrp IS NULL
   OR discountPercent IS NULL
   OR availableQuantity IS NULL
   OR discountedSellingPrice IS NULL
   OR weightInGms IS NULL
   OR outOfStock IS NULL
   OR quantity IS NULL;


Q4. Different product categories
SELECT DISTINCT category
FROM zepto
ORDER BY category;


Q5. In-stock vs out-of-stock products
SELECT
    outOfStock,
    COUNT(*) AS total_products
FROM zepto
GROUP BY outOfStock;


Q6. Duplicate product names
SELECT
    name,
    COUNT(*) AS total_skus
FROM zepto
GROUP BY name
HAVING COUNT(*) > 1
ORDER BY total_skus DESC;


Step 5. Data Cleaning
Q7. Zero-price products check
SELECT *
FROM zepto
WHERE mrp = 0
   OR discountedSellingPrice = 0;


Q8. Remove invalid zero-MRP products
DELETE FROM zepto
WHERE mrp = 0;


Q9. Check price units
SELECT mrp, discountedSellingPrice
FROM zepto
LIMIT 10;


Agar prices paise mein hain, tabhi ye query run karna:
UPDATE zepto
SET
    mrp = mrp / 100.0,
    discountedSellingPrice =
        discountedSellingPrice / 100.0;


Important
 Is UPDATE ko sirf ek baar execute karna. Agar prices already rupees mein hain toh ise mat chalana.
Step 6. Business Analysis (Most Important)
Ab ye queries project ke main analytical questions hain.

Q10. Top 10 products with highest discounts
SELECT DISTINCT
    name,
    mrp,
    discountPercent
FROM zepto
ORDER BY discountPercent DESC
LIMIT 10;


Q11. High-priced products that are out of stock
SELECT DISTINCT
    name,
    mrp
FROM zepto
WHERE outOfStock = TRUE
AND mrp > 300
ORDER BY mrp DESC;


Q12. Estimated inventory revenue by category
SELECT
    category,
    SUM(
        discountedSellingPrice * availableQuantity
    ) AS total_inventory_value
FROM zepto
GROUP BY category
ORDER BY total_inventory_value DESC;


Q13. Products with MRP above ₹500 and discount below 10%
SELECT DISTINCT
    name,
    mrp,
    discountPercent
FROM zepto
WHERE mrp > 500
AND discountPercent < 10
ORDER BY mrp DESC;


Q14. Top 5 categories with highest average discount
SELECT
    category,
    ROUND(AVG(discountPercent), 2)
        AS average_discount
FROM zepto
GROUP BY category
ORDER BY average_discount DESC
LIMIT 5;


Q15. Price per gram analysis
SELECT DISTINCT
    name,
    weightInGms,
    discountedSellingPrice,
    ROUND(
        discountedSellingPrice / weightInGms,
        2
    ) AS price_per_gram
FROM zepto
WHERE weightInGms >= 100
AND weightInGms > 0
ORDER BY price_per_gram ASC;


Q16. Categorize products based on weight using CASE WHEN
SELECT
    name,
    weightInGms,
    CASE
        WHEN weightInGms < 1000
            THEN 'Low'
        WHEN weightInGms < 5000
            THEN 'Medium'
        ELSE 'Bulk'
    END AS weight_category
FROM zepto;


Q17. Total inventory weight by category
SELECT
    category,
    SUM(weightInGms * availableQuantity)
        AS total_inventory_weight
FROM zepto
GROUP BY category
ORDER BY total_inventory_weight DESC;


Step 7. Extra queries (resume project ko aur strong banane ke liye)
Ye meri taraf se additional analysis hai.

Q18. Average MRP by category
SELECT
    category,
    ROUND(AVG(mrp), 2) AS average_mrp
FROM zepto
GROUP BY category
ORDER BY average_mrp DESC;


Q19. Products with discounts greater than 50%
SELECT
    name,
    category,
    mrp,
    discountPercent
FROM zepto
WHERE discountPercent > 50
ORDER BY discountPercent DESC;


Q20. Total inventory value
SELECT
    SUM(discountedSellingPrice * availableQuantity)
    AS total_inventory_value
FROM zepto;


Q21. Stock status by category
SELECT
    category,
    outOfStock,
    COUNT(*) AS total_products
FROM zepto
GROUP BY category, outOfStock
ORDER BY category;


Q22. Rank products by discount
SELECT
    name,
    category,
    discountPercent,
    DENSE_RANK() OVER (
        ORDER BY discountPercent DESC
    ) AS discount_rank
FROM zepto;