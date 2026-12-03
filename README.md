# Global EV Fleet Performance & TCO Analytics

An end-to-end Business Intelligence and Data Analytics project evaluating the lifecycle cost, battery durability, driving performance, regional energy benchmarks, and carbon offset return of a **3,000-vehicle electric fleet** across **10 global manufacturers** and **4 regions** (2015–2024).

🔗 **[Open Live Interactive Power BI App](https://app.powerbi.com/Redirect?action=OpenApp&appId=67698fa3-3467-46a1-b76f-df3805db80cb&ctid=2b773d99-f229-4704-b562-5a3198831779&experience=power-bi)**

---

## Project Overview

Organizations transitioning to electric vehicles often focus only on upfront purchase price while overlooking long-term operational costs, battery health degradation, and regional tariff differences. This project connects raw fleet operational data through a structured analytics pipeline to answer five core business questions:

1. **Financial & TCO:** What is the true Total Cost of Ownership across charging, maintenance, insurance, and resale depreciation?
2. **Battery Health:** How do cumulative charge cycles, fast charging, and ambient temperatures impact battery longevity?
3. **Driving Performance:** Do higher speeds or faster acceleration penalize energy efficiency across different vehicle types?
4. **Regional & Usage Benchmarks:** How do electricity tariffs and distance traveled compare across global regions and usage segments?
5. **Sustainability & Carbon ROI:** How much $CO_2$ is prevented per dollar spent on fleet operations?

---

## Key Findings

* **Total Operational TCO (`$22.9M`):** Charging accounts for **`$15.1M` (66%)** of operational spend, followed by Insurance (`$4.5M`) and Maintenance (`$3.3M`). Resale value declines steadily from `$25K` at Year 2 to `$20K` at Year 11.
* **Battery Durability (`85.0%` Avg Health):** Across **`3.3M` total charge cycles**, `50.83%` of vehicles remain in Good health (`>85%`), `49.07%` in Moderate health (`70–85%`), and only `0.1%` fall below `70%`. DC fast charging up to `250 kW` shows no severe degradation penalty.
* **Energy Efficiency (`18.6 kWh/100km` Avg):** Energy consumption remains stable across driving speeds (`65.7 km/h` avg) and acceleration (`6.7s` avg). **BMW** (`386 km` range, `18.3 kWh/100km`) and **Nissan** (`18.4 kWh/100km`) lead overall efficiency.
* **Regional & Usage Balance (`375.6M km` Total):** Global electricity rates range tightly between `$0.215/kWh` (North America) and `$0.220/kWh` (Asia). Distance is split evenly across **Personal** (`34%`), **Commercial** (`33.2%`), and **Fleet** (`32.8%`).
* **Carbon Reduction ROI (`45,075 Tons` $CO_2$ Saved):** Every `$1` spent on operations returns **`1.97 kg` of $CO_2$ offset** (`1.2 tons` per `10,000 km`). High-mileage vehicles (`>150k km`) generate **`28K tons` (62%)** of total emissions savings.

---

## Tech Stack & Data Pipeline

```text
Raw EV Dataset (CSV) ──▶ Python (Cleaning & EDA) ──▶ MySQL (Star Schema) ──▶ Power BI (DAX & Interactive App)
```

* **Python (`Pandas`, `NumPy`):** Deduplicated raw records to `3,000` unique vehicles, validated outliers, and engineered categorical tiers (`Mileage_Tier`, `Battery_Health_Status`, `Temperature_Category`).
* **MySQL 8.0:** Designed a normalized Star Schema (`fact_ev_operations` connected to `dim_vehicle`, `dim_region`, `dim_usage`, and `dim_date`) with indexed keys and SQL validation queries.
* **Power BI (`PBIP` & `DAX`):** Built a dedicated `_Measures` table with 25+ DAX calculations, custom HTML/CSS KPI cards, and a 6-page interactive report published to Power BI Service.

---

## Dashboard Preview

### 00 Home — Executive Portal & Navigation
![00 Home](assets/00_home.png)

### 01 Financial — Total Cost of Ownership (TCO) Overview
![01 Financial](assets/01_financial.png)

### 02 Battery — Battery Health & Range Efficiency
![02 Battery](assets/02_battery.png)

### 03 Performance — Vehicle Performance & Driving Dynamics
![03 Performance](assets/03_performance.png)

### 04 Regional — Usage Segment & Regional Benchmarking
![04 Regional](assets/04_regional.png)

### 05 Sustainability — Carbon Offset & ESG Impact
![05 Sustainability](assets/05_sustainability.png)

---

## Repository Structure

```text
├── assets/                          # Dashboard screenshots
├── Finai Project DIPI.pbip          # Power BI Project entry file
├── Finai Project DIPI.Report/       # Report pages, layout, and visuals metadata
├── Finai Project DIPI.SemanticModel/# Star schema tables, relationships, and DAX measures
└── README.md
```

---

## How to Run Locally

1. Clone the repository:
   ```bash
   git clone https://github.com/Faragello005/your-repo-name.git
   ```
2. Open **`Finai Project DIPI.pbip`** using **Microsoft Power BI Desktop** (2024 release or newer).
3. Use the top navigation bar (`00 Home` through `05 Sustainability`) and page slicers (`Year`, `Region_Name`, `Make`, `Model`, `Vehicle_Type`) to explore the data.

---

## Team & Supervision

* **Program:** Digital Egypt Pioneers Initiative (DEPI) — Round 5 | Data Analysis / BI Track
* **Training Provider:** CLS Learning Solutions
* **Supervised by:** Dr. Alaa Abdelmoaty
* **Team Members:**
  * Youssef El-Sayed Bakry El-Sayed
  * Mahmoud Ahmed Abdelaziz Fahmy Farag
  * Malak Yousry Mohamedein Attia Allah
  * Aya Emad Metwally Abdelkader
  * Shahd Ibrahim Ibrahim El-Eskandrany
