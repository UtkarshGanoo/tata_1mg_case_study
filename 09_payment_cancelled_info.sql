use tata1mg_db;

#which payment option user user cancelled more cash or card/upi
select payment_mode,count(*) as total_order,
	sum(order_status="cancelled") as cancelled_order,
	round(100*sum(order_status="cancelled")/count(*),1) as cancel_rate
from orders group by payment_mode order by cancel_rate desc;
