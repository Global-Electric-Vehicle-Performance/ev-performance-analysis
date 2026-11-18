USE ev_analytics_db;

CREATE TABLE IF NOT EXISTS Dim_Vehicle (
    Vehicle_ID INT PRIMARY KEY,
    Make VARCHAR(50),
    Model VARCHAR(50),
    Year INT,
    Vehicle_Age_Years INT,
    Vehicle_Type VARCHAR(50),
    Battery_Capacity_kWh DECIMAL(10,2),
    Max_Speed_kmh INT,
    Acceleration_0_100_kmh_sec DECIMAL(5,2)
);

CREATE TABLE IF NOT EXISTS Dim_Region (
    Region_ID INT AUTO_INCREMENT PRIMARY KEY,
    Region_Name VARCHAR(50) UNIQUE
);

CREATE TABLE IF NOT EXISTS Dim_Usage (
    Usage_ID INT AUTO_INCREMENT PRIMARY KEY,
    Usage_Type VARCHAR(50) UNIQUE
);

CREATE TABLE IF NOT EXISTS Fact_EV_Operations (
    Operation_ID INT AUTO_INCREMENT PRIMARY KEY,
    Vehicle_ID INT,
    Region_ID INT,
    Usage_ID INT,
    Mileage_km INT,
    Mileage_Tier VARCHAR(30),
    Battery_Health_Percent DECIMAL(5,2),
    Battery_Health_Status VARCHAR(30),
    Range_km INT,
    Charging_Power_kW DECIMAL(10,2),
    Charging_Time_hr DECIMAL(6,2),
    Charge_Cycles INT,
    Energy_Consumption_kWh_per_100km DECIMAL(6,2),
    Avg_Speed_kmh DECIMAL(6,2),
    Temperature_C DECIMAL(5,2),
    Temperature_Category VARCHAR(30),
    CO2_Saved_tons DECIMAL(10,2),
    CO2_Saved_Per_10k_KM DECIMAL(10,4),
    Maintenance_Cost_USD DECIMAL(10,2),
    Insurance_Cost_USD DECIMAL(10,2),
    Electricity_Cost_USD_per_kWh DECIMAL(6,3),
    Monthly_Charging_Cost_USD DECIMAL(10,2),
    Annual_Charging_Cost_USD DECIMAL(10,2),
    Total_Cost_of_Ownership_USD DECIMAL(10,2),
    TCO_Per_KM DECIMAL(10,6),
    Resale_Value_USD DECIMAL(10,2),
    FOREIGN KEY (Vehicle_ID) REFERENCES Dim_Vehicle(Vehicle_ID),
    FOREIGN KEY (Region_ID) REFERENCES Dim_Region(Region_ID),
    FOREIGN KEY (Usage_ID) REFERENCES Dim_Usage(Usage_ID)
);


-- 1. Populate Dim_Vehicle
INSERT INTO Dim_Vehicle (
    Vehicle_ID, Make, Model, Year, Vehicle_Age_Years,
    Vehicle_Type, Battery_Capacity_kWh, Max_Speed_kmh, Acceleration_0_100_kmh_sec
)
SELECT DISTINCT
    Vehicle_ID, Make, Model, Year, Vehicle_Age_Years,
    Vehicle_Type, Battery_Capacity_kWh, Max_Speed_kmh, Acceleration_0_100_kmh_sec
FROM cleaned_ev_analytics;

-- 2. Populate Dim_Region
INSERT INTO Dim_Region (Region_Name)
SELECT DISTINCT Region
FROM cleaned_ev_analytics
ORDER BY Region;

-- 3. Populate Dim_Usage
INSERT INTO Dim_Usage (Usage_Type)
SELECT DISTINCT Usage_Type
FROM cleaned_ev_analytics
ORDER BY Usage_Type;

-- 4. Populate Fact_EV_Operations (Joining with Dimensions to get Foreign Keys)
INSERT INTO Fact_EV_Operations (
    Vehicle_ID, Region_ID, Usage_ID,
    Mileage_km, Mileage_Tier,
    Battery_Health_Percent, Battery_Health_Status,
    Range_km, Charging_Power_kW, Charging_Time_hr, Charge_Cycles,
    Energy_Consumption_kWh_per_100km, Avg_Speed_kmh,
    Temperature_C, Temperature_Category,
    CO2_Saved_tons, CO2_Saved_Per_10k_KM,
    Maintenance_Cost_USD, Insurance_Cost_USD,
    Electricity_Cost_USD_per_kWh, Monthly_Charging_Cost_USD,
    Annual_Charging_Cost_USD, Total_Cost_of_Ownership_USD,
    TCO_Per_KM, Resale_Value_USD
)
SELECT 
    c.Vehicle_ID,
    r.Region_ID,
    u.Usage_ID,
    c.Mileage_km,
    c.Mileage_Tier,
    c.`Battery_Health_%`, -- Backticks used because of the % sign in imported table
    c.Battery_Health_Status,
    c.Range_km,
    c.Charging_Power_kW,
    c.Charging_Time_hr,
    c.Charge_Cycles,
    c.Energy_Consumption_kWh_per_100km,
    c.Avg_Speed_kmh,
    c.Temperature_C,
    c.Temperature_Category,
    c.CO2_Saved_tons,
    c.CO2_Saved_Per_10k_KM,
    c.Maintenance_Cost_USD,
    c.Insurance_Cost_USD,
    c.Electricity_Cost_USD_per_kWh,
    c.Monthly_Charging_Cost_USD,
    c.Annual_Charging_Cost_USD,
    c.Total_Cost_of_Ownership_USD,
    c.TCO_Per_KM,
    c.Resale_Value_USD
FROM cleaned_ev_analytics c
JOIN Dim_Region r ON c.Region = r.Region_Name
JOIN Dim_Usage u ON c.Usage_Type = u.Usage_Type;


SELECT 'Dim_Vehicle' AS Table_Name, COUNT(*) AS Row_Count FROM Dim_Vehicle
UNION ALL
SELECT 'Dim_Region', COUNT(*) FROM Dim_Region
UNION ALL
SELECT 'Dim_Usage', COUNT(*) FROM Dim_Usage
UNION ALL
SELECT 'Fact_EV_Operations', COUNT(*) FROM Fact_EV_Operations;