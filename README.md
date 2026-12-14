# 🏥 Hospital Data Analysis
An end-to-end analysis of hospital patient records (Jan – Dec 2025) using **Excel**, **Python**, **PostgreSQL** and **Power BI**: from raw data cleaning to SQL analysis and an interactive 6-page dashboard.

## 🎯 Problem Statement
Which departments, diagnoses, cities and patient groups drive hospital revenue, how long do patients wait, and how do admissions and billing behave over the year?

## 📂 Dataset
- **1,000** patient records after cleaning (1,005 in the raw file), across **8 departments**, **33 diagnoses**, **17 doctors** and **4 payment modes**
- **Cities:** Bengaluru, Mysuru, Mangaluru, Hubballi, plus the categories "Other" and "Unknown"
- Period: **1 Jan 2025 – 31 Dec 2025** (admission dates; the last discharge is 10 Jan 2026)
- Currency: Indian Rupee (INR, ₹)
- Columns: patient ID, age, gender, city, department, admission date, discharge date, diagnosis, doctor name, billing amount, waiting time, admission status, payment mode, length of stay

## 🛠️ Tools Used
| Tool | Purpose |
|---|---|
| Excel | Data cleaning (Remove Duplicates, Go To Special, formulas) and a formula-driven dashboard |
| Python (pandas, matplotlib, seaborn) in Google Colab | Exploratory analysis and charts |
| PostgreSQL (pgAdmin) | Business analysis with SQL |
| Power BI | Interactive 6-page dashboard with DAX measures |
| GitHub | Version control and portfolio |

## 🧹 Data Cleaning (Excel)
- Checked missing values, duplicate rows and duplicate patient IDs
- Found **5 duplicate rows** and removed them (1,005 → 1,000 rows)
- Filled missing `Gender` (8), `City` (10) and `Diagnosis` (5) with **"Unknown"**
- Filled missing `Waiting_Time_Minutes` (6) with the **median of the same department**
- Validated the data: stay length matches the dates, no discharge before admission, outpatients have 0 stay days and admitted patients have more than 0, ages and bills are in realistic ranges (0 errors)
- Checked outliers with the IQR rule (13 in billing, 4 in waiting time) and **kept them**, since large hospital bills are normal
- Created new columns: `Admission_Month`, `Admission_Year_Month`, `Age_Group`, `Waiting_Category`, `Billing_Per_Stay_Day`

📊 Files: raw data [`Hospital_Data_Analysis_Dataset.csv`](Hospital_Data_Analysis_Dataset.csv) and cleaned data [`Hospital_Data_Cleaned.csv`](Hospital_Data_Cleaned.csv)

## 🐍 Python Analysis
- Loaded the cleaned CSV and checked data types and missing values
- Calculated KPIs and grouped results by department, city, age group, payment mode and month
- Created 10 charts, including billing by department, top diagnoses, monthly trends, waiting time and a correlation matrix

## 🗄️ SQL Analysis (PostgreSQL)
Queries answer questions such as:

- Revenue, patients and average bill by department
- Top diagnoses and payment mode share
- Monthly patients and revenue, and month-over-month change (`LAG`)
- Admitted vs outpatient comparison and stay length by age group
- Departments with an average bill above the hospital average (subquery)
- Top 3 doctors by revenue in each department (`RANK`, `PARTITION BY`)

📄 Queries: [`Hospital_Data.sql`](Hospital_Data.sql)

## 📈 Excel Dashboard

A dashboard sheet with 6 KPI cards, 8 charts and 9 insight lines that update automatically from formulas.

📁 File: [`Hospital_Dashboard.xlsx`](Hospital_Dashboard.xlsx)

## 📊 Power BI Dashboard

A 6-page dashboard with shared slicers (City, Department, Admission Status, Admission Date) and a top navigation menu.

![Overview](Hospital%20data%20dashboard%20picture%201.png)

| Page | What it shows |
|---|---|
| Overview | KPIs, patients by department, city, gender and age, monthly trend, revenue by payment mode |
| Department Analysis | Revenue, average bill, waiting time and diagnoses by department |
| City Analysis | Patients, revenue, waiting time and admitted vs outpatient by city |
| Patient Analysis | Age group, gender, length of stay and admission status |
| Revenue Analysis | Monthly revenue, payment mode, top diagnoses by revenue, bill vs length of stay |
| Trends | Monthly patients, revenue and waiting time, admitted vs outpatient by month |

**Department Analysis**

![Department Analysis](department_analysis.png)

**City Analysis**

![City Analysis](city_analysis.png)

**Patient Analysis**

![Patient Analysis](patient_analysis.png)

**Revenue Analysis**

![Revenue Analysis](revenue_analysis.png)

**Trends**

![Trends](trends.png)

📁 File: [`Hospital Data Dashboard.pbix`](Hospital%20Data%20Dashboard.pbix)

## 🔍 Key Findings
1. **Total revenue is about ₹80.4 lakh** (₹8,041,250) from **1,000 patients**, with an average bill of about **₹8,041**.
2. **Admitted patients drive the revenue.** They are 39.6% of patients (396) but bring in about **63.8%** of revenue. Their average bill (₹12,963) is about 2.7 times the outpatient average (₹4,814).
3. **Three departments earn about 55% of revenue:** Orthopedics (₹15.2 lakh), General Medicine (₹14.9 lakh) and Cardiology (₹14.5 lakh). Cardiology has the highest average bill (₹11,750), while General Medicine has the most patients (246). ENT has the lowest revenue (₹4.7 lakh).
4. **Long waits are a hospital-wide issue.** The average wait is 41.8 minutes, and **41.5% of patients waited more than 45 minutes**. ENT is longest (45.0 min), but every department is between 39 and 45 minutes.
5. **Bengaluru is the main market.** It has 535 patients (53.5%) and about 56% of revenue. Mysuru (161) and Mangaluru (101) follow.
6. **Seniors are the largest age group** (350 patients, 35%), followed by Middle Age (241). Average stay for admitted patients is about 7.5 days in every age group, with children slightly higher (8.6 days).
7. **Payments are digital-heavy.** UPI (33.8% of patients, 34.6% of revenue) and Card (30.8%) make up about 65% of payments, followed by Insurance (20.7%) and Cash (14.7%).
8. **Billing rises with length of stay** (correlation 0.86): the average bill grows from about ₹4,800 for same-day patients to about ₹19,300 for 13–14 day stays. Age and waiting time show almost no relationship with billing.
9. **Patient numbers are steady, with a July peak.** July was the busiest month (107 patients) and June the quietest (72). Revenue in the second half of the year was about **12% higher** than in the first half.
10. **Common diagnoses:** Fever (68), Viral Infection (66) and Diabetes (57) have the most patients, while Back Pain, Fracture and Fever bring in the most revenue.

## 💡 Recommendations
- **Reduce waiting times in every department.** Over 41% of patients wait more than 45 minutes, so review staffing and appointment scheduling, starting with ENT.
- **Protect inpatient capacity.** Admitted patients bring in most of the revenue, so bed availability matters.
- **Plan extra staff for busy months** such as July and August.
- **Expand services for seniors**, the largest patient group.
- **Keep digital payments (UPI and Card) easy to use**, since they are about two-thirds of payments.

## 📁 Project Structure
Hospital-Data-Analysis/
├── Hospital_Data_Analysis_Dataset.csv      # raw data
├── Hospital_Data_Cleaned.csv               # cleaned data
├── Hospital_Data.sql                       # PostgreSQL table and queries
├── Hospital_Dashboard.xlsx                 # Excel dashboard
├── Hospital Data Dashboard.pbix            # Power BI dashboard
├── Hospital data dashboard picture 1.png   # dashboard screenshot (Overview)
├── Hospital data dashboard picture 2.png   # dashboard screenshot
├── department_analysis.png                 # Power BI page screenshots
├── city_analysis.png
├── patient_analysis.png
├── revenue_analysis.png
├── trends.png
└── README.md
```

## ▶️ How to Reproduce
1. Download the files from this repository into one folder.
2. Clean the raw data in Excel using the steps above, or use `Hospital_Data_Cleaned.csv` directly.
3. **Python (Google Colab):** upload `Hospital_Data_Cleaned.csv` and load it with:
   ```python
   import pandas as pd
   df = pd.read_csv("Hospital_Data_Cleaned.csv", parse_dates=["Admission_Date", "Discharge_Date"])
   print(df.shape)   # (1000, 19)
   ```
4. **PostgreSQL:** run the `CREATE TABLE` statement in `Hospital_Data.sql`, import `Hospital_Data_Cleaned.csv` (pgAdmin: right-click the table → **Import/Export Data**, format `csv`, header `Yes`), check that `SELECT COUNT(*) FROM hospital;` returns 1000, then run the queries.
5. **Excel dashboard:** open `Hospital_Dashboard.xlsx` and go to the **Dashboard** sheet. All values are formulas on the `Cleaned_Data` sheet.
6. **Power BI:** open `Hospital Data Dashboard.pbix` in Power BI Desktop. If the data source path has changed, go to **Home → Transform data → Data source settings** and point it to your copy of `Hospital_Data_Cleaned.csv`.

## 🧠 What I Learned
- Cleaning data means checking quality, not just fixing errors. This dataset needed duplicate removal and careful handling of missing values, followed by validation checks.
- Choosing the right fill method matters: text gaps became "Unknown", while waiting times used the department median.
- Averages can mislead. Average stay is only meaningful for admitted patients, because outpatients count as 0 days.
- Sorting matters in time charts. Months must be sorted by calendar order, not by value, or a trend can look like a decline when it isn't.
- SQL window functions and CTEs are useful for ranking and growth analysis.

## 👤 Author
Kiran kumari panda

> This project uses a practice dataset for learning purposes. It does not contain real patient information.
