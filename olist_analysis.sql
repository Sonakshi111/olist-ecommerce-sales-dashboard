#Q1 How many orders are there for each status

select order_status ,count(*) as total_orders 
from orders 
GROUP by order_status 
order by total_orders  DESC

#Q2 How many orders were placed each month?

select DATE_FORMAT(order_purchase_timestamp,'%Y-%m') as month, COUNT(*)as orders
from orders
group by month
order by month asc;

#Q3 Which product categories make the most money?

select ct.product_category_name_english as product , sum(oi.price) as price
from order_items oi
join products p 
on oi.product_id=p.product_id
join category_translation ct
on p.product_category_name=ct.product_category_name
group by product
order by price desc
limit 10

#Q4 Which 10 states have the most customers?

select customer_state,count(distinct customer_unique_id) as total
from customers
group by customer_state
order by total desc
limit 10

#Q5 How do our customers pay? Which payment methods are most popular, and how much money comes through each one?

select payment_type ,sum(payment_value) as total,count(payment_type) as count
from payments
group by payment_type
order by count desc
limit 10 

#Q6 Are we delivering on time? What percentage of delivered orders arrived later than the date we promised the customer?

select round((sum(order_delivered_customer_date>order_estimated_delivery_date)/count(order_delivered_customer_date))*100,2) as percentage
from orders

#Q7 Do late deliveries get worse reviews from customers?

select (o.order_delivered_customer_date<=o.order_estimated_delivery_date) as on_time ,avg(r.review_score) as avg_score
from orders o
join reviews r
on o.order_id=r.order_id
group by on_time

#Q8 Which 10 sellers bring in the most money?
select seller_id,sum(price) as total_sales 
from order_items
group by seller_id
order by total_sales desc
limit 10

BONUS QN

Q1

Q2
select DATE_FORMAT(order_purchase_timestamp, '%Y-%m') as this_month,count(*) as orders,(count(*)-lag(count(order_status))over(order by DATE_FORMAT(order_purchase_timestamp, '%Y-%m'))) as change_from_last_month 
from orders
group by DATE_FORMAT(order_purchase_timestamp, '%Y-%m')

Q3
