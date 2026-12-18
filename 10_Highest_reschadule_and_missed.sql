use tata1mg_db;

#which lab test have highest reschadule and missed

select * from lab_tests;
select * from lab_bookings;
select lab_tests.test_name,lab_tests.test_category,
count(*) as total_bookings, sum(lab_bookings.collection_status="missed") as missed_booking,
sum(lab_bookings.collection_status="rescheduled") as reschedule_booking ,
concat(round(sum(lab_bookings.collection_status in("missed","rescheduled"))/count(*)*100,1),"%")
as product_problem_rate from lab_bookings join lab_tests using(test_id)
group by lab_tests.test_id , lab_tests.test_name,lab_tests.test_category
order by product_problem_rate desc;