use tata1mg_db;

#list the top 3 phlebotomists 
select * from phlebotomists;
select * from lab_bookings;

with collections as
(select cities.city_name,phlebotomists.phlebotomist_name,
count(*) as completed_test 
	from lab_bookings 
    join phlebotomists using(phlebotomist_id)
	join cities using(city_id) 
    where lab_bookings.collection_status="collected" 
	group by cities.city_name,phlebotomists.phlebotomist_id,
    phlebotomists.phlebotomist_name),
	ranked as(
    select *, dense_rank() over(partition by  city_name order by completed_test desc)
as city_rank from collections)

select city_name, city_rank, phlebotomist_name, completed_test from 
ranked where city_rank <=3 order by city_name, city_rank, phlebotomist_name desc;