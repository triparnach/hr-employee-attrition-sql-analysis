-- HR Employee Attrition Analysis (SQLite / DB Browser for SQLite)
-- The table name matches the DB Browser screenshots and includes a hyphen,
-- so it must remain double-quoted in queries.
-- Import the CSV into "HR-Employee" before running Q1–Q8 below.

CREATE TABLE IF NOT EXISTS "HR-Employee" (
    "Age" INTEGER,
    "Attrition" TEXT,
    "BusinessTravel" TEXT,
    "DailyRate" INTEGER,
    "Department" TEXT,
    "DistanceFromHome" INTEGER,
    "Education" INTEGER,
    "EducationField" TEXT,
    "EmployeeCount" INTEGER,
    "EmployeeNumber" INTEGER,
    "EnvironmentSatisfaction" INTEGER,
    "Gender" TEXT,
    "HourlyRate" INTEGER,
    "JobInvolvement" INTEGER,
    "JobLevel" INTEGER,
    "JobRole" TEXT,
    "JobSatisfaction" INTEGER,
    "MaritalStatus" TEXT,
    "MonthlyIncome" NUMERIC,
    "MonthlyRate" INTEGER,
    "NumCompaniesWorked" INTEGER,
    "Over18" TEXT,
    "OverTime" TEXT,
    "PercentSalaryHike" INTEGER,
    "PerformanceRating" INTEGER,
    "RelationshipSatisfaction" INTEGER,
    "StandardHours" INTEGER,
    "StockOptionLevel" INTEGER,
    "TotalWorkingYears" INTEGER,
    "TrainingTimesLastYear" INTEGER,
    "WorkLifeBalance" INTEGER,
    "YearsAtCompany" INTEGER,
    "YearsInCurrentRole" INTEGER,
    "YearsSinceLastPromotion" INTEGER,
    "YearsWithCurrManager" INTEGER
);

-- Q1. Overall company attrition
SELECT
    COUNT(*) AS total_employees,
    SUM(CASE WHEN UPPER(TRIM("Attrition")) = 'YES' THEN 1 ELSE 0 END) AS employees_left,
    ROUND(
        100.0 * SUM(CASE WHEN UPPER(TRIM("Attrition")) = 'YES' THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0),
        2
    ) AS attrition_rate_pct
FROM "HR-Employee";

-- Q2. Attrition by department (count and rate)
SELECT
    "Department" AS department,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN UPPER(TRIM("Attrition")) = 'YES' THEN 1 ELSE 0 END) AS employees_left,
    ROUND(
        100.0 * SUM(CASE WHEN UPPER(TRIM("Attrition")) = 'YES' THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0),
        2
    ) AS attrition_rate_pct
FROM "HR-Employee"
GROUP BY "Department"
ORDER BY employees_left DESC;

-- Q3. Attrition by overtime status
SELECT
    "OverTime" AS overtime_status,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN UPPER(TRIM("Attrition")) = 'YES' THEN 1 ELSE 0 END) AS employees_left,
    ROUND(
        100.0 * SUM(CASE WHEN UPPER(TRIM("Attrition")) = 'YES' THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0),
        2
    ) AS attrition_rate_pct
FROM "HR-Employee"
GROUP BY "OverTime"
ORDER BY "OverTime";

-- Q4. Attrition by monthly salary band
WITH salary_groups AS (
    SELECT
        CASE
            WHEN CAST("MonthlyIncome" AS REAL) < 3000 THEN 'Under 3k'
            WHEN CAST("MonthlyIncome" AS REAL) < 6000 THEN '3k-6k'
            WHEN CAST("MonthlyIncome" AS REAL) < 12000 THEN '6k-12k'
            ELSE '12k+'
        END AS salary_band,
        CASE
            WHEN CAST("MonthlyIncome" AS REAL) < 3000 THEN 1
            WHEN CAST("MonthlyIncome" AS REAL) < 6000 THEN 2
            WHEN CAST("MonthlyIncome" AS REAL) < 12000 THEN 3
            ELSE 4
        END AS band_order,
        "Attrition"
    FROM "HR-Employee"
)
SELECT
    salary_band,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN UPPER(TRIM("Attrition")) = 'YES' THEN 1 ELSE 0 END) AS employees_left,
    ROUND(
        100.0 * SUM(CASE WHEN UPPER(TRIM("Attrition")) = 'YES' THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0),
        2
    ) AS attrition_rate_pct
FROM salary_groups
GROUP BY salary_band, band_order
ORDER BY band_order;

-- Q5. Attrition by work-life balance rating (1 = Bad, 4 = Best)
SELECT
    CAST("WorkLifeBalance" AS INTEGER) AS work_life_balance_rating,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN UPPER(TRIM("Attrition")) = 'YES' THEN 1 ELSE 0 END) AS employees_left,
    ROUND(
        100.0 * SUM(CASE WHEN UPPER(TRIM("Attrition")) = 'YES' THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0),
        2
    ) AS attrition_rate_pct
FROM "HR-Employee"
GROUP BY CAST("WorkLifeBalance" AS INTEGER)
ORDER BY work_life_balance_rating;

-- Q6. Attrition by age group
WITH age_groups AS (
    SELECT
        CASE
            WHEN CAST("Age" AS INTEGER) < 25 THEN 'Under 25'
            WHEN CAST("Age" AS INTEGER) <= 35 THEN '25-35'
            WHEN CAST("Age" AS INTEGER) <= 45 THEN '35-45'
            ELSE 'Over 45'
        END AS age_group,
        CASE
            WHEN CAST("Age" AS INTEGER) < 25 THEN 1
            WHEN CAST("Age" AS INTEGER) <= 35 THEN 2
            WHEN CAST("Age" AS INTEGER) <= 45 THEN 3
            ELSE 4
        END AS group_order,
        "Attrition"
    FROM "HR-Employee"
)
SELECT
    age_group,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN UPPER(TRIM("Attrition")) = 'YES' THEN 1 ELSE 0 END) AS employees_left,
    ROUND(
        100.0 * SUM(CASE WHEN UPPER(TRIM("Attrition")) = 'YES' THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0),
        2
    ) AS attrition_rate_pct
FROM age_groups
GROUP BY age_group, group_order
ORDER BY group_order;

-- Q7. Attrition by years since last promotion
WITH promotion_groups AS (
    SELECT
        CASE
            WHEN CAST("YearsSinceLastPromotion" AS INTEGER) = 0 THEN 'Just promoted'
            WHEN CAST("YearsSinceLastPromotion" AS INTEGER) <= 2 THEN '1-2 years'
            WHEN CAST("YearsSinceLastPromotion" AS INTEGER) <= 5 THEN '3-5 years'
            ELSE 'Over 5 years'
        END AS promotion_gap,
        CASE
            WHEN CAST("YearsSinceLastPromotion" AS INTEGER) = 0 THEN 1
            WHEN CAST("YearsSinceLastPromotion" AS INTEGER) <= 2 THEN 2
            WHEN CAST("YearsSinceLastPromotion" AS INTEGER) <= 5 THEN 3
            ELSE 4
        END AS group_order,
        "Attrition"
    FROM "HR-Employee"
)
SELECT
    promotion_gap,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN UPPER(TRIM("Attrition")) = 'YES' THEN 1 ELSE 0 END) AS employees_left,
    ROUND(
        100.0 * SUM(CASE WHEN UPPER(TRIM("Attrition")) = 'YES' THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0),
        2
    ) AS attrition_rate_pct
FROM promotion_groups
GROUP BY promotion_gap, group_order
ORDER BY group_order;

-- Q8. Overtime employee groups by department and job role
-- Average income and promotion gap describe each group, not individual employees.
SELECT
    "Department" AS department,
    "JobRole" AS job_role,
    "OverTime" AS overtime_status,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN UPPER(TRIM("Attrition")) = 'YES' THEN 1 ELSE 0 END) AS employees_left,
    ROUND(
        100.0 * SUM(CASE WHEN UPPER(TRIM("Attrition")) = 'YES' THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0),
        2
    ) AS attrition_rate_pct,
    ROUND(AVG(CAST("MonthlyIncome" AS REAL)), 2) AS average_monthly_income,
    ROUND(AVG(CAST("YearsSinceLastPromotion" AS REAL)), 2) AS average_years_since_promotion
FROM "HR-Employee"
WHERE UPPER(TRIM("OverTime")) = 'YES'
GROUP BY "Department", "JobRole", "OverTime"
ORDER BY attrition_rate_pct DESC, total_employees DESC;
