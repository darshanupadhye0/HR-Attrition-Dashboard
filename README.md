# 👥 # 👥 HR Employee Attrition Dashboard

Why do employees leave? I analysed the IBM HR dataset (1,470 employees) to find which departments, age groups and roles lose the most people, and built an interactive Power BI dashboard to show it.






## 💡 Key Findings
- **Overall attrition is 16.12%** (237 of 1,470 employees left).
- **Pay:** employees who left earned $2,046/month less ($4,787 vs $6,833).
- **Department:** Sales is highest at 20.63%, vs 13.84% in R&D.
- **Age:** under-30s leave at 27.91%, about 1.7x the company average.
- **Role:** Sales Representatives leave most at 39.76%.

## 🛠️ How I Built It

| Step | Tool | What I did |
|---|---|---|
| 1. Clean | Excel | Removed 3 useless columns, checked nulls and duplicates, added `AttritionFlag` and `AgeGroup` columns |
| 2. Analyse | MySQL | Wrote 5 queries: attrition overall, by department, by age group, by job role, and income of leavers vs stayers |
| 3. Visualise | Power BI | Built KPI cards, 4 charts, 3 slicers and a Key Findings box, using DAX measures for the calculations |

## 📊 Dashboard
- **KPI cards:** Total Employees, Attrition Rate, Avg Tenure, Avg Monthly Income
- **Charts:** attrition by department, age group, job role; income vs attrition
- **Slicers:** Department, Gender, Job Level

Main DAX measure:
```
Attrition Rate = DIVIDE(SUM(hr_data[AttritionFlag]), COUNT(hr_data[EmployeeNumber]))
```

## 📁 Files
- `HR_Attrition_Cleaned.xlsx`: cleaned data
- `attrition_queries.sql`: the 5 SQL queries
- `HR_Attrition_Dashboard.pbix`: Power BI dashboard
- `dashboard_screenshot.png`: preview

## 🧠 Skills
Data cleaning (Excel) · SQL queries (`GROUP BY`, `CASE WHEN`) · DAX measures · dashboard design · turning data into insights


## 🚀 Possible Next Steps

- Connect Power BI directly to the MySQL table.
- Add a Python machine learning model to predict which employees are likely to leave.
