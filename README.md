# tata_1mg_case_study

**Tata 1mg Healthcare Operations: SQL Case Study**

Ten business questions answered with MySQL on a simulated healthcare e-commerce and diagnostics database (online pharmacy orders plus at-home lab test collections across 15 Indian cities).

**Business questions and findings**
**Q1**. What were the total orders, delivered orders, revenue and average order value in Oct 2026? 
A: 1,800 orders, of which 1,658 were delivered, with revenue of 1,897,452.

**Q2**. Which are the top 10 cities by orders, and what is each city's share?
A: Delhi leads with 16.7%, followed by Bengaluru (15.0%) and Mumbai (13.1%). The top 3 cities together make up 44.8% of orders.

**Q3**. In each Express city, what share of Express orders is delivered after 60 minutes?
A: Pune is the outlier at 29.3%, while the other Express cities range from 6.5% to 8.4%.

**Q4**. How did Fever & Cold sales in Sep-Oct 2026 compare with Sep-Oct 2025, by region? 
A: North grew the fastest at 89.9% year over year.

**Q5**. How many fever-panel tests were booked per North city each week, and where did demand spike? A: Demand spiked in Delhi first, then Jaipur, then Lucknow, about a week apart.

**Q6**. Which Fever & Cold products went out of stock in Sep-Oct 2026, and where? 
A: ORS powder, Koflin DX syrup and Feverol 650 ran out in Delhi and Gurugram.

**Q7**. Who are the top 3 phlebotomists in each city, with ties included? 
A: The Delhi leader completed 248 collections, and tied phlebotomists are all kept in the top 3.

**Q8**. Which hour of the day has the slowest Express delivery in Pune? 
A: Pune averages about 54 minutes versus about 41 elsewhere, and it is slowest around 9 PM.

**Q9**. Are COD orders cancelled more often than UPI or card orders?
A: No. Cancellation rates are COD 4.6%, Card 4.6%, UPI 4.3% and Wallet 5.2%, and a chi-square test (p about 0.17) shows no significant difference.

**Q10**. Which lab tests have the highest share of Missed or Rescheduled collections? 
A: Malaria Antigen at 16.3% and Full Body Checkup Basic at 16.0%, against an overall rate of 12.2%.

**Dataset**

**Database tata1mg_db with these tables:** cities, customers, products, orders, order_items, lab_tests, phlebotomists, lab_bookings.

**How to run**
01. Install MySQL 8 or later (window functions and recursive CTEs need it).
02. Load the database: mysql -u [user] -p < tata1mg_db.sql
03. Run any query file in queries/, for example: mysql -u [user] -p < queries/05_fever_test_city_bookings.sql

**author:- UTKARSH GANOO,Data Scientist**


