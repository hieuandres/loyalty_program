{{ config(
    materialized='incremental',
    unique_key=['date_key', 'user_id']
) }}
WITH user_active_period AS (

    SELECT
        user_id,
        min(transaction_date) AS start_date,
        MAX(transaction_date) AS last_transaction_date,
        (MAX(transaction_date) + INTERVAL '30 days')::date AS end_date
    FROM {{ ref('fact_transaction') }}
    where transaction_date >= '2022-01-01'
    GROUP BY user_id
),

user_calendar AS (

    SELECT
        dd.date_key,
        uap.user_id
    FROM {{ ref('dim_date') }} dd
    JOIN user_active_period uap
        ON dd.date_key BETWEEN uap.start_date AND uap.end_date
    where dd.date_key <= (SELECT MAX(transaction_date) FROM {{ ref('fact_transaction') }})
),

rolling_30d_points AS (

    SELECT
        uc.date_key,
        uc.user_id,
        SUM(ft.loyalty_points) AS calculated_points 
    FROM user_calendar uc
    LEFT JOIN {{ ref('fact_transaction') }} ft
        ON uc.user_id = ft.user_id
       AND ft.transaction_date BETWEEN (uc.date_key - INTERVAL '30 days')
                                   AND uc.date_key
    GROUP BY
        uc.date_key,
        uc.user_id
    having SUM(ft.loyalty_points) IS NOT NULL
)

SELECT cp.date_key
    ,cp.user_id
    ,cp.calculated_points
    ,dc.class_id
    ,dc.rank_name
FROM rolling_30d_points cp
left join {{ref('dim_class')}} dc
on cp.calculated_points BETWEEN dc.min_point and dc.max_point


{% if is_incremental() %}
    WHERE date_key >= CURRENT_DATE
{% endif %}