# Subscription Churn Analysis

## Overview
This project contains a data analysis of customer subscription churn using SQL. It explores the popular Telco Customer Churn dataset to identify trends, calculate churn rates across different customer segments, and define risk segments based on subscription features.

## Project Structure
The repository is structured as follows:

*   **`Dataset/`**
    *   `WA_Fn-UseC_-Telco-Customer-Churn.csv`: The raw dataset containing customer information, services signed up for, account details, and churn status.
*   **`SQL Analysis/`**
    *   `SQL Table Creation Queries.sql`: Contains the DDL (Data Definition Language) query to create the `customer_churn` table and define the schema for importing the CSV data.
    *   `SQL Queries.sql`: Contains various SQL queries used to analyze the data and extract insights.

## Analysis Highlights
The `SQL Queries.sql` file includes queries that address the following key areas:

1.  **Monthly Churn Rate by Tenure Group:** Categorizes customers into tenure buckets (0-12, 13-24, 25-48, 49+ months) and calculates the churn rate percentage for each group.
2.  **Churned vs Retained Customer Comparison:** Compares the monthly bills of churned and retained customers who have the same contract type.
3.  **Churn Risk Segmentation:** Identifies "High Risk" customers based on specific criteria (e.g., tenure < 6 months, month-to-month contract, and no tech support).
4.  **Signup Date Approximation:** Calculates an approximate signup date using the customer's tenure and the current date.
5.  **Churn Rank by Payment Method:** Ranks different payment methods based on the total number of churned customers.

## Getting Started
To run this analysis locally:

1.  Set up a relational database (e.g., PostgreSQL, MySQL, etc.).
2.  Execute the query in `SQL Analysis/SQL Table Creation Queries.sql` to create the table structure.
3.  Import the data from `Dataset/WA_Fn-UseC_-Telco-Customer-Churn.csv` into the newly created `customer_churn` table.
4.  Run the queries in `SQL Analysis/SQL Queries.sql` to view the analysis results.

## Business Insights

### 1. Early-Tenure Customers Are the Highest Churn Risk
The churn rate analysis by tenure group reveals that customers in the **0–12 month** bucket have the highest churn rate compared to longer-tenured segments. This indicates that the first year of a subscription is the most critical retention window. Customers who fail to find value early are significantly more likely to leave before becoming long-term subscribers.

### 2. Churned Customers Pay Comparable or Higher Monthly Bills Than Retained Customers
By comparing monthly charges of churned versus retained customers within the **same contract type**, the analysis shows that price alone does not drive retention. Churned customers often paid similar (or even higher) monthly charges as their retained counterparts — suggesting that **perceived value, not pricing**, is the primary churn driver.

### 3. Month-to-Month Contracts With No Tech Support Are a High-Risk Profile
The churn risk segmentation query identifies a clear **"High Risk"** customer profile:
- Tenure **< 6 months**
- Contract type: **Month-to-month**
- Tech Support: **No**

Customers matching all three criteria are classified as High Risk. This segment represents the customers most likely to churn next and should be prioritized for proactive retention campaigns, onboarding support, and tech assistance outreach.

### 4. Electronic Check Is the Top Payment Method Among Churned Customers
The payment method churn ranking reveals that customers paying via **Electronic Check** have the highest number of churned users. This may indicate a correlation between payment method preference and lower engagement or lower commitment to the service. Encouraging customers to switch to auto-pay methods (credit card or bank transfer) could indirectly support retention.

### 5. Signup Date Approximation Enables Cohort-Level Retention Analysis
By back-calculating approximate signup dates from customer tenure values, the analysis enables potential **cohort analysis** — tracking how different groups of customers acquired at different time periods behave over their lifecycle. This is a foundational step toward building time-based churn prediction models.

---

## Conclusion

This SQL-driven Subscription Churn Analysis of the **Telco Customer Churn** dataset uncovers several actionable patterns:

- **Tenure is the strongest churn predictor** — customers in their first 12 months are the most vulnerable, making early engagement programs essential.
- **Month-to-month contracts combined with no tech support** represent the highest-risk customer profile, demanding immediate and targeted retention intervention.
- **Monthly charges alone do not explain churn** — churned and retained customers often carry similar billing amounts under the same contract, pointing to service experience and support quality as the real differentiators.
- **Electronic check users churn the most** — nudging customers toward auto-pay options could be a low-cost retention lever.
- **Approximate signup dates** open the door for cohort-level analytics, enabling businesses to understand how customer acquisition timing impacts long-term retention.

Together, these findings provide a data-backed foundation for telecom businesses to reduce churn through smarter onboarding, targeted support offerings, and contract upgrade incentives for high-risk customer segments.
