
USE ev_analytics_db;

-- 1. Create Dim_Vehicle Table
CREATE TABLE IF NOT EXISTS Dim_Vehicle (
    Vehicle_ID INT PRIMARY KEY,
    Make VARCHAR(50),
    Model VARCHAR(50),
    Year INT,
    Vehicle_Type VARCHAR(50),
    Battery_Capacity_kWh DECIMAL(10,2)
);

-- 2. Create Dim_Region Table
CREATE TABLE IF NOT EXISTS Dim_Region (
    Region_ID INT AUTO_INCREMENT PRIMARY KEY,
    Region_Name VARCHAR(50) UNIQUE
);

-- 3. Create Dim_Usage Table
CREATE TABLE IF NOT EXISTS Dim_Usage (
    Usage_ID INT AUTO_INCREMENT PRIMARY KEY,
    Usage_Type VARCHAR(50) UNIQUE
);

-- 4. Create Fact_EV_Operations Table
CREATE TABLE IF NOT EXISTS Fact_EV_Operations (
    Operation_ID INT AUTO_INCREMENT PRIMARY KEY,
    Vehicle_ID INT,
    Region_ID INT,
    Usage_ID INT,
    Mileage_km INT,
    Battery_Health_Percent DECIMAL(5,2),
    Charge_Cycles INT,
    Maintenance_Cost_USD DECIMAL(10,2),
    Insurance_Cost_USD DECIMAL(10,2),
    Monthly_Charging_Cost_USD DECIMAL(10,2),
    Resale_Value_USD DECIMAL(10,2),
    CO2_Saved_tons DECIMAL(10,2),
    FOREIGN KEY (Vehicle_ID) REFERENCES Dim_Vehicle(Vehicle_ID),
    FOREIGN KEY (Region_ID) REFERENCES Dim_Region(Region_ID),
    FOREIGN KEY (Usage_ID) REFERENCES Dim_Usage(Usage_ID)
);


USE ev_analytics_db;

-- 1. Populate Dim_Vehicle
INSERT IGNORE INTO Dim_Vehicle (Vehicle_ID, Make, Model, Year, Vehicle_Type, Battery_Capacity_kWh)
SELECT Vehicle_ID, Make, Model, Year, Vehicle_Type, Battery_Capacity_kWh
FROM cleaned_ev_analytics;

-- 2. Populate Dim_Region
INSERT IGNORE INTO Dim_Region (Region_Name)
SELECT DISTINCT Region
FROM cleaned_ev_analytics;

-- 3. Populate Dim_Usage
INSERT IGNORE INTO Dim_Usage (Usage_Type)
SELECT DISTINCT Usage_Type
FROM cleaned_ev_analytics;

-- 4. Populate Fact_EV_Operations
INSERT INTO Fact_EV_Operations (Vehicle_ID, Region_ID, Usage_ID, Mileage_km, Battery_Health_Percent, Charge_Cycles, Maintenance_Cost_USD, Insurance_Cost_USD, Monthly_Charging_Cost_USD, Resale_Value_USD, CO2_Saved_tons)
SELECT 
    t.Vehicle_ID,
    r.Region_ID,
    u.Usage_ID,
    t.Mileage_km,
    t.`Battery_Health_%`,
    t.Charge_Cycles,
    t.Maintenance_Cost_USD,
    t.Insurance_Cost_USD,
    t.Monthly_Charging_Cost_USD,
    t.Resale_Value_USD,
    t.CO2_Saved_tons
FROM cleaned_ev_analytics t
JOIN Dim_Region r ON t.Region = r.Region_Name
JOIN Dim_Usage u ON t.Usage_Type = u.Usage_Type;
USE ev_analytics_db;

-- 1. Advanced Query using JOIN and CTE to find average TCO and charging cost by region
WITH Regional_Costs AS (
    SELECT 
        r.Region_Name,
        AVG(f.Monthly_Charging_Cost_USD) AS Avg_Monthly_Charging,
        AVG(f.Maintenance_Cost_USD) AS Avg_Maintenance,
        AVG(f.Insurance_Cost_USD) AS Avg_Insurance
    FROM Fact_EV_Operations f
    JOIN Dim_Region r ON f.Region_ID = r.Region_ID
    GROUP BY r.Region_Name
)
SELECT 
    Region_Name,
    ROUND(Avg_Monthly_Charging, 2) AS Avg_Monthly_Charging,
    ROUND(Avg_Maintenance, 2) AS Avg_Maintenance,
    ROUND(Avg_Insurance, 2) AS Avg_Insurance,
    ROUND((Avg_Monthly_Charging * 12) + Avg_Maintenance + Avg_Insurance, 2) AS Estimated_Annual_TCO
FROM Regional_Costs
ORDER BY Estimated_Annual_TCO DESC;

-- 2. Advanced Query using CASE statements to categorize vehicle battery health performance
SELECT 
    v.Make,
    v.Model,
    f.Battery_Health_Percent,
    CASE 
        WHEN f.Battery_Health_Percent >= 90 THEN 'Excellent'
        WHEN f.Battery_Health_Percent >= 80 THEN 'Good'
        WHEN f.Battery_Health_Percent >= 70 THEN 'Fair'
        ELSE 'Needs Attention'
    END AS Battery_Performance_Status
FROM Fact_EV_Operations f
JOIN Dim_Vehicle v ON f.Vehicle_ID = v.Vehicle_ID
LIMIT 15;
