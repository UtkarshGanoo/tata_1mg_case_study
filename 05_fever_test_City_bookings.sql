use tata1mg_db;


# count fever panel test bookings per city per week since aug 2026 flag week 

select * from lab_bookings;
select * from lab_tests;
select * from phlebotomists;

select cities.city_name,date_sub(date(lab_bookings.booking_datetime),interval 
weekday(lab_bookings.booking_datetime)day) as week_start, count(*) as bookings 
from lab_bookings join lab_tests using(test_id) 
join phlebotomists using(phlebotomist_id) join cities using(city_id)
where test_category="fever panel" and region="North" 
and booking_datetime>="2026-08-01" group by cities.city_name,week_start
order by cities.city_name,week_start;

