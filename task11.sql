use d11;
alter table products
rename to products2;

CREATE TABLE products (
   product_id INT PRIMARY KEY,
   product_name VARCHAR(50),
   category VARCHAR(30),
   price DECIMAL(10,2),
   stock INT,
   brand VARCHAR(30)
);


INSERT INTO products VALUES
(1, 'iPhone 13', 'Mobile', 70000, 10, 'Apple'),
(2, 'Galaxy S21', 'Mobile', 60000, 15, 'Samsung'),
(3, 'Redmi Note 11', 'Mobile', 20000, 25, 'Xiaomi'),
(4, 'MacBook Air', 'Laptop', 90000, 5, 'Apple'),
(5, 'Dell Inspiron', 'Laptop', 55000, 8, 'Dell'),
(6, 'HP Pavilion', 'Laptop', 60000, 7, 'HP'),
(7, 'Sony Headphones', 'Accessories', 8000, 20, 'Sony'),
(8, 'Boat Earbuds', 'Accessories', 2000, 50, 'Boat'),
(9, 'iPad', 'Tablet', 50000, 12, 'Apple'),
(10, 'Samsung Tab', 'Tablet', 30000, 18, 'Samsung'),
(11, 'Asus Laptop', 'Laptop', 65000, 6, 'Asus'),
(12, 'OnePlus 11', 'Mobile', 55000, 14, 'OnePlus'),
(13, 'Realme Narzo', 'Mobile', 15000, 30, 'Realme'),
(14, 'Lenovo ThinkPad', 'Laptop', 75000, 4, 'Lenovo'),
(15, 'JBL Speaker', 'Accessories', 10000, 22, 'JBL'),
(16, 'Mi Pad', 'Tablet', 25000, 16, 'Xiaomi'),
(17, 'AirPods', 'Accessories', 15000, 9, 'Apple'),
(18, 'Oppo F21', 'Mobile', 22000, 19, 'Oppo'),
(19, 'Vivo V27', 'Mobile', 28000, 17, 'Vivo'),
(20, 'Noise Watch', 'Accessories', 5000, 40, 'Noise');


use d11;
select * from products;

-- 🔹 GROUP BY (Basic → Intermediate)
-- Find total number of products in each category
SELECT category, COUNT(*)
FROM products
GROUP BY category;

-- Find total stock available for each category
select category,count(stock)
from products
group by category;

-- Find average price of products in each brand
select brand,avg(price)
from products
group by brand;
select * from products;

-- Count how many products each brand has
select brand ,count(*)
from products
group by brand;

-- Find maximum price in each category
select category,max(price)
from products
group by category;


-- 🔹 GROUP BY + ORDER BY
-- Find total stock per brand and sort it in descending order
select brand ,sum(stock)
from products
group by brand
order by sum(stock) desc;

-- Find average price per category and display highest first
select category ,avg(Price)
from products
group by category
order by avg(price) desc;

-- Count products per category and sort by count (low to high)
select category,count(*)
from products
group by category
order by count(*) asc;

-- 🔹 HAVING (Filtering Groups)
-- Show categories having more than 3 products
select category,count(*)
from products
group by category
having count(*) >3;

-- Show brands where total stock is greater than 40
select brand,sum(stock)
from products
group by brand
having sum(stock)>40;

-- Find categories where average price is less than 30,000
select category,avg(price)
from products
group by category
having avg(price)<30000;

-- Show brands having more than 2 products
select brand,count(*)
from products
group by brand
having count(*)>2;

-- Find categories where maximum price is above 70,000
select category,max(price)
from products
group by category
having max(price)>70000;



-- 🔹 GROUP BY + HAVING + ORDER BY (Important)
-- Find brands with total stock > 30 and sort by stock descending
select brand,sum(stock)
from products
group by brand
having sum(stock)>30
order by sum(stock) desc;

-- Show categories with avg price > 40,000 and sort highest first
select category,avg(price)
from products
group by category
having avg(price) >40000
order by avg(price) desc;

-- Count products per brand, show only brands with count ≥ 2, sort by count desc
select brand ,count(*)
from products
group by brand
having count(*)>=2
order by count(*) desc;


-- 🔹 LIMIT (Top Results)
-- Get top 5 most expensive products
select product_name,price
from products
order by price desc
limit 5;

-- Get 3 cheapest products
select product_name,price
from products
order by price asc
limit 3;


-- 🔹 LIMIT + OFFSET (Pagination Concept)
-- Skip first 5 highest priced products and get next 5
select product_name,price
from products
order by price desc
limit 5 offset 5;

-- Get 4 products starting from the 3rd cheapest product
select product_name,price
from products
order by price asc
limit 4 offset 2;
