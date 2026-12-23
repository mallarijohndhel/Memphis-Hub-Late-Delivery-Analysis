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
