# Dataset & Data Dictionary

This folder contains the dataset documentation, sample file, and schema reference for the **Memphis Hub Shipment Delay Analysis** project.

## Files

| File | Description |
| :--- | :--- |
| `Raw_memphis_hub_shipments_2025.csv` | Raw and synthetic data of Memphis Hub Shipments |
| `Clean_memphis_hub_shipment.csv` | Cleaned output exported from MySQL |

## Data Overview
* **Source:** `Memphis Hub Shipments 2025 dataset. Anthropic. (2026). Claude (Dec 2026 version). https://claude.ai`
* **Raw Row Count:** `13,000`
* **Cleaned / Valid Delivered Row Count:** `12,840`
* **Granularity:** One row per shipment record
* **Coverage:** `Jan 2025 -Dec 2025`

## Raw Data Quality Issues
* Duplicate `shipment_id` records, swapped date components, text inconsistencies, and missing values.
* Blank or missing values from text and numeric columns.

## Clean Data Dictionary

| Column | Type | Description |
| :--- | :--- | :--- |
| `shipment_id` | Text | Unique identifier for each shipment |
| `carrier_name` | Text | Carrier handling the shipment (e.g., XPO, Schneider, J.B. Hunt, FedEx, UPS). |
| `shipment_type` | Text | Delivery category (`Freight` or `Parcel`). |
| `origin_hub` | Text | Originating hub (`Memphis Hub`). |
| `destination_city` | Text | Final destination city. |
| `distance_miles` | Int | Distance from Memphis to destination cities. |
| `is_dist_outlier` | Text | Flagging distance outlier. |
| `cln_distance_miles` | Int | Clean version of distance column. |
| `ship_date` | Date | Date the shipment departed the hub (`YYYY-MM-DD`). |
| `expected_delivery` | Date | expected delivery date (`YYYY-MM-DD`). |
| `actual_delivery` | Date | actual delivery date (`YYYY-MM-DD`). |
| `is_actual_missing` | Text | Flagging missing actual delivery date. |
| `status` | Text | Delivery status (e.g., `Delivered`, `Cancelled`, `In Transit` and etc). |
| `freight_cost` | Decimal | Cost of shipment. |
| `cln_freight_cost` | Decimal | Clean version of shipment cost. |
| `cost_mile_outlier` | Text | Flagging outliers of cost per mile. |
| `weight_lbs` | Decimal | Weight of shipments |
| `cln_weight_lbs` | Decimal | Clean version of weight column. |
| `is_weight_outlier` | Text | Flagging outliers of weight column. |
| `delay_reason` | Text | Primary reported cause of delay (e.g., Linehaul delay, Hub congestion, Weather, Driver shortage). |
| `lead_days` | Integer | No. of days between ship date and expected delivery date. |
| `delay_days` | Integer | No. of days between expected delivery date and actual delivery date. |
| `delivery_timing` | Text | Timing of delivery based of delay days (e.g., `Early`, `On Time`, `Late` ). |
| `late_severity` | Text | Magnitude of late deliveries (e.g., `Minor`, `Moderate`, `Severe` ). |
