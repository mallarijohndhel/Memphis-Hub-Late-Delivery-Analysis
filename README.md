# Memphis Hub Late Delivery Analysis

<img width="1015" height="860" alt="image" src="https://github.com/user-attachments/assets/bfd7c5a3-5e19-44a2-8b3f-33c59a8fc999" />

# Project Summary
### This project analyzes delivery performance at a U.S. distribution hub in Memphis, using about 12,800 land shipments sent to 16 cities in 2025 through seven carriers, in parcel and freight service. The goal is to find out why late deliveries rose through the year and to turn the findings into actions that help the hub manager bring the late rate back under 20%. 

# Problem Statement
### The Memphis Delivery Hub is experiencing a 29.4% late deliveries of shipments across United States in 2025. This should be under 20%.

# Dataset Overview
### A synthetic dataset generated using Claude AI for this project, with about 13,000 raw records covering 2025 and designed to be messy with inconsistent names, mixed date and unit formats, negative and missing values, outliers, and duplicates.

# Methodology 
## Tools:
### MySQL Workbench
#### Data cleaning and analysis. Removed duplicates, standardized data format, handled missing values, data validation for data accuracy, and added columns intended for deeper analysis of the data.
### Microsoft Power BI 
#### Data visualization and storytelling. Ensured the inclusion of key performance indicators, utilized data visualization to enhance understanding, reviewed the coherence of the graphs to create a clear and smoothly flowing data narrative, and added slicers for further understanding through filtering.

## Key Analysis and Visualization

<img width="896" height="430" alt="image" src="https://github.com/user-attachments/assets/d4553946-1e98-48d8-8dc8-22208f0e64e2" />

<img width="897" height="431" alt="image" src="https://github.com/user-attachments/assets/cd38add5-579e-4ffe-9e9a-122d0cba2985" />

#### Freight shipments was above the 20% target in every month and rose from 23% in January to 50% in December while Parcel shipments started under target and broke 20% in June then climbed to 42% in December. Both types rose gradually from September to December so the late rate is driven by the fourth quarter and the busy season with Freight the larger problem.

<img width="892" height="467" alt="image" src="https://github.com/user-attachments/assets/e7320c00-a60a-457d-83d0-9e5ae5435a9a" />

#### Seattle (38%), San Jose (37%), and San Diego (35%) have the highest late rates and the rest 16 destinations are above the 20% target with Austin being the lowest best at 22%. The worst six are all long routes including Philadelphia while the shorter routes to Austin, Chicago, Houston, and Dallas sit at 22-26%. Late deliveries are therefore spread across the whole network but get worse as distance increases.

<img width="896" height="467" alt="image" src="https://github.com/user-attachments/assets/a19c8737-78f3-46c7-9a0e-149e7a589d39" />

#### Every carrier is above the 20% target including the best one, FedEx at 22%. The three freight carriers, XPO (38%), Schneider (36%), and J.B. Hunt (31%) have the highest late rates with XPO and Schneider running nearly twice the target.

<img width="897" height="468" alt="image" src="https://github.com/user-attachments/assets/fec48ddd-4a11-427e-80b6-704fb4391636" />

#### Linehaul delay (907), hub congestion (730), and weather (726), combined all together, caused about two-thirds of the 3,574 late shipments, and adding driver shortage (539) brings the four to 81%. Most of these causes are operational and weather is the only one outside the control.

## Insights

- The high late rate problem grew through the year. The Parcel shipments was under the target rate from January to May while Freight shipments was above target     every month. This mirrors the rising of late deliveries as the year goes through its end where biggest holidays are happening as Q4 holds the highest number of late shipments.
- It's a hub-wide problem and not just one cause. All 8 carrier groups and all 16 destination cities are above 20% late rate. Even the shortest route, Austin, missed the target. This is because of operational problems such line haul delays, hub congestion, weather delay, and driver shortage are the top reasons of late deliveries.
- Freight carriers such as XPO, Schneider, and J.B. Hunt are the three worst carriers and the unknown-carrier shipments showed a data capture gap.
- Long-haul routes are the worst with Seattle, San Jose, San Diego, Phoenix, and Los Angeles leading along with Philadelphia.
- The gap is 1.14K shipments. To reach 20%, the hub has to prevent about 32% of its current late deliveries.

## Recommendations

- Put the freight carriers on performance plans. Set a late-rate limit for XPO, Schneider, and J.B. Hunt then review it monthly and shift lanes to better carriers if they miss it.
- Build a peak-season plan. Pre-book carrier capacity before September, add dock staffing and extended hours in Q4.
- To fix the line haul lanes, Add earlier cutoffs, consolidated linehaul, or backup carriers for the West Coast, Phoenix, and Philadelphia.
- Since weather is out of hub's control, use a seasonal contingency route, and warn customers early on affected lanes.
- Require a carrier on every shipment at entry to fix carrier tracking.

## Data Source

#### The dataset used in this project is **synthetic**. It does not come from a real company or a real Memphis hub.

#### Memphis Hub Shipments 2025 dataset. Anthropic. (2026). Claude (Dec 2026 version). https://claude.ai
