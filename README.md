# Memphis Hub Late Delivery Analysis

<img width="1013" height="862" alt="image" src="https://github.com/user-attachments/assets/5ece2094-332c-4cf4-8c2c-c6aadf1c411f" />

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

## Key Insights and Visualization

<img width="727" height="433" alt="image" src="https://github.com/user-attachments/assets/f90b8a4c-529f-486c-bde8-d12878d95ecb" />

#### The late delivery rate remained under or at 20% from January to March then broke the baseline by April. It rose steeply in the fourth quarter, from 29% in September to 46% in December due to concentrated holidays such as Halloween, Thanksgiving day, Christmas Season, and New Year's Eve.

<img width="750" height="435" alt="image" src="https://github.com/user-attachments/assets/de9bf256-f7b0-49f7-8c37-305900aaa7be" />

#### The chart shows Late Deliveries gets worse the farther the route is. The largest and darkest bubbles are on the West Coast and in the Southwest (Seattle, San Jose, San Diego, Los Angeles, and Phoenix) of United States where late rates run about 32-38% while shorter routes such as Chicago, Dallas, Houston, and Austin have lighter and small bubbles.

<img width="480" height="448" alt="image" src="https://github.com/user-attachments/assets/6d00fb48-791e-4baf-9d1d-acef3ec8b6a3" /> <img width="487" height="450" alt="image" src="https://github.com/user-attachments/assets/7cf220e4-4808-4b12-b6a3-6b2d7de16dcb" />

#### Both shipment types sits above the 20% target late rate but Freight runs later than Parcel with 35% late rate. Given the 10-point difference, Freight is the larger problem which is also true on carriers. Every carrier is above 20% but the three leading the late rates are Freight carriers with XPO (38%) and Schneider (36%) which are numbers nearly twice the target late rate then followed by J.B. Hunt (31%).

<img width="817" height="452" alt="image" src="https://github.com/user-attachments/assets/17df1300-486f-4640-aaf4-54aadaa75ce2" />

#### Every carrier of both shipment type missed the 20% target late rate. It was primarily driven by Linehaul delays (25%), hub congestion (20%), weather delay (20%) and driver shortage (15%) which account for about 80% of late deliveries. Three of the four are network-wide operational issues, with weather being the only factor outside the hub's control.

## Recommendations

- Put the freight carriers on performance plans. Set a late-rate limit for XPO, Schneider, and J.B. Hunt then review it monthly and shift lanes to better carriers if they miss it.
- Build a peak-season plan. Pre-book carrier capacity before September, add dock staffing and extended hours in Q4.
- To fix the line haul lanes, Add earlier cutoffs, consolidated linehaul, or backup carriers for the West Coast, Phoenix, and Philadelphia.
- Since weather is out of hub's control, use a seasonal contingency route, and warn customers early on affected lanes.
- Require a carrier on every shipment at entry to fix carrier tracking.

## Data Source

#### The dataset used in this project is **synthetic**. It does not come from a real company or a real Memphis hub.

#### Memphis Hub Shipments 2025 dataset. Anthropic. (2026). Claude (Dec 2026 version). https://claude.ai
