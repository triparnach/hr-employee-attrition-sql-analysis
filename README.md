# HR Employee Attrition Analysis (SQL)

This project uses SQLite to examine employee attrition in the HR employee dataset. The analysis covers the overall attrition rate, department and overtime patterns, pay, work-life balance, age, promotion timing, and higher-risk job-role groups.

## Project files

- `hr_attrition_analysis.sql` — table definition and the Q1–Q8 analysis queries.
- `FINDINGS.md` — detailed findings, supporting rates, and interpretation notes.
- `README.md` — project overview and the five headline findings.

## Data and setup

The SQL script expects the employee CSV to be loaded into a SQLite database table named `HR-Employee`. The hyphen in the table name is intentional; SQL queries quote it as `"HR-Employee"`.

To run the analysis in DB Browser for SQLite:

1. Open or create a SQLite database.
2. Import the HR employee CSV and keep its column headers. Name the table `HR-Employee`.
3. Open `hr_attrition_analysis.sql` in the Execute SQL tab and run the queries in order. If the table does not exist yet, the script creates an empty table with the expected columns; import the CSV data before running the analysis queries.

The source dataset is not included in this project folder. Numeric calculations cast imported values to numbers so they also work when a CSV import stores fields as text.

## Key findings

1. **Overall attrition:** 237 of 1,470 employees left, an attrition rate of **16.12%**.
2. **Overtime:** Attrition was **30.53%** for employees working overtime and **10.44%** for those who did not. Overtime is the strongest evident broad association in the supplied comparisons, but these grouped results do not prove it is the single causal driver.
3. **Department:** R&D had the most departures by count (**133**). Sales had the highest department attrition rate (**20.63%**, 92 of 446), followed by HR (19.05%) and R&D (13.84%).
4. **Salary and work-life balance:** Attrition was highest below 3k (**28.61%**) and lowest at 12k or more (**5.64%**), with similar rates in the middle salary bands. Work-life balance was not monotonic: rating 1 (“Bad”) had 31.25% attrition, while ratings 2–4 ranged from 14.22% to 17.65%. Salary shows a clearer pattern across its bands, but these grouped comparisons cannot establish which factor matters more causally.
5. **Highest-risk observed role/overtime group:** Sales Representatives working overtime had **66.67%** attrition among 24 employees. The group’s average salary was 2,513 and average time since promotion was 1.0 years. This describes an aggregate group, not an individual prediction.

See [FINDINGS.md](FINDINGS.md) for the complete supporting age and promotion results and the interpretation caveats.
