{{
    config(
        materialized = 'view'
    )
}}

with transaction_ori as(
select *
        , min(transaction_date) over(partition by user_id) first_order
        , min(case when transaction_date >= '2022-01-01' then transaction_date else '9999-12-31' end) over(partition by user_id) first_use_loyalty
from {{ref('fact_transaction')}}
), transaction_week_index as(
select CEIL((ft.transaction_date - DATE '2022-01-01' + 1)/7.0) week_num
		,CEIL((ft.first_use_loyalty - DATE '2022-01-01' + 1)/7.0) first_week_trans
        ,LPAD(
            CEIL((ft.first_use_loyalty - DATE '2022-01-01' + 1) / 7.0)::text,
            2,
            '0'
                ) as first_week_trans_text
        ,min(transaction_date) over (partition by CEIL((ft.first_use_loyalty - DATE '2022-01-01' + 1)/7.0)) as min_week
		,*
        ,case when ft.first_order >= '2022-01-01' then 1 else 0 end as new_customer_after_2022
from transaction_ori ft 
where ft.transaction_date >= '2022-01-01'
)
select week_num - first_week_trans as diff_week_index
    ,concat('W',first_week_trans_text,' Start '
            ,EXTRACT(day from min_week),'/',EXTRACT(month from min_week)
           
           
            ) as week_index
,ft.* 
,cb.cashback
,coalesce(dr.rank_name, 'STANDARD') as User_Rank_Name
from transaction_week_index ft
left join {{ref('fact_cashback')}} cb on ft.order_id = cb.order_id
left join {{ref('dim_loyalty_ranking_daily')}} dr on ft.user_id = dr.user_id and ft.transaction_date = dr.date_key
