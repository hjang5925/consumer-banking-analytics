# Banking Customer Retention Analytics

### SQL | Python | Power BI | Business Analytics

An end-to-end banking analytics project focused on understanding customer churn, identifying retention patterns, and translating data into actionable business insights.

## Project Overview

Customer retention is an important challenge for financial institutions. Understanding which customer segments experience higher attrition can help banks identify potential opportunities to improve engagement and retention strategies.

This project analyzes a banking customer churn dataset containing **10,000 customer records**.

The analysis combines Python-based exploratory data analysis, SQL queries, and an interactive Power BI dashboard to examine customer attrition across demographics, account activity, product ownership, credit scores, and account balances.

### Business Questions

1. Which customer segments experience the highest churn rates?
2. How does customer activity relate to retention?
3. Does product ownership influence customer churn?
4. Which customer segments contribute most to overall attrition?
5. How can banks use these findings to inform retention strategies?

---

## Tools & Technologies

| Tool | Application |
|------|-------------|
| Python | Data cleaning, exploratory analysis, customer segmentation |
| Pandas | Data manipulation and aggregation |
| Matplotlib & Seaborn | Data visualization and correlation analysis |
| SQLite | Database management and SQL analysis |
| SQL | Aggregations, CASE WHEN, CTEs, window functions |
| Power BI | Interactive dashboard development |
| Power Query | Data transformation and feature creation |
| DAX | KPI measures and dynamic calculations |

---

## Dataset

**Dataset:** Banking Customer Churn Prediction (`Churn_Modelling.csv`)

**Records:** 10,000 customers

**Target Variable:** `Exited`

- `0` = Retained Customer
- `1` = Churned Customer

### Key Features

- Customer demographics: Age, Gender, Geography
- Financial attributes: CreditScore, Balance, EstimatedSalary
- Account characteristics: Tenure, NumOfProducts, HasCrCard
- Customer engagement: IsActiveMember

The dataset is used for educational and portfolio demonstration purposes and does not represent actual customer data from Capital One, JPMorgan Chase, or Goldman Sachs.

---

## Project Workflow

### 1. Data Preparation

- Imported and inspected the dataset using Python and Pandas.
- Reviewed data types and descriptive statistics.
- Removed unnecessary identifier columns from the analytical dataset.
- Created age, credit score, and account balance segments.

### 2. Exploratory Data Analysis

Analyzed customer churn across:

- Geography
- Gender
- Active membership
- Number of banking products
- Age groups
- Credit score groups
- Account balance groups

Conducted correlation analysis to examine linear relationships between numerical customer attributes and churn.

### 3. SQL Analysis

Created a SQLite database and performed SQL-based analysis using:

- `SELECT`, `COUNT`, `SUM`, `AVG`
- `GROUP BY`, `ORDER BY`
- `CASE WHEN`
- Common Table Expressions (CTEs)
- Window Functions

SQL queries were used to calculate churn rates, compare customer segments, and measure each product ownership group's contribution to total customer attrition.

### 4. Power BI Dashboard

Developed an interactive customer retention dashboard featuring:

**Key Performance Indicators**
- Total Customers
- Churned Customers
- Overall Churn Rate
- Active Customer Churn Rate

**Visualizations**
- Churn Rate by Geography
- Churn Rate by Age Group
- Churn Rate by Number of Products
- Churn Contribution by Number of Products
- Churn Rate by Active Membership

**Interactive Filters**
- Geography
- Gender
- Age Group

---

## Dashboard Preview

![Banking Customer Retention Dashboard](dashboard/dashboard_screenshot.png)

The Power BI dashboard allows users to explore customer churn patterns across different customer segments.

---

## Key Findings

| Metric | Finding |
|--------|---------|
| Overall Churn Rate | 20.37% |
| Highest Geographic Churn | Germany (32.44%) |
| Highest Age-Group Churn | Ages 50–59 (56.04%) |
| Inactive Customer Churn | 26.85% |
| Active Customer Churn | 14.27% |
| Lowest Product-Based Churn | Two products (7.58%) |
| Largest Churn Contribution | Single-product customers (69.17%) |

### Business Insights

**1. Customer engagement is associated with retention.**

Inactive customers demonstrate higher churn rates than active customers, suggesting that engagement may be a useful indicator for further retention analysis.

**2. Churn rates vary substantially across customer segments.**

Germany and customers aged 50–59 exhibit elevated churn rates, highlighting opportunities for deeper investigation.

**3. High churn rates do not necessarily indicate the greatest contribution to total attrition.**

Although customers holding four products have a 100% churn rate in this dataset, they represent only 2.95% of churned customers.

In contrast, single-product customers account for 69.17% of total attrition.

---

## Business Recommendations

Based on the exploratory findings:

1. **Investigate high-churn segments:** Examine customer characteristics and account activity in markets and segments with elevated churn rates.

2. **Evaluate customer engagement initiatives:** Explore whether targeted communications or engagement programs could help address inactivity-related retention risks.

3. **Analyze single-product customers:** Investigate potential retention opportunities among customers holding only one banking product.

4. **Prioritize based on business impact:** Consider both churn rates and total churn contribution when identifying customer segments for further analysis.

These recommendations are exploratory and require additional validation before implementation.

---

## Project Structure

```text
bank_customer_retention_analytics/
│
├── data/
│   └── Churn_Modelling.csv
│
├── notebook/
│   └── churn_analysis.ipynb
│
├── sql/
│   ├── banking.db
│   └── churn_queries.sql
│
├── dashboard/
│   ├── banking_customer_retention_dashboard.pbix
│   └── dashboard_screenshot.png
│
├── executive_summary.md
└── README.md
```

---

## Project Deliverables

- [Python Exploratory Data Analysis](notebook/churn_analysis.ipynb)
- [SQL Analysis Queries](sql/churn_queries.sql)
- [Power BI Dashboard](dashboard/banking_customer_retention_dashboard.pbix)
- [Executive Summary](executive_summary.md)

---

## Limitations & Future Improvements

This project identifies associations rather than causal relationships.

The dataset does not provide sufficient information to determine why individual customers leave or whether proposed retention initiatives would be effective.

Potential future improvements include:

- Multivariable churn prediction modeling
- Customer lifetime value analysis
- Cohort-based retention analysis using appropriate longitudinal data
- Evaluation of retention strategies through controlled experiments

---

## Project Purpose

This project demonstrates the application of SQL, Python, and Power BI to analyze consumer banking data, develop business performance metrics, and communicate data-driven insights to support business decision-making.
