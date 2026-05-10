# WorkforceIQ — HR Attrition & Workforce Strategy Platform

> *Helping HR transition from reactive reporting to proactive workforce intelligence.*

**Built by Swarnadeep Chatterjee** · MBA Candidate, University of Louisville · Data & Business Analytics

[![SQL](https://img.shields.io/badge/SQL-SQLite-blue?style=flat-square)](https://sqlitebrowser.org/)
[![Excel](https://img.shields.io/badge/Excel-Advanced-green?style=flat-square)](https://microsoft.com/excel)
[![PowerBI](https://img.shields.io/badge/Power%20BI-Dashboard-yellow?style=flat-square)](https://powerbi.microsoft.com/)
[![Status](https://img.shields.io/badge/Status-Complete-brightgreen?style=flat-square)]()

---

## The Business Problem

Companies lose **$10,000–$50,000 per employee who quits** — yet most HR teams have no analytics system to predict, measure, or prevent it.

WorkforceIQ solves this by building a full end-to-end workforce intelligence pipeline:
- **Who** is most likely to leave (flight risk scoring)
- **Why** they are leaving (exit reason analysis)
- **What it costs** (turnover cost quantification)
- **What to do** (data-driven executive recommendations)

---

## Architecture

```
Raw HR Data
    │
    ▼
SQL Database (SQLite)
├── Schema design & relationships
├── Mock HR dataset (50 employees, 9 departments)
├── Data governance checks (missing values, duplicates, anomalies)
├── Audit log table
└── 15+ business queries (CTEs, window functions, subqueries)
    │
    ▼
Excel Analysis Layer
├── Power Query data import
├── Pivot table analysis
├── Cost-of-turnover calculator
├── Scenario / sensitivity model
└── Department scorecards (conditional formatting)
    │
    ▼
Power BI Dashboard
├── Workforce Overview page
├── Attrition Deep Dive page
└── Cost & Risk Intelligence page
    │
    ▼
Executive Deliverables
├── 1-page Executive Summary (Word)
├── 5-slide Stakeholder Deck (PowerPoint)
└── Business Recommendations & ROI analysis
```

---

## Key Insights

> These are real findings from the SQL analysis — ready as interview talking points.

| # | Insight | Finding |
|---|---------|---------|
| 1 | **Overall attrition rate** | 28% — nearly 2× the industry average of ~15% |
| 2 | **Highest risk department** | Customer Support at 60% attrition |
| 3 | **Total turnover cost** | $142,800 across 14 exits |
| 4 | **Avg cost per exit** | $10,200 in replacement costs |
| 5 | **When people leave** | 78.6% of all exits happen within the first year |
| 6 | **Overtime impact** | 52% attrition for overtime staff vs 7% without overtime |
| 7 | **#1 exit reason** | Salary dissatisfaction (28.6% of exits) |
| 8 | **Headcount gap** | Customer Support is 11% filled — 16 open positions unfilled |
| 9 | **Savings potential** | 30% attrition reduction = $42,840 saved annually |

---

## Executive Recommendations

**Priority 1 — Immediate Actions**
- Salary audit for all employees below band median in Sales and Customer Support
- Estimated intervention cost: ~$18,000. Estimated exit savings: ~$60,000

**Priority 2 — Short Term (30–60 days)**
- Cap overtime to <10% of workforce. Non-overtime attrition is 7% vs 52%
- Launch 90-day onboarding buddy program. 78.6% of exits happen in year one

**Priority 3 — Strategic (Quarterly)**
- Deploy WorkforceIQ dashboard for monthly attrition KPI tracking
- Set department-level attrition targets with accountability to HR Director

**ROI Summary:**

| Scenario | Exits Prevented | Annual Savings |
|----------|----------------|----------------|
| 10% attrition reduction | ~1–2 | $14,280 |
| 20% attrition reduction | ~3 | $28,560 |
| 30% attrition reduction | ~4 | **$42,840** |

---

## Data Dictionary

| Term | Definition |
|------|-----------|
| **Attrition Rate** | Percentage of employees who left in a given period: (Exits ÷ Total Employees) × 100 |
| **Flight Risk Score** | Composite score (0–8) based on satisfaction, salary gap, overtime, and tenure. Higher = more at risk |
| **Cost of Turnover** | Total replacement cost per exit including recruiting, onboarding, and productivity loss |
| **Retention ROI** | Net savings from reducing attrition minus cost of retention interventions (e.g., bonuses) |
| **Tenure Cohort** | Grouping of employees by length of service at time of exit (e.g., Under 1 Year, 1–2 Years) |
| **Salary Band** | Defined min/median/max salary range for each job level (Junior, Mid, Senior, Lead, Director) |

---

## SQL Queries Included

| Query | Business Question |
|-------|-------------------|
| Q1 | Attrition rate by department |
| Q2 | Exit reason breakdown |
| Q3 | Total turnover cost by department |
| Q4 | Flight risk scoring for active employees |
| Q5 | Salary equity analysis (vs band median) |
| Q6 | Tenure cohort analysis |
| Q7 | Headcount vs budget by department |
| Q8 | Satisfaction & performance by department |
| Q9 | Overtime impact on attrition |
| Q10 | Gender pay gap analysis |
| Q11 | CTE — High risk department summary |
| Q12 | Window function — Salary rank within department |
| Q13 | Monthly attrition trend (cumulative) |
| Q14 | Retention ROI calculator |
| Q15 | Executive summary view |

---

## Tech Stack

| Layer | Tool | Purpose |
|-------|------|---------|
| Database | SQLite (DB Browser) | Schema, data storage, queries |
| Analysis | Microsoft Excel | Pivot tables, scenario modeling, scorecards |
| BI Dashboard | Power BI / HTML | Interactive executive dashboard |
| Documents | Microsoft Word | Executive summary |
| Presentation | Microsoft PowerPoint | Stakeholder deck |
| Version Control | GitHub | Portfolio hosting |

---

## Repository Structure

```
WorkforceIQ/
│
├── SQL/
│   ├── 01_schema.sql            ← Table definitions and relationships
│   ├── 02_mock_data.sql         ← 50 employees, 9 departments, 14 exits
│   ├── 03_audit_log.sql         ← Governance tracking
│   ├── 04_governance.sql        ← Data quality checks
│   └── 05_business_queries.sql  ← 15 analytical queries
│
├── Excel/
│   └── WorkforceIQ_Analysis.xlsx
│       ├── employees            ← Raw data (Power Query import)
│       ├── departments          ← Reference data
│       ├── salary_bands         ← Band definitions
│       ├── attrition_records    ← 14 exit records
│       ├── Executive Summary    ← KPI dashboard
│       ├── Dept Analysis        ← Attrition chart + risk levels
│       ├── Scenario Model       ← Interactive ROI calculator
│       └── Dept Scorecard       ← Risk + action required
│
├── Dashboard/
│   └── WorkforceIQ_Dashboard.html  ← Interactive 3-page BI dashboard
│
├── Deliverables/
│   ├── WorkforceIQ_Executive_Summary.docx  ← 1-page summary
│   └── WorkforceIQ_Stakeholder_Deck.pptx  ← 5-slide presentation
│
└── README.md
```

---

## Limitations & Future Improvements

- Uses **simulated HR data** (50 employees). Results are directional, not representative of a real organization
- **Forecasting is trend-based**, not statistically predictive — no regression or ML modeling applied
- **External labor market factors** (industry benchmarks, regional salary data) not incorporated
- Future versions could integrate:
  - Real-time HRIS data feeds (Workday, BambooHR)
  - Employee engagement survey data
  - Logistic regression for attrition probability scoring
  - Natural language processing on exit interview text

---

## About the Author

**Swarnadeep Chatterjee**
MBA Candidate (2026) · University of Louisville
B.Tech in Computer Science (AI/ML) · Techno India University

Experienced in data analytics, ETL pipelines, HR operations, and business intelligence.
Targeting Data Analyst, Business Analyst, and Consulting roles in the US and European markets.

- 📧 swarnadeepchatterjee19@gmail.com
- 💼 [linkedin.com/in/swarnadeepchatterjee02](https://linkedin.com/in/swarnadeepchatterjee02)
- 🖥️ [github.com/swarnadeepchatterjee02-glitch](https://github.com/swarnadeepchatterjee02-glitch)

---

*WorkforceIQ · May 2026 · Built as a portfolio project to demonstrate end-to-end business analytics capability*
