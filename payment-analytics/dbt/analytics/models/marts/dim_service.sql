select 
    merchant_id
    ,service_id
    ,service_group
    ,merchant
    ,concat(service_id,service_id) as key_service_merchant
from {{ref('stg_merchant')}}