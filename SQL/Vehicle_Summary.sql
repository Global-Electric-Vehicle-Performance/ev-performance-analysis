USE ev_analytics_db;

-- Create Stored Procedure to summarize vehicle performance and financial metrics by vehicle type
DELIMITER //

CREATE PROCEDURE GetVehicleTypeSummary()
BEGIN
    SELECT 
        v.Vehicle_Type,
        COUNT(f.Operation_ID) AS Total_Vehicles,
        ROUND(AVG(f.Battery_Health_Percent), 2) AS Avg_Battery_Health,
        ROUND(AVG(f.Maintenance_Cost_USD), 2) AS Avg_Maintenance_Cost,
        ROUND(AVG(f.Monthly_Charging_Cost_USD), 2) AS Avg_Monthly_Charging,
        ROUND(AVG(f.Resale_Value_USD), 2) AS Avg_Resale_Value
    FROM Fact_EV_Operations f
    JOIN Dim_Vehicle v ON f.Vehicle_ID = v.Vehicle_ID
    GROUP BY v.Vehicle_Type
    ORDER BY Avg_Resale_Value DESC;
END

DELIMITER ;

-- Call the Stored Procedure to see the results
CALL GetVehicleTypeSummary();