CREATE DATABASE IF NOT EXISTS finance_portfolio;
USE finance_portfolio;

DROP TABLE IF EXISTS loan_applications_2026;

CREATE TABLE loan_applications_2026 (
    application_id VARCHAR(50),
    age VARCHAR(20),
    gender VARCHAR(20),
    marital_status VARCHAR(20),
    education_level VARCHAR(50),
    employment_status VARCHAR(50),
    job_experience_years VARCHAR(20),
    annual_income VARCHAR(30),
    monthly_income VARCHAR(30),
    credit_score VARCHAR(20),
    credit_history_years VARCHAR(20),
    existing_loans VARCHAR(20),
    late_payments_last_2_years VARCHAR(20),
    loan_amount VARCHAR(30),
    loan_term_months VARCHAR(20),
    loan_purpose VARCHAR(50),
    interest_rate VARCHAR(20),
    debt_to_income_ratio VARCHAR(20),
    savings_balance VARCHAR(30),
    checking_balance VARCHAR(30),
    total_assets VARCHAR(30),
    total_liabilities VARCHAR(30),
    monthly_debt_payment VARCHAR(30),
    property_ownership VARCHAR(30),
    residential_status VARCHAR(30),
    dependents VARCHAR(20),
    co_applicant VARCHAR(10),
    collateral VARCHAR(10),
    application_channel VARCHAR(30),
    region VARCHAR(50),
    bank_account_age_years VARCHAR(20),
    previous_loan_status VARCHAR(30),
    risk_score VARCHAR(20),
    default_risk VARCHAR(20),
    approved_amount VARCHAR(30),
    loan_approved VARCHAR(20)
);

select *
from finance_portfolio.loan_approval_dataset;

SELECT 
    COUNT(*) AS total_applications,
    SUM(CASE WHEN Loan_Approved = 'Approved' THEN 1 ELSE 0 END) AS total_approved,
    ROUND(SUM(CASE WHEN Loan_Approved = 'Approved' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS approval_rate_pct,
    ROUND(SUM(Approved_Amount), 2) AS total_approved_amount
FROM finance_portfolio.loan_approval_dataset;

SELECT 
    Loan_Purpose,
    COUNT(*) AS total_apps,
    SUM(CASE WHEN Loan_Approved = 'Approved' THEN 1 ELSE 0 END) AS approved_apps,
    ROUND(SUM(CASE WHEN Loan_Approved = 'Approved' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS approval_rate_pct,
    ROUND(AVG(Loan_Amount), 2) AS avg_requested_loan
FROM finance_portfolio.loan_approval_dataset
GROUP BY Loan_Purpose
ORDER BY approval_rate_pct DESC;

SELECT 
    CASE 
        WHEN Credit_Score < 600 THEN 'Poor'
        WHEN Credit_Score BETWEEN 600 AND 749 THEN 'Good'
        ELSE 'Excellent'
    END AS credit_tier,
    COUNT(*) AS total_apps,
    SUM(CASE WHEN Loan_Approved = 'Approved' THEN 1 ELSE 0 END) AS approved_apps,
    ROUND(SUM(CASE WHEN Loan_Approved = 'Approved' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS approval_rate_pct
FROM finance_portfolio.loan_approval_dataset
GROUP BY credit_tier
ORDER BY approval_rate_pct DESC;

WITH risk_summary AS (
    SELECT 
        Default_Risk,
        COUNT(*) AS total_apps,
        SUM(CASE WHEN Loan_Approved = 'Approved' THEN 1 ELSE 0 END) AS approved_apps,
        ROUND(AVG(Debt_To_Income_Ratio), 2) AS avg_dti,
        ROUND(AVG(Interest_Rate), 2) AS avg_interest_rate
    FROM finance_portfolio.loan_approval_dataset
    GROUP BY Default_Risk
)
SELECT 
    Default_Risk,
    total_apps,
    approved_apps,
    ROUND(approved_apps * 100.0 / total_apps, 2) AS approval_rate_pct,
    avg_dti,
    avg_interest_rate
FROM risk_summary
ORDER BY approval_rate_pct DESC;

