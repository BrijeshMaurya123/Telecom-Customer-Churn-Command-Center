# Telecom Customer Churn & Revenue-at-Risk Command Center

## Dashboard Preview
![Telecom Churn Dashboard](Dashboard_Preview.png)

## Project Overview
An end-to-end data analytics project analyzing **7,043 telecom customers** using **Excel, Python, SQL Server (T-SQL), and Power BI** to identify key churn drivers, quantify monthly revenue at risk, and prioritize high-value customers for retention campaigns.

## Tech Stack & Pipeline
* **Excel:** Initial data audit and schema validation.
* **Python (Pandas, Matplotlib, Seaborn):** Handled hidden blank spaces in `TotalCharges`, engineered `Tenure_Group` segments, built a multi-factor **Customer Risk Scoring Model** (`High Risk`, `Medium Risk`, `Low Risk`), and generated high-resolution EDA visuals.
* **SQL Server (T-SQL):** Validated churn risk buckets and extracted top active VIP retention targets using `CASE WHEN`, aggregations, `CTEs`, and Window Functions (`DENSE_RANK`).
* **Power BI:** Designed a dark-mode executive dashboard with custom **DAX measures** (`Total Customers`, `Churned Customers`, `Churn Rate %`, `Monthly Revenue Lost`) and interactive slicers.

## Python EDA Insights
![Python EDA Charts](Churn_EDA_Insights.png)

## Key Business Findings
* **Overall Churn & Revenue Impact:** **26.54% churn rate** (1,869 churned customers), resulting in **$139.13K/month** in lost recurring revenue.
* **Risk Model Accuracy:** **High-Risk** customers accounted for **65.36% ($90.94K/month)** of total lost revenue with an actual churn rate of **59.25%**.
* **Primary Churn Drivers:** **Month-to-month contracts (42.71% churn)**, **Fiber optic internet**, and **0–1 year new customers (47.44% churn)** showed the highest attrition.
* **Retention Action:** Isolated top active High-Risk VIP customers (led by `8016-NCFVO` at `$116.50/month`) for targeted contract-upgrade offers.
