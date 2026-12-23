# Executive Summary
## Banking Customer Retention Analytics

### 1. Business Objective

Customer attrition is a key challenge for financial institutions,
as losing existing customers can affect long-term customer relationships
and business performance.

This project analyzes a banking customer churn dataset containing
10,000 customer records to identify patterns associated with customer
attrition and explore opportunities to improve retention.

The analysis focuses on customer demographics, account activity,
product ownership, credit scores, and account balances.

### 2. Project Overview

**Dataset:** Churn_Modelling.csv

**Total Customers:** 10,000

**Churned Customers:** 2,037

**Overall Churn Rate:** 20.37%

**Tools Used:**
- Python (Pandas, Matplotlib, Seaborn)
- SQL (SQLite)
- Power BI (Power Query, DAX)

**Analytical Methods:**
- Exploratory Data Analysis (EDA)
- Customer Segmentation
- Churn Rate Analysis
- Correlation Analysis
- SQL Aggregations and Window Functions
- Interactive KPI Dashboard Development

### 3. Key Findings

#### Finding 1: Geographic Differences in Customer Churn

Germany has the highest customer churn rate at 32.44%,
compared to Spain (16.67%) and France (16.15%).

Germany accounts for 814 churned customers out of 2,509,
suggesting that retention patterns vary substantially across
geographic markets.

**Business Implication:**

Further investigation into customer engagement, product ownership,
and account characteristics in Germany may help explain the
higher observed churn rate.

#### Finding 2: Customer Age and Attrition

Customers aged 50–59 have the highest churn rate at 56.04%,
with 487 out of 869 customers leaving the bank.

However, customers aged 40–49 account for the largest number
of churned customers (806), representing approximately 39.6%
of total customer attrition.

**Business Implication:**

Retention analysis should consider both churn rates and the
absolute number of affected customers.

Further investigation of customer needs and account activity
may help identify actionable retention opportunities.

#### Finding 3: Customer Activity and Retention

Inactive customers have a churn rate of 26.85%,
compared to 14.27% for active customers.

This represents a difference of approximately
12.58 percentage points.

**Business Implication:**

Customer activity may serve as a useful indicator
for identifying potential retention risks.

The bank could investigate whether engagement initiatives,
such as account activity reminders or personalized communications,
are associated with improved retention.

#### Finding 4: Product Ownership and Churn Contribution

Customers holding two banking products have the lowest
churn rate at 7.58%.

Customers holding three or four products demonstrate
substantially higher churn rates of 82.71% and 100%,
respectively.

However, these groups contain relatively small customer
populations of 266 and 60 customers.

Single-product customers account for 1,409 churned customers,
representing 69.17% of total customer attrition.

**Business Implication:**

Single-product customers represent an important segment
for further retention analysis due to their contribution
to total customer attrition.

The unusually high churn rates among customers holding
three or four products warrant further investigation,
but product ownership alone should not be assumed
to cause customer churn.

#### Finding 5: Account Balance and Customer Attrition

Customers with account balances between 1 and 50K
have the highest churn rate at 34.67%.

However, this group contains only 75 customers.

The 100K–150K balance group accounts for the largest
number of churned customers (987), representing
approximately 48.5% of total attrition.

**Business Implication:**

Retention priorities should consider both churn rates
and the number of customers affected.

Additional analysis is needed to determine whether
account balances are associated with other factors
that may influence customer retention.

### 4. Business Recommendations

Based on the exploratory findings, the following actions
are recommended for further evaluation:

**1. Investigate High-Churn Customer Segments**

Conduct deeper analysis of geographic markets and
customer segments with elevated churn rates,
particularly Germany and customers aged 50–59.

**2. Monitor Customer Engagement**

Explore whether inactivity is an early indicator
of customer attrition.

Consider evaluating targeted engagement initiatives
through controlled experiments before broader implementation.

**3. Examine Single-Product Customer Retention**

Investigate customer needs, account usage,
and potential service gaps among single-product customers.

Evaluate whether personalized engagement strategies
could improve retention without assuming that
additional product ownership directly reduces churn.

**4. Prioritize Retention Opportunities by Business Impact**

Evaluate both churn rates and churn contribution
when identifying customer segments for further investigation.

Future prioritization should also consider customer value,
retention costs, and potential financial impact.

### 5. Limitations

This analysis is exploratory and identifies associations
rather than causal relationships.

The dataset does not provide sufficient information
to determine the underlying reasons customers leave.

Additionally:

- Customer activity and churn timing are not available
  to establish whether inactivity precedes attrition.
- Some customer segments contain relatively small samples.
- Financial impact cannot be estimated without customer
  profitability and retention cost data.
- Findings should not be generalized to all banking customers
  without additional validation.
- The dataset is used for portfolio demonstration and does
  not represent actual Capital One or JPMorgan Chase customers.

### 6. Conclusion

The analysis identifies meaningful differences in customer
churn across geographic markets, age groups, customer activity,
and product ownership.

In particular, customer inactivity and single-product ownership
emerge as useful areas for further retention investigation.

By combining Python-based exploratory analysis, SQL queries,
and an interactive Power BI dashboard, this project demonstrates
an end-to-end approach to translating customer data into
actionable business insights.

Future work could include multivariable churn modeling,
customer lifetime value analysis, and controlled testing
of retention strategies.
