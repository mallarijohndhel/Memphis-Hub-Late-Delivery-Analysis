# Dataset & Data Dictionary

This folder contains the dataset documentation, sample file, and schema reference for the **Memphis Hub Shipment Delay Analysis** project.

## Files

| File | Description |
| :--- | :--- |
| `[Raw_memphis_hub_shipments_2025.csv]` | Raw and synthetic data of Memphis Hub Shipments |
| `[Clean_memphis_hub_shipment.csv]` | Cleaned output exported from MySQL |

## Data Overview
* **Source:** `[e.g., Kaggle / Synthetic / Internal Export — add link if public]`
* **Raw Row Count:** `[e.g., 50,000 rows]`
* **Cleaned / Valid Delivered Row Count:** `[e.g., 47,xxx rows]`
* **Granularity:** One row per shipment record
* **Coverage:** `[e.g., Jan 2024 – Dec 2024]`

## Data Dictionary

| Column | Type | Description |
| :--- | :--- | :--- |
| `shipment_id` | Text | Unique identifier for each shipment (audited for duplicates in SQL). |
| `carrier_name` | Text | Carrier handling the shipment (e.g., XPO, Schneider, J.B. Hunt, FedEx, UPS). |
| `shipment_type` | Text | Delivery category (`Freight` or `Parcel`). |
| `hub_origin` | Text | Originating hub (e.g., `Memphis Hub`). |
| `destination_city` | Text | Final destination city. |
| `status` | Text | Delivery status (e.g., `Delivered`, `Cancelled`, `In Transit`). |
| `ship_date` | Date | Date the shipment departed the hub (`YYYY-MM-DD`). |
| `delivery_date` | Date | Actual delivery date (`YYYY-MM-DD`). |
| `delay_days` | Integer | Raw delay duration in days. |
| `cln_delay_days` | Integer | Cleaned delay duration in days used in Power BI KPI calculations. |
| `delay_reason` | Text | Primary reported cause of delay (e.g., Linehaul delay, Hub congestion, Weather, Driver shortage). |

## Known Data Quality Notes
* Duplicate `shipment_id` records, swapped date components, text inconsistencies, and missing values are audited and documented in the [SQL Data Cleaning documentation](../sql/README.md).
* Blank or missing delay durations on delivered shipments are excluded from `[Delivered Valid]` and `[Avg Delay Days (Late)]` calculations.
