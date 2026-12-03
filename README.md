# 👥 HR Employee Attrition Dashboard

An end-to-end data analytics project that finds why employees leave a company. The IBM HR dataset is cleaned in Excel, analysed with SQL queries in MySQL, and shown in an interactive Power BI dashboard with a Key Findings section for HR leadership.



![Dashboard](dashboard_screenshot.png)



## 📌 At a Glance

| | |
|---|---|
| Question | Which employees leave, from which departments, age groups and roles, and what drives it? |
| Dataset | IBM HR Analytics Employee Attrition (Kaggle) |
| Data size | 1,470 employees, 35 columns |
| Headline number | 16.12% overall attrition (237 of 1,470 left) |
| Tools | Excel → MySQL → Power BI (DAX) |
| Output | Interactive dashboard with slicers, KPI cards, charts and a Key Findings box |

## 🎯 What This Project Is

Replacing an employee is expensive, so HR teams want to know who is likely to leave and why. This project takes the employee records and turns them into a dashboard where you can filter by department, gender and job level and instantly see:

- how many employees there are and what the attrition rate is,
- which department loses the most people,
- which age group leaves the most,
- which job roles are most at risk,
- whether pay differs between people who left and people who stayed.

It's a complete analytics workflow: getting data, cleaning it, analysing it with SQL and presenting it.

## 🛠️ What I Did, Step by Step

1. **Collected the data.** Downloaded the IBM HR Analytics dataset from Kaggle.
2. **Cleaned it in Excel.** Removed useless columns, checked nulls and duplicates, and added helper columns (`AttritionFlag`, `AgeGroup`, `IncomeBand`).
3. **Checked it with a pivot table.** Built attrition rate by department to confirm the data looked right.
4. **Analysed it in MySQL.** Imported the data into a `hr_data` table and wrote 5 queries for attrition by department, age group and job role, plus income of leavers vs stayers.
5. **Visualised it in Power BI.** Created DAX measures, KPI cards, 4 charts and 3 slicers.
6. **Added insights.** Wrote a Key Findings box on the dashboard, like an analyst presenting to HR leadership.

## 🔄 Pipeline

```
Kaggle CSV  ───►  Excel  ───►  MySQL  ───►  Power BI
 (source)       (clean)     (analyse &    (measures &
                             validate)     dashboard)
```

| Stage | Tool | What happens |
|---|---|---|
| Source | Kaggle | IBM HR dataset downloaded as CSV |
| Clean | Excel | Junk columns removed, helper columns added, pivot check |
| Analyse | MySQL | 5 SQL queries calculate the attrition metrics |
| Visualise | Power BI | DAX measures and an interactive dashboard |

**Note:** Power BI loads the cleaned CSV directly. MySQL was used to analyse and cross-check the numbers (SQL, Excel and Power BI all gave the same results), not as the dashboard's data source.

## 📖 Data Dictionary

Key columns used in the analysis:

| Column | Meaning |
|---|---|
| EmployeeNumber | Unique employee ID |
| Age | Employee age |
| Attrition | Whether the employee left (Yes / No) |
| Department | Sales, Research & Development or Human Resources |
| JobRole | Role such as Sales Representative or Laboratory Technician |
| JobLevel | Seniority level, 1 to 5 |
| Gender | Male / Female |
| MonthlyIncome | Monthly salary |
| YearsAtCompany | Tenure in years |

Columns I added in Excel:

| Column | Logic |
|---|---|
| AttritionFlag | 1 if Attrition = Yes, otherwise 0 |
| AgeGroup | Under 30, 30-39, 40-49, 50+ |
| IncomeBand | Below 3K, 3K-6K, 6K-10K, Above 10K |

## 🧹 Data Cleaning

All cleaning happens in Excel:

| Rule | Reason |
|---|---|
| Remove `EmployeeCount`, `Over18`, `StandardHours` | Same value in every row, so no analytical value |
| Check for blank cells | Missing values break calculations (none found) |
| Check duplicate `EmployeeNumber` | Each row must be a unique employee (none found) |
| Confirm number columns are numeric | Pivot tables and Power BI need real numbers |

Small fix in MySQL: the `Age` column imported as `ï»¿Age` because of a file encoding quirk, so I renamed it with `ALTER TABLE ... RENAME COLUMN`.

## 🗄️ SQL Queries

Full file: `attrition_queries.sql`

| # | Query | Result |
|---|---|---|
| 1 | Overall attrition rate | 16.12% |
| 2 | Attrition by department | Sales 20.63%, HR 19.05%, R&D 13.84% |
| 3 | Attrition by age group | Under 30 is highest at 27.91% |
| 4 | Attrition by job role | Sales Representative is highest at 39.76% |
| 5 | Avg income and tenure, left vs stayed | $4,787 vs $6,833 |

```sql
SELECT Department,
       COUNT(*) AS total,
       SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS churned,
       ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS attrition_pct
FROM hr_data
GROUP BY Department
ORDER BY attrition_pct DESC;
```

## 📊 Dashboard and DAX Measures

**Features:** 4 KPI cards (Total Employees, Attrition Rate, Avg Tenure, Avg Monthly Income), attrition by department, age group and job role, income vs attrition, slicers for Department, Gender and Job Level, and a Key Findings text box.

```
Total Employees    = COUNT(hr_data[EmployeeNumber])
Total Attrition    = SUM(hr_data[AttritionFlag])
Attrition Rate     = DIVIDE([Total Attrition], [Total Employees])
Avg Monthly Income = AVERAGE(hr_data[MonthlyIncome])
Avg Tenure         = AVERAGE(hr_data[YearsAtCompany])
```

The measures recalculate when a slicer is used. For example, selecting Sales changes the KPI cards to 446 employees and 20.63% attrition.

## ▶️ How to Run

Requirements: Excel, MySQL Server and Workbench, Power BI Desktop (Windows).

1. Download the dataset from Kaggle and open it in Excel to follow the cleaning steps.
2. In MySQL Workbench, create the database: `CREATE DATABASE hr_analysis;`
3. Import the CSV with the Table Data Import Wizard as a table named `hr_data`.
4. Run the queries in `attrition_queries.sql`.
5. Open `HR_Attrition_Dashboard.pbix` in Power BI Desktop.

```
IBM-HR-Attrition-Analysis/
├── HR_Attrition_Cleaned.xlsx      # cleaned data and pivot table
├── attrition_queries.sql          # MySQL queries
├── HR_Attrition_Dashboard.pbix    # Power BI report
├── dashboard_screenshot.png       # dashboard preview
└── README.md
```

## 💡 Key Insights

- **Pay gap:** employees who left earned $2,046 less per month on average ($4,787 vs $6,833).
- **Department:** Sales has the highest attrition at 20.63%, about 1.5x R&D (13.84%).
- **Age:** employees under 30 leave at 27.91%, about 1.7x the company average of 16.12%.
- **Role:** Sales Representatives lose nearly 4 in 10 employees (39.76%).
- **Tenure:** employees who left had about 5.1 years at the company, against 7.4 for those who stayed.

## 🧠 Skills Demonstrated

- Data cleaning: removing useless columns, checking nulls and duplicates, creating helper columns
- SQL: `CASE WHEN`, `GROUP BY`, aggregates and `ORDER BY` for business questions
- DAX: measures for counts, rates and averages
- Dashboard design: KPI cards, charts, slicers and layout
- Data storytelling: turning numbers into findings for HR leadership
- Cross-checking: confirming results match across Excel, SQL and Power BI

## 📚 What I Learned

- How data moves from a raw file into a database and then into a dashboard.
- The difference between SQL (fixed query results) and DAX (measures that react to slicers).
- Why attrition *rate* is a better chart than a plain count when groups differ in size.
- Why checking the same number in two tools catches mistakes.

## 🚀 Possible Next Steps

- Connect Power BI directly to the MySQL table.
- Add a Python machine learning model to predict which employees are likely to leave.
