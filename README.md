# HR Analytics & Employee Attrition

## Business problem
Analyse a fictional organisation's workforce and identify patterns associated with employee attrition.

## Dataset
- CSV: `data/hr_employee_data.csv`
- Excel: `data/hr_employee_data.xlsx`
- 800 synthetic employee records and 15 columns.

**Data disclaimer:** This is synthetic data generated for portfolio practice. It is not real employee or company data.

## Tools
Excel | SQL | Python (Pandas, Matplotlib) | Power BI

## Business questions
1. What is the overall employee attrition rate?
2. Which department has the highest attrition rate?
3. Is attrition different for employees working overtime?
4. How does job satisfaction relate to attrition?
5. How does tenure relate to employees leaving?
6. How does average monthly income differ by attrition status?

## KPIs
- Total Employees
- Employees Left
- Attrition Rate
- Average Monthly Income
- Average Tenure

## Repository contents
- `data/` employee dataset (CSV and Excel)
- `sql/` SQL analysis queries
- `python/` analysis script
- `powerbi/` dashboard build guide

## How to use
1. Open the Excel workbook to inspect the dataset.
2. Import `data/hr_employee_data.csv` into your SQL tool as `hr_data` and run `sql/analysis.sql`.
3. Install dependencies: `pip install -r requirements.txt`.
4. Run: `python python/analysis.py`.
5. Follow `powerbi/dashboard_guide.md` to build the Power BI dashboard.

## Important
This is a learning and portfolio project. Findings are illustrative because the dataset is synthetic.
