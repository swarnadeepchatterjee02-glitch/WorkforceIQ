-- WorkforceIQ: 15 Business Queries

-- Q1: Attrition Rate by Department
SELECT d.department_name,
    COUNT(e.employee_id) AS total_employees,
    SUM(CASE WHEN e.status='Resigned' THEN 1 ELSE 0 END) AS total_exits,
    ROUND(SUM(CASE WHEN e.status='Resigned' THEN 1 ELSE 0 END)*100.0/COUNT(e.employee_id),1) AS attrition_rate_pct
FROM employees e JOIN departments d ON e.department_id=d.department_id
GROUP BY d.department_name ORDER BY attrition_rate_pct DESC;

-- Q2: Exit Reason Breakdown
SELECT exit_reason, COUNT(*) AS total_exits,
    ROUND(COUNT(*)*100.0/(SELECT COUNT(*) FROM attrition_records),1) AS percentage
FROM attrition_records GROUP BY exit_reason ORDER BY total_exits DESC;

-- Q3: Turnover Cost by Department
SELECT d.department_name, COUNT(ar.attrition_id) AS total_exits,
    SUM(ar.replacement_cost) AS total_turnover_cost,
    ROUND(AVG(ar.replacement_cost)) AS avg_cost_per_exit
FROM attrition_records ar
JOIN employees e ON ar.employee_id=e.employee_id
JOIN departments d ON e.department_id=d.department_id
GROUP BY d.department_name ORDER BY total_turnover_cost DESC;

-- Q4: Flight Risk Score
SELECT e.employee_id, e.first_name||' '||e.last_name AS employee_name,
    d.department_name, e.monthly_salary, s.salary_median, e.satisfaction_score,
    (CASE WHEN e.satisfaction_score<=2 THEN 3 WHEN e.satisfaction_score=3 THEN 1 ELSE 0 END
   + CASE WHEN e.monthly_salary<s.salary_median THEN 2 ELSE 0 END
   + CASE WHEN e.overtime_flag='Yes' THEN 1 ELSE 0 END
   + CASE WHEN (julianday('now')-julianday(e.hire_date))/365.25<2 THEN 2 ELSE 0 END
    ) AS flight_risk_score
FROM employees e
JOIN departments d ON e.department_id=d.department_id
JOIN salary_bands s ON e.band_id=s.band_id
WHERE e.status='Active' ORDER BY flight_risk_score DESC LIMIT 10;

-- Q5: Salary Equity Analysis
SELECT e.first_name||' '||e.last_name AS employee_name, d.department_name,
    e.monthly_salary, s.salary_median,
    ROUND(e.monthly_salary-s.salary_median,0) AS gap_from_median,
    CASE WHEN e.monthly_salary<s.salary_median*0.85 THEN 'HIGH RISK - Underpaid'
         WHEN e.monthly_salary<s.salary_median THEN 'MODERATE - Below Median'
         ELSE 'FAIR - At or Above Median' END AS salary_equity_status
FROM employees e
JOIN departments d ON e.department_id=d.department_id
JOIN salary_bands s ON e.band_id=s.band_id
WHERE e.status='Active' ORDER BY gap_from_median ASC;

-- Q6: Tenure Cohort Analysis
SELECT CASE
    WHEN ROUND((julianday(ar.exit_date)-julianday(e.hire_date))/365.25,1)<1 THEN 'Under 1 Year'
    WHEN ROUND((julianday(ar.exit_date)-julianday(e.hire_date))/365.25,1)<2 THEN '1-2 Years'
    ELSE 'Over 2 Years' END AS tenure_at_exit,
    COUNT(*) AS total_exits,
    ROUND(COUNT(*)*100.0/(SELECT COUNT(*) FROM attrition_records),1) AS percentage
FROM attrition_records ar JOIN employees e ON ar.employee_id=e.employee_id
GROUP BY tenure_at_exit ORDER BY total_exits DESC;

-- Q7: Headcount vs Budget
SELECT d.department_name, d.headcount_budget,
    COUNT(CASE WHEN e.status='Active' THEN 1 END) AS current_headcount,
    d.headcount_budget-COUNT(CASE WHEN e.status='Active' THEN 1 END) AS open_positions,
    ROUND(COUNT(CASE WHEN e.status='Active' THEN 1 END)*100.0/d.headcount_budget,1) AS fill_rate_pct
FROM departments d LEFT JOIN employees e ON d.department_id=e.department_id
GROUP BY d.department_name ORDER BY fill_rate_pct ASC;

-- Q8: Satisfaction by Department
SELECT d.department_name,
    ROUND(AVG(e.satisfaction_score),2) AS avg_satisfaction,
    ROUND(AVG(e.work_life_balance),2) AS avg_work_life_balance,
    ROUND(AVG(e.performance_score),2) AS avg_performance,
    CASE WHEN AVG(e.satisfaction_score)<2.5 THEN 'CRITICAL'
         WHEN AVG(e.satisfaction_score)<3.5 THEN 'AT RISK' ELSE 'HEALTHY' END AS engagement_status
FROM employees e JOIN departments d ON e.department_id=d.department_id
WHERE e.status='Active' GROUP BY d.department_name ORDER BY avg_satisfaction ASC;

-- Q9: Overtime Impact
SELECT e.overtime_flag, COUNT(e.employee_id) AS total_employees,
    SUM(CASE WHEN e.status='Resigned' THEN 1 ELSE 0 END) AS total_exits,
    ROUND(SUM(CASE WHEN e.status='Resigned' THEN 1 ELSE 0 END)*100.0/COUNT(e.employee_id),1) AS attrition_rate_pct
FROM employees e GROUP BY e.overtime_flag ORDER BY attrition_rate_pct DESC;

-- Q10: Gender Pay Gap
SELECT d.department_name, e.gender,
    ROUND(AVG(e.monthly_salary),0) AS avg_salary, COUNT(e.employee_id) AS headcount
FROM employees e JOIN departments d ON e.department_id=d.department_id
WHERE e.status='Active' GROUP BY d.department_name, e.gender ORDER BY d.department_name, e.gender;

-- Q11: CTE High Risk Summary
WITH dept_attrition AS (
    SELECT d.department_name, COUNT(e.employee_id) AS total_employees,
        SUM(CASE WHEN e.status='Resigned' THEN 1 ELSE 0 END) AS exits,
        ROUND(AVG(e.satisfaction_score),2) AS avg_satisfaction,
        SUM(CASE WHEN e.overtime_flag='Yes' THEN 1 ELSE 0 END) AS overtime_count
    FROM employees e JOIN departments d ON e.department_id=d.department_id GROUP BY d.department_name
),
dept_costs AS (
    SELECT d.department_name, COALESCE(SUM(ar.replacement_cost),0) AS total_cost
    FROM departments d LEFT JOIN employees e ON d.department_id=e.department_id
    LEFT JOIN attrition_records ar ON e.employee_id=ar.employee_id GROUP BY d.department_name
)
SELECT a.department_name, a.total_employees, a.exits,
    ROUND(a.exits*100.0/a.total_employees,1) AS attrition_pct,
    a.avg_satisfaction, a.overtime_count, c.total_cost,
    CASE WHEN a.exits*100.0/a.total_employees>40 THEN 'HIGH RISK'
         WHEN a.exits*100.0/a.total_employees>20 THEN 'MODERATE RISK'
         ELSE 'LOW RISK' END AS risk_level
FROM dept_attrition a JOIN dept_costs c ON a.department_name=c.department_name
ORDER BY attrition_pct DESC;

-- Q12: Window Function Salary Rank
SELECT e.first_name||' '||e.last_name AS employee_name, d.department_name,
    e.monthly_salary,
    RANK() OVER (PARTITION BY d.department_name ORDER BY e.monthly_salary DESC) AS salary_rank_in_dept,
    ROUND(e.monthly_salary-AVG(e.monthly_salary) OVER (PARTITION BY d.department_name),0) AS diff_from_dept_avg
FROM employees e JOIN departments d ON e.department_id=d.department_id
WHERE e.status='Active' ORDER BY d.department_name, salary_rank_in_dept;

-- Q13: Monthly Attrition Trend
SELECT strftime('%Y-%m',ar.exit_date) AS exit_month,
    COUNT(ar.attrition_id) AS exits_that_month,
    SUM(ar.replacement_cost) AS cost_that_month,
    SUM(COUNT(ar.attrition_id)) OVER (ORDER BY strftime('%Y-%m',ar.exit_date)) AS cumulative_exits,
    SUM(SUM(ar.replacement_cost)) OVER (ORDER BY strftime('%Y-%m',ar.exit_date)) AS cumulative_cost
FROM attrition_records ar GROUP BY exit_month ORDER BY exit_month;

-- Q14: Retention ROI Calculator
WITH current_stats AS (
    SELECT COUNT(*) AS total_exits, SUM(replacement_cost) AS total_cost,
        AVG(replacement_cost) AS avg_cost_per_exit FROM attrition_records
)
SELECT total_exits, ROUND(total_cost,0) AS current_total_cost,
    ROUND(avg_cost_per_exit,0) AS avg_cost_per_exit,
    ROUND(total_cost*0.10,0) AS savings_at_10pct,
    ROUND(total_cost*0.20,0) AS savings_at_20pct,
    ROUND(total_cost*0.30,0) AS savings_at_30pct
FROM current_stats;

-- Q15: Executive Summary
SELECT 'Total Employees' AS metric, COUNT(*) AS value FROM employees
UNION ALL SELECT 'Active Employees', COUNT(*) FROM employees WHERE status='Active'
UNION ALL SELECT 'Total Exits', COUNT(*) FROM attrition_records
UNION ALL SELECT 'Overall Attrition Rate %',
    ROUND((SELECT COUNT(*) FROM attrition_records)*100.0/COUNT(*),1) FROM employees
UNION ALL SELECT 'Total Turnover Cost $', ROUND(SUM(replacement_cost),0) FROM attrition_records
UNION ALL SELECT 'Avg Cost Per Exit $', ROUND(AVG(replacement_cost),0) FROM attrition_records;
