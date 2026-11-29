-----Section A: Basic--------
-----Q1 Holiday catalog shortlist----
Select
product_name,
model_year,
list_price
from production.products
where model_year = 2017
AND list_price between 500 and 2000;




-------Q2. Unshipped orders and NULL logic-----
----Part 1-----
Select
order_id,
order_date,
required_date,
order_status,
shipped_date
from sales.orders
where shipped_date = NULL
order by order_date desc;
----Part 2-----
SELECT order_id, store_id, order_status
FROM sales.orders
WHERE order_status = 1 OR order_status = 2 AND store_id = 1;
----part 3------
-----Because NULL means it has no data in that table------ or in that column

------Q3. Order details and missing stock-----
----Part 1------
Select
order_id,
order_date
customer_id,
store_id,
staff_id,
order_date
from sales.orders
----part 2-----
Select
p.product_id,
p.product_name,
b.brand_name
from production.products AS p
join production.brands AS b
On p.brand_id = b.brand_id;
---part 3-----
-----Because inner join collects data from part 1 and the common.-----------

-------Section B: Intermediate---------
------Q4. Brand portfolio summary--------
-----Part 1------
Select 
brand_id,
brand_name
from production.brands;
Select
product_id AS product_count,
list_price,
AVG(list_price) AS avg_price,
MAX(list_price)
from production.products
----Part 2----------
Select
AVG(list_price) AS avg_price,
MAX(list_price)
from production.products
where list_price > 1000
order By AVG(list_price) DESC;

Select 
brand_id,
brand_name
from production.brands
where brand_id <= 10