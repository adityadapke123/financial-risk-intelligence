# Financial Transaction Controls & Risk Intelligence

## Dataset Overview
Dataset: PaySim
Source: https://www.kaggle.com/datasets/ealaxi/paysim1
File: PS_20174392719_1491204439457_log.csv
File size: Approximately 470 MB
Expected transactions: 6,362,620
Columns: 11
Data type: Simulated financial transactions

## Business Objective
Analyse transaction activity, fraud patterns and existing fraud-flagging controls.

## Data Dictionary
step: Simulated transaction hour
type: Transaction type
amount: Transaction amount
nameOrig: Sender account ID
oldbalanceOrg: Sender balance before transaction
newbalanceOrig: Sender balance after transaction
nameDest: Receiver account ID
oldbalanceDest: Receiver balance before transaction
newbalanceDest: Receiver balance after transaction
isFraud: Fraud label (1 = fraud, 0 = non-fraud)
isFlaggedFraud: Existing fraud flag (1 = flagged, 0 = not flagged)

## Limitations
The dataset is simulated, not actual bank records. It does not establish actual financial losses. Balance fields may contain simulation artifacts. The complete dataset exceeds the Excel worksheet row limit.

## Tools
Excel, MySQL and Power BI.

## Initial Verification
CSV downloaded and extracted. Column names and sample records inspected. Full data-quality assessment pending.