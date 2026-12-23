# SQL Data Cleaning & Analysis

This folder contains the MySQL scripts used to audit, clean, and aggregate the raw shipment dataset before loading it into Power BI.

## Files & Execution Order

| File | Purpose |
| :--- | :--- |
| `01_creating_database.sql` | Create a database inside MySQL Workbench where data cleaning and analysis is done. |
| `02_data_cleaning.sql` | Standardizes date formats, handles missing values, flags anomalies, and creates the clean analysis table/view. |
| `03_analysis_queries.sql` | Create ane run queries intended for the analyzation of the cleaned data  |
| `04_kpi_queries.sql` | Calculates core metrics (`Late Rate`, `Total Late Deliveries`, `Avg. Late Days`, `Deliveries to fix` ) across carriers, shipment types, cities, and quarters. |

## Raw Data Overview
* **Source Table:** `[shipments_raw]`
* **Row Count (Raw):** `[13,000 rows]`
* **Row Count (Cleaned / Valid Delivered):** `[12,840 rows]`
* **Database:** MySQL

## Cleaning Steps & Decisions

### 1. Text Standardization
* Trimmed leading/trailing white spaces across `[carrier_name]` , `[origin_hub]` , `[destination_city]` , `[status]` , and `[delay_reason]` columns,
* Unified text casing, mapped the variants to canonical values and normalized blanks/NULLs to Unknown.

#### Here's a snippet of text standardization:

  <img width="1341" height="393" alt="image" src="https://github.com/user-attachments/assets/8cf72ede-2060-4309-b6c1-011e77eab251" />

### 2. Date Standardization
* Standardized `[ship_date]` , `[expected_delivery]` and `[actual_delivery]` formats to `YYYY-MM-DD`.
* Checked for swapped day/month components and impossible date sequences (e.g., expected delivery date earlier than ship date).

#### Here's a snippet of date standardization:

 <img width="1047" height="397" alt="image" src="https://github.com/user-attachments/assets/adc6d87f-8b84-4833-ac43-f2680b093fee" /> 

### 3. Numerical Value Standardization
* Removed unnecessary symbols and units for standard formatting across numeric fields.
* Audited negative values, zero-value edge cases, and extreme outliers (using IQR bounds or domain thresholds) before flagging or excluding records from KPI calculations.
* Created separate table for IQR bounds for better comparison and spot of outliers.

#### Here's a snippet of Numerical value standardization and example of an IQR Table:

<img width="910" height="340" alt="image" src="https://github.com/user-attachments/assets/78dc981d-5d49-4e58-860e-dee1f4179b41" />
<img width="782" height="335" alt="image" src="https://github.com/user-attachments/assets/4b3d4386-0a8f-48a8-92ed-51fb9761a580" />

### 4. Missing Values & Unknowns
* Audited `NULL` and blank entries across both text and numeric fields.
* Retained or labeled missing carriers as `Unknown` rather than dropping valid delivery records.
* Created separate table for IQR bounds of `[distance_miles]` column for better comparison of values and replace the invalid/negative values and blanks with median distance per city.

#### Here's a snippet of handling missing values and unknowns:

<img width="717" height="370" alt="image" src="https://github.com/user-attachments/assets/0ed45210-e929-4384-9f24-0431d13e1c83" />
<img width="723" height="362" alt="image" src="https://github.com/user-attachments/assets/1d8530ed-a625-4243-83f4-10beb0015eb2" />

### 5. Flagging Outliers
* Checked numeric columns such as `[distance_miles]` , `[freight_cost]` , and `[weight_lbs`  for negative values and extreme outliers using IQR Method.
* Created separate column to flagged outliers rather than overwriting raw source data.

#### Here's a snippet of flagging outliers:

<img width="946" height="357" alt="image" src="https://github.com/user-attachments/assets/b9c5c6f9-a30e-4307-8166-d7e45bfa0ee3" />

### 6. Duplicates & Validation
* Verified uniqueness on `[shipment_id]` and checked for duplicate rows.
* Created a clean output view/table (`[clean_shipments]`) so Power BI connects directly to validated records.

#### Here's a snippet of duplicated shipments:

<img width="880" height="368" alt="image" src="https://github.com/user-attachments/assets/0f9b5349-933e-4c59-8ed0-a1b6b4ca9975" />

