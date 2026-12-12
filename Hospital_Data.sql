CREATE TABLE hospital (
    patient_id            VARCHAR(20),
    patient_age           INT,
    gender                VARCHAR(20),
    city                  VARCHAR(50),
    department            VARCHAR(50),
    admission_date        DATE,
    discharge_date        DATE,
    diagnosis             VARCHAR(100),
    doctor_name           VARCHAR(100),
    billing_amount_inr    INT,
    waiting_time_minutes  INT,
    admission_status      VARCHAR(20),
    payment_mode          VARCHAR(30),
    length_of_stay_days   INT,
    admission_month       VARCHAR(10),
    admission_year_month  VARCHAR(10),
    age_group             VARCHAR(20),
    waiting_category      VARCHAR(20),
    billing_per_stay_day  NUMERIC(10,2)
);

SELECT * FROM hospital;

SELECT COUNT(*) FROM hospital; 

SELECT COUNT(*) FROM hospital WHERE billing_per_stay_day IS NULL; 

SELECT * FROM hospital LIMIT 5;

SELECT COUNT(*) AS total_patients,
       SUM(billing_amount_inr) AS total_revenue,
       ROUND(AVG(billing_amount_inr), 0) AS avg_bill,
       ROUND(AVG(waiting_time_minutes), 1) AS avg_wait_min,
       ROUND(100.0 * COUNT(*) FILTER (WHERE admission_status ='Admitted') / COUNT(*), 1) AS admitted_pct
FROM hospital;

SELECT department,
       COUNT(*)AS patients,
       SUM(billing_amount_inr) AS total_revenue,
       ROUND(AVG(billing_amount_inr), 0) AS avg_bill
FROM hospital
GROUP BY department
ORDER BY total_revenue DESC;

SELECT diagnosis, COUNT(*) AS patients
FROM hospital
GROUP BY diagnosis
ORDER BY patients DESC
LIMIT 10;

SELECT admission_year_month AS month,
       COUNT(*) AS patients,
       SUM(billing_amount_inr) AS revenue
FROM hospital
GROUP BY admission_year_month
ORDER BY month;

SELECT department,
       ROUND(AVG(waiting_time_minutes), 1) AS avg_wait,
       RANK() OVER (ORDER BY AVG(waiting_time_minutes) DESC) AS wait_rank
FROM hospital
GROUP BY department;

SELECT admission_status,
       COUNT(*) AS patients,
       ROUND(AVG(billing_amount_inr), 0) AS avg_bill,
       ROUND(AVG(length_of_stay_days), 1) AS avg_stay_days
FROM hospital
GROUP BY admission_status;

SELECT age_group,
       COUNT(*) AS patients,
       ROUND(AVG(length_of_stay_days), 1) AS avg_stay
FROM hospital
WHERE admission_status = 'Admitted'
GROUP BY age_group
ORDER BY avg_stay DESC;

SELECT payment_mode,
       COUNT(*) AS patients,
       ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 1) AS share_pct
FROM hospital
GROUP BY payment_mode
ORDER BY patients DESC;

SELECT department,
       ROUND(100.0 * COUNT(*) FILTER (WHERE waiting_category = 'Long') / COUNT(*), 1) AS long_wait_pct
FROM hospital
GROUP BY department
ORDER BY long_wait_pct DESC;

SELECT department, ROUND(AVG(billing_amount_inr), 0) AS avg_bill
FROM hospital
GROUP BY department
HAVING AVG(billing_amount_inr) > (SELECT AVG(billing_amount_inr) FROM hospital)
ORDER BY avg_bill DESC;

WITH monthly AS (
    SELECT admission_year_month AS month, SUM(billing_amount_inr) AS revenue
    FROM hospital
    GROUP BY admission_year_month
)
SELECT month, revenue,
       LAG(revenue) OVER (ORDER BY month) AS prev_month,
       ROUND(100.0 * (revenue - LAG(revenue) OVER (ORDER BY month))
             / LAG(revenue) OVER (ORDER BY month), 1) AS change_pct
FROM monthly
ORDER BY month;

SELECT * FROM (
    SELECT department, doctor_name,
           SUM(billing_amount_inr) AS revenue,
           RANK() OVER (PARTITION BY department ORDER BY SUM(billing_amount_inr) DESC) AS rnk
    FROM hospital
    GROUP BY department, doctor_name
) t
WHERE rnk <= 3
ORDER BY department, rnk;



