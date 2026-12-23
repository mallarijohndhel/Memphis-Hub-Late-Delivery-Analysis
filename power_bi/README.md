# Power BI Dashboard & DAX Logic

This folder contains the interactive Power BI report and documented DAX measures used to monitor shipment delays, carrier performance against the **20% late-rate target**, and root-cause operational drivers.

## Files

| File | Purpose |
| :--- | :--- |
| `shipment_delays.pbix` | Full Power BI Desktop report (data model, visuals, slicers, and theme styling). |
| `dax_measures.dax` | Standalone reference of all DAX measures and conditional formatting logic so reviewers can inspect formulas without opening Power BI. |

## Data Model Overview
* **Primary Fact Table:** `[clean_shipments]` (imported from MySQL after cleaning and validation)
* **Dimension / Helper Tables:** `[Calendar Table and Destination Table]`
* **Core Granularity:** One row per valid shipment record

## Key DAX Measures

```dax
Late Rate = DIVIDE([Late Count], [Delivered Valid])
