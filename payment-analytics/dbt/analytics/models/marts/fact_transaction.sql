{{ config(
    materialized='incremental',
    unique_key='order_id'
) }}
select tss.merchant_id
    ,tss.transaction_date
    ,tss.user_id
    ,tss.gmv
    ,tss.order_id
    ,tss.newvertical_merchant
    ,tss.service_group 
    ,case 
        when tss.transaction_date < '2022-01-01' then 0
        when (tss.gmv / 1000 * ltp.point_per_1000_vnd) < ltp.max_point 
    			then (tss.gmv / 1000 * ltp.point_per_1000_vnd)
    	else ltp.max_point
    end as loyalty_points
from {{ref('stg_transaction')}} tss
left join {{ref('dim_loyalty_point')}} ltp
on tss.service_group  = ltp.service_group


{% if is_incremental() %}
WHERE tss.transaction_date >= CURRENT_DATE - INTERVAL '1 day'
{% endif %}