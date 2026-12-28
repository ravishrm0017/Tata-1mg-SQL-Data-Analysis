use tata1mg_db;
select * from orders limit 100;
# total order , deliverd order , revenue , AVO 
# total orders in october 2026:-
select count(order_id) from orders
where order_datetime >= '2026-10-01'and
order_datetime < '2026-11-01' ;
# 1800

# order deliverd in october 2026 :-
select count(order_status) from orders
where order_datetime >= '2026-10-01'and 
order_datetime < '2026-11-01' and
order_status = "Delivered";
#1658 order deliverd sucessfully

# total revenue in october 2026 where order status is deliverd :-
select sum(order_value) from orders
where order_datetime >= '2026-10-01'and 
order_datetime < '2026-11-01' and
order_status = "Delivered";
#1897452.05

# AVO
select avg(order_value) from orders
where order_datetime >= '2026-10-01'and 
order_datetime < '2026-11-01' and
order_status = "Delivered";
#1129.701817

# list the top 10 cities by number of order with each city's % share of all orders
select * from orders;
select * from customers;
select * from cities;
select 
 c.city_name,
 count(o.order_id) as total_order_by_city,
 round(
		(count(o.order_id)/
        (select count(*) from orders))*100,
		2) as pct_shares
from cities c
join customers k 
on c.city_id = k.city_id
join orders o 
on o.customer_id = k.customer_id 
group by city_name
order by shares desc
limit 10
;

# for ecah express city . find the % of express order delivered after 60 minutes.
select * from cities;
select * from orders;

with cte1 as (select city_name,
timestampdiff(minute,order_datetime,delivered_datetime)as minutes # here i used timestampdiff becouse i need to find how much time taken to delivered a order 
from cities
join customers  
using(city_id)
join orders 
using(customer_id)
where delivery_type = "Express")

select city_name,
round(sum(minutes>60)/count(minutes)*100,2) as breach_pct 
from cte1
group by city_name
order by breach_pct desc;

# compare fever and cold sales in sept 2026 with sept 2025 by region , with yoy growth %
select * from cities; select * from orders; select * from products; select * from customers; select * from order_items;

with season as (select cities.region,
sum(case when year(orders.order_datetime)=2025
   then order_items.quantity*order_items.unit_price else 0 end)as sale_2025,
 sum(case when year(orders.order_datetime)=2026
   then order_items.quantity*order_items.unit_price else 0 end)as sale_2026
from cities
join customers
using (city_id)  
join orders
using(customer_id)
join order_items
using(order_id)
join products
using(product_id)
where products.category = "fever & cold"
and orders.order_status = "delivered" 
and order_items.item_status = "Fulfilled"
and month(orders.order_datetime) in (9,10)
group by cities.region)

select region,
sale_2025,
sale_2026,
round(100*(sale_2026-sale_2025)/sale_2025,2) as yoy_pct
from season 
order by yoy_pct desc;

#count fever-panel test bookings per city per week since aug 2026. flag weeks that jumped more than 50% over the previous week
select * from lab_tests; select * from lab_bookings; select * from phlebotomists; select * from cities;
with weekly as (
select cities.city_name,
yearweek(lab_bookings.booking_datetime,3) as yr_wk,
count(lab_tests.test_id) as Bookings
from cities
join phlebotomists
using(city_id)
join lab_bookings
using(phlebotomist_id)
join lab_tests
using(test_id)
where lab_tests.test_category = "Fever Panel"
and lab_bookings.booking_datetime >= '2026-08-01'
group by city_name,yr_wk
),
wow as (
select * ,
LAG(Bookings)over(
		partition by city_name
        order by yr_wk) as prev_week
	from weekly)
    
select city_name,
	yr_wk,
	prev_week,
	 bookings,
	round(100*(bookings-prev_week)/prev_week,2) as wow_growth_pct
   
from wow
where bookings >=15
and  (bookings-prev_week)/prev_week >0.5
order by yr_wk,city_name;  

# for sep-oct 2026 . list fever & cold products marked out of stock, with orders affected and units lost, by city.
# hints:- show only combinations with 5 or more affected orders. 
select * from order_items; select * from products; select * from orders;

select cities.city_name,
products.product_name,
count(distinct orders.order_id) as affected_order,
sum(order_items.quantity) as lost_units
from orders
join customers using(customer_id)
join cities using(city_id)
join order_items using(order_id)
join products using(product_id)
where order_datetime >= '2026-09-01'and 
order_datetime < '2026-11-01' and
category = "fever & cold" and
item_status ="out of stock"
group by city_name,product_name
having affected_order > 5
order by affected_order desc;

# Rank phlebotomists with in each city by completed collection .return ranks 1 to 3, including ties.
# hint:- completed = collection_status collected
select * from phlebotomists;  select * from lab_bookings; select * from cities;
	
with perf as(select 
	city_name,
	phlebotomists.phlebotomist_name,
    sum(collection_status = "collected") as collected,
    sum(collection_status = "Missed") as Missed
from phlebotomists
join cities using(city_id)
join lab_bookings using(phlebotomist_id)
group by city_name,phlebotomist_name,phlebotomist_id),

ranked as( select * ,
	dense_rank() over(
		partition by city_name
        order by collected desc ) as rnk
	from perf)
     
select city_name,phlebotomist_name,collected,rnk 
from ranked
where rnk <=3
order by city_name,rnk;

# By category find item switched to a cheaper generic? The percentage switched  and total customer saving
select * from products; select * from order_items;

select 
p.category,
count(*) as total_items,
sum(oi.substituted_from_product_id is not null) as switched_items,
round(100*sum(oi.substituted_from_product_id is not null)/count(*),2) as switched_pct,
round(sum((original.selling_price - oi.unit_price)*oi.quantity),2) as savings
from products p
join order_items oi
using(product_id)
left join products original
on original.product_id = oi.substituted_from_product_id
where item_status = "fulfilled"
group by p.category
order by savings desc
;



