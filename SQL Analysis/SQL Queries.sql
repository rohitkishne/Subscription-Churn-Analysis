-- Query 1 - Monthly Churn Rate by Tenure Group
SELECT
	CASE
		WHEN tenure <= 12 THEN '0-12 Months'
		WHEN tenure <= 24 THEN '13-24 Months'
		WHEN tenure <= 48 THEN '25-48 Months'
		ELSE '49+ Months'
	END AS tenure_bucket,
	COUNT(*) AS total_customers,
	SUM(CASE WHEN churn='Yes' THEN 1 ELSE 0 END) AS churned_customers,
	CONCAT(ROUND(100.0 * SUM(CASE WHEN churn='Yes' THEN 1 ELSE 0 END) / count(*),2),'%') AS churn_rate_pct
FROM customer_churn
GROUP BY tenure_bucket
ORDER BY tenure_bucket;

-- Query 2 - Churned vs Retained Customer Comparison

SELECT 
	a.customer_id as churned_customer,
	b.customer_id as retained_customer,
	a.contract,
	a.monthly_charges as churned_bill,
	b.monthly_charges as retained_bill
FROM customer_churn a
JOIN customer_churn b
ON a.contract = b.contract
AND a.churn = 'Yes'
AND b.churn = 'No'
LIMIT 20;

-- Query 3 - Churn Risk Segment (Prediction Features)
SELECT 
	customer_id,
	tenure,
	monthly_charges,
	contract,
	tech_support,
	CASE
		WHEN tenure < 6 AND contract = 'Month-to-month' AND tech_support = 'No' THEN 'High Risk'
		ELSE 'Low Risk'
	END as churn_risk_segment
FROM customer_churn
WHERE churn = 'Yes'
ORDER BY churn_risk_segment;


-- Signup Date
SELECT
	customer_id,
	tenure,
	(CURRENT_DATE - (tenure || 'months')::INTERVAL) AS approx_signup_date
FROM customer_churn
LIMIT 20;


-- Churn Rank by Payment Method
SELECT
	payment_method,
	COUNT(*) AS total,
	SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) AS churned,
	RANK() OVER(ORDER BY SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) DESC) AS churn_rank
FROM customer_churn
GROUP BY payment_method;































