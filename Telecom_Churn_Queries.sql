
use telecom_churn_db;

select * from Telecom_Churn_Master

--Overall Churn KPIs & Monthly Revenue at Risk

SELECT 
    COUNT(customerID) AS Total_Customers,
    SUM(CAST(Churn_Flag AS INT)) AS Churned_Customers,
    ROUND(AVG(CAST(Churn_Flag AS FLOAT)) * 100, 2) AS Overall_Churn_Rate_Pct,
    ROUND(SUM(CASE WHEN Churn = 1 THEN MonthlyCharges ELSE 0 END), 2) AS Monthly_Revenue_Lost
FROM Telecom_Churn_Master;


-- Risk Bucket Validation (High vs Medium vs Low Risk)

SELECT 
    Churn_Risk_Level,
    COUNT(customerID) AS Total_Customers,
    SUM(CAST(Churn_Flag AS INT)) AS Churned_Customers,
    ROUND(AVG(CAST(Churn_Flag AS FLOAT)) * 100, 2) AS Actual_Churn_Rate_Pct,
    ROUND(SUM(CASE WHEN Churn = 1 THEN MonthlyCharges ELSE 0 END), 2) AS Monthly_Revenue_Lost
FROM Telecom_Churn_Master
GROUP BY Churn_Risk_Level
ORDER BY Actual_Churn_Rate_Pct DESC;

--Contract Type & Internet Service Churn Drivers

SELECT 
    Contract,
    InternetService,
    COUNT(customerID) AS Customers,
    ROUND(AVG(CAST(Churn_Flag AS FLOAT)) * 100, 2) AS Churn_Rate_Pct
FROM Telecom_Churn_Master
GROUP BY Contract, InternetService
ORDER BY Churn_Rate_Pct DESC;

--Top 5 High-Risk Active VIP Customers to Retain

WITH High_Risk_Active AS (
    SELECT 
        customerID,
        Contract,
        InternetService,
        tenure,
        MonthlyCharges,
        DENSE_RANK() OVER (ORDER BY MonthlyCharges DESC) AS Priority_Rank
    FROM Telecom_Churn_Master
    WHERE Churn = 0 AND Churn_Risk_Level = 'High Risk'
)
SELECT * 
FROM High_Risk_Active
WHERE Priority_Rank <= 5;