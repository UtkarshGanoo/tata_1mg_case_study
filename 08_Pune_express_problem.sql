use tata1mg_db;

#pune express problem which hour of the day has highest delivery time 
select * from orders; 

select hour(orders.order_datetime) as order_h,count(*) as orders,
round(avg(timestampdiff(minute, orders.order_datetime, orders.delivered_datetime)),2) 
as avg_delivery_min from orders join customers using (customer_id)
join cities using(city_id) where city_name="pune" and orders.delivery_type="Express"
and delivered_datetime is not null
group by order_h
order by avg_delivery_min desc;
