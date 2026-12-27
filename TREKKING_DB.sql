CREATE DATABASE IF NOT EXISTS nepal_tourism_db;
USE nepal_tourism_db;

CREATE TABLE trekking_bookings (
    booking_id INT PRIMARY KEY,
    trekker_country VARCHAR(50),
    trek_route VARCHAR(80),
    region VARCHAR(50),
    season VARCHAR(20),
    booking_year INT,
    duration_days INT,
    group_size INT,
    price_per_person_usd DECIMAL(10, 2),
    booking_status VARCHAR(25),
    guide_rating DECIMAL(2, 1)
);

INSERT INTO trekking_bookings VALUES
(1001, 'USA', 'Everest Base Camp', 'Khumbu', 'Autumn', 2025, 14, 2, 1450.00, 'Completed', 4.9),
(1002, 'UK', 'Annapurna Circuit', 'Annapurna', 'Autumn', 2025, 12, 4, 1100.00, 'Completed', 4.8),
(1003, 'Germany', 'Langtang Valley', 'Langtang', 'Spring', 2025, 8, 3, 750.00, 'Completed', 4.7),
(1004, 'Australia', 'Manaslu Circuit', 'Manaslu', 'Autumn', 2025, 15, 2, 1380.00, 'Completed', 4.9),
(1005, 'India', 'Poon Hill', 'Annapurna', 'Spring', 2025, 5, 6, 420.00, 'Completed', 4.5),
(1006, 'France', 'Everest Three Passes', 'Khumbu', 'Autumn', 2025, 18, 1, 1850.00, 'Cancelled', 3.2),
(1007, 'Canada', 'Mardi Himal', 'Annapurna', 'Spring', 2025, 6, 4, 520.00, 'Completed', 4.6),
(1008, 'USA', 'Annapurna Base Camp', 'Annapurna', 'Autumn', 2025, 10, 3, 950.00, 'Completed', 4.8),
(1009, 'Japan', 'Everest Base Camp', 'Khumbu', 'Spring', 2026, 14, 2, 1500.00, 'Completed', 4.9),
(1010, 'UK', 'Langtang Valley', 'Langtang', 'Autumn', 2026, 8, 5, 780.00, 'Completed', 4.4),
(1011, 'Netherlands', 'Manaslu Circuit', 'Manaslu', 'Spring', 2026, 15, 2, 1420.00, 'Completed', 4.8),
(1012, 'India', 'Mardi Himal', 'Annapurna', 'Autumn', 2026, 6, 8, 490.00, 'Completed', 4.3),
(1013, 'Australia', 'Everest Base Camp', 'Khumbu', 'Autumn', 2026, 14, 3, 1520.00, 'Completed', 5.0),
(1014, 'Germany', 'Annapurna Circuit', 'Annapurna', 'Spring', 2026, 12, 2, 1150.00, 'Cancelled', 2.9),
(1015, 'South Korea', 'Poon Hill', 'Annapurna', 'Spring', 2026, 5, 4, 450.00, 'Completed', 4.6),
(1016, 'USA', 'Upper Mustang', 'Mustang', 'Autumn', 2026, 14, 2, 1950.00, 'Completed', 4.9),
(1017, 'UK', 'Everest Base Camp', 'Khumbu', 'Spring', 2026, 14, 1, 1550.00, 'Postponed', 3.5),
(1018, 'Spain', 'Annapurna Base Camp', 'Annapurna', 'Autumn', 2026, 10, 4, 980.00, 'Completed', 4.7),
(1019, 'Canada', 'Upper Mustang', 'Mustang', 'Spring', 2026, 14, 3, 1900.00, 'Completed', 4.8),
(1020, 'France', 'Langtang Valley', 'Langtang', 'Spring', 2026, 8, 2, 790.00, 'Completed', 4.6);

/* 1. Regional Revenue & Trekker Volume:
   For each region, display the region name, total number of bookings, total trekkers,
   and gross USD revenue. Show only regions with gross revenue above 5,000 USD.
   Order from highest gross revenue to lowest. */
SELECT region,
COUNT(booking_id) AS total_booking,
SUM(group_size) AS total_trekkers,
SUM(group_size * price_per_person_usd) AS total_booking_usd
FROM trekking_bookings
GROUP BY region
HAVING total_booking_usd>5000
ORDER BY total_booking_usd DESC;

/*2. Route Completion & Cancellation Breakdown:
   For each trek route, display the route name, total bookings, how many bookings were
   completed, and how many were either cancelled or postponed. Show only routes with
   at least 2 total bookings. Order from most completed bookings to fewest. */
SELECT trek_route,
COUNT(booking_id) AS total_bookings,
SUM(CASE WHEN booking_status='Completed' THEN 1 ELSE 0 END) AS booking_completed,
SUM(CASE WHEN booking_status IN ('Cancelled', 'Postponded')THEN 1 ELSE 0 END) AS booking_cancelled_or_postponded
FROM trekking_bookings
GROUP BY trek_route
HAVING total_bookings >=2 
ORDER BY booking_completed DESC;

/* 3. 2026 Completed Trek Revenue:
   Looking exclusively at completed bookings in 2026, display booking ID, trekker country,
   trek route, group size, and a new column called total_booking_usd representing the
   total revenue for that booking. Order from highest total_booking_usd to lowest. */
SELECT booking_id,
trekker_country,
trek_route,
group_size,
CASE
	WHEN booking_year=2026 AND booking_status='Completed' THEN  group_size*price_per_person_usd  
END AS total_reveneue
from trekking_bookings;

SELECT 
    booking_id,
    trekker_country,
    trek_route,  -- maile where use gareey vaney null value dedaina
    group_size,
    group_size * price_per_person_usd AS total_booking_usd
FROM trekking_bookings
WHERE booking_year = 2026 AND booking_status = 'Completed'
ORDER BY total_booking_usd DESC;

/* 4. Trek Duration Tiers & Guide Quality:
   Classify every booking into three trek_tier categories: 'Short Trek' for 7 days or fewer,
   'Classic Trek' for 8 to 13 days, and 'Expedition Trek' for 14 days or more.
   Display trek_tier, total bookings in that tier, and average guide rating rounded to
   2 decimal places. Show only tiers with at least 3 bookings, ordered from highest
   average guide rating to lowest. */
SELECT
CASE
	WHEN duration_days <= 7 THEN 'Short Trek'
    WHEN duration_days between 8 and 13 then 'Classic Trek'
    when duration_days >= 14 then 'expedition trek'
END AS trek_tier,
COUNT(booking_id) AS total_booking,
ROUND(avg(guide_rating),2) AS average_guide_rating
FROM trekking_bookings
GROUP BY trek_tier
HAVING total_booking>=3
ORDER BY average_guide_rating DESC;

select * from trekking_bookings;

/* 5. Top Source Countries in 2026:
   Looking exclusively at 2026 bookings, display each trekker country, total trekkers sent,
   and total USD revenue. Show only countries that sent at least 3 trekkers in 2026.
   Order from highest total revenue to lowest. */
SELECT trekker_country,
SUM(group_size) as total_trekkers_sent,
SUM(group_size*price_per_person_usd) AS total_usd_revenue -- yesle harek country ko total revenue calculate garxa
FROM trekking_bookings
WHERE booking_year=2026 
GROUP BY trekker_country -- jaba aggregate function xa then group by
HAVING total_trekkers_sent >=3 -- aggregate function ko pani condition xa vaney where haina having lagauney
ORDER BY total_usd_revenue DESC;

/* 6. 2027 Dynamic Package Pricing:
   Looking exclusively at completed bookings, display trek route, region, original price
   per person, and a new column called projected_2027_price that increases the price by 12%
   for Khumbu treks with a guide rating of 4.8 or higher, increases the price by 7% for
   all other completed treks with a guide rating of 4.7 or higher, and leaves all other
   treks at their original price. Order from highest projected_2027_price to lowest. */
SELECT trek_route,
region,
guide_rating,
price_per_person_usd,
CASE
	WHEN region='Khumbu' AND guide_rating>=4.8 then price_per_person_usd+price_per_person_usd*0.12  -- SELECT CASE ,CHAIDAINA
    when guide_rating>=4.7 then price_per_person_usd+price_per_person_usd*0.07 -- SUM CASE ,CHAINXA
    else price_per_person_usd
END AS projected_2027_price
FROM trekking_bookings
WHERE booking_status='Completed'
ORDER BY projected_2027_price DESC;

