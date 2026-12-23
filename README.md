# Memphis Hub Late Delivery Analysis

<img width="1013" height="862" alt="image" src="https://github.com/user-attachments/assets/5ece2094-332c-4cf4-8c2c-c6aadf1c411f" />

# Project Summary
### This project analyzes delivery performance at a U.S. distribution hub in Memphis, using about 12,800 land shipments sent to 16 cities in 2025 through seven carriers, in parcel and freight service. The goal is to find out why late deliveries rose through the year and to turn the findings into actions that help the hub manager bring the late rate back under 20%. 

# Problem Statement
### The Memphis Delivery Hub is experiencing a 29.4% late deliveries of shipments across United States in 2025. This should be under 20%.

# Dataset Overview
### A synthetic dataset generated using Claude AI for this project, with about 13,000 raw records covering 2025 and designed to be messy with inconsistent names, mixed date and unit formats, negative and missing values, outliers, and duplicates.

# Tools Used

* **MySQL Workbench** - Data Cleaning, validation, and analysis. Removed duplicated rows, standardize text and numeric columns, flag outliers, run metrics and analysis queires, and added new columns for better analysis.

* **Microsoft Power BI** - Data Visualization and storytelling. Ensured relevance of KPIs and correlation of charts for better flow of insights, created DAX measures for key metrics, utilized color grading and scale for better visualization of data magnitude, and added slicers for deeper analysis.


# Key Metric Definition

### Late delivery rate is defined as the percentage of delivered shipment that arrived later than their expected delivery date.

# Analysis and Visualization

<img width="727" height="433" alt="image" src="https://github.com/user-attachments/assets/f90b8a4c-529f-486c-bde8-d12878d95ecb" />

### The late delivery rate remained under or at 20% from January to March then broke the baseline by April. It rose steeply in the fourth quarter, from 29% in September to 46% in December due to concentrated holidays such as Halloween, Thanksgiving day, Christmas Season, and New Year's Eve. Peak volume of shipments overwhelmed the hub and departures causing the delays. 

<img width="750" height="435" alt="image" src="https://github.com/user-attachments/assets/de9bf256-f7b0-49f7-8c37-305900aaa7be" />

### The largest and darkest bubbles are on the West Coast and in the Southwest (Seattle, San Jose, San Diego, Los Angeles, and Phoenix) of United States where late rates run about 32-38% while shorter routes such as Chicago, Dallas, Houston, and Austin have lighter and small bubbles. The longer routes caused about 44% of the late deliveries which only implies that late rate gets worse the farther the route is.

<img width="982" height="453" alt="image" src="https://github.com/user-attachments/assets/c85ba57d-c63a-4c95-b653-4d3c1b4d9c23" />

### Both shipment types sits above the 20% target late rate but Freight runs later than Parcel with 35% late rate. Given the 10-point difference, Freight shipment is the larger problem which is also true on its carriers. Every carrier is above 20% but the three leading the late rates are Freight carriers with XPO (38%) and Schneider (36%) numbering nearly twice the target late rate then followed by J.B. Hunt (31%).

<img width="817" height="452" alt="image" src="https://github.com/user-attachments/assets/17df1300-486f-4640-aaf4-54aadaa75ce2" />

### Linehaul delays (25%), hub congestion (20%), weather delay (20%) and driver shortage (15%) are the primary drivers that account for about 80% of late deliveries. Three of the four are network-wide operational issues, with weather being the only factor outside the hub's control. This only means that the hub's own operations such as volume handling, scheduling, and capacity planning are part of the cause, not only the carriers and destinations.

# Overall Insight

### **The high late delivery rate of 29% is a hub-wide problem, not just one bad actor.** Late deliveries are not limited to a few carriers or cities because every factor missed the 20% target, so the hub needs broad process improvements, with the worst performers such as long West Coast routes and freight carriers addressed first.

# Recommendations

- The Carrier Relations Manager should put the worst carriers in improvements plans with a target late rate and monthly scorecards. If a carrier missed the target, grant a penalty and move the volume instead to the best performers. Also, add backup carriers for the long lanes.
  
- The Linehaul Planner should move the cutoffs earlier on the West Coast, Phoenix, and Philadelphia. Consolidate loads into scheduled departures. Also, prepare alternative routes for unexpected weather issues.

- The Dock and Sort Supervisor should stagger dock appointments, add sort shift schedules on peak days, and conduct accuracy check before loading.

- The Operations Planner should build a peak-season plan for the Q4 of every year. Forecast volume from August, create a schedule labor and overtime, and pre-book carrier capacity as early.

- The Maintenance Coordinator should require freight carriers to show preventive maintenance, and do trailer and tire inspection at the gate.

- The Customer Service Lead must send delay notices for weather and peak season, and verify parcel delivery addresses and contact details at booking.

  
# Data Source

### The dataset used in this project is **synthetic**. It does not come from a real company or a real Memphis hub.

### Memphis Hub Shipments 2025 dataset. Anthropic. (2026). Claude (Dec 2026 version). https://claude.ai
