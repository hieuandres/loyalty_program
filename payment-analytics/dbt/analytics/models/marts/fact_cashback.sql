{{ config(
    materialized='incremental',
    unique_key='order_id'
) }}

WITH transaction_loyalty AS (

    SELECT
        ft.order_id,
        ft.transaction_date,
        ft.user_id,
        ft.gmv,
        ft.service_group
    FROM {{ ref('fact_transaction') }} ft

    {% if is_incremental() %}
    WHERE ft.transaction_date >= (
        SELECT COALESCE(MAX(transaction_date), DATE '2022-01-01')
        FROM {{ this }}
    ) - INTERVAL '1 day'
    {% else %}
    WHERE ft.transaction_date >= DATE '2022-01-01'
    {% endif %}

)

SELECT
    ft.order_id,
    ft.transaction_date,
    ft.user_id,
    ft.gmv,
    ft.service_group,
    COALESCE(drk.rank_name, 'No Rank') AS rank_name_previous_day,
    COALESCE(dcb.cashback_percent, 0) AS cashback_percent,
    case when COALESCE(ft.gmv * dcb.cashback_percent / 100, 0) > 10000 then 10000
    else COALESCE(ft.gmv * dcb.cashback_percent / 100, 0)
    end AS cashback
FROM transaction_loyalty ft
LEFT JOIN {{ ref('dim_loyalty_ranking_daily') }} drk
    ON ft.transaction_date = drk.date_key + INTERVAL '1 day'
   AND ft.user_id = drk.user_id
LEFT JOIN {{ ref('dim_cashback') }} dcb
    ON drk.class_id = dcb.class_id
   AND dcb.service_group = ft.service_group