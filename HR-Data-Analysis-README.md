# HR Data Analysis | MySQL & Power BI

## Project Overview

This project analyzes a large Human Resources (HR) dataset using **MySQL** for data cleaning and exploratory data analysis (EDA), and **Power BI** for interactive data visualization.

The objective is to understand workforce composition, employee attrition, salary patterns, hiring trends, job-level distribution, and performance across departments and locations.

## Tools & Technologies

- **MySQL** – Data cleaning, transformation, aggregation, and EDA
- **Power BI** – Interactive dashboard and data visualization
- **SQL** – Joins/aggregations, conditional logic, window functions, and analytical queries

## Dataset Summary

Based on the initial dataset summary:

- **Rows:** 2,000,000
- **Columns:** 15
- **Missing values:** 3,333 in `Performance_Rating` and 189,322 in `Experience_Years`
- **Data quality issues:** Negative values were identified in salary and experience columns.

The PDF report contains the SQL query outputs and analysis results. The original dataset is not included in this repository by default; add it to `data/raw/` only if you are permitted to share it.

## Project Workflow

1. Imported the HR dataset into MySQL.
2. Checked the dataset structure, missing values, and inconsistent values.
3. Cleaned and prepared the data for analysis.
4. Performed SQL-based exploratory data analysis.
5. Connected the prepared data to Power BI.
6. Built an interactive HR dashboard to present workforce and business insights.

## SQL Analysis

The SQL analysis covers the following 26 questions:

### Workforce overview
1. Total employee headcount
2. Average, minimum, and maximum employee age
3. Average employee experience
4. Average, minimum, and maximum salary
5. Overall attrition rate
6. Employee count by employment status
7. Employee headcount by country
8. Top five cities by employee headcount
9. Employee count by age band

### Workforce distribution
10. Headcount distribution by country and work mode
11. Headcount distribution by department and work mode
12. Headcount distribution by employment status and work mode
13. Department and job-title combinations with the largest headcount
14. Job-level distribution by department
15. Hiring trend by year and year-over-year growth

### Compensation analysis
16. Overall salary statistics, including minimum, maximum, quartiles, average, and standard deviation
17. Salary statistics by department
18. Salary spread and high-to-low salary ratio by job title and job level
19. Average salary by work mode within the same job title and job level
20. Average salary across experience groups
21. Top three earners in each department

### Performance and workforce insights
22. Performance-rating distribution
23. Average salary by job level and performance rating
24. Attrition rate by performance rating
25. Employees with comparatively high salaries and lower performance ratings
26. Country-city combinations with high average salary and employee headcount

## Key Findings

The following figures are taken from the SQL output report:

- Total employee records analyzed: **2,000,000**
- Average employee age: approximately **31.41 years**
- Average experience: approximately **6.47 years**
- Average salary: approximately **90,181**
- Overall attrition rate: approximately **10.32%**
- The United Kingdom has the highest employee headcount among the countries shown (**499,659**).
- The largest age group is **25–34**, with **1,288,038** employees.
- **Good** is the most common performance rating, representing approximately **50.12%** of records.
- The report shows hiring counts increasing over much of the period from 2009 to 2025.

*Note: Salary currency is not specified in the supplied report. Values are therefore shown without a currency symbol.*

## Repository Structure

```text
HR-Data-Analysis-MySQL-PowerBI/
│
├── data/
│   ├── raw/                  # Original dataset (not committed if large/restricted)
│   └── cleaned/              # Cleaned dataset (optional)
│
├── sql/
│   ├── 01_data_quality_checks.sql
│   ├── 02_data_cleaning.sql
│   └── 03_hr_eda_queries.sql
│
├── powerbi/
│   └── HR_Dashboard.pbix     # Power BI dashboard file
│
├── reports/
│   └── HR_Data_Analysis.pdf  # SQL output report
│
├── images/
│   └── dashboard.png         # Dashboard preview image
│
├── .gitignore
└── README.md
```

## Dashboard

Add a screenshot of your Power BI dashboard to `images/dashboard.png` and the Power BI file to `powerbi/HR_Dashboard.pbix`.

Once added, you can display the dashboard preview here:

```markdown
![HR Dashboard](images/dashboard.png)
```

## How to Use This Project

1. Clone or download this repository.
2. Import the permitted HR dataset into MySQL.
3. Run the SQL scripts in the order shown in the `sql/` folder.
4. Open the `.pbix` file in Power BI Desktop.
5. If required, update the data-source connection to your local MySQL database.
6. Refresh the dashboard to load the data.

## Project Objective

To use SQL and Power BI to turn raw HR data into meaningful insights that can support workforce planning, employee retention, compensation analysis, and HR decision-making.

---

**Created as a Data Analytics portfolio project using MySQL and Power BI.**
