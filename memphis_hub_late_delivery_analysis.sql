-- LATE DELIVERY EXPLORATORY ANALYSIS

-- HOW BIG IS THE PROBLEM?
-- 1. How many shipments were delivered, and how many were late? What is the overall late rate?

SELECT 
COUNT(CASE WHEN status = 'Delivered' THEN 1 END) AS delivered_shipments,
COUNT(CASE WHEN delivery_timing = 'late' THEN 1 END) AS late_shipments,
ROUND(100 * SUM(delivery_timing = 'Late') / SUM(status = 'Delivered' AND delay_days IS NOT NULL), 2) AS overall_late_rate
FROM clean_shipments
; -- There are 12285 delivered shipments with 3574 are delivered but late. The overall late rate is 29.40%.

-- 2. How far is the late rate from the 20% target, and how many fewer late shipments would it take to reach it?

SELECT 
ROUND(((SUM(delivery_timing = 'Late') / SUM(status = 'Delivered' AND delay_days IS NOT NULL)) - 0.20) * 100, 2) AS perc_to_decrease,
((SUM(delivery_timing = 'Late') / SUM(status = 'Delivered' AND delay_days IS NOT NULL)) - 0.20) * 12840 AS shipments_num
FROM clean_shipments
; -- About 7.83% is difference betweent the overall late rate and 20% target which is equivalent to 1207 shipments.

-- 3. What is the average number of days late, and how are late shipments split across Minor, Moderate, and Severe?

SELECT ROUND(AVG(delay_days), 2) AS avg_delay_days 
FROM clean_shipments
WHERE delivery_timing = 'Late'
; -- The average number of days late is 3.29. 

SELECT late_severity,
COUNT(shipment_id) AS shipments_cnt,
ROUND(100 * COUNT(*) / 3574, 2)  AS perc_of_late
FROM clean_shipments
WHERE late_severity != 'None'
GROUP BY late_severity
;

-- FACTORS THAT DROVE THE RISE

-- 1. What is the late rate for each month of 2025?

SELECT MONTHNAME(ship_date) AS mnth,
COUNT(shipment_id) AS shipments_cnt,
SUM(status = 'Delivered' AND delay_days IS NOT NULL) AS delivered_shipments,
SUM(delivery_timing = 'Late') AS late_shipment_cnt,
100 * SUM(delivery_timing = 'Late') / SUM(status = 'Delivered' AND delay_days IS NOT NULL) AS late_rate
FROM clean_shipments
GROUP BY mnth
;    
    
-- 2. How does the first-quarter late rate compare with the fourth quarter?

WITH quarterly AS
(
SELECT QUARTER(ship_date) AS qtr,
SUM(status = 'Delivered' AND delay_days IS NOT NULL) AS delivered_shipments,
SUM(delivery_timing = 'Late') AS late_shipment_cnt,
ROUND(100 * SUM(delivery_timing = 'Late') / SUM(status = 'Delivered' AND delay_days IS NOT NULL), 3) AS late_rate
FROM clean_shipments
WHERE YEAR(ship_date) = 2025
GROUP BY QUARTER(ship_date)
)

SELECT q1.late_rate AS q1_late_rate, q4.late_rate AS q4_late_rate,
ROUND(q4.late_rate - q1.late_rate, 2) AS change_in_late_rate
FROM quarterly AS q1
JOIN quarterly AS q4 
    ON q1.qtr = 1 AND q4.qtr = 4
;

-- 3. In which month did the late rate first go above 20%, and did it keep rising after that?

SELECT MONTHNAME(ship_date) AS mnth,
COUNT(shipment_id) AS shipments_cnt,
SUM(status = 'Delivered' AND delay_days IS NOT NULL) AS delivered_shipments,
SUM(delivery_timing = 'Late') AS late_shipment_cnt,
ROUND(100 * SUM(delivery_timing = 'Late') / SUM(status = 'Delivered' AND delay_days IS NOT NULL), 2) AS late_rate
FROM clean_shipments
GROUP BY mnth
; 

/* From this query, we can observe that in January the late rate (20.08%) which is in the acceptable baseline of 20% and it went below to 17%
	by February and maintained until March but the late rate gradually rose 25% by April and it continuously went above the 20% baseline until December
    which recorded as the highest late rate of 45%. 
*/

-- 4. Did shipment volume rise at the same time as the late rate? Is the late rate higher in months with more shipments?

WITH monthly AS
(
SELECT MONTHNAME(ship_date) AS mnth,
COUNT(shipment_id) AS shipments_cnt,
SUM(status = 'Delivered' AND delay_days IS NOT NULL) AS delivered_shipments,
SUM(delivery_timing = 'Late') AS late_shipment_cnt,
ROUND(100 * SUM(delivery_timing = 'Late') / SUM(status = 'Delivered' AND delay_days IS NOT NULL), 2) AS late_rate
FROM clean_shipments
GROUP BY mnth 
),
ranked AS
(
SELECT *, NTILE(2) OVER (ORDER BY shipments_cnt) AS volume_half
FROM monthly
)
SELECT 
CASE 
	WHEN volume_half = 1 THEN 'Low-volume months' 
    ELSE 'High-volume months' 
    END AS volume_group,
SUM(shipments_cnt) AS total_shipments,
ROUND(SUM(late_shipment_cnt) * 100.0 / SUM(delivered_shipments), 2) AS late_rate
FROM ranked
GROUP BY volume_half
ORDER BY volume_half
; -- Yes, the volume of shipments is directly proportional to late rate. 

-- SHIPMENT TYPE

-- 1. Do Parcel and Freight have different late rates and average days late?

SELECT shipment_type,
COUNT(shipment_id) AS shipments_cnt,
SUM(status = 'Delivered' AND delay_days IS NOT NULL) AS delivered_shipments,
SUM(delivery_timing = 'Late') AS late_shipment_cnt,
ROUND(100 * SUM(delivery_timing = 'Late') / SUM(status = 'Delivered' AND delay_days IS NOT NULL), 2) AS late_rate
FROM clean_shipments
GROUP BY shipment_type
; -- Freight late rate (34.59%) is higher than Parcel (25.24%). 

SELECT shipment_type, ROUND(AVG(delay_days), 2) AS avg_days_late
FROM clean_shipments
WHERE delivery_timing = 'Late' 
GROUP BY shipment_type
; -- Both shipments are equal interms of avg days of late

-- 2. Did the late rate for each shipment type rise over the year, or did only one type drive the increase?

SELECT shipment_type,
MONTHNAME(ship_date) AS mnth,
COUNT(shipment_id) AS shipments_cnt,
SUM(status = 'Delivered' AND delay_days IS NOT NULL) AS delivered_shipments,
SUM(delivery_timing = 'Late') AS late_shipment_cnt,
ROUND(100 * SUM(delivery_timing = 'Late') / SUM(status = 'Delivered' AND delay_days IS NOT NULL), 2) AS late_rate
FROM clean_shipments
WHERE shipment_type = 'Parcel'
GROUP BY shipment_type, mnth
; -- The late rate of Parcels gradually increased above the 20% baseline starting from June up to December.

SELECT shipment_type,
MONTHNAME(ship_date) AS mnth,
COUNT(shipment_id) AS shipments_cnt,
SUM(status = 'Delivered' AND delay_days IS NOT NULL) AS delivered_shipments,
SUM(delivery_timing = 'Late') AS late_shipment_cnt,
ROUND(100 * SUM(delivery_timing = 'Late') / SUM(status = 'Delivered' AND delay_days IS NOT NULL), 2) AS late_rate
FROM clean_shipments
WHERE shipment_type = 'Freight'
GROUP BY shipment_type, mnth
; -- The late rate of Freights remained above the 20% baseline throughout the year and gradually increased from July to December.

-- CARRIERS

-- 1. What is each carrier's late rate and average days late?

SELECT carrier_name,
COUNT(shipment_id) AS shipments_cnt,
SUM(status = 'Delivered' AND delay_days IS NOT NULL) AS delivered_shipments,
SUM(delivery_timing = 'Late') AS late_shipment_cnt,
ROUND(100 * SUM(delivery_timing = 'Late') / SUM(status = 'Delivered' AND delay_days IS NOT NULL), 2) AS late_rate
FROM clean_shipments
GROUP BY carrier_name
ORDER BY late_rate DESC
; -- XPO has the highest late rate (37.38%)  and FedEX the lowest rate (22.35%)

SELECT carrier_name, ROUND(AVG(delay_days), 2) AS avg_days_late
FROM clean_shipments
WHERE delivery_timing = 'Late' 
GROUP BY carrier_name
; -- All carriers have the same average number of delay days.

-- 2. Which carriers account for the largest share of all late shipments, taking volume into account?

WITH carriers AS
(
SELECT carrier_name,
COUNT(shipment_id) AS shipments_cnt,
SUM(status = 'Delivered' AND delay_days IS NOT NULL) AS delivered_shipments,
SUM(delivery_timing = 'Late') AS late_shipment_cnt,
ROUND(100 * SUM(delivery_timing = 'Late') / SUM(status = 'Delivered' AND delay_days IS NOT NULL), 2) AS late_rate
FROM clean_shipments
GROUP BY carrier_name 
),
ranked AS
(
SELECT *, NTILE(2) OVER (ORDER BY shipments_cnt) AS volume_half
FROM carriers
)
SELECT carrier_name,
CASE 
	WHEN volume_half = 1 THEN 'Low-volume carriers' 
    ELSE 'High-volume carriers' 
    END AS volume_group,
SUM(shipments_cnt) AS total_shipments,
ROUND(SUM(late_shipment_cnt) * 100.0 / SUM(delivered_shipments), 2) AS late_rate
FROM ranked
GROUP BY carrier_name
; -- J.B. Hunt and Schneider have the highest late rate classified as high volume carriers. 

-- 3. Within each shipment type, which carriers have the highest late rate?

SELECT shipment_type, carrier_name,
COUNT(shipment_id) AS shipments_cnt,
SUM(status = 'Delivered' AND delay_days IS NOT NULL) AS delivered_shipments,
SUM(delivery_timing = 'Late') AS late_shipment_cnt,
ROUND(100 * SUM(delivery_timing = 'Late') / SUM(status = 'Delivered' AND delay_days IS NOT NULL), 2) AS late_rate
FROM clean_shipments
GROUP BY shipment_type, carrier_name
ORDER BY shipment_type, late_rate DESC
; -- For Parcel, USPS has the highest late rate with 30.24% while for Freight, XPO has the highest late rate with 37.78%. 


-- ROUTES

-- 1. Which destination cities have the highest late rate and the most late shipments?

SELECT destination_city,
COUNT(shipment_id) AS shipments_cnt,
SUM(status = 'Delivered' AND delay_days IS NOT NULL) AS delivered_shipments,
SUM(delivery_timing = 'Late') AS late_shipment_cnt,
RANK() OVER(ORDER BY SUM(delivery_timing = 'Late') DESC) AS late_shipment_cnt_rank,
ROUND(100 * SUM(delivery_timing = 'Late') / SUM(status = 'Delivered' AND delay_days IS NOT NULL), 2) AS late_rate,
RANK() OVER(ORDER BY ROUND(100 * SUM(delivery_timing = 'Late') / SUM(status = 'Delivered' AND delay_days IS NOT NULL), 2) DESC) AS late_rate_rank
FROM clean_shipments
GROUP BY destination_city
; -- The Top 3 cities with the highest late rate and most late shipments are Seattle, San Jose, and San Diego. 

-- 2. Does the late rate rise with distance? Compare distance bands.

SELECT 
CASE 
	WHEN distance_miles < 700  THEN '1. Under 700 mi'
	WHEN distance_miles < 1200 THEN '2. 700-1,199 mi'
	WHEN distance_miles < 1800 THEN '3. 1,200-1,799 mi'
        ELSE '4. 1,800+ mi'
END AS distance_band,
COUNT(status = 'Delivered' AND delay_days IS NOT NULL) AS delivered_shipments,
SUM(delivery_timing = 'Late') AS late_shipment_cnt,
ROUND(100 * SUM(delivery_timing = 'Late') / SUM(status = 'Delivered' AND delay_days IS NOT NULL), 2) AS late_rate,
ROUND(AVG(CASE WHEN delay_days > 0 THEN delay_days END), 2) AS avg_days_late
FROM clean_shipments
GROUP BY distance_band
ORDER BY distance_band
; -- Distances above 1,800 miles have the highest late rate of 34.78%. 

-- Time Period

-- By Weekdays

SELECT 
DAYNAME(ship_date) AS weekday_name,
COUNT(status = 'Delivered' AND delay_days IS NOT NULL) AS delivered_shipments,
SUM(delivery_timing = 'Late') AS late_shipment_cnt,
ROUND(100 * SUM(delivery_timing = 'Late') / SUM(status = 'Delivered' AND delay_days IS NOT NULL), 2) AS late_rate
FROM clean_shipments
GROUP BY DAYOFWEEK(ship_date), weekday_name
ORDER BY DAYOFWEEK(ship_date)
; -- Saturday has the highest late rate of 35.42%. 

-- DELAY REASONS

-- 1. Most common delay reasons among late shipments

SELECT 
delay_reason,
COUNT(*) AS late_shipments,
ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 2) AS late_percentage
FROM stg_shipments
WHERE status = 'Delivered'
  AND delay_days > 0
  AND delay_reason != 'No Delay'
GROUP BY delay_reason
ORDER BY late_shipments DESC
; -- Line Haul Delay, Hub Congestion, and Weather Delay are the Top 3 reasons of delay.

-- KPI

SELECT ROUND(100 * SUM(delivery_timing = 'Late') / SUM(status = 'Delivered' AND delay_days IS NOT NULL), 2) AS overall_late_rate
FROM clean_shipments
; -- The late delivery rate is 29.40% which is high compared to the hub manager's goal of 20% only.

SELECT ROUND(100 * SUM(delivery_timing IN('On Time', 'Early')) / SUM(status = 'Delivered' AND delay_days IS NOT NULL), 2) AS overall_late_rate
FROM clean_shipments
; -- The Early and On time delivery rate is 70.60%.

SELECT SUM(status = 'Delivered' AND delay_days IS NOT NULL)
FROM clean_shipments
; -- There are 12156 shipments that are delivered with actual delivery date. 

SELECT AVG(delay_days)
FROM clean_shipments
WHERE delay_days > 0 AND delay_days IS NOT NULL
; -- 3.2862 is the average delay days 

SELECT  (SUM(delivery_timing = 'Late') / SUM(status = 'Delivered' AND delay_days IS NOT NULL)- 0.20 )  
* SUM(status = 'Delivered' AND delay_days IS NOT NULL) AS shipments_needs_to_fix
FROM clean_shipments
; -- 1142 is the number of shipments that needs to be early or on time to reduce the late rate to 20%




