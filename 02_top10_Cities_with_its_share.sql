use tata1mg_db;

# top 10 cities by orders and its share 

select *from customers;
select * from cities;  
select * from orders;

select cities.region,
count(orders.order_id) total_cityorders,
concat(round((count(orders.order_id)/(select count(order_id) from orders))*100,2),"%")
from cities join  customers
on cities.city_id=customers.city_id
join orders on
customers.customer_id=orders.customer_id
group by cities.city_id order by total_cityorders desc limit 10;
 