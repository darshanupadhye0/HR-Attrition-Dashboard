CREATE DATABASE hr_analysis;
USE hr_analysis;
USE hr_analysis;

SELECT 
  COUNT(*) AS total_employees,
  SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS total_attrition,
  ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS attrition_rate_pct
FROM hr_data;

SELECT 
  Department,
  COUNT(*) AS total,
  SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS churned,
  ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS attrition_pct
FROM hr_data
GROUP BY Department
ORDER BY attrition_pct DESC;

SELECT 
  CASE 
    WHEN Age < 30 THEN 'Under 30'
    WHEN Age < 40 THEN '30-39'
    WHEN Age < 50 THEN '40-49'
    ELSE '50+' 
  END AS age_group,
  COUNT(*) AS total,
  SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS churned,
  ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS attrition_pct
FROM hr_data
GROUP BY age_group
ORDER BY attrition_pct DESC;

SELECT 
  JobRole,
  COUNT(*) AS total,
  SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS churned,
  ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS attrition_pct
FROM hr_data
GROUP BY JobRole
ORDER BY attrition_pct DESC;

SELECT 
  Attrition,
  ROUND(AVG(MonthlyIncome), 0) AS avg_monthly_income,
  ROUND(AVG(YearsAtCompany), 1) AS avg_tenure_years
FROM hr_data
GROUP BY Attrition;



