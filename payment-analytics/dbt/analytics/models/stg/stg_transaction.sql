WITH transaction_dedup AS (

    SELECT
        CAST("MerchantID" AS VARCHAR) AS merchant_id,
        CAST("DATE" AS DATE) AS transaction_date,
        CAST("User_id" AS VARCHAR) AS user_id,
        CAST("GMV" AS NUMERIC(18,2)) AS gmv,
        CAST("Order_id" AS VARCHAR) AS order_id,
        CAST("NEWVERTICAL_Merchant" AS VARCHAR) AS newvertical_merchant,
        CAST("Service Group" AS VARCHAR) AS service_group,

        ROW_NUMBER() OVER (
            PARTITION BY "Order_id"
            ORDER BY "DATE"
        ) AS rn

    FROM {{ ref('transactions') }}

)

SELECT
    merchant_id,
    transaction_date,
    user_id,
    gmv,
    order_id,
    newvertical_merchant,
    service_group
FROM transaction_dedup
WHERE rn = 1