-- HR Analytics & Employee Attrition
-- Import data/hr_employee_data.csv as a table named hr_data.

-- 1. Overall workforce and attrition
SELECT COUNT(*) AS total_employees,
       SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
       ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS attrition_rate_pct
FROM hr_data;

-- 2. Attrition by department
SELECT Department, COUNT(*) AS employees,
       SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
       ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS attrition_rate_pct
FROM hr_data GROUP BY Department ORDER BY attrition_rate_pct DESC;

-- 3. Attrition by overtime
SELECT OverTime, COUNT(*) AS employees,
       SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_left
FROM hr_data GROUP BY OverTime;

-- 4. Attrition by job satisfaction
SELECT JobSatisfaction, COUNT(*) AS employees,
       SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_left
FROM hr_data GROUP BY JobSatisfaction ORDER BY JobSatisfaction;

-- 5. Attrition by tenure band
SELECT CASE WHEN YearsAtCompany <= 2 THEN '0-2 years'
            WHEN YearsAtCompany <= 5 THEN '3-5 years'
            WHEN YearsAtCompany <= 10 THEN '6-10 years'
            ELSE '10+ years' END AS tenure_band,
       COUNT(*) AS employees,
       SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_left
FROM hr_data GROUP BY tenure_band ORDER BY employees_left DESC;

-- 6. Average monthly income by attrition
SELECT Attrition, ROUND(AVG(MonthlyIncome), 0) AS avg_monthly_income
FROM hr_data GROUP BY Attrition;
