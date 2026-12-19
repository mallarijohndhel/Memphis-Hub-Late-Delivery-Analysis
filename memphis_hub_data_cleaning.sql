-- DATA CLEANING MEMPHIS HUB SHIPMENTS DATA IN PREPARATION FOR ANALYSIS

SELECT *
FROM shipments_raw
;

-- CREATING A STAGING TABLE FOR DATA CLEANING

CREATE TABLE stg_shipments
LIKE shipments_raw
;

INSERT INTO stg_shipments
SELECT *
FROM shipments_raw
;

SELECT *
FROM stg_shipments
;

-- DATA PROFILING TEXT COLUMNS BEFORE CLEANING
-- STANDARDIZING TEXT COLUMNS

-- CARRIER NAME
SELECT DISTINCT carrier_name
FROM stg_shipments
; -- There are no standard name for each carrier.

SELECT COUNT(carrier_name)
FROM stg_shipments
WHERE carrier_name = '' 
	OR carrier_name IS NULL 
; -- There are 196 blank string in carrier name column.

SELECT DISTINCT carrier_name,
	CASE
		WHEN TRIM(LOWER(carrier_name)) LIKE '%fedex%' THEN 'FedEx' 
        WHEN TRIM(LOWER(carrier_name)) LIKE '%hunt%' THEN 'J.B. Hunt'
        WHEN TRIM(LOWER(carrier_name)) LIKE '%schneider%' THEN 'Schneider'
        WHEN TRIM(LOWER(carrier_name)) LIKE '%dhl%' THEN 'DHL'
        WHEN TRIM(LOWER(carrier_name)) LIKE '%xpo%' THEN 'XPO'
        WHEN REPLACE(TRIM(LOWER(carrier_name)),'.','') LIKE '%us%' THEN 'USPS'	
        WHEN REPLACE(TRIM(LOWER(carrier_name)),'.','') LIKE '%up%' THEN 'UPS'
        WHEN TRIM(LOWER(carrier_name)) LIKE '' THEN 'Unknown'
        ELSE carrier_name
    END AS clean_carrier
FROM stg_shipments
;

START TRANSACTION
;

UPDATE stg_shipments
SET carrier_name = 
	CASE
		WHEN TRIM(LOWER(carrier_name)) LIKE '%fedex%' THEN 'FedEx' 
        WHEN TRIM(LOWER(carrier_name)) LIKE '%hunt%' THEN 'J.B. Hunt'
        WHEN TRIM(LOWER(carrier_name)) LIKE '%schneider%' THEN 'Schneider'
        WHEN TRIM(LOWER(carrier_name)) LIKE '%dhl%' THEN 'DHL'
        WHEN TRIM(LOWER(carrier_name)) LIKE '%xpo%' THEN 'XPO'
        WHEN REPLACE(TRIM(LOWER(carrier_name)),'.','') LIKE '%us%' THEN 'USPS'	
        WHEN REPLACE(TRIM(LOWER(carrier_name)),'.','') LIKE '%up%' THEN 'UPS'
        WHEN TRIM(LOWER(carrier_name)) LIKE '' THEN 'Unknown'
        ELSE carrier_name
    END ;

ALTER TABLE stg_shipments
MODIFY COLUMN carrier_name TEXT
;

SELECT DISTINCT carrier_name
FROM stg_shipments
;

-- SHIPMENT TYPE
SELECT DISTINCT shipment_type
FROM stg_shipments
; -- The shipment type has no text issues.

SELECT COUNT(shipment_type)
FROM stg_shipments
WHERE shipment_type = '' 
	OR shipment_type IS NULL 
; -- There are no blank or null values on the shipment type.

ALTER TABLE stg_shipments
MODIFY COLUMN shipment_type TEXT
;

-- ORIGIN HUB
SELECT DISTINCT origin_hub
FROM stg_shipments
; -- The origin hub is not standardized.

SELECT COUNT(origin_hub)
FROM stg_shipments
WHERE origin_hub = '' 
	OR origin_hub IS NULL 
; -- There are 56 blank or null values on the origin hub

SELECT DISTINCT origin_hub,
	CASE
		WHEN TRIM(LOWER(origin_hub)) LIKE '%mem%' THEN 'Memphis Hub'
		ELSE 'Memphis Hub'
    END AS clean_origin_hub
FROM stg_shipments
;

START TRANSACTION
;

UPDATE stg_shipments
SET origin_hub =
CASE
		WHEN TRIM(LOWER(origin_hub)) LIKE '%mem%' THEN 'Memphis Hub'
		ELSE 'Memphis Hub'
    END;

ALTER TABLE stg_shipments
MODIFY COLUMN origin_hub TEXT
;

-- DESTINATION CITY
SELECT DISTINCT destination_city
FROM stg_shipments
; -- There is no proper capitalization in some destination cities.

SELECT COUNT(destination_city)
FROM stg_shipments
WHERE destination_city = '' 
	OR destination_city IS NULL 
; -- There are no blank or null values on the destination city.

SELECT DISTINCT destination_city,
	CASE
		WHEN TRIM(LOWER(destination_city)) LIKE '%miami%' THEN 'Miami'
        WHEN TRIM(LOWER(destination_city)) LIKE '%chicago%' THEN 'Chicago'
        WHEN TRIM(LOWER(destination_city)) LIKE '%san diego%' THEN 'San Diego'
        WHEN TRIM(LOWER(destination_city)) LIKE '%san antonio%' THEN 'San Antonio'
        WHEN TRIM(LOWER(destination_city)) LIKE '%phoenix%' THEN 'Phoenix'
        WHEN TRIM(LOWER(destination_city)) LIKE '%san jose%' THEN 'San Jose'
        WHEN TRIM(LOWER(destination_city)) LIKE '%los angeles%' THEN 'Los Angeles'
        WHEN TRIM(LOWER(destination_city)) LIKE '%denver%' THEN 'Denver'
        WHEN TRIM(LOWER(destination_city)) LIKE '%dallas%' THEN 'Dallas'
        WHEN TRIM(LOWER(destination_city)) LIKE '%jacksonville%' THEN 'Jacksonville'
        WHEN TRIM(LOWER(destination_city)) LIKE '%houston%' THEN 'Houston'
        WHEN TRIM(LOWER(destination_city)) LIKE '%new york%' THEN 'New York'
        WHEN TRIM(LOWER(destination_city)) LIKE '%austin%' THEN 'Austin'
        WHEN TRIM(LOWER(destination_city)) LIKE '%denver%' THEN 'Denver'
        WHEN TRIM(LOWER(destination_city)) LIKE '%philadelphia%' THEN 'Philadelphia'
        WHEN TRIM(LOWER(destination_city)) LIKE '%boston%' THEN 'Boston'
        WHEN TRIM(LOWER(destination_city)) LIKE '%seattle%' THEN 'Seattle'
        ELSE 'Unknown'
    END AS clean_city
FROM stg_shipments;

START TRANSACTION
;

UPDATE stg_shipments
SET destination_city =
CASE
		WHEN TRIM(LOWER(destination_city)) LIKE '%miami%' THEN 'Miami'
        WHEN TRIM(LOWER(destination_city)) LIKE '%chicago%' THEN 'Chicago'
        WHEN TRIM(LOWER(destination_city)) LIKE '%san diego%' THEN 'San Diego'
        WHEN TRIM(LOWER(destination_city)) LIKE '%san antonio%' THEN 'San Antonio'
        WHEN TRIM(LOWER(destination_city)) LIKE '%phoenix%' THEN 'Phoenix'
        WHEN TRIM(LOWER(destination_city)) LIKE '%san jose%' THEN 'San Jose'
        WHEN TRIM(LOWER(destination_city)) LIKE '%los angeles%' THEN 'Los Angeles'
        WHEN TRIM(LOWER(destination_city)) LIKE '%denver%' THEN 'Denver'
        WHEN TRIM(LOWER(destination_city)) LIKE '%dallas%' THEN 'Dallas'
        WHEN TRIM(LOWER(destination_city)) LIKE '%jacksonville%' THEN 'Jacksonville'
        WHEN TRIM(LOWER(destination_city)) LIKE '%houston%' THEN 'Houston'
        WHEN TRIM(LOWER(destination_city)) LIKE '%new york%' THEN 'New York'
        WHEN TRIM(LOWER(destination_city)) LIKE '%austin%' THEN 'Austin'
        WHEN TRIM(LOWER(destination_city)) LIKE '%denver%' THEN 'Denver'
        WHEN TRIM(LOWER(destination_city)) LIKE '%philadelphia%' THEN 'Philadelphia'
        WHEN TRIM(LOWER(destination_city)) LIKE '%boston%' THEN 'Boston'
        WHEN TRIM(LOWER(destination_city)) LIKE '%seattle%' THEN 'Seattle'
        ELSE 'Unknown'
    END;
    
    ALTER TABLE stg_shipments
    MODIFY COLUMN destination_city TEXT
    ;
    
    SELECT DISTINCT destination_city
    FROM stg_shipments
    ;
    
  -- STATUS
SELECT DISTINCT status
FROM stg_shipments
; -- There is no proper capitalization and standard status for shipments.
  
 SELECT COUNT(status)
FROM stg_shipments
WHERE status = '' 
	OR status IS NULL 
; -- There are no blank or null values on status column. 
  
  SELECT DISTINCT status,
	CASE
		WHEN TRIM(LOWER(status)) LIKE '%delivered%' THEN 'Delivered'
        WHEN TRIM(LOWER(status)) LIKE '%missing%' THEN 'Missing'
        WHEN TRIM(LOWER(status)) LIKE '%lost%' THEN 'Lost'
        WHEN TRIM(LOWER(status)) LIKE '%return%' THEN 'Returned'
        WHEN TRIM(LOWER(status)) LIKE '%in transit%' THEN 'In Transit'
	END AS clean_status
FROM stg_shipments
;

START TRANSACTION
;

UPDATE stg_shipments
SET status = 
CASE
		WHEN TRIM(LOWER(status)) LIKE '%delivered%' THEN 'Delivered'
        WHEN TRIM(LOWER(status)) LIKE '%missing%' THEN 'Missing'
        WHEN TRIM(LOWER(status)) LIKE '%lost%' THEN 'Lost'
        WHEN TRIM(LOWER(status)) LIKE '%return%' THEN 'Returned'
        WHEN TRIM(LOWER(status)) LIKE '%in transit%' THEN 'In Transit'
        ELSE 'Unknown'
	END;
    
ALTER TABLE stg_shipments
MODIFY COLUMN status TEXT
;

SELECT DISTINCT status
FROM stg_shipments
;

-- DELAY REASON
-- The delay_reason column will be cleaned after checking the number of days delayed to confirm the nature of the blanks or missing values.
SELECT DISTINCT delay_reason
FROM stg_shipments
; -- There is no standard delay reason.

SELECT COUNT(delay_reason)
FROM stg_shipments
WHERE delay_reason = '' 
	OR delay_reason IS NULL 
; -- There are 7317 blank or null values on delay reason column.


-- PROFILING COLUMN DATES
-- The standard date format is yyyy-mm-dd (ISO 8601)

-- STANDARDIZING COLUMN DATES

-- SHIP DATE
SELECT COUNT(TRIM(ship_date))
FROM stg_shipments
WHERE ship_date IS NULL
OR ship_date = ''
; -- There are no blank or null values in ship_date column

SELECT COUNT(TRIM(ship_date))
FROM stg_shipments
WHERE ship_date LIKE '%-%-____'
OR ship_date LIKE '%/%/%'
; -- There are 1425 shipment shipping dates that are not in standard format, yyyy-mm-dd (ISO 8601).

-- Check the date format and what each number represent on a date
SELECT ship_date
FROM stg_shipments
WHERE ship_date LIKE '%-%-____'
OR ship_date LIKE '%/%/%'
;

-- Check what the first 2 number represents on the date. If most of them are greater than 12, it means they are days.
SELECT ship_date
FROM stg_shipments
WHERE ship_date LIKE '%/%/%'
AND LEFT(TRIM(ship_date), 2) >= 12
; -- The first 2 numbers of the date represents the month because there are no greater than 12.

-- Proceed to clean the ship_date column
SELECT ship_date,
	CASE 
		WHEN TRIM(ship_date) LIKE '%-%-____' THEN DATE_FORMAT(STR_TO_DATE(ship_date, '%m-%d-%Y'), '%Y-%m-%d')
        WHEN TRIM(ship_date) LIKE '%/%/%' THEN DATE_FORMAT(STR_TO_DATE(ship_date, '%m/%d/%Y'), '%Y-%m-%d')
		ELSE ship_date
	END AS clean_ship_date
FROM stg_shipments
WHERE ship_date LIKE '%-%-____' 
OR ship_date LIKE '%/%/%'
;

START TRANSACTION
;

UPDATE stg_shipments
SET ship_date =
CASE 
		WHEN TRIM(ship_date) LIKE '%-%-____' 
        THEN DATE_FORMAT(STR_TO_DATE(ship_date, '%m-%d-%Y'), '%Y-%m-%d')
        WHEN TRIM(ship_date) LIKE '%/%/%' 
        THEN DATE_FORMAT(STR_TO_DATE(ship_date, '%m/%d/%Y'), '%Y-%m-%d')
		ELSE TRIM(ship_date)
	END;

ALTER TABLE stg_shipments
MODIFY COLUMN ship_date DATE
;

SELECT ship_date
FROM stg_shipments
;

-- EXPECTED DELIVERY DATE
SELECT COUNT(TRIM(expected_delivery))
FROM stg_shipments
WHERE expected_delivery IS NULL
OR expected_delivery = ''
; -- There are no blank or null values in expected_delivery date.

SELECT COUNT(TRIM(expected_delivery))
FROM stg_shipments
WHERE expected_delivery LIKE '%-%-____'
OR expected_delivery LIKE '%/%/%'
; -- There are 1506 shipment expected delivery dates that are not in standard format, yyyy-mm-dd (ISO 8601).

-- Check the date format and what each number represent on a date
SELECT expected_delivery
FROM stg_shipments
WHERE expected_delivery LIKE '%-%-____'
OR expected_delivery LIKE '%/%/%'
;

-- Check what the first 2 number represents on the date. If most of them are greater than 12, it means they are days.
SELECT COUNT(expected_delivery)
FROM stg_shipments
WHERE expected_delivery LIKE '%-%-____'
AND LEFT(TRIM(expected_delivery),2) >= 12
; -- The first 2 numbers of the date represents the month because there are no greater than 12.

-- Proceed to clean the expected_delivery column
SELECT expected_delivery,
	CASE 
		WHEN TRIM(expected_delivery) LIKE '%-%-____' 
        THEN DATE_FORMAT(STR_TO_DATE(expected_delivery, '%m-%d-%Y'), '%Y-%m-%d')
        WHEN TRIM(expected_delivery) LIKE '%/%/%' 
        THEN DATE_FORMAT(STR_TO_DATE(expected_delivery, '%m/%d/%Y'), '%Y-%m-%d')
		ELSE expected_delivery
	END AS clean_expected_date
FROM stg_shipments
WHERE expected_delivery LIKE '%-%-____' 
OR expected_delivery LIKE '%/%/%'
;

START TRANSACTION
;

UPDATE stg_shipments
SET expected_delivery =
CASE 
		WHEN TRIM(expected_delivery) LIKE '%-%-____' 
        THEN DATE_FORMAT(STR_TO_DATE(expected_delivery, '%m-%d-%Y'), '%Y-%m-%d')
        WHEN TRIM(expected_delivery) LIKE '%/%/%' 
        THEN DATE_FORMAT(STR_TO_DATE(expected_delivery, '%m/%d/%Y'), '%Y-%m-%d')
		ELSE TRIM(expected_delivery)
	END;

ALTER TABLE stg_shipments
MODIFY COLUMN expected_delivery DATE
;

SELECT expected_delivery
FROM stg_shipments
;

-- ACTUAL DELIVERY 
SELECT COUNT(TRIM(actual_delivery))
FROM stg_shipments
WHERE actual_delivery IS NULL
OR actual_delivery = ''
; -- There are 366 blank or null values in expected_delivery date.

SELECT COUNT(TRIM(actual_delivery))
FROM stg_shipments
WHERE actual_delivery LIKE '%-%-____'
OR actual_delivery LIKE '%/%/%'
; -- There are 1453 dates that are not in standard format.

-- Check the date format and what each number represent on actual date
SELECT actual_delivery
FROM stg_shipments
WHERE actual_delivery LIKE '%-%-____'
OR actual_delivery LIKE '%/%/%'
;

-- Check what the first 2 number represents on the date. If most of them are greater than 12, it means they are days.
SELECT COUNT(actual_delivery)
FROM stg_shipments
WHERE actual_delivery LIKE '%-%-____'
AND LEFT(TRIM(actual_delivery),2)  >= 12
; -- The first 2 numbers of the date represents the month because there are no greater than 12.

-- Proceed to clean the actual delivery column
SELECT actual_delivery,
	CASE 
		WHEN TRIM(actual_delivery) LIKE '%-%-____' 
        THEN DATE_FORMAT(STR_TO_DATE(actual_delivery, '%m-%d-%Y'), '%Y-%m-%d')
        WHEN TRIM(actual_delivery) LIKE '%/%/%' 
        THEN DATE_FORMAT(STR_TO_DATE(actual_delivery, '%m/%d/%Y'), '%Y-%m-%d')
		ELSE actual_delivery
	END AS clean_expected_date
FROM stg_shipments
WHERE actual_delivery LIKE '%-%-____' 
OR actual_delivery LIKE '%/%/%'
;

START TRANSACTION
;

UPDATE stg_shipments
SET actual_delivery =
	CASE 
		WHEN TRIM(actual_delivery) LIKE '%-%-____' 
        THEN DATE_FORMAT(STR_TO_DATE(actual_delivery, '%m-%d-%Y'), '%Y-%m-%d')
        WHEN TRIM(actual_delivery) LIKE '%/%/%' 
        THEN DATE_FORMAT(STR_TO_DATE(actual_delivery, '%m/%d/%Y'), '%Y-%m-%d')
		ELSE TRIM(actual_delivery)
	END;

UPDATE stg_shipments
SET actual_delivery = NULLIF(TRIM(actual_delivery),'')
;

ALTER TABLE stg_shipments
MODIFY COLUMN actual_delivery DATE
;

-- FLAGGING THE MISSING ACTUAL DELIVERY

ALTER TABLE stg_shipments
ADD COLUMN is_actual_missing TEXT AFTER actual_delivery
;


-- CHECKING IF THERE ARE SWAPPED DAY AND MONTH ACROSS THE DATE COLUMNS

-- Checking the true nature of the dates
SELECT ship_date, expected_delivery, actual_delivery, status, delay_reason,
DATEDIFF(expected_delivery, ship_date) AS lead_days,
DATEDIFF(actual_delivery, expected_delivery) AS delay_days
FROM stg_shipments
;

ALTER TABLE stg_shipments
ADD COLUMN lead_days INT,
ADD COLUMN delay_days INT 
;

START TRANSACTION
;

UPDATE stg_shipments
SET lead_days = DATEDIFF(expected_delivery, ship_date),
	delay_days = DATEDIFF(actual_delivery, expected_delivery)
;

-- Check for the maximum and minimum days for both
SELECT MAX(lead_days) AS max_lead, MIN(lead_days) AS min_lead,
MAX(delay_days) AS max_delay, MIN(delay_days) AS min_delay
FROM stg_shipments
; -- There's a problem in the date columns, the month and days are swapped that resulted to unsual large lead and delay days.

-- Finding those invalid dates
SELECT ship_date, expected_delivery, actual_delivery
FROM stg_shipments
WHERE expected_delivery < ship_date
; -- There expected_delivery dates that are less than the ship date that causes abnormalities on the lead days.

SELECT COUNT(*)
FROM stg_shipments
WHERE expected_delivery < ship_date
;-- There are 68 shipments with abnormal discrepancy between ship_date and expected_date.

SELECT ship_date, expected_delivery, actual_delivery, lead_days,
STR_TO_DATE(DATE_FORMAT(ship_date, '%Y-%m-%d'), '%Y-%d-%m') AS fixed_date,
DATEDIFF(expected_delivery, STR_TO_DATE(DATE_FORMAT(ship_date, '%Y-%m-%d'), '%Y-%d-%m')) AS VALID_lead_days
FROM stg_shipments
WHERE expected_delivery < ship_date
AND EXTRACT(DAY FROM ship_date) = EXTRACT(MONTH FROM expected_delivery)
; -- There are cases that the ship dates's days is actually months base from patterns by comparing it to expected delivery and actual delivery.

SELECT ship_date, expected_delivery, actual_delivery, lead_days,
STR_TO_DATE(DATE_FORMAT(expected_delivery, '%Y-%m-%d'), '%Y-%d-%m') AS fixed_date,
DATEDIFF(STR_TO_DATE(DATE_FORMAT(expected_delivery, '%Y-%m-%d'), '%Y-%d-%m'), ship_date) AS VALID_lead_days
FROM stg_shipments
WHERE expected_delivery < ship_date
AND EXTRACT(MONTH FROM ship_date) = EXTRACT(DAY FROM expected_delivery)
;  -- There are cases that the ship dates's months is actually days base from patterns by comparing it to expected delivery and actual delivery.

START TRANSACTION
;

UPDATE stg_shipments
SET ship_date = STR_TO_DATE(DATE_FORMAT(ship_date, '%Y-%m-%d'), '%Y-%d-%m')
WHERE expected_delivery < ship_date
AND EXTRACT(DAY FROM ship_date) = EXTRACT(MONTH FROM expected_delivery)
;

UPDATE stg_shipments
SET expected_delivery = STR_TO_DATE(DATE_FORMAT(expected_delivery, '%Y-%m-%d'), '%Y-%d-%m')
WHERE expected_delivery < ship_date
AND EXTRACT(MONTH FROM ship_date) = EXTRACT(DAY FROM expected_delivery)
;

SELECT ship_date, expected_delivery, actual_delivery, lead_days,
STR_TO_DATE(DATE_FORMAT(expected_delivery, '%Y-%m-%d'), '%Y-%d-%m') AS fixed_date,
DATEDIFF(STR_TO_DATE(DATE_FORMAT(expected_delivery, '%Y-%m-%d'), '%Y-%d-%m'), ship_date) AS VALID_lead_days
FROM stg_shipments
WHERE expected_delivery < ship_date
; -- These are the cases where the ship date is correct because of days > 12 and the swapped days and months exist in the expected delivery date.

UPDATE stg_shipments
SET expected_delivery = STR_TO_DATE(DATE_FORMAT(expected_delivery, '%Y-%m-%d'), '%Y-%d-%m')
WHERE expected_delivery < ship_date
;

SELECT ship_date, expected_delivery, actual_delivery, lead_days,
DATEDIFF(expected_delivery, ship_date) AS VALID_lead_days
FROM stg_shipments
ORDER by VALID_lead_days DESC
; -- These are the cases where the ship date is correct and the swapped days and months are in the expected delivey date that causes large descrepancy between the dates.

SELECT COUNT(*)
FROM stg_shipments
WHERE DATEDIFF(expected_delivery, ship_date) > 6
;-- There are still 36 remaining invalid lead days.

SELECT ship_date, expected_delivery, actual_delivery, lead_days,
STR_TO_DATE(DATE_FORMAT(expected_delivery, '%Y-%m-%d'), '%Y-%d-%m') AS fixed_date,
DATEDIFF(STR_TO_DATE(DATE_FORMAT(expected_delivery, '%Y-%m-%d'), '%Y-%d-%m'), ship_date) AS VALID_lead_days
FROM stg_shipments
WHERE DATEDIFF(expected_delivery, ship_date) > 6
AND EXTRACT(MONTH FROM ship_date) = EXTRACT(DAY FROM expected_delivery)
ORDER BY lead_days DESC
;

START TRANSACTION
;

UPDATE stg_shipments
SET expected_delivery = STR_TO_DATE(DATE_FORMAT(expected_delivery, '%Y-%m-%d'), '%Y-%d-%m')
WHERE DATEDIFF(expected_delivery, ship_date) > 6
AND EXTRACT(MONTH FROM ship_date) = EXTRACT(DAY FROM expected_delivery)
;

SELECT ship_date, expected_delivery, actual_delivery, lead_days,
STR_TO_DATE(DATE_FORMAT(ship_date, '%Y-%m-%d'), '%Y-%d-%m') AS fixed_Date,
DATEDIFF(expected_delivery, STR_TO_DATE(DATE_FORMAT(ship_date, '%Y-%m-%d'), '%Y-%d-%m')) AS VALID_lead_days
FROM stg_shipments
WHERE DATEDIFF(expected_delivery, ship_date) > 6
AND EXTRACT(MONTH FROM expected_delivery) = EXTRACT(DAY FROM ship_date)
; -- These are the cases where the expected delivery is correct and the swapped days and months are in shipdate based on patterns and comparing to actual delivery.

START TRANSACTION
;

UPDATE stg_shipments
SET ship_date = STR_TO_DATE(DATE_FORMAT(ship_date, '%Y-%m-%d'), '%Y-%d-%m')
WHERE DATEDIFF(expected_delivery, ship_date) > 6
AND EXTRACT(MONTH FROM expected_delivery) = EXTRACT(DAY FROM ship_date)
;

SELECT ship_date, expected_delivery, lead_days,
STR_TO_DATE(DATE_FORMAT(expected_delivery, '%Y-%m-%d'), '%Y-%d-%m') AS fixed_date,
DATEDIFF(STR_TO_DATE(DATE_FORMAT(expected_delivery, '%Y-%m-%d'), '%Y-%d-%m'), ship_date) AS VALID_lead_days
FROM stg_shipments
WHERE DATEDIFF(expected_delivery, ship_date) > 6
ORDER BY VALID_lead_days DESC
; -- These are the cases where the ship date is correct and the swapped days and months are in the expected delivery date based on patterns and comparing to actual delivery.

START TRANSACTION
;

UPDATE stg_shipments
SET expected_delivery = STR_TO_DATE(DATE_FORMAT(expected_delivery, '%Y-%m-%d'), '%Y-%d-%m')
WHERE DATEDIFF(expected_delivery, ship_date) > 6
;

-- Recalculating the lead day to check whether there are still discrepancy between ship_date and expected_delivery.

SELECT ship_date, expected_delivery,
DATEDIFF(expected_delivery,ship_date) AS VALID_lead_days
FROM stg_shipments
ORDER BY VALID_lead_days DESC
; -- There are no longer large lead days.

ALTER TABLE stg_shipments
DROP COLUMN lead_days,
DROP COLUMN delay_days
;

ALTER TABLE stg_shipments
ADD COLUMN lead_days INT,
ADD COLUMN delay_days INT 
;

START TRANSACTION
;

UPDATE stg_shipments
SET lead_days = DATEDIFF(expected_delivery, ship_date),
delay_days = DATEDIFF(actual_delivery, expected_delivery)
;

SELECT ship_date, expected_delivery, actual_delivery, lead_days, delay_days
FROM stg_shipments
;

-- CHECING THE DELAY DAYS COLUMN

SELECT MAX(delay_days) as max_delay, MIN(delay_days)
FROM stg_shipments
;

SELECT ship_date, expected_delivery, actual_delivery, delay_days
FROM stg_shipments
ORDER BY delay_days DESC
; -- The nature of order by can be either ASC or DESC to spot the anomalies and create an acceptable filter range of -2 and 7.

SELECT COUNT(*)
FROM stg_shipments
WHERE delay_days NOT BETWEEN -2 AND 7
; -- There are 56 shipments with invalid number of delay days.

SELECT ship_date, expected_delivery, actual_delivery, delay_days, delay_reason,
STR_TO_DATE(DATE_FORMAT(actual_delivery, '%Y-%m-%d'), '%Y-%d-%m') AS fixed_date,
DATEDIFF(STR_TO_DATE(DATE_FORMAT(actual_delivery, '%Y-%m-%d'), '%Y-%d-%m'), expected_delivery) AS VALID_delay_days
FROM stg_shipments
WHERE delay_days NOT BETWEEN -2 AND 7
ORDER BY delay_days DESC
; -- The actual_delivery dates with swapped days and months are fixed based on patterns and comparison to ship date and expected delivery.

START TRANSACTION
;

UPDATE stg_shipments
SET actual_delivery = STR_TO_DATE(DATE_FORMAT(actual_delivery, '%Y-%m-%d'), '%Y-%d-%m')
WHERE delay_days NOT BETWEEN -2 AND 7
;

SELECT expected_delivery, actual_delivery,
DATEDIFF(actual_delivery, expected_delivery) AS VALID_delay
FROM stg_shipments
WHERE DATEDIFF(actual_delivery, expected_delivery) NOT BETWEEN -2 AND 7
; -- There are no longer swapped days and months on the actual delivery date

ALTER TABLE stg_shipments
DROP COLUMN delay_days
;

ALTER TABLE stg_shipments
ADD COLUMN delay_days INT 
;

START TRANSACTION
;

UPDATE stg_shipments
SET delay_days = DATEDIFF(actual_delivery, expected_delivery)
;

SELECT delay_days
FROM stg_shipments
;

SELECT actual_delivery, is_actual_missing,
CASE
	WHEN actual_delivery IS NULL THEN 'Yes'
    ELSE 'No'
END AS is_actual_missing
FROM stg_shipments
;

START TRANSACTION
;

UPDATE stg_shipments
SET is_actual_missing = 
CASE
	WHEN actual_delivery IS NULL THEN 'Yes'
    ELSE 'No'
END ;

SELECT actual_delivery, is_actual_missing
FROM stg_shipments
;

-- FIXING THE DELAY REASON

SELECT COUNT(*)
FROM stg_shipments
WHERE delay_reason = ''
; -- There are 7317 missing reasons of delay. 

SELECT actual_delivery, status, delay_reason, delay_days
FROM stg_shipments
WHERE delay_days IS NULL 
; -- The null values under delay_days are due to missing actual delivery dates.

SELECT actual_delivery, status, delay_days, delay_reason,
CASE
	WHEN TRIM(LOWER(delay_reason)) = 'none' THEN 'No Delay'
	WHEN status = 'Delivered' AND delay_days <= 0 THEN 'No Delay'
    WHEN status = 'In Transit' THEN NULL
    WHEN TRIM(LOWER(delay_reason)) = 'Local Traffic/Congestion' THEN 'Local Traffic'
    ELSE TRIM(delay_reason)
END AS clean_reason
FROM stg_shipments
;

START TRANSACTION
;

UPDATE stg_shipments
SET delay_reason = 
CASE
	WHEN TRIM(LOWER(delay_reason)) = 'none' THEN 'No Delay'
	WHEN status = 'Delivered' AND delay_days <= 0 THEN 'No Delay'
    WHEN status = 'In Transit' THEN 'Pending'
    WHEN TRIM(LOWER(delay_reason)) = 'Local Traffic/Congestion' THEN 'Local Traffic'
    WHEN TRIM(LOWER(delay_reason)) = '' THEN NULL
    ELSE TRIM(delay_reason)
END;

SELECT actual_delivery, status, delay_days,delay_reason
FROM stg_shipments
WHERE delay_reason = '' OR delay_reason IS NULL
; -- The delay_reason is now cleaned and standardized. There are 73 shipments with no actual delivery date but delivered on status.

START TRANSACTION
;

UPDATE stg_shipments
SET delay_reason = COALESCE(delay_reason, 'Unknown')
WHERE delay_reason = '' OR delay_reason IS NULL
; -- 'Unknown' is labeled for shipments with no actual delivery and no delay reason but the status is delivered.

ALTER TABLE stg_shipments
MODIFY COLUMN delay_reason TEXT
;

SELECT DISTINCT delay_reason
FROM stg_shipments
;

-- STANDARDIZING NUMERICAL COLUMNS

-- Distance Miles

SELECT destination_city, MAX(TRIM(distance_miles)) AS mx_distance, MIN(TRIM(distance_miles)) AS mn_distance
FROM stg_shipments
GROUP BY destination_city
; -- There are distances that contains units and unnesscesary characters.

SELECT COUNT(TRIM(distance_miles))
FROM stg_shipments
WHERE distance_miles = ''
; -- There are 312 missing values.

SELECT COUNT(TRIM(distance_miles))
FROM stg_shipments
WHERE distance_miles < 0
; -- There are 232 invalid distances (negative values).

-- Removing the uneccessary characters

SELECT distance_miles, REPLACE(TRIM(distance_miles),',', '')
FROM stg_shipments
;

SELECT TRIM(TRAILING ' mi' FROM TRIM(TRAILING ' mile' FROM TRIM(TRAILING ' miles' FROM distance_miles)))
FROM stg_shipments
;

START TRANSACTION
;

UPDATE stg_shipments
SET distance_miles = REPLACE(TRIM(distance_miles),',', ''),
    distance_miles = TRIM(TRAILING ' mi' FROM TRIM(TRAILING ' mile' FROM TRIM(TRAILING ' miles' FROM distance_miles))),
    distance_miles = TRIM(distance_miles)
;

SELECT COUNT(distance_miles)
FROM stg_shipments
WHERE distance_miles LIKE '%mi'
OR distance_miles LIKE '%mile'
OR distance_miles LIKE '%miles'
OR distance_miles LIKE '%,%'
; -- The distance_miles column is now cleaned and standardized.

-- CONDUCTING IQR METHOD TO FLAG THE OUTLIERS
-- Creating table for easier comparison, flagging, and imputing.

START TRANSACTION
;

SELECT distance_miles,
CASE 
	WHEN distance_miles = '' THEN NULL 
	ELSE TRIM(distance_miles)
END AS clean
FROM stg_shipments
;

UPDATE stg_shipments
SET distance_miles = 
CASE 
	WHEN distance_miles = '' THEN NULL 
	ELSE TRIM(distance_miles)
END;

ALTER TABLE stg_shipments
MODIFY COLUMN distance_miles INT 
;

DROP TABLE IF EXISTS destination_bounds
;

CREATE TABLE destination_bounds AS
WITH rank_cte AS
(
SELECT destination_city, distance_miles,
ROW_NUMBER() OVER (PARTITION BY destination_city ORDER BY distance_miles) AS row_num,
COUNT(*) OVER (PARTITION BY destination_city) AS dist_cnt
FROM stg_shipments
WHERE distance_miles > 0 
AND distance_miles IS NOT NULL
),
bounds_cte AS 
(
SELECT destination_city,
MIN(CASE WHEN row_num >= dist_cnt * 0.25 THEN distance_miles END) AS q1,
MIN(CASE WHEN row_num >= dist_cnt * 0.50 THEN distance_miles END) AS median_distance,
MIN(CASE WHEN row_num >= dist_cnt * 0.75 THEN distance_miles END) AS q3
FROM rank_cte
GROUP BY destination_city
)

SELECT destination_city, q1, median_distance, q3,
q1 - 3 * (q3 - q1) AS lower_bound,
q3 + 3 * (q3 - q1) AS upper_bound
FROM bounds_cte
; -- I use 3 as multiplier to catch extreme outliers distances on each destination city.

-- Flagging Outliers

SELECT sh.destination_city, sh.distance_miles,
CASE 
	WHEN sh.distance_miles < db.lower_bound THEN 'Yes'
    WHEN sh.distance_miles > db.upper_bound THEN 'Yes'
    ELSE 'No'
END AS is_distance_outlier
FROM destination_bounds AS db
JOIN stg_shipments AS sh 
	ON db.destination_city = sh.destination_city
;

ALTER TABLE stg_shipments
ADD COLUMN is_dist_outlier TEXT AFTER distance_miles
;

START TRANSACTION
;

UPDATE stg_shipments AS sh
JOIN destination_bounds AS db 
	ON sh.destination_city = db.destination_city
SET is_dist_outlier = 
CASE 
	WHEN sh.distance_miles < db.lower_bound THEN 'Yes'
    WHEN sh.distance_miles > db.upper_bound THEN 'Yes'
    ELSE 'No'
END 
WHERE sh.distance_miles IS NOT NULL 
;

SELECT distance_miles, is_dist_outlier
FROM stg_shipments
WHERE is_dist_outlier = 'Yes'
; -- There are 232 distances that are outliers.

-- IMPUTING THE NEGATIVE VALUES AND BLANKS TURNED INTO NULL
-- Median distance per destination city is used to impute the null values as it it much closer to the true distance between hub and destination city.

ALTER TABLE stg_shipments
ADD COLUMN cln_distance_miles INT AFTER is_dist_outlier
;

START TRANSACTION
;

UPDATE stg_shipments
SET cln_distance_miles = distance_miles
;

SELECT cln_distance_miles, distance_miles
FROM stg_shipments
;

-- Setting the negative values into NULL to be imputed by each city's median distance

SELECT cln_distance_miles,
CASE
	WHEN cln_distance_miles <= 0 THEN NULL
    ELSE cln_distance_miles
END AS cln_distance_miles
FROM stg_shipments
;

START TRANSACTION
;

UPDATE stg_shipments
SET cln_distance_miles =
CASE
	WHEN cln_distance_miles <= 0 THEN NULL
    ELSE cln_distance_miles
END;

SELECT sh.destination_city, sh.cln_distance_miles, db.destination_city, db.median_distance
FROM destination_bounds AS db
JOIN stg_shipments AS sh 
	ON db.destination_city = sh.destination_city
WHERE sh.cln_distance_miles IS NULL 
;

START TRANSACTION
;

UPDATE stg_shipments AS sh
JOIN destination_bounds AS db 
	ON sh.destination_city = db.destination_city
SET sh.cln_distance_miles = db.median_distance
WHERE sh.cln_distance_miles IS NULL
;

SELECT cln_distance_miles
FROM stg_shipments
WHERE cln_distance_miles IS NULL
; -- There are no longer null values on distance_miles column.


-- FREIGHT COST

SELECT MAX(TRIM(freight_cost)) AS mx_cost, MIN(TRIM(freight_cost)) AS mn_cost
FROM stg_shipments
; -- There are freight cost that contains units and unnesscesary characters.

SELECT COUNT(TRIM(freight_cost))
FROM stg_shipments
WHERE freight_cost = ''
; -- There are no missing freight cost for each shipment.

SELECT COUNT(TRIM(freight_cost))
FROM stg_shipments
WHERE freight_cost <= 0
; -- There are 324 shipments with negative values on the freight cost column.

SELECT freight_cost, REPLACE(REPLACE(REPLACE(TRIM(freight_cost),'USD ',''),'$',''),',', '')
FROM stg_shipments
;

START TRANSACTION
;

UPDATE stg_shipments
SET freight_cost = REPLACE(REPLACE(REPLACE(TRIM(freight_cost),'USD ',''),'$',''),',', ''),
	freight_cost = TRIM(freight_cost)
;

ALTER TABLE stg_shipments
MODIFY COLUMN freight_cost DECIMAL(10, 2)
;

SELECT freight_cost
FROM stg_shipments
;

-- CONDUCTING IQR METHOD THROUGH COST PER MILE TO FLAG OUTLIERS

ALTER TABLE stg_shipments
ADD COLUMN cost_per_mile DECIMAL(10,3) AFTER freight_cost
;

SELECT freight_cost, cln_distance_miles, 
ROUND((freight_cost / NULLIF(cln_distance_miles, 0)), 3) AS cost_per_mile
FROM stg_shipments
WHERE freight_cost > 0
;

START TRANSACTION
;

UPDATE stg_shipments
SET cost_per_mile = ROUND((freight_cost / NULLIF(cln_distance_miles, 0)), 3)
WHERE freight_cost > 0
;

SELECT freight_cost, cln_distance_miles, cost_per_mile
FROM stg_shipments
WHERE freight_cost > 0
;

-- Creating IQR TABLE for reference and companrison

DROP TABLE IF EXISTS cost_mile_bounds 
;

CREATE TABLE cost_mile_bounds AS
WITH rank_cte AS
(
SELECT shipment_type, cost_per_mile,
ROW_NUMBER() OVER (PARTITION BY shipment_type ORDER BY cost_per_mile) AS row_num,
COUNT(*) OVER (PARTITION BY shipment_type) AS type_cnt
FROM stg_shipments
WHERE cost_per_mile > 0
AND cost_per_mile IS NOT NULL
),
bounds_cte AS 
(
SELECT shipment_type,
MIN(CASE WHEN row_num >= type_cnt * 0.25 THEN cost_per_mile END) AS q1,
MIN(CASE WHEN row_num >= type_cnt * 0.75 THEN cost_per_mile END) AS q3
FROM rank_cte
GROUP BY shipment_type
)

SELECT shipment_type, q1, q3,
q1 - 3 * (q3 - q1) AS lower_bound,
q3 + 3 * (q3 - q1) AS upper_bound
FROM bounds_cte
;

SELECT *
FROM cost_mile_bounds
;

-- Flagging outliers

SELECT sh.shipment_type, sh.cost_per_mile,
CASE 
	WHEN sh.cost_per_mile < cm.lower_bound THEN 'Yes'
    WHEN sh.cost_per_mile > cm.upper_bound THEN 'Yes'
    ELSE 'No'
END AS is_distance_outlier
FROM stg_shipments AS sh
JOIN cost_mile_bounds AS cm
	ON sh.shipment_type = cm.shipment_type
WHERE sh.cost_per_mile IS NOT NULL 
;

ALTER TABLE stg_shipments
ADD COLUMN cost_mile_outlier TEXT AFTER cost_per_mile
;

START TRANSACTION
;

UPDATE stg_shipments AS sh
JOIN cost_mile_bounds AS cm
	ON sh.shipment_type = cm.shipment_type
SET cost_mile_outlier = 
CASE 
	WHEN sh.cost_per_mile < cm.lower_bound THEN 'Yes'
    WHEN sh.cost_per_mile > cm.upper_bound THEN 'Yes'
    ELSE 'No'
END 
WHERE sh.cost_per_mile IS NOT NULL 
;

SELECT COUNT(*)
FROM stg_shipments
WHERE cost_mile_outlier = 'Yes' 
AND shipment_type = 'Parcel'
; -- There are 0 outliers in cost per mile for Parcels.

SELECT COUNT(*)
FROM stg_shipments
WHERE cost_mile_outlier = 'Yes' 
AND shipment_type = 'Freight'
; -- There are 0 outliers in cost per mile for Freight.

SELECT COUNT(*)
FROM stg_shipments
WHERE cost_mile_outlier = 'No' 
; -- There are 12676 shipments with valid cost per mile. 

-- Setting the freight cost negative values into null because it gives invalid inputs.

SELECT freight_cost,
CASE 
	WHEN freight_cost < 0 THEN NULL
    ELSE TRIM(freight_cost)
END AS cln_freight_cost
FROM stg_shipments
WHERE freight_cost < 0
;

ALTER TABLE stg_shipments
ADD COLUMN cln_freight_cost DECIMAL(10.2) AFTER freight_cost
;

START TRANSACTION
;

UPDATE stg_shipments
SET cln_freight_cost = 
	CASE 
	WHEN freight_cost < 0 THEN NULL
    ELSE TRIM(freight_cost)
END;

SELECT cln_freight_cost
FROM stg_shipments
WHERE cln_freight_cost < 0
;


-- WEIGHT IN LBS COLUMN

SELECT shipment_type, MAX(weight_lbs) AS mx_weight, MIN(weight_lbs) AS min_weight
FROM stg_shipments
GROUP BY shipment_type
; 

SELECT COUNT(TRIM(weight_lbs))
FROM stg_shipments
WHERE weight_lbs = ''
; -- There are 423 blanks on the weight_lbs column.

SELECT COUNT(TRIM(weight_lbs))
FROM stg_shipments
WHERE weight_lbs < 0
; -- There are 634 invalid weights (negative values).

-- About 1057(8%) rows of weight data, blanks and invalid values combined will be converted into NULL that would affect the analysis. 
-- To reduce this, the invalid values will be reevaluated through the max and min range per shipment to recover acceptable values.

SELECT TRIM(weight_lbs)
FROM stg_shipments
; --

SELECT weight_lbs, REPLACE(TRIM(weight_lbs),',', '') AS clean_weight
FROM stg_shipments
;

SELECT TRIM(TRAILING ' lbs' FROM TRIM(TRAILING ' lb' FROM TRIM(TRAILING ' LBS' FROM weight_lbs)))
FROM stg_shipments
;

START TRANSACTION
;

UPDATE stg_shipments
SET weight_lbs = REPLACE(TRIM(weight_lbs),',', ''),
	weight_lbs = TRIM(TRAILING ' lbs' FROM TRIM(TRAILING ' lb' FROM TRIM(TRAILING ' LBS' FROM weight_lbs))),
    weight_lbs = TRIM(weight_lbs)
;

-- Converting blanks into NULL values

UPDATE stg_shipments
SET weight_lbs = NULL 
WHERE weight_lbs = ''
;

ALTER TABLE stg_shipments
MODIFY COLUMN weight_lbs DECIMAL(10,1)
;

SELECT weight_lbs
FROM stg_shipments
WHERE weight_lbs < 0
;

-- CREATING TABLE FOR IQR METHOD TO FLAG EXTREME OUTLIERS
-- The goal is to discover the negative values that can be recovered using the MAX and MIN per shipment type as range for accepting the values.
-- IQR Method will be used to find the outliers and exclude them from the recovery plan.

DROP TABLE IF EXISTS weight_bounds
;

CREATE TABLE weight_bounds AS
WITH rank_cte AS
(
SELECT shipment_type, weight_lbs,
ROW_NUMBER() OVER (PARTITION BY shipment_type ORDER BY weight_lbs) AS row_num,
COUNT(*) OVER (PARTITION BY shipment_type) AS type_cnt
FROM stg_shipments
WHERE weight_lbs IS NOT NULL
AND weight_lbs > 0
),
bounds_cte AS 
(
SELECT shipment_type,
MIN(CASE WHEN row_num >= type_cnt * 0.25 THEN weight_lbs END) AS q1,
MIN(CASE WHEN row_num >= type_cnt * 0.75 THEN weight_lbs END) AS q3
FROM rank_cte
GROUP BY shipment_type
)

SELECT shipment_type, q1, q3,
q1 - 3 * (q3 - q1) AS lower_bound,
q3 + 3 * (q3 - q1) AS upper_bound
FROM bounds_cte
;

SELECT *
FROM weight_bounds
;

-- Flagging the outliers

SELECT sh.shipment_type, sh.weight_lbs,
CASE 
	WHEN sh.weight_lbs < wb.lower_bound THEN 'Yes'
    WHEN sh.weight_lbs > wb.upper_bound THEN 'Yes'
    ELSE 'No'
END AS is_weight_outlier
FROM stg_shipments AS sh
JOIN weight_bounds AS wb
	ON sh.shipment_type = wb.shipment_type
WHERE sh.weight_lbs IS NOT NULL 
;

ALTER TABLE stg_shipments
ADD COLUMN is_weight_outlier TEXT AFTER weight_lbs
;

UPDATE stg_shipments AS sh
JOIN weight_bounds AS wb 
	ON sh.shipment_type = wb.shipment_type
SET is_weight_outlier = 
CASE 
	WHEN sh.weight_lbs < wb.lower_bound THEN 'Yes'
    WHEN sh.weight_lbs > wb.upper_bound THEN 'Yes'
    ELSE 'No'
END
WHERE sh.weight_lbs IS NOT NULL 
; -- The IQR method didn't catch any outliers at 3 multiplier which indicates that the weight data might be evenly spread and not a bell-shaped curve.	

-- RECOVERING WEIGHT DATA
DROP TABLE IF EXISTS weight_range
;

CREATE TABLE weight_range
SELECT shipment_type, MIN(weight_lbs) AS min_weight, MAX(weight_lbs) AS max_weight
FROM stg_shipments
WHERE weight_lbs > 0
GROUP BY shipment_type
;

WITH recover_cte AS
(
SELECT sh.shipment_type, sh.weight_lbs, ABS(sh.weight_lbs) AS abs_weight,
wr.min_weight, wr.max_weight,
CASE
	WHEN ABS(sh.weight_lbs) BETWEEN wr.min_weight AND wr.max_weight THEN 'can be converted'
    ELSE 'not possible'
END AS recovered_weight
FROM stg_shipments AS sh
JOIN weight_range AS wr
	ON sh.shipment_type = wr.shipment_type
WHERE sh.weight_lbs < 0 
)

SELECT COUNT(*)
FROM recover_cte
WHERE recovered_weight = 'can be converted'
; -- There are 634 weight data rows that can be recovered.

ALTER TABLE stg_shipments
ADD COLUMN cln_weight_lbs DECIMAL(10, 1) AFTER is_weight_outlier
;

START TRANSACTION
;

UPDATE stg_shipments
SET cln_weight_lbs = weight_lbs
;

SELECT weight_lbs, cln_weight_lbs
FROM stg_shipments
;

START TRANSACTION
;

UPDATE stg_shipments AS sh
JOIN weight_range AS wr 
	ON sh.shipment_type = wr.shipment_type
SET sh.cln_weight_lbs = ABS(cln_weight_lbs) 
WHERE sh.cln_weight_lbs < 0 
AND ABS(sh.cln_weight_lbs) BETWEEN wr.min_weight AND wr.max_weight
;

SELECT *
FROM stg_shipments
WHERE cln_weight_lbs < 0
; -- There are no longer invalid values since all the negative values before where within the acceptable range per shipment type. 


-- REMOVING DUPLICATES 

WITH duplicates_cte AS
(
SELECT *,
ROW_NUMBER() OVER(PARTITION BY shipment_id, carrier_name, shipment_type,
	origin_hub, destination_city, cln_distance_miles, ship_date, expected_delivery, 
    actual_delivery, status, cln_freight_cost, cln_weight_lbs, delay_reason ORDER BY shipment_id) AS row_num
FROM stg_shipments
)

SELECT *
FROM duplicates_cte
WHERE row_num > 1
;

CREATE TABLE `CLEAN_shipments` (
  `shipment_id` varchar(100) DEFAULT NULL,
  `carrier_name` text,
  `shipment_type` text,
  `origin_hub` text,
  `destination_city` text,
  `distance_miles` int DEFAULT NULL,
  `is_dist_outlier` text,
  `cln_distance_miles` int DEFAULT NULL,
  `ship_date` date DEFAULT NULL,
  `expected_delivery` date DEFAULT NULL,
  `actual_delivery` date DEFAULT NULL,
  `is_actual_missing` text,
  `status` text,
  `freight_cost` decimal(10,2) DEFAULT NULL,
  `cln_freight_cost` decimal(10,0) DEFAULT NULL,
  `cost_per_mile` decimal(10,3) DEFAULT NULL,
  `cost_mile_outlier` text,
  `weight_lbs` decimal(10,1) DEFAULT NULL,
  `is_weight_outlier` text,
  `cln_weight_lbs` decimal(10,1) DEFAULT NULL,
  `delay_reason` text,
  `lead_days` int DEFAULT NULL,
  `delay_days` int DEFAULT NULL,
  `row_num`int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


INSERT INTO clean_shipments
SELECT *,
ROW_NUMBER() OVER(PARTITION BY shipment_id, carrier_name, shipment_type,
	origin_hub, destination_city, distance_miles, cln_distance_miles, ship_date, expected_delivery, 
    actual_delivery, status,  cln_freight_cost, cln_weight_lbs, delay_reason ORDER BY shipment_id) AS row_num
FROM stg_shipments
;

SELECT *
FROM clean_shipments
;

DELETE
FROM clean_shipments
WHERE row_num > 1
;

SELECT COUNT(*)
FROM clean_shipments
; -- There are 12840 rows left after removing the duplicates.

ALTER TABLE clean_shipments
DROP COLUMN row_num
;

SELECT COUNT(*) AS total_rows,
       COUNT(DISTINCT shipment_id) AS unique_ids,
       SUM(shipment_id IS NULL OR TRIM(shipment_id) = '') AS blank_ids
FROM clean_shipments
;

SELECT COUNT(*) AS needs_cleanup
FROM clean_shipments
WHERE shipment_id <> UPPER(TRIM(shipment_id))
;

ALTER TABLE clean_shipments
MODIFY shipment_id VARCHAR(20) NOT NULL,
ADD PRIMARY KEY (shipment_id)
;

-- CLASSIFYING THE NUMBER OF DELAYS INTO EARLY, ON TIME, AND LATE
-- Early - delivered shipments with negative number of delays.
-- On Time - delivered shipments with 0 number of delays
-- Late - delivered shipments with 1-7 number of delays

SELECT delay_days, COUNT(*)
FROM clean_shipments
GROUP BY delay_days
;

-- THE DELAY DAYS SHOULB BE APPLICABLE ONLY TO THOSE WHOSE STATUS IS DELIVERED
SELECT status, delay_days, delay_reason
FROM clean_shipments
WHERE status = 'Returned'
;

START TRANSACTION
;

UPDATE clean_shipments
SET delay_days = NULL 
WHERE status = 'Returned'
;

SELECT status, delay_days
FROM clean_shipments
WHERE delay_days > 0
;

ALTER TABLE clean_shipments
ADD COLUMN delivery_timing VARCHAR(20)
;

SELECT status, delay_days, delay_reason,
CASE
	WHEN status != 'Delivered' OR delay_days IS NULL THEN 'Unknown'
    WHEN delay_days < 0 THEN 'Early'
    WHEN delay_days = 0 THEN 'On Time'
    ELSE 'Late'
END AS delivery_timing
FROM clean_shipments
; -- The shipments labeled 'Unknown' on delay timing are shipments whose status are Returned, Lost, In Transit, and Missing with no number of delays.

START TRANSACTION 
;

UPDATE clean_shipments
SET delivery_timing = 
CASE
	WHEN status != 'Delivered' OR delay_days IS NULL THEN 'Unknown'
    WHEN delay_days < 0 THEN 'Early'
    WHEN delay_days = 0 THEN 'On Time'
    ELSE 'Late'
END;

/* NOTE: The shipments with Returned status and has actual delivery is not counted as Late because the shipment is not completely delivered 
and the actual delivery is the time the shipment came back to the hub. Only the shipments with Delivered status and actual delivery are labeled
based on their number of delays.
*/

-- SEVERITY OF LATE DELIVERIES
-- Minor - 1-2 days of delivery delay
-- Moderate - 3-4 days delivery delay
-- Severe - 5-7 days delivery delay

ALTER TABLE clean_shipments
ADD COLUMN late_severity VARCHAR(30)
;

SELECT status, delay_reason, delay_days, delivery_timing,
CASE 
	WHEN status != 'Delivered' OR delay_days <= 0 OR delay_days IS NULL THEN NULL
    WHEN delay_days BETWEEN 1 AND 2 THEN 'Minor'
    WHEN delay_days BETWEEN 3 AND 4 THEN 'Moderate'
    ELSE 'Severe'
END AS late_severity
FROM clean_shipments
;

START TRANSACTION
;

UPDATE clean_shipments
SET late_severity = 
CASE 
	WHEN status != 'Delivered' OR delay_days <= 0 OR delay_days IS NULL THEN 'None'
    WHEN delay_days BETWEEN 1 AND 2 THEN 'Minor'
    WHEN delay_days BETWEEN 3 AND 4 THEN 'Moderate'
    ELSE 'Severe'
END;

SELECT *
FROM clean_shipments
































