
-- Banking Loan Risk Analysis SQL Queries

-- Total Loan Distributed
SELECT SUM(Loan_Amount) AS Total_Loan
FROM bank_data
WHERE Loan_Status = 'Approved';

-- Default Rate
SELECT 
(COUNT(CASE WHEN Default_Status='Yes' THEN 1 END)*100.0
 / COUNT(*)) AS Default_Rate
FROM bank_data;

-- Average Credit Score by Loan Status
SELECT Loan_Status, AVG(Credit_Score) AS Avg_Credit_Score
FROM bank_data
GROUP BY Loan_Status;

-- Income Group Risk Analysis
SELECT 
CASE 
   WHEN Income < 30000 THEN 'Low Income'
   WHEN Income BETWEEN 30000 AND 70000 THEN 'Medium Income'
   ELSE 'High Income'
END AS Income_Group,
COUNT(*) AS Total_Customers,
SUM(CASE WHEN Default_Status='Yes' THEN 1 ELSE 0 END) AS Defaults
FROM bank_data
GROUP BY Income_Group;
