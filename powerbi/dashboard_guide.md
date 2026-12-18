# Power BI Dashboard Guide

## Import
1. Open Power BI Desktop.
2. Get Data -> Text/CSV -> select `data/hr_employee_data.csv`.
3. Select Load (or Transform Data to inspect data types and blanks).

## Create measures (Modeling -> New measure)
```DAX
Total Employees = COUNTROWS(hr_employee_data)

Employees Left =
CALCULATE(COUNTROWS(hr_employee_data), hr_employee_data[Attrition] = "Yes")

Attrition Rate =
DIVIDE([Employees Left], [Total Employees], 0)

Average Monthly Income =
AVERAGE(hr_employee_data[MonthlyIncome])

Average Tenure =
AVERAGE(hr_employee_data[YearsAtCompany])
```

## Suggested dashboard visuals
- KPI cards: Total Employees, Employees Left, Attrition Rate, Average Monthly Income.
- Clustered bar chart: Attrition Rate by Department.
- Donut chart: Employees by Attrition (Yes/No).
- Column chart: Attrition by JobSatisfaction.
- Bar chart: Attrition by OverTime.
- Column chart: Attrition by YearsAtCompany or tenure band.
- Slicers: Department, Gender, JobRole, BusinessTravel.

## Suggested layout
Top row: 4 KPI cards.
Middle row: department attrition and attrition split.
Bottom row: overtime, satisfaction, tenure visuals.
Save as `HR_Analytics_Dashboard.pbix` in this folder before uploading.

Note: This is a synthetic portfolio-practice dataset, not real employee data.
