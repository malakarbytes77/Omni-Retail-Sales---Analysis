CREATE TABLE sales_data (
    sale_id TEXT,
    sale_date DATE,
    customer_id TEXT,
    product_id TEXT,
    product_category TEXT,
    store_id TEXT,
    region TEXT,
    quantity_sold INT,
    unit_price NUMERIC(10,2),
    payment_method TEXT,
    returned TEXT,
    total_sale_amount NUMERIC(10,2)
);

---CHECK NULL VALUES---

SELECT *
FROM sales_data
WHERE sale_id IS NULL
   OR customer_id IS NULL;

   


---REMOVE DUPLICATES---

SELECT sale_id, COUNT(*)
FROM sales_data
GROUP BY sale_id
HAVING COUNT(*) > 1;



--DELETE THE DUPLICATES---

DELETE FROM sales_data
WHERE ctid NOT IN (
    SELECT MIN(ctid)
    FROM sales_data
    GROUP BY sale_id
);



---CHECK NEGATIVE VALUES---

SELECT *
FROM sales_data
WHERE quantity_sold < 0
   OR unit_price < 0
   OR total_sale_amount < 0;
   

---CHECK WRONG RETURN VALUES--

SELECT DISTINCT returned
FROM sales_data;


QUESTION 

---Which region has highest revenue?---

SELECT region,
       SUM(total_sale_amount) AS total_revenue
FROM sales_data
GROUP BY region
ORDER BY total_revenue DESC;




---Highest average revenue per sale category---

SELECT product_category,
       AVG(total_sale_amount) AS avg_revenue_per_sale
FROM sales_data
GROUP BY product_category
ORDER BY avg_revenue_per_sale DESC;




---Return rate per category---

SELECT product_category,
       COUNT(CASE WHEN returned = 'Yes' THEN 1 END) * 100.0 / COUNT(*) AS return_rate
FROM sales_data
GROUP BY product_category
ORDER BY return_rate DESC;



---Top 5 products by quantity sold---

SELECT product_id,
       SUM(quantity_sold) AS total_quantity
FROM sales_data
GROUP BY product_id
ORDER BY total_quantity DESC
LIMIT 5;



---Lowest revenue but highest sales count store---

SELECT store_id,
       SUM(total_sale_amount) AS revenue,
       COUNT(sale_id) AS number_of_sales
FROM sales_data
GROUP BY store_id
ORDER BY revenue ASC, number_of_sales DESC;




---Payment method impact on revenue---

SELECT payment_method,
       SUM(total_sale_amount) AS total_revenue
FROM sales_data
GROUP BY payment_method
ORDER BY total_revenue DESC;




---Top customers by spending---

SELECT customer_id,
       SUM(total_sale_amount) AS total_spent
FROM sales_data
GROUP BY customer_id
ORDER BY total_spent DESC
LIMIT 10;



---Highest sales quarter---

SELECT EXTRACT(QUARTER FROM sale_date) AS quarter,
       SUM(total_sale_amount) AS total_sales
FROM sales_data
GROUP BY quarter
ORDER BY total_sales DESC;



---Average unit price per category--

SELECT product_category,
       AVG(unit_price) AS avg_unit_price
FROM sales_data
GROUP BY product_category
ORDER BY avg_unit_price DESC;


---Highest return percentage categories---

SELECT product_category,
       ROUND(
           COUNT(CASE WHEN returned = 'Yes' THEN 1 END) * 100.0 / COUNT(*),
           2
       ) AS return_percentage
FROM sales_data
GROUP BY product_category
ORDER BY return_percentage DESC;



---EXTRA insights---

1.Monthly Sales Trend

SELECT DATE_TRUNC('month', sale_date) AS month,
       SUM(total_sale_amount) AS monthly_sales
FROM sales_data
GROUP BY month
ORDER BY month;

2.Best Selling Category

SELECT product_category,
       SUM(quantity_sold) AS quantity
FROM sales_data
GROUP BY product_category
ORDER BY quantity DESC;



