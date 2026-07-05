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
