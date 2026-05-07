drop table if exists zepto;

create table zepto (
sku_id SERIAL PRIMARY KEY,
category VARCHAR(120),
name VARCHAR(150) NOT NULL ,
mrp NUMERIC (8 , 2),
discountPercent NUMERIC (4,2),
availableQuantity INTEGER,
discountedSellingPrice NUMERIC (8,2),
weightInGms INTEGER,
outOfStock BOOLEAN,
quantity INTEGER
);

--data exploration 
-- count of rows

SELECT COUNT (*) FROM zepto


-- sample data check 

SELECT * FROM zepto
LIMIT 20;

--checking null values 
SELECT * FROM zepto 
WHERE name IS NULL 
or 
category is NULL 
or  
mrp is NULL 
or
discountpercent is NULL 
or
availablequantity is NULL 
or
discountedsellingprice is NULL
or
weightingms is NULL 
or
outofstock is NULL 
or
quantity is NULL

--different product category 
SELECT DISTINCT category
FROM zepto 
ORDER BY category;


--products in stock vs outstock
SELECT outofstock, COUNT(sku_id) 
FROM zepto 
GROUP BY outofstock;


--product names present multiple times
SELECT name,COUNT(sku_id) as "Number of SKUs"
FROM zepto 
GROUP BY name 
HAVING COUNT(sku_id) > 1 
ORDER BY count(sku_id) DESC;

--data cleaning 

--products with price = 0
SELECT * FROM zepto 
WHERE mrp = 0 OR discountedsellingprice = 0;

DELETE FROM zepto 
WHERE mrp = 0;


--covert paise to rupees 
UPDATE zepto 
SET mrp = mrp/100.00,
discountedsellingprice = discountedsellingprice/100.0;

SELECT mrp , discountedsellingprice FROM zepto

--Q1. Find the top 10 best-value products based on the discount percentage. 
SELECT DISTINCT name, mrp,discountpercent
FROM zepto 
ORDER BY discountpercent DESC
LIMIT 10;


--Q2. What are the Products with High MRP but Out of Stock
SELECT DISTINCT name,mrp
FROM zepto 
WHERE outofstock is TRUE and mrp > 300
ORDER BY mrp DESC;


--Q3. Calculate Estimated Revenue for each category
SELECT category,
SUM(discountedsellingprice * availablequantity) AS total_revenue
FROM zepto 
GROUP BY category
ORDER BY total_revenue;

--Q4. Find all products where MRP is greater than 500 and discount is less than 10%.
SELECT name, mrp, discountpercent FROM zepto 
WHERE mrp > 500 AND discountpercent < 10
ORDER BY mrp ASC , discountpercent DESC


--Q5. Identify the top 5 categories offering the highest average discount percentage.
SELECT category,
ROUND(AVG(discountpercent),2)AS avg_discount
FROM zepto
GROUP BY category
ORDER BY avg_discount DESC 
LIMIT 5;


--Q6. Find the price per gram for products above 100g and sort by best value.
SELECT DISTINCT name , weightingms , discountedsellingprice,
ROUND (discountedsellingprice/weightingms , 2)AS price_per_gram
FROM zepto
WHERE weightingms >= 100
ORDER BY price_per_gram;


--Q7. Group the products into categories like Low, Medium, Bulk based on their weight in grams 
SELECT DISTINCT name , weightingms,
CASE 
     WHEN weightingms < 1000 THEN 'LOW'
     WHEN weightingms < 5000 THEN 'Medium'
	 ELSE 'Bulk'
END AS weight_category
FROM zepto;


--Q8. What is the total Iventory Weight per category 
SELECT category ,
SUM(weightingms * availablequantity) AS total_weight
FROM zepto 
GROUP BY category 
ORDER BY total_weight;



--Q9. Find the top 10 products with the highest available stock quantity.
SELECT name, category, mrp
FROM zepto
ORDER BY mrp DESC
LIMIT 10;


--Q10.Find products where the selling price is less than half of the MRP.
SELECT name, category, availableQuantity
FROM zepto
WHERE availableQuantity = 0;


--Q11.Calculate the total discount amount for each product.
SELECT category,
       ROUND(AVG(discountPercent), 2) AS avg_discount
FROM zepto
GROUP BY category
ORDER BY avg_discount DESC;


--Q12.Find the top 5 categories generating the highest estimated revenue.
SELECT category,
       SUM(discountedSellingPrice * availableQuantity) AS total_inventory_value
FROM zepto
GROUP BY category
ORDER BY total_inventory_value DESC;


--Q13.Rank products within each category based on discount percentage.
SELECT name, category, discountedSellingPrice
FROM zepto
WHERE discountedSellingPrice < 100
ORDER BY discountedSellingPrice;


--Q14.Find the top 5 cheapest products per gram.
SELECT category,
       COUNT(*) AS total_products
FROM zepto
GROUP BY category
ORDER BY total_products DESC
LIMIT 1;


--Q15.Identify products with high MRP but very low discount percentage.
SELECT name, category, mrp, discountPercent
FROM zepto
WHERE discountPercent > 50
ORDER BY discountPercent DESC;


--Q16.Find categories where the average product weight is above 500g.
SELECT category,
       ROUND(AVG(mrp), 2) AS avg_mrp,
       ROUND(AVG(discountedSellingPrice), 2) AS avg_selling_price
FROM zepto
GROUP BY category
ORDER BY avg_mrp DESC;


--Q17.Calculate the total number of products available in each category.
SELECT name, category, availableQuantity
FROM zepto
ORDER BY availableQuantity DESC
LIMIT 10;



--Q18.Find products whose stock quantity is below the category average.
SELECT name,
       mrp,
       discountedSellingPrice
FROM zepto
WHERE discountedSellingPrice < (mrp / 2);



--Q19.Identify categories with the highest total inventory weight.
SELECT name,
       mrp,
       discountedSellingPrice,
       (mrp - discountedSellingPrice) AS discount_amount
FROM zepto
ORDER BY discount_amount DESC;


--Q20.Find the percentage contribution of each category to total estimated revenue.
SELECT category,
       SUM(discountedSellingPrice * availableQuantity) AS estimated_revenue
FROM zepto
GROUP BY category
ORDER BY estimated_revenue DESC
LIMIT 5;


--Q21. Rank products within each category based on discount percentage
SELECT category,
       name,
       discountPercent,
       RANK() OVER(
           PARTITION BY category
           ORDER BY discountPercent DESC
       ) AS discount_rank
FROM zepto;















