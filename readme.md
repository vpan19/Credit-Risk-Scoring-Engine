# AI-Powered Credit Risk Scoring Engine (SQL + Python + Power BI)

## 📊 Executive Summary
This project develops an end-to-end Credit Risk Scorecard. I used SQL to engineer financial features, Python (Scikit-Learn) to train a Logistic Regression model to predict **Probability of Default (PD)**, and Power BI to visualize portfolio health.

## 🛠️ Tech Stack
* **SQL Server:** Engineered **Debt-to-Income (DTI)** ratios and categorized borrower demographics.
* **Python:** Implemented a **Logistic Regression** classification model (Industry standard for FRM).
* **Power BI:** Built a "Risk Officer" dashboard to identify high-risk clusters.

## 🚀 Key Features

### 1. Feature Engineering (SQL)
I created a relational schema to join borrower demographics with loan performance data. I specifically engineered the **DTI Ratio** to provide a stronger risk signal for the ML model.

```sql
-- Calculating Debt-to-Income Ratio
(L.LoanAmount / NULLIF(B.AnnualIncome, 0)) as DTI_Ratio