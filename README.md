# Hospital Data Analysis Project

An end-to-end data analysis project on one year (Jan–Dec 2025) of hospital patient records. The project covers data cleaning in **Excel**, exploratory analysis and charts in **Python**, business queries in **PostgreSQL**, and interactive dashboards in **Excel** and **Power BI**.
## Table of Contents
1. [Project Overview](#project-overview)
2. [Objectives](#objectives)
3. [Tools Used](#tools-used)
4. [Dataset](#dataset)
5. [Project Workflow](#project-workflow)
6. [Data Cleaning](#data-cleaning)
7. [Key Findings](#key-findings)
8. [Dashboards](#dashboards)
9. [Repository Structure](#repository-structure)
## Project Overview
Hospitals generate large amounts of data about patients, departments, billing and waiting times. This project analyses that data to answer practical questions such as:

- Which departments and diagnoses bring in the most patients and revenue?
- How long do patients wait, and is it a problem across the hospital?
- Who are the patients (age, gender, city), and how long do they stay?
- How do revenue and patient numbers change month by month?
## Objectives
- Clean a raw hospital dataset (remove duplicates, handle missing values, validate records).
- Calculate key performance indicators (KPIs) for patients, revenue, waiting time and length of stay.
- Find patterns by department, city, age group, payment mode and month.
- Present the results in interactive dashboards that a non-technical reader can use.
## Tools Used
| Tool | Purpose |
|---|---|
| Microsoft Excel | Data cleaning (formulas, Remove Duplicates, Go To Special) and a formula-driven dashboard |
| Python (Google Colab) | Exploratory analysis and charts with `pandas`, `matplotlib`, `seaborn` |
| PostgreSQL (pgAdmin) | Business queries using `GROUP BY`, window functions, CTEs and subqueries |
| Power BI Desktop | Interactive 6-page dashboard with DAX measures |
## Dataset
- **Records:** 1,000 patients (after cleaning)
- **Period:** 1 Jan 2025 – 31 Dec 2025
- **Cities:** Bengaluru, Mysuru, Mangaluru, Hubballi, Other, Unknown
- **Currency:** Indian Rupee (INR, ₹)
### Original columns
| Column | Description |
|---|---|
| `Patient_ID` | Unique patient identifier |
| `Patient_Age` | Age in years |
| `Gender` | Female, Male, Other or Unknown |
| `City` | Patient's city |
| `Department` | Hospital department (Orthopedics, Cardiology, ENT, etc.) |
| `Admission_Date` | Date of admission or visit |
| `Discharge_Date` | Date of discharge |
| `Diagnosis` | Medical diagnosis |
| `Doctor_Name` | Treating doctor |
| `Billing_Amount_INR` | Bill amount in rupees |
| `Waiting_Time_Minutes` | Waiting time before treatment |
| `Admission_Status` | Admitted or Outpatient |
| `Payment_Mode` | UPI, Card, Insurance or Cash |
| `Length_of_Stay_Days` | Days in hospital (0 for outpatients) |
### Columns added during analysis
| Column | Rule |
|---|---|
| `Admission_Month` | Month name of the admission date |
| `Admission_Year_Month` | Year and month (for example `2025-07`), sorts correctly |
| `Age_Group` | Child (<13), Teen (13–19), Adult (20–39), Middle Age (40–59), Senior (60+) |
| `Waiting_Category` | Short (≤15 min), Medium (16–45 min), Long (>45 min) |
| `Billing_Per_Stay_Day` | Billing ÷ length of stay (blank for outpatients) |
## Project Workflow
```
Raw data  →  Excel cleaning  →  Cleaned dataset  →  Python analysis
                                      │                   │
                                      ├──→ PostgreSQL queries
                                      ├──→ Excel dashboard
                                      └──→ Power BI dashboard

## Data Cleaning
Cleaning was done on the `Cleaning_Practice` sheet (1,005 rows):

| Step | Action | Result |
|---|---|---|
| 1 | Removed duplicate rows | 5 rows removed |
| 2 | Filled missing `Gender`, `City`, `Diagnosis` with "Unknown" | 8, 10 and 5 cells |
| 3 | Filled missing `Waiting_Time_Minutes` with the median of the same department | 6 cells |
| 4 | Validated stay length against the dates, discharge vs admission order, status vs stay days, age and billing ranges | 0 errors |
| 5 | Checked outliers with the IQR rule (kept, not removed) | 13 billing, 4 waiting time |
| 6 | Added the five helper columns above | — |

**Final result:** 1,000 rows, 0 missing values, 0 duplicates.

## Key Findings
| Metric | Value |
|---|---|
| Total patients | 1,000 |
| Total revenue | ₹80,41,250 (about ₹80.4 lakh) |
| Average bill | ₹8,041 |
| Average waiting time | 41.8 minutes |
| Admitted patients | 396 (39.6%) |
| Average stay (admitted patients) | 7.5 days |

1. **Admitted patients drive revenue.** They are 39.6% of patients but bring in about 63.8% of revenue. Their average bill (₹12,963) is about 2.7 times the outpatient average (₹4,814).
2. **Top departments by revenue:** Orthopedics, General Medicine and Cardiology. Cardiology has the highest average bill (₹11,750).
3. **Long waits are hospital-wide.** About 41.5% of patients waited more than 45 minutes. ENT has the longest average wait (45.0 minutes), but all departments are between 39 and 45 minutes.
4. **Bengaluru** accounts for 53.5% of patients.
5. **Seniors are the largest age group** (350 patients, 35%).
6. **UPI and Card** make up about 65% of payments.
7. **Billing rises with length of stay** (correlation 0.86). Age and waiting time show almost no relationship with billing.
8. **July was the busiest month** (107 patients) and **June the quietest** (72). Revenue in the second half of the year was about 12% higher than in the first half.
9. The most common diagnoses are Fever, Viral Infection, Diabetes, Acidity and Fracture.

## Dashboards
### Excel dashboard
`Hospital_Dashboard.xlsx` has a Dashboard sheet (6 KPI cards, 8 charts and 9 insight lines that update from formulas), a Summary_Tables sheet and the cleaned data.

### Power BI dashboard
Six pages with a shared header, slicers (City, Department, Admission Status, Admission Date) and a top navigation menu:

| Page | What it shows |
|---|---|
| Overview | KPIs, patients by department, city, gender and age, monthly trend, revenue by payment mode |
| Department Analysis | Revenue, average bill, waiting time and top diagnoses by department |
| City Analysis | Patients, revenue, waiting time and admitted vs outpatient by city |
| Patient Analysis | Age group, gender, length of stay and admission status |
| Revenue Analysis | Monthly revenue, payment mode, top diagnoses by revenue, bill vs length of stay |
| Trends | Monthly patients, revenue, waiting time and admitted vs outpatient |

## Repository Structure
```
hospital-data-analysis/
├── data/
│   ├── Hospital_Data_Analysis_Dataset.xlsx   # raw data, data dictionary, cleaning practice sheet
│   ├── Hospital_Data_Analysis_Dataset.csv    # raw data (CSV)
│   ├── Hospital_Data_Cleaned.xlsx            # cleaned data, cleaning log, data dictionary
│   └── Hospital_Data_Cleaned.csv             # cleaned data (use this for Python and SQL)
├── excel/
│   └── Hospital_Dashboard.xlsx               # Excel dashboard
├── python/
│   └── hospital_analysis.ipynb               # Google Colab notebook
├── sql/
│   └── hospital_queries.sql                  # PostgreSQL table and queries
├── powerbi/
│   └── Hospital_Data_Dashboard.pbix          # Power BI dashboard
├── images/                                   # graphs and charts
└── README.md
```

## How to Run
### Excel
Open `Hospital_Dashboard.xlsx` and go to the **Dashboard** sheet. All values are formulas on the `Cleaned_Data` sheet.

### Python (Google Colab)
```python
import pandas as pd

df = pd.read_csv("Hospital_Data_Cleaned.csv",
                 parse_dates=["Admission_Date", "Discharge_Date"])
print(df.shape)   # (1000, 19)
```
Upload `Hospital_Data_Cleaned.csv` to Colab, then run the notebook cells in order. Libraries: `pandas`, `matplotlib`, `seaborn`.

### PostgreSQL
1. Create the `hospital` table with the `CREATE TABLE` statement in `hospital_queries.sql`.
2. Import `Hospital_Data_Cleaned.csv` (pgAdmin: right-click the table, **Import/Export Data**, format `csv`, header `Yes`).
3. Check the import: `SELECT COUNT(*) FROM hospital;` should return 1000.
4. Run the analysis queries.

Example:
```sql
SELECT department,
       COUNT(*)                AS patients,
       SUM(billing_amount_inr) AS total_revenue
FROM hospital
GROUP BY department
ORDER BY total_revenue DESC;

### Power BI
Open `Hospital_Data_Dashboard.pbix` in Power BI Desktop. If the data source path has changed, go to **Home → Transform data → Data source settings** and point it to your copy of `Hospital_Data_Cleaned.csv`.

## Recommendations
- **Reduce waiting times** across all departments. Over 41% of patients wait more than 45 minutes, so look at staffing and appointment scheduling, starting with ENT.
- **Protect inpatient capacity.** Admitted patients bring in most of the revenue, so bed availability matters.
- **Plan for the busy months** (July and August) with extra staff.
- **Expand services for seniors**, who are the largest patient group.
- **Keep digital payments (UPI and Card) easy to use**, since they are about two-thirds of payments.

## Future Improvements
- Add a patient readmission and repeat-visit analysis.
- Build a model to predict length of stay or billing amount.
- Add doctor-level performance analysis.
- Connect Power BI directly to the PostgreSQL database.
- Test the same analysis on data from more than one year.

## Author
Kiran Kumari Panda

> This project uses a practice dataset for learning purposes. It does not contain real patient information.
