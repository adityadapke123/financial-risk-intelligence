# Financial Risk Intelligence

**Transaction Monitoring & Fraud Analytics**

An end-to-end analytics project evaluating financial transaction risk, fraud patterns and the effectiveness of existing fraud-flagging controls using Excel, MySQL and Power BI.

## Dashboard Preview

![Financial Risk Intelligence Dashboard](Financial%20Risk%20Intelligence%20Dashboard.png)

## Business Problem

Financial institutions process large volumes of transactions every day. Ineffective fraud monitoring controls can allow suspicious transactions to go undetected, exposing businesses to financial and operational risks.

This project examines transaction-level data to identify high-risk transaction categories, evaluate existing fraud flags and support risk-based monitoring decisions.

## Business Objectives

- Measure transaction volume, value and fraud rates.
- Identify transaction types associated with higher fraud risk.
- Evaluate fraud detection and missed fraud rates.
- Analyze fraud patterns across transaction amount categories.
- Recommend improvements to transaction monitoring controls.

## Dataset

- **Source:** [PaySim Synthetic Financial Dataset](https://www.kaggle.com/datasets/ealaxi/paysim1)
- **Total transactions:** 6,362,620
- **Number of columns:** 11
- **Data type:** Simulated financial transactions
- **Excel analysis:** 100,000 records
- **MySQL and Power BI analysis:** Full dataset

The dataset represents simulated mobile money transactions rather than actual banking records.

[View Data Dictionary and Source](Data_Dictionary_and_Source.md)

## Tools and Technologies

| Tool | Application |
|---|---|
| Microsoft Excel | Initial data exploration, cleaning and PivotTables |
| MySQL | Large-scale data analysis, validation, aggregations, CTEs and CASE WHEN |
| Power Query | Data preparation and transformation |
| DAX | KPI calculations and analytical measures |
| Power BI | Interactive dashboard and business performance reporting |

## Analytical Workflow

### 1. Data Exploration and Validation

- Inspected transaction records and data types.
- Checked missing values across dataset columns.
- Validated transaction amounts, transaction categories and fraud indicators.

### 2. SQL Business Analysis

- Calculated transaction volumes, values and fraud rates.
- Compared fraud exposure across transaction types.
- Segmented transactions into amount categories.
- Analyzed daily fraud trends using simulation time.

### 3. Power BI Reporting

- Developed transaction monitoring KPIs.
- Visualized fraud concentration across transaction categories.
- Compared detected and missed fraud transactions.
- Created an interactive transaction-type filter.

## Key Performance Indicators

| Metric | Result |
|---|---:|
| Total Transactions | 6,362,620 |
| Total Transaction Value | 1.144 Trillion |
| Fraud-Labelled Transactions | 8,213 |
| Overall Fraud Rate | 0.129% |
| Detected Fraud | 16 |
| Missed Fraud | 8,197 |
| Fraud Detection Rate | 0.195% |
| Missed Fraud Rate | 99.81% |

## KPI Definitions

- **Fraud Rate:** Fraud-labelled transactions divided by total transactions.
- **Detected Fraud:** Transactions labelled as fraud and flagged by the existing simulation control.
- **Missed Fraud:** Fraud-labelled transactions not flagged by the existing simulation control.
- **Fraud Detection Rate:** Detected fraud divided by all fraud-labelled transactions.
- **Missed Fraud Rate:** Missed fraud divided by all fraud-labelled transactions.

## Key Business Insights

### 1. Fraud Monitoring Gap

The existing simulated fraud-flagging control identified only 16 out of 8,213 fraud-labelled transactions, resulting in a detection rate of approximately 0.195%.

### 2. High-Risk Transaction Categories

TRANSFER transactions recorded the highest fraud rate, making them a priority for further investigation and monitoring.

### 3. High-Value Transaction Risk

Transactions valued at 1 million or above recorded a fraud rate of 2.072%, approximately 16 times the overall fraud rate.

### 4. Fraud Concentration

Fraud-labelled transactions are concentrated in particular transaction categories, demonstrating the importance of targeted rather than uniform monitoring.

## Business Recommendations

- Review existing fraud-flagging rules to understand the low detection rate.
- Prioritize high-risk transaction categories for additional monitoring.
- Assess risk-based thresholds for high-value transactions.
- Monitor fraud detection rates and missed fraud rates regularly.
- Evaluate potential rule changes against both detection performance and false positives before implementation.

## Repository Structure

| File | Description |
|---|---|
| Fintech_Risk_Analysis.sql | SQL validation and analytical queries |
| PaySim_Excel_Analysis.xlsx | Excel-based exploratory analysis |
| Financial_Risk_Intelligence.pbix | Power BI dashboard |
| Financial Risk Intelligence Dashboard.png | Dashboard preview |
| Data_Dictionary_and_Source.md | Dataset documentation |
| README.md | Project overview and business findings |

## How to Reproduce the Analysis

1. Download the PaySim dataset from the linked source.
2. Review the data dictionary and prepare the MySQL database and transaction table.
3. Update the local CSV path in the SQL script.
4. Import the dataset and execute the analytical queries.
5. Open the Excel workbook to review the sample analysis.
6. Open the Power BI file and configure its data source if required.

## Project Limitations

- The dataset is synthetic and does not represent actual banking transactions.
- Findings do not establish actual financial losses or fraud prevented.
- Detection performance refers to the existing fraud flag in the simulated dataset, not a production fraud detection system.
- Excel analysis uses a subset of the full dataset.
- Recommended control improvements require further testing before real-world implementation.

## Skills Demonstrated

SQL Analysis | Data Validation | Excel Reporting | Power BI | DAX | Financial Risk Analytics | Fraud Analysis | KPI Development | Business Intelligence | Data Storytelling

## Author

**Aditya Laxman**
