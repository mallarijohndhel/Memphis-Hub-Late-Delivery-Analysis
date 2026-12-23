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

### 1. Date Standardization
* Standardized `[ship_date]` , `[expected_delivery]` and `[actual_delivery]` formats to `YYYY-MM-DD`.
* Checked for swapped day/month components and impossible date sequences (e.g., expected delivery earlier than ship date).

### 2. Date Standardization
* Standardized `[ship_date]` and `[delivery_date]` formats to `YYYY-MM-DD`.
* Checked for swapped day/month components and impossible date sequences (e.g., delivery date earlier than ship date).

### 3. Missing Values & Unknowns
* Audited `NULL` and blank entries across `[carrier_name]`, `[shipment_type]`, and `[delay_reason]`.
* Retained or labeled missing carriers as `Unknown` rather than dropping valid delivery records *(update to match what you did)*.

### 4. Anomalies & Outliers
* Checked numeric columns (e.g., transit days, distances, or weights) for negative values and extreme outliers using `[IQR bounds / Z-score / domain thresholds]`.
* Documented any excluded or flagged records in the SQL comments rather than overwriting raw source data.

### 5. Duplicates & Validation
* Verified uniqueness on `[shipment_id]` and checked for duplicate rows.
* Created a clean output view/table (`[clean_shipments]`) so Power BI connects directly to validated records.

## Key Metrics Produced
* **Delivered Valid:** Count of completed, valid deliveries (excluding cancelled or corrupted records).
* **Late Count:** Count of delivered shipments that missed their scheduled delivery window.
* **Late Rate:** `Late Count / Delivered Valid`, benchmarked against the **20% target**.
