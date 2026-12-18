use tata1mg_db;

#total order and deliver order ,revenue and avg order of oct2026

SELECT * FROM orders;

SELECT count(order_id) total_orders from orders;

SELECT count(order_id) delivered_orders from orders where order_status='delivered';

SELECT sum(order_value) revenue from orders where order_status='delivered';

SELECT round(sum(order_value)/count(order_id),3) avg_order_value FROM orders;

