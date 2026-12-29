-- Project: Financial Risk Intelligence
-- Author: Aditya Laxman
-- Objective: Analyze transaction patterns and fraud risk.

SELECT COUNT(*) 
FROM fintech_risk.transactions_full;

LOAD DATA LOCAL INFILE
'YOUR_DATASET_PATH/PS_20174392719_1491204439457_log.csv'
INTO TABLE fintech_risk.transactions_full
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES;

SHOW WARNINGS LIMIT 10;


USE fintech_risk;

SELECT
    COUNT(*) - COUNT(step) AS missing_step,
    COUNT(*) - COUNT(type) AS missing_type,
    COUNT(*) - COUNT(amount) AS missing_amount,
    COUNT(*) - COUNT(nameOrig) AS missing_origin,
    COUNT(*) - COUNT(oldbalanceOrg) AS missing_old_origin_balance,
    COUNT(*) - COUNT(newbalanceOrig) AS missing_new_origin_balance,
    COUNT(*) - COUNT(nameDest) AS missing_destination,
    COUNT(*) - COUNT(oldbalanceDest) AS missing_old_dest_balance,
    COUNT(*) - COUNT(newbalanceDest) AS missing_new_dest_balance,
    COUNT(*) - COUNT(isFraud) AS missing_fraud,
    COUNT(*) - COUNT(isFlaggedFraud) AS missing_flag
FROM transactions_full;

SELECT *
FROM transactions_full
LIMIT 10;

SELECT
    SUM(CASE WHEN amount < 0
        THEN 1 ELSE 0 END) AS negative_amounts,

    SUM(CASE WHEN step < 1
        THEN 1 ELSE 0 END) AS invalid_steps,

    SUM(CASE WHEN isFraud NOT IN (0,1)
        THEN 1 ELSE 0 END) AS invalid_fraud,

    SUM(CASE WHEN isFlaggedFraud NOT IN (0,1)
        THEN 1 ELSE 0 END) AS invalid_flags,

    SUM(CASE WHEN type NOT IN
        ('CASH_IN','CASH_OUT','DEBIT','PAYMENT','TRANSFER')
        THEN 1 ELSE 0 END) AS invalid_types

FROM transactions_full;

SELECT
    COUNT(*) AS total_transactions,
    SUM(amount) AS total_transaction_value,
    SUM(isFraud) AS fraud_transactions,

    ROUND(100.0 * SUM(isFraud) / COUNT(*), 3)
        AS fraud_rate_pct,

    SUM(CASE WHEN isFraud = 1
        THEN amount ELSE 0 END)
        AS fraud_transaction_value,

    SUM(isFlaggedFraud) AS flagged_transactions

FROM transactions_full;

SELECT
    type,
    COUNT(*) AS total_transactions,
    SUM(amount) AS total_value,
    SUM(isFraud) AS fraud_count,
    ROUND(100.0 * SUM(isFraud) / COUNT(*), 3)
        AS fraud_rate_pct,
    SUM(CASE WHEN isFraud = 1
        THEN amount ELSE 0 END) AS fraud_value
FROM transactions_full
GROUP BY type
ORDER BY fraud_rate_pct DESC;

USE fintech_risk;



WITH amount_analysis AS (
    SELECT
        CASE
            WHEN amount < 1000 THEN '1. Below 1K'
            WHEN amount < 10000 THEN '2. 1K-10K'
            WHEN amount < 100000 THEN '3. 10K-100K'
            WHEN amount < 1000000 THEN '4. 100K-1M'
            ELSE '5. 1M and above'
        END AS amount_band,
        isFraud,
        amount
    FROM transactions_full
)
SELECT
    amount_band,
    COUNT(*) AS total_transactions,
    SUM(isFraud) AS fraud_count,
    ROUND(100.0 * SUM(isFraud) / COUNT(*), 3)
        AS fraud_rate_pct,
    SUM(CASE WHEN isFraud = 1
        THEN amount ELSE 0 END) AS fraud_value
FROM amount_analysis
GROUP BY amount_band
ORDER BY amount_band;

SELECT
    CEIL(step / 24.0) AS simulation_day,
    COUNT(*) AS total_transactions,
    SUM(isFraud) AS fraud_count,
    ROUND(SUM(isFraud) * 100.0 / COUNT(*), 3)
        AS fraud_rate_pct
FROM transactions_full
GROUP BY simulation_day
ORDER BY simulation_day;
