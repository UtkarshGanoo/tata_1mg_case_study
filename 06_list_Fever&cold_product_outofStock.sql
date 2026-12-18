use tata1mg_db;

#list fever&cold product outofstock and where they most outof stock in sept-oct 2026
select * from orders;
select * from order_items;
select * from products;
select * from customers;
select * from cities;

select cities.city_name, products.product_name ,count(distinct orders.order_id) as order_affect,
sum(order_items.quantity) as unit_loss from order_items
join orders using(order_id) join customers using(customer_id) 
join cities using (city_id) join products using(product_id)
where products.category="fever & cold " and order_items.item_status="out of stock"
and order_datetime>="2026-09-01" and order_datetime <"2026-11-01" group by 
cities.city_name, products.product_name having count(distinct  orders.order_id)>=5
order by order_affect desc ,unit_loss desc;


