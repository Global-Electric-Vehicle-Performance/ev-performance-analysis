# ev-perfor# EV Analytics & Fleet Transition Data Pipeline

A comprehensive data engineering and analytics project built to evaluate and demonstrate the economic, operational, and environmental benefits of transitioning from traditional fuel vehicles to Electric Vehicles (EVs). 

This project utilizes a robust **Star Schema** relational database architecture in MySQL, advanced SQL transformations (CTEs, Joins, Window Functions, Stored Procedures), and analytics views to drive data-backed decision-making for corporate fleets and individual buyers.



##  Database Architecture (Star Schema)
The database `ev_analytics_db` is structured following best practices in Data Warehousing, separating transactional operations into a central Fact table and descriptive Dimension tables:
- **`Fact_EV_Operations`**: Stores core operational metrics, costs (maintenance, insurance, charging), mileage, battery health percentage, charge cycles, and CO2 savings.
- **`Dim_Vehicle`**: Contains vehicle attributes (Make, Model, Year, Vehicle Type, Battery Capacity).
- **`Dim_Region`**: Categorizes data by geographical regions (Asia, Europe, North America, Australia).
- **`Dim_Usage`**: Defines usage categories (Personal, Fleet, Commercial).

---

## Analytical Views & Business Insights
The SQL pipeline generates several dedicated analytical views designed to answer critical business questions regarding the EV transition:

1. **`View_Fleet_TCO_Efficiency`**: Evaluates Total Cost of Ownership (TCO) and computes the exact operational cost per kilometer (`Cost_Per_KM_USD`) across makes and usage types.
2. **`View_Battery_Efficiency_Analysis` & `View_Battery_Reliability_Matrix`**: Tracks battery degradation by linking charge cycles and capacity with health percentages to measure long-term asset reliability.
3. **`View_Asset_Resale_Analytics`**: Analyzes vehicle depreciation and asset-to-expense ratios against maintenance and insurance costs.
4. **`View_Regional_Sustainability_Impact`**: Measures carbon offset (`CO2_Saved_tons`) and environmental ROI across regions to support ESG reporting for corporate adoption.
5. **`View_Charging_Performance_Optimization`**: Analyzes charging power, speed, range performance, and energy consumption metrics.

---

##  Tech Stack & Tools
- **Database Management:** MySQL & MySQL Workbench
- **Data Modeling:** Star Schema Design, EER Diagrams
- **Querying & Automation:** DDL, DML, CTEs, CASE Statements, Stored Procedures (`GetVehicleTypeSummary`)
- **Visualization & BI:** Power BI (DAX Calculated Columns & Visualizations)
Project Structure

```text
ev-performance-analysis/
│
├── SQL/
│   ├── 01_Schema_DDL.sql                # Star schema table creation & constraints
│   ├── 02_Data_Cleaning_Pipeline.sql    # CTE-based cleaning & validation
│   └── 03_Analytical_Views.sql          # Business Views & Stored Procedures
│
├── cleaned_ev_analytics.csv             # Processed analytical dataset
├── electric_vehicle_analytics.csv       # Raw operational data
├── Data Cleaning.ipynb                  # Python/Pandas EDA & initial cleaning
├── Executive Project Proposal.pdf       # Commercial proposal document
└── README.md                            # Project documentation
