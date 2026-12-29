# Data Dictionary & Dataset Source

## Dataset Overview

| Attribute | Details |
|---|---|
| Dataset | PaySim |
| Total Transactions | 6,362,620 |
| Number of Columns | 11 |
| Data Format | CSV |
| Data Type | Simulated financial transactions |
| Source | [Kaggle - PaySim](https://www.kaggle.com/datasets/ealaxi/paysim1) |

## Data Dictionary

| Column | Description |
|---|---|
| step | Simulated transaction hour |
| type | Transaction category |
| amount | Transaction amount |
| nameOrig | Sender account identifier |
| oldbalanceOrg | Sender balance before transaction |
| newbalanceOrig | Sender balance after transaction |
| nameDest | Recipient account identifier |
| oldbalanceDest | Recipient balance before transaction |
| newbalanceDest | Recipient balance after transaction |
| isFraud | Actual fraud label: 1 = Fraud, 0 = Non-fraud |
| isFlaggedFraud | Existing simulated fraud flag: 1 = Flagged, 0 = Not flagged |

## Transaction Categories

- CASH_IN
- CASH_OUT
- DEBIT
- PAYMENT
- TRANSFER

## Data Quality Checks

The SQL analysis includes checks for:

- Missing values across dataset columns
- Negative transaction amounts
- Invalid simulation steps
- Invalid fraud indicators
- Invalid transaction categories
- Total transaction count

## Analysis Scope

- Excel: 100,000 transaction records
- MySQL: Full dataset
- Power BI: Full dataset

## Dataset Limitations

- The dataset is synthetic and does not contain actual banking records.
- Transaction values do not represent verified real-world financial losses.
- Account balance fields may contain simulation artifacts.
- Fraud detection performance refers only to the existing flag in the dataset.

## Author

Aditya Laxman
