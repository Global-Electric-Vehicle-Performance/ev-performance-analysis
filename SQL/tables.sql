USE ev_analytics_db;

CREATE OR REPLACE VIEW View_Fleet_TCO_Efficiency AS
SELECT 
    v.Make,
    v.Vehicle_Type,
    u.Usage_Type,
    COUNT(f.Vehicle_ID) AS Total_Vehicles_Count,
    ROUND(AVG(f.Mileage_km), 2) AS Avg_Mileage_KM,
    ROUND(AVG(f.Maintenance_Cost_USD), 2) AS Avg_Maintenance_USD,
    ROUND(AVG(f.Insurance_Cost_USD), 2) AS Avg_Insurance_USD,
    ROUND(AVG(f.Monthly_Charging_Cost_USD * 12), 2) AS Avg_Annual_Charging_USD,
    ROUND(
        (AVG(f.Maintenance_Cost_USD) + AVG(f.Insurance_Cost_USD) + AVG(f.Monthly_Charging_Cost_USD * 12)), 2
    ) AS Total_Annual_Cost_USD,
    ROUND(
        (AVG(f.Maintenance_Cost_USD) + AVG(f.Insurance_Cost_USD) + AVG(f.Monthly_Charging_Cost_USD * 12)) / NULLIF(AVG(f.Mileage_km), 0), 4
    ) AS Cost_Per_KM_USD
FROM Fact_EV_Operations f
JOIN Dim_Vehicle v ON f.Vehicle_ID = v.Vehicle_ID
JOIN Dim_Usage u ON f.Usage_ID = u.Usage_ID
GROUP BY v.Make, v.Vehicle_Type, u.Usage_Type
ORDER BY Cost_Per_KM_USD ASC;

SELECT * FROM View_Fleet_TCO_Efficiency LIMIT 15;

USE ev_analytics_db;

CREATE OR REPLACE VIEW View_Battery_Efficiency_Analysis AS
SELECT 
    v.Make,
    v.Model,
    ROUND(AVG(f.Battery_Health_Percent), 2) AS Avg_Battery_Health_Percent,
    ROUND(AVG(f.Charge_Cycles), 0) AS Avg_Charge_Cycles,
    ROUND(AVG(v.Battery_Capacity_kWh), 2) AS Avg_Battery_Capacity_kWh,
    ROUND(AVG(c.Energy_Consumption_kWh_per_100km), 2) AS Avg_Energy_Consumption_Per_100km,
    ROUND(AVG(f.Resale_Value_USD), 2) AS Avg_Resale_Value_USD
FROM Fact_EV_Operations f
JOIN Dim_Vehicle v ON f.Vehicle_ID = v.Vehicle_ID
JOIN cleaned_ev_analytics c ON f.Vehicle_ID = c.Vehicle_ID
GROUP BY v.Make, v.Model
ORDER BY Avg_Battery_Health_Percent DESC;


SELECT * FROM View_Battery_Efficiency_Analysis LIMIT 15;
USE ev_analytics_db;

CREATE OR REPLACE VIEW View_Asset_Resale_Analytics AS
SELECT 
    v.Make,
    v.Year,
    v.Vehicle_Type,
    COUNT(f.Vehicle_ID) AS Vehicle_Sample_Count,
    ROUND(AVG(f.Resale_Value_USD), 2) AS Avg_Resale_Value_USD,
    ROUND(AVG(f.Maintenance_Cost_USD), 2) AS Avg_Maintenance_USD,
    ROUND(AVG(f.Insurance_Cost_USD), 2) AS Avg_Insurance_USD,
    ROUND(AVG(f.Mileage_km), 2) AS Avg_Mileage_KM,
    ROUND(AVG(f.Resale_Value_USD) / NULLIF(AVG(f.Maintenance_Cost_USD + f.Insurance_Cost_USD), 0), 2) AS Asset_Value_To_Expense_Ratio
FROM Fact_EV_Operations f
JOIN Dim_Vehicle v ON f.Vehicle_ID = v.Vehicle_ID
GROUP BY v.Make, v.Year, v.Vehicle_Type
ORDER BY Avg_Resale_Value_USD DESC;

 
SELECT * FROM View_Asset_Resale_Analytics LIMIT 15;
USE ev_analytics_db;

CREATE OR REPLACE VIEW View_Regional_Sustainability_Impact AS
SELECT 
    r.Region_Name,
    u.Usage_Type,
    COUNT(f.Operation_ID) AS Fleet_Count,
    ROUND(SUM(f.CO2_Saved_tons), 2) AS Total_CO2_Saved_Tons,
    ROUND(AVG(f.CO2_Saved_tons), 2) AS Avg_CO2_Saved_Per_Vehicle_Tons,
    ROUND(AVG(f.Mileage_km), 2) AS Avg_Mileage_KM,
    ROUND(AVG(f.Monthly_Charging_Cost_USD), 2) AS Avg_Monthly_Charging_USD
FROM Fact_EV_Operations f
JOIN Dim_Region r ON f.Region_ID = r.Region_ID
JOIN Dim_Usage u ON f.Usage_ID = u.Usage_ID
GROUP BY r.Region_Name, u.Usage_Type
ORDER BY Total_CO2_Saved_Tons DESC;

 
SELECT * FROM View_Regional_Sustainability_Impact;
USE ev_analytics_db;

CREATE OR REPLACE VIEW View_Regional_Energy_Environment AS
SELECT 
    r.Region_Name,
    ROUND(AVG(c.Temperature_C), 2) AS Avg_Temperature_C,
    ROUND(AVG(c.Electricity_Cost_USD_per_kWh), 4) AS Avg_Electricity_Cost_Per_kWh,
    ROUND(AVG(f.Monthly_Charging_Cost_USD), 2) AS Avg_Monthly_Charging_USD,
    ROUND(AVG(c.Energy_Consumption_kWh_per_100km), 2) AS Avg_Energy_Consumption_Per_100km
FROM Fact_EV_Operations f
JOIN Dim_Region r ON f.Region_ID = r.Region_ID
JOIN cleaned_ev_analytics c ON f.Vehicle_ID = c.Vehicle_ID
GROUP BY r.Region_Name
ORDER BY Avg_Monthly_Charging_USD ASC;

 
SELECT * FROM View_Regional_Energy_Environment;
USE ev_analytics_db;

CREATE OR REPLACE VIEW View_Performance_Range_Metrics AS
SELECT 
    v.Make,
    v.Model,
    ROUND(AVG(c.Range_km), 2) AS Avg_Range_KM,
    ROUND(AVG(c.Charging_Power_kW), 2) AS Avg_Charging_Power_kW,
    ROUND(AVG(c.Charging_Time_hr), 2) AS Avg_Charging_Time_Hours,
    ROUND(AVG(c.Avg_Speed_kmh), 2) AS Avg_Speed_KMH,
    ROUND(AVG(c.Acceleration_0_100_kmh_sec), 2) AS Avg_Acceleration_Sec
FROM Fact_EV_Operations f
JOIN Dim_Vehicle v ON f.Vehicle_ID = v.Vehicle_ID
JOIN cleaned_ev_analytics c ON f.Vehicle_ID = c.Vehicle_ID
GROUP BY v.Make, v.Model
ORDER BY Avg_Range_KM DESC;

 
SELECT * FROM View_Performance_Range_Metrics LIMIT 10;
USE ev_analytics_db;

CREATE OR REPLACE VIEW View_Charging_Performance_Optimization AS
SELECT 
    v.Make,
    v.Model,
    ROUND(AVG(c.Charging_Power_kW), 2) AS Avg_Charging_Power_kW,
    ROUND(AVG(c.Charging_Time_hr), 2) AS Avg_Charging_Time_Hours,
    ROUND(AVG(c.Range_km), 2) AS Avg_Range_KM,
    ROUND(AVG(c.Energy_Consumption_kWh_per_100km), 2) AS Energy_Consumption_Per_100km
FROM Fact_EV_Operations f
JOIN Dim_Vehicle v ON f.Vehicle_ID = v.Vehicle_ID
JOIN cleaned_ev_analytics c ON f.Vehicle_ID = c.Vehicle_ID
GROUP BY v.Make, v.Model
ORDER BY Avg_Range_KM DESC;

SELECT * FROM View_Charging_Performance_Optimization LIMIT 10;
