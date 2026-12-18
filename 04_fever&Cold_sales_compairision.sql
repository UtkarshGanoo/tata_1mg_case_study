use tata1mg_db;

#sept-oct 2025 and sep-oct 2026 fever&cold sales compairision and
# yoy growth by region  

with cte2 as (select cities.region, orders.order_datetime,order_items.quantity
* order_items.unit_price as sales from cities join customers 
using (city_id) join orders using (customer_id)
join order_items using (order_id) join products
using (product_id) where products.category="fever & cold " 
and order_items.item_status ="fulfilled"),

cte2025 as (select region,sum(sales) sales2025
from cte2 where order_datetime>="2025-09-01" 
and order_datetime<"2025-11-01" group by region),


cte2026 as (select region,sum(sales) sales2026
from cte2 where order_datetime>="2026-09-01" 
and order_datetime<"2026-11-01" 
group by region)

select cte2025.region ,cte2025.sales2025,
cte2026.region,cte2026.sales2026,
round(((cte2026.sales2026-cte2025.sales2025)/cte2025.sales2025)*100,2) yoy 
from cte2025 join cte2026 using (region) order by yoy desc; 
