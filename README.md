# 04-analytics-engineering
Homework 

Q1 : 3

Q2 : 2

Q3 : 3 
SELECT count(pickup_zone) FROM `dtc-de-course-484509.nytaxi.fct_monthly_zone_revenue`

Q4 :1 East Harlem North
WITH annual_summary AS (
    SELECT 
        pickup_zone,
        SUM(revenue_monthly_total_amount) AS total_revenue
    FROM `nytaxi.fct_monthly_zone_revenue`
    WHERE service_type = 'Green' 
      AND EXTRACT(YEAR FROM revenue_month) = 2020
    GROUP BY pickup_zone
)
SELECT 
    pickup_zone, 
    total_revenue,
    RANK() OVER (ORDER BY total_revenue DESC) as rank
FROM annual_summary
ORDER BY rank
LIMIT 10;

Q5 :3 
SELECT 
    SUM(total_monthly_trips) AS total_trips_oct_2019
FROM `nytaxi.fct_monthly_zone_revenue`
WHERE 
    service_type = 'Green' 
    AND EXTRACT(YEAR FROM revenue_month) = 2019
    AND EXTRACT(MONTH FROM revenue_month) = 10;
  
Q6 :
