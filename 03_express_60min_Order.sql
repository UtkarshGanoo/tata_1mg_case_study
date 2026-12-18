use tata1mg_db;

-- for each express city find the % order of express order deliver after 60 min
select * from orders;
with cte1 as (select cities.region,timestampdiff(minute,order_datetime,delivered_datetime) minuts_taken 
from cities join customers using (city_id) 
join orders using(customer_id) where orders.delivery_type = 'Express')

select region,round((sum(minuts_taken>60)/count(minuts_taken))*100,2) late_order from cte1
group by region order by late_order desc;